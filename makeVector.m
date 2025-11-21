function [b]=makeVector(n,reg)  

if reg==1
    b=zeros([4*n,1]);
    vector=[1;1;0;0];

    for i=0:n-1
        b(4*i+1:4*i+4,1)=vector;
    end

elseif reg==2
    b=zeros([2*n,1]);
    vector=[0;0];

    for i=0:n-1
        b(2*i+1:2*i+2,1)=vector;
    end

else
    b=zeros([5*n,1]);
    vector=[0;0;1;1+pi/4;0];

    for i=0:n-1
        b(5*i+1:5*i+5,1)=vector;
    end
end
    
end