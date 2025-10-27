RGB = imread("project.jpg");
I = rgb2gray(RGB);
variance = 0.05;
meanvalue = 0;
J = imnoise(I, 'gaussian', meanvalue, variance); 
imshow(J); 
snr_I = snr(double(I(:)));
snr_J = snr(double(J(:)));
fprintf('SNR of the original image: %.2f dB\n', snr_I);
fprintf('SNR of the noisy image: %.2f dB\n', snr_J);
imwrite(J,"q6.png")
