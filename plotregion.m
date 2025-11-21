function []=plotregion(reg)
hold on
axis equal

if reg==1
    line([-1,1],[0,0],'LineWidth',2,'Color','k');
    line([-1,0],[0,1],'LineWidth',2,'Color','k');
    line([0,1],[1,0],'LineWidth',2,'Color','k');
    

elseif reg==2
    ang=0:-0.01:-pi/2; 
    xp=cos(ang);
    yp=sin(ang);
    plot(-1+xp,1+yp,'LineWidth',2,'Color','k');
    ang=0:0.01:pi/2; 
    xp=cos(ang);
    yp=sin(ang);
    plot(xp,yp,'LineWidth',2,'Color','k');
    line([-1,1],[0,0],'LineWidth',2,'Color','k');

else
    ang=0:-0.01:-pi/2; 
    xp=cos(ang);
    yp=sin(ang);
    plot(xp,1+yp,'LineWidth',2,'Color','k');
    line([0,1+pi/4],[0,0],'LineWidth',2,'Color','k');
    line([1+pi/4,1+pi/4],[0,1],'LineWidth',2,'Color','k');
    line([1,1+pi/4],[1,1],'LineWidth',2,'Color','k');
end
end