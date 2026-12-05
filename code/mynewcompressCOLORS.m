function [compresscode,num_blocks_h,num_blocks_w] = mynewcompressCOLORS(f_prediction_error,block_size_k)

[compresscode_red,num_blocks_h,num_blocks_w]= mynewcompress1(f_prediction_error(:,:,1), block_size_k);
[compresscode_grenn,num_blocks_h,num_blocks_w]= mynewcompress1(f_prediction_error(:,:,2), block_size_k);
[compresscode_blue,num_blocks_h,num_blocks_w]= mynewcompress1(f_prediction_error(:,:,3), block_size_k);

compresscode = struct(...
   'red', compresscode_red, ...
    'green', compresscode_grenn, ...
   'blue', compresscode_blue);

 
end
  