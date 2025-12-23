
function [c,fc] = FalsePosition1(a,b,f,p,nmax)


%First code checks whether the bounds, a or b are on opposite sides sides
%of the x-axis

if f(a) * f(b) >= 0
    error('Function has the same sign at both endpoints of the interval')
end

%Gives values to variables

fa=f(a);
fb=f(b);
c = 0;
n=0;

%While Loop where the False Position Method is conducted

while (n<nmax)
    
%This if loop is here to compare if the difference between the c of the
%last iteration and the future iteration are within the "p" numbeer of
%digits from convergence. If the difference is within this range the code
%only iterates once more.
    if (abs(c - b-fb*((b-a)/(fb-fa)))<10^(-p))
        n = nmax - 1
    end

%This here, calculates the new c x and y values.
    c = double(b-fb*((b-a)/(fb-fa)))
    fc = f(c);
    
%If c happens to be right on the root, which is unlikely, the code stops
%iterating because the exact root was found.
    if f(c) == 0
        break
       
%The following else if and if statements check to see which point, a or b,
%are on the same sides of the x-axis. The c will replace this point.
    elseif (f(c) * f(a)) < 0
        b = c;
        fb = fc;
 
    else
        a = c;
        fa = fc;
        
    end
    
    n = n + 1 ;   
    
   
end

c = double(c)
fc=double(fc)
n
d = double(abs(c - b-fb*((b-a)/(fb-fa))))
end
