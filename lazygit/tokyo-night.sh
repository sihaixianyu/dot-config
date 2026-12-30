#!/bin/sh
# VS Code Tokyo Night Storm: composite #db4b4b22 / #41a6b520 over #24283b
# once for changed lines and twice for changed words.
delta --dark --paging=never --syntax-theme='Catppuccin Mocha' --true-color=always \
  --width="$1" --keep-plus-minus-markers --line-numbers \
  --line-numbers-left-style='#7f8b99' --line-numbers-right-style='#7f8b99' \
  --line-numbers-zero-style='#9aa5b4' \
  --line-numbers-minus-style='bold #ff5269' --line-numbers-plus-style='bold #6cc6a1' \
  --file-style='bold #87c3ff' --file-decoration-style='#7f8b99' \
  --hunk-header-style='line-number syntax' --hunk-header-line-number-style='bold #82d2ce' \
  --hunk-header-decoration-style='#7f8b99' \
  --minus-style='syntax #3c2d3d' --minus-emph-style='syntax #52313f' \
  --plus-style='syntax #28384a' --plus-emph-style='syntax #2b4658' |
  # Translate delta's built-in Mocha foregrounds without a bat theme cache.
  # Only match truecolor SGR sequences, leaving diff text and backgrounds intact.
  {
    fg="$(printf '\033')\[([0-9;]*;)?38;2"
    LC_ALL=C sed -E "
      s/($fg);205;214;244m/\1;169;177;214m/g
      s/($fg);147;153;178m/\1;115;125;167m/g
      s/($fg);108;112;134m/\1;95;105;150m/g
      s/($fg);186;194;222m/\1;154;165;206m/g
      s/($fg);203;166;247m/\1;187;154;247m/g
      s/($fg);137;180;250m/\1;122;162;247m/g
      s/($fg);166;227;161m/\1;158;206;106m/g
      s/($fg);250;179;135m/\1;255;158;100m/g
      s/($fg);249;226;175m/\1;42;195;222m/g
      s/($fg);235;160;172m/\1;224;175;104m/g
      s/($fg);243;139;168m/\1;247;118;142m/g
      s/($fg);245;194;231m/\1;187;154;247m/g
      s/($fg);148;226;213m/\1;115;218;202m/g
      s/($fg);137;220;235m/\1;125;207;255m/g
      s/($fg);116;199;236m/\1;137;221;255m/g
      s/($fg);180;190;254m/\1;125;207;255m/g
      s/($fg);242;205;205m/\1;192;202;245m/g
      s/($fg);245;224;220m/\1;207;201;194m/g
    "
  }
