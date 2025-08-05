function f = wrap_ackley_rot(x)
    global initial_flag
    initial_flag = 0;
    f = benchmark_func(x, 8); % F8: Ackley
end