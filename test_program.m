clc; clear all; close all;
%% Файл для проверки работоспособности функций
Fs = 44100; % стандартная частота сэмплирования аудио

%% 1. Задание всех тонов
% общий контекст генерации, общая частота, общее окно adsr
ctx = make_ctx();
env = adsr_envelope(0.1, 0.1, 0.3, 0.8, ctx); % окно adsr
freq = 440;

% Первый тон
tone_sine = sine_tone_generator(1, freq, ctx);
wave_sine = tone_sine .* env;

% Второй тон
tone_saw = saw_tone_generator(1, freq, ctx);
wave_saw = tone_saw .* env;

% Третий тон
noise = noise_generator(1, ctx);
wave_noise = noise .* env;

% Четвёртый тон
tone_mean = mean_tone_generator(1, freq, ctx);
wave_mean = tone_mean .* env;


%% 2. Склейка в дорожку
Track = [wave_sine; wave_saw; wave_noise; wave_mean];
Track = Track * 0.3; % немного убавить звук

%% 3. Визуализация и сохранение в WAV
wave_visual(env, ctx.Fs);
wave_visual(tone_sine, ctx.Fs);
wave_visual(wave_sine, ctx.Fs);
wave_visual(Track, ctx.Fs);

wave_save(Track, ctx.Fs, "first_track.wav");
sound(Track, ctx.Fs);                 % сразу прослушать