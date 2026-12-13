clear; clc;
modelName = "PV_ANN_Luo";
load_system(modelName);
Gblk = "PV_ANN_Luo/G";
Tblk = "PV_ANN_Luo/T";
G_list = [400 600 800 1000];
set_param(Tblk,'Value','25'); % keep temperature constant for this sweep
Results = zeros(numel(G_list),5); % [G, Vout, Vpv, Ipv, Ppv]
for k = 1:numel(G_list)
 set_param(Gblk,'Value',num2str(G_list(k)));
 out = sim(modelName);
 t = out.Vout_ws.time;
 Vout = out.Vout_ws.signals.values;
 Vpv = out.Vpv_ws.signals.values;
 Ipv = out.Ipv_ws.signals.values;
 Ppv = out.Ppv_ws.signals.values;
 idx = t > 0.8*t(end);
 Results(k,:) = [G_list(k), mean(Vout(idx)), mean(Vpv(idx)), ...
 mean(Ipv(idx)), mean(Ppv(idx))];
end
ResultsTable = array2table(Results, ...
 'VariableNames', {'G_Wm2','Vout_V','Vpv_V','Ipv_A','Ppv_W'});
disp(ResultsTable)
