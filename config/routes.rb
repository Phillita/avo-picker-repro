Rails.application.routes.draw do
  mount_avo

  root to: redirect("/avo/resources/posts/new")
end
