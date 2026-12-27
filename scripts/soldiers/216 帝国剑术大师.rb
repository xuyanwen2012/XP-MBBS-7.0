module Figter_data
#1 light infan #2 heavy infan #3 light cav #4 heavy cav 
#5 missle_inf  #6 missle_cav  #7 elite  #8 special
data_id = 26
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "E-SwordMaster"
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
THE_NAME[data_id]  = "帝国剑术大师"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    true 
LABEL[data_id] = 2
DESCRIPTION[data_id] = "赫西帝国剑术大师，陷阵重装步兵，精通双手剑术。多数由每年的竞技大会中选拔而出。"
#==========属性==============
HP_MAX[data_id]  =   405
AMMOR_HP[data_id]  = 35
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 105
BRO_ATK[data_id]  =  10
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 85
DEF_SKILL[data_id] = 45
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 5
CHARGE_BOUN[data_id]=35
MORALE[data_id]  =   65    #100max
CRITICAL_HIT[data_id] = 15
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  1
ENGAGE_RANGE_MIN[data_id]  =  1
MOVEMENT_SPEED[data_id]  =  2.5
ACCURATCY[data_id]  = 100

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 0

ATK_CODE[data_id] = "@target.jump(0,0) unless @target.is_cal"

#===========战略用=============
EXP[data_id]  =      8                
PRICE[data_id]  =    275              
EXP_NEED[data_id]  = 35              
NEXT_LEVEL[data_id]  = [11]      
CAPTAIN_SKILL[data_id]  = 12

end
