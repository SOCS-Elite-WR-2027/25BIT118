import 'package:material_ui/material_ui.dart';

import '../models/topic_models.dart';

final List<TopicCategory> topicCategories = [
  TopicCategory(
    id: 'greetings',
    title: 'Greetings & Openers',
    subtitle: 'Answer warmly, introduce yourself, and ask for someone.',
    iconCodePoint: Icons.waving_hand_rounded.codePoint,
    categoryKey: 'greetings',
  ),
  TopicCategory(
    id: 'appointments',
    title: 'Appointments & Scheduling',
    subtitle: 'Book, confirm, and change phone appointments clearly.',
    iconCodePoint: Icons.calendar_month_rounded.codePoint,
    categoryKey: 'appointments',
  ),
  TopicCategory(
    id: 'workplace',
    title: 'Workplace & Support',
    subtitle: 'Transfer callers, place them on hold, and solve issues.',
    iconCodePoint: Icons.work_rounded.codePoint,
    categoryKey: 'workplace',
  ),
  TopicCategory(
    id: 'followups',
    title: 'Follow-ups & Closings',
    subtitle: 'Leave messages, repeat details, and finish calls politely.',
    iconCodePoint: Icons.call_end_rounded.codePoint,
    categoryKey: 'followups',
  ),
];

