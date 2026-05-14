clear; clc;

%% Cargar archivo de Delay Spread
ruta = '/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion12/ResultadosCODIGO1/GuardoParametros/Habitacion1/DelaySpread8.mat';

load(ruta);   % Carga la variable DelaySpread

%% Extraer matriz de Delay Spread
% DelaySpread{1,1} es una celda 155 x 25
DS_cell = DelaySpread{1,1};

% Pasar de celda a matriz numérica
DS_s = cell2mat(DS_cell);   % Delay Spread en segundos

%% Limpieza de datos
% Evitar valores no válidos
DS_s(~isfinite(DS_s)) = NaN;

% Si hay ceros, no se puede calcular Bc = 1/(5*DS)
DS_s(DS_s <= 0) = NaN;

%% Convertir Delay Spread a nanosegundos
DS_ns = DS_s * 1e9;

%% Calcular ancho de banda de coherencia
% Criterio aproximado para correlación frecuencial ≈ 0.5
Bc_05_Hz = 1 ./ (5 .* DS_s);

% Criterio más exigente para correlación frecuencial ≈ 0.9
Bc_09_Hz = 1 ./ (50 .* DS_s);

%% Convertir a MHz
Bc_05_MHz = Bc_05_Hz / 1e6;
Bc_09_MHz = Bc_09_Hz / 1e6;

%% Guardar resultados en un .mat
ruta_guardado = '/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion12/ResultadosCODIGO1/GuardoParametros/Habitacion1/Bc_DelaySpread8.mat';

save(ruta_guardado, ...
    'DS_s', 'DS_ns', ...
    'Bc_05_Hz', 'Bc_09_Hz', ...
    'Bc_05_MHz', 'Bc_09_MHz');

%% Mostrar estadísticos por pantalla
valores_DS_ns = DS_ns(isfinite(DS_ns));
valores_Bc05 = Bc_05_MHz(isfinite(Bc_05_MHz));
valores_Bc09 = Bc_09_MHz(isfinite(Bc_09_MHz));

fprintf('\n===== ESTADÍSTICOS DEL RMS DELAY SPREAD =====\n');
fprintf('DS medio:    %.3f ns\n', mean(valores_DS_ns));
fprintf('DS mediano:  %.3f ns\n', median(valores_DS_ns));
fprintf('DS mínimo:   %.3f ns\n', min(valores_DS_ns));
fprintf('DS máximo:   %.3f ns\n', max(valores_DS_ns));
fprintf('DS P90:      %.3f ns\n', prctile(valores_DS_ns,90));

fprintf('\n===== ESTADÍSTICOS DE Bc, criterio 1/(5*sigma_tau) =====\n');
fprintf('Bc medio:    %.3f MHz\n', mean(valores_Bc05));
fprintf('Bc mediano:  %.3f MHz\n', median(valores_Bc05));
fprintf('Bc mínimo:   %.3f MHz\n', min(valores_Bc05));
fprintf('Bc máximo:   %.3f MHz\n', max(valores_Bc05));
fprintf('Bc P10:      %.3f MHz\n', prctile(valores_Bc05,10));

fprintf('\n===== ESTADÍSTICOS DE Bc, criterio 1/(50*sigma_tau) =====\n');
fprintf('Bc medio:    %.3f MHz\n', mean(valores_Bc09));
fprintf('Bc mediano:  %.3f MHz\n', median(valores_Bc09));
fprintf('Bc mínimo:   %.3f MHz\n', min(valores_Bc09));
fprintf('Bc máximo:   %.3f MHz\n', max(valores_Bc09));
fprintf('Bc P10:      %.3f MHz\n', prctile(valores_Bc09,10));

fprintf('\nArchivo guardado correctamente en:\n%s\n', ruta_guardado);

%% 



