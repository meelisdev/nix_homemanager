
{
  extraConfigLua = ''
    local function create_study_note()
      local date = os.date("%Y-%m-%d")

      local folder = vim.fn.expand("~/Documents/School/Notes")
      vim.fn.mkdir(folder, "p")

      local filepath = folder .. "/" .. date .. ".md"

      -- Kui fail on juba olemas, ava see
      if vim.fn.filereadable(filepath) == 1 then
        vim.cmd("edit " .. vim.fn.fnameescape(filepath))
        return
      end

      -- Õppemärkmete mall
      local template = {
        "---",
        "date: " .. date,
        "type: study-notes",
        "---",
        "",
        "# Õppemärkmed – " .. date,
        "",
        "## 📚 Õpitavad ained",
        "",
        "### Matemaatika",
        "**Teema:**",
        "",
        "**Märkmed:**",
        "- ",
        "",
        "**Näited:**",
        "- ",
        "",
        "**Küsimused:**",
        "- ",
        "",
        "---",
        "",
        "### Füüsika",
        "**Teema:**",
        "",
        "**Märkmed:**",
        "- ",
        "",
        "**Olulised valemid:**",
        "- ",
        "",
        "---",
        "",
        "## 📝 Kodutööd",
        "- [ ] ",
        "",
        "## 💡 Mida õppisin täna?",
        "- ",
        "",
        "## ❓ Mis vajab kordamist?",
        "- ",
      }

      vim.fn.writefile(template, filepath)
      vim.cmd("edit " .. vim.fn.fnameescape(filepath))
    end

    vim.api.nvim_create_user_command(
      "StudyNote",
      create_study_note,
      {}
    )

    vim.keymap.set("n", "<leader>sn", "<cmd>StudyNote<CR>", {
      desc = "Create study note"
    })
  '';
}

