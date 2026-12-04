local M = {}
local installed = false
local failures = {}

-- Remote SVGs are downloaded by image.nvim to files ending in .png, so inspect
-- the contents rather than the filename. Librsvg handles SVG fonts/CSS that
-- ImageMagick's built-in SVG reader cannot render.
local function rasterize(path)
    local format = require("image/utils/magic").detect_format(path)
    if format ~= "svg" and format ~= "xml" then
        return path
    end

    local stat = assert(vim.uv.fs_stat(path), "SVG file is missing: " .. path)
    local key = vim.fn.sha256(table.concat({ path, stat.size, stat.mtime.sec, stat.mtime.nsec }, ":"))
    if failures[key] then
        error(failures[key], 0)
    end

    local cache = vim.fn.stdpath("cache") .. "/image-svg"
    local png = cache .. "/" .. key .. ".png"
    if vim.uv.fs_stat(png) then
        return png
    end

    if vim.fn.executable("rsvg-convert") ~= 1 then
        local message = "SVG preview needs rsvg-convert (provided by librsvg)"
        failures[key] = message
        error(message, 0)
    end

    vim.fn.mkdir(cache, "p")
    local temporary = png .. "." .. vim.fn.getpid() .. ".tmp"
    local result = vim.system({ "rsvg-convert", path, "-o", temporary }, { text = true }):wait(5000)
    if result.code ~= 0 then
        vim.uv.fs_unlink(temporary)
        local message = "SVG preview failed: " .. (result.stderr or "conversion timed out")
        failures[key] = message
        -- Throw here, where image.nvim's pcall can catch it, not in a libuv callback.
        error(message, 0)
    end
    assert(vim.uv.fs_rename(temporary, png))
    return png
end

function M.setup()
    if installed then
        return
    end
    local processor = require("image/processors/magick_cli")

    -- Dimensions must also use the rasterized file: identify otherwise attempts
    -- SVG font rendering before conversion even starts.
    for _, method in ipairs({ "get_dimensions", "resize", "crop", "brightness", "saturation", "hue" }) do
        local original = processor[method]
        processor[method] = function(path, ...)
            return original(rasterize(path), ...)
        end
    end

    local convert = processor.convert_to_png
    processor.convert_to_png = function(path, output_path)
        local png = rasterize(path)
        if png == path then
            return convert(path, output_path)
        end
        if output_path and output_path ~= png then
            assert(vim.uv.fs_copyfile(png, output_path))
            return output_path
        end
        return png
    end

    local transform = processor.transform
    if transform then
        processor.transform = function(path, request, output_path, callback)
            local ok, png = pcall(rasterize, path)
            if not ok then
                callback({ ok = false, error = png })
                return
            end
            if png ~= path then
                request = vim.tbl_extend("force", request, { source_format = "png" })
            end
            return transform(png, request, output_path, callback)
        end
    end
    installed = true
end

return M
