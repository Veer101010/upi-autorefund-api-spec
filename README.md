# UPI Auto-Refund and Dispute APIs (integration specification)

> **Practice case study on sample data. Not based on any employer's or bank's real data or systems.**

A self-built business analysis case study by Abhishek Veer, January to June 2026. Version 1.0, 16 June 2026.

A UPI payment fails or times out but the customer's account is debited. RBI says the money must come back by T+1 for a person-to-person transfer, or the bank pays Rs 100 a day. This project specifies five of the bank's own internal REST APIs that automate the status check, the refund, dispute handling and customer SMS, so failed debits are reversed within the TAT.

These are the **bank's internal APIs** in its middleware, in front of its UPI switch, Finacle, the dispute and CRM system and the SMS gateway. They are **not NPCI APIs** and not an NPCI-certified specification. NPCI response codes used here are illustrative.

## What is in the folder

| Folder | File | What it is |
|---|---|---|
| 01_Spec | UPI_AutoRefund_API_Spec_Abhishek_Veer.pdf | The specification: scope, rules, the five APIs, mapping, NFRs, tests, risks |
| 02_OpenAPI | upi-autorefund-openapi.yaml | OpenAPI 3.0.3 file for API-01 to API-05, with 60 example responses covering every status code |
| 03_Postman | UPI_AutoRefund.postman_collection.json | Collection: the 5 APIs with saved examples, plus TC-01 to TC-16 with test scripts |
| 04_Diagrams | context, seq_happy, seq_timeout_refund, seq_dispute (.png and .drawio) | Context diagram and three sequence diagrams; open .drawio in diagrams.net |
| 05_Excel | Field_Mapping.xlsx | 20 mapping rows (MAP-01 to MAP-20), NPCI code mapping, every API field |
| 05_Excel | API_Test_Cases.xlsx | 16 test cases (TC-01 to TC-16) and 14 business error codes |
| 05_Excel | RTM.xlsx | Traceability (BR and NFR to US, API, TC), user stories, rules, assumptions, risks, questions, regulatory references |
| 05_Excel | Sample_Data_and_Business_Case.xlsx | 25 fake failed debits with TAT and compensation formulas; one-page business case |
| 06_Optional | refund_log_table.sql, user_stories_jira_import.csv | Refund log table design; user stories ready for JIRA CSV import |
| 07_Deck | UPI_AutoRefund_Deck_Abhishek_Veer.pdf / .pptx | Summary deck on a slide master: title slide, 7 content slides, next-steps slide |
| docs | index.html | Swagger UI page for GitHub Pages or Netlify |

## How to see it run

**Swagger UI page.** Open `docs/index.html` through any static host (GitHub Pages: Settings > Pages > deploy from the `docs` folder; or drag the folder into Netlify). It loads `docs/upi-autorefund-openapi.yaml`.

**Postman mock server.**
1. Postman > Import > `03_Postman/UPI_AutoRefund.postman_collection.json`.
2. Right-click the collection > Mock collection. Copy the mock URL.
3. Set the collection variable `baseUrl` to that URL.
4. Run the folder "Test cases (TC-01 to TC-16, run against the mock)" in the Collection Runner. All 16 requests and 29 checks should pass. Each request picks its saved response with the `x-mock-response-name` header.

**Live mock (already set up):** try API-01 in your browser: 

https://69296bfd-8840-4b84-9aa9-c2e8e0ed0b9c.mock.pstmn.io/upi/transactions/601512345601/status?case=failed . 

Last run in the Postman Collection Runner: 16 requests, 29 checks passed, 0 failed.

<img width="1917" height="1022" alt="image" src="https://github.com/user-attachments/assets/7c4a19cf-e160-425d-89b3-3ceedba143d0" />


Postman's free plan limits mock server calls per month; check the current limit on Postman's pricing page before a demo.

**Local mock (optional, no account).** `npx @stoplight/prism-cli mock 02_OpenAPI/upi-autorefund-openapi.yaml`, then call `http://127.0.0.1:4010/upi/transactions/601512345601/status` with the headers `Authorization: Bearer sample-token` and `X-Request-Id: 7c1e4d2a-4b6f-4f0e-9a51-1d0b8e7a2c11` (without them the mock returns 401, as the real API would). Add `Prefer: code=429, example=tooEarly` to see an error example.

**Check the OpenAPI file.** Paste it into editor.swagger.io, or run `npx @apidevtools/swagger-cli validate 02_OpenAPI/upi-autorefund-openapi.yaml`.

## Key numbers (sample data)

- 25 failed debits in the sample (21 P2P, 4 P2M). 4 P2P refunds missed T+1 and 2 P2M refunds missed T+5 under today's manual process: 10 days late, Rs 1,000 compensation.
- Business case (assumed inputs, A12): about 420 staff hours and Rs 4.09 lakh a month.

## IDs used everywhere

BR-01 to BR-10 business rules, NFR-01 to NFR-08, US-01 to US-07, API-01 to API-05, MAP-01 to MAP-20, TC-01 to TC-16, BUS-001 to BUS-014 business error codes, R1 to R6 risks, Q1 to Q5 open questions, A1 to A13 assumptions, REG-1 to REG-8 regulatory references.

---
Practice case study on sample data. Not based on any employer's or bank's real data or systems.
