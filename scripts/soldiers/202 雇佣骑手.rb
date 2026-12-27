module Figter_data
  
data_id = 12
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "M_Horseman"
ATK_SE[data_id]  = "spearbasic_0"
ATK_SE_NUM[data_id]  = 9
DEF_SE[data_id] = "shield_cav_"
DEF_SE_NUM[data_id] = 3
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
THE_NAME[data_id]  = "雇佣骑手"
IS_CAL[data_id]  =   true
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    true 
LABEL[data_id] = 3
DESCRIPTION[data_id] = "雇佣骑手，中装骑兵，为了养活自己和自己的马匹，不写一切代价成为了雇佣兵，配有优良的盔甲"
#==========属性==============
HP_MAX[data_id]  =   375
AMMOR_HP[data_id]  = 25
SHD_HP[data_id]  =   60
BASE_ATK[data_id]  = 75
BRO_ATK[data_id]  =  15
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 35
DEF_SKILL[data_id] = 25
ANTI_CAV[data_id]  = 25
ANTI_INF[data_id]  = 5
CHARGE_BOUN[data_id]=235
MORALE[data_id]  =   60    #100max
CRITICAL_HIT[data_id] = 15
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  3.75
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 0

ATK_CODE[data_id] = nil


#===========战略用=============
EXP[data_id]  =      10                
PRICE[data_id]  =    325              
EXP_NEED[data_id]  = 50              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = nil


end
