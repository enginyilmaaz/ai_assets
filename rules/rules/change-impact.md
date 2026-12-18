## Change impact — show the full DB + backend footprint before applying
- Before applying a change the user asked for that touches the database or a backend service, first lay out its complete footprint and wait for the user's go-ahead — never create or alter things ad hoc and only mention them afterwards.
- **Database:** every migration, table, column, enum value, index and constraint the change adds or alters, with column types and defaults.
- **Backend:** every surface it touches — endpoints, services, event/RPC routing keys and payloads, denormalized copies of the field, config/env keys, and cron or PDF/mail templates.
- Ground it in the actual code, not a guess; list exactly what changes per layer, concisely. The user reviews this footprint first and may reject or adjust it before anything is written.
- A review gate, not an after-the-fact report: when unsure whether a change is big enough, show the footprint anyway — it is cheap; an unreviewed schema or contract change is not.
