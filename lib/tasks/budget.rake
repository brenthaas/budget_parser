desc "Outputs all transactions in the specified month"
task :export, [ :date ] => [ :environment ] do |_, args|
  parsed_date = Date.parse(args.date)
  start_date = parsed_date.beginning_of_month
  end_date = parsed_date.end_of_month

  puts "Date,Description,Category,Amount"
  Transaction.where(happened_on: start_date..end_date).order(happened_on: :asc).each do |t|
    puts [
      t.happened_on.strftime("%Y/%m/%d"),
      t.description.gsub(/,/, ""),
      t.vendor&.category&.name,
      sprintf("%0.2f", t.amount)
    ].join(",")
  end
end
