require 'csv'

class ParseVendorCategories
  DESCRIPTION_HEADER = "Merchant / Description".freeze
  CATEGORY_HEADER = "Category".freeze

  def self.parse(csv_file)
    parsed = CSV.read(csv_file, headers: true)

    parsed.each do |row|
      desc = row[DESCRIPTION_HEADER]
      cat = row[CATEGORY_HEADER]

      if found_vendor = Vendor.find_by(description: desc)
        puts "Vendor #{desc} exists (#{found_vendor.id})"
        if cat != found_vendor.category
          puts "  - Category is different!! #{cat} / #{found_vendor.category.name}"
        end
        next
      end

      category = Category.find_or_create_by(name: cat)
      new_vendor = Vendor.create(description: desc, category: category)
      puts "Created Vendor #{new_vendor.id} - #{desc} (#{category.name} - #{category.id})"
    end
  end
end
