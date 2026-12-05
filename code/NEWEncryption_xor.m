function [I_tor,C_tor] = NEWEncryption_xor(I_encyption,C_encyption,I,compressedImage)
%ENCRYPTION_XOR
%   原始图像与加密图像与伪随机二进制序列进行与或
C_tor_red = bitxor(compressedImage.red,C_encyption.red); 
C_tor_green = bitxor(compressedImage.green,C_encyption.green); 
C_tor_blue= bitxor(compressedImage.blue,C_encyption.blue); 
C_tor=struct('red',C_tor_red,'green', C_tor_green,'blue',C_tor_blue);
I_red_vector = decimatobinvector(I(:,:,1));
I_green_vector = decimatobinvector(I(:,:,2));
I_blue_vector = decimatobinvector(I(:,:,3));
I_tor_red = bitxor(I_red_vector,I_encyption); 
I_tor_green = bitxor(I_green_vector,I_encyption); 
I_tor_blue = bitxor(I_blue_vector,I_encyption); 
I_tor=struct('red',I_tor_red,'green', I_tor_green,'blue',I_tor_blue);

end