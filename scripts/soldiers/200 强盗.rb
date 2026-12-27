module Figter_data
  
data_id = 10
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "O_Bandit"
ATK_SE[data_id]  = "swordbasic_"
ATK_SE_NUM[data_id]  = 11
DEF_SE[data_id] = "sword_clash_0"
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
THE_NAME[data_id]  = "强盗"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    false 
LABEL[data_id] = 1
DESCRIPTION[data_id] = "不法之徒，轻步兵，出身贫穷的年轻人，迫不得已走上了拦路抢劫的不归路"
#==========属性==============
HP_MAX[data_id]  =   350
AMMOR_HP[data_id]  = 10
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  =  75
BRO_ATK[data_id]  =  5
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 40
DEF_SKILL[data_id] = 15
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=40
MORALE[data_id]  =   55    #100max
CRITICAL_HIT[data_id] = 10
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  3.25
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 0

ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      2                
PRICE[data_id]  =    95              
EXP_NEED[data_id]  = 10             
NEXT_LEVEL[data_id]  = [14] 
CAPTAIN_SKILL[data_id]  = nil



end
