# eamil:string
# password_digest:string

# has_secure_password conatins
# password:string virtual
# password_confirmation:string virtual

class User < ApplicationRecord
  has_secure_password

  # validates before saving to db
  VALID_EMAIL = /\A[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\z/

  validates :email, presence: true, format: { with:  VALID_EMAIL, message: "must be a valud email address" }
end
