// SPDX-License-Identifier: GPL-3.0-or-later
// Measures the raster of analogizer_timing for one game refresh: line period,
// frame period, ticks per field and vertical position of the active area.
`timescale 1ns/1ps
module tb;
    reg clk = 0;
    always #1 clk = ~clk;                   // time unit = 1 clk cycle per 2 ns

    integer flen, il_i, hl_i, div_i, v0, v1, vn, f_hz;
    real fps;
    reg frame_start = 0;
    integer fc = 0;
    always @(posedge clk) begin
        frame_start <= fc == 0;
        fc <= fc == flen - 1 ? 0 : fc + 1;
    end

    wire field, line_start, v_active, v_pre, de, px_end, hs, vs, cs;
    wire [10:0] al;
    wire [11:0] px;
    analogizer_timing dut (
        .clk(clk), .frame_start(frame_start), .il(il_i[0]), .vesa(1'b0), .ticks(11'd525), .hl(13'(hl_i)),
        .div(4'(div_i)), .hs_w(13'd100), .eq_w(13'd50), .broad_w(13'd600), .vs_first(11'd0), .vs_n(11'd6),
        .hs_pos(1'b0), .vs_pos(1'b0), .de_x(12'd50), .de_w(12'd100), .v_first0(11'(v0)), .v_first1(11'(v1)),
        .v_n(11'(vn)), .field(field), .line_start(line_start), .al(al), .v_active(v_active),
        .v_pre(v_pre), .de(de), .px(px), .px_end(px_end), .hs(hs), .vs(vs), .cs(cs)
    );

    integer t = 0, last = -1, lmin = 1000000, lmax = 0, frames = 0, active = 0, lines = 0, first = -1;
    integer bad = 0;
    always @(posedge clk) begin
        t <= t + 1;
        if (frame_start) frames <= frames + 1;
        if (frames >= 4 && line_start) begin
            // interlace: the line that contains the field change is the same length
            if (last >= 0) begin
                if (t - last < lmin) lmin = t - last;
                if (t - last > lmax) lmax = t - last;
            end
            last <= t;
        end
    end
    integer a0 = 0, a1 = 0;
    always @(posedge clk) if (frames >= 4 && frames < 8 && line_start) begin
        repeat (1) @(posedge clk);
        if (v_active) begin if (field) a1++; else a0++; end
    end

    real line_hz, want_hz;
    initial begin
        if (!$value$plusargs("flen=%d", flen) || !$value$plusargs("il=%d", il_i) ||
            !$value$plusargs("hl=%d", hl_i) || !$value$plusargs("f=%d", f_hz)) $fatal(1, "args");
        div_i = 4; v0 = il_i ? 21 : 35; v1 = il_i ? 284 : 35; vn = il_i ? 240 : 480;
        wait (frames == 12);
        line_hz = real'(f_hz) / ((lmin + lmax) / 2.0);
        want_hz = il_i ? 15734.264 : 31468.53;
        if (line_hz < want_hz * 0.99 || line_hz > want_hz * 1.01) bad++;
        if (lmax - lmin > 4) bad++;
        if (a0 != (il_i ? 2 : 4) * vn || (il_i && a1 != 2 * vn)) bad++;
        $display("  il=%0d  %6.2f Hz: line %0d..%0d clk = %7.3f kHz, active lines %0d/%0d %s", il_i,
                 real'(f_hz) / flen, lmin, lmax, line_hz / 1000.0, a0, a1, bad ? "FAIL" : "ok");
        if (bad) $fatal(1);
        $finish;
    end
endmodule
