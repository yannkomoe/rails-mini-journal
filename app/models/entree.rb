class Entree < ApplicationRecord
  validates :titre, presence: true
  validates :contenu, presence: true
  validates :humeur, presence: true, inclusion: { in: %w[heureux fatigue motive triste neutre depressif colere] }
end