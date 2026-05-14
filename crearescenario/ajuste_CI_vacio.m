clear; clc;

% =========================================================
% 1. Geometría del escenario
% =========================================================
dx = 0.1;
dy = 0.1;

Lx = 15.46;
Ly = 2.48;

Resx = ceil(Lx/dx);
Resy = ceil(Ly/dy);

x = (0:Resx-1) * dx;
y = (0:Resy-1) * dy;

[X, Y] = ndgrid(x, y);

% =========================================================
% 2. Posición del transmisor y plano de análisis
% =========================================================
xTx = 7.5;
yTx = 1.24;
zTx = 2.0;

zPlane = 0.8;
Z = zPlane * ones(size(X));

D = sqrt((X - xTx).^2 + (Y - yTx).^2 + (Z - zTx).^2);

% =========================================================
% 3. Frecuencias y rutas del escenario vacío
% =========================================================
% Nota:
% Resultados_Simulacion12 corresponde a 5 GHz, pero no se incluye en el TFG.
freqsGHz = [2.4 3.5 6 7 11 15 19 24];

rutasBase = { ...
'/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion10/', ...
'/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion11/', ...
'/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion13/', ...
'/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion14/', ...
'/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion15/', ...
'/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion16/', ...
'/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion17/', ...
'/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion18/'};

MIK_Hab = 1;
filename = 'PotenciadBRX8.mat';
rutaInterna = ['ResultadosCODIGO1/GuardoParametros/Habitacion' num2str(MIK_Hab) '/' filename];

% =========================================================
% 4. Reservar resultados
% =========================================================
n_all = zeros(size(freqsGHz));
sigma_all = zeros(size(freqsGHz));
rmse_all = zeros(size(freqsGHz));

% =========================================================
% 5. Bucle multibanda
% =========================================================
for k = 1:length(freqsGHz)

    fGHz = freqsGHz(k);
    rutaCompleta = [rutasBase{k} rutaInterna];

    S = load(rutaCompleta);
    PrxMap = S.PotenciadBRX{1,1};

    PLmap = -PrxMap;   % si Ptx = 0 dBm

    FSPL_1m = 32.45 + 20*log10(fGHz);

    validMask = true(size(PLmap));
    validMask = validMask & (PrxMap > -190);   % quitar suelo numérico
    validMask = validMask & (D >= 1);          % modelo CI anclado a 1 m
    validMask = validMask & isfinite(PrxMap) & isfinite(D);

    d_valid  = D(validMask);
    PL_valid = PLmap(validMask);

    xfit = log10(d_valid);
    yfit = PL_valid - FSPL_1m;

    % Ajuste CI forzado al anclaje físico a 1 m
    m = (xfit' * yfit) / (xfit' * xfit);
    n_f = m / 10;

    PL_pred = FSPL_1m + 10*n_f*log10(d_valid);
    residuals = PL_valid - PL_pred;

    n_all(k) = n_f;
    sigma_all(k) = std(residuals);
    rmse_all(k) = sqrt(mean(residuals.^2));

    fprintf('VACIO -> f = %.1f GHz: n = %.3f, sigma = %.3f dB, RMSE = %.3f dB\n', ...
        fGHz, n_all(k), sigma_all(k), rmse_all(k));
end

% =========================================================
% 6. Tabla resumen
% =========================================================
T_vacio = table(freqsGHz(:), n_all(:), sigma_all(:), rmse_all(:), ...
    'VariableNames', {'f_GHz','n_CI','sigma_dB','RMSE_dB'});

disp(' ');
disp('===== RESUMEN AJUSTE CI - ESCENARIO VACIO =====');
disp(T_vacio);

save('CI_vacio_resultados.mat', 'T_vacio', 'freqsGHz', 'n_all', 'sigma_all', 'rmse_all');