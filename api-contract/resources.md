# Resources table

Fill this **before** writing endpoints. One row per class that needs an API. Rules:

- A class with its own lifecycle becomes a resource (`/v1/stories`). A composition child becomes nested (`/v1/sessions/{id}/page-progress`).
- Services and pure enums have no endpoint: leave the row empty.
- Put the UC in `x-uc` on every operation.

| Class | Package | Owner | UCs | Resource path | Methods | Roles allowed | Status |
|---|---|---|---|---|---|---|---|
| User | Accounts & Access | Person 1 | P1, P2, S1, S3, A1, A9 | `/v1/auth/login`, `/v1/auth/refresh`, `/v1/auth/logout`, `/v1/auth/me`, `/v1/auth/me/password`, `/v1/auth/password-reset/request`, `/v1/auth/password-reset/confirm` | POST, GET, PUT | Public (login/refresh/reset), Parent, Specialist, Admin | DONE |
| Parent | Accounts & Access | Person 1 | P1, P2, P5 | `/v1/auth/register/parent`, `/v1/parent/me`, `/v1/parent/me/email-change`, `/v1/parent/me/email-change/confirm`, `/v1/parent/pin`, `/v1/parent/pin/verify` | GET, POST, PATCH, PUT | Public (register), Parent (deviceToken allowed on `/pin/verify`) | DONE |
| GuardianLink | Accounts & Access | Person 1 | P10, P2 | `/v1/children/{childId}/guardians`, `/v1/children/{childId}/guardians/{parentId}` | GET, DELETE | Parent (DELETE: Primary only) | DONE |
| Specialist | Accounts & Access | Person 1 | S1, S3 | `/v1/auth/register/specialist`, `/v1/specialist/me`, `/v1/specialist/me/phone-change`, `/v1/specialist/me/phone-change/confirm`, `/v1/specialist/me/specialty-change` | GET, POST, PATCH | Public (register), Specialist | DONE |
| Admin | Accounts & Access | Person 1 | A1, A9 | `/v1/auth/register/admin`, `/v1/admin/users`, `/v1/admin/users/{userId}`, `/v1/admin/users/{userId}/suspend`, `/v1/admin/users/{userId}/role` | GET, POST, PATCH | Public (register w/ invite), Admin Type B | DONE |
| ParentalConsent | Accounts & Access | Person 1 | P1 | `/v1/parent/consents` | POST | Public (with `verificationToken`) | DONE |
| Invitation | Accounts & Access | Person 1 | P10, A1, A9 | `/v1/parent/invitations`, `/v1/parent/invitations/{invitationId}`, `/v1/parent/invitations/{invitationId}/resend`, `/v1/invitations/{token}`, `/v1/invitations/{token}/accept`, `/v1/admin/invitations` | GET, POST, DELETE | Parent (Primary for create/resend/cancel), Public (preview), Admin Type B | DONE |
| VerificationCode | Accounts & Access | Person 1 | P1, P2, S1, S3, A9 | `/v1/auth/verification-codes/verify`, `/v1/auth/verification-codes/resend` | POST | Public | DONE |
| DataRequest | Accounts & Access | Person 1 | P2, P12 | `/v1/parent/me/deletion-request`, `/v1/parent/data-requests` | GET, POST, DELETE | Parent | DONE |
| Notification | Accounts & Access | Person 1 | P10, S2, S8, S11 | `/v1/notifications`, `/v1/notifications/{notificationId}/read` | GET, PATCH | Parent, Specialist, Admin | DONE |
| ProblemReport | Accounts & Access | Person 1 | P13, S11 | `/v1/problem-reports` | GET, POST | Parent, Specialist | DONE |
| ChildProfile | Child Profile & Preferences | Person 1 | C1, C13, P3, P12 | `/v1/children`, `/v1/children/{childId}`, `/v1/children/{childId}/picture`, `/v1/children/{childId}/topics`, `/v1/children/{childId}/starting-level`, `/v1/children/{childId}/data-corrections`, `/v1/children/{childId}/export`, `/v1/children/{childId}/deletion-request` | GET, POST, PATCH, PUT | Parent, DeviceToken (get, patch companion, topics, starting-level) | DONE |
| DeviceLink | Child Profile & Preferences | Person 1 | C1, P3, P12 | `/v1/device-links`, `/v1/children/{childId}/device-link`, `/v1/children/{childId}/device-link/regenerate` | GET, POST | Public (`/device-links`), Parent (view/regenerate) | DONE |
| SetupAnswer | Child Profile & Preferences | Person 1 | P3 | `/v1/children/{childId}/setup-answers` | GET, PUT | Parent | DONE |
| ReadingSettings | Child Profile & Preferences | Person 1 | C6, C13, P4 | `/v1/children/{childId}/reading-settings`, `/v1/children/{childId}/reading-settings/reset` | GET, PATCH, POST | Parent, DeviceToken | DONE |
| ScreenTimeLimit | Child Profile & Preferences | Person 1 | P4 | `/v1/children/{childId}/screen-time-limit` | GET, PUT, DELETE | Parent (DeviceToken: GET only) | DONE |
| ReadingReminder | Child Profile & Preferences | Person 1 | P4 | `/v1/children/{childId}/reading-reminders`, `/v1/children/{childId}/reading-reminders/{reminderId}` | GET, POST, PATCH, DELETE | Parent | DONE |
| LicenceDocument | Specialist Care | Person 1 | S2, A2 | `/v1/specialist/licences`, `/v1/specialist/licences/{licenceId}`, `/v1/specialist/licences/{licenceId}/file`, `/v1/admin/specialists/pending`, `/v1/admin/specialists/{specialistId}`, `/v1/admin/specialists/{specialistId}/verify`, `/v1/admin/licences/{licenceId}/review` | GET, POST, PATCH, PUT, DELETE | Specialist (Unverified allowed), Admin Type A & B | DONE |
| ConsentLink | Specialist Care | Person 1 | P11, S8, S4 | `/v1/specialists`, `/v1/children/{childId}/consent-links`, `/v1/children/{childId}/consent-links/{consentId}/withdraw`, `/v1/specialist/consent-requests`, `/v1/specialist/consent-requests/{consentId}/respond`, `/v1/specialist/children` | GET, POST | Parent, Specialist (Verified for S4/S8) | DONE |
| ReadingPlan | Specialist Care | Person 1 | S5 | `/v1/children/{childId}/reading-plans`, `/v1/children/{childId}/reading-plans/{planId}`, `/v1/children/{childId}/reading-plans/{planId}/status` | GET, POST, PATCH, DELETE | Specialist (Active consent), Parent & DeviceToken (GET only) | DONE |
| ReadingPlanVersion | Specialist Care | Person 1 | S5 | `/v1/children/{childId}/reading-plans/{planId}/versions` | GET | Specialist (Active consent) | DONE |
| FeedbackBudget | Specialist Care | Person 1 | S6 | `/v1/children/{childId}/feedback-budget`, `/v1/children/{childId}/feedback-budget/reset`, `/v1/children/{childId}/feedback-budget/history` | GET, PUT, POST | Specialist (Active consent), Parent & DeviceToken (GET only) | DONE |
| InitialAnalysis | Specialist Care | Person 1 | S7 | `/v1/children/{childId}/initial-analysis`, `/v1/children/{childId}/initial-analysis/summary` | GET, PUT | Specialist (Active consent), Parent (summary only) | DONE |
| OutsideReport | Specialist Care | Person 1 | S7 | `/v1/children/{childId}/initial-analysis/outside-reports`, `/v1/children/{childId}/initial-analysis/outside-reports/{reportId}` | POST, DELETE | Specialist (Active consent) | DONE |
| SpecialistNote | Specialist Care | Person 1 | S9, P8, P9, P11 | `/v1/children/{childId}/specialist-notes`, `/v1/children/{childId}/specialist-notes/{noteId}`, `/v1/children/{childId}/shared-notes` | GET, POST, PATCH, DELETE | Specialist (Active consent, own notes), Parent (`shared-notes` only) | DONE |
| Story | Content | Person 2 | C8, P6, P7 |  |  |  | TODO |
| StoryVersion | Content | Person 2 | A3, C9, P7 |  |  |  | TODO |
| StoryReview | Content | Person 2 | P7, A3 |  |  |  | TODO |
| MaterialUpload | Content | Person 2 | P6 |  |  |  | TODO |
| Page | Content | Person 2 | C2, C5 |  |  |  | TODO |
| Illustration | Content | Person 2 | C5 |  |  |  | TODO |
| Topic | Content | Person 2 | C1, C8, C13 |  |  |  | TODO |
| Question | Content | Person 2 | C8 |  |  |  | TODO |
| DownloadedStory | Content | Person 2 | C9 |  |  |  | TODO |
| EncouragementMessage | Content | Person 2 | C7, C11 |  |  |  | TODO |
| ReadingSession | Reading & Learning | Person 2 | C2, C9, C11 |  |  |  | TODO |
| PageProgress | Reading & Learning | Person 2 | C2 |  |  |  | TODO |
| PageAttempt | Reading & Learning | Person 2 | C2 |  |  |  | TODO |
| WordResult | Reading & Learning | Person 2 | C2 |  |  |  | TODO |
| TrickyWord | Reading & Learning | Person 2 | C2, P8 |  |  |  | TODO |
| ComprehensionAnswer | Reading & Learning | Person 2 | C8 |  |  |  | TODO |
| AssessmentResult | Reading & Learning | Person 2 | C1 |  |  |  | TODO |
| MoodCheckIn | Reading & Learning | Person 2 | C11, P8 |  |  |  | TODO |
| Game | Reading & Learning | Person 2 | C10 |  |  |  | TODO |
| GameResult | Reading & Learning | Person 2 | C10 |  |  |  | TODO |
| StarAward | Reading & Learning | Person 2 | C7 |  |  |  | TODO |
| Streak | Reading & Learning | Person 2 | C12 |  |  |  | TODO |
| AchievementCertificate | Reading & Learning | Person 2 | P14 |  |  |  | TODO |
| AuditLog | Platform & Governance | Person 2 | A1, A4, S6, A9 |  |  |  | TODO |
| FlaggedItem | Platform & Governance | Person 2 | A3, P6, P7 |  |  |  | TODO |
| FeatureFlag | Platform & Governance | Person 2 | A5 |  |  |  | TODO |
| GamePack | Platform & Governance | Person 2 | A5 |  |  |  | TODO |
| ModelVersion | Platform & Governance | Person 2 | A6 |  |  |  | TODO |
| EvaluationReport | Platform & Governance | Person 2 | A7 |  |  |  | TODO |
| ErrorTypeMetric | Platform & Governance | Person 2 | A7 |  |  |  | TODO |
| DecisionEngine | Platform & Governance | Person 2 | C1, C2, C10 |  |  |  | TODO |
| SpeechRecognizer | Platform & Governance | Person 2 | C2 |  |  |  | TODO |
| SafetyFilter | Platform & Governance | Person 2 | C4, C7, C8, P6 |  |  |  | TODO |
