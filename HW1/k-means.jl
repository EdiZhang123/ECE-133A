using MAT, ImageView, Plots, LinearAlgebra, Statistics
f = matopen("mnist_train.mat");
labels = read(f, "labels");
labels = labels[1:10000];
digits = read(f, "digits");
digits = digits[:, 1:10000];
img = reshape(digits[:, 1:10], (28, 280)) # Reshape first 10 images into 1 row of 10 digits
imshow(img) # Show the first 10 digits

function kmeans(x, k; maxiters=100, tol=1e-5)
    N, n = size(x)
    distances = zeros(N) # store the distance of each point to the nearest representative.
    reps = [zeros(n) for j = 1:k] # store representatives (centroids).

    # The initial assignment is chosen randomly.
    assignment = [rand(1:k) for i in 1:N] # identify which cluster each data point is assigned to
    Jprevious = Inf
    for iter = 1:maxiters # cap at maximum iterations
        for j = 1:k
            group = [i for i in 1:N if assignment[i] == j] # Group of points for each corresponding cluster
            if !isempty(group)
                reps[j] = mean(x[group, :], dims=1)[1, :] # Finds a new centroid
            end
        end

        for i = 1:N
            # Take euclidean norm of each data point from each centroid
            (distances[i], assignment[i]) = findmin([norm(x[i, :] - reps[j]) for j in 1:k])
        end

        J = norm(distances)^2 / N # Computes the average squared distance from each point to its nearest centroid
        println("Iteration ", iter, ": Jclust = ", J, ".")
        if iter > 1 && abs(J - Jprevious) < tol * Jprevious
            return assignment, reps
        end
        Jprevious = J
    end
end

# Run k-means clustering with k=20
k = 20
assignment, reps = kmeans(digits', k)

# Create plot to display the first 20 images in a grid layout
p = plot(layout = (4, 5), legend = false)

for i in 1:20
    img = reshape(digits[:, i], 28, 28)  # Reshape the image
    heatmap!(p[i], img, color=:grays, yflip = true, axis=false)  # Use heatmap to show the image
end

display(p)