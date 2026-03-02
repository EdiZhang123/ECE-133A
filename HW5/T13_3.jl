include("mooreslaw.m")

using LinearAlgebra
using Plots
using Statistics

years = T[:, 1]
N = T[:, 2]

x = years .- 1970
y = log10.(N)

X = hcat(ones(length(x)), x)

theta = X \ y
theta_1, theta_2 = theta[1], theta[2]
println("theta_1 =  $theta_1");
println("theta_2 =  $theta_2");

predicted = X * theta
RMS = sqrt(mean((y .- predicted) .^ 2))
println("RMS = $RMS");

scatter(x, y, color=:blue, label="Data points", xlabel="t - 1970 (Years since 1970)", ylabel="log10(N)", legend=:topleft)
plot!(x, predicted, color=:red, label="Fitted line: log10(N) ≈ $(round(theta_1, digits=3)) + $(round(theta_2, digits=3)) * (t - 1970)")
