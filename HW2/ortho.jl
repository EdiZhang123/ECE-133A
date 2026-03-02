include("orthregdata.m")

using Pkg, GLM, DataFrames, Plots, Optim

data = DataFrame(a=a, b=b)
# least squares fit
model_lsr = lm(@formula(b ~ a), data) # predict b as a function of a for a linear model

function odr_cost(params)
    c1, c2 = params
    # Calculate orthogonal distances
    distances = (c1 .+ c2 .* a .- b) ./ sqrt(1 + c2^2)
    # Return the sum of absolute distances
    return sum(abs.(distances))  # Use absolute values directly
end

result = optimize(odr_cost, [0.0, 0.0])
c1, c2 = Optim.minimizer(result)
println("ODR coefficients: c1 = $c1, c2 = $c2")


scatter(a, b, label="Data Points", xlabel="a", ylabel="b", legend=:top)

# LSR line
plot!(a, predict(model_lsr), label="Least Squares", lw=2)

# ODR line
plot!(a, c1 .+ c2 .* a, label="Orthogonal Distance", lw=2)
