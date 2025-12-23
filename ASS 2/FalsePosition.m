
function [x,y] = FalsePosition(a,b,f,err);

if f(a) * f(b) >= 0
    error('Function has the same sign at both endpoints of the interval')
end

x = 0;
fa=f(a);
fb=f(b);
while (b - a) / 2 > err

    c = fb-fb*((b-a)/(fb-fa))
    if f(c) == 0
        break;
    elseif f(c) * f(a) < 0
        b = c;
    else
        a = c;
    end
    x = x + 1
end
y = (a + b) / 2
end
