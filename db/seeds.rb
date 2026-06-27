# Seeds for Vision Clinic MVP development
# All passwords: Password1! (change before production)

puts "Seeding users..."

admin = User.find_or_create_by!(email: "admin@visionclinic.com") do |u|
  u.name     = "Admin User"
  u.password = "Password1!"
  u.role     = :admin
  u.active   = true
end
puts "  admin: #{admin.email}"

doctor = User.find_or_create_by!(email: "doctor@visionclinic.com") do |u|
  u.name     = "Dr. Sarah Ahmed"
  u.phone    = "+92-300-1234567"
  u.password = "Password1!"
  u.role     = :doctor
  u.active   = true
end
puts "  doctor: #{doctor.email}"

patient = User.find_or_create_by!(email: "patient@visionclinic.com") do |u|
  u.name     = "Ali Khan"
  u.phone    = "+92-311-9876543"
  u.password = "Password1!"
  u.role     = :patient
  u.active   = true
end
puts "  patient: #{patient.email}"

receptionist = User.find_or_create_by!(email: "reception@visionclinic.com") do |u|
  u.name     = "Fatima Malik"
  u.phone    = "+92-321-5551234"
  u.password = "Password1!"
  u.role     = :receptionist
  u.active   = true
end
puts "  receptionist: #{receptionist.email}"

pharmacist = User.find_or_create_by!(email: "pharmacy@visionclinic.com") do |u|
  u.name     = "Usman Raza"
  u.phone    = "+92-333-4445566"
  u.password = "Password1!"
  u.role     = :pharmacist
  u.active   = true
end
puts "  pharmacist: #{pharmacist.email}"

cm = User.find_or_create_by!(email: "content@visionclinic.com") do |u|
  u.name     = "Zara Siddiqui"
  u.phone    = "+92-345-7778899"
  u.password = "Password1!"
  u.role     = :content_manager
  u.active   = true
end
puts "  content_manager: #{cm.email}"

puts "Seeding complete!"
puts ""
puts "Sample accounts (password: Password1!):"
puts "  admin@visionclinic.com"
puts "  doctor@visionclinic.com"
puts "  patient@visionclinic.com"
puts "  reception@visionclinic.com"
puts "  pharmacy@visionclinic.com"
puts "  content@visionclinic.com"
