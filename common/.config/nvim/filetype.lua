vim.filetype.add {
    extension = {
        overlay = 'dts',
        repl = 'dts',
        h = 'c',
    },
    pattern = {
        -- Set .aliases or any variant as "bash".
        ["%.*aliases.*"] = "bash",
        -- Set .zprofile or any variant as "bash".
        ["%.*zprofile.*"] = "bash",
        -- Set mise varians of config files and tasks to  "mise".
        ['.*mise.*%.toml'] = 'mise',
        ['.*/mise/*%.toml'] = 'mise',
        ['.*/mise/tasks/.*.%(%a+)$'] = function(path, bufnr, ext)
            if ext == 'toml' then return 'mise' end
            return 'bash'
        end,
        ['.*/mise-tasks/.*%.(%a+)$'] = function(path, bufnr, ext)
            if ext == 'toml' then return 'mise' end
            return 'bash'
        end,
        -- Zephyr Kconfig
        ['.*/Kconfig.*'] = 'kconfig',
        -- Git Config
        [".*/git/config.*"] = "git_config",

        -- Set requirements-lock.txt or any variant as "requirements".
        ["requirements.*.txt"] = "requirements",

        ['.*'] = {
            function(path, bufnr)
                return vim.bo[bufnr]
            and vim.bo[bufnr].filetype ~= 'bigfile'
            and path
            and vim.fn.getfsize(path) > (1024 * 500) -- 500 KB
            and 'bigfile'
                    or nil
            end,
            { priority = -math.huge },
        },
    },
}
