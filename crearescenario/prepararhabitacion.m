function room=prepararhabitacion(a,b,c,Resx,Resy,Resz,m,obstaculos,paredes)

% Esta funcion prepara una cell de tamaño 1, donde el primer elemento tiene informacion
% sobre las dimensiones de la habitacion, la resolucion de esta y el material de la que esta hecha, El segundo elemento tiene la informacion
% de los obstaculos, el tercero sobre que hay en las paredes, y el cuarto es la cell de tamaño
% resx*resy*resz con informacion sobre los componentes multitrayecto.

room=cell(1,4);
room{1,1}=[a,b,c,Resx,Resy,Resz,m];
room{1,2}=obstaculos;
room{1,3}=paredes;
room{1,4}=cell(Resx,Resy,Resz);
inicial=zeros(1,12);
for k1=1:Resx
	for k2=1:Resy
		for k3=1:Resz
			room{1,4}{k1,k2,k3}=inicial;
		end
	end
end