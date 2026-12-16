#!/usr/bin/env ruby
# typed: strict
# frozen_string_literal: true

require_relative "tap_worktree"

begin
  name = ARGV[0].to_s
  name = "starhaven-worktree/tap" if name.empty?
  checkout = ARGV[1].to_s
  checkout = Dir.pwd if checkout.empty?
  if TapWorktree.unlink(name, checkout)
    puts "Unlinked #{name}"
  else
    puts "#{name} is not linked"
  end
rescue TapWorktree::Error, SystemCallError => e
  warn "unlink_tap_worktree: #{e.message}"
  exit 1
end
