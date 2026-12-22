
CREATE TABLE branch_supplier(
    branch_id INT,
    supplier_name VARCHAR(40),
    supply_type VARCHAR(40),

    PRIMARY KEY (branch_id, supplier_name),

    FOREIGN KEY (branch_id)
    REFERENCES branch(branch_id)
    ON DELETE CASCADE
);


DROP TABLE branch_supplier;

UPDATE branch_supplier SET supplier_name = 'Stamford Labels' WHERE branch_id = 3 AND supplier_name = 'Stamford Lables';