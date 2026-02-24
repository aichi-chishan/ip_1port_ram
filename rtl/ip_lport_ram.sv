module ip_lport_ram(
    input sys_clk,
    input sys_rst_n
);
    wire ram_en;
    wire ram_we;
    wire [4:0] ram_addr;
    wire [7:0] ram_wr_data;
    wire [7:0] ram_rd_data;

    raw_rw u_raw_rw(
        .clk(sys_clk),
        .rst_n(sys_rst),
        .ram_en(ram_en),
        .ram_we(ram_we),
        .ram_addr(ram_addr),
        .ram_wr_data(ram_wr_data),
        .ram_rd_data(ram_rd_data)
    );

    blk_mem_gen_0 blk_mem_gen_0(
        .clk(sys_clk),
        .ena(ram_en),
        .wea(ram_we),
        .addra(ram_addr),
        .dina(ram_wr_data),
        .douta(ram_rd_data)
    );

endmodule