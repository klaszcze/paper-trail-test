class Base
  def call(post:, context:)
    PaperTrail.request(whodunnit: self.class.name) do
      execute(post: post, context: context)
    end
  end

  def execute(post:, context:)
    raise NotImplementedError
  end
end
