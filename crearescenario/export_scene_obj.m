function export_scene_obj(objFile, varargin)
% export_scene_obj('escena.obj', obstaculos1, paredes1)
% Cada matriz: filas = cajas. Columnas:
%   [x y z Ax Ay Az material] o [x y z Ax Ay Az material grosor]
%
% Nota: Si Ax/Ay/Az ~ 1e-9 (pared "infinitamente fina") y hay grosor, se usa ese grosor.

    [folder, base, ~] = fileparts(objFile);
    if isempty(folder), folder = pwd; end
    mtlFile = fullfile(folder, [base '.mtl']);

    V = zeros(0,3);
    F = zeros(0,3);
    matNames = strings(0,1);
    objMatForFace = strings(0,1); % material por triángulo

    for k = 1:numel(varargin)
        M = varargin{k};
        if isempty(M), continue; end

        for i = 1:size(M,1)
            row = M(i,:);
            x = row(1); y = row(2); z = row(3);
            Ax = row(4); Ay = row(5); Az = row(6);
            matId = row(7);

            % grosor opcional (solo en paredes)
            thick = 0;
            if numel(row) >= 8
                thick = row(8);
            end

            % Si alguna dimensión es casi cero y hay grosor, úsalo
            epsDim = 1e-6;
            if abs(Ax) < epsDim && thick > 0, Ax = thick; end
            if abs(Ay) < epsDim && thick > 0, Ay = thick; end
            if abs(Az) < epsDim && thick > 0, Az = thick; end

            % Construye caja (8 vértices, 12 triángulos)
            [Vi, Fi] = boxMesh([x y z], [Ax Ay Az]);

            off = size(V,1);
            V = [V; Vi]; %#ok<AGROW>
            Fi = Fi + off;
            F = [F; Fi]; %#ok<AGROW>

            mname = "mat_" + string(matId);
            objMatForFace = [objMatForFace; repmat(mname, size(Fi,1), 1)]; %#ok<AGROW>
            matNames(end+1,1) = mname; %#ok<AGROW>
        end
    end

    matNames = unique(matNames);

    % --- escribe MTL (simple, colores neutros; luego en Blender puedes cambiarlos)
    fid = fopen(mtlFile,'w');
    fprintf(fid, '# Materials\n');
    for i = 1:numel(matNames)
        fprintf(fid, 'newmtl %s\n', matNames(i));
        fprintf(fid, 'Ka 0.2 0.2 0.2\n'); % ambient
        fprintf(fid, 'Kd 0.8 0.8 0.8\n'); % diffuse
        fprintf(fid, 'Ks 0.0 0.0 0.0\n'); % specular
        fprintf(fid, 'd 1.0\n\n');        % opacity
    end
    fclose(fid);

    % --- escribe OBJ
    fid = fopen(objFile,'w');
    fprintf(fid, 'mtllib %s\n', [base '.mtl']);

    % vertices
    fprintf(fid, 'v %.6f %.6f %.6f\n', V.');

    % faces agrupadas por material (para que Blender lo separe por materiales)
    lastMat = "";
    for t = 1:size(F,1)
        m = objMatForFace(t);
        if m ~= lastMat
            fprintf(fid, 'usemtl %s\n', m);
            lastMat = m;
        end
        fprintf(fid, 'f %d %d %d\n', F(t,1), F(t,2), F(t,3));
    end
    fclose(fid);

    fprintf('Exportado: %s\n', objFile);
    fprintf('Materiales: %s\n', mtlFile);
end

function [V, F] = boxMesh(c, s)
% c = [x y z] centro, s = [Ax Ay Az] tamaños
    hx = s(1)/2; hy = s(2)/2; hz = s(3)/2;

    % 8 vertices
    V = [
        c(1)-hx, c(2)-hy, c(3)-hz;  % 1
        c(1)+hx, c(2)-hy, c(3)-hz;  % 2
        c(1)+hx, c(2)+hy, c(3)-hz;  % 3
        c(1)-hx, c(2)+hy, c(3)-hz;  % 4
        c(1)-hx, c(2)-hy, c(3)+hz;  % 5
        c(1)+hx, c(2)-hy, c(3)+hz;  % 6
        c(1)+hx, c(2)+hy, c(3)+hz;  % 7
        c(1)-hx, c(2)+hy, c(3)+hz;  % 8
    ];

    % 12 triángulos (2 por cara)
    F = [
        1 2 3; 1 3 4;  % bottom
        5 7 6; 5 8 7;  % top
        1 6 2; 1 5 6;  % -y
        2 7 3; 2 6 7;  % +x
        3 8 4; 3 7 8;  % +y
        4 5 1; 4 8 5;  % -x
    ];
end