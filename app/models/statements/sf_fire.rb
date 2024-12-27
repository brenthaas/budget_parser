module Statements
  class SfFire < Statement
    HEADER_MAP = {
      date: "Posting Date",
      amount: "Amount",
      vendor: "Description"
    }

    def date_format
      "%m/%d/%Y"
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
