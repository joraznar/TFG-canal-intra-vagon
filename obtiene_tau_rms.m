%% MAPA ESPACIAL DE RMS DELAY SPREAD EN z = 0.8 m

clear; clc; close all;

load('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion17/ResultadosCODIGO1/GuardoParametros/Habitacion1/RetPotdBRX8.mat');

% =========================================================
% Extraer la cell grande del plano
% =========================================================
C = RetPotdBRX{1,1};      % cell 155x25
[nx, ny] = size(C);

% =========================================================
% Parámetros geométricos del escenario
% Ajusta estos valores si quieres usar exactamente los tuyos
% =========================================================
Lx = 15.46;   % largo del vagón en x [m]
Ly = 2.48;    % ancho del vagón en y [m]

dx = 0.1;     % resolución espacial en x [m]
dy = 0.1;     % resolución espacial en y [m]

x_vec = 0:dx:(nx-1)*dx;
y_vec = 0:dy:(ny-1)*dy;

% Si quieres forzar a las dimensiones reales:
x_vec = linspace(0, Lx, nx);
y_vec = linspace(0, Ly, ny);

% =========================================================
% Inicialización de mapas
% =========================================================
tau_rms_map  = nan(nx, ny);
tau_mean_map = nan(nx, ny);
tau_max_map  = nan(nx, ny);
Ntot_map     = nan(nx, ny);
Pmax_map     = nan(nx, ny);

% =========================================================
% Cálculo punto a punto
% =========================================================
for ix = 1:nx
    for iy = 1:ny

        celda = C{ix,iy};

        if isempty(celda)
            continue;
        end

        Pdb = celda(1,:);
        tau = celda(2,:);

        % Filtrado básico de inválidos
        valid = Pdb > -199;
        Pdb = Pdb(valid);
        tau = tau(valid);

        if isempty(Pdb)
            continue;
        end

        % Ordenar por retardo
        [tau, idx] = sort(tau);
        Pdb = Pdb(idx);

        % Excess delay en ns
        tau_ns = (tau - min(tau))*1e9;

        % Potencia lineal
        Plin = 10.^(Pdb/10);

        % Métricas
        Ntot = numel(Pdb);
        Pmax = max(Pdb);

        tau_mean = sum(Plin .* tau_ns) / sum(Plin);
        tau2_mean = sum(Plin .* (tau_ns.^2)) / sum(Plin);
        tau_rms = sqrt(tau2_mean - tau_mean^2);
        tau_max = max(tau_ns);

        % Guardar
        tau_rms_map(ix,iy)  = tau_rms;
        tau_mean_map(ix,iy) = tau_mean;
        tau_max_map(ix,iy)  = tau_max;
        Ntot_map(ix,iy)     = Ntot;
        Pmax_map(ix,iy)     = Pmax;
    end
end

% =========================================================
% Pintar mapa de RMS Delay Spread
% =========================================================
figure('Color','w','Position',[100 100 1100 420]);

imagesc(x_vec, y_vec, tau_rms_map.');   % transpose para que x-y quede bien
set(gca,'YDir','normal');

xlabel('x [m]', 'FontSize', 14);
ylabel('y [m]', 'FontSize', 14);
title('RMS Delay Spread map at z = 0.8 m', 'FontSize', 16);

cb = colorbar;
cb.Label.String = '\tau_{rms} [ns]';
cb.Label.FontSize = 13;

set(gca,'FontSize',13,'LineWidth',1.1);
axis tight;
grid on;

% Si quieres fijar rango visual del color:
% caxis([0 15])

% =========================================================
% Marcar puntos de interés opcionalmente
% Ejemplo: puntos longitudinales usados para PDP
% =========================================================
hold on;

% Si sabes sus coordenadas en metros:
plot(8.1, 0.3, 'wo', 'MarkerSize', 9, 'LineWidth', 1.8, 'MarkerFaceColor', 'k');
plot(13.2, 0.3, 'ws', 'MarkerSize', 9, 'LineWidth', 1.8, 'MarkerFaceColor', 'k');

text(8.1+0.08, 0.3+0.05, 'P1', 'Color', 'w', 'FontSize', 11, 'FontWeight', 'bold');
text(13.2+0.08, 0.3+0.05, 'P2', 'Color', 'w', 'FontSize', 11, 'FontWeight', 'bold');

hold off;