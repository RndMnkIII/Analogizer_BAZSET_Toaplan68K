// SPDX-License-Identifier: GPL-3.0-or-later
// The generated module of this core: analog sticks (N64, PSX analog) as d-pad.
// The controller words are forced after the SNAC readers.
`timescale 1ns/1ps
module tb;
    reg clk = 0, clk74 = 0;
    always #7 clk = ~clk;
    always #6.7 clk74 = ~clk74;

    wire [31:0] p1_key, p2_key;
    analogizer dut (.clk(clk), .clk_vo(clk), .clk_74a(clk74), .reset_n(1'b1),
                    .cont1_key(32'h0), .cont2_key(32'h0), .cont1_joy(32'h80808080), .cont2_joy(32'h80808080),
                    .p1_key(p1_key), .p2_key(p2_key));

    integer errors = 0;
    // {right, left, down, up}
    task check(input string what, input [7:0] x, input [7:0] y, input [3:0] want);
        force dut.u_top.j1 = {16'h8080, y, x};
        repeat (20) @(posedge clk74);
        if (p1_key[3:0] !== want) begin errors++; $display("  FAIL %-28s %b (want %b)", what, p1_key[3:0], want); end
        else $display("  ok   %-28s %b", what, p1_key[3:0]);
    endtask

    initial begin
        force dut.u_top.k1 = 16'h0; force dut.u_top.cfg_ena = 1'b1; force dut.u_top.assignment = 4'd0;
        force dut.u_top.has_sticks = 1'b1;

        // N64: raw travel about +-80 around 128
        force dut.u_top.is_n64 = 1'b1; force dut.u_top.snac_type = 5'h15;
        check("N64 centred", 8'd128, 8'd128, 4'b0000);
        check("N64 small drift", 8'd148, 8'd108, 4'b0000);
        check("N64 up", 8'd128, 8'd68, 4'b0001);
        check("N64 down", 8'd128, 8'd188, 4'b0010);
        check("N64 left", 8'd68, 8'd128, 4'b0100);
        check("N64 right", 8'd188, 8'd128, 4'b1000);
        check("N64 diagonal up-right", 8'd178, 8'd78, 4'b1001);

        // PSX analog: full 0..255
        force dut.u_top.is_n64 = 1'b0; force dut.u_top.snac_type = 5'h12;
        check("PSX centred", 8'd128, 8'd128, 4'b0000);
        check("PSX small drift", 8'd165, 8'd90, 4'b0000);
        check("PSX up", 8'd128, 8'd0, 4'b0001);
        check("PSX down", 8'd128, 8'd255, 4'b0010);
        check("PSX left", 8'd0, 8'd128, 4'b0100);
        check("PSX right", 8'd255, 8'd128, 4'b1000);
        check("PSX diagonal down-left", 8'd40, 8'd216, 4'b0110);

        if (errors) $fatal(1);
        $display("OK");
        $finish;
    end
endmodule
