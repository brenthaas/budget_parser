class Statement
  OUTPUT_HEADERS = %w[Date Vendor Category Amount]

  def initialize(csv_file)
    @csv_file = csv_file
  end

  def negate_amount
    false
  end

  def parse_transactions(dry_run: false)
    @csv_file.each do |row|
      next if row[amount_header].nil?
      desc = row[vendor_header]
      amount = row[amount_header].to_f
      txn = Transaction.find_or_initialize_by(
        amount: negate_amount ? 0 - amount : amount,
        happened_on: Date.strptime(row[date_header], date_format),
        description: desc
      )
      txn.vendor = Vendor.partial_find(desc) || Vendor.create!(description: desc)
      if dry_run
        puts "Creating: #{txn.happened_on} - (#{txn.vendor&.category&.name}) #{txn.description}"
      else
        txn.save!
      end
    end
  end
end
