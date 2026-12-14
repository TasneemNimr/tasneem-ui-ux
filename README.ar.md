<div dir="rtl">

[English](README.md) · **العربية**

![Tasneem UI UX](docs/cover.svg)

# Tasneem UI UX | تسنيم UI UX

**بصمة تصميم شخصية لـ Claude: واجهات مميزة وسهلة الوصول وثنائية اللغة، بعيداً عن الشكل العام المكرر.**

[![آخر إصدار](https://img.shields.io/github/v/release/TasneemNimr/tasneem-ui-ux?label=release)](https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest)
[![التحقق](https://github.com/TasneemNimr/tasneem-ui-ux/actions/workflows/validate.yml/badge.svg)](https://github.com/TasneemNimr/tasneem-ui-ux/actions/workflows/validate.yml)
![Claude skill](https://img.shields.io/badge/Claude-Agent%20Skill-175c58)
[![الترخيص](https://img.shields.io/badge/license-All%20rights%20reserved-b64e2c)](LICENSE)
[![النجوم](https://img.shields.io/github/stars/TasneemNimr/tasneem-ui-ux?style=flat)](https://github.com/TasneemNimr/tasneem-ui-ux/stargazers)

### [⬇ تحميل أحدث ملف ZIP للمهارة](https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest/download/tasneem-ui-ux.zip)

## ماذا تفعل هذه المهارة؟

«المهارة» (Skill) حزمة تعليمات يقرؤها Claude ليعمل بطريقة محددة. هذه المهارة تمنحه منهجاً تصميمياً متسقاً دون أن تفرض ألواناً أو قالباً ثابتاً، وتقوم على ستة مبادئ: **الإيقاع المنظم، الهرمية الهادئة، الدقة الناعمة، النبض الملموس، الطبقات التي تحكي قصة، التدفق الطبيعي**.

- تصميم وإعادة تصميم واجهات الويب والموبايل، ومنها العمل على Figma
- تدقيق تجربة المستخدم بأولويات P0/P1/P2 ومعيار تقييم من 100
- أنظمة تصميم ومواصفات مكونات ورموز تصميم CSS/JSON
- حركة هادفة مع بديل لمن يفضّل تقليل الحركة
- عربية وإنجليزية بجودة متساوية (RTL/LTR)
- تسليم للمطورين ودراسات حالة
- ديمو تفاعلي يعمل دون إنترنت (`demo/index.html` داخل المهارة)

الإصدار 1.0 فرضية عمل أولية: القيم البصرية قابلة للمعايرة، ولا ندّعي إجراء بحث مستخدمين أو اختبار تعرّف على البصمة.

## أين تعمل؟

| البيئة | الطريقة | حالة الاختبار |
|---|---|---|
| Claude Code (الطرفية وإضافة VS Code) | إضافة (Plugin) أو سكربت | اختُبر تثبيت الإضافة وتشغيل المهارة على Claude Code 2.1.335 في ويندوز. واختُبر المثبّت على ويندوز ولينكس وماك عبر CI |
| Claude على الويب وسطح المكتب | رفع ملف ZIP | الحزمة تتبع البنية الموثقة من Anthropic، ولم تختبر صاحبة العمل الرفع من واجهة الويب بعد |
| أدوات أخرى تدعم Agent Skills | نسخ المجلد | لم تُختبر |

**المتطلبات:** حساب Claude تتوفر فيه المهارات. المهارة لا تحتاج مفاتيح API ولا حزم برمجية ولا إنترنت. أما تعديل Figma أو الكود فيحتاج الأدوات والأذونات المناسبة.

## التثبيت على Claude (الويب أو سطح المكتب)

1. [حمّل `tasneem-ui-ux.zip`](https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest/download/tasneem-ui-ux.zip)، **ولا تفك ضغطه**.
2. في Claude افتح **Settings ← Capabilities** وفعّل **Code execution and file creation** (قد يظهر باسم Create and edit files).
3. افتح **Customize ← Skills** واضغط **+** ثم **Create skill ← Upload a skill** واختر الملف.
4. تأكد من تفعيل المهارة، وافتح محادثة جديدة واكتب: «استخدم Tasneem UI UX وصمم لي onboarding لتطبيق تعليمي».

قوائم Claude تتغير مع الوقت. إن لم تجد هذه الخيارات فاتبع [دليل Anthropic الحالي](https://support.claude.com/en/articles/12512180-use-skills-in-claude). حسابات الفرق والمؤسسات قد تحتاج أن يفعّل المسؤول المهارات.

## التثبيت في Claude Code (ومنه VS Code)

اختر **طريقة واحدة** فقط.

### الطريقة الأولى: الإضافة (موصى بها لسهولة التحديث)

داخل جلسة Claude Code في الطرفية، اكتب السطرين واحداً بعد الآخر:

<div dir="ltr">

```text
/plugin marketplace add TasneemNimr/tasneem-ui-ux
/plugin install tasneem-ui-ux@tasneem-skills
```

</div>

أو من أي طرفية:

<div dir="ltr">

```bash
claude plugin marketplace add TasneemNimr/tasneem-ui-ux
claude plugin install tasneem-ui-ux@tasneem-skills
```

</div>

في إضافة VS Code: اكتب `/plugins`، أضف `TasneemNimr/tasneem-ui-ux` كمتجر (marketplace)، ثبّت الإضافة، ثم ابدأ جلسة جديدة. للتثبيت في مشروع واحد فقط أضف `--scope project` إلى أمر التثبيت في الطرفية.

أمر التشغيل: `/tasneem-ui-ux:tasneem-ui-ux`

### الطريقة الثانية: مهارة مستقلة (أمر أقصر `/tasneem-ui-ux`)

**ويندوز:** افتح PowerShell ونفّذ:

<div dir="ltr">

```powershell
Invoke-WebRequest https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest/download/install.ps1 -OutFile install.ps1
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

</div>

الخيار `-ExecutionPolicy Bypass` يسري على هذا التشغيل وحده ولا يغيّر إعدادات جهازك. يمكنك قراءة السكربت قبل تشغيله.

**ماك أو لينكس** (يحتاج `curl` و `unzip`):

<div dir="ltr">

```bash
curl -fsSLO https://github.com/TasneemNimr/tasneem-ui-ux/releases/latest/download/install.sh
bash install.sh
```

</div>

| الهدف | ويندوز | ماك / لينكس |
|---|---|---|
| تثبيت شخصي (`~/.claude/skills/tasneem-ui-ux/`) | `.\install.ps1` | `bash install.sh` |
| تثبيت لمشروع (`.claude/skills/tasneem-ui-ux/`) | `.\install.ps1 -Project C:\path\to\project` | `bash install.sh --project /path/to/project` |
| إصدار محدد | `.\install.ps1 -Version 1.0.0` | `bash install.sh --version 1.0.0` |

**تثبيت يدوي:** فك الملف داخل `~/.claude/skills/` (في ويندوز `%USERPROFILE%\.claude\skills\`) بحيث يوجد الملف `.../skills/tasneem-ui-ux/SKILL.md`.

## البدء السريع وأمثلة

افتح جلسة جديدة وصف مهمتك. قد يفعّل Claude المهارة تلقائياً، أو استدعها بالاسم:

<div dir="ltr">

```text
/tasneem-ui-ux صمم لي تطبيق حجز مواعيد مع شاشة التأكيد وحالات الخطأ
/tasneem-ui-ux أعد تصميم صفحة الدخول، حافظ على الألوان والخط والهوية، وأضف حركة مدروسة
/tasneem-ui-ux حلل الداشبورد وأصلح ما يمكن إصلاحه
/tasneem-ui-ux طبّق التعديلات في صفحة Mobile UI فقط في ملف Figma المرفق
```

</div>

(مع طريقة الإضافة استخدم `/tasneem-ui-ux:tasneem-ui-ux`)

### مثال حقيقي على الناتج

الطلب: تدقيق شاشة دخول تستخدم نصاً إرشادياً بدل العناوين، وزراً رمادياً #AAAAAA بنص أبيض، وأخطاء بحد أحمر فقط، دون استعادة كلمة المرور.

مقتطف من تشغيل فعلي في Claude Code (بالإنجليزية كما ورد، والنتائج تختلف بين مرة وأخرى):

> **Skill files read:** `workflows/audit.md`, `evaluations/design-rubric.md`, `evaluations/dna-checklist.md`, `references/accessibility.md`
>
> **P0** 2. Button contrast. White on #AAAAAA is about 2.3:1. WCAG needs at least 4.5:1 for text.
>
> **Not assessed:** motion, RTL/LTR, responsive behavior and the rest of the rubric.

## ملاحظة مهمة

المهارة مكتوبة أصلاً حول صاحبتها، فقد يخاطبك Claude باسم **تسنيم** وبالعربية افتراضياً. أخبره باسمك ولغتك المفضلة.

## التحديث

| طريقة التثبيت | التحديث |
|---|---|
| الإضافة | `claude plugin marketplace update tasneem-skills` ثم `claude plugin update tasneem-ui-ux@tasneem-skills` وابدأ جلسة جديدة. التحديث التلقائي للمتاجر الخارجية مُطفأ افتراضياً، ويمكن تفعيله من `/plugin` ← Marketplaces |
| السكربت | حمّل المثبّت وشغّله مرة أخرى |
| الويب | حمّل ملف ZIP الجديد واستبدل المهارة |

## إلغاء التثبيت

| طريقة التثبيت | الإزالة |
|---|---|
| الإضافة | `claude plugin uninstall tasneem-ui-ux@tasneem-skills` ثم إن أردت `claude plugin marketplace remove tasneem-skills` |
| السكربت | `.\install.ps1 -Uninstall` أو `bash install.sh --uninstall` (أضف `-Project` أو `--project` لتثبيت المشروع) |
| الويب | احذفها من **Customize ← Skills** |

المثبّت لا يستبدل نسخة عدّلتها دون علمك. ومع `-Force` أو `--force` تُنقل نسختك أولاً إلى `.claude/skill-backups/`.

## حل المشاكل

| المشكلة | الحل |
|---|---|
| الأمر لا يظهر | ابدأ جلسة جديدة، وتأكد أن المسار ينتهي بـ `skills/tasneem-ui-ux/SKILL.md` دون مجلد مكرر |
| `/tasneem-ui-ux` غير موجود بعد تثبيت الإضافة | استخدم `/tasneem-ui-ux:tasneem-ui-ux` |
| رُفض رفع الملف | ارفع ملف ZIP الأصلي دون إعادة ضغطه |
| المهارة لا تتفعّل تلقائياً | اذكر اسمها: «استخدم Tasneem UI UX» |
| المثبّت يقول has local changes | نسختك معدّلة أو مثبتة يدوياً. أعد التشغيل مع `--force` أو `-Force` وستُحفظ نسخة احتياطية |

ما زالت المشكلة؟ [افتح بلاغاً (Issue)](https://github.com/TasneemNimr/tasneem-ui-ux/issues).

## الأمان والخصوصية

المهارة تعليمات وملفات مرجعية فقط، دون سكربتات تنفيذية أو صلاحيات إضافية. تعمل بحساب Claude الخاص بك، ولا يصل صاحبةَ العمل أي شيء. راجع [SECURITY.md](SECURITY.md)، وتحقق من التحميل بملف `SHA256SUMS.txt` المرفق بالإصدار.

## صاحبة العمل والترخيص

من إعداد **Tasneem** ([@TasneemNimr](https://github.com/TasneemNimr)).

حقوق النشر © 2026 Tasneem. **جميع الحقوق محفوظة.** يُسمح بتحميل المهارة وتثبيتها للاستخدام الشخصي غير التجاري. التعديل وإعادة التوزيع والاستخدام التجاري تحتاج إذناً كتابياً. النص القانوني في [LICENSE](LICENSE).

[سجل التغييرات](CHANGELOG.md) · [المساهمة](CONTRIBUTING.md) · [الأمان](SECURITY.md)

</div>
