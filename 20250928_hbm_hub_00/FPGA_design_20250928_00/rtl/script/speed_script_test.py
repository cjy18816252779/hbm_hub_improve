clk_num_w = float(input("请输入 num 的值: ")) #clk
trans_burst_num = 10000
trans_bit = trans_burst_num*4*1024/1024/1024/1024
time_cost_ns = clk_num_w * 2.2222222222
time_cost_s = time_cost_ns/1000/1000/1000
tran_speed =trans_bit/time_cost_s
print(f"写带宽的结果是: {tran_speed}" )