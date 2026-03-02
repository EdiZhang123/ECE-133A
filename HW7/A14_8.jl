using ForwardDiff
using LinearAlgebra, Statistics
using Plots

include("logistic_gn.jl")

# Residual function (returns vector)
function f(theta, t, y)
    a, b = theta[1], theta[2]
    e = exp.(a .* t .+ b)
    return e ./ (1 .+ e) .- y  # This is the residual vector
end

# Levenberg-Marquardt Implementation
function leven_marq(t, y, theta_0; tol=1e-6, max_iter=100, lambda_0=1.0)
    theta = theta_0
    lambda = lambda_0
    g = f(theta, t, y)' * f(theta, t, y) # Objective function g(theta) = norm(f(theta))^2

    for k in 1:max_iter
        r = f(theta, t, y)
        J = ForwardDiff.jacobian(x -> f(x, t, y), theta) # Use a closure to pass `t` and `y`
        grad_g = 2 .* J' * r

        if norm(grad_g) <= tol
            println("Converged after $k iterations.")
            return theta
        end
        H = J' * J .+ lambda * Diagonal(I, size(J, 2))
        delta_theta = -2H \ grad_g
        theta_new = theta .+ delta_theta

        g_new = f(theta_new, t, y)' * f(theta_new, t, y)

        if g_new < g     # Accept the new parameters and reduce damping
            theta = theta_new
            g = g_new
            lambda /= 10
        else              # Reject the step and increase damping
            lambda *= 10
        end
        println("Iteration $k: theta = $theta, g = $g, lambda = $lambda")
    end
    println("Max iterations reached. Solution may not have converged.")
    return theta
end

# Plotting function
function plot_results(t, y, theta)
    a, b = theta[1], theta[2]
    # Logistic curve based on optimized parameters
    logistic_curve = t -> exp.(a .* t .+ b) ./ (1 .+ exp.(a .* t .+ b))

    # Plot data points and fitted curve
    scatter(t, y, label="Data Points", color=:blue, title="Levenberg-Marquardt Logistic Fit")
    plot!(t, logistic_curve.(t), label="Fitted Curve", color=:red, lw=2)

    # Residual plot
    residuals = f(theta, t, y)
    plot!(t, residuals, label="Residuals", color=:green, lw=2, secondary=true, ylabel="Residuals")
end

theta_0 = [-1.868, 3.740] # Initial guess for θ = [α, β]
# Run algorithm
solution = leven_marq(t, y, theta_0)
println("Solution: $solution")

solution = leven_marq(t, y, theta_0)
println("Solution: $solution")

# Compute and print RMS
rms = sqrt(mean(f(solution, t, y) .^ 2))
println("RMS of residuals: $rms")

plot_results(t, y, solution)