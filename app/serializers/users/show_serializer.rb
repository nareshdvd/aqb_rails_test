module Users
  class ShowSerializer < ActiveModel::Serializer
    attributes :id, :full_name, :email
  end
end
