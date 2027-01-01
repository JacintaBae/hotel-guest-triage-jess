# Settings shared by dev and prod. Not secret, so they are committed.

# Backup Bedrock model. It has its own tokens per minute quota, so when the primary
# is throttled at peak, the backup usually still answers. Empty string = no backup.
# Check the Bedrock model catalog for the inference profile IDs available in your region.
fallback_model_id = "us.amazon.nova-lite-v1:0"

# Who gets alerts. Shared by dev and prod (prod had no value before, so a prod
# plan or apply failed with "No value for required variable").
staff_emails = [
  "ogochukwujacinta18@gmail.com",
  "harrietokuofu1@gmail.com",
  "thankgodntems@gmail.com",
  "benita.uj@gmail.com",
  "chukwuebukad184@gmail.com",
  "ndukwekelechi866@gmail.com"
]
alarm_email = "ogochukwujacinta18@gmail.com"
