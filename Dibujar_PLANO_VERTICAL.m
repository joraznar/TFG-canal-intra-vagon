% function Fun_Dibujar_Graf_PotenciaOriginal

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%                  Descripcion                  %%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% En lineas generales esta funciÛn cumple con el cometido de dibujar la
% gr·fica de potencia a partir de los RESULTADOS DE POTENCIA ORIGINALES. 

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%             Proceso de Limpieza               %%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

clear all;
clc;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%           Asignacion de variables             %%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
                
MIK_Hab = 1; 
% habitaciÛn en la que estamos trabajando

MIK_x = 15.46; 
% largo en x del escenario en metros
MIK_y = 2.48; 
% ancho en y del escenario en metros
MIK_z = 2.18; 
% alto en z del escenario en metros

MIK_Tam_Cubo_x = 0.1; 
% TamaÒo del cubo en x en metros
MIK_Tam_Cubo_y= 0.1; 
% TamaÒo del cubo en y en metros
MIK_Tam_Cubo_z = 0.1; 
% TamaÒo del cubo en z en metros

MIK_Tipo_Grafica = 3;  
% Tipo de Grafica a pintar 
% Tipo de valores autorizado: 2=2D -- 3=3D

MIK_FontSize_Title = 30; 
% tamaÒo de fuente para el titulo
MIK_FontSize_Label = 30;
% tamaÒo de fuente para las etiquetas
MIK_FontSize_Axis = 28;
% tamaÒo de fuente para los ejes

MIK_ColorMap_Cantidad_Niveles_Color = 40;      
% Cantidad de niveles de colores en los resultados de la grafica
% colormap level

MIK_ColorBar_Valor_Min = -90;
% Valor minimo de la barra de colores 
% (limite inferior de la representaciÛn en colores que se muestra en la barra lateral de colores )
MIK_ColorBar_Valor_Max = -30;
% Valor maximo de la barra de colores
% (limite superior de la representaciÛn en colores que se muestra en la barra lateral de colores )

MIK_Label_Titulo_Grafica = 'Received Power [dBm]';
% Titulo de la grafica a dibujar (El string que encabeza la grafica)
MIK_Label_EjeX_Grafica = 'Y distance [m]';
% Etiqueta del Eje X de la grafica (El string que determina el eje X)
MIK_Label_EjeY_Grafica = 'Z height [m]';
% Etiqueta del Eje Y de la grafica (El string que determina el eje Y)

MIK_Div_X = 4;
% Numero de divisiones de la grafica en el eje X (cuenta la primera en el 0 y la ˙ltima en el final)
MIK_Div_Y = 9;
% Numero de divisiones de la grafica en el eje Y (cuenta la primera en el 0 y la ˙ltima en el final)

MIK_Vista_Proporcion_X = 0.8;
% Establecemos la proporcionalidad deseada para el eje X (Vista de la grafica)
% Con valor a 1, significa que cumple proporcionalidad en base a los
% resultados originales

MIK_Vista_Proporcion_Y = 1;
% Establecemos la proporcionalidad deseada para el eje Y (Vista de la grafica)
% Con valor a 1, significa que cumple proporcionalidad en base a los
% resultados originales

MIK_Vista_Proporcion_Z = 1;
% Establecemos la proporcionalidad deseada para el eje Z (Vista de la grafica)
% Con valor a 1, significa que cumple proporcionalidad en base a los
% resultados originales

MIK_Ruta_Res_Cod1 = '/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion1/';
% MIK_Ruta_Res_Cod1 = '/Users/leyreazpilicueta/Desktop/';

% Definimos la ruta donde tenemos colocada la carpeta "ResultadosCODIGO1"
% De esta forma, cambiando esta variable podemos utilizar la funcion en el
% equipo que definamos aqui.
% Laptop Mikel -> /Users/Mikelaros/Desktop/
% Laptop Leyre -> /Users/leyreazpilicueta/Desktop/

MIK_Filename_ResPotOriginal = 'PotenciadBRZ30.mat';
% Nombre del fichero de resultados de la potencia original que queremos
% cargar 

%%%%%%%%%%%%%%%%%%
% IMPORTANTE!!!!
%%%%%%%%%%%%%%%%%%
% 'PotenciadBRX' es el nombre que quedar· en los resultados!!!!!!!
%%%%%%%%%%%%%%%%%%
% IMPORTANTE!!!!!
%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%       Proceso de ConstrucciÛn de Rutas        %%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Rutas de Carga de Resultados a Tratar %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

MIK_Ruta_Base_ResPotOriginal = 'ResultadosCODIGO1/GuardoParametros/Habitacion';
% Definimos la ruta base de donde cargaremos el resultado de potencia
% original a dibujar
% Nosotros siempre utilizamos la ruta: ResultadosCODIGO1/Habitacion%d/
% en base a la habitacion utilizada

