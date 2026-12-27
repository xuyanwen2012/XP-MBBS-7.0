module Figter_data
  
data_id = 7
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "M_Archer"
ATK_SE[data_id] = "spearbasic_0"
ATK_SE_NUM[data_id] = 9
DEF_SE[data_id] = nil
DEF_SE_NUM[data_id] = nil
S_ATK_SE[data_id] = "arrowbasic_"
S_ATK_SE_NUM[data_id] = 14
AMMO_NAME[data_id] = "Missile_LongArrow"
AMMO_D_NAME[data_id] = "DROP_LongArrow"
S_SHOOT_SE[data_id] = "bow twang_0"
S_SHOOT_SE_NUM[data_id] = 2
S_PASSBY_SE[data_id] = "arrow_pass_0"
S_PASSBY_SE_NUM[data_id] = 9
S_DROP_SE[data_id] = "arrow_ground_0"
S_DROP_SE_NUM[data_id] = 8
S_FLY_TYPE[data_id] = 0
#=======类别=================
THE_NAME[data_id] = "雇佣弓箭手"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   true
HEAVY[data_id]  =    false 
LABEL[data_id] = 5
DESCRIPTION[data_id] = "轻步兵，常年泡在酒吧的雇佣兵，多数是来到卡拉德大陆冒险的年轻人，配备弓箭"
#==========属性==============
HP_MAX[data_id]  =   150
AMMOR_HP[data_id]  = 20
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 65
BRO_ATK[data_id]  =  5
S_BASE_ATK[data_id] = 115
S_BRO_ATK[data_id]  = 5
ATK_SKILL[data_id] = 20
DEF_SKILL[data_id] = 5
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=0
MORALE[data_id]  =   50    #100max
CRITICAL_HIT[data_id] = 0
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 100
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  15
ENGAGE_RANGE_MIN[data_id]  =  4
MOVEMENT_SPEED[data_id]  =  3
ACCURATCY[data_id]  = 75

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 25

ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      2                #击杀获得经验
PRICE[data_id]  =    155              #价格
EXP_NEED[data_id]  = 20               #升级所需经验
NEXT_LEVEL[data_id]  = []            #下一阶兵种
CAPTAIN_SKILL[data_id]  = nil

end