final List<ConversationTopic> curriculumTopics = [
  ConversationTopic(
    id: 'introductions',
    categoryId: 'greetings',
    title: 'Answering & Introducing Yourself',
    difficulty: 'Beginner',
    overview:
        'Open a call with a calm greeting, identify yourself, and offer a clear next step.',
    guidanceTips: const [
      'Answer within three rings when possible and use a warm, steady voice.',
      'State your name and organization once; repeat it slowly if asked.',
      'Offer help instead of asking a vague question such as "What do you want?"',
    ],
    exampleDialogue: const [
      DialogueTurn(
        speaker: 'Caller',
        text: 'Hello, may I speak with the admissions office?',
        coachingNote: 'The caller states the destination directly.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Good morning. You are speaking with Maya at admissions. How may I help you?',
        coachingNote: 'Greet, identify yourself, then invite the request.',
      ),
      DialogueTurn(
        speaker: 'Caller',
        text: 'Hi Maya, I am calling about my application status.',
        coachingNote: 'A short reason for the call keeps the conversation focused.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Of course. Could you please share your full name so I can pull up the record?',
        coachingNote: 'Ask one clear question at a time.',
      ),
    ],
    keyPhrases: const [
      PhraseItem(
        id: 'p_intro_1',
        topicId: 'introductions',
        phrase: 'Good morning, you are speaking with Maya.',
        meaning: 'A polite way to answer and identify yourself.',
        usageContext: 'Use at the start of a daytime business call.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_intro_2',
        topicId: 'introductions',
        phrase: 'How may I help you today?',
        meaning: 'Invites the caller to explain their reason for calling.',
        usageContext: 'Use after your greeting and introduction.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_intro_3',
        topicId: 'introductions',
        phrase: 'Could you please say your name a little more slowly?',
        meaning: 'Politely asks the caller to repeat information.',
        usageContext: 'Use when a name or detail is unclear.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_intro_4',
        topicId: 'introductions',
        phrase: 'Let me make sure I have that correctly.',
        meaning: 'Signals that you are checking details before acting.',
        usageContext: 'Use before repeating a name, number, or request.',
        politenessLevel: PolitenessLevel.neutral,
      ),
    ],
    practicePrompts: [
      PracticePrompt(
        id: 'q_intro_1',
        callerLine: 'Hello? Is anyone there?',
        contextHint: 'Answer professionally and offer help.',
        options: [
          'Good morning, you are speaking with Maya. How may I help you?',
          'Yeah, who is this?',
          'Hold on, I am busy right now.',
        ],
        correctIndex: 0,
        explanation:
            'A greeting, your identity, and a helpful invitation set a professional tone.',
      ),
      PracticePrompt(
        id: 'q_intro_2',
        callerLine: 'I need to talk to somebody about my bill.',
        contextHint: 'Get the caller’s name without sounding abrupt.',
        options: [
          'Tell me your account number immediately.',
          'Of course. May I have your full name first?',
          'Nobody here handles bills.',
        ],
        correctIndex: 1,
        explanation:
            '"May I" keeps the request polite while moving the call forward.',
      ),
      PracticePrompt(
        id: 'q_intro_3',
        callerLine: 'Sorry, I did not catch your name.',
        contextHint: 'Repeat your identity clearly and kindly.',
        options: [
          'I said Maya. Never mind.',
          'It is not important.',
          'No problem — this is Maya from admissions.',
        ],
        correctIndex: 2,
        explanation:
            'Repeating your name calmly helps the caller feel comfortable asking again.',
      ),
    ],
  ),
  ConversationTopic(
    id: 'requesting_person',
    categoryId: 'greetings',
    title: 'Asking for Someone Politely',
    difficulty: 'Beginner',
    overview:
        'Request a colleague by name, explain your reason briefly, and handle an unavailable person.',
    guidanceTips: const [
      'Ask for the person by name instead of saying just "hello".',
      'Give a short reason so the receiver can route the call correctly.',
      'If the person is unavailable, offer to leave a message or call back.',
    ],
    exampleDialogue: const [
      DialogueTurn(
        speaker: 'Caller',
        text: 'Hello, could I speak with Mr. Rahman, please?',
        coachingNote: 'A named request with "please" is direct and polite.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Certainly. May I ask who is calling?',
        coachingNote: 'Ask for the caller’s identity before transferring.',
      ),
      DialogueTurn(
        speaker: 'Caller',
        text: 'This is Sara from the design team, about the project file.',
        coachingNote: 'Name plus team plus topic gives complete context.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Thank you, Sara. I am sorry, he is in a meeting. Would you like to leave a message?',
        coachingNote: 'Explain the situation and offer a practical next step.',
      ),
    ],
    keyPhrases: const [
      PhraseItem(
        id: 'p_request_1',
        topicId: 'requesting_person',
        phrase: 'Could I speak with Mr. Rahman, please?',
        meaning: 'A polite request to reach a specific person.',
        usageContext: 'Use as the first line of a directed call.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_request_2',
        topicId: 'requesting_person',
        phrase: 'May I ask who is calling?',
        meaning: 'Requests the caller’s identity respectfully.',
        usageContext: 'Use before connecting or announcing a call.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_request_3',
        topicId: 'requesting_person',
        phrase: 'I am afraid he is unavailable right now.',
        meaning: 'Reports unavailability without sounding dismissive.',
        usageContext: 'Use when the requested person cannot take the call.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_request_4',
        topicId: 'requesting_person',
        phrase: 'Would you like to leave a message?',
        meaning: 'Offers a clear alternative to an unavailable call.',
        usageContext: 'Use after explaining that someone is away.',
        politenessLevel: PolitenessLevel.neutral,
      ),
    ],
    practicePrompts: [
      PracticePrompt(
        id: 'q_request_1',
        callerLine: 'Give me the manager.',
        contextHint: 'Keep your tone polite and ask for a name.',
        options: [
          'No one here can help you.',
          'Certainly. Which manager would you like to speak with?',
          'Wait, I will check if I feel like it.',
        ],
        correctIndex: 1,
        explanation:
            'A polite acknowledgement plus a clarifying question avoids frustration.',
      ),
      PracticePrompt(
        id: 'q_request_2',
        callerLine: 'It is about the invoice.',
        contextHint: 'The caller gave a topic but not a name.',
        options: [
          'May I have your name, please?',
          'I cannot help with invoices.',
          'Call a different department.',
        ],
        correctIndex: 0,
        explanation:
            'You need the caller’s identity before you can route the invoice question.',
      ),
      PracticePrompt(
        id: 'q_request_3',
        callerLine: 'Is she free now?',
        contextHint: 'She is in a meeting. Offer a next step.',
        options: [
          'No, she does not want to talk.',
          'Probably never.',
          'She is in a meeting at the moment. Would you like to leave a message?',
        ],
        correctIndex: 2,
        explanation:
            'State the reason briefly and offer to take a message instead of saying a flat no.',
      ),
    ],
  ),
  ConversationTopic(
    id: 'booking_appointment',
    categoryId: 'appointments',
    title: 'Booking an Appointment',
    difficulty: 'Intermediate',
    overview:
        'Offer time slots, confirm the caller’s details, and repeat the final arrangement.',
    guidanceTips: const [
      'Offer two concrete options instead of asking a completely open question.',
      'Confirm the date, time, and time zone before ending the call.',
      'Repeat the final detail once and ask the caller to confirm.',
    ],
    exampleDialogue: const [
      DialogueTurn(
        speaker: 'Caller',
        text: 'I would like to book a consultation for next week.',
        coachingNote: 'The caller gives a general timeframe.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Certainly. We have Tuesday at 10:00 or Thursday at 15:00. Which suits you?',
        coachingNote: 'Two clear options make choosing easier.',
      ),
      DialogueTurn(
        speaker: 'Caller',
        text: 'Tuesday at 10:00 works, I think.',
        coachingNote: 'The word "think" signals that confirmation is useful.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Great. So that is Tuesday at 10:00. Could you confirm your email address for the reminder?',
        coachingNote: 'Repeat the slot and confirm a contact detail.',
      ),
    ],
    keyPhrases: const [
      PhraseItem(
        id: 'p_book_1',
        topicId: 'booking_appointment',
        phrase: 'We have Tuesday at 10:00 or Thursday at 15:00 available.',
        meaning: 'Presents two specific appointment choices.',
        usageContext: 'Use after the caller requests a booking.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_book_2',
        topicId: 'booking_appointment',
        phrase: 'Which option works better for you?',
        meaning: 'Lets the caller choose without pressure.',
        usageContext: 'Use after offering available slots.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_book_3',
        topicId: 'booking_appointment',
        phrase: 'Let me repeat the details to be sure.',
        meaning: 'Signals a careful confirmation of the arrangement.',
        usageContext: 'Use before the final date and time.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_book_4',
        topicId: 'booking_appointment',
        phrase: 'Could you confirm your email address for the reminder?',
        meaning: 'Requests a contact detail for the appointment confirmation.',
        usageContext: 'Use when booking is nearly complete.',
        politenessLevel: PolitenessLevel.formal,
      ),
    ],
    practicePrompts: [
      PracticePrompt(
        id: 'q_book_1',
        callerLine: 'Can I come in sometime next week?',
        contextHint: 'Offer two concrete slots.',
        options: [
          'Anytime is fine.',
          'We have Tuesday at 10:00 or Thursday at 15:00. Which suits you?',
          'I do not know the schedule.',
        ],
        correctIndex: 1,
        explanation:
            'Specific choices help the caller decide and reduce follow-up calls.',
      ),
      PracticePrompt(
        id: 'q_book_2',
        callerLine: 'Thursday afternoon, I suppose.',
        contextHint: 'Confirm the time and sound sure.',
        options: [
          'Thursday at 15:00, then. Let me repeat the details to be sure.',
          'Maybe. I am not certain.',
          'You supposed? That is not a booking.',
        ],
        correctIndex: 0,
        explanation:
            'Confirmation plus a repeat of the details prevents misunderstanding.',
      ),
      PracticePrompt(
        id: 'q_book_3',
        callerLine: 'Yes, that is right. Is there anything else?',
        contextHint: 'Ask for a reminder detail and close politely.',
        options: [
          'Nothing. Goodbye.',
          'Call us again tomorrow.',
          'Could you confirm your email address for the reminder? Thank you.',
        ],
        correctIndex: 2,
        explanation:
            'Collecting a contact detail and thanking the caller completes the booking call.',
      ),
    ],
  ),
  ConversationTopic(
    id: 'rescheduling',
    categoryId: 'appointments',
    title: 'Confirming & Rescheduling',
    difficulty: 'Intermediate',
    overview:
        'Handle a change-of-plans request by checking availability and restating the new time.',
    guidanceTips: const [
      'Stay neutral when a caller needs to change an appointment.',
      'Check the calendar before suggesting a replacement slot.',
      'Mention the old and new times together so both parties agree.',
    ],
    exampleDialogue: const [
      DialogueTurn(
        speaker: 'Caller',
        text: 'I am sorry, but I cannot make the appointment on Monday.',
        coachingNote: 'The caller is apologizing; respond calmly.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'I understand. Let me check what is available this week.',
        coachingNote: 'Acknowledge first, then take action.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'We can move Monday at 09:00 to Wednesday at 11:00. Would that work?',
        coachingNote: 'Clearly connect the old and new times.',
      ),
      DialogueTurn(
        speaker: 'Caller',
        text: 'Wednesday at 11:00 is perfect. Thank you.',
        coachingNote: 'A short confirmation closes the change request.',
      ),
    ],
    keyPhrases: const [
      PhraseItem(
        id: 'p_resched_1',
        topicId: 'rescheduling',
        phrase: 'I understand. Let me check what is available.',
        meaning: 'Acknowledges the change before offering options.',
        usageContext: 'Use when a caller cannot keep an appointment.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_resched_2',
        topicId: 'rescheduling',
        phrase: 'We can move Monday at 09:00 to Wednesday at 11:00.',
        meaning: 'States the old and new times in one sentence.',
        usageContext: 'Use after confirming a replacement slot.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_resched_3',
        topicId: 'rescheduling',
        phrase: 'Would that work for you?',
        meaning: 'Checks that the proposed time is acceptable.',
        usageContext: 'Use after suggesting a new slot.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_resched_4',
        topicId: 'rescheduling',
        phrase: 'I have updated the booking to Wednesday at 11:00.',
        meaning: 'Confirms the change has been made.',
        usageContext: 'Use at the end of a rescheduling call.',
        politenessLevel: PolitenessLevel.formal,
      ),
    ],
    practicePrompts: [
      PracticePrompt(
        id: 'q_resched_1',
        callerLine: 'I need to cancel Monday. I am sorry.',
        contextHint: 'Acknowledge, then check options.',
        options: [
          'I understand. Let me check what is available this week.',
          'Cancellations are a problem.',
          'Then do not come at all.',
        ],
        correctIndex: 0,
        explanation:
            'A calm acknowledgement keeps the relationship positive before you solve the problem.',
      ),
      PracticePrompt(
        id: 'q_resched_2',
        callerLine: 'Is Wednesday at 11:00 still free?',
        contextHint: 'Confirm and connect the new time to the old one.',
        options: [
          'Maybe, I have not looked.',
          'Yes. We can move Monday at 09:00 to Wednesday at 11:00.',
          'Wednesday is always free.',
        ],
        correctIndex: 1,
        explanation:
            'Mentioning both times makes the change unambiguous.',
      ),
      PracticePrompt(
        id: 'q_resched_3',
        callerLine: 'That works. Can you send the update?',
        contextHint: 'Confirm the change and the next action.',
        options: [
          'I have updated the booking to Wednesday at 11:00 and will send the confirmation.',
          'I will maybe send something.',
          'You can check the website.',
        ],
        correctIndex: 0,
        explanation:
            'State the new time and the follow-up action so the caller knows what to expect.',
      ),
    ],
  ),
  ConversationTopic(
    id: 'transfers_holds',
    categoryId: 'workplace',
    title: 'Transfers & Putting Callers on Hold',
    difficulty: 'Intermediate',
    overview:
        'Explain what you are doing before a transfer or hold and return with a clear update.',
    guidanceTips: const [
      'Always ask permission before placing a caller on hold.',
      'Say who you are transferring to and why the transfer is happening.',
      'If the wait continues, return every thirty seconds with a short update.',
    ],
    exampleDialogue: const [
      DialogueTurn(
        speaker: 'Caller',
        text: 'I need the billing team, please.',
        coachingNote: 'The caller has given a clear destination.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Of course. I am transferring you to billing now. May I put you on a brief hold while I connect the call?',
        coachingNote: 'Announce the action and ask permission.',
      ),
      DialogueTurn(
        speaker: 'Caller',
        text: 'Yes, that is fine.',
        coachingNote: 'Permission granted; keep the hold short.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Thank you for waiting. I am still connecting you and should have an answer within a minute.',
        coachingNote: 'Return with an update instead of silent waiting.',
      ),
    ],
    keyPhrases: const [
      PhraseItem(
        id: 'p_hold_1',
        topicId: 'transfers_holds',
        phrase: 'May I put you on a brief hold?',
        meaning: 'Asks permission before leaving the caller waiting.',
        usageContext: 'Use before pressing hold.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_hold_2',
        topicId: 'transfers_holds',
        phrase: 'I am transferring you to billing now.',
        meaning: 'Tells the caller exactly what is happening.',
        usageContext: 'Use immediately before a warm transfer.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_hold_3',
        topicId: 'transfers_holds',
        phrase: 'Thank you for waiting. I am still connecting you.',
        meaning: 'Acknowledges the wait and gives a status update.',
        usageContext: 'Use when returning from a long hold.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_hold_4',
        topicId: 'transfers_holds',
        phrase: 'I should have an answer within a minute.',
        meaning: 'Gives the caller a realistic expectation.',
        usageContext: 'Use when the wait will continue briefly.',
        politenessLevel: PolitenessLevel.neutral,
      ),
    ],
    practicePrompts: [
      PracticePrompt(
        id: 'q_hold_1',
        callerLine: 'I need someone in billing.',
        contextHint: 'Announce the transfer and ask permission.',
        options: [
          'Of course. May I put you on a brief hold while I connect you to billing?',
          'Just wait, I guess.',
          'Billing never answers.',
        ],
        correctIndex: 0,
        explanation:
            'Permission and a named destination make the transfer respectful and clear.',
      ),
      PracticePrompt(
        id: 'q_hold_2',
        callerLine: 'I have been waiting a while.',
        contextHint: 'Return with an honest update.',
        options: [
          'Thank you for waiting. I am still connecting you and should have an answer within a minute.',
          'I forgot about you.',
          'Hold again, no explanation.',
        ],
        correctIndex: 0,
        explanation:
            'Thanking the caller and giving a timeframe shows that you are still present.',
      ),
      PracticePrompt(
        id: 'q_hold_3',
        callerLine: 'Can you just send me to whoever handles refunds?',
        contextHint: 'Confirm the destination before transferring.',
        options: [
          'Send me a letter first.',
          'I am transferring you to the refunds team now.',
          'Nobody handles that.',
        ],
        correctIndex: 1,
        explanation:
            'A direct transfer statement confirms the caller’s request without extra delay.',
      ),
    ],
  ),
  ConversationTopic(
    id: 'troubleshooting',
    categoryId: 'workplace',
    title: 'Support & Troubleshooting',
    difficulty: 'Advanced',
    overview:
        'Diagnose a problem with focused questions, summarize what you heard, and agree on next steps.',
    guidanceTips: const [
      'Ask one diagnostic question at a time and listen before moving on.',
      'Repeat the problem back to the caller to confirm understanding.',
      'End with a specific action, owner, and expected timeframe.',
    ],
    exampleDialogue: const [
      DialogueTurn(
        speaker: 'Caller',
        text: 'My internet keeps dropping every few minutes.',
        coachingNote: 'The caller describes a recurring symptom.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Thank you for explaining that. Does it happen on one device or on all of them?',
        coachingNote: 'A focused question narrows the cause.',
      ),
      DialogueTurn(
        speaker: 'Caller',
        text: 'All of them, and the router light is blinking orange.',
        coachingNote: 'New detail points to the connection, not one device.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'So the issue affects every device and the router light is orange. I will run a line test now and call you back within thirty minutes.',
        coachingNote: 'Summarize, then state the action and timeframe.',
      ),
    ],
    keyPhrases: const [
      PhraseItem(
        id: 'p_support_1',
        topicId: 'troubleshooting',
        phrase: 'Thank you for explaining that.',
        meaning: 'Acknowledges the caller before asking more questions.',
        usageContext: 'Use after a detailed problem description.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_support_2',
        topicId: 'troubleshooting',
        phrase: 'Does it happen on one device or on all of them?',
        meaning: 'A focused either-or diagnostic question.',
        usageContext: 'Use when narrowing a technical issue.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_support_3',
        topicId: 'troubleshooting',
        phrase: 'So the issue affects every device. Have I understood correctly?',
        meaning: 'Checks your understanding before acting.',
        usageContext: 'Use before proposing a fix.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_support_4',
        topicId: 'troubleshooting',
        phrase: 'I will run a line test and call you back within thirty minutes.',
        meaning: 'States the action, owner, and timeframe.',
        usageContext: 'Use when closing a support call.',
        politenessLevel: PolitenessLevel.formal,
      ),
    ],
    practicePrompts: [
      PracticePrompt(
        id: 'q_support_1',
        callerLine: 'My internet keeps dropping.',
        contextHint: 'Ask one focused diagnostic question.',
        options: [
          'Does it happen on one device or on all of them?',
          'Buy a new router immediately.',
          'I cannot help with that at all.',
        ],
        correctIndex: 0,
        explanation:
            'A single either-or question gives useful information without overwhelming the caller.',
      ),
      PracticePrompt(
        id: 'q_support_2',
        callerLine: 'All devices, and the light is orange.',
        contextHint: 'Summarize before moving on.',
        options: [
          'So every device is affected and the light is orange. Have I understood correctly?',
          'Orange is probably fine.',
          'I did not hear you.',
        ],
        correctIndex: 0,
        explanation:
            'Summarizing confirms the facts and shows the caller you were listening.',
      ),
      PracticePrompt(
        id: 'q_support_3',
        callerLine: 'Okay, what happens now?',
        contextHint: 'Give an action, owner, and timeframe.',
        options: [
          'I will run a line test and call you back within thirty minutes.',
          'Wait and see.',
          'Maybe someone will email you.',
        ],
        correctIndex: 0,
        explanation:
            'A specific next step and timeframe make the support call actionable.',
      ),
    ],
  ),
  ConversationTopic(
    id: 'voicemail',
    categoryId: 'followups',
    title: 'Leaving a Clear Voicemail',
    difficulty: 'Beginner',
    overview:
        'Record a concise message with your identity, purpose, callback number, and expected availability.',
    guidanceTips: const [
      'State your name and number slowly enough to be written down.',
      'Give one clear reason for the call instead of a long story.',
      'Repeat your number at the end and mention when you are reachable.',
    ],
    exampleDialogue: const [
      DialogueTurn(
        speaker: 'Voicemail',
        text: 'You have reached Daniel. Please leave a message after the tone.',
        coachingNote: 'The tone signals the start of your message.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Hello Daniel, this is Priya from the library team. I am calling about your reserved book.',
        coachingNote: 'Name, organization, and purpose come first.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Please call me back at 555-0142. I am available until 16:00 today.',
        coachingNote: 'Number and availability make a callback easy.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'That number again is 555-0142. Thank you, goodbye.',
        coachingNote: 'Repeating the number reduces errors.',
      ),
    ],
    keyPhrases: const [
      PhraseItem(
        id: 'p_voicemail_1',
        topicId: 'voicemail',
        phrase: 'Hello, this is Priya from the library team.',
        meaning: 'Identifies the caller and organization.',
        usageContext: 'Use at the start of a voicemail.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_voicemail_2',
        topicId: 'voicemail',
        phrase: 'I am calling about your reserved book.',
        meaning: 'States the purpose in one short sentence.',
        usageContext: 'Use after your introduction.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_voicemail_3',
        topicId: 'voicemail',
        phrase: 'Please call me back at 555-0142.',
        meaning: 'Gives an explicit callback request and number.',
        usageContext: 'Use near the end of the message.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_voicemail_4',
        topicId: 'voicemail',
        phrase: 'That number again is 555-0142. Thank you, goodbye.',
        meaning: 'Repeats the number and closes politely.',
        usageContext: 'Use as the final line of a voicemail.',
        politenessLevel: PolitenessLevel.formal,
      ),
    ],
    practicePrompts: [
      PracticePrompt(
        id: 'q_voicemail_1',
        callerLine: 'The beep sounds. You have thirty seconds.',
        contextHint: 'Start with identity and purpose.',
        options: [
          'Hello, this is Priya from the library team. I am calling about your reserved book.',
          'Uh, hi, it is me. Call me.',
          'I do not know why I am calling.',
        ],
        correctIndex: 0,
        explanation:
            'Identity plus purpose helps the listener act on the message immediately.',
      ),
      PracticePrompt(
        id: 'q_voicemail_2',
        callerLine: 'You need to leave a number, and the recipient may not know your voice.',
        contextHint: 'Give a callback number and availability.',
        options: [
          'Please call me back at 555-0142. I am available until 16:00 today.',
          'You know my number already.',
          'I will call again someday.',
        ],
        correctIndex: 0,
        explanation:
            'A number and a time window make the message complete and actionable.',
      ),
      PracticePrompt(
        id: 'q_voicemail_3',
        callerLine: 'The number is long and easy to mishear.',
        contextHint: 'Repeat the number before ending.',
        options: [
          'That number again is 555-0142. Thank you, goodbye.',
          'Bye.',
          'Good luck writing that down.',
        ],
        correctIndex: 0,
        explanation:
            'Repeating the number slowly is a simple courtesy in voicemail etiquette.',
      ),
    ],
  ),
  ConversationTopic(
    id: 'closing_calls',
    categoryId: 'followups',
    title: 'Clarifying & Ending a Call',
    difficulty: 'Beginner',
    overview:
        'Confirm what was agreed, check for final questions, and end the call warmly.',
    guidanceTips: const [
      'Summarize the agreed action before saying goodbye.',
      'Ask whether the caller needs anything else.',
      'Let the caller end the call after both parties have confirmed the details.',
    ],
    exampleDialogue: const [
      DialogueTurn(
        speaker: 'You',
        text: 'Let me confirm: I will send the updated schedule by email today.',
        coachingNote: 'A final summary prevents confusion.',
      ),
      DialogueTurn(
        speaker: 'Caller',
        text: 'Yes, that is correct. Thank you for your help.',
        coachingNote: 'The caller confirms the agreed action.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'You are very welcome. Is there anything else I can help with?',
        coachingNote: 'A final check shows care before ending.',
      ),
      DialogueTurn(
        speaker: 'Caller',
        text: 'No, that is everything. Goodbye.',
        coachingNote: 'The caller closes the exchange.',
      ),
      DialogueTurn(
        speaker: 'You',
        text: 'Goodbye, and have a pleasant afternoon.',
        coachingNote: 'A warm closing leaves a positive final impression.',
      ),
    ],
    keyPhrases: const [
      PhraseItem(
        id: 'p_close_1',
        topicId: 'closing_calls',
        phrase: 'Let me confirm: I will send the updated schedule today.',
        meaning: 'Restates the agreed next action.',
        usageContext: 'Use just before ending a call.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_close_2',
        topicId: 'closing_calls',
        phrase: 'Is there anything else I can help with?',
        meaning: 'Checks for remaining questions politely.',
        usageContext: 'Use after the main request is resolved.',
        politenessLevel: PolitenessLevel.formal,
      ),
      PhraseItem(
        id: 'p_close_3',
        topicId: 'closing_calls',
        phrase: 'You are very welcome.',
        meaning: 'Accepts thanks warmly.',
        usageContext: 'Use after the caller says thank you.',
        politenessLevel: PolitenessLevel.neutral,
      ),
      PhraseItem(
        id: 'p_close_4',
        topicId: 'closing_calls',
        phrase: 'Goodbye, and have a pleasant afternoon.',
        meaning: 'Ends the call with a friendly wish.',
        usageContext: 'Use as the final line of a daytime call.',
        politenessLevel: PolitenessLevel.formal,
      ),
    ],
    practicePrompts: [
      PracticePrompt(
        id: 'q_close_1',
        callerLine: 'So you will email it today?',
        contextHint: 'Confirm the action clearly.',
        options: [
          'Let me confirm: I will send the updated schedule by email today.',
          'Probably, maybe.',
          'I said something like that.',
        ],
        correctIndex: 0,
        explanation:
            'A precise confirmation reassures the caller that the action is understood.',
      ),
      PracticePrompt(
        id: 'q_close_2',
        callerLine: 'Thank you, that is all I needed.',
        contextHint: 'Acknowledge thanks and check for anything else.',
        options: [
          'You are very welcome. Is there anything else I can help with?',
          'Fine, bye.',
          'No need to thank me.',
        ],
        correctIndex: 0,
        explanation:
            'Warm thanks plus a final check keeps the call courteous to the end.',
      ),
      PracticePrompt(
        id: 'q_close_3',
        callerLine: 'Goodbye.',
        contextHint: 'Close warmly.',
        options: [
          'Goodbye, and have a pleasant afternoon.',
          'Hanging up now.',
          'Wait, one more thing.',
        ],
        correctIndex: 0,
        explanation:
            'A friendly closing wish is a simple way to end on a positive note.',
      ),
    ],
  ),
];

