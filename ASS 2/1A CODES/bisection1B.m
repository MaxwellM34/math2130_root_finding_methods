function [x,Root] = bisection1B(a,b,f,err,r);

%Define c

c=0;

%Checks if endpoints of interval are on different sides of the x-axis
if f(a) * f(b) >= 0
    error('Function has the same sign at both endpoints of the interval')
end

%Gives a value of number of iterations (0 in the beginning)
x = 0;

%Main while loop which performs the bisection root finding method
while ((b - a)/2)  > err
    
%This adds 1 to the value of iterations completed
    x = x + 1;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
%The value cOld is added to keep track of the value of ci-1 for the
%calculations in question 1B.

cOld=c;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%c is set at the point in the middle of the interval
    c = (a + b) / 2;

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% The code here will do calculations 1 & 2 from question 1B

One = abs((c-cOld)/c)

Two = abs((r-cOld)/r)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%

%If c is where the root is, iteration stops
    if f(c) == 0
        break;

%The following else if and else conditions checks if the product of f(c)
%and f(a) is negtive. If it is it uses c to replace b. If it was positive
%it replaces a with c.
    elseif f(c) * f(a) < 0
        b = c;
    else
        a = c;
    end
end

%Once the bisection method is done iterating it displays the root and the
%amount of iterations
Root = (a + b) / 2
NumberOfIterations = x
end
