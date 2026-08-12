function [] = wave_visual(wave, Fs)
% выводит сгененрированную ранее волну по точкам центрируя вывод

trgt_length = length(wave);

plot_axis = (0 : trgt_length - 1) - (trgt_length - 1) / 2;

plot_axis = plot_axis / Fs;

figure("Color", "k");
plot(plot_axis, wave, "Color", [63/255 255/255 0], "LineWidth", 3)

% --- МАГИЯ ОСЦИЛЛОГРАФА ---
ax = gca;                   % Получаем доступ к текущим осям
ax.Color = 'k';             % Делаем фон внутри осей черным

% Сдвигаем оси в центр (в точку 0,0)
ax.XAxisLocation = 'origin';
ax.YAxisLocation = 'origin';

% Делаем сами оси и цифры белыми, чтобы их было видно
ax.XColor = 'w';
ax.YColor = 'w';

% Добавляем зеленую сетку
grid on;
ax.GridColor = [0 0.6 0];   % Цвет сетки
ax.GridAlpha = 0.5;         % Прозрачность сетки

xlabel('Время (с)', 'Color', 'w', 'FontSize', 12);
ylabel('Амплитуда',  'Color', 'w', 'FontSize', 12);
title('Осциллограмма', 'Color', [63/255 255/255 0], 'FontSize', 14);

% Чуть раздвигаем границы по Y, чтобы волна не билась в края окна
% Умножаем максимумы на 1.2 (добавляем 20% отступа)
max_amp = max(abs(wave));
ylim([-max_amp * 1.2, max_amp * 1.2]);


end % конец основной функции