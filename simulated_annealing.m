global initial_flag

% Settings
functions = {@wrap_sphere, @wrap_ackley_rot, @wrap_weierstrass};
func_names = {'Sphere', 'Ackley', 'Weierstrass'};
dimensions = [2, 10];  % Dimensions to test
runs = 15;             % Number of runs per setting

% Boundaries for each function (from your benchmark code)
bounds = {
    [-100, 100],   % Sphere
    [-32, 32],   % Ackley
    [-0.5, 0.5]    % Weierstrass
};

% Simulated Annealing Options
options = optimoptions('simulannealbnd', ...
    'MaxIterations', 200, ...
    'Display', 'none');  % Set to 'iter' to see progress

results = struct();

for f_idx = 1:length(functions)
    func = functions{f_idx};
    lb_all = repmat(bounds{f_idx}(1), 1, max(dimensions));
    ub_all = repmat(bounds{f_idx}(2), 1, max(dimensions));

    for d = dimensions
        fprintf('Running %s function with Simulated Annealing, D=%d\n', func_names{f_idx}, d);
        lb = lb_all(1:d);
        ub = ub_all(1:d);

        vals = zeros(runs, 1);

        for run_i = 1:runs
            initial_flag = 0;  % Reset flag for benchmark_func

            % Random initial point in bounds
            x0 = lb + rand(1, d) .* (ub - lb);

            % Run SA
            [~, fval] = simulannealbnd(func, x0, lb, ub, options);
            vals(run_i) = fval;

            fprintf(' Run %2d: Best Value = %g\n', run_i, fval);
        end

        % Store results
        results.(func_names{f_idx})(d).values = vals;
        results.(func_names{f_idx})(d).best = min(vals);
        results.(func_names{f_idx})(d).worst = max(vals);
        results.(func_names{f_idx})(d).mean = mean(vals);
        results.(func_names{f_idx})(d).std = std(vals);

        fprintf('Summary for %s (SA), D=%d:\n', func_names{f_idx}, d);
        fprintf(' Best: %g, Worst: %g, Mean: %g, Std: %g\n\n', ...
            results.(func_names{f_idx})(d).best, ...
            results.(func_names{f_idx})(d).worst, ...
            results.(func_names{f_idx})(d).mean, ...
            results.(func_names{f_idx})(d).std);
    end
end