# Radinus — رسائل جانب النواة (Fluent)، بالعربية.
# تملأ تدريجيا كلما نفذت وحدات النواة التي تنتج رسائل موجهة للمستخدم.
# انظر 08_ARCHITECTURE.md §2.1.

# القيمة الحارسة "0 = غير محدد" التي يستخدمها كل ارتباط اختياري بالبيانات
# الأساسية (02_BASE_DE_DONNEES.md §7 القاعدة 2). تظهر في أعلى كل قائمة منسدلة.
# ---------------------------------------------------------------------
# اسم اللغة، مكتوبا بلغته الخاصة.
#
# هذا ما تعرضه قائمة الإعدادات وأداة اختيار اللغة عند التشغيل الأول
# (01_CAHIER_DES_CHARGES.md §3.5: "كل لغة مكتوبة بلغتها الخاصة"). وهو هنا،
# لا في الكود، لأنه المكان الوحيد الذي يمكن أن يكون فيه صحيحا: إضافة لغة
# تعني وضع ملف يعرف كيف يسمي نفسه.
# ---------------------------------------------------------------------
language-name = العربية

nomenclature-unspecified = غير محدد

# يسأل قبل حذف عنصر من البيانات الأساسية ما زالت العمليات تستخدمه
# (02_BASE_DE_DONNEES.md §7 القاعدة 5). منقول حرفيا من مصدر WinDev الأصلي
# (Enreg_Supprimer)، بما في ذلك علامات الترقيم — الصياغة من وضع المؤلف،
# وليست ترجمة.
nomenclature-delete-confirm = تم اكتشاف عمليات (عمليات مصرفية) تحمل خاصية من نوع '{ $label }'. هل تؤكد رغبتك في إعادة تعيين هذه الخاصية؟

# يسأل قبل حذف عنصر من البيانات الأساسية لا يستخدمه شيء. النسخة الأصلية كانت
# تحذف مثل هذا العنصر مباشرة، دون كلمة؛ طلب Fabrice في 25/07/2026 أن يؤكد كل
# حذف — خروج مقصود عن الكود الخاص به، وهو الوحيد في هذه الوحدة.
nomenclature-delete-plain = هل تؤكد حذف "{ $label }"؟

# رفض يظهر عندما يكون العنصر المراد حذفه هو نفسه المعروض في بطاقته. قرار
# Fabrice في 25/07/2026: لا يحذف عنصر من تحت بطاقته المفتوحة — تغلق البطاقة
# أولا، بدل تركها تعرض سجلا لم يعد موجودا.
nomenclature-delete-form-open = بطاقة "{ $label }" مفتوحة. يجب إغلاقها قبل الحذف.

# رفض يظهر عندما يكون الوصف الجاري حفظه يحمله عنصر آخر من البيانات الأساسية
# نفسها (قرار المؤلف، 25/07/2026: لا يجوز أن يحمل عنصران من بيانات أساسية
# واحدة الاسم نفسه — تصنيف عملية تحت واحد من وصفين متطابقين ضرب من الحظ).
# `element` هو الاسم بجنسه الخاص، "فئة"، "طرف مقابل"؛ و`label` هو الوصف
# الموجود، كما هو مخزن، حتى يرى المستخدم ما يقف في الطريق.
nomenclature-duplicate = يوجد بالفعل { $element } بالاسم نفسه: "{ $label }".

# ---------------------------------------------------------------------
# ما تقوله النوافذ عن نفسها.
#
# كل شيء هنا، بما في ذلك ما يتوقف على البيانات الأساسية المعروضة: الجمل
# مكتوبة كاملة، لغة بعد لغة، بدل أن تصنع بتجميع الكلمات والأجناس. التجميع
# الصحيح في الفرنسية خاطئ في اللغة التالية، وينتهي الأمر بالكود وهو يعرف أن
# هناك مؤنثا — وليس ذلك من عمله (قاعدة المؤلف، 25/07/2026: "يعمل البرنامج
# مع Fluent بالفرنسية والإنجليزية منذ البداية").
# ---------------------------------------------------------------------

ui-loading = جاري التحميل…
ui-editing = تعديل.
ui-viewing = عرض.
ui-modified-suffix = — معدل
ui-label-required = الوصف إلزامي.
ui-discard-question = هل تريد إلغاء التعديلات؟
ui-yes = نعم
ui-no = لا
ui-select-record = يرجى تحديد سجل
ui-key-multiselect = CTRL
ui-multiselect-help = معلومة: استخدم نقر الفأرة + مفتاح [{ $modifier }] على الجدول لتحديد عدة عناصر
ui-no-match = لا يوجد وصف مطابق للتصفية.
ui-filter-placeholder = تصفية الأوصاف…
ui-column-label = الوصف
ui-field-label = الوصف
ui-field-budget-line = بند الميزانية
ui-identifier = المعرف
ui-deletion-abandoned = تم التخلي عن الحذف: لم يتغير أي شيء.
ui-unknown-nomenclature = بيانات أساسية غير معروفة:

ui-title-filter = تصفية
ui-title-create = إنشاء
ui-title-update = تعديل التحديد
ui-title-delete = حذف التحديد
ui-title-read = عرض التحديد
ui-title-close = إغلاق
ui-title-save = حفظ
ui-title-add = إضافة
ui-title-modify = تعديل

ui-load-failed = تعذر التحميل:
ui-save-failed = تعذر الحفظ:
ui-read-failed = تعذرت القراءة:
ui-delete-failed = تعذر الحذف:
ui-open-failed = تعذر الفتح:
ui-close-failed = تعذر الإغلاق:

# --- جمل خاصة بكل نوع من البيانات الأساسية ---------------------------

nomenclature-identifier = { $kind ->
    [category] معرف الفئة
    [assignment] معرف التخصيص
    [payment-mode] معرف طريقة الدفع
    [payee] معرف الطرف المقابل
    [project] معرف المشروع
    [budget-line] معرف بند الميزانية
   *[bank] معرف البنك
}

nomenclature-none = { $kind ->
    [category] لا توجد فئات.
    [assignment] لا توجد تخصيصات.
    [payment-mode] لا توجد طرق دفع.
    [payee] لا توجد أطراف مقابلة.
    [project] لا توجد مشاريع.
    [budget-line] لا توجد بنود ميزانية.
   *[bank] لا توجد بنوك.
}

nomenclature-nothing-to-show = { $kind ->
    [category] لا توجد فئات للعرض.
    [assignment] لا توجد تخصيصات للعرض.
    [payment-mode] لا توجد طرق دفع للعرض.
    [payee] لا توجد أطراف مقابلة للعرض.
    [project] لا توجد مشاريع للعرض.
    [budget-line] لا توجد بنود ميزانية للعرض.
   *[bank] لا توجد بنوك للعرض.
}

nomenclature-gone = { $kind ->
    [category] لم تعد هذه الفئة موجودة.
    [assignment] لم يعد هذا التخصيص موجودا.
    [payment-mode] لم تعد طريقة الدفع هذه موجودة.
    [payee] لم يعد هذا الطرف المقابل موجودا.
    [project] لم يعد هذا المشروع موجودا.
    [budget-line] لم يعد بند الميزانية هذا موجودا.
   *[bank] لم يعد هذا البنك موجودا.
}

nomenclature-fresh = { $kind ->
    [category] فئة جديدة.
    [assignment] تخصيص جديد.
    [payment-mode] طريقة دفع جديدة.
    [payee] طرف مقابل جديد.
    [project] مشروع جديد.
    [budget-line] بند ميزانية جديد.
   *[bank] بنك جديد.
}

nomenclature-created = { $kind ->
    [category] تمت إضافة الفئة.
    [assignment] تمت إضافة التخصيص.
    [payment-mode] تمت إضافة طريقة الدفع.
    [payee] تمت إضافة الطرف المقابل.
    [project] تمت إضافة المشروع.
    [budget-line] تمت إضافة بند الميزانية.
   *[bank] تمت إضافة البنك.
}

nomenclature-updated = { $kind ->
    [category] تم تعديل الفئة.
    [assignment] تم تعديل التخصيص.
    [payment-mode] تم تعديل طريقة الدفع.
    [payee] تم تعديل الطرف المقابل.
    [project] تم تعديل المشروع.
    [budget-line] تم تعديل بند الميزانية.
   *[bank] تم تعديل البنك.
}

nomenclature-deleted = { $kind ->
    [category] { $count ->
        [zero] لم يتم حذف أي فئة.
        [one] تم حذف فئة واحدة.
        [two] تم حذف فئتين.
        [few] تم حذف { $count } فئات.
        [many] تم حذف { $count } فئة.
       *[other] تم حذف { $count } فئة.
      }
    [assignment] { $count ->
        [zero] لم يتم حذف أي تخصيص.
        [one] تم حذف تخصيص واحد.
        [two] تم حذف تخصيصين.
        [few] تم حذف { $count } تخصيصات.
        [many] تم حذف { $count } تخصيصا.
       *[other] تم حذف { $count } تخصيص.
      }
    [payment-mode] { $count ->
        [zero] لم يتم حذف أي طريقة دفع.
        [one] تم حذف طريقة دفع واحدة.
        [two] تم حذف طريقتي دفع.
        [few] تم حذف { $count } طرق دفع.
        [many] تم حذف { $count } طريقة دفع.
       *[other] تم حذف { $count } طريقة دفع.
      }
    [payee] { $count ->
        [zero] لم يتم حذف أي طرف مقابل.
        [one] تم حذف طرف مقابل واحد.
        [two] تم حذف طرفين مقابلين.
        [few] تم حذف { $count } أطراف مقابلة.
        [many] تم حذف { $count } طرفا مقابلا.
       *[other] تم حذف { $count } طرف مقابل.
      }
    [project] { $count ->
        [zero] لم يتم حذف أي مشروع.
        [one] تم حذف مشروع واحد.
        [two] تم حذف مشروعين.
        [few] تم حذف { $count } مشاريع.
        [many] تم حذف { $count } مشروعا.
       *[other] تم حذف { $count } مشروع.
      }
    [budget-line] { $count ->
        [zero] لم يتم حذف أي بند ميزانية.
        [one] تم حذف بند ميزانية واحد.
        [two] تم حذف بندي ميزانية.
        [few] تم حذف { $count } بنود ميزانية.
        [many] تم حذف { $count } بند ميزانية.
       *[other] تم حذف { $count } بند ميزانية.
      }
   *[bank] { $count ->
        [zero] لم يتم حذف أي بنك.
        [one] تم حذف بنك واحد.
        [two] تم حذف بنكين.
        [few] تم حذف { $count } بنوك.
        [many] تم حذف { $count } بنكا.
       *[other] تم حذف { $count } بنك.
      }
}

nomenclature-duplicate-name = { $kind ->
    [category] توجد بالفعل فئة بالاسم نفسه: "{ $label }".
    [assignment] يوجد بالفعل تخصيص بالاسم نفسه: "{ $label }".
    [payment-mode] توجد بالفعل طريقة دفع بالاسم نفسه: "{ $label }".
    [payee] يوجد بالفعل طرف مقابل بالاسم نفسه: "{ $label }".
    [project] يوجد بالفعل مشروع بالاسم نفسه: "{ $label }".
    [budget-line] يوجد بالفعل بند ميزانية بالاسم نفسه: "{ $label }".
   *[bank] يوجد بالفعل بنك بالاسم نفسه: "{ $label }".
}

# --- عناوين النوافذ، بلا تشكيل كما في النوافذ الأصلية -----------------

window-list-title = { $kind ->
    [category] قائمة الفئات
    [assignment] قائمة التخصيصات
    [payment-mode] قائمة طرق الدفع
    [payee] قائمة الأطراف المقابلة والتجار
    [project] قائمة المشاريع
    [budget-line] قائمة بنود الميزانية
   *[bank] قائمة البنوك
}

window-form-title = { $kind ->
    [category] بطاقة الفئة
    [assignment] بطاقة التخصيص
    [payment-mode] بطاقة طريقة الدفع
    [payee] بطاقة الطرف المقابل
    [project] بطاقة المشروع
    [budget-line] بطاقة بند الميزانية
   *[bank] بطاقة البنك
}

# --- شريط القوائم (01_CAHIER_DES_CHARGES.md §6) -----------------------

menu-file = ملف
menu-file-import-statements = استيراد كشوف الحسابات البنكية (OFX, CSV, QIF)
menu-file-import-excel = استيراد ملف Excel
menu-file-import-structured = استيراد ملف JSON / XML
menu-file-backup = نسخة احتياطية
menu-file-restore = الاستعادة
menu-file-repair = إصلاح قاعدة البيانات وتحسينها
menu-file-log = عرض السجل
menu-tools-password = حماية قاعدة البيانات بكلمة مرور
menu-file-disconnect = قطع الاتصال بقاعدة البيانات الحالية
menu-file-quit = خروج

menu-accounts = الحسابات
menu-accounts-manage = إدارة الحسابات المصرفية
menu-accounts-balances = عرض أرصدة حساباتك
menu-accounts-operations = إدارة عمليات حساب
menu-accounts-quick-classify = التصنيف السريع للعمليات
menu-accounts-duplicates = مساعد البحث عن العمليات المكررة
menu-accounts-recurring = إدارة العمليات المتكررة
menu-accounts-transfer = تحويل مبلغ بين حسابين
menu-accounts-checkbooks = إدارة دفاتر الشيكات

menu-statistics = الإحصائيات
menu-statistics-balance-chart = الرسم البياني لتطور الرصيد
menu-statistics-balance-analysis = تحليل تطور الرصيد
menu-statistics-by-category = إحصائيات حسب الفئات
menu-statistics-by-assignment = إحصائيات حسب التخصيصات
menu-statistics-by-budget-line = إحصائيات حسب بنود الميزانية
menu-statistics-by-payment-mode = إحصائيات حسب طرق الدفع
menu-statistics-by-payee = إحصائيات حسب الأطراف المقابلة والتجار
menu-statistics-by-project = إحصائيات حسب المشاريع
menu-statistics-by-verification = إحصائيات حسب التحقق
menu-statistics-dashboard = لوحة معلومات العمليات
menu-statistics-crossed-balance = الميزان المتقاطع

menu-budget = الميزانية
menu-budget-entry = إدخال الميزانية
menu-budget-control = مراقبة الميزانية

menu-nomenclatures = البيانات الأساسية
menu-nomenclature = { $kind ->
    [category] الفئات
    [assignment] التخصيصات
    [payment-mode] طرق الدفع
    [payee] الأطراف المقابلة والتجار
    [project] المشاريع
    [budget-line] بنود الميزانية
   *[bank] البنوك
}
menu-nomenclatures-templates = قوالب العمليات

# Le menu Outils (Fabrice, 09/10/2026), entre Nomenclatures et Paramètres.
menu-tools = أدوات
menu-settings = الإعدادات
menu-settings-about-author = حول المؤلف
menu-settings-about-radinus = حول Radinus
menu-settings-licence = رخصة الاستخدام

menu-misc = متفرقات
menu-misc-calculator = آلة حاسبة
menu-misc-website = الانتقال إلى موقع Radinus
menu-misc-updates = البحث عن تحديثات
menu-misc-database-folder = الوصول إلى المجلد الذي يحتوي قاعدة البيانات

# L'avertissement posé devant ce dossier (Fabrice, 08/08/2026) : « un
# utilisateur ignorant peut faire des bêtises ». La question est posée
# avant l'ouverture, jamais après.
database-folder-warning-title = فتح مجلد قاعدة البيانات
database-folder-warning =
    يحتوي هذا المجلد على جميع بياناتك. إعادة تسمية ملف أو نقله أو حذفه قد يفقدك حساباتك أو يتلفها أو يمنع Radinus من العمل.
    هل تريد فتحه فعلاً؟
menu-misc-application-folder = الوصول إلى المجلد الذي يحتوي التطبيق
menu-misc-attachments-folder = الوصول إلى المجلد الذي يحتوي على المرفقات
# --- « Gestion des pièces jointes » (08/08/2026) -------------------------
#
# La fenêtre montre les pièces de toutes les opérations, plus les fichiers
# du dossier que la base ne réclame pas. Les cinq états ne sont pas trois :
# un fichier disparu, un fichier modifié et un fichier qu'on ne sait pas
# juger ne se traitent pas de la même façon.
menu-settings-attachments = إدارة المرفقات
window-attachments-manager-title = إدارة المرفقات
attachments-column-document = مستند
attachments-column-size = الحجم
attachments-column-added = أُضيف في
attachments-column-state = الحالة
attachments-state-intact = سليم
attachments-state-altered = تغيّر منذ ذلك الحين
attachments-state-missing = الملف مفقود
attachments-state-unknown = غير قابل للتحقق
attachments-state-orphan = يتيم
attachments-no-operation = لا عملية
attachments-orphan-remove-question = هذا الملف غير مرتبط بأي عملية. هل تنقله إلى سلة المهملات؟
attachments-manager-help = انقر نقرًا مزدوجًا على سطر لفتح المستند.

# Les deux entrées du clic droit. « Afficher l'opération » n'apparaît pas
# sur un orphelin — il n'appartient à aucune opération — et « Révéler »
# disparaît quand le fichier n'est plus sur le disque.
attachments-show-operation = عرض العملية
attachments-reveal = إظهار في مدير الملفات
attachments-manager-summary = { $count } مرفقات، { $size } إجمالاً.
attachments-disk-name = الاسم على القرص: { $name }

# L'avertissement du dossier des pièces jointes (Fabrice, 08/08/2026).
# Le danger n'y est pas le même que pour la base : on ne perd pas des
# comptes, on casse un lien — l'opération annonce une pièce qui ne
# s'ouvre plus. C'est ce que dit la phrase, plutôt que « ne faites pas
# n'importe quoi ».
attachments-folder-warning-title = فتح مجلد المرفقات
attachments-folder-warning =
    يحتوي هذا المجلد على الملفات التي أرفقتها بعملياتك. يحفظها Radinus باسم يختاره بنفسه: إعادة تسمية ملف أو نقله أو حذفه لا يفصله عن العملية، التي ستظل تعلن عنه ولن يُفتح بعد ذلك.
    هل تريد فتحه فعلاً؟

# ---------------------------------------------------------------------
# الحسابات المصرفية — F04, F06, F07, F08.
# أخطاء الطباعة في الإصدار 1.9.3 ("Bank Identifier Code"، "Solde
# initial prevu"، "Est Cloturé"، المسافة قبل قوس IBAN) تم تصحيحها:
# قرار Fabrice بتاريخ 25/07/2026.
# ---------------------------------------------------------------------

window-accounts-title = إدارة الحسابات المصرفية
window-accounts-select-title = قائمة الحسابات
window-balances-title = أرصدة حساباتك
window-account-title = بطاقة الحساب

accounts-none = لا يوجد أي حساب.
accounts-nothing-to-show = لا يوجد أي حساب للعرض.
accounts-gone = هذا الحساب لم يعد موجودًا.
accounts-fresh = حساب جديد.
accounts-created = تمت إضافة الحساب.
accounts-updated = تم تعديل الحساب.
accounts-deleted = { $count ->
    [zero] لم يتم حذف أي حساب.
    [one] تم حذف حساب واحد.
    [two] تم حذف حسابين.
    [few] تم حذف { $count } حسابات.
    [many] تم حذف { $count } حسابًا.
   *[other] تم حذف { $count } حساب.
}
accounts-duplicate-name = يوجد بالفعل حساب بنفس الاسم: "{ $label }".
accounts-multiselect-help = معلومة: استخدم نقر الفأرة + مفتاح [{ $modifier }] على الجدول لتحديد عدة حسابات
accounts-select-question = على أي حسابات مصرفية يجب أن تستند الإحصائيات؟

accounts-column-label = الوصف
accounts-column-bank = البنك
accounts-column-type = نوع الحساب
accounts-column-number = رقم الحساب
accounts-column-account = الحساب
accounts-column-bank-balance = في البنك
accounts-column-real-balance = الفعلي
accounts-column-final-balance = النهائي
accounts-total = الإجمالي

# حذف حساب يستلزم حذف عملياته: هذا هو الموضع الوحيد في البرنامج الذي
# يؤدي فيه الحذف إلى إتلاف السجل التاريخي.
accounts-delete-plain = هل تؤكد حذف الحساب "{ $label }"؟
accounts-delete-with-operations = يحتوي الحساب "{ $label }" على { $count } عملية، وسيتم حذفها معه. هل تؤكد الحذف؟
accounts-delete-form-open = بطاقة الحساب "{ $label }" مفتوحة. أغلقها قبل الحذف.

account-group-bank = معلومات الحساب والبنك
account-group-holder = صاحب الحساب
account-group-rib = البيانات المصرفية (RIB)
account-group-activity = النشاط
account-group-balances = الأرصدة

account-field-label = اسم الحساب
account-field-bank = البنك
account-field-type = نوع الحساب
account-field-branch-address = عنوان الفرع المصرفي
account-field-holder-name = الاسم
account-field-holder-address = العنوان
account-field-rib-bank = المؤسسة
account-field-rib-branch = رمز الفرع
account-field-rib-number = رقم الحساب
account-field-rib-key = مفتاح RIB
account-field-bic = BIC (Bank Identifier Code)
account-field-iban = IBAN (International Bank Account Number)
account-field-opening-date = تاريخ الفتح
account-field-closing-date = تاريخ الإغلاق
account-field-closed = مغلق
account-field-opening-pointed = الرصيد الافتتاحي المطابق
account-field-opening-committed = الرصيد الافتتاحي المحجوز
account-field-opening-planned = الرصيد الافتتاحي المخطط

account-label-required = اسم الحساب إلزامي.
account-iban-invalid = رقم IBAN هذا غير صالح: تحقق من رقم التحقق.
# السطر الأزرق في أسفل البطاقة، حرفيًا كما في 1.9.3 — المبالغ وحدها صارت
# تتبع التنسيق الفرنسي المستعمل في بقية الحقول.
account-control-line = الرصيد الافتتاحي المطابق ({ $opening }) + إجمالي العمليات ({ $operations }) = الرصيد البنكي الحالي: { $balance }.

amount-not-readable = "{ $field }" لا يحتوي على مبلغ صالح.

ui-thousands-separator = ,
ui-decimal-separator = .

# --- قائمة العمليات (F02) --------------------------------------------

window-operations-title = قائمة عمليات الحساب: { $account }

operations-none = لا توجد عمليات في هذه الفترة.
operations-bad-period = حدود الفترة ليست تواريخ صالحة.
operations-from = تاريخ البداية
operations-to = تاريخ النهاية
operations-delete-confirm = { $count ->
    [zero] هل تؤكد حذف الصفوف المحددة؟ العمليات الفرعية للعمليات المحددة تُحذف معها.
    [one] هل تؤكد حذف هذه العملية؟
    [two] هل تؤكد حذف هذين الصفين؟ العمليات الفرعية للعمليات المحددة تُحذف معها.
    [few] هل تؤكد حذف { $count } صفوف؟ العمليات الفرعية للعمليات المحددة تُحذف معها.
    [many] هل تؤكد حذف { $count } صفًا؟ العمليات الفرعية للعمليات المحددة تُحذف معها.
   *[other] هل تؤكد حذف { $count } صف؟ العمليات الفرعية للعمليات المحددة تُحذف معها.
}
operations-deleted = { $count ->
    [zero] لم يتم حذف أي عملية.
    [one] تم حذف عملية واحدة.
    [two] تم حذف عمليتين.
    [few] تم حذف { $count } عمليات.
    [many] تم حذف { $count } عملية.
   *[other] تم حذف { $count } عملية.
}
operations-selection-total = المبلغ الإجمالي للعمليات المحددة: { $amount }

operations-column-date = التاريخ
operations-column-clearing-date = تاريخ المطابقة
operations-column-status = حالة العملية
operation-status-pointed = مطابقة
operation-status-committed = محجوزة
operation-status-planned = مخططة
operations-column-verification = التحقق
operation-verification-to-verify = للتحقق
operation-verification-verified = تم التحقق
operation-verification-doubtful = مشكوك فيها
operation-verification-disputed = معترض عليها
operations-column-label = الوصف
operations-column-reference = مرجع الدفع
operations-column-category = الفئة
operations-column-assignment = التخصيص
operations-column-payment-mode = الطريقة
operations-column-payee = الطرف المقابل
operations-column-project = المشاريع
operations-column-month = الشهر
operations-column-debit = مدين
operations-column-credit = دائن
operations-column-balance = الرصيد
operations-column-comments = ملاحظات
operations-column-attachments = المرفقات
operations-column-check = رقم الشيك

operations-foot-debit = مدين:
operations-foot-credit = دائن:
operations-foot-total = الإجمالي:
operations-foot-bank = الرصيد البنكي:
operations-foot-real = الرصيد الفعلي:
operations-foot-final = الرصيد النهائي:

operations-menu-export = تصدير
operations-menu-print = طباعة
operations-menu-filter = تصفية
operations-menu-period = الفترة
operations-menu-misc = متفرقات

operations-title-point = مطابقة التحديد
operations-title-sub = إضافة عملية فرعية
operations-title-duplicate = نسخ التحديد
operations-not-yet = هذه الشاشة غير موجودة بعد: ستأتي لاحقًا في الخطة.

accounts-choose-question = على أي حساب تريد العمل؟
ui-title-select = اختيار التحديد

month-january = يناير
month-february = فبراير
month-march = مارس
month-april = أبريل
month-may = مايو
month-june = يونيو
month-july = يوليو
month-august = أغسطس
month-september = سبتمبر
month-october = أكتوبر
month-november = نوفمبر
month-december = ديسمبر

operations-period-year = السنة الحالية

# --- قائمة الفترة في F02 ---------------------------------------------
# تسعة مدخلات، منها اثنان يفتحان قائمة فرعية بالأشهر الاثني عشر. كل مدخل
# يقوم بشيء واحد: استنتاج تاريخ بداية وتاريخ نهاية، تعيدهما النافذة إلى
# حقليها (طلب Fabrice، 25/07/2026).

period-all = الكل
period-last-year = السنة الماضية
period-this-year = السنة الحالية
period-whole-year = السنة كاملة
period-last-month = الشهر الماضي
period-this-month = الشهر الحالي
period-last-week = الأسبوع الماضي
period-this-week = الأسبوع الحالي
period-yesterday = أمس
period-today = اليوم

# --- قائمة التصفية في F02 ----------------------------------------------
# تصفية الصفوف حسب نوع العملية (طلب من Fabrice، 25/07/2026). الحالات الثلاث
# هي حالات قاعدة البيانات: 1 مطابق، 2 محجوز، 3 مخطط
# (02_BASE_DE_DONNEES.md §5.2).

filter-all = جميع العمليات
filter-pointed = العمليات المطابقة فقط
filter-committed = العمليات المحجوزة فقط
filter-planned = العمليات المخططة فقط
filter-by-status = تصفية حسب الحالة
filter-by-verification = تصفية حسب التحقق
filter-show-all = عرض الكل

# --- بطاقة العملية (F03) -------------------------------------------
# العناوين هي عناوين لقطة الشاشة "Fiche operation transaction.png"، مع تصحيح
# الأخطاء المطبعية الواردة في الأصل (بإذن من Fabrice، 25/07/2026: "الأخطاء
# المطبعية تصححها"): "Libelle" تصبح "Libellé"، "Categorie" تصبح "Catégorie"،
# "Statut Operation" تصبح "Statut opération".

window-operation-title = عملية الحساب: { $account }

operation-menu-identification = التعريف
operation-menu-options = خيارات
operation-fitid-edit = تعديل معرف FITID…
operation-fitid-delete = حذف معرف FITID
operation-fitid-question = معرف FITID لهذه العملية:
operation-fitid-delete-question = هل تريد حذف معرف FITID لهذه العملية؟
operation-fitid-written = تم حفظ معرف FITID.
operation-fitid-removed = تم حذف معرف FITID.

operation-group-identification = تعريف العملية
operation-group-amount = مبلغ العملية
operation-group-status = حالة العملية
operation-group-classification = تصنيف العملية لحساب الإحصائيات
operation-group-check = الشيك المرتبط بالعملية
operation-group-comment = تعليق

operation-field-label = الوصف
operation-field-reference = مرجع الدفع
operation-field-date = التاريخ
operation-field-direction = نوع العملية:
operation-field-amount = المبلغ
operation-field-status = حالة العملية
operation-field-clearing-date = تاريخ المطابقة
operation-field-verification = التحقق
operation-field-category = الفئة
operation-field-assignment = التخصيص
operation-field-payment-mode = الطريقة
operation-field-payee = الطرف المقابل
operation-field-project = المشروع
operation-field-check = ربط بشيك

operation-direction-debit = مدين
operation-direction-credit = دائن

operation-check-info = معلومات.
operation-check-link = ربط
operation-check-unlink = حذف

operation-fresh = عملية جديدة.
operation-created = تمت إضافة العملية.
operation-updated = تم تعديل العملية.
operation-gone = هذه العملية لم تعد موجودة.
operation-nothing-to-show = لا توجد عملية للعرض.
operation-label-required = وصف العملية إلزامي.
operation-date-required = تاريخ العملية إلزامي.
operation-clearing-date-invalid = تاريخ المطابقة ليس تاريخًا صالحًا.
operation-clearing-date-required = يجب أن تحمل العملية المؤشَّرة تاريخ تأشير إلزاميًا.
operation-clearing-date-question =
    يجب أن تحمل العملية المؤشَّرة تاريخ تأشير إلزاميًا.
    هل تريد الحفظ بتاريخ العملية، { $date }؟
operation-is-a-sub = هذا الصف عملية فرعية: يتم تعديله من بطاقته الخاصة.
operation-delete-form-open = بطاقة "{ $label }" مفتوحة. يجب إغلاقها قبل الحذف.

operation-attachments = { $count ->
    [0] لا توجد مرفقات
    [one] مرفق واحد
    [two] مرفقان
    [few] { $count } مرفقات
    [many] { $count } مرفقًا
   *[other] { $count } مرفق
}

operation-title-comment = تعليق العملية
operation-title-sub = إنشاء عملية فرعية
operation-title-template = قوالب العمليات
operation-title-attachment = المرفقات

# --- بطاقة العملية الفرعية (F04) --------------------------------------
# نسخة مختصرة من F03: لا طريقة دفع، ولا حالة، ولا تاريخ — العملية الفرعية
# ترثها من العملية الأم (`Maj_ProprieteSousOp`، أكده Fabrice في 26/07/2026:
# "في العملية الفرعية، بما أنها المكمل، لا يمكن المساس بطريقة الدفع، فذلك
# سيكون غير منطقي").

window-sub-operation-title = بطاقة العملية الفرعية

sub-operation-group-amount = مبلغ العملية الفرعية
sub-operation-field-label = الاسم
sub-operation-fresh = عملية فرعية جديدة.
sub-operation-created = تمت إضافة العملية الفرعية.
sub-operation-updated = تم تعديل العملية الفرعية.
sub-operation-gone = هذه العملية الفرعية لم تعد موجودة.
sub-operation-nothing-to-show = لا توجد عملية فرعية للعرض.
sub-operation-label-required = اسم العملية الفرعية إلزامي.
sub-operation-parent-gone = العملية المراد توزيعها لم تعد موجودة.
# ما تقوله البطاقة عندما تعرض المكمل. وهو غير محمي: يمكن تعديله، لكن يجب
# معرفة ما يترتب على ذلك (قرار من Fabrice، 26/07/2026).
sub-operation-is-the-complement = هذا هو المكمل: ما تبقى لتوزيعه. تغيير اسمه أو تغيير مبلغه يجعله عملية فرعية عادية.
sub-operation-of = توزيع "{ $label }" ({ $amount })

