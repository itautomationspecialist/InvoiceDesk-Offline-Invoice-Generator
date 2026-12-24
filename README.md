# InvoiceDesk — Offline Invoice Manager
Version 1.0 • Windows 11 • CAD • December 2026

## 1. Start here
InvoiceDesk is an original, portable offline invoice workspace inspired by the *functional requirements* of the shared conversation, not a copy of InvoicePanda's interface. It runs in Microsoft Edge's desktop-style app window. It is **not a compiled native .exe**. No web server, subscription, cloud account, Python, Node.js, database installation, internet connection or admin privileges are required for ordinary use. Microsoft Edge (or recent Chromium with local folder access) must be available on the computer.

1. Extract `InvoiceDesk-Windows11.zip` to a writable location, for example `C:\Users\YourName\Documents\InvoiceDeskApp`. Do not run the app from inside the ZIP.
2. Double-click **Start-InvoiceDesk.cmd**. If the launcher is restricted, open **InvoiceDesk.html** with Microsoft Edge instead. The single HTML file is the complete running application; it can also be copied to another computer.
3. Press **Open data folder**. Create and choose a private folder such as `Documents\InvoiceDeskData` (avoid selecting the root of a disk or system directory). Grant read/write access when Edge asks. Use a folder with no existing application data for a new business.
4. Open **Settings & data → Edit profile**. Enter your business name, billing address, contact details, GST/HST registration number if applicable, default tax rate, number prefix, sequence and terms.
5. Add a customer, create an invoice, issue it, and generate its PDF. Check that the header says **Saved to [folder]**.
6. Reopen the **same data folder** after restarting. The current JSON file loads automatically when the folder is selected.

You can test with Wi-Fi disconnected. No application requests to a remote host are permitted by the application's Content Security Policy. The underlying browser may have its own background behavior unrelated to this app.

### If folder access is unavailable
Open the HTML file in an updated desktop Microsoft Edge or Chrome. Restricted corporate policies or some browsers may disable the folder picker. In that case, the app still runs in memory: use Settings → **Download JSON backup** to persist the file manually, and Import JSON when you return. Export CSV separately. Verify the backup really downloaded before closing. Unsaved changes produce a warning. Do not rely on browser storage: the app intentionally does not use it to store customer records.

## 2. Workflows and screens

| Screen | What you can do |
|---|---|
| Dashboard | Current-month net sales, gross receipts, outstanding balances, GST/HST charged, recent invoices. |
| Customers | Add, search and edit customer contact and billing details; create invoices directly from a customer. |
| Invoices | Search invoice number/customer, filter draft/unpaid/partial/overdue/paid/void, create draft, edit draft, issue invoice, view totals, record/remove payment, generate PDF. |
| Expenses & ITCs | Enter dated expenses, GST/HST paid or payable, and separately verified eligible ITCs. |
| Reports | Custom inclusive date range, sales basis selector, separate GST/HST metrics, accounting comparison, aging, payments and outstanding invoices, CSV export. |
| Settings & data | Business profile, numbering, tax default, folder, full JSON backup/import, CSV export. |

### Customer and invoice workflow
1. Create a customer with a company or person name; add billing address and email/phone if needed.
2. Create a new invoice. The sequence is proposed automatically; you may override the number if unique. Choose the customer, invoice and due dates. Each line has description, quantity, CAD unit price, and tax percentage.
3. Add as many line items as required. Totals update immediately. Tax is rounded per line to cents.
4. Save as **Draft** for future editing or **Issued** to lock the invoice. Drafts are excluded from reports. Issue via the draft editor when ready. The customer and business information are snapshotted onto each invoice; later profile edits do not change an issued invoice.
5. Open the issued invoice and click **Generate PDF**. If a folder is connected, the file is saved to its `pdf` subfolder. Otherwise the browser downloads it. Regenerating an invoice PDF with the same sanitized number replaces the previous PDF of that invoice. If you need an earlier copy, archive that PDF first.
6. Record each payment separately using its actual date, amount, method and reference. Partial payments reduce the balance; payments cannot exceed the balance. Paid, overdue and partial statuses are computed automatically.
7. Drafts may be deleted. An unpaid issued invoice can be voided with confirmation, and remains in the register. An issued invoice with payments cannot be voided until those payment records are removed, which changes historical reports. There is no formal credit-note/refund workflow or immutable audit log; for accounting corrections, consult your accountant. Avoid removing historical records after filing.

