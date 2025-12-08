clc;
clear all;
close all

numAD = 61;
numMCI = 61;
numNC = 61;

for sub = 1:numAD
    disp(['Processing AD subject ', num2str(sub)]);
    
    if sub < 10
        str = ['D:\PJT\ROI62\AD\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = ['D:\PJT\ROI62\AD\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    ts = detrend(BOLD_time_series);
    
    window_size = 5;
    
    for i = 1:(140 - window_size) % 135 time slices
        [fc, pval] = corrcoef(BOLD_time_series(i:i+window_size, :));
        [coeff, score, ~] = pca(fc);
        reduced_data = score(:, 1:3); % reduced_data is 3 x 120
        stream_fc(i,:,:)=reduced_data; % 135 x 3 x 120
    end
    
    Dist_Euc = zeros(135,135);
    Dist_Ang = zeros(135,135);
    % Dist_Maha = zeros(135,135);
    
    for i = 1:(140 - window_size)-1
        A_vec = squeeze(stream_fc(i,:,:));
        for j = i+1:(140 - window_size)
            B_vec = squeeze(stream_fc(j,:,:));
                % Euclidean Distance
                Dist_Euc(i, j) = sqrt(sum((A_vec - B_vec).^2,'all'));
                % Angular Distance
                A_flat = A_vec(:);  % Flatten to 360x1
                B_flat = B_vec(:);  % Flatten to 360x1
                cosine_similarity = dot(A_flat,B_flat) / (norm(A_flat) * norm(B_flat));
                Dist_Ang(i, j) = acos(cosine_similarity);
                % Mahalanobis Distance
                % combined_data = [A_flat, B_flat]';
                % covariance_matrix = cov(combined_data);
                % mean_A = mean(A_flat);
                % mean_B = mean(B_flat);
                % Dist_Maha(i, j) = sqrt((A_flat - B_flat)' * inv(covariance_matrix) * (A_flat - B_flat));
        end
    end
    ent_Euc_AD(sub) = entropy(Dist_Euc);
    ent_Ang_AD(sub) = entropy(Dist_Ang);
end

for sub = 1:numMCI
    disp(['Processing MCI subject ', num2str(sub)]);
    
    if sub < 10
        str = ['D:\PJT\ROI62\MCI\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = ['D:\PJT\ROI62\MCI\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    ts = detrend(BOLD_time_series);
    
    window_size = 5;
    
    for i = 1:(140 - window_size) % 135 time slices
        [fc, pval] = corrcoef(BOLD_time_series(i:i+window_size, :));
        [coeff, score, ~] = pca(fc);
        reduced_data = score(:, 1:3); % reduced_data is 3 x 120
        stream_fc(i,:,:)=reduced_data; % 135 x 3 x 120
    end
    
    Dist_Euc = zeros(135,135);
    Dist_Ang = zeros(135,135);
    % Dist_Maha = zeros(135,135);
    
    for i = 1:(140 - window_size)-1
        A_vec = squeeze(stream_fc(i,:,:));
        for j = i+1:(140 - window_size)
            B_vec = squeeze(stream_fc(j,:,:));
                % Euclidean Distance
                Dist_Euc(i, j) = sqrt(sum((A_vec - B_vec).^2,'all'));
                % Angular Distance
                A_flat = A_vec(:);  % Flatten to 360x1
                B_flat = B_vec(:);  % Flatten to 360x1
                cosine_similarity = dot(A_flat,B_flat) / (norm(A_flat) * norm(B_flat));
                Dist_Ang(i, j) = acos(cosine_similarity);
                % Mahalanobis Distance
                % combined_data = [A_flat, B_flat]';
                % covariance_matrix = cov(combined_data);
                % mean_A = mean(A_flat);
                % mean_B = mean(B_flat);
                % Dist_Maha(i, j) = sqrt((A_flat - B_flat)' * inv(covariance_matrix) * (A_flat - B_flat));
        end
    end
    ent_Euc_MCI(sub) = entropy(Dist_Euc);
    ent_Ang_MCI(sub) = entropy(Dist_Ang);
end

for sub = 1:numNC
    disp(['Processing NC subject ', num2str(sub)]);
    
    if sub < 10
        str = ['D:\PJT\ROI62\CN\Corrected_ROI_Subject00', num2str(sub), '_Condition000.mat'];
    else
        str = ['D:\PJT\ROI62\CN\Corrected_ROI_Subject0', num2str(sub), '_Condition000.mat'];
    end
    
    data = importdata(str);
    data = data.data;
    BOLD_time_series = cell2mat(data(4:123));
    ts = detrend(BOLD_time_series);
    
    window_size = 5;
    
    for i = 1:(140 - window_size) % 135 time slices
        [fc, pval] = corrcoef(BOLD_time_series(i:i+window_size, :));
        [coeff, score, ~] = pca(fc);
        reduced_data = score(:, 1:3); % reduced_data is 3 x 120
        stream_fc(i,:,:)=reduced_data; % 135 x 3 x 120
    end
    
    Dist_Euc = zeros(135,135);
    Dist_Ang = zeros(135,135);
    % Dist_Maha = zeros(135,135);
    
    for i = 1:(140 - window_size)-1
        A_vec = squeeze(stream_fc(i,:,:));
        for j = i+1:(140 - window_size)
            B_vec = squeeze(stream_fc(j,:,:));
                % Euclidean Distance
                Dist_Euc(i, j) = sqrt(sum((A_vec - B_vec).^2,'all'));
                % Angular Distance
                A_flat = A_vec(:);  % Flatten to 360x1
                B_flat = B_vec(:);  % Flatten to 360x1
                cosine_similarity = dot(A_flat,B_flat) / (norm(A_flat) * norm(B_flat));
                Dist_Ang(i, j) = acos(cosine_similarity);
                % Mahalanobis Distance
                % combined_data = [A_flat, B_flat]';
                % covariance_matrix = cov(combined_data);
                % mean_A = mean(A_flat);
                % mean_B = mean(B_flat);
                % Dist_Maha(i, j) = sqrt((A_flat - B_flat)' * inv(covariance_matrix) * (A_flat - B_flat));
        end
    end
    ent_Euc_NC(sub) = entropy(Dist_Euc);
    ent_Ang_NC(sub) = entropy(Dist_Ang);
end

ent_Ang = [ent_Ang_NC'; ent_Ang_MCI'; ent_Ang_AD'];
grp = [ones(size(ent_Ang_NC')); 2.*ones(size(ent_Ang_MCI')); 3.*ones(size(ent_Ang_AD'))];
box_ent_Ang=boxplot(ent_Ang, grp, labels={'NC','MCI','AD'})
set(box_ent_Ang,'linewidth',2);
fontsize(15,"points")
ylabel('Angluar Entropy') 
figure;

ent_Euc = [ent_Euc_NC'; ent_Euc_MCI'; ent_Euc_AD'];
grp = [ones(size(ent_Euc_NC')); 2.*ones(size(ent_Euc_MCI')); 3.*ones(size(ent_Euc_AD'))];
box_ent_Euc=boxplot(ent_Euc, grp, labels={'NC','MCI','AD'})
set(box_ent_Euc,'linewidth',2);
fontsize(15,"points")
ylabel('Euclidean Entropy') 
figure;