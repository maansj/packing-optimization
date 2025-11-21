function [c,ceq]=nonlcon(x,n,reg)

ceq = [];
c=[];

if reg==2
    for k=0:n-1
        c=[c; x(3*k+1).^2+x(3*k+2).^2-(-x(3*k+3)+1).^2];
        c=[c; -(x(3*k+1)+1).^2-(x(3*k+2)-1).^2+(x(3*k+3)+1).^2];
    end

elseif reg==3

    for o=0:n-1
        c=[c; -x(3*o+1).^2-(x(3*o+2)-1).^2+(x(3*o+3)+1).^2];
    end
else

end

for i=0:n-1 
    for j=0:n-1
        if i==j

        else
        c = [c; (x(3*i+3) + x(3*j+3)).^2-(x(3*i+1)-x(3*j+1)).^2 - (x(3*i+2)-x(3*j+2)).^2];
        end
    end
end
end