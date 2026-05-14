function silla = fabricasilla(x0,y0,z0,Ax,Ay,Az,Apata,hrespaldo,posicionrespaldo,n)
c=1;
if posicionrespaldo==0
	respaldo=[x0-Ax/2+Apata/2,y0,z0+hrespaldo/2,Apata,Ay,hrespaldo,n];
elseif posicionrespaldo==2
	respaldo=[x0+Ax/2-Apata/2,y0,z0+hrespaldo/2,Apata,Ay,hrespaldo,n];
elseif posicionrespaldo==1
	respaldo=[x0,y0+Ay/2-Apata/2,z0+hrespaldo/2,Ax,Apata,hrespaldo,n];
elseif posicionrespaldo==3
	respaldo=[x0,y0-Ay/2+Apata/2,z0+hrespaldo/2,Ax,Apata,hrespaldo,n];
end

silla=[x0,y0,z0-Az/2,Ax,Ay,Az,n
      x0+Ax/2-Apata/2,y0+Ay/2-Apata/2,(z0-Az)/2,Apata,Apata,z0-Az,n
      x0+Ax/2-Apata/2,y0-Ay/2+Apata/2,(z0-Az)/2,Apata,Apata,z0-Az,n
      x0-Ax/2+Apata/2,y0+Ay/2-Apata/2,(z0-Az)/2,Apata,Apata,z0-Az,n
      x0-Ax/2+Apata/2,y0-Ay/2+Apata/2,(z0-Az)/2,Apata,Apata,z0-Az,n
      respaldo];