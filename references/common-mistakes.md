# Common Datastar mistakes

- Treating Datastar like React/Vue with different syntax.
- Making signals the main app state store.
- Forgetting that element morphing depends on matching top-level IDs.
- Returning the wrong content type.
- Hand-writing malformed SSE events.
- Overusing `data-signals` when the backend should patch HTML.
- Cramming too much logic into `data-on`, `data-text`, or computed expressions.
- Forgetting that signals are visible and modifiable by the client.
- Putting sensitive or trusted business state in signals.
- Skipping backend validation because the UI “already enforces it”.
- Debugging from the frontend first when the backend response shape is wrong.
- Reaching for more JavaScript instead of simplifying the Datastar flow.
