function Kernel= MaskGen(tipradious,X,flag)
PxSize=(X(1,2)-X(1,1));
numPixel=round(2*tipradious/PxSize); %tip diameter in units of pixels
G=zeros(numPixel+1); 
R=numPixel;
ii=ceil(max(size(G))/2);
G(ii,ii)=1;
Kernel=bwdist(G) <tipradious/PxSize;
if flag
    figure
    imagesc(Kernel)
end
Kernel=Kernel./sum(Kernel(:));
end