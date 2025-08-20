
resource "aws_lb_target_group" "appgwtghttps443" {
  name     = "appgwtghttps443"
  port     = 443
  protocol = "HTTPS"
  vpc_id   = aws_vpc.vpc.id
}

resource "aws_lb_target_group_attachment" "appgwtghttps" {
  for_each = {
    "appgw01" = aws_instance.appgw01.id,
    "appgw02" = aws_instance.appgw02.id,
    "appgw03" = aws_instance.appgw03.id
  }

  target_group_arn = aws_lb_target_group.appgwtghttps443.arn
  target_id        = each.value
  port             = 443
}
