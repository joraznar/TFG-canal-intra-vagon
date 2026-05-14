function [room,conexiones,antenastx,antenasrx,rebotesdentrodeobstaculo,guardoparametrosdentroobstaculos,difraccion]= crearescenariovacio

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%                  HABITACION 1                    %%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%IMP: Definición de escenario y tamaño malla en los 3 ejes
a1=15.46; %largo en x
b1=2.48; %ancho en y
c1=2.18; %alto en z
Resx1=ceil(a1/0.10) %resoluciones
Resy1=ceil(b1/0.10)
Resz1=ceil(c1/0.10)
m1=0; %material interior aire

%IMP: Materiales
% material0 : aire   
% material1 : madera 
% material2 : pared ladrillo 
% material3 : pared pladur
% material4 : puertas 
% material5 : cristal
% material6 : aluminio
% material7 : hormigon
% material8: polipropileno
% material9: Suelo humedo (hierba)
% material del 10 al 46: Cuerpohumano
% material50: Policarbonato
% material51: Madera tronco
% material52: Follaje árboles
% material53: Ash wood
% material54: Suelo bosque
% material55: madera de pino silvestre
% material56: Robles y hayas madera
% material57: CAUCHO
% material58: PVC
% material59: Papel (celulosa)
% material60: Granito
% material61: Polyamide-Cotton Mixture Fabric
% material62: Mirrors
% material63: Asfalto


%IMP: Aquí se empiezan a definir todos los objetos. Puedes verificar si
%están bien, o hay objetos que sobran.

%barras de metal linea 1
barra0=fabricapared(1.58+0.05,0.9+0.05,1.09,0.1,0.1,2.18,6);
barra1=fabricapared(3.58+0.05,0.9+0.05,1.09,0.1,0.1,2.18,6);
barra2=fabricapared(6.68+0.05,0.9+0.05,1.09,0.1,0.1,2.18,6);
barra3=fabricapared(8.68+0.05,0.9+0.05,1.09,0.1,0.1,2.18,6);
barra4=fabricapared(11.78+0.05,0.9+0.05,1.09,0.1,0.1,2.18,6);
barra5=fabricapared(13.78+0.05,0.9+0.05,1.09,0.1,0.1,2.18,6);
%barras de metal linea 2
barra6=fabricapared(1.58+0.05,1.48+0.05,1.09,0.1,0.1,2.18,6);
barra7=fabricapared(3.58+0.05,1.48+0.05,1.09,0.1,0.1,2.18,6);
barra8=fabricapared(6.68+0.05,1.48+0.05,1.09,0.1,0.1,2.18,6);
barra9=fabricapared(8.68+0.05,1.48+0.05,1.09,0.1,0.1,2.18,6);
barra10=fabricapared(11.78+0.05,1.48+0.05,1.09,0.1,0.1,2.18,6);
barra11=fabricapared(13.78+0.05,1.48+0.05,1.09,0.1,0.1,2.18,6);
%barras de metal linea central
barra12=fabricapared(2.63+0.05,1.24+0.05,1.09,0.1,0.1,2.18,6);
barra13=fabricapared(7.73+0.05,1.24+0.05,1.09,0.1,0.1,2.18,6);
barra14=fabricapared(12.83+0.05,1.24+0.05,1.09,0.1,0.1,2.18,6);

