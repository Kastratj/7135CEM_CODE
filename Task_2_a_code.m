% Create Mamdani FIS
fis = mamfis('Name','ControlFLC');

%% === Input 1: TempDifference ===
fis = addInput(fis, [-30 30], 'Name', 'TempDifference');
fis = addMF(fis, 'TempDifference', 'trapmf', [-30 -30 -15 -5], 'Name', 'TooHot');
fis = addMF(fis, 'TempDifference', 'trimf', [-7 0 7], 'Name', 'Comfortable');
fis = addMF(fis, 'TempDifference', 'trapmf', [5 15 30 30], 'Name', 'TooCold');

%% === Input 2: User Activity ===
fis = addInput(fis,[0 10],'Name','UserActivity');
fis = addMF(fis,'UserActivity','trapmf',[0 0 2 4],'Name','Low');
fis = addMF(fis,'UserActivity','trimf',[3 5 7],'Name','Medium');
fis = addMF(fis,'UserActivity','trapmf',[6 8 10 10],'Name','High');

%% === Input 3: Humidity ===
fis = addInput(fis,[20 90],'Name','Humidity');
fis = addMF(fis,'Humidity','trapmf',[20 20 30 40],'Name','Dry');
fis = addMF(fis,'Humidity','trimf',[35 50 65],'Name','Comfortable');
fis = addMF(fis,'Humidity','trapmf',[60 75 90 90],'Name','Humid');

%% === Input 4: CO2 ===
fis = addInput(fis, [0 5000], 'Name', 'CO2'); 
fis = addMF(fis, 'CO2', 'trapmf', [0 0 580 1020], 'Name', 'Good');
fis = addMF(fis, 'CO2', 'trapmf', [800 1020 1480 1520], 'Name', 'Moderate');
fis = addMF(fis, 'CO2', 'trapmf', [1480 2000 5000 5000], 'Name', 'Unhealthy');

%% === Input 5: CO ===
fis = addInput(fis, [0 50], 'Name', 'CO'); 
fis = addMF(fis, 'CO', 'trapmf', [0 0 1.8 8.5], 'Name', 'Good');
fis = addMF(fis, 'CO', 'trapmf', [7 8.5 9 10], 'Name', 'Moderate');
fis = addMF(fis, 'CO', 'trapmf', [9 20 50 50], 'Name', 'Unhealthy');

%% === Output1: TempControl ===
fis = addOutput(fis, [-10 10], 'Name', 'TempControl');
fis = addMF(fis,'TempControl','trapmf',[-10 -10 -8 -5],'Name','StrongCool');
fis = addMF(fis,'TempControl','trimf',[-6 -3 0],'Name','Cool');
fis = addMF(fis,'TempControl','trimf',[-1 0 1],'Name','NoChange');
fis = addMF(fis,'TempControl','trimf',[0 3 6],'Name','Heat');
fis = addMF(fis,'TempControl','trapmf',[5 8 10 10],'Name','StrongHeat');

%% === Output2: Ventilation ===
fis = addOutput(fis, [0 3], 'Name', 'Ventilation');
fis = addMF(fis, 'Ventilation', 'trapmf', [-0.5 -0.5 0 0.5], 'Name', 'NoVent');
fis = addMF(fis, 'Ventilation', 'trimf', [0.5 1 1.5], 'Name', 'LowVent');
fis = addMF(fis, 'Ventilation', 'trimf', [1.5 2 2.5], 'Name', 'MediumVent');
fis = addMF(fis, 'Ventilation', 'trapmf', [2.5 3 3.5 3.5], 'Name', 'HighVent');

