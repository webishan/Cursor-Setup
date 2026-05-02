---
alwaysApply: false
---

# Fintech Complex Logic Skill

## Auto-trigger when task involves:
- Payment processing, transactions, transfers
- KYC/AML compliance, identity verification
- Interest calculations, loan logic, amortization
- Fraud detection, risk scoring
- Wallet, balance, ledger management
- Tax calculations, reporting
- Cryptocurrency, trading logic
- Banking API integration (Plaid, Stripe, Razorpay)

## Core Fintech Rules

### Money Handling - CRITICAL
- NEVER use float/double for money -> always use integers (cents/paisa) or Decimal
- Example: $10.50 = 1050 cents, not 10.50
- Use libraries: decimal.js, big.js, or Dinero.js
- Always specify currency explicitly

### Transaction Safety
- All transactions must be ATOMIC (all-or-nothing)
- Always implement idempotency keys to prevent duplicate charges
- Use database transactions for any balance updates
- Implement retry logic with exponential backoff
- Log every transaction with timestamp, amount, currency, status

### Security Requirements
- Encrypt sensitive data: AES-256 at rest, TLS 1.3 in transit
- Never log card numbers, CVV, bank account numbers
- Implement rate limiting on all payment endpoints
- Use HTTPS only, enforce certificate pinning
- Store only last 4 digits of card numbers

### Compliance Patterns
- KYC: Verify identity before allowing transactions above threshold
- AML: Flag transactions over $10,000 for reporting
- PCI DSS: Never store raw card data, use tokenization
- GDPR: Allow data deletion, export user financial data on request

### Common Calculations
- Compound interest: P * (1 + r/n)^(nt)
- EMI: P * r * (1+r)^n / ((1+r)^n - 1)
- Tax: Always calculate server-side, never trust client
- Currency conversion: Use real-time rates, cache max 60 seconds

## Recommended Libraries
- dinero.js -> monetary values
- date-fns -> date calculations for interest
- zod -> validate financial inputs strictly
- stripe or razorpay -> payment processing
- plaid -> bank account linking

## Architecture Patterns
- Use event sourcing for transaction ledgers
- Implement double-entry bookkeeping
- Always have audit trail for every money movement
- Use queues for async payment processing (never block UI)
- Implement circuit breakers for external payment APIs
