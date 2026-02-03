module DIVU( 
input [31:0]dividend, 
input [31:0]divisor,   
input start,    //启动
input clock, 
input reset, //高电平有�??
output reg[31:0]q,    
output reg[31:0]r,    
output reg busy //忙信�??
); 
    reg [5:0] count; // 计数器，用于控制除法的位�?
    reg [63:0] temp; // 临时变量，用于存储中间结�?

    always @(posedge clock or posedge reset) begin
        if (reset) 
        begin
            // 复位逻辑
            q=0;
            r=0;
            busy = 0;
            count = 0;
            temp = 0;
        end 
        else if (start && !busy) 
        begin
            // 启动除法操作
            q=0;
            r=0;
            busy = 1;
            count = 0;
            temp = {32'b0,dividend}; //初始化临时变�?
        end 
        else if (busy) 
            begin
            if (count < 32) 
            begin
                // 逐位进行除法操作
                temp = temp << 1; // 左移�?�?
                if (temp >= {divisor, 32'b0}) 
                begin
                    temp = temp - {divisor, 32'b0} + 32'b1; // 减去除数
                end
                count = count + 1;
            end 
            else 
            begin
                // 除法完成
                busy = 0;
                q = temp[31:0]; // 余数存储在高32�?
                r =temp[63:32]; // 商存储在�?32�?
            end
        end
    end

endmodule