I_gray = rgb2gray(RGB); % Convert the color image to grayscale
meanVal = mean(I_gray, 'all');% Calculate the mean value of the grayscale image
% Convert the grayscale image to binary using the mean value as the threshold
binaryImage = im2bw(I_gray, meanVal/255); % Convert meanVal to the range [0, 1]

imwrite(binaryImage, 'q0.png');
imshow(binaryImage);