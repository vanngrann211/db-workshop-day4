# Zombie Survival DB

A Flask + SQLite web app for Day 4 of the database workshop.

## First-Time Setup

1. Install Flask (one-time):
   ```
   pip install flask
   ```

2. Build the database (one-time):
   ```
   python init_db.py
   ```

3. Run the app:
   ```
   python app.py
   ```

4. Open this URL in your browser:
   ```
   http://127.0.0.1:5000
   ```

## Your Job

Open `app.py`. You'll see:

- One **finished** route: `/survivors` (study how it works)
- Three **TODO** routes: `/leaderboard`, `/hideouts`, `/loadout`
- One **bonus** TODO route: `/homeless`

For each TODO, write the SQL inside the `query_db("""...""")` block. The HTML
templates are already done. As soon as your query is right, the page works.

## Re-running

After you change `app.py`, the dev server reloads on its own. Just refresh the
browser. If you change `schema.sql`, re-run `python init_db.py` to rebuild
the database.

## Stuck?

Read your Day 2 and Day 3 notes. Every challenge uses JOINs you have already
practiced. The column names you need are written in the comments above each
route.
"# db-workshop-day4" 
