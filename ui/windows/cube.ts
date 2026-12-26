// Le cube : des barres en relief que l'on tourne à la souris (Fabrice,
// 25/12/2026).
//
// **Rien que de la perspective.** Les hauteurs, les couleurs et les phrases
// arrivent du noyau (`statistics_cube`) ; ce fichier ne sait pas ce qu'est un
// montant, et ne connaît pas la fenêtre qui l'emploie. Il se réutilise donc
// tel quel : un canevas, des données, et `pick` pour savoir ce qu'on clique.
//
// Le repère : x suit les colonnes, y les lignes — la première au fond —, z la
// hauteur. Le dessin va du plus lointain au plus proche (« peintre ») : les
// barres sont rangées sur une grille, l'ordre est donc exact.

import { fill, hiddenBubble, place, shade } from "./chart-hover";

export interface CubeBar {
  /// 0, le bas du cube ; 1, le haut.
  level: number;
  text: string;
  filled: boolean;
}

export interface CubeRow {
  id: number;
  name: string;
  total: string;
  colour: string;
  bars: CubeBar[];
}

export interface CubeData {
  months: string[];
  titles: string[];
  rows: CubeRow[];
  ground: number;
  ticks: [number, string][];
}

type Point = { x: number; y: number };
type Space = [number, number, number];

/// Le cube en unités. Douze mois y tiennent une case chacun ; trente jours se
/// serrent dans la même largeur.
const WIDE = 12;
const HIGH = 7.6;
const [LEAST_DEEP, MOST_DEEP] = [6, 12];
/// L'œil. Assez loin pour que les barres restent droites.
const DISTANCE = 44;
/// La vue de départ, et les bornes : on tourne autour librement, on descend un
/// peu sous le sol, on ne retourne pas le cube.
const START = { yaw: -0.62, pitch: 0.38, zoom: 1, panX: 0, panY: 0 };
const [LOWEST, HIGHEST] = [-0.36, 1.45];
const [FURTHEST, NEAREST] = [0.6, 4];

const clamp = (value: number, low: number, high: number): number =>
  Math.min(high, Math.max(low, value));
const ease = (t: number): number => 1 - (1 - t) ** 3;

/// Éclaircit (vers le blanc) ou assombrit (vers le noir) un « rgb(…) ».
function lit(colour: string, amount: number): string {
  const parts = (colour.match(/[\d.]+/g) ?? ["0", "0", "0"]).slice(0, 3).map(Number);
  const target = amount > 0 ? 255 : 0;
  const mixed = parts.map((part) => Math.round(part + (target - part) * Math.abs(amount)));
  return `rgb(${mixed.join(", ")})`;
}

/// Rapproche une couleur de celle du papier : pâlir sans devenir transparent.
function pale(colour: string, paper: string, amount: number): string {
  const [from, to] = [colour, paper].map((one) => (one.match(/[\d.]+/g) ?? []).slice(0, 3).map(Number));
  const mixed = from.map((part, rank) => Math.round(part + ((to[rank] ?? 255) - part) * amount));
  return `rgb(${mixed.join(", ")})`;
}

function inside(polygon: Point[], x: number, y: number): boolean {
  let within = false;
  for (let i = 0, j = polygon.length - 1; i < polygon.length; j = i, i += 1) {
    const [a, b] = [polygon[i], polygon[j]];
    if (a.y > y !== b.y > y && x < ((b.x - a.x) * (y - a.y)) / (b.y - a.y) + a.x) {
      within = !within;
    }
  }
  return within;
}

export class Cube {
  private view = { ...START };
  private data: CubeData | null = null;
  private focus: number | null = null;
  private hovered: { row: number; month: number } | null = null;
  /// Ce qui est dessiné, dans l'ordre : le dernier est devant.
  private faces: { polygon: Point[]; row: number; month: number }[] = [];
  /// De 0 à 1 : les barres qui poussent à l'ouverture.
  private growth = 1;
  private motion = 0;
  private frame = 0;
  private readonly bubble = hiddenBubble();
  private readonly pen: CanvasRenderingContext2D;
  private width = 0;
  private height = 0;
  /// L'échelle et le milieu du dessin, refaits à chaque image par `fit`.
  private scale = 1;
  private middle: Point = { x: 0, y: 0 };
  private paper = "rgb(255, 255, 255)";

