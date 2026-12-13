% returns a matrix of magnitudes from a matrix of complex numbers

function magnitudes=magnitudes(matrix)
magnitudes=sqrt(matrix.*(transpose(matrix')));