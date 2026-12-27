module Army_data
  
data_id = 4
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "E_ManAtArm"
DESCRIBITION[data_id] = "阿西尔斯大帝常胜军，所向披靡."
#=======类别=================
THE_NAME[data_id] = "支援射手团"
=begin
  GROUP1 中坚
  GROUP2 侧翼1
  GROUP3 侧翼2
  GROUP4 先锋
  GROUP5 殿后
=end
#==========属性==============
GROUP1[data_id] = [7,7,7,7,7]
GROUP2[data_id] = [7,7,7,7,7]
GROUP3[data_id] = [7,7,7,7,7]
GROUP4[data_id] = [4,4,4,4,4,4,4,4,4,4]
GROUP5[data_id] = []
end