  constructor(
    private readonly canvas: HTMLCanvasElement,
    /// Un dessin SVG de la fenêtre : les thèmes y donnent leurs couleurs.
    private readonly palette: SVGSVGElement,
    private readonly pick: (id: number | null) => void,
  ) {
    this.pen = canvas.getContext("2d") as CanvasRenderingContext2D;
    this.listen();
    new ResizeObserver(() => this.redraw()).observe(canvas);
    // Un autre thème, d'autres couleurs.
    new MutationObserver(() => this.redraw()).observe(document.documentElement, {
      attributes: true,
      attributeFilter: ["data-theme"],
    });
  }

  /// De nouvelles données. `grow` : les barres poussent depuis le sol.
  show(data: CubeData, grow: boolean): void {
    this.data = data;
    this.leave();
    if (grow) {
      this.animate(700, (t) => {
        this.growth = ease(t);
      });
    } else {
      this.redraw();
    }
  }

  follow(id: number | null): void {
    this.focus = id;
    this.redraw();
  }

  /// Revient à la vue de départ, par le chemin le plus court.
  home(): void {
    const turn = 2 * Math.PI;
    const from = { ...this.view };
    from.yaw = START.yaw + (((from.yaw - START.yaw + Math.PI) % turn) + turn) % turn - Math.PI;
    this.leave();
    this.animate(450, (t) => {
      const way = ease(t);
      for (const key of Object.keys(START) as (keyof typeof START)[]) {
        this.view[key] = from[key] + (START[key] - from[key]) * way;
      }
    });
  }

  private animate(length: number, step: (t: number) => void): void {
    cancelAnimationFrame(this.motion);
    // Un mouvement interrompu ne laisse pas des barres à moitié poussées.
    this.growth = 1;
    if (window.matchMedia("(prefers-reduced-motion: reduce)").matches) {
      step(1);
      this.redraw();
      return;
    }
    const start = performance.now();
    const next = (now: number): void => {
      const t = clamp((now - start) / length, 0, 1);
      step(t);
      this.draw();
      if (t < 1) {
        this.motion = requestAnimationFrame(next);
      }
    };
    step(0);
    this.draw();
    this.motion = requestAnimationFrame(next);
  }

  private still(): void {
    cancelAnimationFrame(this.motion);
    this.growth = 1;
  }

  /// Un seul dessin par image, si vite que la souris aille.
  private redraw(): void {
    if (this.frame === 0) {
      this.frame = requestAnimationFrame(() => {
        this.frame = 0;
        this.draw();
      });
    }
  }

  // --- La souris -----------------------------------------------------------

