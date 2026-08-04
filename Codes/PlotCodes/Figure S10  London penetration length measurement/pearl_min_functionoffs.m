function diff = pearl_min_functionoffs(Data,X,Y,xc,yc,coefs,phi_0,mag,sel,Kernel,z)
pearl_length=coefs(1);
if numel(coefs)==1
    offs=0;
elseif numel(coefs)==2
    offs=coefs(2);
elseif numel(coefs)==3
    z=coefs(2);
    offs=coefs(3);
end
        
[Model, Conv_Model]=pearlgen_no_mag(X,Y,xc,yc,pearl_length,z,phi_0,Kernel);
% Model=Model-(min(Model(:)));
% Conv_Model=Conv_Model-(min(Conv_Model(:)));



if ~isempty(Kernel)
    diff=sum(sum(((Data-(Conv_Model+offs)).^2).*sel));
else
    diff=sum(sum(((Data-(Model+offs)).^2).*sel));
end
