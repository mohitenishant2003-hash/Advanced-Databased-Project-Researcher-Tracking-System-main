use("research_lab_db");

// db.experiment_notes.find({});

// db.experiment_notes.find({ experiment_id: 1 });

// db.equipment_usage_logs.find({ equipment_id: 1 });

// db.observation_logs.find({ severity: "high" });

// db.experiment_notes.updateOne(
//   { note_id: "N001" },
//   {
//     $set: {
//       tags: ["protein", "validated", "phase1"],
//     },
//   },
// );

// db.experiment_notes.find({ note_id: "N001" });

// db.experiment_notes.insertOne({
//   note_id: "N004",
//   experiment_id: 4,
//   author_id: 3,
//   timestamp: new Date("2026-03-23T10:00:00Z"),
//   note_type: "analysis",
//   content: "Sample quality improved after temperature adjustment.",
//   tags: ["sample", "temperature", "quality"],
// });

// db.experiment_notes.deleteOne({ note_id: "N004" });

// db.experiment_notes.find({ note_id: "N004" });

// db.equipment_usage_logs.aggregate([
//   {
//     $group: {
//       _id: "$error_flag",
//       total_logs: { $sum: 1 },
//     },
//   },
// ]);

// db.observation_logs.aggregate([
//   {
//     $group: {
//       _id: "$severity",
//       total_observations: { $sum: 1 },
//     },
//   },
// ]);

db.equipment_usage_logs.aggregate([
  {
    $group: {
      _id: "$equipment_id",
      usage_count: { $sum: 1 },
    },
  },
  {
    $sort: { usage_count: -1 },
  },
]);
