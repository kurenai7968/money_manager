# Design

Personal account book for one person. Phone first. Utility register.

- Style: Minimal and clean. Off-white and near-black, one neutral sans, weight-led hierarchy. Hairlines, no shadows.
- Primary theme: Light. Settings can follow the system, or force light or dark. Dark is derived after light is right.
- Accent: Coral `#C2410C` for the transaction button, the selected tab, and the selected day. The month balance stays near-black. Transfer amounts stay near-black. Labels, the keypad, and app bars stay near-black on off-white.
- Category colors: Settings stores one pair. Expense and income change together. The default pair is red `#B91C1C` and green `#0E7A42`. The other pairs are coral `#C2410C` with teal `#0F766E`, pink `#BE185D` with blue `#1D4ED8`, and amber `#B45309` with slate `#3F4A57`. The month income and expense totals, the donut, category icons, and a transaction amount use the selected pair.
- Surfaces: one page color `#F7F7F6` for the screen and the keyboard. Hairline `#E6E6E4`, ink `#171717`, muted `#5C5C5C`. No separate keyboard panel.
- Motion: Calm. Press feedback only. Sheets use the platform transition.
- Sheets: the page background, a 12 top radius, and no shadow. An account sheet is at most half the screen tall and scrolls past that.
- Voice: Minimal and matter-of-fact. Traditional Chinese and English. Buttons name the outcome.
- Dials: variance 3, motion 3, density 5.
- Corners: 12.
- Visual lead: typography.

## Navigation

The bottom bar is 主頁, 分析, 帳戶, 設定, with the transaction button in the center. Every tab uses this bar. The center button opens the transaction page, and that page hides the bar. Tapping a tab changes the selection with no splash, ripple, or press overlay. App bar titles are centered. Every screen has an app bar.

## Home

Home is one page. The month stays in the centered title. Its step controls are compact so the leading account keeps room. A long account name ellipsizes after the first characters. A leading control selects one account or all accounts and opens a sheet. All is the default. One action switches summary and calendar. Its icon is the other mode: calendar opens the calendar, bars return to the summary.

Summary shows a small income and expense pair, then a lower donut. 結餘 sits in the donut and is income minus expense. Transfers stay out of 結餘. The pair has no side labels on the chart. The list under that is transactions. Stepping to another month keeps the same day of the month. When that month has no such day, the selection is its last day. The month title opens a dialog of twelve months for one year, and the year steps beside that grid. Choosing another month keeps the same day, or that month's last day when the day is missing.

## Transaction

Add and edit use the same page. The title is the date and opens the date picker. A segment switches 支出, 收入, and 轉帳. The segment is one hairline capsule. The selected label is coral, and the others are muted. Default type is expense. A new expense or income selects the first category of that kind. Switching kind clears a category from the other kind and selects the first category of the new kind.

Expense and income use the page body for categories. The body is a grid of four items per row, icon above the name. Cells share one 8px gap. The grid fills the page width, with 8px of inset on each side. Tapping a category has no splash or ripple. It scrolls when there are more rows. An unselected mark is a hairline circle with an ink icon. The selected mark fills with the expense or income color, and its label uses that color. Transfer uses the body for 從 and 到, and has no account button. Expense and income use the account button, which opens a bottom sheet.

The keypad stays fixed and uses the page background. It is four columns. The top row is + − × ÷. Under it, the digits are 1 2 3, 4 5 6, 7 8 9, and the bottom row is 0 . 00, each one cell. The right column under the operators is C, delete, then a vertical check that spans two rows. C clears the amount. Delete removes one digit. 00 appends two zeros. Evaluation is left to right. The saved amount is the result, and it must be greater than 0. The expression is not shown. The account button and the remark sit on one line. The account comes first. The button is a hairline outline with the account name and no icon. The remark follows it. Transfer leaves that line as the remark only. A hairline sits above the line. The amount is the next line, full width and right aligned, at the headline size. It scales down only when the number would overflow. The operator in progress is coral. While an operator is pending, the check key shows equals and evaluates before the check returns. The check commits only after the result is shown. A failed check shows a snackbar and does not ask for confirmation. The next edit dismisses it. 刪除 is the app bar action.

## Other screens

Accounts is a tab. An account opens its own page: balance, this month's movement, history, and 轉帳.

Analysis is a tab. It shows this month against the previous month, the last six months, then totals by category and by account.

Settings holds language, appearance, currency, the first weekday, the color pair, and categories. Single currency. Amounts are plain numbers. The currency symbol comes from settings. Category create and edit live under Settings. The transaction page only picks a category.

## Transaction row

A row shows the category icon, category name, note, amount, and account. The amount uses the category color. Transfer amounts stay near-black. A `#tag` in the note uses the income color. Home summary, the home calendar, and account history share that row and group it by day. The day header shows the date and that day's expense. Tapping the header collapses that day. The calendar lists the selected day.
