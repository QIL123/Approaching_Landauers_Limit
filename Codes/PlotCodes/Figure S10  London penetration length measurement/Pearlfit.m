function [coef,Err] = Pearlfit(Data,X,Y,xc,yc,phi_0,z,mag,sel,Kernel)
if isempty(sel)
    sel=ones(size(Data));
end
[coef,Err]=fminsearch(@(pearl_length) pearl_min_functionoffs(Data,X,Y,xc,yc,pearl_length,phi_0,mag,sel,Kernel,z),[0.5,0]);

end

