function [S,F]=Full_Embedding(I_tor,C_tor,blocksLength)
%UNTITLED 利用结构体嵌入 减少没必要的损耗


 [S_red,F_red]=Embedding(I_tor.red,C_tor.red,blocksLength,blocksLength); %嵌入红色通道
  [S_green,F_green]=Embedding(I_tor.green,C_tor.green,blocksLength,blocksLength); %嵌入绿色通道
  [S_blue,F_blue]=Embedding(I_tor.blue,C_tor.blue,blocksLength,blocksLength); %嵌入蓝色通道
F=struct('red',F_red,'green', F_green,'blue',F_blue);
S=struct('red',S_red,'green', S_green,'blue',S_blue);

end

