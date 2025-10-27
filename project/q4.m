RGB = imread("project.jpg");
I = rgb2gray(RGB);
imwrite(I,"q4.png");
imshow(I);