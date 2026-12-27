module Figter_data
  
data_id = 39
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "0_Block"
ATK_SE[data_id] = nil
ATK_SE_NUM[data_id] = nil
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
THE_NAME[data_id] = "障碍物"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   false
HEAVY[data_id]  =    true 
DEAD_ANIMATION_ID[data_id] = 107
IS_OBJ[data_id] = true
LABEL[data_id] = 8
DESCRIPTION[data_id] = "阻挡敌军步伐必备工具"
#1 light infan #2 heavy infan #3 light cav #4 heavy cav 
#5 missle_inf  #6 missle_cav  #7 elite  #8 special
#==========属性==============
HP_MAX[data_id]  =   200
AMMOR_HP[data_id]  = 0
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 0
BRO_ATK[data_id]  =  0
S_BASE_ATK[data_id] = 0
S_BRO_ATK[data_id]  = 0
ATK_SKILL[data_id] = 0
DEF_SKILL[data_id] = 0
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=0
MORALE[data_id]  =   0    #100max
CRITICAL_HIT[data_id] = 0
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 0
ATK_RANGE[data_id]  =  0
ENGAGE_RANGE[data_id]  =  0
ENGAGE_RANGE_MIN[data_id]  =  0
MOVEMENT_SPEED[data_id]  =  0
ACCURATCY[data_id]  =0

LIVE_CHANCE[data_id]  = 0
AMMO_MAX[data_id] = 0


ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      0                
PRICE[data_id]  =    5              
EXP_NEED[data_id]  = 99999              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = nil



end