operations-pointed = { $count ->
    [0] لا توجد عملية للمطابقة: التحديد مطابق بالفعل.
    [zero] لم تتم مطابقة أي عملية.
    [one] تمت مطابقة عملية واحدة.
    [two] تمت مطابقة عمليتين.
    [few] تمت مطابقة { $count } عمليات.
    [many] تمت مطابقة { $count } عملية.
   *[other] تمت مطابقة { $count } عملية.
}
operations-select-one = يرجى اختيار عملية واحدة فقط.

# --- النسخ وعرض العمليات الفرعية (F02) ---------------
# النسخ يفتح بطاقة معبأة مسبقًا يؤكدها المستخدم بنفسه (قرار من Fabrice،
# 26/07/2026): لا يُكتب شيء ما دام لم يحفظ، ويمكنه تصحيح التاريخ أو المبلغ
# قبل ذلك.

operation-copy = نسخة بانتظار الحفظ: لم يتم إنشاء أي شيء بعد.
operations-show-children = إظهار جميع العمليات الفرعية
operations-hide-children = إخفاء جميع العمليات الفرعية
operations-view-by-group = العرض حسب المجموعات وفق الترتيب
operations-view-group-on = تفعيل
operations-view-group-off = إيقاف
operations-view-group-fold-all = طيّ الكل
operations-view-group-unfold-all = توسيع الكل
operations-view-group-unavailable = (غير متاح في العرض حسب المجموعات)
operations-view-group-active = العرض حسب المجموعات: لا تظهر العمليات الفرعية في هذا الوضع.
operations-view-group-pick-column = انقر على عنوان عمود قابل للتجميع (التاريخ، الفئة، الطرف المقابل…) للتجميع.
operations-group-empty = (فارغ)
operations-group-total = الإجمالي
operations-recurring-from = إنشاء عملية دورية انطلاقًا من هذه العملية

# --- تأكيد ثانٍ لحذف خطير ---------------------
# حذف حساب مصرفي يحذف معه كل سجله: زر نعم/لا يُنقر دون قراءة، لذلك نطلب كتابة
# الكلمة (قرار من Fabrice، 26/07/2026). الكلمة هي كلمة القاموس — "نعم" هنا،
# "Yes" بالإنجليزية — فلا شيء يُترجم هنا مرتين.

accounts-delete-second-question = هذا الحذف نهائي ويحذف معه كل سجل الحساب. اكتب "{ $word }" لتأكيده.

# --- F20-F24 — الإحصائيات الست -----------------------------------
# قالب مشترك، موزع على ستة محاور. تلك التي حسب الفئات كانت النموذج وقد أقرها
# Fabrice في 26/07/2026 قبل أن توجد الخمس الأخرى — أسماء الأعمدة هي أسماء
# الأصل.

window-statistics-title = { $kind ->
    [assignment] إحصائيات حسب التخصيص
    [budget-line] إحصائيات حسب بند الميزانية
    [payment-mode] إحصائيات حسب طريقة الدفع
    [payee] إحصائيات حسب الطرف المقابل والتاجر
    [project] إحصائيات حسب المشروع
    [verification] إحصائيات حسب التحقق
   *[category] إحصائيات حسب الفئة
}

statistics-axis-column = { $kind ->
    [assignment] التخصيص
    [budget-line] بند الميزانية
    [payment-mode] طريقة الدفع
    [payee] الطرف المقابل
    [project] المشاريع
    [verification] التحقق
   *[category] اسم الفئة
}

statistics-unclassified = { $kind ->
    [assignment] بدون تخصيص
    [budget-line] بدون بند ميزانية
    [payment-mode] بدون طريقة دفع
    [payee] بدون طرف مقابل
    [project] بدون مشروع
    [verification] للتحقق
   *[category] بدون فئة
}
statistics-total = الإجمالي
statistics-sum = المجموع
statistics-cumulative = التراكمي

# المفاتيح الخمسة في الشريط. الوصف يتبدل بين ON وOFF، كما في الأصل: المفتاح
# نفسه هو الذي يقول أين هو.
statistics-switch-pointed = العمليات المطابقة { $state }
statistics-switch-committed = العمليات المحجوزة { $state }
statistics-switch-planned = العمليات المخططة { $state }
statistics-switch-debits = مبالغ المدين { $state }
statistics-switch-credits = مبالغ الدائن { $state }
statistics-switch-on = ON
statistics-switch-off = OFF

statistics-no-account = لم يتم اختيار أي حساب: الإحصائية لا تشمل شيئًا.
statistics-no-data = لا توجد عملية في هذه السنة للحسابات المختارة.
statistics-detail-empty = انقر على خانة رقمية لعرض العمليات التي تعدها.
statistics-detail-none = لا توجد عملية خلف هذه الخانة.
statistics-accounts = { $count ->
    [zero] لا يوجد حساب
    [one] حساب واحد
    [two] حسابان
    [few] { $count } حسابات
    [many] { $count } حسابًا
   *[other] { $count } حساب
}
statistics-year-next = السنة التالية
statistics-year-previous = السنة السابقة

statistics-column-date = التاريخ
statistics-column-clearing-date = تاريخ المطابقة
statistics-column-label = الوصف
statistics-column-amount = المبلغ
statistics-column-comments = التعليقات

accounts-stats-multiselect-help = معلومة: استخدم نقر الفأرة + مفتاح [{ $modifier }] على الجدول لاختيار عدة حسابات

# سنة الإحصائيات: ينقر عليها وتُكتب سنة. الحدود هي حدود "الكل" في قائمة
# الفترة — سنة Radinus عدد صحيح بين 1950 و2550 (Fabrice، 26/07/2026).
statistics-year-question = على أي سنة تريد العمل؟ Radinus يمتد من { $first } إلى { $last }.
statistics-year-choose = اختيار السنة

# --- F27, le bilan croisé (Fabrice, 25/08/2026) ---------------------
# Les catégories en lignes, les affectations en colonnes, sur un mois.
# Tout le reste de son vocabulaire est celui des statistiques : Total,
# Somme, les interrupteurs, « Sans … », les colonnes du détail.
window-crossed-balance-title = الميزان المتقاطع
crossed-balance-window-name = الميزان المتقاطع
crossed-balance-column = الفئة
crossed-balance-no-data = لا توجد عملية في هذا الشهر للحسابات المختارة.
crossed-balance-month-question = على أي شهر تريد العمل؟ رقم بين { $first } و{ $last }.
crossed-balance-month-choose = اختيار الشهر
crossed-balance-next = الشهر التالي
crossed-balance-previous = الشهر السابق

# --- تصدير الجداول (النقر الأيمن) ---------------------------------
# وظيفة تخص الجدول، لا النافذة: كل القوائم تملكها.

export-to-excel = تصدير إلى Excel (.xlsx)
export-to-word = تصدير إلى Word (.docx)
export-to-tsv = تصدير إلى TSV (.tsv)
export-to-ini = تصدير إلى INI (.ini)
export-to-toml = تصدير إلى TOML (.toml)
export-to-yaml = تصدير إلى YAML (.yaml)
export-to-ofx = تصدير إلى OFX (.ofx)
export-to-qif = تصدير إلى QIF (.qif)
export-to-ods = تصدير إلى LibreOffice Calc (.ods)
export-to-csv = تصدير إلى CSV (.csv)
export-to-xml = تصدير إلى XML (.xml)
# قائمة التصدير في نافذة الإحصائيات: علامة تبويب لكل سنة، باسم AN_2026.
# السنوات الفارغة — بحسب المفاتيح الموضوعة — ليست فيها.
export-menu = تصدير
export-to = تصدير إلى
# Copying from a table (Fabrice, 07/10/2026): the two entries at the head of
# the right-click menu, and what is said when the clipboard refuses.
copy-cell = نسخ الخانة
copy-rows = نسخ الصفوف المحددة
copy-failed = تعذّر النسخ إلى الحافظة.
export-all-years-excel = تصدير جميع السنوات إلى Excel
export-all-years-ods = تصدير جميع السنوات إلى LibreOffice Calc
export-all-months-excel = تصدير كل أشهر السنة المعروضة إلى Excel
export-all-months-ods = تصدير كل أشهر السنة المعروضة إلى LibreOffice Calc
export-no-year = لا توجد سنة تحمل عمليات: لا شيء للتصدير.
export-years-done = تم تصدير { $years } سنوات إلى "{ $file }".
export-to-json = تصدير إلى JSON (.json)
export-done = تم التصدير إلى "{ $file }".
export-failed = التصدير غير ممكن: { $reason }
export-nothing = لا يوجد شيء للتصدير.
export-context = { $window } — { $detail }
statistics-window-name = { $kind ->
    [assignment] إحصائيات حسب التخصيص
    [budget-line] إحصائيات حسب بند الميزانية
    [payment-mode] إحصائيات حسب طريقة الدفع
    [payee] إحصائيات حسب الطرف المقابل والتاجر
    [project] إحصائيات حسب المشروع
    [verification] إحصائيات حسب التحقق
   *[category] إحصائيات حسب الفئة
}
statistics-detail-name = تفاصيل الإحصائيات

# --- F19 — لوحة المعلومات --------------------------------------------
# فترة وثلاثة مفاتيح؛ حلقتان لكل بند ميزانية؛ ثلاثة أرقام كبيرة.
# ألوان القطاعات هي ألوان الأصل، المأخوذة من لقطة شاشة Fabrice.

window-dashboard-title = لوحة المعلومات
dashboard-menu-period = الفترة
dashboard-menu-misc = متنوعات
dashboard-from = تاريخ البداية:
dashboard-to = تاريخ النهاية:
dashboard-switch-pointed = تضمين العمليات المطابقة
dashboard-switch-committed = تضمين العمليات المحجوزة
dashboard-switch-planned = تضمين العمليات المخططة
dashboard-spending = النفقات
dashboard-earning = الإيرادات
dashboard-debits = مجموع العمليات المدينة
dashboard-credits = مجموع العمليات الدائنة
dashboard-balance = الحصيلة
dashboard-unclassified = بدون بند ميزانية
dashboard-nothing = لا توجد عمليات في هذه الفترة.
dashboard-no-account = لم يتم اختيار أي حساب: لوحة المعلومات لا تستند إلى شيء.
dashboard-enlarge = فتح بحجم كبير

# --- F25 — تطور الرصيد ------------------------------------------
# رسم بياني لكل حساب مختار، إضافة إلى رسم المجموع — الذي لا يوجد إلا
# ابتداء من حسابين (قاعدة Fabrice، 26/07/2026). الرسوم على شكل
# درجات: يحتفظ الرصيد بقيمته حتى العملية التالية.

window-curve-title = تطور الرصيد
curve-heading = تطور الرصيد يوميا
curve-menu-period = الفترة
curve-total = المجموع
curve-from = تاريخ البداية:
curve-to = تاريخ النهاية:
curve-axis-balance = رصيد
curve-nothing = لم يتم اختيار أي حساب: لا يوجد رسم بياني لرسمه.
curve-empty = لا توجد عمليات في هذه الفترة.

# F40 — « Analyse Évolution du solde » (Fabrice, 05/10/2026): the chart of F25,
# on which one drags a zone, and under it the operations of that zone. The
# chart's own words are F25's (curve-*); these are the summary of the zone.
window-analysis-title = تحليل تطور الرصيد
analysis-heading = تحليل تطور الرصيد
analysis-hint = اسحب على الرسم البياني مع الضغط على زر الفأرة لعرض عمليات تلك الفترة.
analysis-zone = المنطقة:
analysis-opening = الرصيد في البداية:
analysis-closing = الرصيد في النهاية:
analysis-variation = التغيّر:
analysis-detail-name = تحليل الرصيد
analysis-detail-none = لا توجد عملية في هذه المنطقة.

# --- F05 — التصنيف السريع للعمليات ------------------------
# النافذة التي يتم فيها التصنيف **بالجملة**: يتم تحديد صفوف، والإشارة
# إلى الخصائص المراد تغييرها، ثم تطبيقها دفعة واحدة — في الذاكرة.
# لا يكتب شيء ما لم يتم الحفظ، والحفظ لا يكتب إلا ما يختلف عما تمت
# قراءته (قواعد Fabrice، 27/07/2026).

window-quick-classification-title = التصنيف السريع للعمليات: { $account }
window-duplicates-title-1 = مساعد البحث عن العمليات المكررة: { $account } (الخطوة 1/2)
window-duplicates-title-2 = مساعد البحث عن العمليات المكررة: { $account } (الخطوة 2/2)
quick-dates-title = تاريخا بداية ونهاية القائمة.
quick-from = تاريخ البداية
quick-to = تاريخ النهاية
quick-menu-period = الفترة
quick-change-title = تغيير خصائص التحديد إلى:
quick-check-category = الفئة
quick-check-assignment = التخصيص
quick-check-payment-mode = الطريقة
quick-check-payee = الطرف المقابل
quick-check-project = المشروع
quick-check-status = الحالة
quick-check-verification = التحقق
quick-column-date = التاريخ
quick-column-label = الوصف
quick-column-amount = المبلغ
quick-column-category = الفئة
quick-column-assignment = التخصيص
quick-column-payment-mode = طريقة الدفع
quick-column-payee = الطرف المقابل
quick-column-project = المشاريع
quick-column-status = الحالة
quick-column-verification = التحقق
# على جهاز Mac، مفتاح Ctrl + النقر هو نقر أيمن: المفتاح الذي يضيف إلى
# التحديد هناك هو ⌘، وعلى المساعدة أن تذكر المفتاح الذي يعمل فعلا.
quick-multiselect-help = معلومة: استخدم نقرة الفأرة + مفتاح [{ $modifier }] على الجدول لتحديد عدة عناصر
quick-none = لا توجد عمليات في هذه الفترة.
quick-select-lines = حدد صفا واحدا على الأقل، وأشر إلى خاصية واحدة على الأقل.
quick-applied = { $count ->
    [0] لم يتغير شيء: هذه الصفوف تحمل هذا التصنيف من قبل.
    [one] تم تصنيف صف واحد. لم يتم حفظ أي شيء بعد.
    [two] تم تصنيف صفين. لم يتم حفظ أي شيء بعد.
    [few] تم تصنيف { $count } صفوف. لم يتم حفظ أي شيء بعد.
    [many] تم تصنيف { $count } صفا. لم يتم حفظ أي شيء بعد.
   *[other] تم تصنيف { $count } صف. لم يتم حفظ أي شيء بعد.
}
quick-pending = { $count ->
    [0] لا توجد تعديلات في الانتظار.
    [one] تم تعديل صف واحد، غير محفوظ.
    [two] تم تعديل صفين، غير محفوظين.
    [few] تم تعديل { $count } صفوف، غير محفوظة.
    [many] تم تعديل { $count } صفا، غير محفوظة.
   *[other] تم تعديل { $count } صف، غير محفوظة.
}
quick-save-question = { $count ->
    [zero] حفظ التعديلات في الانتظار؟
    [one] حفظ التعديل في الانتظار؟
    [two] حفظ التعديلين في الانتظار؟
    [few] حفظ { $count } تعديلات في الانتظار؟
    [many] حفظ { $count } تعديلا في الانتظار؟
   *[other] حفظ { $count } تعديل في الانتظار؟
}
quick-saved = { $count ->
    [0] لم يكن هناك ما يستوجب الحفظ.
    [one] تم حفظ صف واحد.
    [two] تم حفظ صفين.
    [few] تم حفظ { $count } صفوف.
    [many] تم حفظ { $count } صفا.
   *[other] تم حفظ { $count } صف.
}
quick-nothing-to-save = لا توجد تعديلات في الانتظار.
quick-leave-question = هناك تعديلات غير محفوظة. ماذا تريد أن تفعل؟
quick-leave-save = حفظ وخروج
quick-leave-discard = تجاهل وخروج
quick-leave-stay = البقاء
quick-title-apply = تطبيق على الصفوف المحددة ( في الذاكرة )
quick-title-save = الحفظ على القرص

# --- F17 / F18 — استيراد كشف حساب بنكي ----------------------
# يتم اختيار حساب، وفتح ملف OFX — الذي يبقى في الذاكرة —، فتظهر
# الصفوف التي تعرفها قاعدة البيانات من قبل بألوان باهتة، والأيقونة
# الثالثة تدمجها: بالجملة إذا تم اختيار عدة صفوف، وصفا صفا عبر بطاقة
# المطابقة في غير ذلك (طريقة عمل Fabrice، 27/07/2026).

window-statement-import-title = استيراد كشوف الحسابات البنكية: { $account }
window-statement-form-title = مطابقة عملية (تدمج عملية في سجل حسابك)
statement-menu-filter = تصفية
statement-filter-all = كل الصفوف
statement-filter-pending = للدمج
statement-filter-known = مدمجة من قبل
statement-column-id = ID
statement-column-reconciled = مطابق
statement-column-fitid = FITID
statement-column-date = التاريخ
statement-column-label = الوصف
statement-column-reference = مرجع الدفع
statement-column-debit = مدين
statement-column-credit = دائن
statement-account = الحساب
statement-file = الملف
statement-difference = الفارق
statement-none = لم يتم فتح أي كشف حساب: انقر على المجلد الأصفر لاختيار ملف (OFX, CSV, QIF).
statement-empty = لا يحتوي كشف الحساب هذا على أي عملية.
statement-no-match = لا يوجد صف يطابق التصفية.
statement-help = معلومة: استخدم نقرة الفأرة + مفتاح [{ $modifier }] على الجدول لتحديد عدة صفوف
statement-choose-account = يحتوي هذا الملف على عدة حسابات. أيها تريد استيراده؟
statement-select-line = حدد صفا واحدا على الأقل من كشف الحساب.
statement-title-open = فتح ملف كشف حساب (OFX، QIF، CSV)
statement-title-info = معلومات عن الملف المفتوح
statement-title-integrate = دمج التحديد في الحساب
statement-title-validate = دمج هذه العملية في الحساب
statement-duplicate = انتبه، تكرار: يبدو أن هذه العملية قد تم دمجها في قاعدة البيانات من قبل (Financial Institution Transaction ID موجود)
statement-no-fitid = انتبه: لا يعطي هذا الملف أي معرف (FITID) لهذا الصف. لن يمكن كشف أي تكرار.
statement-loaded = { $count ->
    [0] لا يحتوي هذا الملف على أي عملية لهذا الحساب.
    [one] تمت قراءة صف واحد. عدد الصفوف الموجودة في حسابك من قبل: { $known }.
    [two] تمت قراءة صفين. عدد الصفوف الموجودة في حسابك من قبل: { $known }.
    [few] تمت قراءة { $count } صفوف. عدد الصفوف الموجودة في حسابك من قبل: { $known }.
    [many] تمت قراءة { $count } صفا. عدد الصفوف الموجودة في حسابك من قبل: { $known }.
   *[other] تمت قراءة { $count } صف. عدد الصفوف الموجودة في حسابك من قبل: { $known }.
}
statement-loaded-unidentified = { $alike ->
    [0] عدد الصفوف التي تمت قراءتها: { $count }. لا يشبه أيٌّ منها عملية موجودة في حسابك من قبل.
    [one] عدد الصفوف التي تمت قراءتها: { $count }. منها صف واحد يشبه عملية موجودة في حسابك من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
    [two] عدد الصفوف التي تمت قراءتها: { $count }. منها صفان يشبهان عمليتين موجودتين في حسابك من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
    [few] عدد الصفوف التي تمت قراءتها: { $count }. منها { $alike } صفوف تشبه عمليات موجودة في حسابك من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
    [many] عدد الصفوف التي تمت قراءتها: { $count }. منها { $alike } صفا تشبه عمليات موجودة في حسابك من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
   *[other] عدد الصفوف التي تمت قراءتها: { $count }. منها { $alike } صف تشبه عمليات موجودة في حسابك من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
}
statement-loaded-also-alike = { $alike ->
    [one] صف آخر يشبه عملية موجودة من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
    [two] صفان آخران يشبهان عمليتين موجودتين من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
    [few] { $alike } صفوف أخرى تشبه عمليات موجودة من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
    [many] يشبه { $alike } صفا آخر عمليات موجودة من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
   *[other] يشبه { $alike } صف آخر عمليات موجودة من قبل (التاريخ نفسه، الوصف نفسه، المبلغ نفسه).
}
statement-integrated = { $count ->
    [0] لم يدخل شيء: هذه الصفوف موجودة في حسابك من قبل.
    [one] تم دمج عملية واحدة.
    [two] تم دمج عمليتين.
    [few] تم دمج { $count } عمليات.
    [many] تم دمج { $count } عملية.
   *[other] تم دمج { $count } عملية.
}
# **رسائل الأصل، كلمة بكلمة** (تعليمات Fabrice،
# 28/07/2026: البقاء وفيا للكود الأصلي). رسالته تحذر قبل الدفعة،
# وتسأل صفا صفا أمام التكرار، وتقدم حصيلتها في النهاية.

statement-mass-question =
    هل أنت متأكد من رغبتك في دمج عدة عمليات في حسابك في آن واحد؟
    سيتعين عليك تصنيفها وتحديد خصائصها لاحقا للحصول على إحصائيات دقيقة
    في حالة ملفات Ofx: إذا تم كشف تكرارات فسيتعين عليك اختيار سلوك البرنامج
    بالنسبة لأنواع الملفات الأخرى: سيتعين عليك الانتباه إلى التكرارات
statement-duplicate-question =
    العملية: { $date } { $label }: { $amount }
    يبدو أنها قد تم دمجها من قبل في سجل عمليات حسابك البنكي.
    هل تريد فعلا القيام بالمطابقة؟
statement-already-reconciled = لقد قمت بمطابقة هذه العملية من قبل: هي مدمجة من قبل في سجل عمليات حسابك
statement-integration-report =
    انتهاء الدمج.
    عدد السجلات المدمجة: { $added }
    عدد السجلات المتجاهلة: { $ignored }
statement-integration-abandoned =
    التخلي عن الدمج!
    عدد السجلات المدمجة: { $added }
    عدد السجلات المتجاهلة: { $ignored }
statement-yes = نعم
statement-no = لا
statement-cancel = إلغاء
statement-file-info =
    حساب الملف: { $account }
    الفترة: من { $from } إلى { $to }
    الرصيد المعلن من البنك: { $balance }
statement-qif-question = لا شيء في هذا الملف يبيّن ما إذا كان التاريخ "{ $date }" مكتوبًا يوم/شهر أم شهر/يوم. معناه:
statement-qif-day-month = اليوم { $day }، الشهر { $month } (يوم/شهر)
statement-qif-month-day = اليوم { $day }، الشهر { $month } (شهر/يوم)
statement-qif-dates-mixed = يكتب هذا الملف تواريخه بطريقتين: "{ $first }" تُقرأ يوم/شهر، و"{ $second }" شهر/يوم. لم يتم استيراده، حتى لا يكون أي تاريخ خاطئًا.
statement-qif-amounts-mixed = يكتب هذا الملف مبالغه بطريقتين: "{ $first }" بنقطة، و"{ $second }" بفاصلة. لم يتم استيراده، حتى لا يكون أي مبلغ خاطئًا.
statement-qif-opening = رصيد افتتاحي قدره { $amount } بتاريخ { $date }: ليس عملية، ولم يتم استيراده.
statement-qif-opening-undated = رصيد افتتاحي قدره { $amount }: ليس عملية، ولم يتم استيراده.
statement-qif-suspect = الصف { $rank }، "{ $label }" ({ $amount })، يشبه رصيدًا افتتاحيًا: تحقق منه قبل دمجه.
statement-qif-rejected = { $count ->
    [zero] لم يتم استيراد { $count } صف غير مقروء: { $lines }.
    [one] صف واحد غير مقروء لم يتم استيراده: { $lines }.
    [two] صفان غير مقروءين لم يتم استيرادهما: { $lines }.
    [few] { $count } صفوف غير مقروءة لم يتم استيرادها: { $lines }.
    [many] { $count } صفا غير مقروء لم يتم استيرادها: { $lines }.
   *[other] { $count } صف غير مقروء لم يتم استيرادها: { $lines }.
}
statement-qif-reason-date = تاريخ
statement-qif-reason-amount = مبلغ
statement-qif-reason-differ = مبالغ متناقضة
statement-qif-no-account = لم يعد هذا الحساب موجودًا في الملف: أعد فتح الملف.
statement-balance-unknown = غير مذكور في الملف
statement-group-identification = تعريف العملية
statement-group-amount = مبلغ العملية
statement-group-classification = تصنيف العملية لحساب الإحصائيات
statement-group-status = حالة العملية
statement-field-date = التاريخ
statement-field-label = الوصف
statement-field-reference = مرجع الدفع
statement-field-type = نوع العملية
statement-field-amount = المبلغ
statement-field-mode = طريقة العملية
statement-field-category = الفئة
statement-field-assignment = التخصيص
statement-field-payee = الطرف المقابل
statement-field-project = المشروع
statement-field-status = الحالة
statement-field-clearing = تاريخ المطابقة

# --- نافذة تقطيع كشف حساب بصيغة CSV ---------------------------
# لا يحمل ملف CSV أي اسم حقل موثوق: نضبط، ونختبر، وننظر، ثم نعيد
# الكرة. المعاينة تعرض كل شيء، بما في ذلك الطلاسم — هكذا نرى أننا
# أخطأنا — لكن الصفوف الصحيحة وحدها تنتقل إلى نافذة الدمج
# (قاعدة Fabrice، 27/07/2026).

window-csv-statement-title = استيراد بيانات من ملف csv
csv-preview-title = معاينة الملف:
csv-settings-title = معايير تقطيع الملف بهدف استخراج البيانات:
csv-extraction-title = عرض استخراج البيانات حسب معايير التقطيع  ( تحقق من اتساق البيانات ):
csv-column-line = رقم الصف
csv-column-content = المحتوى
csv-header-lines = عدد صفوف ترويسة الملف التي يجب تجاهلها
csv-separator = البيانات (الأعمدة) مفصولة بالحرف:
csv-date-at = موضع حقل التاريخ
csv-label-at = موضع حقل الوصف
csv-debit-at = موضع حقل المبلغ المدين
csv-credit-at = موضع حقل المبلغ الدائن
csv-test = اختبار المعايير
csv-separator-semicolon = فاصلة منقوطة   ;
csv-separator-comma = فاصلة   ,
csv-separator-tab = مسافة جدولة
csv-separator-pipe = شرطة عمودية   |
csv-separator-space = مسافة
csv-help = اضبط واختبر وانظر: لن تستورد إلا الصفوف التي تحمل تاريخا ومبلغا مقروءين.
csv-none = الملف فارغ.
csv-not-tested = انقر على "اختبار المعايير" لرؤية ما يعطيه التقطيع.
csv-extraction = { $count ->
    [0] لا ينتج التقطيع أي صف: تحقق من عدد صفوف الترويسة ومن الفاصل.
    [one] تم تقطيع صف واحد: سيتم استيراد { $valid }، واستبعاد { $dropped } لغياب تاريخ أو مبلغ مقروء.
    [two] تم تقطيع صفين: سيتم استيراد { $valid }، واستبعاد { $dropped } لغياب تاريخ أو مبلغ مقروء.
    [few] تم تقطيع { $count } صفوف: سيتم استيراد { $valid }، واستبعاد { $dropped } لغياب تاريخ أو مبلغ مقروء.
    [many] تم تقطيع { $count } صفا: سيتم استيراد { $valid }، واستبعاد { $dropped } لغياب تاريخ أو مبلغ مقروء.
   *[other] تم تقطيع { $count } صف: سيتم استيراد { $valid }، واستبعاد { $dropped } لغياب تاريخ أو مبلغ مقروء.
}
csv-nothing-valid = لا يحمل أي صف تاريخا ومبلغا مقروءين معا: لا يوجد ما يستورد. تحقق من عدد صفوف الترويسة ومن الفاصل ومن مواضع الحقول.
csv-title-validate = نقل الصفوف الصحيحة إلى الاستيراد

# --- F13 / F31 / F14 / F12 — دفاتر الشيكات والشيكات (المرحلة 9) -------------
# نقل أكواد WinDev الخمسة ولقطات الشاشة السبع التي قدمها في
# 28/07/2026. عباراته الحرفية حيثما وُجدت، وعباراتي في ما عدا ذلك.
#
# ثلاثة أوجه من الوفاء حسمها في ذلك اليوم وتُسمع في
# الألفاظ: المرجع المكرر لا يُعلن عنه (دالته `Existe_Reference`
# لا تُستدعى أبدًا)، وعدد الشيكات لا يُقارن بالحدود،
# وعدّاد العمليات يحسب العمليات الفرعية التي ترفضها القوائم.

window-chequebooks-title = قائمة دفاتر الشيكات
window-chequebook-title = إعدادات دفتر الشيكات
window-cheques-title = محتوى دفتر الشيكات: قائمة الشيكات.
window-cheque-title = بطاقة الشيك
window-cheque-operations-title = قائمة العمليات.

# قائمة دفاتر الشيكات (F13) — كل الدفاتر، من جميع الحسابات معًا:
# عمودا الحساب لديه لا فائدة منهما لو كان الأمر يخص حسابًا واحدًا.
chequebooks-column-reference = الوصف
chequebooks-column-date = التاريخ
chequebooks-column-account = اسم الحساب
chequebooks-column-account-number = رقم الحساب
chequebooks-column-comments = ملاحظات
chequebooks-none = لا يوجد أي دفتر شيكات مسجل.
chequebooks-nothing-to-show = لا يوجد أي دفتر شيكات يطابق هذا البحث.
chequebooks-title-composition = عرض محتوى دفتر الشيكات
chequebooks-delete-question = تم اكتشاف عمليات (عمليات مصرفية) مرتبطة بدفتر الشيكات. هل تؤكد رغبتك في حذف دفتر الشيكات هذا؟
chequebooks-deleted = { $count ->
    [zero] لم يتم حذف أي دفتر شيكات.
    [one] تم حذف دفتر شيكات واحد.
    [two] تم حذف دفترَي شيكات.
    [few] تم حذف { $count } دفاتر شيكات.
    [many] تم حذف { $count } دفتر شيكات.
   *[other] تم حذف { $count } دفتر شيكات.
}
chequebooks-gone = لم يعد دفتر الشيكات هذا موجودًا.
chequebooks-created = تم حفظ دفتر الشيكات مع جميع شيكاته.
chequebooks-updated = تم تعديل دفتر الشيكات.
# صمت دالته `HAjoute`: الشاشة لا تقول إن المرجع مستعمل.
# تقول فقط إنه لم يُحفظ شيء — ولولا ذلك لظُن أن الدفتر
# قد أُنشئ.
# الاحتياطات الثمانية من ملفه "Precauttion enregistrement cheque.txt"، كلمة
# بكلمة وبترتيبه. السبعة الأولى رسائل `Erreur()`، والثامنة
# رسالة `Info()` — والترتيب هو الذي يقرر ما يُرى حين يقع
# خطآن معًا.
chequebook-refusal-duplicate = يوجد بالفعل مرجع بنفس الاسم
chequebook-refusal-reference-required = إدخال المرجع إلزامي
chequebook-refusal-number-too-big = رقم الشيك الأول و/أو الأخير كبير جدًا (القيمة القصوى 999 999 999)
chequebook-refusal-date = يرجى إدخال تاريخ استلام صالح
chequebook-refusal-numbers-required = يرجى إدخال رقمي الشيك الأول والشيك الأخير
chequebook-refusal-order = يجب أن يكون رقم الشيك الأول أصغر من رقم الشيك الأخير
chequebook-refusal-account = يجب اختيار الحساب المصرفي المرتبط بدفتر الشيكات هذا
chequebook-refusal-too-many = الحد الأقصى لعدد الشيكات في دفتر واحد: 1000، تم بلوغ الحد
# طلب التأكيد لديه، ولا يُطرح إلا عند الإضافة: يلخص ما
# سيتم إنشاؤه وينبه إلى أن شيئًا منه لن يكون قابلًا للتعديل بعد ذلك.
chequebook-creation-question =
    إنشاء دفتر الشيكات بالخصائص التالية:
    - عدد الشيكات المراد إنشاؤها:{ $count }
    - شيكات مرقّمة من { $first } إلى { $last }
    تنبيه: لن تكون هذه البيانات قابلة للتعديل بعد الإنشاء!

