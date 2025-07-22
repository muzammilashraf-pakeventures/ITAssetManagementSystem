require 'csv'

class Asset
  attr_reader :id, :name, :type, :purchase_date, :vendor_id
  attr_accessor :assigned_to, :status  

  def initialize(id, name, type, purchase_date, vendor_id, assigned_to = nil, status = 'available')
    @id = id
    @name = name
    @type = type
    @purchase_date = purchase_date
    @vendor_id = vendor_id
    @assigned_to = assigned_to
    @status = status
  end

  def display_info
    "ID: #{@id}, Name: #{@name}, Type: #{@type}, Purchase Date: #{@purchase_date}, Vendor ID: #{@vendor_id}, Assigned To: #{@assigned_to}, Status: #{@status}"
  end

  def to_csv_row
    [@id, @name, @type, @purchase_date, @vendor_id, @assigned_to, @status]
  end

  def self.load_from_csv(file_path)
    assets = []
    CSV.foreach(file_path, headers: true) do |row|
      assets << new(
        row['id'].to_i,
        row['name'],
        row['type'],
        row['purchase_date'],
        row['vendor_id'].to_i,
        row['assigned_to'],
        row['status'] || 'available'
      )
    end
    assets
  end
end
