module DIV( 
input [31:0]dividend, 
input [31:0]divisor,    
input start,    
input clock, 
input reset, 
output reg[31:0]q,    
output reg[31:0]r,    
output reg busy   
); 
reg[31:0]dived;
reg[31:0]div;
reg [5:0] count; // 计数器，用于控制除法的位�?
reg [63:0] temp; // 临时变量，用于存储中间结�?
reg sign;   //符号标志
    always @(posedge clock or posedge reset) begin
        if (reset) 
        begin
            // 复位逻辑
            q=0;
            r=0;
            busy = 0;
            count = 0;
            temp = 0;
            sign=0;
        end 
        else if (start && !busy) 
        begin
            // 启动除法操作
            q=0;
            r=0;
            busy = 1;
            count = 0;
            if(dividend[31]==1&&divisor[31]==0) //被除数为负数，除数为正数
            begin
                sign=1; //负数
                dived=~dividend+1; //取反加一
                div=divisor;
            end
            else if(dividend[31]==0&&divisor[31]==1) //被除数为正数，除数为负数
            begin
                sign=1; //负数
                dived=dividend;
                div=~divisor+1; //取反加一
            end
            else if(dividend[31]==1&&divisor[31]==1) //被除数为负数，除数为负数
            begin
                sign=0; //正数
                dived=~dividend+1; //取反加一
                div=~divisor+1; //取反加一
            end
            else if(dividend[31]==0&&divisor[31]==0) //被除数为正数，除数为正数
            begin
                sign=0; //正数
                dived=dividend;
                div=divisor;
            end
            temp = {32'b0,dived}; //初始化临时变�?
        end 
        else if (busy) 
            begin
            if (count < 32) 
            begin
                // 逐位进行除法操作
                temp = temp << 1; // 左移�?�?
                if (temp >= {div, 32'b0}) 
                begin
                    temp = temp - {div, 32'b0} + 32'b1; // 减去除数
                end
                count = count + 1;
            end 
            else 
            begin
                // 除法完成
                busy = 0;
                if(sign==1)
                q = ~temp[31:0]+1;//商是负数 
                else
                q = temp[31:0]; // 商是正数
                if(dividend[31]==1)//被除数是负数
                r=~temp[63:32]+1; //余数是负数
                else
                r=temp[63:32]; //余数是正数
                end
            end
        end

endmodule




