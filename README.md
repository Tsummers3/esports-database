
# Esports Database Management System

A relational database management project designed to manage esports teams, players, tournaments, matches, and player performance statistics using PostgreSQL and Python.

Developed as part of my Computer Science coursework at Arkansas State University.

## Features

- Relational database with seven interconnected tables
- Team, player, tournament, and match management
- Player performance and kill/death ratio calculations
- Database integrity enforcement through constraints and triggers
- SQL views for player performance analysis
- Transaction-based database operations
- Python command-line interface
- Parameterized SQL queries

## Technologies

| Technology | Purpose |
|---|---|
| PostgreSQL | Relational database management |
| SQL | Database design and querying |
| PL/pgSQL | Database functions and triggers |
| Python | Command-line application |
| Psycopg 3 | Python database connectivity |

## Database Architecture

The database consists of seven core tables:

- Teams
- Players
- Tournaments
- Matches
- Maps
- MatchMaps
- PlayerStats

Relationships between these entities are maintained through primary keys, foreign keys, and integrity constraints.

## Application Features

The Python application supports:

- Searching for players by team
- Updating player roles
- Parameterized database queries
- Transaction management
- Database error handling
- Environment-based connection configuration

## SQL Concepts Demonstrated

- INNER JOIN
- Subqueries
- Aggregate functions
- GROUP BY
- Set operations
- Views
- Transactions
- User-defined functions
- Triggers
- Referential integrity

## Project Structure

```text
EsportsDatabase/
├── database/
│   └── esports.sql
├── application/
│   ├── app.py
│   └── requirements.txt
├── .gitignore
└── README.md
```

## Getting Started

### Prerequisites

- PostgreSQL
- Python 3
- Git

### Install Python Dependencies

```bash
python -m pip install -r application/requirements.txt
```

### Database Setup

Create a PostgreSQL database named `esports` and execute the SQL script located at:

```text
database/esports.sql
```

### Configure the Database Connection

Set the `DATABASE_URL` environment variable with your PostgreSQL connection string.

Example for PowerShell:

```powershell
$env:DATABASE_URL = "postgresql://username:password@localhost:5432/esports"
```

Replace the example credentials with your local database credentials.

### Run the Application

```bash
python application/app.py
```

## Future Improvements

- Automated database and application testing
- REST API integration
- Web-based dashboard
- Query performance optimization
- Advanced player and team analytics

## Author

**Terrance Summers**

Computer Science Student | Arkansas State University

- [LinkedIn](https://www.linkedin.com/in/tsummers2003/)
- [GitHub](https://github.com/Tsummers3)
