module Figter_data
  
data_id = 9
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "E_HeavyInfantry"
ATK_SE[data_id]  = "swordbasic_"
ATK_SE_NUM[data_id]  = 11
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
THE_NAME[data_id]  = "帝国重步兵"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    true 
LABEL[data_id] = 2
DESCRIPTION[data_id] = "赫西帝国职业士兵，重装步兵，帝国训练出的优秀全职士兵，其战斗素质令敌人胆颤"
#==========属性==============
HP_MAX[data_id]  =   455
AMMOR_HP[data_id]  = 35
SHD_HP[data_id]  =   65
BASE_ATK[data_id]  = 110
BRO_ATK[data_id]  =  5
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 55
DEF_SKILL[data_id] = 45
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=40
MORALE[data_id]  =   65    #100max
CRITICAL_HIT[data_id] = 10
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  2
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 0

ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      8                
PRICE[data_id]  =    275              
EXP_NEED[data_id]  = 35              
NEXT_LEVEL[data_id]  = [11]      
CAPTAIN_SKILL[data_id]  = 8

end
