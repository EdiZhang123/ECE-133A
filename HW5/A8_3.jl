include("logistic_fit.jl");
t, y = logistic_fit();

A = hcat(t, ones(length(t)))
z = log.((1 .- y) ./ y)

x = A \ z;
alpha, beta = x[1], x[2]
println("alpha = $alpha");
println("beta = $beta");

predicted = A * x
RMS = sqrt(mean((z .- predicted) .^ 2))
println("RMS = $RMS");

scatter(t, z, color=:blue, label="Data points", xlabel="t", ylabel="ln((1-f(t))/f(t))", legend=:topleft)
plot!(t, predicted, color=:red, label="Fitted line: ln((1-f(t))/f(t)) ≈ $(round(alpha, digits=3)) * t + $(round(beta, digits=3)) ")
