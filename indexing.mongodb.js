use("research_lab_db");

db.experiment_notes.createIndex({ experiment_id: 1 });
db.experiment_notes.createIndex({ author_id: 1 });

db.equipment_usage_logs.createIndex({ equipment_id: 1 });
db.equipment_usage_logs.createIndex({ experiment_id: 1 });
db.equipment_usage_logs.createIndex({ researcher_id: 1 });

db.observation_logs.createIndex({ experiment_id: 1 });
db.observation_logs.createIndex({ severity: 1 });

db.experiment_notes.getIndexes();
db.equipment_usage_logs.getIndexes();
db.observation_logs.getIndexes();

db.experiment_notes.countDocuments();
db.equipment_usage_logs.countDocuments();
db.observation_logs.countDocuments();
