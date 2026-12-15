# Defined Chase Server-Side Attribution — sGTM Tag Template

Official Google Tag Manager **Server-Side (sGTM)** tag template for [Defined Chase Attribution](https://app.definedchase.com).

Send authoritative, cryptographically signed conversion events directly from your Server-Side GTM container (Google Cloud Run or Stape) to Defined Chase Attribution with zero raw PII transmission and deterministic browser ↔ server deduplication.

## Features

- **Tenant-scoped HMAC-SHA256 signing**: Signs every outbound request with `X-DC-Key-Id`, `X-DC-Timestamp`, `X-DC-Nonce`, and `X-DC-Signature` (`v1=<hex>`) matching Defined Chase's `verifySignedServerRequest` contract (<= 5 min timestamp skew + durable single-use nonce replay protection).
- **Zero raw PII transmitted**: Optional `email`, `phone`, and `userId` inputs are normalized and hashed synchronously via `sha256Sync` inside sGTM **before** the HTTP request is constructed (`email_sha256`, `phone_sha256`, `user_id_hmac`). Raw unhashed emails and phone numbers never leave your server container.
- **Deterministic `event_id` deduplication**: Uses explicit `eventId`, incoming `eventData.event_id`, or auto-derives `dc_<event>_<transaction_id>` to merge cleanly with events sent by the [Defined Chase First-Party Pixel](https://github.com/definedchase/gtm-web-pixel).
- **Allowlisted click IDs & UTMs**: Automatically forwards `gclid`, `fbclid`, `ttclid`, `li_fat_id`, `msclkid`, `wbraid`, `gbraid`, `dclid`, `rdt_cid`, `twclid`, standard UTMs, and Defined Chase campaign IDs from overrides or incoming event data.
- **Consent-aware**: Respects incoming GA4 `gcs` (`G100` / `G111`) or structured `eventData.consent` snapshots and skips dispatch when analytics consent is explicitly denied.

## Installation

### Option A — GTM Community Template Gallery (Recommended)

1. In your Server-Side GTM container, open **Templates → Tag Templates → Search Gallery**.
2. Search for **Defined Chase Server-Side Attribution** and click **Add to workspace**.

### Option B — Manual Import (`template.tpl`)

1. Download `template.tpl` from this directory.
2. In your Server-Side GTM container, open **Templates → Tag Templates → New**.
3. Click the three-dot menu (`⋮`) in the top-right corner → **Import** → select `template.tpl`.
4. Click **Save**.

## Configuration

| Field | Required | Default | Description |
| --- | --- | --- | --- |
| **Server Events Endpoint URL** | Yes | `https://app.definedchase.com/portal/api/v2/attribution/server-events` | Defined Chase signed server-events endpoint (HTTPS required). |
| **Tenant ID (`tenant_id`)** | Yes | — | Your immutable Defined Chase Attribution `tenant_id` (e.g. `acme-eu`). |
| **HMAC Key ID (`X-DC-Key-Id`)** | Yes | — | Active credential Key ID from Portal → Attribution Setup (`dck_...`). |
| **HMAC Signing Secret** | Yes | — | Matching HMAC-SHA256 secret (store in a server-side Constant variable). |
| **Event Name / Conversion Type** | No | `eventData.event_name` | Optional overrides (e.g. `purchase`, `generate_lead`). |
| **Deduplication Event ID (`event_id`)** | No | Auto (`dc_<event>_<transaction_id>`) | Shared with the Web Pixel to deduplicate browser + server copies. |
| **Transaction ID / Value / Currency** | No | From incoming event data | Authoritative order ID, non-negative value, and ISO-4217 currency. |
| **Click IDs** | No | From incoming event data | Optional explicit overrides for `gclid`, `fbclid`, `ttclid`, `li_fat_id`, `msclkid`. |
| **User Email / Phone / User ID** | No | From `eventData.user_data` | Normalized & hashed via `sha256Sync` inside sGTM before sending. |

## Permissions (Least Privilege)

- **`send_http`**: Restricted strictly to `https://app.definedchase.com/portal/api/v2/attribution/server-events` and `https://*/api/v2/attribution/server-events`.
- **`read_event_data`**: Reads incoming server container event data (`getAllEventData`).
- **`logging`**: Debug-only console logging (`environments: "debug"`).

## GTM Community Template Gallery Submission Checklist

Before submitting to [Google Tag Manager Community Template Gallery](https://tagmanager.google.com/gallery/):

- [ ] Copy this folder (`template.tpl`, `metadata.yaml`, `README.md`, `LICENSE`) to the root of a dedicated public GitHub repository (e.g. `definedchase/gtm-sgtm-tag`).
- [ ] Import `template.tpl` into a clean Server-Side GTM container and run all 4 built-in tests in GTM Template Editor (**Tests → Run Tests**).
- [ ] Commit `template.tpl` on the public repo's `main` branch, copy the 40-character commit SHA, and update `versions[0].sha` in `metadata.yaml`.
- [ ] Commit and push `metadata.yaml`.
- [ ] Submit the repository URL (`https://github.com/definedchase/gtm-sgtm-tag`) via the GTM Community Template Gallery submission form.

## License

Licensed under the Apache License, Version 2.0. See [LICENSE](./LICENSE).
