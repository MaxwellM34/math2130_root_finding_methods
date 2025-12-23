%Course : MATH*2130
%Name: Maxwell McInnis
%Student Number: 1166200


%create vatriables and functions
syms f(x)
syms x

%Enter the function Evaluted here
f(x)=  exp((10^-12)*x+10^-7)-1-x ;

%This is it's derivative
df(x)= exp(10^(-12)*x+10^-7)*(10^(-12))-1;

%These are the new g functions for fixed point where g(x) = f(x) - x

%Switch places of the percent sign to other equation to find the other
%root.

g(x)= exp((10^-12)*x+10^-7)-1;
%g(x)= 10^(12)*(log(x+1)-10^(-7));

%Appropriate points for guesses using secand method for right hand side root

x0 = 2.6*10^13;
x1 = -100;

%p = 8 for 8 significant figures of convergence
p = 20;
nmax = 100;



%Secant(f, x0, x1, p, nmax);

%Newton(f, df, x0, p, nmax);

FixedPoint(g,x0,p,nmax);