  private listen(): void {
    const { canvas } = this;
    let held: { x: number; y: number; yaw: number; pitch: number } | null = null;
    let turned = false;

    canvas.addEventListener("pointerdown", (event) => {
      if (event.button !== 0) {
        return;
      }
      this.still();
      held = { x: event.clientX, y: event.clientY, yaw: this.view.yaw, pitch: this.view.pitch };
      turned = false;
      canvas.setPointerCapture(event.pointerId);
    });
    canvas.addEventListener("pointermove", (event) => {
      if (held === null) {
        this.point(event);
        return;
      }
      const [dx, dy] = [event.clientX - held.x, event.clientY - held.y];
      // Une main qui tremble n'est pas une main qui tourne.
      if (!turned && Math.hypot(dx, dy) < 4) {
        return;
      }
      turned = true;
      canvas.classList.add("cube__canvas--held");
      this.leave();
      this.view.yaw = held.yaw - dx * 0.008;
      this.view.pitch = clamp(held.pitch + dy * 0.007, LOWEST, HIGHEST);
      this.redraw();
    });
    const release = (event: PointerEvent): void => {
      if (held === null) {
        return;
      }
      held = null;
      canvas.classList.remove("cube__canvas--held");
      if (event.type === "pointercancel") {
        return;
      }
      if (!turned) {
        const face = this.under(event);
        const id = face === null ? null : (this.data as CubeData).rows[face.row].id;
        this.pick(id === this.focus ? null : id);
      }
      this.draw();
      this.point(event);
    };
    canvas.addEventListener("pointerup", release);
    canvas.addEventListener("pointercancel", release);
    canvas.addEventListener("pointerleave", () => {
      if (held === null) {
        this.leave();
        this.redraw();
      }
    });
    // Un double-clic ne doit pas choisir le texte d'à côté.
    canvas.addEventListener("mousedown", (event) => {
      event.preventDefault();
      // Le cadre du clavier n'a rien à dire à la souris.
      canvas.classList.add("cube__canvas--mouse");
      canvas.focus({ preventScroll: true });
    });
    canvas.addEventListener("blur", () => canvas.classList.remove("cube__canvas--mouse"));
    canvas.addEventListener("dblclick", () => this.home());
    canvas.addEventListener(
      "wheel",
      (event) => {
        event.preventDefault();
        this.still();
        const lines = event.deltaMode === 1 ? 24 : 1;
        // Deux doigts qui s'écartent, sur un pavé tactile, arrivent en petits
        // pas : ils comptent davantage.
        const pace = event.ctrlKey ? 0.01 : 0.0015;
        this.zoom(Math.exp(-event.deltaY * lines * pace), event);
        this.draw();
        this.point(event);
      },
      { passive: false },
    );
    canvas.addEventListener("keydown", (event) => {
      const turn = { ArrowLeft: 0.12, ArrowRight: -0.12 }[event.key];
      const tilt = { ArrowUp: -0.09, ArrowDown: 0.09 }[event.key];
      const scale = { "+": 1.15, "-": 1 / 1.15 }[event.key];
      if (turn === undefined && tilt === undefined && scale === undefined && event.key !== "Home") {
        return;
      }
      event.preventDefault();
      if (event.key === "Home") {
        this.home();
        return;
      }
      this.still();
      this.leave();
      this.view.yaw += turn ?? 0;
      this.view.pitch = clamp(this.view.pitch + (tilt ?? 0), LOWEST, HIGHEST);
      this.zoom(scale ?? 1);
      this.redraw();
    });
  }

  /// Grossit en gardant sous la souris ce qui s'y trouve.
  private zoom(factor: number, at?: MouseEvent): void {
    const { view } = this;
    const zoom = clamp(view.zoom * factor, FURTHEST, NEAREST);
    const ratio = zoom / view.zoom;
    const box = this.canvas.getBoundingClientRect();
    const x = at === undefined ? 0 : at.clientX - box.left - box.width / 2;
    const y = at === undefined ? 0 : at.clientY - box.top - box.height / 2;
    view.zoom = zoom;
    // Le cube reste à portée, et se recentre quand il tient tout entier.
    const reach = Math.max(0, zoom - 1);
    view.panX = clamp(x - (x - view.panX) * ratio, (-reach * box.width) / 2, (reach * box.width) / 2);
    view.panY = clamp(y - (y - view.panY) * ratio, (-reach * box.height) / 2, (reach * box.height) / 2);
  }

  private under(event: MouseEvent): { row: number; month: number } | null {
    const box = this.canvas.getBoundingClientRect();
    const [x, y] = [event.clientX - box.left, event.clientY - box.top];
    for (let i = this.faces.length - 1; i >= 0; i -= 1) {
      if (inside(this.faces[i].polygon, x, y)) {
        return this.faces[i];
      }
    }
    return null;
  }

  /// La barre sous la souris s'éclaire, et dit son mois, son nom, son montant.
  private point(event: MouseEvent): void {
    const face = this.under(event);
    if (face === null || this.data === null) {
      if (this.hovered !== null) {
        this.leave();
        this.redraw();
      }
      return;
    }
    const { row, month } = face;
    if (this.hovered?.row !== row || this.hovered.month !== month) {
      this.hovered = { row, month };
      const shown = this.data.rows[row];
      fill(this.bubble, this.data.titles[month], [
        [shade(this.palette, shown.colour), shown.bars[month].text],
      ]);
      this.canvas.classList.add("cube__canvas--on");
      this.redraw();
    }
    place(this.bubble, event.clientX, event.clientY);
  }

  private leave(): void {
    this.hovered = null;
    this.bubble.hidden = true;
    this.canvas.classList.remove("cube__canvas--on");
  }

  // --- La perspective ------------------------------------------------------

  private get deep(): number {
    return clamp(this.data?.rows.length ?? 0, LEAST_DEEP, MOST_DEEP);
  }

  /// La largeur d'une colonne : douze mois, ou les jours d'une zone.
  private get column(): number {
    return WIDE / Math.max(1, this.data?.months.length ?? 0);
  }

