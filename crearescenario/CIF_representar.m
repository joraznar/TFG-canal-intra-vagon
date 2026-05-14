clear; clc; close all;

% =========================================================
% 1. Configuración
% =========================================================
scenarioFolder = 'Terminadas_sin_personas';
MIK_Hab = 1;
filename = 'PotenciadBRX8.mat';

baseRoot = '/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/';

% Frecuencias del ajuste CIF
freqsGHz = [3.5 6 7 11 15 19 24];
simIds   = [11 13 14 15 16 17 18];

% =========================================================
% 2. Geometría del escenario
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
% 3. Posición del transmisor y plano de análisis
% =========================================================
xTx = 7.5;
yTx = 1.24;
zTx = 2.0;

zPlane = 0.8;
Z = zPlane * ones(size(X));

D = sqrt((X - xTx).^2 + (Y - yTx).^2 + (Z - zTx).^2);

rutaInterna = ['ResultadosCODIGO1/GuardoParametros/Habitacion' num2str(MIK_Hab) '/' filename];

% =========================================================
% 4. Calcular f0 ponderada
% =========================================================
N_all = zeros(size(freqsGHz));

for k = 1:length(freqsGHz)

    numSim = simIds(k);
    rutaBase = [baseRoot scenarioFolder '/Resultados_Simulacion' num2str(numSim) '/'];
    rutaCompleta = [rutaBase rutaInterna];

    S = load(rutaCompleta);
    PrxMap = S.PotenciadBRX{1,1};
    PLmap = -PrxMap;

    validMask = true(size(PLmap));
    validMask = validMask & (PrxMap > -180);
    validMask = validMask & (D >= 1);
    validMask = validMask & isfinite(PrxMap) & isfinite(D);

    N_all(k) = nnz(validMask);
end

f0 = sum(freqsGHz .* N_all) / sum(N_all);

fprintf('Frecuencia de referencia CIF f0 = %.6f GHz\n\n', f0);

% =========================================================
% 5. Construir datos globales del ajuste
% =========================================================
x1_all = [];
x2_all = [];
y_all  = [];

for k = 1:length(freqsGHz)

    fGHz = freqsGHz(k);
    numSim = simIds(k);

    rutaBase = [baseRoot scenarioFolder '/Resultados_Simulacion' num2str(numSim) '/'];
    rutaCompleta = [rutaBase rutaInterna];

    S = load(rutaCompleta);
    PrxMap = S.PotenciadBRX{1,1};

    PLmap = -PrxMap;
    FSPL_1m = 32.45 + 20*log10(fGHz);

    validMask = true(size(PLmap));
    validMask = validMask & (PrxMap > -180);
    validMask = validMask & (D >= 1);
    validMask = validMask & isfinite(PrxMap) & isfinite(D);

    d_valid  = D(validMask);
    PL_valid = PLmap(validMask);

    x1 = log10(d_valid);
    x2 = ((fGHz - f0)/f0) .* log10(d_valid);
    y  = PL_valid - FSPL_1m;

    x1_all = [x1_all; x1(:)];
    x2_all = [x2_all; x2(:)];
    y_all  = [y_all;  y(:)];
end

% =========================================================
% 6. Ajuste lineal del modelo CIF
% =========================================================
Xreg = [x1_all, x2_all];
theta = Xreg \ y_all;

A = theta(1);
B = theta(2);

n_cif = A / 10;
b_cif = B / A;

y_pred_all = Xreg * theta;
residuals_all = y_all - y_pred_all;

sigma_cif = std(residuals_all);
rmse_cif  = sqrt(mean(residuals_all.^2));

SSres = sum((y_all - y_pred_all).^2);
SStot = sum((y_all - mean(y_all)).^2);
R2_cif = 1 - SSres / SStot;

fprintf('===== AJUSTE CIF (VACIO) =====\n');
fprintf('f0        = %.6f GHz\n', f0);
fprintf('n         = %.6f\n', n_cif);
fprintf('b         = %.6f\n', b_cif);
fprintf('sigma     = %.6f dB\n', sigma_cif);
fprintf('RMSE      = %.6f dB\n', rmse_cif);
fprintf('R^2       = %.6f\n\n', R2_cif);

% =========================================================
% 7. Tabla resumen
% =========================================================
T_CIF_vacio = table(f0, n_cif, b_cif, sigma_cif, rmse_cif, R2_cif, ...
    'VariableNames', {'f0_GHz','n_CIF','b_CIF','sigma_dB','RMSE_dB','R2'});

disp('===== TABLA CIF ESCENARIO VACIO =====');
disp(T_CIF_vacio);

save('CIF_vacio_resultados.mat', 'T_CIF_vacio', ...
     'f0', 'n_cif', 'b_cif', 'sigma_cif', 'rmse_cif', 'R2_cif');