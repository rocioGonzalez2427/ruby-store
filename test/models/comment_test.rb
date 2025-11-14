require "test_helper"

class CommentTest < ActiveSupport::TestCase
  test "fixture comments are valid" do
    comment = comments(:product_tshirt_comment_1)
    assert comment.valid?
  end

  test "requires a body" do
    comment = comments(:product_tshirt_comment_1)
    comment.body = nil

    assert_not comment.valid?
    assert_includes comment.errors[:body], "can't be blank"
  end

  test "belongs to a polymorphic commentable" do
    comment = comments(:product_tshirt_comment_1)
    product = products(:tshirt)

    assert_equal product, comment.commentable
    assert_equal "Product", comment.commentable_type
    assert_equal product.id, comment.commentable_id
  end

  test "product has many comments" do
    product = products(:tshirt)

    assert_equal 2, product.comments.size
    assert_includes product.comments, comments(:product_tshirt_comment_1)
    assert_includes product.comments, comments(:product_tshirt_comment_2)
  end
end
