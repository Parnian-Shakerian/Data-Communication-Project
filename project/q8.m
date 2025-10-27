RGB = imread("project.jpg");
I = rgb2gray(RGB);
variance = 0.01;
meanvalue = 0;
J = imnoise(I, 'gaussian', meanvalue, variance); 

%denoisedImage = medfilt2(J, [3, 3]);  % Example: 3x3 median filter
denoisedImage = imgaussfilt(J, 1);  % Example: Gaussian filter with standard deviation of 1

psnrValue = psnr(denoisedImage, I);
fprintf('PSNR: %.2f dB\n', psnrValue);

figure;
subplot(1, 3, 1); imshow(I); title('Original Image');
subplot(1, 3, 2); imshow(J); title('Noisy Image');
subplot(1, 3, 3); imshow(denoisedImage); title('Denoised Image');
imwrite(denoisedImage,"q8.png");
