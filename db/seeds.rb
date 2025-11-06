# db/seeds.rb

Scale.create!([
  { name: "Depression Scale", description: "Measures depression levels" },
  { name: "Anxiety Scale", description: "Assesses anxiety severity" }
])

Survey.create!([
  { title: "Mental Health Survey", scale_id: 1 },
  { title: "Lifestyle Survey", scale_id: 2 }
])

Participant.create!([
  { name: "Ali Veli", age: 25 },
  { name: "Ayşe Demir", age: 30 }
])

Response.create!([
  { participant_id: 1, survey_id: 1, score: 85 },
  { participant_id: 2, survey_id: 2, score: 72 }
])

User.create!([
  { name: "Yağmur", email: "yagmur@example.com" },
  { name: "Topraklı", email: "toprakli@example.com" }
])