# بطاقة دفتر الشيكات (F31). الحقول الخمسة الأولى تصبح غير نشطة بمجرد
# وجود الدفتر: شيكاته موجودة بالفعل.
chequebook-field-id = معرّف دفتر الشيكات
chequebook-field-reference = المرجع
chequebook-field-received = تاريخ الإصدار أو الاستلام
chequebook-field-first = رقم الشيك الأول
chequebook-field-last = رقم الشيك الأخير
chequebook-field-quantity = عدد الشيكات
chequebook-field-account = الربط بالحساب المصرفي:
chequebook-field-comments = ملاحظات
chequebook-locked = شيكات هذا الدفتر منشأة بالفعل: لم يعد ترقيمه قابلًا للتعديل.
# عبارته كلمة بكلمة (`Enreg_Lire`).
chequebook-account-missing = الحساب المصرفي المرتبط بدفتر الشيكات هذا غير موجود أو تم حذفه!

# محتوى دفتر الشيكات (F14). تُغيَّر الحالة داخل الخانة.
cheques-column-number = رقم الشيك
cheques-column-date = التاريخ
cheques-column-place = المكان
cheques-column-payee = المستفيد
cheques-column-amount = المبلغ
cheques-column-status = الحالة
cheques-column-comments = ملاحظات
cheques-column-operations = عدد العمليات المرتبطة
cheques-none = لا يحتوي دفتر الشيكات هذا على أي شيك.
cheques-nothing-to-show = لا يوجد أي شيك يطابق هذا البحث.
cheques-help = انقر في خانة الحالة لتغييرها؛ العدسة تعرض العمليات المرتبطة، وحلقة الوصل تربط عملية.
cheques-title-linked = عرض العمليات المرتبطة بالفعل بهذا الشيك
cheques-title-link = ربط عملية بهذا الشيك
cheques-status-changed = تم تعديل حالة الشيك.

# بطاقة الشيك (F12).
cheque-field-id = معرّف الشيك
cheque-field-number = رقم الشيك
cheque-field-issued = تاريخ الإصدار
cheque-field-place = مكان الإصدار
cheque-field-payee = المستفيد
cheque-field-amount = المبلغ
cheque-field-comments = ملاحظات
cheque-field-status = حالة الشيك
cheque-gone = لم يعد هذا الشيك موجودًا.
cheque-updated = تم تعديل الشيك.

# وجها شاشة الربط.
cheque-operations-linked-title = قائمة العمليات المرتبطة بالفعل بهذا الشيك.
cheque-operations-choose-title = اختر عملية لربطها بالشيك
cheque-operations-column-account = الحساب
cheque-operations-column-label = الوصف
cheque-operations-column-date = التاريخ
cheque-operations-column-clearing = تاريخ المطابقة
cheque-operations-column-amount = المبلغ
cheque-operations-column-cheque = الشيك المرتبط
cheque-operations-none-linked = لا توجد أي عملية مرتبطة بهذا الشيك.
cheque-operations-none = لا يحتوي هذا الحساب على أي عملية.
cheque-operations-nothing-to-show = لا توجد أي عملية تطابق هذا البحث.
cheque-operations-help = العمليات المكتوبة بخط عريض مرتبطة بشيك بالفعل.
cheque-operations-linked-help = العلامة الحمراء تفصل الشيك عن العملية: لا يُحذف أي شيء.
cheque-operations-linked = تم ربط العملية بالشيك.
cheque-operations-dissociated = تم فصل الشيك عن العملية.
cheque-operations-menu-filter = تصفية
cheque-title-associate = ربط هذه العملية بالشيك
cheque-title-dissociate = فصل الشيك عن هذه العملية

# شريط "الشيك المرتبط بالعملية" في بطاقة العملية، و
# مرحلتا البحث عن الشيك — الدفتر، ثم الشيك.
chequebooks-select-question = اختر دفتر الشيكات
cheques-select-question = اختر الشيك المراد ربطه بالعملية
operation-check-save-first = احفظ العملية أولًا: الشيك يُربط بعملية موجودة.
operation-check-none = لا يرتبط بهذه العملية أي شيك.

# --- F36 / F37 — قوالب العمليات (المرحلة 10) ---------------------
# القالب إدخال جاهز: يُطبَّق لتفادي إعادة الكتابة، وهو
# **يستبدل** ما في البطاقة. ولا يُكتب شيء على القرص ما لم
# تُؤكَّد بطاقة العملية (قاعدة Fabrice، 29/07/2026).

window-operation-templates-title = قائمة قوالب العمليات
window-operation-template-title = بطاقة قالب العملية

operation-templates-none = لا يوجد أي قالب عملية مسجل.
operation-templates-nothing-to-show = لا يوجد أي قالب يطابق هذا البحث.
operation-templates-select-question = اختر القالب المراد تطبيقه
operation-templates-delete-question = هل تؤكد حذف القوالب المحددة؟
operation-templates-deleted = { $count ->
    [zero] لم يتم حذف أي قالب.
    [one] تم حذف قالب واحد.
    [two] تم حذف قالبين.
    [few] تم حذف { $count } قوالب.
    [many] تم حذف { $count } قالبًا.
   *[other] تم حذف { $count } قالب.
}
operation-template-gone = لم يعد هذا القالب موجودًا.
operation-template-fresh = قالب جديد.
operation-template-created = تم حفظ القالب.
operation-template-updated = تم تعديل القالب.
operation-template-label-required = إدخال الاسم إلزامي
operation-template-duplicate = يوجد بالفعل قالب بنفس الاسم

# بطاقة F36، قسمًا قسمًا — عناوينه الحرفية.
operation-template-field-id = معرّف قالب العملية
operation-template-group-name = الاسم الافتراضي للعملية التي ستنشأ بعد تطبيق القالب
operation-template-field-label = الاسم
operation-template-group-amount = المبلغ الافتراضي للعملية المحدد مسبقًا في هذا القالب
operation-template-field-direction = نوع العملية
operation-template-field-amount = المبلغ
operation-template-group-status = حالة العملية الافتراضية في هذا القالب
operation-template-field-status = حالة العملية
operation-template-group-classification = بيانات القالب المستعملة في التصنيف وحساب الإحصائيات
operation-template-field-category = الفئة
operation-template-field-assignment = التخصيص
operation-template-field-mode = طريقة الدفع
operation-template-field-payee = الطرف المقابل
operation-template-field-project = المشروع

# زر "قالب" في بطاقة العملية: أيقونة واحدة، إجراءان.
operation-template-question = ماذا تريد أن تفعل بقوالب العمليات؟
operation-template-apply = تطبيق قالب
operation-template-save-as = الحفظ كقالب
operation-template-applied = تم تطبيق القالب. أكّد البطاقة لحفظه.
operation-template-saved-as = تم حفظ العملية كقالب.
operation-template-needs-label = أعطِ العملية اسمًا قبل تحويلها إلى قالب.

# --- F26 / F27 — الميزانية (المرحلة 11) -----------------------------------
# بابان وسؤالان: إما إدخال الميزانية، أو التحقق من الالتزام
# بها. المحور هو بند الميزانية، والوحدة هي السنة، و
# اصطلاح الإشارة هو اصطلاح العمليات — المصروف يُكتب بالسالب.

window-budget-entry-title = إدخال الميزانية: المصروفات(-) والإيرادات(+) المتوقعة خلال سنة
window-budget-control-title = مراقبة الميزانية

budget-column-line = بند الميزانية
budget-none = لا يوجد أي بند ميزانية مسجل: تُدخل الميزانية حسب البند.
budget-planned = المخطط
budget-actual = المحقق
budget-sum = المجموع
budget-cumulative = التراكمي
budget-total = الإجمالي
# تذكير باصطلاح الإشارة، بالأحمر تحت جدول الإدخال.
# عبارته كلمة بكلمة بما في ذلك المسافات (لقطة "POINT 004 saisie
# budget.png"): تظهر بالأحمر تحت الجدول، وعنوان الشاشة
# يعيدها مختصرة. لا أحد كان ليخمن الاصطلاح بدونها.
budget-sign-warning = يجب إدخال المصروفات  بإشارة سالبة والإيرادات المتوقعة بمبالغ موجبة
budget-entry-help = اكتب المبالغ في الخانات، ثم احفظ.
budget-saved = تم حفظ الميزانية.
budget-nothing-changed = لا توجد أي تعديلات للحفظ.
budget-discard-question = هل تريد التخلي عن تعديلات الميزانية؟

# قائمة العرض في شاشة المراقبة: طريقتان لقراءة الفارق نفسه.
budget-menu-display = عرض
budget-display-money = القيم
budget-display-percent = النسب المئوية
budget-control-help = الأخضر: مطابق للمخطط أو أفضل منه. الأحمر: أقل منه.

# --- F09 — تحويل مبلغ بين حسابين (المرحلة 12) ----------
# التحويل ليس عملية واحدة بل عمليتان: مدين في الحساب المصدر،
# ودائن في الحساب الوجهة. تُسجلان معًا أو لا تُسجلان إطلاقًا.

window-transfer-title = تحويل مبلغ بين حسابين

transfer-group-source = خصم المبلغ من هذا الحساب المصدر
transfer-group-target = إضافة المبلغ إلى هذا الحساب الوجهة
transfer-group-description = وصف العملية
transfer-group-nomenclature = معلومات البيانات الأساسية
transfer-group-amount = قيمة المبلغ المراد تحويله
transfer-field-source = الحساب المصدر
transfer-field-target = الحساب الوجهة
transfer-field-label = الوصف
transfer-field-reference = مرجع الدفع
transfer-field-date = التاريخ
transfer-field-status = حالة العملية
transfer-field-clearing = تاريخ المطابقة
transfer-field-category = الفئة
transfer-field-mode = طريقة الدفع
transfer-field-assignment = التخصيص
transfer-field-payee = الطرف المقابل / التجار
transfer-field-project = المشروع
transfer-field-amount = المبلغ

# الزر الوحيد في اللوحات التي تُعلن بدل أن تسأل.
ui-ok = موافق
transfer-help = اختر الحسابين: تظهر أرصدتهما هنا.
transfer-title-validate = تنفيذ التحويل
# الأرصدة الثلاثة للحساب المختار، لمعرفة ما يترتب على التحويل.
transfer-balances = { $account } — الرصيد البنكي: { $bank } · الرصيد الفعلي: { $real } · الرصيد النهائي: { $final }
# اللوحة التي تلخص ما تمت كتابته للتو.
transfer-done = تم تنفيذ التحويل. { $amount } من الحساب { $source } إلى الحساب { $target }، بتاريخ { $date }.

transfer-refusal-accounts-required = اختر الحساب المصدر والحساب الوجهة
transfer-refusal-same-account = لا يمكن أن يكون الحساب المصدر والحساب الوجهة نفس الحساب: التحويل يذهب من حساب إلى آخر
transfer-refusal-account-gone = أحد الحسابين لم يعد موجودًا
transfer-refusal-label-required = الوصف إلزامي
transfer-refusal-date-required = التاريخ إلزامي
transfer-refusal-amount = يجب أن يكون المبلغ المراد تحويله موجبًا تمامًا

# ---------------------------------------------------------------------------
# المرحلة 13 — استيراد ورقة Excel (F34، F35، الربط).
# ---------------------------------------------------------------------------

window-excel-import-title = استيراد ورقة excel [ الخطوة 1/3 ]: تحديد منطقة الالتقاط
window-excel-fields-title = استيراد ورقة excel [ الخطوة 2/3 ]: ربط الحقول
window-excel-association-title = استيراد ورقة excel: ربط البيانات
window-structured-import-title = استيراد ملف JSON / XML [ الخطوة 1/3 ]: قراءة الملف
window-structured-fields-title = استيراد ملف JSON / XML [ الخطوة 2/3 ]: ربط الحقول
window-structured-association-title = استيراد ملف JSON / XML: ربط البيانات

# السؤال المطروح عند الفتح. ملف Excel مصنوع باليد:
# يحتوي على ما يحتوي عليه، وجزء من الفوضى التي يحملها
# لا يمكن كشفه. لذلك نقترح الشبكة قبل القفز.
excel-backup-question = ورقة Excel مصنوعة باليد: قد تحتوي على تواريخ صحيحة الشكل لكنها خاطئة، ومبالغ بالتنسيق الصحيح وبالإشارة الخاطئة — وهذا لا يمكن لأي فحص أن يراه. سيكتب الاستيراد هذه الصفوف في حسابك. هل تريد حفظ نسخة احتياطية من بياناتك قبل البدء؟
structured-backup-question = ملف JSON أو XML يأتي من برنامج آخر: قد تكون تواريخه ومبالغه مكتوبة بطريقة مختلفة عما تظن. سيكتب الاستيراد هذه الصفوف في حسابك. هل تريد حفظ نسخة احتياطية من بياناتك قبل البدء؟
structured-group-file = 1 - تحديد ملف JSON أو XML المراد استيراده
structured-pick = تحديد ملف JSON أو XML
structured-list = القائمة المراد استيرادها:
structured-group-dates = 2 - تحديد: كيف يكتب ملفك التواريخ
structured-date-format = تنسيق التواريخ:
structured-group-amounts = 3 - تحديد: كيف يكتب ملفك المبالغ
structured-amount-format = تنسيق المبالغ:
structured-group-test = 4 - عرض تجريبي: اعرض الجدول الناتج عن إعداداتك
structured-test = اختبر الإعدادات التي حددتها في الخطوتين 2 و3.
structured-test-note = إرشاد: يصبح كل عنصر من القائمة صفاً، وكل حقل من حقوله عموداً. قارن التواريخ والمبالغ أدناه بأمثلة القائمتين.
structured-help = حدد الملف، واختر القائمة، وصرّح بالتنسيقات، ثم اختبر: لن تنتقل إلى الخطوة 2 إلا بعد النظر إلى الجدول الناتج.
structured-no-file = حدد أولاً ملف JSON أو XML المراد استيراده.
structured-test-first = قبل الانتقال إلى الخطوة 2، شغّل العرض التجريبي في المجموعة 4 للتحقق من الجدول الناتج.
structured-no-list = لا يحتوي هذا الملف على أي قائمة عناصر للاستيراد.
structured-empty = القائمة المختارة لا تحتوي على أي صف.
structured-list-entry = { $path } — العناصر: { $count }
structured-tested = تمت قراءة القائمة: { $rows } صفوف، { $columns } أعمدة؛ تعرض المعاينة { $shown }. تحقق من أن الجدول أدناه يشبه ملفك.
structured-skipped = لم تُستورد لأنها قوائم متداخلة: { $columns }.
structured-unreadable = لا يمكن قراءة الملف: { $detail }
structured-not-json = هذا الملف ليس JSON مقروءاً: { $detail }
structured-not-xml = هذا الملف ليس XML مقروءاً: { $detail }
structured-not-utf8 = هذا الملف غير مكتوب بترميز { $detail }.
structured-encoding = الترميز «{ $detail }» غير مدعوم: يُقرأ UTF-8 وISO-8859-1 فقط.
structured-column-file = عنوان_الملف
structured-column-item = العنصر
structured-nothing-refused = جميع عناصر ملفك تم إدخالها: لا يوجد أي رفض.
structured-links-help = أمام كل عمود من ملفك، حدد أي حقل في Radinus يغذيه. الأعمدة المتروكة على [IGNORE] لا تُستورد.
structured-refusal-required = يجب أن تشير حقول التاريخ والوصف والمبلغ إلزاميًا إلى أعمدة الملف
structured-refusal-column-twice = حقول Radinus مختلفة تشير إلى نفس عمود الملف: لا يمكن للعمود أن يغذي سوى حقل واحد
structured-refusal-field-twice = نفس حقل Radinus مرتبط بعمودين من الملف: لا يمكن أن يكون له سوى عمود واحد
structured-column-data = بيانات_الملف
structured-association-help = أمام كل قيمة آتية من ملفك، اختر القيمة المقابلة في Radinus التي يجب ترتيبها فيها. الصف المتروك فارغًا يبقى بلا تصنيف.
structured-association-none = لا توجد قيمة غير معروفة: كل ما يحمله ملفك موجود بالفعل في Radinus.
structured-format-iso = { $example } (سنة-شهر-يوم)
structured-format-iso-time = { $example } (مع الوقت)
structured-format-day-month-slash = { $example } (يوم/شهر/سنة)
structured-format-month-day-slash = { $example } (شهر/يوم/سنة)
structured-format-day-month-dot = { $example } (يوم.شهر.سنة)
structured-format-day-month-dash = { $example } (يوم-شهر-سنة)
structured-format-year-month-slash = { $example } (سنة/شهر/يوم)
structured-format-unix-seconds = { $example } (ثوانٍ منذ 1970)
structured-format-unix-millis = { $example } (أجزاء من الألف من الثانية منذ 1970)
structured-format-point = { $example } (نقطة عشرية)
structured-format-comma = { $example } (فاصلة عشرية)
structured-format-dot-thousands = { $example } (نقطة للآلاف، فاصلة عشرية)
structured-format-comma-thousands = { $example } (فاصلة للآلاف، نقطة عشرية)
structured-format-cents = { $example } (بالسنتات)
structured-format-thousandths = { $example } (بأجزاء الألف)

# Microsoft Money import (05/11/2026): names given to imported data.
mny-transfer-to = تحويل إلى { $account }
mny-transfer-from = تحويل من { $account }
mny-payment-mode = طريقة دفع Money رقم { $code }
mny-no-label = عملية Money

# The Money import wizard (05/11/2026).
menu-file-import-mny = استيراد ملف Money (MNY)
window-mny-import-title-1 = معالج استيراد Money: { $account } (الخطوة 1/4)
window-mny-import-title-2 = معالج استيراد Money: { $account } (الخطوة 2/4)
window-mny-import-title-3 = معالج استيراد Money: { $account } (الخطوة 3/4)
window-mny-import-title-4 = معالج استيراد Money: { $account } (الخطوة 4/4)
mny-field-file = ملف Money:
mny-pick = اختيار الملف…
mny-field-password = كلمة المرور:
mny-unlock = فتح
mny-field-account = حساب Money:
mny-field-label = أي وصف تُعطى العمليات؟
mny-field-cleared = ماذا يحدث للعمليات المؤشَّر عليها في Money؟
mny-field-not-cleared = ماذا يحدث للعمليات غير المؤشَّر عليها؟
mny-field-scheduled = ماذا نفعل بالدفعات المجدولة القادمة؟
mny-recap-title = ما سيفعله الاستيراد
mny-close = إغلاق المعالج
mny-close-question = إغلاق المعالج؟ سيضيع الملف المقروء واختياراتك؛ لم يُستورد شيء.
mny-help-1 = اختر ملف Money ثم الحساب المراد استيراده: تعرض المعاينة عملياته.
mny-help-2 = تحقّق من المكان الذي يضع فيه Radinus كل بيانات Money، وأجب عن الأسئلة: تتبع المعاينة كل تغيير.
mny-help-3 = لكل قيمة من Money، اختر عنصر Radinus الذي سيستقبلها، أو اترك «للإنشاء».
mny-help-4 = تحقّق مما سيفعله الاستيراد، ثم احفظ بالقرص المرن.
mny-need-account = اختر أولاً ملف Money وأحد حساباته.
mny-empty-no-file = لم يُختر أي ملف Money.
mny-empty = لا توجد في حساب Money هذا أي عملية للاستيراد.
mny-values-empty = لا توجد قيم للمطابقة.
mny-column-others = أخرى
mny-column-destination = حقل Radinus
mny-column-value = قيمة Money
mny-column-uses = الأسطر
mny-column-choice = في Radinus
mny-choice-create = للإنشاء
mny-choice-unspecified = غير محدد
mny-source-category = الفئة
mny-source-sub-category = الفئة الفرعية
mny-source-payee = المستفيد
mny-source-payment-mode = طريقة الدفع
mny-source-classification-1 = التصنيف 1
mny-source-classification-2 = التصنيف 2
mny-source-reference = رقم الشيك / المرجع
mny-source-memo = الملاحظة
mny-destination-ignore = عدم الاستيراد
mny-destination-budget-line = بند الميزانية
mny-destination-category = الفئة
mny-destination-payee = الطرف الآخر
mny-destination-payment-mode = طريقة الدفع
mny-destination-assignment = التخصيص
mny-destination-project = المشروع
mny-destination-reference = مرجع الدفع
mny-destination-comment = تعليق
mny-label-payee = المستفيد
mny-label-memo = الملاحظة
mny-label-payee-and-memo = المستفيد متبوعاً بالملاحظة
mny-status-pointed = مؤشَّر عليها
mny-status-committed = ملتزم بها
mny-status-planned = متوقعة
mny-scheduled-skip = عدم الاستيراد
mny-scheduled-planned = الاستيراد كـ«متوقعة»
mny-payees-none = لا، بلا أطراف أخرى
mny-payees-frequent = فقط المستفيدون المتكررون كثيراً (3 عمليات على الأقل)
mny-payees-all = نعم، طرف آخر لكل مستفيد
mny-payee-hint = ويُستخدم أيضاً وصفاً للعملية (انظر أدناه).
mny-routes-intro = على اليمين ما يحتويه ملف Money الخاص بك مع مثال، وعلى اليسار أين يضعه Radinus. الاختيارات جاهزة لك؛ غيّرها فقط إن رغبت.
mny-column-money = في ملف Money الخاص بك
mny-column-example = مثال من الملف
mny-settings-title = كيف تُستورد العمليات
mny-sample-value = { $value } ({ $count ->
    [one] { $count } سطر
   *[other] { $count } أسطر
})
mny-sample-absent = لا شيء في هذا الملف
mny-sample-payees = المستفيدون المختلفون: { $count }، منهم { $frequent } يظهرون { $min } مرات على الأقل
mny-sample-operations = { $count ->
    [one] { $count } عملية
   *[other] { $count } عمليات
}
mny-account-detail = الرصيد الافتتاحي: { $opening } — { $count ->
    [one] { $count } عملية
   *[other] { $count } عمليات
}
mny-problem-password = ملف Money هذا محمي بكلمة مرور: اكتبها ثم اضغط «فتح».
mny-problem-wrong-password = كلمة المرور هذه لا تفتح ملف Money.
mny-problem-not-money = هذا الملف ليس ملف Microsoft Money.
mny-problem-unreadable = تعذّرت قراءة ملف Money: { $detail }
mny-refusal-same = «{ $first }» و«{ $second }» يذهبان كلاهما إلى «{ $destination }»: حقل Radinus لا يستقبل إلا بياناً واحداً.
mny-refusal-not-offered = لا يمكن أن يذهب «{ $source }» إلى «{ $destination }».
mny-refusal-budget-line = بند الميزانية يحتاج إلى فئة: في Radinus تأخذ العملية بندها من فئتها.
mny-note-split = مقسّمة ({ $count })
mny-note-transfer = تحويل
mny-preview-summary = { $count ->
    [one] { $count } عملية للاستيراد
   *[other] { $count } عمليات للاستيراد
}، المجموع { $sum }
mny-preview-limited = تعرض المعاينة أول { $shown }
mny-preview-scheduled = { $count ->
    [one] { $count } دفعة مجدولة تُركت جانباً
   *[other] { $count } دفعات مجدولة تُركت جانباً
}
mny-recap-operations = { $count ->
    [one] ستُستورد { $count } عملية
   *[other] ستُستورد { $count } عمليات
}، بمجموع { $sum }{ $splits ->
    [0] {""}
   *[other] ، منها { $splits } مقسّمة
}.
mny-recap-balance = الرصيد النهائي للحساب: { $before } قبل، { $after } بعد.
mny-recap-created = { $destination }: { $count ->
    [one] سيُنشأ { $count } عنصر
   *[other] ستُنشأ { $count } عناصر
}.
mny-recap-overlap = تنبيه: لهذا الحساب بالفعل { $count ->
    [one] { $count } عملية
   *[other] { $count } عمليات
} بين { $from } و{ $to }. قد توجد تكرارات.
mny-recap-opening = اعتماد الرصيد الافتتاحي في Money ({ $amount }) رصيداً افتتاحياً مؤشَّراً عليه للحساب
mny-save = حفظ الاستيراد
mny-save-question = استيراد هذه العمليات إلى الحساب؟ ستُنشأ العناصر «للإنشاء».
mny-done = { $count ->
    [one] استُوردت { $count } عملية
   *[other] استُوردت { $count } عمليات
} إلى «{ $account }»، بمجموع { $sum }.
mny-done-created = { $destination }: { $count ->
    [one] أُنشئ { $count } عنصر
   *[other] أُنشئت { $count } عناصر
}.
journal-step-mny-begin = بداية استيراد Money
journal-step-mny-create = إنشاء عنصر
journal-step-mny-end = نهاية استيراد Money
mny-journal-created = { $destination }: { $label }

excel-group-file = 1 - تحديد ملف Excel المراد استيراده
excel-pick = تحديد ملف Excel
excel-sheet = ورقة المصنف:
excel-group-header = 2 - تحديد: إحداثيات الخلايا لصف عنوان الجدول حيث تُكتب أسماء الأعمدة.
excel-header-row = رقم أول صف توجد فيه أسماء الأعمدة
excel-first-column = عمود بداية العنوان ( العمود الأقصى إلى اليسار ):
excel-column-count = عدد أعمدة الجدول
excel-group-rows = 3 - تحديد: رقم صف البداية وصف النهاية للقائمة التي تحتوي على بيانات الجدول ( أسفل العنوان ودون تضمينه )
excel-first-data-row = أول صف يحتوي على بيانات
excel-last-data-row = آخر صف يحتوي على بيانات:
excel-group-shape = 4 - تحديد: كيف يكتب ملفك المبالغ
excel-shape-single = عمود واحد فقط للمبالغ، بإشارة ( المصروفات بالسالب )
excel-shape-debit-credit = عمودان منفصلان: عمود مدين وعمود دائن
excel-shape-note = في وضع العمودين، لا تؤخذ الإشارة المكتوبة في عمود المدين بعين الاعتبار: المدين يُخرج المال دائمًا، سواء كُتب "-50" أو "50".
excel-group-test = 5 - عرض تجريبي: اعرض الالتقاط المنفذ وفق إعداداتك
excel-test = اختبر الإعدادات التي حددتها في الخطوات 2 و3 و4.
excel-test-note = إشارة: يجب أن تطابق أسماء العناوين ومحتوى الجدول أدناه تلك الموجودة في جدول Excel الخاص بك. يجب ألا تتجاوز منطقة الالتقاط حدود منطقة الجدول.

excel-help = انزل عبر المجموعات الخمس بالترتيب، ثم اختبر: لن تتمكن من الانتقال إلى الخطوة 2 إلا بعد أن ترى ما تلتقطه المنطقة.
excel-no-file = حدد أولًا ملف Excel المراد استيراده.
excel-not-tested = تغيرت إعداداتك منذ آخر عرض تجريبي: أعد تشغيله قبل التأكيد.
excel-test-first = قبل الانتقال إلى الخطوة 2، شغّل العرض التجريبي في المجموعة 5 للتحقق مما تلتقطه إعداداتك.
excel-tested = المنطقة الملتقطة: { $rows } صفوف، { $columns } أعمدة. تحقق من أن الجدول أدناه يشبه ورقتك.
excel-empty-capture = المنطقة التي حددتها لا تلتقط أي صف: تحقق من أرقام الصفوف والأعمدة.
excel-title-next = الانتقال إلى الخطوة التالية
excel-into-account = استيراد إلى الحساب { $account }.

excel-tab-links = روابط بين الحقول
excel-tab-settings = إعدادات الاستيراد
excel-column-excel = عنوان_Excel
excel-column-radinus = حقل_Radinus
excel-links-help = أمام كل عمود من ورقتك، حدد أي حقل في Radinus يغذيه. الأعمدة المتروكة على [IGNORE] لا تُستورد.
excel-group-category = فئات بلا تطابق
excel-group-payment-mode = طرق دفع بلا تطابق
excel-group-assignment = تخصيصات بلا تطابق
excel-policy-create = { $kind ->
    [payment-mode] إنشاء طرق الدفع غير الموجودة تلقائيًا
    [assignment] إنشاء التخصيصات غير الموجودة تلقائيًا
   *[category] إنشاء الفئات غير الموجودة تلقائيًا
}
excel-policy-ask = { $kind ->
    [payment-mode] السؤال عن مكان نقل البيانات لكل طريقة دفع غير موجودة
    [assignment] السؤال عن مكان نقل البيانات لكل تخصيص غير موجود
   *[category] السؤال عن مكان نقل البيانات لكل فئة غير موجودة
}
excel-policy-blank = { $kind ->
    [payment-mode] ترك طريقة الدفع فارغة
    [assignment] ترك التخصيص فارغًا
   *[category] ترك الفئة فارغة
}
excel-policy-default = { $kind ->
    [payment-mode] نقل طرق الدفع غير الموجودة إلى طريقة دفع افتراضية
    [assignment] نقل التخصيصات غير الموجودة إلى تخصيص افتراضي
   *[category] نقل الفئات غير الموجودة إلى فئة افتراضية
}
excel-define-destination = تحديد الوجهة
excel-not-linked = { $kind ->
    [payment-mode] لا يوجد عمود يغذي طريقة الدفع: هذا الإعداد لا ينطبق.
    [assignment] لا يوجد عمود يغذي التخصيص: هذا الإعداد لا ينطبق.
   *[category] لا يوجد عمود يغذي الفئة: هذا الإعداد لا ينطبق.
}
excel-fields-help = اضبط التطابقات، ثم السياسات الثلاث، قبل تشغيل الاستيراد.
excel-title-import = تشغيل الاستيراد