  /// Un point du cube sur l'écran, avant l'échelle.
  private flatten = ([x, y, z]: Space): Point => {
    const { yaw, pitch } = this.view;
    const [cx, cy, cz] = [x - WIDE / 2, y - this.deep / 2, (z - 0.5) * HIGH];
    const across = cx * Math.cos(yaw) - cy * Math.sin(yaw);
    const towards = cx * Math.sin(yaw) + cy * Math.cos(yaw);
    const up = cz * Math.cos(pitch) - towards * Math.sin(pitch);
    const near = towards * Math.cos(pitch) + cz * Math.sin(pitch);
    const depth = DISTANCE / (DISTANCE - near);
    return { x: across * depth, y: -up * depth };
  };

  private project = (point: Space): Point => {
    const { x, y } = this.flatten(point);
    return {
      x: this.width / 2 + this.view.panX + (x - this.middle.x) * this.scale,
      y: this.height / 2 - 22 + this.view.panY + (y - this.middle.y) * this.scale,
    };
  };

  /// Le cube au milieu, avec la place de ses noms autour. La même échelle à
  /// tous les angles, pour qu'il ne respire pas en tournant — sauf ceux où il
  /// déborderait.
  private fit(): void {
    const corners = [0, WIDE].flatMap((x) =>
      [0, this.deep].flatMap((y) => [0, 1].map((z) => this.flatten([x, y, z]))),
    );
    const [xs, ys] = [corners.map(({ x }) => x), corners.map(({ y }) => y)];
    const [left, right] = [Math.min(...xs), Math.max(...xs)];
    const [top, bottom] = [Math.min(...ys), Math.max(...ys)];
    const [wide, high] = [Math.max(80, this.width - 240), Math.max(80, this.height - 124)];
    this.middle = { x: (left + right) / 2, y: (top + bottom) / 2 };
    this.scale =
      Math.min(wide / 17, high / 13.2, wide / (right - left), high / (bottom - top)) * this.view.zoom;
  }

  /// L'œil, dans le repère du cube.
  private eye(): Space {
    const { yaw, pitch } = this.view;
    return [
      WIDE / 2 + DISTANCE * Math.sin(yaw) * Math.cos(pitch),
      this.deep / 2 + DISTANCE * Math.cos(yaw) * Math.cos(pitch),
      0.5 + (DISTANCE * Math.sin(pitch)) / HIGH,
    ];
  }

  // --- Le dessin -----------------------------------------------------------

  private path(points: Point[], closed = true): void {
    this.pen.beginPath();
    points.forEach(({ x, y }, rank) => (rank === 0 ? this.pen.moveTo(x, y) : this.pen.lineTo(x, y)));
    if (closed) {
      this.pen.closePath();
    }
  }

  private line(from: Space, to: Space): void {
    this.path([from, to].map(this.project), false);
    this.pen.stroke();
  }

