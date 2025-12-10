[
  { first_name: "Joe", last_name: "Doe", email: "joe.doe@example.com", password: "password123", password_confirmation: "password123" },
  { first_name: "Frodo", last_name: "Baggins", email: "frodo.baggins@bagend.me", password: "password123", password_confirmation: "password123" },
  { first_name: "Gandalf", last_name: "The Grey", email: "gandalf.grey@istari.org", password: "password123", password_confirmation: "password123" },
  { first_name: "Legolas", last_name: "Greenleaf", email: "legolas.greenleaf@mirkwood.el", password: "password123", password_confirmation: "password123" },
].each do |user_attrs|
  User.find_or_create_by!(email: user_attrs[:email]) do |user|
    user.first_name = user_attrs[:first_name]
    user.last_name = user_attrs[:last_name]
    user.password = user_attrs[:password]
    user.password_confirmation = user_attrs[:password_confirmation]
  end
end

[
  {
    name: "Book Club",
    description: "A group for readers who enjoy discussing novels, essays, and everything in between.",
    events: [
      { title: "Middle Earth Lore Night", description: "Discuss the deep history of Tolkien world and its creation myths." },
      { title: "Jedi Philosophy Circle", description: "Explore Jedi teachings about balance, attachment, and the Force." },
      { title: "Fellowship of the Ring Discussion", description: "Analyze themes, characters, and symbols in the first volume." },
      { title: "Sith Legends Study", description: "Dive into stories of ancient Sith and their rise and fall." },
      { title: "Rivendell Poetry Session", description: "Read and share poetry inspired by Elven songs and languages." },
      { title: "Star Wars Canon vs Legends Night", description: "Compare modern canon novels with older expanded universe books." },
      { title: "Hobbit Tales Evening", description: "Discuss the lighter side of Middle Earth through The Hobbit and related works." },
      { title: "Clone Wars Episode Reading", description: "Break down adapted scripts and novelizations from the Clone Wars era." },
      { title: "Gondor Histories Meetup", description: "Talk about the line of kings, stewards, and the fall of Numenor." },
      { title: "Lightsaber Duel Narratives", description: "Read and analyze written depictions of famous duels." },
      { title: "Shire Cozy Reading Night", description: "A quiet session focused on peaceful and pastoral passages." },
      { title: "Rebel Alliance Memoirs", description: "Discuss books that follow pilots, spies, and rebels." },
      { title: "Entish Storytime", description: "Take it slow with long, reflective passages from Tolkien works." },
      { title: "Galactic Politics Discussion", description: "Talk about the Republic, the Empire, and political allegories." },
      { title: "Mordor and the Nature of Evil", description: "A deep thematic discussion on corruption, power, and redemption." }
    ]
  },
  {
    name: "Hiking Group",
    description: "Outdoor enthusiasts exploring local trails and organizing weekend hikes.",
    events: [
      { title: "Mount Doom Challenge Hike", description: "A strenuous hill climb inspired by Frodo final ascent." },
      { title: "Dagobah Swamp Trek", description: "A muddy forest hike reminiscent of Yoda hidden world." },
      { title: "Fangorn Forest Walk", description: "A dense wooded hike with tall trees and quiet paths." },
      { title: "Hoth Winter Snow March", description: "A cold weather hike that tests endurance and gear." },
      { title: "Rohan Plains Run", description: "A fast paced hike across open grasslands and rolling hills." },
      { title: "Endor Forest Expedition", description: "A loop through lush woods, imagining Ewoks above." },
      { title: "Mirkwood Twilight Trail", description: "An evening hike with headlamps through dense forest." },
      { title: "Tatooine Desert Trek", description: "A dry, sandy route emphasizing hydration and sun safety." },
      { title: "Paths of the Dead Cave Hike", description: "A spooky cave and tunnel adventure for brave hikers." },
      { title: "Bespin Ridge Skywalk", description: "A high elevation trail with big vistas and photo stops." },
      { title: "Helms Deep Cliff Path", description: "Hiking along a rocky ridge that feels like a fortress wall." },
      { title: "Jedi Temple Stair Climb", description: "A stair heavy route that focuses on leg strength." },
      { title: "Lothlorien Golden Leaves Walk", description: "A fall foliage hike under golden canopies." },
      { title: "Kashyyyk Tree Line Ascent", description: "A steep forest climb inspired by Wookiee homeworld." },
      { title: "Gollum Grotto Scramble", description: "A rock hopping route near streams and small caves." }
    ]
  },
  {
    name: "Tech Circle",
    description: "A community for tech lovers sharing knowledge on software, gadgets, and innovation.",
    events: [
      { title: "Droid Engineering Lab", description: "Build simple robots inspired by R2 D2 and BB 8." },
      { title: "Palantir Networking Session", description: "Discuss long distance communication and network protocols." },
      { title: "Lightsaber Coding Night", description: "Program LED sabers with sound, motion, and custom effects." },
      { title: "Elven Encryption Talk", description: "Explore beautiful and secure encryption algorithm design." },
      { title: "Force Prediction AI Workshop", description: "Use machine learning to predict outcomes in themed datasets." },
      { title: "Mithril Hardware Review", description: "Check out ultralight laptops and strong materials." },
      { title: "Starship Systems Simulation", description: "Model hyperdrive like routing and failure scenarios." },
      { title: "Dwarven Forge 3D Printing", description: "Print miniature LOTR props and terrain with 3D printers." },
      { title: "Holocron Data Storage Study", description: "Discuss archival storage and immutable data structures." },
      { title: "Gondor Server Security", description: "Learn how to defend your digital fortress from attack." },
      { title: "Rebel Hackathon", description: "Work in teams to solve themed coding challenges." },
      { title: "R2 D2 Signal Workshop", description: "Generate and decode beeps as simple data streams." },
      { title: "Runes and Code Night", description: "Write code with readable, rune inspired naming and style." },
      { title: "Hyperdrive Optimization Lab", description: "Practice performance tuning on heavy compute tasks." },
      { title: "Fellowship Tech Demo Day", description: "Members showcase LOTR or Star Wars themed tech projects." }
    ]
  },
  {
    name: "Photography Collective",
    description: "Amateur and professional photographers meeting to practice and critique work.",
    events: [
      { title: "Shire Sunrise Photo Walk", description: "Capture soft morning light in fields and gardens." },
      { title: "Tatooine Desert Light Study", description: "Experiment with harsh light and long shadows." },
      { title: "Rivendell Waterfall Shoot", description: "Practice long exposure shots at local falls." },
      { title: "Coruscant Night Cityscape", description: "Photograph urban lights and towering buildings." },
      { title: "Fangorn Forest Texture Hunt", description: "Focus on bark, moss, and forest details." },
      { title: "Hoth Snow Contrast Session", description: "Work with bright snow scenes and exposure control." },
      { title: "Endor Forest Motion Blur", description: "Capture motion of bikers or runners among trees." },
      { title: "Gondor Architecture Tour", description: "Shoot old buildings that feel like stone citadels." },
      { title: "Starfighter Long Exposure", description: "Light painting themed after starship trails." },
      { title: "Moria Low Light Challenge", description: "Practice shooting in very dark indoor settings." },
      { title: "Jedi Portrait Workshop", description: "Create character portraits with dramatic lighting." },
      { title: "Lothlorien Golden Hour Session", description: "Use warm evening light among tall trees." },
      { title: "Cloud City Reflections Walk", description: "Shoot reflections in glass, water, and metal." },
      { title: "Mount Doom Silhouette Shoot", description: "Capture strong silhouettes on horizon lines." },
      { title: "Rebel Base Documentary Style", description: "Practice candid, story focused photography at events." }
    ]
  },
  {
    name: "Cooking Crew",
    description: "Food lovers gathering to exchange recipes and cook meals together.",
    events: [
      { title: "Hobbit Feast Night", description: "Prepare hearty Shire inspired dishes with multiple courses." },
      { title: "Blue Milk Dessert Lab", description: "Create fun Star Wars themed sweets and drinks." },
      { title: "Elven Lembas Baking Session", description: "Bake travel friendly bread and talk food preservation." },
      { title: "Jedi Temple Cafeteria Menu", description: "Cook light, balanced meals inspired by Jedi discipline." },
      { title: "Rohan Roast Dinner", description: "Focus on roasted meats and rustic sides." },
      { title: "Tatooine Street Food Night", description: "Experiment with spicy skewers and flatbreads." },
      { title: "Gondor Royal Banquet", description: "Create an elegant, plated dinner experience." },
      { title: "Ewok Forest Snacks", description: "Prepare simple, campfire friendly treats." },
      { title: "Mordor Fiery Spice Challenge", description: "Cook with bold spices and hot sauces." },
      { title: "Naboo Garden Cuisine", description: "Make fresh dishes based on vegetables and herbs." },
      { title: "Ent Draft Smoothie Bar", description: "Blend green smoothies with magical names." },
      { title: "Cantina Small Plates", description: "Serve a variety of shareable appetizers." },
      { title: "Dwarven Tavern Stew Night", description: "Two or more stew options with bread and ale themed drinks." },
      { title: "Alderaan Brunch Tribute", description: "A peaceful brunch menu in memory of a lost world." },
      { title: "Galactic Bake Off", description: "Friendly competition for the best themed dessert." }
    ]
  },
  {
    name: "Cycling Squad",
    description: "A social group for people who enjoy road cycling and long bike adventures.",
    events: [
      { title: "Rohan Rider Speed Run", description: "A fast paced group ride across open paths." },
      { title: "Speeder Bike Endor Dash", description: "A forest ride with lots of twists and turns." },
      { title: "Tour of Gondor Hills", description: "A hilly route with several long climbs." },
      { title: "Trench Run Time Trial", description: "Ride a narrow bike path against the clock." },
      { title: "Shire Leisure Cruise", description: "Casual ride through parks and neighborhoods." },
      { title: "Podracer Sprint Session", description: "Intervals focused on explosive acceleration." },
      { title: "Misty Mountains Climbing Day", description: "A challenging climb heavy route." },
      { title: "Kessel Run Distance Ride", description: "A long endurance ride aimed at steady pacing." },
      { title: "Helms Deep Fortress Loop", description: "Ride around an old fort or castle like structure." },
      { title: "Jedi Training Recovery Ride", description: "Light spinning focused on form and breathing." },
      { title: "Gondor City Circuit", description: "Urban loop with frequent turns and short efforts." },
      { title: "Cloud City Skyline Ride", description: "High vantage point route with scenic views." },
      { title: "Moria Tunnel Path", description: "Ride through tunnels or underpasses where allowed." },
      { title: "Tatooine Heat Conditioning Ride", description: "Short hot weather ride with many hydration stops." },
      { title: "Fellowship Group Tour", description: "Inclusive ride where no one is left behind." }
    ]
  },
  {
    name: "Gardening Guild",
    description: "Members interested in plants, home gardening, and sustainable growing practices.",
    events: [
      { title: "Shire Vegetable Patch Workshop", description: "Plan a cozy, productive vegetable garden." },
      { title: "Dagobah Swamp Plant Study", description: "Learn about moisture loving plants and bog gardens." },
      { title: "Lothlorien Tree Care Class", description: "Discuss pruning and long term tree health." },
      { title: "Endor Forest Understory Tour", description: "Explore shade plants that thrive under trees." },
      { title: "Ent Garden Talk", description: "Share stories about favorite old trees and specimen plants." },
      { title: "Naboo Floral Design Session", description: "Arrange elegant, palace worthy bouquets." },
      { title: "Mordor Rock and Ash Garden", description: "Use stone, gravel, and hardy plants in design." },
      { title: "Tatooine Drought Resistant Beds", description: "Plan low water gardens with desert inspiration." },
      { title: "Fangorn Moss and Fern Clinic", description: "Learn about ferns, mosses, and humidity." },
      { title: "Jedi Temple Herb Garden", description: "Grow calming and meditative herbs." },
      { title: "Gondor Citadel Planters", description: "Design planters that fit on stone walls and balconies." },
      { title: "Kashyyyk Vertical Garden Build", description: "Create tall, stacked gardens on limited space." },
      { title: "Rivendell Water Feature DIY", description: "Discuss small ponds, fountains, and flowing water." },
      { title: "Alderaan Native Species Night", description: "Focus on local native plants and conservation." },
      { title: "Galactic Seed Exchange", description: "Members trade seeds with themed names and labels." }
    ]
  },
  {
    name: "Running Club",
    description: "Runners of all skill levels training together and participating in local races.",
    events: [
      { title: "Fellowship Long Run", description: "A steady distance run where the group stays together." },
      { title: "Jedi Temple Interval Session", description: "Structured speed work on a track or path." },
      { title: "Helms Deep Hill Repeats", description: "Climb a tough hill multiple times to build strength." },
      { title: "Speeder Bike Tempo Run", description: "A sustained faster pace run on flat ground." },
      { title: "Shire Fun Run", description: "A relaxed pace run followed by snacks." },
      { title: "Endor Trail Adventure", description: "Off road trail run through the woods." },
      { title: "Mount Doom Stair Workout", description: "Stair repeats on stadium or public steps." },
      { title: "Kessel Run Challenge", description: "A timed distance test run to gauge fitness." },
      { title: "Rohan Windy Day Run", description: "Training in windy conditions with pacing focus." },
      { title: "Hoth Cold Weather Session", description: "Learn gear layering and run in chilly temps." },
      { title: "Moria Night Headlamp Run", description: "Evening run using headlamps on safe routes." },
      { title: "Coruscant City Lights Jog", description: "Urban night run enjoying city views." },
      { title: "Lothlorien Recovery Jog", description: "Short, very easy run among trees." },
      { title: "Rebel Alliance Relay", description: "Team relay workout with themed baton handoffs." },
      { title: "Galactic Costume Fun Run", description: "Run in LOTR or Star Wars inspired outfits." }
    ]
  },
  {
    name: "Art Studio Group",
    description: "Artists meeting to collaborate, share techniques, and work on creative projects.",
    events: [
      { title: "Rivendell Landscape Painting", description: "Paint serene, mountain and waterfall scenes." },
      { title: "Jedi Temple Interior Sketching", description: "Design grand halls and towering statues." },
      { title: "Mordor Dramatic Lighting Study", description: "Use high contrast and fiery colors." },
      { title: "Starfighter Concept Art Lab", description: "Design original ships and vehicles." },
      { title: "Shire Cottage Illustration", description: "Draw cozy homes with rounded doors and gardens." },
      { title: "Endor Creature Design", description: "Create forest dwellers inspired by Ewoks and wildlife." },
      { title: "Helms Deep Battle Scene Workshop", description: "Compose action heavy scenes with many figures." },
      { title: "Cloud City Sci Fi Architecture", description: "Imagine floating or sky high structures." },
      { title: "Elven Calligraphy Night", description: "Practice script inspired by Elvish writing." },
      { title: "Holocron Object Design", description: "Create geometric, glowing artifact concepts." },
      { title: "Gondor Heraldry Class", description: "Design shields, banners, and crests." },
      { title: "Cantina Character Sketch Jam", description: "Draw unique, alien patrons and musicians." },
      { title: "Fangorn Tree Characterization", description: "Turn trees into expressive, Ent like figures." },
      { title: "Sith Poster Design Session", description: "Make bold graphic posters with dark side themes." },
      { title: "Fellowship Group Mural", description: "Collaborate on a large, themed mural piece." }
    ]
  },
  {
    name: "Music Jam Circle",
    description: "Musicians gathering for casual jam sessions and creative collaboration.",
    events: [
      { title: "Prancing Pony Folk Jam", description: "Play folk tunes that would fit in a Hobbit inn." },
      { title: "Cantina Band Night", description: "Improvise jazz and swing pieces like Mos Eisley band." },
      { title: "Rohan Rider Theme Session", description: "Write and play galloping, rhythmic pieces." },
      { title: "Binary Sunset Melodies", description: "Compose emotional themes inspired by twin suns." },
      { title: "Elven Harp and Choir Evening", description: "Focus on soft vocals, harmonies, and strings." },
      { title: "Imperial March Rock Cover", description: "Arrange a heavy version of a classic villain theme." },
      { title: "Shire Whistles and Fiddles", description: "Jam with flutes, whistles, and light strings." },
      { title: "Jedi Meditation Soundscape", description: "Create ambient, relaxing background music." },
      { title: "Moria Drum Circle", description: "Work with deep percussion and echoes." },
      { title: "Rebel Alliance Anthem Workshop", description: "Write collaborative fight song style pieces." },
      { title: "Lothlorien Echo Choir", description: "Experiment with reverb and layered vocals." },
      { title: "Starfighter Chase Rhythms", description: "Fast paced, syncopated jam session." },
      { title: "Helms Deep War Drums Night", description: "Practice pounding, cinematic drum patterns." },
      { title: "Ewok Celebration Jam", description: "Play upbeat tunes that invite dancing." },
      { title: "Fellowship Theme Variations", description: "Create variations on a shared, simple motif." }
    ]
  },
  {
    name: "Chess Society",
    description: "A group for chess players who enjoy friendly matches and strategy discussions.",
    events: [
      { title: "Battle of Helms Deep Tournament", description: "A knockout style event with dramatic stakes." },
      { title: "Order 66 Blitz Night", description: "Fast blitz games with quick pairings." },
      { title: "Gondor vs Mordor Team Match", description: "Team chess night with themed side assignments." },
      { title: "Jedi vs Sith Strategy Debate", description: "Analyze aggressive vs positional styles." },
      { title: "Fellowship Simul Exhibition", description: "One strong player faces many at once." },
      { title: "Death Star Endgame Study", description: "Focus on precise endgames under pressure." },
      { title: "Rivendell Quiet Positional Play", description: "Study slow, strategic maneuvering." },
      { title: "Tatooine Gambit Workshop", description: "Practice sharp and risky openings." },
      { title: "Entish Long Game Marathon", description: "Play long time control games with deep thought." },
      { title: "Kessel Run Puzzle Rush", description: "Solve tactics puzzles as fast as possible." },
      { title: "Shire Beginner Night", description: "Teach fundamentals to new players." },
      { title: "Coruscant Urban Chess Meetup", description: "Play in a busy public space or cafe." },
      { title: "Moria Dark Square Strategy", description: "Study complex dark square structures." },
      { title: "Rebel Alliance Team Relay", description: "Tag team chess where partners alternate moves." },
      { title: "Galactic Championship Qualifier", description: "A rated or more serious in house event." }
    ]
  },
  {
    name: "Film Discussion Group",
    description: "Movie lovers meeting weekly to watch and analyze films across all genres.",
    events: [
      { title: "Original Trilogy Analysis Night", description: "Deep dive into the first Star Wars trilogy." },
      { title: "Lord of the Rings Extended Cut Marathon", description: "Watch and discuss the full extended trilogy." },
      { title: "Character Study Frodo and Luke", description: "Compare two reluctant heroes and their arcs." },
      { title: "Villains of Mordor and the Empire", description: "Discuss how evil is portrayed in both series." },
      { title: "Cinematography of Middle Earth", description: "Study composition, landscapes, and color palettes." },
      { title: "Sound Design in Space Battles", description: "Analyze audio work in starship combat scenes." },
      { title: "Practical Effects and Miniatures", description: "Talk about models used for both franchises." },
      { title: "Themes of Friendship and Fellowship", description: "Discuss ensemble casts and group dynamics." },
      { title: "Prequel Trilogy Roundtable", description: "Re evaluate and analyze the Star Wars prequels." },
      { title: "Hobbit Trilogy Debate", description: "Discuss adaptation choices and pacing." },
      { title: "The Hero Journey Workshop", description: "Apply hero journey structure to key characters." },
      { title: "Score Study Howard Shore vs John Williams", description: "Listen to themes and discuss their impact." },
      { title: "Epic Battle Choreography Night", description: "Compare battles like Pelennor Fields and Hoth." },
      { title: "Streaming Spin Offs Discussion", description: "Talk about modern shows expanding each universe." },
      { title: "Fan Theories and What If Session", description: "Share and explore creative fan interpretations." }
    ]
  },
  {
    name: "Yoga Community",
    description: "A wellness-focused group practicing yoga, mindfulness, and meditation.",
    events: [
      { title: "Jedi Mindfulness Flow", description: "A gentle flow centered on focus and inner calm." },
      { title: "Rivendell Restorative Session", description: "Relaxing poses with calming music and soft lights." },
      { title: "Dagobah Balance Practice", description: "Work on balance postures inspired by Yoda training." },
      { title: "Shire Morning Sun Salutations", description: "Wake up with a light Hobbit inspired practice." },
      { title: "Lothlorien Forest Meditation", description: "Guided imagery of peaceful Elven woods." },
      { title: "Temple of the Jedi Breathwork", description: "Focus on pranayama and deep breathing." },
      { title: "Mount Doom Strength Flow", description: "Stronger vinyasa class that builds heat." },
      { title: "Cloud City Airy Yin Session", description: "Long holds aimed at release and lightness." },
      { title: "Fellowship Partner Poses", description: "Work in pairs to explore trust and support." },
      { title: "Sith Shadow Work Talk and Stretch", description: "Gentle practice followed by reflection on emotions." },
      { title: "Endor Outdoor Yoga", description: "Practice in a park or wooded area." },
      { title: "Helms Deep Core Fortress", description: "Core focused class to build a strong center." },
      { title: "Naboo Lakeside Visualization", description: "Meditation inspired by calm waters and nature." },
      { title: "Galactic Sound Bath", description: "Use singing bowls and ambient music for relaxation." },
      { title: "Light Side Evening Wind Down", description: "Slow practice to close out the day peacefully." }
    ]
  },
  {
    name: "Language Exchange Circle",
    description: "Members helping each other learn new languages through conversation.",
    events: [
      { title: "Elvish Phrase Night", description: "Learn basic Sindarin and Quenya inspired phrases." },
      { title: "Huttese For Fun", description: "Practice a few memorable Star Wars alien phrases." },
      { title: "Common Tongue Conversation Café", description: "Role play travel in Middle Earth using simple phrases." },
      { title: "Galactic Basic Role Play", description: "Practice sci fi themed dialogues in your target language." },
      { title: "Dwarvish Toasts and Greetings", description: "Learn hearty greetings and farewell phrases." },
      { title: "Jedi Council Debate Practice", description: "Simulate a council discussion to build speaking confidence." },
      { title: "Shire Market Dialogues", description: "Practice casual, everyday vocabulary." },
      { title: "Cantina Negotiation Session", description: "Role play bargains and deals in various languages." },
      { title: "Rohan Rider Storytelling", description: "Tell simple short stories using target language basics." },
      { title: "Ewok Festival Chants", description: "Learn fun repetitive phrases and songs." },
      { title: "Gondor Court Formal Speech", description: "Practice more formal and polite speech structures." },
      { title: "Sith Intense Monologue Practice", description: "Work on dramatic delivery and pronunciation." },
      { title: "Lothlorien Whispering Exercise", description: "Focus on soft, careful articulation." },
      { title: "Holocron Vocabulary Review", description: "Share digital flashcards and review together." },
      { title: "Fellowship Multilingual Mix", description: "Short rotations between many languages in one session." }
    ]
  },
  {
    name: "Entrepreneur Network",
    description: "A support network for founders and aspiring business owners sharing advice and resources.",
    events: [
      { title: "Shire Small Business Roundtable", description: "Discuss cozy, local business models." },
      { title: "Jedi Leadership Principles", description: "Apply Jedi traits to leading teams and companies." },
      { title: "Galactic Startup Pitch Night", description: "Present startup ideas set in a galactic marketplace." },
      { title: "Gondor Fortress Finance Planning", description: "Build a strong foundation for budgets and runway." },
      { title: "Rebel Alliance Bootstrapping Strategies", description: "Share scrappy, low cost growth tactics." },
      { title: "Mordor Risk Management Session", description: "Talk about avoiding destructive deals and partners." },
      { title: "Holocron Knowledge Management", description: "Organize company documentation and learning." },
      { title: "Lothlorien Brand Story Workshop", description: "Craft an elegant and timeless brand narrative." },
      { title: "Cantina Networking Mixer", description: "Casual social event for collaboration and referrals." },
      { title: "Dwarven Forge Product Lab", description: "Discuss durable, high quality product design." },
      { title: "Cloud City Scaling Strategies", description: "Plan for high growth and elevated operations." },
      { title: "Fellowship Co Founder Panel", description: "Hear from teams that founded companies together." },
      { title: "Sith Negotiation Tactics Talk", description: "Ethically learn from aggressive negotiation styles." },
      { title: "Jedi Code of Ethics in Business", description: "Discuss integrity, transparency, and fairness." },
      { title: "Galactic Market Expansion Planning", description: "Brainstorm entering new markets and regions." }
    ]
  },
  {
    name: "Gaming League",
    description: "A community of gamers who play, discuss, and compete in a variety of games.",
    events: [
      { title: "Battle for Middle Earth LAN Night", description: "Play RTS games inspired by Tolkien worlds." },
      { title: "Star Wars Battlefront Tournament", description: "Compete in online matches as rebels or empire." },
      { title: "Tabletop One Ring Campaign", description: "Run a long term tabletop RPG in Middle Earth." },
      { title: "Jedi Fallen Order Speedrun Session", description: "Try speedrunning segments of a Star Wars game." },
      { title: "Moria Dungeon Crawl Board Game Night", description: "Play co op dungeon style board games." },
      { title: "Cantina Party Game Evening", description: "Casual social deduction and party games." },
      { title: "Rebel Strategy Workshop", description: "Discuss tactics for team based multiplayer games." },
      { title: "Gondor Siege Scenario Match", description: "Play defense vs offense in castle siege modes." },
      { title: "Podracing Time Trial Challenge", description: "Race in fast paced track or racing games." },
      { title: "Shire Cozy Game Night", description: "Relaxed night of calm, wholesome games." },
      { title: "Sith Only Villain Run", description: "Play campaigns focusing on dark side choices." },
      { title: "Fellowship Co Op Marathon", description: "Play through co op campaigns in one long session." },
      { title: "Holocron Lore Quiz", description: "Trivia night on lore from both universes." },
      { title: "Kessel Run Achievement Hunt", description: "Work together to unlock tough in game achievements." },
      { title: "Galactic Cross Over Game Jam", description: "Design simple games that mix both fandoms." }
    ]
  },
  {
    name: "Travel Enthusiasts",
    description: "People who love exploring new places and sharing travel tips and stories.",
    events: [
      { title: "New Zealand Middle Earth Trip Planning", description: "Discuss visiting LOTR filming locations." },
      { title: "Star Wars Filming Sites Presentation", description: "Share info on Tunisia, Ireland, and more." },
      { title: "Shire Countryside Road Trip Ideas", description: "Plan scenic rural journeys close to home." },
      { title: "Galactic Backpacking Budget Tips", description: "Save credits while traveling long term." },
      { title: "Rohan Horse Country Tours", description: "Talk about destinations known for riding and plains." },
      { title: "Cloud City Skyline Cities", description: "Share experiences from cities with huge skylines." },
      { title: "Lothlorien Forest Retreats", description: "Discuss tree filled retreats and eco lodges." },
      { title: "Tatooine Desert Survival Tips", description: "Prep for safe travel in hot, arid places." },
      { title: "Endor Forest Camping Stories", description: "Swap tales from woodland camping trips." },
      { title: "Gondor Historic Fortress Tour", description: "Explore real castles and ancient cities." },
      { title: "Naboo Lakes and Palaces", description: "Share photos from lakeside and palace like spots." },
      { title: "Kessel Run Airport Hustle Hacks", description: "Tips for smooth, efficient airport navigation." },
      { title: "Fellowship Group Travel Planning", description: "Organize multi person group trips effectively." },
      { title: "Rebel Hidden Gem Destinations", description: "Share lesser known but amazing travel spots." },
      { title: "Holocron Travel Journaling Session", description: "Learn methods to document and remember trips." }
    ]
  },
  {
    name: "Writing Workshop",
    description: "Writers collaborating to improve their craft through prompts, critiques, and discussions.",
    events: [
      { title: "Fellowship Quest Prompt Night", description: "Write stories about small groups on big journeys." },
      { title: "Jedi Padawan Coming of Age Session", description: "Focus on mentor and student story arcs." },
      { title: "Villain of Mordor Workshop", description: "Develop deep, complex antagonist characters." },
      { title: "Rebel Heist Plot Lab", description: "Create tight, high stakes mission plots." },
      { title: "Shire Slice of Life Stories", description: "Write quiet, character driven pieces." },
      { title: "Starfighter Dogfight Action Scenes", description: "Practice writing fast, clear action." },
      { title: "Elven Poetic Prose Evening", description: "Experiment with lyrical, flowing language." },
      { title: "Sith Monologue Challenge", description: "Write intense, dramatic speeches for a villain." },
      { title: "Rivendell Council Dialogue Workshop", description: "Polish multi character discussion scenes." },
      { title: "Cantina Crowd Short Shorts", description: "Write ultra short stories set in a busy bar." },
      { title: "Moria Horror Micro Fiction", description: "Craft scary stories in 500 words or less." },
      { title: "Holocron Worldbuilding Session", description: "Develop consistent lore for your universe." },
      { title: "Galactic Newspaper Article Night", description: "Write in universe news reports." },
      { title: "Lothlorien Dream Sequence Lab", description: "Experiment with surreal, dreamlike scenes." },
      { title: "Fellowship Critique Circle", description: "Share work in progress and receive feedback." }
    ]
  },
  {
    name: "Science Meetup",
    description: "Curious minds gathering to discuss scientific discoveries and participate in experiments.",
    events: [
      { title: "Lightsaber Physics Talk", description: "Discuss energy, plasma, and why sabers are tricky." },
      { title: "Middle Earth Ecology Session", description: "Imagine ecosystems of different LOTR regions." },
      { title: "Hyperdrive and Relativity Night", description: "Talk about faster than light travel and theory." },
      { title: "Mines of Moria Geology Demo", description: "Learn about rocks, caves, and mining impacts." },
      { title: "Force Telekinesis Thought Experiment", description: "Explore telekinesis in the context of physics." },
      { title: "Ent Growth and Botany Class", description: "Use trees in fiction to talk about real growth." },
      { title: "Terraforming Tatooine Workshop", description: "Discuss planetary engineering concepts." },
      { title: "Lothlorien Bioluminescence Lab", description: "Simple experiments with light and pigments." },
      { title: "Droid Robotics Demo", description: "Showcase small robots and automation projects." },
      { title: "Gondor Engineering of Fortresses", description: "Think about wall design, stress, and defense." },
      { title: "Cloud City Atmospheric Science", description: "Discuss floating cities and gas giant atmospheres." },
      { title: "Rebel Signal Encryption Basics", description: "Intro to ciphers and secure communication." },
      { title: "Holocron Data Storage Futures", description: "Speculate on long term data archiving tech." },
      { title: "Galactic Exoplanet Hunt Night", description: "Review recent discoveries of distant worlds." },
      { title: "Fellowship Science Trivia", description: "Mix pop culture and real science quiz questions." }
    ]
  },
  {
    name: "Fitness Friends",
    description: "A supportive group focused on exercise, health goals, and staying active together.",
    events: [
      { title: "Jedi Temple Functional Training", description: "Full body workout focused on control and agility." },
      { title: "Mount Doom Leg Day", description: "Lower body strength session with squats and climbs." },
      { title: "Shire Gentle Stretch and Mobility", description: "Light movement for recovery and flexibility." },
      { title: "Stormtrooper Conditioning Circuit", description: "High intensity circuit training session." },
      { title: "Rohan Rider Cardio Blast", description: "Cardio class inspired by long rides and sprints." },
      { title: "Endor Forest Boot Camp", description: "Outdoor workout with natural obstacles." },
      { title: "Moria Core Stability Session", description: "Focus on planks, holds, and balance." },
      { title: "Lothlorien Mindful Movement", description: "Combine breathing with slow, controlled exercises." },
      { title: "Sith Power Lifting Night", description: "Strength focused evening for compound lifts." },
      { title: "Cloud City Stair Climber Challenge", description: "Endurance workout on stairs or machines." },
      { title: "Fellowship Partner Workout", description: "Work in pairs to complete sets and reps." },
      { title: "Tatooine Heat Safe Training Talk", description: "Learn safe methods for hot weather exercise." },
      { title: "Rebel Resistance Band Class", description: "Use bands for a full body resistance session." },
      { title: "Galactic Step Count Challenge", description: "Group goal for steps over a set period." },
      { title: "Holocron Wellness Goal Setting", description: "Plan long term fitness and health objectives together." }
    ]
  }
].each do |group_attrs|
  group = Group.find_or_create_by!(name: group_attrs[:name]) do |g|
    g.description = group_attrs[:description]
  end

  group_attrs[:events].each do |event_attrs|
    event_date = Date.today + rand(1..60).days
    group.events.find_or_create_by!(title: event_attrs[:title]) do |e|
      e.description = event_attrs[:description]
      e.date = event_date
      e.allow_in_town_square = [true, false].sample
      e.author = User.all.sample
    end
  end
end