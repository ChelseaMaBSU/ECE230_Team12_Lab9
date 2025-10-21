module mux_4_to_1(
    input [3:0] A, B, C, D,
    input [1:0] sel,
    input Enable,
    output [3:0] Y
    );
    
    wire [3:0] sel_data;
    
    assign sel_data = (sel == 2'b00) ? A : (sel == 2'b01) ? B :
                      (sel == 2'b10) ? C : D;
    
    assign Y = Enable ? sel_data : 4'b0000;
    
endmodule