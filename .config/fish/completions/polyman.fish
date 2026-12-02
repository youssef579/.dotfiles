# fish completion for polyman
# Install: polyman completion fish > ~/.config/fish/completions/polyman.fish
function __polyman_names
  command polyman __complete $argv 2>/dev/null
end
# Prints one field of the command line so far: cmd, pending, npos or testset.
function __polyman_scan
  set -l cmd ''
  set -l pending ''
  set -l testset ''
  set -l npos 0
  set -l tokens (commandline -opc)
  set -e tokens[1]
  for w in $tokens
    if test -n "$pending"
      test "$pending" = testset; and set testset $w
      set pending ''
      continue
    end
    switch "$w"
      case '-*'
        set -l flag $w
        set -l val ''
        set -l hasval 0
        if string match -q -- '--*=*' $w
          set flag (string replace -r '=.*' '' -- $w)
          set val (string replace -r '^[^=]*=' '' -- $w)
          set hasval 1
        end
        switch "$cmd|$flag"
          case 'generate|-t' 'generate|--testset' 'validate|-t' 'validate|--testset' 'run|-t' 'run|--testset'
            set pending testset
          case 'generate|-g' 'generate|--group' 'validate|-g' 'validate|--group' 'run|-g' 'run|--group'
            set pending group
          case 'generate|-i' 'generate|--index' 'validate|-i' 'validate|--index' 'run|-i' 'run|--index' 'remote list|-o' 'remote list|--owner' 'remote pull|-t' 'remote pull|--tests' 'remote push|-n' 'remote push|--name' 'ai login|--base-url' 'ai login|--model'
            set pending value
        end
        if test $hasval -eq 1; and test -n "$pending"
          test "$pending" = testset; and set testset $val
          set pending ''
        end
      case '*'
        switch "$cmd|$w"
          case '|new' '|download-testlib' '|list' '|generate' '|validate' '|run' '|test' '|verify' '|cache' '|completion' '|remote' '|ai' 'list|checkers' 'list|testsets' 'list|solutions' 'list|generators' 'cache|status' 'cache|clear' 'remote|register' 'remote|list' 'remote|pull' 'remote|push' 'remote|view' 'remote|commit' 'remote|package' 'ai|login' 'ai|logout' 'ai|list' 'ai|models' 'ai|use'
            set cmd (string trim -- "$cmd $w")
          case '*'
            set npos (math $npos + 1)
        end
    end
  end
  switch $argv[1]
    case cmd
      echo $cmd
    case pending
      echo $pending
    case npos
      echo $npos
    case testset
      echo $testset
  end
end
function __polyman_in
  set -l c (__polyman_scan cmd)
  test "$c" = "$argv[1]"
end
function __polyman_awaiting
  set -l p (__polyman_scan pending)
  test -n "$p"
