clearvars -except r_Real

close all

k=0.5E-5;



xi=12E-9;


U0=k*xi^2;

w=2*pi*1000;


Fac=40E-15;



x=linspace(-4*xi,4*xi,1001);

xq=linspace(-4*xi,4*xi,1001);



U=-U0./(1+(((x-xi*ones(1,length(x))))/xi).^2)-U0./(1+(((x+xi*ones(1,length(x))))/xi).^2);

Uinterp=interp1(x,U,xq,'spline');

U_Diff=diff(Uinterp)/(xq(2)-xq(1));


figure()

plot(xq,Uinterp)
hold on
plot(xq(1:end-1),U_Diff)

plot(xq(1:end-2),diff(U_Diff)/(xq(2)-xq(1)))

H=50E-9;
eta=5.55E-7;

eta=eta*H;



r(1)=1.611860727528772e-8;
r(1)=1.133225896396934e-8;

time=linspace(0,3*2*pi/w,1000001);
dt=time(2)-time(1);

fig=figure()

cnt=0;

for t=1:length(time)

   cnt=cnt+1;

    F_pot=interp1(xq(1:end-1),-U_Diff,r(t),'spline');

    F_pot_vec(cnt)=F_pot;

    dr=((F_pot+Fac*cos(w*time(t)))/eta)*dt;

    r(t+1)=r(t)+dr;

   


end

yyaxis left
plot(time,r(1:end-1)*1E9,'k')
set(gca,"YColor",'k')
hold on
ylim([-20 20])

yyaxis right
plot(time,Fac*cos(w*time)*1E15,'Color','r','LineStyle','--')
set(gca,"YColor",'r')
ylim([-50 50])


%leg=legend('$x(t)$','$F(t)$')
%leg.Interpreter='latex';
%leg.Box='off';
%leg.Position=[0.7219    0.7859    0.1348    0.1158]
%xticks([])
set(gca,'XTickLabel',{'0','\pi/\omega','2\pi/\omega','3\pi/\omega','4\pi/\omega','5\pi/\omega','6\pi/\omega'})


fig.Position=[10 10 600 170]
ax=gca;
ax.FontName='Arial';
ax.FontSize=16;
ax.LineWidth=0.5;

fig=figure()
[red g b]=Analyze_Support.Get_Gold()

%fill(Fac*cos(w*time)*1E15,r(1:end-1)*1E9,[.5 .5 .5]);
plot(Fac*cos(w*time)*1E15,r(1:end-1)*1E9,'k')
%xticks([])
%yticks([])
axis([-Fac*1E15 Fac*1E15 min(r*1E9) max(r(end-1)*1E9)])

%fig.Units='centimeters';
fig.Position=[10 10 600 170]
%fig.Position=[10 10 8.6 2.75]
ax=gca;
%ax.FontName='Arial';
ax.FontSize=18;

ptstocm=28.346;
ax.LineWidth=0.2;


v=diff(r)./(time(2)-time(1));

F=Fac*cos(w*time);

P=sum(F.*v)*(time(2)-time(1));


W=P;
W=W/(1.6E-19); % Translate to eV
W=W*1E3 % Translate to meV

times=[10000 100000 250000 375000 500000 625000 750000];

save('Equations_of_motion_high_force_lim.mat','time','r','Fac','w','U')

