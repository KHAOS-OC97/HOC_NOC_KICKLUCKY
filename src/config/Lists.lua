local Lists = {
    kickValues = {
        Perfect = 1,
        Excellent = 0.867,
        Great = 0.635,
        Mid = 0.264,
        Bad = 0.067,
    },

    mutationList = {
        "Normal",
        "Golden",
        "Diamond",
        "Plasma",
        "Molten",
        "Radioactive",
        "Shadow",
        "Electrified",
        "Rainbow",
        "Virus",
    },

    weightList = {
        "Wooden Stick",
        "Bone Barbell",
        "Stone Block",
        "Copper Plate",
        "Iron Plate",
        "Ice Barbell",
        "Donut Barbell",
        "Golden Barbell",
        "Heaven Plate",
        "Mega Golden Barbell",
        "Neon Pulse",
        "Giant Gold Star Barbell",
    },

    validWeights = {
        ["Wooden Stick"] = true,
        ["Copper Plate"] = true,
        ["Stone Block"] = true,
        ["Bone Barbell"] = true,
        ["Donut Barbell"] = true,
        ["Ice Barbell"] = true,
        ["Iron Plate"] = true,
        ["Heaven Plate"] = true,
        ["Gold Barbell"] = true,
        ["Golden Barbell"] = true,
        ["Giant Gold Star Barbell"] = true,
        ["Neon Pulse"] = true,
        ["Mega Gold Barbell"] = true,
        ["Mega Golden Barbell"] = true,
    },
}

Lists.upList = {}
for i = 1, 30 do
    table.insert(Lists.upList, tostring(i))
end

return Lists