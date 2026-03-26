# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
require 'faker'

i = 0

# Modify this
to_generate = 10
#################

while i < to_generate
    patient_name = Faker::Name.name
    doctor_name = Faker::Name.name

    Patient.create(
        first_name: patient_name.split[0],
        last_name: patient_name.split[1]
    )

    Doctor.create(
        first_name: doctor_name.split[0],
        last_name: doctor_name.split[1],
        specialty: Faker::Sport.sport,
        zip_code: "#{rand(65..90).chr}#{rand(100..200)}"
    )
    
    start_date = DateTime.new(2025, 1, 1)
    end_date = DateTime.new(2028, 12, 31)
    rand_date = start_date + rand((end_date - start_date).to_i)

    Appointment.create(
        doctor: Doctor.find(rand(Doctor.first.id..Doctor.last.id)),
        patient: Patient.find(rand(Patient.first.id..Patient.last.id)),
        date: rand_date
    )
    i += 1
end