%% === Rules  ===
ruleList = [

    "If TempDifference is TooCold and UserActivity is Low and Humidity is Dry then TempControl is StrongHeat" 
    "If TempDifference is TooCold and UserActivity is Low and Humidity is Comfortable then TempControl is StrongHeat" 
    "If TempDifference is TooCold and UserActivity is Low and Humidity is Humid then TempControl is Heat" 

    "If TempDifference is TooCold and UserActivity is Medium and Humidity is Dry then TempControl is StrongHeat" 
    "If TempDifference is TooCold and UserActivity is Medium and Humidity is Comfortable then TempControl is Heat" 
    "If TempDifference is TooCold and UserActivity is Medium and Humidity is Humid then TempControl is Heat" 

    "If TempDifference is TooCold and UserActivity is High and Humidity is Dry then TempControl is Heat" 
    "If TempDifference is TooCold and UserActivity is High and Humidity is Comfortable then TempControl is Heat" 
    "If TempDifference is TooCold and UserActivity is High and Humidity is Humid then TempControl is NoChange" 

    "If TempDifference is Comfortable and UserActivity is Low and Humidity is Dry then TempControl is StrongHeat" 
    "If TempDifference is Comfortable and UserActivity is Low and Humidity is Comfortable then TempControl is Heat" 
    "If TempDifference is Comfortable and UserActivity is Low and Humidity is Humid then TempControl is NoChange"

    "If TempDifference is Comfortable and UserActivity is Medium and Humidity is Dry then TempControl is Heat" 
    "If TempDifference is Comfortable and UserActivity is Medium and Humidity is Comfortable then TempControl is NoChange" 
    "If TempDifference is Comfortable and UserActivity is Medium and Humidity is Humid then TempControl is Cool" 

    "If TempDifference is Comfortable and UserActivity is High and Humidity is Dry then TempControl is NoChange" 
    "If TempDifference is Comfortable and UserActivity is High and Humidity is Comfortable then TempControl is Cool" 
    "If TempDifference is Comfortable and UserActivity is High and Humidity is Humid then TempControl is StrongCool" 

    "If TempDifference is TooHot and UserActivity is Low and Humidity is Dry then TempControl is NoChange" 
    "If TempDifference is TooHot and UserActivity is Low and Humidity is Comfortable then TempControl is Cool" 
    "If TempDifference is TooHot and UserActivity is Low and Humidity is Humid then TempControl is Cool" 

    "If TempDifference is TooHot and UserActivity is Medium and Humidity is Dry then TempControl is Cool" 
    "If TempDifference is TooHot and UserActivity is Medium and Humidity is Comfortable then TempControl is Cool" 
    "If TempDifference is TooHot and UserActivity is Medium and Humidity is Humid then TempControl is StrongCool" 

    "If TempDifference is TooHot and UserActivity is High and Humidity is Dry then TempControl is Cool" 
    "If TempDifference is TooHot and UserActivity is High and Humidity is Comfortable then TempControl is StrongCool" 
    "If TempDifference is TooHot and UserActivity is High and Humidity is Humid then TempControl is StrongCool" 

    "If CO2 is Good and CO is Good and UserActivity is Low then Ventilation is NoVent"
    "If CO2 is Good and CO is Good and UserActivity is Medium then Ventilation is NoVent"
    "If CO2 is Good and CO is Good and UserActivity is High then Ventilation is LowVent"

    "If CO2 is Good and CO is Moderate and UserActivity is Low then Ventilation is LowVent"
    "If CO2 is Good and CO is Moderate and UserActivity is Medium then Ventilation is LowVent"
    "If CO2 is Good and CO is Moderate and UserActivity is High then Ventilation is MediumVent"

    "If CO2 is Good and CO is Unhealthy and UserActivity is Low then Ventilation is HighVent"
    "If CO2 is Good and CO is Unhealthy and UserActivity is Medium then Ventilation is HighVent"
    "If CO2 is Good and CO is Unhealthy and UserActivity is High then Ventilation is HighVent"

    "If CO2 is Moderate and CO is Good and UserActivity is Low then Ventilation is LowVent"
    "If CO2 is Moderate and CO is Good and UserActivity is Medium then Ventilation is LowVent"
    "If CO2 is Moderate and CO is Good and UserActivity is High then Ventilation is MediumVent"

    "If CO2 is Moderate and CO is Moderate and UserActivity is Low then Ventilation is LowVent"
    "If CO2 is Moderate and CO is Moderate and UserActivity is Medium then Ventilation is MediumVent"
    "If CO2 is Moderate and CO is Moderate and UserActivity is High then Ventilation is HighVent"

    "If CO2 is Moderate and CO is Unhealthy and UserActivity is Low then Ventilation is HighVent"
    "If CO2 is Moderate and CO is Unhealthy and UserActivity is Medium then Ventilation is HighVent"
    "If CO2 is Moderate and CO is Unhealthy and UserActivity is High then Ventilation is HighVent"

    "If CO2 is Unhealthy and CO is Good and UserActivity is Low then Ventilation is HighVent"
    "If CO2 is Unhealthy and CO is Good and UserActivity is Medium then Ventilation is HighVent"
    "If CO2 is Unhealthy and CO is Good and UserActivity is High then Ventilation is HighVent"

    "If CO2 is Unhealthy and CO is Moderate and UserActivity is Low then Ventilation is HighVent"
    "If CO2 is Unhealthy and CO is Moderate and UserActivity is Medium then Ventilation is HighVent"
    "If CO2 is Unhealthy and CO is Moderate and UserActivity is High then Ventilation is HighVent"

    "If CO2 is Unhealthy and CO is Unhealthy and UserActivity is Low then Ventilation is HighVent"
    "If CO2 is Unhealthy and CO is Unhealthy and UserActivity is Medium then Ventilation is HighVent"
    "If CO2 is Unhealthy and CO is Unhealthy and UserActivity is High then Ventilation is HighVent"

    
];
fis = addRule(fis, ruleList);

