class Avo::Resources::User < Avo::BaseResource
  SLOW_QUERY_SECONDS = 2

  self.title = :name
  self.search = {
    query: -> {
      sleep SLOW_QUERY_SECONDS if q.present?
      query.where("name LIKE ?", "%#{q}%").order(:name)
    }
  }

  def fields
    field :id, as: :id
    field :name, as: :text
  end
end
