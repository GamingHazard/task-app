class Task < ApplicationRecord
  enum :status, { pending: 0, in_progress: 1, done: 2, cancelled:3, deleted:4 }, default: :pending
end