The direct PDF writer outputs editable-data-independent, printable US Letter PDFs with invoice number, issue/due dates, business and customer details, quantity, rate, GST/HST, net, total, paid, balance, notes and terms. Long invoices continue onto additional pages. It uses Helvetica/WinAnsi; characters outside Latin-1 are replaced with '?'. It does not embed logos or custom fonts. Review each PDF before sending it to a customer. No email is sent by the application.

## 3. Reports and calculation rules

Choose **Reports** and enter the inclusive start and end dates. Cash and accrual are operational sales views, not a complete general ledger.

- **Accrual sales:** sum of issued invoice net amounts with invoice dates in range; includes unpaid sales. GST/HST charged follows invoice dates.
- **Cash sales:** sales portion of payments dated in range; includes payments against invoices issued in prior periods. GST/HST allocated to receipts is displayed separately.
- **Gross receipts:** actual payments in the period including allocated GST/HST.
- **Tax allocation:** for each invoice, payments are allocated proportionately to the invoice's total tax and net amount. Cumulative allocation is rounded to cents and reconciles to total GST/HST when fully paid.
- **Outstanding as of end date:** issued invoice total minus payments on or before end date, limited to invoices issued by that date. Aging: current/not due, 1–30, 31–60, 61–90 and over 90 days based on due date.
- **GST/HST separate report:** charged by invoice date, allocated to receipts by payment date, eligible ITCs entered by expense date, and estimate of invoice-date GST/HST charged minus eligible ITCs. Selecting cash or accrual sales does not change that separate estimate.
- **Expenses:** net expenses entered, not a profit-and-loss calculation. No bank reconciliation, payroll, inventory, multi-currency or balance sheet.
- All reports exclude drafts and void invoices and reflect the **current** record state, not a historical event ledger. Entering, removing or voiding past records changes historical reports.

### Worked example
Invoice dated Jan 1: net $1,000, GST/HST $130 at 13%, total $1,130. Payment Feb 2: $565. Payment Mar 3: $565. Expense dated Jan 14: net $200, GST/HST $26, eligible ITC $26.

| Report | January | February | March |
|---|---:|---:|---:|
| Accrual net sales | 1,000.00 | 0.00 | 0.00 |
| Cash net sales | 0.00 | 500.00 | 500.00 |
| GST/HST charged | 130.00 | 0.00 | 0.00 |
| GST/HST allocated to payments | 0.00 | 65.00 | 65.00 |
| Gross receipts | 0.00 | 565.00 | 565.00 |
| Eligible ITCs entered | 26.00 | 0.00 | 0.00 |
| Estimated net GST/HST | 104.00 | 0.00 | 0.00 |

For ordinary GST/HST reporting, CRA generally requires tax charged on invoices in the appropriate reporting period even if payment has not been received. Earlier payment/due-date timing, special methods, tax adjustments, returns, place-of-supply rules, exemptions and ITC eligibility can change the result. The app uses the invoice-date proxy and **does not calculate or file an authoritative GST/HST return**. Confirm the default 13% rate is appropriate for each line; it is editable and not selected by province automatically. Review with an accountant before filing. Official CRA resources (reference only; not required by the app to run):
- https://www.canada.ca/en/revenue-agency/services/tax/businesses/topics/gst-hst-businesses/charge-collect-which-rate.html
- https://www.canada.ca/en/revenue-agency/services/forms-publications/publications/rc4022/general-information-gst-hst-registrants.html

