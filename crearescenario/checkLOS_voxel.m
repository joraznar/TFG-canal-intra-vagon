function isLOS = checkLOS_voxel(Tx, Rx, Occ, xAxis, yAxis, zAxis)
% Tx = [xTx yTx zTx]
% Rx = [xRx yRx zRx]
% Occ = matriz 3D binaria (1 ocupado, 0 libre)
% xAxis, yAxis, zAxis = vectores de coordenadas físicas de cada eje

    [Nx, Ny, Nz] = size(Occ);

    % Longitud del trayecto
    d = norm(Rx - Tx);

    % Paso de muestreo fino
    dx = mean(diff(xAxis));
    dy = mean(diff(yAxis));
    dz = mean(diff(zAxis));
    ds = min([dx, dy, dz]) / 3;

    % Número de muestras
    N = max(2, ceil(d/ds));

    % Evitar exactamente los extremos
    u = linspace(0.02, 0.98, N);

    isLOS = true;

    for k = 1:length(u)
        p = Tx + u(k) * (Rx - Tx);

        % Buscar índice más cercano en cada eje
        [~, ix] = min(abs(xAxis - p(1)));
        [~, iy] = min(abs(yAxis - p(2)));
        [~, iz] = min(abs(zAxis - p(3)));

        ix = min(max(ix,1),Nx);
        iy = min(max(iy,1),Ny);
        iz = min(max(iz,1),Nz);

        if Occ(ix,iy,iz) == 1
            isLOS = false;
            return;
        end
    end
end