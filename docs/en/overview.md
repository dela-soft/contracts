# Contracts - overview

**DELTA:Contracts** is a web app for keeping counterparties, contracts and related documents (addenda, acceptance acts, specifications, and so on). You can prepare document templates and generate them with the [DELTA:DOCS](https://github.com/dela-soft/docs) report editor.

The app is standalone and runs on the user's workstation (a server or a regular computer). It starts in Docker, independent of the OS (Windows, Linux, macOS). Data is stored in Postgres; templates and generated printouts are files on disk. Editing is done in dialog forms; data is reached through directories. UI languages: Russian and English.

The [demo](https://contracts.delasoft.org) is only for exploring features (`user` / `user`) and is not meant for real data.

## Purpose

- Several organizations in one app
- Counterparties: details and contacts
- Contracts and addenda
- Contract journals with automatic numbering
- Document templates in [DELTA:DOCS](https://github.com/dela-soft/docs)
- Print the counterparty list
- Filter and print the contract list
- User access control

## Work modes

Switch from the **Lists** menu or the toolbar.

- **Counterparties**. Counterparty list on the left; work area on the right: *Details*, *Contracts*, *Contacts*, *Documents*.
- **Contract register**. The workspace is the list of contracts. Tabs *Details*, *Contacts*, *Documents* show the counterparty of the selected contract.
- **Contract**. Contract list on the left (the counterparty directory above it sets the filter). Tabs on the right: *Addenda*, *Acts*, *Specifications*, *Invoices*, *Payments*, *Documents*, counterparty info, *Contacts*.

## Counterparties

- **Details** - registration data, management, addresses, bank, contacts.
- **Contacts** - representatives for the contract and communication.
- **Documents** - electronic copies: certificates, price lists, scanned contracts.

## Contracts

For each contract type and related document you can prepare a hard-copy template.

- **Contract details** - format, date and number, terms, bank, conditions and subject, party representatives
- **Addenda** - the same attributes; they change contract terms and details
- **Acceptance acts** - work or services performed, date, amount
- **Specifications** - list of work or services
- **Invoices** - payment and settlement
- **Payments** - actual payment
- **Documents** - scans of contracts, specifications, invoices and other files

Tabular and statistical forms, contract, act and invoice templates are printed through **[DELTA:DOCS](https://github.com/dela-soft/docs)**. Frequently used reports are under the **Print** menu (counterparty list, contract register); you can add your own forms.

## Names

| Where | Name |
|-------|------|
| Documentation, product | **Contracts** |
| For users | "DELTA:Contracts" |
| Demo | [contracts.delasoft.org](https://contracts.delasoft.org) |

## In the DELTA project

See [products and relationships](https://github.com/dela-soft/delta/blob/main/docs/en/products.md) in **DELTA**.

In short:

- **Contracts** - counterparties and contracts
- **[DELTA:DOCS](https://github.com/dela-soft/docs)** - print-form templates (`.dlt`, `.dtc`) and document generation
- Template field fill-in - **dela-script**

## Русский

[Русская версия](../ru/overview.md)
