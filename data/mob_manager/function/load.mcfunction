##Trader Team settings
team add wandering_trader "Wandering Trader"
team modify wandering_trader color blue

##default technical scoreboard
scoreboard objectives add mob_manager.technical dummy
scoreboard objectives add mob_manager.village.letterbox.step dummy
scoreboard objectives add mob_manager.village.letterbox.left minecraft.custom:minecraft.leave_game

##additional scoreboards
scoreboard objectives remove mob_manager.rarity_mobs.common.timer
scoreboard objectives remove mob_manager.rarity_mobs.rare.timer
scoreboard objectives remove mob_manager.rarity_mobs.legendary.timer
scoreboard objectives remove mob_manager.rarity_mobs.mythic.timer
scoreboard objectives add mob_manager.rarity_mobs.common.timer dummy
scoreboard objectives add mob_manager.rarity_mobs.rare.timer dummy
scoreboard objectives add mob_manager.rarity_mobs.legendary.timer dummy
scoreboard objectives add mob_manager.rarity_mobs.mythic.timer dummy
scoreboard objectives add mob_manager.playerhead.id dummy
scoreboard objectives add mob_manager.locator_bar.checked dummy
scoreboard objectives add mob_manager.playerhead.update minecraft.custom:minecraft.leave_game
scoreboard objectives add mob_manager.used.bell minecraft.custom:minecraft.bell_ring

##apply default values on first load
execute unless data storage eden:settings mob_manager.sulfur_cube run data modify storage eden:settings mob_manager.sulfur_cube set value {bodyicon:"sulfur_cube_spawn_egg",type:"sulfur_cube",scale_min:100,mobhead:0.25,allow_mob:enabled,allow_mob_initial:false,mobhead_initial:25,locator_color:"64e764",locator_range:8,scale_max:100,health:100,tempt_range:100,follow_range:100,safe_fall:100,move_speed:100,burn:enabled,pickup:enabled,silent:disabled,drown:enabled,breed:enabled,burn_initial:false,pickup_initial:false,silent_initial:true,drown_initial:false,breed_initial:false,command_template:",tempt_range:$(tempt_range),mobhead:$(mobhead),allow_mob:$(allow_mob),locator_color:\'$(locator_color)\',locator_range:$(locator_range),pickup:$(pickup),scale_min:$(scale_min),scale_max:$(scale_max),health:$(health),follow_range:$(follow_range),safe_fall:$(safe_fall),move_speed:$(move_speed),burn:$(burn),silent:$(silent),drown:$(drown),breed:$(breed)}"}
execute unless data storage eden:settings mob_manager.frostbite run data modify storage eden:settings mob_manager.frostbite set value {bodyicon:"frostbite_spawn_egg",type:"frostbite",attck_dmg:100,mobhead:0.25,allow_mob:enabled,allow_mob_initial:false,mobhead_initial:25,locator_color:"8b0000",locator_range:16,scale_min:90,scale_max:110,health:100,follow_range:100,safe_fall:100,move_speed:100,burn:enabled,pickup:enabled,silent:disabled,drown:enabled,burn_initial:false,pickup_initial:false,silent_initial:true,drown_initial:false,command_template:",mobhead:$(mobhead),allow_mob:$(allow_mob),locator_color:\'$(locator_color)\',locator_range:$(locator_range),pickup:$(pickup),attck_dmg:$(attck_dmg),scale_min:$(scale_min),scale_max:$(scale_max),health:$(health),follow_range:$(follow_range),safe_fall:$(safe_fall),move_speed:$(move_speed),burn:$(burn),silent:$(silent),drown:$(drown)}"}
execute unless data storage eden:settings mob_manager.misc run function mob_manager:default_values

##fix Stray Ice drop chance stored as 10 (1000%) instead of 0.1 in versions before 3.9
execute if data storage eden:settings mob_manager.mob_drops{strayice:10} run data modify storage eden:settings mob_manager.mob_drops.strayice set value 0.1

