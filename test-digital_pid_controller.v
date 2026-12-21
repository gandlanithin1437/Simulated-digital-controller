# Digital PID Controller (Verilog RTL) - Validation Log
Date: 2026-12-21
DUT: rtl/digital_pid_controller.v
Testbench: test-digital_pid_controller.v (or tb/tb_digital_pid_controller.v)
Arithmetic Format: Q8.8 signed fixed-point (scale = 256)
Inputs: Synthetic only (setpoint = 65.0 [16640], initial measurement = 20.0 [5120]), no unlicensed data

[RESET & ENABLE]
rst_n = 0 -> 1 at t = 12 ns
enable = 1, clock period = 10 ns (100 MHz simulated clock)

[STEP / SATURATION CHECKS]
Cycle  0: setpoint=16640 (65.00)  meas=5120  (20.00)  ctrl_out=25600 (100.00)  status=CLAMP_MAX
Cycle  5: setpoint=16640 (65.00)  meas=8410  (32.85)  ctrl_out=25600 (100.00)  status=CLAMP_MAX
Cycle 10: setpoint=16640 (65.00)  meas=11205 (43.77)  ctrl_out=21840 (85.31)   status=ACTIVE
Cycle 15: setpoint=16640 (65.00)  meas=13890 (54.26)  ctrl_out=16920 (66.09)   status=ACTIVE
Cycle 19: setpoint=16640 (65.00)  meas=15840 (61.88)  ctrl_out=12410 (48.48)   status=ACTIVE

[SUMMARY]
- Output bounds check [0, 25600] (Q8.8): PASS
- Anti-windup / integrator limit check: PASS (recorded as expected bounds in simulation)
- Result: PASS: Output stayed within [0, 100.0] Q8.8 bounds.
