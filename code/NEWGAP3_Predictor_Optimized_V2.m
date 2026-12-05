function I2 = NEWGAP3_Predictor_Optimized_V2(I, a, b, lambda, gamma)
    % 输入：
    %   I - 输入图像 (uint8)
    %   a, b - VMED参数
    %   lambda, gamma - 权重参数
    % 输出：
    %   I2 - 预测图像
    
    [x, y, z] = size(I);
    I = double(I);
    I2 = zeros(x, y, z, 'double');
    eps = 1e-6; %容差值
    
    % ==== 修正的边界处理 ====
    for n = 1:x
        for i = 1:y
            for c = 1:z
                if n == 1 && i == 1
                    % 第一行第一列：保持不变
                    I2(n,i,c) = I(n,i,c);
                elseif n == 1
                    % 第一行（非第一列）：使用左侧像素预测
                    I2(n,i,c) = I(n, i-1, c);
                elseif i == 1
                    % 第一列（非第一行）：使用上方像素预测
                    I2(n,i,c) = I(n-1, i, c);
                else
                    % 内部像素使用预测算法
                    left = I(n, i-1, c);
                    top = I(n-1, i, c);
                    top_left = I(n-1, i-1, c);
                    
                    % 获取右上像素（如果存在）
                    if i+1 <= y
                        top_right = I(n-1, i+1, c);
                    else
                        top_right = top; % 如果不存在，使用上像素
                    end
                    
                    % 预计算梯度
                    gx = abs(left - top_left);
                    gy = abs(top - top_left);
                    
                    % 1. 改进的VMED预测
                    edge_factor = (gx - gy) / (gx + gy + eps);
                    
                    if top_left <= min(left, top)
                        P3 = (a + 0.1*edge_factor) * max(left, top) + ...
                             (1 - (a + 0.1*edge_factor)) * min(left, top);
                    elseif top_left >= max(left, top)
                        P3 = (b - 0.1*edge_factor) * min(left, top) + ...
                             (1 - (b - 0.1*edge_factor)) * max(left, top);
                    else
                        blend_factor = min(1, max(0, (top_left - min(left,top)) / ...
                                         (max(left,top) - min(left,top) + eps)));
                        P3 = blend_factor * (left + top - top_left) + ...
                             (1-blend_factor) * (left + top)/2;
                    end
                    
                    % 2. 改进的权重计算
                    % 使用左上、上、右上和左像素计算局部方差
                    local_pixels = [top_left, top];
                    
                    % 添加右上像素（如果存在）
                    if i+1 <= y
                        local_pixels = [local_pixels, top_right];
                    end
                    
                    % 添加左像素
                    local_pixels = [local_pixels, left];
                    
                    % 计算局部方差
                    if length(local_pixels) > 1
                        local_var = var(local_pixels);
                    else
                        local_var = 0; % 如果没有足够的像素，方差设为0
                    end
                    
                    texture_factor = min(1, local_var / 100);
                    
                    % 扩展特征向量
                    d = [gx / (gy + eps); 
                         gy / (gx + eps); 
                         min(gx, gy) / (max(gx, gy) + eps);
                         texture_factor];
                    
                    % 改进的权重计算
                    w = exp(-lambda * d.^0.8);
                    w = w / sum(w);
                    
                    % 3. 最终预测
                    P1 = left;
                    P2 = top;
                    
                    % 加权平均预测
                    pred = w(1)*P1 + w(2)*P2 + w(3)*P3 + w(4)*(P1+P2)/2;
                    I2(n,i,c) = pred;
                end
            end
        end
    end
end