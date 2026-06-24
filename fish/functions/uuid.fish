function uuid --wraps='uuidgen | tr [:upper:] [:lower:] | pbcopy' --description 'alias uuid uuidgen | tr [:upper:] [:lower:] | pbcopy'
  uuidgen | tr [:upper:] [:lower:] | pbcopy $argv; 
end
