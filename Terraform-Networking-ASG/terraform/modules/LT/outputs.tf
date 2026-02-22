output "launch_template_id" {
  value = aws_launch_template.this.id
}

output "instance_profile_name" {
  value = aws_iam_instance_profile.ec2_profile.name
}
