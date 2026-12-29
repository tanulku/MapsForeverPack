-- Maps Forever - Dungeon Map Pack: dungeon data for the nine custom-map
-- dungeons. Artwork and data live together in this pack: Media/ carries
-- the map art, this file carries the coordinates, rooms and entrance
-- pins, and it registers all of it into Maps Forever, Spot Forever, and
-- Arsenal Forever at load. Without this pack, those dungeons do not appear.

local DUNGEONS = {
  {
    id = "zul_farrak",
    name = "Zul'Farrak",
    category = "classic",
    instanceID = 209,
    levels = "44-54",
    zone = "Tanaris",
    floors = {
      {
        name = "Zul'Farrak",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\zul_farrak_1.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "entry",  label = "Gate & Courtyard", x = 0.56, y = 0.72, w = 0.18, h = 0.22, subzones = { "zul'farrak", "gate", "zerillis" } },
          { id = "east",   label = "Temple & Cave",    x = 0.58, y = 0.27, w = 0.20, h = 0.16, subzones = { "antu'sul", "theka" } },
          { id = "grave",  label = "Shallow Graves",   x = 0.42, y = 0.18, w = 0.16, h = 0.14, subzones = { "graves", "zum'rah", "dustwraith" } },
          { id = "pyr",    label = "Great Pyramid",    x = 0.34, y = 0.24, w = 0.20, h = 0.20, subzones = { "pyramid", "sandfury", "nekrum", "ukorz" } },
          { id = "pool",   label = "Sacred Pool",      x = 0.32, y = 0.42, w = 0.16, h = 0.16, isWater = true, subzones = { "pool", "gahz", "velratha" } },
        },
        links = { { "entry", "east" }, { "east", "grave" }, { "grave", "pyr" }, { "entry", "pool" }, { "pool", "pyr" } },
        entrances = { { x = 0.5677, y = 0.8922, label = "Entrance (Tanaris)" } },
        bosses = {
          { num = 1,  name = "Antu'sul",              x = 0.6484, y = 0.274, note = "Eastern basilisk cave" },
          { num = 2,  name = "Theka the Martyr",      x = 0.531, y = 0.2608, note = "Central temple altar" },
          { num = 3,  name = "Witch Doctor Zum'rah",  x = 0.4405, y = 0.1685, note = "Shallow Graves plaza" },
          { num = 4,  name = "Nekrum Gutchewer",      x = 0.3078, y = 0.1996, note = "Great Pyramid wave event finale" },
          { num = 5,  name = "Shadowpriest Sezz'ziz", x = 0.2848, y = 0.1621, note = "Great Pyramid wave event finale" },
          { num = 6,  name = "Sergeant Bly",          x = 0.3073, y = 0.1302, note = "Optional boss at pyramid summit after wave event" },
          { num = 7,  name = "Chief Ukorz Sandscalp", x = 0.4119, y = 0.3376, note = "Southern plaza behind pyramid gate (with Ruuzlu)" },
          { num = 8,  name = "Ruuzlu",                x = 0.4406, y = 0.3144, note = "Fought alongside Chief Ukorz Sandscalp" },
          { num = 9,  name = "Hydromancer Velratha",  x = 0.2868, y = 0.3555, note = "Shore of Sacred Pool" },
          { num = 10, name = "Gahz'rilla",            x = 0.3148, y = 0.4062, note = "Sacred Pool; requires Mallet of Zul'Farrak" },
          { num = 11, name = "Zerillis",              x = 0.5547, y = 0.4167, note = "Rare troll patrolling central crossroads", rare = true },
          { num = 12, name = "Sandarr Dunereaver",    x = 0.5175, y = 0.4232, note = "Rare troll spawn on the sand dunes outside the temple", rare = true },
          { num = 13, name = "Dustwraith",            x = 0.5912, y = 0.2669, note = "Rare spawn near Shallow Graves", rare = true },
        },
      },
    },
  },
  {
    id = "hall_of_thanes",
    name = "The Hall of Thanes",
    category = "forever",
    customForever = true,
    instanceID = 3065,
    aliases = { "hall of thanes", "the hall of thanes", "halls of thanes" },
    levels = "13-20",
    zone = "Ironforge (Dun Morogh)",
    floors = {
      {
        name = "The Hall of Thanes",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\hall_of_thanes_1.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "entry",     label = "Vault Entry",          x = 0.50, y = 0.74, w = 0.22, h = 0.16, subzones = { "the hall of thanes", "hall of thanes", "old ironforge" } },
          { id = "anvilmar",  label = "Anvilmar's Rest",      x = 0.20, y = 0.55, w = 0.24, h = 0.22, subzones = { "anvilmar's rest", "anvilmar", "faldrim" } },
          { id = "ingress",   label = "Dark Iron Ingress",    x = 0.80, y = 0.55, w = 0.24, h = 0.22, subzones = { "dark iron ingress", "ingress", "magmatus", "infurnus" } },
          { id = "bridge",    label = "Keg Tunnels & Bridge", x = 0.50, y = 0.46, w = 0.22, h = 0.18, subzones = { "keg", "bridge", "plunder", "protector" } },
          { id = "reliquary", label = "Reliquary of Kings",   x = 0.50, y = 0.18, w = 0.28, h = 0.20, subzones = { "reliquary of kings", "reliquary", "durgen", "dirgehammer" } },
        },
        links = {
          { "entry", "anvilmar" },
          { "entry", "ingress" },
          { "entry", "bridge" },
          { "anvilmar", "bridge" },
          { "ingress", "bridge" },
          { "bridge", "reliquary" },
        },
        entrances = {
          { x = 0.5097, y = 0.9196, label = "Entrance (Old Ironforge Vault)" },
        },
        bosses = {
          { num = 1, name = "Faldrim Anvilmar",   x = 0.5092, y = 0.6314, note = "Anvilmar's Rest; clear trash around platform first" },
          { num = 2, name = "Magmatus",           aliases = { "Infurnus" }, x = 0.7268, y = 0.4517, note = "Dark Iron Ingress (encounter: Infurnus — kill Dark Iron Summoner first)" },
          { num = 3, name = "Plunder",            x = 0.5104, y = 0.4837, note = "Keg Tunnels & Bridge; Protector Golem with AoE knockback" },
          { num = 4, name = "Durgen Dirgehammer", x = 0.5112, y = 0.1527, note = "Reliquary of Kings (North final wing); check right-side vault for Treaty tablet" },
        },
      },
    },
  },
  {
    id = "ruins_of_lordaeron",
    name = "Ruins of Lordaeron",
    category = "forever",
    customForever = true,
    instanceID = 2999,
    aliases = { "ruins of lordaeron" },
    levels = "15-22",
    zone = "Tirisfal Glades",
    floors = {
      {
        name = "Ruins of Lordaeron",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\ruins_of_lordaeron_1.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "gate",      label = "Market Street",       x = 0.19, y = 0.50, w = 0.20, h = 0.22, subzones = { "ruins of lordaeron", "market street" } },
          { id = "alley",     label = "King's Alley",        x = 0.49, y = 0.26, w = 0.24, h = 0.22, subzones = { "king's alley", "witherfang", "abandoned" } },
          { id = "overlook",  label = "Lordamere Overlook",  x = 0.49, y = 0.74, w = 0.26, h = 0.22, subzones = { "lordamere overlook", "viktor", "bjork", "captain", "baron", "butcher", "the apothecarium", "royal quarter" } },
          { id = "graveyard", label = "Lordaeron Graveyard", x = 0.81, y = 0.50, w = 0.22, h = 0.26, subzones = { "lordaeron graveyard", "rath'mael", "sewers", "canals" } },
        },
        links = {
          { "gate", "alley" },
          { "gate", "overlook" },
          { "alley", "graveyard" },
          { "overlook", "graveyard" },
        },
        entrances = {
          { x = 0.6697, y = 0.1836, label = "Entrance (Tirisfal Glades / Undercity)" },
        },
        bosses = {
          { num = 1, name = "Witherfang",        x = 0.7249, y = 0.3411, note = "King's Alley; drops Highly Toxic Strain" },
          { num = 2, name = "The Baron",         aliases = { "The Butcher" }, x = 0.6048, y = 0.7045, note = "Southern crypt passage (encounter: The Butcher); drops Head of the Baron" },
          { num = 3, name = "Viktor the Vile",   x = 0.3597, y = 0.65, note = "Lordamere Overlook plaza" },
          { num = 4, name = "The Abandoned",     x = 0.4099, y = 0.5265, note = "King's Alley crypt passage" },
          { num = 5, name = "Bjork",             x = 0.3298, y = 0.2095, note = "Northwestern wall tower" },
          { num = 6, name = "Rath'mael",         x = 0.4568, y = 0.6279, note = "Final boss in the walled Lordaeron Graveyard" },
          { num = 7, name = "Lordaeron Captain", x = 0.5017, y = 0.2916, rare = true, note = "Rare spawn on the northern canal bridge (friendly to Alliance; Horde-killable)" },
        },
      },
    },
  },
  {
    id = "excavation_site",
    name = "Excavation Site: Wetlands",
    category = "forever",
    customForever = true,
    instanceID = 2998,
    aliases = { "excavation site", "excavation site: wetlands" },
    levels = "26-33",
    zone = "Wetlands",
    floors = {
      {
        name = "Excavation Site: Wetlands",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\excavation_site_1.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "marsh",    label = "Lost Marsh",           x = 0.20, y = 0.50, w = 0.22, h = 0.24, isWater = true, subzones = { "excavation site: wetlands", "lost marsh", "saltspine" } },
          { id = "thicket",  label = "Stalker's Thicket",    x = 0.50, y = 0.26, w = 0.24, h = 0.22, subzones = { "stalker's thicket", "shadetooth" } },
          { id = "dig",      label = "Lost Dig Site",        x = 0.50, y = 0.74, w = 0.24, h = 0.22, subzones = { "lost dig site", "highland horror" } },
          { id = "guardian", label = "Site of the Guardian", x = 0.81, y = 0.50, w = 0.22, h = 0.26, subzones = { "site of the guardian", "relic guardian" } },
        },
        links = {
          { "marsh", "thicket" },
          { "marsh", "dig" },
          { "thicket", "guardian" },
          { "dig", "guardian" },
        },
        entrances = {
          { x = 0.8647, y = 0.239, label = "Entrance (Above Whelgar's Excavation, Wetlands)" },
        },
        bosses = {
          { num = 1, name = "Saltspine",       x = 0.5682, y = 0.3205, note = "White crocolisk patrolling Lost Marsh" },
          { num = 2, name = "Shadetooth",      x = 0.3063, y = 0.4507, note = "Giant violet raptor leading Stalker's Thicket" },
          { num = 3, name = "Highland Horror", x = 0.0751, y = 0.4201, note = "Optional boss in the Lost Dig Site" },
          { num = 4, name = "Relic Guardian",  x = 0.341, y = 0.6021, note = "Final boss: Titan stone construct at Site of the Guardian" },
        },
      },
    },
  },
  {
    id = "the_drowned_city",
    name = "The Drowned City",
    category = "forever",
    customForever = true,
    instanceID = 2970,
    aliases = { "the drowned city", "drowned city", "i'lalai" },
    levels = "35-42",
    zone = "Stranglethorn Vale",
    floors = {
      {
        name = "The Drowned City",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\the_drowned_city_1.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "hollow",   label = "Sunken Hollow",        x = 0.79, y = 0.45, w = 0.26, h = 0.20, isWater = true, subzones = { "the drowned city", "sunken hollow", "zul'alai" } },
          { id = "shrine",   label = "Flooded Shrine",       x = 0.495, y = 0.46, w = 0.16, h = 0.14, isWater = true, subzones = { "flooded shrine", "var'taka", "zin'aka" } },
          { id = "ship",     label = "The Unsinkable",       x = 0.56, y = 0.24, w = 0.24, h = 0.20, isWater = true, subzones = { "the unsinkable", "dreadrise", "gill" } },
          { id = "archives", label = "Deep Archives & Dais", x = 0.52, y = 0.68, w = 0.24, h = 0.26, isWater = true, subzones = { "deep archives", "abyssal dais", "deathless", "umbra", "braxton" } },
          { id = "amp",      label = "Eternal Amphitheater", x = 0.27, y = 0.465, w = 0.30, h = 0.20, subzones = { "eternal amphitheater", "altar of the serpent", "min'loth" } },
        },
        links = {
          { "hollow", "shrine" },
          { "hollow", "ship" },
          { "shrine", "archives" },
          { "ship", "amp" },
          { "archives", "amp" },
        },
        entrances = {
          { x = 0.8737, y = 0.4979, label = "Underwater Entrance (Stranglethorn Vale)" },
          { x = 0.493, y = 0.566, label = "To Atal'Byzal / Altar of the Serpent (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Zul'Alai",             x = 0.7011, y = 0.5234, note = "Undead Gurubashi troll in Sunken Hollow; enrages at low health" },
          { num = 2, name = "Var'Taka",             aliases = { "Zin'aka" }, x = 0.5049, y = 0.6293, note = "Brinescale naga leader at Flooded Shrine" },
          { num = 3, name = "Captain Dreadrise",    x = 0.5578, y = 0.2769, note = "Wrecked pirate ship The Unsinkable; break bubbles" },
          { num = 4, name = "Gill",                 x = 0.608, y = 0.449, rare = true, note = "Rare spawn in the drowned ruins" },
          { num = 5, name = "Deathless Guardians",  aliases = { "Deathless Marrow" }, x = 0.3414, y = 0.4772, note = "Deep Archives / Abyssal Dais (Deathless Marrow)" },
          { num = 6, name = "Umbra",                x = 0.5514, y = 0.7325, rare = true, note = "Rare spawn in Deep Archives" },
          { num = 7, name = "Pyromancer Braxton",   aliases = { "\"Pyromancer\" Braxton" }, x = 0.499, y = 0.3036, rare = true, note = "Rare fire mage spawn" },
          { num = 8, name = "Min'loth the Serpent", aliases = { "Min'loth" }, x = 0.2378, y = 0.4783, note = "Final boss at the Altar of the Serpent / Eternal Amphitheater" },
        },
      },
      {
        name = "Atal'Byzal",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\the_drowned_city_2.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "sanctum", label = "Atal'Byzal Sanctum", x = 0.40, y = 0.56, w = 0.28, h = 0.34, subzones = { "atal'byzal", "ataal'byzal" } },
          { id = "altar",   label = "Atal'Byzal Depths",  x = 0.60, y = 0.36, w = 0.30, h = 0.34, isWater = true, subzones = { "atal'byzal depths", "primeval" } },
        },
        links = { { "sanctum", "altar" } },
        entrances = {
          { x = 0.2731, y = 0.6736, label = "Back to The Drowned City (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 9, name = "Primeval Elemental", x = 0.6703, y = 0.4923, note = "Elemental encounter in the lower Atal'Byzal chamber" },
        },
      },
    },
  },
  {
    id = "kroldok_stronghold",
    name = "Krol'dok Stronghold",
    category = "forever",
    customForever = true,
    instanceID = 3039,
    aliases = { "krol'dok stronghold", "kroldok stronghold", "kroldok" },
    levels = "40-47",
    zone = "The Riverglades",
    floors = {
      {
        name = "Krol'dok Stronghold",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\kroldok_stronghold_1.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "entry",   label = "Stronghold Gate",     x = 0.15, y = 0.50, w = 0.16, h = 0.22, subzones = { "krol'dok stronghold", "kroldok" } },
          { id = "camp",    label = "Workshops & Pens",    x = 0.39, y = 0.26, w = 0.24, h = 0.22, subzones = { "grox", "kroog", "workshop" } },
          { id = "barrack", label = "Twilight Encampment", x = 0.39, y = 0.74, w = 0.24, h = 0.22, subzones = { "zarmok", "ashka", "twilight" } },
          { id = "inner",   label = "Inner Passages",      x = 0.65, y = 0.50, w = 0.22, h = 0.24, subzones = { "toof", "nar'gurk" } },
          { id = "keep",    label = "Overlord's Keep",     x = 0.88, y = 0.50, w = 0.18, h = 0.24, subzones = { "mugg", "keep" } },
        },
        links = {
          { "entry", "camp" },
          { "entry", "barrack" },
          { "camp", "inner" },
          { "barrack", "inner" },
          { "inner", "keep" },
        },
        entrances = {
          { x = 0.1862, y = 0.794, label = "Entrance (Northern Riverglades)" },
        },
        bosses = {
          { num = 1, name = "Slavecrusher Grox",         x = 0.2666, y = 0.743, note = "Outer workshops; watch fleeing adds" },
          { num = 2, name = "Twilight Commander Zarmok", aliases = { "Zarmok" }, x = 0.3623, y = 0.6851, note = "Twilight encampment" },
          { num = 3, name = "War Handler Ashka",         aliases = { "Handler Ashka" }, x = 0.6156, y = 0.4571, note = "Warg handler; watch bleeds & fears (encounter: Handler Ashka)" },
          { num = 4, name = "Nar'gurk",                  x = 0.3935, y = 0.4853, note = "Guards the inner stronghold passages" },
          { num = 5, name = "Bossman Toof",              aliases = { "Boss Toof", "Boss Kof" }, x = 0.6226, y = 0.382, note = "Kill shamans first" },
          { num = 6, name = "Overlord Mugg",             aliases = { "Overseer Mugg" }, x = 0.6789, y = 0.1568, note = "Final boss in Overlord's Keep (encounter: Overseer Mugg)" },
          { num = 7, name = "Kroog",                     x = 0.521, y = 0.3385, rare = true, note = "Rare spawn in the outer yard" },
        },
      },
    },
  },
  {
    id = "alcaz_prison",
    name = "Alcaz Prison",
    category = "forever",
    customForever = true,
    instanceID = 2994,
    aliases = { "alcaz prison", "alcaz island prison" },
    levels = "48-55",
    zone = "Dustwallow Marsh",
    floors = {
      {
        name = "Detention Cellblocks",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\alcaz_prison_1.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "cellar", label = "Cellar Entry",      x = 0.19, y = 0.50, w = 0.20, h = 0.24, subzones = { "alcaz prison", "cellar" } },
          { id = "naga",   label = "Flooded Naga Wing", x = 0.52, y = 0.28, w = 0.26, h = 0.24, isWater = true, subzones = { "naga wing", "ca'zass", "tidemistress" } },
          { id = "defias", label = "Defias Cellblock",  x = 0.52, y = 0.72, w = 0.26, h = 0.24, subzones = { "cellblock", "wrex", "questioner" } },
          { id = "stairs", label = "Vault Stairwell",   x = 0.83, y = 0.50, w = 0.18, h = 0.24, subzones = { "stairwell" } },
        },
        links = {
          { "cellar", "naga" },
          { "cellar", "defias" },
          { "naga", "stairs" },
          { "defias", "stairs" },
        },
        entrances = {
          { x = 0.3371, y = 0.1515, label = "Cellar Entrance (Alcaz Island, Dustwallow Marsh)" },
          { x = 0.3214, y = 0.5953, label = "To High-Security Vaults (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Tidemistress Ca'zass", aliases = { "Ca'zass" }, x = 0.3533, y = 0.74, note = "Flooded naga wing" },
          { num = 2, name = "Overseer Wrex",        aliases = { "Wrex" }, x = 0.646, y = 0.4041, note = "Defias cellblock warden" },
          { num = 3, name = "The Questioner",       aliases = { "Questioner" }, x = 0.2477, y = 0.2606, note = "Defias interrogation wing" },
        },
      },
      {
        name = "High-Security Vaults",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\alcaz_prison_2.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "hall",  label = "Interrogation Hall", x = 0.30, y = 0.50, w = 0.26, h = 0.26, subzones = { "interrogation", "katerina" } },
          { id = "vault", label = "Dragon's Vault",     x = 0.70, y = 0.50, w = 0.28, h = 0.28, subzones = { "dragon's vault", "blazeroar", "zarla" } },
        },
        links = { { "hall", "vault" } },
        entrances = {
          { x = 0.196, y = 0.566, label = "Back to Detention Cellblocks (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 4, name = "Katerina the Cleaner", aliases = { "Katerina" }, x = 0.3892, y = 0.7133, note = "Watch Grievous Garrote bleeds" },
          { num = 5, name = "Blazeroar",            aliases = { "Zarla Ober" }, x = 0.6624, y = 0.719, note = "Final dragon encounter in the deep vault" },
        },
      },
    },
  },
  {
    id = "blackmaw_hold",
    name = "Blackmaw Hold",
    category = "forever",
    customForever = true,
    instanceID = 2974,
    aliases = { "blackmaw hold", "blackmaw" },
    levels = "55-60",
    zone = "Azshara",
    floors = {
      {
        name = "Blackmaw Grove & Outer Wings",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\blackmaw_hold_1.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "grove",      label = "Blackmaw Grove",      x = 0.22, y = 0.50, w = 0.22, h = 0.24, subzones = { "blackmaw hold", "blackmaw grove", "behemoth", "moontouched" } },
          { id = "grotto",     label = "Festering Grotto",    x = 0.54, y = 0.24, w = 0.26, h = 0.22, subzones = { "festering grotto", "withermaw", "tunnelweb" } },
          { id = "thicket",    label = "Bonesnout's Thicket", x = 0.54, y = 0.76, w = 0.26, h = 0.22, subzones = { "bonesnout's thicket", "bonesnout", "gortek" } },
          { id = "stillwater", label = "Blackmaw Stillwater", x = 0.83, y = 0.50, w = 0.22, h = 0.26, isWater = true, subzones = { "blackmaw stillwater", "bloodmane", "mopes" } },
        },
        links = {
          { "grove", "grotto" },
          { "grove", "thicket" },
          { "grotto", "stillwater" },
          { "thicket", "stillwater" },
        },
        entrances = {
          { x = 0.168, y = 0.750, label = "Entrance (Azshara Furbolg Gate)" },
          { x = 0.8110, y = 0.3681, label = "To Defiled Peak & Deep Caverns (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1, name = "Blackmaw Behemoth",      x = 0.4111, y = 0.6005, note = "Blackmaw Grove; focus Clawbert first (frenzies Behemoth)" },
          { num = 2, name = "Moontouched Wanderer",   x = 0.3573, y = 0.6431, rare = true, note = "Rare spawn in Blackmaw Grove" },
          { num = 3, name = "Withermaw",              x = 0.48, y = 0.33, note = "Festering Grotto; heavy tank fears (Fear Ward / Tremor Totem)" },
          { num = 4, name = "Tunnelweb Matriarch",    x = 0.60, y = 0.33, rare = true, note = "Rare spider in Festering Grotto" },
          { num = 5, name = "Bonesnout the Unbroken", aliases = { "Bonesnout" }, x = 0.72, y = 0.58, note = "Bonesnout's Thicket; clear Legashi Ritualists to strip shield" },
          { num = 6, name = "Gortek the Apprentice",  aliases = { "Gortek" }, x = 0.78, y = 0.70, rare = true, note = "Rare spawn in the outer caves" },
          { num = 7, name = "Elder Shaman Bloodmane", aliases = { "Bloodmane" }, x = 0.32, y = 0.39, note = "Blackmaw Stillwater; Chain Lightning & Feral Spirits" },
          { num = 8, name = "Mopes",                  x = 0.2597, y = 0.3225, rare = true, note = "Rare spawn near Blackmaw Stillwater" },
        },
      },
      {
        name = "Defiled Peak & Deep Caverns",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\blackmaw_hold_2.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "cave",    label = "Lower Caverns",   x = 0.24, y = 0.50, w = 0.24, h = 0.26, subzones = { "the cave", "impaan", "sabella" } },
          { id = "sanctum", label = "Profane Sanctum", x = 0.55, y = 0.50, w = 0.24, h = 0.26, subzones = { "profane sanctum", "unbound spirit" } },
          { id = "peak",    label = "Defiled Peak",    x = 0.84, y = 0.50, w = 0.20, h = 0.26, subzones = { "defiled peak", "varrox", "bleakhoof" } },
        },
        links = { { "cave", "sanctum" }, { "sanctum", "peak" } },
        entrances = {
          { x = 0.07, y = 0.50, label = "Back to Blackmaw Grove (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 9,  name = "Impaan the Imprisoner", aliases = { "Impaan" }, x = 0.2394, y = 0.4935, note = "Burn imps immediately to drop damage reduction" },
          { num = 10, name = "Sabella No-Eyes",       aliases = { "Sabella" }, x = 0.2957, y = 0.5999, rare = true, note = "Rare spawn in the deep caverns" },
          { num = 11, name = "Unbound Spirit",        x = 0.5481, y = 0.4884, note = "Destroy Profane Totems channeled by adds" },
          { num = 12, name = "Varrox Bleakhoof",      aliases = { "Varrox" }, x = 0.8457, y = 0.5011, note = "Final boss at Defiled Peak; dodge Nightmare Detonation & interrupt" },
        },
      },
    },
  },
  {
    id = "shapers_terrace",
    name = "The Shaper's Terrace",
    category = "forever",
    customForever = true,
    instanceID = 3001,
    aliases = { "shaper's terrace", "the shaper's terrace", "shapers terrace" },
    levels = "58-60",
    zone = "Un'Goro Crater",
    floors = {
      {
        name = "The Shaper's Terrace",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\shapers_terrace_1.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "plateau", label = "Shaper's Plateau",         x = 0.19, y = 0.50, w = 0.20, h = 0.24, subzones = { "the shaper's terrace", "shaper's plateau", "walk of communion", "titanosaur" } },
          { id = "plains",  label = "Verdant Plains & Gardens", x = 0.50, y = 0.24, w = 0.30, h = 0.22, subzones = { "the verdant plains", "botanical grounds", "ravasaur", "izha'rel", "tor'rel", "venomridge", "thunderhoof" } },
          { id = "tarpits", label = "Tar Pits & Ruby Spring",   x = 0.50, y = 0.76, w = 0.30, h = 0.22, isWater = true, subzones = { "lost tar pits", "ruby spring", "direhorn", "cinder", "king op" } },
          { id = "pillar",  label = "Pillar of Assimilation",   x = 0.83, y = 0.50, w = 0.22, h = 0.26, subzones = { "pillar of assimilation", "nanaya" } },
        },
        links = {
          { "plateau", "plains" },
          { "plateau", "tarpits" },
          { "plains", "pillar" },
          { "tarpits", "pillar" },
        },
        entrances = {
          { x = 0.2344, y = 0.7005, label = "Entrance (North Rim, Un'Goro Crater)" },
          { x = 0.83, y = 0.32, label = "Up to Crystalline Highlands / Prismatic Talus (Floor 2)", targetFloor = 2 },
        },
        bosses = {
          { num = 1,  name = "Titanosaur",         x = 0.19, y = 0.60, note = "Roaming devilsaur along Shaper's Plateau (mounts allowed inside)" },
          { num = 2,  name = "Ravasaur Hunters",   aliases = { "Izha'Rel and Tor'Rel", "Izha'Rel", "Tor'Rel" }, x = 0.44, y = 0.30, note = "Izha'Rel & Tor'Rel raptor duo in the northern gardens" },
          { num = 3,  name = "Venomridge",         x = 0.50, y = 0.33, note = "Verdant Plains / Botanical Grounds" },
          { num = 4,  name = "Thunderhoof",        x = 0.59, y = 0.33, note = "Verdant Plains ridge" },
          { num = 5,  name = "Direhorn Matriarch", x = 0.39, y = 0.56, note = "South rim / Lost Tar Pits" },
          { num = 6,  name = "Cinder",             x = 0.27, y = 0.62, note = "Red Power Crystal Archival Panel (West Ridge / Ruby Spring)" },
          { num = 7,  name = "King Op",            x = 0.48, y = 0.48, rare = true, note = "Rare spawn on the terrace" },
          { num = 11, name = "Nanaya",             x = 0.85, y = 0.53, note = "Final boss at Pillar of Assimilation (awaken via Titan Panel)" },
        },
      },
      {
        name = "Crystalline Highlands",
        texture = "Interface\\AddOns\\maps-forever-pack\\Media\\shapers_terrace_2.tga",
        hasTexture = true,
        aspect = 768 / 1024,
        rooms = {
          { id = "causeway",  label = "Highlands Causeway",    x = 0.28, y = 0.50, w = 0.26, h = 0.26, subzones = { "the highlands causeway", "watcher's overlook", "snowtalon" } },
          { id = "highlands", label = "Crystalline Highlands", x = 0.69, y = 0.50, w = 0.30, h = 0.28, subzones = { "crystalline highlands", "prismatic talus", "bolt", "vitrix" } },
        },
        links = { { "causeway", "highlands" } },
        entrances = {
          { x = 0.09, y = 0.50, label = "Back to The Shaper's Terrace (Floor 1)", targetFloor = 1 },
        },
        bosses = {
          { num = 8,  name = "Snowtalon", x = 0.28, y = 0.61, note = "Blue Power Crystal Panel behind NW waterfall cave" },
          { num = 9,  name = "Bolt",      x = 0.62, y = 0.62, note = "Crystalline Highlands / Prismatic Talus crystal console" },
          { num = 10, name = "Vitrix",    x = 0.76, y = 0.62, note = "Crystalline Highlands crystal console" },
        },
      },
    },
  },
}

