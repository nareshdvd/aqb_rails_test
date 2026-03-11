module Posts
  class ListingSerializer < ActiveModel::Serializer
    attributes :id, :title, :status, :user

    def user
      Users::ShowSerializer.new(object.user)
    end
  end
end
