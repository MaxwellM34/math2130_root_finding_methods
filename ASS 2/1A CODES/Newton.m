function [x, n] = Newton(f, df, x0, p, nmax)
% Newton's method for finding roots of a function

%Initialize variables

x=0;
n = 0;

%While loop which will perform newtons method until reaching maximum number
%of iterations

while n < nmax 

%Add one to number of iterations

    n = n + 1;
 
%Find new x value using newtons method

    x = x0 - (f(x0)/df(x0));
   
%Update variable and store the previous x value to check if they are
%converging. Also make it double precision so I dont kill the computer.
    
    xOld = double(x0);
    x0 = double(x);

%Check if root has converged to desired "p" number of decimal places

    if (abs(x0-xOld))<10^(-p)
        
%If it has converged, the following will display the root with 8
%significant figures.

        digits(8);
        Root= vpa(x0)
        
        return
    end

    

end

%If it did not converged within nmax the following error message will be
%displayed.

error('Newton''s method failed to converge')