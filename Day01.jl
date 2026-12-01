lines = readlines("Input/Day01.txt")
sorted_vals = sort(collect(Dict(parse(Int, i) => count(==(i), lines) for i in lines)), by = x -> x.second, rev=true)
get_values(pairlist, a, b) = pairlist[a:b][1][1] * pairlist[a:b][2][1] * pairlist[a:b][3][1]
println(get_values(sorted_vals, 1, 3))
println(get_values(sorted_vals, length(sorted_vals)-2, length(sorted_vals)))