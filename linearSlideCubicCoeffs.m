% This function builds a movie of evolving Julia sets as the coefficients of 
%  the polynomial z^3+a*z+b are adjusted along a linear trajectory specified by the inputs
%  _rea,ima,reb,imb_ specifying real and imaginary parts of the initial values for a and b
%  and _reav,imav,rebv,imbv_ specifying "velocity" paramters, or in other words the constant step
%  that will be added to each coefficient a and b to evolve the resulting Julia set from one frame to the next.
%
% A reasonable sample call:
%  octave:1> movie=linearSlideCubicCoeffs(-1,.1,.1,.1,.03,.04,-.04,.03,600,16,22);
%  octave:2> movieplayer(movie,.5)

function movie=linearSlideCubicCoeffs(rea,ima,reb,imb,reav,imav,rebv,imbv,npix,maxits,frames);

a=rea+i*ima;
b=reb+i*imb;
mesh=linspace(-.5,1.5,npix);
[regrid imgrid]=meshgrid(mesh);
for frame=1:frames
%Update the coefficients and the known escape radius
a=a+reav+i*imav;
b=b+rebv+i*imbv;
escaperadius=max(norm(b),sqrt(norm(a)+2));
%Reset the grid of initial points and the image-matrix of escape times
grid=regrid-i*imgrid;
escapetimes=3*maxits*ones(npix);
%Now iterate and store the results
for n=1:maxits
grid=grid.^3+a*grid+b;
escaped=magnitudes(grid)>escaperadius;
escapetimes=min(escapetimes,n*escaped+3*maxits*(1-escaped));
end
movie(:,:,frame)=escapetimes;
end
