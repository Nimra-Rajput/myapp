class User < ApplicationRecord
  has_secure_password  
  validates :email, presence: true, uniqueness: true

  def super_admin?
    role == "super_admin"
  end

  def admin?
    role == "admin"
  end

  def user?
    role == "user"
  end
end
