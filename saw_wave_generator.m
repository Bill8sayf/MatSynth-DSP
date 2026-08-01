function [SawWave] = saw_wave_generator(A, T, Fs)
% Генерирует один период пилообразной волны заданной амплитуды и длительности 
% принимает в себя A - амплитуду, T - длительность в секндах, 
% Fs - частоту сэмплирования

num_samples = round(T * Fs);

s = 0 : (num_samples - 1);

SawWave = -A + (2 * A / (num_samples - 1)) * s;

end % конец основной функции