function [compresscode,num_blocks_h,num_blocks_w] = mynewcompress1(f_prediction_error,block_size_k)

image=double(f_prediction_error(:,:,1));
   % 1. DPCM编码(MED预测器)
 dpcm_residuals = dpcm_encode_med1(image);
    [height, width] = size(dpcm_residuals);
    % 2. 分块Golomb-Rice编码参数
    %block_size_k = 8; % 16x16块用于计算局部k值
    num_blocks_h = ceil(height / block_size_k);
    num_blocks_w = ceil(width / block_size_k);
    k_map = zeros(num_blocks_h, num_blocks_w); % 存储每个块的k值
     for i = 1:num_blocks_h
        for j = 1:num_blocks_w
            % 确定当前块的范围
            row_start = (i-1)*block_size_k + 1;
            row_end = min(i*block_size_k, height);
            col_start = (j-1)*block_size_k + 1;
            col_end = min(j*block_size_k, width);
            
            % 提取当前块
            block = dpcm_residuals(row_start:row_end, col_start:col_end);
            
            % 计算当前块的最优k值
            k_map(i,j) = calculate_optimal_k1(block);
        end
     end
     % 3. 分块Golomb-Rice编码
    bitstream = false(0, 1);  % 初始化为列向量
    total_bits = 0;
   for i = 1:num_blocks_h
        for j = 1:num_blocks_w
            % 确定当前块的范围
            row_start = (i-1)*block_size_k + 1;
            row_end = min(i*block_size_k, height);
            col_start = (j-1)*block_size_k + 1;
            col_end = min(j*block_size_k, width);
            
            % 提取当前块
            block = dpcm_residuals(row_start:row_end, col_start:col_end);
            
            % 获取当前块的k值
            k_val = k_map(i,j);
            
            % 添加k值到比特流 (4位)
            k_bits = de2bi(k_val, 4, 'left-msb')';
            bitstream = [bitstream; k_bits(:)];
            total_bits = total_bits + 4;
            
            % 对当前块进行Golomb-Rice编码
            block_stream = golomb_rice_encode2(block, k_val);
            bitstream = [bitstream; block_stream(:)];
            total_bits = total_bits + length(block_stream);
        end
   end

%compresscode=bitstream;

 
   compresscode= bitstream;
end
