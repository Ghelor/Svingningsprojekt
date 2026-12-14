% Generate grouped measured transient-response plots.
scriptFolder = fileparts(mfilename('fullpath'));
projectFolder = fileparts(scriptFolder);
dataFolder = fullfile(projectFolder, 'data');
if ~isfolder(dataFolder)
    oneDriveFolder = getenv('OneDrive');
    if isempty(oneDriveFolder)
        error('TransientTheory:MissingDataFolder', ...
            'The local data folder is missing and OneDrive is not configured.');
    end
    dataFolder = fullfile(oneDriveFolder, ...
        'Målinger til svingningsprojektet', 'RCL kredsløbet');
end
plotFolder = fullfile(projectFolder, 'plots');
if ~isfolder(plotFolder)
    mkdir(plotFolder);
end
generateTransientResponseFigures(dataFolder, plotFolder);
