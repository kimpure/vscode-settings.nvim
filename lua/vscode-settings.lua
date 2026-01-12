local M = {}

local function break_dots_to_table(tab)
    for k, v in pairs(tab) do
        if type(k) == "string" then
            local parts = {}

            for part in string.gmatch(k, "[^%.]+") do
                table.insert(parts, part)
            end

            if #parts > 1 then
                local target = tab

                for i=1, #parts do
                    target[parts[i]] = i == #parts and v or {}
                    target = target[parts[i]]
                end

                tab[k] = nil
            end
        end

        if type(v) == "table" then
            break_dots_to_table(v)
        end
    end

    return tab
end

function M.get_settings()
    local file = io.open(".vscode/settings.json", "r")

    if not file then
        return {}
    end

    local json = vim.json.decode(file:read("*a"))

    file:close()

    return break_dots_to_table(json)
end

return M