excel-refusal-required = يجب أن تشير حقول التاريخ والوصف والمبلغ إلزاميًا إلى أعمدة excel
excel-refusal-column-twice = حقول Radinus مختلفة تشير إلى نفس عمود excel: لا يمكن للعمود أن يغذي سوى حقل واحد
excel-refusal-field-twice = نفس حقل Radinus مرتبط بعمودي excel: لا يمكن أن يكون له سوى عمود واحد
excel-refusal-ask-unset = { $kind ->
    [payment-mode] اخترت السؤال عن مكان نقل طرق الدفع غير المعروفة: اضغط "تحديد الوجهة" قبل تشغيل الاستيراد.
    [assignment] اخترت السؤال عن مكان نقل التخصيصات غير المعروفة: اضغط "تحديد الوجهة" قبل تشغيل الاستيراد.
   *[category] اخترت السؤال عن مكان نقل الفئات غير المعروفة: اضغط "تحديد الوجهة" قبل تشغيل الاستيراد.
}

excel-column-data = بيانات_Excel
excel-column-destination = { $kind ->
    [payment-mode] طريقة_الدفع_Radinus
    [assignment] التخصيص_Radinus
   *[category] الفئة_Radinus
}
excel-association-help = أمام كل قيمة آتية من ورقتك، اختر القيمة المقابلة في Radinus التي يجب ترتيبها فيها. الصف المتروك فارغًا يبقى بلا تصنيف.
excel-association-none = لا توجد قيمة غير معروفة: كل ما تحمله ورقتك موجود بالفعل في Radinus.

excel-imported = اكتمل الاستيراد: { $count } عملية مكتوبة، { $refused } صف مرفوض، { $created } قيمة من البيانات الأساسية تم إنشاؤها.
excel-report-title = تقرير الاستيراد
excel-column-row = صف Excel
excel-column-content = المحتوى
excel-column-reason = سبب الرفض
excel-nothing-refused = جميع صفوف ورقتك تم إدخالها: لا يوجد أي رفض.

excel-refused-date = تاريخ غائب أو غير مقروء
excel-refused-amount = مبلغ غائب أو غير مقروء
excel-refused-amount-both = مبلغ في عمود المدين وآخر في عمود الدائن: يتعذر الاختيار
excel-refused-amount-missing = لا مدين ولا دائن في هذا الصف

# ---------------------------------------------------------------------------
# المرحلة 16 — العمليات الدورية (F15، F38، F16).
# ---------------------------------------------------------------------------

window-recurring-list-title = قائمة العمليات الدورية
window-recurring-form-title = بطاقة تحديد قاعدة توليد العملية الدورية
window-recurring-calendar-title = اقتراح جدول العمليات المراد إدراجها في حساباتك المصرفية

recurring-column-label = الوصف
recurring-none = لا توجد قاعدة متكررة مسجلة.
recurring-help = اختر قاعدة، ثم الجدول لرؤية تواريخ الاستحقاق التي تقترحها.
recurring-title-calendar = اقتراح جدول تواريخ الاستحقاق
recurring-deleted = { $count ->
    [0] لم يتم حذف أي قاعدة.
    [one] تم حذف قاعدة واحدة. تبقى عملياتها في الحساب.
    [two] تم حذف قاعدتين. تبقى عملياتهما في الحسابات.
    [few] تم حذف { $count } قواعد. تبقى عملياتها في الحسابات.
    [many] تم حذف { $count } قاعدة. تبقى عملياتها في الحسابات.
   *[other] تم حذف { $count } قاعدة. تبقى عملياتها في الحسابات.
}
recurring-gone = هذه القاعدة لم تعد موجودة.
recurring-delete-question = حذف القواعد المحددة؟ العمليات التي أدرجتها بالفعل ستبقى في حساباتك.

recurring-group-identity = التعريف والحساب المصرفي المعني
recurring-group-nomenclature = البيانات الأساسية
recurring-group-amount = تحديد مبلغ العملية
recurring-group-period = تحديد الفترة
recurring-group-ending = شروط انتهاء الفترة
recurring-group-produced = معلومات عن العمليات المدرجة بالفعل ( للاطلاع فقط )

recurring-field-id = معرف العملية
recurring-field-account = الحساب الهدف
recurring-field-label = الوصف
recurring-field-category = الفئة
recurring-field-mode = طريقة الدفع
recurring-field-assignment = التخصيص
recurring-field-payee = الطرف المقابل / التجار
recurring-field-project = المشروع
recurring-field-direction = نوع العملية
recurring-field-amount = المبلغ
recurring-field-next = تاريخ العملية التالية
recurring-field-every = ثم كل
recurring-field-end-date = تاريخ النهاية
recurring-field-repeat = عدد التكرارات
recurring-field-guid = GUID العملية
recurring-field-produced-count = عدد العمليات المدرجة
recurring-field-produced-last = تاريخ آخر عملية مدرجة
recurring-field-produced-total = إجمالي المبالغ المولدة

recurring-unit-day = يوم
recurring-unit-week = أسبوع
recurring-unit-month = شهر
recurring-unit-quarter = ربع سنة
recurring-unit-year = سنة
recurring-ending-no-limit = بلا حد
recurring-ending-until-date = بتاريخ نهاية
recurring-ending-repeat-count = عدد التكرارات

recurring-title-erase = حذف العمليات التي أدرجتها هذه القاعدة
recurring-erase-question = { $count ->
    [zero] لم تدرج هذه القاعدة أي عملية في حساباتك.
    [one] أدرجت هذه القاعدة عملية واحدة في حساباتك. هل تريد حذفها؟ سيُعاد حساب الأرصدة، ولن تتراجع القاعدة.
    [two] أدرجت هذه القاعدة عمليتين في حساباتك. هل تريد حذفهما؟ سيُعاد حساب الأرصدة، ولن تتراجع القاعدة.
    [few] أدرجت هذه القاعدة { $count } عمليات في حساباتك. هل تريد حذفها كلها؟ سيُعاد حساب الأرصدة، ولن تتراجع القاعدة.
    [many] أدرجت هذه القاعدة { $count } عملية في حساباتك. هل تريد حذفها كلها؟ سيُعاد حساب الأرصدة، ولن تتراجع القاعدة.
   *[other] أدرجت هذه القاعدة { $count } عملية في حساباتك. هل تريد حذفها كلها؟ سيُعاد حساب الأرصدة، ولن تتراجع القاعدة.
}
recurring-erase-none = لم تدرج هذه القاعدة أي عملية بعد.
recurring-erased = { $count ->
    [0] لم يتم حذف أي عملية.
    [one] تم حذف عملية واحدة، وأعيد حساب الأرصدة.
    [two] تم حذف عمليتين، وأعيد حساب الأرصدة.
    [few] تم حذف { $count } عمليات، وأعيد حساب الأرصدة.
    [many] تم حذف { $count } عملية، وأعيد حساب الأرصدة.
   *[other] تم حذف { $count } عملية، وأعيد حساب الأرصدة.
}

recurring-calendar-help = احذف بسلة المهملات تواريخ الاستحقاق التي لا تريدها، ثم أكد لإدراجها.
recurring-calendar-none = لا يوجد تاريخ استحقاق لاقتراحه: تحقق من تاريخ العملية التالية ومن حساب قواعدك.
recurring-calendar-column-account = الحساب
recurring-calendar-column-date = التاريخ
recurring-calendar-column-label = الوصف
recurring-calendar-column-amount = المبلغ
recurring-calendar-column-category = الفئة
recurring-calendar-column-assignment = التخصيص
recurring-calendar-column-mode = طريقة الدفع
recurring-calendar-column-payee = الطرف المقابل
recurring-calendar-column-project = المشاريع
recurring-calendar-removed = { $count ->
    [zero] لم يتم سحب أي تاريخ استحقاق من الاقتراح.
    [one] تم سحب تاريخ استحقاق واحد من الاقتراح.
    [two] تم سحب تاريخي استحقاق من الاقتراح.
    [few] تم سحب { $count } تواريخ استحقاق من الاقتراح.
    [many] تم سحب { $count } تاريخ استحقاق من الاقتراح.
   *[other] تم سحب { $count } تاريخ استحقاق من الاقتراح.
}
recurring-title-insert = إدراج تواريخ الاستحقاق المحددة في الحسابات
recurring-nothing = لم يبق أي تاريخ استحقاق للإدراج.
# السؤال المطروح قبل الكتابة: إدراج جدول ينشئ عمليات حقيقية
# في حسابات حقيقية، وهذا لا يتم بنقرة شاردة.
recurring-insert-question = { $count ->
    [zero] لا يوجد تاريخ استحقاق للإدراج.
    [one] إدراج تاريخ الاستحقاق هذا في حسابك؟ سيتم إنشاء عملية وإعادة حساب الأرصدة.
    [two] إدراج تاريخي الاستحقاق هذين في حساباتك؟ سيتم إنشاء عمليتين وإعادة حساب الأرصدة.
    [few] إدراج تواريخ الاستحقاق هذه البالغة { $count } في حساباتك؟ سيتم إنشاء عدد مماثل من العمليات وإعادة حساب الأرصدة.
    [many] إدراج تواريخ الاستحقاق هذه البالغة { $count } في حساباتك؟ سيتم إنشاء عدد مماثل من العمليات وإعادة حساب الأرصدة.
   *[other] إدراج تواريخ الاستحقاق هذه البالغة { $count } في حساباتك؟ سيتم إنشاء عدد مماثل من العمليات وإعادة حساب الأرصدة.
}
recurring-inserted = { $count ->
    [zero] لم يتم إدراج أي عملية.
    [one] تم إدراج عملية واحدة. تستأنف القاعدة بعد آخر تاريخ استحقاق مدرج.
    [two] تم إدراج عمليتين. تستأنف القواعد بعد آخر تاريخ استحقاق مدرج لها.
    [few] تم إدراج { $count } عمليات. تستأنف القواعد بعد آخر تاريخ استحقاق مدرج لها.
    [many] تم إدراج { $count } عملية. تستأنف القواعد بعد آخر تاريخ استحقاق مدرج لها.
   *[other] تم إدراج { $count } عملية. تستأنف القواعد بعد آخر تاريخ استحقاق مدرج لها.
}

recurring-refusal-label-required = إدخال الوصف إلزامي
recurring-refusal-date-required = إدخال تاريخ العملية التالية إلزامي
recurring-refusal-date-too-old = يجب أن يكون تاريخ العملية التالية أكبر من أو يساوي سنة 2000
recurring-refusal-account-gone = الحساب المصرفي المحدد غير موجود، يرجى اختيار حساب جديد لجعل القاعدة قابلة للتطبيق
recurring-refusal-end-required = في حالة وجود تاريخ نهاية، يجب إدخال التاريخ
recurring-refusal-end-before-start = لا يمكن أن يكون تاريخ النهاية أقل من تاريخ العملية التالية
recurring-refusal-end-too-far = لا يمكن أن يتجاوز الفارق بين تاريخ العملية التالية وتاريخ النهاية 10 000 يوم

# --- المرحلة 15 — المطبوعات والتقارير -------------------------------
# العنوان الكبير للشريط، منقول حرفاً بحرف من تقرير WinDev الأصلي.
print-operations-title = قائمة العمليات المصرفية والعمليات الفرعية
print-menu-operations-pdf = الطباعة في ملف PDF
print-recap-title = ملخص حسب الفئة
print-recap-count = الصفوف
print-row-count = عدد الصفوف:
print-total-debit = إجمالي المدين:
print-total-credit = إجمالي الدائن:
print-final-balance = الرصيد النهائي:
print-licence = Radinus برنامج حر يُوزَّع بموجب رخصة GNU GPL الإصدار 3 أو أحدث
print-nothing = لا يوجد ما يُطبع.
print-done = تمت طباعة التقرير وفتحه: "{ $file }".
print-failed = الطباعة غير ممكنة: { $reason }
# تمت كتابة ملف PDF فعلاً، لكن النظام لم يعرف كيف يفتحه: نقول ذلك دون
# الإيحاء بالفشل، ما دام الملف موجوداً.
print-not-opened = تمت طباعة التقرير في "{ $file }"، لكن نظامك لم يعرف كيف يفتحه وحده.

# --- تقرير RIB (F32) --------------------------------------------------
# عناوين كشف الهوية المصرفية، منقولة من المستند الأصلي.
rib-title = كشف الهوية المصرفية
rib-bank = البنك:
rib-national = RIB - المعرف الوطني للحساب
rib-establishment = المؤسسة
rib-branch = الفرع
rib-number = رقم الحساب
rib-key = مفتاح RIB
rib-domiciliation = عنوان الفرع
rib-iban = IBAN - المعرف الدولي للحساب
rib-bic = BIC - المعرف الدولي للمؤسسة
rib-holder = صاحب الحساب

# --- نافذة F32 ----------------------------------------------------
window-rib-title = طباعة RIB ( كشف الهوية المصرفية )
rib-group-bank = البنك
rib-group-holder = صاحب الحساب
rib-group-details = البيانات المصرفية
rib-field-bank = اسم البنك
rib-field-domiciliation = عنوان الفرع
rib-field-holder = اسم صاحب الحساب
rib-field-address = العنوان
rib-field-establishment = المؤسسة
rib-field-branch = الفرع
rib-field-number = رقم الحساب
rib-field-key = مفتاح RIB
rib-field-bic = BIC (Bank Identifier Code)
rib-field-iban = IBAN (International Bank Account Number )
rib-conditions = شروط استخدام مهمة يجب احترامها إلزامياً في حالة الطباعة
rib-declaration = أنا الموقع أدناه، مستخدم البرنامج، أصرح بشرفي:
rib-declaration-first = - أؤكد أنني تحققت لدى بنكي من أن البيانات المصرفية الواردة في هذه النافذة صحيحة ومطابقة لإرادتي. وأؤكد بالطريقة نفسها أنني ألتزم بالتحقق من أن البيانات الواردة في تقرير طباعة RIB صحيحة ومطابقة لإرادتي. تتم هذه الطباعة ويتم استخدام RIB على مسؤوليتي الكاملة
rib-declaration-second = - أن أكون صاحب الحساب الذي سيُطبع RIB الخاص به، وألا أستعمل وظائف هذا البرنامج لغرض مخالف للقانون.
rib-title-print = الطباعة على الطابعة
rib-title-pdf = الطباعة في ملف PDF
# المربع ليس تحذيراً زخرفياً: ما دام غير محدد، يبقى الزران مطفأين
# (قرار Fabrice، 01/08/2026).
rib-declaration-required = حدد إقرار الشرف لتتمكن من الطباعة.
rib-help = تحقق من بياناتك، وحدد الإقرار، ثم اطبع.
rib-account-gone = هذا الحساب المصرفي غير موجود.
rib-fields-read-only = هذه البيانات تأتي من بطاقة الحساب: صححها في البطاقة لتتغير هنا.
rib-printed = تم إرسال RIB إلى طابعتك الافتراضية.
rib-print-failed = الطباعة غير ممكنة: { $reason }
rib-pdf-done = تمت طباعة RIB وفتحه: "{ $file }".
rib-pdf-not-opened = تمت طباعة RIB في "{ $file }"، لكن نظامك لم يعرف كيف يفتحه وحده.
menu-accounts-bank-details = إصدار كشف الهوية المصرفية

# اختيار الطابعة. يطرح Radinus السؤال بنفسه: لا يفتح أي من طرق العرض
# الثلاثة مربع حوار الطباعة الخاص بالنظام.
print-choose-printer = على أي طابعة تريد الطباعة؟
print-do-print = طباعة
rib-printed-on = تم إرسال RIB إلى الطابعة "{ $printer }".
ui-cancel = إلغاء

# لم يعرف النظام تسمية أي طابعة: نطبع رغم ذلك على الطابعة الافتراضية
# بدلاً من تعطيل المستخدم.
print-printers-unknown = لم يعرف نظامك تسمية أي طابعة: أُرسل المستند إلى الطابعة الافتراضية.

print-menu-operations-printer = الطباعة على الطابعة
print-sent-on = تم إرسال التقرير إلى الطابعة "{ $printer }".
print-sent-default = تم إرسال التقرير إلى طابعتك الافتراضية.

# --- المرحلة 17 — العمليات على قاعدة البيانات -------------------
backup-archive = أرشيف Radinus
backup-no-database = لا توجد قاعدة بيانات مفتوحة.
backup-done = تمت كتابة النسخة الاحتياطية لقاعدة البيانات "{ $base }" في "{ $file }". لا تتأثر قواعد البيانات الأخرى.
backup-failed = النسخ الاحتياطي غير ممكن: { $reason }
backup-not-started = تعذّر بدء النسخ الاحتياطي:
restore-unreadable = هذا الملف ليس أرشيف Radinus قابلاً للقراءة: { $reason }
# يقول السؤال ما الذي سيُفقد قبل أن يُفقد. وقد قُرئ الأرشيف في تلك
# اللحظة: ما يعلنه أمر مؤكد.
restore-question = استعادة "{ $file }" في قاعدة البيانات "{ $base }"؟ سيُمحى كل المحتوى الحالي لهذه القاعدة ويُستبدل، وسيُفقد كل ما فيها. لا تُمَسّ قواعد البيانات الأخرى.
restore-done = تمت استعادة قاعدة البيانات "{ $base }": { $accounts } حسابات و{ $operations } عملية. لا تُمَسّ قواعد البيانات الأخرى.
restore-failed = الاستعادة غير ممكنة: { $reason }
restore-empty-fields = الحقول الفارغة التي قُرئت كقيمة صفرية: { $count }.


# --- سجل العمليات التقنية (المرحلة 17) --------------------
# الحالات الثلاث في Ajoute_Log عنده، بحروف كبيرة كما عنده.
journal-status-success = نجاح
journal-status-failure = فشل
journal-status-repaired = تم الإصلاح
journal-step-reindex = إصلاح جدول قاعدة البيانات
journal-step-refill = البيانات الأساسية للنظام فارغة: أُعيدت القيم الافتراضية
journal-step-table-created = جدول مفقود من قاعدة البيانات: أُعيد إنشاؤه فارغًا
journal-step-column-added = عمود مفقود من الجدول: أُضيف بقيمته الافتراضية

# --- Protection par mot de passe (05/08/2026) ---
password-protect = الحماية بكلمة مرور
window-password-form-title = الحماية بكلمة مرور
password-ask = قاعدة البيانات هذه محمية. أدخل كلمة المرور الخاصة بها.
password-group-database = قاعدة البيانات المعنية
password-group-password = كلمة المرور
password-group-warning = قبل التأكيد
password-field-old = كلمة المرور القديمة
password-field-new = كلمة المرور الجديدة
password-field-repeat = أعد كتابة كلمة المرور الجديدة
password-hint = اترك القديمة فارغة إذا لم تكن قاعدة البيانات محمية بعد. اترك الجديدتين فارغتين لإزالة الحماية.
password-lost-warning = كلمة مرور ضائعة تعني قاعدة بيانات ضائعة: لا شيء يسمح باستعادتها. أما النسخ الاحتياطية فتبقى غير مشفَّرة.
password-show = إظهار كلمة المرور
password-remove-question = إزالة الحماية عن قاعدة البيانات هذه؟
password-mismatch = الإدخالان لكلمة المرور الجديدة مختلفان
password-wrong = كلمة المرور غير صحيحة
database-too-recent = حُفظت هذه القاعدة بإصدار أحدث من Radinus (إصدار القاعدة { $found }؛ هذا الإصدار يقرأ حتى الإصدار { $supported }). حدِّث Radinus لفتحها.
database-not-radinus = هذا الملف ليس قاعدة بيانات Radinus.
database-unreadable = تعذّرت قراءة القاعدة: { $reason }
password-close-first = أغلق قاعدة البيانات هذه قبل تغيير كلمة المرور
password-now-protected = قاعدة البيانات محمية بكلمة مرور
password-now-clear = قاعدة البيانات لم تعد محمية
journal-step-date-fixed = تصحيح عملية بلا تاريخ
journal-step-circular = حذف عملية غير متسقة: مرجع دائري
journal-step-flag-parent-true = علامة خاطئة EstParent=Faux على عملية رئيسية
journal-step-flag-parent-false = علامة خاطئة EstParent=Vrai على عملية رئيسية
journal-step-flag-child = علامة خاطئة EstParent=Vrai على عملية فرعية
journal-step-orphan = حذف عملية فرعية يتيمة
journal-step-third-level = حذف عملية فرعية مرتبطة بعملية فرعية أخرى
journal-step-coherence = إعادة حساب عامة للاتساق بين العمليات الفرعية والعمليات الرئيسية
journal-step-balances = إعادة حساب جميع أرصدة جميع الحسابات
journal-step-vacuum = تحسين ملف قاعدة البيانات
journal-step-analyze = تحديث إحصائيات البحث
journal-step-backup-begin = بداية النسخ الاحتياطي لقاعدة البيانات
journal-step-backup-end = نهاية النسخ الاحتياطي لقاعدة البيانات
journal-step-restore-begin = بداية استعادة قاعدة البيانات من الأرشيف
journal-step-restore-end = نهاية استعادة قاعدة البيانات من الأرشيف
journal-step-restore-read = قراءة الأرشيف

# --- نافذة السجل (⌘H) -----------------------------------------
window-journal-title = سجل آخر عملية تقنية
journal-column-step = الخطوة
journal-column-file = الملف
journal-column-table = الجدول
journal-column-status = الحالة
journal-column-error = الخطأ
journal-column-comments = الملاحظات
journal-empty = لم تُنفَّذ أي عملية تقنية بعد منذ فتح البرنامج.
journal-help = لا يحتفظ السجل إلا بآخر عملية تقنية: نسخ احتياطي أو استعادة أو إصلاح أو محو أو فتح قاعدة بيانات.

# --- الإصلاح ------------------------------------------------------
menu-file-repair-running = جارٍ الإصلاح والتحسين…
repair-done = { $anomalies ->
    [0] انتهى إصلاح قاعدة البيانات "{ $base }": لم يُعثر على أي اختلال. عدد الخطوات المسجلة: { $lines }. لا تتأثر قواعد البيانات الأخرى.
    [one] انتهى إصلاح قاعدة البيانات "{ $base }": تم إصلاح اختلال واحد. عدد الخطوات المسجلة: { $lines }. لا تتأثر قواعد البيانات الأخرى.
    [two] انتهى إصلاح قاعدة البيانات "{ $base }": تم إصلاح اختلالين. عدد الخطوات المسجلة: { $lines }. لا تتأثر قواعد البيانات الأخرى.
    [few] انتهى إصلاح قاعدة البيانات "{ $base }": تم إصلاح { $anomalies } اختلالات. عدد الخطوات المسجلة: { $lines }. لا تتأثر قواعد البيانات الأخرى.
    [many] انتهى إصلاح قاعدة البيانات "{ $base }": تم إصلاح { $anomalies } اختلالاً. عدد الخطوات المسجلة: { $lines }. لا تتأثر قواعد البيانات الأخرى.
   *[other] انتهى إصلاح قاعدة البيانات "{ $base }": تم إصلاح { $anomalies } اختلال. عدد الخطوات المسجلة: { $lines }. لا تتأثر قواعد البيانات الأخرى.
}
repair-failed = الإصلاح غير ممكن: { $reason }

journal-status-started = قيد التنفيذ
journal-status-finished = منتهٍ
journal-step-backup-table = كتابة الجدول في الأرشيف
journal-step-backup-write = كتابة الأرشيف
journal-step-backup-verified = التحقق من الأرشيف المكتوب: ملفات أُعيدت قراءتها / متوقعة، سجلات أُعيدت قراءتها / مكتوبة
journal-step-backup-total = إجمالي ما تم حفظه: السجلات، البيانات، حجم الملف
journal-step-restore-table = قراءة الجدول من الأرشيف
journal-step-restore-missing = الملف غير موجود في الأرشيف: لن يُستعاد هذا الجدول
journal-step-restore-wipe = محو كامل لمحتوى قاعدة البيانات قبل الاستعادة
journal-step-restore-write = الكتابة في قاعدة البيانات
journal-step-restore-total = إجمالي ما تمت استعادته: الحسابات، العمليات
journal-step-restore-empty-fields = الحقول الفارغة التي مُلئت أثناء القراءة
backup-verify-mismatch = لا يُقرأ الأرشيف المكتوب كما كُتب: لا تثق به، وأعد النسخ الاحتياطي.

# --- مرفقات العملية (F28، المرحلة 17) -----------------
window-attachments-title = مرفقات العملية
attachment-filter = المستندات المقبولة
attachment-none = لا تحمل هذه العملية أي مرفق.
attachment-title-add = إرفاق مستند بهذه العملية
attachment-title-open = فتح المرفق
attachment-title-remove = إزالة المرفق وإرسال ملفه إلى سلة المهملات
# حالة الملف على القرص. "غير قابل للتحقق" ليس اعترافاً مجانياً بالجهل:
# البصمات القادمة من Radinus 1.9.3 مبتورة بفعل صيغة النسخة الاحتياطية،
# والحكم على ملف بناءً عليها يعني الاتهام اعتباطاً.
attachment-state-ok = سليم
attachment-state-changed = معدَّل
attachment-state-missing = الملف غير موجود
attachment-state-unknown = غير قابل للتحقق
attachment-added = تم إرفاق "{ $name }" بالعملية.
attachment-removed = أُزيل المرفق، وملفه في سلة المهملات.
attachment-removed-kept = أُزيل المرفق، لكن لم يمكن نقل ملفه إلى سلة المهملات.
attachment-remove-question = إزالة "{ $name }" من هذه العملية؟ سيُرسل ملفه إلى سلة المهملات.
attachment-opened = تم فتح "{ $name }".
attachment-opened-changed = تم فتح "{ $name }"، لكن محتواه تغير منذ إرفاقه.
attachment-gone = هذا المرفق لم يعد موجوداً.
attachment-file-missing = ملف "{ $name }" غير موجود على القرص.
attachment-failed = العملية غير ممكنة: { $reason }
attachment-save-first = احفظ العملية أولاً: المرفق يرتبط بعملية موجودة.
attachment-refusal-missing = هذا الملف غير موجود.
attachment-refusal-extension = هذا النوع من الملفات غير مقبول. المقبول: pdf, jpeg, jpg, png, bmp, tiff, gif, webp, xls, xlsx, doc, docx, odt, rtf, txt, json, xml.
attachment-refusal-operation = العملية المراد إرفاق هذا المستند بها غير موجودة.
journal-step-backup-attachments = المرفقات المضافة إلى الأرشيف
journal-step-backup-attachment-missing = المرفق غير موجود على القرص: سيغيب عن الأرشيف
journal-step-restore-attachments = المرفقات المستخرجة من الأرشيف
attachment-title-replace = استبدال مستند هذا المرفق
attachment-replaced = تم استبدال المستند بـ "{ $name }".

# ---------------------------------------------------------------------
# F08 — قائمة "أدوات" في بطاقة الحساب.
#
# مدخلاتها الثلاثة منقولة من WLangage الخاص بـ Fabrice (مجلد
# "Information import export base piece jointe"): حساب الرصيد الابتدائي
# المطابق، وإحصائيات الحساب، وحذف جميع عملياته. لا تعمل القائمة إلا في
# وضع التعديل (قرار 02/08/2026): عند الإنشاء لا يوجد ما يُحسب، وفي وضع
# الاطلاع لا تفعل البطاقة سوى العرض.
# ---------------------------------------------------------------------

account-tools = أدوات
account-tools-initial-balance = تحديد الرصيد الابتدائي المطابق
account-tools-statistics = إحصائيات الحساب المصرفي
account-tools-delete-operations = حذف جميع عمليات الحساب

# سؤال الحساب، منقول حرفاً بحرف من الأصل. { $total } هو إجمالي العمليات
# المطابقة، مكتوب مسبقاً بالصيغة النقدية.
account-initial-balance-question =
    لحساب الرصيد الابتدائي المطابق بالنظر إلى العمليات الموجودة في هذا الحساب، يرجى إدخال الرصيد الحالي لدى بنكك
    سيُحسب الرصيد الابتدائي المطابق على أنه يساوي:
    { "[" }الرصيد البنكي الحالي] - [إجمالي العمليات المطابقة ({ $total }) ].
    { "" }
    لتفادي إعادة إدخال هذه القيمة، يجب أن تكون قائمة العمليات المصرفية في هذا الحساب محدثة تماماً.

account-statistics-none = لا توجد عمليات

# الأسطر الأربعة عشر في Info() عنده. الخطأ المطبعي "pengagés" في الأصل
# مصحح، بقرار Fabrice في 02/08/2026 — مثل "Bank Identifier Code" في
# البطاقة نفسها.
account-statistics =
    إجمالي عدد العمليات في هذا الحساب: { $count }
    { "" }
    عدد العمليات المطابقة في هذا الحساب: { $pointed }
    مبلغ المدين المطابق: { $pointedDebits }
    مبلغ الدائن المطابق: { $pointedCredits }
    الفرق بين الدائن والمدين المطابقين: { $pointedDifference }
    { "" }
    عدد العمليات المحجوزة في هذا الحساب: { $committed }
    مبلغ المدين المحجوز: { $committedDebits }
    مبلغ الدائن المحجوز: { $committedCredits }
    الفرق بين الدائن والمدين المحجوزين: { $committedDifference }
    { "" }
    عدد العمليات المخططة في هذا الحساب: { $planned }
    مبلغ المدين المخطط: { $plannedDebits }
    مبلغ الدائن المخطط: { $plannedCredits }
    الفرق بين الدائن والمدين المخططين: { $plannedDifference }
    { "" }
    أقدم عملية: { $first }
    أحدث عملية: { $last }

# الحاجز المزدوج للحذف. { $word } هي كلمة "نعم" في اللغة الجارية — من يتحدث
# الإسبانية ولو طُلب منه كتابة OUI لما فهم (قرار Fabrice، 02/08/2026).
account-delete-operations-question =
    هل أنت متأكد من حذف جميع العمليات الموجودة في الحساب المصرفي؟
    للتأكيد اكتب { $word } في الحقل أدناه ثم أكّد

account-delete-operations-done =
    { $count ->
        [0] لم يتم حذف أي عملية.
        [one] تم حذف عملية واحدة.
        [two] تم حذف عمليتين.
        [few] تم حذف { $count } عمليات.
        [many] تم حذف { $count } عملية.
       *[other] تم حذف { $count } عملية.
    }

# ---------------------------------------------------------------------
# محدد قاعدة البيانات واختيار اللغة (02/08/2026)
#
# قرارات اتُّخذت في نقاش مع Fabrice: لم يعد Radinus ينشئ قاعدة بيانات دون
# إذن؛ ومن دون لغة في الإعدادات يطلب اللغة قبل كل شيء آخر؛ وتُعدّ قاعدة
# بيانات كل مجلد في databases/ يحتوي على radinus.sqlite، أيًّا كان اسمه.
#
# نافذة اختيار اللغة ليس لها أي مفتاح هنا: فهي لا تستعمل أي جملة، وهذا ما
# يتيح فهمها قبل أن نعرف أي لغة يتحدث المستخدم.
# ---------------------------------------------------------------------

window-database-selector-title = قواعد البيانات
window-database-form-title = قاعدة بيانات جديدة
database-group-identity = تعريف قاعدة البيانات
database-group-restore = تهيئة قاعدة البيانات ببيانات من نسخة احتياطية
database-choose-backup = اختيار ملف النسخة الاحتياطية
database-no-backup = لم يتم اختيار نسخة احتياطية: ستُنشأ قاعدة البيانات فارغة.

