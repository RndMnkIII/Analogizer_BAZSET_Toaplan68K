// Stand-ins for Altera primitives and for the large core blocks, to lint core_top
// with the Analogizer hookup. Not used by Quartus.
/* verilator lint_off DECLFILENAME */
module altera_pll #(parameter fractional_vco_multiplier="", reference_clock_frequency="", operation_mode="",
    number_of_clocks=1, output_clock_frequency0="", phase_shift0="", duty_cycle0=50,
    output_clock_frequency1="", phase_shift1="", duty_cycle1=50,
    output_clock_frequency2="", phase_shift2="", duty_cycle2=50, pll_type="", pll_subtype="")
    (input rst, input refclk, output [number_of_clocks-1:0] outclk, output locked, output fboutclk, input fbclk);
endmodule
module dcfifo #(parameter lpm_width=1, lpm_numwords=2, lpm_widthu=1, lpm_showahead="", lpm_type="",
    overflow_checking="", underflow_checking="", rdsync_delaypipe=3, wrsync_delaypipe=3, use_eab="",
    intended_device_family="")
    (input wrclk, input wrreq, input [lpm_width-1:0] data, input rdclk, input rdreq,
     output [lpm_width-1:0] q, output rdempty, input aclr);
endmodule
module altddio_out #(parameter width=1, intended_device_family="")
    (input [width-1:0] datain_h, datain_l, input outclock, output [width-1:0] dataout,
     input aclr, aset, oe, outclocken, sclr, sset, output [width-1:0] oe_out);
endmodule
// ports of toaplan68k_dispatcher.sv (body left out)
module toaplan68k_dispatcher
(
    input  logic        clk,
    input  logic        reset,
    input  logic        pause,
    input  logic  [7:0] variant,
    input  logic  [7:0] core_byte,
    input  logic  [7:0] game_flags2,
    output logic        ce_pix,

    input  logic [47:0] in_ports,

    input  logic [24:0] ioctl_addr,
    input  logic  [7:0] ioctl_dout,
    input  logic        ioctl_wr0,

    // DDR3 index-0 image: row port (68000 program, graphics) and byte port (samples)
    output logic        ddr_row_req,
    output logic [24:0] ddr_row_addr,
    input  logic [63:0] ddr_row_q,
    input  logic        ddr_row_rdy,
    output logic        ddr_byte_en,
    output logic [24:0] ddr_byte_addr,
    input  logic  [7:0] ddr_byte_q,
    input  logic        ddr_byte_rdy,

    input  logic        crt_flip,
    input  logic  [3:0] h_adj,
    input  logic  [3:0] v_adj,

    output logic  [7:0] video_r,
    output logic  [7:0] video_g,
    output logic  [7:0] video_b,
    output logic        video_hs,
    output logic        video_vs,
    output logic        video_hblank,
    output logic        video_vblank,

    output logic signed [15:0] audio_l,
    output logic signed [15:0] audio_r,

    input  logic [15:0] hs_address,
    input  logic  [7:0] hs_data_in,
    output logic  [7:0] hs_data_out,
    input  logic        hs_write
);
endmodule
module mf_datatable (input [7:0] address_a, input [7:0] address_b, input clock_a, input clock_b,
    input [31:0] data_a, input [31:0] data_b, input wren_a, input wren_b, output [31:0] q_a, output [31:0] q_b);
endmodule

// Y/C encoder: Verilator does not parse the initialised wire array of the vendor file.
module yc_out_legacy (
    input clk, input [39:0] PHASE_INC, input PAL_EN, input [26:0] COLORBURST_RANGE,
    input [4:0] CHRADD, input [4:0] CHRMUL, input MULFLAG, input hsync, input vsync, input csync,
    input [23:0] din, output [23:0] dout, output hsync_o, output vsync_o, output csync_o
);
    assign dout = din; assign hsync_o = hsync; assign vsync_o = vsync; assign csync_o = csync;
endmodule
