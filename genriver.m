function Obstacle_Area = genriver()
% kích thước ma trận
Nx = 50;
Ny = 50;
Nz = 30;

% tọa độ không gian
[x, y, z] = ndgrid(1:Nx, 1:Ny, 1:Nz);

% tâm Obstacle_Area
cx = Nx / 2;
cz = Nz / 2;

% bán kính Obstacle_Area và biên độ nhiễu
r = 20;
%noise_amplitude = 3;

% khởi tạo ma trận vật cản
terrain = ones(Nx, Ny, Nz);

for k = 1:Ny
    % khoảng cách tới tâm
    dist = sqrt((x(:,k,:) - cx).^2 + (z(:,k,:) - cz).^2);

    % tạo nhiễu ngẫu nhiên trơn (dùng interp để làm mịn)
%     base_noise = randn(ceil(Nx/10), ceil(Nz/10));
%     smooth_noise = imresize(base_noise, [Nx Nz], 'bilinear');
    
    % scale nhiễu
    % noise_map = noise_amplitude * smooth_noise;
    noise_map = rand([50 1 30]);

    % điểm không phải vật cản nếu dist < r + noise
    terrain(:,k,:) = dist > (r + noise_map);
end

Obstacle_Area= terrain(:,:,1:Nz/2);
Obstacle_Area(:,:,1)=1;

% plot environment
% isosurface(0:size(Obstacle_Area,2)-1, 0:size(Obstacle_Area,1)-1, 0:size(Obstacle_Area,3)-1, Obstacle_Area, 0.5);
% axis equal;

