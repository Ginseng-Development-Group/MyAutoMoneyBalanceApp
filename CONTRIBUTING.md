# Contributing

Thanks for helping improve My Auto Money Balance App.

This project handles sensitive financial habits, so contributions should protect user privacy, keep the app local-first by default and make behavior easy to audit.

## Priorities

- Keep core features working offline.
- Avoid adding network calls unless they are optional, documented and disabled by default.
- Do not add analytics that collect amounts, merchants, bank names, card identifiers or transaction text.
- Prefer simple local formats that users can export.
- Keep Android and iOS behavior aligned when the operating systems allow it.
- When platform behavior differs, document the reason clearly.

## Development flow

1. Open or pick an issue.
2. Keep the change focused.
3. Add tests for business rules such as cutoff dates, due dates, reminders, duplicates and parser behavior.
4. Run:

```bash
flutter pub get
flutter analyze
flutter test
```

5. Update `README.md` or `docs/product_plan.yaml` when product behavior changes.

## Financial safety

The app can help users organize information, but it should not pretend to be a bank, credit bureau, financial advisor or payment processor.

Avoid language that guarantees outcomes like credit score increases, interest avoidance or debt payoff unless the calculation is explicit and verifiable.

## Attribution

Keep the MIT license notice and author references:

- Pedro Antonio Ibarra Facio
- Jose Antonio Benavides Ortega
- Diego Alejandro Puga
