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
| Story | Content | Person 2 | C8, P6, P7 | `/v1/stories`, `/v1/stories/{storyId}` | GET, POST, PATCH, DELETE | DeviceToken (GET), Parent, Specialist (GET), Admin | DONE |
| StoryVersion | Content | Person 2 | A3, C9, P7 | `/v1/stories/{storyId}/versions`, `/v1/stories/{storyId}/versions/{versionId}` | GET, POST | DeviceToken (GET by ID), Parent, Admin | DONE |
| StoryReview | Content | Person 2 | P7, A3 | `/v1/stories/{storyId}/reviews` | GET, POST | Parent, Admin (GET) | DONE |
| MaterialUpload | Content | Person 2 | P6 | `/v1/material-uploads`, `/v1/material-uploads/{uploadId}` | GET, POST, DELETE | Parent | DONE |
| Page | Content | Person 2 | C2, C5 | `/v1/stories/{storyId}/versions/{versionId}/pages` | GET | DeviceToken, Parent, Admin | DONE |
| Illustration | Content | Person 2 | C5 | `/v1/stories/{storyId}/versions/{versionId}/pages/{pageId}/illustration` | GET, POST | DeviceToken (GET), Parent, Admin (POST) | DONE |
| Topic | Content | Person 2 | C1, C8, C13 | `/v1/topics` | GET, POST | DeviceToken (GET), Parent (GET), Specialist (GET), Admin | DONE |
| Question | Content | Person 2 | C8 | `/v1/stories/{storyId}/questions` | GET | DeviceToken, Parent, Specialist | DONE |
| DownloadedStory | Content | Person 2 | C9 | `/v1/children/{childId}/downloaded-stories`, `/v1/children/{childId}/downloaded-stories/{storyId}` | GET, POST, DELETE | DeviceToken, Parent (GET, DELETE) | DONE |
| EncouragementMessage | Content | Person 2 | C7, C11 | `/v1/encouragement-messages` | GET | DeviceToken, Parent, Admin | DONE |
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
