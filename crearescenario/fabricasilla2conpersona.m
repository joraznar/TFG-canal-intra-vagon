function silla = fabricasilla2conpersona(x0,y0,z0,Ax,Ay,Az,Apata,hrespaldo,posicionrespaldo,n,hsuelo)

if posicionrespaldo==0
	respaldo=[x0-Ax/2+Apata/2,y0,z0+hrespaldo/2+hsuelo,Apata,Ay,hrespaldo,n];
    persona=fabricapersona(x0,y0,z0-(z0-Az)-Az+hsuelo,1.7,2,4,0,0);
elseif posicionrespaldo==2
	respaldo=[x0+Ax/2-Apata/2,y0,z0+hrespaldo/2+hsuelo,Apata,Ay,hrespaldo,n];
    persona=fabricapersona(x0,y0,z0-(z0-Az)-Az+hsuelo,1.7,2,3,0,0);
elseif posicionrespaldo==1
	respaldo=[x0,y0+Ay/2-Apata,z0+hrespaldo/2+hsuelo,Ax,Apata,hrespaldo,n];
    persona=fabricapersona(x0,y0,z0-(z0-Az)-Az+hsuelo,1.7,2,2,0,0);
elseif posicionrespaldo==3
	respaldo=[x0,y0-Ay/2+Apata,z0+hrespaldo/2+hsuelo,Ax,Apata,hrespaldo,n];
    persona=fabricapersona(x0,y0,z0-(z0-Az)-Az+hsuelo,1.7,2,1,0,0);
end


silla=[x0,y0,z0-Az/2+hsuelo,Ax,Ay,Az,n
      x0+Ax/2-Apata/2,y0+Ay/2-Apata/2,(z0-Az)/2+hsuelo,Apata,Apata,z0-Az,n
      x0+Ax/2-Apata/2,y0-Ay/2+Apata/2,(z0-Az)/2+hsuelo,Apata,Apata,z0-Az,n
      x0-Ax/2+Apata/2,y0+Ay/2-Apata/2,(z0-Az)/2+hsuelo,Apata,Apata,z0-Az,n
      x0-Ax/2+Apata/2,y0-Ay/2+Apata/2,(z0-Az)/2+hsuelo,Apata,Apata,z0-Az,n
      respaldo
      persona];