# Store the number of squares in a matrix
# %% 
using MLStyle
function matrix_form(txt_file::String)::Matrix{Int}
    abs_path = joinpath(@__DIR__, "data", txt_file)
    string_output = reduce(hcat, (collect.(readlines(abs_path))))
    (x->Int(x=='#')).(string_output)
end 

forest = matrix_form("day3.txt")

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
diag_test = matrix_form("day3test2.txt")
display(diag_test)

# %% 
function count_forest_diag(forest)
    # Only counts the diagonal forest squares that are *not*
    # the standard squares found in part (a).
    xdim, ydim = forest.size

    function count_diag_forest_at(i,j)
        # Assumes (i,j) is the bottom corner of the 
        # diagonal square
        if forest[i,j] == 0
            return 0
        end 

        # Check if the other three corners are in bound and has a tree
        is_square(x,y) = forest[x,y] == 1 && 
                1 ≤ i-j+y ≤ xdim && 1 ≤ i+j-x ≤ ydim && forest[y+i-j, i+j-x] == 1 &&
                1 ≤ x+y-j ≤ xdim && 1 ≤ i+y-x ≤ ydim && forest[x+y-j, i+y-x] == 1
            
        sum([Int(is_square(x,y)) for x ∈ 1:(i-1), y ∈ 1:(j-1)])
    end

    count_forest(forest)+sum([count_diag_forest_at(i,j) for i ∈ 2:ydim, j ∈ 2:xdim])
end

# %% 
count_forest_diag(forest)