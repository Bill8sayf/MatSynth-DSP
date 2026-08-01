function [wave] = noise_generator(A, duration, Fs)
% Генерирует шум по входным параметрам A - амплитуда,
% duration - продолжительность в с, Fs - частота сэмплировния.

if duration <= 0
    error("duration =< 0 не подходит для noise_generator");
end
if Fs <= 0
    error("Fs =< 0 не подходит для noise_generator");
end

Nsamps = round(duration * Fs); % количество отсчётов

wave = A * (2 * rand(Nsamps, 1) - 1);

fprintf('истинная длительность сгененерированная noise_generator = %g \n', length(wave) / Fs);
end % конец основной функции