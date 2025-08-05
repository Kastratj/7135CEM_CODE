function f = wrap_sphere(x)
    global initial_flag
    initial_flag = 0; % reset for repeatability
    f = benchmark_func(x, 1); % F1: Shifted Sphere
end