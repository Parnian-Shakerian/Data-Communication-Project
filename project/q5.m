RGB = imread("project.jpg");
I = rgb2gray(RGB);

% Calculate the energy of the grayscale image
energy = sum((I(:).^2));

% Display the result
fprintf('Energy of the grayscale image: %f\n', energy);

