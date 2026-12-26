<p align="center"><img src="docs/icon-256.png" width="110" alt="Blackboard Sorter icon"></p>

<h1 align="center">Blackboard Sorter for Windows and Mac</h1>

<p align="center">Keeps your Downloads folder sorted by KFUPM course, automatically.<br>
<b>One app for macOS and Windows</b> &middot; written in Java, with Java built in &middot; English and Arabic</p>

<p align="center">
  <a href="https://github.com/kal429/kfupm-sorter-windows-mac/releases/latest/download/Blackboard-Sorter-macOS-AppleSilicon.dmg"><b>Mac (M1 or newer)</b></a> &nbsp;&middot;&nbsp;
  <a href="https://github.com/kal429/kfupm-sorter-windows-mac/releases/latest/download/Blackboard-Sorter-macOS-Intel.dmg"><b>Mac (Intel)</b></a> &nbsp;&middot;&nbsp;
  <a href="https://github.com/kal429/kfupm-sorter-windows-mac/releases/latest/download/Blackboard-Sorter-Windows-Setup.exe"><b>Windows</b></a> &nbsp;&middot;&nbsp;
  <a href="#بالعربية">العربية</a>
</p>

<p align="center"><a href="https://kfupm-sorter-windows-mac.vercel.app"><b>kfupm-sorter-windows-mac.vercel.app</b></a>: the download page, with install steps for Windows and Mac</p>

