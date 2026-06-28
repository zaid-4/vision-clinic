# Seeds for Vision Clinic MVP development
# All passwords: Password1! (change before production)
require "open-uri"

def attach_image_from_url(record, field, url)
  uri = URI.parse(url)
  file = uri.open(
    "User-Agent" => "Mozilla/5.0 (compatible; VisionClinic/1.0)",
    read_timeout: 15
  )
  ext = url.include?("jpg") || url.include?("jpeg") ? ".jpg" : ".jpg"
  filename = "#{field}_#{record.id}#{ext}"
  record.public_send(field).attach(io: file, filename: filename, content_type: "image/jpeg")
rescue => e
  puts "    Warning: could not attach image — #{e.message}"
end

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

puts "Seeding additional patients..."

patient2 = User.find_or_create_by!(email: "patient2@visionclinic.com") do |u|
  u.name     = "Sara Malik"
  u.phone    = "+92-333-2223344"
  u.password = "Password1!"
  u.role     = :patient
  u.active   = true
end

patient3 = User.find_or_create_by!(email: "patient3@visionclinic.com") do |u|
  u.name     = "Hamid Sheikh"
  u.phone    = "+92-300-5556677"
  u.password = "Password1!"
  u.role     = :patient
  u.active   = true
end

PatientProfile.find_or_create_by!(user: patient2) do |p|
  p.date_of_birth           = Date.new(1985, 8, 22)
  p.gender                  = :female
  p.blood_group             = "A+"
  p.address                 = "Flat 4B, Gulberg II, Lahore"
  p.emergency_contact_name  = "Ahmed Malik"
  p.emergency_contact_phone = "+92-300-1112233"
end

PatientProfile.find_or_create_by!(user: patient3) do |p|
  p.date_of_birth           = Date.new(1972, 3, 10)
  p.gender                  = :male
  p.blood_group             = "B-"
  p.address                 = "House 7, DHA Phase 5, Lahore"
  p.emergency_contact_name  = "Nadia Sheikh"
  p.emergency_contact_phone = "+92-321-9998877"
end
puts "  #{PatientProfile.count} patient profiles total"

puts "Seeding sample appointments..."

doctor_profile  = DoctorProfile.find_by!(user: doctor)
patient_profile = PatientProfile.find_by!(user: patient)
patient_profile2 = PatientProfile.find_by!(user: patient2)
patient_profile3 = PatientProfile.find_by!(user: patient3)
receptionist_user = User.find_by!(email: "reception@visionclinic.com")

Appointment.find_or_create_by!(
  patient_profile: patient_profile,
  doctor_profile:  doctor_profile,
  scheduled_at:    Time.current.tomorrow.change(hour: 10, min: 0)
) do |a|
  a.created_by       = receptionist_user
  a.status           = :confirmed
  a.duration_minutes = 30
  a.reason           = "Eye examination and vision test"
end

Appointment.find_or_create_by!(
  patient_profile: patient_profile2,
  doctor_profile:  doctor_profile,
  scheduled_at:    Time.current.tomorrow.change(hour: 11, min: 30)
) do |a|
  a.created_by       = receptionist_user
  a.status           = :confirmed
  a.duration_minutes = 30
  a.reason           = "Follow-up for glaucoma monitoring"
end

Appointment.find_or_create_by!(
  patient_profile: patient_profile3,
  doctor_profile:  doctor_profile,
  scheduled_at:    Time.current - 3.days
) do |a|
  a.created_by       = receptionist_user
  a.status           = :completed
  a.duration_minutes = 45
  a.reason           = "Diabetic retinopathy screening"
  a.completed_at     = Time.current - 3.days + 1.hour
end

puts "  #{Appointment.count} appointments total"

puts "Seeding sample prescriptions..."

maxitrol      = Medicine.find_by!(name: "Maxitrol")
timolol       = Medicine.find_by!(name: "Timolol")
ciprofloxacin = Medicine.find_by!(name: "Ciprofloxacin")
vitamin_a     = Medicine.find_by!(name: "Vitamin A")

unless Prescription.exists?(patient_profile: patient_profile)
  rx1 = Prescription.create!(
    patient_profile: patient_profile,
    doctor_profile:  doctor_profile,
    notes:           "Take all medicines as directed. Return in 2 weeks for follow-up.",
    status:          :pending
  )
  rx1.prescription_items.create!([
    { medicine: maxitrol,  dosage: "1 drop", frequency: "Three times daily", duration: "7 days",  quantity: 1, instructions: "In affected eye" },
    { medicine: vitamin_a, dosage: "1 cap",  frequency: "Once daily",         duration: "30 days", quantity: 1, instructions: "After breakfast" },
  ])
end