MIK_Ruta_Base_ResPotOriginal = strcat(MIK_Ruta_Base_ResPotOriginal, num2str(MIK_Hab),'/');
% Definimos la ruta base de donde cargaremos el resultado de potencia
% original a dibujar con la habitaciÛn correspondiente
% Nosotros siempre utilizamos la ruta: ResultadosCODIGO1/Habitacion(num_hab)/
% se cambia por el valor en base a la habitacion utilizada

MIK_Ruta_ResPotOriginal = strcat(MIK_Ruta_Base_ResPotOriginal,MIK_Filename_ResPotOriginal);
% Construimos la ruta donde hemos colocado el resultado de potencia original
% Nosotros siempre utilizamos la ruta: ResultadosCODIGO1/Habitacion(num_hab)/PotenciadBRX(num_resul).mat
% en base a la habitacion utilizada y el nombre formado por PotenciadBRX y
% el numero de la altura correspondiente

MIK_RutaCompleta_ResPotOriginal = strcat(MIK_Ruta_Res_Cod1,MIK_Ruta_ResPotOriginal);
% Construimos la ruta completa donde hemos colocado el resultado de
% potencia original a dibujar
% queda algo como: /Users/Mikelaros/Desktop/ResultadosCODIGO1/Habitacion(numHab)/PotenciadBRX(num_resul).mat

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%              Proceso de Calculo               %%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

MIK_Resol_x=ceil(MIK_x/MIK_Tam_Cubo_x); 
% Dividimos el escenario en metros por los cubos en metros y obtenemos el numero de cubos en x (resolucion en x)
MIK_Resol_y=ceil(MIK_y/MIK_Tam_Cubo_y); 
% Dividimos el escenario en metros por los cubos en metros y obtenemos el numero de cubos en y (resolucion en y)
MIK_Resol_z=ceil(MIK_z/MIK_Tam_Cubo_z); 
% Dividimos el escenario en metros por los cubos en metros y obtenemos el numero de cubos en z (resolucion en z)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%%           Proceso de Dibujo (Grafica)         %%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

figure(1)
% CreaciÛn de la ventana donde va alojada la grafica

load(MIK_RutaCompleta_ResPotOriginal);  
% Cargamos los resultados de Potencia Original a dibujar

MIK_m1 =potencia1;
% Cargamos los resultados a la variable de pintado


% Ignorar "sin cobertura" (en muchos resultados es -200)
%MIK_m1(MIK_m1 < -190) = NaN;

% Sacar rango robusto (5% a 95%) sin toolboxes
v = MIK_m1(:);
v = v(isfinite(v));
v = sort(v);

p5  = v(max(1, round(0.05*numel(v))));
p95 = v(min(numel(v), round(0.95*numel(v))));

% Redondeo a múltiplos de 5 dB para que quede "bonito"
MIK_ColorBar_Valor_Min = 5*floor(p5/5);
MIK_ColorBar_Valor_Max = 5*ceil(p95/5);

disp([MIK_ColorBar_Valor_Min, MIK_ColorBar_Valor_Max])

%%%%%%%%%%%%%%%%%%
% Tipo de Grafica
%%%%%%%%%%%%%%%%%%

