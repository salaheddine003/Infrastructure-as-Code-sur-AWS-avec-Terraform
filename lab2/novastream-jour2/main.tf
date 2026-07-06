module "web" {
  for_each = var.environments

  source          = "./modules/web-stack"
  name            = var.project
  environment     = each.key
  instance_type   = each.value.instance_type
  my_ip           = var.my_ip
  public_key_path = var.public_key_path
}

resource "aws_iam_group" "devs" {
  name = "${var.project}-developers"
}

resource "aws_iam_policy" "ec2_read" {
  name = "${var.project}-ec2-readonly"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["ec2:Describe*"]
      Resource = "*"
    }]
  })
}

resource "aws_iam_group_policy_attachment" "devs_ec2" {
  group      = aws_iam_group.devs.name
  policy_arn = aws_iam_policy.ec2_read.arn
}

resource "aws_iam_user" "alice" {
  name = "${var.project}-alice"
}

resource "aws_iam_user_group_membership" "alice" {
  user   = aws_iam_user.alice.name
  groups = [aws_iam_group.devs.name]
}