databases-column-label = القاعدة
databases-column-comment = تعليق
databases-column-folder = المجلد
databases-column-created = تاريخ الإنشاء

databases-none = لا توجد قاعدة بيانات حتى الآن: أنشئ واحدة.
databases-help = اختر قاعدة البيانات المراد فتحها، أو أنشئ واحدة جديدة.
databases-select = اختر أولًا قاعدة بيانات من القائمة.
databases-tools = أدوات
databases-title-open = فتح هذه القاعدة

database-created = تم إنشاء قاعدة البيانات "{ $label }".
database-field-label = اسم قاعدة البيانات
database-field-comment = تعليق
database-label-required = أعطِ اسمًا لهذه القاعدة: فهو ما يميزها عن غيرها.
database-gone = لم تعد هذه القاعدة موجودة: فقد نُقلت أو حُذفت منذ فتح هذه النافذة.

# حذف قاعدة بيانات (02/08/2026). يذهب المجلد إلى سلة مهملات النظام، مثل
# المرفقات: قاعدة حُذفت خطأً تعود بنقرة يمنى. أما القاعدة المفتوحة فمرفوضة
# — Radinus يمسك ملفها.
databases-title-delete = حذف هذه القاعدة
database-delete-question =
    هل أنت متأكد من حذف قاعدة البيانات "{ $label }"؟
    { "" }
    يذهب مجلدها كله إلى سلة المهملات: العمليات والحسابات والمرفقات.
    للتأكيد، اكتب { $word } في الحقل أدناه ثم أكّد.
database-in-use = هذه القاعدة مفتوحة: لا يستطيع Radinus حذفها. افتح واحدة أخرى أولًا.
database-deleted = قاعدة البيانات "{ $label }" في سلة المهملات.

# **Only in the snap** (29/12/2026, P-95): a database is erased for good there,
# and the question says so.
database-delete-question-forever =
    هل أنت متأكد من حذف قاعدة البيانات "{ $label }"؟
    { "" }
    سيُحذف مجلدها كله نهائيًا دون المرور بسلة المهملات: العمليات والحسابات والمرفقات. لن يكون من الممكن استرجاع أي شيء.
    للتأكيد، اكتب { $word } في الحقل أدناه ثم أكّد.
database-deleted-forever = حُذفت قاعدة البيانات "{ $label }" نهائيًا.

# للمحدد وضعان (Fabrice، 02/08/2026). إذا فُتح أثناء الاستعمال، فهو لا يعرف
# الفتح: نافذة Radinus تُبنى مرة واحدة ولا تُهدم أبدًا، ولا شيء يستطيع أن
# ينسيها القاعدة التي تعرضها. نطّلع، ننشئ، نحذف — ولتغيير القاعدة، نخرج.
database-quit-first = لفتح هذه القاعدة، أغلق Radinus ثم أعد تشغيله: سيعرضها عليك المحدد عند البدء.


# --- F01 — نافذة الاستقبال (المرحلة 17 مكرر، 03/08/2026) ----------------
#
# أول إضافة في 2.0.0 على 1.9.3: لم تعد نافذة الاستقبال تحمل الشريط وحده.
# القاعدة التي تحكمها مكتوبة في الوثيقة 04 F01: إنها العرض بدون نقرة واحدة،
# ولا يدخلها شيء يحتاج إلى ضبط.
#
# يحمل عنوانا المخطط الحلقي الشهر كاملًا بدل أن تلصقهما النافذة طرفًا بطرف:
# "المصروفات ... — أغسطس 2026" ليس لها ترتيب الكلمات نفسه في اللغات الثلاث،
# وFluent وحدها تعرف أين الفراغ.

window-main-title = Radinus
welcome-month = { $month } { $year }
welcome-accounts-count = { $count ->
    [0] لا يوجد حساب مفتوح
    [one] حساب مفتوح واحد
    [two] حسابان مفتوحان
    [few] { $count } حسابات مفتوحة
    [many] { $count } حسابًا مفتوحًا
   *[other] { $count } حساب مفتوح
}
welcome-total-bank = الرصيد البنكي
welcome-total-real = الرصيد الفعلي
welcome-total-final = الرصيد النهائي
welcome-total-real-detail = مطابق + محجوز
welcome-total-final-detail = مطابق + محجوز + مخطط
welcome-accounts = حساباتك
# The tick box of an account on the home window (Fabrice, 07/10/2026), and the
# line that says so when not every account is counted. No plural on purpose:
# « counted: 3 of 5 » reads the same whatever the numbers.
welcome-accounts-counted = الحسابات المحتسبة في المجاميع: { $count } من { $total }
welcome-tile-counted = احتساب هذا الحساب في المجاميع
welcome-tile-bank = في البنك
welcome-tile-real = الفعلي
welcome-tile-final = النهائي
welcome-spending = النفقات — { $month }
welcome-earning = الإيرادات — { $month }
ui-legend-budget-lines = بنود الميزانية
ui-legend-categories = الفئات
welcome-nothing = لا توجد أي عملية هذا الشهر.
welcome-open-account = معلومة: انقر على حساب لفتح عملياته.
welcome-no-account = لا يوجد حساب مصرفي حتى الآن.
welcome-no-account-create = أنشئ حسابًا مصرفيًا بالنقر هنا
welcome-previous-month = الشهر السابق
welcome-next-month = الشهر التالي
welcome-refresh = إعادة قراءة الكل


# --- F39 — التفضيلات (المرحلة 17 ثالثًا، 03/08/2026) ---------------------
#
# مكان العلامة النقدية يعيش هنا، إلى جانب الفاصلين: فهو يتبع اللغة لا
# العملة. "before" يضع العلامة أمام الرقم، وأي قيمة أخرى تضعها خلفه. ولا
# تُكتب أي علامة نقدية في هذا الملف: "الفرنسية" لا تعني "اليورو".

ui-money-sign-position = after
window-preferences-title = التفضيلات
menu-settings-preferences = التفضيلات…
menu-settings-show-main = عرض النافذة الرئيسية
menu-settings-folders = مجلدات Radinus
preferences-branch-display = العرض
preferences-leaf-language = اللغة
preferences-leaf-currency = العملة
preferences-field-language = لغة البرنامج:
preferences-field-currency = العملة المعروضة:
preferences-field-custom = علامة العملة:
preferences-currency-system = عملة النظام
preferences-currency-euro = يورو
preferences-currency-dollar = دولار
preferences-currency-canadian = دولار كندي
preferences-currency-cfa = فرنك أفريقي
preferences-currency-cfp = فرنك المحيط الهادئ
preferences-currency-swiss = فرنك سويسري
preferences-currency-none = لا شيء
preferences-currency-custom = مخصص
preferences-currency-system-is = يعلن نظامك:
preferences-currency-system-silent = لا يعلن نظامك أي عملة: ستُعرض المبالغ باليورو.
preferences-custom-required = اكتب علامة عملتك قبل الحفظ.
preferences-saved = تم حفظ التفضيلات.
preferences-help = اختر خيارًا من الشجرة، ثم احفظ.
preferences-sign-too-long = علامة العملة تتسع لـ 8 أحرف على الأكثر.
preferences-sign-not-a-number = لا يمكن أن تحتوي علامة العملة على رقم ولا على علامة حسابية ولا على فاصلة: فـ Radinus يزيلها عند قراءة مبلغ، و"120" تصبح "12".
preferences-leaf-zoom = حجم العرض
preferences-field-zoom = التكبير:
preferences-zoom-reset = القيمة الافتراضية
preferences-zoom-hint = كل شيء يكبر معًا: النص والأيقونات والأعمدة. دون 100 %، يتسع على الشاشة أكثر. أما شريط قوائم النظام وصناديق حواره فتتبع إعدادات حاسوبك لا هذه الإعدادات.

# The appearance sheet (Fabrice, 30/10/2026): light is the default.
preferences-leaf-appearance = المظهر
preferences-field-appearance = السمة:
preferences-appearance-system = اتباع النظام
preferences-appearance-light = فاتح
preferences-appearance-sepia = بني داكن
preferences-appearance-dark = داكن
preferences-appearance-hint = تُطبَّق على جميع النوافذ فور الحفظ. «اتباع النظام» يأخذ الوضع الفاتح أو الداكن لحاسوبك ويتغير معه. تبقى المطبوعات وملفات PDF فاتحة.
preferences-branch-import = الاستيراد
preferences-leaf-verification = التحقق
preferences-field-verification = العمليات المستوردة:
preferences-verification-hint = «تم التحقق»: أنت تثق في مصرفك، وتُعدّ العملية المستوردة صحيحة. «للتحقق»: كل عملية مستوردة تنتظر مراجعتك؛ ثم تغيّرها بنفسك إلى «تم التحقق» في قائمة العمليات. هذا الإعداد يسري على عمليات الاستيراد القادمة فقط.
preferences-leaf-ofx = كشوف حساب OFX
preferences-field-ofx-label = وصف العملية:
preferences-field-ofx-reference = مرجع الدفع:
preferences-ofx-choice-name = اسم العملية
preferences-ofx-choice-memo = مذكرة المصرف
preferences-ofx-choice-name-and-memo = الاسم متبوعًا بالمذكرة
preferences-ofx-choice-empty = لا شيء (يُترك فارغًا)
preferences-ofx-label-help = ما يتلقاه وصف العملية المستوردة. الاسم هو الذي يعرضه المصرف، مثل «PRLV SEPA»؛ وتضيف بعض المصارف مذكرة مفصّلة: الجهة الدائنة في الخصم المباشر، والمستفيد من التحويل وسببه. وعندما لا تكون للعملية مذكرة، يحتفظ وصفها بالاسم.
preferences-ofx-reference-help = ما يتلقاه مرجع الدفع الخاص بالعملية المستوردة، حيث يمكنك رؤيته والتصفية بحسبه. وعندما لا تكون للعملية مذكرة، يترك خيار «مذكرة المصرف» المرجع فارغًا. وإذا كانت المذكرة تكرر الاسم من قبل، فلا تُكتب مرتين.
preferences-ofx-hint = تسري هذه الإعدادات على كل كشوف حساب OFX، أيًا كانت قاعدة البيانات المفتوحة. وتُطبَّق على كشف الحساب التالي الذي يُفتح.
preferences-leaf-qif = كشوف حساب QIF
preferences-field-qif-order = ترتيب اليوم والشهر:
preferences-qif-order-ask = اسألني في كل مرة
preferences-qif-order-day-month = دائمًا يوم/شهر (05/03 = 5 مارس)
preferences-qif-order-month-day = دائمًا شهر/يوم (05/03 = 3 مايو)
preferences-qif-order-help = لا يُستخدم إلا إذا لم يكن في الملف أي تاريخ يحسم الأمر. فبمجرد أن يُثبت تاريخ مثل 24/11 الترتيب، يكون الملف هو الذي يقرر، أيًا كان هذا الإعداد.
preferences-field-qif-label = وصف العملية:
preferences-qif-label-both = الطرف المقابل + المذكرة
preferences-qif-label-payee = الطرف المقابل فقط
preferences-qif-label-memo = المذكرة فقط
preferences-qif-label-help = عندما تحمل العملية طرفًا مقابلًا ومذكرة معًا. وإذا لم تحمل إلا أحدهما، فهو الذي يُستخدم، أيًا كان هذا الإعداد.
preferences-qif-hint = تسري هذه الإعدادات على كل كشوف حساب QIF، أيًا كانت قاعدة البيانات المفتوحة. «اسألني في كل مرة» هو الخيار الأكثر أمانًا: فالملف الذي تكون تواريخه ملتبسة لا يُقرأ أبدًا عشوائيًا.
preferences-leaf-duplicates = اكتشاف العمليات المكررة
preferences-field-duplicates-days = أقصى فارق بين التاريخين (بالأيام):
preferences-duplicates-days-help = لا تُقارَن عمليتان بالمبلغ نفسه إلا إذا كان تاريخاهما متقاربين بما يكفي. كثيرًا ما يصل الدفع بالبطاقة إلى البنك بعد يومين أو ثلاثة من الشراء؛ والقيمة 0 لا تقارن إلا عمليات اليوم نفسه.
preferences-field-duplicates-likeness = تشابه النصوص:
preferences-duplicates-likeness-strict = صارم
preferences-duplicates-likeness-normal = عادي
preferences-duplicates-likeness-large = واسع
preferences-duplicates-likeness-help = مدى التشابه المطلوب بين نصين ليُعدّا النص نفسه. «صارم» يجد أقل ونادرًا ما يخطئ؛ «واسع» يجد أكثر، ويستحق نظرة أدق. لا تُحتسب التواريخ والأوقات المكتوبة في النصوص ولا الأحرف الكبيرة ولا علامات التشكيل ولا الترقيم.
preferences-field-duplicates-texts = النصوص المقارَنة:
preferences-duplicates-text-label = الوصف
preferences-duplicates-text-reference = مرجع الدفع
preferences-duplicates-texts-help = عند تحديد الاثنين، يُقارَن وصف إحدى العمليتين أيضًا بمرجع الأخرى: فبحسب إعداد كشوف OFX يصل نص البنك نفسه إلى هذا الحقل أو ذاك. المرجع نفسه يرفع المستوى؛ ومرجعان مختلفان ينزلان به إلى «للتحقق».
preferences-field-duplicates-levels = المستويات المعروضة عند الفتح:
duplicates-level-identical = مطابق
duplicates-level-probable = مرجح
duplicates-level-possible = ممكن
duplicates-level-to-verify = للتحقق
preferences-duplicates-levels-help = «مطابق»: المبلغ نفسه والتاريخ نفسه والنص نفسه، أو المعرّف نفسه الذي يعطيه البنك. «للتحقق»: المبلغ نفسه بفارق بضعة أيام، دون شيء آخر يؤيده، أو مع مرجع أو تاريخ مكتوب في النص يناقضه.
preferences-field-duplicates-ventilation = تقسيم عملية محذوفة:
preferences-duplicates-ventilation-take = نقله إلى العملية المحتفَظ بها
preferences-duplicates-ventilation-warn = التنبيه فقط
preferences-duplicates-ventilation-help = عندما تحمل العملية المحذوفة عمليات فرعية ولا تحمل العملية المحتفَظ بها أيًّا منها. للعمليتين المبلغ نفسه: فيتطابق التقسيم تمامًا. وإذا كانت كلتاهما مقسّمة، لا يُنقل شيء.
preferences-duplicates-defaults = استعادة القيم الافتراضية
preferences-duplicates-hint = تُستخدم هذه الإعدادات في نافذة «مساعد البحث عن العمليات المكررة» من قائمة الحسابات، أيًّا كانت القاعدة المفتوحة. للعملية المكررة دائمًا المبلغ نفسه، حتى آخر سنت.
preferences-duplicates-no-level = حدّد مستوى واحدًا على الأقل لعرضه.
duplicates-levels = المستويات:
duplicates-nature-double = مكررة مرتين
duplicates-nature-triple = مكررة ثلاث مرات
duplicates-nature-more = X{ $count }
duplicates-group-title = { $level } — { $nature }
duplicates-empty = لا توجد عملية مكررة مشتبه بها.
duplicates-none = لا توجد عملية مكررة مشتبه بها في هذه الفترة، بحسب إعدادات التفضيلات.
duplicates-found = المجموعات المشتبه بها: { $groups } — العمليات: { $operations }.
duplicates-hidden = مجموعات مخفية بسبب المستويات غير المحددة: { $count }.
duplicates-column-keep = الاحتفاظ بهذه
duplicates-state-kept = محتفَظ بها
duplicates-state-doomed = للحذف
duplicates-total = المجموع:
duplicates-after = بعد المعالجة:
duplicates-foot-groups = المجموعات المعالَجة:
duplicates-foot-doomed = العمليات المراد حذفها:
duplicates-foot-amount = المبلغ المراد حذفه:
duplicates-foot-before = قبل المعالجة
duplicates-foot-after = بعد المعالجة
duplicates-foot-gap = الفرق
duplicates-next = الخطوة التالية
duplicates-previous = الخطوة السابقة
duplicates-save = حفظ
duplicates-close = إغلاق المساعد
duplicates-close-question = إغلاق المساعد؟ سيضيع التحديد، ولن يُحذف شيء.
duplicates-column-state = الحالة
duplicates-column-takes = تأخذ
duplicates-recap-title = الملخص قبل الحذف
duplicates-recap-help = تحقّق مما سيُحذف وما سيُحتفظ به. القرص المرن يحفظ هذه الاختيارات؛ وسهم «الخطوة السابقة» يعيدك إلى جدول العمليات المكررة دون أي تغيير.
duplicates-confirm-takes = تأخذ: { $what }
duplicates-confirm-warnings = تنبيه:
duplicates-warning-several = «{ $label }»: احتُفظ بعدة أسطر، فلا يُنقل شيء.
duplicates-warning-both-ventilated = «{ $label }»: كلا السطرين مقسَّم، وتقسيم السطر المحذوف يذهب معه.
duplicates-warning-ventilation-lost = «{ $label }»: تقسيمها يذهب معها.
duplicates-confirm-question = لا يمكن التراجع عن ذلك. هل تؤكد الحذف؟
duplicates-nothing = لا يوجد سطر للحذف: حدّد «الاحتفاظ بهذه» على الأسطر التي تريد إبقاءها.
duplicates-stale = تغيّرت العمليات منذ البحث: أعد تشغيله قبل التأكيد.
duplicates-done = العمليات المحذوفة: { $count }. التفاصيل في السجل.
duplicates-journal-total = العمليات المحذوفة: { $count } — المبلغ: { $amount }
duplicates-journal-kept = محتفَظ بها: { $operation }
journal-step-duplicates-begin = بداية حذف العمليات المكررة
journal-step-duplicates-delete = حذف عملية مكررة
journal-step-duplicates-end = نهاية حذف العمليات المكررة
duplicates-field-category = الفئة
duplicates-field-assignment = التخصيص
duplicates-field-payment-mode = طريقة الدفع
duplicates-field-payee = المستفيد
duplicates-field-project = المشروع
duplicates-field-cheque = الشيك
duplicates-field-reference = مرجع الدفع
duplicates-field-fitid = FitID
duplicates-field-statement = رقم الكشف
duplicates-field-comment = التعليق
duplicates-field-attachments = المرفقات
duplicates-field-ventilation = التقسيم

# The columns of a table (Fabrice, 04/10/2026): each user has his own. The
# first is the last entry of the right-click menu on a table's header; the
# others are the « Table columns » leaf of the preferences, one line per
# table whose columns can be arranged, a « Reset » button facing it.
columns-reset = استعادة الأعمدة الافتراضية
# The header menu's two sub-menus (Fabrice, 05/10/2026). « columns-colour » is
# followed by the column's own title, hence its colon. Then the nine tints a
# column can take, and the entry that takes it off.
columns-show-hide = إظهار/إخفاء
columns-colour = تلوين العمود:
columns-colour-none = بلا لون
columns-colour-red = أحمر
columns-colour-orange = برتقالي
columns-colour-pink = وردي
columns-colour-pastel-green = أخضر فاتح
columns-colour-green = أخضر
columns-colour-pastel-blue = أزرق فاتح
columns-colour-blue = أزرق
columns-colour-pastel-yellow = أصفر فاتح
columns-colour-yellow = أصفر
preferences-leaf-columns = أعمدة الجداول
preferences-table-operations-list = قائمة العمليات
preferences-columns-reset = إعادة التعيين
preferences-columns-reset-all = إعادة تعيين الكل
preferences-columns-done = عادت الأعمدة إلى ترتيبها الأصلي.
preferences-columns-hint = يحتفظ كل جدول بترتيب أعمدته وبالأعمدة التي تخفيها وبعرضها. «إعادة التعيين» تعيد إليه ترتيبه الأصلي فورًا.

# The reset of the comfort settings (Fabrice, 07/10/2026): columns, home
# window, display size — and nothing else.
preferences-branch-reset = إعادة التعيين
preferences-leaf-comfort = إعدادات الراحة
preferences-comfort-reset = إعادة تعيين إعدادات الراحة
preferences-comfort-hint = يعيد إلى الحالة الأصلية أعمدة جميع الجداول، وترتيب الحسابات وخانات اختيارها في نافذة البداية، وحجم العرض، والسمة. لا تتغير اللغة ولا العملة ولا التحقق من العمليات المستوردة.
preferences-comfort-question = هل تريد إعادة تعيين إعدادات الراحة؟ ستعود أعمدة الجداول ونافذة البداية وحجم العرض والسمة إلى حالتها الأصلية.
preferences-comfort-done = تمت إعادة تعيين إعدادات الراحة.

# --- شريط الاستقبال ---------------------------------------------
#
# كانت هذه الجمل مكتوبة بشكل ثابت في `index.html` منذ المرحلة 0 ولم تكن
# تُترجم إذن (لاحظه Fabrice في 03/08/2026). الشعار صوته هو: النسختان
# الإنجليزية والإسبانية اقتراحان، عليه أن يصححهما — فالشعار لا يُترجم كلمة
# بكلمة.
ui-language-tag = ar
welcome-banner-title = Radinus
welcome-mascot-alt = Radinus — السنجاب التميمة، ببذلة، محاطًا بيورو وآلة حاسبة ورسوم بيانية
welcome-slogan-one = برنامج لإدارة الشؤون المالية الشخصية يساعدك على أن تنفق أقل لتكسب أكثر
welcome-slogan-two = مع Radinus ستفهم لماذا تصنع الجداول الصغيرة الأنهار الكبيرة.

# --- "عن المؤلف" --------------------------------------------
#
# الاسم والعنوان مكتوبان بالشكل نفسه في الملفات الثلاثة: فهما لا يُترجمان.
# وهما هنا رغم ذلك، لا في الصفحة، كي لا يحمل العرض أي جملة — ولكي يُصحَّحا
# في مكان واحد يوم ينتقل المؤلف.
about-author-name = Auteur : Fabrice Garcia
about-author-place = 20290 Borgo, Corsica, France
window-about-author-title = عن المؤلف
about-author-flag-alt = علم كورسيكا — رأس المغربي

# --- "عن Radinus" ---------------------------------------------
#
# `about-radinus-version` تحمل فراغًا: رقم الإصدار يأتي من الملف التنفيذي
# الذي يعمل، لا من سلسلة منسوخة. فهي إذن ليست في قاموس النوافذ — الأمر
# `app_version` هو الذي يملؤها.
window-about-radinus-title = عن Radinus
about-radinus-name = Radinus
about-radinus-version = الإصدار { $version }
about-radinus-rust-alt = شعار لغة Rust
about-radinus-tauri-alt = شعار Tauri
about-radinus-built = Radinus مكتوب بلغة Rust ومبني بـ Tauri. الأول يحسب حساباتك، والثاني يجعل منه تطبيق سطح مكتب.
about-radinus-licence = برنامج حر، بترخيص GNU GPL الإصدار 3.

# --- « Licence d'utilisation » (08/08/2026) -------------------------------
#
# The window names the licence and says, in four lines, what it gives the
# person using Radinus. The legal text itself is not translated here: the
# button opens the official page, published and maintained by the Free
# Software Foundation, which knows its own wording better than we do.
window-licence-title = رخصة الاستخدام
licence-heading = رخصة استخدام برنامج RADINUS
licence-logo-alt = شعار رخصة GNU General Public License الإصدار 3
licence-name = GNU GPL الإصدار 3 أو أحدث
licence-intro = Radinus برنامج حر.
licence-freedoms-title = ترخيصه يمنحك أربع حريات:
licence-freedom-use = استخدامه كما تشاء، لما تشاء.
licence-freedom-study = دراسة شفرته المصدرية المفتوحة للجميع.
licence-freedom-share = نسخه وإعطاؤه للآخرين.
licence-freedom-improve = تعديله ومشاركة تعديلاتك.
licence-read = قراءة النص الكامل للرخصة

# The two notices the GPL asks an interactive interface to display, next
# to the right to redistribute and the way to read the licence, which the
# window already carried (LICENSE, definition of « Appropriate Legal
# Notices »). The copyright is a name and a year: identical everywhere,
# here all the same so that the view holds no sentence of its own.
licence-copyright = Copyright © 2026 Fabrice Garcia
licence-no-warranty = يُقدَّم هذا البرنامج دون أي ضمان، بالقدر الذي يسمح به القانون.
licence-info = يُفتح النص الرسمي في متصفحك، على gnu.org.

# --- F41 — Simulation de crédit (Fabrice, 08/10/2026) ------------------------
# Le calcul d'un prêt à taux fixe, et ce que l'historique de la base dit de la
# capacité à le rembourser. Les phrases sont écrites par le noyau ; la fenêtre
# n'en compose aucune.
menu-tools-loan-simulation = محاكاة قرض
window-loan-title = محاكاة قرض
loan-tab-credit = القرض
loan-tab-afford = هل أستطيع سداده؟
loan-field-kind = نوع القرض
loan-kind-consumer = قرض استهلاكي
loan-kind-mortgage = قرض عقاري
loan-field-amount = مبلغ القرض
loan-field-payment = القسط الشهري
loan-field-months = المدة
loan-field-rate = سعر فائدة ثابت
loan-field-fees = رسوم الملف
loan-field-insurance = التأمين شهريًا
loan-unit-months = أشهر
loan-unit-percent = %
loan-invalid-field = هذه القيمة ليست رقمًا: صحّحها لإعادة الحساب.
loan-report-button = تقرير PDF
loan-monthly-table = جدول شهرًا بشهر
loan-months-count = { $count ->
        [zero] { $count } شهر
        [one] شهر واحد
        [two] شهران
        [few] { $count } أشهر
        [many] { $count } شهرًا
       *[other] { $count } شهر
    }
loan-percent = { $value }٪
loan-notice-payment-too-low = هذا القسط لا يغطي الفوائد: لن يُسدَّد القرض أبدًا. تبقى المدة 600 شهر.
loan-notice-too-long = هذا القسط يتطلب أكثر من 600 شهر: تبقى المدة 600 شهر.
loan-figure-payment = القسط الشهري
loan-figure-payment-insured = القسط مع التأمين
loan-figure-taeg = معدل التكلفة السنوي
loan-figure-interest = تكلفة الفوائد
loan-figure-insurance = تكلفة التأمين
loan-figure-cost = التكلفة الإجمالية للقرض
loan-figure-total-due = المبلغ الإجمالي المستحق
loan-figure-all-in = إجمالي المسدَّد مع التأمين
loan-part-capital = مبلغ القرض
loan-part-interest = الفوائد
loan-part-fees = رسوم الملف
loan-part-insurance = التأمين
loan-donut-cost-caption = إجمالًا
loan-chart-cost = كم يكلّف هذا القرض
loan-chart-capital = الرصيد المتبقي من الأصل
loan-schedule-title = جدول السداد
loan-schedule-yearly = جدول السداد، سنة بسنة
loan-column-number = رقم
loan-column-year = السنة
loan-column-date = الاستحقاق
loan-column-payment = القسط
loan-column-payments = الأقساط
loan-column-interest = الفوائد
loan-column-capital = الأصل
loan-column-insurance = التأمين
loan-column-remaining = الرصيد المتبقي من الأصل
loan-history-label = الفترة المدروسة
loan-period-last-12 = آخر 12 شهرًا
loan-accounts-title = الحسابات المدروسة
loan-period-title = الفترة
loan-column-account = الحساب
loan-column-bank = البنك
loan-column-balance = الرصيد الفعلي
loan-unavailable-no-account = حدّد حسابًا واحدًا على الأقل لدراسة سجلك.
loan-unavailable-no-month = لا تتضمن هذه الفترة أي شهر كامل بعد: اختر فترة أخرى.
loan-verdict-title = باختصار
loan-verdict-green = ممكن
loan-verdict-orange = على الحافة
loan-verdict-red = محفوف بالمخاطر
loan-verdict-no-income = لا دخل في هذه الفترة: لا يمكن حساب نسبة المديونية.
loan-check-debt-green = نسبة المديونية { $ratio }: أقل من عتبة هذه الطريقة ({ $green }).
loan-check-debt-orange = نسبة المديونية { $ratio }: بين { $green } و{ $red }، على الحد.
loan-check-debt-red = نسبة المديونية { $ratio }: أعلى من { $red }.
loan-check-effort = يستهلك القسط البالغ { $payment } نسبة { $share } مما تدّخره { $kind ->
        [good] في شهر جيد
        [hard] في شهر صعب
       *[usual] في شهر عادي
    } ({ $margin }).
loan-check-effort-none = { $kind ->
        [good] الشهر الجيد
        [hard] الشهر الصعب
       *[usual] الشهر العادي
    } لا يترك لك شيئًا جانبًا: سيُقتطع القسط البالغ { $payment } من احتياطيك.
loan-check-reserve-green = يبقى رصيدك موجبًا حتى نهاية القرض.
loan-check-reserve-red = سينزل رصيدك تحت الصفر في { $month } بسبب هذا القرض.
loan-check-reserve-sooner = سينزل رصيدك تحت الصفر في { $month }، أي قبل { $count ->
        [one] شهر واحد
        [two] شهرين
        [few] { $count } أشهر
       *[other] { $count } شهرًا
    } مما لو لم يكن هذا القرض.
loan-check-reserve-anyway = سينزل رصيدك تحت الصفر نحو { $month } حتى من دون هذا القرض، الذي لا يغيّر شيئًا يُذكر.
loan-check-reserve-floor-green = يبقى رصيدك فوق احتياطي الأمان ({ $floor }) حتى نهاية القرض.
loan-check-reserve-floor-red = سينزل رصيدك تحت احتياطي الأمان ({ $floor }) في { $month } بسبب هذا القرض.
loan-check-reserve-floor-sooner = سينزل رصيدك تحت احتياطي الأمان ({ $floor }) في { $month }، أي قبل { $count ->
        [one] شهر واحد
        [two] شهرين
        [few] { $count } أشهر
       *[other] { $count } شهرًا
    } مما لو لم يكن هذا القرض.
loan-check-reserve-floor-anyway = سينزل رصيدك تحت احتياطي الأمان ({ $floor }) نحو { $month } حتى من دون هذا القرض، الذي لا يغيّر شيئًا يُذكر.
loan-warning-deficit = تنبيه: في هذه الفترة، تتجاوز نفقاتك دخلك بالفعل بمقدار { $amount } شهريًا في المتوسط، قبل أي قرض.
loan-figure-reference = الادخار { $kind ->
        [good] في شهر جيد
        [hard] في شهر صعب
       *[usual] في شهر عادي
    }
