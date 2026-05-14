clear; clc; close all;

% =========================================================
% 1. Parámetros que cambiarás tú
% =========================================================
scenarioFolder = 'Terminadas_sin_personas';   % o 'Terminadas_con_personas'
numSim = 11;                                  % ejemplo: 11 -> 3.5 GHz
fGHz = 3.5;                                   % frecuencia correspondiente
MIK_Hab = 1;
filename = 'PotenciadBRX8.mat';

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

% =========================================================
% 4. Construcción de ruta
% =========================================================
baseRoot = '/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/';
rutaBase = [baseRoot scenarioFolder '/Resultados_Simulacion' num2str(numSim) '/'];
rutaInterna = ['ResultadosCODIGO1/GuardoParametros/Habitacion' num2str(MIK_Hab) '/' filename];
rutaCompleta = [rutaBase rutaInterna];

fprintf('Cargando archivo:\n%s\n\n', rutaCompleta);

% =========================================================
% 5. Cargar mapa de potencia
% =========================================================
S = load(rutaCompleta);
PrxMap = S.PotenciadBRX{1,1};

% =========================================================
% 6. Construcción de Path Loss
% =========================================================
PLmap = -PrxMap;   % si Ptx = 0 dBm

FSPL_1m = 32.45 + 20*log10(fGHz);

% =========================================================
% 7. Máscara válida
% =========================================================
validMask = true(size(PLmap));
validMask = validMask & (PrxMap > -180);   % quitar suelo numérico
validMask = validMask & (D >= 1);          % modelo CI desde 1 m
validMask = validMask & isfinite(PrxMap) & isfinite(D);

d_valid  = D(validMask);
PL_valid = PLmap(validMask);

% =========================================================
% 8. Ajuste CI con fittype
% =========================================================
xfit = log10(d_valid);
yfit = PL_valid - FSPL_1m;

xfit = xfit(:);
yfit = yfit(:);

ft = fittype('a*x', 'independent', 'x', 'coefficients', 'a');
[fobj, gof] = fit(xfit, yfit, ft);

a = fobj.a;
n_f = a / 10;

PL_pred = FSPL_1m + a*log10(d_valid);
residuals = PL_valid - PL_pred;

sigma_f = std(residuals);
rmse_f  = sqrt(mean(residuals.^2));

fprintf('===== AJUSTE CI =====\n');
fprintf('Frecuencia = %.1f GHz\n', fGHz);
fprintf('n          = %.4f\n', n_f);
fprintf('sigma      = %.4f dB\n', sigma_f);
fprintf('RMSE       = %.4f dB\n', rmse_f);
fprintf('R^2        = %.4f\n\n', gof.rsquare);

% =========================================================
% 9. Figura
% =========================================================
figure('Color','w','Position',[100 100 900 650]);
hold on;

% Nube de puntos
scatter(d_valid, PL_valid, 70, '.', 'MarkerEdgeAlpha', 0.80);

% Media por bins
edges = linspace(min(d_valid), max(d_valid), 16);
centers = 0.5*(edges(1:end-1) + edges(2:end));
PL_mean = nan(size(centers));

for b = 1:length(centers)
    idx = d_valid >= edges(b) & d_valid < edges(b+1);
    if any(idx)
        PL_mean(b) = mean(PL_valid(idx));
    end
end

plot(centers, PL_mean, 'ko', 'MarkerFaceColor','k', 'MarkerSize',5);

% Curva ajustada
d_line = linspace(min(d_valid), max(d_valid), 300);
PL_line = FSPL_1m + a*log10(d_line);
plot(d_line, PL_line, 'LineWidth', 2);
ylim([40 180]);
grid on;
xlabel('d (m)');
ylabel('Path Loss (dB)');
%title(sprintf('Ajuste CI a %.1f GHz', fGHz));

legend('Valores RL', 'Media por intervalos', ...
       sprintf('Modelo CI ajustado, n = %.2f', n_f), ...
       'Location', 'best', ...
       'FontSize', 20);

% =========================================================
% 10. Guardar resultados en workspace
% =========================================================
result.fGHz = fGHz;
result.numSim = numSim;
result.scenarioFolder = scenarioFolder;
result.n = n_f;
result.sigma_dB = sigma_f;
result.rmse_dB = rmse_f;
result.R2 = gof.rsquare;
result.d_valid = d_valid;
result.PL_valid = PL_valid;
result.PL_pred = PL_pred;