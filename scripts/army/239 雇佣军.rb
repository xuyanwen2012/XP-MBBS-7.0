module Army_data
  
data_id = 3
#=====基本、模型信息==========
CHARACTER_NAME[data_id]  =  "E_Knight"
DESCRIBITION[data_id] = "阿西尔斯大帝常胜军，所向披靡."
#=======类别=================
THE_NAME[data_id] = "雇佣军"
=begin
  GROUP1 中坚
  GROUP2 侧翼1
  GROUP3 侧翼2
  GROUP4 先锋
  GROUP5 殿后
=end
#==========属性==============
GROUP1[data_id] = [31,31,31]
GROUP2[data_id] = [8,8,8,8,8,8,8]
GROUP3[data_id] = [12,12,12]
GROUP4[data_id] = [19,19]
GROUP5[data_id] = [7,7,7,7,7]
end
