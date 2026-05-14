clear; clc; close all;

% =========================================================
% 1. Cargar escenario vacío
% =========================================================
[room,~,~,~,~,~,~] = crearescenariovacio;
room1 = room{1};

% =========================================================
% 2. Metadatos del escenario
% =========================================================
meta = room1{1};
a1   = meta(1);   % largo en x
b1   = meta(2);   % ancho en y
c1   = meta(3);   % alto en z
Resx = meta(4);
Resy = meta(5);
Resz = meta(6);

fprintf('Escenario: %.2f m x %.2f m x %.2f m\n', a1, b1, c1);
fprintf('Resolucion: %d x %d x %d\n', Resx, Resy, Resz);

% =========================================================
% 3. Ejes físicos (centros de voxel)
% =========================================================
dx = a1 / Resx;
dy = b1 / Resy;
dz = c1 / Resz;

xAxis = ((1:Resx) - 0.5) * dx;
yAxis = ((1:Resy) - 0.5) * dy;
zAxis = ((1:Resz) - 0.5) * dz;

% =========================================================
% 4. Convertir escena a cajas 3D
% =========================================================
[boxMin, boxMax] = sceneToBoxes(room1);
fprintf('Numero total de cajas: %d\n', size(boxMin,1));

% =========================================================
% 5. Posiciones Tx y Rx
% =========================================================
Tx  = [7.5, 1.24, 2.0];
Rx1 = [8.1, 0.27, 0.8];
Rx2 = [13.2, 0.27, 0.8];

disp('Tx usado:');
disp(Tx);

% =========================================================
% 6. Comprobar LOS en Rx1 y Rx2
% =========================================================
los_rx1 = checkLOS_boxes(Tx, Rx1, boxMin, boxMax);
los_rx2 = checkLOS_boxes(Tx, Rx2, boxMin, boxMax);

fprintf('Rx1 -> LOS = %d\n', los_rx1);
fprintf('Rx2 -> LOS = %d\n', los_rx2);

% =========================================================
% 7. Mapa LOS/NLOS en el plano z = 0.8 m
% =========================================================
zPlane = 0.8;
LOSmap = zeros(length(xAxis), length(yAxis));

for ix = 1:length(xAxis)
    for iy = 1:length(yAxis)
        Rx = [xAxis(ix), yAxis(iy), zPlane];
        LOSmap(ix,iy) = checkLOS_boxes(Tx, Rx, boxMin, boxMax);
    end
end

% =========================================================
% 8. Figura 1: Mapa LOS/NLOS con x en horizontal
% =========================================================
figure;
imagesc(xAxis, yAxis, LOSmap');
set(gca, 'YDir', 'normal');
axis equal tight;
xlabel('x (m)');
ylabel('y (m)');
title(sprintf('Mapa LOS/NLOS en z = %.2f m (escenario vacío)', zPlane));
set(gcf,'Color','w');

colormap([0.2 0.2 0.8; 1 1 0]); % azul = NLOS, amarillo = LOS
cb = colorbar;
cb.Ticks = [0 1];
cb.TickLabels = {'NLOS','LOS'};

hold on;
plot(Tx(1), Tx(2), '^r', 'MarkerFaceColor', 'r', 'MarkerSize', 12);
text(Tx(1)- 0.50, Tx(2)+0.05, 'Tx', 'Color', 'r', 'FontWeight', 'bold', 'FontSize', 15);

plot(Rx1(1), Rx1(2), 'xb', 'LineWidth', 2, 'MarkerSize', 15);
text(Rx1(1)-0.65, Rx1(2)+0.02, 'Rx1', ...
    'Color', 'b', ...
    'FontWeight', 'bold', ...
    'FontSize', 15);

plot(Rx2(1), Rx2(2), 'xg', 'LineWidth', 2, 'MarkerSize', 15);
text(Rx2(1)-0.65, Rx2(2)-0.08, 'Rx2', 'Color', 'g', 'FontWeight', 'bold','FontSize', 15);

% =========================================================
% 9. Figura 2: Planta del escenario con trayectorias Tx-Rx
% =========================================================
figure;
hold on;
axis equal;
xlabel('x (m)');
ylabel('y (m)');
title('Planta del escenario con trayectorias Tx-Rx');
set(gcf,'Color','w');

% Dibujar cajas en planta
for k = 1:size(boxMin,1)
    x1 = boxMin(k,1); x2 = boxMax(k,1);
    y1 = boxMin(k,2); y2 = boxMax(k,2);

    rectangle('Position',[x1, y1, x2-x1, y2-y1], ...
              'EdgeColor',[0.7 0.7 0.7]);
end

% Dibujar Tx y Rx
plot(Tx(1), Tx(2), '^r', 'MarkerFaceColor','r', 'MarkerSize',12);
plot(Rx1(1), Rx1(2), 'xy', 'LineWidth',2, 'MarkerSize',15);
plot(Rx2(1), Rx2(2), 'xb', 'LineWidth',2, 'MarkerSize',15);

text(Tx(1)-0.50, Tx(2)+0.02, 'Tx', 'Color', 'r', 'FontWeight', 'bold','FontSize',15);
text(Rx1(1)-0.60, Rx1(2), 'Rx1', 'Color', 'y', 'FontWeight', 'bold','FontSize',15);
text(Rx2(1)+0.15, Rx2(2), 'Rx2', 'Color', 'b', 'FontWeight', 'bold','FontSize',15);

% Segmentos
plot([Tx(1) Rx1(1)], [Tx(2) Rx1(2)], '--y', 'LineWidth',1.5);
plot([Tx(1) Rx2(1)], [Tx(2) Rx2(2)], '--b', 'LineWidth',1.5);

xlim([0 a1]);
ylim([0 b1]);

% =========================================================
% 10. Guardar resultados por si luego quieres reutilizarlos
% =========================================================
save('LOS_vacio_resultados.mat', ...
     'LOSmap', 'xAxis', 'yAxis', 'zPlane', ...
     'Tx', 'Rx1', 'Rx2', 'los_rx1', 'los_rx2', ...
     'boxMin', 'boxMax');