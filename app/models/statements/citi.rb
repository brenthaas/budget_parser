module Statements
  class Citi < Statement
    HEADER_MAP = {
      date: "Date",
      amount: "Debit",
      vendor: "Description"
    }

    def date_format
      "%m/%d/%Y"
    end

    def negate_amount
      true
    end

    def amount_header
      HEADER_MAP[:amount]
    end

    def date_header
      HEADER_MAP[:date]
    end

    def vendor_header
      HEADER_MAP[:vendor]
    end
  end
end