loan-figure-tipped = الأشهر التي سيوقعها القرض في العجز
loan-gauge-caption = نسبة المديونية
loan-figure-income = متوسط الدخل الشهري
loan-figure-spending = متوسط الإنفاق الشهري
loan-figure-saving = متوسط الادخار الشهري
loan-figure-running = القروض الجارية شهريًا
loan-figure-new = القسط الجديد مع التأمين
loan-figure-rest = المتبقي للمعيشة شهريًا
loan-figure-debt = نسبة المديونية
loan-red-months-value = { $count } من { $total }
loan-figure-balance-now = الرصيد الفعلي اليوم
loan-figure-balance-end = الرصيد المتوقع في نهاية القرض
loan-chart-income = أين يذهب متوسط دخلك
loan-donut-income-caption = متوسط الدخل
loan-part-spending = النفقات الجارية
loan-part-running = القروض الجارية
loan-part-new = القرض الجديد
loan-part-rest = المتبقي
loan-part-missing = العجز
loan-chart-history = سجلك مع هذا القرض
loan-chart-history-hint = ما كان سيتبقى كل شهر بعد دفع القسط. بالأحمر الفاقع: الأشهر التي سيوقعها القرض في العجز؛ بالأحمر الباهت: تلك التي كانت في العجز من دونه.
loan-chart-projection = رصيدك المتوقع
loan-mark-loan-end = النهاية: { $label }
loan-mark-negative = في العجز
loan-mark-floor = تحت الاحتياطي
loan-mark-floor-line = احتياطي الأمان
loan-running-title = القروض الجارية المحتسبة
loan-running-column-label = عملية دورية
loan-running-column-monthly = شهريًا
loan-running-column-end = آخر قسط
loan-no-running = لم يُتعرَّف على أي قرض جارٍ ضمن عملياتك الدورية.
loan-period-caption = من { $from } إلى { $to } ({ $count ->
        [one] شهر واحد
        [two] شهران
        [few] { $count } أشهر
        [many] { $count } شهرًا
       *[other] { $count } شهر
    })
loan-transfers = { $count ->
        [0] لم يُتعرَّف على أي تحويل بين حساباتك المحددة.
        [one] تُعرِّف على تحويل واحد بين حساباتك المحددة واستُبعد.
        [two] تُعرِّف على تحويلين بين حساباتك المحددة واستُبعدا.
       *[other] تُعرِّف على { $count } تحويلات بين حساباتك المحددة واستُبعدت.
    }
loan-method = متوسطات على الأشهر الكاملة من الفترة، عمليات مطابَقة وملتزَم بها، دون التحويلات بين حساباتك المحددة.
loan-report-title = محاكاة قرض
loan-report-made-on = محاكاة بتاريخ { $date }
loan-disclaimer = محاكاة إرشادية بلا قيمة تعاقدية. العرض الصادر عن البنك وحده هو الملزم.
loan-tab-rules = إعدادات الحكم
loan-method-optimistic = متفائلة
loan-method-neutral = محايدة
loan-method-severe = صارمة
loan-method-line = طريقة الحكم: { $method }
loan-method-verdict = { $method }: { $verdict }
loan-rules-intro = يجيب الحكم عن ثلاثة أسئلة، ولكل طريقة متطلباتها الخاصة. اختر الطريقة التي تشبهك: يتبعها الحكم في تبويب «هل أستطيع سداده؟». يفترض السطر الأخير أن نفقاتك ترتفع كل سنة بالنسبة المذكورة؛ أما القسط فلا يتغيّر.
loan-rule-row-debt = المديونية المقبولة
loan-rule-row-reference = الادخار المرجعي
loan-rule-row-share = الجزء من هذا الادخار الذي يمكن للقسط أن يأخذه
loan-rule-row-floor = الحد الذي يجب ألا ينزل الرصيد تحته
loan-rule-row-sooner = إذا نزل الرصيد تحته حتى من دون القرض
loan-rule-row-growth = ارتفاع نفقاتك سنويًا
loan-rule-limits = أخضر حتى { $green }، برتقالي حتى { $red }
loan-rule-reference = { $kind ->
        [good] شهر جيد
        [hard] شهر صعب
       *[usual] شهر عادي
    }: { $amount }
loan-rule-floor-zero = صفر
loan-rule-floor-cushion = نفقات شهر واحد: { $amount }
loan-rule-sooner = برتقالي إذا قدّمه القرض بمقدار { $orange }، أحمر بمقدار { $red }
loan-unit-percent-year = ٪ سنويًا
loan-method-optimistic-explain = تفترض الطريقة المتفائلة شهرًا جيدًا، وتقبل مديونية حتى 40٪ ولا تحتفظ بأي احتياطي: تبيّن ما هو ممكن إذا سارت الأمور على ما يرام.
loan-method-neutral-explain = تفترض الطريقة المحايدة شهرًا عاديًا وتتبع قاعدة البنوك، مديونية بين 33 و35٪: إنها الحكم المرجعي.
loan-method-severe-explain = تفترض الطريقة الصارمة شهرًا صعبًا وتحتفظ بنفقات شهر احتياطيًا للطوارئ: تبيّن ما يصمد حتى لو ساءت الأمور.

# --- F42 — Consommation d'un appareil électrique (Fabrice, 09/10/2026) -------
# Ce que coûte un appareil, allumé et en veille, en heures pleines et en
# heures creuses. Le tarif est une préférence de la base (« tarif.electricite »).
menu-tools-appliance-cost = استهلاك جهاز كهربائي
window-appliance-title = استهلاك جهاز كهربائي
appliance-device-title = الجهاز
appliance-on-title = قيد التشغيل
appliance-standby-title = في وضع الاستعداد
appliance-field-on-watts = القدرة أثناء التشغيل
appliance-field-on-hours = مدة التشغيل في اليوم
appliance-field-days = أيام الاستخدام في الأسبوع
appliance-field-share = نسبة التشغيل في ساعات خارج الذروة
appliance-field-standby-watts = القدرة في وضع الاستعداد
appliance-field-standby-hours = مدة الاستعداد في كل يوم استخدام
appliance-unit-watts = W
appliance-unit-hours = h
appliance-unit-days = من 7
appliance-unit-percent = %
appliance-unit-price = { $sign }/kWh
appliance-standby-hint = إذا تُرك الحقل فارغًا، يستمر وضع الاستعداد بقية اليوم. في أيام عدم الاستخدام يبقى الجهاز موصولًا بالكهرباء: يُحتسب كل هذا الوقت استعدادًا. وإذا فُصل عن المقبس، فقدرة الاستعداد 0 W.
appliance-contract-title = عقدك
appliance-field-option = خيار التعرفة
appliance-option-base = أساسي (سعر واحد)
appliance-option-off-peak = ساعات الذروة / ساعات خارج الذروة
appliance-field-base = سعر kWh
appliance-field-peak = سعر kWh في ساعات الذروة
appliance-field-off-peak = سعر kWh في ساعات خارج الذروة
appliance-field-off-peak-hours = ساعات خارج الذروة في اليوم
appliance-contract-hint = هذه الأسعار خاصة بهذا الحساب فقط. تُضبط التعرفة المحفوظة من الإعدادات › التفضيلات › الأدوات.
appliance-contract-reset = استخدام التعرفة المحفوظة مجددًا
appliance-period-day = في اليوم
appliance-period-month = في الشهر
appliance-period-year = في السنة
appliance-energy = { $value } kWh
appliance-less-than = أقل من { $amount }
appliance-detail-title = التفاصيل على مدى سنة
appliance-column-part = البند
appliance-column-energy = الطاقة
appliance-column-cost = التكلفة
appliance-column-share = النسبة
appliance-line-on = قيد التشغيل
appliance-line-standby = في وضع الاستعداد
appliance-line-on-peak = قيد التشغيل، ساعات الذروة
appliance-line-on-off-peak = قيد التشغيل، ساعات خارج الذروة
appliance-line-standby-peak = في وضع الاستعداد، ساعات الذروة
appliance-line-standby-off-peak = في وضع الاستعداد، ساعات خارج الذروة
appliance-line-total = الإجمالي
appliance-chart-title = أين يذهب المال
appliance-chart-caption = في السنة
appliance-standby-sentence = وضع الاستعداد وحده يكلّف { $amount } في السنة: { $share } من تكلفة الجهاز.
appliance-note-plate = القدرة المدوّنة على الجهاز أو في دليله هي حدّ أقصى: أثناء التشغيل تستهلك معظم الأجهزة أقل من ذلك. للحصول على رقم حقيقي، قِسها بمقبس لقياس الاستهلاك وأدخل ما يعرضه.
appliance-note-subscription = لا يُحتسب الاشتراك الثابت: تدفعه سواء كان الجهاز موصولًا أم لا.
appliance-invalid-watts = يُرجى إدخال قدرة من 0 إلى 100,000 W.
appliance-invalid-hours = يُرجى إدخال مدة من 0 إلى 24 ساعة في اليوم.
appliance-invalid-days = يُرجى إدخال عدد صحيح من الأيام، من 0 إلى 7.
appliance-invalid-share = يُرجى إدخال نسبة من 0 إلى 100%.
appliance-invalid-day-overflow = مجموع التشغيل والاستعداد يتجاوز 24 ساعة في اليوم.
appliance-invalid-price = يُرجى إدخال سعر kWh من 0 إلى 100.
appliance-invalid-off-peak-hours = يُرجى إدخال عدد صحيح من ساعات خارج الذروة، من 0 إلى 24.
preferences-branch-tools = أدوات
preferences-leaf-electricity = تعرفة الكهرباء
preferences-electricity-blue = العودة إلى Tarif Bleu من EDF
preferences-electricity-hint = تعرفة عقدك، التي تستخدمها أداة «استهلاك جهاز كهربائي». افتراضيًا: Tarif Bleu من EDF (فرنسا) بتاريخ 1 أغسطس 2026، الأسعار شاملة الضرائب، عداد من 3 إلى 6 kVA. تتغير هذه الأسعار غالبًا في فبراير وأغسطس: انسخ الأسعار الواردة في فاتورتك.

# --- F43 — Mon matelas de sécurité (Fabrice, 09/10/2026) -------------------------
# Combien de mois l'épargne tiendrait si les revenus s'arrêtaient. Les
# phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-safety-cushion = احتياطي الأمان الخاص بي
window-cushion-title = احتياطي الأمان الخاص بي
cushion-question = لو توقف دخلك غدًا، كم شهرًا ستصمد بمدخراتك؟
cushion-accounts-title = حساباتك
cushion-column-account = الحساب
cushion-column-balance = الرصيد الفعلي
cushion-column-savings = الادخار
cushion-column-spending = النفقات
cushion-accounts-hint = «الادخار»: المال الذي تعتمد عليه عند الأزمات. «النفقات»: الحسابات التي تُدفع منها نفقاتك اليومية.
cushion-history-label = الفترة المدروسة
cushion-backup-label = الدخل البديل شهريًا
cushion-backup-hint = ما سيستمر في الوصول إليك: إعانة البطالة، راتب الزوج أو الزوجة… فارغ: لا دخل.
cushion-categories-title = النفقات المحتسبة
cushion-categories-hint = ألغِ تحديد ما ستستغني عنه عند الأزمة.
cushion-categories-empty = لا نفقات في هذه الفترة.
cushion-verdict-title = احتياطيك
cushion-targets-title = عتبات الحيطة
cushion-projection-title = مدخراتك عند الأزمة
cushion-projection-hint = ما سيتبقى كل شهر لو توقف دخلك اليوم.
cushion-note = تقدير مستخلص من سجلك: قد تختلف نفقات شهر صعب عن المتوسط.
cushion-invalid-backup = هذا المبلغ غير مقروء: صحّحه لإعادة الحساب.
cushion-no-spending-account = حدّد حسابًا واحدًا على الأقل في «النفقات».
cushion-no-month = لا تتضمن هذه الفترة أي شهر كامل بعد.
cushion-months = { $value } شهر
cushion-per-month = { $amount } شهريًا
cushion-figure-holds = بلا حد
cushion-gauge-caption = من النفقات المغطاة
cushion-verdict-short = أقل من ثلاثة أشهر: أي أزمة ستضعك سريعًا في ضائقة.
cushion-verdict-fair = بين ثلاثة وستة أشهر: احتياطي مقبول، يُستحسن تعزيزه إن أمكنك.
cushion-verdict-solid = ستة أشهر أو أكثر: احتياطيك متين.
cushion-verdict-holds = دخلك البديل يغطي نفقاتك: لن تتآكل مدخراتك.
cushion-verdict-nothing = لا نفقات محتسبة خلال الفترة: لا يوجد ما يجب تغطيته.
cushion-tile-savings = المدخرات المتاحة
cushion-tile-spending = النفقات المحتسبة
cushion-tile-backup = الدخل البديل
cushion-tile-burn = ستتآكل المدخرات بمقدار
cushion-tile-rhythm = وتيرة الادخار
cushion-burn-none = لا شيء
cushion-target-title = نفقات { $months } أشهر: { $amount }
cushion-target-reached = تم بلوغه.
cushion-target-date = ينقصك { $missing }. بوتيرة ادخارك الحالية، ستبلغه نحو: { $month }.
cushion-target-never = ينقصك { $missing }. لم تنمُ مدخراتك خلال الفترة: بهذه الوتيرة، لن تبلغ هذه العتبة.
cushion-mark-empty = نفاد المدخرات: { $month }
cushion-period = متوسط { $count ->
        [zero] { $count } شهر كامل
        [one] شهر كامل واحد
        [two] شهرين كاملين
        [few] { $count } أشهر كاملة
        [many] { $count } شهرًا كاملًا
       *[other] { $count } شهر كامل
    }، من { $from } إلى { $to }. { $transfers ->
        [0] لا توجد تحويلات بين حساباتك.
        [one] تحويل واحد بين حساباتك، تم استبعاده.
        [two] تحويلان بين حساباتك، تم استبعادهما.
        [few] { $transfers } تحويلات بين حساباتك، تم استبعادها.
        [many] { $transfers } تحويلًا بين حساباتك، تم استبعادها.
       *[other] { $transfers } تحويل بين حساباتك، تم استبعادها.
    }

# --- F44 — Objectif Épargne (Fabrice, 10/10/2026) --------------------------------
# Quand aurai-je ce montant, combien aurai-je à cette date, combien épargner.
# Les phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-savings-goal = هدف الادخار
window-goal-title = هدف الادخار
goal-accounts-title = الحسابات المتابَعة
goal-column-account = الحساب
goal-column-balance = الرصيد الفعلي
goal-accounts-hint = التحويل بين حسابين متابَعين يُلغي بعضه بعضًا؛ أما التحويل إلى حساب غير متابَع فيُحتسب خروجًا للمال.
goal-period-label = الفترة المرجعية
goal-period-range = نطاق سنوات…
goal-range-from = من
goal-range-to = إلى
goal-question-title = سؤالك
goal-question-when = متى سأملك هذا المبلغ؟
goal-question-amount = كم سأملك في هذا التاريخ؟
goal-question-effort = كم يجب أن أدّخر لأملك هذا المبلغ في هذا التاريخ؟
goal-field-target = المبلغ المستهدف
goal-field-date = التاريخ المستهدف
goal-field-rate = معدل الفائدة السنوي على المدخرات
goal-field-extra = ولو ادّخرت مبلغًا إضافيًا، شهريًا
goal-options-hint = فارغة: لا فوائد، ولا شيء إضافي.
goal-answer-title = الإجابة
goal-chart-title = رصيدك، أمس وغدًا
goal-chart-hint = الخط المتصل: الرصيد الفعلي للأشهر الاثني عشر الأخيرة؛ الخط المنقّط: الإسقاط؛ المنطقة الفاتحة: النطاق حسب الأشهر.
goal-disclaimer = إسقاط مستخلص من سجلك، لا وعد: أي طارئ قد يغيّر كل شيء.
goal-no-account = حدّد حسابًا واحدًا على الأقل لمتابعته.
goal-no-month = لا تتضمن هذه الفترة أي شهر كامل بعد.
goal-invalid-target = أدخل مبلغًا تريد بلوغه، من فضلك.
goal-invalid-date = أدخل تاريخًا مستقبليًا خلال الخمسين سنة القادمة، من فضلك.
goal-invalid-rate = أدخل معدلًا من 0 إلى 100 %، من فضلك.
goal-invalid-extra = هذا المبلغ غير مقروء: صحّحه لإعادة الحساب.
goal-per-month = { $amount } شهريًا
goal-tile-balance = الرصيد اليوم
goal-tile-rhythm = متوسط وتيرة الادخار
goal-tile-target = الهدف
goal-tile-reached = يتحقق نحو
goal-tile-date = التاريخ المستهدف
goal-tile-projected = الرصيد المتوقع
goal-tile-saved = المُدّخر حتى ذلك الحين
goal-tile-interest = منها فوائد
goal-tile-needed = المطلوب ادخاره
goal-when-already = لديك بالفعل { $amount }: مجموع حساباتك المتابَعة { $balance }.
goal-when-reached = ستملك { $amount } خلال { $months ->
        [zero] { $months } شهر
        [one] شهر واحد
        [two] شهرين
        [few] { $months } أشهر
        [many] { $months } شهرًا
       *[other] { $months } شهر
    }، نحو: { $month }.
goal-when-range = حسب الأشهر، بين { $early } و{ $late }.
goal-when-range-open = في أقرب تقدير نحو: { $early }؛ ومع أشهر ضعيفة، لن يتحقق الهدف.
goal-when-never = بهذه الوتيرة، لن تبلغ { $amount }.
goal-zero = سينخفض رصيدك إلى الصفر نحو: { $month }.
goal-amount = في { $month }، سيكون لديك نحو { $amount }.
goal-amount-range = حسب الأشهر، بين { $low } و{ $high }.
goal-effort-more = لتملك { $amount } في { $month }، عليك أن تدّخر في المتوسط { $monthly } شهريًا، أي { $gap } أكثر مما تدّخره اليوم.
goal-effort-less = لتملك { $amount } في { $month }، يكفي ادخار { $monthly } شهريًا، أي { $gap } أقل مما تدّخره اليوم: أنت متقدّم على هدفك.
goal-effort-range = حسب الأشهر، سيتراوح الفارق مع وتيرتك بين { $low } و{ $high } شهريًا.
goal-chart-target = الهدف: { $amount }
goal-chart-today = اليوم
goal-note-seasons = يتبع الإسقاط المواسم: كل شهر قادم يأخذ متوسط الأشهر نفسها في الفترة.
goal-note-range = يأتي النطاق من الأشهر الضعيفة والأشهر القوية في الفترة: الربع الأدنى والربع الأعلى.
goal-note-loan = ينتهي القرض «{ $label }» في { $month }: { $amount } إضافية شهريًا بعد ذلك.
goal-note-interest = تُحتسب الفوائد كل شهر بمعدل { $rate } % سنويًا: تقريب لقاعدة احتساب الفوائد كل نصف شهر في دفاتر التوفير.
goal-period = وتيرة محسوبة على مدى { $count ->
        [zero] { $count } شهر كامل
        [one] شهر كامل واحد
        [two] شهرين كاملين
        [few] { $count } أشهر كاملة
        [many] { $count } شهرًا كاملًا
       *[other] { $count } شهر كامل
    }، من { $from } إلى { $to }. { $transfers ->
        [0] لا توجد تحويلات بين حساباتك المتابَعة.
        [one] تحويل واحد بين حساباتك المتابَعة، تم تحييده.
        [two] تحويلان بين حساباتك المتابَعة، تم تحييدهما.
        [few] { $transfers } تحويلات بين حساباتك المتابَعة، تم تحييدها.
        [many] { $transfers } تحويلًا بين حساباتك المتابَعة، تم تحييدها.
       *[other] { $transfers } تحويل بين حساباتك المتابَعة، تم تحييدها.
    }

# --- F45 — Et si je réduisais… ? (Fabrice, 10/10/2026) ----------------------------
# Réduire des postes de dépense, et voir ce que ça change dans le temps.
# Les phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-spending-cut = ماذا لو خفّضت…؟
window-cut-title = ماذا لو خفّضت…؟
cut-axis-label = التصنيف حسب
cut-axis-category = الفئات
cut-axis-payee = الأطراف المقابلة
cut-axis-budget-line = بنود الميزانية
cut-table-title = نفقاتك، بندًا بندًا
cut-table-hint = أدخل تخفيضًا بالنسبة المئوية (%) أو باليورو ({ $sign }) شهريًا على البنود التي تودّ تقليصها. لا يمكن أن يتجاوز التخفيض قيمة النفقة نفسها.
cut-column-monthly = شهريًا
cut-column-cut = التخفيض
cut-column-after = بعد التخفيض
cut-column-yearly = التوفير سنويًا
cut-total = المجموع
cut-horizon-label = الأفق الزمني
cut-settings-title = الإعدادات
cut-options-hint = المعدل والمبلغ المستهدف اختياريان.
cut-report-button = تقرير PDF
cut-chart-title = رصيدك، بدون التخفيضات ومعها
cut-chart-hint = الخط المتصل: الرصيد الفعلي للأشهر الاثني عشر الأخيرة؛ الخط الرمادي المنقّط: الإسقاط بدون تخفيض؛ الأزرق: مع التخفيضات؛ الأخضر: المال المُوفَّر.
cut-donut-title = نفقاتك الشهرية بعد التخفيض
cut-donut-caption = شهريًا بعد التخفيض
cut-donut-others = بنود أخرى
cut-donut-saved = المُوفَّر
cut-legend-with = مع التخفيضات
cut-legend-without = بدون تخفيض
cut-years = { $years ->
        [zero] { $years } سنة
        [one] سنة واحدة
        [two] سنتان
        [few] { $years } سنوات
        [many] { $years } سنة
       *[other] { $years } سنة
    }
cut-headline-none = أدخل تخفيضًا في الجدول لترى أثره.
cut-headline = بتخفيض { $count ->
        [zero] { $count } بند
        [one] هذا البند
        [two] هذين البندين
        [few] هذه البنود الـ{ $count }
        [many] هذه البنود الـ{ $count }
       *[other] هذه البنود الـ{ $count }
    }، ستدّخر { $monthly } إضافية شهريًا، أي { $yearly } سنويًا.
cut-tile-monthly = التوفير شهريًا
cut-tile-yearly = التوفير سنويًا
cut-tile-horizon = التوفير على مدى { $years ->
        [zero] { $years } سنة
        [one] سنة واحدة
        [two] سنتين
        [few] { $years } سنوات
        [many] { $years } سنة
       *[other] { $years } سنة
    }
cut-tile-spending = النفقات شهريًا
cut-target-already = لديك بالفعل { $amount }.
cut-target-sooner = ستبلغ { $amount } نحو: { $with } بدلًا من: { $without }، { $months ->
        [0] أي ليس أبكر
        [one] أي أبكر بشهر واحد
        [two] أي أبكر بشهرين
        [few] أي أبكر بـ{ $months } أشهر
        [many] أي أبكر بـ{ $months } شهرًا
       *[other] أي أبكر بـ{ $months } شهر
    }.
cut-target-only-with = بهذه التخفيضات، ستبلغ { $amount } نحو: { $with }؛ ومن دونها، بوتيرتك الحالية، لن تبلغه أبدًا.
cut-target-never = حتى بهذه التخفيضات، لن تبلغ { $amount } بوتيرتك الحالية.
cut-note-seasons = يتبع كل تخفيض مواسم بنده: البند الذي تتركّز نفقاته في الصيف يتركّز توفيره في الصيف.
cut-note-capped = تجاوز أحد التخفيضات المُدخلة قيمة النفقة: فخُفِّض إلى قيمة النفقة نفسها.
cut-invalid-cut = هذا التخفيض غير مقروء: أدخل نسبة من 0 إلى 100، أو مبلغًا شهريًا.
cut-report-settings = الإعدادات
cut-report-result = النتيجة
cut-report-accounts = الحسابات المتابَعة

# --- F46 — Préparer mes vacances (Fabrice, 10/10/2026) -----------------------------
# Ce que coûtera le prochain voyage, séjour ou croisière.
# Les phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-holiday = تحضير عطلتي
window-holiday-title = تحضير عطلتي
holiday-trip-title = الرحلة
holiday-field-trip = نوع الرحلة
holiday-trip-stay = إقامة
holiday-trip-cruise = رحلة بحرية
holiday-field-adults = البالغون
holiday-field-children = الأطفال
holiday-field-nights = مدة الإقامة بالليالي
holiday-field-days = الأيام
holiday-field-months = الأشهر المتبقية قبل المغادرة
holiday-field-stops = عدد محطات التوقف
holiday-saved-title = المُدّخر مسبقًا
holiday-saved-hint = حدّد الحسابات التي وُضع فيها مال العطلة جانبًا بالفعل: يُحتسب رصيدها الفعلي مُدّخرًا مسبقًا.
holiday-budget-title = الميزانية
holiday-budget-hint = لكل بند: مبلغ، ولمن يسري، ولأي مدة. البند الفارغ لا يُحتسب.
holiday-optional-title = بنود اختيارية
holiday-result-title = النتيجة
holiday-donut-title = أين يذهب مال الرحلة
holiday-donut-caption = للرحلة
holiday-child-label = سعر الطفل
holiday-count-label = المقصورات
holiday-open = فتح مشروع…
holiday-save = حفظ المشروع…
holiday-pdf = تقرير PDF
holiday-excel = تصدير إلى Excel
holiday-file-filter = مشروع عطلة
holiday-replace-question = سيؤدي فتح هذا المشروع إلى استبدال ما أُدخل في النافذة. هل تريد المتابعة؟
holiday-file-saved = تم حفظ المشروع: { $file }
holiday-file-opened = تم فتح المشروع: { $file }
holiday-file-not-project = هذا الملف ليس مشروع عطلة من Radinus.
holiday-file-too-recent = هذا المشروع صادر عن إصدار أحدث من Radinus: حدّث Radinus لفتحه.
holiday-file-failed = تعذّرت قراءة الملف أو كتابته: { $reason }
holiday-line-transport = النقل ذهابًا وإيابًا
holiday-line-lodging = السكن
holiday-line-meals = الوجبات والنفقات اليومية
holiday-line-visits = الزيارات والترفيه
holiday-line-port = الوصول إلى الميناء
holiday-line-cabins = المقصورات
holiday-line-service = رسوم الخدمة (البقشيش)
holiday-line-drinks = باقة المشروبات
holiday-line-excursions = الجولات في محطات التوقف
holiday-line-port-taxes = رسوم الموانئ
holiday-line-wifi = الواي فاي على متن السفينة
holiday-line-onboard = النفقات على متن السفينة وفي محطات التوقف
holiday-line-other = نفقات أخرى وطوارئ
holiday-line-insurance = تأمين الإلغاء
holiday-line-stay-tax = ضريبة الإقامة السياحية
holiday-line-car = سيارة في الوجهة، والوقود ورسوم الطرق
holiday-line-parking = موقف السيارات في المطار أو المحطة
holiday-line-bank = الرسوم المصرفية في الخارج
holiday-line-formalities = الإجراءات الرسمية (جواز السفر، التأشيرة، اللقاحات)
holiday-line-pets = رعاية الحيوانات الأليفة
holiday-span-trip = للإقامة كلها
holiday-span-night = لكل ليلة
holiday-span-day = لكل يوم
holiday-span-stop = لكل محطة توقف
holiday-who-all = للجميع
holiday-who-person = لكل شخص
holiday-who-adults = لكل بالغ
holiday-cabins-count = { $count ->
        [zero] { $count } مقصورة
        [one] مقصورة واحدة
        [two] مقصورتان
        [few] { $count } مقصورات
        [many] { $count } مقصورةً
       *[other] { $count } مقصورة
    }
holiday-days = { $days ->
        [zero] { $days } يوم
        [one] يوم واحد
        [two] يومان
        [few] { $days } أيام
        [many] { $days } يومًا
       *[other] { $days } يوم
    }
holiday-invalid-count = أدخل عددًا صحيحًا، من فضلك.
holiday-invalid-amount = هذا المبلغ غير مقروء: أدخل عددًا موجبًا، أو نسبة من 0 إلى 100.
holiday-headline-empty = أدخل مبالغ الميزانية لترى كم ستكلّف الرحلة.
holiday-headline-stay = ستكلّف هذه الإقامة { $total } { $people ->
        [zero] لـ{ $people } شخص
        [one] لشخص واحد
        [two] لشخصين
        [few] لـ{ $people } أشخاص
        [many] لـ{ $people } شخصًا
       *[other] لـ{ $people } شخص
    }، { $nights ->
        [0] دون أي ليلة
        [one] لليلة واحدة
        [two] لليلتين
        [few] لـ{ $nights } ليالٍ
        [many] لـ{ $nights } ليلةً
       *[other] لـ{ $nights } ليلة
    }.
holiday-headline-cruise = ستكلّف هذه الرحلة البحرية { $total } { $people ->
        [zero] لـ{ $people } شخص
        [one] لشخص واحد
        [two] لشخصين
        [few] لـ{ $people } أشخاص
        [many] لـ{ $people } شخصًا
       *[other] لـ{ $people } شخص
    }، { $nights ->
        [0] دون أي ليلة
        [one] لليلة واحدة
        [two] لليلتين
        [few] لـ{ $nights } ليالٍ
        [many] لـ{ $nights } ليلةً
       *[other] لـ{ $nights } ليلة
    }.
holiday-tile-total = التكلفة الإجمالية
holiday-tile-person = للشخص الواحد
holiday-tile-person-day = للشخص الواحد يوميًا
holiday-tile-saved = المُدّخر مسبقًا
holiday-tile-remaining = المتبقي للتمويل
holiday-tile-monthly = الادخار اللازم
holiday-remaining-none = لا شيء: المبلغ مغطّى
holiday-monthly-none = لا شيء لادّخاره
holiday-monthly-now = المغادرة هذا الشهر
holiday-note-days = عدد الأيام هو عدد الليالي زائد واحد: سبع ليالٍ تعني ثمانية أيام.
holiday-note-child = للشخص الواحد، يدفع الطفل سعر الطفل إن كان محدّدًا؛ وإن تُرك فارغًا، يدفع مثل البالغ.
holiday-note-percent = تُطبَّق نسبة التأمين على البنود الرئيسية للرحلة؛ ونسبة الرسوم المصرفية على النفقات في الوجهة.
holiday-sheet-budget = الميزانية
holiday-sheet-result = النتيجة
holiday-column-line = البند
holiday-column-amount = المبلغ
holiday-column-child = سعر الطفل
holiday-column-who = لمن
holiday-column-span = لأي مدة
holiday-column-cost = التكلفة
holiday-disclaimer = تقدير مستخلص من مبالغك أنت: قد تختلف الأسعار الفعلية.

# --- F45 (suite) — le projet de réduction en fichier (Fabrice, 10/10/2026) --------
# « Rajoute enregistrement et chargement JSON et aussi export Excel. »
cut-file-filter = مشروع تخفيض
cut-file-not-project = هذا الملف ليس مشروع تخفيض من Radinus.
cut-file-too-recent = هذا المشروع صادر عن إصدار أحدث من Radinus: حدّث Radinus لفتحه.
cut-sheet-items = البنود

