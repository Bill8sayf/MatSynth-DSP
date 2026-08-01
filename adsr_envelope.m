function env = adsr_envelope(attack_fraction, decay_fraction, ...
                             sustain_level, release_fraction, ...
                             duration, Fs, ...
                             attack_power, decay_power, release_power)
% Создаёт ADSR-огибающую фиксированной общей длительности.
%
% attack_fraction, decay_fraction, release_fraction —
% доли общей длительности в диапазоне [0, 1].
%
% sustain_level — уровень sustain в диапазоне [0, 1].
%
% attack_power, decay_power, release_power —
% степени кривизны участков:
% 1 — линейная характеристика;
% >1 — медленнее в начале, быстрее в конце;
% <1 — быстрее в начале, медленнее в конце.

    % Значения степеней по умолчанию: линейная ADSR
    if nargin < 7
        attack_power = 1;
    end

    if nargin < 8
        decay_power = 1;
    end

    if nargin < 9
        release_power = 1;
    end

    % Проверка параметров
    if attack_fraction < 0 || decay_fraction < 0 || release_fraction < 0
        error('Доли attack, decay и release должны быть неотрицательными.');
    end

    if attack_fraction + decay_fraction + release_fraction > 1
        error('Сумма attack, decay и release не должна превышать 1.');
    end

    if sustain_level < 0 || sustain_level > 1
        error('sustain_level должен быть в пределах [0, 1].');
    end

    if duration <= 0
        error('duration должен быть больше 0.');
    end

    if Fs <= 0
        error('Fs должен быть больше 0.');
    end

    if attack_power <= 0 || decay_power <= 0 || release_power <= 0
        error('Степени кривизны должны быть больше 0.');
    end

    % Общее число отсчётов
    Nsamples = round(duration * Fs);

    if Nsamples < 1
        error('Длительность слишком мала для выбранной Fs.');
    end

    % Длины фаз в отсчётах
    Na = round(Nsamples * attack_fraction);
    Nd = round(Nsamples * decay_fraction);
    Nr = round(Nsamples * release_fraction);

    % Sustain получает остаток, поэтому длина env будет точной
    Ns = Nsamples - Na - Nd - Nr;

    % Участки ADSR
    attack  = transition_segment(0, 1, Na, attack_power);
    decay   = transition_segment(1, sustain_level, Nd, decay_power);
    sustain = sustain_level * ones(Ns, 1);
    release = transition_segment(sustain_level, 0, Nr, release_power);

    % Склеивание в одну огибающую-столбец
    env = [attack; decay; sustain; release];

end


function segment = transition_segment(y_start, y_end, N, power)
% Строит переход от y_start до y_end из N отсчётов.

    if N == 0
        segment = zeros(0, 1);
        return;
    end

    if N == 1
        u = 1;
    else
        u = (0:N-1)' / (N-1);
    end

    % Линейный переход при power = 1.
    % Нелинейный — при другом значении power.
    segment = y_start + (y_end - y_start) * (u .^ power);

end