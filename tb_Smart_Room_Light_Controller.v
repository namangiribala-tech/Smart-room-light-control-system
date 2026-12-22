`timescale 1ns / 1ps

module tb_Smart_Room_Light_Controller;
    reg  sw1, sw2, sw3;
    wire Led1, Led2, Led3, Led4;
    wire Led1_en, Led2_en, Led3_en, Led4_en;
    integer i;

    Smart_Room_Light_Controller dut (
        .sw1(sw1),
        .sw2(sw2),
        .sw3(sw3),
        .Led1(Led1),
        .Led2(Led2),
        .Led3(Led3),
        .Led4(Led4),
        .Led1_en(Led1_en),
        .Led2_en(Led2_en),
        .Led3_en(Led3_en),
        .Led4_en(Led4_en)
    );

    initial begin
        for (i = 0; i < 8; i = i + 1) begin
            {sw1, sw2, sw3} = i[2:0];
            #10;
        end
        $finish;
    end
endmodule
