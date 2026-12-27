clear; clc; close all;

[x, Fs] = audioread('noisy.wav');
x = x(:,1);

f0 = [498.4, 501.7];
w0 = 2*pi*f0/Fs;
r = 0.9;           

b1 = [1, -2*cos(w0(1)), 1];
a1 = [1, -2*r*cos(w0(1)), r^2];

b2 = [1, -2*cos(w0(2)), 1];
a2 = [1, -2*r*cos(w0(2)), r^2];

b1 = b1 * (sum(a1)/sum(b1));
b2 = b2 * (sum(a2)/sum(b2));

y1 = filter(b1, a1, x);          
y  = filter(b2, a2, y1);          

fplot = sort([450:0.02:550, f0]);
H1 = freqz(b1, a1, fplot, Fs);
H2 = freqz(b2, a2, fplot, Fs);
H = H1 .* H2;

figure;
plot(fplot, 20*log10(abs(H) + eps));
xline(f0(1), '--');
xline(f0(2), '--');
grid on;
xlabel('Frequency (Hz)');
ylabel('Gain (dB)');


sound(y, Fs);

X=[b1,a1,b2,a2];

disp(X);

F = 16;

B = round(X* 2^F);   


disp(B);