> [!IMPORTANT]
> **Mac users: run one command after installing, or the app will not open.**
> macOS shows *"Blackboard Sorter" Not Opened* because the app is free and not notarized by Apple.
> 1. Drag *Blackboard Sorter* from the .dmg into **Applications**.
> 2. Open **Terminal** (press Cmd + Space, type `Terminal`, press Return).
> 3. Paste this line and press Return:
>
> ```
> xattr -cr "/Applications/Blackboard Sorter.app"
> ```
>
> 4. Open the app as usual. You only do this once (and again after installing a new version).
>
> The command only removes the "downloaded from the internet" mark from this one app. [بالعربية ↓](#بالعربية)

> **This app used to be called KFUPM Sorter (for Windows and Mac).** Updating keeps your courses, filters and settings. On a Mac, delete the old *KFUPM Sorter Desktop* from Applications and open the new app once.
>
> **There is also a Windows-only version.** This app runs on **both Windows and Mac**. The other one, [kfupm-sorter](https://github.com/kal429/kfupm-sorter), is a lighter **Windows-only** app written in PowerShell, and it also has the iPhone / iPad version. Both sort the same way and use the same settings file, so pick whichever you like, but use only one of them on a Windows PC.

---

## What it does

You pick your courses for the term from the official KFUPM course list. From then on, every file you download goes to its course folder on its own, and anything that is not course material is sorted by type.

```
Downloads/
├── 261/
│   ├── COE 301/          <- Lecture_T261_COE_301_Ch3.pdf
│   ├── EE 236/           <- 261-EE236-L2-Resistive Circuits.pdf
│   └── ENGL 214/         <- ENGL214_Progress_Report.docx
├── Internship/           <- Internship_Offer_Letter.pdf          (custom filter)
├── Documents/            <- anything else that is a pdf, docx, pptx...
├── Videos/
└── Archives/
```

- **2,123 courses from 58 departments** from the official bulletin (bulletin.kfupm.edu.sa), with a button to refresh the list every term.
- **Custom filters**: your own folder with a few keywords, for an internship, a club or a side project. Custom filters are checked before courses.
- **Smart matching**: `COE 301` catches `COE301_Lab.pdf` and `Coe-301 HW.docx`, but not `COE 3011`.
- **Automatic sorting**: a small background sorter checks your Downloads folder every minute and starts when you sign in. It has an icon in the system tray (Windows) or menu bar (Mac) with *Open*, *Sort now* and *Stop*. No administrator rights needed.
- **Your own file types**: change the extensions of any type folder, or add your own by typing, e.g. a folder `Assembly` for `.asm, .s, .inc`. An extension belongs to one folder only.
- **Respects your own moves**: if you take a sorted file and put it back in Downloads, it stays there. New downloads are still sorted. (Can be turned off; *Forget them* lets the sorter sort those files again.)
- **Update notice**: when a new version is out, a bar at the top of the window says so, and *Update* opens the download for your computer. The background sorter shows one notification per new version. (Can be turned off in the About tab.)
- **English or Arabic** interface (right-to-left in Arabic), KFUPM green and gold.

## Safety

- It **never deletes** anything and **never overwrites**. A duplicate name becomes `name (1).pdf`.
- It waits for downloads to finish: unfinished downloads and files younger than 20 seconds are left alone.
- It only moves files, never folders. Every move is logged in the **Status** tab.
- It sends nothing anywhere. The internet is used only by the "update catalog" button, which reads the public bulletin pages, and by the new-version check, which reads the public release page on GitHub (at most once a day in the background; can be turned off).

## Install

| System | File |
|---|---|
| Mac with Apple silicon (M1 or newer) | [`Blackboard-Sorter-macOS-AppleSilicon.dmg`](https://github.com/kal429/kfupm-sorter-windows-mac/releases/latest/download/Blackboard-Sorter-macOS-AppleSilicon.dmg) |
| Mac with Intel | [`Blackboard-Sorter-macOS-Intel.dmg`](https://github.com/kal429/kfupm-sorter-windows-mac/releases/latest/download/Blackboard-Sorter-macOS-Intel.dmg) |
| Windows 10 / 11 | [`Blackboard-Sorter-Windows-Setup.exe`](https://github.com/kal429/kfupm-sorter-windows-mac/releases/latest/download/Blackboard-Sorter-Windows-Setup.exe) |

**Mac:** open the .dmg and drag *Blackboard Sorter* into Applications. The app is not notarized by Apple, so before the first start open **Terminal** and run `xattr -cr "/Applications/Blackboard Sorter.app"` (see the box at the top). Instead of Terminal you can also try to open it once, then use *System Settings › Privacy & Security › Open Anyway*. When macOS asks to let it use your Downloads folder, choose **Allow**. Not sure which Mac you have? Apple menu › *About This Mac*: "Chip: Apple M…" means Apple silicon.

**Windows:** run the installer. It installs for your user only. If Windows shows "Windows protected your PC", click **More info → Run anyway** (the installer is not code-signed yet). If you used the PowerShell edition before, your courses and filters are imported on first start; turn its automatic sorting off so two sorters don't work on the same folder.

Requirements: macOS 12 or later, or Windows 10 / 11. Nothing else to install.

## Support the project

Blackboard Sorter is free and always will be. If it saves you time, you can support it with **STC Bank (STC Pay)** on **0545769959**, or scan this code with the STC Bank app. The same is in the app's *About* tab.

<p><img src="docs/support-qr.png" width="170" alt="STC Bank QR code"></p>

## How the code is organised

| File | What it does |
|---|---|
| `Main.java` | Starts the window, or the background sorter with `--background` |
| `Engine.java` | The sorting rules: custom filters, then courses, then file types. Safe moves only |
| `MovedMemory.java` | Remembers what was sorted (name, size, time) so files you move back are left alone |
| `Settings.java` | Your choices, saved as `rules.json` (same format as the PowerShell edition) |
| `Catalog.java` | The bundled course list, and the update from bulletin.kfupm.edu.sa |
| `Background.java` | Sorts every minute; tray / menu-bar icon |
| `Autostart.java` | Starts the background sorter at sign-in (Startup folder / LaunchAgent), no admin rights |
| `Updates.java` | Asks GitHub whether a newer version exists (the app never downloads or installs anything by itself) |
| `Strings.java` | English and Arabic text |
| `ui/MainWindow.java`, `ui/Theme.java` | The window (Swing) and the KFUPM colors |
| `Json.java` | A tiny JSON reader and writer, so there are no libraries at all |
| `src/test/.../SelfTest.java` | 61 checks of the rules, the engine and the update check |
| `packaging/` | Icons and the Inno Setup script for the Windows installer |

Settings live in `%APPDATA%\Blackboard Sorter` on Windows and `~/Library/Application Support/Blackboard Sorter` on Mac (or in the `KFUPM Sorter Desktop` folder there, if you started with version 1.2.0 or older).

## Build it yourself

You only need a JDK, version 21 or newer ([Temurin](https://adoptium.net) is free).

```
./build.sh          # compile, run the self-test, make build/jar/blackboard-sorter.jar
./build.sh run      # ... and open the window
./build.sh package  # ... and make the Mac .dmg (on a Mac) with jpackage
```

On Windows, double-click `Build Windows installer.bat` (uses an installed JDK 21+, or downloads Temurin once, then runs Inno Setup), or run `build.sh` from Git Bash, or let GitHub build everything: every push runs [`build.yml`](.github/workflows/build.yml), and pushing a tag such as `v1.0.1` runs [`release.yml`](.github/workflows/release.yml), which attaches the installers to a new release.

---

<div dir="rtl">

## بالعربية

> [!IMPORTANT]
> **لمستخدمي Mac: نفّذ أمرًا واحدًا بعد التثبيت، وإلا فلن يفتح التطبيق.**
> يعرض macOS رسالة «Blackboard Sorter Not Opened» لأن التطبيق مجاني وغير موثَّق من Apple.
> 1. اسحب Blackboard Sorter من ملف .dmg إلى مجلد **التطبيقات**.
> 2. افتح تطبيق **Terminal** (اضغط Cmd + Space واكتب Terminal ثم Return).
> 3. الصق هذا السطر واضغط Return:
>
> <div dir="ltr">
>
> ```
> xattr -cr "/Applications/Blackboard Sorter.app"
> ```
>
> </div>
>
> 4. افتح التطبيق كالمعتاد. يكفي ذلك مرة واحدة (وتعيده بعد تثبيت إصدار جديد).

**Blackboard Sorter لنظامي Windows وMac**: يرتّب مجلد التنزيلات حسب مقررات الجامعة تلقائيًا. هذا التطبيق مكتوب بلغة Java ليعمل البرنامج الواحد على **Windows وmacOS**، وJava مرفقة بداخله فلا يلزم تثبيت أي شيء آخر.

> كان اسم هذا التطبيق KFUPM Sorter. عند التحديث تبقى مقرراتك وإعداداتك كما هي. وعلى Mac احذف التطبيق القديم KFUPM Sorter Desktop من مجلد التطبيقات ثم افتح التطبيق الجديد مرة واحدة.
>
> توجد أيضًا نسخة أخرى: هذه النسخة تعمل على **Windows وMac معًا**، والنسخة الأخرى [kfupm-sorter](https://github.com/kal429/kfupm-sorter) تعمل على **Windows فقط** (مكتوبة بـ PowerShell) وفيها نسخة iPhone وiPad. استعمل واحدة منهما فقط على جهاز Windows.

- اختر مقرراتك من الدليل الرسمي للجامعة (2,123 مقررًا من 58 قسمًا)، وأضف فلاترك المخصصة، ويُرتَّب ما سوى ذلك حسب نوع الملف.
- **ترتيب تلقائي**: يفحص مجلد التنزيلات كل دقيقة ويبدأ عند تسجيل الدخول، مع أيقونة في شريط المهام (Windows) أو شريط القوائم (Mac).
- واجهة بالعربية والإنجليزية.
- لا يحذف ولا يستبدل أي ملف، ولا يرسل أي بيانات.
- **أنواع ملفات خاصة بك**: عدّل امتدادات أي مجلد أو أضف نوعًا جديدًا بالكتابة، مثل مجلد `Assembly` للامتدادات `.asm, .s, .inc`.
- **يحترم ما تنقله بنفسك**: إذا أعدت ملفًا مرتبًا إلى مجلد التنزيلات يبقى فيه، وتُرتَّب التنزيلات الجديدة كالمعتاد.
- **تنبيه بالإصدارات الجديدة**: عند صدور إصدار جديد يظهر شريط أعلى النافذة، وزر **تحديث** يفتح ملف التنزيل المناسب لجهازك. ويمكن إيقافه من تبويب «حول البرنامج».

**الموقع:** [kfupm-sorter-windows-mac.vercel.app](https://kfupm-sorter-windows-mac.vercel.app)، وفيه التنزيل وخطوات التثبيت على Windows وMac.

**التنزيل:** من [أحدث إصدار](https://github.com/kal429/kfupm-sorter-windows-mac/releases/latest):
`Blackboard-Sorter-macOS-AppleSilicon.dmg` لأجهزة Mac بمعالج M1 أو أحدث، و`Blackboard-Sorter-macOS-Intel.dmg` لأجهزة Mac بمعالج Intel، و`Blackboard-Sorter-Windows-Setup.exe` لنظام Windows.

**على Mac:** افتح ملف .dmg واسحب *Blackboard Sorter* إلى مجلد التطبيقات. ولأن التطبيق غير موثَّق من Apple، نفّذ أمر Terminal المذكور في أعلى هذا القسم قبل فتحه أول مرة، واسمح له باستخدام مجلد التنزيلات عندما يطلب ذلك.

**على Windows:** شغّل ملف التثبيت، ولا يحتاج صلاحيات المسؤول. وإن ظهرت رسالة «Windows protected your PC» فاضغط **More info** ثم **Run anyway**.

### ادعم المشروع

البرنامج مجاني وسيبقى مجانيًا. إذا وفّر عليك وقتًا، يمكنك دعمه عبر **STC Bank (STC Pay)** على الرقم **0545769959**، أو بمسح الرمز أعلاه في قسم «Support the project» بتطبيق STC Bank. وتجد ذلك أيضًا في تبويب «حول البرنامج» داخل التطبيق.

</div>

---

<sub>An independent student project. It is not affiliated with or endorsed by King Fahd University of Petroleum and Minerals. Course data comes from the university's public bulletin. MIT License.</sub>
