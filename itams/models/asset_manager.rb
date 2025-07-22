require 'csv'

class AssetManager
  DATA_DIR = File.expand_path('../data', __dir__)

  def initialize
    @assets = Asset.load_from_csv(File.join(DATA_DIR, 'assets.csv'))
    @software = Software.load_from_csv(File.join(DATA_DIR, 'software.csv'))
    @employees = Employee.load_from_csv(File.join(DATA_DIR, 'employees.csv'))
    @maintenance_logs = MaintenanceLog.load_from_csv(File.join(DATA_DIR, 'maintenance_logs.csv'))
    @vendors = Vendor.load_from_csv(File.join(DATA_DIR, 'vendors.csv'))
  end

  def add_asset(type, name, purchase_date, vendor_id)
    vendor_exists = does_vendor_exist?(vendor_id)
    unless vendor_exists
      return "Vendor ID #{vendor_id} does not exist. Asset not added."
    end
    id = (@assets.map(&:id).max || 0) + 1
    asset = Asset.new(id, name, type, purchase_date, vendor_id)
    @assets << asset
    save_to_csv('assets.csv', @assets, %w[id name type purchase_date vendor_id assigned_to status])
    "Asset '#{name}' (ID: #{id}) added successfully."
  end

  def add_software(type, name,  purchase_date, vendor_id, license_key, expiry_date)
    vendor_exists = does_vendor_exist?(vendor_id)
    return "Vendor ID #{vendor_id} does not exist. Asset not added." unless vendor_exists
    return "License key and expiry date are required." if license_key.nil? || expiry_date.nil?
    id = (@software.map(&:id).max || 0) + 1
    software = Software.new(id, name, type, purchase_date, vendor_id, license_key, expiry_date)
    @software << software
    save_to_csv('software.csv', @software, %w[id name type purchase_date vendor_id assigned_to status license_key expiry_date])
    "Software '#{name}' (ID: #{id}) added successfully."
  end

  def add_employee(name, department)
    id = (@employees.map(&:id).max || 0) + 1
    employee = Employee.new(id, name, department)
    @employees << employee
    save_to_csv('employees.csv', @employees, %w[id name department])
  end

  def add_maintenance_log(asset_id, maintenance_date, description, cost)
    id = (@maintenance_logs.map(&:id).max || 0) + 1
    log = MaintenanceLog.new(id, asset_id, maintenance_date, description, cost)
    @maintenance_logs << log
    save_to_csv('maintenance_logs.csv', @maintenance_logs, %w[id asset_id maintenance_date description cost])
  end

  def assign_asset(asset_id, employee_name)
  asset = @assets.find { |a| a.id == asset_id }
  employee = @employees.find { |e| e.name.downcase == employee_name.downcase }
  return "Employee not found." unless employee
  return "Asset not found." unless asset
  return "Asset is already assigned." if asset.status == 'assigned'

  asset.assigned_to = employee.name
  asset.status = 'assigned'
  save_to_csv('assets.csv', @assets, %w[id name type purchase_date vendor_id assigned_to status])
  "Asset assigned to #{employee.name}."
end

def return_asset(asset_id)
  asset = @assets.find { |a| a.id == asset_id }
  return "Asset not found." unless asset
  return "Asset is already available." if asset.status == 'available'

  asset.assigned_to = nil
  asset.status = 'available'
  save_to_csv('assets.csv', @assets, %w[id name type purchase_date vendor_id assigned_to status])
  "Asset returned successfully."
end

def assets_assigned_to(employee_name)
  @assets.select { |asset| asset.assigned_to&.downcase == employee_name.downcase }
end


  def list_assets
    @assets
  end

  def list_software
    @software
  end

  def list_employees
    @employees
  end

  private

  def save_to_csv(file_name, objects, headers)
    CSV.open(File.join(DATA_DIR, file_name), 'w') do |csv|
      csv << headers
      objects.each { |obj| csv << obj.to_csv_row }
    end
  end

  def does_vendor_exist?(vendor_id)
    @vendors.any? { |v| v.id == vendor_id }
  end
end
