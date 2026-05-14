% % function x=delayspred
% a1=15.46; %largo en x
% b1=2.48; %ancho en y
% c1=2.18; %alto en z
% Resx=ceil(a1/0.10) %resoluciones
% Resy=ceil(b1/0.10)
% Resz=ceil(c1/0.10)
% m1=0; %material interior
% d=1;
% 
% delayspread{1,1}=cell(Resx,Resy,Resz);
% habitacion=1;
% for indicez=1:Resz
%         load(sprintf('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion11/ResultadosCODIGO1/GuardoParametros/Habitacion%d/RetPotdBRX%d.mat', habitacion, indicez));
% 
%         for fila=1:Resx
%             for columna=1:Resy
%                 b=RetPotdBRX{1,1}{fila,columna};               %Muestro el contenido de la matriz, aqui me falla: los valores muy pequeÒos(del orden de 10^-8) son sustituidos por cero directamente
%                 %a=size(RetPotdBRX{1,1}{i,j});       %Calculo el numero de filas y columnas
%                 longitud=size(b);
%                 valor1=b(2,longitud(2));
%                 valor2=b(2,1);
%                 resta=valor1-valor2;
%                 delayspread{1,1}{fila,columna,indicez}=resta;
% 
%             end;
%         end;
% end
% 
% for indicez=1:Resz
%         DelaySpread=cell(1,1);
%         DelaySpread{1,1}=delayspread{1,habitacion}(:,:,indicez);
%         save(sprintf('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion11/ResultadosCODIGO1/GuardoParametros/Habitacion%d/DelaySpread%d.mat', habitacion, indicez), 'DelaySpread');
% end    

%%
a1=15.46; % largo en x
b1=2.48;  % ancho en y
c1=2.18;  % alto en z

Resx=ceil(a1/0.10);
Resy=ceil(b1/0.10);
Resz=ceil(c1/0.10);

habitacion=1;
delayspread = cell(1,1);
delayspread{1,1} = cell(Resx,Resy,Resz);

umbral_dB = 25;   % umbral relativo respecto al rayo más potente

for indicez=1:Resz
    
    ruta_fichero = sprintf('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_con_personas/Resultados_Simulacion12/ResultadosCODIGO1/GuardoParametros/Habitacion%d/RetPotdBRX%d.mat', habitacion, indicez);
    load(ruta_fichero);
           
    for fila=1:Resx
        for columna=1:Resy
            
            b = RetPotdBRX{1,1}{fila,columna};
            
            % 1. Comprobar que han llegado rayos a este cuboide
            if isempty(b)
                delayspread{1,1}{fila,columna,indicez} = NaN;
                continue;
            end
            
            % Asumimos:
            % Fila 1 -> Potencia (dBm)
            % Fila 2 -> Retardo (s)
            potencias_dBm = b(1,:);
            retardos      = b(2,:);
            
            % 2. Aplicar umbral relativo respecto al rayo más potente
            p_max_cuboide = max(potencias_dBm);
            umbral_abs_dBm = -140;
            mask = (potencias_dBm >= (p_max_cuboide - umbral_dB)) & ...
            (potencias_dBm >= umbral_abs_dBm);
            
            potencias_filtradas = potencias_dBm(mask);
            retardos_filtrados  = retardos(mask);
            
            % 3. Comprobar cuántos rayos quedan tras el filtrado
            if isempty(potencias_filtradas)
                delayspread{1,1}{fila,columna,indicez} = NaN;
                continue;
            elseif length(retardos_filtrados) == 1
                delayspread{1,1}{fila,columna,indicez} = 0;
                continue;
            end
            
            % 4. Pasar potencias filtradas a escala lineal
            % (usar dBm->mW es suficiente porque luego se normaliza)
            P_lin = 10.^(potencias_filtradas / 10);
            
            % 5. Calcular RMS Delay Spread
            suma_P = sum(P_lin);
            
            if suma_P == 0
                delayspread{1,1}{fila,columna,indicez} = NaN;
            else
                tau_mean = sum(P_lin .* retardos_filtrados) / suma_P;
                rms_ds = sqrt( sum(P_lin .* (retardos_filtrados - tau_mean).^2) / suma_P );
                
                delayspread{1,1}{fila,columna,indicez} = rms_ds;
            end
            
        end
    end
end

% Guardado de resultados
for indicez=1:Resz
    DelaySpread = cell(1,1);
    DelaySpread{1,1} = delayspread{1,1}(:,:,indicez);
    
    ruta_guardado = sprintf('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_con_personas/Resultados_Simulacion12/ResultadosCODIGO1/GuardoParametros/Habitacion%d/DelaySpread%d.mat', habitacion, indicez);
    save(ruta_guardado, 'DelaySpread');
end