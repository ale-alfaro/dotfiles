local M = {}

local report_info = vim.health.ok
local report_error = vim.health.error
local report_warn = vim.health.warn

--- Buffer the user was in when they ran `:checkhealth`.
---@type integer?
local cur_bufnr = -1

--- Decorates a buffer-id in a report line, so it is easy for the user to see (and for us to highlight).
---@param bufnr integer
---@return string
local function decor_curbuf(bufnr)
    if bufnr == cur_bufnr
        and vim.api.nvim_buf_is_valid(
            bufnr
        ) then
        return ('%d (current buffer, %q)'):format(
            bufnr,
            vim.fs.basename(
                vim.api.nvim_buf_get_name(
                    bufnr
                )
            )
        )
    end
    return tostring(
        bufnr
    )
end

local function check_active_features()
    if not next(
        vim.lsp.get_clients()
    ) then
        report_info(
            'No active clients'
        )
        return
    end

    for capname, _ in vim.spairs(
        vim.lsp._capability.all
    ) do
        report_info(
            table.concat({
                capname,
            }, '\n')
        )
    end
end
---@param f function
---@return string
local function func_tostring(f)
    local info = assert(
        debug.getinfo(
            f,
            'S'
        )
    )
    return ('<function %s:%s>'):format(
        info.source,
        info.linedefined
    )
end

local function check_active_clients()
    local clients = vim.lsp.get_clients()
    if next(
        clients
    ) then
        for _, client in pairs(
            clients
        ) do
            local server_version = vim.tbl_get(
                client,
                'server_info',
                'version'
            )
                or '? (no serverInfo.version response)'
            local cmd ---@type string
            local ccmd = client.config.cmd
            if type(
                ccmd
            ) == 'table' then
                cmd = vim.inspect(
                    ccmd
                )
            elseif type(
                ccmd
            ) == 'function' then
                cmd = func_tostring(
                    ccmd
                )
            end
            local dirs_info ---@type string
            if client.workspace_folders and #client.workspace_folders > 1 then
                local wfolders = {} ---@type string[]
                for _, dir in ipairs(
                    client.workspace_folders
                ) do
                    wfolders[#wfolders + 1] = dir.name
                end
                dirs_info = ('- Workspace folders:\n    %s'):format(
                    table.concat(
                        wfolders,
                        '\n    '
                    )
                )
            else
                dirs_info = string.format(
                    '- Root directory: %s',
                    -- vim.fs.relpath does not prepend '~/' while fnamemodify does
                    client.root_dir
                        and vim.fn.fnamemodify(
                            client.root_dir,
                            ':~'
                        )
                ) or nil
            end
            report_info(
                table.concat({
                    string.format(
                        '%s (id: %d)',
                        client.name,
                        client.id
                    ),
                    ('- Attached buffers: %s'):format(
                        vim.iter(
                            pairs(
                                client.attached_buffers
                            )
                        ):map(decor_curbuf):join(', ')
                    ),
                    string.format(
                        '- Version: %s',
                        server_version
                    ),
                    dirs_info,
                    string.format(
                        '- Command: %s',
                        cmd
                    ),
                    string.format(
                        '- Settings: %s',
                        vim.inspect(
                            client.settings,
                            { newline = '\n  ' }
                        )
                    ),
                }, '\n')
            )
        end
    else
        report_info(
            'No active clients'
        )
    end
end

--- Performs a healthcheck for LSP
function M.check()
    cur_bufnr = vim.fn.bufnr(
        '#'
    )

    vim.health.start(
        'vimrc_lsp: Active Clients'
    )
    check_active_clients()
    check_active_features()
end

return M
