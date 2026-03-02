using LinearAlgebra

function part_b(k)
    A = [1 1; 10.0^(-k) 0; 0 10.0^(-k)]
    b = [-10.0^(-k); 1 + 10.0^(-k); 1 - 10.0^(-k)]

    x = A \ b

    println("Solution for k = $k:")
    println("x1 = ", x[1])
    println("x2 = ", x[2])
    println()
end


#for k in 6:8
#    part_b(k)
#end

function part_c(k)
    A = BigFloat[1 1; 10.0^(-k) 0; 0 10.0^(-k)]
    b = BigFloat[-10.0^(-k); 1 + 10.0^(-k); 1 - 10.0^(-k)]

    x = (A' * A) \ (A' * b)

    println("Solution for k = $k:")
    println("x1 = ", x[1])
    println("x2 = ", x[2])
    println()
end


for k in 6:8
    part_c(k)
end