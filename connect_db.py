
import mysql.connector

connection = mysql.connector.connect(
    host="localhost",
    user="root",
    password="MySQL11-10-2007",
    database="final_lms"
)

cursor = connection.cursor()
print("Database Connected Successfully!")

# cursor.execute("SELECT * FROM students")
# rows = cursor.fetchall()

# for row in rows:
#     print(row)
login_id = input("Enter Login ID: ")
password = input("Enter Password: ")

query = "SELECT role FROM users WHERE login_id=%s AND password=%s"
cursor.execute(query, (login_id, password))

result = cursor.fetchone()

if result:
    print("Login Successful! Role:", result[0])
else:
    print("Invalid Login")

if result:
    role = result[0]
    if role == "student":
        print("Open Student Dashboard")
    elif role == "teacher":
        print("Open Teacher Dashboard")
    elif role == "admin":
        print("Open Admin Dashboard")

    cursor.execute("SELECT * FROM view_marks WHERE name='Ali Khan'")
print(cursor.fetchall())
cursor.execute("SELECT * FROM view_fees WHERE name='Ali Khan'")
print(cursor.fetchall())

cursor.execute("INSERT INTO departments(dept_name) VALUES('Mechanical')")
connection.commit()





