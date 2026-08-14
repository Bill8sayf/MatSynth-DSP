function audio = render_notes(notes, ctx, oscillator_fn, amp)
% Превращает массив структур нот в аудиосигнал
%   notes        - массив структур {note1, note2, ...}
%   ctx          - контекст (используется Fs)
%   oscillator_fn - указатель на функцию генератора @sine_tone, @saw_tone и т.д.
%   amp          - амплитуда (по умолчанию 0.3)

if nargin < 4
    amp = 0.3;
end

audio = [];
for i = 1:length(notes)
    note = notes{i};

    if note.freq == 0
        % Пауза
        sample = zeros(note.N, 1);
    else
        % Контекст для текущей ноты
        note_ctx = ctx;
        note_ctx.duration = note.duration;
        note_ctx.N        = note.N;
        note_ctx.s        = (0:note.N-1).';

        % Генерация
        sample = oscillator_fn(amp, note.freq, note_ctx);

        % ADSR (длительности подгоняются под ноту)
        env = envelope.adsr(...
            min(0.01, note.duration * 0.1), ...
            min(0.05, note.duration * 0.2), ...
            0.7, ...
            min(0.1, note.duration * 0.3), ...
            note_ctx);
        sample = sample .* env;
    end

    audio = [audio; sample];
end
end