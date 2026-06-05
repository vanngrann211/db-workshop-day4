"""
app.py - Zombie Apocalypse Survival Database (Flask + SQLite)
Run with: python app.py
Then open http://127.0.0.1:5000 in your browser.
"""
from flask import Flask, render_template, g
import sqlite3

app = Flask(__name__)
DATABASE = "zombies.db"


def get_db():
    """Open one shared database connection per request."""
    if "db" not in g:
        g.db = sqlite3.connect(DATABASE)
        g.db.row_factory = sqlite3.Row  # lets templates use row["column_name"]
    return g.db


@app.teardown_appcontext
def close_db(error):
    db = g.pop("db", None)
    if db is not None:
        db.close()


def query_db(query):
    """Run a SELECT query and return all rows."""
    cur = get_db().execute(query)
    rows = cur.fetchall()
    cur.close()
    return rows


# -----------------------------------------------------------------
# HOME PAGE - already done
# -----------------------------------------------------------------
@app.route("/")
def index():
    return render_template("index.html")


# -----------------------------------------------------------------
# SURVIVORS - COMPLETED EXAMPLE
# Study this one. It shows the full pattern: query, then render.
# Your job on the other pages is to fill in just the SQL.
# -----------------------------------------------------------------
@app.route("/survivors")
def survivors():
    rows = query_db("""
        SELECT s.name, s.age, s.occupation, h.name AS hideout
        FROM survivors AS s
        LEFT JOIN hideouts AS h ON s.hideout_id = h.hideout_id
        ORDER BY s.name
    """)
    return render_template("survivors.html", rows=rows)



# CHALLENGE 1 - LEADERBOARD
# Show each survivor and the TOTAL zombies they defeated
# Sort highest first
# Columns in the result must be: name, total_kills

@app.route("/leaderboard")
def leaderboard():
    rows = query_db("""
        -- TODO: Write your query here
        SELECT 'YOUR QUERY HERE' AS name, 0 AS total_kills
    """)
    return render_template("leaderboard.html", rows=rows)



# CHALLENGE 2 - HIDEOUTS
# For each hideout: show its name, location, capacity, and how many
# survivors live there. Sort by most crowded first
# Columns in the result must be: name, location, capacity, residents

@app.route("/hideouts")
def hideouts():
    rows = query_db("""
        -- TODO: Write your query here
        SELECT 'YOUR QUERY HERE' AS name, '' AS location, 0 AS capacity, 0 AS residents
    """)
    return render_template("hideouts.html", rows=rows)



# CHALLENGE 3 - LOADOUTS
# For each survivor who carries weapons, show their name and the
# total damage of all weapons they carry. Sort strongest first
# Columns in the result must be: name, firepower

@app.route("/loadout")
def loadout():
    rows = query_db("""
        -- TODO: Write your query here
        SELECT 'YOUR QUERY HERE' AS name, 0 AS firepower
    """)
    return render_template("loadout.html", rows=rows)



# CHALLENGE 4 (BONUS) - HOMELESS
# Find survivors with no hideout assigned. Use LEFT JOIN and IS NULL
# Columns in the result must be: name, occupation

@app.route("/homeless")
def homeless():
    rows = query_db("""
        -- TODO: Write your query here
        SELECT 'YOUR QUERY HERE' AS name, '' AS occupation
    """)
    return render_template("homeless.html", rows=rows)


if __name__ == "__main__":
    app.run(debug=True)
