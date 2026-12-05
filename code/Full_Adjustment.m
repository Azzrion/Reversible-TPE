function [TP,flag] = Full_Adjustment(S, f, C_tor, F)
% FULL_ADJUSTMENT 调整函数
% 输入: S - 嵌入后的图像结构体（包含 red, green, blue 三个字段）
%       f - 缩略图像
%       C_tor - 要嵌入的二进制序列结构体（包含 red, green, blue 三个字段）
%       F - 伪随机01矩阵结构体（包含 red, green, blue 三个字段）
% 输出: TP - 调整后的图像

% 获取各通道的长度
length_red = length(C_tor.red);
length_green = length(C_tor.green);
length_blue = length(C_tor.blue);

% 分别调整每个通道
[TP(:,:,1),flag_red] = Adjustment(S.red, f(:,:,1), length_red, F.red);
[TP(:,:,2),flag_green] = Adjustment(S.green, f(:,:,2), length_green, F.green);
[TP(:,:,3),flag_blue] = Adjustment(S.blue, f(:,:,3), length_blue, F.blue);

flag=struct('red',flag_red,'green', flag_green,'blue',flag_blue);
end