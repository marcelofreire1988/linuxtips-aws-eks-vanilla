resource "aws_kms_key" "main" {
  description = var.project_name
}

resource "aws_kms_alias" "main" {
  target_key_id = aws_kms_key.main.id
  name          = format("alias/%s", var.project_name)
}