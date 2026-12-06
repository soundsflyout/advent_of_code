# Store the number of squares in a matrix
# %% 
using MLStyle
matrix_form(txt_file::String)::Matrix{Int} = (x->Int(x=='#')).(reduce(hcat, (collect.(readlines(txt_file)))))

forest = matrix_form(joinpath(@__DIR__, "data", "day3.txt"))

# %%
function count_forest(forest::Matrix{Int})::Int
    xdim, ydim = forest.size
    ∸(i,j) = max(i-j,0)

    count_forest_at(i,j) = @match (i,j) begin
        if forest[i,j] == 0 end => 0
        _ => sum([forest[k+(i∸j), k+(j∸i)]*forest[i, k+(j∸i)]*forest[k+(i∸j), j] for k ∈ 1:(min(i,j)-1)])
    end

    sum([count_forest_at(i,j) for i ∈ 2:ydim, j ∈ 2:xdim])
end

# %%
display(count_forest(forest))

# %%
diag_test = matrix_form(joinpath(@__DIR__, "data", "day3test2.txt"))
display(diag_test)
display(transpose(diag_test))

# %% 
function count_forest_diag(forest)
    # Only counts the diagonal forest squares that are *not*
    # the standard squares found in part (a).
    xdim, ydim = forest.size
    ∸(i,j) = max(i-j,0)

    function count_diag_forest_at(i,j)
        # Assumes (i,j) is the bottom corner of the 
        # diagonal square
        if forest[i,j] == 0
            return 0
        end 
        
        
    end

    sum([count_diag_forest_at(i,j) for i ∈ 2:ydim, j ∈ 2:xdim])
end