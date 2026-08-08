`timescale 1ns/1ps

module atm_controller_tb;

reg clk;
reg reset;
reg [3:0] pin_entered;
reg [1:0] operation;
reg [15:0] amount;

wire authenticated;
wire transaction_success;
wire [15:0] balance;

atm_controller DUT(
    .clk(clk),
    .reset(reset),
    .pin_entered(pin_entered),
    .operation(operation),
    .amount(amount),
    .authenticated(authenticated),
    .transaction_success(transaction_success),
    .balance(balance)
);

always #5 clk = ~clk;

initial
begin

    clk = 0;
    reset = 1;
    pin_entered = 0;
    operation = 0;
    amount = 0;

    #10 reset = 0;

    // Balance Inquiry
    pin_entered = 4'b1010;
    operation = 2'b00;
    #10;

    // Withdraw 300
    operation = 2'b01;
    amount = 300;
    #10;

    // Deposit 500
    operation = 2'b10;
    amount = 500;
    #10;

    // Wrong PIN
    pin_entered = 4'b1111;
    operation = 2'b00;
    #10;

    $display("------------------------------");
    $display("Authenticated = %b",authenticated);
    $display("Transaction Success = %b",transaction_success);
    $display("Final Balance = %d",balance);
    $display("------------------------------");

    $finish;

end

endmodule