if MIK_Tipo_Grafica == 2
    % Proceso de Dibujado de una grafica 2D
    
    MIK_Grafica = contourf(1:MIK_Resol_y,1:MIK_Resol_z,MIK_m1');
    % Pintamos la gr·fica en 2D para todo x e y con los valores de la matriz
    % transpuesta (variable' = matriz transpuesta)

else if MIK_Tipo_Grafica == 3
        % Proceso de Dibujado de una grafica 3D
        
        MIK_Grafica = surf(1:MIK_Resol_y,1:MIK_Resol_z,MIK_m1);
        % Pintamos la gr·fica en 3D para todo x e y con los valores de la matriz
        % transpuesta (variable' = matriz transpuesta) 
        
        % --- Arreglo de ejes para plano vertical Y-Z ---
        dy = MIK_Tam_Cubo_y;
        dz = MIK_Tam_Cubo_z;
        
        Y = (0:MIK_Resol_y-1)*dy;   % 0..2.48
        Z = (0:MIK_Resol_z-1)*dz;   % 0..2.18

% Si estás usando SURF:
cla;  % limpia para no superponer
surf(Y, Z, MIK_m1, 'EdgeColor','none');
view(2);  % vista 2D (tipo mapa). Quita si quieres 3D real.
set(gca,'YDir','normal');
xlabel('Y distance [m]');
ylabel('Z height [m]');
title('Received Power [dBm]');
colorbar;
    end
end

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%%%%     Proceso de Acondicionamiento  (Grafica)    %%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

shading interp;
% Estas especificaciones de tipo de grafica se dejan asÌ por defecto
% No se sacan a variables modificables. 
% Al cambiar estas configuraciones cambia el tipo de grafica por
% defecto y hemos considerado correcta esta configuracion
% Varies the color in each line segment and face by interpolating 
% the colormap index or true color value across the line or face.

%parula/turbo
colormap(turbo(MIK_ColorMap_Cantidad_Niveles_Color)); 
% Estas especificaciones de tipo de grafica se dejan asÌ por defecto
% No se sacan a variables modificables. 
% Al cambiar estas configuraciones cambia el tipo de grafica por
% defecto y hemos considerado correcta esta configuracion
% Valores posibles: 'parula', 'jet', 'hsv', 'summer', 'copper','autumn'
% cada uno de ellos nos devuelve un tono de grafica con un estilo
% diferente. Dejamos por defecto el 'parula'

% La variable MIK_ColorMap_Cantidad_Niveles_Color define la cantidad de
% niveles de color a mostrar en la grafica

colorbar;
% Estas especificaciones de tipo de grafica se dejan asÌ por defecto
% No se sacan a variables modificables. 
% Al cambiar estas configuraciones cambia el tipo de grafica por
% defecto y hemos considerado correcta esta configuracion
% Colorbar lo que hace es sacar la barra de colores por defecto en la
% derecha de la grafica

caxis([MIK_ColorBar_Valor_Min MIK_ColorBar_Valor_Max]);
% Estas especificaciones de tipo de grafica se dejan asÌ por defecto
% No se sacan a variables modificables. 
% Sets the color limits to specified minimum and maximum values. 
% Data values less than cmin or greater than cmax map to cmin and cmax, 
% respectively. Values between cmin and cmax linearly map to the current colormap.

% La variable MIK_ColorBar_Valor_Min define el valor minimo de los
% colores a utilizar en la grafica
% La variable MIK_ColorBar_Valor_Max define el valor maximo de los
% colores a utilizar en la grafica

title(MIK_Label_Titulo_Grafica,'FontSize',MIK_FontSize_Title,'FontWeight','bold','Color','black');
% Estas especificaciones de tipo de grafica se dejan asÌ por defecto
% No se sacan a variables modificables. 
% adds the title consisting of a string, str, at the top and in the center of the current axes. 
% specifies the title properties using one or more Name,Value pair arguments.

% La variable MIK_Label_Titulo_Grafica define el titulo de la grafica
% La variable MIK_FontSize_Title define el valor del tamaÒo del tipo de
% letra a utilizar

xlabel(MIK_Label_EjeX_Grafica,'FontSize',MIK_FontSize_Label,'FontWeight','bold','Color','black');

% Estas especificaciones de tipo de grafica se dejan asÌ por defecto
% No se sacan a variables modificables. 
% labels the x-axis of the current axes with the text specified by str. 
% specifies text properties for the label using one or more Name,Value pair arguments. 
% For example, 'Color','blue' creates a blue label.

% La variable MIK_Label_EjeX_Grafica define la etiqueta del eje X de la
% grafica
% La variable MIK_FontSize_Title define el valor del tamaÒo del tipo de
% letra a utilizar

ylabel(MIK_Label_EjeY_Grafica,'FontSize',MIK_FontSize_Label,'FontWeight','bold','Color','black');

% Estas especificaciones de tipo de grafica se dejan asÌ por defecto
% No se sacan a variables modificables. 
% labels the y-axis of the current axes with the text specified by str. 
% specifies text properties for the label using one or more Name,Value pair arguments. 
% For example, 'Color','blue' creates a blue label.

% La variable MIK_Label_EjeY_Grafica define la etiqueta del eje Y de la
% grafica
% La variable MIK_FontSize_Title define el valor del tamaÒo del tipo de
% letra a utilizar

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%%%     Sistema Auto de Calculo de Valores por Eje    %%%%%%%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

MIK_Salto_X = round(MIK_Resol_x/(MIK_Div_X - 1) - 0.5);
% Calcula el tamaÒo en cubos del salto por cada division en el eje X
% Numero de cubos totales/ (numero de divisiones - 1) para respetar la
% divisiÛn 0, y -0.5 para que con el round, siempre nos redondee al numero
% entero correcto. De esta forma, si sale en la cuenta 9.1; le restas 0.5 y
% al redondear te da el 9 buscado. El ceil, redondea el 0.5 al 1 o el 3.5
% al 4, por ello utilizo el truco de restarle 0.5
% MIK_Salto_X= 9;

MIK_Salto_Y = round(MIK_Resol_y/(MIK_Div_Y - 1) - 0.5);
% Calcula el tamaÒo en cubos del salto por cada division en el eje Y
% Numero de cubos totales/ (numero de divisiones - 1) para respetar la
% divisiÛn 0, y -0.5 para que con el round, siempre nos redondee al numero
% entero correcto. De esta forma, si sale en la cuenta 9.1; le restas 0.5 y
% al redondear te da el 9 buscado. El ceil, redondea el 0.5 al 1 o el 3.5
% al 4, por ello utilizo el truco de restarle 0.5
% MIK_Salto_Y= 21;

MIK_Valores_X = cell (1,MIK_Div_X);
% IncializaciÛn del contenedor de los numeros que se pintan en el eje X de
% la grafica a pintar.
% Se inicializa al tamaÒo de las divisiones requeridas y en los for
% siguientes se rellena el contenido
MIK_Valores_Y = cell (1,MIK_Div_Y);
% IncializaciÛn del contenedor de los numeros que se pintan en el eje Y de
% la grafica a pintar.
% Se inicializa al tamaÒo de las divisiones requeridas y en los for
% siguientes se rellena el contenido

MIK_aux_x = 0;
% Indice auxiliar para rellenar el contenedor de numeros para el eje X
MIK_aux_y = 0;
% Indice auxiliar para rellenar el contenedor de numeros para el eje Y

% Proceso de relleno automatico del contenedor de numeros para el eje X de
% la grafica a dibujar

for MIK_ix=1:MIK_Div_X
    % Para cada divisiÛn requerida en el eje X hacemos:
    MIK_Valores_X{MIK_ix} = num2str(MIK_aux_x);
    % Rellenamos el contenedor con los numeros correspondientes a pintar en
    % el eje X. Para el primer caso, MIK_aux_x = 0 por lo que obtenemos el
    % '0' y lo cargamos en la primera posiciÛn del contenedor
    % En la siguiente iteracion, pondremos el que corresponde, segun el
    % salto del eje X especificado por el usuario
    MIK_aux_x = MIK_aux_x + (MIK_Salto_X * MIK_Tam_Cubo_x);
    % calculamos el valor a poner en la siguiente iteracion, de forma que
    % vamos construyendo en base al salto especificado por el usuario, en
    % nuevo valor de la grafica (numero de cubos de salto * tamaÒo del cubo en metros)
    % nos da el numero de metros a sumar para la siguiente iteracion)
end

% Proceso de relleno automatico del contenedor de numeros para el eje Y de
% la grafica a dibujar

for MIK_iy=1:MIK_Div_Y
    % Para cada divisiÛn requerida en el eje Y hacemos:
    MIK_Valores_Y{MIK_iy} = num2str(MIK_aux_y);
    % Rellenamos el contenedor con los numeros correspondientes a pintar en
    % el eje X. Para el primer caso, MIK_aux_x = 0 por lo que obtenemos el
    % '0' y lo cargamos en la primera posiciÛn del contenedor
    % En la siguiente iteracion, pondremos el que corresponde, segun el
    % salto del eje Y especificado por el usuario
    MIK_aux_y = MIK_aux_y + (MIK_Salto_Y * MIK_Tam_Cubo_y);
    % calculamos el valor a poner en la siguiente iteracion, de forma que
    % vamos construyendo en base al salto especificado por el usuario, en
    % nuevo valor de la grafica (numero de cubos de salto * tamaÒo del cubo en metros)
    % nos da el numero de metros a sumar para la siguiente iteracion)
end

% QuedarÌa algo parecido a esto:
% MIK_Valores_X = {'0','0.9','1.8','2.7'};
% MIK_Valores_Y = {'0','2.1','4.2','6.3','8.4','10.5','12.6','14.7','16.8'};

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Asignacion de los Valores de los Ejes Calculados %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

% set(gca,'fontsize', MIK_FontSize_Axis,'FontName', 'Calibri',...
% 'xlim',[1 MIK_Resol_x],'XTick',[1:MIK_Salto_X:MIK_Resol_x],'XGrid','on','XMinorTick','off','YDir','normal',...
% 'XTickLabelRotation',0,'XScale','linear',...
% 'XTickLabel',MIK_Valores_X,...
% 'ylim',[1 MIK_Resol_y],'YTick',[1:MIK_Salto_Y:MIK_Resol_y],'YGrid','on','YMinorTick','off','YDir','normal',...
% 'YTickLabelRotation',0,'YScale','linear',...
% 'YTickLabel',MIK_Valores_Y);

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Vista Proporcionada de la Grafica por Eje %
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

set(gca,'DataAspectRatio',[MIK_Vista_Proporcion_X MIK_Vista_Proporcion_Y MIK_Vista_Proporcion_Z])
% Establecer la vista de la grafica proporcionada al valor dado por eje
% Por ejemplo: set(gca,'DataAspectRatio',[1 1 1]) nos da una grafica que
% mantiene la proporcionalidad en base a los valores originales por cada eje.