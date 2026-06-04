# =============================================================================
# Phase 2 — The AI Audit: Bank Account
#
# This script was "written by AI." It has exactly 5 mistakes:
#   - 2 syntax errors  (Ruby won't even run until these are fixed)
#   - 3 logic flaws    (Ruby runs but produces wrong results)
#
# Your job: find all 5, add a comment above each bug, then fix them.
# Use this format for your comments:
#   # BUG [n]: [what is wrong] -> FIX: [what it should be]
# =============================================================================

class BankAccount
  attr_reader :balance, :owner

  def initialize(owner, initial_balance)
    @owner   = owner
    @balance = initial_balance
    @rate    = 0.05
  end

  def deposit(amount)
    if amount > 0
      # BUG 3: Logic. Depositing is subtracting the amount instead of adding. -> FIX: Change -= to +=
      @balance += amount
      puts "  New balance: $#{"%.2f" % @balance}"
    else
      puts "  Error: Deposit amount must be positive."
    end
  end

  def withdraw(amount)
    # BUG 4: Logic. No check for insufficient funds, allowing negative balances. -> FIX: Add a conditional check to ensure @balance >= amount.
    if amount <= @balance
      @balance -= amount
      puts "  New balance: $#{"%.2f" % @balance}"
    else
      puts "  Error: Insufficient funds. Balance: $#{"%.2f" % @balance}"
    end
  # BUG 1: Syntax. Missing `end` for the withdraw method. -> FIX: Add the `end` keyword here.
  end

  def apply_interest
    # BUG 5: Logic. Overwrites the balance with the interest value instead of adding it. -> FIX: Add the interest to the balance (e.g., @balance += @balance * @rate).
    @balance += @balance * @rate
    puts "  New balance: $#{"%.2f" % @balance}"
  end

  def display_info
    puts "Owner  : #{@owner}"
    # BUG 2: Syntax. Invalid string interpolation syntax uses ( instead of {. -> FIX: Change #(@balance} to #{@balance}.
    puts "Balance: $#{"%.2f" % @balance}" 
  end
end

# --- Script entry point ---

account = BankAccount.new("Alice", 1000)

puts "=== Account Info ==="
account.display_info
puts

puts "Depositing $500..."
account.deposit(500)
puts

puts "Withdrawing $200..."
account.withdraw(200)
puts

puts "Applying 5% interest..."
account.apply_interest
puts

puts "Attempting to overdraw $2000..."
account.withdraw(2000)
puts
account.display_info