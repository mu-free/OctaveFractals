function makegif(movie,timeframe,whichcolormap)
% imwrite needs the frame no. in 4th dim
% (thx forumguy, for imwrite)
% just b&w for now, while using imagesc on escape time matrix
% how to get 3d movie array of escapetimes into 4d i,j,rgb,t array?
%  -srm 9/24/2017
%  HA that wasnt too hard, 
%  sometimes you just have to break down and write for loops in Octave, 
%  no matter how dirty it feels, if lowbrow gets the job done then so be it.
%  -srm 4/12/2023
[l,w,f]=size(movie);
maxit=max(max(movie(:,:,1)));
im=zeros(l,w,3,f);
%Set the colormap
if exist("whichcolormap")
hax=colormap(whichcolormap);
else
hax=colormap(hot);
end
movie=movie*floor(62/maxit)+1;
for ii=1:size(movie,1)
for jj=1:size(movie,2)
for kk=1:size(movie,3)
im(ii,jj,:,kk)=hax(movie(ii,jj,kk),:);
end
end
end
imwrite(im,"animation.gif","DelayTime",timeframe);
end
