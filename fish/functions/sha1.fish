function sha1 --wraps=sha1sum --wraps=sha1sum\ \|\ tr\ -d\ \"\\n\ \*-\"\ \|\ pbcopy\ \|\ pbpaste --wraps=sha1sum\ \|\ tr\ -d\ \"\\n\ \*-\"\ \|\ tee\ /dev/tty\ \|\ pbcopy --wraps=pbpaste\ \|\ sha1sum\ \|\ tr\ -d\ \"\\n\ \*-\"\ \|\ tee\ /dev/tty\ \|\ pbcopy --description alias\ sha1\ pbpaste\ \|\ sha1sum\ \|\ tr\ -d\ \"\\n\ \*-\"\ \|\ tee\ /dev/tty\ \|\ pbcopy
  pbpaste | sha1sum | tr -d "\n *-" | tee /dev/tty | pbcopy $argv; 
end
