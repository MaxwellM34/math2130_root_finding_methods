%create vatriables and functions
syms f(x)
syms x

%Enter the function Evaluted here
f(x)= 50/784.8*x-1+exp(-0.125*x) %(log(x+1)+1-2*x); 

%Enter the initial lower bound here
a = 5;

%Enter the initial upper bound here
b = 15;

%enter the upper error bound here (bisection only)
err = 0.00001;

%enter maximum number of iterations (False Position only) 
%If you want this condition to not matter put infinity or a high number as
%nmax
nmax =15;

%enter desired number of significant figure you want the approximation to
%converge to (False Position Only)
%If you want this condition to not matter put infinity or a high number as
%p

p=3;

% bisection(a,b,f,err);          %remove the "%" at the front of this line to
                                % run bisection.


FalsePosition1(a,b,f,p,nmax);