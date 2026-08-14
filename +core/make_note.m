function note = make_note(name, beats, track)
% Создаёт структуру ноты
%   name  - имя ноты: 'C4', 'A#3', 'Db5', 'rest' (пауза)
%   beats - длительность в долях: 1 = четверть, 0.5 = восьмая, 2 = половинная
%   track - структура трека (содержит BPM и Fs)

    note.beats    = beats;
    note.duration = beats * track.beat_dur;
    note.N        = round(note.duration * track.Fs);

    if strcmpi(name, 'rest') || strcmpi(name, 'pause')
        note.freq = 0;
    else
        note.freq = note_to_freq(name);
    end
end


function freq = note_to_freq(name)
% Имя ноты → частота в Гц (стандарт A4 = 440 Гц)

    note_map = containers.Map(...
        {'C','C#','Db','D','D#','Eb','E','F','F#','Gb','G','G#','Ab','A','A#','Bb','B'}, ...
        { 0,   1,   1,  2,  3,   3,  4,  5,   6,   6,  7,   8,   8,  9,  10,  10, 11});

    if length(name) == 2
        note_name = name(1);
        octave = str2double(name(2));
    elseif length(name) == 3
        note_name = name(1:2);
        octave = str2double(name(3));
    else
        error('Неверный формат ноты: %s. Используйте "C4", "A#3"', name);
    end

    if ~isKey(note_map, note_name)
        error('Неизвестная нота: %s', note_name);
    end

    semitone = note_map(note_name);
    midi = 12 * (octave + 1) + semitone;
    freq = 440 * 2^((midi - 69) / 12);
end