##fix Zombie Horse and Sulfur Cube settings broken by saving "All Passive Mobs", in versions before 4.0
execute if data storage eden:settings mob_manager.zombie_horse run data modify storage eden:settings mob_manager.zombie_horse.type set value "zombie_horse"
execute if data storage eden:settings mob_manager.zombie_horse if data storage eden:settings mob_manager.all_neutral.command_template run data modify storage eden:settings mob_manager.zombie_horse.command_template set from storage eden:settings mob_manager.all_neutral.command_template
execute if data storage eden:settings mob_manager.sulfur_cube run data modify storage eden:settings mob_manager.sulfur_cube.type set value "sulfur_cube"

##remove old wandering trader trade settings no longer used (Miniblock/Plushie/Treasure Book moved to always-on data-driven trades)
data remove storage eden:settings mob_manager.wandering_trader_settings.miniblockpayamount
data remove storage eden:settings mob_manager.wandering_trader_settings.miniblockpayitem
data remove storage eden:settings mob_manager.wandering_trader_settings.miniblock
data remove storage eden:settings mob_manager.wandering_trader_settings.miniblock_initial
data remove storage eden:settings mob_manager.wandering_trader_settings.plushiepayamount
data remove storage eden:settings mob_manager.wandering_trader_settings.plushiepayitem
data remove storage eden:settings mob_manager.wandering_trader_settings.plushie
data remove storage eden:settings mob_manager.wandering_trader_settings.plushie_initial
data remove storage eden:settings mob_manager.wandering_trader_settings.treasurebookpayamount
data remove storage eden:settings mob_manager.wandering_trader_settings.treasurebookpayitem
data remove storage eden:settings mob_manager.wandering_trader_settings.treasurebook
data remove storage eden:settings mob_manager.wandering_trader_settings.treasurebook_initial

##add the village entry screen effect toggle to villager settings saved before 4.5
execute if data storage eden:settings mob_manager.villager_settings unless data storage eden:settings mob_manager.villager_settings.villagename_effect run data modify storage eden:settings mob_manager.villager_settings merge value {villagename_effect:"enabled",villagename_effect_initial:"false"}
execute if data storage eden:settings mob_manager.villager_settings run data modify storage eden:settings mob_manager.villager_settings.command_template set value "function mob_manager:dialog/command_template/villager {pet:$(pet),validmobs:\'$(validmobs)\',locator_color:\'$(locator_color)\',locator_range:$(locator_range),village_heal_distance:$(village_heal_distance),villagecenter_healing:$(villagecenter_healing),villagename_rename:$(villagename_rename),villagename_msg:$(villagename_msg),villagename_effect:$(villagename_effect),villagename:$(villagename),talking:$(talking),breeddiversity:$(breeddiversity),gossip:$(gossip),restock:$(restock),customname:$(customname)}"

##add the mobhead/playerhead drop chance settings to mob equipment settings saved before 4.6
execute if data storage eden:settings mob_manager.mob_equipment.misc unless data storage eden:settings mob_manager.mob_equipment.misc.mobheads_drop run data modify storage eden:settings mob_manager.mob_equipment.misc merge value {playerheads_drop:0.08,playerheads_drop_initial:8,mobheads_drop:0.08,mobheads_drop_initial:8}
execute if data storage eden:settings mob_manager.mob_equipment.misc run data modify storage eden:settings mob_manager.mob_equipment.misc.command_template set value "function mob_manager:dialog/command_template/mob_equipment/misc {vex_equip:$(vex_equip),leathercolor:$(leathercolor),trim:$(trim),bannershield:$(bannershield),playerheads:$(playerheads),mobheads:$(mobheads),playerheads_drop:$(playerheads_drop),mobheads_drop:$(mobheads_drop)}"

##Update DB
data modify storage eden:database names.village set from storage eden:database village
function mob_manager:database/create

##start repeating loops
function mob_manager:start

##set data pack version
data modify storage eden:datapack nice_mob_manager.version set value "4.7"