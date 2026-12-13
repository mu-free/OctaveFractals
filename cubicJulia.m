% By Devaney p.264-5 the escape criterion |z|>max(|b|,sqrt(|a|+2)) 
%  implies Cab^n(z) -> infty
%  applies to the cubic map Cab(z)=z^3+az+b.
% We can use that criterion to measure "escape time" 
%  as the first iterate n:|Cab^n(z)|>max(|b|,sqrt(|a|+2))
%  and if Cab^n(z) does not reach that modulus by the nits'th iterate,
%  we assume the point z belongs to the filled Julia set.
% Increasing the max # iterations nits will create a more refined approximation of
%  the boundary.

function escapetimes=cubicJulia(npix,nits,a,b)

% Create the grid of initial z values to iterate
gridpts=linspace(-2,2,npix);
[xx,yy]=meshgrid(gridpts,-gridpts);
zvals=xx+i*yy;

% Keep a matrix of escape times, initializing them at a big number "longtime" for ease of updating as we go
longtime=1+nits;
escapetimes=longtime*ones(npix,npix);

% Save the escape radius under a convenient name
escmod=max(norm(b),sqrt(norm(a)+2));

% Find those points that are destined to escape from the get-go, 
%  andset their escape time to 0.
% Not using the "find" command here because it will report the indices as if the matrix was a long row
escapetimes=escapetimes.*(1-(magnitudes(zvals)>escmod));

for ii=1:nits
zvals=zvals.^3+a*zvals+b;
escaped=magnitudes(zvals)>escmod;
currentescaped=ii*escaped+longtime*(1-escaped);
escapetimes=min(currentescaped,escapetimes);
end

end






