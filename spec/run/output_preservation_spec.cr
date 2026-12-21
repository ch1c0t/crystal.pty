require "spec"
require "../../src/pty"

describe PTY do
  it "preserves leading, internal, and trailing newlines in command output" do
    output, exit_code = PTY.run("printf '\\nfirst\\n\\nlast\\n'")

    exit_code.should eq(0)
    output.should eq("\nfirst\n\nlast\n")
  end

  it "preserves whitespace at the boundaries of command output" do
    output, exit_code = PTY.run("printf '  leading and trailing  \\n'")

    exit_code.should eq(0)
    output.should eq("  leading and trailing  \n")
  end

  it "preserves output that does not end with a newline" do
    output, exit_code = PTY.run("printf 'without-final-newline'")

    exit_code.should eq(0)
    output.should eq("without-final-newline")
  end

  it "returns an empty string when a command produces no output" do
    output, exit_code = PTY.run("true")

    exit_code.should eq(0)
    output.should eq("")
  end
end
