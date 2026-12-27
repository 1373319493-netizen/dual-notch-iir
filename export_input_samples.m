[x, FsIn] = audioread('noisy.wav');
x = x(:,1);                      
Fs = 8000;                        
if FsIn ~= Fs
    x = resample(x, Fs, FsIn);
end

samples = round(x * 32768);    
samples = max(-32768, min(32767, samples));

writematrix(samples, 'input_samples.txt', 'FileType', 'text');         