unless Prescription.exists?(patient_profile: patient_profile2)
  rx2 = Prescription.create!(
    patient_profile: patient_profile2,
    doctor_profile:  doctor_profile,
    notes:           "Continue glaucoma drops. Monitor IOP monthly.",
    status:          :dispensed,
    dispensed_at:    Time.current - 3.days,
    dispensed_by:    pharmacist
  )
  rx2.prescription_items.create!([
    { medicine: timolol, dosage: "1 drop", frequency: "Twice daily", duration: "Ongoing", quantity: 2, instructions: "In both eyes, morning and evening" },
  ])
end

unless Prescription.exists?(walk_in_patient_name: "Walk-in Patient")
  rx3 = Prescription.create!(
    walk_in_patient_name: "Walk-in Patient",
    doctor_profile:       doctor_profile,
    notes:                "General eye infection. Review in 5 days.",
    status:               :pending
  )
  rx3.prescription_items.create!([
    { medicine: ciprofloxacin, dosage: "500mg", frequency: "Twice daily", duration: "5 days", quantity: 10, instructions: "After meals" },
  ])
end
puts "  #{Prescription.count} prescriptions total"

puts "Seeding sample invoices..."

unless Invoice.exists?(patient_profile: patient_profile)
  inv1 = Invoice.create!(
    patient_profile: patient_profile,
    created_by:      receptionist_user,
    status:          :issued,
    issued_at:       Time.current - 2.days,
    discount_cents:  5000,
    notes:           "10% loyalty discount applied"
  )
  inv1.invoice_items.create!([
    { description: "Consultation Fee",  quantity: 1, unit_price_cents: 150000, total_cents: 150000 },
    { description: "Maxitrol Eye Drop", quantity: 1, unit_price_cents: 85000,  total_cents: 85000  },
    { description: "Vitamin A Capsules", quantity: 1, unit_price_cents: 8000,  total_cents: 8000   },
  ])
  inv1.send(:compute_totals); inv1.save!
end

unless Invoice.exists?(patient_profile: patient_profile2)
  inv2 = Invoice.create!(
    patient_profile: patient_profile2,
    created_by:      receptionist_user,
    status:          :paid
  )
  inv2.invoice_items.create!([
    { description: "Consultation Fee", quantity: 1, unit_price_cents: 150000, total_cents: 150000 },
    { description: "Timolol 0.5%",     quantity: 2, unit_price_cents: 45000,  total_cents: 90000  },
  ])
  inv2.send(:compute_totals); inv2.save!
  Payment.create!(
    invoice:        inv2,
    amount_cents:   inv2.total_cents,
    payment_method: :cash,
    paid_at:        Time.current - 1.day,
    recorded_by:    receptionist_user
  )
end
puts "  #{Invoice.count} invoices total"

puts "Seeding blog categories and tags..."

eye_care = BlogCategory.find_or_create_by!(name: "Eye Care Tips")
glaucoma = BlogCategory.find_or_create_by!(name: "Glaucoma")
nutrition = BlogCategory.find_or_create_by!(name: "Nutrition & Vision")

tag_vision   = BlogTag.find_or_create_by!(name: "Vision Health")
tag_children = BlogTag.find_or_create_by!(name: "Children's Eyes")
tag_tips     = BlogTag.find_or_create_by!(name: "Practical Tips")

puts "  blog categories and tags seeded"

puts "Seeding blog posts..."

doctor_user = User.find_by!(email: "doctor@visionclinic.com")
cm_user     = User.find_by!(email: "content@visionclinic.com")

tag_prevention = BlogTag.find_or_create_by!(name: "Prevention")
tag_glaucoma   = BlogTag.find_or_create_by!(name: "Glaucoma")
tag_screen     = BlogTag.find_or_create_by!(name: "Screen Health")
tag_diet       = BlogTag.find_or_create_by!(name: "Diet & Nutrition")

