module Army_data
  
data_id = 1
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "HERO_Hero1"
DESCRIBITION[data_id] = "阿西尔斯大帝常胜军，所向披靡."
#=======类别=================
THE_NAME[data_id] = "斯瓦迪亚皇家军"
=begin
  GROUP1 中坚
  GROUP2 侧翼1
  GROUP3 侧翼2
  GROUP4 先锋
  GROUP5 殿后
=end
#==========属性==============
GROUP1[data_id] = [11,11,9,9,9]
GROUP2[data_id] = [2,2]
GROUP3[data_id] = [2,2,2]
GROUP4[data_id] = [4,4,4,4,4,5,5,5,5]
GROUP5[data_id] = [3,3,3,3,3]


end
