%% RMS DELAY SPREAD MAP FOR ONE z-PLANE

clear; clc; close all;

% =========================================================
% Cargar archivo RetPotdBRX de una altura concreta
% =========================================================
load('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion18/ResultadosCODIGO1/GuardoParametros/Habitacion1/RetPotdBRX8.mat');

% =========================================================
% Extraer cell principal
% =========================================================
C = RetPotdBRX{1,1};          % cell 155x25 aprox
[nx, ny] = size(C);

% =========================================================
% Parámetros geométricos del escenario
% =========================================================
Lx = 15.46;    % largo del vagón [m]
Ly = 2.48;     % ancho del vagón [m]

x_vec = linspace(0, Lx, nx);
y_vec = linspace(0, Ly, ny);

% =========================================================
% Inicialización de mapas
% =========================================================
tau_rms_map  = nan(nx, ny);   % RMS delay spread [ns]
tau_mean_map = nan(nx, ny);   % mean excess delay [ns]
tau_max_map  = nan(nx, ny);   % max excess delay [ns]
Ntot_map     = nan(nx, ny);   % numero total de rayos válidos
Pmax_map     = nan(nx, ny);   % potencia del camino dominante [dB]

% =========================================================
% Bucle sobre todos los puntos del plano
% =========================================================
for ix = 1:nx
    for iy = 1:ny

        celda = C{ix,iy};

        if isempty(celda)
            continue;
        end

        % Fila 1: potencia [dB]
        % Fila 2: retardo [s]
        Pdb = celda(1,:);
        tau = celda(2,:);

        % Filtrar trayectorias inválidas
        valid = Pdb > -199;
        Pdb = Pdb(valid);
        tau = tau(valid);

        if isempty(Pdb)
            continue;
        end

        % Ordenar por retardo
        [tau, idx] = sort(tau);
        Pdb = Pdb(idx);

        % Pasar a excess delay en ns
        tau_ns = (tau - min(tau)) * 1e9;

        % Pasar potencias a lineal
        Plin = 10.^(Pdb/10);

        % Métricas
        Ntot = numel(Pdb);
        Pmax = max(Pdb);

        tau_mean = sum(Plin .* tau_ns) / sum(Plin);
        tau2_mean = sum(Plin .* (tau_ns.^2)) / sum(Plin);
        tau_rms = sqrt(tau2_mean - tau_mean^2);
        tau_max = max(tau_ns);

        % Guardar en mapas
        tau_rms_map(ix,iy)  = tau_rms;
        tau_mean_map(ix,iy) = tau_mean;
        tau_max_map(ix,iy)  = tau_max;
        Ntot_map(ix,iy)     = Ntot;
        Pmax_map(ix,iy)     = Pmax;
    end
end

% =========================================================
% Dibujar mapa de RMS Delay Spread
% =========================================================
figure('Color','w','Position',[100 100 1100 420]);

imagesc(x_vec, y_vec, tau_rms_map.');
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

% Si quieres fijar el rango de color, descomenta:
% caxis([0 15])

% =========================================================
% Marcar puntos de interés opcionalmente
% =========================================================
hold on;
plot(8.1, 0.3, 'wo', 'MarkerSize', 9, 'LineWidth', 1.8, 'MarkerFaceColor', 'k');
plot(13.2, 0.3, 'ws', 'MarkerSize', 9, 'LineWidth', 1.8, 'MarkerFaceColor', 'k');

caxis([0 12])

text(8.1+0.08, 0.3+0.05, 'P1', 'Color', 'w', 'FontSize', 11, 'FontWeight', 'bold');
text(13.2+0.08, 0.3+0.05, 'P2', 'Color', 'w', 'FontSize', 11, 'FontWeight', 'bold');
hold off;


%% 


% % function x=delayspred
% a1=15.46; %largo en x
% b1=2.48;  %ancho en y
% c1=2.18;  %alto en z
% Resx=ceil(a1/0.10); %resoluciones
% Resy=ceil(b1/0.10);
% Resz=ceil(c1/0.10);
% 
% habitacion=1;
% delayspread = cell(1,1);
% delayspread{1,1} = cell(Resx,Resy,Resz);
% 
% for indicez=1:Resz
%     % Cargamos el fichero correspondiente a la altura Z
%     ruta_fichero = sprintf('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion11/ResultadosCODIGO1/GuardoParametros/Habitacion%d/RetPotdBRX%d.mat', habitacion, indicez);
%     load(ruta_fichero);
% 
%     for fila=1:Resx
%         for columna=1:Resy
% 
%             b = RetPotdBRX{1,1}{fila,columna};
% 
%             % 1. Comprobar que han llegado rayos a este cuboide (vital para que no crashee)
%             if isempty(b)
%                 delayspread{1,1}{fila,columna,indicez} = NaN; % Guardamos NaN si no hay cobertura
%                 continue; % Pasamos al siguiente cuboide
%             end
% 
%             % Asumimos: Fila 1 -> Potencia (dBm), Fila 2 -> Retardo (s)
%             potencias_dBm = b(1,:);
%             retardos = b(2,:);
% 
%             % 2. Pasar potencias a escala lineal (mW o W) para la ponderación
%             % Es imprescindible porque la fórmula del RMS Delay Spread usa potencia lineal
%             P_lin = 10.^(potencias_dBm / 10); 
% 
%             % 3. Calcular el RMS Delay Spread según la fórmula teórica (Capítulo IV de tu TFG)
%             suma_P = sum(P_lin);
% 
%             if suma_P == 0 || length(retardos) == 1
%                 % Si solo hay 1 rayo, no hay dispersión temporal (delay spread = 0)
%                 delayspread{1,1}{fila,columna,indicez} = 0;
%             else
%                 % Retardo medio ponderado (tau_mean)
%                 tau_mean = sum(P_lin .* retardos) / suma_P;
% 
%                 % RMS Delay Spread (sigma_tau)
%                 rms_ds = sqrt( sum(P_lin .* (retardos - tau_mean).^2) / suma_P );
% 
%                 % Guardamos el RMS Delay Spread (suele estar en el orden de nanosegundos, 10^-9)
%                 delayspread{1,1}{fila,columna,indicez} = rms_ds;
%             end
% 
%         end
%     end
% end
% 
% % Guardado de resultados
% for indicez=1:Resz
%     DelaySpread = cell(1,1);
%     DelaySpread{1,1} = delayspread{1,1}(:,:,indicez);
%     ruta_guardado = sprintf('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion11/ResultadosCODIGO1/GuardoParametros/Habitacion%d/DelaySpread%d.mat', habitacion, indicez);
%     save(ruta_guardado, 'DelaySpread');
% end
