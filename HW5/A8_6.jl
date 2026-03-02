include("circlefit.jl");
using LinearAlgebra
using Statistics
using Plots

n = length(u);
A = hcat((-2 .* u), (-2 .* v), (ones(n)));

b = -1 .* (u .^ 2 .+ v .^ 2);

x = A \ b;

u_c, v_c, w = x[1], x[2], x[3];
R = sqrt(u_c^2 + v_c^2 - w)


println("(u_c, v_c) = ($u_c, $v_c)");
println("Radius: R = $R");

scatter(u, v, color=:blue, label="Data Points", xlabel="u", ylabel="v", aspect_ratio=1)

theta = range(0, stop=2π, length=100)
x_circle = u_c .+ R .* cos.(theta)
y_circle = v_c .+ R .* sin.(theta)
plot!(x_circle, y_circle, color=:red, label="Fitted Circle")