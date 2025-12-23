%Course : MATH*2130
%Name: Maxwell McInnis
%Student Number: 1166200


%create vatriables and functions
syms f(x)
syms x

%Enter the function Evaluted here
f(x)= x^10-1 ;

%Enter the initial lower bound here
a = 0;

%Enter the initial upper bound here
b = 1.3;

%enter the upper error bound here (bisection only)
err = 10^-2;

%enter maximum number of iterations (False Position only) 
%If you want this condition to not matter put infinity or a high number as
%nmax
nmax =15;

%enter desired number of significant figure you want the approximation to
%converge to (False Position Only)
%If you want this condition to not matter put infinity or a high number as
%p

p=2;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% For question 1 b) I have added the input value "r" which is the real
% value of the root. I will let r = 1 in this case
r = 1;
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%bisection1B(a,b,f,err,r);         %remove the "%" at the front of this line to
                                % run bisection. (after adding a "%" to
                                % False Position.


FalsePosition1B(a,b,f,p,nmax,r);