% Generate the forced-response figures used in the report.
% Run this file from any folder; paths are resolved relative to this script.

scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
plotFolder = fullfile(projectFolder, 'plots');

if ~isfolder(dataFolder)
    error('ForcedResponsePlots:MissingDataFolder', ...
        'Could not find the measurement data folder: %s', dataFolder);
end

generateForcedResponsePlots(dataFolder, plotFolder);
