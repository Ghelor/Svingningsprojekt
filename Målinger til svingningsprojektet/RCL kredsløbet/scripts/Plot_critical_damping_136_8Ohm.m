% Regenerate the grouped near-critical transient-response PDF.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
if ~isfolder(dataFolder)
    error('CriticalDamping:MissingDataFolder', ...
        'Could not find the measurement data folder: %s', dataFolder);
end
plotFolder = fullfile(projectFolder, 'plots');
if ~isfolder(plotFolder)
    mkdir(plotFolder);
end
generateTransientResponseFigures(dataFolder, plotFolder, 'near_critical');
