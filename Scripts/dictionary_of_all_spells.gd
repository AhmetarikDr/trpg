extends Node

var LoAS = []
var LoAA = []

var animDone = false

@onready var battleUI: Control = $"../BattleUI"

@onready var spell_damage_anim: AnimatedSprite2D = $Spell_Damage
@onready var focus_anim: AnimatedSprite2D = $Focus_Anim

#Dİctionary of all unique spells
var DoAS = {
	"Damage": {#0
		"power":50,
		"cost":10,
		"type":["Null",],
		"effect":[],
		#"anim":"spell_damage", #the first anim in LoAA
		#...orrrr we can call them from LoAS
	},
	"Thunderbolt": {#1
		"power":80,
		"cost":12,
		"type":["Lightning",], #lightning
		"effect":["paralyze20",],
	},
	"Jimmy Throw": {#2
		"power":5,
		"cost":10,
		"type":["Null","Physical"],
		"effect":["multi5",],
	},
	"Arrow of Light": {#3
		"power":150,
		"cost":45,
		"type":["Holy",],
		"effect":[],
	},
	"Sound Wave": {#4
		"power":70,
		"cost":15,
		"type":["Null",],
		"effect":["stun100",],
	},
	"Fire Ball": {#5
		"power":250,
		"cost":75,
		"type":["Fire",],
		"effect":["burn30",],
	},
	"Swoon": {#6
		"power":1000,
		"cost":0,
		"type":["Death",],
		"effect":["pinch5"],
	},
	"Shrink": {#7
		"power":0,
		"cost":15,
		"type":["Null",],
		"effect":["shrink"],
	},
	"Sad Song": {#8
		"power":0,
		"cost":20,
		"type":["Null",],
		"effect":["unwilling"],
	},
	"Swamp": {#9
		"power":0,
		"cost":30,
		"type":["Nature",],
		"effect":["area","swamp"],
	},
	"Toxic Water": {#10
		"power":30,
		"cost":10,
		"type":["Nature",],
		"effect":["poison80"],
	},
	"Heal": {#11
		"power":40,
		"cost":10,
		"type":["Holy",],
		"effect":["heal"],
	},
	"Recover": {#12
		"power":15,
		"cost":10,
		"type":["Nature",],
		"effect":["heal","lasts5"],
	},
	"Great Heal": {#13
		"power":80,
		"cost":25,
		"type":["Holy",],
		"effect":["heal"],
	},
	"Healing Circle": {#14
		"power":10,
		"cost":10,
		"type":["Holy",],
		"effect":["heal","area","lasts5",],
	},
	"Biggest Bubble": {#15
		"power":20,
		"cost":10,
		"type":["Water",],
		"effect":["wet100","area"],
	},
	"Bunnify": {#16
		"power":0,
		"cost":20,
		"type":["Holy",],
		"effect":["bunny"],
	},
	"Black Hole": {#17
		"power":500,
		"cost":100,
		"type":["Space",],
		"effect":[],
	},
	"Strike": {#18 #Enemy attack, won't be used by the player(?)
		"power":10,
		"cost":0,
		"type":["Null","Physical"],
		"effect":[],
	},
	"Strike+": {#19 #Enemy attack, won't be used by the player(?)
		"power":30,
		"cost":0,
		"type":["Null","Physical"],
		"effect":[],
	},
	"Strike++": {#20 #Enemy attack, won't be used by the player(?)
		"power":50,
		"cost":0,
		"type":["Null","Physical"],
		"effect":[],
	},
	"Ultimate Strike": {#21 #Enemy attack, won't be used by the player(?)
		"power":100,
		"cost":0,
		"type":["Null","Physical"],
		"effect":[],
	},
	"You Can't Pass the Line": {#22 
		"power":0,
		"cost":10,
		"type":["Null",],
		"effect":["line"],
	},
	"Intimidate": {#23
		"power":0,
		"cost":10,
		"type":["Death",],
		"effect":["scare"],
	},
	"Roots": {#24
		"power":0,
		"cost":15,
		"type":["Nature",],
		"effect":["stun50","green100"],
	},
	"Spark": {#25 
		"power":5,
		"cost":5,
		"type":["Lightning",],
		"effect":[],
	},
	"Ember": {#26
		"power":5,
		"cost":5,
		"type":["Fire",],
		"effect":[],
	},
	"Bubble": {#27
		"power":5,
		"cost":5,
		"type":["Water",],
		"effect":[],
	},
	"Gust": {#28
		"power":10,
		"cost":5,
		"type":["Air",],
		"effect":[],
	},
	"Giga Drill Break": {#29 
		"power":250,
		"cost":100,
		"type":["Techno",],
		"effect":[],#pinch or "determination" effect
	},
	"Meteorite": {#30 
		"power":50,
		"cost":12,
		"type":["Space",],
		"effect":["stun10"],
	},
	"Meteor Strike": {#31
		"power":90,
		"cost":30,
		"type":["Space",],
		"effect":["stun5"],
	},
	"Comet": {#32 
		"power":40,
		"cost":12,
		"type":["Space",],
		"effect":["burn50"],
	},
	"Vengefull Spirit": {#33
		"power":25,
		"cost":10,
		"type":["Death",],
		"effect":["scare10"],
	},
	"Holy Grenade": {#34
		"power":70,
		"cost":12,
		"type":["Holy",],
		"effect":["stun30"],
	},
	"Steal": {#35
		"power":0,
		"cost":12,
		"type":["Null",],
		"effect":["steal"],
	},
	"Soul Steal": {#36
		"power":0,
		"cost":100,
		"type":["Death",],
		"effect":["soulsteal"],
	},
	"Snowglobe": {#37
		"power":120,
		"cost":40,
		"type":["Ice",],
		"effect":["resist20", "block"],
	},
	"Damar Patlaması": {#38 #çevirirsin bi ara
		"power":50,
		"cost":40,
		"type":["Death",],
		"effect":["dmg20%"],
	},
	"Focus": {#39
		"power":20,
		"cost":0,
		"type":["Null",],
		"effect":["heal", "self", "healmana"],
	},
}

