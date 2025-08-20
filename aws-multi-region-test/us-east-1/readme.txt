https://github.com/hashicorp/terraform-provider-aws/issues/31179
[Bug]: Unable to set manage_master_user_password in aws_rds_cluster
#31179

Terraform Commands:
1. Terraform init :- The terraform init command is used to initialize a working directory containing Terraform configuration files. This is the first command that should be run after writing a new Terraform configuration or cloning an existing one from version control.
                • Task 1: Initialize a Terraform working directory 
                • Task 2: Re-initialize after adding a new provider
                • Task 3: Re-initialize after adding a new module
                • Task 4: Re-initialize after modifying a Terraform backend 
                • Task 5: Other initialization steps/considerations

2. Terraform plan (optionalal):- Generates a speculative execution plan, showing what actions Terraform
                                would take to apply the current configuration. This command will not
                                actually perform the planned actions.

3. Terraform apply : The following options change how the apply command executes and reports on the apply operation.

4. Terraform Destroy :- The terraform destroy command is a convenient way to destroy all remote objects managed by a particular Terraform configuration.
                        While you will typically not want to destroy long-lived objects in a production environment, Terraform is sometimes used to manage ephemeral infrastructure for development purposes, 
                        in which case you can use terraform destroy to conveniently clean up all of those temporary objects once you are finished with your work. 

https://developer.hashicorp.com/terraform/cli/commands/apply