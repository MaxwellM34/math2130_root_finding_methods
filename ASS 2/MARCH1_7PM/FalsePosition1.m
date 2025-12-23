
function [c,fc] = FalsePosition1(a,b,f,p,nmax)

if f(a) * f(b) >= 0
    error('Function has the same sign at both endpoints of the interval')
end

fa=f(a);
fb=f(b);
c = 0;
n=0;
cOld = 0;
while (n<nmax)
    

    if (abs(c - b-fb*((b-a)/(fb-fa)))<10^(-p))
        break
    end
%Just here in case you wan    c = double(b-fb*((b-a)/(fb-fa)))
    double(abs(c - b-fb*((b-a)/(fb-fa))))
    fc=f(c);
    
    if f(c) == 0
        break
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
