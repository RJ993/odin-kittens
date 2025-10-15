class Kitten < ApplicationRecord
  validates :name, presence: { message: "Name it, grow attached to it." }
  validates :age, presence: { message: "Please give an age or we will assume an age of a thousand years." }
  validates :cuteness, presence: { message: "Be honest, how cute is it?" }
  validates :softness, presence: { message: "Very important!!!" }
end
