# OctaveFractals
Some Octave/Matlab scripts for exploring Julia sets for quadratic and cubic polynomials, creating takeaway animated .gifs, and an interactive tour of the Mandelbrot set.
Currently these functions have 3 main uses -
- **mandelbrotset.m** produces a matrix representing a rectangle of the complex plane containing the Mandelbrot set.  The idea is that
  is somewhat more efficient than total brute force by ignoring points after they pass the escape radius.  It could be used to
  produce a large scale very high resolution image of the Mandelbrot set.  
- **tourMandelBro.m** launches an interactive plot session where you can pan left,right,up,down and zoom in/out of the Mandelbrot set.
  It will also output the individual frames of your tour as a 3D movie-matrix that can be viewed in Octave with **movieplayer.m**
  or exported with **makegif.m**.
- The remaining functions are used to produce Julia sets and animations illustrating their evolution with changing coefficients
  in the polynomial being iterated.  Specifically, **quadraticJulia.m** iterates z^2+c for a chosen complex number c,
  and **cubicJulia.m** iterates z^3+a*z+b for chosen coefficients a,b.  These two scripts **quadraticJulia.m** and **cubicJulia.m**
  each produce a single Julia set image-matrix for a single specified polynomial, whereas **linearSlideCubicCoeffs.m**,
  **slideCubicCoeffs.m**, and **slideQuadraticCoeffs.m** are intended to automate the process of choosing a path of incrementally
  changing coefficients (for either c or a,b), generating the Julia set for each, and storing all the image-matrices
  in a 3D array to be viewed as an animated movie.  The script **movieplayer.m** will play such a 3D movie-matrix directly
  in Octave using the built in plotting, and the script **makegif.m** will actually convert a movie-matrix into a reasonably
  small .gif animation for portability and showing off around town.  For both of these, the first input is the movie-matrix
  and the second input is the time to hold each frame, in seconds.
