% 函数：生成N步相移相移条纹
function [Is, Is_img] = m_make_phase_shift_patterns(A, B, T, N, W, H)
    Is = cell(N, 1);
    Is_img = zeros(N, H, W);
    xs = 0: W - 1;
    f = W / T;
    for k = 0: N - 1
        I = A + B * cos(2. * f * xs / W * pi  - 2. * k / N * pi);
        Is{k + 1} = I;
        Is_img(k + 1, :, :) =  repmat(Is{k + 1} / 255., H, 1);
    end
end
