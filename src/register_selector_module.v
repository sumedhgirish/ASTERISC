module register_selector(
    input  wire clk,
    input  wire rst,

    input  wire [3:0] read_addr,     // select which register to read
    input  wire [3:0] write_addr,    // select which register to write
    input  wire [15:0] data_in,      // input data (from ALU)
    input  wire write_en,            // global write enable
    output wire [15:0] data_out,     // output data (to ALU)

    // Flattened register file interface
    input  wire [255:0] reg_data_in_flat,   // all 16 registers × 16 bits
    output reg  [255:0] reg_data_out_flat,  // all 16 registers × 16 bits
    output reg  [15:0] in_en,               // write enable
    output reg  [15:0] out_en               // read enable
);

    // Internal temporary storage
    reg [15:0] read_buffer;
    reg [15:0] write_buffer;

    reg [15:0] reg_data_in [0:15];
    reg [15:0] reg_data_out [0:15];

    integer i;

    always @(*) begin
        for (i = 0; i < 16; i = i + 1)
            reg_data_in[i] = reg_data_in_flat[i*16 +: 16];
    end

    always @(*) begin
        for (i = 0; i < 16; i = i + 1)
            out_en[i] = (i == read_addr);
    end

    always @(*) begin
        for (i = 0; i < 16; i = i + 1)
            in_en[i] = (write_en && (i == write_addr));
    end

    always @(*) begin
        read_buffer = reg_data_in[read_addr];
    end

    always @(posedge clk or posedge rst) begin
        if (rst)
            write_buffer <= 16'b0;
        else if (write_en)
            write_buffer <= data_in;
    end

    always @(*) begin
        for (i = 0; i < 16; i = i + 1)
            reg_data_out[i] = (in_en[i]) ? write_buffer : 16'b0;
    end

    always @(*) begin
        for (i = 0; i < 16; i = i + 1)
            reg_data_out_flat[i*16 +: 16] = reg_data_out[i];
    end

    assign data_out = read_buffer;

endmodule
