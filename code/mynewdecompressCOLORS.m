function reconstructed = mynewdecompressCOLORS(compresscode,height,width,num_blocks_w,num_blocks_h,block_size_k)

reconstructed(:,:,1)=mynewdecompress(compresscode.red,height,width,num_blocks_w,num_blocks_h,block_size_k);
reconstructed(:,:,2)=mynewdecompress(compresscode.green,height,width,num_blocks_w,num_blocks_h,block_size_k);
reconstructed(:,:,3)=mynewdecompress(compresscode.blue,height,width,num_blocks_w,num_blocks_h,block_size_k);

 
end