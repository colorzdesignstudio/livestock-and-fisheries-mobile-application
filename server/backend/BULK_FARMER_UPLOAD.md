# Offline Farmer Bulk Upload

## Endpoint

`POST /api/farmers/bulk-upload/`

Authentication: same authenticated API access as farmer registration (development JWT or session authentication, depending on environment).

Maximum batch size: 100 farmers.

## Request

`batch_id` must be a UUID. Each farmer object must include a unique `client_id` and the same farmer fields accepted by `POST /api/farmers/`.

```json
{
  "batch_id": "7a8e5c8f-70d0-4c43-a51e-48fb3b32a001",
  "device_id": "device-uuid",
  "farmers": [
    {
      "client_id": "local-farmer-001",
      "first_name": "John",
      "middle_name": "",
      "surname": "Banda",
      "gender": "Male",
      "date_of_birth": "1990-04-12",
      "age_group": "Adult",
      "farmer_type": "Smallholder",
      "farmer_number": "",
      "nrc": "123456/78/9",
      "phone": "0970000000",
      "email": "",
      "village": "Chisamba",
      "household_head_name": "John Banda",
      "farmer_group": "",
      "home_vet_camp": null,
      "ward": null,
      "chief": null,
      "consent_complete": true,
      "farms": [
        {
          "name": "Farm 1",
          "village": "Chisamba",
          "latitude": -14.1234567,
          "longitude": 28.1234567,
          "location_description": "Near the main road",
          "vet_camp": null,
          "livestock": [
            {"species": "Cattle", "count": 12, "production_type": "Meat"}
          ]
        }
      ]
    }
  ]
}
```

## Response

Each item is independently processed. `created`, `duplicate`, `already_processed`, and `failed` statuses are returned per farmer. NRC and phone duplicates return the existing server UUID.

## Retry rules

- Reuse a `client_id` when retrying the same local farmer.
- Use a new `batch_id` for a new upload attempt after correcting validation errors.
- Repeating a completed `batch_id` for the same user returns its stored batch response.
- Successful/duplicate client IDs are idempotent across batches.
- Validation failures are not treated as successful idempotent records, so corrected data can be retried.

## Response example

```json
{
  "batch_id": "7a8e5c8f-70d0-4c43-a51e-48fb3b32a001",
  "total": 2,
  "created": 1,
  "duplicates": 0,
  "failed": 1,
  "success": false,
  "results": [
    {
      "client_id": "local-farmer-001",
      "status": "created",
      "server_uuid": "a3f8e6c1-1234-4567-8901-123456789abc"
    },
    {
      "client_id": "local-farmer-002",
      "status": "failed",
      "error": {
        "code": "VALIDATION_ERROR",
        "message": "Farmer data failed validation.",
        "fields": {}
      }
    }
  ]
}
```
