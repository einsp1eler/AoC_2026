add_score(a, b) = (a == b) ? 6 : mod(Int(b) - Int(a), 6)
@enum waypoints r o y g b v
instructions = [getfield(Main, Symbol(i)) for i in "r" * readlines("Input/Day02.txt")[1]]

part1 = sum(add_score(instructions[i-1], instructions[i]) for i in 2:length(instructions))
println(part1)
set = Set(instructions)
part2 = length(instructions[2:end])*6 - ndigits(sum(10^i * (w in set) for (i, w) in zip(0:4, reverse(instances(waypoints)))))
println(part2)