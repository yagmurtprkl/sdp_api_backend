class User < ApplicationRecord
  # Şifre güvenliği için bcrypt kullanıyoruz
  has_secure_password
  
  # İleride login veya token sistemi eklersen buraya ek ilişkiler gelebilir
end
