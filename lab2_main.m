%% Lab 2: 2D Convolution & FIR Filters (Blur, Sharpen, Edges)
% Course: Mathematical Algorithms (DSP) — Image Processing Labs
% -------------------------------------------------------------------------
% HOW TO SUBMIT: include screenshots and short explanations for each section
% in the GitHub. Submit only the GitHub URL.
% -------------------------------------------------------------------------

close all; clear; clc;

%% 0) Load Image
if exist('peppers.png','file')
    I0 = imread('peppers.png');
else
    I0 = repmat(imread('cameraman.tif'),1,1,3);
end
I = im2double(rgb2gray(I0));

%% 1) Delta image & impulse response
delta = zeros(101,101); 
delta(51,51) = 1; % unit impulse in the center

h_avg = ones(3,3)/9; % 3x3 averaging kernel
H_vis = conv2(delta, h_avg, 'same');
figure; imagesc(H_vis); axis image off; colorbar;
title('Impulse Response of 3x3 Average Filter');

%% 2) Low-pass filters: box vs Gaussian, separability
h_box3 = ones(3,3)/9;
h_box7 = ones(7,7)/49;
sigma = 1.2;
g1d = fspecial('gaussian',[1 7], sigma);
h_gauss = g1d' * g1d; % separable 2D Gaussian

I_box3 = imfilter(I, h_box3, 'replicate');
I_box7 = imfilter(I, h_box7, 'replicate');
I_gauss = imfilter(I, h_gauss, 'replicate');

figure; montage({I, I_box3, I_box7, I_gauss},'Size',[1 4]);
title('Original | Box 3x3 | Box 7x7 | Gaussian (Separable)');

%% 3) Unsharp masking (sharpening)
I_blur = imfilter(I, h_gauss, 'replicate');
mask = I - I_blur; % high-frequency details
gain = 1.0;
I_sharp = max(min(I + gain*mask,1),0);
figure; montage({I, I_blur, mask, I_sharp},'Size',[1 4]);
title('Original | Blurred | High-Freq Mask | Sharpened');

%% 4) Edge detection: Sobel & Laplacian
h_sobel_x = fspecial('sobel');
h_sobel_y = h_sobel_x';
Gx = imfilter(I, h_sobel_x, 'replicate');
Gy = imfilter(I, h_sobel_y, 'replicate');
Gmag = hypot(Gx, Gy); % gradient magnitude

h_lap = fspecial('laplacian', 0.2);
I_lap = imfilter(I, h_lap, 'replicate');

figure; montage({mat2gray(Gx), mat2gray(Gy), mat2gray(Gmag), mat2gray(I_lap)},'Size',[1 4]);
title('Sobel Gx | Sobel Gy | Gradient Magnitude | Laplacian');

%% 5) Correlation vs Convolution
C1 = conv2(I, h_box3, 'same');
C2 = imfilter(I, h_box3, 'conv', 'same'); % 'conv' flips kernel internally
diff_val = max(abs(C1(:) - C2(:)));
fprintf('Max difference (conv2 vs imfilter with conv): %g\n', diff_val);

%% 6) Boundary handling
I_rep = imfilter(I, h_box7, 'replicate');
I_sym = imfilter(I, h_box7, 'symmetric');
I_cir = imfilter(I, h_box7, 'circular');
figure; montage({I_rep, I_sym, I_cir},'Size',[1 3]);
title('Boundary: Replicate | Symmetric | Circular');

%% 7) Reflections
% 1) Gaussian is smoother than large box filters (less ringing in frequency domain).
% 2) Separable filters reduce computation cost (2 x 1D filters instead of full 2D).
% 3) Boundary handling affects how edges are processed near image borders.
