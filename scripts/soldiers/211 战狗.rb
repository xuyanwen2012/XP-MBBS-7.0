module Figter_data
  
data_id = 21
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "O_Wolf"
ATK_SE[data_id] = "066-Animal0"
ATK_SE_NUM[data_id] = 1
DEF_SE[data_id] = nil
DEF_SE_NUM[data_id] = nil
S_ATK_SE[data_id] = nil
S_ATK_SE_NUM[data_id] = nil
AMMO_NAME[data_id] = nil
AMMO_D_NAME[data_id] = nil
S_SHOOT_SE[data_id] = nil
S_SHOOT_SE_NUM[data_id] = nil
S_PASSBY_SE[data_id] = nil
S_PASSBY_SE_NUM[data_id] = nil
S_DROP_SE[data_id] = nil
S_DROP_SE_NUM[data_id] = nil
S_FLY_TYPE[data_id] = nil
#=======类别=================
THE_NAME[data_id] = "战狗"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    false 
LABEL[data_id] = 8
DESCRIPTION[data_id] = "战狗，拉卡德种狗，被训练后可以用作战场上的杀戮机器，其冲刺速度对任何来说都是致命的"
#==========属性==============
HP_MAX[data_id]  =   150
AMMOR_HP[data_id]  = 0
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 65
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
BRO_ATK[data_id]  =  15
ATK_SKILL[data_id] = 75
DEF_SKILL[data_id] = 25
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 25
CHARGE_BOUN[data_id]=50
MORALE[data_id]  =   45    #100max
CRITICAL_HIT[data_id] = 0
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 45
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  3.75
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 1

ATK_CODE[data_id] = "@target.add_state(5);"

#===========战略用=============
EXP[data_id]  =      3                
PRICE[data_id]  =    105              
EXP_NEED[data_id]  = 5              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = nil



end
