`timescale 1ns / 1ps



module andgate_tb;

    reg [3:0] a,b;
    wire [3:0] y;
    
    andgate uut(.a(a) , .b(b), .c(y));
    
    initial begin
        a=4'b0001;
        b=4'b1000;
        #10;
        
        a=4'b1001;
        b=4'b1101;
        #10;
        
        $finish;
     end;

endmodule
