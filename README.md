# 7Silikon Multi-Language SDK Monorepo (`7silikon_sdks`)

Single source-of-truth monorepo that auto-generates **strongly typed, idiomatic SDKs for 8 languages** directly from [`https://api.7silikon.com/openapi.json`](https://api.7silikon.com/openapi.json) using pinned Dockerized **OpenAPI Generator (`v7.12.0`)**.

> **Note:** Real-time browser/app **WebRTC Audio Widget** (`<script>` & ESM) lives lightweight in `7silikon_dashboard/src/sdk/silikon-agent.ts` and is served from `https://api.7silikon.com/sdk/7silikon-agent.js`. This monorepo generates the **REST & token-minting SDK layer**.

## Generated Packages

| Language | Folder | Package Name | Registry (Phase 2) |
| :--- | :--- | :--- | :--- |
| TypeScript / JS | `packages/typescript` | `@7silikon/sdk` | npm |
| Python | `packages/python` | `sevensilikon` | PyPI |
| Dart / Flutter | `packages/dart` | `sevensilikon_sdk` | pub.dev |
| Java | `packages/java` | `com.sevensilikon:sevensilikon-sdk` | Maven Central |
| Kotlin | `packages/kotlin` | `com.sevensilikon:sevensilikon-kotlin` | Maven Central |
| Go | `packages/go` | `github.com/7silikon/7silikon-go` | Go Modules |
| Swift | `packages/swift` | `SevenSilikonSDK` | SwiftPM |
| PHP | `packages/php` | `sevensilikon/sdk` | Packagist |

## Commands

Requires **Node.js 20+** and **Docker** (no local Java/Go/Dart/PHP toolchain needed!).

```bash
# 1. Fetch & validate live OpenAPI spec from https://api.7silikon.com/openapi.json
npm run sync

# 2. Regenerate ALL 8 SDKs
npm run generate

# Or regenerate a single language
npm run generate:typescript
npm run generate:python

# 3. Audit manifests, clean operationIds, TypeScript build & Python syntax
npm run verify

# Do all 3 steps in one shot
npm run rebuild
```

## Quick Examples

### TypeScript (`@7silikon/sdk`)
```ts
import { Configuration, VoiceCallsApi } from '@7silikon/sdk';

const calls = new VoiceCallsApi(
  new Configuration({
    basePath: 'https://api.7silikon.com',
    accessToken: process.env.SILIKON_API_KEY, // 7s_live_...
  }),
);

const res = await calls.createOutboundCall({
  to: '+919876543210',
  agentId: 'agent_loan_recovery_out',
  customerName: 'Rahul Sharma',
  preferredLanguage: 'hi-IN',
});
```

### Python (`sevensilikon`)
```python
import os
import sevensilikon

config = sevensilikon.Configuration(
    host="https://api.7silikon.com",
    access_token=os.environ["SILIKON_API_KEY"],
)

with sevensilikon.ApiClient(config) as client:
    calls = sevensilikon.VoiceCallsApi(client)
    res = calls.create_outbound_call(
        sevensilikon.OutboundCallRequest(
            to="+919876543210",
            agent_id="agent_loan_recovery_out",
            customer_name="Rahul Sharma",
            preferred_language="hi-IN",
        )
    )
    print(res.call_id, res.status)
```

## Documentation & Explorer
- **API Docs:** https://docs.7silikon.com/apis/
- **Interactive Swagger UI:** https://api.7silikon.com/
- **Get API Keys:** https://aicall.7silikon.com/workflow?setup=developer&devTab=keys
