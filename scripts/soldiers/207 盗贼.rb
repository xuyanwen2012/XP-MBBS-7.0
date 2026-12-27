module Figter_data
  
data_id = 17
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "M_Thief"
ATK_SE[data_id] = "spearbasic_0"
ATK_SE_NUM[data_id] = 9
DEF_SE[data_id] = nil
DEF_SE_NUM[data_id] = nil
S_ATK_SE[data_id] = "spearbasic_0"
S_ATK_SE_NUM[data_id] = 9
AMMO_NAME[data_id] = "Missile_FeiDao"
AMMO_D_NAME[data_id] = "DROP_FeiDao"
S_SHOOT_SE[data_id] = "throw_knife_0"
S_SHOOT_SE_NUM[data_id] = 4
S_PASSBY_SE[data_id] = "knife_pass_0"
S_PASSBY_SE_NUM[data_id] = 4
S_DROP_SE[data_id] = "knife_ground_0"
S_DROP_SE_NUM[data_id] = 3
S_FLY_TYPE[data_id] = 2
#=======类别=================
THE_NAME[data_id] = "盗贼"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   true
HEAVY[data_id]  =    false 
LABEL[data_id] = 8
DESCRIPTION[data_id] = "神秘刺客，轻步兵，酒馆小巷到处都是他们的身影，然而从来没有人知道他们来自哪里，凡是知道的人都会被刺杀"
#==========属性==============
HP_MAX[data_id]  =   300
AMMOR_HP[data_id]  = 0
SHD_HP[data_id]  =   0
BASE_ATK[data_id]  = 95
BRO_ATK[data_id]  =  35
S_BASE_ATK[data_id] = 85
S_BRO_ATK[data_id]  = 20
ATK_SKILL[data_id] = 55
DEF_SKILL[data_id] = 15
ANTI_CAV[data_id]  = 0
ANTI_INF[data_id]  = 0
CHARGE_BOUN[data_id]=30
MORALE[data_id]  =   90    #100max
CRITICAL_HIT[data_id] = 30
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 30
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  6
ENGAGE_RANGE_MIN[data_id]  =  3
MOVEMENT_SPEED[data_id]  =  3.25
ACCURATCY[data_id]  = 85

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 4


ATK_CODE[data_id] = "t = @target.nil? ? target : @target; t.add_state(4)" #"t = @target.nil? ? target : @target; (t.animation_id = 140;t.dead;display_killing_msg(t)) if rand(10) == 0"

#===========战略用=============
EXP[data_id]  =      10                
PRICE[data_id]  =    335              
EXP_NEED[data_id]  = 50              
NEXT_LEVEL[data_id]  = [] 
CAPTAIN_SKILL[data_id]  = nil

end
