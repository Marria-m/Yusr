# Resources table

Fill this **before** writing endpoints. One row per class that needs an API. Rules:

- A class with its own lifecycle becomes a resource (`/v1/stories`). A composition child becomes nested (`/v1/sessions/{id}/page-progress`).
- Services and pure enums have no endpoint: leave the row empty.
- Put the UC in `x-uc` on every operation.

| Class | Package | Owner | UCs | Resource path | Methods | Roles allowed | Status |
|---|---|---|---|---|---|---|---|
| User | Accounts & Access | Person 1 | P1, P2, S1, A1, A9 |  |  |  | TODO |
| Parent | Accounts & Access | Person 1 | P1–P5, P10 |  |  |  | TODO |
| GuardianLink | Accounts & Access | Person 1 | P10, P2 |  |  |  | TODO |
| Specialist | Accounts & Access | Person 1 | S1, S3 |  |  |  | TODO |
| Admin | Accounts & Access | Person 1 | A1, A9 |  |  |  | TODO |
| ParentalConsent | Accounts & Access | Person 1 | P1 |  |  |  | TODO |
| Invitation | Accounts & Access | Person 1 | P10, A1, A9 |  |  |  | TODO |
| VerificationCode | Accounts & Access | Person 1 | P1, P2, S1, S3, A9 |  |  |  | TODO |
| DataRequest | Accounts & Access | Person 1 | P2, P12 |  |  |  | TODO |
| Notification | Accounts & Access | Person 1 | P10, S2, S8, S11 |  |  |  | TODO |
| ProblemReport | Accounts & Access | Person 1 | P13, S11 |  |  |  | TODO |
| ChildProfile | Child Profile & Preferences | Person 1 | C1, P3, P12 |  |  |  | TODO |
| DeviceLink | Child Profile & Preferences | Person 1 | C1, P3, P12 |  |  |  | TODO |
| SetupAnswer | Child Profile & Preferences | Person 1 | P3 |  |  |  | TODO |
| ReadingSettings | Child Profile & Preferences | Person 1 | C6, C13, P4 |  |  |  | TODO |
| ScreenTimeLimit | Child Profile & Preferences | Person 1 | P4 |  |  |  | TODO |
| ReadingReminder | Child Profile & Preferences | Person 1 | P4 |  |  |  | TODO |
| LicenceDocument | Specialist Care | Person 1 | S2, A2 |  |  |  | TODO |
| ConsentLink | Specialist Care | Person 1 | P11, S8, S4 |  |  |  | TODO |
| ReadingPlan | Specialist Care | Person 1 | S5 |  |  |  | TODO |
| ReadingPlanVersion | Specialist Care | Person 1 | S5 |  |  |  | TODO |
| FeedbackBudget | Specialist Care | Person 1 | S6 |  |  |  | TODO |
| InitialAnalysis | Specialist Care | Person 1 | S7 |  |  |  | TODO |
| OutsideReport | Specialist Care | Person 1 | S7 |  |  |  | TODO |
| SpecialistNote | Specialist Care | Person 1 | S9, P8, P9 |  |  |  | TODO |
| Story | Content | Person 2 | C8, P6, P7 | `/v1/stories`, `/v1/stories/{storyId}` | GET, POST, PATCH, DELETE | DeviceToken (GET), Parent (GET, DELETE), Specialist (GET), Admin | DONE |
| StoryVersion | Content | Person 2 | A3, C9, P7 | `/v1/stories/{storyId}/versions`, `/v1/stories/{storyId}/versions/{versionId}` | GET, POST | DeviceToken (GET by ID), Parent, Admin | DONE |
| StoryReview | Content | Person 2 | P7, A3 | `/v1/stories/{storyId}/reviews` | GET, POST | Parent, Admin (GET) | DONE |
| MaterialUpload | Content | Person 2 | P6 | `/v1/material-uploads`, `/v1/material-uploads/{uploadId}` | GET, POST, DELETE | Parent | DONE |
| Page | Content | Person 2 | C2, C5 | `/v1/stories/{storyId}/versions/{versionId}/pages` | GET | DeviceToken, Parent, Admin | DONE |
| Illustration | Content | Person 2 | C5 | `/v1/stories/{storyId}/versions/{versionId}/pages/{pageId}/illustration` | GET, POST | DeviceToken (GET), Parent, Admin (POST) | DONE |
| Topic | Content | Person 2 | C1, C8, C13 | `/v1/topics` | GET, POST | DeviceToken (GET), Parent (GET), Specialist (GET), Admin | DONE |
| Question | Content | Person 2 | C8 | `/v1/stories/{storyId}/questions` | GET | DeviceToken, Parent, Specialist | DONE |
| DownloadedStory | Content | Person 2 | C9 | `/v1/children/{childId}/downloaded-stories`, `/v1/children/{childId}/downloaded-stories/{storyId}` | GET, POST, DELETE | DeviceToken, Parent (GET, DELETE) | DONE |
| EncouragementMessage | Content | Person 2 | C7, C11 | `/v1/encouragement-messages` | GET | DeviceToken, Parent, Admin | DONE |
| ReadingSession | Reading & Learning | Person 2 | C2, C9, C11 | `/v1/sessions`, `/v1/sessions/{sessionId}` | GET, POST, PATCH | DeviceToken, Parent (GET), Specialist (GET) | DONE |
| PageProgress | Reading & Learning | Person 2 | C2 | `/v1/sessions/{sessionId}/page-progress` | GET, PUT | DeviceToken, Parent (GET), Specialist (GET) | DONE |
| PageAttempt | Reading & Learning | Person 2 | C2 | `/v1/sessions/{sessionId}/page-attempts` | GET, POST | DeviceToken, Parent (GET), Specialist (GET) | DONE |
| WordResult | Reading & Learning | Person 2 | C2 | `/v1/sessions/{sessionId}/page-attempts/{attemptId}/word-results` | GET | DeviceToken, Parent, Specialist | DONE |
| TrickyWord | Reading & Learning | Person 2 | C2, P8 | `/v1/children/{childId}/tricky-words` | GET | DeviceToken, Parent, Specialist | DONE |
| ComprehensionAnswer | Reading & Learning | Person 2 | C8 | `/v1/sessions/{sessionId}/comprehension-answers` | GET, POST | DeviceToken, Parent (GET), Specialist (GET) | DONE |
| AssessmentResult | Reading & Learning | Person 2 | C1 | `/v1/children/{childId}/assessments` | GET, POST | DeviceToken, Parent (GET), Specialist (GET) | DONE |
| MoodCheckIn | Reading & Learning | Person 2 | C11, P8 | `/v1/children/{childId}/mood-check-ins` | GET, POST | DeviceToken, Parent (GET), Specialist (GET) | DONE |
| Game | Reading & Learning | Person 2 | C10 | `/v1/games` | GET | DeviceToken, Parent, Specialist, Admin | DONE |
| GameResult | Reading & Learning | Person 2 | C10 | `/v1/children/{childId}/game-results` | GET, POST | DeviceToken, Parent (GET), Specialist (GET) | DONE |
| StarAward | Reading & Learning | Person 2 | C7 | `/v1/children/{childId}/stars` | GET | DeviceToken, Parent | DONE |
| Streak | Reading & Learning | Person 2 | C12 | `/v1/children/{childId}/streak` | GET | DeviceToken, Parent, Specialist | DONE |
| AchievementCertificate | Reading & Learning | Person 2 | P14 | `/v1/children/{childId}/certificates` | GET | DeviceToken, Parent | DONE |
| AuditLog | Platform & Governance | Person 2 | A1, A4, S6, A9 | `/v1/admin/audit-logs` | GET | Admin | DONE |
| FlaggedItem | Platform & Governance | Person 2 | A3, P6, P7 | `/v1/admin/flagged-items`, `/v1/admin/flagged-items/{flaggedItemId}` | GET, PATCH | Admin | DONE |
| FeatureFlag | Platform & Governance | Person 2 | A5 | `/v1/admin/feature-flags`, `/v1/admin/feature-flags/{flagKey}` | GET, PATCH | Admin | DONE |
| GamePack | Platform & Governance | Person 2 | A5 | `/v1/admin/game-packs`, `/v1/admin/game-packs/{packId}` | GET, PATCH | Admin | DONE |
| ModelVersion | Platform & Governance | Person 2 | A6 | `/v1/admin/models`, `/v1/admin/models/{modelId}/activate`, `/v1/admin/models/{modelId}/rollback` | GET, POST | Admin | DONE |
| EvaluationReport | Platform & Governance | Person 2 | A7 | `/v1/admin/evaluation-reports` | GET, POST | Admin | DONE |
| ErrorTypeMetric | Platform & Governance | Person 2 | A7 | (embedded in `EvaluationReport`) | — | Admin | DONE |
| DecisionEngine | Platform & Governance | Person 2 | C1, C2, C10 |  |  |  | N/A (Internal service) |
| SpeechRecognizer | Platform & Governance | Person 2 | C2 |  |  |  | N/A (Internal service) |
| SafetyFilter | Platform & Governance | Person 2 | C4, C7, C8, P6 |  |  |  | N/A (Internal service) |
