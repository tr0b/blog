#!/bin/sh
USER=blog
HOST=tegraliss-blog 
DIR=/var/www/html/blog

hugo --minify && rsync -avz --delete public/** ${USER}@${HOST}:~/${DIR} # this will delete everything on the server that's not in the local public folder 

exit 0
