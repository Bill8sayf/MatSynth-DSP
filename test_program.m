clc; clear all; close all;

%% 1. Контекст и трек
ctx   = core.make_ctx();              % структура с Fs, N, s, duration
track = core.make_track(120, [4, 4]); % структура с BPM, Fs, beat_dur

%% 2. Генерация
freq = 440;
env  = envelope.adsr(0.1, 0.1, 0.3, 0.8, ctx);

tone_sine = generators.sine_tone(1, freq, ctx) .* env;
tone_saw  = generators.saw_tone(1, freq, ctx)  .* env;
tone_noise = generators.noise(1, ctx)           .* env;
tone_mean = generators.mean_tone(1, freq, ctx)  .* env;

%% 3. Склейка в АУДИО (не в "track"!)
audio = [tone_sine; tone_saw; tone_noise; tone_mean];
audio = audio * 0.3;

%% 4. Сохранение исходного
utils.wave_save(audio, ctx.Fs, "raw_track.wav");

%% 5. Фильтрация — передаём ctx (структуру с полем Fs)
fc = 1500;

audio_lpf1  = filters.low_pass(audio, ctx, fc);
audio_lpf1m = filters.low_pass_mzt(audio, ctx, fc);
audio_lpf2  = filters.biquad_lpf(audio, ctx, fc, 3.0);
audio_hpf2  = filters.biquad_hpf(audio, ctx, 200, 0.707);
audio_bpf   = filters.biquad_bpf(audio, ctx, 1500, 5.0);

%% 6. Сохранение отфильтрованных
variants = {audio_lpf1, audio_lpf1m, audio_lpf2, audio_hpf2, audio_bpf};
names    = {"lpf1_blt", "lpf1_mzt", "lpf2_q3", "hpf2_200", "bpf_1500"};

for i = 1:length(variants)
    y = variants{i};
    y = y / max(abs(y)) * 0.5;
    utils.wave_visual(y, ctx.Fs);
    utils.wave_save(y, ctx.Fs, names{i} + ".wav");
end

%% 7. Прослушивание
sound(audio, ctx.Fs);
pause(length(audio) / ctx.Fs + 0.5);
sound(audio_lpf2, ctx.Fs);