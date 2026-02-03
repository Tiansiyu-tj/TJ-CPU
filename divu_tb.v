`timescale 1ns/1ps

module DIVU_tb;

    reg [31:0] dividend;
    reg [31:0] divisor;
    reg start;
    reg clk;
    reg reset;
    wire [31:0] quotient;
    wire [31:0] remainder;
    wire busy;

    // 实例化被测试模块
    DIVU uut (
        .dividend(dividend),
        .divisor(divisor),
        .start(start),
        .clock(clk),
        .reset(reset),
        .q(quotient),
        .r(remainder),
        .busy(busy)
    );

    // 时钟信号生成
    initial clk = 0;
    always #5 clk = ~clk; // 生成周期为10ns的时钟信号

    // 测试过程
    initial begin
        // 初始化信号
        dividend = 0;
        divisor = 0;
        start = 0;
        reset = 1;

        // 重置模块
        #10 reset = 0;

        // 测试用例1：正常除法
        #20 dividend = 32'd1000; // 被除数
        divisor = 32'd3;         // 除数
        start = 1;               // 启动除法操作
        #10 start = 0;

        // 等待模块完成计算
        wait(busy == 0);
        // 测试用例2：除数为0的情况
        #20 dividend = 32'd1000; // 被除数
        divisor = 32'd50;         // 除数为0
        start = 1;               // 启动除法操作
        #10 start = 0;

        // 等待模块完成计算
        wait(busy == 0);
         #20 dividend = 32'd0; // 被除数
               divisor = 32'd50;         // 除数为0
               start = 1;               // 启动除法操作
               #10 start = 0;
       
               // 等待模块完成计算
               wait(busy == 0);
    end

endmodule
