function n(t)
    10t * exp(-2t) + exp(-t) - 2
end

function n_prime(t)
    10 * exp(-2t) - 20t * exp(-2t) - exp(-t)
end

function newton(f, f_prime, t0, tol=1e-6, max_iter=100)
    t = t0
    for i in 1:max_iter
        ft = f(t)
        fpt = f_prime(t)
        if abs(ft) < tol  # If the function value is close to zero
            println("Converged at t = $t after $i iterations.")
            return t
        elseif abs(fpt) < tol  # If the derivative is too small
            error("Derivative near zero; Newton's Method failed.")
        end
        t -= ft / fpt  # Update using Newton's formula
    end
    error("Max iterations reached without convergence.")
end

# Part (a): Find where n(t) = 2
println("Part (a): Roots of n(t) = 2")
root1 = newton(n, n_prime, 0.5)  # Initial guess t0 = 0.5
root2 = newton(n, n_prime, 2.0)  # Initial guess t0 = 2.0

# Part (b): Find the maximum of n(t)
# The maximum occurs where n'(t) = 0
println("\nPart (b): Maximum of n(t)")
t_max = newton(n_prime, t -> 40 * t * exp(-2t) - 40 * exp(-2t) - exp(-t), 1.0)  # Initial guess t0 = 1.0
