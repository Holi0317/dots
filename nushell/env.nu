# Install ENV_CONVERSIONS
export-env {
  let col_paths = {
    from_string: { |s| $s | split row ':' }
    to_string: { |v| $v | str join ':' }
  }

  $env.ENV_CONVERSIONS.MANPATH = $col_paths
  $env.ENV_CONVERSIONS.INFOPATH = $col_paths
}

# Setup XDG envs. omp requires them to respect xdg convention
export-env {
  $env.XDG_DATA_HOME = $"($env.HOME)/.local/share"
  $env.XDG_STATE_HOME = $"($env.HOME)/.local/state"
  $env.XDG_CACHE_HOME = $"($env.HOME)/.cache"
}

# Add our plugins to search path
const NU_LIB_DIRS = [
  ($nu.config-path | path dirname | path join 'plugins')
]
$env.NU_LIB_DIRS = [
  ($nu.config-path | path dirname | path join 'plugins')
]

# Setup brew, replicating what `brew shellenv` will do
# Need to set this up first so the `carapace` command is available in next
# block, at least if it's managed by brew.
export-env {
  def --env "_conf brew" [brew_prefix: string] {
    if ($brew_prefix == "") {
      return
    }

    use std/util "path add"

    $env.HOMEBREW_PREFIX = $brew_prefix
    $env.HOMEBREW_CELLAR = $brew_prefix | path join "Cellar"
    $env.HOMEBREW_REPOSITORY = if $nu.os-info.name == 'linux' {
      # For some reason on linux this is under Homebrew folder in prefix. Not
      # the case on macos.
      $brew_prefix | path join 'Homebrew'
    } else { $brew_prefix }
    path add ($brew_prefix | path join 'bin')
    path add ($brew_prefix | path join 'sbin')

    $env.MANPATH = (($env.MANPATH? | default []) | prepend '')
    $env.INFOPATH = (($env.INFOPATH? | default []) | prepend ($brew_prefix | path join 'share' 'info') )
  }

  use os.nu

  _conf brew (match $nu.os-info {
    { name: macos, arch: aarch64 } => "/opt/homebrew"
    { name: macos, arch: x86_64 } => "/usr/local"
    { name: linux } => "/home/linuxbrew/.linuxbrew"
    _ => ""
  })
}

# Prepare completion script from carapace. This will get sourced in
# autoload/completions.nu
export-env {
  $env.CARAPACE_BRIDGES = 'zsh,fish,bash,inshellisense' # optional
  def --env "_conf carapace" [] {
    if (which ^carapace | is-empty) {
      return
    }

    mkdir ~/.cache/nushell
    carapace _carapace nushell
    | save --force ~/.cache/nushell/carapace.nu
  }

  _conf carapace
}

# Mise snapshots $env.PATH on `mise activate nu`. This must run after all
# $env.PATH modification.
export-env {
  def --env "_conf mise" [] {
    if (which ^mise | is-empty) {
      return
    }

    mkdir ~/.cache/nushell
    ^mise activate nu
    | save --force ~/.cache/nushell/mise.nu
  }

  _conf mise
}
