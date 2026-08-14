function track = make_track(bpm, time_sig, Fs)
% Создаёт структуру трека
%   bpm      - темп (удары в минуту)
%   time_sig - тактовый размер [числитель, знаменатель]
%   Fs       - частота дискретизации

    if nargin < 3
        Fs = 44100;
    end
    if nargin < 2
        time_sig = [4, 4];
    end

    track.bpm               = bpm;
    track.Fs                = Fs;
    track.time_sig          = time_sig;
    track.beat_dur          = 60 / bpm;
    track.measure_dur       = track.beat_dur * time_sig(1);
    track.samples_per_beat  = round(track.beat_dur * Fs);
    track.samples_per_measure = round(track.measure_dur * Fs);
end