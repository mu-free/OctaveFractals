% This function calls on cubicJulia.m to produce the individual frames of an animation.
% The frames will be numeric square matrices of size _npix_ suitable for viewing with imagesc().
% The level of detail on the boundary is increased by increasing _nits_.
% The script will play the frames upon running, but the output _M_ can also be viewed with movieplayer.m.
% The polynomial being iterated is z^3+a*z+b, and you'll provide initial complex values for _a_,_b_
% The script will spiral through a range of a,b at an expansion or contraction ratio _scale_ 
%
% A good example call -
%  [M,coeffs]=slideCubicCoeffs(500,15,i/2,(i-1)/5,20,1.03);
%
function [M,params]=slideCubicCoeffs(npix,nits,a,b,nframes,scale)
ra=scale*exp(.15*i);
rb=scale*exp(.07*i);
M=zeros(npix,npix,nframes);
params=i*ones(nframes,2);
%
for ii=1:nframes
params(ii,:)=[a,b];
M(:,:,ii)=cubicJulia(npix,nits,a,b);
a=ra*a;
b=rb*b;
end
%
for ii=1:nframes
imagesc(M(:,:,ii));
fprintf(['Julia Set for f(z)=z^3+az+b, a=%f, b=%f\n'],a,b);
pause(.25);
end
