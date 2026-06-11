`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 06/11/2026 10:28:19 PM
// Design Name: 
// Module Name: ALU_tb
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


`timescale 1ns/1ps

module ALU_tb;

    reg [7:0] a,b;

    reg shift_ip_sel;
    reg shift_dir_sel;
    reg [1:0] shift_amt_sel;

    reg not_sel;

    reg [2:0] arith_sel;
    reg [2:0] logic_sel;

    reg result_sel;

    wire [7:0] out;

    ALU uut(
        .a(a),
        .b(b),

        .shift_ip_sel(shift_ip_sel),
        .shift_dir_sel(shift_dir_sel),
        .shift_amt_sel(shift_amt_sel),

        .not_sel(not_sel),

        .arith_sel(arith_sel),
        .logic_sel(logic_sel),

        .result_sel(result_sel),

        .out(out)
    );

    initial begin

        a = 8'd20;
        b = 8'd10;

        shift_ip_sel = 0;
        shift_dir_sel = 0;
        shift_amt_sel = 0;

        not_sel = 0;

        arith_sel = 0;
        logic_sel = 0;

        result_sel = 0;

        #10;

        // ADD
        result_sel = 0;
        arith_sel = 3'b000;
        #10;

        // SUB
        arith_sel = 3'b001;
        #10;

        // MUL
        arith_sel = 3'b010;
        #10;

        // DIV
        arith_sel = 3'b011;
        #10;

        // MOD
        arith_sel = 3'b100;
        #10;

        // AND
        result_sel = 1;
        logic_sel = 3'b000;
        #10;

        // OR
        logic_sel = 3'b001;
        #10;

        // XOR
        logic_sel = 3'b010;
        #10;

        // Comparator
        logic_sel = 3'b011;
        #10;

        // Shift A left by 2
        logic_sel = 3'b100;
        shift_ip_sel = 0;
        shift_dir_sel = 0;
        shift_amt_sel = 2'b01;
        #10;

        // Shift B right by 3
        logic_sel = 3'b100;
        shift_ip_sel = 1;
        shift_dir_sel = 1;
        shift_amt_sel = 2'b10;
        #10;

        // NOT A
        logic_sel = 3'b101;
        not_sel = 0;
        #10;

        // NOT B
        not_sel = 1;
        #10;

        $finish;

    end
    initial begin
        $monitor(
    "t=%0t A=%d B=%d OUT=%d",
    $time,a,b,out
);
    end
endmodule
