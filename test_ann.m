load('trained_ANN.mat','net')
% Manual test example:
% Input vector = [Vpv; Ipv]
net([60;4])
