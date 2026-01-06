Admin.create!(
  name: "Ibsham Joyia",
  email: "admin@example.com",
  password: "securepassword",
  password_confirmation: "securepassword"
) unless Admin.exists?(email: "admin@example.com")