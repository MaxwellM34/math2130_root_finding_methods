function [x, fx, n] = Secant(f, x0, x1, p, nmax)


% Initialize variables

n = 0;
x=0;

% Loop until tolerance is reached or maximum iterations are exceeded

while  n < nmax

% Calculate the next estimate using the secant method

%Find f(x) of guesses
    fx0 = f(x0);
    fx1 = f(x1);

%Find the next guess using the secant method

    x = x1 - (fx1*(x1 - x0))/(fx1 - fx0);

%Convert values to double precision so I don't blow up the computer

    x=double(x);
    fx = double(f(x));

% Update variables (replace x0 with x1 and x1 with new guess) and their
% repective f(x)

    x0 = x1;
    fx0 = fx1;
    x1 = x;
    fx1 = fx;
  
%Check if the root has converged to desired precision
    
    if abs(x0-x1)<10^(-p)
        
%If it has converged display the root. The following makes sure it gives
%exactly 8 significant figures
      
        digits(8);
        Root=vpa(x)
        return
    end

% Increment the iteration counter
    
    n = n + 1;

end

%If maximum iterations are exceeded, display a warning

if n == nmax
    warning('Maximum number of iterations exceeded.');
end

end