class Statement
  def initialize(csv_file)
    @csv_file = csv_file
  end

  def negate_amount
    false
  end

  def parse_and_create_transactions(make_changes: true)
    @csv_file.each_with_object([]) do |row, transactions|
      next if row[amount_header].nil?
      desc = row[vendor_header]
      amount = row[amount_header].to_f
      txn = Transaction.find_or_initialize_by(
        amount: negate_amount ? 0 - amount : amount,
        happened_on: Date.strptime(row[date_header], date_format),
        description: desc
      )
      txn.vendor = Vendor.partial_find(desc) || Vendor.create!(description: desc)
      if make_changes
        txn.save!
        transactions << txn
      else
        Rails.logger.info "Creating: #{txn.happened_on} - (#{txn.vendor&.category&.name}) #{txn.description}"
      end
    end
  end
end
