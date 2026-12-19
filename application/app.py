import os
import psycopg


def search_players(conn):
    team = input("Team name: ").strip()
    rows = conn.execute(
        """SELECT p.username, p.role FROM Players p JOIN Teams t
           ON p.team_id = t.team_id WHERE lower(t.team_name) = lower(%s)
           ORDER BY p.username""", (team,)
    ).fetchall()
    if not rows:
        print("No matching players.")
    for username, role in rows:
        print(f"{username:20} {role}")


def change_role(conn):
    username = input("Player username: ").strip()
    role = input("New role (AR, SMG, Flex): ").strip()
    with conn.transaction():
        row = conn.execute(
            "UPDATE Players SET role = %s WHERE username = %s RETURNING username, role",
            (role, username)
        ).fetchone()
    if row:
        print(f"{row[0]} now has role {row[1]}.")
    else:
        print("Player not found. Nothing changed.")


def main():
    try:
        with psycopg.connect(os.environ.get("DATABASE_URL", ""), autocommit=True) as conn:
            while True:
                print("\n=== Esports Team Database ===")
                print("1. Search players by team\n2. Change player role\nq. Quit")
                choice = input("Choose: ").strip().lower()
                if choice == "q":
                    break
                try:
                    if choice == "1":
                        search_players(conn)
                    elif choice == "2":
                        change_role(conn)
                    else:
                        print("Choose 1, 2 or q.")
                except psycopg.Error as exc:
                    print("Database rejected the operation:", exc.diag.message_primary)
    except psycopg.OperationalError as exc:
        print("Connection failed:", exc)
    except (EOFError, KeyboardInterrupt):
        print("\nGoodbye.")


if __name__ == "__main__":
    main()