# --- F47 — Carnet de ma voiture (Fabrice, 10/10/2026) --------------------------------
# L'historique de la voiture : énergie, entretien, pièces, pneus, pannes, assurance, contrôle.
# Les phrases sont écrites par le noyau ; la fenêtre n'en compose aucune.
menu-tools-car = دفتر سيارتي
window-car-title = دفتر سيارتي
car-unnamed = سيارتي
car-sheet-title = السيارة
car-field-plate = رقم التسجيل
car-field-make = العلامة التجارية
car-field-model = الطراز
car-field-engine = نوع المحرك
car-field-first-hand = المالك الأول
car-field-registered = تاريخ أول تسجيل
car-field-acquired = تاريخ الاقتناء
car-field-acquired-km = عدد الكيلومترات عند الاقتناء
car-field-service = الصيانة الدورية كل
car-field-service-or = أو كل
car-unit-months-short = أشهر
car-unit-km = km
car-tariff-title = تعرفة الشحن في المنزل
car-tariff-hint = تُحفَظ هذه التعرفة في دفتر السيارة: ولا تغيّر التعرفة المحددة في التفضيلات.
car-tariff-reset = استعادة التعرفة من التفضيلات
car-engine-petrol = بنزين
car-engine-diesel = ديزل
car-engine-lpg = غاز البترول المسال (LPG)
car-engine-e85 = E85 (إيثانول حيوي)
car-engine-hybrid = هجين
car-engine-plug-in = هجين قابل للشحن
car-engine-electric = كهربائي
car-engine-hydrogen = هيدروجين
car-energy-petrol = بنزين
car-energy-diesel = ديزل
car-energy-lpg = غاز البترول المسال
car-energy-e85 = E85
car-energy-electricity = كهرباء
car-energy-hydrogen = هيدروجين
car-unit-litre = L
car-unit-kwh = kWh
car-unit-kg = kg
car-rubric-energy = الطاقة
car-rubric-upkeep = العناية الاعتيادية
car-rubric-service = الصيانة الدورية
car-rubric-wear = قطع الاستهلاك
car-rubric-tyres = الإطارات
car-rubric-breakdown = الأعطال
car-rubric-insurance = التأمين
car-rubric-inspection = الفحص الفني
car-part-brake-pads = وسادات الفرامل
car-part-brake-discs = أقراص الفرامل
car-part-timing-belt = سير التوقيت
car-part-clutch = القابض (الدبرياج)
car-part-battery-12v = بطارية 12 فولت
car-part-shock-absorbers = ممتصات الصدمات
car-part-wipers = ماسحات الزجاج
car-part-spark-plugs = شمعات الإشعال
car-part-glow-plugs = شمعات التسخين
car-part-particulate-filter = مرشح الجسيمات
car-part-catalytic-converter = المحوّل الحفّاز
car-part-fuel-cell-filter = مرشح خلية الوقود
car-part-exhaust = العادم
car-part-other = قطعة أخرى…
car-axle-all = الإطارات الأربعة
car-axle-front = الإطارات الأمامية
car-axle-rear = الإطارات الخلفية
car-verdict-pass = مقبول
car-verdict-counter = إعادة الفحص
car-charge-station = في محطة شحن
car-charge-home = في المنزل
car-slot-peak = ساعات الذروة
car-slot-off-peak = ساعات خارج الذروة
car-entry-new = سطر جديد
car-entry-edit = تعديل السطر
car-field-date = التاريخ
car-field-km = العدّاد
car-field-rubric = البند
car-field-amount = المبلغ
car-field-garage = الورشة أو المحطة
car-field-note = ملاحظة
car-field-energy = الطاقة
car-field-quantity = الكمية
car-field-charge = الشحن
car-field-slot = وقت الشحن
car-field-part = القطعة
car-field-part-name = اسم القطعة
car-field-axle = الإطارات المستبدلة
car-field-verdict = النتيجة
car-field-months = الأشهر المشمولة
car-field-battery = حالة البطارية
car-home-amount-hint = يُحسَب مبلغ الشحن في المنزل وفق تعرفة السيارة.
car-entry-add = إضافة إلى الدفتر
car-entry-update = حفظ السطر
car-entry-cancel = إلغاء
car-entry-delete = حذف السطر
car-delete-question = هل تريد حذف هذا السطر من الدفتر؟
car-from-operation = أخذ عملية…
car-pick-account = من أي حساب جاءت النفقة؟
car-pick-operation = أي عملية؟
car-pick-take = أخذ
car-pick-none = لا توجد أي نفقة في هذا الحساب.
car-pick-taken = تم أخذ العملية: أكمل العدّاد والبند، ثم أضف السطر.
car-history-title = السجل
car-filter-all = كل البنود
car-history-empty = لا توجد أسطر حتى الآن.
car-history-hint = انقر على سطر لتعديله.
car-column-date = التاريخ
car-column-km = كم
car-column-rubric = البند
car-column-detail = التفاصيل
car-column-amount = المبلغ
car-column-garage = الورشة
car-column-note = ملاحظة
car-column-share = الحصة
car-column-per-km = لكل كم
car-column-energy = الطاقة
car-column-quantity = الكمية
car-column-price = متوسط السعر
car-column-consumption = الاستهلاك
car-column-part = القطعة
car-column-changes = مرات الاستبدال
car-column-last = آخر استبدال
car-column-life = العمر الافتراضي
car-column-next = الاستبدال التالي
car-total = المجموع
car-summary-title = كم تكلّف السيارة
car-headline-empty = املأ بطاقة السيارة، ثم أضف سطرًا أول: تعبئة وقود، أو صيانة دورية، أو فاتورة ورشة…
car-headline = منذ { $since }، كلّفتك سيارتك { $total }.
car-headline-km = منذ { $since }، كلّفتك سيارتك { $total } مقابل { $km } مقطوعة: أي { $cost } لكل كيلومتر.
car-tile-total = التكلفة الإجمالية
car-tile-month = شهريًا
car-tile-km = لكل كيلومتر
car-tile-driven = الكيلومترات المقطوعة
car-tile-consumption = الاستهلاك
car-tile-energy-km = الطاقة لكل كيلومتر
car-km = { $value } km
car-quantity = { $value } { $unit }
car-per-100 = { $value } { $unit } / 100 km
car-per-unit = { $price } / { $unit }
car-months = { $months ->
        [zero] { $months } شهر
        [one] شهر واحد
        [two] شهران
        [few] { $months } أشهر
        [many] { $months } شهرًا
       *[other] { $months } شهر
    }
car-detail-battery = البطارية: { $value } %
car-battery-line = { $when }: { $value } %
car-rubrics-title = حسب البند
car-energy-title = الطاقة
car-parts-title = قطع الاستهلاك
car-tyres-title = الإطارات
car-battery-title = حالة البطارية
car-years-title = كم كلّفت السيارة كل سنة
car-donut-title = أين يذهب المال
car-donut-caption = إجمالًا
car-deadlines-title = المواعيد القادمة
car-deadlines-empty = لا توجد مواعيد حتى الآن: سجّل صيانة دورية، أو فحصًا فنيًا، أو تأمينًا، أو استبدالين للقطعة نفسها.
car-deadline-service = الصيانة الدورية
car-deadline-inspection = الفحص الفني
car-deadline-counter = إعادة الفحص الفني
car-deadline-insurance = انتهاء التأمين
car-when-date = في { $date }
car-when-km = عند { $km }
car-when-km-reached = عند { $km }، أي بوتيرتك نحو: { $month }
car-when-date-km = في { $date } أو عند { $km }، أيهما أسبق
car-when-inspection-unknown = سجّل آخر فحص فني لمعرفة موعد الفحص التالي.
car-tone-late = متأخر
car-tone-soon = قريبًا
car-note-since = يُحتسب كل شيء منذ الاقتناء: التاريخ وقراءة العدّاد المسجّلان في بطاقة السيارة.
car-note-consumption = يُقاس الاستهلاك من تعبئة كاملة إلى أخرى: املأ الخزان بالكامل وسجّل قراءة العدّاد في كل مرة.
car-note-e85 = سيارة E85 تستهلك ما يُعطى لها: الكيلومترات التي تلي تعبئة الوقود تُحتسب للوقود الذي عُبّئ.
car-note-home = يُسعَّر الشحن في المنزل بتعرفة السيارة في يوم تسجيله، ويحتفظ بهذه التكلفة.
car-note-inspection = يتبع الفحص الفني القاعدة الفرنسية: الفحص الأول خلال السنوات الأربع التي تلي أول تسجيل، ثم كل سنتين؛ وإعادة الفحص خلال شهرين.
car-disclaimer = المواعيد والأعمار الافتراضية تقديرات مستخلصة من الدفتر: ولا يُعتمد إلا على دفتر الصيانة الصادر عن الشركة المصنّعة.
car-invalid-date = يُرجى إدخال تاريخ صالح لا يقع في المستقبل.
car-invalid-acquired = لا يمكن أن يسبق تاريخ الاقتناء تاريخ أول تسجيل.
car-invalid-km = يُرجى إدخال قراءة العدّاد بكيلومترات صحيحة.
car-invalid-amount = هذا المبلغ غير مقروء.
car-invalid-quantity = أدخل الكمية: باللتر، أو بالكيلوواط ساعة (kWh)، أو بالكيلوغرام.
car-invalid-part = اختر القطعة المستبدلة، أو اكتب اسمها.
car-invalid-rubric = اختر بندًا.
car-invalid-months = يُرجى إدخال عدد صحيح من الأشهر.
car-invalid-battery = يُرجى إدخال حالة بطارية من 0 إلى 100 %.
car-open = فتح دفتر…
car-save = حفظ الدفتر…
car-report-button = ملف PDF
car-file-filter = دفتر سيارة
car-file-saved = تم حفظ الدفتر: { $file }
car-file-opened = تم فتح الدفتر: { $file }
car-file-not-logbook = هذا الملف ليس دفتر سيارة من Radinus.
car-file-too-recent = هذا الدفتر صادر عن إصدار أحدث من Radinus: حدّث Radinus لفتحه.
car-replace-question = فتح هذا الدفتر سيستبدل الدفتر المعروض في النافذة. هل تريد المتابعة؟
car-sheet-history = الدفتر
car-sheet-summary = الملخص

analysis-history-hint = كلما طال سجلّك، كان هذا التحليل أفضل: الأمثل أن يكون لديك عام على الأقل من العمليات.

# --- F48 — تقسيم مصروف (Fabrice, 11/10/2026, P-71) ---
menu-tools-sharing = تقسيم مصروف
window-sharing-title = تقسيم مصروف
sharing-question = من يدفع ماذا؟
sharing-setup-title = التقسيم
sharing-field-label = التسمية
sharing-label-hint = مثلًا "مطعم 12/10" أو "رحلة بريتاني 2027": يُستخدم لتسمية الملفات والتقارير.
sharing-field-total = الإجمالي
sharing-total-hint = إذا تُرك فارغًا، فإن الإجمالي هو مجموع البنود والإضافات الخاصة بكل شخص.
sharing-field-rule = القاعدة
sharing-field-rounding = التقريب
sharing-field-people = الأشخاص
sharing-mode-whole = قاعدة واحدة للمصروف كله
sharing-mode-item = قاعدة لكل بند
sharing-rule-equal = حصص متساوية
sharing-rule-parts = بحسب الأجزاء
sharing-rule-percent = بالنسب المئوية
sharing-rule-income = بما يتناسب مع الدخل
sharing-rounding-cent = إلى أقرب سنت
sharing-rounding-euro = إلى وحدة كاملة
sharing-round-euro = تقريب إلى وحدات كاملة
sharing-hide-incomes = إخفاء الدخل في التقارير والتصدير
sharing-people-title = الأشخاص
sharing-people-hint = صف لكل شخص وعمود لكل بند: حدّد من يشارك في ماذا. كل ما عدا ذلك اختياري. من ينسحب ويترك عربونه: مبلغ دقيق يساوي ما دفعه، دون تحديد أي خانة.
sharing-add-person = إضافة شخص
sharing-person-default = الشخص { $number }
sharing-items-title = البنود
sharing-items-hint = فقط ما لا يخص الجميع، مثل النبيذ. يذهب باقي الإجمالي إلى البند المشترك.
sharing-add-item = إضافة بند
sharing-common = مشترك
sharing-payments-title = المدفوعات
sharing-payments-hint = من دفع، وكم، ومتى. الصف الذي بلا مبلغ لا يُحتسب بعد.
sharing-payments-none = لا توجد مدفوعات حتى الآن.
sharing-add-payment = إضافة دفعة
sharing-result-title = النتيجة
sharing-balances-title = وضع المدفوعات
sharing-transfers-title = التحويلات المقترحة
sharing-delete = حذف
sharing-delete-person-question = لهذا الشخص مدفوعات: هل تريد حذفها معه؟
sharing-disclaimer = يقترح Radinus تقسيمًا: بين الأصدقاء، يبقى لكل واحد حرية الاتفاق على غير ذلك.
sharing-column-person = الشخص
sharing-column-household = الأسرة
sharing-column-income = الدخل
sharing-column-parts = الأجزاء
sharing-column-percent = %
sharing-column-floor = على الأقل
sharing-column-cap = على الأكثر
sharing-column-fixed = مبلغ دقيق
sharing-column-alone = إضافات خاصة
sharing-column-gift = فائض مُهدى
sharing-column-share = الحصة
sharing-column-typed = % المُدخلة
sharing-column-constraint = ما طُبّق
sharing-column-due = المطلوب دفعه
sharing-column-item = البند
sharing-column-amount = المبلغ
sharing-column-rule = القاعدة
sharing-column-participants = المشاركون
sharing-column-unit = أسرة أو شخص
sharing-column-members = الأعضاء
sharing-column-paid = المدفوع
sharing-column-balance = الرصيد
sharing-column-date = التاريخ
sharing-column-who = من
sharing-column-label = التسمية
sharing-help-household = يسدّد أفراد الأسرة الواحدة معًا: تُجمع مدفوعاتهم وما عليهم، ويحصلون على كشف واحد. مثلًا: "أسرة مارتن" للوالدين والأطفال.
sharing-help-income = يُستخدم فقط مع قاعدة "بما يتناسب مع الدخل": كلما ارتفع الدخل زادت الحصة. أدخل الدخل الشهري.
sharing-help-parts = الشخص ذو الجزأين يدفع ضعف ما يدفعه الشخص ذو الجزء الواحد. مثلًا: بالغ 1، طفل 0.5.
sharing-help-percent = حصة المصروف التي يدفعها الشخص. يجب أن يكون مجموع النسب المئوية 100 %.
sharing-help-floor = سيدفع الشخص هذا المبلغ على الأقل، حتى لو كانت حصته المحسوبة أصغر. يخفّف الفرق العبء عن الآخرين.
sharing-help-cap = لن يدفع الشخص أكثر من هذا المبلغ أبدًا. ما لا يدفعه يقع على باقي المشاركين في بنوده.
sharing-help-fixed = يدفع الشخص هذا المبلغ الدقيق مهما حدث، ويُقسَّم الباقي بين الآخرين. مثلًا: من ينسحب ويترك عربونه.
sharing-help-alone = ما أخذه الشخص لنفسه وحده، مثل حلوى أو قهوة. يدفعه كاملًا، إضافة إلى حصته.
sharing-help-gift = إذا دفع الشخص أكثر من حصته: عند التحديد يكون الفائض هدية للمجموعة، وعند عدم التحديد يُردّ إليه.
sharing-help-items = حدّد الأشخاص المشاركين في هذا البند. البند المشترك هو ما يتبقى من الإجمالي بعد استبعاد البنود الأخرى.
sharing-help-due = ما على الشخص دفعه في المجموع: حصته من البنود وإضافاته الخاصة والتقريب.
sharing-help-share = ما تمثّله حصته، كنسبة مئوية من المبلغ المقسَّم.
sharing-help-typed = النسبة المئوية التي أدخلتها. قد تختلف عن الحصة الفعلية عندما ينطبق حد أدنى أو حد أقصى أو مبلغ دقيق.
sharing-help-constraint = يبيّن ما إذا كانت حصة الشخص قد تغيّرت بسبب حد أدنى أو حد أقصى أو مبلغ دقيق أو فائض مُهدى.
sharing-help-item = فقط ما لا يخص الجميع، مثل النبيذ. يذهب باقي الإجمالي إلى البند المشترك، ويُقسَّم بين من حُدّدوا فيه.
sharing-help-rule = كيف يُقسَّم هذا البند: بحصص متساوية أو بحسب الأجزاء أو بالنسب المئوية أو بما يتناسب مع الدخل.
sharing-help-paid = ما دفعته الأسرة أو الشخص بالفعل، بحسب المدفوعات المُدخلة.
sharing-help-balance = ما بقي للدفع، أو ما دُفع زيادة على الحصة. مثلًا: "المتبقي للدفع: 61.54 €".
sharing-advice-equal = { $count ->
        [zero] { $total } ÷ { $count } شخص = { $amount } لكل واحد.
        [one] { $total } لشخص واحد فقط.
        [two] { $total } ÷ شخصين = { $amount } لكل واحد.
        [few] { $total } ÷ { $count } أشخاص = { $amount } لكل واحد.
        [many] { $total } ÷ { $count } شخصًا = { $amount } لكل واحد.
       *[other] { $total } ÷ { $count } شخص = { $amount } لكل واحد.
    }
sharing-advice-equal-varied = بحصص متساوية بين المشاركين، مع مراعاة الحدود والاستثناءات.
sharing-advice-parts = مجموع الأجزاء { $parts }: قيمة الجزء الواحد { $amount }.
sharing-advice-parts-varied = يدفع كل واحد بحسب أجزائه، مع مراعاة الحدود والاستثناءات. الخانة الفارغة تُحسب جزءًا واحدًا.
sharing-advice-percent-rest = ينقص { $rest } % للوصول إلى 100 %.
sharing-advice-percent-over = النسب المئوية تتجاوز 100 % بمقدار { $over } %.
sharing-advice-percent-ok = مجموع النسب المئوية 100 % تمامًا.
sharing-advice-percent-nobody = مجموع النسب المئوية 100 % بالفعل: { $count ->
        [zero] { $names } لن يدفعوا شيئًا.
        [one] { $names } لن يدفع شيئًا.
        [two] { $names } لن يدفعا شيئًا.
        [few] { $names } لن يدفعوا شيئًا.
        [many] { $names } لن يدفعوا شيئًا.
       *[other] { $names } لن يدفعوا شيئًا.
    }
sharing-advice-income = يدفع كل واحد { $rate } % من دخله.
sharing-advice-income-missing = أدخل دخل كل شخص للتقسيم بما يتناسب مع الدخل.
sharing-advice-income-varied = يدفع كل واحد النسبة نفسها من دخله، مع مراعاة الحدود والاستثناءات.
sharing-advice-empty = أدخل المبلغ المراد تقسيمه.
sharing-apply-advice = استخدام القيم المقترحة
sharing-help-apply-advice = يملأ الخانات الفارغة بالقيم الرمادية. لا تتغير الخانات المملوءة من قبل.
sharing-from-incomes = النسب المئوية بحسب الدخل
sharing-help-from-incomes = يستبدل بالنسب المئوية حصة كل دخل من مجموع الدخل. يكون مجموعها 100 %.
sharing-reset-percents = إعادة توزيع الكل
sharing-help-reset-percents = يمحو النسب المئوية ويوزّعها بالتساوي على الجميع. مفيد بعد إضافة شخص.
sharing-reset-percents-question = هل تريد محو كل النسب المئوية وتوزيعها بالتساوي؟
sharing-open = فتح مشروع…
sharing-save = حفظ المشروع…
sharing-pdf-distribution = التقسيم (PDF)
sharing-pdf-payments = وضع المدفوعات (PDF)
sharing-pdf-statements = كشوف فردية (PDF)…
sharing-statements-everyone = الجميع
sharing-excel = تصدير إلى Excel
sharing-file-filter = مشروع تقسيم
sharing-replace-question = سيؤدي فتح هذا المشروع إلى استبدال ما أُدخل في النافذة. هل تريد المتابعة؟
sharing-file-saved = تم حفظ المشروع: { $file }
sharing-file-opened = تم فتح المشروع: { $file }
sharing-file-not-project = هذا الملف ليس مشروع تقسيم من Radinus.
sharing-file-too-recent = هذا المشروع صادر عن إصدار أحدث من Radinus: حدّث Radinus لفتحه.
sharing-file-failed = تعذّرت قراءة الملف أو كتابته: { $reason }
sharing-statements-replace-question = { $count ->
        [zero] يوجد { $count } كشف في هذا المجلد بالفعل. هل تريد استبدالها؟
        [one] يوجد كشف واحد في هذا المجلد بالفعل. هل تريد استبداله؟
        [two] يوجد كشفان في هذا المجلد بالفعل. هل تريد استبدالهما؟
        [few] يوجد { $count } كشوف في هذا المجلد بالفعل. هل تريد استبدالها؟
        [many] يوجد { $count } كشفًا في هذا المجلد بالفعل. هل تريد استبدالها؟
       *[other] يوجد { $count } كشف في هذا المجلد بالفعل. هل تريد استبدالها؟
    }
sharing-statements-written = { $count ->
        [zero] كُتب { $count } كشف في "{ $folder }".
        [one] كُتب كشف واحد في "{ $folder }".
        [two] كُتب كشفان في "{ $folder }".
        [few] كُتبت { $count } كشوف في "{ $folder }".
        [many] كُتب { $count } كشفًا في "{ $folder }".
       *[other] كُتب { $count } كشف في "{ $folder }".
    }
sharing-too-many-people = يضم التقسيم 40 شخصًا على الأكثر.
sharing-too-many-items = يضم التقسيم 20 بندًا على الأكثر.
sharing-too-many-payments = يضم التقسيم 400 دفعة على الأكثر.
sharing-invalid-amount = هذا المبلغ غير مقروء: أدخل عددًا موجبًا.
sharing-invalid-number = هذا العدد غير مقروء: أدخل عددًا موجبًا.
sharing-invalid-percent = النسبة المئوية تتراوح من 0 إلى 100.
sharing-invalid-date = هذا التاريخ غير مقروء.
sharing-name-missing = يجب أن يكون لكل شخص اسم.
sharing-name-duplicate = يوجد بالفعل "{ $name }": ميّز بينهما، مثلًا بحرف أول.
sharing-floor-above-cap = الحد الأدنى يتجاوز الحد الأقصى.
sharing-item-label-missing = هذا البند بلا اسم.
sharing-items-above-total = البنود والإضافات الخاصة بكل شخص تتجاوز الإجمالي بمقدار { $amount }.
sharing-payment-person = اختر من دفع.
sharing-percent-total = مجموع النسب المئوية { $sum } %: يجب أن يكون 100 %.
sharing-percent-total-item = "{ $item }": مجموع النسب المئوية { $sum } %: يجب أن يكون 100 %.
sharing-item-nobody = لا أحد يشارك في "{ $item }".
sharing-item-no-weight = لا أحد له وزن في "{ $item }": كل المشاركين فيه عند الصفر.
sharing-income-missing = دخل { $name } مفقود.
sharing-fixed-above = المبالغ الدقيقة تتجاوز المبلغ المراد تقسيمه بمقدار { $amount }.
sharing-floors-above = الحدود الدنيا تتجاوز المبلغ المراد تقسيمه بمقدار { $amount }.
sharing-cap-alone = { $name } هو الوحيد المشارك في "{ $item }": لا يمكن احترام حدّه الأقصى.
sharing-caps-short = الحدود القصوى لا تكفي لتغطية المبلغ: ينقص { $amount }.
sharing-impossible = لا يمكن احترام كل هذه الشروط: خفّف حدًّا أدنى أو أقصى.
sharing-constraint-floor = بلوغ الحد الأدنى
sharing-constraint-cap = بلوغ الحد الأقصى
sharing-constraint-fixed = مبلغ دقيق
sharing-constraint-gift = فائض مُهدى
sharing-and = { $first } و{ $last }
sharing-outside = خارج بنوده
sharing-alone = إضافات خاصة
sharing-rounding = التقريب
sharing-headline-empty = أضف الأشخاص الذين يتقاسمون المصروف.
sharing-headline-no-amount = اكتب الإجمالي، أو البنود المراد تقسيمها.
sharing-headline-equal = { $total } للتقسيم: يدفع كل واحد { $amount }.
sharing-headline-range = { $total } للتقسيم: من { $min } إلى { $max } بحسب كل شخص.
sharing-participants = { $count ->
        [0] لا مشارك
        [one] مشارك واحد
        [two] مشاركان
        [few] { $count } مشاركين
        [many] { $count } مشاركًا
       *[other] { $count } مشارك
    }
sharing-balance-due = المتبقي للدفع: { $amount }
sharing-balance-over = دُفع { $amount } زيادة على الحصة
sharing-balance-even = مُسدَّد
sharing-summary-collected = تم دفع { $collected } من أصل { $total }.
sharing-summary-owing = { $count ->
        [0] الجميع مسدِّدون.
        [one] شخص واحد فقط ما زال مدينًا بمبلغ { $amount }.
        [two] شخصان ما زالا مدينين بمبلغ { $amount } في المجموع.
        [few] { $count } أشخاص ما زالوا مدينين بمبلغ { $amount } في المجموع.
        [many] { $count } شخصًا ما زالوا مدينين بمبلغ { $amount } في المجموع.
       *[other] { $count } شخص ما زالوا مدينين بمبلغ { $amount } في المجموع.
    }
sharing-remaining-outside = المتبقي للدفع من المصروف: { $amount }
sharing-remaining-reimburse = للرد إلى { $name }: { $amount }
sharing-all-settled = تمت تسوية كل شيء: لا أحد مدين لأحد بشيء.
sharing-transfer = { $from } مدين بمبلغ { $amount } إلى { $to }
sharing-warning-over-paid = المدفوعات تتجاوز المصروف بمقدار { $amount }: تحقق من المبالغ.
sharing-note-income-zero = { $name } لا يدفع شيئًا عن { $items }: دخله 0.
sharing-note-excluded = { $name } لا يشارك في "{ $item }": توزَّع حصته على الآخرين.
sharing-note-gift = الفائض الذي أهداه { $giver } يخفّض حصة الآخرين: دفع { $name } الآن أكثر من حصته.
sharing-note-outside = يدفع { $name } مبلغ { $amount } خارج بنوده: يُخصم المبلغ مما يتقاسمه الآخرون.
sharing-note-keeper = تقريب إلى وحدات كاملة: يحتفظ { $name } بالسنتات، لكي يأتي الإجمالي دقيقًا.
sharing-report-distribution = التقسيم
sharing-report-sharing = التقسيم
sharing-report-who-pays = من يدفع ماذا
sharing-report-items = التفصيل بحسب البند
sharing-report-payments = وضع المدفوعات
sharing-report-as-of = الوضع في { $date }
sharing-report-balances = الحصة، المدفوع، الرصيد
sharing-report-statement = كشف — { $name }
sharing-report-your-share = حصتك
sharing-statement-total = الإجمالي للأسرة: { $amount }
sharing-statement-pay = المطلوب دفعه إلى { $name }: { $amount }
sharing-statement-receive = المطلوب استلامه من { $name }: { $amount }
sharing-sheet-people = الأشخاص
sharing-sheet-items = البنود
sharing-sheet-result = النتيجة
sharing-sheet-payments = المدفوعات
sharing-sheet-balances = المبالغ المستردة