blog_posts_data = [
  {
    title:         "5 Essential Tips for Maintaining Healthy Eyes",
    author:        doctor_user,
    blog_category: eye_care,
    excerpt:       "Simple daily habits that can protect your vision for years to come — backed by ophthalmology research.",
    status:        :published,
    published_at:  2.weeks.ago,
    tags:          [tag_vision, tag_tips, tag_prevention],
    image_url:     "https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=800&q=80",
    body:          <<~HTML
      <h2>Why Eye Health Matters</h2>
      <p>Your eyes are your window to the world — yet many of us take them for granted until something goes wrong. The good news is that most serious vision problems are preventable with a few simple habits.</p>

      <h3>1. Schedule Regular Eye Examinations</h3>
      <p>A comprehensive eye exam can detect problems long before you notice any symptoms. Conditions like glaucoma, diabetic retinopathy, and macular degeneration are far easier to treat when caught early. Adults should get a full exam every 1–2 years; children should be screened before starting school.</p>

      <h3>2. Eat for Your Eyes</h3>
      <p>A diet rich in omega-3 fatty acids, lutein, zinc, and vitamins C and E helps ward off age-related vision problems. Excellent sources include:</p>
      <ul>
        <li><strong>Leafy greens</strong> — spinach, kale, and collard greens</li>
        <li><strong>Oily fish</strong> — salmon, tuna, and sardines</li>
        <li><strong>Eggs and nuts</strong> — rich in lutein and vitamin E</li>
        <li><strong>Citrus fruits</strong> — oranges and grapefruits for vitamin C</li>
      </ul>

      <h3>3. Wear UV-Protective Sunglasses</h3>
      <p>Prolonged UV exposure accelerates cataract formation and can damage the retina. Choose sunglasses that block 99–100% of both UVA and UVB radiation. Wrap-around styles offer the best protection against peripheral light.</p>

      <h3>4. Follow the 20-20-20 Rule for Screen Users</h3>
      <p>Digital eye strain affects millions of people who spend long hours in front of screens. Every 20 minutes, look at something 20 feet away for at least 20 seconds. This allows your focusing muscles to relax and reduces fatigue.</p>

      <h3>5. Never Smoke</h3>
      <p>Smoking doubles your risk of developing cataracts and macular degeneration. It also damages the optic nerve and restricts blood flow to the retina. Quitting at any age measurably reduces these risks.</p>

      <p><em>If you notice sudden changes in your vision — floaters, flashes of light, or a curtain-like shadow — seek medical attention immediately.</em></p>
    HTML
  },
  {
    title:         "Understanding Glaucoma: The Silent Thief of Sight",
    author:        doctor_user,
    blog_category: glaucoma,
    excerpt:       "Glaucoma has no early warning signs — it can steal your peripheral vision before you ever notice a problem. Here's what you need to know.",
    status:        :published,
    published_at:  10.days.ago,
    tags:          [tag_glaucoma, tag_vision, tag_prevention],
    image_url:     "https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=800&q=80",
    body:          <<~HTML
      <h2>What Is Glaucoma?</h2>
      <p>Glaucoma is a group of eye diseases that damage the optic nerve — the cable that carries visual information from your eye to your brain. It is the second leading cause of blindness worldwide and is often called the "silent thief of sight" because it typically has no symptoms in its early stages.</p>

      <h3>Who Is at Risk?</h3>
      <p>While anyone can develop glaucoma, certain factors significantly increase your risk:</p>
      <ul>
        <li>Age over 60 (or over 40 for African Americans)</li>
        <li>A family history of glaucoma</li>
        <li>Elevated intraocular pressure (IOP)</li>
        <li>Diabetes, hypertension, or heart disease</li>
        <li>Previous eye injury or surgery</li>
        <li>Long-term use of corticosteroid medications</li>
      </ul>

      <h3>Types of Glaucoma</h3>
      <p><strong>Open-Angle Glaucoma</strong> is the most common form, accounting for about 90% of all cases. It develops slowly and painlessly, gradually narrowing the field of vision.</p>
      <p><strong>Angle-Closure Glaucoma</strong> is a medical emergency. It causes sudden, severe eye pain, nausea, and blurred vision. If you experience these symptoms, go to an emergency room immediately.</p>

      <h3>How Is It Treated?</h3>
      <p>While glaucoma cannot be cured, it can be managed effectively to prevent further vision loss. Treatment options include:</p>
      <ul>
        <li><strong>Eye drops</strong> — Medicated drops (such as Timolol or Latanoprost) lower intraocular pressure</li>
        <li><strong>Laser therapy</strong> — Trabeculoplasty improves fluid drainage from the eye</li>
        <li><strong>Surgery</strong> — In advanced cases, surgical procedures can create new drainage pathways</li>
      </ul>

      <p>Early detection through regular eye exams is the most important step you can take. Book your screening today.</p>
    HTML
  },
  {
    title:         "Digital Eye Strain: Protecting Your Vision in the Screen Age",
    author:        cm_user,
    blog_category: eye_care,
    excerpt:       "Millions of people suffer from digital eye strain without realizing it. Learn how to protect your eyes in a world dominated by screens.",
    status:        :published,
    published_at:  5.days.ago,
    tags:          [tag_screen, tag_tips],
    image_url:     "https://images.unsplash.com/photo-1542826438-bd32f43d626f?w=800&q=80",
    body:          <<~HTML
      <h2>The Rise of Digital Eye Strain</h2>
      <p>The average person now spends more than 7 hours per day looking at screens — computers, smartphones, tablets, and televisions. This unprecedented level of screen use has led to a dramatic increase in a condition called Computer Vision Syndrome (CVS), or digital eye strain.</p>

      <h3>Common Symptoms</h3>
      <p>Digital eye strain can cause a range of uncomfortable symptoms, including:</p>
      <ul>
        <li>Dry, irritated, or red eyes</li>
        <li>Blurred or double vision</li>
        <li>Headaches, particularly around the temples</li>
        <li>Neck and shoulder pain</li>
        <li>Difficulty shifting focus between screen and distance</li>
        <li>Increased sensitivity to light</li>
      </ul>

      <h3>Why Screens Are Different</h3>
      <p>When we read from a screen, we blink about one-third as often as normal — typically 15–20 times per minute drops to just 5–7 times per minute. This dramatically reduces tear production and leads to dry, tired eyes.</p>

      <h3>The 20-20-20 Rule</h3>
      <p>The single most effective technique for reducing digital eye strain is the 20-20-20 rule: every 20 minutes, look at something at least 20 feet away for 20 seconds. Set a timer if necessary until it becomes automatic.</p>

      <h3>Optimizing Your Workspace</h3>
      <ul>
        <li>Position your screen 20–28 inches from your eyes and slightly below eye level</li>
        <li>Reduce glare with an anti-glare screen filter or by adjusting your monitor's position</li>
        <li>Match screen brightness to your surrounding environment</li>
        <li>Enable "Night Mode" or use blue-light filtering glasses in the evening</li>
        <li>Ensure your workspace is well lit to reduce contrast between screen and surroundings</li>
      </ul>

      <h3>When to See a Doctor</h3>
      <p>If symptoms persist despite these measures, a comprehensive eye exam is recommended. You may benefit from prescription lenses optimized for computer use, or there may be an underlying vision problem that's being exacerbated by screen use.</p>
    HTML
  },
  {
    title:         "Nutrition and Vision: The Foods That Feed Your Eyes",
    author:        doctor_user,
    blog_category: nutrition,
    excerpt:       "What you eat directly impacts your eye health. Discover the nutrients that protect your vision and the foods that deliver them.",
    status:        :published,
    published_at:  3.days.ago,
    tags:          [tag_diet, tag_vision, tag_prevention],
    image_url:     "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800&q=80",
    body:          <<~HTML
      <h2>Eyes Are What You Eat</h2>
      <p>Just as the heart benefits from a healthy diet, so do your eyes. Research consistently shows that certain nutrients can slow the progression of age-related eye conditions — and in some cases, even prevent them.</p>

      <h3>Lutein and Zeaxanthin</h3>
      <p>These carotenoids act as natural sunscreen for your eyes, filtering harmful blue light and protecting the macula from oxidative damage. They are the only carotenoids found in significant quantities in the human retina and lens.</p>
      <p><strong>Best sources:</strong> Kale, spinach, broccoli, egg yolk, corn, and green peas.</p>

      <h3>Omega-3 Fatty Acids</h3>
      <p>DHA, a type of omega-3, is a structural component of the retina. Adequate omega-3 intake is associated with a reduced risk of macular degeneration and dry eye disease. It also has anti-inflammatory properties that benefit the entire visual system.</p>
      <p><strong>Best sources:</strong> Fatty fish (salmon, mackerel, sardines), walnuts, flaxseed, and chia seeds.</p>

      <h3>Vitamin C</h3>
      <p>A powerful antioxidant, vitamin C protects the eye against damage from free radicals and may reduce cataract risk. The lens of the eye is particularly rich in vitamin C when healthy.</p>
      <p><strong>Best sources:</strong> Citrus fruits, bell peppers, strawberries, kiwi, and guava.</p>

      <h3>Vitamin E</h3>
      <p>Another antioxidant that, combined with vitamin C and other nutrients, appears to slow the progression of age-related macular degeneration (AMD).</p>
      <p><strong>Best sources:</strong> Almonds, sunflower seeds, olive oil, avocado, and wheat germ.</p>

      <h3>Zinc</h3>
      <p>Zinc helps vitamin A produce melanin, a protective pigment in the eyes. It plays a vital role in maintaining the health of the retina, cell membranes, and lens.</p>
      <p><strong>Best sources:</strong> Oysters, beef, pumpkin seeds, chickpeas, and cashews.</p>

      <h3>A Sample Eye-Healthy Meal Plan</h3>
      <ul>
        <li><strong>Breakfast:</strong> Spinach omelette with a glass of orange juice</li>
        <li><strong>Lunch:</strong> Grilled salmon salad with kale and avocado</li>
        <li><strong>Snack:</strong> A handful of almonds and a kiwi</li>
        <li><strong>Dinner:</strong> Stir-fried broccoli with chickpeas over brown rice</li>
      </ul>

      <p>Good nutrition alone cannot prevent all eye diseases, but it is one of the most powerful tools you have for long-term eye health — along with regular professional eye examinations.</p>
    HTML
  },
]

