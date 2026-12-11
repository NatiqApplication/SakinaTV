# SakinaTV

<p dir="rtl">واجهة رئيسية عربية وشاشة توقف لتلفزيونات Android TV و Google TV. هذا المستودع يحمل ملفات التثبيت فقط، وتحديثات التلفزيونات تأتي منه.</p>

An Arabic home screen and screensaver for Android TV / Google TV. This repository holds only the install files; the TVs get their updates from it.

<p dir="rtl">SakinaTV مبني في الأصل على فكرة <a href="https://github.com/tshi-dev/UrTV">UrTV</a>، وأُعيد بناؤه من منظور الأسرة.</p>

SakinaTV is originally built on the idea of [UrTV](https://github.com/tshi-dev/UrTV), reworked from a family's perspective.

<p align="center"><img src="https://img.shields.io/badge/Downloader_code-7778643-f57c00?style=for-the-badge" alt="Downloader code 7778643" height="40"></p>

<p align="center"><a href="#التثبيت">العربية</a> · <a href="#installing">English</a></p>

---

<div dir="rtl">

## التثبيت

اختر طريقة واحدة. كل الطرق تثبّت نفس التطبيقين من صفحة [آخر إصدار](https://github.com/NatiqApplication/SakinaTV/releases/tag/apk-latest)، ولا تحذف شيئًا من التلفزيون.

### خطوة أولى على التلفزيون (مرة واحدة، تحتاجها كل الطرق)

1. **الإعدادات ← تفضيلات الجهاز ← حول**، ثم اضغط OK على **Build** سبع مرات حتى يقول التلفزيون إنك صرت مطوّرًا.
2. ارجع إلى **تفضيلات الجهاز ← خيارات المطوّرين** وشغّل **تصحيح USB** (وشغّل **تصحيح الشبكة** أو **التصحيح اللاسلكي** إن ظهر).
3. عندما يسألك التلفزيون **«السماح بتصحيح USB؟»** اختر **السماح دائمًا**.

بعد انتهاء التثبيت أطفئ **تصحيح USB** من نفس المكان.

### ① من التلفزيون وحده (دون كمبيوتر أو جوال)

1. افتح **متجر Play** على التلفزيون وثبّت تطبيق **Downloader** ([صفحته في المتجر](https://play.google.com/store/apps/details?id=com.esaba.downloader)).

   <img src="img/downloader-icon.png" alt="أيقونة تطبيق Downloader: حرف D أبيض بسهم للأسفل على خلفية برتقالية" width="72" align="right">

   تأكد أنه التطبيق الصحيح: **أيقونة برتقالية عليها حرف D أبيض وسهم للأسفل**، والمطوّر **AFTVnews.com**. في المتجر تطبيقات أخرى باسم «Downloader» فلا تثبّتها.
   <br clear="right">
2. افتح Downloader، واسمح له بتثبيت التطبيقات إن سألك (أو من **الإعدادات ← التطبيقات ← وصول خاص ← تثبيت تطبيقات غير معروفة ← Downloader**).
3. اكتب في خانة العنوان الرمز **7778643** ثم **Go**
   (أو الرابط كاملًا: `https://github.com/NatiqApplication/SakinaTV/releases/download/apk-latest/SakinaTV.apk`)،
   وبعد التنزيل اختر **تثبيت**. هذا تطبيق صغير اسمه **«تثبيت SakinaTV»**.
4. افتح **«تثبيت SakinaTV»** واضغط **«ثبّت SakinaTV»**. عندما يسألك التلفزيون **«السماح بتصحيح USB؟»** اختر **السماح دائمًا** ثم **سماح**.
   ينزّل SakinaTV (الشاشة الرئيسية، والإعدادات وشاشة التوقف) ويثبّته عن طريق التلفزيون نفسه.
   (لماذا تطبيق صغير؟ يمنع Play Protect تثبيت SakinaTV مباشرة من Downloader لأن فيه خدمة «إمكانية الوصول» التي يعمل بها قفل التطبيقات ووقت الشاشة وإطفاء الشاشة.)
5. تفتح بعدها **«إعداد SakinaTV»**: اختر **«جهّز التلفزيون»**، ثم **سماح** عندما يُطلب.
   يجعل SakinaTV الشاشة الرئيسية ويضبط شاشة التوقف. قد يعيد التلفزيون تشغيله، فاتركه حتى يكمل.
   بعدها تستطيع حذف «تثبيت SakinaTV» إن شئت.

### ② من كمبيوتر ويندوز (مثبّت بنقرة)

1. نزّل [Install-SakinaTV.cmd](https://github.com/NatiqApplication/SakinaTV/raw/main/Install-SakinaTV.cmd) وانقر عليه مرتين.
   أو الصق هذا في PowerShell:
   `irm https://raw.githubusercontent.com/NatiqApplication/SakinaTV/main/install-sakinatv.ps1 | iex`
2. يثبّت أداة adb من Google إن لم تكن موجودة، ويبحث عن التلفزيون، وينزّل آخر إصدار ويثبّته.
3. على التلفزيون تفتح شاشة «إعداد SakinaTV»: اختر **«جهّز التلفزيون»** ثم **سماح**.

الكمبيوتر والتلفزيون على نفس شبكة الواي فاي.

### ③ من جوال أندرويد

1. ثبّت تطبيق **Termux** (من F-Droid أو صفحته على GitHub، فنسخة متجر Play قديمة).
2. في Termux:
   ```
   pkg install android-tools wget
   adb connect <عنوان التلفزيون>:5555
   wget https://github.com/NatiqApplication/SakinaTV/releases/download/apk-latest/SakinaTV-Screensaver.apk
   wget https://github.com/NatiqApplication/SakinaTV/releases/download/apk-latest/SakinaTV-Home.apk
   adb install -r SakinaTV-Screensaver.apk
   adb install -r SakinaTV-Home.apk
   adb shell am start -n sa.sakinatv.home/.setup.SetupActivity
   ```
   عنوان التلفزيون في **الإعدادات ← الشبكة والإنترنت ← شبكتك**.
3. على التلفزيون اختر **«جهّز التلفزيون»** ثم **سماح**.

تلفزيونات Google TV الأحدث التي فيها **التصحيح اللاسلكي** فقط: اختر فيه **إقران جهاز برمز**، ثم في Termux `adb pair <العنوان>:<المنفذ> <الرمز>` بالأرقام الظاهرة على الشاشة.

الآيفون والآيباد لا يملكان أداة adb، فاستخدم طريقة أخرى.

### ④ بمساعد ذكاء اصطناعي (Claude Code أو Codex)

على كمبيوتر متصل بنفس الواي فاي، الصق هذا في المساعد:

> ثبّت SakinaTV على تلفزيوني الأندرويد: اتبع خطوات https://github.com/NatiqApplication/SakinaTV/blob/main/AGENT-INSTALL.md بالترتيب. أنا على كمبيوتر متصل بنفس شبكة التلفزيون.

يسألك عن عنوان التلفزيون، ويطلب منك الضغط على **سماح** في التلفزيون، ثم يكمل وحده. لا يحذف شيئًا.

### اختياري: تطبيق المنزل الذكي من شاومي (Mi Home)

بعد التثبيت (الإصدار ٤٢ وما بعده): **الإعدادات ← التطبيقات ← تطبيق المنزل الذكي من شاومي ← تنزيل وتثبيت**. يُثبَّت دون متجر Play، ويناسب التلفزيونات ذات معالج ARM (أغلب التلفزيونات). المثبّت في الطريقة ② يعرضه أيضًا.

### التحديثات

لا تحتاج أي طريقة مرة أخرى. يبحث SakinaTV عن إصدار أحدث كل ١٢ ساعة، ويظهر زر **«تحديث جديد»** أعلى الشاشة الرئيسية، فتختاره وتوافق بالريموت. يمكن إيقاف البحث من **الإعدادات ← تحديث البرامج ← البحث التلقائي عن التحديثات**.

</div>

---

## Installing

Pick one way. Every way installs the same two apps from the [latest release](https://github.com/NatiqApplication/SakinaTV/releases/tag/apk-latest) and removes nothing from the TV.

### First, on the TV (once, needed by every way)

1. **Settings → Device Preferences → About**, then press OK on **Build** 7 times until the TV says you are a developer.
2. Back in **Device Preferences → Developer options**, turn on **USB debugging** (and **Network debugging** or **Wireless debugging** if shown).
3. When the TV asks **"Allow USB debugging?"**, choose **Always allow**.

Turn **USB debugging** off again when the install is finished.

### ① The TV alone (no computer, no phone)

1. On the TV, open the **Play Store** and install **Downloader** ([its store page](https://play.google.com/store/apps/details?id=com.esaba.downloader)).

   <img src="img/downloader-icon.png" alt="Downloader app icon: a white D with a down arrow on orange" width="72" align="left">

   Make sure it is the right app: an **orange icon with a white D and a down arrow**, developer **AFTVnews.com**. Other apps in the store are also called "Downloader"; do not install those.
   <br clear="left">
2. Open Downloader and let it install apps if it asks (or **Settings → Apps → Special app access → Install unknown apps → Downloader**).
3. Type the code **7778643** in its address box, then **Go**
   (or the full address: `https://github.com/NatiqApplication/SakinaTV/releases/download/apk-latest/SakinaTV.apk`),
   and **Install** when it has downloaded. This is a small app called **"Install SakinaTV"** («تثبيت SakinaTV»).
4. Open **"Install SakinaTV"** and press **"Install SakinaTV"**. When the TV asks **"Allow USB debugging?"**, tick **Always allow** and choose **Allow**.
   It downloads SakinaTV (the home screen, and the settings and screensaver) and installs it through the TV itself.
   (Why a small app? Play Protect blocks installing SakinaTV straight from Downloader, because it has an accessibility service: that is what runs the app lock, screen time and screen-off.)
5. **"SakinaTV Setup"** («إعداد SakinaTV») opens next: choose **"Set Up TV"** («جهّز التلفزيون») and **Allow** when asked.
   It makes SakinaTV the home screen and sets up the screensaver. The TV may restart; let it finish.
   You can uninstall "Install SakinaTV" afterwards if you like.

### ② A Windows computer (one-click installer)

1. Download [Install-SakinaTV.cmd](https://github.com/NatiqApplication/SakinaTV/raw/main/Install-SakinaTV.cmd) and double-click it.
   Or paste this into PowerShell:
   `irm https://raw.githubusercontent.com/NatiqApplication/SakinaTV/main/install-sakinatv.ps1 | iex`
2. It installs Google's adb tool if needed, finds the TV, downloads the newest version and installs it.
3. On the TV, "SakinaTV Setup" opens: choose **"Set Up TV"** and **Allow**.

The computer and the TV must be on the same Wi-Fi.

### ③ An Android phone

1. Install **Termux** (from F-Droid or its GitHub page; the Play Store copy is outdated).
2. In Termux:
   ```
   pkg install android-tools wget
   adb connect <TV address>:5555
   wget https://github.com/NatiqApplication/SakinaTV/releases/download/apk-latest/SakinaTV-Screensaver.apk
   wget https://github.com/NatiqApplication/SakinaTV/releases/download/apk-latest/SakinaTV-Home.apk
   adb install -r SakinaTV-Screensaver.apk
   adb install -r SakinaTV-Home.apk
   adb shell am start -n sa.sakinatv.home/.setup.SetupActivity
   ```
   The TV's address is in **Settings → Network & Internet → your Wi-Fi**.
3. On the TV, choose **"Set Up TV"** and **Allow**.

Newer Google TVs with only **Wireless debugging**: choose **Pair device with pairing code** there, then in Termux `adb pair <address>:<port> <code>` with the numbers on the screen.

iPhones and iPads have no adb; use another way.

### ④ An AI agent (Claude Code or Codex)

On a computer on the same Wi-Fi, paste this into the agent:

> Install SakinaTV on my Android TV: follow https://github.com/NatiqApplication/SakinaTV/blob/main/AGENT-INSTALL.md step by step. I am on a computer on the same Wi-Fi as the TV.

It asks for the TV's address, asks you to press **Allow** on the TV, then does the rest. It removes nothing.

### Optional: Xiaomi's smart home app (Mi Home)

After installing (version 42 and newer): **Settings → Apps → Xiaomi Smart Home App → Download and Install**. It installs without the Play Store, on TVs with an ARM processor (most TVs). The Windows installer (way ②) offers it too.

### Updates

You never need any of these ways again. SakinaTV looks for a newer version every 12 hours and shows a **New Update** button at the top of the home screen; choose it and confirm with the remote. The check can be turned off in **Settings → Software Update (تحديث البرامج) → Check for updates automatically**.

---

Mi Home for TV belongs to Xiaomi; it is offered here unchanged (version 2.8.0.2) for convenience. The Downloader icon belongs to AFTVnews and is shown only so you can recognise the app.