## مساعد تصدير قاعدة بيانات (P-74، Fabrice، 19/10/2026).
window-database-export-title = مساعد تصدير قاعدة البيانات "{ $base }"
menu-tools-export = مساعد تصدير قاعدة البيانات…
base-export-only-this = ستُصدَّر قاعدة البيانات "{ $base }" المحددة في القائمة فقط. لن تتأثر قواعد البيانات الأخرى.
base-export-purpose = ينسخ هذا المساعد بيانات القاعدة إلى ملفات تستطيع برامج أخرى قراءتها: جدول بيانات، أو قاعدة بيانات مثل Access، أو برنامج آخر لإدارة الحسابات الشخصية. أما القاعدة نفسها فلا تتغير.
base-export-step-format = 1. الصيغة
base-export-step-options = 2. الخيارات
base-export-step-place = 3. المكان
base-export-step-summary = 4. الملخص
base-export-format-xlsx = Excel (.xlsx)
base-export-format-xlsx-hint = مصنف يضم ورقة لكل جدول، يمكن قراءته في Excel وفي معظم برامج جداول البيانات.
base-export-format-ods = Calc (.ods)
base-export-format-ods-hint = الصيغة المفتوحة لبرنامجي LibreOffice وOpenOffice، مع ورقة لكل جدول.
base-export-format-csv = CSV (.csv)
base-export-format-csv-hint = ملف نصي لكل جدول، والقيم مفصولة بفواصل منقوطة (;): الصيغة التي تستطيع كل البرامج تقريبًا استيرادها، بما فيها Access.
base-export-format-json = JSON (.json)
base-export-format-json-hint = للمبرمجين والتطبيقات: كل جدول تحت اسمه، مع ترويسة تصف التصدير.
base-export-format-xml = XML (.xml)
base-export-format-xml-hint = المحتوى نفسه الموجود في JSON، مكتوبًا بصيغة XML.
base-export-format-sql = سكريبت SQL (.sql)
base-export-format-sql-hint = التعليمات التي تعيد إنشاء الجداول وبياناتها في قاعدة بيانات أخرى (MySQL، PostgreSQL، SQLite…).
base-export-format-sqlite = قاعدة بيانات SQLite (.sqlite)
base-export-format-sqlite-hint = قاعدة بيانات مستقلة، بلا كلمة مرور، تفتحها أدوات كثيرة مباشرة.
base-export-format-qif = QIF، ملف لكل حساب (.qif)
base-export-format-qif-hint = لنقل حساباتك إلى برنامج آخر لإدارة الحسابات الشخصية (Money، Quicken، GnuCash، Grisbi…).
base-export-format-ofx = OFX، ملف لكل حساب (.ofx)
base-export-format-ofx-hint = صيغة كشوف الحسابات البنكية، التي تستطيع معظم برامج إدارة الحسابات الشخصية استيرادها.
base-export-lossy = انتبه: لا تستطيع صيغتا QIF وOFX نقل كل شيء. تنتقل عمليات الحسابات فقط، مع أطرافها المقابلة وفئاتها وتعليقاتها؛ ويصبح التحويل عملية عادية في كل طرف، أما الباقي (الميزانيات، والعمليات المتكررة، والمشاريع، والتخصيصات…) فلا ينتقل. للاحتفاظ بكل شيء، اختر صيغة أخرى.
base-export-planned-note = لا تُصدَّر العمليات المخططة والعمليات التي بلا تاريخ: فهي لم تمر بالبنك بعد. سيُذكر عددها في النهاية.
base-export-dates-hint = تُكتب التواريخ بترتيب السنة-الشهر-اليوم (2026-12-31) والمبالغ بعملة قاعدة البيانات: لا يمكن لأي برنامج أن يخطئ في قراءتها.
base-export-group-layout = الملفات
base-export-layout-one = كل شيء في ملف واحد
base-export-layout-per-table = ملف لكل جدول، داخل مجلد
base-export-group-decimal = الفاصلة العشرية للمبالغ
base-export-decimal-point = النقطة (1234.56)
base-export-decimal-comma = الفاصلة (1234,56)
base-export-group-quotes = علامات الاقتباس
base-export-quotes-all = كل قيمة بين علامتي اقتباس
base-export-quotes-none = بلا علامات اقتباس
base-export-csv-replacements-hint = لكي يُقرأ كل ملف من جديد دون أخطاء، تصبح الفاصلة المنقوطة (;) داخل النص علامة تعجب (!)، ويصبح السطر الجديد مسافة، وعند عدم استخدام علامات الاقتباس تصبح علامة الاقتباس فاصلة عليا ('). سيُذكر عدد الاستبدالات في النهاية.
base-export-group-qif-order = ترتيب التاريخ
base-export-qif-day-month = اليوم قبل الشهر (31/12/2026)
base-export-qif-month-day = الشهر قبل اليوم (12/31/2026)
base-export-qif-order-hint = اختر الترتيب الذي يتوقعه البرنامج الذي سيقرأ الملفات: اليوم أولًا في أوروبا، والشهر أولًا في الولايات المتحدة.
base-export-no-option = لا توجد خيارات لهذه الصيغة.
base-export-choose-file = اختيار الملف…
base-export-choose-folder = اختيار المجلد…
base-export-place-file = سيُكتب التصدير في هذا الملف:
base-export-place-folder = سيُكتب التصدير في هذا المجلد، الذي سيُنشأ لهذا الغرض:
base-export-place-none = لم يتم اختيار أي مكان بعد.
base-export-place-needed = اختر أولًا مكان كتابة التصدير.
base-export-folder-exists = المجلد "{ $name }" موجود بالفعل. ستُستبدل الملفات التي تحمل الاسم نفسه داخله. هل تريد المتابعة؟
base-export-summary-base = قاعدة البيانات
base-export-summary-format = الصيغة
base-export-summary-options = الخيارات
base-export-summary-place = المكان
base-export-unprotected = قاعدة البيانات هذه محمية بكلمة مرور، لكن التصدير لن يكون محميًا: أي شخص يحصل على هذه الملفات يستطيع قراءة حساباتك. احفظها في مكان آمن.
base-export-previous = السابق
base-export-next = التالي
base-export-run = تصدير
base-export-running = جارٍ التصدير…
base-export-done = تم تصدير قاعدة البيانات "{ $base }": { $tables ->
        [zero] لا جداول
        [one] جدول واحد
        [two] جدولان
        [few] { $tables } جداول
        [many] { $tables } جدولًا
       *[other] { $tables } جدول
    }، { $rows ->
        [zero] لا صفوف
        [one] صف واحد
        [two] صفان
        [few] { $rows } صفوف
        [many] { $rows } صفًا
       *[other] { $rows } صف
    }.
base-export-done-accounts = تم تصدير قاعدة البيانات "{ $base }": { $accounts ->
        [zero] لا حسابات
        [one] حساب واحد
        [two] حسابان
        [few] { $accounts } حسابات
        [many] { $accounts } حسابًا
       *[other] { $accounts } حساب
    }، { $operations ->
        [zero] لا عمليات
        [one] عملية واحدة
        [two] عمليتان
        [few] { $operations } عمليات
        [many] { $operations } عملية
       *[other] { $operations } عملية
    }.
base-export-done-replacements = { $count ->
        [zero] لم يتم استبدال أي حرف في ملفات CSV.
        [one] تم استبدال حرف واحد في ملفات CSV.
        [two] تم استبدال حرفين في ملفات CSV.
        [few] تم استبدال { $count } أحرف في ملفات CSV.
        [many] تم استبدال { $count } حرفًا في ملفات CSV.
       *[other] تم استبدال { $count } حرف في ملفات CSV.
    }
base-export-done-controls = { $count ->
        [zero] لم يتم استبدال أي حرف تحكم بـ "�".
        [one] تم استبدال { $count } حرف تحكم لا يمكن لهذه الصيغة احتواؤه بـ "�".
        [two] تم استبدال حرفَي تحكم لا يمكن لهذه الصيغة احتواؤهما بـ "�".
        [few] تم استبدال { $count } أحرف تحكم لا يمكن لهذه الصيغة احتواؤها بـ "�".
        [many] تم استبدال { $count } حرفَ تحكم لا يمكن لهذه الصيغة احتواؤها بـ "�".
       *[other] تم استبدال { $count } حرف تحكم لا يمكن لهذه الصيغة احتواؤها بـ "�".
    }
base-export-done-excel-cut = { $count ->
        [zero] لم يتم قطع أي نص يتجاوز 32,767 حرفًا، وهو حد Excel، في المصنف.
        [one] تم قطع { $count } نص في المصنف لأنه تجاوز 32,767 حرفًا، وهو حد Excel. تحتفظ به الصيغ الأخرى كاملًا.
        [two] تم قطع نصَّين في المصنف لأنهما تجاوزا 32,767 حرفًا، وهو حد Excel. تحتفظ بهما الصيغ الأخرى كاملَين.
        [few] تم قطع { $count } نصوص في المصنف لأنها تجاوزت 32,767 حرفًا، وهو حد Excel. تحتفظ بها الصيغ الأخرى كاملة.
        [many] تم قطع { $count } نصًّا في المصنف لأنها تجاوزت 32,767 حرفًا، وهو حد Excel. تحتفظ بها الصيغ الأخرى كاملة.
       *[other] تم قطع { $count } نص في المصنف لأنها تجاوزت 32,767 حرفًا، وهو حد Excel. تحتفظ بها الصيغ الأخرى كاملة.
    }
base-export-done-anomalies = { $count ->
        [zero] لم يتم نسخ أي قيمة غير مقروءة كما هي.
        [one] تم نسخ قيمة واحدة غير مقروءة كما هي.
        [two] تم نسخ قيمتين غير مقروءتين كما هما.
        [few] تم نسخ { $count } قيم غير مقروءة كما هي.
        [many] تم نسخ { $count } قيمةً غير مقروءة كما هي.
       *[other] تم نسخ { $count } قيمة غير مقروءة كما هي.
    }
base-export-done-planned = { $count ->
        [zero] لم يتم استبعاد أي عملية مخططة.
        [one] تم استبعاد عملية مخططة واحدة.
        [two] تم استبعاد عمليتين مخططتين.
        [few] تم استبعاد { $count } عمليات مخططة.
        [many] تم استبعاد { $count } عملية مخططة.
       *[other] تم استبعاد { $count } عملية مخططة.
    }
base-export-done-undated = { $count ->
        [zero] لم يتم استبعاد أي عملية بلا تاريخ.
        [one] تم استبعاد عملية واحدة بلا تاريخ.
        [two] تم استبعاد عمليتين بلا تاريخ.
        [few] تم استبعاد { $count } عمليات بلا تاريخ.
        [many] تم استبعاد { $count } عملية بلا تاريخ.
       *[other] تم استبعاد { $count } عملية بلا تاريخ.
    }
base-export-done-adjusted = { $count ->
        [zero] لم يتم تعديل أي قيمة لملاءمة الصيغة.
        [one] تم تعديل قيمة واحدة لملاءمة الصيغة.
        [two] تم تعديل قيمتين لملاءمة الصيغة.
        [few] تم تعديل { $count } قيم لملاءمة الصيغة.
        [many] تم تعديل { $count } قيمةً لملاءمة الصيغة.
       *[other] تم تعديل { $count } قيمة لملاءمة الصيغة.
    }
base-export-too-old = قاعدة البيانات هذه من إصدار أقدم من Radinus. افتحها أولًا مرة واحدة في Radinus، الذي سيحدّثها، ثم صدّرها.
base-export-too-recent = حُفظت قاعدة البيانات هذه بإصدار أحدث من Radinus. حدِّث Radinus لتصديرها.
base-export-not-radinus = هذا الملف ليس قاعدة بيانات Radinus.
base-export-failed = تعذّر إجراء التصدير: { $reason }

## قائمة الأدوات في نافذة قواعد البيانات تذكر اسم القاعدة (Fabrice، 19/10/2026).
databases-tools-selected = قاعدة البيانات المحددة: "{ $base }"
databases-tools-none = لم تُحدَّد أي قاعدة بيانات
menu-tools-backup = نسخ احتياطي لقاعدة البيانات "{ $base }"…
menu-tools-backup-none = نسخ احتياطي لقاعدة البيانات المحددة…
menu-tools-restore = استعادة قاعدة البيانات "{ $base }"…
menu-tools-restore-none = استعادة قاعدة البيانات المحددة…
menu-tools-repair = إصلاح قاعدة البيانات "{ $base }" وتحسينها…
menu-tools-repair-none = إصلاح قاعدة البيانات المحددة وتحسينها…

# « Rechercher des mises à jour » (menu Divers, P-83).
window-updates-title = البحث عن تحديثات
updates-heading = تحديثات Radinus
updates-installed = الإصدار المثبَّت
updates-system = نظامك
updates-published = الإصدار المنشور على radinus.fr
updates-checking = جارٍ البحث…
updates-newer = يتوفر إصدار جديد من Radinus.
updates-current = Radinus محدَّث.
updates-no-build = لا يوجد إصدار متاح لنظامك.
updates-unknown-install = لا يستطيع Radinus أن يحدد على وجه اليقين الملف المناسب لك. صفحة التنزيل تعرضها جميعًا.
updates-unavailable = البحث عن التحديثات غير متاح حاليًا. أعد المحاولة لاحقًا.
updates-unknown-service = تغيّرت خدمة التحديث. راجع صفحة التنزيل.
updates-warning = تنبيه: يُنصح بتجنّب الإصدار المثبَّت.
updates-recommended = الإصدار الموصى به
updates-message-title = رسالة من radinus.fr
updates-portable = يعمل Radinus في الوضع المحمول: حدِّثه من صفحة التنزيل.
updates-download = تنزيل
updates-open-page = فتح صفحة التنزيل
updates-retry = التحقق مجددًا
updates-cancel = إلغاء
updates-backup-question = قبل تثبيت إصدار جديد، لا تنسَ أخذ نسخة احتياطية من حساباتك. هل تريد التنزيل الآن؟
updates-downloading = جارٍ التنزيل…
updates-downloaded = تم تنزيل الملف والتحقق منه. أغلق Radinus قبل بدء التثبيت.
updates-show-file = إظهار الملف
updates-download-failed = فشل التنزيل. أعد المحاولة لاحقًا.
updates-corrupt = الملف المستلَم غير صحيح وقد حُذف. أعد المحاولة لاحقًا.
updates-cancelled = أُلغي التنزيل.
updates-disk = تعذّر حفظ الملف في مجلد التنزيلات.
updates-table-title = الإصدارات المتاحة على radinus.fr
updates-column-system = النظام
updates-column-architecture = المعمارية
updates-column-version = الإصدار
updates-column-size = الحجم
updates-column-date = التاريخ
updates-yours = نظامك
updates-system-unknown = غير محدد
updates-privacy = لا تُرسل أي معلومات إلى radinus.fr: تتم المقارنة على حاسوبك.

# --- F49 — Tobacco and vaping (22/12/2026) ---
menu-tools-tobacco = التبغ والتدخين الإلكتروني
window-tobacco-title = التبغ والتدخين الإلكتروني
tobacco-tab-tobacco = التبغ
tobacco-field-kind = المنتج
tobacco-kind-cigarettes = سجائر في علب
tobacco-kind-rolling = تبغ للّف أو لتعبئة الأنابيب
tobacco-field-price = السعر
tobacco-field-packaging = مقابل
tobacco-packaging-pack = علبة واحدة
tobacco-packaging-carton = خرطوشة من 10 علب
tobacco-field-per-pack = عدد السجائر في العلبة
tobacco-field-extras = الأوراق والفلاتر والأنابيب، شهريًا
tobacco-today-title = اليوم
tobacco-goal-title = هدفي
tobacco-field-count = الاستهلاك
tobacco-unit-cigarettes-day = سيجارة في اليوم
tobacco-unit-packs-day = علبة في اليوم
tobacco-unit-cigarettes-week = سيجارة في الأسبوع
tobacco-unit-packs-week = علبة في الأسبوع
tobacco-field-lasts = تكفي العبوة
tobacco-unit-days = يومًا
tobacco-field-goal = أودّ
tobacco-goal-same = عدم تغيير شيء
tobacco-goal-stop = التوقف
tobacco-goal-pace = تغيير الوتيرة
tobacco-add-line = إضافة سطر
tobacco-remove-line = حذف هذا السطر
tobacco-empty = أدخل استهلاكك والسعر الذي تدفعه: ستظهر التكلفة هنا.
tobacco-saving = التوفير
tobacco-extra-cost = إنفاق إضافي
tobacco-line-year = { $amount } في السنة
tobacco-note = السنة 365 يومًا، والشهر جزء من اثني عشر جزءًا منها. الأوراق والفلاتر والأنابيب تتبع الاستهلاك: نصف التبغ، نصف الأوراق.
tobacco-invalid-price = يُرجى إدخال سعر أكبر من صفر.
tobacco-invalid-count = يُرجى إدخال كمية من 0 إلى 1 000.
tobacco-invalid-per-pack = يُرجى إدخال عدد صحيح من السجائر في العلبة، من 1 إلى 1 000.
tobacco-invalid-lasts = يُرجى إدخال مدة أكبر من صفر، حتى 1 000 يوم.
tobacco-invalid-extras = يُرجى إدخال مبلغ موجب، أو ترك الحقل فارغًا.
tobacco-tab-vaping = التدخين الإلكتروني
tobacco-kind-liquid = السائل
tobacco-kind-coils = الكويلات
tobacco-field-duration = تكفي عملية شراء واحدة
tobacco-vaping-hint = لا تستخدم السيجارة الإلكترونية بعد؟ اترك «اليوم» فارغًا وأدخل هدفك فقط.
tobacco-device-title = الشراء الأولي
tobacco-device-hint = السيجارة الإلكترونية نفسها إن كان عليك شراؤها. تُحتسب مرة واحدة فقط، ولا تدخل في المبالغ أدناه.
tobacco-payback = الشراء الأولي بقيمة { $amount }: يُسترد من التوفير في { $date }.
tobacco-payback-never = الشراء الأولي بقيمة { $amount }: لا يسترده التوفير خلال عشر سنوات.
tobacco-invalid-device = للشراء الأولي، يُرجى إدخال مبلغ موجب أو ترك الحقل فارغًا.
tobacco-household = الأسرة
tobacco-person = الشخص { $rank }
tobacco-field-person = الشخص
tobacco-add-person = إضافة شخص
tobacco-remove-person = إزالة هذا الشخص
tobacco-remove-person-question = ستؤدي إزالة هذا الشخص إلى حذف أسطره أيضًا. هل تريد المتابعة؟
tobacco-scope-household = الأسرة كلها
tobacco-field-scope = النتيجة لـ
tobacco-people-title = لكل شخص، خلال سنة
tobacco-add-rise = إضافة زيادة في السعر
tobacco-field-from = ابتداءً من
tobacco-field-new-price = السعر الجديد
tobacco-remove-rise = حذف هذه الزيادة
tobacco-spread-rise = تطبيق على الأسطر الأخرى
tobacco-spread-rise-hint = النسبة نفسها، في التاريخ نفسه، على الأسطر الأخرى في علامة التبويب.
tobacco-yearly-rise = بعد ذلك، زيادة السعر المفترضة، سنويًا
tobacco-rise-effect = { $rest } حتى 31 ديسمبر { $year }، { $full } خلال سنة كاملة.
tobacco-rise-total = كل زيادات { $year }: { $rest } حتى 31 ديسمبر، { $full } خلال سنة كاملة.
tobacco-same-budget = للحفاظ على الميزانية نفسها: { $value } { $unit }.
tobacco-same-budget-lasts = للحفاظ على الميزانية نفسها، يجب أن تكفي عملية شراء واحدة { $value } يومًا.
tobacco-invalid-rise = يُرجى إدخال تاريخ صالح، وزيادة واحدة فقط في اليوم.
tobacco-invalid-yearly-rise = يُرجى إدخال نسبة من 0 إلى 100.
tobacco-chart-title = ما يكلّفه ذلك مع مرور الوقت
tobacco-chart-hint = تتراكم النفقات ابتداءً من يوم الدراسة، بما فيها زيادات الأسعار والشراء الأولي.
tobacco-field-start = يوم الدراسة
tobacco-legend-today = إذا واصلت
tobacco-legend-goal = مع هدفي
tobacco-headline-saved = بعد { $years }، مع هدفك: توفير { $amount }.
tobacco-headline-more = بعد { $years }، مع هدفك: إنفاق إضافي قدره { $amount }.
tobacco-headline-spent = بعد { $years }، إذا لم يتغير شيء: إنفاق { $amount }.
tobacco-since = منذ { $date }: توفير { $amount }، إذا التزمت بهدفك.
tobacco-invalid-start = ليوم الدراسة، يُرجى إدخال تاريخ بين 2000 و2100.
tobacco-open = فتح دراسة…
tobacco-save = حفظ الدراسة…
tobacco-file-filter = دراسة التبغ والتدخين الإلكتروني
tobacco-replace-question = سيؤدي فتح هذه الدراسة إلى استبدال ما أُدخل في النافذة. هل تريد المتابعة؟
tobacco-file-saved = تم حفظ الدراسة: { $file }
tobacco-file-opened = تم فتح الدراسة: { $file }
tobacco-file-not-study = هذا الملف ليس دراسة «التبغ والتدخين الإلكتروني» من Radinus.
tobacco-file-too-recent = هذه الدراسة صادرة عن إصدار أحدث من Radinus: حدّث Radinus لفتحها.
tobacco-pace-lasts = عملية شراء واحدة كل { $value } يومًا
tobacco-report-lines = ما تستهلكه
tobacco-report-rises = زيادات الأسعار
tobacco-report-note = حساب مبني على أرقامك وأسعارك، وليس وعدًا.

# --- F50 — My regular expenses (22/12/2026) ---
menu-tools-regular = نفقاتي المنتظمة
window-regular-title = نفقاتي المنتظمة
regular-accounts-hint = حدّد الحسابات المراد دراستها. التحويلات بين حساباتك ليست نفقات: لا تُحتسب.
regular-history = الفترة المدروسة
regular-months = { $months } شهرًا
regular-history-hint = خمسة وعشرون شهرًا تكفي لرؤية دفعة سنوية مرتين.
regular-short = لهذه الحسابات أقل من سنة من السجل: لا يمكن التعرّف على النفقات السنوية.
regular-none = لم يُعثر على نفقة منتظمة. حدّد حسابات أخرى أو أضف نفقة بنفسك.
regular-no-account = حدّد حسابًا واحدًا على الأقل.
regular-table-title = ما يخرج من تلقاء نفسه
regular-table-hint = صنّف كل نفقة: أنت وحدك تعرف إن كان بإمكانك الاستغناء عنها. انقر على اسم لرؤية دفعاته.
regular-column-name = النفقة
regular-column-amount = المبلغ
regular-column-family = المجموعة
regular-column-choice = اختياري
regular-rhythm-weekly = كل أسبوع
regular-rhythm-monthly = كل شهر
regular-rhythm-two-months = كل شهرين
regular-rhythm-quarterly = كل ثلاثة أشهر
regular-rhythm-half-yearly = كل ستة أشهر
regular-rhythm-yearly = كل سنة
regular-family-none = للتصنيف
regular-family-stop = يمكنني الاستغناء عنها
regular-family-cheaper = يمكنني دفع أقل
regular-family-fixed = لا يمكنني تغييرها حاليًا
regular-stop = سأتوقف
regular-hoped = السعر المأمول
regular-variable = في المتوسط
regular-next = التالية نحو { $date }
regular-stopped = متوقفة؟ آخر دفعة في { $date }
regular-periodic = عملية دورية بالفعل
regular-hide = إزالة من القائمة
regular-hidden = الأسطر المُزالة: { $count }
regular-restore-all = استعادة الكل
regular-add = إضافة نفقة
regular-manual = أضفتَها أنت
regular-manual-name = اسم النفقة
regular-total = المجموع
regular-monthly = { $amount } في الشهر
regular-invalid-amount = يُرجى إدخال مبلغ أكبر من صفر.
regular-headline = مع اختياراتك: توفير { $month } في الشهر، { $year } في السنة.
regular-headline-more = مع اختياراتك: إنفاق إضافي { $month } في الشهر، { $year } في السنة.
regular-headline-none = صنّف نفقاتك، ثم حدّد ما تريد إيقافه أو دفع أقل مقابله.
regular-chart-title = سنة مضت، سنة قادمة
regular-chart-hint = على اليسار، ما دُفع فعلًا يومًا بعد يوم. على اليمين، ما ستكلّفه السنة القادمة دون اختياراتك ومعها.
regular-legend-past = مدفوع بالفعل
regular-legend-goal = مع اختياراتي
regular-payments-title = دفعات «{ $name }»
regular-show-study = العودة إلى الدراسة كلها
regular-file-filter = دراسة النفقات المنتظمة
regular-file-not-study = هذا الملف ليس دراسة «نفقاتي المنتظمة» من Radinus.
regular-note = تُحسب تكلفة السنة من آخر مبلغ مدفوع، أو من دفعات السنة الأخيرة عندما يتغيّر المبلغ. لا يعدّل Radinus أي عملية.
regular-column-remove = إزالة
regular-restore = استعادة
regular-bin-hint = إزالة سطر لا تغيّر شيئًا في حساباتك: فهو يخرج من هذه الدراسة فقط.
quick-from-history = الاستنتاج من السجل السابق
quick-history-question = بعض الصفوف المحددة مصنف من قبل. «إكمال» يملأ الخانات الفارغة فقط. «استبدال» يغير أيضا الخانات الأخرى، عندما يكون للسجل السابق جواب.
quick-history-complete = إكمال
quick-history-replace = استبدال
quick-history-cell = مستنتج من السجل السابق، ولم يُحفظ بعد
preferences-leaf-history = التصنيف حسب السجل السابق
preferences-field-history-scope = أين يتم البحث:
preferences-history-scope-all = كل الحسابات
preferences-history-scope-open-first = الحساب المفتوح أولا
preferences-history-scope-open-only = الحساب المفتوح فقط
preferences-history-scope-help = «الحساب المفتوح أولا»: لا يتم الرجوع إلى الحسابات الأخرى إلا إذا لم يكن لهذا الحساب جواب.
preferences-field-history-doubt = عند التردد:
preferences-history-doubt-frequent = التصنيف الأكثر تكرارا
preferences-history-doubt-recent = التصنيف الأحدث
preferences-history-doubt-nothing = عدم اقتراح شيء
preferences-history-doubt-help = ما يجب فعله عندما تكون عمليات بالاسم نفسه قد صُنفت بطرق مختلفة. عند تساوي التكرار، يُعتمد الأحدث.
preferences-field-history-names = تشابه الأسماء:
preferences-history-names-nearest = الاسم نفسه، وإلا فالأقرب
preferences-history-names-same = الاسم نفسه فقط
preferences-history-names-help = تُقارن الأسماء بعد حذف التواريخ والأرقام وكلمات البنك.
preferences-field-history-years = إلى أي مدى يتم الرجوع:
preferences-history-years-all = السجل السابق كله
preferences-history-years-help = تُحسب المدة حول تاريخ العملية المراد تصنيفها، قبله وبعده، وليس ابتداء من اليوم.
preferences-history-hint = تُستخدم هذه الإعدادات للأمر «الاستنتاج من السجل السابق» في نافذة «التصنيف السريع للعمليات»، أيا كانت القاعدة المفتوحة.
preferences-history-years-1 = سنة واحدة
preferences-history-years-2 = سنتان
preferences-history-years-3 = 3 سنوات
preferences-history-years-4 = 4 سنوات
preferences-history-years-5 = 5 سنوات
quick-deduced = { $count ->
    [one] تم تصنيف عملية واحدة حسب السجل السابق.
    [two] تم تصنيف عمليتين حسب السجل السابق.
    [few] تم تصنيف { $count } عمليات حسب السجل السابق.
    [many] تم تصنيف { $count } عملية حسب السجل السابق.
   *[other] تم تصنيف { $count } عملية حسب السجل السابق.
}
quick-deduced-silent = { $count ->
    [one] عملية واحدة بلا جواب.
    [two] عمليتان بلا جواب.
    [few] { $count } عمليات بلا جواب.
    [many] { $count } عملية بلا جواب.
   *[other] { $count } عملية بلا جواب.
}
quick-deduced-nothing = لم يتغير شيء: هذه الصفوف تحمل من قبل ما يقوله السجل السابق.
operations-from-history = استنتاج التصنيف من السجل السابق
operations-history-question = هل تريد تصنيف العمليات المحددة حسب السجل السابق؟ سيُحفظ التصنيف فورا.
operations-history-many = { $count ->
    [few] لقد حددت { $count } عمليات، وهذا عدد كبير. هل أنت متأكد من أنك تريد تغيير تصنيفها؟ سيُحفظ فورا.
    [many] لقد حددت { $count } عملية، وهذا عدد كبير. هل أنت متأكد من أنك تريد تغيير تصنيفها؟ سيُحفظ فورا.
   *[other] لقد حددت { $count } عملية، وهذا عدد كبير. هل أنت متأكد من أنك تريد تغيير تصنيفها؟ سيُحفظ فورا.
}
goal-hover-range = بين { $low } و{ $high } حسب الأشهر
goal-hover-current = بوتيرتك الحالية
charts-open = عرض الرسوم البيانية
charts-share-spending = أين يذهب المال؟
charts-share-earning = من أين يأتي المال؟
charts-ranking-title = الترتيب
charts-year-title = مسار السنة
charts-show-all = عرض الكل
charts-hint = مرر الفأرة فوق رسم لقراءة قيمه. انقر على عنصر لمتابعته في كل النافذة.
charts-steps-title = { $kind ->
    [day] يوما بيوم
    [week] أسبوعا بأسبوع
    [year] سنة بسنة
   *[month] شهرا بشهر
}
charts-steps-of = { $kind ->
    [day] { $label }, يوما بيوم
    [week] { $label }, أسبوعا بأسبوع
    [year] { $label }, سنة بسنة
   *[month] { $label }، شهرا بشهر
}
charts-others = أخرى ({ $count })
charts-average = المتوسط: { $amount }
charts-difference = الفرق
charts-average-spending = { $kind ->
    [day] متوسط النفقات اليومية
    [week] متوسط النفقات الأسبوعية
    [year] متوسط النفقات السنوية
   *[month] متوسط النفقات الشهرية
}
charts-no-spending = لا توجد نفقات في هذه السنة.
charts-no-earning = لا توجد إيرادات في هذه السنة.
window-charts-title = رسوم بيانية — { window-statistics-title }
charts-unclassified = إظهار هذه العمليات أو إخفاؤها في الرسوم البيانية
cube-open = عرض ثلاثي الأبعاد
cube-all = الكل
cube-hint = اسحب لتدوير المكعب، واستخدم العجلة للتكبير، وانقر نقرًا مزدوجًا للعودة إلى العرض الأول. مرّر الفأرة فوق عمود لقراءة مبلغه، وانقر عليه لتتبع صفه.
cube-nothing = لا شيء لعرضه في هذه السنة.
window-cube-title = عرض ثلاثي الأبعاد — { window-statistics-title }
charts-period-title = مسار الفترة
charts-subject = عرض حسب
charts-period-no-spending = لا توجد نفقات في هذه الفترة.
charts-period-no-earning = لا توجد إيرادات في هذه الفترة.
window-period-charts-title = رسوم بيانية — { menu-statistics-balance-analysis }
cube-period-nothing = لا شيء لعرضه في هذه الفترة.
window-period-cube-title = عرض ثلاثي الأبعاد — { menu-statistics-balance-analysis }

initial-category-1 = المواد الغذائية
initial-category-2 = التأمين
initial-category-3 = الأعمال اليدوية
initial-category-4 = الهدايا
initial-category-5 = الحلاق
initial-category-6 = الاتصال بالإنترنت
initial-category-7 = نفقات شخصية
initial-category-8 = متفرقات
initial-category-9 = تبرعات
initial-category-10 = مواد التنظيف
initial-category-11 = الماء
initial-category-12 = الكهرباء أو الغاز
initial-category-13 = القروض
initial-category-14 = صيانة المركبة
initial-category-15 = الادخار
initial-category-16 = الوقود
initial-category-17 = المصاريف القضائية
initial-category-18 = الرسوم المصرفية
initial-category-19 = الرسوم البريدية
initial-category-20 = الضرائب
initial-category-21 = المعلوماتية
initial-category-22 = الفوائد
initial-category-23 = البستنة
initial-category-24 = الكتب والصحف
initial-category-25 = استئجار مركبة
initial-category-26 = السكن
initial-category-27 = الترفيه والعروض
initial-category-28 = الأثاث
initial-category-29 = التأمين الصحي
initial-category-30 = موقف السيارات
initial-category-31 = رسوم الطرق
initial-category-32 = النفقة
initial-category-33 = معاش العجز
initial-category-34 = معاش التقاعد
initial-category-35 = المطاعم
initial-category-36 = إيرادات الإيجار
initial-category-37 = الراتب
initial-category-38 = الصحة
initial-category-39 = الرياضة
initial-category-40 = الهاتف
initial-category-41 = الطابع الضريبي
initial-category-42 = النقل
initial-category-43 = العطل
initial-category-44 = الطبيب البيطري
initial-category-45 = الملابس
initial-budget-line-1 = الحياة اليومية
initial-budget-line-2 = التأمينات
initial-budget-line-3 = متفرقات
initial-budget-line-4 = المركبات
initial-budget-line-5 = السكن
initial-budget-line-6 = المالية
initial-budget-line-7 = الضرائب
initial-budget-line-8 = الترفيه
initial-budget-line-9 = الإيرادات
initial-budget-line-10 = الصحة
initial-payment-mode-1 = بطاقة مصرفية
initial-payment-mode-2 = شيك
initial-payment-mode-3 = نقدا
initial-payment-mode-4 = اقتطاع مباشر
initial-payment-mode-5 = إيداع
initial-payment-mode-6 = سحب نقدي
initial-payment-mode-7 = قسيمة دفع
initial-payment-mode-8 = تحويل
initial-assignment-1 = السيد
initial-assignment-2 = السيدة
initial-assignment-3 = الأطفال
initial-assignment-4 = العائلة
initial-assignment-5 = المنزل
initial-assignment-6 = السيارة
initial-assignment-7 = الحيوانات
cheque-status-1 = لم يستخدم بعد
cheque-status-2 = صادر
cheque-status-3 = مقدم للتحصيل
cheque-status-4 = قيد التحصيل
cheque-status-5 = مدفوع / تمت مقاصته
cheque-status-6 = مرفوض / غير مدفوع
cheque-status-7 = موقوف
cheque-status-8 = ملغى / متلف
cheque-status-9 = متقادم
cheque-status-10 = مفقود / مسروق
cheque-status-11 = متنازع عليه
cheque-status-12 = صدرت نسخة بديلة
cheque-status-13 = معاد
cheque-status-14 = غير معروف
cheque-status-15 = آخر
account-type-1 = حساب جار
account-type-6 = حساب ادخار
account-type-10 = وديعة لأجل
account-type-11 = أخرى

date-format = %d/%m/%Y
date-format-short = %d/%m
preferences-leaf-dates = تنسيق التاريخ
preferences-field-dates = التواريخ:
preferences-dates-language = حسب اللغة
preferences-dates-hint = ينطبق على الشاشة والتقارير والجداول المصدَّرة. لا تتغير قاعدة بياناتك ولا نسخك الاحتياطية ولا ملفاتك المصرفية. مع 12/31/2026 تكتب الجداول المصدَّرة 2026-12-31 حتى لا يختلط اليوم بالشهر أبدًا. أما الحقول التي يُدخَل فيها التاريخ فتتبع إعدادات حاسوبك.
