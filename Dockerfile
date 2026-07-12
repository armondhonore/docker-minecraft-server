# Use the official optimized itzg Minecraft server image as the base
FROM itzg/minecraft-server:latest

# Accept the Minecraft EULA (Required to run the server)
ENV EULA=TRUE

# Set your Java Mod Loader (Options: FORGE, FABRIC, NEOFORGE)
ENV TYPE=FABRIC

# Specify the exact Minecraft version matching your mods
ENV VERSION=1.21.1

# Allocate at least 4GB of RAM (highly recommended for modded servers)
ENV MEMORY=4G

# Expose the default Minecraft game port
EXPOSE 25565

# Copy your local custom mods folder into the container's data directory
COPY ./mods /data/mods
