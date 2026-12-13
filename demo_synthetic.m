% New, independent, synthetic illustration (December 2026).
% NOT the original Simulink model or its training data.
% Requires MATLAB and Deep Learning Toolbox. Simulation only.
clear; clc;
rng(42,'twister');

% Simplified illustrative PV curve: I = Isc*(1 - (V/Voc)^shape).
% At MPP, V/Voc = (1/(shape+1))^(1/shape).
[G,T] = ndgrid(300:100:1100,15:5:55);
G = G(:);
T = T(:);
shape = 8;
Voc = 76 - 0.20*(T-25) + 1.5*log(G/1000);
Isc = 8*(G/1000).*(1+0.0005*(T-25));
Vmp = Voc*(1/(shape+1))^(1/shape);
Imp = Isc*(1-(Vmp./Voc).^shape);

% Illustrative ideal boost converter feeding a fixed resistive load.
% R_in = R_load*(1-D)^2. The values are not hardware design parameters.
Rload = 150;
Rmp = Vmp./Imp;
assert(all(Rmp < Rload),'Toy load does not cover the simulated MPP range.');
D = min(max(1-sqrt(Rmp/Rload),0.05),0.95);
X = [Vmp,Imp]';
Y = D';
assert(all(isfinite(X(:))) && all(Y >= 0.05 & Y <= 0.95));

% Ensure test inputs are not used by the training function for optimization.
n = numel(Y);
order = randperm(n);
nTrain = floor(0.70*n);
nValidation = floor(0.15*n);
trainInd = order(1:nTrain);
valInd = order(nTrain+1:nTrain+nValidation);
testInd = order(nTrain+nValidation+1:end);
% Train using train and validation samples only; keep test samples completely separate.
fitInd = [trainInd,valInd];
net = feedforwardnet(10,'trainlm');
net.divideFcn = 'divideind';
net.divideParam.trainInd = 1:nTrain;
net.divideParam.valInd = nTrain+1:numel(fitInd);
net.divideParam.testInd = [];
net.trainParam.showWindow = false;
[net,tr] = train(net,X(:,fitInd),Y(:,fitInd));

pred = min(max(net(X(:,testInd)),0.05),0.95);
truth = Y(testInd);
rmse = sqrt(mean((pred-truth).^2));
fprintf('Synthetic held-out duty RMSE: %.6f\n',rmse);
fprintf('Synthetic samples: %d train / %d validation / %d test\n',numel(trainInd),numel(valInd),numel(testInd));
assert(all(isfinite(pred)),'Invalid predictions.');
figure('Name','Synthetic duty regression');
scatter(truth,pred,35,'filled'); hold on;
plot([0 1],[0 1],'k--'); axis equal; xlim([0 1]); ylim([0 1]);
xlabel('Analytical toy target'); ylabel('ANN prediction');
title('Synthetic holdout only (not original training results)'); grid on;
