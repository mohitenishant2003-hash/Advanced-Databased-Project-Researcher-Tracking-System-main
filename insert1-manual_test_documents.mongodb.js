use("research_lab_db");

db.experiment_notes.insertMany([
  {
    note_id: "N001",
    experiment_id: 1,
    author_id: 1,
    timestamp: new Date("2026-03-20T13:30:00Z"),
    note_type: "analysis",
    content: "Initial protein separation looked stable.",
    tags: ["protein", "phase1", "serum"],
  },
  {
    note_id: "N002",
    experiment_id: 2,
    author_id: 2,
    timestamp: new Date("2026-03-21T10:15:00Z"),
    note_type: "observation",
    content: "Leaf tissue sample showed minor contamination.",
    tags: ["leaf", "contamination", "plant"],
  },
  {
    note_id: "N003",
    experiment_id: 3,
    author_id: 4,
    timestamp: new Date("2026-03-22T09:45:00Z"),
    note_type: "protocol",
    content: "Adjusted centrifuge speed for improved separation.",
    tags: ["centrifuge", "protocol", "adjustment"],
  },
]);

db.equipment_usage_logs.insertMany([
  {
    log_id: "U001",
    equipment_id: 1,
    experiment_id: 1,
    researcher_id: 1,
    start_timestamp: new Date("2026-03-20T10:00:00Z"),
    end_timestamp: new Date("2026-03-20T12:00:00Z"),
    metrics: {
      rpm: 3500,
      temperature: 22.4,
    },
    error_flag: false,
  },
  {
    log_id: "U002",
    equipment_id: 2,
    experiment_id: 2,
    researcher_id: 2,
    start_timestamp: new Date("2026-03-21T09:00:00Z"),
    end_timestamp: new Date("2026-03-21T10:30:00Z"),
    metrics: {
      zoom_level: 40,
      light_intensity: 70,
    },
    error_flag: false,
  },
  {
    log_id: "U003",
    equipment_id: 3,
    experiment_id: 3,
    researcher_id: 5,
    start_timestamp: new Date("2026-03-22T08:30:00Z"),
    end_timestamp: new Date("2026-03-22T09:15:00Z"),
    metrics: {
      pressure: 1.8,
      voltage: 220,
    },
    error_flag: true,
  },
]);

db.observation_logs.insertMany([
  {
    observation_id: "O001",
    experiment_id: 1,
    observer_id: 1,
    timestamp: new Date("2026-03-20T14:00:00Z"),
    observed_values: {
      purity_score: 8.2,
      band_intensity: 7.8,
    },
    comments: "Result acceptable for review.",
    severity: "low",
  },
  {
    observation_id: "O002",
    experiment_id: 2,
    observer_id: 2,
    timestamp: new Date("2026-03-21T11:20:00Z"),
    observed_values: {
      contamination_score: 4.1,
      moisture_level: 6.5,
    },
    comments: "Minor contamination observed.",
    severity: "medium",
  },
  {
    observation_id: "O003",
    experiment_id: 3,
    observer_id: 3,
    timestamp: new Date("2026-03-22T10:05:00Z"),
    observed_values: {
      stability_index: 3.2,
      thermal_variation: 9.4,
    },
    comments: "Unexpected instability detected.",
    severity: "high",
  },
]);
