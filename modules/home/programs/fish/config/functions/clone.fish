function clone
    if not set -q argv[1]; or not string match -qr '^[^/]+/[^/]+$' -- $argv[1]
        echo "expected format 'owner/repo'"
        return 1
    end

    set -l slug (string lower -- $argv[1])
    jj git clone $argv[2..] git@github.com:$slug.git ~/dev/$slug
end
