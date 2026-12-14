#!/bin/sh
USER=nothomas
HOST=nothomas 
DIR=/var/www/nothomas

#hugo --minify && rsync -avz --delete public/** ${USER}@${HOST}:~/${DIR} # this will delete everything on the server that's not in the local public folder 
hugo --minify && rsync -avz --delete public/** ${HOST}:${DIR} # this will delete everything on the server that's not in the local public folder 

exit 0
