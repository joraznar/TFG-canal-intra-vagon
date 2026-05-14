function pintaobstaculo(a,b,c,obstaculo)

for i=1:length(obstaculo(:,1))
	x0=obstaculo(i,1);
	y0=obstaculo(i,2);
	z0=obstaculo(i,3);
	Ax=obstaculo(i,4);
	Ay=obstaculo(i,5);
	Az=obstaculo(i,6);
	X=[x0-Ax/2,x0+Ax/2,x0+Ax/2,x0-Ax/2,x0-Ax/2,x0-Ax/2,x0+Ax/2,x0+Ax/2,x0+Ax/2,x0+Ax/2,x0+Ax/2,x0+Ax/2,x0-Ax/2,x0-Ax/2,x0-Ax/2,x0-Ax/2];
	Y=[y0-Ay/2,y0-Ay/2,y0+Ay/2,y0+Ay/2,y0-Ay/2,y0-Ay/2,y0-Ay/2,y0-Ay/2,y0-Ay/2,y0+Ay/2,y0+Ay/2,y0+Ay/2,y0+Ay/2,y0+Ay/2,y0+Ay/2,y0-Ay/2];
	Z=[z0-Az/2,z0-Az/2,z0-Az/2,z0-Az/2,z0-Az/2,z0+Az/2,z0+Az/2,z0-Az/2,z0+Az/2,z0+Az/2,z0-Az/2,z0+Az/2,z0+Az/2,z0-Az/2,z0+Az/2,z0+Az/2];
	plot3(X,Y,Z);
	hold on
end
axis([0,a,0,b,0,c])
axis equal