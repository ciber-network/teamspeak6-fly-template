FROM teamspeaksystems/teamspeak6-server:latest

# Required by TeamSpeak to run.
ENV TSSERVER_LICENSE_ACCEPTED=accept

# SQLite stored on the persistent Fly volume mount.
ENV TSSERVER_DATABASE_PLUGIN=sqlite3
ENV TSSERVER_DB_SQLITE3_FILE=/var/tsserver/ts6.sqlite

VOLUME ["/var/tsserver"]

EXPOSE 9987/udp