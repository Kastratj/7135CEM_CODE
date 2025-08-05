global initial_flag

% Settings
functions = {@wrap_sphere, @wrap_ackley_rot, @wrap_weierstrass};
func_names = {'Sphere', 'Ackley', 'Weierstrass'};
dimensions = [2, 10];  % dimensions to test
runs = 15;             % number of runs per setting

% Boundaries for each function (from your benchmark code)
bounds = {
    [-100, 100],   % Sphere
    [-32, 32],   % Ackley
    [-0.5, 0.5]    % Weierstrass
};

% GA options
options = optimoptions('ga', 'Display', 'none', 'MaxGenerations', 200, ...
    'PopulationSize', 50);

results = struct();

for f_idx = 1:length(functions)
    func = functions{f_idx};
    lb = repmat(bounds{f_idx}(1), 1, max(dimensions));
    ub = repmat(bounds{f_idx}(2), 1, max(dimensions));
    
    for d = dimensions
        fprintf('Running %s function, D=%d\n', func_names{f_idx}, d);
        
        vals = zeros(runs,1);
        for run_i = 1:runs
            initial_flag = 0;  % Reset global flag before each run
            % Run GA with bounds and options
            [x_opt, fval] = ga(func, d, [], [], [], [], lb(1:d), ub(1:d), [], options);
            vals(run_i) = fval;
            fprintf(' Run %2d: Best Value = %g\n', run_i, fval);
        end
        
        results.(func_names{f_idx})(d).values = vals;
        results.(func_names{f_idx})(d).best = min(vals);
        results.(func_names{f_idx})(d).worst = max(vals);
        results.(func_names{f_idx})(d).mean = mean(vals);
        results.(func_names{f_idx})(d).std = std(vals);
        
        fprintf('Summary for %s, D=%d:\n', func_names{f_idx}, d);
        fprintf(' Best: %g, Worst: %g, Mean: %g, Std: %g\n\n', ...
            results.(func_names{f_idx})(d).best, ...
            results.(func_names{f_idx})(d).worst, ...
            results.(func_names{f_idx})(d).mean, ...
            results.(func_names{f_idx})(d).std);
    end
end