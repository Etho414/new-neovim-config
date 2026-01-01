return {
    cmd = { "pyright-langserver", "--stdio" },
    filetypes = { "python" },
    root_markers = { 
        "pyproject.toml", 
        "setup.py", 
        "setup.cfg", 
        "requirements.txt", 
        "pyrightconfig.json",
        ".git" 
    },
    settings = {
        python = {
            analysis = {
                autoSearchPaths = true,
                useLibraryCodeForTypes = true,
                diagnosticMode = "workspace", -- "openFilesOnly" is faster for huge projects
                typeCheckingMode = "basic",    -- Can change to "strict" for more rigor
            },
        },
    },
}
