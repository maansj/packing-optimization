function [A]=makeMatrix(n,reg)

if reg==1
    A=zeros([4*n,3*n]);
    matrix=[1 1 sqrt(2);-1 1 sqrt(2); 0 -1 1;0 0 -1];

    for i=0:n-1
        A(4*i+1:4*i+4,3*i+1:3*i+3)=matrix;
    end

elseif reg==2
    A=zeros([2*n,3*n]);
    matrix=[0 -1 1;0 0 -1];

    for i=0:n-1
        A(2*i+1:2*i+2,3*i+1:3*i+3)=matrix;
    end

else

        A=zeros([5*n,3*n]);
        matrix=[0 -1 1;0 0 -1; 0 1 1;1 0 1;-1 0 0];

        for i=0:n-1
            A(5*i+1:5*i+5,3*i+1:3*i+3)=matrix;
        end
end
end