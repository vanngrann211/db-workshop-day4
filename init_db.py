"""
init_db.py - Creates the zombies.db database from schema.sql.
Run this ONCE before starting the Flask app:
    python init_db.py
"""
import sqlite3

with open("schema.sql", "r") as f:
    schema = f.read()

conn = sqlite3.connect("zombies.db")
conn.executescript(schema)
conn.commit()
conn.close()

print("Database created: zombies.db")
print("You can now run: python app.py")
