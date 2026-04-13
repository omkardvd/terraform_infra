resource "aws_instance" "this" {
  for_each = { for idx, instance in var.instances : instance.name => instance }

  ami           = each.value.ami
  instance_type = each.value.instance_type
  subnet_id     = each.value.subnet_id

  tags = merge(
    {
      Name        = "${var.env}-${each.value.name}"
      Environment = var.env
    },
    var.tags
  )
}
