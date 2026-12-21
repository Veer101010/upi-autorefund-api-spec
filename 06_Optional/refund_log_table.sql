-- Practice case study on sample data. Not based on any employer's or bank's real data or systems.
-- UPI Auto-Refund and Dispute APIs: refund log table (optional design). Version 1.0, 16 June 2026. Author: Abhishek Veer.
-- One row per refund. Supports BR-01 to BR-05, BR-10, US-06 and NFR-06. Generic SQL; adjust types to the bank's database.

CREATE TABLE refund_log (
    refund_id            VARCHAR(12)    NOT NULL PRIMARY KEY,           -- RF + 10 digits
    rrn                  CHAR(12)       NOT NULL,                       -- MAP-01
    upi_txn_id           VARCHAR(35)    NOT NULL,                       -- MAP-02
    txn_type             VARCHAR(3)     NOT NULL CHECK (txn_type IN ('P2P', 'P2M')),
    original_amount      DECIMAL(17,2)  NOT NULL CHECK (original_amount > 0),
    amount               DECIMAL(17,2)  NOT NULL CHECK (amount > 0),     -- MAP-09
    currency             CHAR(3)        NOT NULL DEFAULT 'INR',
    reason_code          VARCHAR(4)     NOT NULL,                       -- RF01, RF02, RF03
    status               VARCHAR(10)    NOT NULL CHECK (status IN ('INITIATED', 'CREDITED', 'QUEUED', 'FAILED')),
    finacle_tran_id      VARCHAR(9),                                    -- MAP-12
    dispute_id           VARCHAR(12),
    txn_date             DATE           NOT NULL,                       -- T
    tat_due_date         DATE           NOT NULL,                       -- T+1 (P2P) or T+5 (P2M)
    created_at           TIMESTAMP      NOT NULL,
    credited_at          TIMESTAMP,
    compensation_days    INTEGER        NOT NULL DEFAULT 0 CHECK (compensation_days >= 0),
    compensation_amount  DECIMAL(17,2)  NOT NULL DEFAULT 0,             -- compensation_days x 100 (BR-03)
    idempotency_key      CHAR(36)       NOT NULL,                       -- MAP-20
    initiated_by         VARCHAR(6)     NOT NULL,                       -- SYSTEM or AGENT
    agent_id             VARCHAR(10),
    CONSTRAINT uq_refund_idem UNIQUE (idempotency_key),                 -- BR-04
    CONSTRAINT uq_refund_rrn  UNIQUE (rrn),                             -- one refund per RRN (BR-04)
    CONSTRAINT ck_refund_cap  CHECK (amount <= original_amount),        -- BR-05
    CONSTRAINT ck_comp        CHECK (compensation_amount = compensation_days * 100)
);

CREATE INDEX ix_refund_status_due ON refund_log (status, tat_due_date); -- NFR-08 alerts

-- TAT breach report for compliance (US-06)
-- SELECT rrn, refund_id, txn_type, tat_due_date, credited_at, compensation_days, compensation_amount
-- FROM refund_log WHERE compensation_days > 0 ORDER BY tat_due_date;
