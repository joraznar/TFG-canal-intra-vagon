function isLOS = checkLOS_boxes(Tx, Rx, boxMin, boxMax)
% Comprueba si existe LOS geométrico entre Tx y Rx.
% Devuelve true si el segmento NO corta ninguna caja.
% Devuelve false si queda bloqueado por alguna caja.

    isLOS = true;

    for k = 1:size(boxMin,1)
        if segmentIntersectsAABB(Tx, Rx, boxMin(k,:), boxMax(k,:))
            isLOS = false;
            return;
        end
    end
end