  private draw(): void {
    const { canvas, pen, data } = this;
    this.width = canvas.clientWidth;
    this.height = canvas.clientHeight;
    this.faces = [];
    const density = window.devicePixelRatio || 1;
    const [wide, high] = [this.width * density, this.height * density].map(Math.round);
    if (canvas.width !== wide || canvas.height !== high) {
      canvas.width = wide;
      canvas.height = high;
    }
    pen.setTransform(density, 0, 0, density, 0, 0);
    pen.clearRect(0, 0, this.width, this.height);
    // Où l'on en est, pour qui veut le savoir (les vérifications).
    canvas.dataset.view = [this.view.yaw, this.view.pitch, this.view.zoom]
      .map((value) => value.toFixed(3))
      .join(" ");
    if (data === null || data.rows.length === 0 || this.width === 0) {
      return;
    }
    const style = getComputedStyle(canvas);
    const ink = {
      line: style.getPropertyValue("--cube-line").trim(),
      wall: style.getPropertyValue("--cube-wall").trim(),
      floor: style.getPropertyValue("--cube-floor").trim(),
      edge: style.getPropertyValue("--loan-muted").trim(),
      word: style.getPropertyValue("--loan-ink").trim(),
      guide: style.getPropertyValue("--loan-navy").trim(),
      font: style.fontFamily,
    };
    this.paper = shade(this.palette, style.getPropertyValue("--loan-paper").trim());
    this.fit();
    const eye = this.eye();
    const { deep } = this;
    const { ground } = data;
    pen.lineJoin = "round";

    // Les parois du fond : celles dont on voit l'intérieur.
    const walls: { corners: Space[]; seen: boolean; level: boolean }[] = [
      { corners: [[0, 0, 0], [0, deep, 0], [0, deep, 1], [0, 0, 1]], seen: eye[0] > 0, level: false },
      { corners: [[WIDE, 0, 0], [WIDE, deep, 0], [WIDE, deep, 1], [WIDE, 0, 1]], seen: eye[0] < WIDE, level: false },
      { corners: [[0, 0, 0], [WIDE, 0, 0], [WIDE, 0, 1], [0, 0, 1]], seen: eye[1] > 0, level: false },
      { corners: [[0, deep, 0], [WIDE, deep, 0], [WIDE, deep, 1], [0, deep, 1]], seen: eye[1] < deep, level: false },
      { corners: [[0, 0, 0], [WIDE, 0, 0], [WIDE, deep, 0], [0, deep, 0]], seen: eye[2] > 0, level: true },
      { corners: [[0, 0, 1], [WIDE, 0, 1], [WIDE, deep, 1], [0, deep, 1]], seen: eye[2] < 1, level: true },
    ];
    for (const { corners, level } of walls.filter((wall) => wall.seen)) {
      this.path(corners.map(this.project));
      pen.fillStyle = ink.wall;
      pen.fill();
      pen.strokeStyle = ink.line;
      pen.lineWidth = 1;
      if (!level) {
        for (const [height] of data.ticks) {
          this.line([corners[0][0], corners[0][1], height], [corners[1][0], corners[1][1], height]);
        }
      }
      pen.stroke();
    }

    // Vu d'en haut, ce qui descend est derrière le sol ; vu d'en bas, devant.
    const above = eye[2] > ground;
    this.bars(above ? -1 : 1, eye);
    this.path(([[0, 0, ground], [WIDE, 0, ground], [WIDE, deep, ground], [0, deep, ground]] as Space[]).map(this.project));
    pen.fillStyle = ink.floor;
    pen.fill();
    pen.strokeStyle = ink.line;
    pen.lineWidth = 1;
    pen.stroke();
    for (let month = 1; month < data.months.length; month += 1) {
      const x = month * this.column;
      this.line([x, 0, ground], [x, deep, ground]);
    }
    for (let row = 1; row < data.rows.length; row += 1) {
      const y = (row / data.rows.length) * deep;
      this.line([0, y, ground], [WIDE, y, ground]);
    }
    this.bars(above ? 1 : -1, eye);

    // Les douze arêtes : la vitre.
    pen.strokeStyle = ink.edge;
    pen.lineWidth = 1;
    for (const { corners, seen } of walls) {
      pen.globalAlpha = seen ? 0.6 : 0.28;
      this.path(corners.map(this.project));
      pen.stroke();
    }
    pen.globalAlpha = 1;
    this.words(ink);
  }

