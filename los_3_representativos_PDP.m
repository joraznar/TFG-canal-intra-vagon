clear; clc; close all;

load('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion2/ResultadosCODIGO1/GuardoParametros/Habitacion1/RetPotdBRX8.mat');

C = RetPotdBRX{1,1};
[nx, ny] = size(C);

tau_rms_map = nan(nx, ny);

for ix = 1:nx
    for iy = 1:ny
        celda = C{ix,iy};
        Pdb = celda(1,:);
        tau = celda(2,:);

        valid = Pdb > -199;
        Pdb = Pdb(valid);
        tau = tau(valid);

        if isempty(Pdb)
            continue;
        end

        [tau, idx] = sort(tau);
        Pdb = Pdb(idx);

        tau_ns = (tau - min(tau))*1e9;

        Pmax = max(Pdb);
        keep = Pdb >= (Pmax - 30);

        Pdb_sig = Pdb(keep);
        tau_ns_sig = tau_ns(keep);

        if numel(Pdb_sig) < 2
            tau_rms_map(ix,iy) = 0;
            continue;
        end

        Plin = 10.^(Pdb_sig/10);
        tau_mean = sum(Plin .* tau_ns_sig) / sum(Plin);
        tau2_mean = sum(Plin .* (tau_ns_sig.^2)) / sum(Plin);
        tau_rms_map(ix,iy) = sqrt(tau2_mean - tau_mean^2);
    end
end

vals = tau_rms_map(~isnan(tau_rms_map));
vals = sort(vals);

v_low  = vals(round(0.20*numel(vals)));
v_mid  = vals(round(0.50*numel(vals)));
v_high = vals(round(0.80*numel(vals)));

[~, ind_low]  = min(abs(tau_rms_map(:) - v_low));
[~, ind_mid]  = min(abs(tau_rms_map(:) - v_mid));
[~, ind_high] = min(abs(tau_rms_map(:) - v_high));

[ix_low, iy_low]   = ind2sub(size(tau_rms_map), ind_low);
[ix_mid, iy_mid]   = ind2sub(size(tau_rms_map), ind_mid);
[ix_high, iy_high] = ind2sub(size(tau_rms_map), ind_high);

fprintf('Punto bajo DS   : (%d,%d) -> %.3f ns\n', ix_low, iy_low, tau_rms_map(ix_low,iy_low));
fprintf('Punto medio DS  : (%d,%d) -> %.3f ns\n', ix_mid, iy_mid, tau_rms_map(ix_mid,iy_mid));
fprintf('Punto alto DS   : (%d,%d) -> %.3f ns\n', ix_high, iy_high, tau_rms_map(ix_high,iy_high));