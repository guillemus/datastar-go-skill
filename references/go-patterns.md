# Go patterns

## One-shot HTML patch

```go
func showForm(w http.ResponseWriter, r *http.Request) {
	w.Header().Set("Content-Type", "text/html; charset=utf-8")
	fmt.Fprint(w, `<div id="user-form">...</div>`)
}
```

Use when a single response can replace or morph existing HTML.

## SSE updates

```go
func streamUpdates(w http.ResponseWriter, r *http.Request) {
	sse := datastar.NewSSE(w, r)
	sse.PatchElements(`<div id="status">Saving...</div>`)
	sse.PatchSignals([]byte(`{"saving": true}`))
	// do work
	sse.PatchElements(`<div id="status">Saved</div>`)
	sse.PatchSignals([]byte(`{"saving": false}`))
}
```

Use when you need multiple updates, realtime events, or mixed element/signal patches.

## Read signals safely

```go
type Signals struct {
	Form struct {
		Name string `json:"name"`
	} `json:"form"`
}

func submit(w http.ResponseWriter, r *http.Request) {
	signals := &Signals{}
	if err := datastar.ReadSignals(r, signals); err != nil {
		http.Error(w, err.Error(), http.StatusBadRequest)
		return
	}

	if strings.TrimSpace(signals.Form.Name) == "" {
		http.Error(w, "name is required", http.StatusBadRequest)
		return
	}
}
```

Treat signals as request input. Validate them like any other client data.

## Attribute defaults

- `data-bind` for two-way input binding
- `data-text` for text rendering
- `data-show` for conditional visibility
- `data-class` and `data-attr` for small derived presentation state
- `data-on` for short event expressions
- `data-indicator` for loading state

If an expression becomes long, stop and simplify.
