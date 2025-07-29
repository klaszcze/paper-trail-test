class ServiceB < Base
  def execute(post:, context:)
    post.update(context: context)
  end
end
