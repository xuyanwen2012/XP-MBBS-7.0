module Figter_data
  
data_id = 18
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "O_BigGuy"
ATK_SE[data_id]  = "axehit_"
ATK_SE_NUM[data_id]  = 1
DEF_SE[data_id] = "metal_on_wood_0"
DEF_SE_NUM[data_id] = 9
S_ATK_SE[data_id]  = nil
S_ATK_SE_NUM[data_id]  = nil
AMMO_NAME[data_id]  =    nil
AMMO_D_NAME[data_id]  = nil
S_SHOOT_SE[data_id] = nil
S_SHOOT_SE_NUM[data_id] = nil
S_PASSBY_SE[data_id] = nil
S_PASSBY_SE_NUM[data_id] = nil
S_DROP_SE[data_id] = nil
S_DROP_SE_NUM[data_id] = nil
S_FLY_TYPE[data_id] = nil
#=======类别=================
THE_NAME[data_id]  = "绿林好汉"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    true 
LABEL[data_id] = 2
DESCRIPTION[data_id] = "绿林好汉，极重重装步兵，多数出没于森林之中，力大无比，其战斧可以轻易劈开一颗树，无恶不作"
#==========属性==============
HP_MAX[data_id]  =   475
AMMOR_HP[data_id]  = 35
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  =  145
BRO_ATK[data_id]  =  35
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 65
DEF_SKILL[data_id] = 35
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 20
CHARGE_BOUN[data_id]=45
MORALE[data_id]  =   80   #100max
CRITICAL_HIT[data_id] = 25
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  2.25
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 0

ATK_CODE[data_id] = "@target.add_state(4) if rand(2) == 0;"

#===========战略用=============
EXP[data_id]  =      15                
PRICE[data_id]  =    395              
EXP_NEED[data_id]  = 50              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = 11

end
