module atm_controller(
    input clk,
    input reset,
    input [3:0] pin_entered,
    input [1:0] operation,
    input [15:0] amount,

    output reg authenticated,
    output reg transaction_success,
    output reg [15:0] balance
);

parameter PIN = 4'b1010;

always @(posedge clk or posedge reset)
begin
    if(reset)
    begin
        balance <= 16'd1000;
        authenticated <= 0;
        transaction_success <= 0;
    end
    else
    begin
        if(pin_entered == PIN)
        begin
            authenticated <= 1;
            transaction_success <= 0;

            case(operation)

                2'b00:
                begin
                    transaction_success <= 1;
                end

                2'b01:
                begin
                    if(balance >= amount)
                    begin
                        balance <= balance - amount;
                        transaction_success <= 1;
                    end
                    else
                        transaction_success <= 0;
                end

                2'b10:
                begin
                    balance <= balance + amount;
                    transaction_success <= 1;
                end

                default:
                    transaction_success <= 0;

            endcase
        end
        else
        begin
            authenticated <= 0;
            transaction_success <= 0;
        end
    end
end

endmodule