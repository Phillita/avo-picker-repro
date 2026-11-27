%w[Alice Albert Alicia Bob Carol Dave Erin Frank Grace Heidi].each do |name|
  User.find_or_create_by!(name:)
end
