# Use the official Jenkins Long-Term Support (LTS) image as the base.
# This ensures you're building upon a stable and well-maintained foundation.
FROM jenkins/jenkins:lts

# Switch to the root user temporarily to perform installations that require elevated privileges.
# This is a common practice in Dockerfiles for installing system-level packages or tools.
USER root

# Install necessary tools for general use within the container.
# apt-get update: Updates the list of available packages.
# apt-get install -y: Installs packages without prompting for confirmation.
# --no-install-recommends: Prevents installation of recommended but not strictly required packages.
# curl: A command-line tool for transferring data with URLs, often used for various tasks.
# gnupg, ca-certificates, apt-transport-https, software-properties-common:
# These are useful for adding new repositories or verifying packages, though not strictly
# necessary for just copying plugins.txt in this simplified approach.
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    curl \
    gnupg \
    ca-certificates \
    apt-transport-https \
    software-properties-common && \
    rm -rf /var/lib/apt/lists/*

# Copy the plugins.txt file into the Jenkins reference directory.
# This is the key step for pre-installing plugins. The official Jenkins image's entrypoint
# script will automatically detect and install plugins listed in this file when the container starts.
# This avoids the need to manually run 'install-plugins.sh' or 'jenkins-plugin-manager.sh'
# during the Docker build, which seems to be causing "not found" errors.
COPY plugins.txt /usr/share/jenkins/ref/plugins.txt

# Switch back to the 'jenkins' user. It's a security best practice to run applications
# with a non-root user inside a container to minimize potential security risks.
USER jenkins

