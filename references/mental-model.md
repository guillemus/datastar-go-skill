# Datastar mental model

- Datastar is backend-driven hypermedia.
- The server is the source of truth.
- The browser reacts through `data-*` attributes plus server patches.
- Prefer HTML patches for UI.
- Prefer signals for small reactive state, temporary UX state, and request context.
- Prefer simple flows over SPA-style orchestration.
- Prefer sending the next valid UI from the backend instead of computing everything on the client.
- Keep expressions short. If they get clever, the design is usually drifting.
- Realtime and multi-update flows fit `text/event-stream` well.
- Simplicity is part of the point. Do not fight the framework.
