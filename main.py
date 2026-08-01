import sqlite3

conn = sqlite3.connect("store.db")
cursor = conn.cursor()

print("Connected to the database.")

def view_products():
    cursor.execute("SELECT ProductID, Name, Price, StockQuantity FROM Product")
    rows = cursor.fetchall()
    for row in rows:
        print(row)
        

def add_product():
    name = input("Product name: ")
    description = input("Description: ")
    price = float(input("Price: "))
    stock = int(input("Stock quantity: "))
    staff_id = int(input("Staff ID (who is adding this): "))

    cursor.execute(
        "INSERT INTO Product (Name, Description, Price, StockQuantity, StaffID) VALUES (?, ?, ?, ?, ?)",
        (name, description, price, stock, staff_id)
    )
    conn.commit()
    print("Product added.")

def make_purchase():
    customer_id = int(input("Customer ID: "))
    product_id = int(input("Product ID: "))
    quantity = int(input("Quantity: "))
    payment = input("Payment method: ")

    cursor.execute(
        "INSERT INTO Purchase (CustomerID, ProductID, Quantity, PurchaseDate, PaymentMethod) VALUES (?, ?, ?, date('now'), ?)",
        (customer_id, product_id, quantity, payment)
    )
    cursor.execute(
        "UPDATE Product SET StockQuantity = StockQuantity - ? WHERE ProductID = ?",
        (quantity, product_id)
    )
    conn.commit()
    print("Purchase recorded.")

def menu():
    while True:
        print("\n--- Store Menu ---")
        print("1. View products")
        print("2. Add a product")
        print("3. Make a purchase")
        print("4. Exit")

        choice = input("Choose an option: ")

        if choice == "1":
            view_products()
        elif choice == "2":
            add_product()
        elif choice == "3":
            make_purchase()
        elif choice == "4":
            print("Goodbye.")
            break
        else:
            print("Not a valid option, try again.")

menu()
