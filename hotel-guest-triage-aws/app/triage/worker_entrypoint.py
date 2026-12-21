
import os
import pwd
import sys

# Find the application user's actual UID and GID.
app_user = pwd.getpwnam("app")

# Give the application user ownership of the mounted temporary volume.
os.chown("/tmp", app_user.pw_uid, app_user.pw_gid)
os.chmod("/tmp", 0o700)

# Drop root privileges before starting the worker.
os.setgid(app_user.pw_gid)
os.setuid(app_user.pw_uid)

# Replace this process with the actual worker.
os.execv(
    sys.executable,
    [sys.executable, "-m", "triage.worker"]
)
