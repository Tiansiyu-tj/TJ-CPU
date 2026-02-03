`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/04/06 10:31:07
// Design Name: 
// Module Name: multu_tb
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

module MULTU_tb;

    // 输入信号
    reg clk;
    reg reset;
    reg [31:0] a;
    reg [31:0] b;
    // 输出信号
    wire [63:0] z;

    // 实例化被测试模块
    MULTU uut (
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

        // 测试用例2: a = 3, b = 5
        #60 a = 32'd3;
        b = 32'd5;

        // 测试用例3: a = 15, b = 10
        #60 a = 32'd15;
        b = 32'd10;

        // 测试用例4: a = 255, b = 255
        #60 a = 32'd255;
        b = 32'd255;

        // 测试用例5: a = 0, b = 100
        #60 a = 32'd0;
        b = 32'd100;

        // 测试用例6: a = 100, b = 0
        #60 a = 32'd100;
        b = 32'd0;

        // 测试用例7: a = 32'hFFFFFFFF, b = 32'hFFFFFFFF
        #60 a = 32'hFFFFFFFF;
        b = 32'hFFFFFFFF;

        // 测试用例8: a = 32'h12345678, b = 32'h87654321
        #60 a = 32'h12345678;
        b = 32'h87654321;

        // 测试结束
        #10 $stop;
    end
    endmodule
