output "instance_id" {
  description = "ID of the EC2 instance"
  value       = aws_instance.web.id
}

output "instance_public_ip" {
  description = "Public IP of the EC2 instance"
  value       = aws_instance.web.public_ip
}

output "ssh_command" {
  description = "SSH command to connect to the instance"
  value       = "ssh -i deployer-key.pem ec2-user@${aws_instance.web.public_ip}"
}

output "bucket_id" {
  description = "Identifiant du bucket S3"
  value       = aws_s3_bucket.demo_bucket.id
}

output "db_instance_id" {
  description = "ID de l'instance EC2 base de données"
  value       = aws_instance.db.id
}

output "db_instance_private_ip" {
  description = "IP privée de l'instance DB"
  value       = aws_instance.db.private_ip
}
