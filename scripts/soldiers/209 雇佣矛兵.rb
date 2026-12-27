module Figter_data
  
data_id = 19
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "M_Javelin"
ATK_SE[data_id] = "spearbasic_0"
ATK_SE_NUM[data_id] = 9
DEF_SE[data_id] = "shield_wood_wood_0"
DEF_SE_NUM[data_id] = 9
S_ATK_SE[data_id] = "missile_flesh_0"
S_ATK_SE_NUM[data_id] = 8
AMMO_NAME[data_id] = "Missile_Javelin"
AMMO_D_NAME[data_id] = "DROP_Javelin"
S_SHOOT_SE[data_id] = "throw_javelin_0"
S_SHOOT_SE_NUM[data_id] = 3
S_PASSBY_SE[data_id] = "javelin_pass_by_"
S_PASSBY_SE_NUM[data_id] = 2
S_DROP_SE[data_id] = "javelin_ground_0"
S_DROP_SE_NUM[data_id] = 1
S_FLY_TYPE[data_id] = 0
#=======类别=================
THE_NAME[data_id] = "雇佣矛兵"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   true
HEAVY[data_id]  =    false 
LABEL[data_id] = 1
DESCRIPTION[data_id] = "雇佣矛兵，中装步兵，为了钱什么都可以干的出来，配有致命的标枪"
#==========属性==============
HP_MAX[data_id]  =   375
AMMOR_HP[data_id]  = 25
SHD_HP[data_id]  =   50
BASE_ATK[data_id]  = 60
BRO_ATK[data_id]  =  20
S_BASE_ATK[data_id] = 150
S_BRO_ATK[data_id]  = 45
ATK_SKILL[data_id] = 25
DEF_SKILL[data_id] = 45
ANTI_CAV[data_id]  = 65
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=30
MORALE[data_id]  =   65    #100max
CRITICAL_HIT[data_id] = 10
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 45
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  8
ENGAGE_RANGE_MIN[data_id]  =  4
MOVEMENT_SPEED[data_id]  =  3
ACCURATCY[data_id]  = 95

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 1

ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      6                
PRICE[data_id]  =    305              
EXP_NEED[data_id]  = 50              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = nil

end