%% === Plot Membership Functions ===
figure;
plotmf(fis, 'input', 1); title('TempDifference Memberships');
figure;
plotmf(fis, 'input', 2); title('UserActivity Memberships');
figure;
plotmf(fis, 'input', 3); title('Humidity Memberships');

figure;
plotmf(fis, 'input', 4); title('Carbon Dioxide Memberships');
figure;
plotmf(fis, 'input', 5); title('Carbon Monoxide Memberships');

figure; plotmf(fis, 'output', 1); title('TempControl Output Memberships');
figure; plotmf(fis, 'output', 2); title('Ventilation Output Memberships');

%% === Surface Plots ===
figure; gensurf(fis, [1 2], 1, 50, [NaN NaN 50 1020 8.5]); title('TempDiff vs Activity (Humidity=50%)'); view(225, 30);
figure; gensurf(fis, [1 3], 1, 50, [NaN 5 NaN 1020 8.5]); title('TempDiff vs Humidity (Activity=5)'); view(225, 30);
figure; gensurf(fis, [2 3], 1, 50, [0 NaN NaN 1020 8.5]); title('Activity vs Humidity (TempDiff=0)'); view(145, 30);

figure; gensurf(fis, [2 4], 2, 50, [0 NaN 50 NaN 8.5]); title('Activity vs CO2 (CO = 8.5%)'); view(315, 30);
figure; gensurf(fis, [2 5], 2, 50, [0 NaN 50 1020 NaN]); title('Activity vs CO (CO2 = 1020)'); view(315, 30);
figure; gensurf(fis, [4 5], 2, 50, [0 5 50 NaN NaN]); title('CO2 vs CO (Activity = 5)'); view(315, 30);
%% === Sample Input ===
% Raw Inputs
AmbientTemp = 12;
PreferredTemp = 21;
UserActivity = 2;
Humidity = 80;
Co2 = 1020;
Co = 6;

% Derived TempDifference
TempDifference = PreferredTemp - AmbientTemp;

% Evaluate FIS
inputVector = [TempDifference, UserActivity, Humidity, Co2, Co];
output = evalfis(fis, inputVector);
disp(['Control Output: ', num2str(output)]);

%% === View Fuzzy ===
fuzzy(fis)