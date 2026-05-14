a1=15.46; %largo en x
b1=2.48; %ancho en y
c1=2.18; %alto en z
Resx1=ceil(a1/0.10); %resoluciones
Resy1=ceil(b1/0.10);
Resz1=ceil(c1/0.10);
numhabitaciones=1;

for xfija=1:Resx1
c=1;
for b=1:numhabitaciones
for a=1:Resz1
    
    load(sprintf('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion1/ResultadosCODIGO1/GuardoParametros/Habitacion1/PotenciadBRX%d.mat', a));
      
    %load(sprintf('Habitacion%d/PotenciadBRX%d.mat',numhabitaciones,a));
    Plano=PotenciadBRX{1,1};
    potencia1(c,:)=Plano(xfija,:);
    %potencia3(:,c)=PotenciadBRX{1,1}(:,37);
c=c+1;

end
end
save(sprintf('/Users/jorgeaznar/Desktop/TFG/SIMULACIONES Q/Terminadas_sin_personas/Resultados_Simulacion1/ResultadosCODIGO1/GuardoParametros/Habitacion1/PotenciadBRZ%d.mat', xfija), 'potencia1');
end
%save('PotenciadBRY13.mat','potencia1');
%save('PotenciadBRY25.mat','potencia2');
%save('PotenciadBRY37.mat','potencia3');