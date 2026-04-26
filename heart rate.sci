clc;
clear;
close;

// Sampling parameters
fs = 500;
t = 0:1/fs:10;
n = length(t);

// ECG generation
ecg_signal = zeros(1,n);

for i = 1:n
    ecg_signal(i) = 0.2*sin(2*%pi*1*t(i)) + ...
                    1.5*exp(-120*(modulo(t(i),1)-0.25)^2) + ...
                    0.3*sin(2*%pi*2*t(i));
end

// Add noise
noise = 0.05*rand(1,n,"normal");
signal = ecg_signal + noise;

// Peak detection
threshold = 1.0;
peaks = [];
peak_time = [];

for i = 2:n-1
    if signal(i)>signal(i-1) & signal(i)>signal(i+1) & signal(i)>threshold then
        peaks($+1)=signal(i);
        peak_time($+1)=t(i);
    end
end

// Heart rate
num_beats = length(peak_time);
duration_min = (t($)-t(1))/60;
heart_rate = num_beats / duration_min;

disp("Heart Rate = " + string(round(heart_rate)) + " BPM")

// Plot
plot(t, signal)
plot(peak_time, peaks, 'r*')
xlabel("Time (seconds)")
ylabel("Amplitude")
title("Heart Monitoring System")
xgrid()
