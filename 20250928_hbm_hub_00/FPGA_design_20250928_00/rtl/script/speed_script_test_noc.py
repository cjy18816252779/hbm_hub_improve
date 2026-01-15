# #noc0
# noc0_clk = float(input("请输入 noc0 的值: "))
# noc0_trans_burst = 10000
# noc0_trans_bit = noc0_trans_burst*8*256/1024/1024/1024
# noc0_time_cost_ns = noc0_clk*2.5
# noc0_time_cost_s = noc0_time_cost_ns/1000/1000/1000
# noc0_tran_speed = noc0_trans_bit/noc0_time_cost_s

# nocx_clk = float(input("请输入 nocx 的值: "))
input_str = input("请输入浮点数，用空格分隔: ")
nocx_clk = [float(x) for x in input_str.split()]
c = []
nocx_trans_burst = 10000
nocx_trans_bit = nocx_trans_burst*4*256/1024/1024/1024
for num in nocx_clk :
    c.append(nocx_trans_bit/(num*2.5/1000/1000/1000))

print("speed =", c)