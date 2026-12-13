clear; clc;
modelName = "PV_ANN_Luo";
load_system(modelName);
Gblk = "PV_ANN_Luo/G";
Tblk = "PV_ANN_Luo/T";
G_list = [400 600 800 1000];
T_list = [25 35 45];
X = [];
Y = [];
for i = 1:numel(G_list)
 for j = 1:numel(T_list)
 set_param(Gblk,'Value',num2str(G_list(i)));
 set_param(Tblk,'Value',num2str(T_list(j)));
 out = sim(modelName);
 % Vpv and Ipv were saved as Structure With Time
 t = out.Vpv_ws.time;
 V = out.Vpv_ws.signals.values;
 I = out.Ipv_ws.signals.values;
 % duty was saved as Timeseries
 D = out.duty_ws.Data;
 % Take the last 20% of the simulation as steady-state
 idx = t > 0.8*t(end);
 V_ss = mean(V(idx));
 I_ss = mean(I(idx));
 D_ss = mean(D(idx));
 % ANN inputs: Vpv and Ipv
 % ANN target: duty cycle
 X = [X; V_ss I_ss];
 Y = [Y; D_ss];
 fprintf("OK: G=%d T=%d\n", G_list(i), T_list(j));
 end
end
save('ANN_training_data.mat','X','Y','G_list','T_list');
disp("DATA SAVED SUCCESSFULLY");
disp("size(X) = ");
disp(size(X));
disp("size(Y) = ");
disp(size(Y));
