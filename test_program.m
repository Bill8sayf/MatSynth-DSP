clc; clear all; close all;
%% Файл для проверки работоспособности функций
Fs = 44100; % стандартная частота сэмплирования аудио

%% 1. Задание всех тонов
% общий контекст генерации, общая частота, общее окно adsr
ctx = core.make_ctx();
env = envelope.adsr(0.1, 0.1, 0.3, 0.8, ctx); % окно adsr
freq = 440;

% Первый тон
tone_sine = generators.sine_tone(1, freq, ctx);
wave_sine = tone_sine .* env;

% Второй тон
tone_saw = generators.saw_tone(1, freq, ctx);
wave_saw = tone_saw .* env;

% Третий тон
noise = generators.noise(1, ctx);
wave_noise = noise .* env;

% Четвёртый тон
tone_mean = generators.mean_tone(1, freq, ctx);
wave_mean = tone_mean .* env;


%% 2. Склейка в дорожку
Track = [wave_sine; wave_saw; wave_noise; wave_mean];
Track = Track * 0.3; % немного убавить звук

%% 3. Визуализация и сохранение в WAV
utils.wave_visual(env, ctx.Fs);
utils.wave_visual(tone_sine, ctx.Fs);
utils.wave_visual(wave_sine, ctx.Fs);
utils.wave_visual(Track, ctx.Fs);

utils.wave_save(Track, ctx.Fs, "first_track.wav");
sound(Track, ctx.Fs);                 % сразу прослушать

%% 4. то же самое, но с фильтром
imp = filters.low_pass(ctx.Fs/4 , ctx, length(Track));
Track_filtred = conv(imp, Track);

utils.wave_visual(Track_filtred, ctx.Fs);
utils.wave_save(Track_filtred, ctx.Fs, "filtred_track.wav");