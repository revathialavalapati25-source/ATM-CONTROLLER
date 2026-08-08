# ATM Controller using Verilog

## Overview
This project implements a simple ATM Controller using Verilog HDL. The controller verifies a user's PIN, allows balance inquiry, cash withdrawal, and cash deposit operations, and updates the account balance accordingly. The design is verified using a testbench and simulation.

## Features
- PIN verification
- Balance inquiry
- Cash withdrawal
- Cash deposit
- Reset functionality
- Account balance update
- Simulation and waveform verification

## Inputs

| Signal | Description |
|---------|-------------|
| clk | System Clock |
| reset | Resets the ATM controller |
| pin_entered | User-entered PIN |
| operation | ATM operation selection |
| amount | Deposit/Withdrawal amount |

## Outputs

| Signal | Description |
|---------|-------------|
| balance | Current account balance |
| authenticated | PIN verification status |
| transaction_success | Transaction status |

## Operation Encoding

00 → Balance Inquiry

01 → Cash Withdrawal

10 → Cash Deposit

11 → Reserved

## Initial Balance

1000 Units

## Tools Used

- Verilog HDL
- ModelSim
- Vivado
- GTKWave

## Simulation

The testbench verifies:
- Correct PIN authentication
- Balance inquiry
- Successful withdrawal
- Deposit transaction
- Invalid PIN handling
- Reset functionality