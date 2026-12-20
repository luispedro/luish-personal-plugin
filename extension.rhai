// Completion for my own commands that no completion plugin knows, with std's engine (`@std/completion/lib`, from
// the std.completion dependency). The spec is built in the completer, so nothing is compiled until the first Tab.

// mergedirs ORIGIN DEST, or mergedirs --mode=hash DIR (optparse; options from its --help).
sh::completer("mergedirs", |words, i| {
    import "@std/completion/lib" as lib;
    lib::complete(#{
        opts: `
            --version                 show program's version number and exit
            -h, --help                show this help message and exit
            --ignore-flags            ignore flags
            --mtime-ignore-subsecond  ignore sub-second difference in mtime
            --ignore-git              ignore .git directories
            --ignore-git-worktrees    ignore git worktrees
            --remove-only             only remove files
            --verbose                 be verbose
            --continue-on-error, --keep-going  continue on error(s)
            --follow-links            follow links to content (destination)
            --set-oldest              set mtime & atime to oldest of origin/destination
            --use-pre-hash            use pre-hashing (useful for large files on magnetic disks)
            --mode=MODE               what to do (merge or hash)
        `,
        values: #{ "--mode": ["merge", "hash"] },
        args: ["dirs"],
    }, words, i)
});
