n=32;                   
reg=1;

f=@(x)-pi*sum(x(3:3:3*n).^2);
A=makeMatrix(n,reg);
b=makeVector(n,reg);
bestarea=0;

for l=1:1
    [xpts,ypts]=points(n,reg); 
    x0=zeros([1,3*n]);
    lb=zeros([1,3*n]);
    ub=zeros([1,3*n]);

    for j=0:n-1
        x0(1,3*j+1)=xpts(j+1);
        x0(1,3*j+2)=ypts(j+1);
        x0(1,3*j+3)=0;
        lb(1,3*j+1)=-1;
        lb(1,3*j+2)=0;
        lb(1,3*j+3)=0;
        ub(1,3*j+1)=2;
        ub(1,3*j+2)=1;
        ub(1,3*j+3)=2;
    end
    
    options=optimoptions('fmincon','Display','off','Algorithm','sqp'); %off/iter

    problem=createOptimProblem('fmincon','objective',f,'x0',x0,'lb',lb,'ub',ub,...
    'Aineq',A,'bineq',b,'nonlcon',@(x) nonlcon(x,n,reg),'options',options);

    gs=GlobalSearch('Display','off');
    xopt=run(gs,problem);
    if pi*sum(xopt(3:3:3*n).^2)>bestarea
       bestarea=pi*sum(xopt(3:3:3*n).^2);
       bestpts=[xopt];
    else
    end
end

plotregion(reg);

for i=0:n-1
    circle(bestpts(3*i+1),bestpts(3*i+2),bestpts(3*i+3))
end

rmax=max(bestpts(3:3:3*n));

