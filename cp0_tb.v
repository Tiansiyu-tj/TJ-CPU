`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 2025/06/13 15:22:43
// Design Name: 
// Module Name: cp0_tb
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

module CP0_tb;

    // 输入信号
    reg clk;            // 时钟信号
    reg rst;            // 复位信号
    reg mfc0;           // 从CP0读取指令
    reg mtc0;           // 向CP0写入指令
    reg [31:0] pc;      // 程序计数器
    reg [4:0] Rd;       // 寄存器地址
    reg [31:0] wdata;   // 写入数据
    reg exception;      // 异常信号
    reg eret;           // 异常返回指令
    reg [4:0] cause;    // 异常原因
    reg intr;           // 中断信号
    
    // 输出信号
    wire [31:0] rdata;   // 读取数据
    wire [31:0] status;  // 状态寄存器值
    wire timer_int;      // 定时器中断
    wire [31:0] exc_addr; // 异常地址

    // 实例化被测模块
    CP0 uut (
        .clk(clk),
        .rst(rst),
        .mfc0(mfc0),
        .mtc0(mtc0),
        .pc(pc),
        .Rd(Rd),
        .wdata(wdata),
        .exception(exception),
        .eret(eret),
        .cause(cause),
        .intr(intr),
        .rdata(rdata),
        .status(status),
        .timer_int(timer_int),
        .exc_addr(exc_addr)
    );
    
    // 时钟生成
    always begin
        #5 clk = ~clk;  // 每5ns翻转一次，产生10ns周期时钟
    end
    
    initial begin
        // 初始化输入信号
        clk = 0;
        rst = 1;        // 初始复位
        mfc0 = 0;
        mtc0 = 0;
        pc = 0;
        Rd = 0;
        wdata = 0;
        exception = 0;
        eret = 0;
        cause = 0;
        intr = 0;
        
        // 等待全局复位完成
        #10;
        rst = 0;        // 释放复位
        
        // 测试1：基本寄存器读写功能
        // 向状态寄存器(12)写入测试数据
        Rd = 5'd12;     // 状态寄存器地址
        wdata = 32'h0000_FFFF;  // 测试数据
        mtc0 = 1;       // 使能写入
        #10;
        mtc0 = 0;       // 关闭写入
        mfc0 = 1;       // 使能读取
        #10;
        mfc0 = 0;       // 关闭读取
        
        // 测试2：异常处理功能
        pc = 32'h0000_1000;  // 设置当前PC值
        cause = 5'b00101;    // 设置异常原因码
        exception = 1;        // 触发异常
        #10;
        exception = 0;        // 关闭异常信号
        
        // 检查EPC寄存器是否保存正确
        mfc0 = 1;
        Rd = 5'd14;     // EPC寄存器地址
        #10;
        mfc0 = 0;
        
        // 检查原因寄存器是否正确记录
        mfc0 = 1;
        Rd = 5'd13;      // 原因寄存器地址
        #10;
        mfc0 = 0;
        
        // 检查状态寄存器是否移位(中断被禁用)
        mfc0 = 1;
        Rd = 5'd12;      // 状态寄存器地址
        #10;
        mfc0 = 0;
        
        // 测试3：ERET指令功能
        eret = 1;       // 执行异常返回
        #10;
        eret = 0;        // 关闭ERET
        
        // 检查状态寄存器是否恢复
        mfc0 = 1;
        Rd = 5'd12;      // 状态寄存器地址
        #10;
        mfc0 = 0;
        
        // 测试4：多个连续异常处理
        pc = 32'h0000_2000;
        cause = 5'b00011;
        exception = 1;
        #10;
        exception = 0;
        
        pc = 32'h0000_3000;
        cause = 5'b00100;
        exception = 1;
        #10;
        exception = 0;
        
        // 执行两次ERET返回
        eret = 1;
        #10;
        eret = 0;
        
        eret = 1;
        #10;
        eret = 0;
        
        // 结束仿真
        #100;
        $finish;
    end
    
endmodule
