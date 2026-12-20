# Yusr API contract (contract-first)

ملف OpenAPI ده هو **المرجع الوحيد** للباك (.NET) والفرونت (Flutter). الأول بنكتب الـcontract، وبعدين الكود.

## 1. إزاي بنقسم الشغل

القسمة بالـdomain (نفس packages الـclass diagram). كل schema وكل endpoint ليها **صاحب واحد**، والتانية بتعمل `$ref` ليها بس.

| | Person 1 | Person 2 |
|---|---|---|
| Packages | Accounts & Access، Child Profile & Preferences، Specialist Care | Content، Reading & Learning، Platform & Governance |
| Tags | Auth، Parent، Child، Specialist | Stories، Sessions، Games، Admin، Sync |
| Folders | `paths/accounts` `paths/child` `paths/specialist` + `schemas/…` بتاعتها | `paths/content` `paths/reading` `paths/admin` + `schemas/…` بتاعتها |

الـfolders الناقصة اعمليها لما تحتاجيها. كل endpoint في **ملف لوحده** (`paths/<package>/<resource>.yaml`)، عشان الـGit conflicts تبقى قليلة.

## 2. أول تشغيل

محتاجين: Node.js 20+، وJava (لتوليد الـDart client بس).

```bash
npm install
npm run check      # lint + bundle  (لازم يعدّي من غير errors)
npm run preview    # صفحة docs في المتصفح
npm run mock       # mock server على http://localhost:4010 (من dist/openapi.yaml)
```

- `npm run bundle` بيدمج كل الملفات في `dist/openapi.yaml`. **متعدّليهوش بإيدك**، اعملي bundle واعملي commit له.
- Flutter على Android emulator: استخدمي `http://10.0.2.2:4010` بدل localhost.

## 3. إزاي تضيفي endpoint

1. املي صفك في `resources.md` (الـclass ← الـresource ← الـmethods ← الأدوار).
2. انسخي أقرب مثال: `paths/accounts/device-links.yaml` أو `paths/content/story-reviews.yaml`.
3. كل operation لازم فيه: `tags` و`operationId` (camelCase) و`description` و`x-uc` و`security` (حطي `[]` لو public).
4. كل سيناريو بديل في الـUCN يبقى response: 400 / 401 / 403 / 404 / 409 / 429 من `common/responses.yaml`.
5. سجّليه في `openapi.yaml` تحت `paths:`.
6. `npm run check` ثم commit وPR.

## 4. إزاي تضيفي schema أو enum

- ملف لكل schema في `schemas/<package>/` (مثال: `schemas/content/StoryStatus.yaml`).
- الـenums **نفس أسماء وقيم** الـclass diagram بالظبط.
- ممنوع أي `passwordHash` أو `pinHash` أو `parentPinHash` في أي schema (الـlint بيرفضه).
- أسماء الـproperties بـcamelCase.

## 5. القواعد العامة

- Base path: `/v1/...`. JSON بـcamelCase، والتواريخ ISO 8601 UTC، والـid من نوع UUID.
- الأخطاء كلها `application/problem+json` (`type, title, status, detail`).
- أي قايمة فيها pagination: `?page=&limit=` والرد فيه `items` و`meta` (شكل `common/PageMeta.yaml`).
- Auth بـJWT مع refresh. الأدوار: parent وspecialist وadmin (A/B). الطفل ليه device token بعد ربط الجهاز (C1).
- كل endpoint بيحدد الأدوار المسموحة، والأخصائي ما يوصلش لبيانات الطفل من غير consent link Active.

## 6. حاجات خاصة بيُسر لازم تتكتب

- **الأوفلاين (C9 وC10):** الجلسات والنتايج بتتبعت بـ`clientId` من الجهاز عشان الرفع المكرر ما يتسجلش مرتين، وبتترتب بـ`startedAt` مش وقت الوصول.
- **التحليل مش فوري:** رد الـsession فيه حالة التحليل (قرروا الأسماء، شوفي القرارات تحت).
- **الصوت:** endpoint للرفع، والصوت بيتمسح بعد المعالجة، ومفيش endpoint يرجّع صوت خام لحد.
- **الـstreaming:** لو التحليل أثناء القراءة بيتم بـWebSocket أو gRPC، OpenAPI مش بيغطيه. اكتبوا له ملف منفصل (AsyncAPI).

## 7. قرارات لازم تتقفل قبل الكتابة

1. ConsentLink: مسار الطلب والقبول (S8) ولا الإعطاء المباشر (P11)، والحالات الموحّدة.
2. حالات توثيق الأخصائي: `LicenceStatus` و`VerificationStatus`.
3. الـUser attributes، وlogin الأخصائي (OTP ولا password؟).
4. الـshared notes وشهادة الطفل (بتأثر على schemas).
5. التحليل المباشر: streaming ولا بعد كل صفحة؟
6. `analysisStatus`: الأسماء (`pending / done / reduced` مقابل `Analysed / NotAnalysed` في الـclass diagram).
7. `timedGamesEnabled` في ReadingPlan.

## 8. استخدام الـcontract في Flutter و.NET

**Flutter:** `npm run gen:dart` بيولّد Dart client (generator اسمه `dart-dio`) في `../mobile/lib/api`. غيّري المسار لو مختلف. بعد التوليد غالبًا محتاجة `dart run build_runner build`. وقبل ما الباك يخلص، شغّلي الـmock وخلي التطبيق يشاور عليه.

**.NET:** الأسهل إنكم تولّدوا الـDTOs والـabstract controllers من `dist/openapi.yaml` بـNSwag (`dotnet tool install -g NSwag.ConsoleCore` ثم `nswag openapi2cscontroller ...`، وراجعوا الـflags في docs الأداة)، والباك ينفّذ الـcontrollers. وبعدين لما الباك يبقى شغال، قارنوا الـspec اللي Swashbuckle بيطلّعه من الكود بالـcontract عشان تلقطوا أي اختلاف.

> الأدوات اللي اتجرّبت فعلًا على الهيكل ده: Spectral وRedocly (bundle) وPrism. توليد Dart وتوليد .NET لسه ماتجرّبوش.

## 9. Git

- `main` محمي، وأي تعديل بـPR، وكل واحدة تراجع بتاع التانية.
- بعد ما تقفلوا v1: tag باسم `v1.0.0`، وأي تعديل بعدها بـPR وسطر في `CHANGELOG.md`. التغيير اللي بيكسر الفرونت (مسح field أو تغيير نوعه) محتاج اتفاق الاتنين.
