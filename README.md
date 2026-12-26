# 7Silikon Multi-Language SDK Monorepo (`7silikon_sdks`)

Single source-of-truth monorepo that auto-generates **strongly typed, idiomatic SDKs for 8 languages** directly from [`https://api.7silikon.com/openapi.json`](https://api.7silikon.com/openapi.json) using pinned Dockerized **OpenAPI Generator (`v7.12.0`)**.

> **Note:** Real-time browser/app **WebRTC Audio Widget** (`<script>` & ESM) lives lightweight in `7silikon_dashboard/src/sdk/silikon-agent.ts` and is served from `https://api.7silikon.com/sdk/7silikon-agent.js`. This monorepo generates the **REST & token-minting SDK layer**.

## Generated Packages

| Language | Folder | Package Name | Registry (Phase 2) |
| :--- | :--- | :--- | :--- |
| TypeScript / JS | `packages/typescript` | `@7silikon/sdk` | **LIVE** — [npm](https://www.npmjs.com/package/@7silikon/sdk) (`npm i @7silikon/sdk`) |
| Python | `packages/python` | `sevensilikon` | **LIVE** — [PyPI](https://pypi.org/project/sevensilikon/) (`pip install sevensilikon`) |
| Dart / Flutter | `packages/dart` | `sevensilikon_sdk` | **LIVE** — [pub.dev](https://pub.dev/packages/sevensilikon_sdk) (`dart pub add sevensilikon_sdk`) |
| Java | `packages/java` | `com.sevensilikon:sevensilikon-sdk` | JitPack (`v1.0.0`) / Maven Central *(Phase 2)* |
| Kotlin | `packages/kotlin` | `com.sevensilikon:sevensilikon-kotlin` | JitPack (`v1.0.0`) / Maven Central *(Phase 2)* |
| Go | `packages/go` | `github.com/semanticsumit/7silikon-sdks/packages/go` | **LIVE** — `proxy.golang.org` (`packages/go/v1.0.0`) |
| Swift | `packages/swift` | `SevenSilikonSDK` | **LIVE** — SwiftPM (`v1.0.0`) |
| PHP | `packages/php` | `sevensilikon/sdk` | **LIVE** — [Packagist](https://packagist.org/packages/sevensilikon/sdk) (`composer require sevensilikon/sdk`) |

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

### Go (`github.com/semanticsumit/7silikon-sdks/packages/go`)
```bash
go get github.com/semanticsumit/7silikon-sdks/packages/go@v1.0.0
```

### Swift / iOS (SwiftPM)
Add repository URL `https://github.com/semanticsumit/7silikon-sdks` (`v1.0.0`) — or point directly to `packages/swift`.

### Java & Kotlin (Free via JitPack / GitHub)
```gradle
repositories { maven { url 'https://jitpack.io' } }
// Tag v1.0.0
```

## Documentation & Explorer
- **API Docs:** https://docs.7silikon.com/apis/
- **Interactive Swagger UI:** https://api.7silikon.com/
- **Get API Keys:** https://aicall.7silikon.com/workflow?setup=developer&devTab=keys
