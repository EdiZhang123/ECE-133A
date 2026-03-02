using LinearAlgebra

# Problem 3
# Define a_i
a1 = [-10.0, 10.0, 10.0]
a2 = [0.0, 10.0, 0.0]
a3 = [-10.0, 10.0, 0.0]
a4 = [-20.0, -10.0, -10.0]

# Define rho_i
rho1 = 17.7518
rho2 = 9.6417
rho3 = 14.3198
rho4 = 24.9654

# Compute constants from the distance equations
c1 = 0.5 * (rho1^2 - rho2^2 - dot(a1, a1) + dot(a2, a2))
c2 = 0.5 * (rho1^2 - rho3^2 - dot(a1, a1) + dot(a3, a3))
c3 = 0.5 * (rho1^2 - rho4^2 - dot(a1, a1) + dot(a4, a4))

# Create the coefficients matrix and constants vector
A = [a2 - a1 a3 - a1 a4 - a1]
b = [c1; c2; c3]

# Solve 
x = transpose(A) \ b
println("The coordinates of the point x are: ", x)
