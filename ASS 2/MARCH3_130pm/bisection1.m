function [x,y] = bisection(a,b,f,err);

if f(a) * f(b) >= 0
    error('Function has the same sign at both endpoints of the interval')
end

x = 0;
while ((b - a)/2)  > err
    x = x + 1;
    c = (a + b) / 2;
    if f(c) == 0
        break;
    elseif f(c) * f(a) < 0
        b = c;
    else
        a = c;
    end
end
y = (a + b) / 2
x
end