## 4. Local data and backups
Data is held in a folder chosen by the user:
- `invoicedesk.json` — authoritative data, format version 1.
- `invoicedesk.previous.json` — previous successful JSON snapshot.
- `customers.csv`, `invoices.csv`, `invoice-items.csv`, `payments.csv`, `expenses.csv` — regenerated CSV mirrors (UTF-8 with BOM, CAD, comma-separated, quoted values).
- `pdf\` — generated invoice PDFs.

The app creates and writes these files using the browser's File System Access API. JSON is saved using browser writable file streams, followed by CSV exports. Files have normal Windows permissions and are NOT encrypted by InvoiceDesk. Use only one app window per data folder: concurrent edits are not supported and may overwrite each other. Never use multiple computers or cloud sync to edit one folder simultaneously. Don't modify the CSV mirrors as a way of updating records. Use the application.

**Back up regularly:** close the app after confirming saves; copy the entire data folder to another private disk, preferably encrypted. Download a dated JSON backup from Settings. Keep several dated backups, not just the previous snapshot. If Windows or Excel locks a CSV, close it and Save now again; the JSON may have saved already. Check the status.

**Restore:** keep a copy of the current JSON before replacing. Choose a safe working data folder; in Settings use Import JSON, select a verified full backup, and confirm replacement. Review the loaded data, save, and check files. If the main file is invalid or corrupt, copy the previous JSON to a separate backup location before importing it. The application rejects invalid data rather than silently creating an empty database in its place. No data is uploaded. CSV imports are not supported.

## 5. Technical architecture & maintenance
- `InvoiceDesk.html`: generated single-file portable application with embedded CSS and JavaScript and a hash-based restrictive Content Security Policy; no external dependencies.
- `Start-InvoiceDesk.cmd`: Windows launcher, locates installed Microsoft Edge and opens the app in app-window mode; browser fallback.
- `index.html`, `style.css`, `app.js`: editable UI source.
- `core.js`: domain logic, data validation, integer-cent amounts, reports, CSV, basic PDF 1.4 writer.
- `build.py`: developer-only bundler that injects source and recalculates CSP hashes. Use `python build.py` after source changes; not needed by the end user.
- `tests/core.test.js`: dependency-free Node.js calculation tests.
- `tests/ui.test.js`: developer Playwright end-to-end test with synthetic local folder handles; requires Playwright plus a Chromium browser.

### JSON schema v1
Top-level object: `version: 1`, `settings`, `customers[]`, `invoices[]`, `expenses[]`.
- Settings: name, address, email, phone, hstNumber, rate (percentage), prefix, next (sequence), terms.
- Customer: id, name, contact, email, phone, address.
- Invoice: id, number (unique), customerId, customer snapshot, business snapshot, date and due (ISO date strings), notes, state (draft/issued/void), lines[], payments[].
- Line: desc, qty (decimal), price (CAD dollars with two decimal places), rate (percent).
- Payment: id, date, amount (integer cents), method, ref.
- Expense: id, date, desc, supplier, net/tax/itc (integer cents); eligible ITC ≤ tax.
All app operations validate the model before saving. Application-generated CSV protects formula-like text by prefixing a single quote, and quotes fields. Keep JSON as your source of truth.

### Test and verification checklist
Automated core tests passed in the build environment: cents, partial payment allocation, date validation, aging, cash/accrual, GST/HST/ITCs, CSV and generated PDF checks. Generated sample PDF was parsed and its text checked. JS syntax checked. Browser integration test harness is included but the build environment's Chromium executable was missing, so the full workflow and real Windows folder picker have **not yet been verified**. Test these on your PC before using actual business records.

1. Disconnect internet and launch the extracted app.
2. Open a temporary folder; confirm JSON and all CSVs are created.
3. Enter fictional profile/customer, issue sample $1,000 + 13% invoice, record two dated $565 partial payments, verify the worked example above.
4. Generate and open PDF; verify line totals, address, HST, balance, page breaks.
5. Enter $200 expense and $26 ITC; verify separate report.
6. Export report CSV and open it in Excel.
7. Close/reopen; select same folder; verify invoices/customers/payments remain.
8. Export JSON backup and restore into a separate test folder. Check all totals and files before transferring live records.
9. Test editing a draft, duplicate-number rejection, overpayment validation, void and date ranges.
10. Confirm no accidental extra browser windows are editing the same data folder.

### Troubleshooting
- Launcher blocked: open InvoiceDesk.html directly in Edge.
- Folder picker missing: open in a current supported browser; check organizational policy, use manual JSON export/import fallback.
- Access denied: select a private Documents subfolder instead of a protected directory; approve the folder permission in Edge.
- Save failed: close any open Excel copies, check disk space/access, use Download JSON backup before exiting.
- PDF not opening: check the pdf folder; try generated download fallback.
- Incorrect totals: check line-level tax rates, dates, partial payment records, reporting basis and expense ITC values. Check the separate tax report independently.
- App data not visible on restart: select the exact same data directory where the JSON file was saved (not the extracted application folder unless intentionally used as data storage).
