class CategorizeVendors
  def self.run
    Vendor.where(category_id: nil).each do |vendor|
      puts "What Category is: '#{vendor.description}'?"
      cat = gets.chomp
      if cat == "?"
        puts "Vendors:"
        puts Category.all.pluck(:name).sort
        puts "Select category for '#{vendor.description}'"
        cat = gets.chomp
      end
      if cat =~ /^q$/i
        puts "Exiting"
        return
      elsif cat.blank?
        puts "Skipping..."
        next
      end
      category = Category.where("name ilike '%#{cat}%'").last
      if category.nil?
        puts "Can't find '#{cat}'!"
      else
        puts "Categorizing as #{category.name}"
        vendor.update(category: category)
      end
    end
  end
end
