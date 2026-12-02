{ pkgs, ... }:

{
  programs.jujutsu = {
    enable = true;
    settings = {
      user = {
        name = "Matt Dembiczak";
        email = "matt@dembiczak.net";
      };
      "--scope" = [
        {
          "--when".repositories = [ "~/dev/khan" ];
          user.email = "mattdembiczak@khanacademy.org";
        }
      ];
      signing = {
        backend = "ssh";
        behavior = "drop";
        backends.ssh.program = "${pkgs.openssh}/bin/ssh-keygen";
      };
      revsets.git-sign-on-push = "~signed() & mine()";

      aliases.pr = [
        "util"
        "exec"
        "--"
        "fish"
        "-c"
        ''
          argparse --name='jj pr' 'r/revision=' -- $argv
          or exit 2

          if test (count $argv) -ne 1
              echo 'usage: jj pr [-r REVSET] BRANCH < pr.md' >&2
              exit 2
          end
          set -q _flag_revision; or set -l _flag_revision @

          read -l title
          set title (string replace -r '^# ' "" -- "$title")
          if not string match -rq '\S' -- "$title"
              echo 'jj pr: the first line of stdin must contain a PR title' >&2
              exit 2
          end

          set -l branch $argv[1]
          jj git push --remote origin --named "$branch=$_flag_revision" </dev/null
          or exit $status

          "${pkgs.gh}/bin/gh" pr create --head "$branch" --title "$title" --body-file -
        ''
        "--"
      ];

      aliases.vdiff = [
        "util"
        "exec"
        "--"
        "sh"
        "-c"
        ''
          jj log \
          	-r '..@' --no-graph --color=always \
            -T '
              change_id.short() ++ " " ++ separate(" ",
                coalesce(description.first_line(), "(no description set)"),
                bookmarks,
              ) ++ "\n"
            ' |
            fzf --ansi --no-sort --layout=reverse --wrap=word \
              --accept-nth '1' --with-nth '2..' \
              --bind 'pgup:preview-page-up,pgdn:preview-page-down' \
              --preview 'jj show --no-pager --color=always -r {1}' \
              --preview-window 'right:50%:wrap-word' \
              --with-shell 'sh -c'
        ''
      ];
    };
  };
}
