Fs = 8000;
y = readmatrix('output_samples.txt');
y = y / 32768;

sound(y, Fs);