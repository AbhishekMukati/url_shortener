u = User.find_or_create_by!(email: "api@example.com")
u.regenerate_api_token if u.api_token.blank?
puts "API token (save this): #{u.api_token}"

