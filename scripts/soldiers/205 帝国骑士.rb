module Figter_data
  
data_id = 15
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "E_Knight"
ATK_SE[data_id]  = "spearbasic_0"
ATK_SE_NUM[data_id]  = 9
DEF_SE[data_id] = "shield_metal_metal_0"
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
THE_NAME[data_id]  = "帝国骑士"
IS_CAL[data_id]  =   true
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    true 
LABEL[data_id] = 4
DESCRIPTION[data_id] = "赫西帝国皇家骑士，极重装骑兵，多数为赫西贵族，骑士阶级组成，拥有若干扈从，全身板甲使其成为了帝国最精锐的战士"
#==========属性==============
HP_MAX[data_id]  =   575
AMMOR_HP[data_id]  = 40
SHD_HP[data_id]  =   60
BASE_ATK[data_id]  = 120
BRO_ATK[data_id]  =  15
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 65
DEF_SKILL[data_id] = 45
ANTI_CAV[data_id]  = 35
ANTI_INF[data_id]  = 40
CHARGE_BOUN[data_id]=295
MORALE[data_id]  =   90    #100max
CRITICAL_HIT[data_id] = 15
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  3.5
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 0

ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      18              
PRICE[data_id]  =    475              
EXP_NEED[data_id]  = 50              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = 10



end
