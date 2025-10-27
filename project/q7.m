RGB = imread("project.jpg");
I = rgb2gray(RGB);
variance = 0.01;
meanvalue = 0;
J = imnoise(I, 'gaussian', meanvalue, variance);

FT = fftshift(log(abs(fft2(J))));
imshow(FT,[]);
