
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/06 10:31:55
// Design Name: 
// Module Name: multu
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
module MULTU( 
input clk,//时钟信号  
input reset,//复位信号，高电平有效 
input  [31:0] a,  //输入数a(被乘�?) 
input  [31:0] b,  //输入数b(乘数) 
output [63:0] z //乘积输出z 
); 
reg [63:0] temp; 
reg [63:0] stored[0:31];
reg [63:0] addert[0:15];
reg [63:0] addert_t[0:7];
reg [63:0] addert_t_t[0:3];
reg [63:0] addert_t_t_t[0:1];
always @(posedge clk or posedge reset) 
begin
    if (reset) 
    begin 
        temp <= 0;
        stored[0] <= 0;
        stored[1] <= 0;
        stored[2] <= 0;
        stored[3] <= 0;
        stored[4] <= 0;
        stored[5] <= 0;
        stored[6] <= 0;
        stored[7] <= 0;
        stored[8] <= 0;
        stored[9] <= 0;
        stored[10] <= 0;
        stored[11] <= 0;
        stored[12] <= 0;
        stored[13] <= 0;
        stored[14] <= 0;
        stored[15] <= 0;
        stored[16] <= 0;
        stored[17] <= 0;
        stored[18] <= 0;
        stored[19] <= 0;
        stored[20] <= 0;
        stored[21] <= 0;
        stored[22] <= 0;
        stored[23] <= 0;
        stored[24] <= 0;
        stored[25] <= 0;
        stored[26] <= 0;
        stored[27] <= 0;
        stored[28] <= 0;
        stored[29] <= 0;
        stored[30] <= 0;
        stored[31] <= 0;
        addert[0] <= 0;
        addert[1] <= 0;
        addert[2] <= 0;
        addert[3] <= 0;
        addert[4] <= 0;
        addert[5] <= 0;
        addert[6] <= 0;
        addert[7] <= 0;
        addert[8] <= 0;
        addert[9] <= 0;
        addert[10] <= 0;
        addert[11] <= 0;
        addert[12] <= 0;
        addert[13] <= 0;
        addert[14] <= 0;
        addert[15] <= 0;
        addert_t[0] <= 0;
        addert_t[1] <= 0;
        addert_t[2] <= 0;
        addert_t[3] <= 0;
        addert_t[4] <= 0;
        addert_t[5] <= 0;
        addert_t[6] <= 0;
        addert_t[7] <= 0;
        addert_t_t[0] <= 0;
        addert_t_t[1] <= 0;
        addert_t_t[2] <= 0;
        addert_t_t[3] <= 0;
        addert_t_t_t[0] <= 0;
        addert_t_t_t[1] <= 0;
    end 
    else 
    begin 
        stored[0] <= b[0]?{32'b0,a}:64'b0;
        stored[1]<= b[1]?{31'b0,a,1'b0}:64'b0;
        stored[2]<=b[2]?{30'b0,a,2'b0}:64'b0;
        stored[3]<=b[3]?{29'b0,a,3'b0}:64'b0;
        stored[4]<=b[4]?{28'b0,a,4'b0}:64'b0;
        stored[5]<=b[5]?{27'b0,a,5'b0}:64'b0;
        stored[6]<=b[6]?{26'b0,a,6'b0}:64'b0;
        stored[7]<=b[7]?{25'b0,a,7'b0}:64'b0;
        stored[8]<=b[8]?{24'b0,a,8'b0}:64'b0;
        stored[9]<=b[9]?{23'b0,a,9'b0}:64'b0;
        stored[10]<=b[10]?{22'b0,a,10'b0}:64'b0;
        stored[11]<=b[11]?{21'b0,a,11'b0}:64'b0;
        stored[12]<=b[12]?{20'b0,a,12'b0}:64'b0;
        stored[13]<=b[13]?{19'b0,a,13'b0}:64'b0;
        stored[14]<=b[14]?{18'b0,a,14'b0}:64'b0;
        stored[15]<=b[15]?{17'b0,a,15'b0}:64'b0;
        stored[16]<=b[16]?{16'b0,a,16'b0}:64'b0;
        stored[17]<=b[17]?{15'b0,a,17'b0}:64'b0;
        stored[18]<=b[18]?{14'b0,a,18'b0}:64'b0;
        stored[19]<=b[19]?{13'b0,a,19'b0}:64'b0;
        stored[20]<=b[20]?{12'b0,a,20'b0}:64'b0;
        stored[21]<=b[21]?{11'b0,a,21'b0}:64'b0;
        stored[22]<=b[22]?{10'b0,a,22'b0}:64'b0;
        stored[23]<=b[23]?{9'b0,a,23'b0}:64'b0;
        stored[24]<=b[24]?{8'b0,a,24'b0}:64'b0;
        stored[25]<=b[25]?{7'b0,a,25'b0}:64'b0;
        stored[26]<=b[26]?{6'b0,a,26'b0}:64'b0;
        stored[27]<=b[27]?{5'b0,a,27'b0}:64'b0;
        stored[28]<=b[28]?{4'b0,a,28'b0}:64'b0;
        stored[29]<=b[29]?{3'b0,a,29'b0}:64'b0;
        stored[30]<=b[30]?{2'b0,a,30'b0}:64'b0;
        stored[31]<=b[31]?{1'b0,a,31'b0}:64'b0;
        addert[0] <= stored[0] + stored[1];
        addert[1] <= stored[2] + stored[3];
        addert[2] <= stored[4] + stored[5];
        addert[3] <= stored[6] + stored[7];
        addert[4] <= stored[8] + stored[9];
        addert[5] <= stored[10] + stored[11];
        addert[6] <= stored[12] + stored[13];
        addert[7] <= stored[14] + stored[15];
        addert[8] <= stored[16] + stored[17];
        addert[9] <= stored[18] + stored[19];
        addert[10] <= stored[20] + stored[21];
        addert[11] <= stored[22] + stored[23];
        addert[12] <= stored[24] + stored[25];
        addert[13] <= stored[26] + stored[27];
        addert[14] <= stored[28] + stored[29];
        addert[15] <= stored[30] + stored[31];
        addert_t[0] <= addert[0] + addert[1];
        addert_t[1] <= addert[2] + addert[3];
        addert_t[2] <= addert[4] + addert[5];
        addert_t[3] <= addert[6] + addert[7];
        addert_t[4] <= addert[8] + addert[9];
        addert_t[5] <= addert[10] + addert[11];
        addert_t[6] <= addert[12] + addert[13];
        addert_t[7] <= addert[14] + addert[15];
        addert_t_t[0] <= addert_t[0] + addert_t[1];
        addert_t_t[1] <= addert_t[2] + addert_t[3];
        addert_t_t[2] <= addert_t[4] + addert_t[5];
        addert_t_t[3] <= addert_t[6] + addert_t[7];
        addert_t_t_t[0] <= addert_t_t[0] + addert_t_t[1];
        addert_t_t_t[1] <= addert_t_t[2] + addert_t_t[3];
        temp <= addert_t_t_t[0] + addert_t_t_t[1];
    end 
end
assign z=temp;
endmodule
