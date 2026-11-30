# Local API endpoint map

Base: `/api/farmers/` (Django admin and schema endpoints are outside this prefix).

## Implemented functional routes
| Method | Path | Behaviour |
|---|---|---|
| GET/POST | `farmers/` | List/create farmer drafts |
| GET/PATCH/DELETE | `farmers/{uuid}/` | Retrieve/update/delete a farmer (PATCH requires version precondition) |
| POST | `farmers/{uuid}/submit/` | Validate required fields and submit |
| GET | `farmers/{uuid}/history/` | Status events, oldest first |
| GET | `farmers/{uuid}/changes/` | Field names, actor and timestamp only |
| GET | `lookup/?nrc=` | NRC-first lookup |
| GET | `lookup/?nrc=&phone=` | Match / mismatch / not found |
| GET | `reference/` | Current local reference lists |
| GET | `geo/{level}/` | List imported geography |
| GET | `geo/{level}/{id}/` | One geography unit |
| POST | `otp/` | Create local OTP challenge |
| POST | `otp/{id}/verify/` | Verify local OTP |
| GET | `duplicates/` | Open duplicate queue |
| POST | `duplicates/{id}/resolve/` | Resolve duplicate |
| GET | `officers/assignments/me/` | Current officer's local roles and permissions |

## Explicit pending/simulation routes
Device sign-in returns 501 `auth_pending`. `geo/my-area/` returns 501 `geo_pending`.
The other geography map/update, sync and officer administration routes are registered
simulation placeholders returning clearly labelled empty/accepted responses. They need
their final owner-defined rules before being treated as production-equivalent.

## Farmer write example
```json
{
  "first_name": "Amina",
  "surname": "Phiri",
  "gender": "Female",
  "nrc": "123456/78/1",
  "phone": "0977000000",
  "home_vet_camp": 1,
  "farms": [{
    "name": "Main Farm",
    "latitude": -14.1234567,
    "longitude": 28.1234567,
    "livestock": [{"species":"Cattle","count":12}]
  }]
}
```
Use the actual `home_vet_camp` database primary key from the imported reference data.
Submission additionally requires DOB, consent and GPS/livestock data for each farm.
