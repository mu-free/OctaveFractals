% This function provides a basic template for sliding/sweeping through a range of complex numbers "c"
%  to construct the Julia set for each function z^2+c.  
% The linear spiraling method used here to perturb c could be adapted in any number of ways!
% As is, c gets rotated by dthet and translated radially out by dr*|c| every step.
% The output M can be viewed with movieplayer.m
% A good sample call -
%   [M,coeffs]=slideQuadraticCoeffs(500,15,.25-.15*i,25,.025,.09);
%   movieplayer(M,.25)

function [M,coeffs]=slideQuadraticCoeffs(npix,nits,c,nframes,dthet,dr)
rvals=dr*(0:(nframes-1));
thetavals=dthet*(0:(nframes-1));
M=zeros(npix,npix,nframes);
coeffs=c*(rvals.*exp(i*thetavals));
for ff=1:nframes
M(:,:,ff)=quadraticJulia(npix,nits,coeffs(ff));
end
end
