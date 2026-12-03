local cargo_window = nil

local function find_cargo_root()
  return vim.fs.root(0, {
    "Cargo.toml",
  }) or vim.fn.getcwd()
end

local function close_previous_cargo_window()
  if cargo_window and vim.api.nvim_win_is_valid(cargo_window) then
    vim.api.nvim_win_close(cargo_window, true)
  end

  cargo_window = nil
end

local function open_cargo_terminal(arguments)
  local root = find_cargo_root()

  if not root then
    vim.notify(
      "Impossible de trouver un projet Cargo",
      vim.log.levels.ERROR
    )
    return
  end

  close_previous_cargo_window()

  -- Mémorise la fenêtre de code actuelle.
  local previous_window = vim.api.nvim_get_current_win()

  -- Crée le split, puis un buffer entièrement neuf.
  vim.cmd("botright 15split")

  local window = vim.api.nvim_get_current_win()
  local buffer = vim.api.nvim_create_buf(false, true)

  vim.api.nvim_win_set_buf(window, buffer)

  cargo_window = window

  vim.api.nvim_buf_set_name(
    buffer,
    "[Cargo " .. table.concat(arguments, " ") .. "]"
  )

  -- Ce buffer n'est pas un fichier de code.
  vim.bo[buffer].bufhidden = "wipe"
  vim.bo[buffer].swapfile = false
  vim.bo[buffer].buflisted = false
  vim.bo[buffer].filetype = "cargo-terminal"

  vim.wo[window].number = false
  vim.wo[window].relativenumber = false
  vim.wo[window].signcolumn = "no"

  local command = { "cargo" }
  vim.list_extend(command, arguments)

  local job_id = vim.api.nvim_buf_call(buffer, function()
    return vim.fn.jobstart(command, {
      cwd = root,
      term = true,

      on_exit = function(_, exit_code)
        vim.schedule(function()
          if not vim.api.nvim_buf_is_valid(buffer) then
            return
          end

          vim.b[buffer].cargo_exit_code = exit_code
        end)
      end,
    })
  end)

  if job_id <= 0 then
    vim.api.nvim_win_close(window, true)

    vim.notify(
      "Impossible de démarrer Cargo",
      vim.log.levels.ERROR
    )
    return
  end

  local function close_terminal()
    if vim.api.nvim_win_is_valid(window) then
      vim.api.nvim_win_close(window, true)
    end

    cargo_window = nil

    if vim.api.nvim_win_is_valid(previous_window) then
      vim.api.nvim_set_current_win(previous_window)
    end
  end

  vim.keymap.set(
    "t",
    "<Esc>",
    [[<C-\><C-n>]],
    {
      buffer = buffer,
      desc = "Quitter le mode terminal",
    }
  )

  vim.keymap.set(
    "t",
    "<C-q>",
    function()
      vim.cmd("stopinsert")
      close_terminal()
    end,
    {
      buffer = buffer,
      desc = "Fermer le terminal Cargo",
    }
  )

  vim.keymap.set(
    "n",
    "q",
    close_terminal,
    {
      buffer = buffer,
      desc = "Fermer le terminal Cargo",
    }
  )

  vim.keymap.set(
    "n",
    "<Esc>",
    close_terminal,
    {
      buffer = buffer,
      desc = "Fermer le terminal Cargo",
    }
  )

  vim.cmd("startinsert")
end

local function cargo(arguments)
  return function()
    open_cargo_terminal(arguments)
  end
end

return {
  {
    "nvim-lua/plenary.nvim",

    keys = {
      {
        "<leader>rr",
        cargo({ "run" }),
        desc = "Cargo run",
      },

      {
        "<leader>rc",
        cargo({ "check" }),
        desc = "Cargo check",
      },

      {
        "<leader>rl",
        cargo({ "clippy" }),
        desc = "Cargo clippy",
      },

      {
        "<leader>rt",
        cargo({ "test" }),
        desc = "Cargo test",
      },

      {
        "<leader>rb",
        cargo({ "build" }),
        desc = "Cargo build",
      },

      {
        "<leader>rR",
        cargo({ "run", "--release" }),
        desc = "Cargo run release",
      },

      {
        "<leader>rT",
        cargo({ "test", "--", "--nocapture" }),
        desc = "Cargo test avec sorties",
      },

      {
        "<leader>rf",
        cargo({ "fmt", "--", "--check" }),
        desc = "Vérifier le formatage",
      },
    },
  },
}
