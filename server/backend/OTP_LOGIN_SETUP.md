# Login OTP implementation

## Authentication flow

The existing login URLs are preserved, but now require SMS OTP before authentication completes.

- `POST /api/auth/login/` — username/password step for Django session authentication.
- `POST /api/auth/token/` — username/password step for JWT authentication.
- `POST /api/auth/otp/verify/` — verifies a challenge and completes the selected mode.
- `POST /api/auth/otp/resend/` — sends a replacement code after the resend cooldown.
- `POST /api/auth/token/refresh/` — existing JWT refresh endpoint (unchanged).
- `GET /api/auth/csrf/` — existing CSRF bootstrap endpoint (unchanged).

### Start session login

`POST /api/auth/login/`
```json
{"username":"officer.username","password":"your-password"}
```

### Start JWT login

`POST /api/auth/token/`
```json
{"username":"officer.username","password":"your-password"}
```

Both return a `challenge_id`, masked `destination`, `expires_in` and `resend_after`.
No session or JWT is issued at this stage.

### Verify

`POST /api/auth/otp/verify/`
```json
{"challenge_id": 123, "code":"123456"}
```

For session mode, keep the cookie jar / credentials enabled and send the CSRF token
as required by Django. The successful response includes `authenticated: true` and
the user profile. For JWT mode, the successful response includes `access`, `refresh`,
`token_type` and the user profile.

### Resend

`POST /api/auth/otp/resend/`
```json
{"challenge_id": 123}
```

## SMS configuration

The default provider is Africa's Talking. Add these variables to the backend `.env`:

```dotenv
SMS_PROVIDER=africas_talking
AT_USERNAME=your_africas_talking_username
AT_API_KEY=your_africas_talking_api_key
AT_SENDER_ID=YourApprovedSenderID
```

`AT_SENDER_ID` is optional and must be an approved sender ID for your account.
The account must be enabled to send SMS to the intended Zambian mobile networks.

For local development only, `SMS_PROVIDER=console` prints the OTP to the Django
server console. It does not return the OTP in the API response. Never use this
setting in production.

The destination number is read from `OfficerProfile.phone`. Store it in a usable
format such as `0977659016` or `+260977659016`. Local `0` numbers are normalized
to `+260` before sending.

## Migration and deployment

Run:
```bash
python manage.py migrate
python manage.py check
```

Set `AUTH_MODE=jwt` for FlutterFlow development if that is your current integration
mode; call `/api/auth/token/`. For production session authentication, set
`AUTH_MODE=session` and call `/api/auth/login/`. The two login endpoints are
explicitly mode-bound, so they can coexist even if `AUTH_MODE` changes.

For multiple production application workers, configure a shared Redis cache for
the resend cooldown. The included local-memory cache is suitable for local testing,
not distributed production deployments.

## Operational notes

- OTP lifetime: 5 minutes.
- Incorrect attempts: maximum 5.
- Resend cooldown: 60 seconds per user.
- Previous pending login challenges are invalidated when a new code is issued.
- OTP values are stored as keyed hashes and are never returned by the API.
- The legacy generic `/api/otp/` endpoints are retained for compatibility; they
  are not used by the new login flow.
- Configure HTTPS and correct cookie/CORS settings for session authentication.
