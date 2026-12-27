module Figter_data
  
data_id = 38
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "M_Musketeer"
ATK_SE[data_id] = "spearbasic_0"
ATK_SE_NUM[data_id] = 9
DEF_SE[data_id] = nil
DEF_SE_NUM[data_id] = nil
S_ATK_SE[data_id] = "bullet_ric_0"
S_ATK_SE_NUM[data_id] = 8
AMMO_NAME[data_id] = "Missile_CrossbowBolt"
AMMO_D_NAME[data_id] = "DROP_CrossbowBolt"
S_SHOOT_SE[data_id] = "gun_shoot_0"
S_SHOOT_SE_NUM[data_id] = 9
S_PASSBY_SE[data_id] = "bullet_pass_0"
S_PASSBY_SE_NUM[data_id] = 9
S_DROP_SE[data_id] = "bullet_ric_0"
S_DROP_SE_NUM[data_id] = 8
S_FLY_TYPE[data_id] = 3
#=======类别=================
THE_NAME[data_id] = "雇佣火枪手"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   true
HEAVY[data_id]  =    false 
LABEL[data_id] = 5
DESCRIPTION[data_id] = "配备滑膛枪，是重甲单位的克星。"
#1 light infan #2 heavy infan #3 light cav #4 heavy cav 
#5 missle_inf  #6 missle_cav  #7 elite  #8 special
#==========属性==============
HP_MAX[data_id]  =   150
AMMOR_HP[data_id]  = 15
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 65
BRO_ATK[data_id]  =  5
S_BASE_ATK[data_id] = 265
S_BRO_ATK[data_id]  = 75
ATK_SKILL[data_id] = 20
DEF_SKILL[data_id] = 20
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=35
MORALE[data_id]  =   60    #100max
CRITICAL_HIT[data_id] = 0
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 295
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  10
ENGAGE_RANGE_MIN[data_id]  =  3
MOVEMENT_SPEED[data_id]  =  3
ACCURATCY[data_id]  = 65

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 18


ATK_CODE[data_id] = "target.animation_id = 164 if target != nil"

#===========战略用=============
EXP[data_id]  =      6                
PRICE[data_id]  =    275              
EXP_NEED[data_id]  = 50              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = nil


end
