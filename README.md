# Lab4-Terraform_Networking

# Terraform – My Learning Notes

## 1. Networking & CIDR
- CIDR: Defines an IP address range.
- /24: 256 total IP addresses.
- Private IP ranges:
  - 10.0.0.0/8
  - 172.16.0.0/12
  - 192.168.0.0/16
- Public subnet: Has a route to Internet Gateway.
- Private subnet: No direct internet route.
- VPC: Private network in AWS.
- Ingress: Incoming traffic.
- Egress: Outgoing traffic.

## 2. Terraform Basics
- var: Access input variables.
- locals: Store reusable values.
- list: Stores multiple values.
- count: Creates multiple resources.
- count.index: Current index (starts at 0).
- length(): Counts items.
- element(): Gets an item from a list.
- for_each: Loops through a map or set.
- each.key: Current key.
- each.value: Current value.
- dynamic: Creates repeated nested blocks.
- content: Defines the dynamic block content.
- splat [*]: Gets attributes from multiple resources.
- ${}: Used for string interpolation.

## 3. Security Groups
- Security Group: Acts as a virtual firewall.
- Ingress: Controls incoming traffic.
- Egress: Controls outgoing traffic.
- from_port: Starting port.
- to_port: Ending port.
- protocol: TCP, UDP, or -1 (all protocols).
- cidr_blocks: Defines allowed IP ranges.
- tags: Labels AWS resources.

## 4. Terraform Functions
- length(): Counts items.
- element(): Gets an item.
- join(): Combines items into a string.
- split(): Splits a string into a list.
- lookup(): Gets a value from a map.
- upper(): Converts to uppercase.
- lower(): Converts to lowercase.
- concat(): Combines lists.
- merge(): Combines maps.
- keys(): Gets map keys.
- values(): Gets map values.
- contains(): Checks if a value exists.
- flatten(): Flattens nested lists.
- distinct(): Removes duplicates.
- file(): Reads a file.
- format(): Formats a string.

## 5. Terraform Security
- AWS Secrets Manager: Stores secrets securely.
- sensitive = true: Hides sensitive variable values in CLI output.
- Never hardcode AWS credentials.
- terraform.tfstate: Stores infrastructure state.
- .gitignore: Prevents selected files from Git commits.
- .terraform/: Stores downloaded providers and modules.

## 6. Terraform Log Levels
- TRACE: Everything, deep debugging.
- DEBUG: Detailed debugging.
- INFO: General information.
- WARN: Potential issues.
- ERROR: Errors only.

## 7. Terraform .gitignore
```gitignore
.terraform/
*.tfstate
*.tfstate.*
*.tfvars
*.tfvars.json
*.tfplan
crash.log
```

## 8. Git Commands

```bash
git init
git status
git add .
git commit -m "Initial commit"
git remote -v
git remote add origin URL
git remote set-url origin URL
git branch -M main
git push -u origin main
git log --oneline
git remote remove origin
```

## Quick Revision
- count = How many resources?
- count.index = Which resource?
- length = How many items?
- list = Multiple values.
- element = Get one item.
- for_each = Loop through items.
- locals = Reusable values.
- dynamic = Repeat nested blocks.
- ingress = Incoming.
- egress = Outgoing.
- CIDR = Network IP range.
