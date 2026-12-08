# Advent of Code Day 4 Part 2
# This time we have a single string, so
# we will check locally

# %%
using MLStyle

get_code(txt_file) = join∘readlines(joinpath(@__DIR__, "data", txt_file))
barcode = get_code("day4.txt")

# %%
≍(str1, str2) = all(str1[k] == '?' || str2[k] == '?' || str2[k] == str1[k] for k ∈ eachindex(str2))

function ∨(str1, str2) 
    join(
        @match (str1[k], str2[k]) begin
            if str1[k] == '?' end => str2[k]
            _ => str1[k]
        end  
    for k ∈ eachindex(str1))
end
    

function find_min_code(input)
    for k ∈ eachindex(input)
        steps = length(input) ÷ k
        remainder = length(input) % k
        substring = first(input, k)
        is_valid = true
        for i ∈ 1:steps-1
            curr_input = input[k*i+1:k*(i+1)]
            if substring ≍ curr_input
                substring = substring ∨ curr_input
            else
                is_valid = false
                break
            end
        end
        if is_valid && first(substring, remainder) ≍ input[steps*k+1: end]
            return k
        end
    end
end

# %%
display(find_min_code(barcode))