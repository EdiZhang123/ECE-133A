using LinearAlgebra
using JuMP, Ipopt
using Plots

# Parameters
As = [1 1; 0 0.95]
Bs = [0; 0.1]
Ap = [1 1; 0 0.8]
Bp = [0; 0.2]
N = 20

# Initial conditions
s0 = [0; 0]
p0 = [1; 0]

# Compute state transition matrices
Hs = hcat([As^(N - 1 - t) * Bs for t in 0:(N-1)]...)
Hp = hcat([Ap^(N - 1 - t) * Bp for t in 0:(N-1)]...)

b = Ap^N * p0

model = Model(Ipopt.Optimizer)
@variable(model, U[1:N])
@variable(model, V[1:N])
@objective(model, Min, sum(U .^ 2) + sum(V .^ 2))
@constraint(model, Hs * U - Hp * V .== b)

# Solve
optimize!(model)

U_opt = value.(U)
V_opt = value.(V)

# Compute state trajectories
s_traj = zeros(2, N + 1)
p_traj = zeros(2, N + 1)
s_traj[:, 1] = s0
p_traj[:, 1] = p0

for t in 1:N
    s_traj[:, t+1] = As * s_traj[:, t] + Bs * U_opt[t]
    p_traj[:, t+1] = Ap * p_traj[:, t] + Bp * V_opt[t]
end

# Plot trajectories
plot(0:N, s_traj[1, :], label="s₁(t)", xlabel="Time (t)", ylabel="Position", lw=2, color=:blue)
plot!(0:N, p_traj[1, :], label="p₁(t)", lw=2, color=:red)
title!("Position Trajectories of Vehicles")
