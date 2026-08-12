function [wave] = noise_generator(A, ctx)
% Генерирует шум по входным параметрам A - амплитуда,
% duration - продолжительность в с, Fs - частота сэмплировния.

wave = A * (2 * rand(ctx.N, 1) - 1);

% fprintf('истинная длительность сгененерированная noise_generator = %g \n', length(wave) / Fs);
end % конец основной функции