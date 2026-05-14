function silla = fabricaasientotrensinpatas(x0,y0,z0,Ax,Ay,Az,Arespalto,hrespaldo,posicionrespaldo,n)
c=1;
if posicionrespaldo==0
	respaldo=[x0-Ax/2+Arespalto/2,y0,z0+hrespaldo/2,Arespalto,Ay,hrespaldo,n];
elseif posicionrespaldo==2
	respaldo=[x0+Ax/2-Arespalto/2,y0,z0+hrespaldo/2,Arespalto,Ay,hrespaldo,n];
elseif posicionrespaldo==1
	respaldo=[x0,y0+Ay/2-Arespalto/2,z0+hrespaldo/2,Ax,Arespalto,hrespaldo,n];
elseif posicionrespaldo==3
	respaldo=[x0,y0-Ay/2+Arespalto/2,z0+hrespaldo/2,Ax,Arespalto,hrespaldo,n];
end

silla=[x0,y0,z0-Az/2,Ax,Ay,Az,n
      respaldo];