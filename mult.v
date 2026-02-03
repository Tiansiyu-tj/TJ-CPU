module MULT( 
input clk,  
input reset,      
input [31:0] a,  //杈撳叆鏁癮(琚箻鏁 ) 
input [31:0] b,  //杈撳叆鏁癰锛堜箻鏁帮級 
output [63:0] z //涔樼Н杈撳嚭z 
);
reg [63:0] temp; 
reg [63:0] stored[0:31];
reg [63:0] addert[0:15];
reg [63:0] addert_t[0:7];
reg [63:0] addert_t_t[0:3];
reg [63:0] addert_t_t_t[0:1];
wire [31:0] fu_a;

assign fu_a=~a+1'b1;

always @(posedge clk or posedge reset) begin
    if(reset)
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
    else begin
    if(a==0) begin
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
    
    if(a[31]==0&&a!=0)//如果a为正，那么符号位补0，负数符号补1
        begin
            if(b[0]==1)
                begin
                stored[0]<={{32{1'b1}} ,fu_a};
                end
            else
                begin
                stored[0]<=64'b0;
                end
            if(b[1]==b[0])
                begin
                stored[1]<=0;
                end
            else begin 
                if(b[1]<b[0])
                    begin
                    stored[1]<={{31{a[31]}},a,1'b0};
                    end
                else
                    begin
                    stored[1]<={{31{1'b1}} ,fu_a,1'b0};
                    end
            end
            if(b[2]==b[1])
                begin
                stored[2]<=64'b0;
                end
            else begin 
                if(b[2]<b[1])
                    begin
                    stored[2]<={{30{a[31]}},a,2'b0};
                    end
                else
                    begin
                    stored[2]<={{30{1'b1}} ,fu_a,2'b0};
                    end
            end
            if(b[3]==b[2])
                begin
                stored[3]<=64'b0;
                end
            else begin 
                if(b[3]<b[2])
                    begin
                    stored[3]<={{29{a[31]}},a,3'b0};
                    end
                else
                    begin
                    stored[3]<={{29{1'b1}} ,fu_a,3'b0};
                    end
            end
            if(b[4]==b[3])
                begin
                stored[4]<=64'b0;
                end
            else begin 
                if(b[4]<b[3])
                    begin
                    stored[4]<={{28{a[31]}},a,4'b0};
                    end
                else
                    begin
                    stored[4]<={{28{1'b1}} ,fu_a,4'b0};
                    end
            end
            if(b[5]-b[4]==0)
                begin
                stored[5]<=64'b0;
                end
            else begin 
                if(b[5]<b[4])
                    begin
                    stored[5]<={{27{a[31]}},a,5'b0};
                    end
                else
                    begin
                    stored[5]<={{27{1'b1}} ,fu_a,5'b0};
                    end
            end
            if(b[6]-b[5]==0)
                begin
                stored[6]<=64'b0;
                end
            else begin 
                if(b[6]<b[5])
                    begin
                    stored[6]<={{26{a[31]}},a,6'b0};
                    end
                else
                    begin
                    stored[6]<={{26{1'b1}} ,fu_a,6'b0};
                    end
            end
            if(b[7]-b[6]==0)
                begin
                stored[7]<=64'b0;
                end
            else begin 
                if(b[7]<b[6])
                    begin
                    stored[7]<={{25{a[31]}},a,7'b0};
                    end
                else
                    begin
                    stored[7]<={{25{1'b1}} ,fu_a,7'b0};
                    end
            end
            if(b[8]-b[7]==0)
                begin
                stored[8]<=64'b0;
                end
            else begin 
                if(b[8]<b[7])
                    begin
                    stored[8]<={{24{a[31]}},a,8'b0};
                    end
                else
                    begin
                    stored[8]<={{24{1'b1}} ,fu_a,8'b0};
                    end
            end
            if(b[9]-b[8]==0)
                begin
                stored[9]<=64'b0;
                end
            else begin 
                if(b[9]<b[8])
                    begin
                    stored[9]<={{23{a[31]}},a,9'b0};
                    end
                else
                    begin
                    stored[9]<={{23{1'b1}} ,fu_a,9'b0};
                    end
            end
                        if(b[10]-b[9]==0)
                begin
                stored[10]<=64'b0;
                end
            else begin 
                if(b[10]<b[9])
                    begin
                    stored[10]<={{22{a[31]}},a,10'b0};
                    end
                else
                    begin
                    stored[10]<={{22{1'b1}} ,fu_a,10'b0};
                    end
            end
            if(b[11]-b[10]==0)
                begin
                stored[11]<=64'b0;
                end
            else begin 
                if(b[11]<b[10])
                    begin
                    stored[11]<={{21{a[31]}},a,11'b0};
                    end
                else
                    begin
                    stored[11]<={{21{1'b1}} ,fu_a,11'b0};
                    end
            end
            if(b[12]-b[11]==0)
                begin
                stored[12]<=64'b0;
                end
            else begin 
                if(b[12]<b[11])
                    begin
                    stored[12]<={{20{a[31]}},a,12'b0};
                    end
                else
                    begin
                    stored[12]<={{20{1'b1}} ,fu_a,12'b0};
                    end
            end
            if(b[13]-b[12]==0)
                begin
                stored[13]<=64'b0;
                end
            else begin 
                if(b[13]<b[12])
                    begin
                    stored[13]<={{19{a[31]}},a,13'b0};
                    end
                else
                    begin
                    stored[13]<={{19{1'b1}} ,fu_a,13'b0};
                    end
            end
            if(b[14]-b[13]==0)
                begin
                stored[14]<=64'b0;
                end
            else begin 
                if(b[14]<b[13])
                    begin
                    stored[14]<={{18{a[31]}},a,14'b0};
                    end
                else
                    begin
                    stored[14]<={{18{1'b1}} ,fu_a,14'b0};
                    end
            end
            if(b[15]-b[14]==0)
                begin
                stored[15]<=64'b0;
                end
            else begin 
                if(b[15]<b[14])
                    begin
                    stored[15]<={{17{a[31]}},a,15'b0};
                    end
                else
                    begin
                    stored[15]<={{17{1'b1}} ,fu_a,15'b0};
                    end
            end
            if(b[16]-b[15]==0)
                begin
                stored[16]<=64'b0;
                end
            else begin 
                if(b[16]<b[15])
                    begin
                    stored[16]<={{16{a[31]}},a,16'b0};
                    end
                else
                    begin
                    stored[16]<={{16{1'b1}} ,fu_a,16'b0};
                    end
            end
            if(b[17]-b[16]==0)
                begin
                stored[17]<=64'b0;
                end
            else begin 
                if(b[17]<b[16])
                    begin
                    stored[17]<={{15{a[31]}},a,17'b0};
                    end
                else
                    begin
                    stored[17]<={{15{1'b1}} ,fu_a,17'b0};
                    end
            end
            if(b[18]-b[17]==0)
                begin
                stored[18]<=64'b0;
                end
            else begin 
                if(b[18]<b[17])
                    begin
                    stored[18]<={{14{a[31]}},a,18'b0};
                    end
                else
                    begin
                    stored[18]<={{14{1'b1}} ,fu_a,18'b0};
                    end
            end
            if(b[19]-b[18]==0)
                begin
                stored[19]<=64'b0;
                end
            else begin 
                if(b[19]<b[18])
                    begin
                    stored[19]<={{13{a[31]}},a,19'b0};
                    end
                else
                    begin
                    stored[19]<={{13{1'b1}} ,fu_a,19'b0};
                    end
            end
            if(b[20]-b[19]==0)
                begin
                stored[20]<=64'b0;
                end
            else begin 
                if(b[20]<b[19])
                    begin
                    stored[20]<={{12{a[31]}},a,20'b0};
                    end
                else
                    begin
                    stored[20]<={{12{1'b1}} ,fu_a,20'b0};
                    end
            end
            if(b[21]-b[20]==0)
                begin
                stored[21]<=64'b0;
                end
            else begin 
                if(b[21]<b[20])
                    begin
                    stored[21]<={{11{a[31]}},a,21'b0};
                    end
                else
                    begin
                    stored[21]<={{11{1'b1}} ,fu_a,21'b0};
                    end
            end
            if(b[22]-b[21]==0)
                begin
                stored[22]<=64'b0;
                end
            else begin 
                if(b[22]<b[21])
                    begin
                    stored[22]<={{10{a[31]}},a,22'b0};
                    end
                else
                    begin
                    stored[22]<={{10{1'b1}} ,fu_a,22'b0};
                    end
            end
            if(b[23]-b[22]==0)
                begin
                stored[23]<=64'b0;
                end
            else begin 
                if(b[23]<b[22])
                    begin
                    stored[23]<={{9{a[31]}},a,23'b0};
                    end
                else
                    begin
                    stored[23]<={{9{1'b1}} ,fu_a,23'b0};
                    end
            end
            if(b[24]-b[23]==0)
                begin
                stored[24]<=64'b0;
                end
            else begin 
                if(b[24]<b[23])
                    begin
                    stored[24]<={{8{a[31]}},a,24'b0};
                    end
                else
                    begin
                    stored[24]<={{8{1'b1}} ,fu_a,24'b0};
                    end
            end
            if(b[25]-b[24]==0)
                begin
                stored[25]<=64'b0;
                end
            else begin 
                if(b[25]<b[24])
                    begin
                    stored[25]<={{7{a[31]}},a,25'b0};
                    end
                else
                    begin
                    stored[25]<={{7{1'b1}} ,fu_a,25'b0};
                    end
            end
            if(b[26]-b[25]==0)
                begin
                stored[26]<=64'b0;
                end
            else begin 
                if(b[26]<b[25])
                    begin
                    stored[26]<={{6{a[31]}},a,26'b0};
                    end
                else
                    begin
                    stored[26]<={{6{1'b1}} ,fu_a,26'b0};
                    end
            end
            if(b[27]-b[26]==0)
                begin
                stored[27]<=64'b0;
                end
            else begin 
                if(b[27]<b[26])
                    begin
                    stored[27]<={{5{a[31]}},a,27'b0};
                    end
                else
                    begin
                    stored[27]<={{5{1'b1}} ,fu_a,27'b0};
                    end
            end
            if(b[28]-b[27]==0)
                begin
                stored[28]<=64'b0;
                end
            else begin 
                if(b[28]<b[27])
                    begin
                    stored[28]<={{4{a[31]}},a,28'b0};
                    end
                else
                    begin
                    stored[28]<={{4{1'b1}} ,fu_a,28'b0};
                    end
            end
            if(b[29]-b[28]==0)
                begin
                stored[29]<=64'b0;
                end
            else begin 
                if(b[29]<b[28])
                    begin
                    stored[29]<={{3{a[31]}},a,29'b0};
                    end
                else
                    begin
                    stored[29]<={{3{1'b1}} ,fu_a,29'b0};
                    end
            end
            if(b[30]-b[29]==0)
                begin
                stored[30]<=64'b0;
                end
            else begin 
                if(b[30]<b[29])
                    begin
                    stored[30]<={{2{a[31]}},a,30'b0};
                    end
                else
                    begin
                    stored[30]<={{2{1'b1}} ,fu_a,30'b0};
                    end
            end
            if(b[31]-b[30]==0)
                begin
                stored[31]<=64'b0;
                end
            else begin 
                if(b[31]<b[30])
                    begin
                    stored[31]<={{1{a[31]}},a,31'b0};
                    end
                else
                    begin
                    stored[31]<={{1{1'b1}} ,fu_a,31'b0};
                    end
                end
              end
                
             if(a[31]==1)//如果a为负，那么符号位补1，负数符号补0
                       begin
                           if(b[0]==1)
                               begin
                               stored[0]<={{32{1'b0}} ,fu_a};
                               end
                           else
                               begin
                               stored[0]<=64'b0;
                               end
                           if(b[1]==b[0])
                               begin
                               stored[1]<=0;
                               end
                           else begin 
                               if(b[1]<b[0])
                                   begin
                                   stored[1]<={{31{a[31]}},a,1'b0};
                                   end
                               else
                                   begin
                                   stored[1]<={{31{1'b0}} ,fu_a,1'b0};
                                   end
                           end
                           if(b[2]==b[1])
                               begin
                               stored[2]<=64'b0;
                               end
                           else begin 
                               if(b[2]<b[1])
                                   begin
                                   stored[2]<={{30{a[31]}},a,2'b0};
                                   end
                               else
                                   begin
                                   stored[2]<={{30{1'b0}} ,fu_a,2'b0};
                                   end
                           end
                           if(b[3]==b[2])
                               begin
                               stored[3]<=64'b0;
                               end
                           else begin 
                               if(b[3]<b[2])
                                   begin
                                   stored[3]<={{29{a[31]}},a,3'b0};
                                   end
                               else
                                   begin
                                   stored[3]<={{29{1'b0}} ,fu_a,3'b0};
                                   end
                           end
                           if(b[4]==b[3])
                               begin
                               stored[4]<=64'b0;
                               end
                           else begin 
                               if(b[4]<b[3])
                                   begin
                                   stored[4]<={{28{a[31]}},a,4'b0};
                                   end
                               else
                                   begin
                                   stored[4]<={{28{1'b0}} ,fu_a,4'b0};
                                   end
                           end
                           if(b[5]-b[4]==0)
                               begin
                               stored[5]<=64'b0;
                               end
                           else begin 
                               if(b[5]<b[4])
                                   begin
                                   stored[5]<={{27{a[31]}},a,5'b0};
                                   end
                               else
                                   begin
                                   stored[5]<={{27{1'b0}} ,fu_a,5'b0};
                                   end
                           end
                           if(b[6]-b[5]==0)
                               begin
                               stored[6]<=64'b0;
                               end
                           else begin 
                               if(b[6]<b[5])
                                   begin
                                   stored[6]<={{26{a[31]}},a,6'b0};
                                   end
                               else
                                   begin
                                   stored[6]<={{26{1'b0}} ,fu_a,6'b0};
                                   end
                           end
                           if(b[7]-b[6]==0)
                               begin
                               stored[7]<=64'b0;
                               end
                           else begin 
                               if(b[7]<b[6])
                                   begin
                                   stored[7]<={{25{a[31]}},a,7'b0};
                                   end
                               else
                                   begin
                                   stored[7]<={{25{1'b0}} ,fu_a,7'b0};
                                   end
                           end
                           if(b[8]-b[7]==0)
                               begin
                               stored[8]<=64'b0;
                               end
                           else begin 
                               if(b[8]<b[7])
                                   begin
                                   stored[8]<={{24{a[31]}},a,8'b0};
                                   end
                               else
                                   begin
                                   stored[8]<={{24{1'b0}} ,fu_a,8'b0};
                                   end
                           end
                           if(b[9]-b[8]==0)
                               begin
                               stored[9]<=64'b0;
                               end
                           else begin 
                               if(b[9]<b[8])
                                   begin
                                   stored[9]<={{23{a[31]}},a,9'b0};
                                   end
                               else
                                   begin
                                   stored[9]<={{23{1'b0}} ,fu_a,9'b0};
                                   end
                           end
                                       if(b[10]-b[9]==0)
                               begin
                               stored[10]<=64'b0;
                               end
                           else begin 
                               if(b[10]<b[9])
                                   begin
                                   stored[10]<={{22{a[31]}},a,10'b0};
                                   end
                               else
                                   begin
                                   stored[10]<={{22{1'b0}} ,fu_a,10'b0};
                                   end
                           end
                           if(b[11]-b[10]==0)
                               begin
                               stored[11]<=64'b0;
                               end
                           else begin 
                               if(b[11]<b[10])
                                   begin
                                   stored[11]<={{21{a[31]}},a,11'b0};
                                   end
                               else
                                   begin
                                   stored[11]<={{21{1'b0}} ,fu_a,11'b0};
                                   end
                           end
                           if(b[12]-b[11]==0)
                               begin
                               stored[12]<=64'b0;
                               end
                           else begin 
                               if(b[12]<b[11])
                                   begin
                                   stored[12]<={{20{a[31]}},a,12'b0};
                                   end
                               else
                                   begin
                                   stored[12]<={{20{1'b0}} ,fu_a,12'b0};
                                   end
                           end
                           if(b[13]-b[12]==0)
                               begin
                               stored[13]<=64'b0;
                               end
                           else begin 
                               if(b[13]<b[12])
                                   begin
                                   stored[13]<={{19{a[31]}},a,13'b0};
                                   end
                               else
                                   begin
                                   stored[13]<={{19{1'b0}} ,fu_a,13'b0};
                                   end
                           end
                           if(b[14]-b[13]==0)
                               begin
                               stored[14]<=64'b0;
                               end
                           else begin 
                               if(b[14]<b[13])
                                   begin
                                   stored[14]<={{18{a[31]}},a,14'b0};
                                   end
                               else
                                   begin
                                   stored[14]<={{18{1'b0}} ,fu_a,14'b0};
                                   end
                           end
                           if(b[15]-b[14]==0)
                               begin
                               stored[15]<=64'b0;
                               end
                           else begin 
                               if(b[15]<b[14])
                                   begin
                                   stored[15]<={{17{a[31]}},a,15'b0};
                                   end
                               else
                                   begin
                                   stored[15]<={{17{1'b0}} ,fu_a,15'b0};
                                   end
                           end
                           if(b[16]-b[15]==0)
                               begin
                               stored[16]<=64'b0;
                               end
                           else begin 
                               if(b[16]<b[15])
                                   begin
                                   stored[16]<={{16{a[31]}},a,16'b0};
                                   end
                               else
                                   begin
                                   stored[16]<={{16{1'b0}} ,fu_a,16'b0};
                                   end
                           end
                           if(b[17]-b[16]==0)
                               begin
                               stored[17]<=64'b0;
                               end
                           else begin 
                               if(b[17]<b[16])
                                   begin
                                   stored[17]<={{15{a[31]}},a,17'b0};
                                   end
                               else
                                   begin
                                   stored[17]<={{15{1'b0}} ,fu_a,17'b0};
                                   end
                           end
                           if(b[18]-b[17]==0)
                               begin
                               stored[18]<=64'b0;
                               end
                           else begin 
                               if(b[18]<b[17])
                                   begin
                                   stored[18]<={{14{a[31]}},a,18'b0};
                                   end
                               else
                                   begin
                                   stored[18]<={{14{1'b0}} ,fu_a,18'b0};
                                   end
                           end
                           if(b[19]-b[18]==0)
                               begin
                               stored[19]<=64'b0;
                               end
                           else begin 
                               if(b[19]<b[18])
                                   begin
                                   stored[19]<={{13{a[31]}},a,19'b0};
                                   end
                               else
                                   begin
                                   stored[19]<={{13{1'b0}} ,fu_a,19'b0};
                                   end
                           end
                           if(b[20]-b[19]==0)
                               begin
                               stored[20]<=64'b0;
                               end
                           else begin 
                               if(b[20]<b[19])
                                   begin
                                   stored[20]<={{12{a[31]}},a,20'b0};
                                   end
                               else
                                   begin
                                   stored[20]<={{12{1'b0}} ,fu_a,20'b0};
                                   end
                           end
                           if(b[21]-b[20]==0)
                               begin
                               stored[21]<=64'b0;
                               end
                           else begin 
                               if(b[21]<b[20])
                                   begin
                                   stored[21]<={{11{a[31]}},a,21'b0};
                                   end
                               else
                                   begin
                                   stored[21]<={{11{1'b0}} ,fu_a,21'b0};
                                   end
                           end
                           if(b[22]-b[21]==0)
                               begin
                               stored[22]<=64'b0;
                               end
                           else begin 
                               if(b[22]<b[21])
                                   begin
                                   stored[22]<={{10{a[31]}},a,22'b0};
                                   end
                               else
                                   begin
                                   stored[22]<={{10{1'b0}} ,fu_a,22'b0};
                                   end
                           end
                           if(b[23]-b[22]==0)
                               begin
                               stored[23]<=64'b0;
                               end
                           else begin 
                               if(b[23]<b[22])
                                   begin
                                   stored[23]<={{9{a[31]}},a,23'b0};
                                   end
                               else
                                   begin
                                   stored[23]<={{9{1'b0}} ,fu_a,23'b0};
                                   end
                           end
                           if(b[24]-b[23]==0)
                               begin
                               stored[24]<=64'b0;
                               end
                           else begin 
                               if(b[24]<b[23])
                                   begin
                                   stored[24]<={{8{a[31]}},a,24'b0};
                                   end
                               else
                                   begin
                                   stored[24]<={{8{1'b0}} ,fu_a,24'b0};
                                   end
                           end
                           if(b[25]-b[24]==0)
                               begin
                               stored[25]<=64'b0;
                               end
                           else begin 
                               if(b[25]<b[24])
                                   begin
                                   stored[25]<={{7{a[31]}},a,25'b0};
                                   end
                               else
                                   begin
                                   stored[25]<={{7{1'b0}} ,fu_a,25'b0};
                                   end
                           end
                           if(b[26]-b[25]==0)
                               begin
                               stored[26]<=64'b0;
                               end
                           else begin 
                               if(b[26]<b[25])
                                   begin
                                   stored[26]<={{6{a[31]}},a,26'b0};
                                   end
                               else
                                   begin
                                   stored[26]<={{6{1'b0}} ,fu_a,26'b0};
                                   end
                           end
                           if(b[27]-b[26]==0)
                               begin
                               stored[27]<=64'b0;
                               end
                           else begin 
                               if(b[27]<b[26])
                                   begin
                                   stored[27]<={{5{a[31]}},a,27'b0};
                                   end
                               else
                                   begin
                                   stored[27]<={{5{1'b0}} ,fu_a,27'b0};
                                   end
                           end
                           if(b[28]-b[27]==0)
                               begin
                               stored[28]<=64'b0;
                               end
                           else begin 
                               if(b[28]<b[27])
                                   begin
                                   stored[28]<={{4{a[31]}},a,28'b0};
                                   end
                               else
                                   begin
                                   stored[28]<={{4{1'b0}} ,fu_a,28'b0};
                                   end
                           end
                           if(b[29]-b[28]==0)
                               begin
                               stored[29]<=64'b0;
                               end
                           else begin 
                               if(b[29]<b[28])
                                   begin
                                   stored[29]<={{3{a[31]}},a,29'b0};
                                   end
                               else
                                   begin
                                   stored[29]<={{3{1'b0}} ,fu_a,29'b0};
                                   end
                           end
                           if(b[30]-b[29]==0)
                               begin
                               stored[30]<=64'b0;
                               end
                           else begin 
                               if(b[30]<b[29])
                                   begin
                                   stored[30]<={{2{a[31]}},a,30'b0};
                                   end
                               else
                                   begin
                                   stored[30]<={{2{1'b0}} ,fu_a,30'b0};
                                   end
                           end
                           if(b[31]-b[30]==0)
                               begin
                               stored[31]<=64'b0;
                               end
                           else begin 
                               if(b[31]<b[30])
                                   begin
                                   stored[31]<={{1{a[31]}},a,31'b0};
                                   end
                               else
                                   begin
                                   stored[31]<={{1{1'b0}} ,fu_a,31'b0};
                                   end
                               end
                               end
            addert[0] <= stored[0]+stored[1];
            addert[1] <= stored[2]+stored[3];
            addert[2] <= stored[4]+stored[5];
            addert[3] <= stored[6]+stored[7];
            addert[4] <= stored[8]+stored[9];
            addert[5] <= stored[10]+stored[11];
            addert[6] <= stored[12]+stored[13];
            addert[7] <= stored[14]+stored[15];
            addert[8] <= stored[16]+stored[17];
            addert[9] <= stored[18]+stored[19];
            addert[10] <= stored[20]+stored[21];
            addert[11] <= stored[22]+stored[23];
            addert[12] <= stored[24]+stored[25];
            addert[13] <= stored[26]+stored[27];
            addert[14] <= stored[28]+stored[29];
            addert[15] <= stored[30]+stored[31];
            addert_t[0] <= addert[0]+addert[1];
            addert_t[1] <= addert[2]+addert[3];
            addert_t[2] <= addert[4]+addert[5];
            addert_t[3] <= addert[6]+addert[7];
            addert_t[4] <= addert[8]+addert[9];
            addert_t[5] <= addert[10]+addert[11];
            addert_t[6] <= addert[12]+addert[13];
            addert_t[7] <= addert[14]+addert[15];
            addert_t_t[0] <= addert_t[0]+addert_t[1];
            addert_t_t[1] <= addert_t[2]+addert_t[3];
            addert_t_t[2] <= addert_t[4]+addert_t[5];
            addert_t_t[3] <= addert_t[6]+addert_t[7];
            addert_t_t_t[0] <= addert_t_t[0]+addert_t_t[1];
            addert_t_t_t[1] <= addert_t_t[2]+addert_t_t[3];
            temp <= addert_t_t_t[0]+addert_t_t_t[1];
        end
       
end
 assign z = temp;


endmodule