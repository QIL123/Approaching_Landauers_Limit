function [dxx,dyx,Cx,dxy,dyy,Cy,dDCdx,dDCdy]=get_Vortex_vibration_Channel_dependent(MDC,MTFx,MTFy,x,y,PlotFit,Plotandsave,FolderName,ImageName,Force,Frequency)
%given DC and Tunning fork data this function will give the
%real space oscillation of the tunning fork in x and in y, it will also
%give the tunning fork data roatated to one channel and the phase rotation


%transfer the tunning fork data into one channel the Min is that channel
%and the phase in the rotation needed to through all the data into that
%channel
Mx=MTFx;
My=MTFy;


% [Min,Mout,phase]=phase_rotation_func(Mx,My);
 xvect=x.*1e-6;
 yvect=y.*1e-6;
 NX=length(xvect);
 NY=length(yvect);
 DC=MDC;
 dDCdx=zeros(size(DC));
 dDCdy=zeros(size(DC));

%warning('off','MATLAB:polyfit:RepeatedPointsOrRescale');
K=5;
for j=1:NY
    j1=max([1,j-K]);
    j2=min([NY,j+K]);

    for i=1:NX
        i1=max([1,i-K]);
        i2=min([NX,i+K]);
% a*sumx+b*n=sumDC
% a*sumx2+b*sumx=sumxDC
        n=i2-i1+1; 
        sumx=sum(xvect(i1:i2)); 
        sumx2=sum(xvect(i1:i2).^2); 
        sumDC=sum(DC(j,i1:i2)); 
        sumxDC=sum(xvect(i1:i2).*DC(j,i1:i2));
        dDCdx(j,i)=1/(n*sumx2-sumx^2)*(n*sumxDC-sumx*sumDC);

        n=j2-j1+1; 
        sumy=sum(yvect(j1:j2)); 
        sumy2=sum(yvect(j1:j2).^2); 
        sumDC=sum(DC(j1:j2,i)); 
        sumyDC=sum(yvect(j1:j2).*DC(j1:j2,i)');
        dDCdy(j,i)=1/(n*sumy2-sumy^2)*(n*sumyDC-sumy*sumDC);
    end
end
warning('on','MATLAB:polyfit:RepeatedPointsOrRescale');



N=NX*NY;
x=reshape(dDCdx,1,N);
y=reshape(dDCdy,1,N);

sumx=sum(x)/N;
sumy=sum(y)/N;
sumx2=sum(x.^2)/N;
sumy2=sum(y.^2)/N;
sumxy=sum(x.*y)/N;

zx=reshape(Mx,1,N);
sumzx=sum(zx)/N;
sumxzx=sum(x.*zx)/N;
sumyzx=sum(y.*zx)/N;

M=[sumx2,sumxy,sumx;sumxy,sumy2,sumy;sumx,sumy,1]; Rx=[sumxzx;sumyzx;sumzx];


% model = "x * dxx + y * dyx + Cx";
% ft = fittype(model, 'independent', {'x', 'y'}, 'dependent', 'zx');
% fitobject = fit([x',y'], zx', model);
% coefficients = coeffvalues(fitobject);
% dxx=coefficients(1); dyx=coefficients(2); Cx=coefficients(3);

vx=M\Rx;
dxx=vx(1); dyx=vx(2); Cx=vx(3);



zy=reshape(My,1,N);
sumzy=sum(zy)/N;
sumxzy=sum(x.*zy)/N;
sumyzy=sum(y.*zy)/N;

Ry=[sumxzy;sumyzy;sumzy];
vy=M\Ry;
dxy=vy(1); dyy=vy(2); Cy=vy(3);
if PlotFit
        figure;
        tiledlayout('flow','Padding', 'none', 'TileSpacing', 'compact');
%         set(gcf, 'Position', [2811 654 1102 878],'Color','w')
        
        nexttile;
        surf(xvect*1e6,yvect*1e6,flip(DC,1)*1e3);
        view(2);
        shading interp;
        xlabel('X[\mum]');
        ylabel('Y[\mum]');
        title('V_{DC} (mV)')    
        colorbar;
        axis equal tight;

        nexttile;
        surf(xvect*1e6,yvect*1e6,flip(Mx,1)*1e3);
        view(2);
        shading interp;
        xlabel('X[\mum]');
        ylabel('Y[\mum]');
        title('V_{In Phasse} (mV)')    
        colorbar;
        axis equal tight;
        zlim([min(Mx(:))*1e3,max(Mx(:))*1e3])

        nexttile;
        surf(xvect*1e6,yvect*1e6,flip(My,1)*1e3);
        view(2);
        shading interp;
        xlabel('X[\mum]');
        ylabel('Y[\mum]');
        title('V_{Out of Phase} (mV)')    
        colorbar;
        axis equal tight;
        zlim([min(Mx(:))*1e3,max(Mx(:))*1e3])

        
        nexttile;
        surf(xvect*1e6,yvect*1e6,1e-6*flip(dDCdx,1));
        shading interp;
        view(2);
        xlabel('X[\mum]');
        ylabel('Y[\mum]');
        title(['dV_{DC}/dx[mV/nm]']);
        colorbar;
        axis equal tight;
        zlim([min(Mx(:))*1e3,max(Mx(:))*1e3])
    
       nexttile;
        surf(xvect*1e6,yvect*1e6,1e-6*flip(dDCdy,1));
        shading interp;
        view(2);
        xlabel('X');
        ylabel('Y');
        title(['dV_{DC}/dy[mV/nm]']);
        colorbar;
        axis equal tight;
        zlim([min(Mx(:))*1e3,max(Mx(:))*1e3])
        
        nexttile;
        surf(xvect*1e6,yvect*1e6,1e3*flip((dDCdx*dxx+dDCdy*dyx+Cx),1));
        shading interp;
        view(2);
        xlabel('X[\mum]');
        ylabel('Y[\mum]');
        title(['v*grad in phase(V_{DC}): dx=' num2str(1e9*dxx) 'nm; dy=' num2str(1e9*dyx) 'nm']);
    %     caxis(CAC);
        colorbar;
        axis equal tight;
        zlim([min(Mx(:))*1e3,max(Mx(:))*1e3])
     
        nexttile;
        surf(xvect*1e6,yvect*1e6,1e3*flip((dDCdx*dxy+dDCdy*dyy+Cy),1));
        shading interp;
        view(2);
        xlabel('X[\mum]');
        ylabel('Y[\mum]');
        title(['v*grad out of phase(V_{DC}): dx=' num2str(1e9*dxy) 'nm; dy=' num2str(1e9*dyy) 'nm']);
    %     caxis(CAC);
        colorbar;
        axis equal tight;
        zlim([min(Mx(:))*1e3,max(Mx(:))*1e3])
        
      
        nexttile;
        surf(xvect*1e6,yvect*1e6,flip(Mx,1)*1e3-1e3*flip((dDCdx*dxx+dDCdy*dyx+Cx),1));
        view(2);
        shading interp;
        xlabel('X[\mum]');
        ylabel('Y[\mum]');
        title('Error InPhase');
        colorbar;
        axis equal tight;
        zlim([min(Mx(:))*1e3,max(Mx(:))*1e3])
        
        nexttile;
        surf(xvect*1e6,yvect*1e6,flip(MTFy,1)*1e3-1e3*flip((dDCdx*dxy+dDCdy*dyy+Cy),1));
        view(2);
        shading interp;
        xlabel('X[\mum]');
        ylabel('Y[\mum]');
        title('Error out of Phase');
        zlim([min(Mx(:))*1e3,max(Mx(:))*1e3])        
        colorbar;
        axis equal tight;
       
       disp(['inphaseoschillationdx,inphaseoschillationdy[nm]=,outofphaseoschillationdx,outofphaseoschillationdy[nm]=' num2str(1e9*[dxx,dyy,dxy,dyy])]);
    copygraphics(gcf);
end

if Plotandsave
    figure
    subplot(2,2,1)
    Mxplot=flip(Mx,1)*1e3-mean(Mx(:))*1e3;
    surf(xvect*1e6,yvect*1e6,Mxplot);
    view(2);
    shading interp;
    xlabel('X[\mum]');
    ylabel('Y[\mum]');
    title('V_{In Phasse} (mV)')    
    colorbar;
    axis([min(xvect*1e6) max(xvect*1e6) min(yvect*1e6) max(yvect*1e6) min(Mxplot(:)) max(Mxplot(:)) min(Mxplot(:)) max(Mxplot(:))])

    subplot(2,2,2)
    Myplot=flip(My,1)*1e3-mean(My(:))*1e3;
    surf(xvect*1e6,yvect*1e6,Myplot);
    view(2);
    shading interp;
    xlabel('X[\mum]');
    ylabel('Y[\mum]');
    title('V_{In Phasse} (mV)')    
    colorbar;
    axis([min(xvect*1e6) max(xvect*1e6) min(yvect*1e6) max(yvect*1e6) min(Myplot(:)) max(Myplot(:)) min(Myplot(:)) max(Myplot(:))])

    subplot(2,2,3)
    ErrorMx=flip(Mx,1)*1e3-1e3*flip((dDCdx*dxx+dDCdy*dyx+Cx),1);
    ErrorMx=ErrorMx-mean(ErrorMx(:));
    surf(xvect*1e6,yvect*1e6,ErrorMx);
    view(2);
    shading interp;
    xlabel('X[\mum]');
    ylabel('Y[\mum]');
    title('Error InPhase');
    colorbar;
    axis([min(xvect*1e6) max(xvect*1e6) min(yvect*1e6) max(yvect*1e6) min(Mxplot(:)) max(Mxplot(:)) min(Mxplot(:)) max(Mxplot(:))])
    
    subplot(2,2,4)
    ErrorMy=flip(MTFy,1)*1e3-1e3*flip((dDCdx*dxy+dDCdy*dyy+Cy),1);
    ErrorMy=ErrorMy-mean(ErrorMy(:));
    surf(xvect*1e6,yvect*1e6,ErrorMy);
    view(2);
    shading interp;
    xlabel('X[\mum]');
    ylabel('Y[\mum]');
    title('Error out of Phase');
    axis([min(xvect*1e6) max(xvect*1e6) min(yvect*1e6) max(yvect*1e6) min(Myplot(:)) max(Myplot(:)) min(Myplot(:)) max(Myplot(:))])
    colorbar;

    sgtitle("F_{\Omega}="+round(Force*1e15)+" fN     "+"{\Omega}/2{\pi}="+round(Frequency)+" Hz")

   if ~exist(FolderName+"fit_check")
        mkdir(FolderName+"\fit_check")
    end
    saveas(gcf,FolderName+"\fit_check\Image"+ImageName(1:end-4)+".jpg")
    close(gcf)
end
