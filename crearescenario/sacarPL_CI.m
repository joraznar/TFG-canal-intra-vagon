clear; clc;

% =========================================================
% 1. Geometría
% =========================================================
dx = 0.1;
dy = 0.1;

Lx = 15.46;
Ly = 2.48;

Resx = ceil(Lx/dx);
Resy = ceil(Ly/dy);

% Posición del transmisor
xTx = 7.5;
yTx = 1.24;
zTx = 2.0;

% Plano de análisis
zPlane = 0.8;

% =========================================================
% 2. Ruta del archivo de potencia
% =========================================================
MIK_Ruta_Res_Cod1 = '/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_con_personas/Resultados_Simulacion18/';
MIK_Hab = 1;
MIK_Filename_ResPotOriginal = 'PotenciadBRX8.mat';

MIK_Ruta_Base_ResPotOriginal = ['ResultadosCODIGO1/GuardoParametros/Habitacion' num2str(MIK_Hab) '/'];
MIK_Ruta_ResPotOriginal = [MIK_Ruta_Base_ResPotOriginal MIK_Filename_ResPotOriginal];
MIK_RutaCompleta_ResPotOriginal = [MIK_Ruta_Res_Cod1 MIK_Ruta_ResPotOriginal];

% =========================================================
% 3. Cargar mapa de potencia
% =========================================================
S = load(MIK_RutaCompleta_ResPotOriginal);
PrxMap = S.PotenciadBRX{1,1};

% Comprobación
disp(size(PrxMap));

% =========================================================
% 4. Construcción de coordenadas
% =========================================================
x = (0:Resx-1) * dx;
y = (0:Resy-1) * dy;

% OJO:
% PrxMap tiene tamaño [Resx, Resy], así que mejor usar ndgrid
[X, Y] = ndgrid(x, y);
Z = zPlane * ones(size(X));

% =========================================================
% 5. Path Loss y distancia
% =========================================================
PLmap = -PrxMap;   % si Ptx = 0 dBm

D = sqrt((X - xTx).^2 + (Y - yTx).^2 + (Z - zTx).^2);

% =========================================================
% 6. Máscara válida
% =========================================================
validMask = true(size(PLmap));

% quitar suelo numérico / rellenos
validMask = validMask & (PrxMap > -190);

% quitar distancias demasiado pequeñas
validMask = validMask & (D >= 1);

% quitar NaN/Inf
validMask = validMask & isfinite(PrxMap) & isfinite(D);

d_valid  = D(validMask);
PL_valid = PLmap(validMask);

% =========================================================
% 7. Ajuste CI para una frecuencia
% =========================================================
fGHz = 24;

FSPL_1m = 32.45 + 20*log10(fGHz);

xfit = log10(d_valid);
yfit = PL_valid - FSPL_1m;

% ajuste forzado al origen del modelo CI
m = (xfit' * yfit) / (xfit' * xfit);
n_f = m / 10;

PL_pred = FSPL_1m + 10*n_f*log10(d_valid);
residuals = PL_valid - PL_pred;

sigma_f = std(residuals);
rmse_f = sqrt(mean(residuals.^2));

fprintf('\n===== AJUSTE CI %.1f GHz =====\n', fGHz);
fprintf('n     = %.3f\n', n_f);
fprintf('sigma = %.3f dB\n', sigma_f);
fprintf('RMSE  = %.3f dB\n', rmse_f);

% =========================================================
% 8. Figura del ajuste
% =========================================================
figure;
scatter(d_valid, PL_valid, 8, 'filled');
hold on;

d_line = linspace(min(d_valid), max(d_valid), 300);
PL_line = FSPL_1m + 10*n_f*log10(d_line);

plot(d_line, PL_line, 'LineWidth', 2);
grid on;
xlabel('d (m)');
ylabel('Path Loss (dB)');
title(sprintf('Ajuste CI a %.1f GHz', fGHz));
legend('Datos RL', sprintf('CI ajustado, n = %.2f', n_f), 'Location', 'best');