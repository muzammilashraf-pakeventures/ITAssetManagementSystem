require 'csv'

class Vendor
  attr_reader :id, :name, :contact
  
  def initialize(id, name, contact)
    @id = id
    @name = name
    @contact = contact
  end 

  def display_info
    "ID: #{@id}, Name: #{@name}, Contact: #{@contact}"
  end

  def to_csv_row
    [@id, @name, @contact]
  end

  def self.load_from_csv(file_path)
    vendors = []
    CSV.foreach(file_path, headers: true) do |row|
      vendors << new(
        row['id'].to_i,
        row['name'],
        row['contact']    
      )
    end
    vendors
  end
end