from mysql_service import get_experiment_summary_sql
from mongo_service import get_experiment_notes, get_observation_logs, add_experiment_note


def get_experiment_summary(experiment_id: int):
    sql_data = get_experiment_summary_sql(experiment_id)

    if not sql_data:
        print(f"No SQL experiment found for experiment_id={experiment_id}")
        return

    notes = get_experiment_notes(experiment_id)
    observations = get_observation_logs(experiment_id)

    print("\nEXPERIMENT SUMMARY")
    print(f"Experiment ID: {sql_data['experiment_id']}")
    print(f"Title: {sql_data['experiment_title']}")
    print(f"Date: {sql_data['experiment_date']}")
    print(f"Status: {sql_data['experiment_status']}")
    print(f"Objective: {sql_data['objectives']}")
    print(f"Project: {sql_data['project_name']} ({sql_data['project_status']})")
    print(
        f"Lead Researcher: {sql_data['first_name']} {sql_data['last_name']} "
        f"- {sql_data['specialization']}"
    )

    print("\n--- Notes ---")
    if notes:
        for note in notes[:5]:
            print(
                f"{note['note_id']} | {note['note_type']} | "
                f"{note['content']} | tags={note.get('tags', [])}"
            )
    else:
        print("No notes found.")

    print("\n--- Observation Logs ---")
    if observations:
        for obs in observations[:5]:
            print(
                f"{obs['observation_id']} | severity={obs['severity']} | "
                f"comments={obs['comments']}"
            )
    else:
        print("No observation logs found.")


if __name__ == "__main__":
    try:
        experiment_id_input = int(input("Enter Experiment ID to get summary: "))
    except ValueError:
        print("Invalid input! Please enter a number.")
        exit(1)
    get_experiment_summary(experiment_id_input)

    add_note = input("\nDo you want to add a note for this experiment? (y/n): ").strip().lower()
    if add_note == "y":
        author_id = int(input("Enter Author ID: "))
        note_type = input("Enter Note Type (e.g., review, analysis): ").strip()
        content = input("Enter Note Content: ").strip()
        tags_input = input("Enter tags (comma separated): ").strip()
        tags = [tag.strip() for tag in tags_input.split(",") if tag.strip()]

        new_note = add_experiment_note(
            experiment_id=experiment_id_input,
            author_id=author_id,
            note_type=note_type,
            content=content,
            tags=tags
        )
        print("\nInserted MongoDB note:")
        print(new_note)

        get_experiment_summary(experiment_id_input)