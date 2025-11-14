class Comment < ApplicationRecord
    # Polymorphic association: this comment belongs to a "commentable" entity
    belongs_to :commentable, polymorphic: true
  
    # Basic validations
    validates :body, presence: true
  end
  