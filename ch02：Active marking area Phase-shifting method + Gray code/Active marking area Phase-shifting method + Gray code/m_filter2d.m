function [img_k] = m_filter2d(img)
w = 3.;
sigma = 1.;
kernel = fspecial("average", [1, w]);
img_k = imfilter(img, kernel, "symmetric");
end