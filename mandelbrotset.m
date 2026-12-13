% The goal of this script is to be more efficient in computing the Mandelbrot set;
%  in particular not to keep iterating points once they've already been determined to have escaped
% The output image is a simple 0/1 matrix representing the filled Mandelbrot set on [-2.25,.75]x[-1.5,1.5]i 
% It can be viewed as an image in Octave with imagesc().

function [image,time]=mandelbrotset(npix,nits)

xaxisgrid=linspace(-2.25,.75,npix);
yaxisgrid=linspace(-1.5,1.5,npix);
[xx,yy]=meshgrid(xaxisgrid,yaxisgrid);
parametercvalues=xx+i*yy;
escapecriteria=(1+sqrt(1+4*abs(parametercvalues)))/2;
orbitcoords=parametercvalues;
tic()
for nn=1:nits
stillgoingindex=find(orbitcoords~=0);
orbitcoords(stillgoingindex)=orbitcoords(stillgoingindex).^2+parametercvalues(stillgoingindex);
escaped=abs(orbitcoords(stillgoingindex))>escapecriteria(stillgoingindex);
orbitcoords(stillgoingindex)=orbitcoords(stillgoingindex).*(~escaped);
end
time=toc();
image=orbitcoords~=0;

% AT some point I want to put a grid/axes on top of the image in blue lines, so you can see the actual coordinates
%  in the complex plane
% oneunit=npix/3;
% gridlines=ceil([.25,.5,.75,1,1.25,1.5,1.75,2,2.25,2.5,2.75]*oneunit);
% image(gridlines,:)=1;
% image(:,gridlines)=1;

end
