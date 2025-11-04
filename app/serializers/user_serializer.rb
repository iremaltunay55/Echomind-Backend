class UserSerializer
  def initialize(user)
    @user = user
  end

  def as_json(*)
    {
      id: user.id,
      email: user.email,
      first_name: user.first_name,
      last_name: user.last_name,
      full_name: user.full_name,
      role: user.role,
      language_level: user.language_level,
      native_language: user.native_language,
      learning_goal: user.learning_goal,
      avatar_url: user.avatar_url,
      last_sign_in_at: user.last_sign_in_at,
      confirmed_at: user.confirmed_at,
      created_at: user.created_at,
      updated_at: user.updated_at
    }
  end

  private

  attr_reader :user
end
