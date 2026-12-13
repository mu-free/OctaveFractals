% Plays a progression of bitmap style frames from a 3d array,
% with space of 'gap' seconds between frames.
% Frames should be stacked vertically front to back.
function movieplayer(movie,gap)

for frame=1:length(movie(1,1,:))
imagesc(movie(:,:,frame));
pause(gap);
end
