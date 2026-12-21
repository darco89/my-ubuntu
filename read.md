| Property | Value | Reason |
|---|---|---|
| `name` | `llama.cpp Nanbeige` | Friendly provider label. Arbitrary. |
| `vendor` | `customendpoint` | VS Code's custom provider identifier. |
| `apiType` | `chat-completions` | Matches llama.cpp's OpenAI-compatible Chat Completions API. |
| `id` | `/home/kaputzz/AI/models/Nanbeige4.3-3B-i1/Nanbeige4.3-3B.i1-Q4_K_M.gguf` | Taken directly from your `/v1/models` response. |
| `name` | `Nanbeige 4.3 3B Q4` | Display name. Arbitrary. |
| `url` | `http://127.0.0.1:8080/v1/chat/completions` | API endpoint. This was my assumption, not verified against VS Code's provider implementation. |
| `toolCalling` | `true` | Requests tool support. Not proof the model supports it reliably. |
| `vision` | `false` | Nanbeige 4.3 3B is text-only. |
| `maxInputTokens` | `28672` | Leaves 4096 tokens for output within a 32768-token context. |
| `maxOutputTokens` | `4096` | Initial output budget. |