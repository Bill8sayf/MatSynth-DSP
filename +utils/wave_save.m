function [] = wave_save(wave, Fs, filename)
% Сохраняет волну в WAV-файл (16-bit PCM)
% Автоматически создаёт папку /output в корне проекта, если её нет
%
%   wave     - аудио-сигнал (вектор или матрица)
%   Fs       - частота дискретизации
%   filename - имя файла (по умолчанию "output.wav")
%
% Файл будет сохранён в: <корень_проекта>/output/<filename>

if nargin < 3
    filename = "output.wav";
end

% --- 1. Определяем путь к корню проекта ---
% mfilename('fullpath') возвращает полный путь к текущему файлу.
% Поднимаемся на 2 уровня вверх: utils/wave_save.m -> корень_проекта
this_file = mfilename('fullpath');
project_root = fileparts(fileparts(this_file));

% --- 2. Создаём папку /output, если её нет ---
output_dir = fullfile(project_root, 'output');
if ~isfolder(output_dir)
    mkdir(output_dir);
    fprintf('Создана папка: %s\n', output_dir);
end

% --- 3. Собираем полный путь к файлу ---
filepath = fullfile(output_dir, filename);

% --- 4. Гарантируем, что сигнал — вектор-столбец (для audiowrite) ---
wave = wave(:);

% --- 5. Нормализация, если амплитуда превышает 1 ---
max_amp = max(abs(wave));
if isempty(max_amp) || max_amp == 0
    warning("Сигнал пуст — файл не будет содержать звука.");
elseif max_amp > 1
    wave = wave / max_amp;
    warning("Сигнал был нормализован, потому что амплитуда превышала 1.");
end

% --- 6. Запись ---
audiowrite(filepath, wave, Fs, 'BitsPerSample', 16);
fprintf('Сохранено: %s\n', filepath);

end