  /// Les barres d'un côté du sol, de la plus lointaine à la plus proche.
  private bars(side: 1 | -1, eye: Space): void {
    const { pen } = this;
    const data = this.data as CubeData;
    const { rows, ground } = data;
    const cell = this.deep / rows.length;
    const { column } = this;
    const [halfX, halfY] = [Math.min(0.42, column * 0.33), Math.min(0.42, cell * 0.33)];
    const far = (count: number, at: (rank: number) => number, from: number): number[] =>
      Array.from({ length: count }, (_, rank) => rank).sort(
        (one, other) => Math.abs(at(other) - from) - Math.abs(at(one) - from),
      );
    const middleX = (month: number): number => (month + 0.5) * column;
    const middleY = (row: number): number => (row + 0.5) * cell;

    for (const row of far(rows.length, middleY, eye[1])) {
      const { id, colour, bars } = rows[row];
      const full = shade(this.palette, colour);
      const quiet = pale(full, this.paper, 0.45);
      for (const month of far(bars.length, middleX, eye[0])) {
        const { level, filled } = bars[month];
        if (!filled || Math.sign(level - ground) !== side) {
          continue;
        }
        const tip = ground + (level - ground) * this.growth;
        const [x0, x1] = [middleX(month) - halfX, middleX(month) + halfX];
        const [y0, y1] = [middleY(row) - halfY, middleY(row) + halfY];
        // Un tout petit montant garde une épaisseur qu'on puisse viser.
        const thick = Math.max(Math.abs(tip - ground), 0.006);
        const [z0, z1] = side > 0 ? [ground, ground + thick] : [ground - thick, ground];
        const on = this.hovered?.row === row && this.hovered.month === month;
        pen.globalAlpha = on ? 1 : this.focus === null || this.focus === id ? 0.94 : 0.13;
        const base = this.hovered === null || on || this.focus === id ? full : quiet;
        const faces: { corners: Space[]; seen: boolean; light: number }[] = [
          { corners: [[x0, y0, z0], [x0, y1, z0], [x0, y1, z1], [x0, y0, z1]], seen: eye[0] < x0, light: -0.12 },
          { corners: [[x1, y0, z0], [x1, y1, z0], [x1, y1, z1], [x1, y0, z1]], seen: eye[0] > x1, light: -0.22 },
          { corners: [[x0, y0, z0], [x1, y0, z0], [x1, y0, z1], [x0, y0, z1]], seen: eye[1] < y0, light: -0.05 },
          { corners: [[x0, y1, z0], [x1, y1, z0], [x1, y1, z1], [x0, y1, z1]], seen: eye[1] > y1, light: 0 },
          { corners: [[x0, y0, z1], [x1, y0, z1], [x1, y1, z1], [x0, y1, z1]], seen: eye[2] > z1, light: 0.24 },
          { corners: [[x0, y0, z0], [x1, y0, z0], [x1, y1, z0], [x0, y1, z0]], seen: eye[2] < z0, light: -0.3 },
        ];
        for (const { corners, seen, light } of faces) {
          if (!seen) {
            continue;
          }
          const polygon = corners.map(this.project);
          this.path(polygon);
          pen.fillStyle = lit(base, light + (on ? 0.14 : 0));
          pen.fill();
          pen.strokeStyle = lit(base, light - (on ? 0.45 : 0.28));
          pen.lineWidth = on ? 1.4 : 0.6;
          pen.stroke();
          this.faces.push({ polygon, row, month });
        }
      }
    }
    pen.globalAlpha = 1;
  }

