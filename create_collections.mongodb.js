use("research_lab_db");

db.demo.drop();

db.createCollection("experiment_notes");
db.createCollection("equipment_usage_logs");
db.createCollection("observation_logs");
