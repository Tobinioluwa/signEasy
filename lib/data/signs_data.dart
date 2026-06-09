// lib/data/signs_data.dart
import '../models/sign.dart';

const List<String> kCategories = [
  'All',
  'Greetings',
  'Emergency',
  'Market',
  'School',
  'Health',
  'Alphabet',
];

const List<Sign> kSigns = [
  // ── GREETINGS ──────────────────────────────────────────────
  Sign(
    id: 'g1',
    word: 'Hello',
    category: 'Greetings',
    gestureEmoji: '👋',
    gestureDescription:
        'Open your right hand flat, fingers together. Hold it near your forehead and sweep it outward to the side in a relaxed wave.',
    usageExample: 'Use when meeting someone for the first time or greeting a friend.',
  ),
  Sign(
    id: 'g2',
    word: 'Good Morning',
    category: 'Greetings',
    gestureEmoji: '🌅',
    gestureDescription:
        'Place your right forearm horizontally across your body. Raise it upward in an arc, like the sun rising, while your left arm stays flat as the horizon.',
    usageExample: 'Used as a morning greeting before noon.',
  ),
  Sign(
    id: 'g3',
    word: 'Thank You',
    category: 'Greetings',
    gestureEmoji: '🙏',
    gestureDescription:
        'Bring your flat right hand to your chin, fingers pointing up. Move it forward and slightly downward away from your face, as if tossing gratitude outward.',
    usageExample: 'Express appreciation after receiving help or a gift.',
  ),
  Sign(
    id: 'g4',
    word: 'Please',
    category: 'Greetings',
    gestureEmoji: '🤲',
    gestureDescription:
        'Place your open right hand flat on your chest. Move it in a slow circular clockwise motion over your heart.',
    usageExample: 'Use when making a polite request.',
  ),
  Sign(
    id: 'g5',
    word: 'Goodbye',
    category: 'Greetings',
    gestureEmoji: '🤚',
    gestureDescription:
        'Hold your open hand up, palm facing outward. Bend and straighten all four fingers together repeatedly — like a gentle flapping wave.',
    usageExample: 'Use when parting ways with someone.',
  ),
  Sign(
    id: 'g6',
    word: 'Yes',
    category: 'Greetings',
    gestureEmoji: '✊',
    gestureDescription:
        'Make a fist with your right hand. Nod it up and down at the wrist, like a head nodding in agreement.',
    usageExample: 'Affirmative response to a question.',
  ),
  Sign(
    id: 'g7',
    word: 'No',
    category: 'Greetings',
    gestureEmoji: '✌️',
    gestureDescription:
        'Extend your index and middle fingers. Bring them together quickly to touch your thumb — like a snapping motion.',
    usageExample: 'Negative response to a question.',
  ),
  Sign(
    id: 'g8',
    word: 'My Name Is',
    category: 'Greetings',
    gestureEmoji: '🤙',
    gestureDescription:
        'Tap the middle finger of your right H-hand (index and middle fingers extended) twice on the back of your left H-hand.',
    usageExample: 'Use to introduce yourself at the start of a conversation.',
  ),

  // ── EMERGENCY ──────────────────────────────────────────────
  Sign(
    id: 'e1',
    word: 'Help',
    category: 'Emergency',
    gestureEmoji: '🆘',
    gestureDescription:
        'Make a thumbs-up with your right hand and place it on your open left palm. Raise both hands upward together.',
    usageExample: 'Use urgently when you need immediate assistance.',
  ),
  Sign(
    id: 'e2',
    word: 'Emergency',
    category: 'Emergency',
    gestureEmoji: '🚨',
    gestureDescription:
        'Hold both E-hands (fingers curled, thumbs out) in front of you. Rotate them alternately in quick circular motions, mimicking flashing lights.',
    usageExample: 'Signal a serious or life-threatening situation.',
  ),
  Sign(
    id: 'e3',
    word: 'Police',
    category: 'Emergency',
    gestureEmoji: '👮',
    gestureDescription:
        'Form a C-shape with your right hand and place it on the left side of your chest — where a badge would be — tapping twice.',
    usageExample: 'Use to call for or refer to law enforcement.',
  ),
  Sign(
    id: 'e4',
    word: 'Hospital',
    category: 'Emergency',
    gestureEmoji: '🏥',
    gestureDescription:
        'Use your right H-hand (index and middle fingers extended). Draw a small plus sign (+) on your upper left arm.',
    usageExample: 'Use to ask for or direct someone to a hospital.',
  ),
  Sign(
    id: 'e5',
    word: 'Fire',
    category: 'Emergency',
    gestureEmoji: '🔥',
    gestureDescription:
        'Hold both open hands in front of you, palms facing your body. Wiggle all fingers rapidly while moving both hands upward alternately — like flickering flames.',
    usageExample: 'Alert others to the presence of fire.',
  ),
  Sign(
    id: 'e6',
    word: 'Stop',
    category: 'Emergency',
    gestureEmoji: '✋',
    gestureDescription:
        'Hold your left hand flat, palm up. Bring the blade of your right hand down sharply onto the left palm.',
    usageExample: 'Command someone to halt an action immediately.',
  ),
  Sign(
    id: 'e7',
    word: 'Pain / Hurt',
    category: 'Emergency',
    gestureEmoji: '😣',
    gestureDescription:
        'Point both index fingers toward each other in front of your body. Twist them in opposite directions simultaneously.',
    usageExample: 'Indicate that you are in physical pain.',
  ),
  Sign(
    id: 'e8',
    word: 'Call an Ambulance',
    category: 'Emergency',
    gestureEmoji: '🚑',
    gestureDescription:
        'Sign CALL (hold a Y-hand — thumb and pinky out — near your ear like a phone) then sign AMBULANCE (rotate both A-hands in alternating circles, like emergency lights).',
    usageExample: 'Request emergency medical transport urgently.',
  ),

  // ── MARKET ──────────────────────────────────────────────────
  Sign(
    id: 'm1',
    word: 'How Much?',
    category: 'Market',
    gestureEmoji: '💰',
    gestureDescription:
        'Hold your right bent hand, palm up, in front of you. Flick it upward at the wrist with a questioning expression on your face.',
    usageExample: 'Ask the price of an item at a market stall.',
  ),
  Sign(
    id: 'm2',
    word: 'Buy',
    category: 'Market',
    gestureEmoji: '🛍️',
    gestureDescription:
        'Start with your right flat-O hand (fingers pinched together) in your left open palm. Move it forward and upward away from the palm.',
    usageExample: 'Express the intention or action of purchasing something.',
  ),
  Sign(
    id: 'm3',
    word: 'Expensive',
    category: 'Market',
    gestureEmoji: '💸',
    gestureDescription:
        'Place your right flat-O hand in your left open palm. Lift it up sharply and open the fingers outward, as if something flew out of your hand.',
    usageExample: 'Indicate that the price of an item is too high.',
  ),
  Sign(
    id: 'm4',
    word: 'Cheap',
    category: 'Market',
    gestureEmoji: '🏷️',
    gestureDescription:
        'Hold your left hand flat, palm down. Bring your right open hand down and brush it under your left hand in a downward sweeping motion.',
    usageExample: 'Indicate that a price is low or affordable.',
  ),
  Sign(
    id: 'm5',
    word: 'Food',
    category: 'Market',
    gestureEmoji: '🍽️',
    gestureDescription:
        'Bring your dominant hand to your mouth, fingers and thumb pinched together (flat-O hand). Tap your lips twice.',
    usageExample: 'Ask for or refer to food generally.',
  ),
  Sign(
    id: 'm6',
    word: 'Water',
    category: 'Market',
    gestureEmoji: '💧',
    gestureDescription:
        'Form a W-hand (index, middle and ring fingers extended). Tap the index finger against your chin twice.',
    usageExample: 'Request or refer to water.',
  ),
  Sign(
    id: 'm7',
    word: 'Reduce Price',
    category: 'Market',
    gestureEmoji: '📉',
    gestureDescription:
        'Hold one flat hand horizontally. With your other open hand, push downward firmly past it — like pressing a price down.',
    usageExample: 'Negotiate a lower price at a market.',
  ),
  Sign(
    id: 'm8',
    word: 'I Want This',
    category: 'Market',
    gestureEmoji: '👆',
    gestureDescription:
        'Point to the item with your index finger, then pull your bent hand toward your chest — as if drawing the item to yourself.',
    usageExample: 'Indicate a specific item you wish to purchase.',
  ),

  // ── SCHOOL ──────────────────────────────────────────────────
  Sign(
    id: 's1',
    word: 'Teacher',
    category: 'School',
    gestureEmoji: '👩‍🏫',
    gestureDescription:
        'Place both flat-O hands at your temples (like sharing knowledge from your mind). Move them forward, then add the PERSON suffix by holding both flat hands downward at your sides.',
    usageExample: 'Refer to a teacher or educator.',
  ),
  Sign(
    id: 's2',
    word: 'Student',
    category: 'School',
    gestureEmoji: '🎒',
    gestureDescription:
        'Sign LEARN (take a flat hand from an open left palm up to your forehead, closing it) then add the PERSON suffix.',
    usageExample: 'Refer to a student or learner.',
  ),
  Sign(
    id: 's3',
    word: 'Book',
    category: 'School',
    gestureEmoji: '📚',
    gestureDescription:
        'Hold both hands flat together, palms touching. Open them outward like opening a book.',
    usageExample: 'Ask for or refer to a book.',
  ),
  Sign(
    id: 's4',
    word: 'Learn',
    category: 'School',
    gestureEmoji: '🧠',
    gestureDescription:
        'Hold your left hand open and flat, palm up. With your right hand, mimic picking something off the left palm and bringing it to your forehead, closing your fingers as you arrive.',
    usageExample: 'Refer to the act of learning or studying.',
  ),
  Sign(
    id: 's5',
    word: 'Write',
    category: 'School',
    gestureEmoji: '✍️',
    gestureDescription:
        'Hold your left hand flat, palm up. With your right hand, pinch your index finger and thumb together and move them across the left palm as if writing.',
    usageExample: 'Indicate the act of writing.',
  ),
  Sign(
    id: 's6',
    word: 'Understand',
    category: 'School',
    gestureEmoji: '💡',
    gestureDescription:
        'Hold your right hand in an S-shape (fist) near your forehead. Flick your index finger upward — like a lightbulb turning on.',
    usageExample: 'Confirm that you have understood something.',
  ),
  Sign(
    id: 's7',
    word: 'Question',
    category: 'School',
    gestureEmoji: '❓',
    gestureDescription:
        'Extend your index finger and trace a question mark shape in the air, ending with a dot at the bottom.',
    usageExample: 'Indicate you have a question or are asking one.',
  ),
  Sign(
    id: 's8',
    word: 'Exam',
    category: 'School',
    gestureEmoji: '📝',
    gestureDescription:
        'Hold both E-hands (index fingers and thumbs forming an E). Move them downward alternately, like writing rapidly on paper.',
    usageExample: 'Refer to a test or examination.',
  ),

  // ── HEALTH ──────────────────────────────────────────────────
  Sign(
    id: 'h1',
    word: 'Doctor',
    category: 'Health',
    gestureEmoji: '👨‍⚕️',
    gestureDescription:
        'Tap the middle finger of your right M-hand (index, middle, ring fingers extended) on the inside of your left wrist — where a pulse is checked.',
    usageExample: 'Refer to a medical doctor.',
  ),
  Sign(
    id: 'h2',
    word: 'Medicine',
    category: 'Health',
    gestureEmoji: '💊',
    gestureDescription:
        'Place the middle finger of your right hand in the palm of your left. Rock it back and forth gently — like mixing medicine.',
    usageExample: 'Refer to medication or drugs.',
  ),
  Sign(
    id: 'h3',
    word: 'Sick',
    category: 'Health',
    gestureEmoji: '🤒',
    gestureDescription:
        'Touch your forehead with the middle finger of your right hand and your stomach with the middle finger of your left simultaneously. Your expression should show discomfort.',
    usageExample: 'Indicate that you or someone else is unwell.',
  ),
  Sign(
    id: 'h4',
    word: 'Fever',
    category: 'Health',
    gestureEmoji: '🌡️',
    gestureDescription:
        'Bend your index finger and run the back of it across your forehead from one side to the other — like checking temperature.',
    usageExample: 'Indicate elevated body temperature.',
  ),
  Sign(
    id: 'h5',
    word: 'Pregnant',
    category: 'Health',
    gestureEmoji: '🤰',
    gestureDescription:
        'Hold your right open hand in front of your stomach with fingers spread, palm facing inward. Move it outward in a curved arc away from your belly.',
    usageExample: 'Refer to pregnancy.',
  ),
  Sign(
    id: 'h6',
    word: 'Hungry',
    category: 'Health',
    gestureEmoji: '😋',
    gestureDescription:
        'Form a C-shape with your right hand at your throat. Move it downward toward your stomach in a single motion.',
    usageExample: 'Express hunger or ask if someone is hungry.',
  ),
  Sign(
    id: 'h7',
    word: 'Deaf',
    category: 'Health',
    gestureEmoji: '🦻',
    gestureDescription:
        'Touch your index finger to your ear, then to the corner of your mouth. Alternatively, move your index finger from ear to mouth in a short line.',
    usageExample: 'Refer to deafness or identify yourself as Deaf.',
  ),
  Sign(
    id: 'h8',
    word: 'Blind',
    category: 'Health',
    gestureEmoji: '👁️',
    gestureDescription:
        'Form a V-hand (index and middle fingers extended). Point the V toward your eyes, then bend the fingers and pull the hand away from your face.',
    usageExample: 'Refer to blindness or visual impairment.',
  ),

  // ── ALPHABET ────────────────────────────────────────────────
  Sign(id: 'a1', word: 'A', category: 'Alphabet', gestureEmoji: '🤛', gestureDescription: 'Make a fist with your thumb resting on the side of your index finger.', usageExample: 'Fingerspell the letter A.', isAlphabet: true),
  Sign(id: 'a2', word: 'B', category: 'Alphabet', gestureEmoji: '🖐️', gestureDescription: 'Hold all four fingers straight up, close together. Tuck your thumb across your palm.', usageExample: 'Fingerspell the letter B.', isAlphabet: true),
  Sign(id: 'a3', word: 'C', category: 'Alphabet', gestureEmoji: '🤏', gestureDescription: 'Curve your fingers and thumb into a C-shape, as if holding a cup.', usageExample: 'Fingerspell the letter C.', isAlphabet: true),
  Sign(id: 'a4', word: 'D', category: 'Alphabet', gestureEmoji: '☝️', gestureDescription: 'Touch the tips of your middle, ring and pinky fingers to your thumb. Point your index finger straight up.', usageExample: 'Fingerspell the letter D.', isAlphabet: true),
  Sign(id: 'a5', word: 'E', category: 'Alphabet', gestureEmoji: '🤞', gestureDescription: 'Curl all four fingers down so their tips touch the top of your thumb.', usageExample: 'Fingerspell the letter E.', isAlphabet: true),
  Sign(id: 'a6', word: 'F', category: 'Alphabet', gestureEmoji: '👌', gestureDescription: 'Touch your index finger tip to your thumb tip to form a circle. Hold the other three fingers straight up.', usageExample: 'Fingerspell the letter F.', isAlphabet: true),
  Sign(id: 'a7', word: 'G', category: 'Alphabet', gestureEmoji: '👉', gestureDescription: 'Point your index finger to the side (horizontally). Your thumb points in the same direction, parallel to the index finger.', usageExample: 'Fingerspell the letter G.', isAlphabet: true),
  Sign(id: 'a8', word: 'H', category: 'Alphabet', gestureEmoji: '✌️', gestureDescription: 'Extend your index and middle fingers together, pointing sideways horizontally.', usageExample: 'Fingerspell the letter H.', isAlphabet: true),
  Sign(id: 'a9', word: 'I', category: 'Alphabet', gestureEmoji: '🤙', gestureDescription: 'Hold up only your pinky finger with your thumb extended outward. All other fingers are curled down.', usageExample: 'Fingerspell the letter I.', isAlphabet: true),
  Sign(id: 'a10', word: 'J', category: 'Alphabet', gestureEmoji: '🤙', gestureDescription: 'Start with the I-hand (pinky up), then trace a J shape in the air by moving downward and curving to the right.', usageExample: 'Fingerspell the letter J.', isAlphabet: true),
  Sign(id: 'a11', word: 'K', category: 'Alphabet', gestureEmoji: '✌️', gestureDescription: 'Point your index finger upward and your middle finger forward diagonally. Your thumb rests between them.', usageExample: 'Fingerspell the letter K.', isAlphabet: true),
  Sign(id: 'a12', word: 'L', category: 'Alphabet', gestureEmoji: '🤙', gestureDescription: 'Extend your thumb upward and your index finger forward — forming an L-shape. All other fingers are curled down.', usageExample: 'Fingerspell the letter L.', isAlphabet: true),
  Sign(id: 'a13', word: 'M', category: 'Alphabet', gestureEmoji: '✊', gestureDescription: 'Tuck your thumb under your index, middle and ring fingers. The three fingers fold over the thumb.', usageExample: 'Fingerspell the letter M.', isAlphabet: true),
  Sign(id: 'a14', word: 'N', category: 'Alphabet', gestureEmoji: '✊', gestureDescription: 'Tuck your thumb under your index and middle fingers only. Two fingers fold over the thumb.', usageExample: 'Fingerspell the letter N.', isAlphabet: true),
  Sign(id: 'a15', word: 'O', category: 'Alphabet', gestureEmoji: '👌', gestureDescription: 'Curve all fingers and your thumb to meet at their tips, forming a round O shape.', usageExample: 'Fingerspell the letter O.', isAlphabet: true),
  Sign(id: 'a16', word: 'P', category: 'Alphabet', gestureEmoji: '👇', gestureDescription: 'Form a K-hand but rotate your wrist so the fingers point downward. Index finger points down, middle finger forward.', usageExample: 'Fingerspell the letter P.', isAlphabet: true),
  Sign(id: 'a17', word: 'Q', category: 'Alphabet', gestureEmoji: '👇', gestureDescription: 'Form a G-hand but rotate your wrist to point your index finger and thumb downward.', usageExample: 'Fingerspell the letter Q.', isAlphabet: true),
  Sign(id: 'a18', word: 'R', category: 'Alphabet', gestureEmoji: '🤞', gestureDescription: 'Cross your middle finger over your index finger and hold them upright. All other fingers are curled down.', usageExample: 'Fingerspell the letter R.', isAlphabet: true),
  Sign(id: 'a19', word: 'S', category: 'Alphabet', gestureEmoji: '✊', gestureDescription: 'Make a fist with your thumb across the front of your fingers — not tucked inside.', usageExample: 'Fingerspell the letter S.', isAlphabet: true),
  Sign(id: 'a20', word: 'T', category: 'Alphabet', gestureEmoji: '✊', gestureDescription: 'Tuck your thumb between your index and middle fingers. Make a fist around it.', usageExample: 'Fingerspell the letter T.', isAlphabet: true),
  Sign(id: 'a21', word: 'U', category: 'Alphabet', gestureEmoji: '✌️', gestureDescription: 'Hold your index and middle fingers straight up and together, side by side. All other fingers are curled down.', usageExample: 'Fingerspell the letter U.', isAlphabet: true),
  Sign(id: 'a22', word: 'V', category: 'Alphabet', gestureEmoji: '✌️', gestureDescription: 'Hold your index and middle fingers up and spread them apart in a V shape.', usageExample: 'Fingerspell the letter V.', isAlphabet: true),
  Sign(id: 'a23', word: 'W', category: 'Alphabet', gestureEmoji: '🖖', gestureDescription: 'Hold your index, middle and ring fingers upright and spread apart. Thumb and pinky are curled in.', usageExample: 'Fingerspell the letter W.', isAlphabet: true),
  Sign(id: 'a24', word: 'X', category: 'Alphabet', gestureEmoji: '☝️', gestureDescription: 'Extend your index finger and bend it into a hook shape. All other fingers are curled down.', usageExample: 'Fingerspell the letter X.', isAlphabet: true),
  Sign(id: 'a25', word: 'Y', category: 'Alphabet', gestureEmoji: '🤙', gestureDescription: 'Extend your thumb and pinky finger outward. Curl your index, middle and ring fingers into your palm.', usageExample: 'Fingerspell the letter Y.', isAlphabet: true),
  Sign(id: 'a26', word: 'Z', category: 'Alphabet', gestureEmoji: '☝️', gestureDescription: 'Point your index finger forward and draw a Z shape in the air with it.', usageExample: 'Fingerspell the letter Z.', isAlphabet: true),
];
