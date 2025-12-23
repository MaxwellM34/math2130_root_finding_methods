%create vatriables and functions
syms f(x)
syms x

%Enter the function Evaluted here
f(x)= exp(-x)-x %(log(x+1)+1-2*x); 

%Enter the initial lower bound here
a = 0;

%Enter the initial upper bound here
b = 1;

%enter the upper error bound here (bisection only)
err = 0.00001;

%enter maximum number of iterations (False Position only)
nmax = 50;

%enter desired number of significant figure you want the approximation to
%converge to (False Position Only)
p=5;

% bisection(a,b,f,err);          %remove the "%" at the front of this line to
                                % run bisection.


FalsePosition(a,b,f,p,nmax);