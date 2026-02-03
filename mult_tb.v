`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/06 12:11:54
// Design Name: 
// Module Name: mult_tb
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


`timescale 1ns / 1ps
module MULT_tb;
    // 输入信号
    reg clk;
    reg reset;
    reg [31:0] a;
    reg [31:0] b;
    // 输出信号
    wire [63:0] z;

    // 实例化被测试模块
    MULT uut (
        .clk(clk),
        .reset(reset),
        .a(a),
        .b(b),
        .z(z)
    );

    // 时钟信号生成
    initial begin
        clk = 0;
        forever #5 clk = ~clk;  // 生成周期为10ns的时钟信号
    end

    // 测试向量
    initial begin
        // 初始化信号
        reset = 1;
        a = 0;
        b = 0;

        // 重置模块
        #10 reset = 0;

        // 测试用例1: a = 1, b = 1
        #10 a = 32'd1;
        b = 32'd1;

        // 测试用例2: a = -3, b = 5
        #60 a = 32'b11111111111111111111111111111101;
        b = 32'd5;

        // 测试用例3: a = -15, b = 10
        #60 a = 32'b11111111111111111111111111110001;
        b = 32'd10;

        // 测试用例4: a = -150, b = 255
        #60 a = 32'b11111111111111111111111101101010;
        b = 32'd255;

        // 测试用例5: a = 0, b = 100
        #60 a = 32'd0;
        b = 32'd100;

             #60 a = 32'b10000000000000000000000000000000;
               b = 32'b10101010101010101010101010101010;



    end
endmodule

