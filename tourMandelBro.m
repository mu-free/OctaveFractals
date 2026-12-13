function film=tourMandelBro(pixels,stepsize,zoomrate,maxits)

% _pixels_ will be the number of pixels, square, for each image
% _stepsize_ is the unit for each translational motion, it gets scaled by the zoomfactor 
% _zoomrate_ determines what scale to increase the window to
% _maxits_ is how many iterates of z^2+c to use for testing the escape criterion, effectively the level of detail

% Use some default settings if any of the above control parameters aren't defined
if !exist('pixels')
pixels=1000;
end
if !exist('stepsize')
stepsize=.2;
end
if !exist('zoomrate')
zoomrate=.8;
end
if !exist('maxits')
maxits=16;
end

fprintf(['Motion Keys:\n i zoom in, o zoom out \n h left, j down, k up, l right \n s stay, q quit\n']);
unos=ones(pixels,pixels);
refocus=0;
imfocus=0;
zoomfactor=1;
move='s';
counter=0;

while (move~='q')
% move the center and zoom of the frame in the specified manner

switch move 
case 's'
counter=counter+1;
case 'h'
refocus=refocus-stepsize*zoomfactor;
counter=counter+1;
case 'j'
imfocus=imfocus-stepsize*zoomfactor;
counter=counter+1;
case 'k'
imfocus=imfocus+stepsize*zoomfactor;
counter=counter+1;
case 'l'
refocus=refocus+stepsize*zoomfactor;
counter=counter+1;
case 'i'
zoomfactor = zoomfactor*zoomrate;
maxits=maxits+1;
counter=counter+1;
case 'o'
zoomfactor = zoomfactor/zoomrate;
maxits=maxits-1;
counter=counter+1;
end

% construct a frame of the set at the current center and zoom, save and plot it

mesh=linspace(-3*zoomfactor, 3*zoomfactor, pixels);
[re,im]=meshgrid(refocus+mesh,imfocus-mesh);
c=re+i*im;
modc=magnitudes(c);
escapecriterion=(1+sqrt(1+4*modc))/2;
coords=c;
for l=1:maxits
coords=coords.^2+c;
end
pic=(sign(magnitudes(coords)-escapecriterion)==unos);

if counter==1
film=pic;
else
film=[film,pic];
end

imagesc(pic);
colormap(gray);

% read in the motion instructions for the next frame
move=kbhit();

end

film=reshape(film,pixels,pixels,counter);

end 
