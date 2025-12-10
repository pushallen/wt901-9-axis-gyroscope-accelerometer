% visualize_imu_with_cube.m
% Animates IMU orientation as a colored, labeled cube

%% Load IMU CSV Data
filename = 'imu_log.csv';
opts = detectImportOptions(filename);
data = readtable(filename, opts);

% Extract angles and time
t_ms   = data.Time_ms;
roll   = data.Roll_deg;
pitch  = data.Pitch_deg;
yaw    = data.Yaw_deg;
t_sec  = (t_ms - t_ms(1)) / 1000;

% Convert to quaternions: yaw-pitch-roll ('ZYX') in radians
eulZYX = deg2rad([yaw, pitch, roll]);  % rows: [Z Y X]
quats = eul2quat(eulZYX, 'ZYX');       % [w x y z]

%% Set Up 3D Scene
figure('Color','w','Name','IMU Cube Visualization');
ax = axes;
axis(ax, [-1 1 -1 1 -1 1]*1.5);
axis equal
grid on
xlabel('X'); ylabel('Y'); zlabel('Z');
view(3);
title('WT901 IMU Orientation (Cube)');

% World frame (static)
hold on;
qX = quiver3(0,0,0,1,0,0,'r','LineWidth',1);
qY = quiver3(0,0,0,0,1,0,'g','LineWidth',1);
qZ = quiver3(0,0,0,0,0,1,'b','LineWidth',1);

% Create cube transform
cubeT = hgtransform('Parent', ax);

% Get cube geometry + face colors + labels
[cubeVerts, cubeFaces, cubeColors, faceCenters, faceLabels] = createCube();

% Draw cube
patch('Vertices', cubeVerts, ...
      'Faces', cubeFaces, ...
      'FaceVertexCData', cubeColors, ...
      'FaceColor', 'flat', ...
      'FaceAlpha', 0.8, ...
      'EdgeColor', 'k', ...
      'Parent', cubeT);

% Add rotating face labels
labelHandles = gobjects(6,1);
for i = 1:6
    labelHandles(i) = text( ...
        faceCenters(i,1), faceCenters(i,2), faceCenters(i,3), ...
        faceLabels{i}, ...
        'Parent', cubeT, ...
        'FontSize', 10, ...
        'FontWeight', 'bold', ...
        'HorizontalAlignment', 'center', ...
        'Color', 'k' ...
    );
end

legend([qX qY qZ], {'World X','World Y','World Z'});

%% Animate orientation
for k = 1:length(t_sec)
    % Convert quaternion to rotation matrix
    R = quat2rotm(quats(k,:));
    T = eye(4); T(1:3,1:3) = R;
    cubeT.Matrix = T;

    drawnow limitrate
    if k < length(t_sec)
        pause(t_sec(k+1) - t_sec(k));
    end
end
