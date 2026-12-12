# ExpenseMate

ExpenseMate is a personal expense tracker prototype that I built with Flutter (Dart) for my ICT205 Mobile Application Development assessment. It is a front-end UI/UX prototype only, so it has no backend, database or login.

**Student:** Sachina Pathak

**Student ID:**  CIHE231641

**Unit:**  ICT205 Mobile Application Development

**Assessment:**  Assessment 2: UI/UX Cross-Platform Prototype (Flutter)

**Domain I chose:**  Banking and Finance (expense tracking interface)

## What the app does

I designed ExpenseMate for people such as students who want a simple way to record what they spend and stay inside a monthly budget. The app has five screens:

1. **Dashboard:** shows how much I have spent this month, the budget progress bar and my three most recent expenses.
2. **Transactions:** a list of all expenses with a search box, category filters and a delete option that asks for confirmation.
3. **Budget:** a slider to set the monthly budget and a progress bar for each category.
4. **Add Expense:** a form for the title, amount, category, date and payment method, with validation.
5. **Privacy and About:** a switch to hide amounts on screen and a short explanation of how data is handled.

## Design choices

- I used Material 3 with a light theme and a dark theme. The dark theme follows the phone's setting.
- On phones the app uses a bottom navigation bar. On wide screens it switches to a navigation rail and the Dashboard moves to two columns. I used `MediaQuery`, `LayoutBuilder`, `Flexible` and `Expanded` for this.
- For accessibility I added semantic labels, kept buttons and touch targets at least 48dp, and used text (for example "Over budget by...") so warnings do not rely on colour alone.
- I used adaptive widgets (the delete dialog and the privacy switch) so they follow Android and iOS conventions.
- The Add Expense form checks every field and shows clear error messages, for example "Enter an amount like 12.50."

## Privacy and ethics

All the expenses in the app are fictional demo data. The app does not ask for a name, location, contacts or bank details. Nothing is saved or sent anywhere, and the "Hide amounts" switch lets a user hide money values when other people are nearby.

## How to run it

1. Install Flutter and start an Android emulator, or connect an Android phone.
2. Open this folder in a terminal and run:

       flutter pub get
       flutter run

I tested the app on a Pixel 8 Android emulator. 

## Project structure

    lib/
      main.dart          app entry point, theme and navigation
      models.dart        Expense class and the in-memory store with dummy data
      widgets.dart       shared widgets used on several screens
      screens/           dashboard, transactions, budget, add_expense and about

## Ready for a future backend

All data is read and written through `ExpenseStore` in `models.dart`. In a full version I would replace it with a repository that saves expenses in a local database and sends them to a REST API over HTTPS, with the user logged in securely.

