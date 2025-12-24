return {
  'goolord/alpha-nvim',
  event = 'VimEnter',
  dependencies = { 'nvim-tree/nvim-web-devicons' },
  config = function()
    local alpha = require 'alpha'
    local dashboard = require 'alpha.themes.dashboard'

    -- 1. HEADER
    dashboard.section.header.val = {
      [[                                                                                                 ]],
      [[ ███╗   ███╗ ██████╗ ██████╗  █████╗ ██╗      ██████╗  ██████╗ ██╗   ██╗██╗     ██╗  ██╗ █████╗  ]],
      [[ ████╗ ████║██╔═══██╗██╔══██╗██╔══██╗██║     ██╔════╝ ██╔═══██╗██║   ██║██║     ██║  ██║██╔══██╗ ]],
      [[ ██╔████╔██║██║   ██║██████╔╝███████║██║     ╚█████╗  ██║   ██║██║   ██║██║     ███████║╚█████╔╝ ]],
      [[ ██║╚██╔╝██║██║   ██║██╔══██╗██╔══██║██║      ╚═══██╗ ██║   ██║██║   ██║██║     ╚════██║██╔══██╗ ]],
      [[ ██║ ╚═╝ ██║╚██████╔╝██║  ██║██║  ██║███████╗██████╔╝ ╚██████╔╝╚██████╔╝███████╗     ██║╚█████╔╝ ]],
      [[ ╚═╝     ╚═╝ ╚═════╝ ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚═════╝   ╚═════╝  ╚═════╝ ╚══════╝     ╚═╝ ╚════╝  ]],
      [[                                                                                                 ]],
      [[                         ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗                      ]],
      [[                         ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║                      ]],
      [[                         ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║                      ]],
      [[                         ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║                      ]],
      [[                         ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║                      ]],
      [[                         ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝                      ]],
    }
    dashboard.section.header.opts.hl = 'Keyword'

    -- 2. BUTTONS
    local function button(sc, txt, keybind, keybind_opts)
      local b = dashboard.button(sc, txt, keybind, keybind_opts)
      b.opts.hl = 'Constant'
      b.opts.hl_shortcut = 'Boolean'
      return b
    end

    dashboard.section.buttons.val = {
      button('e', '  > New File', '<cmd>ene<CR>'),
      button('SPC \\', '  > Toggle Explorer', '<cmd>NvimTreeToggle<CR>'),
      button('SPC sf', '󰱼  > Find File', '<cmd>Telescope find_files<CR>'),
      button('SPC sw', '  > Find Word', '<cmd>Telescope live_grep<CR>'),
      button('SPC wr', '󰁯  > Restore Session', '<cmd>AutoSession restore<CR>'),
      button('q', '  > Quit NVIM', '<cmd>qa<CR>'),
    }

    -- 3. FOOTER (Quote + Stats)
    local fortune = require 'alpha.fortune'
    dashboard.section.footer.val = function()
      -- Get stats
      local stats = require('lazy').stats()
      local ms = (math.floor(stats.startuptime * 100 + 0.5) / 100)
      local stats_txt = '⚡ Neovim loaded ' .. stats.count .. ' plugins in ' .. ms .. 'ms'

      -- Get quote
      local quote = fortune()

      -- Combine: Add empty line and stats to the quote table
      table.insert(quote, '')
      table.insert(quote, stats_txt)

      return quote
    end
    dashboard.section.footer.opts.hl = 'Comment'

    -- 4. LAYOUT
    dashboard.config.layout = {
      { type = 'padding', val = 2 },
      dashboard.section.header,
      { type = 'padding', val = 2 },
      dashboard.section.buttons,
      { type = 'padding', val = 1 },
      dashboard.section.footer,
    }

    alpha.setup(dashboard.config)

    vim.cmd [[autocmd FileType alpha setlocal nofoldenable]]
  end,
}
