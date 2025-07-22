require 'csv'

class Employee
  attr_reader :id, :name, :department

  def initialize(id, name, department)
    @id = id
    @name = name
    @department = department
  end

  def display_info
    "ID: #{@id}, Name: #{@name}, Department: #{@department}"
  end

  def to_csv_row
    [@id, @name, @department]
  end

  def self.load_from_csv(file_path)
    employees = []
    CSV.foreach(file_path, headers: true) do |row|
      employees << new(
        row['id'].to_i,
        row['name'], 
        row['department']
      )
    end
    employees
  end
end
