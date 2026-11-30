
#!/bin/bash

set -e

# 1. Create user and its own group if not already existing
if ! id rikkeilms &>/dev/null; then
    sudo useradd -m -U -s /bin/bash rikkeilms
fi

# 2. Create workspace directory
sudo mkdir -p /opt/rikkei/course-service

# 3. Set owner and group
sudo chown -R rikkeilms:rikkeilms /opt/rikkei/course-service

# 4. Set permissions: owner rwx, group r-x, others r-x
sudo chmod 755 /opt/rikkei/course-service

# 5. Verify result
id rikkeilms
ls -ld /opt/rikkei/course-service
