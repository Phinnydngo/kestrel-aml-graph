// Uniqueness Constraints
CREATE CONSTRAINT employee_id_unique IF NOT EXISTS
FOR (e:Employee) REQUIRE e.employee_id IS UNIQUE;

CREATE CONSTRAINT vendor_id_unique IF NOT EXISTS
FOR (v:Vendor) REQUIRE v.vendor_id IS UNIQUE;

CREATE CONSTRAINT bank_account_unique IF NOT EXISTS
FOR (b:BankAccount) REQUIRE b.account_number IS UNIQUE;

CREATE CONSTRAINT invoice_id_unique IF NOT EXISTS
FOR (i:Invoice) REQUIRE i.invoice_id IS UNIQUE;

CREATE CONSTRAINT payment_id_unique IF NOT EXISTS
FOR (p:Payment) REQUIRE p.payment_id IS UNIQUE;

CREATE CONSTRAINT ip_address_unique IF NOT EXISTS
FOR (ip:IPAddress) REQUIRE ip.address IS UNIQUE;

// Lookup Indexes for Investigation Filtering
CREATE INDEX invoice_timestamp_idx IF NOT EXISTS
FOR (i:Invoice) ON (i.created_at);

CREATE INDEX payment_timestamp_idx IF NOT EXISTS
FOR (p:Payment) ON (p.executed_at);

CREATE INDEX vendor_risk_idx IF NOT EXISTS
FOR (v:Vendor) ON (v.risk_tier);