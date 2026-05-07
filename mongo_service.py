from datetime import datetime
from pymongo import MongoClient


def get_mongo_database():
    client = MongoClient("mongodb://localhost:27017/")
    return client["research_lab_db"]


def get_experiment_notes(experiment_id: int):
    db = get_mongo_database()
    notes = list(
        db["experiment_notes"]
        .find({"experiment_id": experiment_id}, {"_id": 0})
        .sort("timestamp", -1)
        .limit(5)
    )
    return notes


def get_observation_logs(experiment_id: int):
    db = get_mongo_database()
    logs = list(
        db["observation_logs"]
        .find({"experiment_id": experiment_id} , {"_id": 0})
        .sort("timestamp", -1)
        .limit(5)
    )
    return logs


def add_experiment_note(
    experiment_id: int,
    author_id: int,
    note_type: str,
    content: str,
    tags: list
):
    db = get_mongo_database()

    note_count = db["experiment_notes"].count_documents({})
    new_note = {
        "note_id": f"N{note_count + 1:03}",
        "experiment_id": experiment_id,
        "author_id": author_id,
        "timestamp": datetime.utcnow(),
        "note_type": note_type,
        "content": content,
        "tags": tags
    }

    db["experiment_notes"].insert_one(new_note)
    return new_note