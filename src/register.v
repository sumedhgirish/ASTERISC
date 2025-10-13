module register (
    input tri [15:0] fan_in,
    output tri [15:0] fan_out,
    input clk,
    input rst,
    input input_enable,
    input output_enable
);
  reg [15:0] data;
  bufif1 (fan_out, data, output_enable);
  always @(posedge clk) begin
    if (rst) begin
      data = 4'h0000;
    end else begin
      data = (input_enable) ? fan_in : data;
    end
  end
endmodule
