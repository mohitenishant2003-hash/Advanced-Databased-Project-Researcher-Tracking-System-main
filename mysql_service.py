import mysql.connector


def get_mysql_connection():
    return mysql.connector.connect(
        host="localhost",
        user="root",
        password="Omj@2572",
        database="research_lab_db"
    )


def get_experiment_summary_sql(experiment_id: int):
    conn = get_mysql_connection()
    cursor = conn.cursor(dictionary=True)

    query = """
        SELECT
            e.experiment_id,
            e.experiment_title,
            e.experiment_date,
            e.experiment_status,
            e.objectives,
            p.project_id,
            p.project_name,
            p.project_status,
            r.researcher_id,
            r.first_name,
            r.last_name,
            r.specialization
        FROM Experiments e
        JOIN Projects p ON e.project_id = p.project_id
        JOIN Researchers r ON e.lead_researcher_id = r.researcher_id
        WHERE e.experiment_id = %s
    """
    cursor.execute(query, (experiment_id,))
    result = cursor.fetchone()

    cursor.close()
    conn.close()
    return result