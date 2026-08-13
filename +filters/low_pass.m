function imp = low_pass(fc, ctx, Nsamps)

    if nargin < 3
        Nsamps = ctx.N;
    end

    K = tan(pi * fc / ctx.Fs);
    norm = 1 / (1 + K);

    % прямая связь
    B = [K * norm, K * norm]; 
    
    % обратная связь
    A = [1, (K - 1) * norm]; 

    % Входной сигнал
    input = zeros(Nsamps, 1); 
    input(1) = 1;

    % Встроенная функция фильтрации
    imp = filter(B, A, input);
end