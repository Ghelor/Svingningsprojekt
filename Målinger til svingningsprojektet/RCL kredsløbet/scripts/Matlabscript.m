% Generate the report figures for the RCL experiment.
% Experiment 2 figures are maintained in RCLMethod2Figures.m.

scriptFolder = fileparts(mfilename('fullpath'));
addpath(scriptFolder);
folderCleanup = onCleanup(@() rmpath(scriptFolder));
RCLMethod2Figures();
