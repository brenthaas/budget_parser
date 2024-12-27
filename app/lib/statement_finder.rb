class StatementFinder
  STATEMENT_CLASSES = [
    Statements::SfFire,
    Statements::Citi
  ]

  def self.init_statement(filename)
    csv_file = CSV.read(filename, headers: true)

    found_class = STATEMENT_CLASSES.find do |statement_class|
      statement_class::HEADER_MAP.values.all? { |header| csv_file.headers.include? header }
    end

    if found_class
      puts "Identified #{filename} as #{found_class.name}"
      found_class.new(csv_file)
    else
      puts "Failed to identify #{filename} statement type"
    end
  end
end
