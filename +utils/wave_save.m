function [] = wave_save(wave, Fs, filename)
% Сохраняет волну в wav-файл 16-bit PCM

if nargin < 3
    filename = "output.wav";
end

wave = wave(:);

max_amp = max(abs(wave));
if max_amp > 1
    wave = wave / max_amp;
    warning("Сигнал был нормализован, потому что амплитуда превышала 1.");
end

audiowrite(filename, wave, Fs, "BitsPerSample", 16);

end