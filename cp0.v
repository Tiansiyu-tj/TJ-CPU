`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/06/11 19:09:44
// Design Name: 
// Module Name: cp0
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module CP0( 
input clk, 
input rst, 
input mfc0,            // CPU 7Mfc0 
input mtc0,            // CPU 7Mtc0 
input [31:0]pc, 
input [4:0] Rd,          // 7Cp0 ? 
input [31:0] wdata,      //  GP ? CP0 ? 
input exception, 
input eret,             // 7ERET (Exception Return) 
input [4:0]cause, 
input intr, 
output [31:0] rdata,      // CP0 ? GP ? 
output [31:0] status, 
output reg timer_int, 
output [31:0]exc_addr    // 2C§` 
); 
//寄存器编号参数化
parameter status_reg=12;
parameter cause_reg=13;
parameter epc=14;
reg [31:0]regfile[31:0];

//status寄存器各bit位参数化
parameter STATUS_IE  = 0;    // 全局中断使能位
parameter STATUS_IM8 = 8;    // syscall 中断屏蔽位
parameter STATUS_IM9 = 9;    // break 中断屏蔽位
parameter STATUS_IM10 = 10;  // teq 中断屏蔽位
//cause寄存器只用到2-6位所以这里就不参数化了

assign exc_addr = 32'h0000_0004;//中断程序地址速出
assign status = regfile[status_reg];//状态输出

assign rdata= mfc0?regfile[Rd]:32'bz;//输出可以assign

always@(posedge clk or posedge rst)
begin
    if(rst)
    begin
       regfile[0]  <= 32'h0;
       regfile[1]  <= 32'h0;
       regfile[2]  <= 32'h0;
       regfile[3]  <= 32'h0;
       regfile[4]  <= 32'h0;
       regfile[5]  <= 32'h0;
       regfile[6]  <= 32'h0;
       regfile[7]  <= 32'h0;
       regfile[8]  <= 32'h0;
       regfile[9]  <= 32'h0;
       regfile[10] <= 32'h0;
       regfile[11] <= 32'h0;
       regfile[12] <= 32'h0;
       regfile[13] <= 32'h0;
       regfile[14] <= 32'h0;
       regfile[15] <= 32'h0;
       regfile[16] <= 32'h0;
       regfile[17] <= 32'h0;
       regfile[18] <= 32'h0;
       regfile[19] <= 32'h0;
       regfile[20] <= 32'h0;
       regfile[21] <= 32'h0;
       regfile[22] <= 32'h0;
       regfile[23] <= 32'h0;
       regfile[24] <= 32'h0;
       regfile[25] <= 32'h0;
       regfile[26] <= 32'h0;
       regfile[27] <= 32'h0;
       regfile[28] <= 32'h0;
       regfile[29] <= 32'h0;
       regfile[30] <= 32'h0;
       regfile[31] <= 32'h0;
    end else begin
        if (mtc0) begin
            regfile[Rd] <= wdata;
            end
         if (exception) begin//出现了异常，开始处理中断，首先关中断
            // 保存当前PC+4到EPC
            regfile[epc] <= pc+4;
            regfile[cause_reg][6:2] <= cause;//造成异常的原因  
            // 关中断：Status寄存器左移5位，这里因为其他位置都是0，所以左移5位可以让ie=0，im也都是0，所以起到屏蔽作用
            regfile[status_reg] <= {regfile[status_reg][26:0], 5'b0};          
           end
         if (eret) begin//恢复，开中断
            // 恢复中断状态：Status寄存器右移5位
            regfile[status_reg] <= {5'b0, regfile[status_reg][31:5]};
          end
    end
    
end
endmodule
