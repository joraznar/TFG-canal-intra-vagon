function hit = segmentIntersectsAABB(P0, P1, bmin, bmax)
% Comprueba si el segmento entre P0 y P1 corta una caja axis-aligned
% definida por bmin y bmax.
%
% Entradas:
%   P0   = [x0 y0 z0]
%   P1   = [x1 y1 z1]
%   bmin = [xmin ymin zmin]
%   bmax = [xmax ymax zmax]
%
% Salida:
%   hit = true si intersecta la caja, false si no

    d = P1 - P0;
    tmin = 0;
    tmax = 1;
    epsVal = 1e-12;

    for i = 1:3
        if abs(d(i)) < epsVal
            % Segmento prácticamente paralelo a este eje
            if P0(i) < bmin(i) || P0(i) > bmax(i)
                hit = false;
                return;
            end
        else
            ood = 1 / d(i);
            t1 = (bmin(i) - P0(i)) * ood;
            t2 = (bmax(i) - P0(i)) * ood;

            if t1 > t2
                tmp = t1;
                t1 = t2;
                t2 = tmp;
            end

            tmin = max(tmin, t1);
            tmax = min(tmax, t2);

            if tmin > tmax
                hit = false;
                return;
            end
        end
    end

    hit = true;
end