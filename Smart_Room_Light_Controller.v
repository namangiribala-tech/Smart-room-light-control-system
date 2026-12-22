// Top-level module for Smart Room Light Controller (Vicharak Shrike-Lite FPGA)
(* top *) module Smart_Room_Light_Controller (
    // Active-LOW push-button / sensor inputs (0 = pressed/active, 1 = released)
    (* iopad_external_pin *) input  wire sw1,      // Light sensor input (darkness detected)
    (* iopad_external_pin *) input  wire sw2,      // Motion sensor input (occupancy detected)
    (* iopad_external_pin *) input  wire sw3,      // Manual override switch

    // Active-HIGH LED outputs (1 = ON, 0 = OFF)
    (* iopad_external_pin *) output wire Led1,     // Status LED for light sensor
    (* iopad_external_pin *) output wire Led2,     // Status LED for motion sensor
    (* iopad_external_pin *) output wire Led3,     // Status LED for manual override
    (* iopad_external_pin *) output wire Led4,     // Main smart room light output

    // Output pad enable signals required by ForgeFPGA / Shrike-Lite GPIO
    (* iopad_external_pin *) output wire Led1_en,  // Enable output pad for Led1
    (* iopad_external_pin *) output wire Led2_en,  // Enable output pad for Led2
    (* iopad_external_pin *) output wire Led3_en,  // Enable output pad for Led3
    (* iopad_external_pin *) output wire Led4_en   // Enable output pad for Led4
);

    // Internal wires for active-HIGH converted signals
    wire s1, s2, s3;

    // Step 1: Invert active-LOW inputs so logic uses 1 = active
    assign s1 = ~sw1;
    assign s2 = ~sw2;
    assign s3 = ~sw3;

    // Step 2: Drive individual indicator LEDs directly from converted signals
    assign Led1 = s1;
    assign Led2 = s2;
    assign Led3 = s3;

    // Step 3: Main room light logic
    // Turns ON if manual override (s3) is active, OR if both darkness (s1) and motion (s2) are active
    assign Led4 = s3 | (s2 & s1);

    // Step 4: Permanently enable all four LED output pads
    assign Led1_en = 1'b1;
    assign Led2_en = 1'b1;
    assign Led3_en = 1'b1;
    assign Led4_en = 1'b1;

endmodule
