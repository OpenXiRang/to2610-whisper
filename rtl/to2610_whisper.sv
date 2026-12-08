`timescale 1ns/1ps

module to2610_whisper #(
  parameter int QUANT_BITS  = 8,
  parameter int WEIGHT_MODE = 1
)(
  input  logic        clk,
  input  logic        rst_n,
  input  logic        cfg_we,
  input  logic [3:0]  cfg_addr,
  input  logic signed [7:0] cfg_wdata,
  input  logic        pcm_we,
  input  logic [3:0]  pcm_addr,
  input  logic signed [7:0] pcm_wdata,
  input  logic        start_i,
  output logic        busy_o,
  output logic        done_o,
  output logic        out_valid_o,
  output logic [1:0]  out_tok_o,
  output logic signed [7:0] out_logit_o,
  output logic [1:0]  best_tok_o
);
  whisper_core #(
    .QUANT_BITS(QUANT_BITS),
    .WEIGHT_MODE(WEIGHT_MODE)
  ) u_whisper (.*);
endmodule
