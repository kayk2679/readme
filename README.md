Project overview: Byte and Bite is a culinary data management system designed to assist in supervising the routine functions of a medium-scale, comprehensive eatery. It monitors patrons, staff, food selections, transactions, and billing, as well as records bookings, seating, and supplies. The initiative aims to minimize mistakes and simplify the process for administrators to oversee various commercial operations within a single repository by consolidating enterprise data.
The Byte and Bite database includes the following features:
• Customer Management: Stores customer names, phone numbers, and email addresses.
• Employee Management: Keeps track of employee information and job positions.
• Menu Management: Stores menu item names, descriptions, categories, and prices.
• Order Management: Records customer orders, order dates, totals, and assigned
employees.
• Payment Management: Tracks payment amounts, dates, methods, and payment
status.
• Reservation Management: Stores reservation dates, times, party sizes, and
assigned tables.
• Dining Table Management: Tracks table numbers, seating capacity, and availability.
• Inventory Management: Keeps track of restaurant supplies and available quantities.
Database Choice
The SQLite Database Management System is used in this project. This was selected because it can be configured simply; there is no need for a separate server and it provides adequate data storage for a small restaurant.
Database Tables
The database contains nine relational tables:
1. CUSTOMER 2. EMPLOYEE 3. MENU_ITEM
4. DINING_TABLE 5. ORDERS
6. PAYMENT
7. RESERVATION 8. ORDER_ITEM 9. INVENTORY
Primary keys and foreign keys are used to connect the tables and maintain referential integrity. The database also uses constraints to help prevent invalid information from being entered.
Repository File Structure
The repository is organized into the following files and folders:
Byte-and-Bite/
│
├── README.md
├── schema.sql
├── sample_data.sql
├── project_report.docx
├── Byte_and_Bite_ERD.png
├── Byte_and_Bite_Presentation.pptx │
├── src/
│ └──app.py
│
└── design_notes.txt
• Database:4 customers
• 4 employees
• 5 menu items
• 4 dining tables
• 3 orders
• 2 payments
• 2 reservations
• 7 order items
• 4 inventory records

Records for the methods used for client purchasing, staff processing, logging of transactions, allocation of bookings to seating and monitoring of stock levels of supplies.
Database Design and Integrity
The database uses primary keys to uniquely identify records and foreign keys to connect related tables.
It also includes:
• To ensure that each row in a table is uniquely identifiable, we use entity integrity rules.
• The rule of Referential Integrity ensures that every foreign key references an existing record.
• Domain Constraints limit values such as order status, quantity, and payment types.
• Database structure and normalization are kept consistent through Functional
Dependencies.
The database is designed to follow Third Normal Form (3NF). Add each team member's actual GitHub profile link below:
• Kaylee Klingensmith: https://github.com/settings/profile Future improvements:Potentials for improvement exist:
o Addingagraphicaluserinterface.
o Employeescanupdateordersonthefly. o Moredetailedinventoryreports.
o Salessummariesformanagement.
• Adding more reservation and payment features. Conclusion
Byte and Bite uses a structured database to manage essential operations of a restaurant. Information is stored in connected tables with the help of certain rules to guarantee the
 
correctness and consistency of the data. This project shows how SQL and a database are used in order to support the workflows of a real world business.
