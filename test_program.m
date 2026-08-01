clc; clear all; close all;
%% Файл для проверки работоспособности функций
Fs = 44100; % стандартная частота сэмплирования аудио

%% 1. Задание всех тонов
% Первый тон
dur_1 = 3;
freq_1 = 220;
env_1 = adsr_envelope(0.1, 0.1, 0.3, 0.8, dur_1, Fs); % окно adsr
tone_sine = sine_tone_generator(1, freq_1, dur_1, Fs);
wave_sine = tone_sine .* env_1;

% Второй тон
dur_2 = 1;
freq_2 = 10;
env_2 = adsr_envelope(0.5, 0.1, 0.3, 0.1, dur_2, Fs); % окно adsr
tone_saw = saw_tone_generator(1, freq_2, dur_2, Fs);
wave_saw = tone_saw .* env_2;

% Третий тон
dur_3 = 0.5;
freq_3 = 50;
env_3 = adsr_envelope(0.8, 0, 1, 0.2, dur_3, Fs); % окно adsr
tone_mean = mean_tone_generator(1, freq_3, dur_3, Fs);
wave_mean = tone_mean .* env_3;

%% 2. Склейка в дорожку
Track = cat(1, wave_saw, wave_mean, wave_sine);
Track = Track * 0.3; % немного убавить звук

%% 3. Визуализация и сохранение в WAV
wave_visual(env_1, Fs);
wave_visual(tone_sine, Fs);
wave_visual(wave_sine, Fs);
wave_visual(Track, Fs);

wave_save(Track,Fs,"first_track.wav");
sound(Track, Fs);                 % сразу прослушать