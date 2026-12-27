clear; clc; close all;

[x, Fs] = audioread('noisy.wav');
x = x(:,1);
M = 400;

f0 = [498.4, 501.7];
fpass = [0:484, 516:Fs/2];      
f = [fpass, f0];

w = 2*pi*f/Fs;
C = [ones(1, numel(f)); 2*cos((1:M).' * w)];
D = [ones(1, numel(fpass)), 0, 0];

Cpass  = C(:, 1:end-2);    
Dpass  = D(1:end-2);        
Cnotch = C(:, end-1:end);   

a = lsqlin(Cpass.', Dpass.', [], [], Cnotch.', [0; 0]).';

H_at_notches = a*Cnotch   ;
h = [fliplr(a(2:end)), a];        
                              
y=conv(x,h);

disp(h);

sound(y, Fs);