blog_posts_data.each do |data|
  next if BlogPost.exists?(title: data[:title])

  tags       = data.delete(:tags)
  image_url  = data.delete(:image_url)
  body_html  = data.delete(:body)

  post = BlogPost.create!(data)
  post.body = body_html
  post.save!
  post.blog_tags << tags

  if image_url.present?
    puts "    Downloading cover image for '#{post.title}'..."
    attach_image_from_url(post, :cover_image, image_url)
  end

  puts "  ✓ #{post.title}"
end
puts "  #{BlogPost.count} blog posts total"

puts "Seeding medicines..."

[
  { name: "Maxitrol",        generic_name: "Neomycin/Polymyxin B/Dexamethasone", unit: "drops",   category: "eye_drop",    stock_quantity: 50,  price_cents: 85000  },
  { name: "Timolol",         generic_name: "Timolol Maleate 0.5%",               unit: "drops",   category: "eye_drop",    stock_quantity: 40,  price_cents: 45000  },
  { name: "Latanoprost",     generic_name: "Latanoprost 0.005%",                  unit: "drops",   category: "eye_drop",    stock_quantity: 30,  price_cents: 120000 },
  { name: "Ciprofloxacin",   generic_name: "Ciprofloxacin HCl",                  unit: "tablet",  category: "antibiotic",  stock_quantity: 200, price_cents: 3500   },
  { name: "Ibuprofen",       generic_name: "Ibuprofen 400mg",                    unit: "tablet",  category: "analgesic",   stock_quantity: 300, price_cents: 1500   },
  { name: "Chloramphenicol", generic_name: "Chloramphenicol 1%",                 unit: "drops",   category: "eye_drop",    stock_quantity: 25,  price_cents: 55000  },
  { name: "Vitamin A",       generic_name: "Retinol 10000 IU",                   unit: "capsule", category: "vitamin",     stock_quantity: 100, price_cents: 8000   },
  { name: "Prednisolone",    generic_name: "Prednisolone Acetate 1%",            unit: "drops",   category: "steroid",     stock_quantity: 20,  price_cents: 95000  },
].each do |attrs|
  med = Medicine.find_or_initialize_by(name: attrs[:name])
  med.assign_attributes(attrs)
  med.active = true
  med.save!
