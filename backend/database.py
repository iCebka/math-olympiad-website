import os
import mysql.connector
from mysql.connector import Error
from dotenv import load_dotenv

load_dotenv()

DB_CONFIG = {
    "host": os.getenv("DB_HOST", "localhost"),
    "port": int(os.getenv("DB_PORT", 3306)),
    "database": os.getenv("DB_NAME", "olimpiadas_db"),
    "user": os.getenv("DB_USER", "root"),
    "password": os.getenv("DB_PASSWORD", "")
}


def get_connection():
    return mysql.connector.connect(**DB_CONFIG)


def fetch_all(query: str, params: tuple = None):
    conn = None
    cursor = None

    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute(query, params)
        return cursor.fetchall()

    except Error as e:
        raise e

    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def fetch_one(query: str, params: tuple = None):
    conn = None
    cursor = None

    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute(query, params)
        return cursor.fetchone()

    except Error as e:
        raise e

    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def execute_query(query: str, params: tuple = None):
    conn = None
    cursor = None

    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(query, params)
        conn.commit()

        return {
            "message": "Operación realizada correctamente",
            "rows_affected": cursor.rowcount
        }

    except Error as e:
        if conn:
            conn.rollback()
        raise e

    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()


def call_procedure(procedure_name: str, args: tuple = ()):
    conn = None
    cursor = None

    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)

        cursor.callproc(procedure_name, args)

        results = []
        for result in cursor.stored_results():
            results.extend(result.fetchall())

        conn.commit()
        return results if results else {"message": "Procedimiento ejecutado correctamente"}

    except Error as e:
        if conn:
            conn.rollback()
        raise e

    finally:
        if cursor:
            cursor.close()
        if conn and conn.is_connected():
            conn.close()