function ctx = make_ctx(duration, Fs)
% создаёт контекст для рендера ноты по входным Fs - частота сэмплирования,
% duration - длительность тона, если функция вызвана без без аргуметов, то
% создастся контекс с Fs = 44100 Гц и duration = 1 с

if nargin < 1
    duration = 1.0;
end
if nargin < 2
    Fs = 44100;
end

if duration <= 0
    error("duration =< 0");
end
if Fs <= 0
    error("Fs =< 0");
end

if mod(Fs,1) ~= 0
    warning('Fs не является целым числом!')
end

ctx.duration = duration;
ctx.Fs = Fs;
ctx.N = round(duration * Fs);

if ctx.N < 1
    error('выбранная длительность сигнала слишком мала для текущего Fs')
end

ctx.s = (0 : ctx.N - 1).';

end % конец основной функции