end

# Attach images to medicines (medicine bottle / capsule images from Unsplash)
medicine_images = {
  "Maxitrol"        => "https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400&q=80",
  "Timolol"         => "https://images.unsplash.com/photo-1471864190281-a93a3070b6de?w=400&q=80",
  "Latanoprost"     => "https://images.unsplash.com/photo-1607619056574-7b8d3ee536b2?w=400&q=80",
  "Ciprofloxacin"   => "https://images.unsplash.com/photo-1550572017-edd951b55104?w=400&q=80",
  "Ibuprofen"       => "https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=400&q=80",
  "Chloramphenicol" => "https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=400&q=80",
  "Vitamin A"       => "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=400&q=80",
  "Prednisolone"    => "https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=400&q=80",
}
Medicine.all.each do |med|
  next if med.image.attached?
  url = medicine_images[med.name]
  next unless url
  puts "    Attaching image to #{med.name}..."
  attach_image_from_url(med, :image, url)
end
puts "  #{Medicine.count} medicines seeded"

puts "Seeding services..."

services_data = [
  {
    title:       "Comprehensive Eye Exams",
    subtitle:    "Full diagnostic evaluation for all ages",
    description: "Our thorough eye exams go far beyond a simple vision test. We evaluate the full health of your visual system — retina, optic nerve, cornea, and lens — using state-of-the-art diagnostic equipment.",
    icon:        "bi-eye-fill",
    position:    1,
    published:   true,
    image_url:   "https://images.unsplash.com/photo-1559757148-5c350d0d3c56?w=800&q=80",
    body:        "<h2>What Is a Comprehensive Eye Exam?</h2><p>A comprehensive eye exam is a thorough assessment of your entire visual system — not just how clearly you can see, but the health of every structure inside and around your eye. Our board-certified ophthalmologists use the latest diagnostic technology to detect problems early, often before you notice any symptoms.</p><h3>What We Check</h3><ul><li><strong>Visual acuity</strong> — Distance and near vision testing</li><li><strong>Refraction</strong> — Determining your precise eyeglass or contact lens prescription</li><li><strong>Eye pressure (IOP)</strong> — Screening for glaucoma risk</li><li><strong>Retinal health</strong> — Digital fundus photography and OCT scanning</li><li><strong>Corneal assessment</strong> — Topography and thickness measurement</li><li><strong>Optic nerve evaluation</strong> — Early glaucoma and neurological changes</li></ul><h3>How Often Should You Have an Exam?</h3><p>Adults aged 18–60 with no risk factors should have a full eye exam every 2 years. Patients over 60, diabetics, hypertensives, or those with a family history of eye disease should be seen annually or as directed by their doctor.</p>"
  },
  {
    title:       "Cataract Surgery",
    subtitle:    "Clear vision restored through advanced micro-incision surgery",
    description: "Cataracts cloud the natural lens of the eye, causing blurred vision and glare. Our surgeons perform micro-incision phacoemulsification — the gold standard — with premium intraocular lens options including monofocal, toric, and multifocal lenses.",
    icon:        "bi-brightness-high-fill",
    position:    2,
    published:   true,
    image_url:   "https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=800&q=80",
    body:        "<h2>Understanding Cataracts</h2><p>A cataract is a clouding of the eye's natural lens — the clear structure behind the iris that focuses light onto the retina. As the lens becomes increasingly opaque, vision becomes blurry, faded, or hazy. Glare and halos around lights, especially at night, are common early complaints.</p><h3>Our Surgical Approach</h3><p>We perform micro-incision phacoemulsification cataract surgery — the most advanced technique available. Using ultrasound energy through a tiny incision (less than 2.5mm), the cloudy lens is emulsified and removed, then replaced with a premium artificial intraocular lens (IOL).</p><h3>IOL Options</h3><ul><li><strong>Monofocal IOL</strong> — Clear distance vision (glasses needed for reading)</li><li><strong>Toric IOL</strong> — Corrects astigmatism as well as distance vision</li><li><strong>Multifocal / EDOF IOL</strong> — Near, intermediate, and distance vision with reduced spectacle dependence</li></ul><p>Most patients resume normal activities within 24 hours with dramatically improved vision.</p>"
  },
  {
    title:       "Glaucoma Management",
    subtitle:    "Protecting your optic nerve from the silent thief of sight",
    description: "Glaucoma has no early warning signs and can steal peripheral vision before you notice a problem. We offer comprehensive glaucoma care including tonometry, visual field testing, OCT nerve fiber analysis, laser therapy, and surgery.",
    icon:        "bi-activity",
    position:    3,
    published:   true,
    image_url:   "https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=800&q=80",
    body:        "<h2>What Is Glaucoma?</h2><p>Glaucoma is a progressive optic neuropathy — damage to the optic nerve — most commonly caused by elevated intraocular pressure (IOP). It is the second leading cause of blindness worldwide and is called the 'silent thief of sight' because it typically causes no pain and little noticeable vision loss in its early stages.</p><h3>Our Glaucoma Services</h3><ul><li><strong>Goldmann applanation tonometry</strong> — Precise IOP measurement</li><li><strong>Automated visual field testing (Humphrey)</strong> — Detecting peripheral vision loss</li><li><strong>OCT nerve fiber analysis</strong> — Structural glaucoma damage assessment</li><li><strong>Selective Laser Trabeculoplasty (SLT)</strong> — Non-invasive laser to improve fluid drainage</li><li><strong>Trabeculectomy</strong> — Surgical creation of a new drainage pathway</li><li><strong>Glaucoma tube shunts</strong> — For refractory glaucoma</li></ul>"
  },
  {
    title:       "Diabetic Eye Care",
    subtitle:    "Specialized retinal care for patients with diabetes",
    description: "Diabetes is a leading cause of preventable blindness. We provide comprehensive diabetic retinal screening, fluorescein angiography, intravitreal injections for macular edema, and laser photocoagulation for proliferative retinopathy.",
    icon:        "bi-droplet-half-fill",
    position:    4,
    published:   true,
    image_url:   "https://images.unsplash.com/photo-1542826438-bd32f43d626f?w=800&q=80",
    body:        "<h2>Diabetes and Your Eyes</h2><p>Diabetic retinopathy is the most common diabetic eye complication and the leading cause of blindness in working-age adults. High blood sugar levels damage the tiny blood vessels in the retina — the light-sensitive layer at the back of the eye. With early detection and treatment, the risk of severe vision loss can be reduced by more than 95%.</p><h3>Our Diabetic Eye Services</h3><ul><li>Annual dilated retinal examination</li><li>Optical coherence tomography (OCT) for macular edema</li><li>Fluorescein angiography (FFA) to map retinal blood flow</li><li>Intravitreal anti-VEGF injections (Avastin, Lucentis, Eylea)</li><li>Laser photocoagulation for proliferative diabetic retinopathy</li><li>Vitreoretinal surgery for advanced cases</li></ul>"
  },
  {
    title:       "Pediatric Eye Care",
    subtitle:    "Gentle, specialized vision care for children of all ages",
    description: "Children's vision needs are unique. Our pediatric specialists provide comfortable, child-friendly eye care — from infant screening to teenage refractive care — detecting and treating amblyopia, strabismus, and refractive errors early.",
    icon:        "bi-person-hearts",
    position:    5,
    published:   true,
    image_url:   "https://images.unsplash.com/photo-1612349317150-e413f6a5b16d?w=800&q=80",
    body:        "<h2>Why Pediatric Eye Care Matters</h2><p>Up to 80% of learning is visual. Undiagnosed vision problems in children can affect development, school performance, and social interaction. Many conditions — like amblyopia (lazy eye) and strabismus (crossed eyes) — are far more easily treated when detected early.</p><h3>Our Pediatric Services</h3><ul><li>Newborn eye screening</li><li>Pre-school vision assessment (ages 3–5)</li><li>Amblyopia (lazy eye) diagnosis and treatment — patching, atropine, vision therapy</li><li>Strabismus (squint) management — glasses, prisms, surgery</li><li>Pediatric refraction and spectacle prescription</li><li>Myopia management — orthokeratology, low-dose atropine, specialty contact lenses</li><li>Congenital eye conditions — ptosis, congenital cataract, glaucoma</li></ul>"
  },
  {
    title:       "Contact Lens Fitting",
    subtitle:    "Expert fitting for comfortable, clear vision",
    description: "We offer comprehensive contact lens consultations for soft, rigid gas-permeable, and specialty lenses — including scleral lenses for keratoconus, orthokeratology for myopia control, and therapeutic lenses for dry eye.",
    icon:        "bi-circle-fill",
    position:    6,
    published:   true,
    image_url:   "https://images.unsplash.com/photo-1512621776951-a57141f2eefd?w=800&q=80",
    body:        "<h2>Contact Lens Services</h2><p>Modern contact lenses are more comfortable, safer, and more effective than ever before. Whether you want to eliminate the need for glasses, manage myopia in children, or correct an irregular cornea, we have a contact lens solution tailored to your needs.</p><h3>Types of Contact Lenses We Fit</h3><ul><li><strong>Soft daily disposable lenses</strong> — Maximum convenience and hygiene</li><li><strong>Monthly or bi-weekly soft lenses</strong> — Cost-effective for regular wearers</li><li><strong>Toric lenses</strong> — For astigmatism correction</li><li><strong>Multifocal lenses</strong> — For presbyopia in over-40s</li><li><strong>Rigid Gas-Permeable (RGP) lenses</strong> — Superior optics and oxygen transmission</li><li><strong>Scleral lenses</strong> — For keratoconus, post-surgical corneas, severe dry eye</li><li><strong>Orthokeratology (Ortho-K)</strong> — Night-worn lenses that reshape the cornea for daytime freedom from glasses; proven for myopia control in children</li></ul>"
  },
]

