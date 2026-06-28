# Seeds for Vision Clinic MVP development
# All passwords: Password1! (change before production)

puts "Seeding users..."

superadmin = User.find_or_create_by!(email: "superadmin@visionclinic.com") do |u|
  u.name     = "Super Admin"
  u.password = "Password1!"
  u.role     = :super_admin
  u.active   = true
end
puts "  super_admin: #{superadmin.email}"

admin = User.find_or_create_by!(email: "admin@visionclinic.com") do |u|
  u.name     = "Admin User"
  u.password = "Password1!"
  u.role     = :admin
  u.active   = true
end
puts "  admin: #{admin.email}"

doctor = User.find_or_create_by!(email: "doctor@visionclinic.com") do |u|
  u.name     = "Sarah Ahmed"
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

puts "Seeding doctor profile..."

DoctorProfile.find_or_create_by!(user: doctor) do |p|
  p.specialization    = "Ophthalmology"
  p.qualification     = "MBBS, FCPS (Ophthalmology)"
  p.bio               = "Dr. Sarah Ahmed is a specialist in medical and surgical eye care with over 10 years of clinical experience."
  p.consultation_fee  = 1500.00
  p.active            = true
end
puts "  doctor profile created"

puts "Seeding patient profile..."

PatientProfile.find_or_create_by!(user: patient) do |p|
  p.date_of_birth             = Date.new(1990, 5, 15)
  p.gender                    = :male
  p.blood_group                = "O+"
  p.address                   = "House 12, Street 5, F-7/1, Islamabad"
  p.emergency_contact_name    = "Sara Khan"
  p.emergency_contact_phone   = "+92-300-9998877"
end
puts "  patient profile created (#{patient.patient_profile.patient_number})"

puts "Seeding sample appointment..."

doctor_profile  = DoctorProfile.find_by!(user: doctor)
patient_profile = PatientProfile.find_by!(user: patient)
receptionist_user = User.find_by!(email: "reception@visionclinic.com")

Appointment.find_or_create_by!(
  patient_profile: patient_profile,
  doctor_profile:  doctor_profile,
  scheduled_at:    Time.current.tomorrow.change(hour: 10, min: 0)
) do |a|
  a.created_by      = receptionist_user
  a.status          = :confirmed
  a.duration_minutes = 30
  a.reason          = "Eye examination and vision test"
end
puts "  appointment created"

puts "Seeding blog categories and tags..."

eye_care = BlogCategory.find_or_create_by!(name: "Eye Care Tips")
glaucoma = BlogCategory.find_or_create_by!(name: "Glaucoma")
nutrition = BlogCategory.find_or_create_by!(name: "Nutrition & Vision")

tag_vision   = BlogTag.find_or_create_by!(name: "Vision Health")
tag_children = BlogTag.find_or_create_by!(name: "Children's Eyes")
tag_tips     = BlogTag.find_or_create_by!(name: "Practical Tips")

puts "  blog categories and tags seeded"

puts "Seeding sample blog post..."

doctor_user = User.find_by!(email: "doctor@visionclinic.com")

unless BlogPost.exists?(title: "5 Tips for Healthy Eyes")
  post = BlogPost.create!(
    title:         "5 Tips for Healthy Eyes",
    author:        doctor_user,
    blog_category: eye_care,
    excerpt:       "Simple daily habits that can protect your vision for years to come.",
    status:        :published,
    published_at:  1.week.ago
  )
  post.body = "Regular eye exams, a balanced diet rich in omega-3s, UV protection, screen breaks, and not smoking are the five most impactful things you can do for long-term eye health."
  post.save!
  post.blog_tags << tag_vision << tag_tips
  puts "  sample blog post created and published"
end

puts "Seeding medicines..."

