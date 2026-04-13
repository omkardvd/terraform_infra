resource "aws_subnet" "this" {
  for_each = { for idx, subnet in var.subnets : subnet.name => subnet }

  vpc_id            = var.vpc_id
  cidr_block        = each.value.cidr_block
  availability_zone = each.value.availability_zone

  tags = merge(
    {
      Name = "${var.env}-${each.value.name}"
      Tier = each.value.tier
    },
    var.tags
  )
}
