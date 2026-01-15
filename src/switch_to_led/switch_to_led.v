/*
 * Project     : Getting Started with ZedBoard
 * File        : switch_to_led.v
 * Author      : Kishore Kumar S
 * Domain      : Electronics & Communication Engineering (ECE)
 *
 * Description :
 *   Simple FPGA bring-up design for ZedBoard.
 *   Maps each slide switch (SW0–SW7) directly to the corresponding
 *   user LED (LD0–LD7) using pure combinational logic.
 *
 * Purpose :
 *   - Validate FPGA device selection
 *   - Verify pin mapping through XDC
 *   - Confirm RTL-to-hardware flow using Vivado
 *
 * Notes :
 *   - No clock is used
 *   - No reset is required
 *   - No sequential logic or state
 *   - LED output changes immediately with switch input
 */

module switch_to_led (
    input  wire [7:0] sw,   // Slide switches SW0–SW7 (inputs from board)
    output wire [7:0] led   // User LEDs LD0–LD7 (outputs to board)
);

    /*
     * Combinational assignment:
     * Each LED reflects the state of its corresponding switch.
     *
     * sw[0] -> led[0]
     * sw[1] -> led[1]
     * ...
     * sw[7] -> led[7]
     */
    assign led = sw;

endmodule
