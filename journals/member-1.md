# Project journal: [Member 1 Name]

- **Roll no.:** [Roll No. 1]
- **Role:** Backend: API, matching algorithm, database
- **Project:** Thapar Auto (UCS553 Enterprise Web Application)
- **Period:** 3 Aug – 30 Nov 2026

> Draft entries, generated from the project plan and the work actually in the repository. Each member must check them, correct anything that is not what they did, and add hours and reflections in their own words.

| Week | Dates | Work done | Hours |
|---|---|---|---|
| 1 | 03 Aug – 09 Aug | Kick-off meeting; gathered student and driver feedback on waiting times and seat sharing. | [ ] |
| 2 | 10 Aug – 16 Aug | Wrote the problem statement and objectives; listed the six stops in route order. | [ ] |
| 3 | 17 Aug – 23 Aug | Drafted the proposal's proposed-system and feasibility chapters; proposal submitted 21 Aug. | [ ] |
| 4 | 24 Aug – 30 Aug | Designed the database tables (locations, students, drivers, autos, bookings, sessions) and the first REST contract. | [ ] |
| 5 | 31 Aug – 06 Sep | Built the Node.js/Express prototype server with SQLite; first version of the pooling matcher. | [ ] |
| 6 | 07 Sep – 13 Sep | Added the FIFO idle queue and complete-trip; found the last-seat race while testing two browsers at once. | [ ] |
| 7 | 14 Sep – 20 Sep | Prototype demo (29 Sep). Planned the move to Spring Boot to get transactions and row locks. | [ ] |
| 8 | 21 Sep – 27 Sep | Set up the Spring Boot 3 project, Flyway V1/V2, entities with BaseEntity/Persistable. | [ ] |
| 9 | 28 Sep – 04 Oct | Ported MatchingService with SELECT ... FOR UPDATE finders and @Version on Auto; MatchingServiceTest green. | [ ] |
| 10 | 05 Oct – 11 Oct | Spring Security: token filter, SHA-256 hashed sessions, role rules, global exception handler. | [ ] |
| 11 | 12 Oct – 18 Oct | Password auth with BCrypt and lockout (Flyway V3); demo mode seeder and endpoints. | [ ] |
| 12 | 19 Oct – 25 Oct | Ride OTP with SecureRandom and constant-time check, guess limit, ratings, earnings (V4). | [ ] |
| 13 | 26 Oct – 01 Nov | Ride types SHARED/PRIVATE, driver online/offline (V5); RideTypesTest. | [ ] |
| 14 | 02 Nov – 08 Nov | Supported UI overhaul with new API fields (fares, privateAvailable, driver rating). | [ ] |
| 15 | 09 Nov – 15 Nov | Ran the API test cases; fixed DEF-001 (unpaid bookings counted as earnings) with a regression test. | [ ] |
| 16 | 16 Nov – 22 Nov | Dockerfile and Render blueprint for the API; CORS for GitHub Pages. | [ ] |
| 17 | 23 Nov – 29 Nov | Final report chapters on database, API and implementation; final submission 30 Nov. | [ ] |

## Reflections

- **What went well:** [your notes]
- **What was difficult:** [your notes]
- **What I learned:** [your notes]
