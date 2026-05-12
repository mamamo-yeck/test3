"""
setup_database.py
Initializes the PostgreSQL database with schema and sample data.
Run this once before starting the app.
"""

import os
from pathlib import Path
from dotenv import load_dotenv
import psycopg2
from psycopg2 import sql

BASE_DIR = Path(__file__).resolve().parent
load_dotenv(BASE_DIR / ".env")

DB_HOST = os.getenv("DB_HOST", "localhost")
DB_PORT = os.getenv("DB_PORT", "5432")
DB_NAME = os.getenv("DB_NAME", "pc_builder_simulation")
DB_USER = os.getenv("DB_USER", "postgres")
DB_PASSWORD = os.getenv("DB_PASSWORD", "database")

def create_database_if_not_exists():
    """Create the database if it doesn't exist."""
    try:
        # Connect to the default 'postgres' database
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            database="postgres",
            user=DB_USER,
            password=DB_PASSWORD,
        )
        conn.autocommit = True
        cursor = conn.cursor()
        
        # Check if database exists
        cursor.execute(f"SELECT 1 FROM pg_database WHERE datname = '{DB_NAME}'")
        if not cursor.fetchone():
            print(f"Creating database: {DB_NAME}")
            cursor.execute(sql.SQL("CREATE DATABASE {}").format(sql.Identifier(DB_NAME)))
            print(f"✓ Database '{DB_NAME}' created successfully")
        else:
            print(f"✓ Database '{DB_NAME}' already exists")
        
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"✗ Error creating database: {e}")
        return False
    return True

def load_schema():
    """Load schema.sql into the database."""
    try:
        conn = psycopg2.connect(
            host=DB_HOST,
            port=DB_PORT,
            database=DB_NAME,
            user=DB_USER,
            password=DB_PASSWORD,
        )
        cursor = conn.cursor()
        
        schema_file = BASE_DIR / "schema.sql"
        with open(schema_file, 'r') as f:
            schema_sql = f.read()
        
        print("Loading schema.sql...")
        cursor.execute(schema_sql)
        conn.commit()
        print("✓ Schema loaded successfully")
        
        cursor.close()
        conn.close()
    except Exception as e:
        print(f"✗ Error loading schema: {e}")
        return False
    return True

if __name__ == "__main__":
    print("Setting up pc_builder_simulation database...\n")
    
    if create_database_if_not_exists():
        if load_schema():
            print("\n✓ Database setup complete! You can now run: python app.py")
        else:
            print("\n✗ Schema loading failed")
    else:
        print("\n✗ Database creation failed")
