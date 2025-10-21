module demux_1_to_4(
    input [3:0] In,
    input [1:0] sel,
    input Enable,
    output [3:0] local_lib,
    output [3:0] fire_dept,
    output [3:0] school,
    output [3:0] rib
    );
    
    wire [3:0] en_data = Enable ? In : 4'b0000;
    
    assign local_lib = (sel == 2'b00) ? en_data : 4'b0000;
    assign fire_dept = (sel == 2'b01) ? en_data : 4'b0000;
    assign school = (sel == 2'b10) ? en_data : 4'b0000;
    assign rib = (sel == 2'b11) ? en_data : 4'b0000;
    
endmodule