end
complete -c polyman -f -n '__polyman_in ""' -a 'new' -d 'Create a new problem template in the specified directory'
complete -c polyman -f -n '__polyman_in ""' -a 'download-testlib' -d 'Download testlib.h to the current directory'
complete -c polyman -f -n '__polyman_in ""' -a 'list' -d 'List local resources'
complete -c polyman -f -n '__polyman_in ""' -a 'generate' -d 'Generate tests for testsets'
complete -c polyman -f -n '__polyman_in ""' -a 'validate' -d 'Validate tests using the validator'
complete -c polyman -f -n '__polyman_in ""' -a 'run' -d 'Run solution on tests'
complete -c polyman -f -n '__polyman_in ""' -a 'test' -d 'Test validator, checker, or a solution against main correct'
complete -c polyman -f -n '__polyman_in ""' -a 'verify' -d 'Run full problem verification (generate, validate, test all)'
complete -c polyman -f -n '__polyman_in ""' -a 'cache' -d 'Manage the compilation cache of the current problem'
complete -c polyman -f -n '__polyman_in ""' -a 'completion' -d 'Print a shell completion script (bash, zsh or fish)'
complete -c polyman -f -n '__polyman_in ""' -a 'remote' -d 'Polygon remote operations'
complete -c polyman -f -n '__polyman_in ""' -a 'ai' -d 'Manage AI provider keys and the default model'
complete -c polyman -n '__polyman_in ""' -s V -l version -d 'output the version number'
complete -c polyman -n '__polyman_in ""' -s h -l help -d 'display help for command'
complete -c polyman -n '__polyman_in "new"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "download-testlib"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -f -n '__polyman_in "list"' -a 'checkers' -d 'List all available standard checkers'
complete -c polyman -f -n '__polyman_in "list"' -a 'testsets' -d 'List all testsets in the configuration'
complete -c polyman -f -n '__polyman_in "list"' -a 'solutions' -d 'List all solutions in the configuration'
complete -c polyman -f -n '__polyman_in "list"' -a 'generators' -d 'List all generators in the configuration'
complete -c polyman -n '__polyman_in "list checkers"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "list testsets"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "list solutions"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "list generators"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "generate"' -s a -l all -d 'Generate all testsets'
complete -c polyman -n '__polyman_in "generate"' -s t -l testset -r -f -a '(__polyman_names testsets)' -d 'Generate specific testset'
complete -c polyman -n '__polyman_in "generate"' -s g -l group -r -f -a '(__polyman_names groups -- (__polyman_scan testset))' -d 'Generate specific group within testset'
complete -c polyman -n '__polyman_in "generate"' -s i -l index -r -d 'Generate specific test by index'
complete -c polyman -n '__polyman_in "generate"' -l no-cache -d 'Recompile every source instead of reusing cached binaries'
complete -c polyman -n '__polyman_in "generate"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "validate"' -s a -l all -d 'Validate all testsets'
complete -c polyman -n '__polyman_in "validate"' -s t -l testset -r -f -a '(__polyman_names testsets)' -d 'Validate specific testset'
complete -c polyman -n '__polyman_in "validate"' -s g -l group -r -f -a '(__polyman_names groups -- (__polyman_scan testset))' -d 'Validate specific group within testset'
complete -c polyman -n '__polyman_in "validate"' -s i -l index -r -d 'Validate specific test by index'
complete -c polyman -n '__polyman_in "validate"' -l no-cache -d 'Recompile every source instead of reusing cached binaries'
complete -c polyman -n '__polyman_in "validate"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "run"' -s a -l all -d 'Run on all testsets'
complete -c polyman -n '__polyman_in "run"' -s t -l testset -r -f -a '(__polyman_names testsets)' -d 'Run on specific testset'
complete -c polyman -n '__polyman_in "run"' -s g -l group -r -f -a '(__polyman_names groups -- (__polyman_scan testset))' -d 'Run on specific group within testset'
complete -c polyman -n '__polyman_in "run"' -s i -l index -r -d 'Run on specific test by index'
complete -c polyman -n '__polyman_in "run"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "run"' -l no-cache -d 'Recompile every source instead of reusing cached binaries'
complete -c polyman -f -n '__polyman_in "run"; and not __polyman_awaiting; and test (__polyman_scan npos) -eq 0' -a '(__polyman_names solutions)'
complete -c polyman -n '__polyman_in "test"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "test"' -l no-cache -d 'Recompile every source instead of reusing cached binaries'
complete -c polyman -f -n '__polyman_in "test"; and not __polyman_awaiting; and test (__polyman_scan npos) -eq 0' -a '(__polyman_names solutions)'
complete -c polyman -f -n '__polyman_in "test"; and not __polyman_awaiting; and test (__polyman_scan npos) -eq 0' -a 'validator checker'
complete -c polyman -n '__polyman_in "verify"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "verify"' -l no-cache -d 'Recompile every source instead of reusing cached binaries'
complete -c polyman -f -n '__polyman_in "cache"' -a 'status' -d 'Show cached binaries, their size, and when they were used'
complete -c polyman -f -n '__polyman_in "cache"' -a 'clear' -d 'Delete the compilation cache (forces recompilation)'
complete -c polyman -f -n '__polyman_in "completion"; and not __polyman_awaiting; and test (__polyman_scan npos) -eq 0' -a 'bash zsh fish'
complete -c polyman -f -n '__polyman_in "remote"' -a 'register' -d 'Register Polygon API credentials locally'
complete -c polyman -f -n '__polyman_in "remote"' -a 'list' -d 'List problems from Polygon'
complete -c polyman -f -n '__polyman_in "remote"' -a 'pull' -d 'Pull a problem from Polygon to local directory'
complete -c polyman -f -n '__polyman_in "remote"' -a 'push' -d 'Push local problem to Polygon'
complete -c polyman -f -n '__polyman_in "remote"' -a 'view' -d 'View problem details from Polygon'
complete -c polyman -f -n '__polyman_in "remote"' -a 'commit' -d 'Commit changes to Polygon problem'
complete -c polyman -f -n '__polyman_in "remote"' -a 'package' -d 'Build problem package on Polygon'
complete -c polyman -n '__polyman_in "remote list"' -s o -l owner -r -d 'Filter problems by owner username'
complete -c polyman -n '__polyman_in "remote pull"' -s a -l all -d 'Pull all components'
complete -c polyman -n '__polyman_in "remote pull"' -s s -l solutions -d 'Pull solutions'
complete -c polyman -n '__polyman_in "remote pull"' -s c -l checker -d 'Pull checker'
complete -c polyman -n '__polyman_in "remote pull"' -s v -l validator -d 'Pull validator'
complete -c polyman -n '__polyman_in "remote pull"' -s g -l generators -d 'Pull generators'
complete -c polyman -n '__polyman_in "remote pull"' -s S -l statements -d 'Pull statements'
complete -c polyman -n '__polyman_in "remote pull"' -s t -l tests -r -d 'Pull tests (optionally specify comma-separated testset names)'
complete -c polyman -n '__polyman_in "remote pull"' -s m -l metadata -d 'Pull metadata (description and tags)'
complete -c polyman -n '__polyman_in "remote pull"' -s i -l info -d 'Pull problem info (time/memory limits)'
complete -c polyman -n '__polyman_in "remote pull"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "remote push"' -s a -l all -d 'Push all components'
complete -c polyman -n '__polyman_in "remote push"' -s s -l solutions -d 'Push solutions'
complete -c polyman -n '__polyman_in "remote push"' -s c -l checker -d 'Push checker'
complete -c polyman -n '__polyman_in "remote push"' -s v -l validator -d 'Push validator'
complete -c polyman -n '__polyman_in "remote push"' -s g -l generators -d 'Push generators'
complete -c polyman -n '__polyman_in "remote push"' -s S -l statements -d 'Push statements'
complete -c polyman -n '__polyman_in "remote push"' -s t -l tests -d 'Push tests'
complete -c polyman -n '__polyman_in "remote push"' -s m -l metadata -d 'Push metadata (description and tags)'
complete -c polyman -n '__polyman_in "remote push"' -s i -l info -d 'Update problem info (time/memory limits)'
complete -c polyman -n '__polyman_in "remote push"' -s y -l yes -d 'Create a new Polygon problem without confirmation'
complete -c polyman -n '__polyman_in "remote push"' -s n -l name -r -d 'Name (slug) for a new Polygon problem'
complete -c polyman -n '__polyman_in "remote push"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "remote view"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "remote commit"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -n '__polyman_in "remote package"' -l json -d 'Print a JSON report to stdout (human output goes to stderr)'
complete -c polyman -f -n '__polyman_in "ai"' -a 'login' -d 'Save an API key for a provider (hidden prompt or stdin)'
complete -c polyman -f -n '__polyman_in "ai"' -a 'logout' -d 'Remove the saved API key of a provider'
complete -c polyman -f -n '__polyman_in "ai"' -a 'list' -d 'List providers, which have keys (masked), and the default'
complete -c polyman -f -n '__polyman_in "ai"' -a 'models' -d 'List the known models of every provider, or of one'
complete -c polyman -f -n '__polyman_in "ai"' -a 'use' -d 'Set the default provider and model'
complete -c polyman -n '__polyman_in "ai login"' -l key-stdin -d 'Read the key from stdin instead of a prompt'
complete -c polyman -n '__polyman_in "ai login"' -l base-url -r -d 'Base URL of the server (custom only)'
complete -c polyman -n '__polyman_in "ai login"' -l model -r -d 'A model the server offers (custom only, can be repeated)'
