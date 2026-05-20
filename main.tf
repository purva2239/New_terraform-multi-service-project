
terraform {
  required_version = ">= 1.0.0"
}

resource "terraform_data" "frontend" {
  provisioner "local-exec" {
    command = "mkdir -p frontend && echo '<h1>Frontend Running Successfully</h1>' > frontend/index.html"
  }
}

resource "terraform_data" "backend" {
  provisioner "local-exec" {
    command = "mkdir -p backend && echo 'console.log(\"Backend Running Successfully\")' > backend/app.js"
  }
}

resource "terraform_data" "database" {
  provisioner "local-exec" {
    command = "mkdir -p database && echo 'Database Configured Successfully' > database/db.txt"
  }
}
