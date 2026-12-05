 function [TP,flag] = Adjustment(S, T, C_length, F)
% ADJUSTMENT 调整函数 但是生成的缩略图tp 似乎不太对 是我哪里弄错了吗？
% 输入: S - 嵌入后的图像矩阵
%       T - 缩略图像矩阵
%       C_length - 要嵌入的二进制序列长度
%       F - 伪随机01矩阵
% 输出: TP - 调整后的图像矩阵

% 将缩略图像 T 转换为二进制列向量
T=uint8(T);
T_vector = decimatobinvector(T);

% 将嵌入后的图像 S 转换为二进制列向量
S_vector = decimatobinvector (S);

% 获取缩略图像的尺寸
[M, N, ~] = size(T);

% 计算 flag
flag = ceil(C_length / (M * N));

% 初始化 TP 为全零矩阵
TP = zeros(M, N);

% 嵌入 S 的前 flag-1 位
for b = 1:(flag-1)
    for i = 1:M
        for j = 1:N
            idx = (j-1)*N*8 + (i-1)*8 + b;
            TP(i,j)= TP(i, j) + S_vector(idx)*2^(b-1);
        end
    end
end

% 从 flag位到第8位，嵌入 T 的对应位
for b =flag:8
   if b==flag
for i = 1:M
for j = 1:N
      idx = (j-1)*N*8 + (i-1)*8 + b;
   if F(i,j)==1
     TP(i, j) = TP(i, j) + T_vector(idx)*2^(b-1);
   elseif F(i,j)==0
       TP(i, j)=TP(i, j)+S_vector(idx)*2^(b-1);
   end    
 end
end
   elseif b>flag
       for i = 1:M
       for j = 1:N
        idx=(j-1)*N*8 + (i-1)*8 + b;
        TP(i, j) = TP(i, j) + T_vector(idx)*2^(b-1);
       end
       end
   end    
  
end
end