# Jenkins setup
## Linux
Follow the official Jenkins LTS instructions for your Linux distribution: install a supported Java runtime, add the official Jenkins package repository, install the package, enable/start the `jenkins` systemd service, and open the web console on the configured port. Retrieve the initial unlock password locally from `/var/lib/jenkins/secrets/initialAdminPassword`.
## Windows
Use the official Jenkins Windows MSI and run Jenkins as a Windows service with a supported Java runtime. Restrict inbound firewall access to trusted networks.
## Required configuration
- Admin: `jubayerdevs-admin`
- System Message: `Fuchka Express CI: run by Jubayer Ahmed`
- Node `shop`: SSH launch, label `linux`
- Node `accounts-pc`: inbound launch, label `windows`
- Keep agent secrets in Jenkins, never in Git.