local ENTRANCES = {
  [1420] = { -- Tirisfal Glades
    { x = 0.634, y = 0.674, dungeonId = "ruins_of_lordaeron", label = "Ruins of Lordaeron", note = "Entrance inside the ruined capital above Undercity" },
  },
  [1455] = { -- Ironforge
    { x = 0.278, y = 0.479, dungeonId = "hall_of_thanes", label = "The Hall of Thanes", note = "Old Ironforge vault beneath Ironforge (enter via High Seat)" },
  },
  [1458] = { -- Undercity
    { x = 0.725, y = 0.114, dungeonId = "ruins_of_lordaeron", label = "Ruins of Lordaeron", note = "Ruins entrance above Undercity" },
  },
  [1437] = { -- Wetlands
    { x = 0.478, y = 0.562, dungeonId = "excavation_site", label = "Excavation Site: Wetlands", note = "Titan dig site above Whelgar's Excavation" },
  },
  [1446] = { -- Tanaris
    { x = 0.387, y = 0.200, dungeonId = "zul_farrak" },
  },
  [1434] = { -- Stranglethorn Vale
    { x = 0.214, y = 0.279, dungeonId = "the_drowned_city", label = "The Drowned City", note = "Underwater entrance off Stranglethorn coast (west of Grom'gol)" },
  },
  [2548] = { -- The Riverglades
    { x = 0.375, y = 0.373, dungeonId = "kroldok_stronghold", label = "Krol'dok Stronghold", note = "Northern Riverglades, on the hill above Sunnyglade" },
  },
  [1445] = { -- Dustwallow Marsh
    { x = 0.753, y = 0.141, dungeonId = "alcaz_prison", label = "Alcaz Prison", note = "Cellar of the northern prison building on Alcaz Island" },
  },
  [1447] = { -- Azshara
    { x = 0.386, y = 0.332, dungeonId = "blackmaw_hold", label = "Blackmaw Hold", note = "Furbolg gate in northwestern Azshara" },
  },
  [1449] = { -- Un'Goro Crater
    { x = 0.481, y = 0.061, dungeonId = "shapers_terrace", label = "The Shaper's Terrace", note = "Northern rim above Marshal's Refuge — climb stairs to the Titan temple" },
  },
}

local function TryRegister()
  if MapsForever_RegisterPackDungeons then
    MapsForever_RegisterPackDungeons(DUNGEONS, ENTRANCES)
    return true
  end
  return false
end

if not TryRegister() then
  -- No compatible map addon has loaded yet (load order is only a hint):
  -- retry as addons load, then unregister at PLAYER_LOGIN if none is installed.
  local retry = CreateFrame("Frame")
  retry:RegisterEvent("ADDON_LOADED")
  retry:RegisterEvent("PLAYER_LOGIN")
  retry:SetScript("OnEvent", function(self, event)
    if TryRegister() or event == "PLAYER_LOGIN" then
      self:UnregisterAllEvents()
    end
  end)
end