  /// Les noms, au bord du cube qui est le plus près de l'œil. Ils restent
  /// droits et lisibles, quel que soit l'angle.
  private words(ink: { word: string; edge: string; guide: string; line: string; font: string }): void {
    const { pen, deep } = this;
    const data = this.data as CubeData;
    const count = data.rows.length;
    const cell = deep / count;
    const middleX = (month: number): number => (month + 0.5) * this.column;
    const lower = (one: Space, other: Space): boolean => this.project(one).y >= this.project(other).y;
    const front = lower([WIDE / 2, deep, 0], [WIDE / 2, 0, 0]) ? deep : 0;
    const flank = lower([WIDE, deep / 2, 0], [0, deep / 2, 0]) ? WIDE : 0;
    const outY = front === 0 ? -1 : 1;
    const outX = flank === 0 ? -1 : 1;

    // Un nom se lit au pied de sa case. Quand on regarde le cube de face, ses
    // côtés se voient par la tranche : les noms y remontent jusqu'au sol, pour
    // rester en face de leur rangée.
    const eye = this.eye();
    const beyond = (at: number, size: number): number => clamp(Math.max(-at, at - size) / 8, 0, 1);
    const nameZ = data.ground * (1 - beyond(eye[0], WIDE));
    const monthZ = data.ground * (1 - beyond(eye[1], deep));

    // Sous le sol, de fines lignes descendent de chaque case jusqu'à son nom.
    if (data.ground > 0) {
      pen.strokeStyle = ink.line;
      pen.lineWidth = 1;
      for (let month = 0; month < data.months.length; month += 1) {
        this.line([middleX(month), front, data.ground], [middleX(month), front, monthZ]);
      }
      for (let row = 0; row < count; row += 1) {
        this.line([flank, (row + 0.5) * cell, data.ground], [flank, (row + 0.5) * cell, nameZ]);
      }
    }

    // De la barre survolée aux deux bords qui la nomment.
    if (this.hovered !== null) {
      const [x, y] = [middleX(this.hovered.month), (this.hovered.row + 0.5) * cell];
      pen.strokeStyle = ink.guide;
      pen.lineWidth = 1.5;
      pen.setLineDash([5, 4]);
      const { ground } = data;
      this.path(([[x, y, ground], [x, front, ground], [x, front, monthZ]] as Space[]).map(this.project), false);
      pen.stroke();
      this.path(([[x, y, ground], [flank, y, ground], [flank, y, nameZ]] as Space[]).map(this.project), false);
      pen.stroke();
      pen.setLineDash([]);
    }

    const months = data.months.map((word, month) => ({
      word,
      at: this.project([middleX(month), front + outY * 0.5, monthZ]),
      on: this.hovered?.month === month,
      off: false,
    }));
    const names = data.rows.map(({ name, id }, row) => ({
      word: name,
      at: this.project([flank + outX * 0.5, (row + 0.5) * cell, nameZ]),
      on: this.hovered?.row === row || this.focus === id,
      off: this.focus !== null && this.focus !== id,
    }));
    const middle = this.project([WIDE / 2, deep / 2, 0]);
    for (const [words, edge] of [
      [months, this.project([WIDE / 2, front, 0])],
      [names, this.project([flank, deep / 2, 0])],
    ] as const) {
      this.row(words, edge.x - middle.x, ink);
    }

    // Les montants, le long de l'arête la plus à l'écart des noms.
    const corners: [number, number][] = [[0, 0], [WIDE, 0], [WIDE, deep], [0, deep]];
    const byNames = this.project([flank, deep / 2, 0]).x - middle.x;
    const byMonths = this.project([WIDE / 2, front, 0]).x - middle.x;
    const side = (Math.abs(byNames) * 1.3 > Math.abs(byMonths) ? byNames : byMonths) < 0 ? 1 : -1;
    const corner = corners.reduce((best, one) =>
      side * (this.project([...one, 0.5]).x - this.project([...best, 0.5]).x) > 0 ? one : best,
    );
    pen.font = `12px ${ink.font}`;
    pen.textAlign = side > 0 ? "left" : "right";
    pen.textBaseline = "middle";
    pen.fillStyle = ink.edge;
    // Vus de dessus, ils se serrent : il en saute.
    let before = Number.POSITIVE_INFINITY;
    for (const [level, word] of data.ticks) {
      const { x, y } = this.project([...corner, level]);
      if (Math.abs(before - y) < 15) {
        continue;
      }
      before = y;
      pen.fillText(word, x + side * 9, y);
    }
  }

  /// Une rangée de noms le long d'une arête. Trop serrés pour s'écrire à
  /// l'horizontale, ils penchent ; trop serrés encore, il en saute.
  private row(
    words: readonly { word: string; at: Point; on: boolean; off: boolean }[],
    outward: number,
    ink: { word: string; font: string },
  ): void {
    const { pen } = this;
    pen.textBaseline = "middle";
    pen.font = `600 13px ${ink.font}`;
    const longest = Math.max(...words.map(({ word }) => pen.measureText(word).width));
    const [first, last] = [words[0].at, words[words.length - 1].at];
    const gaps = Math.max(1, words.length - 1);
    const [dx, dy] = [Math.abs(last.x - first.x) / gaps, Math.abs(last.y - first.y) / gaps];
    const flat = words.length === 1 || dy >= 14 || dx >= longest + 8;
    const tilted = Math.PI / 5;
    const every = flat ? 1 : Math.max(1, Math.ceil(23 / (dx * Math.sin(tilted) + dy * Math.cos(tilted))));
    const align = Math.abs(outward) < 40 ? "center" : outward < 0 ? "right" : "left";
    words.forEach(({ word, at, on, off }, rank) => {
      if (rank % every !== 0 && !on) {
        return;
      }
      pen.save();
      pen.globalAlpha = off && !on ? 0.35 : 1;
      pen.fillStyle = ink.word;
      pen.font = `${on ? 700 : 400} 13px ${ink.font}`;
      pen.translate(at.x, at.y + (align === "center" ? 9 : 5));
      if (flat) {
        pen.textAlign = align;
      } else {
        pen.textAlign = outward < 0 ? "right" : "left";
        pen.rotate(outward < 0 ? -tilted : tilted);
      }
      pen.fillText(word, 0, 0);
      pen.restore();
    });
  }
}
