function [boxMin, boxMax] = sceneToBoxes(room1)
% Convierte el escenario room1 a cajas 3D axis-aligned.
%
% room1{2} -> obstaculos [x y z Ax Ay Az material]
% room1{3} -> paredes    [x y z Ax Ay Az material grosor]
%
% Salidas:
%   boxMin: Nx3 con [xmin ymin zmin]
%   boxMax: Nx3 con [xmax ymax zmax]

    obst  = room1{2};   % Nx7
    walls = room1{3};   % Mx8

    boxMin = [];
    boxMax = [];

    % -------------------------
    % Obstáculos
    % -------------------------
    for k = 1:size(obst,1)
        c    = obst(k,1:3);
        dims = obst(k,4:6);

        bmin = c - dims/2;
        bmax = c + dims/2;

        boxMin = [boxMin; bmin];
        boxMax = [boxMax; bmax];
    end

    % -------------------------
    % Paredes
    % -------------------------
    for k = 1:size(walls,1)
        c      = walls(k,1:3);
        dims   = walls(k,4:6);
        grosor = walls(k,8);

        % Si una dimensión es casi nula, sustituirla por el grosor real
        [minDim, idxThin] = min(dims);
        if minDim < 1e-6
            dims(idxThin) = grosor;
        end

        bmin = c - dims/2;
        bmax = c + dims/2;

        boxMin = [boxMin; bmin];
        boxMax = [boxMax; bmax];
    end
end