TopicCategory? findCategoryById(String id) {
  for (final category in topicCategories) {
    if (category.id == id) return category;
  }
  return null;
}

IconData iconForCategory(String categoryKey) {
  return switch (categoryKey) {
    'greetings' => Icons.waving_hand_rounded,
    'appointments' => Icons.calendar_month_rounded,
    'workplace' => Icons.work_rounded,
    'followups' => Icons.call_end_rounded,
    _ => Icons.phone_in_talk_rounded,
  };
}

ConversationTopic? findTopicById(String id) {
  for (final topic in curriculumTopics) {
    if (topic.id == id) return topic;
  }
  return null;
}

PhraseItem? findPhraseById(String id) {
  for (final topic in curriculumTopics) {
    for (final phrase in topic.keyPhrases) {
      if (phrase.id == id) return phrase;
    }
  }
  return null;
}

TopicCategory? categoryForTopic(ConversationTopic topic) =>
    findCategoryById(topic.categoryId);

List<ConversationTopic> topicsForCategory(String categoryId) => curriculumTopics
    .where((topic) => topic.categoryId == categoryId)
    .toList(growable: false);

String categoryTitleFor(String categoryId) =>
    findCategoryById(categoryId)?.title ?? 'Telephone Practice';

List<PhraseItem> get allCurriculumPhrases => [
      for (final topic in curriculumTopics) ...topic.keyPhrases,
    ];

int get totalPracticePrompts => curriculumTopics.fold<int>(
      0,
      (total, topic) => total + topic.practicePrompts.length,
    );

PhraseItem dailyPhrase(DateTime date) {
  final phrases = allCurriculumPhrases;
  final index = (date.year + date.month * 31 + date.day) % phrases.length;
  return phrases[index];
}

ConversationTopic nextRecommendedTopic(Set<String> completedTopicIds) {
  for (final topic in curriculumTopics) {
    if (!completedTopicIds.contains(topic.id)) return topic;
  }
  return curriculumTopics.first;
}
