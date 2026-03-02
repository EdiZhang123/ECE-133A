using FFTW
n = 5000
a = randn(n);
b = randn(n);
A = hcat([circshift(a, k) for k = 0:n-1]...); # T(a) 

function system_solve(A, b)
    x = A \ b
    println("system $x")
    return x
end

function factor_solve(a, b)
    c = fft(b)
    d_inv = 1 ./ fft(a)  # element-wise inversion of the FFT of `a`
    result = d_inv .* c  # Element-wise multiplication
    # this part above skips making the vector a diagonal matrix
    return ifft(result)
end

system_time = @elapsed system_solve(A, b)
factor_time = @elapsed factor_solve(a, b)

println("Using n = $n:")
println("System took $system_time seconds.")
println("DFT Algorithm took $factor_time seconds.")
