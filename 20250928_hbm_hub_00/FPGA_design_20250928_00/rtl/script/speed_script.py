
clk_num_w = float(input("请输入 w_num 的值: ")) #clk
clk_num_r = float(input("请输入 r_num 的值: ")) #clk
clk = 2.5
gb = 2 #b为x gb

wtime = clk_num_w * clk
wtim_s = wtime/1000/1000/1000
wtim_s_1=1/wtim_s

rtime = clk_num_r * clk
rtim_s = rtime/1000/1000/1000
rtim_s_1=1/rtim_s

wspeed = wtim_s_1*gb
rspeed = rtim_s_1*gb
print(f"写带宽的结果是: {wspeed}" )
print(f"读带宽的结果是: {rspeed}" )

