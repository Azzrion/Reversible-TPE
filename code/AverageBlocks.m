function [Average_blocks,recovery_blocks] = AverageBlocks(I,block_size)
%UNTITLED 此处显示有关此函数的摘要
%   此处显示详细说明
[~, blocksLength] = size(I);
recovery_blocks = cell(1, blocksLength);
Average_blocks = cell(1, blocksLength);
parfor n = 1 : blocksLength
    for i=1:3
    Average_blocks{1,n}(:,:,i)=average(I{1,n}(:,:,i));
    end
end    
parfor n = 1 : blocksLength
    for i=1:3
   recovery_blocks{1,n}(:,:,i)=I{1,n}(:,:,i)-Average_blocks{1,n}(:,:,i);
    end
end    



end

