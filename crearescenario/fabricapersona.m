function cuerpo = fabricapersona(x0,y0,z0,h,postura,posicion,resolucion,orientacion)

%%%Versión 1.1%%%
%%En esta versión se incluye la posibilidad de de tumbar el cuerpo y
%%ponerlo bocabajo en las posturas configuradas originalmente

%%Si recuerdas poder hacer algo diferente con el codigo del cuerpo humano,
%%busca una versión mas actualizada ;-)


corte1=h*0.285;
corte2=h*0.480;
corte3=h*0.530;
corte4=h*0.818;
corte5=h*0.870;
cortebrazo1=h*0.337;
cortebrazo2=h*0.630;

hpierna=corte1;
hmuslo=corte2-corte1
htorso=corte4-corte2;
hcuello=corte5-corte4;
hcabeza=h-corte5;
hantebrazo=cortebrazo2-cortebrazo1;
hbrazo=corte4-cortebrazo2;

anchopierna=h*0.085
anchobrazo=h*0.05;
anchocabeza=hcabeza*0.55;%/1.618;
anchotorso=h*0.174;
anchocuello=anchocabeza;
profundotorso=h*0.159
profundocabeza=h*0.118;

grosorpiel=h*0.0039;
grosorsangre=h*0.005;
grosorpielz=h*0.003;
grosorsangrez=h*0.004;

if postura==2
z0=z0-hmuslo;
end

n=42; %piel seca


% [posiciones,tamaños,material]
%Cambio de postura

cuerpo=[
      %%Cabeza
      x0,y0,z0+h-hcabeza/2,anchocabeza,profundocabeza,hcabeza,n
      %%Cuello
      x0,y0,z0+corte5-hcuello/2,anchocuello,anchocuello,hcuello,n];
%%Depie  
if postura==1
    
cuerpo=[cuerpo
    
      %%Torso
      x0,y0,z0+corte4-htorso/2,anchotorso,profundotorso,htorso,n
      %%Muslos
      x0+anchotorso/2-anchopierna/2,y0,z0+corte2-hmuslo/2,anchopierna,anchopierna,hmuslo,n
      x0-anchotorso/2+anchopierna/2,y0,z0+corte2-hmuslo/2,anchopierna,anchopierna,hmuslo,n
      %%Pierna
      x0+anchotorso/2-anchopierna/2,y0,z0+corte1-hpierna/2,anchopierna,anchopierna,hpierna,n
      x0-anchotorso/2+anchopierna/2,y0,z0+corte1-hpierna/2,anchopierna,anchopierna,hpierna,n
      %%Brazo
      x0+anchotorso/2+anchobrazo/2,y0,z0+corte4-hbrazo/2,anchobrazo,anchobrazo,hbrazo,n
      x0-anchotorso/2-anchobrazo/2,y0,z0+corte4-hbrazo/2,anchobrazo,anchobrazo,hbrazo,n
      %%Antebrazo
      x0+anchotorso/2+anchobrazo/2,y0,z0+cortebrazo2-hantebrazo/2,anchobrazo,anchobrazo,hantebrazo,n
      x0-anchotorso/2-anchobrazo/2,y0,z0+cortebrazo2-hantebrazo/2,anchobrazo,anchobrazo,hantebrazo,n
      ]
end

%%Sentado
if postura==2
    
    cuerpo=[cuerpo
      %%Torso
      x0,y0,z0+corte4-htorso/2-anchopierna/4,anchotorso,profundotorso,htorso+anchopierna/2,n
      %%Muslos
      x0+anchotorso/2-anchopierna/2,y0+hmuslo/2+profundotorso/2+anchopierna/4,z0+corte2,anchopierna,hmuslo+anchopierna/2,anchopierna,n
      x0-anchotorso/2+anchopierna/2,y0+hmuslo/2+profundotorso/2+anchopierna/4,z0+corte2,anchopierna,hmuslo+anchopierna/2,anchopierna,n
      %%Pierna
      x0+anchotorso/2-anchopierna/2,y0+hmuslo+profundotorso/2,z0+corte2-hpierna/2-anchopierna/4,anchopierna,anchopierna,hpierna-anchopierna/2,n
      x0-anchotorso/2+anchopierna/2,y0+hmuslo+profundotorso/2,z0+corte2-hpierna/2-anchopierna/4,anchopierna,anchopierna,hpierna-anchopierna/2,n
      %%Brazo
      x0+anchotorso/2+anchobrazo/2,y0,z0+corte4-hbrazo/2-anchobrazo/4,anchobrazo,anchobrazo,hbrazo+anchobrazo/2,n
      x0-anchotorso/2-anchobrazo/2,y0,z0+corte4-hbrazo/2-anchobrazo/4,anchobrazo,anchobrazo,hbrazo+anchobrazo/2,n
      %%Antebrazo
      x0+anchotorso/2+anchobrazo/2,y0+hantebrazo/2+anchobrazo/4,z0+cortebrazo2,anchobrazo,hantebrazo-anchobrazo/2,anchobrazo,n
      x0-anchotorso/2-anchobrazo/2,y0+hantebrazo/2+anchobrazo/4,z0+cortebrazo2,anchobrazo,hantebrazo-anchobrazo/2,anchobrazo,n
      ]
