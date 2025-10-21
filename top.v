module top(
    input [15:0]sw,
    input btnL, btnU, btnD, btnR, btnC,
    output [15:0]led
    );
    
    wire [3:0] internet_line;
    wire [1:0] mux_sel = {btnU,btnL};
    wire [1:0] demux_sel = {btnR, btnD};
    wire enable = btnC;
    
    mux_4_to_1 mux_internetVal (
        .A(sw[3:0]),
        .B(sw[7:4]),
        .C(sw[11:8]),
        .D(sw[15:12]),
        .sel(mux_sel),
        .Enable(enable),
        .Y(internet_line)
     );
     
     demux_1_to_4 demux_busVal (
        .In(internet_line),
        .sel(demux_sel),
        .Enable(enable),
        .local_lib(led[3:0]),
        .fire_dept(led[7:4]),
        .school(led[11:8]),
        .rib(led[15:12])
      );
    
endmodule
