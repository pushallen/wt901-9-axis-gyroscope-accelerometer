function [verts, faces, faceColors, faceCenters, faceLabels] = createCube()
% Returns cube geometry, face colors, and label info

verts = [
    -0.5 -0.5 -0.5;
     0.5 -0.5 -0.5;
     0.5  0.5 -0.5;
    -0.5  0.5 -0.5;
    -0.5 -0.5  0.5;
     0.5 -0.5  0.5;
     0.5  0.5  0.5;
    -0.5  0.5  0.5
];

faces = [
    1 2 3 4;  % bottom
    5 6 7 8;  % top
    1 2 6 5;  % front
    2 3 7 6;  % right
    3 4 8 7;  % back
    4 1 5 8   % left
];

faceColors = [
    1 0 0;   % red
    0 1 0;   % green
    0 0 1;   % blue
    1 1 0;   % yellow
    1 0 1;   % magenta
    0 1 1    % cyan
];

faceLabels = {'Bottom','Top','Front','Right','Back','Left'};

% Compute face centers (average of 4 vertices)
faceCenters = zeros(size(faces,1), 3);
for i = 1:size(faces,1)
    faceCenters(i,:) = mean(verts(faces(i,:), :), 1);
end
end
