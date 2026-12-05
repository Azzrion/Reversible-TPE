function reconstructed = mynewdecompress(bitstream,height,width,num_blocks_w,num_blocks_h,block_size_k)
% 4. 分块Golomb-Rice解码
decoded_residuals = zeros(height, width);
    bit_idx = 1;
    blocks_decoded = 0;
    total_blocks = num_blocks_h * num_blocks_w;


for i = 1:num_blocks_h
        for j = 1:num_blocks_w
            % 检查是否有足够的比特提取k值
            if bit_idx + 3 > length(bitstream)
                fprintf('警告: 比特流不足，跳过块(%d,%d)\n', i, j);
                continue;
            end
            
            % 提取k值 (4位)
            k_bits = bitstream(bit_idx:bit_idx+3);
            bit_idx = bit_idx + 4;
            k_val = bi2de(k_bits', 'left-msb');
            
            % 确定当前块的范围
            row_start = (i-1)*block_size_k + 1;
            row_end = min(i*block_size_k, height);
            col_start = (j-1)*block_size_k + 1;
            col_end = min(j*block_size_k, width);
            block_rows = row_end - row_start + 1;
            block_cols = col_end - col_start + 1;
            block_pixels = block_rows * block_cols;
            
            % 解码当前块
            [decoded_block, bits_used] = golomb_rice_decode_block1(bitstream(bit_idx:end), k_val, block_pixels);
            
            % 更新比特流索引
            bit_idx = bit_idx + bits_used;
            
            % 将解码块放入残差图像
            decoded_residuals(row_start:row_end, col_start:col_end) = reshape(decoded_block, block_rows, block_cols);
            blocks_decoded = blocks_decoded + 1;
        end
end


 fprintf('成功解码 %d/%d 个块 (%.2f%%)\n', blocks_decoded, total_blocks, 100*blocks_decoded/total_blocks);
    
    % 验证残差是否一致
    
    
 % 5. DPCM解码
    reconstructed = dpcm_decode_med1(decoded_residuals, 1);
    











end
