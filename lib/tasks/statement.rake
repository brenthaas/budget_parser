namespace :statement do
  desc "Imports a statement"
  task :import, [ :filename, :make_changes ] => [ :environment ] do |_, args|
    statement = StatementFinder.init_statement args.filename
    puts "Parsing #{statement.class.name} statement #{args.filename}"
    transactions = statement.parse_and_create_transactions(make_changes: (args.make_changes =~ /true/i) )
    puts "Imported #{transactions.count} transactions"
  end
end