end

%%Piel+huesos
if resolucion > 0
    n=13; %Hueso anular
    largocostilla=h*0.15;
    anchocostilla=profundotorso*0.05;
    anchocolumna=h*0.055;
    anchohuesopierna=h*0.025;
    anchohuesobrazo=h*0.018;
    hpelvis=h*0.11;
    anchopelvis=profundotorso*0.05;
    largopelvis=h*0.15;
    
    cuerpo=[cuerpo
        %Columna
      x0,y0-profundotorso/2+anchocolumna/2+anchocostilla,z0+corte4-htorso/2,anchocolumna,anchocolumna,htorso,n
      
      %Clavicula
      x0,y0,z0+corte4-anchocostilla,anchotorso+anchobrazo,anchocostilla,anchocostilla,n
      
      %Costillas espalda
      %x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2*(1/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2*(2/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2*(3/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2*(4/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2*(5/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2*(6/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2*(7/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2*(8/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2*(9/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0-largocostilla/2+anchocostilla/2,z0+corte4-htorso/2-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      %Costillas izquierda
      %x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2*(1/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2*(2/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2*(3/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2*(4/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2*(5/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2*(6/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2*(7/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2*(8/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2*(9/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0-largocostilla/2+anchocostilla/2,y0,z0+corte4-htorso/2-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      %Costillas derecha
      %x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-profundotorso*0.05,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2*(1/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2*(2/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2*(3/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2*(4/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2*(5/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2*(6/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2*(7/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2*(8/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2*(9/10)-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      x0+largocostilla/2-anchocostilla/2,y0,z0+corte4-htorso/2-anchocostilla,anchocostilla,largocostilla,anchocostilla,n
      
      %Frontal costillas
      %x0,y0+largocostilla/2-anchocostilla/2,z0+corte4-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(1/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(2/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(3/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(4/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      x0,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(5/10)-anchocostilla,largocostilla,anchocostilla,anchocostilla,n
      
      %x0-largocostilla/2+anchotorso/2*(5/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(5/10)-anchocostilla,largocostilla/2*(5/6),anchocostilla,anchocostilla,n
      x0-largocostilla/2+anchotorso/2*(4/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(6/10)-anchocostilla,largocostilla/2*(4/6),anchocostilla,anchocostilla,n
      x0-largocostilla/2+anchotorso/2*(3/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(7/10)-anchocostilla,largocostilla/2*(3/6),anchocostilla,anchocostilla,n
      x0-largocostilla/2+anchotorso/2*(2/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(8/10)-anchocostilla,largocostilla/2*(2/6),anchocostilla,anchocostilla,n
      x0-largocostilla/2+anchotorso/2*(1/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(9/10)-anchocostilla,largocostilla/2*(1/6),anchocostilla,anchocostilla,n
      x0-largocostilla/2+anchotorso/2*(1/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2-anchocostilla,largocostilla/2*(1/6),anchocostilla,anchocostilla,n
      
      %x0+largocostilla/2-anchotorso/2*(5/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(5/10)-anchocostilla,largocostilla/2*(5/6),anchocostilla,anchocostilla,n
      x0+largocostilla/2-anchotorso/2*(4/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(6/10)-anchocostilla,largocostilla/2*(4/6),anchocostilla,anchocostilla,n
      x0+largocostilla/2-anchotorso/2*(3/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(7/10)-anchocostilla,largocostilla/2*(3/6),anchocostilla,anchocostilla,n
      x0+largocostilla/2-anchotorso/2*(2/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(8/10)-anchocostilla,largocostilla/2*(2/6),anchocostilla,anchocostilla,n
      x0+largocostilla/2-anchotorso/2*(1/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(9/10)-anchocostilla,largocostilla/2*(1/6),anchocostilla,anchocostilla,n
       x0+largocostilla/2-anchotorso/2*(1/6)/2,y0+largocostilla/2-anchocostilla/2,z0+corte4-htorso/2*(9/10)-anchocostilla,largocostilla/2*(1/6),anchocostilla,anchocostilla,n
      
      %Calabera
      x0,y0,z0+h-hcabeza/2,anchocabeza*0.9,profundocabeza*0.9,hcabeza*0.9,n
      
      %Cuello
      x0,y0,z0+corte5-hcuello/2,anchocolumna,anchocolumna,hcuello,n
      
      %Pelvis
      x0,y0-largopelvis/2+anchopelvis/2,z0+corte3+anchocostilla,largopelvis,anchopelvis,hpelvis,n
      x0-largopelvis/2+anchopelvis/2,y0,z0+corte3+anchocostilla,anchopelvis,largopelvis,hpelvis,n
      x0+largopelvis/2-anchopelvis/2,y0,z0+corte3+anchocostilla,anchopelvis,largopelvis,hpelvis,n
      
       ];
      %Depie
      if postura==1
          cuerpo=[cuerpo
      cuerpo(4,1),cuerpo(4,2),cuerpo(4,3),anchohuesopierna,anchohuesopierna,cuerpo(4,6),n
      cuerpo(5,1),cuerpo(5,2),cuerpo(5,3),anchohuesopierna,anchohuesopierna,cuerpo(5,6),n
      cuerpo(6,1),cuerpo(6,2),cuerpo(6,3),anchohuesopierna,anchohuesopierna,cuerpo(6,6),n
      cuerpo(7,1),cuerpo(7,2),cuerpo(7,3),anchohuesopierna,anchohuesopierna,cuerpo(7,6),n
      cuerpo(8,1),cuerpo(8,2),cuerpo(8,3)-anchocostilla/2,anchohuesobrazo,anchohuesobrazo,cuerpo(8,6)-anchocostilla,n
      cuerpo(9,1),cuerpo(9,2),cuerpo(9,3)-anchocostilla/2,anchohuesobrazo,anchohuesobrazo,cuerpo(9,6)-anchocostilla,n
      cuerpo(10,1),cuerpo(10,2),cuerpo(10,3),anchohuesobrazo,anchohuesobrazo,cuerpo(10,6),n
      cuerpo(11,1),cuerpo(11,2),cuerpo(11,3),anchohuesobrazo,anchohuesobrazo,cuerpo(11,6),n
      ];
  
      %Sentado
      end
      if postura==2
          cuerpo=[cuerpo
      cuerpo(4,1),cuerpo(4,2)-anchopierna/4,cuerpo(4,3),anchohuesopierna,cuerpo(4,5)-anchopierna/2,anchohuesopierna,n
      cuerpo(5,1),cuerpo(5,2)-anchopierna/4,cuerpo(5,3),anchohuesopierna,cuerpo(5,5)-anchopierna/2,anchohuesopierna,n
      cuerpo(6,1),cuerpo(6,2),cuerpo(6,3)+anchopierna/4,anchohuesopierna,anchohuesopierna,cuerpo(6,6)+anchopierna/2,n
      cuerpo(7,1),cuerpo(7,2),cuerpo(7,3)+anchopierna/4,anchohuesopierna,anchohuesopierna,cuerpo(7,6)+anchopierna/2,n
      cuerpo(8,1),cuerpo(8,2),cuerpo(8,3)-anchocostilla/2+anchobrazo/4,anchohuesobrazo,anchohuesobrazo,cuerpo(8,6)-anchocostilla-anchobrazo/2,n
      cuerpo(9,1),cuerpo(9,2),cuerpo(9,3)-anchocostilla/2+anchobrazo/4,anchohuesobrazo,anchohuesobrazo,cuerpo(9,6)-anchocostilla-anchobrazo/2,n
      cuerpo(10,1),cuerpo(10,2)-anchobrazo/4,cuerpo(10,3),anchohuesobrazo,cuerpo(10,5)+anchobrazo/2,anchohuesobrazo,n
      cuerpo(11,1),cuerpo(11,2)-anchobrazo/4,cuerpo(11,3),anchohuesobrazo,cuerpo(11,5)+anchobrazo/2,anchohuesobrazo,n
      ];
      
      end
     
      %%Piel+huesos+sangre+musculo
if resolucion > 1
    n=11; %Sangre
    n1=39;  %Musculo
    grosorpielcabeza=h*0.002;
    grosorsangrecabeza=h*0.0025;
    
    cuerpo=[cuerpo
    %capas torso
    x0,y0,z0+corte4-htorso/2,anchotorso-grosorpiel,profundotorso-grosorpiel,htorso-grosorpielz,n
    x0,y0,z0+corte4-htorso/2,anchotorso-grosorpiel-grosorsangre,profundotorso-grosorpiel-grosorsangre,htorso-grosorpielz-grosorsangrez,n1
    %capas cabeza
    x0,y0,z0+h-hcabeza/2,anchocabeza-grosorpielcabeza,profundocabeza-grosorpielcabeza,hcabeza-grosorpielcabeza,n
    x0,y0,z0+h-hcabeza/2,anchocabeza-grosorpielcabeza-grosorsangrecabeza,profundocabeza-grosorpielcabeza-grosorsangrecabeza,hcabeza-grosorpielcabeza-grosorsangrecabeza,n1
    %capas muslos
    cuerpo(4,1),cuerpo(4,2),cuerpo(4,3),cuerpo(4,4)-grosorpiel,cuerpo(4,5)-grosorpiel,cuerpo(4,6)-grosorpiel,n
    cuerpo(4,1),cuerpo(4,2),cuerpo(4,3),cuerpo(4,4)-grosorpiel-grosorsangre,cuerpo(4,5)-grosorpiel-grosorsangre,cuerpo(4,6)-grosorpielz-grosorsangre,n1
    cuerpo(5,1),cuerpo(5,2),cuerpo(5,3),cuerpo(5,4)-grosorpiel,cuerpo(5,5)-grosorpiel,cuerpo(5,6)-grosorpiel,n
    cuerpo(5,1),cuerpo(5,2),cuerpo(5,3),cuerpo(5,4)-grosorpiel-grosorsangre,cuerpo(5,5)-grosorpiel-grosorsangre,cuerpo(5,6)-grosorpiel-grosorsangre,n1
    %capas piernas
    cuerpo(6,1),cuerpo(6,2),cuerpo(6,3),cuerpo(6,4)-grosorpiel,cuerpo(6,5)-grosorpiel,cuerpo(6,6)-grosorpiel,n
    cuerpo(6,1),cuerpo(6,2),cuerpo(6,3),cuerpo(6,4)-grosorpiel-grosorsangre,cuerpo(6,5)-grosorpiel-grosorsangre,cuerpo(6,6)-grosorpiel-grosorsangre,n1
    cuerpo(7,1),cuerpo(7,2),cuerpo(7,3),cuerpo(7,4)-grosorpiel,cuerpo(7,5)-grosorpiel,cuerpo(7,6)-grosorpiel,n
    cuerpo(7,1),cuerpo(7,2),cuerpo(7,3),cuerpo(7,4)-grosorpiel-grosorsangre,cuerpo(7,5)-grosorpiel-grosorsangre,cuerpo(7,6)-grosorpiel-grosorsangre,n1
    %capas brazos
    cuerpo(8,1),cuerpo(8,2),cuerpo(8,3),cuerpo(8,4)-grosorpiel,cuerpo(8,5)-grosorpiel,cuerpo(8,6)-grosorpiel,n
    cuerpo(8,1),cuerpo(8,2),cuerpo(8,3),cuerpo(8,4)-grosorpiel-grosorsangre,cuerpo(8,5)-grosorpiel-grosorsangre,cuerpo(8,6)-grosorpiel-grosorsangre,n1
    cuerpo(9,1),cuerpo(9,2),cuerpo(9,3),cuerpo(9,4)-grosorpiel,cuerpo(9,5)-grosorpiel,cuerpo(9,6)-grosorpiel,n
    cuerpo(9,1),cuerpo(9,2),cuerpo(9,3),cuerpo(9,4)-grosorpiel-grosorsangre,cuerpo(9,5)-grosorpiel-grosorsangre,cuerpo(9,6)-grosorpiel-grosorsangre,n1
    %capas antebrazos
    cuerpo(10,1),cuerpo(10,2),cuerpo(10,3),cuerpo(10,4)-grosorpiel,cuerpo(10,5)-grosorpiel,cuerpo(10,6)-grosorpiel,n
    cuerpo(10,1),cuerpo(10,2),cuerpo(10,3),cuerpo(10,4)-grosorpiel-grosorsangre,cuerpo(10,5)-grosorpiel-grosorsangre,cuerpo(10,6)-grosorpiel-grosorsangre,n1
    cuerpo(11,1),cuerpo(11,2),cuerpo(11,3),cuerpo(11,4)-grosorpiel,cuerpo(11,5)-grosorpiel,cuerpo(11,6)-grosorpiel,n
    cuerpo(11,1),cuerpo(11,2),cuerpo(11,3),cuerpo(11,4)-grosorpiel-grosorsangre,cuerpo(11,5)-grosorpiel-grosorsangre,cuerpo(11,6)-grosorpiel-grosorsangre,n1
    ];
    
    
    %%Piel+huesos+sangre+musculo+organos
if resolucion > 2
    anchocorazon=h*0.044;
    profundopulmon=largocostilla-profundotorso*0.1;
    anchopulmon=largocostilla/2-anchocorazon/2
    altopulmon=htorso/2*(5/10);
    profundocolon=largopelvis*0.25;
    anchocolon=largopelvis-anchopelvis*2;
    profundointestino=largopelvis*0.15;
    anchointestino=anchocolon-profundocolon;
    hintestino=htorso/2*0.8-profundocolon;
    hhigado=-altopulmon-2*anchocostilla-(-3*htorso/4+hintestino/2+profundocolon);
    cuerpo=[cuerpo
    %%Corazon
    x0,y0+profundotorso/2-anchocostilla-anchocorazon/2,z0+corte4-htorso/2*(4/10),anchocorazon,anchocorazon,anchocorazon,32
    
    %%Pulmones
    x0+largocostilla/2-anchopulmon/2-anchocostilla,y0,z0+corte4-altopulmon/2-2*anchocostilla,anchopulmon,profundopulmon,altopulmon,38
    x0-largocostilla/2+anchopulmon/2+anchocostilla,y0,z0+corte4-altopulmon/2-2*anchocostilla,anchopulmon,profundopulmon,altopulmon,38
    
    %%Cerebro
    x0,y0,z0+h-hcabeza/2+hcabeza*0.8/4,anchocabeza*0.8,profundocabeza*0.8,hcabeza*0.8/2,18
    
    %%Higado
    x0+anchocolon/4,y0+largopelvis/2-profundocolon/2-anchocostilla,z0+corte4-3*htorso/4+hintestino/2+hhigado/2+profundocolon,anchocolon/2,profundocolon,hhigado,36
    x0-anchocolon/4,y0+largopelvis/2-profundocolon/2-anchocostilla,z0+corte4-3*htorso/4+hintestino/2+3*hhigado/4+profundocolon,anchocolon/2,profundocolon,hhigado/2,36
    
    %%Intestino
    x0,y0+largopelvis/2-profundocolon/2,z0+corte4-3*htorso/4,anchointestino,profundointestino,hintestino,44
    
    %%Colon
    x0,y0+largopelvis/2-profundocolon/2,z0+corte4-3*htorso/4+hintestino/2+profundocolon/2,anchocolon,profundocolon,profundocolon,24
    x0+anchointestino/2+profundocolon/2,y0+largopelvis/2-profundocolon/2,z0+corte4-3*htorso/4,profundocolon,profundocolon,anchocolon,24
    x0-anchointestino/2-profundocolon/2,y0+largopelvis/2-profundocolon/2,z0+corte4-3*htorso/4,profundocolon,profundocolon,anchocolon,24
    x0-anchocolon/4,y0+largopelvis/2-profundocolon/2,z0+corte4-3*htorso/4-hintestino/2-profundocolon/2,anchocolon/2,profundocolon,profundocolon,24
    
    %%Estomago
    x0-anchocolon/4,y0+largopelvis/2-profundocolon/2-anchocostilla,z0+corte4-3*htorso/4+hintestino/2+hhigado/4+profundocolon,anchocolon/2,profundocolon,hhigado/2,46
    
    %%Ojos
     
     %x0-anchocostilla/2+anchotorso/2*(5/6)/2,y0+anchocostilla/2-profundotorso*0.05/2,z0+corte4-htorso/2*(5/10)-profundotorso*0.05,anchocostilla/2*(5/6),profundotorso*0.05,profundotorso*0.05,n
    
    ];

end
end
end


%Cambio de posicion

matrizcambio=cuerpo;
matrizcambio(:,1)=cuerpo(:,1)-x0;
matrizcambio(:,2)=cuerpo(:,2)-y0;
matrizcambio(:,3)=cuerpo(:,3)-z0;

matrizvir=zeros(size(cuerpo));
matrizvir(:,1)=x0;
matrizvir(:,2)=y0;
matrizvir(:,3)=z0;


if posicion==2
   cuerpo=matrizvir-matrizcambio
   cuerpo(:,3)=matrizvir(:,3)+matrizcambio(:,3);
   cuerpo(:,4)=-cuerpo(:,4);
   cuerpo(:,5)=-cuerpo(:,5);
   cuerpo(:,6)=-cuerpo(:,6);
   cuerpo(:,7)=-cuerpo(:,7);
end

if posicion==3
  cuerpo(:,1)=matrizvir(:,1)-matrizcambio(:,2);
  cuerpo(:,2)=matrizvir(:,2)+matrizcambio(:,1);
  cuerpo(:,4)=matrizcambio(:,5);
  cuerpo(:,5)=matrizcambio(:,4); 
end

if posicion==4
  cuerpo(:,1)=matrizvir(:,1)+matrizcambio(:,2);
  cuerpo(:,2)=matrizvir(:,2)-matrizcambio(:,1);
  cuerpo(:,4)=matrizcambio(:,5);
  cuerpo(:,5)=matrizcambio(:,4); 
    
end

%%Tumbado o depie

matrizcambio=cuerpo;
matrizcambio(:,1)=cuerpo(:,1)-x0;
matrizcambio(:,2)=cuerpo(:,2)-y0;
matrizcambio(:,3)=cuerpo(:,3)-z0;

if orientacion==1
  cuerpo(:,1)=matrizcambio(:,3)+x0;
  cuerpo(:,2)=matrizcambio(:,2)+y0;
  cuerpo(:,3)=matrizcambio(:,1)+z0;
  cuerpo(:,4)=matrizcambio(:,6);
  cuerpo(:,5)=matrizcambio(:,5);
  cuerpo(:,6)=matrizcambio(:,4);
end

if orientacion==2
  cuerpo(:,1)=-matrizcambio(:,3)+x0;
  cuerpo(:,2)=-matrizcambio(:,2)+y0;
  cuerpo(:,3)=-matrizcambio(:,1)+z0;
  cuerpo(:,4)=-matrizcambio(:,6);
  cuerpo(:,5)=-matrizcambio(:,5);
  cuerpo(:,6)=-matrizcambio(:,4);
end

if orientacion==3
  cuerpo(:,1)=matrizcambio(:,1)+x0;
  cuerpo(:,2)=matrizcambio(:,3)+y0;
  cuerpo(:,3)=matrizcambio(:,2)+z0;
  cuerpo(:,4)=matrizcambio(:,4);
  cuerpo(:,5)=matrizcambio(:,6);
  cuerpo(:,6)=matrizcambio(:,5);
end

if orientacion==4
  cuerpo(:,1)=-matrizcambio(:,1)+x0;
  cuerpo(:,2)=-matrizcambio(:,3)+y0;
  cuerpo(:,3)=-matrizcambio(:,2)+z0;
  cuerpo(:,4)=-matrizcambio(:,4);
  cuerpo(:,5)=-matrizcambio(:,6);
  cuerpo(:,6)=-matrizcambio(:,5);
end

if orientacion==5
  cuerpo(:,1)=-matrizcambio(:,1)+x0;
  cuerpo(:,2)=-matrizcambio(:,2)+y0;
  cuerpo(:,3)=-matrizcambio(:,3)+z0+h;
  cuerpo(:,4)=-matrizcambio(:,4);
  cuerpo(:,5)=-matrizcambio(:,5);
  cuerpo(:,6)=-matrizcambio(:,6);
end

