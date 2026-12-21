# Removes the separator after the start sentinel and normalizes PTY line endings.
# All remaining bytes belong to the command output and must be preserved.
private def strip_terminal_noise(text : String) : String
  text
    .gsub("\r\n", "\n")
    .sub(/\A\n/, "")
end
