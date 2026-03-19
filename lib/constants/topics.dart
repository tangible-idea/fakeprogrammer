const Map<String, String> kCategoryEmojis = {
  'Language': '🔤',
  'Tech': '💻',
  'Science': '🔬',
  'Philosophy': '🔮',
  'Art': '🎨',
  'Music': '🎵',
  'Nature': '🌿',
  'Society': '🏙️',
  'History': '📜',
  'Math': '📐',
  'Cinema': '🎬',
  'Psychology': '🧠',
  'Economy': '📈',
  'Game': '🎮',
  'Internet': '🌐',
  'Food': '🍜',
  'Space': '🌌',
  'Weird': '👁️',
};

const Map<String, List<String>> kDifficultyCategories = {
  'Beginner': ['Food', 'Nature', 'Game', 'Internet', 'Cinema', 'Weird'],
  'Intermediate': ['Language', 'Society', 'History', 'Music', 'Art', 'Economy'],
  'Advanced': ['Science', 'Tech', 'Philosophy', 'Math', 'Psychology', 'Space'],
};

const Map<String, List<String>> kTopicsByCategory = {
  'Language': [
    'Palindrome', 'Onomatopoeia', 'Oxymoron',
    'Euphemism', 'Spoonerism', 'Portmanteau',
  ],
  'Tech': [
    'Quantum Computing', 'Neural Network', 'Blockchain',
    'Deepfake', 'Dark Pattern', 'Zero-day',
  ],
  'Science': [
    'Black Hole', 'Dark Matter', 'CRISPR',
    'Bioluminescence', 'String Theory', 'Entropy',
  ],
  'Philosophy': [
    'Nihilism', 'Existentialism', 'Solipsism',
    'Determinism', 'Absurdism', 'Stoicism',
  ],
  'Art': [
    'Dadaism', "Trompe-l'oeil", 'Chiaroscuro',
    'Kitsch', 'Surrealism', 'Iconoclasm',
  ],
  'Music': [
    'Counterpoint', 'Polyrhythm', 'Leitmotif',
    'Dissonance', 'Syncopation', 'Retrograde',
  ],
  'Nature': [
    'Symbiosis', 'Mycelium', 'Murmuration',
    'Metamorphosis', 'Camouflage',
  ],
  'Society': [
    'Gentrification', 'Herd Mentality', 'Social Contract',
    'Gaslighting', 'Impostor Syndrome', 'Cancel Culture',
  ],
  'History': [
    'Renaissance', 'Silk Road', 'Cold War',
    'Printing Press', 'Crusades', 'Black Death',
  ],
  'Math': [
    'Möbius Strip', 'Chaos Theory', 'Fibonacci Spiral',
    'Infinity', 'Paradox', "Zeno's Paradox",
  ],
  'Cinema': [
    'MacGuffin', 'Unreliable Narrator', 'Jump Cut',
    'Found Footage', 'Cliffhanger', 'Red Herring',
  ],
  'Psychology': [
    'Cognitive Dissonance', 'Uncanny Valley', 'Placebo Effect',
    'Dunning-Kruger', 'Anchoring Bias', 'Confirmation Bias',
  ],
  'Economy': [
    'Pyramid Scheme', 'Tragedy of Commons', 'Dead Cat Bounce',
    'Dark Pool', 'Invisible Hand',
  ],
  'Game': [
    "Prisoner's Dilemma", 'Easter Egg', 'Speedrun',
    'Sandbox Mode', 'Permadeath',
  ],
  'Internet': [
    'Meme', 'Dark Web', 'Doomscrolling',
    'Catfish', 'Deepfake Wiki',
  ],
  'Food': [
    'Umami', 'Molecular Gastronomy',
    'Fermentation', 'Maillard Reaction',
  ],
  'Space': [
    'Dyson Sphere', 'Wormhole', 'Singularity',
    'Red Dwarf', 'Cosmic Inflation',
  ],
  'Weird': [
    'Spontaneous Combustion', 'Mandela Effect', 'Déjà Vu',
    "Schrödinger's Cat", 'Fermi Paradox',
  ],
};
