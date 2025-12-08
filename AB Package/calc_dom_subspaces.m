function dom_sub = calc_dom_subspaces(data_var,T)
% The following function computes dominant dFC subspaces using PCA 
% Last update: 15/07/21
% Author: Nisha Sastry
%
% Input: 
% Data-variable (data_var) format: A cell array of dimension no_of_subjects X 2.
% Each cell contains {(subject_ID,time series)}. 
% timeseries matrix is of the dimension (timepoints X ROIs)
%
% T: timepoints
%
% Output: 4D matrix containing dominant dFC subspaces estimated per subject
% at every timepoint
% 
% External files required: Yes
% add adif.m, demean.m to MATLAB path
%
%
% initialise parameters
disp('inititalising the parameters');
N_sub=length(data_var); %number of subjects
N=116;% Number of AAL brain areas considered 
Tmax=T; % Tmax=261 for smt and rest; Tmax=193 for movie
Phases=zeros(N,Tmax);
Leading_Eig=zeros(N_sub,Tmax,N);
Var_Eig=zeros(N_sub,Tmax);
FCD_eig =zeros(N_sub,Tmax-2,Tmax-2);

for s=1:N_sub
    
    % Load BOLD data and save it as "signaldata'
    signaldata=demean(detrend(data_var{s,2}));
    
    % Get the Phase of BOLD data
    disp('calculating phase coherence of BOLD');
    for seed=1:N
        timeseriedata=demean(detrend(signaldata(:,seed)));
        Phases(seed,:) = angle(hilbert(timeseriedata));
    end
    
    %calculate BOLD phase coherence 
    iFC=zeros(N); 
    for t=1:Tmax
        for n=1:N
            for p=1:N
                iFC(n,p)=cos(adif(Phases(n,t),Phases(p,t)));  
                dfc(n,p,t)=cos(adif(Phases(n,t),Phases(p,t)));
            end
        end
        
    % remove all rows with all nans
    iFC( all( isnan( iFC ), 2 ), : ) = []; 
    iFC( :, all( isnan( iFC ), 1 ) ) = [];
    
   
    % extract Dominant dFCs 
    disp('extracting first three dominant dFC subspaces');
    
    % PCA
    [COEFF, SCORE, LATENT] = pca(iFC); 
    
    % calculate eigen values and eigen vectors of the covariance matrix
    cov_mat=cov(iFC);
    [V,D]=eig(cov_mat);
    
    % percentage of variance explained by principle components 
     a(s,t,:)=LATENT/sum(LATENT);
     
    % PCA variance 
    
%    sub1=squeeze(a(1,:,:));
%    figure;imagesc(sub1);colormap;axis xy
%    figure;pareto(LATENT);
    
    % consider first three leading eigen vectors
    redDim = COEFF(:,1:3);  
    redVec = iFC*redDim; 
    Leading_subspace(s,t,:,:)=redVec;
    end
end
dom_sub = Leading_subspace;
end