%IMP:Se llama a una función especifica que genera el asiento con la persona ya.
%Para los escenario vacíos o semi llenos, puedes utilizar la llamada a la
%siguiente función fabricasilla:
%asiento2fila1=fabricasilla(1.905,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,10);
%todo los parametros de entrada son los mismos que están abajo para cada
%asiento, excepto el último parametro. Un ejemplo para el asiento2fila1:
%Si queremos poner el asiento con la persona sentada sería:
%asiento2fila1=fabricasilla2conpersona(1.905,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8,0);
%fabricasilla2conpersona(x0,y0,z0,Ax,Ay,Az,Apata,hrespaldo,posicionrespaldo,n,hsuelo)
%Si queremos poner el asiento solo sería:
%asiento2fila1=fabricasilla(1.905,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
%fabricasilla(x0,y0,z0,Ax,Ay,Az,Apata,hrespaldo,posicionrespaldo,n)
%Te dejo también la función fabrica persona, por si te interesa poner
%persona de pie.

%asientos posicion respaldo 0
asiento1fila1=fabricasilla(1.905,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento2fila1=fabricasilla(1.905,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento3fila1=fabricasilla(1.905,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento4fila1=fabricasilla(1.905,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);

asiento1fila3=fabricasilla(3.855,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento2fila3=fabricasilla(3.855,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento3fila3=fabricasilla(3.855,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento4fila3=fabricasilla(3.855,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);

asiento1fila5=fabricasilla(5.355,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento2fila5=fabricasilla(5.355,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento3fila5=fabricasilla(5.355,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento4fila5=fabricasilla(5.355,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);

asiento1fila7=fabricasilla(6.955,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento2fila7=fabricasilla(6.955,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento3fila7=fabricasilla(6.955,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento4fila7=fabricasilla(6.955,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);

asiento1fila9=fabricasilla(8.955,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento2fila9=fabricasilla(8.955,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento3fila9=fabricasilla(8.955,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento4fila9=fabricasilla(8.955,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);

asiento1fila11=fabricasilla(10.455,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento2fila11=fabricasilla(10.455,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento3fila11=fabricasilla(10.455,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento4fila11=fabricasilla(10.455,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);

asiento1fila13=fabricasilla(12.055,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento2fila13=fabricasilla(12.055,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento3fila13=fabricasilla(12.055,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);
asiento4fila13=fabricasilla(12.055,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,0,8);

%asientos posicion respaldo 2
asiento1fila2=fabricasilla(1.905+1.5,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento2fila2=fabricasilla(1.905+1.5,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento3fila2=fabricasilla(1.905+1.5,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento4fila2=fabricasilla(1.905+1.5,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);

asiento1fila4=fabricasilla(3.855+1.15,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento2fila4=fabricasilla(3.855+1.15,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento3fila4=fabricasilla(3.855+1.15,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento4fila4=fabricasilla(3.855+1.15,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);

asiento1fila6=fabricasilla(5.355+1.15,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento2fila6=fabricasilla(5.355+1.15,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento3fila6=fabricasilla(5.355+1.15,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento4fila6=fabricasilla(5.355+1.15,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);

asiento1fila8=fabricasilla(6.955+1.55,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento2fila8=fabricasilla(6.955+1.55,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento3fila8=fabricasilla(6.955+1.55,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento4fila8=fabricasilla(6.955+1.55,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);

asiento1fila10=fabricasilla(8.955+1.15,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento2fila10=fabricasilla(8.955+1.15,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento3fila10=fabricasilla(8.955+1.15,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento4fila10=fabricasilla(8.955+1.15,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);

asiento1fila12=fabricasilla(10.455+1.15,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento2fila12=fabricasilla(10.455+1.15,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento3fila12=fabricasilla(10.455+1.15,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento4fila12=fabricasilla(10.455+1.15,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);

asiento1fila14=fabricasilla(12.055+1.55,0.225+0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento2fila14=fabricasilla(12.055+1.55,0.225+0.45+0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento3fila14=fabricasilla(12.055+1.55,1.805-0.1,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);
asiento4fila14=fabricasilla(12.055+1.55,1.805+0.45-0.05,0.45-0.05,0.45,0.45,0.1,0.05,0.8,2,8);

%asientos cruzados
asientofondo1=fabricasilla(14.11,0.225,0.45-0.05,0.45,0.45,0.1,0.05,0.8,3,8);
asientofondo2=fabricasilla(14.11+0.45,0.225,0.45-0.05,0.45,0.45,0.1,0.05,0.8,3,8);
asientofondo3=fabricasilla(14.11+0.45+0.45,0.225,0.45-0.05,0.45,0.45,0.1,0.05,0.8,3,8);

asientoprincipio1=fabricasilla(1.355,1.805+0.45,0.45-0.05,0.45,0.45,0.1,0.05,0.8,1,8);
asientoprincipio2=fabricasilla(1.355-0.45,1.805+0.45,0.45-0.05,0.45,0.45,0.1,0.05,0.8,1,8);
asientoprincipio3=fabricasilla(1.355-0.45-0.45,1.805+0.45,0.45-0.05,0.45,0.45,0.1,0.05,0.8,1,8);

%armarios de metal
armario1=fabricapared(14.11+0.45,1.805+0.45,1.09,1.35,0.45,2.18,6);
armario2=fabricapared(1.355-0.45,0.225,1.09,1.35,0.45,2.18,6);


%IMP: Aquí se meten todos los objetos creados
obstaculos1=[barra0;barra1;barra2;barra3;barra4;barra5;barra6;barra7;barra8;barra9;barra10;barra11;barra12;barra13;barra14
    asiento1fila1;
    asiento2fila1;
    asiento3fila1;asiento4fila1;asiento1fila3;asiento2fila3;asiento3fila3;asiento4fila3;
    asiento1fila5;asiento2fila5;asiento3fila5;asiento4fila5;asiento1fila7;asiento2fila7;asiento3fila7;asiento4fila7;
    asiento1fila9;asiento2fila9;asiento3fila9;asiento4fila9;asiento1fila11;asiento2fila11;asiento3fila11;asiento4fila11;
    asiento1fila13;asiento2fila13;asiento3fila13;asiento4fila13;
    asiento1fila2;asiento2fila2;asiento3fila2;asiento4fila2;asiento1fila4;asiento2fila4;asiento3fila4;asiento4fila4;
    asiento1fila6;asiento2fila6;asiento3fila6;asiento4fila6;asiento1fila8;asiento2fila8;asiento3fila8;asiento4fila8;
    asiento1fila10;asiento2fila10;asiento3fila10;asiento4fila10;asiento1fila12;asiento2fila12;asiento3fila12;asiento4fila12;
    asiento1fila14;asiento2fila14;asiento3fila14;asiento4fila14;asientofondo1;asientofondo2;asientofondo3;
    asientoprincipio1;asientoprincipio2;asientoprincipio3;
    armario1;armario2];

pintaobstaculo(a1,b1,c1,obstaculos1);

%IMP: Paredes, basicamente son las del vagón, como ves hay muchas lineas
%porque están pintados por tramos en función de si es cristal o pared o lo
%que sea.

% paredes = [x,y,z,Ax,Ay,Az,material,grosor]
paredes1=[0,b1/2,c1/2,10^-9,b1,c1,6,0.005; %pared izda metal
            a1,b1/2,c1/2,10^-9,b1,c1,6,0.05; %pared dcha metal
		
         a1/2,b1,c1/2,a1,10^-9,c1,6,0.05; %pared fondo metal
        7.73,b1,0.45,15.46,10^-9,0.9,6,0.05; %parte de abajo aluminio
        7.73,b1,2.04,15.46,10^-9,0.28,6,0.05; %parte de arriba aluminio
        %parte ventanas y pared de en medio
         1.115,b1,1.4,2.23,10^-9,1,6,0.05;
         2.38,b1,1.4,0.3,10^-9,1,5,0.05;
         2.68,b1,1.4,0.3,10^-9,1,6,0.05;
         2.98,b1,1.4,0.3,10^-9,1,5,0.05;
         3.705,b1,1.4,1.15,10^-9,1,6,0.05;
         4.455,b1,1.4,0.35,10^-9,1,5,0.05;
         5.18,b1,1.4,1.1,10^-9,1,6,0.05;
         5.93,b1,1.4,0.4,10^-9,1,5,0.05;
         
         6.73,b1,1.4,1.2,10^-9,1,6,0.05;
         2.38+5.1,b1,1.4,0.3,10^-9,1,5,0.05;
         2.68+5.1,b1,1.4,0.3,10^-9,1,6,0.05;
         2.98+5.1,b1,1.4,0.3,10^-9,1,5,0.05;
         3.705+5.1,b1,1.4,1.15,10^-9,1,6,0.05;
         4.455+5.1,b1,1.4,0.35,10^-9,1,5,0.05;
         5.18+5.1,b1,1.4,1.1,10^-9,1,6,0.05;
         5.93+5.1,b1,1.4,0.4,10^-9,1,5,0.05;
         
         6.73+5.1,b1,1.4,1.2,10^-9,1,6,0.05;
         2.38+5.1+5.1,b1,1.4,0.3,10^-9,1,5,0.05;
         2.68+5.1+5.1,b1,1.4,0.3,10^-9,1,6,0.05;
         2.98+5.1+5.1,b1,1.4,0.3,10^-9,1,5,0.05;
         14.395,b1,1.4,2.13,10^-9,1,6,0.05;
		
		
         a1/2,0,c1/2,a1,10^-9,c1,6,0.05; %pared frontal metal
		7.73,0,0.45,15.46,10^-9,0.9,6,0.05; %parte de abajo aluminio
        7.73,0,2.04,15.46,10^-9,0.28,6,0.05; %parte de arriba aluminio
        %parte ventanas y pared de en medio
         1.115,0,1.4,2.23,10^-9,1,6,0.05;
         2.38,0,1.4,0.3,10^-9,1,5,0.05;
         2.68,0,1.4,0.3,10^-9,1,6,0.05;
         2.98,0,1.4,0.3,10^-9,1,5,0.05;
         3.705,0,1.4,1.15,10^-9,1,6,0.05;
         4.455,0,1.4,0.35,10^-9,1,5,0.05;
         5.18,0,1.4,1.1,10^-9,1,6,0.05;
         5.93,0,1.4,0.4,10^-9,1,5,0.05;
         
         6.73,0,1.4,1.2,10^-9,1,6,0.05;
         2.38+5.1,0,1.4,0.3,10^-9,1,5,0.05;
         2.68+5.1,0,1.4,0.3,10^-9,1,6,0.05;
         2.98+5.1,0,1.4,0.3,10^-9,1,5,0.05;
         3.705+5.1,0,1.4,1.15,10^-9,1,6,0.05;
         4.455+5.1,0,1.4,0.35,10^-9,1,5,0.05;
         5.18+5.1,0,1.4,1.1,10^-9,1,6,0.05;
         5.93+5.1,0,1.4,0.4,10^-9,1,5,0.05;
         
         6.73+5.1,0,1.4,1.2,10^-9,1,6,0.05;
         2.38+5.1+5.1,0,1.4,0.3,10^-9,1,5,0.05;
         2.68+5.1+5.1,0,1.4,0.3,10^-9,1,6,0.05;
         2.98+5.1+5.1,0,1.4,0.3,10^-9,1,5,0.05;
         14.395,0,1.4,2.13,10^-9,1,6,0.05;
        
        
        a1/2,b1/2,0,a1,b1,10^-9,6,0.05; %suelo metal
		a1/2,b1/2,c1,a1,b1,10^-9,6,0.05]; %techo metal
    
pintaobstaculo(a1,b1,c1,paredes1);

export_scene_obj('vagon_paredes.obj', paredes1);
export_scene_obj('vagon_obstaculos.obj', obstaculos1);




room1=prepararhabitacion(a1,b1,c1,Resx1,Resy1,Resz1,m1,obstaculos1,paredes1);

axis([0 a1 0 b1 0 c1])
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%                  HABITACION 2                    %%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%                     CONEXIONES                   %%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

room=cell(1,1); %cell{1,3} si hay tres habitaciones
room{1}=room1;
%room{2}=room2;
%room{3}=room3;

conexiones=zeros(1,14);

% CONEXIONES [numerohabitacion,x0,y0,z0,Ax,Ay,Az,numerootrahabitacion,.....]
% da las coordenadas relativas de la conexion y tal

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%%%%%%%%                  ANTENAS TX Y RX                 %%%%%%%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


%antenastx=[1,3.01,3.25,0.9,0,pi/90,2*pi-pi/180,0,pi/45,pi,2,inf,1,0,0,0,0,0,0,2400000000,0]; %ojo que theta solo va de 0 a pi como max
antenastx=[1,3,1.24,1.1,0,pi/180,2*pi-pi/180,0,pi/180,pi,5,inf,1,0,0,0,0,0,0,2430000000,0,0,0,0,0,0,0,0,0,0,0]; %ojo que theta solo va de 0 a pi como max
%IMP: plot3 Pinta el punto donde va a ir la antena transmisora, puedes pintar
%tantas como quieras.


%plot3(1,1.24,2,'or'); % primer pto del tx
%plot3(3,1.24,2,'or'); % al inicio
%plot3(7.5,1.24,2,'or'); % en medio

%receptor 1
%plot3(8.1,0.27,0.8,'or');
%plot3(13.2,0.27,0.8,'or');


% 
% Tx
plot3(3, 1.24, 2, '^', ...
    'MarkerSize', 9, ...
    'MarkerEdgeColor', 'r', ...
    'MarkerFaceColor', 'r', ...
    'LineWidth', 1.5);
text(7.5+0.15, 1.24, 2, 'Tx', 'Color', 'r', 'FontSize', 12, 'FontWeight', 'bold');

% % Rx1
% plot3(8.1, 0.27, 0.8, 'x', ...
%     'MarkerSize', 10, ...
%     'Color', 'b', ...
%     'LineWidth', 2);
% text(8.1+0.15, 0.27, 0.8, 'Rx1', 'Color', 'b', 'FontSize', 12, 'FontWeight', 'bold');
% 
% % Rx2
% plot3(13.2, 0.27, 0.8, 'x', ...
%     'MarkerSize', 10, ...
%     'Color', 'b', ...
%     'LineWidth', 2);
% text(13.2+0.15, 0.27, 0.8, 'Rx2', 'Color', 'b', 'FontSize', 12, 'FontWeight', 'bold');
% 
% 


hold on

% Tx
plot(7.5, 1.24, '^', ...
    'MarkerSize', 10, ...
    'MarkerEdgeColor', 'r', ...
    'MarkerFaceColor', 'r', ...
    'LineWidth', 1.5);
text(7.5-0.45, 1.24+0.03, 'Tx', ...
    'Color', 'r', ...
    'FontSize', 13, ...
    'FontWeight', 'bold');

% Rx1
plot(8.1, 0.27, 'x', ...
    'MarkerSize', 11, ...
    'Color', [0 0.45 0.74], ...
    'LineWidth', 2);
text(8.1+0.18, 0.27+0.03, 'Rx1', ...
    'Color', [0 0.45 0.74], ...
    'FontSize', 13, ...
    'FontWeight', 'bold');

% Rx2
plot(13.2, 0.27, 'x', ...
    'MarkerSize', 11, ...
    'Color', [0 0.45 0.74], ...
    'LineWidth', 2);
text(13.2+0.18, 0.27+0.03, 'Rx2', ...
    'Color', [0 0.45 0.74], ...
    'FontSize', 13, ...
    'FontWeight', 'bold');

set(gcf,'Color','w')

%numeroderayos=length(antenastx(5):antenastx(6):antenastx(7))*length(antenastx(8):antenastx(9):antenastx(10)) %numero de rayos
% antenatx [ numerohabitacion, x,y,z,phii,Aphi,phif, tethai,Atheta,thetaf,nrebotes,taumaxima,numerodeantena, esficticiaporrefraccion,thetao,phio,tau0,reflexion0, frecuencia] 20 movidas
antenasrx=zeros(1,8);
rebotesdentrodeobstaculo=0;
guardoparametrosdentroobstaculos=0;
difraccion=0; 
% antenasrx=zeros(1,8); %no pones antena tx y luego ves lo que captaría si pusiesemos omnidireccionales en todos los cubos a la hora de sacar parámetros
%antenasrx=[1,6,5.1,1,0,2*pi,0,2*pi];
%plot3(6.3,1.7,0.7,'xr');
%antenasrx=[3,0.2,4,2.9,0,2*pi,0,pi;1,2.5,2.5,0.95,0,2*pi,0,pi;1,6.5,3.3,0.
%3,0,2*pi,0,pi;2,5.5,2.5,0.95,0,2*pi,0,pi;2,2.5,3.3,0.3,0,2*pi,0,pi;];

%[appendix]{"version":"1.0"}
%---