services_data.each do |data|
  image_url = data.delete(:image_url)
  body_html = data.delete(:body)
  svc = Service.find_or_initialize_by(title: data[:title])
  svc.assign_attributes(data)
  svc.save!
  svc.body = body_html
  svc.save!
  if image_url.present? && !svc.image.attached?
    puts "    Downloading image for '#{svc.title}'..."
    attach_image_from_url(svc, :image, image_url)
  end
  puts "  ✓ #{svc.title}"
end
puts "  #{Service.count} services seeded"

puts "Attaching cover images to pages..."
page_images = {
  "About Us" => "https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=1200&q=80",
  "Services" => "https://images.unsplash.com/photo-1551601651-2a8555f1a136?w=1200&q=80",
  "Contact"  => "https://images.unsplash.com/photo-1423666639041-f56000c27a9a?w=1200&q=80",
}
Page.all.each do |page|
  next if page.cover_image.attached?
  url = page_images[page.title]
  next unless url
  puts "    Downloading cover for '#{page.title}'..."
  attach_image_from_url(page, :cover_image, url)
end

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
    body: <<~HTML,
      <h2>About Vision Clinic</h2>
      <p>Vision Clinic is Lahore's premier ophthalmology practice, founded with a singular mission: to provide world-class eye care that is compassionate, accessible, and grounded in the latest advances in medical science.</p>
      <p>Since our founding, we have served thousands of patients across the region — from routine eye exams to complex surgical procedures. Our team of board-certified ophthalmologists brings decades of combined experience and a genuine commitment to each patient's well-being.</p>

      <h3>Our Mission</h3>
      <p>To protect, restore, and enhance the vision of every patient we serve — using the best available technology, evidence-based medicine, and a patient-first approach that treats every individual with dignity and care.</p>

      <h3>Our Values</h3>
      <ul>
        <li><strong>Excellence</strong> — We hold ourselves to the highest clinical standards.</li>
        <li><strong>Compassion</strong> — Every patient is treated as a person, not a case number.</li>
        <li><strong>Innovation</strong> — We continuously adopt cutting-edge diagnostic and surgical technology.</li>
        <li><strong>Integrity</strong> — Transparent, honest communication with every patient.</li>
        <li><strong>Community</strong> — We are committed to improving eye health across our region.</li>
      </ul>

      <h3>Our Facility</h3>
      <p>Our clinic is equipped with state-of-the-art diagnostic equipment including optical coherence tomography (OCT), automated visual field testing, corneal topography, and digital fundus photography. Our operating suites meet international standards for ophthalmic surgery.</p>

      <h3>Accreditation</h3>
      <p>Vision Clinic is a recognized training center for ophthalmic residents and is affiliated with leading national medical institutions. Our doctors regularly publish research and participate in international ophthalmology conferences.</p>
    HTML
    published: true
  },
  {
    title: "Services",
    body: <<~HTML,
      <h2>Our Comprehensive Eye Care Services</h2>
      <p>At Vision Clinic, we offer the full spectrum of ophthalmic care — from preventive screenings to complex surgical procedures — under one roof.</p>

      <h3>Comprehensive Eye Examinations</h3>
      <p>Our thorough eye exams go far beyond a simple vision test. We evaluate the health of your entire visual system, including the retina, optic nerve, cornea, and lens. Early detection of conditions like glaucoma, macular degeneration, and diabetic retinopathy can prevent permanent vision loss.</p>
      <p><strong>Recommended:</strong> Every 1–2 years for adults; annually for patients over 60 or with diabetes.</p>

      <h3>Cataract Surgery</h3>
      <p>Cataracts cloud the natural lens of the eye, causing blurred vision and glare. Our surgeons perform micro-incision phacoemulsification — the gold standard in cataract surgery — with a range of premium intraocular lens (IOL) options including monofocal, toric, and multifocal lenses.</p>

      <h3>Glaucoma Management</h3>
      <p>We offer comprehensive glaucoma care including tonometry, visual field testing, OCT nerve fiber analysis, selective laser trabeculoplasty (SLT), and surgical trabeculectomy for advanced cases.</p>

      <h3>Diabetic Eye Care</h3>
      <p>Diabetes is a leading cause of preventable blindness. We provide regular retinal screening, fluorescein angiography, intravitreal injections for diabetic macular edema, and laser photocoagulation for proliferative diabetic retinopathy.</p>

      <h3>Pediatric Eye Care</h3>
      <p>Children's vision needs are unique. Our pediatric specialists screen for amblyopia (lazy eye), strabismus (crossed eyes), refractive errors, and congenital eye conditions — creating a comfortable, child-friendly experience.</p>

      <h3>Refractive Services</h3>
      <p>We offer comprehensive spectacle and contact lens prescribing, including specialty contact lenses for keratoconus and other corneal conditions.</p>

      <h3>Emergency Eye Care</h3>
      <p>Eye emergencies — sudden vision loss, chemical splash, penetrating injury — require immediate attention. Contact us right away if you experience any sudden change in vision or eye pain.</p>
    HTML
    published: true
  },
  {
    title: "Contact",
    body: <<~HTML,
      <h2>Contact Vision Clinic</h2>
      <p>We welcome new and existing patients. Whether you have a question, need to book an appointment, or require emergency eye care, our team is here to help.</p>

      <h3>Get in Touch</h3>
      <ul>
        <li><strong>Phone:</strong> +92-42-1234567</li>
        <li><strong>Email:</strong> info@visionclinic.com</li>
        <li><strong>Address:</strong> 123 Main Street, Lahore, Pakistan</li>
        <li><strong>Working Hours:</strong> Monday to Saturday, 9:00 AM – 6:00 PM</li>
      </ul>

      <h3>Book an Appointment</h3>
      <p>The fastest way to schedule a consultation is to create a patient account on our website. Once registered, you can book appointments online, view your records, and communicate with your doctor.</p>

      <h3>Emergency Eye Care</h3>
      <p>If you experience a sudden loss of vision, severe eye pain, or have suffered an eye injury, please call us immediately at <strong>+92-42-1234567</strong> or visit the nearest emergency department.</p>

      <h3>Finding Us</h3>
      <p>We are conveniently located on Main Street in central Lahore. Free patient parking is available on the ground floor. The clinic is accessible by public transport — multiple bus routes stop within 200 meters.</p>
    HTML
    published: true
  }
].each do |attrs|
  page = Page.find_or_initialize_by(title: attrs[:title])
  page.body      = attrs[:body]
  page.published = attrs[:published]
  page.save!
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
