// L'info-bulle d'une courbe dessinée par le noyau (Fabrice, 25/12/2026).
//
// **La fenêtre ne calcule rien** : le noyau a glissé dans le dessin, en
// `<metadata>`, chaque point et ses phrases déjà écrites (`loan_charts::hover`).
// Ici, on cherche le point le plus proche du curseur, et on le montre : un
// trait, un rond sur chaque courbe, et la bulle.

/// [y ou rien, couleur, phrase]
type Row = [number | null, string, string];
/// [x, titre, lignes]
type Point = [number, string, Row[]];

interface Hover {
  top: number;
  bottom: number;
  /// La largeur d'une colonne à éclairer ; 0 pour une courbe, qui a son trait.
  band?: number;
  points: Point[];
}

const SVG = "http://www.w3.org/2000/svg";

/// Une bulle, posée sur la fenêtre et non dans la carte, qui la couperait.
export function hiddenBubble(): HTMLElement {
  const bubble = document.createElement("div");
  bubble.className = "chart__bubble chart__bubble--curve";
  bubble.hidden = true;
  document.body.append(bubble);
  return bubble;
}

/// Remplit la bulle : un titre, puis des lignes avec leur pastille. Une
/// couleur vide n'en montre pas.
export function fill(bubble: HTMLElement, title: string, rows: [string, string][]): void {
  const head = document.createElement("div");
  head.className = "chart__bubble-title";
  head.textContent = title;
  bubble.replaceChildren(head);
  for (const [colour, text] of rows) {
    const row = document.createElement("div");
    if (colour !== "") {
      const swatch = document.createElement("span");
      swatch.className = "chart__bubble-swatch";
      swatch.style.backgroundColor = colour;
      row.append(swatch);
    }
    row.append(text);
    bubble.append(row);
  }
}

/// La montre à côté de ce point de l'écran ; de l'autre côté quand la place
/// manque.
export function place(bubble: HTMLElement, x: number, y: number): void {
  bubble.hidden = false;
  const { offsetWidth: width, offsetHeight: height } = bubble;
  const beside = x + 16 + width + 8 > window.innerWidth ? x - width - 16 : x + 16;
  const under = y + 16 + height + 8 > window.innerHeight ? y - height - 16 : y + 16;
  bubble.style.left = `${Math.max(8, beside)}px`;
  bubble.style.top = `${Math.max(8, under)}px`;
}

/// La couleur telle qu'on la voit : un thème sombre éclaircit les dessins,
/// et la pastille doit suivre.
export function shade(svg: SVGSVGElement, colour: string): string {
  if (colour === "") {
    return "";
  }
  const probe = document.createElementNS(SVG, "circle");
  probe.setAttribute("fill", colour);
  svg.append(probe);
  const seen = getComputedStyle(probe).fill;
  probe.remove();
  return seen;
}

/// Suit la souris sur la courbe que porte `holder`. À appeler une fois : le
/// dessin peut être remplacé à chaque calcul, il est relu quand il change.
export function followTheCurve(holder: HTMLElement): void {
  holder.classList.add("chart--hover");
  const bubble = hiddenBubble();

  let drawn: SVGSVGElement | null = null;
  let hover: Hover | null = null;
  let marks: SVGGElement | null = null;

  const hide = (): void => {
    bubble.hidden = true;
    marks?.replaceChildren();
  };

  const read = (): void => {
    const svg = holder.querySelector("svg");
    if (svg === drawn) {
      return;
    }
    drawn = svg;
    const written = svg?.querySelector("metadata[data-hover]")?.textContent;
    hover = written ? (JSON.parse(written) as Hover) : null;
    marks = null;
    if (svg !== null && hover !== null) {
      marks = document.createElementNS(SVG, "g");
      svg.append(marks);
    }
  };

  const show = (event: MouseEvent): void => {
    read();
    const matrix = drawn?.getScreenCTM();
    if (!matrix || hover === null || marks === null || hover.points.length === 0) {
      hide();
      return;
    }
    // Des pixels de l'écran aux coordonnées du dessin, quelle que soit la
    // taille où il est montré.
    const at = new DOMPoint(event.clientX, event.clientY).matrixTransform(matrix.inverse());
    const { points, top, bottom } = hover;
    const [left, right] = [points[0][0], points[points.length - 1][0]];
    const band = hover.band ?? 0;
    const reach = Math.max(6, band / 2);
    if (at.x < left - reach || at.x > right + reach || at.y < top - 10 || at.y > bottom + 10) {
      hide();
      return;
    }
    const [x, title, rows] = points.reduce((best, one) =>
      Math.abs(one[0] - at.x) < Math.abs(best[0] - at.x) ? one : best,
    );

    // Une courbe a son trait ; une colonne s'éclaire.
    const aim = document.createElementNS(SVG, band > 0 ? "rect" : "line");
    aim.setAttribute("class", band > 0 ? "chart__band" : "chart__crosshair");
    const where =
      band > 0
        ? { x: x - band / 2, y: top, width: band, height: bottom - top }
        : { x1: x, x2: x, y1: top, y2: bottom };
    for (const [name, value] of Object.entries(where)) {
      aim.setAttribute(name, String(value));
    }
    marks.replaceChildren(aim);
    for (const [y, colour] of rows) {
      if (y !== null) {
        const dot = document.createElementNS(SVG, "circle");
        for (const [name, value] of Object.entries({ cx: x, cy: y, r: 4.5, fill: colour })) {
          dot.setAttribute(name, String(value));
        }
        dot.setAttribute("class", "chart__dot");
        marks.append(dot);
      }
    }
    const svg = drawn as SVGSVGElement;
    fill(bubble, title, rows.map(([, colour, text]) => [shade(svg, colour), text]));
    place(bubble, event.clientX, event.clientY);
  };

  holder.addEventListener("mousemove", show);
  holder.addEventListener("mouseleave", hide);
  // La page défile sous une souris immobile : la bulle ne dirait plus vrai.
  window.addEventListener("scroll", hide, true);
}

/// Suit la souris sur des marques — les parts d'un anneau, les barres d'un
/// classement. Chacune porte sa bulle en `data-tip` et sa clef en
/// `data-focus` ; cliquer, ou Entrée au clavier, la rend à `pick`.
export function followTheMarks(holder: HTMLElement, pick: (id: number) => void): void {
  const bubble = hiddenBubble();
  const markOf = (event: Event): SVGElement | null =>
    (event.target as Element).closest<SVGElement>("[data-tip]");
  const show = (mark: SVGElement, x: number, y: number): void => {
    const [title, rows] = JSON.parse(mark.dataset.tip ?? "") as [string, [string, string][]];
    const svg = mark.closest("svg") as SVGSVGElement;
    fill(bubble, title, rows.map(([colour, text]) => [shade(svg, colour), text]));
    place(bubble, x, y);
  };
  const hide = (): void => {
    bubble.hidden = true;
  };

  holder.addEventListener("mousemove", (event) => {
    const mark = markOf(event);
    if (mark === null) {
      hide();
    } else {
      show(mark, event.clientX, event.clientY);
    }
  });
  holder.addEventListener("mouseleave", hide);
  holder.addEventListener("click", (event) => {
    const mark = markOf(event);
    if (mark !== null) {
      hide();
      pick(Number(mark.dataset.focus));
    }
  });
  holder.addEventListener("keydown", (event) => {
    const mark = markOf(event);
    if (mark !== null && (event.key === "Enter" || event.key === " ")) {
      event.preventDefault();
      pick(Number(mark.dataset.focus));
    }
  });
  window.addEventListener("scroll", hide, true);
}
