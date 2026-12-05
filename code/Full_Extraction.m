function C_tor_rec=Full_Extraction(TP,key,flag,F,C_tor)
%FULL_EXTRACTION 此处显示有关此函数的摘要
%   此处显示详细说明
length_red = length(C_tor.red);
length_green = length(C_tor.green);
length_blue = length(C_tor.blue);
C_tor_rec_red=Extraction(TP(:,:,1),key,flag.red,F.red,length_red);
C_tor_rec_green=Extraction(TP(:,:,2),key,flag.green,F.green,length_green );
C_tor_rec_blue=Extraction(TP(:,:,3),key,flag.blue,F.blue,length_blue);

C_tor_rec=struct('red',C_tor_rec_red,'green', C_tor_rec_green,'blue',C_tor_rec_blue);

end

