module Figter_data
#1 light infan #2 heavy infan #3 light cav #4 heavy cav 
#5 missle_inf  #6 missle_cav  #7 elite  #8 special
data_id = 36
#=====基本、模型信息==========
CHARACTER_NAME[data_id] = "N_Javelin"
ATK_SE[data_id] = "spearbasic_0"
ATK_SE_NUM[data_id] = 9
DEF_SE[data_id] = "shield_wood_wood_0"
DEF_SE_NUM[data_id] = 9
S_ATK_SE[data_id] = "spearbasic_0"
S_ATK_SE_NUM[data_id] = 9
AMMO_NAME[data_id] = "Missile_Javelin-2"
AMMO_D_NAME[data_id] = "DROP_Javelin"
S_SHOOT_SE[data_id] = "throw_javelin_0"
S_SHOOT_SE_NUM[data_id] = 1
S_PASSBY_SE[data_id] = "javelin_pass_by_"
S_PASSBY_SE_NUM[data_id] = 2
S_DROP_SE[data_id] = "javelin_ground_0"
S_DROP_SE_NUM[data_id] = 1
S_FLY_TYPE[data_id] = 0
#=======类别=================
THE_NAME[data_id] = "诺尔森标枪手"
IS_CAL[data_id]  =   false
IS_ARC[data_id]  =   true
HEAVY[data_id]  =    false 
LABEL[data_id] = 5
DESCRIPTION[data_id] = "test"
#==========属性==============
HP_MAX[data_id]  =   305              #血量上限
AMMOR_HP[data_id]  = 5               #护甲值
SHD_HP[data_id]  =   65                #盾甲值
BASE_ATK[data_id]  = 75               #基本攻击力
BRO_ATK[data_id]  =  5               #破甲攻击力
S_BASE_ATK[data_id] = 165
S_BRO_ATK[data_id]  = 45
ATK_SKILL[data_id] = 45               #攻击技巧
DEF_SKILL[data_id] = 25               #防御技巧
ANTI_CAV[data_id]  = 0               #反骑兵伤害加成
ANTI_INF[data_id]  = 5                #反步兵伤害加成
CHARGE_BOUN[data_id]=35               #冲锋加成
MORALE[data_id]  =   65               #士气 (100max）
CRITICAL_HIT[data_id] = 5
EXPLOSION_SETTINGS[data_id] = nil

ATK_FR[data_id] = 75
ATK_RANGE[data_id]  =  1
ENGAGE_RANGE[data_id]  =  8
ENGAGE_RANGE_MIN[data_id]  =  4
MOVEMENT_SPEED[data_id]  =  3
ACCURATCY[data_id]  = 70

LIVE_CHANCE[data_id]  = 20
AMMO_MAX[data_id] = 14

ATK_CODE[data_id] = nil

#===========战略用=============
EXP[data_id]  =      2                #击杀获得经验
PRICE[data_id]  =    155              #价格
EXP_NEED[data_id]  = 20               #升级所需经验
NEXT_LEVEL[data_id]  = []            #下一阶兵种
CAPTAIN_SKILL[data_id]  = nil



end
