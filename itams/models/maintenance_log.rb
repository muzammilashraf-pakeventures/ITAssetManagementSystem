require 'csv'

class MaintenanceLog
  attr_reader :id, :asset_id, :maintenance_date, :description, :cost

  def initialize(id, asset_id, maintenance_date, description, cost)
    @id = id
    @asset_id = asset_id
    @maintenance_date = maintenance_date
    @description = description
    @cost = cost
  end

  def display_info
    "ID: #{@id}, Asset ID: #{@asset_id}, Maintenance Date: #{@maintenance_date}, Description: #{@description} , Cost: #{@cost}"
  end

  def to_csv_row
    [@id, @asset_id, @maintenance_date, @description, @cost]
  end

  def self.load_from_csv(file_path)
    logs = []
    CSV.foreach(file_path, headers: true) do |row|
      logs << new(
        row['id'].to_i,
        row['asset_id'].to_i,
        row['maintenance_date'],
        row['description'],
        row['cost'].to_f
      )
    end
    logs
  end
end