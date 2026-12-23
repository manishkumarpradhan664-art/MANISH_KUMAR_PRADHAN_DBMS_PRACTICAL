# Unit 4 - Normalization and Transactions

## Practical 4: Online Shopping System

### Starting relation and assumptions

The given unnormalized relation is:

`SHOPPING_ORDER(Order_ID, Customer_ID, Customer_Name, Customer_Address, Product_ID, Product_Name, Quantity, Price)`

Assumptions for this design:

- One order belongs to one customer.
- An order may contain multiple products; therefore one row represents one product line in an order.
- A product has one current name and listed price in the sample model. `Unit_Price` in `Order_Item` stores the price charged on that order line, so later product price changes do not rewrite historical orders.

### Functional dependencies

- `Order_ID → Customer_ID` (one customer places a particular order).
- `Customer_ID → Customer_Name, Customer_Address` (customer details depend on the customer identifier).
- `Product_ID → Product_Name, Price` (product details depend on the product identifier).
- `(Order_ID, Product_ID) → Quantity` (the ordered quantity is specific to an order/product line).
- Hence `(Order_ID, Product_ID)` is the candidate key of the original line-item relation under these assumptions.

### Normalization steps

**UNF:** The supplied attributes are considered together. A real unnormalized record may contain repeating product groups or lists of products in one order.

**1NF:** Store one product per row and keep every attribute atomic. The relation becomes:

`ORDER_LINE(Order_ID, Product_ID, Customer_ID, Customer_Name, Customer_Address, Product_Name, Quantity, Price)`

Primary/candidate key: `(Order_ID, Product_ID)`. There are no multi-valued cells or repeating groups.

**2NF:** Remove partial dependencies on parts of the composite key:

- `ORDERS_2NF(Order_ID PK, Customer_ID, Customer_Name, Customer_Address)`
- `PRODUCT_2NF(Product_ID PK, Product_Name, Price)`
- `ORDER_ITEM_2NF(Order_ID FK, Product_ID FK, Quantity, PK(Order_ID, Product_ID))`

Customer attributes depend on `Customer_ID`, not directly on the complete `Order_ID` key; this is a transitive dependency that remains for 3NF analysis.

**3NF:** Remove the transitive customer dependency:

- `CUSTOMER(Customer_ID PK, Customer_Name, Customer_Address)`
- `ORDERS(Order_ID PK, Customer_ID FK, Order_Date)`
- `PRODUCT(Product_ID PK, Product_Name, Price, Stock_Qty)`
- `ORDER_ITEM(Order_ID FK, Product_ID FK, Quantity, Unit_Price, PK(Order_ID, Product_ID))`

The final tables in the SQL file implement this schema. `Stock_Qty` supports the stock transaction, and `Unit_Price` preserves the price charged at purchase time.

### BCNF

A relation is in Boyce-Codd Normal Form (BCNF) when every non-trivial functional dependency `X → Y` has a determinant `X` that is a superkey. Under the stated assumptions, the final relations satisfy BCNF: `Customer_ID`, `Order_ID`, and `Product_ID` are keys in their respective entity tables, and `(Order_ID, Product_ID)` is the key of `Order_Item`. No further decomposition is required for the listed dependencies. Additional business rules could change that conclusion.

### Transaction and ACID properties

The SQL script demonstrates a purchase transaction by inserting an order and line item, reducing product stock, checking the data, and committing. It also demonstrates `ROLLBACK` and `SAVEPOINT`.

- **Atomicity:** the order, order item, and stock reduction are committed together or can be rolled back together.
- **Consistency:** primary keys, foreign keys, CHECK constraints, and the stock condition help keep the database valid.
- **Isolation:** concurrent transactions are isolated according to the configured MySQL transaction isolation level; InnoDB provides transactional locking/MVCC.
- **Durability:** after COMMIT succeeds, changes are durable according to MySQL's storage and durability configuration.

### Execution

Run `sql/online_shopping_3nf.sql` in MySQL 8.0+. Capture the stock value before and after the committed purchase and the rollback demonstration.
