local cmp = require("cmp")
local luasnip = require("luasnip")
local cmp_autopairs = require("nvim-autopairs.completion.cmp")

require("luasnip.loaders.from_vscode").lazy_load()

local function has_words_before()
	local line, column = unpack(vim.api.nvim_win_get_cursor(0))
	local text = vim.api.nvim_buf_get_lines(0, line - 1, line, true)[1] or ""
	return column > 0 and text:sub(column, column):match("%s") == nil
end

local kind_icons = {
  Text = "󰉿",
  Method = "󰆧",
  Function = "󰊕",
  Constructor = "",
  Field = "󰜢",
  Variable = "󰀫",
  Class = "󰠱",
  Interface = "",
  Module = "",
  Property = "󰜢",
  Unit = "",
  Value = "󰎠",
  Enum = "",
  Keyword = "󰌋",
  Snippet = "",
  Color = "󰏘",
  File = "󰈙",
  Reference = "󰈇",
  Folder = "󰉋",
  EnumMember = "",
  Constant = "󰏿",
  Struct = "󰙅",
  Event = "",
  Operator = "󰆕",
  TypeParameter = "󰅲",
}

cmp.setup({
  preselect = cmp.PreselectMode.None,
  completion = {
    autocomplete = { cmp.TriggerEvent.TextChanged },
    keyword_length = 2,
    completeopt = "menu,menuone,noinsert,noselect",
  },
  window = {
    completion = cmp.config.window.bordered({
      border = "rounded",
      winhighlight = "Normal:Pmenu,FloatBorder:PmenuBorder,CursorLine:PmenuSel,Search:None",
      scrollbar = false,
      col_offset = -2,
      side_padding = 1,
      max_height = 10,
      max_width = 64,
    }),
    documentation = cmp.config.window.bordered({
      border = "rounded",
      winhighlight = "Normal:NormalFloat,FloatBorder:FloatBorder",
    }),
  },
  snippet = {
    expand = function(args)
      luasnip.lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<C-b>"] = cmp.mapping.scroll_docs(-4),
    ["<C-f>"] = cmp.mapping.scroll_docs(4),
    ["<C-d>"] = cmp.mapping.open_docs(),
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-n>"] = cmp.mapping.select_next_item(),
    ["<C-p>"] = cmp.mapping.select_prev_item(),
    ["<C-e>"] = cmp.mapping.abort(),
    ["<CR>"] = cmp.mapping.confirm({ select = false }),
    ["<Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      elseif has_words_before() then
        cmp.complete()
      else
        fallback()
      end
    end, { "i", "s" }),
    ["<S-Tab>"] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { "i", "s" }),
  }),
  formatting = {
    fields = { "kind", "abbr", "menu" },
    format = function(_, item)
      item.kind = string.format("%s %s", kind_icons[item.kind] or "", item.kind or "")
      item.abbr = item.abbr or item.label or ""
      if #item.abbr > 42 then
        item.abbr = vim.fn.strcharpart(item.abbr, 0, 41) .. "…"
      end
      local source_names = {
        nvim_lsp = "LSP",
        luasnip = "Snippet",
        path = "Path",
        buffer = "Buffer",
      }
      local source = item.source and item.source.name or ""
      item.menu = source_names[source] or source
      return item
    end,
  },
  sorting = {
    priority_weight = 2,
    comparators = cmp.config.default_comparators,
  },
  experimental = {
    ghost_text = false,
  },
  performance = {
    debounce = 30,
    throttle = 20,
    fetching_timeout = 120,
    filtering_context_budget = 3,
    async_budget = 2,
    max_view_entries = 16,
  },
  view = {
    docs = { auto_open = false },
  },
  sources = cmp.config.sources({
    { name = "nvim_lsp", group_index = 1 },
    { name = "luasnip", keyword_length = 2, group_index = 1 },
  }, {
    { name = "path", keyword_length = 2, group_index = 2 },
    {
      name = "buffer",
      keyword_length = 5,
      max_item_count = 3,
      group_index = 2,
      option = {
        indexing_batch_size = 300,
        indexing_interval = 50,
        max_indexed_line_length = 10000,
      },
    },
  })
})

cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())

local function cmdline_select(direction)
  return cmp.mapping(function(fallback)
    if cmp.visible() then
      if direction > 0 then
        cmp.select_next_item()
      else
        cmp.select_prev_item()
      end
    else
      fallback()
    end
  end, { "c" })
end

local cmdline_mapping = cmp.mapping.preset.cmdline({
  ["<Down>"] = cmdline_select(1),
  ["<Up>"] = cmdline_select(-1),
  ["<C-j>"] = cmdline_select(1),
  ["<C-k>"] = cmdline_select(-1),
})

cmp.setup.cmdline({ "/", "?" }, {
  mapping = cmdline_mapping,
  sources = { { name = "buffer" } },
})

cmp.setup.cmdline(":", {
  mapping = cmdline_mapping,
  sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
})
