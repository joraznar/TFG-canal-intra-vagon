clear; clc; close all;

% =========================================================
% 1. Cargar resultados ya guardados
% =========================================================
load('LOS_vacio_resultados.mat', 'LOSmap', 'xAxis', 'yAxis', 'zPlane', 'Tx', 'Rx1', 'Rx2');
LOSmap_empty = LOSmap;

load('LOS_lleno_resultados.mat', 'LOSmap');
LOSmap_full = LOSmap;

% =========================================================
% 2. Comprobación básica
% =========================================================
if any(size(LOSmap_empty) ~= size(LOSmap_full))
    error('LOSmap_empty y LOSmap_full no tienen el mismo tamaño.');
end

% =========================================================
% 3. Mapa de bloqueo adicional por pasajeros
% =========================================================
PassengerBlockMap = (LOSmap_empty == 1) & (LOSmap_full == 0);

% =========================================================
% 4. Métricas globales
% =========================================================
pLOS_empty = 100 * nnz(LOSmap_empty) / numel(LOSmap_empty);
pLOS_full  = 100 * nnz(LOSmap_full)  / numel(LOSmap_full);
pBlocked   = 100 * nnz(PassengerBlockMap) / numel(PassengerBlockMap);

fprintf('Porcentaje LOS (vacio): %.2f %%\n', pLOS_empty);
fprintf('Porcentaje LOS (lleno): %.2f %%\n', pLOS_full);
fprintf('Porcentaje de area que pierde LOS por ocupacion: %.2f %%\n', pBlocked);

% =========================================================
% 5. Figura 1: LOS vacío
% =========================================================
figure;
imagesc(xAxis, yAxis, LOSmap_empty');
set(gca, 'YDir', 'normal');
axis equal tight;
xlabel('x (m)');
ylabel('y (m)');
title(sprintf('Mapa LOS/NLOS en z = %.2f m (escenario vacío)', zPlane));
set(gcf,'Color','w');

colormap([0.2 0.2 0.8; 1 1 0]);
cb = colorbar;
cb.Ticks = [0 1];
cb.TickLabels = {'NLOS','LOS'};

hold on;
plot(Tx(1), Tx(2), '^r', 'MarkerFaceColor', 'r', 'MarkerSize', 9);
text(Tx(1)+0.12, Tx(2)-0.10, 'Tx', 'Color', 'r', 'FontWeight', 'bold', 'FontSize', 12);

% =========================================================
% 6. Figura 2: LOS lleno
% =========================================================
figure;
imagesc(xAxis, yAxis, LOSmap_full');
set(gca, 'YDir', 'normal');
axis equal tight;
xlabel('x (m)');
ylabel('y (m)');
title(sprintf('Mapa LOS/NLOS en z = %.2f m (escenario con alta ocupación)', zPlane));
set(gcf,'Color','w');

colormap([0.2 0.2 0.8; 1 1 0]);
cb = colorbar;
cb.Ticks = [0 1];
cb.TickLabels = {'NLOS','LOS'};

hold on;
plot(Tx(1), Tx(2), '^r', 'MarkerFaceColor', 'r', 'MarkerSize', 9);
text(Tx(1)+0.12, Tx(2)-0.10, 'Tx', 'Color', 'r', 'FontWeight', 'bold', 'FontSize', 12);

% =========================================================
% 7. Figura 3: Bloqueo adicional por ocupación
% =========================================================
figure;
imagesc(xAxis, yAxis, PassengerBlockMap');
set(gca, 'YDir', 'normal');
axis equal tight;
xlabel('x (m)');
ylabel('y (m)');
title(sprintf('Bloqueo adicional de LOS por ocupación en z = %.2f m', zPlane));
set(gcf,'Color','w');

% 0 = no cambia, 1 = pierde LOS por ocupación
colormap([1 1 1; 0.85 0.1 0.1]);
cb = colorbar;
cb.Ticks = [0 1];
cb.TickLabels = {'Sin cambio', 'LOS bloqueado'};

hold on;
plot(Tx(1), Tx(2), '^k', 'MarkerFaceColor', 'k', 'MarkerSize', 12);
text(Tx(1)+0.12, Tx(2)+0.05, 'Tx', 'Color', 'k', 'FontWeight', 'bold', 'FontSize', 15);

plot(Rx1(1), Rx1(2), 'xb', 'LineWidth', 2, 'MarkerSize', 15);
text(Rx1(1)-0.65, Rx1(2)+0.01, 'Rx1', 'Color', 'b', 'FontWeight', 'bold', 'FontSize', 15);

plot(Rx2(1), Rx2(2), 'xg', 'LineWidth', 2, 'MarkerSize', 15);
text(Rx2(1)-0.65, Rx2(2)-0.08, 'Rx2', 'Color', 'g', 'FontWeight', 'bold', 'FontSize', 15);

% =========================================================
% 8. Guardar resultados
% =========================================================
save('LOS_compare_resultados.mat', ...
     'LOSmap_empty', 'LOSmap_full', 'PassengerBlockMap', ...
     'xAxis', 'yAxis', 'zPlane', 'Tx', 'Rx1', 'Rx2', ...
     'pLOS_empty', 'pLOS_full', 'pBlocked');