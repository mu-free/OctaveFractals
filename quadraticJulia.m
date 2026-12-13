% This function stores a matrix of escape times (including non-escaped after the final iteration)
%  for points identified with the square [-2,2]x[-2i,2i] in the complex plane.
%  Viewed with imagesc(), this provides a nice visual of the filled Julia set.
%
% By Devaney p.228-9 the escape criterion |z|>max(|c|,2) implies Qc^n(z) -> infty applies to the quadratic map Qc(z)=z^2+c.
%  This criterion permits to identify the "escape time" with the first iterate n:|Qc^n(z)|>max(|c|,2),
%  and conversely, if Qc^n(z) does not reach that modulus by a sufficiently large n it is increasingly
%  likely to belong to the filled Julia set.
%  Increasing the max # iterations _nits_ will create a more refined approximation of the boundary.

function escapetimes=quadraticJulia(npix,nits,c)

% Create the grid of initial z values to iterate
gridpts=linspace(-2,2,npix);
[xx,yy]=meshgrid(gridpts,-gridpts);
zvals=xx+i*yy;

% Keep a matrix of escape times, initializing them at a big number "longtime" for ease of updating as we go
longtime=1+nits;
escapetimes=longtime*ones(npix,npix);

% Save the escape radius under a convenient name
escmod=max(norm(c),2);

% Find those points that are destined to escape from the get-go, 
%  andset their escape time to 0.
% Not using the "find" command here because it will report the indices as if the matrix was a long row
escapetimes=escapetimes.*(1-(magnitudes(zvals)>escmod));

for ii=1:nits
zvals=zvals.^2+c;
escaped=magnitudes(zvals)>escmod;
currentescaped=ii*escaped+longtime*(1-escaped);
escapetimes=min(currentescaped,escapetimes);
end

end






