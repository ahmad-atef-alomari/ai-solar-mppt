clear; clc;
load('ANN_training_data.mat');
% Neural Network Toolbox expects data as: features x samples
inputs = X';
targets = Y';
% Create feedforward neural network with 10 hidden neurons
net = feedforwardnet(10);
% Data division
net.divideFcn = 'dividerand';
net.divideParam.trainRatio = 0.70;
net.divideParam.valRatio = 0.15;
net.divideParam.testRatio = 0.15;
% Training and performance functions
net.trainFcn = 'trainlm';
net.performFcn = 'mse';
% Train the ANN
[net,tr] = train(net, inputs, targets);
% Test network on training data
outputs = net(inputs);
% Calculate mean squared error
mse_error = mse(net, targets, outputs);
save('trained_ANN.mat','net','tr','mse_error');
disp("Training finished");
disp("MSE error = ");
disp(mse_error);
