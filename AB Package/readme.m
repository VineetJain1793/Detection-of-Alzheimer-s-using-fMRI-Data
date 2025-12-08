%% This script outlines the usage of the Toolbox dFCstability
% Author: Nisha Sastry 
% Lastest update: 16/07/21

% There are three major steps for computing temporal stability of DFC
%  1. Calculate dominant dFC subspaces using dimension reduction techniques
%       We use PCA (function name: calc_dom_subspaces.m)
%  2. Estimation of Temporal stability using  Principle angle and
%       Mahalanobis distance (function name: calc_temp_stability.m)
%  3. Estimate stochastic characteristics of  time varying measures of
%       temporal stability: Principle angle and Mahalanobis distance
%       (function name: calc_stochastic_charac.m)
%-------------------------------------------------------------------------------------
% Input variables:
%
% Data-variable (datavar) format: A cell array of dimension no_of_subjects X 2.
% Each cell contains {(subject_ID,time series)}. 
% timeseries matrix is of the dimension (timepoints X ROIs)
%
% Tmax (timepoints)

% Example data-variable used in the manuscript:

% Pre-processed, AAL parcellated fMRI timeseries data from 
% Cam-CAN data repository of resting state, passive movie watching task and
% sensori-motor task of young and old adults

% data-variables (datavar): rest_old, rest_young; movie_old, movie_young; smt_old,
% smt_young 
% 
% Tmax(No of timepoints): 261 (rest and smt)
%                       : 193 (movie watching task)

%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Step 1: Calculate dominant dFC subspaces
%
% Arrange data-variables in the required format and load them.
% Add adif.m, demean.m, calc_dom_subspaces.m to MATLAB path
% calc_dom_subspaces calculates subject-wise dominant dFC subspaces
% 
% input to the function: datavar, Tmax
% output: 4D matrix containing dominant dFC subspaces estimated per subject
% at every timepoint
%
% 
% leading_subspace = calc_dom_subspaces(rest_young,261);
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Step 2: Calculate temporal stability of dominant DFC subspaces

% Temporal stability is deduced from the the temporal dynamics matrix that can be constructed
% using two alternative measures - Mahalanobis distance / Angular distance b/w dominant
% dFC subspaces
% Main source code is calc_temp_stability(data_var,T,leading_subspace)
% Select option 1 for Angular distance
% Select option 2 for Mahalanobis distance

% Load leading_subspace and corresponding datavar
% Add calc_temp_stability.m, mahal1.m to the MATLAB path
%
% input to the function: datavar, Tmax, leading_subspace
% output: 2D Temporal dynamics matrix, where each entry is the angular 
%             distance/ Mahalanobis distane between dominant dFC subspaces,
%             averaged across all subjects of dimension timepoint X timepoint
%
% Also in calc_temp_stability.m: 3D temporal dynamics matrices of every 
%         subject of the dimension no_of_subjects X timepoints X timepoints
%
% (1) Estimate angular distance
%
%     TDM_pa=calc_temp_stability(rest_young,261,leading_subspace);
%
%     Display temporal dynamics matrices:
%
%     figure;imagesc(TDM_pa);colormap(jet);colorbar;axis xy
%     xlabel('Time'); ylabel('Time');
%     caxis([0 1.4]);
%
%
% (2) Estimate mahalanobis distance
%
%      TDM_md= calc_temp_stability(rest_young,261,leading_subspace);
%
%      Display temporal dynamics matrices:
%    
%      figure;imagesc(TDM_md);colormap(jet);colorbar;axis xy
%      xlabel('Time'); ylabel('Time');caxis([0.5 2.5])
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Step 3: Estimate stochastic characteristics 
%
% Load    2D temporal dynamcis matrices (avgd across all subjects)
%         3D temporal dynamics matrices (for every subject)
% 
%  Temporal dynamics matrices (TDM) can be computed from either using angular distance 
%  or Mahalanobis distance in Step 2
% 
% Stochastic chracterization can be done in two ways 
% i) computing the entropy of TDM ii) Modelling TDM as time-varying AR process
%
% Main source code is calc_stochastic_charac.m(rest_all,task1_all,task2_all,rest,task1,task2)
% Select option 1 for computing entropy of TDM
% Select option 2 for Modelling TDM as time-varying AR process
%
%
% input: 2D and 3D temporal dynamics matrices
%
%
% (1)Estimate entropy 
%
%  output: a vector of dimension 1 X no_of_conditions containing estimated
%  entropy and standard deviation 
%
% (example shown only for angular distance. run the same for mahalanobis
%  distance)
%
% [old_ent,old_sd,e_restold,e_task1old,e_task2old]=calc_stochastic_charac(pa_restold_all,pa_movieold_all,pa_smtold_all,pa_restold,pa_movieold,pa_smtold);
% [young_ent,young_sd,e_resty,e_task1y,e_task2y]=calc_stochastic_charac(pa_restyoung_all,pa_movieyoung_all,pa_smtyoung_all,pa_restyoung,pa_movieyoung,pa_smtyoung);
%
%
% Display:
% 
% err=old_sd;
% err1=young_sd;
% figure;
% errorbar(old_ent,err,'-s','MarkerSize',10,...
% 'MarkerEdgeColor',[0.9961,0.961,0.3843],'MarkerFaceColor',[0.1020,0.5216,1])
% xlim([0 6]);
% ylim([2 7]);
% hold on;errorbar(young_ent,err1,'-s','MarkerSize',10,...
% 'MarkerEdgeColor',[0.8275,0.3725,0.7176],'MarkerFaceColor',[0.8314,0.0667,0.3490])
% grid on
% legend({'old','young'},'Location','northeast');
% ylabel('Entropy','FontSize',14,'Fontweight','bold');
% xlabel('rest  movie  smt','FontSize',14,'Fontweight','bold');
%
%
%
% (2) AR model
% 
%  output: Plots describing AIC values and model order of TDMs
%
% (example shown only for angular distance. run the same for mahalanobis
%  distance)
%
% [old_ent,old_sd,e_restold,e_task1old,e_task2old]=calc_stochastic_charac(pa_restold_all,pa_movieold_all,pa_smtold_all,pa_restold,pa_movieold,pa_smtold);
%
%---------------------------------------------------------------------------------

