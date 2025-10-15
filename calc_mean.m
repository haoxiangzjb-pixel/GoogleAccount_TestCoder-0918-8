function avg = calc_mean(numbers)
% CALC_MEAN Вычисляет среднее значение вектора чисел.
%    AVG = CALC_MEAN(NUMBERS) возвращает среднее значение элементов в векторе NUMBERS.

    if isempty(numbers)
        avg = NaN; % или 0, по усмотрению
    else
        avg = sum(numbers) / length(numbers);
    end
end