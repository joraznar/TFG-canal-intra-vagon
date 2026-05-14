clear; clc;

%% ============================================================
%  CÁLCULO DE Bc EN PUNTOS LOS/NLOS PARA SIMULACIONES 10 A 18
%  A partir de archivos DelaySpread8.mat ya calculados
%  Autor: Jorge Domingo Aznar Gainza
%% ============================================================

%% Parámetros geométricos
res = 0.10;          % resolución espacial del cuboide [m]
habitacion = 1;
indicez = 8;         % capa z = 0.8 m aproximadamente

%% Simulaciones que quieres analizar
simulaciones = 10:18;

%% Frecuencias asociadas a cada simulación
% IMPORTANTE:
% Cambia este vector si tus simulaciones 10-18 corresponden a otro orden.
% Debe tener el mismo número de elementos que "simulaciones".
frecuencias_GHz = [2.4 3.5 5 6 7 11 15 19 24];

%% Carpetas de escenarios
escenarios = {
    'Sin personas', 'Terminadas_sin_personas';
    'Con personas', 'Terminadas_con_personas'
};

%% Puntos representativos
% Según tu TFG:
% Rx1 / LOS: punto cercano al transmisor
% Rx2 / NLOS: punto alejado
%
% Si quieres cambiar las coordenadas exactas, cambia solo esta tabla.
puntos = {
    'LOS_Rx1',  8.1,  0.3;
    'NLOS_Rx2', 13.2, 0.3
};

%% Inicializar resultados
Resultados = table();

%% Bucle principal
for e = 1:size(escenarios,1)

    nombre_escenario = escenarios{e,1};
    carpeta_escenario = escenarios{e,2};

    for s = 1:length(simulaciones)

        num_sim = simulaciones(s);
        f_GHz = frecuencias_GHz(s);

        %% Ruta del archivo DelaySpread8.mat
        ruta_DS = sprintf(['/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/%s/' ...
            'Resultados_Simulacion%d/ResultadosCODIGO1/GuardoParametros/' ...
            'Habitacion%d/DelaySpread%d.mat'], ...
            carpeta_escenario, num_sim, habitacion, indicez);

        %% Comprobar si existe el archivo
        if ~isfile(ruta_DS)
            warning('No existe el archivo: %s', ruta_DS);

            for p = 1:size(puntos,1)
                nuevaFila = table( ...
                    string(nombre_escenario), num_sim, f_GHz, ...
                    string(puntos{p,1}), puntos{p,2}, puntos{p,3}, ...
                    NaN, NaN, NaN, NaN, NaN, ...
                    'VariableNames', {'Escenario','Simulacion','Frecuencia_GHz', ...
                    'Punto','x_m','y_m','fila_x','columna_y', ...
                    'RMS_DS_ns','Bc_05_MHz','Bc_09_MHz'} );

                Resultados = [Resultados; nuevaFila];
            end

            continue;
        end

        %% Cargar DelaySpread
        load(ruta_DS);   % carga variable DelaySpread

        %% Extraer matriz/celda de Delay Spread
        DS_cell = DelaySpread{1,1};

        %% Recorrer puntos LOS/NLOS
        for p = 1:size(puntos,1)

            nombre_punto = puntos{p,1};
            x_m = puntos{p,2};
            y_m = puntos{p,3};

            %% Convertir coordenadas físicas a índices
            fila_x = round(x_m / res);
            columna_y = round(y_m / res);

            fila_x = max(fila_x,1);
            columna_y = max(columna_y,1);

            %% Comprobar límites
            if fila_x > size(DS_cell,1) || columna_y > size(DS_cell,2)

                warning('Punto fuera de rango en Sim %d, %s, %s', ...
                    num_sim, nombre_escenario, nombre_punto);

                ds_s = NaN;

            else

                ds_s = DS_cell{fila_x,columna_y};

            end

            %% Calcular Bc
            if isempty(ds_s) || ~isnumeric(ds_s) || ~isfinite(ds_s) || ds_s <= 0

                ds_ns = NaN;
                Bc_05_MHz = NaN;
                Bc_09_MHz = NaN;

            else

                % RMS Delay Spread en ns
                ds_ns = ds_s * 1e9;

                % Bc con correlación moderada
                Bc_05_Hz = 1 / (5 * ds_s);

                % Bc con correlación alta
                Bc_09_Hz = 1 / (50 * ds_s);

                % Conversión a MHz
                Bc_05_MHz = Bc_05_Hz / 1e6;
                Bc_09_MHz = Bc_09_Hz / 1e6;

            end

            %% Añadir fila a tabla
            nuevaFila = table( ...
                string(nombre_escenario), num_sim, f_GHz, ...
                string(nombre_punto), x_m, y_m, ...
                fila_x, columna_y, ds_ns, Bc_05_MHz, Bc_09_MHz, ...
                'VariableNames', {'Escenario','Simulacion','Frecuencia_GHz', ...
                'Punto','x_m','y_m','fila_x','columna_y', ...
                'RMS_DS_ns','Bc_05_MHz','Bc_09_MHz'} );

            Resultados = [Resultados; nuevaFila];

        end
    end
end

%% Mostrar resultados
disp(Resultados);

%% Guardar resultados
ruta_salida_mat = '/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Bc_Rx1_Rx2_Sim10_18.mat';
ruta_salida_csv = '/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Bc_Rx1_Rx2_Sim10_18.csv';

save(ruta_salida_mat, 'Resultados');
writetable(Resultados, ruta_salida_csv);

fprintf('\nResultados guardados correctamente en:\n');
fprintf('%s\n', ruta_salida_mat);
fprintf('%s\n', ruta_salida_csv);