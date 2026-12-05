# ADR 005: Authentication Strategy

## Status
Accepted

## Date
2026-12-05

## Context

The application requires an authentication system that allows users to create accounts, log in, and access their personal watchlists across multiple devices.

Since the application does not handle highly sensitive user information, implementing a custom authentication system would introduce unnecessary development complexity.

## Decision

Django's built-in authentication system was selected to handle user registration, login, logout, and user management.

This approach provides the authentication functionality required by the application without introducing the additional complexity of a custom authentication implementation or a separate token-based authentication system.

## Alternatives Considered

- No authentication (using browser Local Storage for watchlists).
- JWT-based authentication.
- Django built-in authentication system.

## Reasons

- Provides ready-to-use authentication functionality.
- Integrates directly with Django's user management system.
- Reduces development time and implementation complexity.
- Supports secure password hashing and session management.
- Avoids unnecessary handling of sensitive user information.

## Consequences
- Users can create accounts and access their watchlists across multiple devices.
- Authentication can be implemented without building a custom security system.
- Passwords are stored securely using Django's password hashing mechanisms.
- The authentication system can be extended with additional user-related features in the future.
- User accounts require database storage and management.
- Users must register and log in to access personalized watchlists.
- User passwords must never be stored in plain text.
- Access to watchlists must be restricted to their respective owners.
