function [x, n] = FixedPoint(g, x0, p, nmax)

%Initialize Variables

x=0;
n=0;

%Following loop will perfrom the fixed point method until the desired
%amount of iterations is reached

while n < nmax
    
%Iteration counter increases by one

    n=n+1;

%The following performs the fixed point method and also saves the old value
%to check convergence later. Also converts to double precision.

    
    x1 = double(g(x0));
    
%This checks if the desired number of decimal places of convergence is
%acheived

    if abs(x0-x1)<10^(-p)
        
%The following displays the real value of the root in the case that the
%desired convergence has been reached.

        digits(8);
        Root=vpa(real(x1))
        return
    end

    x0 = double(x1);

end

%If it did not converge within nmax the following error message will be
%displayed.

error('Fixed Point method failed to converge')

end