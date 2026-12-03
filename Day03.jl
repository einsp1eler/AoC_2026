in_line(vec, list) = [x for x in list if vec[1] == x[1]]
rotated(vec) = [-vec[2], vec[1]]
has_matches_part1(a, b, list) = a + reverse(b - a) in list && [a[1] + maximum(b - a), b[2]] in list
has_matches_part2(a, b, list) = a + rotated(b - a) in list && b + rotated(b - a) in list

input = readlines("Input/Day03.txt")
hashes = [[x, y] for (y, line) in enumerate(input) for (x, char) in enumerate(line) if char == '#']
part1 = sum(1 for i in eachindex(hashes) for vec in in_line(hashes[i], hashes[i+1:end]) if has_matches_part1(hashes[i], vec, hashes[i+1:end]))
println(part1)
part2 = sum(1 for i in eachindex(hashes) for vec in hashes[i+1:end] if has_matches_part2(hashes[i], vec, hashes[i+1:end]))
println(part2)