[
  { name: "Maxitrol",        generic_name: "Neomycin/Polymyxin B/Dexamethasone", unit: "drops",   category: "eye_drop",    stock_quantity: 50 },
  { name: "Timolol",         generic_name: "Timolol Maleate 0.5%",               unit: "drops",   category: "eye_drop",    stock_quantity: 40 },
  { name: "Latanoprost",     generic_name: "Latanoprost 0.005%",                  unit: "drops",   category: "eye_drop",    stock_quantity: 30 },
  { name: "Ciprofloxacin",   generic_name: "Ciprofloxacin HCl",                  unit: "tablet",  category: "antibiotic",  stock_quantity: 200 },
  { name: "Ibuprofen",       generic_name: "Ibuprofen 400mg",                    unit: "tablet",  category: "analgesic",   stock_quantity: 300 },
  { name: "Chloramphenicol", generic_name: "Chloramphenicol 1%",                 unit: "drops",   category: "eye_drop",    stock_quantity: 25 },
  { name: "Vitamin A",       generic_name: "Retinol 10000 IU",                   unit: "capsule", category: "vitamin",     stock_quantity: 100 },
  { name: "Prednisolone",    generic_name: "Prednisolone Acetate 1%",            unit: "drops",   category: "steroid",     stock_quantity: 20 },
].each do |attrs|
  Medicine.find_or_create_by!(name: attrs[:name]) do |m|
    m.assign_attributes(attrs)
    m.active = true
  end
end
puts "  #{Medicine.count} medicines seeded"

puts "Seeding site settings..."
{
  "clinic_name"   => "Vision Clinic",
  "tagline"       => "Clear Vision, Compassionate Care",
  "address"       => "123 Main Street, Lahore, Pakistan",
  "phone"         => "+92-42-1234567",
  "email"         => "info@visionclinic.com",
  "working_hours" => "Mon–Sat: 9am – 6pm",
  "facebook_url"  => "",
  "instagram_url" => ""
}.each do |key, value|
  SiteSetting.find_or_create_by!(key: key) { |s| s.value = value }
end
puts "  #{SiteSetting.count} settings seeded"

puts "Seeding CMS pages..."
[
  {
    title: "About Us",
    body: "<h2>About Vision Clinic</h2><p>Vision Clinic is a leading ophthalmology practice dedicated to providing comprehensive eye care services. Our team of experienced doctors uses the latest technology to diagnose and treat a wide range of eye conditions.</p><p>We are committed to delivering personalized, compassionate care to every patient.</p>",
    published: true
  },
  {
    title: "Services",
    body: "<h2>Our Services</h2><ul><li><strong>Comprehensive Eye Exams</strong> – Full diagnostic evaluations for all ages</li><li><strong>Prescription Glasses &amp; Contacts</strong> – Wide selection and expert fitting</li><li><strong>Cataract Surgery</strong> – Advanced surgical treatment</li><li><strong>Glaucoma Management</strong> – Early detection and ongoing care</li><li><strong>Diabetic Eye Care</strong> – Specialized monitoring and treatment</li><li><strong>Pediatric Eye Care</strong> – Gentle care for children's vision needs</li></ul>",
    published: true
  },
  {
    title: "Contact",
    body: "<h2>Contact Us</h2><p>We'd love to hear from you. Please reach out using any of the methods below:</p><p><strong>Phone:</strong> +92-42-1234567<br><strong>Email:</strong> info@visionclinic.com<br><strong>Address:</strong> 123 Main Street, Lahore, Pakistan</p><p>Walk-ins welcome during working hours.</p>",
    published: true
  }
].each do |attrs|
  Page.find_or_create_by!(title: attrs[:title]) do |p|
    p.body      = attrs[:body]
    p.published = attrs[:published]
  end
end
puts "  #{Page.count} pages seeded"

puts ""
puts "Seeding complete!"
puts ""
puts "Sample accounts (password: Password1!):"
puts "  admin@visionclinic.com"
puts "  doctor@visionclinic.com"
puts "  patient@visionclinic.com"
puts "  reception@visionclinic.com"
puts "  pharmacy@visionclinic.com"
puts "  content@visionclinic.com"
