# Advent of Code Day 4 Part 1
# This is effectively a brute-force solution
# %%
using MLStyle

# %%
function get_codes(txt_file::String)::Vector{String}
    abs_path = joinpath(@__DIR__, "data", txt_file)
    raw_data = readlines(abs_path)
    max_length = maximum(length(x) for x ∈ raw_data)
    [x*"?"^(max_length-length(x)) for x ∈ raw_data]
end

barcodes = get_codes("day4.txt")

# %% 
letters = split("roygbv", "")
max_length = maximum([length(x) for x ∈ barcodes])

function kleene_star(letters, m)
    append_letters(output)::Vector{String} = [x*l for x ∈ output for l ∈ letters]
    output = letters
    for _ in 2:m
        output = [letters; append_letters(output)]
    end
    output
end

# %%
letters_star = kleene_star(letters, max_length)


# %%
possible_codes = Dict{String, String}()
for ch in letters_star
    possible_codes[ch] = ch^(max_length ÷ length(ch))*first(ch, max_length % length(ch))
end


# %%
barcode_length = Dict{String, Int}()

for (key, val) ∈ possible_codes
    if val ∈ keys(barcode_length)
        barcode_length[val] = min(barcode_length[val], length(key))
    else
        barcode_length[val] = length(key)
    end
end

# %%
for k ∈ 1:max_length
    for (key, val) ∈ barcode_length
        curr = key[1:k-1]*"?"*key[k+1:end]
        if curr ∈ keys(barcode_length)
            barcode_length[curr] = min(barcode_length[curr], val)
        else
            barcode_length[curr] = val
        end
    end
end
# %%
sum(barcode_length[x] for x in barcodes)

