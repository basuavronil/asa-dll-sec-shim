// Security shim (6.3, handshake only). The security engine is outside this chapter: with BYPASS=1
// every container is accepted one cycle after the request; with BYPASS=0 the request is forwarded
// to an external engine and its answer is passed back.
module dll_sec_shim #(
  parameter bit BYPASS = 1'b1
) (
  input  logic clk,
  input  logic rst_n,
  input  logic tx_req,
  output logic tx_rsp_valid,
  output logic tx_rsp_ok,
  input  logic rx_req,
  output logic rx_rsp_valid,
  output logic rx_rsp_ok,
  output logic ext_tx_req,
  input  logic ext_tx_rsp_valid,
  input  logic ext_tx_rsp_ok,
  output logic ext_rx_req,
  input  logic ext_rx_rsp_valid,
  input  logic ext_rx_rsp_ok
);
  logic txv, rxv;
  always_ff @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin txv <= 1'b0; rxv <= 1'b0; end
    else begin txv <= tx_req; rxv <= rx_req; end
  end
  assign ext_tx_req   = BYPASS ? 1'b0 : tx_req;
  assign ext_rx_req   = BYPASS ? 1'b0 : rx_req;
  assign tx_rsp_valid = BYPASS ? txv  : ext_tx_rsp_valid;
  assign tx_rsp_ok    = BYPASS ? 1'b1 : ext_tx_rsp_ok;
  assign rx_rsp_valid = BYPASS ? rxv  : ext_rx_rsp_valid;
  assign rx_rsp_ok    = BYPASS ? 1'b1 : ext_rx_rsp_ok;
endmodule
