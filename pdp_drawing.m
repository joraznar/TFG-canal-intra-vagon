%% 

clear; clc; close all;

load('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_con_personas/Resultados_Simulacion18/ResultadosCODIGO1/GuardoParametros/Habitacion1/RetPotdBRX8.mat');

ix = 132;
iy = 3;

% =========================
% Lectura del punto
% =========================
C = RetPotdBRX{1,1};
celda = C{ix,iy};

Pdb = celda(1,:);   % potencia en dB
tau = celda(2,:);   % retardo en s

% Filtrado básico de inválidos
valid = Pdb > -199;
Pdb = Pdb(valid);
tau = tau(valid);

% Ordenar por retardo
[tau, idx] = sort(tau);
Pdb = Pdb(idx);

% Excess delay en ns
tau_ns = (tau - min(tau))*1e9;

% Potencia lineal para cálculos
Plin = 10.^(Pdb/10);

% =========================
% Métricas
% =========================
Ntot = numel(Pdb);
Pmax = max(Pdb);

tau_mean = sum(Plin .* tau_ns) / sum(Plin);
tau2_mean = sum(Plin .* (tau_ns.^2)) / sum(Plin);
tau_rms = sqrt(tau2_mean - tau_mean^2);
tau_max = max(tau_ns);

% =========================
% Figura PDP
% =========================
% Ajuste manual del eje Y para que la figura quede más compacta y legible
ymin = -200;
ymax = -50;

figure('Color','w','Position',[80 80 1200 500]);

h = stem(tau_ns, Pdb, 'k');
h.LineWidth = 1.8;
h.Marker = 'o';
h.MarkerSize = 7.5;
h.MarkerFaceColor = [1 1 1];
h.MarkerEdgeColor = 'k';
h.BaseValue = ymin;

hold on;

% Líneas auxiliares
xline(tau_mean, '--', 'Color', [0.35 0.35 0.35], 'LineWidth', 1.4);
xline(tau_max,  ':',  'Color', [0.45 0.45 0.45], 'LineWidth', 1.4);

% Resaltar el camino dominante
%[~, imax] = max(Pdb);
%plot(tau_ns(imax), Pdb(imax), 'o', ...
    %'MarkerSize', 8.5, ...
    %'MarkerFaceColor', [0.75 0.15 0.15], ...
    %'MarkerEdgeColor', 'k', ...
    %'LineWidth', 1.0);

box on;
grid on;
xlabel('Delay [ns]', 'FontSize', 15);
ylabel('Received power (dB)', 'FontSize', 15);
title('Power Delay Profile (PDP)', 'FontSize', 17);

xlim([0 max(tau_ns)*1.05]);
ylim([ymin ymax]);
set(gca,'FontSize',40,'LineWidth',1.2);

% =========================
% Cuadro de métricas
% =========================
txt = sprintf(['N_{tot} = %d\n' ...
               'P_{max} = %.2f dB\n' ...
               '\\tau_{mean} = %.2f ns\n' ...
               '\\tau_{rms} = %.2f ns\n' ...
               '\\tau_{max} = %.2f ns'], ...
               Ntot, Pmax, tau_mean, tau_rms, tau_max);

text(0.70*max(tau_ns), ymin + 0.92*(ymax-ymin), txt, ...
    'FontSize', 20, ...
    'BackgroundColor', [0.96 0.96 0.96], ...
    'EdgeColor', [0.35 0.35 0.35], ...
    'Margin', 20, ...
    'VerticalAlignment', 'top', ...
    'HorizontalAlignment', 'left');

hold off;
