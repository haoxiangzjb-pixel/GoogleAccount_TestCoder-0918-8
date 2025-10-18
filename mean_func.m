function result = mean_func(data)
% MEAN_FUNC Вычисляет среднее значение входного массива
%   result = MEAN_FUNC(data) возвращает среднее значение элементов в data
    if isempty(data)
        result = NaN; % Возвращаем NaN для пустого массива
    else
        result = sum(data(:)) / numel(data);
    end
end