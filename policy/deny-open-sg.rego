package main

# Decode the embedded JSON string
open_sg := decoded if {
  some rc in input.resource_changes
  raw := rc.change.after.triggers.open_sg
  raw != ""
  decoded := json.unmarshal(raw)
}

# Deny SSH from the public internet
deny contains msg if {
  some ing in open_sg.ingress
  "0.0.0.0/0" in ing.cidr_blocks
  ing.from_port == 22
  msg := "Open SSH access (port 22) to the internet is not allowed."
}

# Deny RDP from the public internet
deny contains msg if {
  some ing in open_sg.ingress
  "0.0.0.0/0" in ing.cidr_blocks
  ing.from_port == 3389
  msg := "Open RDP access (port 3389) to the internet is not allowed."
}