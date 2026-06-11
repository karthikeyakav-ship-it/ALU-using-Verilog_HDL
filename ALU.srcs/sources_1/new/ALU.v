`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/11/2026 05:21:17 PM
// Design Name: 
// Module Name: ALU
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

module mux_2_1(
    input [7:0] a,
    input [7:0] b,
    input s,
    output [7:0] y
);

    assign y = (s) ? b : a;

endmodule


module mux_4_1(
    input [7:0] a0,
    input [7:0] a1,
    input [7:0] a2,
    input [7:0] a3,
    input [1:0] s,
    output reg [7:0] y
);

    always @(*) begin
        case(s)
            2'b00: y = a0;
            2'b01: y = a1;
            2'b10: y = a2;
            2'b11: y = a3;
        endcase
    end

endmodule


module mux_6_1(
    input [7:0] a0,
    input [7:0] a1,
    input [7:0] a2,
    input [7:0] a3,
    input [7:0] a4,
    input [7:0] a5,
    input [2:0] s,
    output [7:0] y
);

    wire [7:0] w1, w2, w3, w4;

    mux_2_1 m1(a0, a1, s[0], w1);
    mux_2_1 m2(a2, a3, s[0], w2);
    mux_2_1 m3(a4, a5, s[0], w3);

    mux_2_1 m4(w1, w2, s[1], w4);
    // 000 -> a0
    // 001 -> a1
    // 010 -> a2
    // 011 -> a3
    // 100 -> a4
    // 101 -> a5
    // 110 -> a4
    // 111 -> a5
    mux_2_1 m5(w4, w3, s[2], y);

endmodule

module ALU(
    input [7:0] a,b,
    
    input shift_ip_sel,
    input shift_dir_sel,
    input [1:0] shift_amt_sel,
    
    input not_sel,
    
    input [2:0] arith_sel, logic_sel,
    
    input result_sel,
    
    output [7:0] out
);

    // Arithmetic Operations
    wire [7:0] a1,b1,c1,d1,e1,f1;

    assign a1 = a + b;
    assign b1 = a - b;
    assign c1 = a * b;
    assign d1 = (b != 0) ? a / b : 0;
    assign e1 = (b != 0) ? a % b : 0;
    assign f1 = a > b? a - b : b - a ;

    // Logical Operations
    wire [7:0] a2,b2,c2,d2,e2,f2;

    assign a2 = a & b;
    assign b2 = a | b;
    assign c2 = a ^ b;

    assign d2 = (a > b) ? a :
                (b > a) ? b :
                8'd1;

    // Shift Unit

    wire [7:0] shift_ip;

    wire [7:0] shift_sel_bit_left_1;
    wire [7:0] shift_sel_bit_left_2;
    wire [7:0] shift_sel_bit_left_3;
    wire [7:0] shift_sel_bit_left_4;

    wire [7:0] shift_sel_bit_right_1;
    wire [7:0] shift_sel_bit_right_2;
    wire [7:0] shift_sel_bit_right_3;
    wire [7:0] shift_sel_bit_right_4;

    wire [7:0] wry1,wry2;

    // Select A or B

    mux_2_1 shift_input_mux(
        a,
        b,
        shift_ip_sel,
        shift_ip
    );

    // Generate shifts

    assign shift_sel_bit_left_1  = shift_ip << 1;
    assign shift_sel_bit_left_2  = shift_ip << 2;
    assign shift_sel_bit_left_3  = shift_ip << 3;
    assign shift_sel_bit_left_4  = shift_ip << 4;

    assign shift_sel_bit_right_1 = shift_ip >> 1;
    assign shift_sel_bit_right_2 = shift_ip >> 2;
    assign shift_sel_bit_right_3 = shift_ip >> 3;
    assign shift_sel_bit_right_4 = shift_ip >> 4;

    // Select shift amount

    mux_4_1 left_shift_mux(
        shift_sel_bit_left_1,
        shift_sel_bit_left_2,
        shift_sel_bit_left_3,
        shift_sel_bit_left_4,
        shift_amt_sel,
        wry1
    );

    mux_4_1 right_shift_mux(
        shift_sel_bit_right_1,
        shift_sel_bit_right_2,
        shift_sel_bit_right_3,
        shift_sel_bit_right_4,
        shift_amt_sel,
        wry2
    );

    // Select direction

    mux_2_1 shift_dir_mux(
        wry1,
        wry2,
        shift_dir_sel,
        e2
    );
    
    
    mux_2_1 not_mux(
        ~a,
        ~b,
        not_sel,
        f2
    );
    
    wire [7:0] arithmetical;
    wire [7:0] logical;
    
    mux_6_1 arithmeticmux(a1,b1,c1,d1,e1,f1,arith_sel,arithmetical);
    mux_6_1 logicalmux(a2,b2,c2,d2,e2,f2,logic_sel,logical);
    
    mux_2_1 resultmux(arithmetical,logical,result_sel,out);

endmodule
