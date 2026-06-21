return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    local nr2char = vim.fn.nr2char
    local arrow_r = nr2char(0xE0B0) -- filled right-pointing chevron
    local arrow_l = nr2char(0xE0B2) -- filled left-pointing chevron (for right-side strip)

    -- ---- gradient helpers -------------------------------------------------
    local function hex2rgb(h)
      h = h:gsub("#", "")
      return tonumber(h:sub(1, 2), 16), tonumber(h:sub(3, 4), 16), tonumber(h:sub(5, 6), 16)
    end
    local function rgb2hex(r, g, b)
      return string.format("#%02x%02x%02x", r, g, b)
    end
    -- Interpolate `stops` (list of hex colors) into `n` evenly spaced colors.
    local function gradient(stops, n)
      local out = {}
      local segs = #stops - 1
      for i = 0, n - 1 do
        local t = (i / (n - 1)) * segs
        local idx = math.min(math.floor(t) + 1, segs)
        local lt = t - (idx - 1)
        local r1, g1, b1 = hex2rgb(stops[idx])
        local r2, g2, b2 = hex2rgb(stops[idx + 1])
        out[#out + 1] = rgb2hex(
          math.floor(r1 + (r2 - r1) * lt + 0.5),
          math.floor(g1 + (g2 - g1) * lt + 0.5),
          math.floor(b1 + (b2 - b1) * lt + 0.5)
        )
      end
      return out
    end

    -- Distinct rainbow steps (pronounced jumps between each color).
    -- `gradient(...)` is still available above if you want a smooth blend instead.
    local _ = gradient
    local grad = { "#5ad3ef", "#afdb9a", "#f0cc84", "#ffab6a", "#ff8fc3", "#b79bf2" }

    -- bg of the surrounding left section, resolved at render time so the
    -- last chevron blends into whatever colorscheme is active.
    local function section_bg()
      local hl = vim.api.nvim_get_hl(0, { name = "lualine_c_normal", link = false })
      return hl.bg and string.format("#%06x", hl.bg) or "NONE"
    end

    -- One filled left-pointing chevron. fg = this color, bg = PREVIOUS color
    -- (section bg for the first), so the strip chains seamlessly and the
    -- leading edge melts into the bar instead of being a flat rectangle.
    local function chevron(i)
      return {
        function()
          return arrow_l
        end,
        padding = 0,
        separator = "",
        color = function()
          return { fg = grad[i], bg = (i > 1 and grad[i - 1]) or section_bg() }
        end,
      }
    end

    opts.options = opts.options or {}
    opts.options.section_separators = { left = arrow_r, right = arrow_l }
    opts.options.component_separators = { left = nr2char(0xE0B1), right = nr2char(0xE0B3) }

    opts.sections = opts.sections or {}
    opts.sections.lualine_x = opts.sections.lualine_x or {}

    -- build the gradient strip
    local strip = {}
    for i = 1, #grad do
      strip[#strip + 1] = chevron(i)
    end
    -- trailing wedge: a bar-colored arrow biting into the last color, so the
    -- strip tapers to a point instead of ending in a flat block
    strip[#strip + 1] = {
      function()
        return arrow_l
      end,
      padding = 0,
      separator = "",
      color = function()
        return { fg = section_bg(), bg = grad[#grad] }
      end,
    }

    -- prepend the whole strip to the right section
    for i = #strip, 1, -1 do
      table.insert(opts.sections.lualine_x, 1, strip[i])
    end

    -- filetype after the gradient
    table.insert(opts.sections.lualine_x, { "filetype" })

    return opts
  end,
}
