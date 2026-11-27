class Avo::Resources::Post < Avo::BaseResource
  def fields
    field :id, as: :id
    field :title, as: :text
    field :user, as: :belongs_to, searchable: true
  end
end
