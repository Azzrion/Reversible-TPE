function f_prediction_error=Predictor_error(I,f_prediction)

     I = double(I);
    f_prediction = double(f_prediction);


    f_prediction_error(:,:,:)=I(:,:,:)-f_prediction(:,:,:);


    f_prediction_error(1,1,:)=I(1,1,:);
 
  
end