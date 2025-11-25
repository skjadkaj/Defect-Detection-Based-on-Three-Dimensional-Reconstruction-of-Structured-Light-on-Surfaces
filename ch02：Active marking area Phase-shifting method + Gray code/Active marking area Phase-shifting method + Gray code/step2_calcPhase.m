% 版权：3D视觉工坊
% 作者：天涯居士
% 日期：2022.2.22
% 邮箱：fly_cjb@163.com

close all;
clc; clear;
tic;

%% 01 参数配置
data_folder = "C:/Users/YAO/Desktop/shixiong/代码课件/代码课件/ch06：主动标记区域：相移法+格雷码/相移法+互补格雷码/data/patterns";
%data_folder = "data/models";
N     = 4;
n     = 4;         % 格雷码数量
num   = n + 2 + 1; % 步数
B_min = 10;        % 低于这个调制度的我们就认为它的相位信息不可靠
IT    = 0.5;       % 格雷码阈值
W     = 1280;      % 视场宽度

%% 02 相移法解码
files_phaseShift = cell(1, N);
for i = 1: N
    files_phaseShift{i} = strcat(data_folder, "/", int2str(i), ".bmp");
end
[pha_wrapped, B] = m_calc_warppred_phase(files_phaseShift, N);

%% 03 格雷码解码
files_grayCode = cell(1, num);
for i = 1: num
    files_grayCode{i} = strcat(data_folder, "/", int2str(i + N), ".bmp");
end
[Ks1, Ks2] = m_calc_gray_code(files_grayCode, IT, n);

%% 04 合成相位
mask1 = double(pha_wrapped <= pi / 2.);
mask2 = double((pi / 2 < pha_wrapped) & (pha_wrapped <= 3 * pi / 2.));
mask3 = double(pha_wrapped > 3 * pi / 2.);
pha = (pha_wrapped + 2. * pi * Ks2) .* mask1 + (pha_wrapped + 2. * pi * Ks1) .* mask2 + (pha_wrapped + 2. * pi * Ks2 - 2. * pi) .* mask3;
pha = pha / (2. ^ n) / (2. * pi);

% 与屏幕像素一一对应
ps = pha(1, :) *  W;

%% 05 查看相位结果
xs = 0: W - 1;  % 生成相位的时候，我们以0开头
figure; hold on; 
plot(xs, pha_wrapped(1,:) / (2 * pi) * 10);
plot(xs, Ks1(1, :));
plot(xs, Ks2(1, :)); 
plot(xs, pha(1, :) * 10);
legend("pha wrapped", "Ks1", "Ks2", "pha");
title("相移+格雷码"); 
figure(); plot(xs, ps - xs); title("像素误差");
figure(); mesh(pha); colorbar(); title("互补格雷码");
toc;