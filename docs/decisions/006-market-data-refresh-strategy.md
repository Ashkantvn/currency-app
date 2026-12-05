# ADR 006: Market Data Refresh Strategy

## Status
Accepted

## Date
2026-12-05

## Context

Due to limitations in API request availability and the lack of real-time communication between servers, implementing an automatic market data refresh mechanism is currently not feasible. Therefore, the only viable approach is to allow users to manually trigger data updates.

## Decision

Market data will not be refreshed automatically. Instead, users will be responsible for manually triggering data updates when needed.

## Alternatives Considered

- Near real-time market data updates
- Real-time market data updates using WebSockets

## Reasons

- Limitations in API request availability and rate limits.
- Lack of real-time communication between servers.
- Avoiding additional infrastructure complexity and operational costs.

## Consequences

- Users must be notified when their market data becomes outdated and prompted to refresh it.
- Users may miss market movements or updates while data remains stale.
- No additional infrastructure costs or research and development effort will be required to implement real-time data delivery.