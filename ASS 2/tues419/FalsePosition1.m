
function [c,fc] = FalsePosition(a,b,f,p,nmax)

if f(a) * f(b) >= 0
    error('Function has the same sign at both endpoints of the interval')
end
c=0;
fa=f(a);
fb=f(b);
fc=f(c);

n=0;
cOld = 0;
while (n<nmax)&&(vpa(c)~=vpa(cOld))
    digits(16);
    cOld=c;
    c = b-fb*((b-a)/(fb-fa));
    
    fc=f(c);
    
    if f(c) == 0
        return
    elseif f(c) * f(a) < 0
        b = c;
        fb = fc
 
    else
        a = c;
        fa = fc;
        
    end
    
    n = n + 1 ;   
    digits(p);
    t = vpa(c)
    t2 = vpa(cOld)
end

fc = double(fc)
c = double(c)
n
end
