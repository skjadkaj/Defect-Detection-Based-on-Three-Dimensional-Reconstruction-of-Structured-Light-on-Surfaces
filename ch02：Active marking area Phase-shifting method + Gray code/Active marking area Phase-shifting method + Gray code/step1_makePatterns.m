% 版权：3D视觉工坊
% 作者：天涯居士
% 日期：2022.2.22
% 邮箱：fly_cjb@163.com
close all;
clc; clear;
tic;

%% 01 参数配置
save_folder = "C:/Users/YAO/Desktop/shixiong/代码课件/代码课件/ch06：主动标记区域：相移法+格雷码/相移法+互补格雷码/data/patterns"; mkdir(save_folder);
save_file_csv = strcat(save_folder, "/","patterns.csv");  % 用于写入到投影仪


W = 1280;
H = 720;
A = 130;
B = 90;
N = 32;

n = 4;
T = W / (2 ^ n);

%% 02 生成相移法图像
[~, patterns_phaseshift] = m_make_phase_shift_patterns(A, B, T, N, W, H);

%% 03 生成格雷码图像
patterns_graycode = m_make_gray_code_patterns(n, W, H);

%% 04 生成互补格雷码
patterns_com = zeros(H, W);
for i = 0: W - 1
    x = floor(i / (T / 2));
    r = mod(x, n);
    if (r == 1) || (r == 2)
        patterns_com(:, i) = 255;
    end 
end
% 进行修正
patterns_com = [patterns_com(:, W), patterns_com(:, 1: W - 1)];


%% 05 写入图片
idx = 0;
file = fopen(save_file_csv, "w+");

% 写入相移
for i = 1: N
    idx = idx + 1;
    % 写入图片
    save_file_img = strcat(save_folder, "/", int2str(idx), ".bmp"); 
    disp("写入文件到:" + save_file_img);
    img = squeeze(patterns_phaseshift(i, :, :));
    imwrite(img, save_file_img);
    
    % 写入csv文件
    img_row = squeeze(img(1, :)) * 255.;
    for w = 1: W
          fprintf(file, strcat(int2str(round(img_row(w))), ","));
    end
    fprintf(file, "\n");
end

% 写入格雷码
for i = 1: n + 2
    idx = idx + 1;
    % 写入图像
    save_file_img = strcat(save_folder, "/", int2str(idx), ".bmp");
    disp("写入文件到:" + save_file_img);
    img = squeeze(patterns_graycode(i, :, :));
    imwrite(img, save_file_img);
    
    % 写入CSV文件
    img_row = squeeze(img(1, :));
    for w = 1: W
        fprintf(file, strcat(int2str(round(img_row(w))), ","));
    end
    fprintf(file, "\n");
end

% 写入互补格雷码
% 图像
imwrite(patterns_com, strcat(save_folder, "/", int2str(idx + 1), ".bmp"));
% csv
img_row = squeeze(patterns_com(1, :));
for w = 1: W
     fprintf(file, strcat(int2str(round(img_row(w))), ","));
end
fprintf(file, "\n");

disp("写入完成");
fclose(file);

toc;

