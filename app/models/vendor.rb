class Vendor < ApplicationRecord

  PARTIAL_MATCHES = [
    "AMICA",
    "Berkeley Bowl",
    "Coffee",
    "Consumer check Withdrawal",
    "GOOGLE *FI",
    "Grocery",
    "Home Depot",
    "LYFT",
    "MTA METER",
    "OMADA HEALTH",
    "PARK METER",
    "PWP VPN",
    "Taquería",
    "TRADER JOE",
    "WALGREENS",
].freeze

  belongs_to :category, optional: true

  validates_presence_of :description

  # Match vendor descriptions that vary each time
  def self.partial_find(description)
    if partial_match = PARTIAL_MATCHES.find { |str| description.match?(/#{Regexp.escape str}/i) }
      where("description ilike '%#{partial_match}%'").last
    else
      find_by(description: description)
    end
  end
end
