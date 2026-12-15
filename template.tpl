___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Defined Chase Server-Side Attribution",
  "brand": {
    "id": "brand_dummy",
    "displayName": ""
  },
  "description": "Official Server-Side Google Tag Manager tag for Defined Chase Attribution. Sends signed HMAC-SHA256 server conversion events with SHA-256 hashed user identifiers (zero raw PII), allowlisted click IDs, and deterministic event_id deduplication.",
  "containerContexts": [
    "SERVER"
  ],
  "categories": [
    "ANALYTICS",
    "CONVERSIONS"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "endpointUrl",
    "displayName": "Server Events Endpoint URL (HTTPS)",
    "simpleValueType": true,
    "defaultValue": "https://app.definedchase.com/portal/api/v2/attribution/server-events",
    "help": "Default: https://app.definedchase.com/portal/api/v2/attribution/server-events. Must use HTTPS.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      },
      {
        "type": "REGEX",
        "args": [
          "^https://[^\\s]+/api/v2/attribution/server-events$"
        ]
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "tenantKey",
    "displayName": "Tenant ID (tenant_id)",
    "simpleValueType": true,
    "help": "Your immutable Defined Chase Attribution tenant_id (for example: acme-eu).",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "hmacKeyId",
    "displayName": "HMAC Key ID (X-DC-Key-Id)",
    "simpleValueType": true,
    "help": "Server credential Key ID from Portal -\u003e Attribution Setup -\u003e Server API Credentials (for example: dck_...).",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "TEXT",
    "name": "hmacSecret",
    "displayName": "HMAC Signing Secret",
    "simpleValueType": true,
    "help": "Tenant HMAC signing secret used to sign X-DC-Signature (v1\u003dHMAC-SHA256). Store in a dedicated server-side variable.",
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "eventConfigGroup",
    "displayName": "Event \u0026 Conversion Mapping",
    "groupStyle": "ZIPPY_OPEN",
    "subParams": [
      {
        "type": "TEXT",
        "name": "eventName",
        "displayName": "Event Name Override (Optional)",
        "simpleValueType": true,
        "help": "Defaults to incoming event_name from server event data (for example: purchase, generate_lead)."
      },
      {
        "type": "TEXT",
        "name": "conversionType",
        "displayName": "Conversion Type Override (Optional)",
        "simpleValueType": true,
        "help": "Defaults to resolved event_name (for example: purchase, lead, signup)."
      },
      {
        "type": "TEXT",
        "name": "eventId",
        "displayName": "Deduplication Event ID (event_id)",
        "simpleValueType": true,
        "help": "Falls back to incoming event_id, then deterministic dc_\u003cevent\u003e_\u003ctransaction_id\u003e to match Defined Chase Web Pixel."
      },
      {
        "type": "TEXT",
        "name": "transactionId",
        "displayName": "Transaction / Order ID (transaction_id)",
        "simpleValueType": true,
        "help": "Business conversion identifier. Falls back to incoming eventData.transaction_id."
      },
      {
        "type": "TEXT",
        "name": "value",
        "displayName": "Conversion Value (Optional Override)",
        "simpleValueType": true,
        "help": "Numeric non-negative conversion value. Falls back to incoming eventData.value (defaults to 0)."
      },
      {
        "type": "TEXT",
        "name": "currency",
        "displayName": "Currency ISO-4217 (Optional Override)",
        "simpleValueType": true,
        "help": "3-letter uppercase ISO-4217 code (e.g. EUR, USD). Falls back to incoming eventData.currency."
      },
      {
        "type": "SELECT",
        "name": "conversionStatus",
        "displayName": "Conversion Status",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "confirmed",
            "displayValue": "Confirmed"
          },
          {
            "value": "completed",
            "displayValue": "Completed"
          },
          {
            "value": "pending",
            "displayValue": "Pending"
          },
          {
            "value": "qualified",
            "displayValue": "Qualified"
          },
          {
            "value": "failed",
            "displayValue": "Failed"
          }
        ],
        "simpleValueType": true,
        "defaultValue": "confirmed"
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "clickIdsGroup",
    "displayName": "Click IDs (Optional Overrides — Auto-Read from Event Data)",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "gclid",
        "displayName": "Google Click ID (gclid)",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "fbclid",
        "displayName": "Meta Click ID (fbclid)",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "ttclid",
        "displayName": "TikTok Click ID (ttclid)",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "li_fat_id",
        "displayName": "LinkedIn Click ID (li_fat_id)",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "msclkid",
        "displayName": "Microsoft Click ID (msclkid)",
        "simpleValueType": true
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "userDataGroup",
    "displayName": "User Data (Automatically SHA-256 Hashed Before Dispatch)",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "email",
        "displayName": "User Email (Hashed via sha256Sync — Never Sent Raw)",
        "simpleValueType": true,
        "help": "Normalized (trimmed, lowercased) and hashed with sha256Sync before leaving sGTM. Raw email is never transmitted."
      },
      {
        "type": "TEXT",
        "name": "phone",
        "displayName": "User Phone (Hashed via sha256Sync — Never Sent Raw)",
        "simpleValueType": true,
        "help": "Normalized to digits/E.164 and hashed with sha256Sync before leaving sGTM. Raw phone is never transmitted."
      },
      {
        "type": "TEXT",
        "name": "userId",
        "displayName": "Application User ID (Hashed into user_id_hmac)",
        "simpleValueType": true,
        "help": "Optional non-PII account/user ID hashed with sha256Sync into user_id_hmac."
      }
    ]
  },
  {
    "type": "GROUP",
    "name": "continuityAndConsentGroup",
    "displayName": "Attribution Continuity \u0026 Consent",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "TEXT",
        "name": "attributionToken",
        "displayName": "Opaque Attribution Token (dc_attribution_token)",
        "simpleValueType": true,
        "help": "Falls back to incoming eventData.dc_attribution_token or eventData.attribution_token."
      },
      {
        "type": "TEXT",
        "name": "anonymousId",
        "displayName": "Anonymous ID (dc_aid)",
        "simpleValueType": true
      },
      {
        "type": "TEXT",
        "name": "sessionId",
        "displayName": "Session ID (dc_sid)",
        "simpleValueType": true
      },
      {
        "type": "CHECKBOX",
        "name": "requireAnalyticsConsent",
        "checkboxText": "Enforce Analytics Consent Gate (Skip when consent is explicitly denied)",
        "simpleValueType": true,
        "defaultValue": true
      },
      {
        "type": "TEXT",
        "name": "cmpVendor",
        "displayName": "CMP Vendor Label",
        "simpleValueType": true,
        "defaultValue": "sgtm_consent_mode"
      },
      {
        "type": "TEXT",
        "name": "jurisdiction",
        "displayName": "Consent Jurisdiction",
        "simpleValueType": true,
        "defaultValue": "EU"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_SERVER___

const sendHttpRequest = require('sendHttpRequest');
const getAllEventData = require('getAllEventData');
const sha256Sync = require('sha256Sync');
const JSON = require('JSON');
const makeString = require('makeString');
const makeNumber = require('makeNumber');
const getTimestampMillis = require('getTimestampMillis');
const generateRandom = require('generateRandom');
const logToConsole = require('logToConsole');
const Math = require('Math');
const encodeUriComponent = require('encodeUriComponent');

const DEFAULT_ENDPOINT = 'https://app.definedchase.com/portal/api/v2/attribution/server-events';
const ALLOWLISTED_CLICK_KEYS = [
  'utm_source',
  'utm_medium',
  'utm_campaign',
  'utm_content',
  'utm_term',
  'utm_id',
  'gclid',
  'wbraid',
  'gbraid',
  'dclid',
  'fbclid',
  'ttclid',
  'li_fat_id',
  'msclkid',
  'rdt_cid',
  'twclid',
  'dc_campaign_id',
  'dc_ad_group_id',
  'dc_ad_id'
];

const SHA256_K = [
  1116352408, 1899447441, 3049323471, 3921009573, 961987163, 1508970993, 2453635748, 2870763221,
  3624381080, 310598401, 607225278, 1426881987, 1925078388, 2162078206, 2614888103, 3248222580,
  3835390401, 4022224774, 264347078, 604807628, 770255983, 1249150122, 1555081692, 1996064986,
  2554220882, 2821834349, 2952996808, 3210313671, 3336571891, 3584528711, 113926993, 338241895,
  666307205, 773529912, 1294757372, 1396182291, 1695183700, 1986661051, 2177026350, 2456956037,
  2730485921, 2820302411, 3259730800, 3345764771, 3516065817, 3600352804, 4094571909, 275423344,
  430227734, 506948616, 659060556, 883997877, 958139571, 1322822218, 1537002063, 1747873779,
  1955562222, 2024104815, 2227730452, 2361852424, 2428436474, 2756734187, 3204031479, 3329325298
];

const HEX_CHARS = '0123456789abcdef';

function trimStr(val) {
  if (val === undefined || val === null) return '';
  return makeString(val).trim();
}

const HEX_ALL = '0123456789abcdefABCDEF';
const DIGITS = '0123456789';
const SLUG_CHARS = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz_-';
const ASCII_PRINTABLE = ' !"#$%&\'()*+,-./0123456789:;<=>?@ABCDEFGHIJKLMNOPQRSTUVWXYZ[\\]^_`abcdefghijklmnopqrstuvwxyz{|}~';

function isHex64(str) {
  if (str.length !== 64) return false;
  for (let i = 0; i < 64; i++) {
    if (HEX_ALL.indexOf(str.charAt(i)) === -1) return false;
  }
  return true;
}

function pad2(num) {
  const s = makeString(num);
  return s.length < 2 ? '0' + s : s;
}

function pad3(num) {
  const s = makeString(num);
  if (s.length === 1) return '00' + s;
  if (s.length === 2) return '0' + s;
  return s;
}

function pad4(num) {
  let s = makeString(num);
  while (s.length < 4) s = '0' + s;
  return s;
}

// Pure integer-math UTC ISO-8601 formatter (GTM Sandboxed JS omits Date)
function epochMillisToIso(ms) {
  const safeMs = ms >= 0 ? Math.floor(ms) : 0;
  const millis = safeMs % 1000;
  const totalSeconds = Math.floor(safeMs / 1000);
  const seconds = totalSeconds % 60;
  const totalMinutes = Math.floor(totalSeconds / 60);
  const minutes = totalMinutes % 60;
  const totalHours = Math.floor(totalMinutes / 60);
  const hours = totalHours % 24;
  const z = Math.floor(totalHours / 24) + 719468;
  const era = Math.floor((z >= 0 ? z : z - 146096) / 146097);
  const doe = z - era * 146097;
  const yoe = Math.floor((doe - Math.floor(doe / 1460) + Math.floor(doe / 36524) - Math.floor(doe / 146096)) / 365);
  let y = yoe + era * 400;
  const doy = doe - (365 * yoe + Math.floor(yoe / 4) - Math.floor(yoe / 100));
  const mp = Math.floor((5 * doy + 2) / 153);
  const d = doy - Math.floor((153 * mp + 2) / 5) + 1;
  const m = mp + (mp < 10 ? 3 : -9);
  if (m <= 2) y = y + 1;
  return (
    pad4(y) + '-' + pad2(m) + '-' + pad2(d) + 'T' +
    pad2(hours) + ':' + pad2(minutes) + ':' + pad2(seconds) + '.' + pad3(millis) + 'Z'
  );
}

function hexNibble(ch) {
  return HEX_CHARS.indexOf(ch.toLowerCase());
}

function stringToUtf8Bytes(str) {
  const encoded = encodeUriComponent(str);
  const bytes = [];
  for (let i = 0; i < encoded.length; i++) {
    const ch = encoded.charAt(i);
    if (ch === '%' && i + 2 < encoded.length) {
      const hi = hexNibble(encoded.charAt(i + 1));
      const lo = hexNibble(encoded.charAt(i + 2));
      if (hi >= 0 && lo >= 0) {
        bytes.push((hi << 4) | lo);
        i = i + 2;
        continue;
      }
    }
    const asciiIdx = ASCII_PRINTABLE.indexOf(ch);
    if (asciiIdx >= 0) {
      bytes.push(asciiIdx + 32);
    }
  }
  return bytes;
}

function rotr(x, n) {
  return (x >>> n) | (x << (32 - n));
}

function sha256Bytes(inputBytes) {
  const msg = [];
  for (let i = 0; i < inputBytes.length; i++) {
    msg.push(inputBytes[i] & 255);
  }
  const origLen = msg.length;
  msg.push(128);
  while ((msg.length % 64) !== 56) {
    msg.push(0);
  }
  const bitLenHi = Math.floor(origLen / 536870912) >>> 0;
  const bitLenLo = (origLen << 3) >>> 0;
  msg.push((bitLenHi >>> 24) & 255);
  msg.push((bitLenHi >>> 16) & 255);
  msg.push((bitLenHi >>> 8) & 255);
  msg.push(bitLenHi & 255);
  msg.push((bitLenLo >>> 24) & 255);
  msg.push((bitLenLo >>> 16) & 255);
  msg.push((bitLenLo >>> 8) & 255);
  msg.push(bitLenLo & 255);

  let h0 = 1779033703;
  let h1 = 3144134277;
  let h2 = 1013904242;
  let h3 = 2773480762;
  let h4 = 1359893119;
  let h5 = 2600822924;
  let h6 = 528734635;
  let h7 = 1541459225;

  const w = [];
  for (let offset = 0; offset < msg.length; offset += 64) {
    for (let j = 0; j < 16; j++) {
      const idx = offset + j * 4;
      w[j] = ((msg[idx] << 24) | (msg[idx + 1] << 16) | (msg[idx + 2] << 8) | msg[idx + 3]) >>> 0;
    }
    for (let j = 16; j < 64; j++) {
      const s0 = (rotr(w[j - 15], 7) ^ rotr(w[j - 15], 18) ^ (w[j - 15] >>> 3)) >>> 0;
      const s1 = (rotr(w[j - 2], 17) ^ rotr(w[j - 2], 19) ^ (w[j - 2] >>> 10)) >>> 0;
      w[j] = (w[j - 16] + s0 + w[j - 7] + s1) >>> 0;
    }

    let a = h0;
    let b = h1;
    let c = h2;
    let d = h3;
    let e = h4;
    let f = h5;
    let g = h6;
    let h = h7;

    for (let j = 0; j < 64; j++) {
      const S1 = (rotr(e, 6) ^ rotr(e, 11) ^ rotr(e, 25)) >>> 0;
      const ch = ((e & f) ^ ((~e) & g)) >>> 0;
      const temp1 = (h + S1 + ch + SHA256_K[j] + w[j]) >>> 0;
      const S0 = (rotr(a, 2) ^ rotr(a, 13) ^ rotr(a, 22)) >>> 0;
      const maj = ((a & b) ^ (a & c) ^ (b & c)) >>> 0;
      const temp2 = (S0 + maj) >>> 0;

      h = g;
      g = f;
      f = e;
      e = (d + temp1) >>> 0;
      d = c;
      c = b;
      b = a;
      a = (temp1 + temp2) >>> 0;
    }

    h0 = (h0 + a) >>> 0;
    h1 = (h1 + b) >>> 0;
    h2 = (h2 + c) >>> 0;
    h3 = (h3 + d) >>> 0;
    h4 = (h4 + e) >>> 0;
    h5 = (h5 + f) >>> 0;
    h6 = (h6 + g) >>> 0;
    h7 = (h7 + h) >>> 0;
  }

  const words = [h0, h1, h2, h3, h4, h5, h6, h7];
  const out = [];
  for (let wi = 0; wi < 8; wi++) {
    out.push((words[wi] >>> 24) & 255);
    out.push((words[wi] >>> 16) & 255);
    out.push((words[wi] >>> 8) & 255);
    out.push(words[wi] & 255);
  }
  return out;
}

function bytesToHex(bytes) {
  let hex = '';
  for (let i = 0; i < bytes.length; i++) {
    const b = bytes[i] & 255;
    hex = hex + HEX_CHARS.charAt((b >>> 4) & 15) + HEX_CHARS.charAt(b & 15);
  }
  return hex;
}

// RFC 2104 HMAC-SHA256 matching lib/attribution/server-auth.ts
function hmacSha256Hex(secretStr, messageStr) {
  let keyBytes = stringToUtf8Bytes(secretStr);
  if (keyBytes.length > 64) {
    keyBytes = sha256Bytes(keyBytes);
  }
  const paddedKey = [];
  for (let i = 0; i < 64; i++) {
    paddedKey.push(i < keyBytes.length ? keyBytes[i] : 0);
  }
  const innerInput = [];
  for (let i = 0; i < 64; i++) {
    innerInput.push(paddedKey[i] ^ 54);
  }
  const msgBytes = stringToUtf8Bytes(messageStr);
  for (let i = 0; i < msgBytes.length; i++) {
    innerInput.push(msgBytes[i]);
  }
  const innerHash = sha256Bytes(innerInput);

  const outerInput = [];
  for (let i = 0; i < 64; i++) {
    outerInput.push(paddedKey[i] ^ 92);
  }
  for (let i = 0; i < innerHash.length; i++) {
    outerInput.push(innerHash[i]);
  }
  return bytesToHex(sha256Bytes(outerInput));
}

function extractCanonicalPathname(url) {
  const withoutScheme = url.indexOf('https://') === 0 ? url.slice(8) : url;
  const slashIdx = withoutScheme.indexOf('/');
  const rawPath = slashIdx >= 0 ? withoutScheme.slice(slashIdx) : '/';
  const queryIdx = rawPath.indexOf('?');
  const cleanPath = queryIdx >= 0 ? rawPath.slice(0, queryIdx) : rawPath;
  if (cleanPath.indexOf('/portal/api/') === 0) {
    return cleanPath.slice(7);
  }
  return cleanPath;
}

function normalizeEmail(raw) {
  const cleaned = trimStr(raw).toLowerCase();
  return cleaned;
}

function normalizePhone(raw) {
  const str = trimStr(raw);
  if (!str) return '';
  let out = '';
  for (let i = 0; i < str.length; i++) {
    const ch = str.charAt(i);
    if (ch === '+' && out.length === 0) {
      out = out + '+';
    } else if (DIGITS.indexOf(ch) !== -1) {
      out = out + ch;
    }
  }
  return out;
}

function hashNormalizedValue(value) {
  if (!value) return '';
  if (isHex64(value)) return value.toLowerCase();
  return sha256Sync(value, { outputEncoding: 'hex' }).toLowerCase();
}

function slugToken(raw, maxLen) {
  const str = trimStr(raw);
  if (!str) return '';
  let out = '';
  for (let i = 0; i < str.length && out.length < maxLen; i++) {
    const ch = str.charAt(i);
    if (SLUG_CHARS.indexOf(ch) !== -1) {
      out = out + ch;
    } else if (out.length > 0 && out.charAt(out.length - 1) !== '_') {
      out = out + '_';
    }
  }
  return out;
}

function resolveConsentSnapshot(eventData, nowIso) {
  const cmpVendor = trimStr(data.cmpVendor) || 'sgtm_consent_mode';
  const jurisdiction = (trimStr(data.jurisdiction) || 'EU').toUpperCase();

  let measurementAllowed = true;
  let adStorageAllowed = true;
  let adUserDataAllowed = true;
  let adPersonalizationAllowed = false;
  let saleShareOptOut = false;
  let gpcDetected = false;
  let receiptId = 'sgtm_' + makeString(getTimestampMillis());

  const incomingConsent = eventData.consent;
  if (incomingConsent && typeof incomingConsent === 'object') {
    if (incomingConsent.measurement_allowed === false) measurementAllowed = false;
    if (incomingConsent.ad_storage_allowed === false) adStorageAllowed = false;
    if (incomingConsent.ad_user_data_allowed === false) adUserDataAllowed = false;
    if (incomingConsent.ad_personalization_allowed === true) adPersonalizationAllowed = true;
    if (incomingConsent.sale_share_opt_out === true) saleShareOptOut = true;
    if (incomingConsent.gpc_detected === true) gpcDetected = true;
    if (trimStr(incomingConsent.consent_receipt_id)) {
      receiptId = trimStr(incomingConsent.consent_receipt_id);
    }
  } else {
    const gcs = trimStr(eventData.gcs || eventData['x-ga-gcs']);
    if (gcs.length >= 4 && gcs.indexOf('G1') === 0) {
      adStorageAllowed = gcs.charAt(2) === '1';
      adUserDataAllowed = adStorageAllowed;
      measurementAllowed = gcs.charAt(3) === '1';
    }
  }

  return {
    consent_receipt_id: receiptId,
    measurement_allowed: measurementAllowed,
    ad_storage_allowed: adStorageAllowed,
    ad_user_data_allowed: adUserDataAllowed,
    ad_personalization_allowed: adPersonalizationAllowed,
    sale_share_opt_out: saleShareOptOut,
    gpc_detected: gpcDetected,
    cmp_vendor: cmpVendor,
    cmp_version: '2.0.0',
    jurisdiction: jurisdiction,
    receipt_timestamp: nowIso,
    revoked_at: null
  };
}

const endpointUrl = trimStr(data.endpointUrl) || DEFAULT_ENDPOINT;
const tenantKey = trimStr(data.tenantKey);
const hmacKeyId = trimStr(data.hmacKeyId);
const hmacSecret = trimStr(data.hmacSecret);

if (
  endpointUrl.indexOf('https://') !== 0 ||
  endpointUrl.indexOf(' ') !== -1 ||
  !tenantKey ||
  !hmacKeyId ||
  !hmacSecret
) {
  logToConsole('[Defined Chase sGTM] Missing required HTTPS endpointUrl, tenantKey, hmacKeyId, or hmacSecret.');
  data.gtmOnFailure();
  return;
}

const eventData = getAllEventData() || {};
const nowMs = getTimestampMillis();
const nowIso = epochMillisToIso(nowMs);

const consentSnapshot = resolveConsentSnapshot(eventData, nowIso);
if (data.requireAnalyticsConsent !== false && consentSnapshot.measurement_allowed !== true) {
  data.gtmOnSuccess();
  return;
}

const eventName = trimStr(data.eventName) || trimStr(eventData.event_name) || 'purchase';
const conversionType = trimStr(data.conversionType) || eventName;
const transactionId =
  trimStr(data.transactionId) ||
  trimStr(eventData.transaction_id) ||
  trimStr(eventData.order_id);

const rawNonceSeed =
  makeString(nowMs) + ':' +
  makeString(generateRandom(100000000, 999999999)) + ':' +
  makeString(generateRandom(100000000, 999999999)) + ':' +
  eventName;
const nonce = 'dc_' + sha256Sync(rawNonceSeed, { outputEncoding: 'hex' }).slice(0, 32);

const resolvedTransactionId = transactionId || ('tx_' + nonce.slice(3, 19));
const explicitEventId = trimStr(data.eventId) || trimStr(eventData.event_id);
const eventId = explicitEventId || (
  transactionId
    ? 'dc_' + slugToken(eventName.toLowerCase(), 40) + '_' + slugToken(transactionId, 64)
    : 'evt_' + nonce.slice(3, 27)
);

const rawValue = trimStr(data.value) || trimStr(eventData.value);
const numericValue = rawValue ? makeNumber(rawValue) : 0;
const safeValue = (numericValue === numericValue && numericValue >= 0) ? numericValue : 0;
const currency = (trimStr(data.currency) || trimStr(eventData.currency) || 'EUR').toUpperCase();
const conversionStatus = trimStr(data.conversionStatus) || 'confirmed';

const clickContext = {};
const incomingClickCtx = (eventData.click_context && typeof eventData.click_context === 'object')
  ? eventData.click_context
  : {};

for (let ci = 0; ci < ALLOWLISTED_CLICK_KEYS.length; ci++) {
  const key = ALLOWLISTED_CLICK_KEYS[ci];
  const fromData = trimStr(data[key]);
  const fromNested = trimStr(incomingClickCtx[key]);
  const fromRoot = trimStr(eventData[key]);
  const val = fromData || fromNested || fromRoot;
  if (val && val.indexOf('?') === -1 && val.indexOf('&') === -1 && val.indexOf('@') === -1) {
    clickContext[key] = (key === 'utm_source' || key === 'utm_medium') ? val.toLowerCase() : val;
  }
}

const incomingUserData = (eventData.user_data && typeof eventData.user_data === 'object')
  ? eventData.user_data
  : {};
const rawEmail = trimStr(data.email) || trimStr(incomingUserData.email_address) || trimStr(incomingUserData.email) || trimStr(eventData.email);
const rawPhone = trimStr(data.phone) || trimStr(incomingUserData.phone_number) || trimStr(incomingUserData.phone) || trimStr(eventData.phone);
const rawUserId = trimStr(data.userId) || trimStr(eventData.user_id);

const emailSha256 = rawEmail ? hashNormalizedValue(normalizeEmail(rawEmail)) : '';
const phoneSha256 = rawPhone ? hashNormalizedValue(normalizePhone(rawPhone)) : '';

let userIdHmac = null;
if (rawUserId) {
  userIdHmac = sha256Sync(tenantKey + ':user:' + rawUserId.toLowerCase(), { outputEncoding: 'hex' }).toLowerCase();
} else if (emailSha256) {
  userIdHmac = sha256Sync(tenantKey + ':email:' + emailSha256, { outputEncoding: 'hex' }).toLowerCase();
} else if (phoneSha256) {
  userIdHmac = sha256Sync(tenantKey + ':phone:' + phoneSha256, { outputEncoding: 'hex' }).toLowerCase();
}

const items = [];
if (eventData.items && eventData.items.length > 0) {
  for (let ii = 0; ii < eventData.items.length; ii++) {
    const src = eventData.items[ii];
    if (!src || typeof src !== 'object') continue;
    const itemId = trimStr(src.item_id || src.sku || src.id);
    if (!itemId) continue;
    const qty = makeNumber(src.quantity || 1);
    const price = makeNumber(src.unit_price !== undefined ? src.unit_price : (src.price || 0));
    const itemCurrency = (trimStr(src.currency) || currency).toUpperCase();
    items.push({
      item_id: itemId,
      sku: trimStr(src.sku) || null,
      item_name: trimStr(src.item_name) || null,
      item_category: trimStr(src.item_category) || null,
      quantity: (qty === qty && qty > 0) ? qty : 1,
      unit_price: (price === price && price >= 0) ? price : 0,
      currency: itemCurrency
    });
  }
}

const attributionToken =
  trimStr(data.attributionToken) ||
  trimStr(eventData.dc_attribution_token) ||
  trimStr(eventData.attribution_token) ||
  null;
const anonymousId =
  trimStr(data.anonymousId) ||
  trimStr(eventData.anonymous_id) ||
  trimStr(eventData.dc_aid) ||
  null;
const sessionId =
  trimStr(data.sessionId) ||
  trimStr(eventData.session_id) ||
  trimStr(eventData.dc_sid) ||
  null;

const payload = {
  tenant_id: tenantKey,
  event_id: eventId,
  event_name: eventName,
  conversion_type: conversionType,
  transaction_id: resolvedTransactionId,
  value: safeValue,
  currency: currency,
  status: conversionStatus,
  items: items,
  anonymous_id: anonymousId,
  session_id: sessionId,
  attribution_token: attributionToken,
  user_id_hmac: userIdHmac,
  click_context: clickContext,
  consent: consentSnapshot,
  occurred_at: nowIso
};

if (emailSha256) {
  payload.email_sha256 = emailSha256;
}
if (phoneSha256) {
  payload.phone_sha256 = phoneSha256;
}

const rawBody = JSON.stringify(payload);

const timestampSec = makeString(Math.floor(nowMs / 1000));
const canonicalPath = extractCanonicalPathname(endpointUrl);
const bodyDigestHex = sha256Sync(rawBody, { outputEncoding: 'hex' }).toLowerCase();
const canonicalSigningPayload =
  'v1\nPOST\n' +
  canonicalPath + '\n' +
  timestampSec + '\n' +
  nonce + '\n' +
  bodyDigestHex;
const signatureHeader = 'v1=' + hmacSha256Hex(hmacSecret, canonicalSigningPayload);

const headers = {
  'Content-Type': 'application/json',
  'X-DC-Key-Id': hmacKeyId,
  'X-DC-Timestamp': timestampSec,
  'X-DC-Nonce': nonce,
  'X-DC-Signature': signatureHeader
};

sendHttpRequest(
  endpointUrl,
  {
    method: 'POST',
    headers: headers,
    timeout: 5000
  },
  rawBody
).then(
  function(result) {
    const status = result && result.statusCode ? result.statusCode : 0;
    if (status >= 200 && status < 300) {
      data.gtmOnSuccess();
    } else {
      logToConsole('[Defined Chase sGTM] Ingestion failed with HTTP status:', status);
      data.gtmOnFailure();
    }
  },
  function() {
    logToConsole('[Defined Chase sGTM] Network failure posting to server-events endpoint.');
    data.gtmOnFailure();
  }
);


___SERVER_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "send_http",
        "versionId": "1"
      },
      "param": [
        {
          "key": "allowedUrls",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "read_event_data",
        "versionId": "1"
      },
      "param": [
        {
          "key": "eventDataAccess",
          "value": {
            "type": 1,
            "string": "any"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "logging",
        "versionId": "1"
      },
      "param": [
        {
          "key": "environments",
          "value": {
            "type": 1,
            "string": "debug"
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Sends signed ServerEvent with hashed SHA 256 PII click IDs and event id deduplication
  code: |-
    const testData = {
      endpointUrl: 'https://app.definedchase.com/portal/api/v2/attribution/server-events',
      tenantKey: 'acme-eu',
      hmacKeyId: 'dck_test_000',
      hmacSecret: 'test-secret-aaa',
      eventName: 'purchase',
      eventId: 'dc_purchase_ORD-9001',
      transactionId: 'ORD-9001',
      value: '249.99',
      currency: 'EUR',
      conversionStatus: 'confirmed',
      gclid: 'gclid_test_123',
      fbclid: 'fbclid_test_456',
      ttclid: 'ttclid_test_789',
      li_fat_id: 'li_test_101',
      msclkid: 'msclkid_test_202',
      email: '  Buyer@Example.com ',
      phone: '+370 600 12345',
      requireAnalyticsConsent: true
    };
    mock('getAllEventData', function() { return { event_name: 'purchase', gcs: 'G111' }; });
    mock('getTimestampMillis', function() { return 1765789200000; });
    mock('generateRandom', function() { return 123456789; });
    mock('sendHttpRequest', function(url, options, body) {
      assertThat(url).isEqualTo('https://app.definedchase.com/portal/api/v2/attribution/server-events');
      assertThat(options.method).isEqualTo('POST');
      assertThat(options.headers['X-DC-Key-Id']).isEqualTo('dck_test_000');
      assertThat(body.indexOf('Buyer@Example.com')).isEqualTo(-1);
      assertThat(body.indexOf('buyer@example.com')).isEqualTo(-1);
      assertThat(body.indexOf('+370 600 12345')).isEqualTo(-1);
      assertThat(body.indexOf('"event_id":"dc_purchase_ORD-9001"') !== -1).isTrue();
      assertThat(body.indexOf('"email_sha256":') !== -1).isTrue();
      return {
        then: function(resolve) {
          resolve({ statusCode: 200, body: '{"ok":true}' });
          return { then: function() {}, catch: function() {} };
        },
        catch: function() {}
      };
    });
    runCode(testData);
    assertApi('gtmOnSuccess').wasCalled();
- name: Calls gtmOnFailure on HTTP 4xx response
  code: |-
    const testData = {
      endpointUrl: 'https://app.definedchase.com/portal/api/v2/attribution/server-events',
      tenantKey: 'acme-eu',
      hmacKeyId: 'dck_test_000',
      hmacSecret: 'test-secret-aaa',
      eventName: 'purchase',
      transactionId: 'ORD-400',
      value: '50',
      currency: 'EUR',
      conversionStatus: 'confirmed'
    };
    mock('getAllEventData', function() { return { event_name: 'purchase', gcs: 'G111' }; });
    mock('getTimestampMillis', function() { return 1765789200000; });
    mock('generateRandom', function() { return 123456789; });
    mock('sendHttpRequest', function() {
      return {
        then: function(resolve) {
          resolve({ statusCode: 401, body: '{"ok":false}' });
          return { then: function() {}, catch: function() {} };
        },
        catch: function() {}
      };
    });
    runCode(testData);
    assertApi('gtmOnFailure').wasCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
- name: Skips HTTP dispatch cleanly when incoming analytics consent is explicitly
    denied
  code: |-
    const testData = {
      endpointUrl: 'https://app.definedchase.com/portal/api/v2/attribution/server-events',
      tenantKey: 'acme-eu',
      hmacKeyId: 'dck_test_000',
      hmacSecret: 'test-secret-aaa',
      eventName: 'purchase',
      transactionId: 'ORD-DENIED',
      requireAnalyticsConsent: true
    };
    mock('getAllEventData', function() { return { event_name: 'purchase', gcs: 'G100' }; });
    mock('getTimestampMillis', function() { return 1765789200000; });
    runCode(testData);
    assertApi('sendHttpRequest').wasNotCalled();
    assertApi('gtmOnSuccess').wasCalled();


___NOTES___

Defined Chase Server-Side Attribution — sGTM Community Template (v1.0.0).
Maintained by Defined Chase (https://app.definedchase.com).


