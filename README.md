# Dual-Notch IIR Audio Filter

A fixed-point Verilog cascade of two second-order IIR notch filters at 498.4 Hz and 501.7 Hz. The design uses an 8 kHz sample rate and a pole radius of 0.90. Each section uses signed 18-bit coefficients scaled by 2^16, 24-bit signed samples, a 45-bit accumulator, and an arithmetic right shift by 16 bits. The testbench pipelines both sections and drains the final sample before closing the output file.

## Run the simulation

1. From the repository root in MATLAB, place a WAV file you have permission to use at noisy.wav and run the contents of export_input_samples.m with the repository root as the current folder. The script selects the first channel, resamples to 8 kHz, and exports signed 16-bit PCM values as decimal text.
2. From the repository root in a shell with Icarus Verilog on PATH, run:

       iverilog -g2012 -s tb_notch -o sim notch.v tb_notch.v
       vvp sim

   On Windows PowerShell, use the full executable paths if Icarus Verilog is outside PATH.
3. Run the contents of play_output.m from the repository root to listen to output_samples.txt at 8 kHz. Open notch.vcd in GTKWave to inspect sample timing.

## MATLAB source files

| File | Purpose |
| --- | --- |
| design_iir_notches.m | Design both biquads, plot their combined response, and display the fixed-point coefficients. |
| design_fir_comparison.m | Explore the constrained least-squares Type I FIR design. This comparison uses full convolution and includes its startup and tail. |
| export_input_samples.m | Convert WAV input to decimal PCM sample text. |
| play_output.m | Convert the simulator's decimal output back to audio amplitude and play it. |

The design and resampling scripts use Signal Processing Toolbox functions. The FIR comparison also uses Optimization Toolbox. Use an 8 kHz WAV when regenerating the published IIR coefficient values. Local audio and simulation outputs are generated separately.