var types = [#only exists for noting purposes
	"Null", #no type, basic damage
	"Fire", #fire/explosion/heat
	"Lightning", #electric/light
	"Ice", #ice/cold/snow
	"Water", #water/coral/bubble
	"Nature", #plant/ground/poison
	"air", #air/wind/speed
	"Death", #evil/necromency/soul n blood
	"Holy", #light/holy(anti necromancy)/healing
	"Space", #darkness/stars/black holes
	"Techno", #robot/metal/programming
	"Dragon", #draconic powers(pokemon style)
	"Physical", #not a real type, physical attacks
	
	#ideas:
	#"techno", #robot/electric/programming
	"glitch/cheat", #breaking the games rules
	#"water", #water/wetness/steam
	#"air", #wind/hurricane
	#"blood/death", #necromancy, souls n stuff
	#"space/cosmic", #blackhole/meteor/starlight(blue magical light)
	#death + cosmic can replace dark maybe
	"muscle", #not magic, catch these hands
	"love/friendship", #power of friendship/summoning wo necromancy
	"metal/mineral", #metals/machines
	"😂", #didn't know i could do that
	"soul/spirit", #ghost(pkmn)/soul(UTDR)
	
]

var effects = [#this var is a notepad, not gonna be used
	#burn30,paralyze70... is chances of it happening
	#lasts5,... is how long it will stay
	"burnX", #damage every turn, more damage if green,
	#can't burn if wet, goes away if wet,
	"paralyzeX", #chance to stun every turn, more chance if wet
	"poisonX", #hurts little every turn, slowly gets worse
	"wetX", #electric attacks deal more damage, fire less damage,
	"greenX", #fire deals more damage, heals if wet too
	"freezeX", #stun for 1-2 turns, turns to wet after or 
	#when hit by fire, removes green, more chance to freeze if wet
	"stun", #can't move for one turn
	"multiX", #hits multiple times
	"area", #hits every enemy (on the same side)?
	"shrink", #physical attacks deal less damage
	#"physical", #ignores spell resistances
	"unwilling", #attacks deal less damage, 
	#goes away if health is low
	"pinchX", #only works when health is low/get's stronger
	#when health is low (i havent decided)
	"heal", #heals instead of damage, hurts undead
	"lastsX", #same effect activates x times
	"swamp", #slows down(?)/chance to stun, greens 
	"bunny", #turns the enemy into a rabbit enemy
	#(maybe a killerbunny even)
	"resistX", #negates X% of the damage
	"block", #blocks damage based on the power of this spell & mage
	"dmgX%", #deals percentage damage, less effective against bosses
	"self", #can't choose enemies with this spell
	"healmana", #gives mana
]

#var multi = 1

func _ready() -> void:
	LoAS = DoAS.keys()
	
	#LoAA.append(spell_damage) #i'll add them manually
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass





#
