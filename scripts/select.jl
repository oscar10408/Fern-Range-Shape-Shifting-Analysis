using CSV
using DataFrames
using Dates

# Usage example:
# julia scripts/select.jl observations.csv.gz Polypodiopsida data/Plantae_Polypodiopsida.csv

if length(ARGS) < 3
    println("Usage: julia scripts/select.jl <observations_file> <class_name> <output_file>")
    exit(1)
end

const observations_file = ARGS[1]
const class_name = ARGS[2]
const output_file = ARGS[3]
const keep_columns = ["scientificName", "decimalLatitude", "decimalLongitude", "eventDate", "class"]

for (ix, chunk) in enumerate(CSV.Chunks(observations_file; ntasks=8))
    chunk = DataFrame(chunk)
    chunk = select(chunk, keep_columns)
    chunk = filter(r -> !ismissing(r[:class]) && r[:class] == class_name, chunk)
    chunk[:, :eventDate] = [split(x, "T")[1] for x in chunk[:, :eventDate]]
    chunk[!, :eventDate] = Date.(chunk[:, :eventDate])
    CSV.write(output_file, chunk; append=ix > 1)
end
