function f = wrap_weierstrass(x)
    global initial_flag
    initial_flag = 0;
    f = benchmark_func(x, 11); % F11: Weierstrass
end