# Lab 2: 2D Convolution & FIR Filters (Blur, Sharpen, Edges)

This lab demonstrates 2D convolution operations and the role of FIR filters in image processing.  
We explore smoothing, sharpening, edge detection, and the effects of different boundary handling modes.


## 1. Impulse Response Visualization

### Explanation
An impulse image (a single bright pixel in a dark background) allows us to visualize a filter’s impulse response.  
For a 3×3 averaging filter, the response spreads out evenly around the center, representing a simple blur.


## 2. Low-Pass Filtering: Box vs Gaussian

### Explanation
- Box filter (3×3 or 7×7): Performs uniform averaging, but large kernels cause blocky blurs.  
- Gaussian filter: Produces smoother results and preserves edges better.  
- Separable: Gaussian filter can be computed efficiently as two 1D passes (horizontal and vertical).


## 3. Unsharp Masking (Sharpening)

### Explanation
Sharpening enhances fine details by adding back high-frequency components.  
Steps:
1. Blur the image using a Gaussian filter.  
2. Subtract the blurred image from the original to get the high-frequency mask.  
3. Add a scaled version of the mask to the original image.

The result is a crisp, sharpened image.


## 4. Edge Detection: Sobel and Laplacian

### Explanation
- Sobel operator: Detects horizontal (Gx) and vertical (Gy) gradients.  
- Gradient magnitude: Combines Gx and Gy to highlight overall edge strength.  
- Laplacian operator: Detects edges using second derivatives (zero-crossings).

These filters are essential for feature extraction and edge enhancement in image analysis.


## 5. Correlation vs Convolution

### Explanation
- Convolution: The filter kernel is flipped before sliding over the image.  
- Correlation: No flipping; it directly compares neighborhood similarity.  

In MATLAB:
- `conv2()` performs true convolution.  
- `imfilter(..., 'conv')` also flips internally.  

They produce nearly identical outputs (difference close to zero).


## 6. Boundary Handling

### Explanation
When filtering near image borders, pixels outside the image must be handled differently:
- Replicate: Extends edge pixels.  
- Symmetric: Mirrors the image at the borders.  
- Circular: Wraps around to the opposite side.

Different modes affect edge smoothness and continuity.


## 7. Reflections and Key Learnings

1. Gaussian filters are preferred over large box filters for smoother and more natural blurring.  
2. Separable filters reduce computation time significantly.  
3. Unsharp masking sharpens details without amplifying noise excessively.  
4. Edge detection filters (Sobel, Laplacian) reveal structure and texture.  
5. Boundary modes influence how filters behave near corners and edges.


## Tools Used
- MATLAB Online  
- Functions: `imfilter`, `conv2`, `fspecial`, `mat2gray`, `montage`, `imagesc`



Prepared by: **Rupashri Das**  
Date: **29 October 2025**  
Course: **Mathematical Algorithms**
