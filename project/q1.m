X = imread('project.jpg');

% Extract the red, green, and blue components
R = X(:,:,1);
G = X(:,:,2);
B = X(:,:,3);

% Display the red component
figure;
image(R), colormap([[0:1/255:1]', zeros(256,1), zeros(256,1)]), colorbar;
title('Red Component');

% Display the green component
figure;
image(G), colormap([zeros(256,1),[0:1/255:1]', zeros(256,1)]), colorbar;
title('Green Component');

% Display the blue component
figure;
image(B), colormap([zeros(256,1), zeros(256,1), [0:1/255:1]']), colorbar;
title('Blue Component');
