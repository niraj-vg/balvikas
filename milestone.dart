class MilestoneQuestion {
  final String en;
  final String mr;

  MilestoneQuestion({required this.en, required this.mr});
}

class Milestone {
  final int minMonth;
  final int maxMonth;
  final List<MilestoneQuestion> questions;

  Milestone({
    required this.minMonth,
    required this.maxMonth,
    required this.questions,
  });
}

final List<Milestone> milestoneDatabase = [
  // 0–2 Months
  Milestone(
    minMonth: 0,
    maxMonth: 2,
    questions: [
      MilestoneQuestion(
        en: "Moves both arms and legs equally?",
        mr: "बाळ दोन्ही हात व पाय समान हलवते का?",
      ),
      MilestoneQuestion(
        en: "Keeps hands open and relaxed?",
        mr: "बाळ हात उघडे व शिथिल ठेवते का?",
      ),
      MilestoneQuestion(
        en: "Makes eye contact?",
        mr: "बाळ डोळ्यांनी संपर्क करते का?",
      ),
      MilestoneQuestion(
        en: "Responds to sound?",
        mr: "बाळ आवाजाला प्रतिसाद देते का?",
      ),
      MilestoneQuestion(
        en: "Gives social smile?",
        mr: "बाळ सामाजिक हसू देते का?",
      ),
    ],
  ),

  // 3–4 Months
  Milestone(
    minMonth: 3,
    maxMonth: 4,
    questions: [
      MilestoneQuestion(
        en: "Holds head steady?",
        mr: "बाळ डोके स्थिर ठेवते का?",
      ),
      MilestoneQuestion(
        en: "Reaches for objects?",
        mr: "बाळ वस्तूंकडे हात पसरवते का?",
      ),
      MilestoneQuestion(
        en: "Laughs aloud?",
        mr: "बाळ मोठ्याने हसते का?",
      ),
      MilestoneQuestion(
        en: "Follows object with eyes?",
        mr: "बाळ डोळ्यांनी वस्तू फॉलो करते का?",
      ),
      MilestoneQuestion(
        en: "Responds to mother's voice?",
        mr: "बाळ आईच्या आवाजाला प्रतिसाद देते का?",
      ),
    ],
  ),

  // 5–6 Months
  Milestone(
    minMonth: 5,
    maxMonth: 6,
    questions: [
      MilestoneQuestion(
        en: "Rolls over?",
        mr: "बाळ कूस बदलते का?",
      ),
      MilestoneQuestion(
        en: "Holds rattle?",
        mr: "बाळ खेळणे धरते का?",
      ),
      MilestoneQuestion(
        en: "Utters ba/ma sounds?",
        mr: "बाळ बा/मा असे आवाज करते का?",
      ),
      MilestoneQuestion(
        en: "Turns toward whisper?",
        mr: "बाळ कुजबुजीकडे वळते का?",
      ),
      MilestoneQuestion(
        en: "Raises arms to be picked?",
        mr: "उचलण्यासाठी बाळ हात वर करते का?",
      ),
    ],
  ),

  // 7–9 Months
  Milestone(
    minMonth: 7,
    maxMonth: 9,
    questions: [
      MilestoneQuestion(
        en: "Sits without support?",
        mr: "बाळ आधाराशिवाय बसते का?",
      ),
      MilestoneQuestion(
        en: "Transfers object hand to hand?",
        mr: "बाळ वस्तू एका हातातून दुसऱ्या हातात घेते का?",
      ),
      MilestoneQuestion(
        en: "Responds to name?",
        mr: "बाळ नावाला प्रतिसाद देते का?",
      ),
      MilestoneQuestion(
        en: "Enjoys peek-a-boo?",
        mr: "बाळ लपाछपी खेळतो का?",
      ),
      MilestoneQuestion(
        en: "Avoids bumping into objects?",
        mr: "बाळ वस्तूंना धडकणे टाळते का?",
      ),
    ],
  ),

  // 10–12 Months
  Milestone(
    minMonth: 10,
    maxMonth: 12,
    questions: [
      MilestoneQuestion(
        en: "Crawls?",
        mr: "बाळ रांगते का?",
      ),
      MilestoneQuestion(
        en: "Uses pincer grasp?",
        mr: "बाळ बोटांनी वस्तू उचलते का?",
      ),
      MilestoneQuestion(
        en: "Says one meaningful word?",
        mr: "बाळ एक अर्थपूर्ण शब्द बोलते का?",
      ),
      MilestoneQuestion(
        en: "Responds to 'No'?",
        mr: "बाळ 'नाही' ला प्रतिसाद देते का?",
      ),
      MilestoneQuestion(
        en: "Searches for hidden object?",
        mr: "बाळ लपवलेली वस्तू शोधते का?",
      ),
    ],
  ),

  // 13–15 Months
  Milestone(
    minMonth: 13,
    maxMonth: 15,
    questions: [
      MilestoneQuestion(
        en: "Walks alone?",
        mr: "मूल एकट्याने चालते का?",
      ),
      MilestoneQuestion(
        en: "Puts objects in container?",
        mr: "मूल वस्तू डब्यात ठेवते का?",
      ),
      MilestoneQuestion(
        en: "Says 2 words?",
        mr: "मूल 2 शब्द बोलते का?",
      ),
      MilestoneQuestion(
        en: "Imitates bye-bye?",
        mr: "मूल बाय-बाय करते का?",
      ),
      MilestoneQuestion(
        en: "Points to objects?",
        mr: "मूल वस्तूकडे बोट दाखवते का?",
      ),
    ],
  ),

  // 16–18 Months
  Milestone(
    minMonth: 16,
    maxMonth: 18,
    questions: [
      MilestoneQuestion(
        en: "Walks steadily?",
        mr: "मूल स्थिरपणे चालते का?",
      ),
      MilestoneQuestion(
        en: "Scribbles?",
        mr: "मूल खरडते का?",
      ),
      MilestoneQuestion(
        en: "Says 5 words?",
        mr: "मूल 5 शब्द बोलते का?",
      ),
      MilestoneQuestion(
        en: "Imitates household tasks?",
        mr: "मूल घरकामाचे अनुकरण करते का?",
      ),
      MilestoneQuestion(
        en: "Points to body parts?",
        mr: "मूल शरीराचे अवयव दाखवते का?",
      ),
    ],
  ),

  // 19–24 Months
  Milestone(
    minMonth: 19,
    maxMonth: 24,
    questions: [
      MilestoneQuestion(
        en: "Climbs stairs?",
        mr: "मूल पायऱ्या चढते का?",
      ),
      MilestoneQuestion(
        en: "Feeds self?",
        mr: "मूल स्वतः जेवते का?",
      ),
      MilestoneQuestion(
        en: "Says two-word phrases?",
        mr: "मूल दोन शब्दांचे वाक्य बोलते का?",
      ),
      MilestoneQuestion(
        en: "Enjoys pretend play?",
        mr: "मूल खेळण्याचे नाटक करते का?",
      ),
      MilestoneQuestion(
        en: "Plays alongside other children?",
        mr: "मूल इतर मुलांसोबत खेळते का?",
      ),
    ],
  ),

  // 25–30 Months
  Milestone(
    minMonth: 25,
    maxMonth: 30,
    questions: [
      MilestoneQuestion(
        en: "Speaks short sentences?",
        mr: "मूल छोटी वाक्ये बोलते का?",
      ),
      MilestoneQuestion(
        en: "Runs steadily?",
        mr: "मूल स्थिरपणे धावते का?",
      ),
      MilestoneQuestion(
        en: "Understands simple instructions?",
        mr: "मूल सोप्या सूचना समजते का?",
      ),
      MilestoneQuestion(
        en: "Names familiar objects?",
        mr: "मूल ओळखीच्या वस्तूंची नावे सांगते का?",
      ),
      MilestoneQuestion(
        en: "Maintains eye contact?",
        mr: "मूल डोळ्यांचा संपर्क ठेवते का?",
      ),
    ],
  ),
];

/// Returns the milestone group matching the child's current age in months.
/// Returns null if age is beyond all defined ranges.
Milestone? getMilestoneForAge(int ageMonths) {
  for (final m in milestoneDatabase) {
    if (ageMonths >= m.minMonth && ageMonths <= m.maxMonth) {
      return m;
    }
  }
  // If older than 30 months, return last milestone
  if (ageMonths > 30) return milestoneDatabase.last;
  return milestoneDatabase.first;
}
