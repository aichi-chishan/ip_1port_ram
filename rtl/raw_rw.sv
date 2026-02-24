module raw_rw(
    input clk,
    input rst_n,

    output reg ram_en,
    output reg ram_we,
    output reg [4:0] ram_addr,
    output reg [7:0] ram_wr_data,

    input  reg [7:0] ram_rd_data

);

    reg [5:0] rw_cnt;

    assign ram_we = (rw_cnt <= 6'd31 && ram_en == 1'b1) ? 1'b1 : 1'b0;

    always@(posedge clk or negedge rst_n) begin
        if(rst_n == 1'b0) begin
            ram_en <= 1'b1;
        end else begin
            ram_en <= 1'b0;
        end
    end

    always@(posedge clk or negedge rst_n) begin
        if(rst_n == 1'b0) begin
            rw_cnt <= 6'd0;
        end else if (rw_cnt == 6'd63 && ram_en == 1'b1) begin
            rw_cnt <= 6'b0;
        end else if (ram_en == 1'b1) begin
            rw_cnt <= rw_cnt + 1'b1;
        end else begin
            rw_cnt <= 6'b0;
        end
    end

    always@(posedge clk or negedge rst_n) begin
        if(rst_n == 1'b0) begin
            ram_addr <= 5'b0;
        end else if (ram_addr == 5'd31 && ram_en == 1'b1) begin
            ram_addr <= 5'b0;
        end else if (ram_en == 1'b1) begin
            ram_addr <= ram_addr + 5'd1;
        end else begin
            ram_addr <= 5'b0;
        end
    end

    always@(posedge clk or negedge rst_n) begin
        if(rst_n == 1'b0) begin
            ram_wr_data <= 8'b0;
        end else if (ram_wr_data < 8'd31 && ram_we == 1'b1) begin
            ram_wr_data <= ram_wr_data + 8'd1;
        end else begin
            ram_wr_data <= 8'b0;
        end
    end

    ila_0 u_ila_0(
        .clk(clk),
        .rst_n(rst_n),
        .probe0(ram_en),
        .probe1(ram_we),
        .probe2(ram_addr),
        .probe3(ram_wr_data),
        .probe4(ram_rd_data)
    );



endmodule