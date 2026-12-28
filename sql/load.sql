-- Run from the sql folder with the SQLite CLI in a new in-memory database.
.bail on
.mode csv
.import ../pl-300/Sales.csv approved
.import ../pl-300/Sales-refresh.csv refreshed
