require 'csv'
require_relative 'asset'

class Software < Asset
  attr_reader :license_key, :expiry_date

  def initialize(d, name, type, purchase_date, vendor_id, assigned_to = nil, status = 'available', liscense_key, expiry_date)
    super(id, name, type, purchase_date, vendor_id)
    @license_key = liscense_key
    @expiry_date = expiry_date
  end

  def display_info
    super + ", License Key: #{@license_key}, Expiry Date: #{@expiry_date}"
  end

  def to_csv_row
    [@id, @name, @type, @purchase_date, @vendor_id, @assigned_to, @status, @license_key, @expiry_date]
  end

  def self.load_from_csv(file_path)
    softwares = []
    CSV.foreach(file_path, headers: true) do |row|
      softwares << new(
        row['id'].to_i,
        row['name'],
        row['type'],
        row['purchase_date'],
        row['vendor_id'].to_i,
        row['assigned_to'],
        row['status'] || 'available',
        row['liscense_key'],
        row['expiry_date']
      )
    end
    softwares  
  end 
end


    

