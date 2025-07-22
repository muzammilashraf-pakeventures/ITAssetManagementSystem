require_relative 'models/asset'
require_relative 'models/software'
require_relative 'models/employee'
require_relative 'models/asset_manager'
require_relative 'models/maintenance_log'
require_relative 'models/vendor'

class AssetManagementApp
  def initialize
    @asset_manager = AssetManager.new
  end

  def run
    loop do
      display_menu
      choice = gets.chomp.to_i
      break if choice == 11
      handle_choice(choice)
    end
    puts "************Exiting application by Dev Muzammil. Goodbye!*********************"
  end

  private

  def display_menu
    puts "\nAsset Management System"
    puts "1. Add Asset"
    puts "2. List Assets"
    puts "3. Add Software"
    puts "4. List Software"
    puts "5. Add Employee"
    puts "6. List Employees"
    puts "7. Add Maintenance Log"
    puts "8. Assign Asset to Employee"
    puts "9. Return Asset"
    puts "10. View Assets Assigned to Employee"
    puts "11. Exit"
    print "Enter your choice (1-10): "
  end

  def handle_choice(choice)
    case choice
    when 1 then add_asset
    when 2 then list_assets
    when 3 then add_software
    when 4 then list_software
    when 5 then add_employee
    when 6 then list_employees
    when 7 then add_maintenance_log
    when 8 then assign_asset_to_employee
    when 9 then return_asset
    when 10 then view_assets_by_employee
    else puts "Invalid choice. Please try again."
    end
  end

  def add_asset
    print "Enter asset type: "
    type = gets.chomp.downcase
    print "Enter asset name: "
    name = gets.chomp
    print "Enter vendor ID: "
    vendor_id = gets.chomp.to_i
    purchase_date = Time.now.strftime('%Y-%m-%d') # Current date as purchase date
    result = @asset_manager.add_asset(type, name, purchase_date, vendor_id)
    puts result
  end

  def list_assets
    @asset_manager.list_assets.each do |asset|
    puts asset.display_info
    end
  end

  def add_software
    print "Enter asset name: "
    name = gets.chomp
    print "Enter vendor ID: "
    vendor_id = gets.chomp.to_i
    print "Enter license key: "
    license_key = gets.chomp
    print "Enter expiry date (YYYY-MM-DD): "
    expiry_date = gets.chomp
    purchase_date = Time.now.strftime('%Y-%m-%d') # Current date as purchase date
    result = @asset_manager.add_software(type = 'software', name, purchase_date, vendor_id ,license_key, expiry_date)
    puts result
  end

  def list_software
    @asset_manager.list_software.each do |software|
    puts software.display_info
    end
  end

  def assign_asset_to_employee
  print "Enter asset ID to assign: "
  asset_id = gets.chomp.to_i
  print "Enter employee name: "
  employee_name = gets.chomp
  puts @asset_manager.assign_asset(asset_id, employee_name)
end

def return_asset
  print "Enter asset ID to return: "
  asset_id = gets.chomp.to_i
  puts @asset_manager.return_asset(asset_id)
end


  def add_employee
    print "Enter employee name: "
    name = gets.chomp
    print "Enter department: "
    department = gets.chomp
    @asset_manager.add_employee(name, department)
    puts "Employee added successfully."
  end

  def view_assets_by_employee
  print "Enter employee name: "
  name = gets.chomp
  assigned_assets = @asset_manager.assets_assigned_to(name)

  if assigned_assets.empty?
    puts "No assets assigned to #{name}."
  else
    puts "Assets assigned to #{name}:"
    assigned_assets.each { |asset| puts asset.display_info }
  end
end

  def list_employees
    @asset_manager.list_employees.each do |employee|
      puts employee.display_info
    end
  end

  def add_maintenance_log
    print "Enter asset ID: "
    asset_id = gets.chomp.to_i
    print "Enter maintenance date (YYYY-MM-DD): "
    maintenance_date = gets.chomp
    print "Enter description: "
    description = gets.chomp
    print "Enter cost: "
    cost = gets.chomp.to_f
    @asset_manager.add_maintenance_log(asset_id, maintenance_date, description, cost)
    puts "Maintenance log added successfully."
  end
end
app = AssetManagementApp.new
app.run