function usbeject --wraps='udiskie-umount --lock --detach /run/media/themiya/themiya' --description 'alias usbeject udiskie-umount --lock --detach /run/media/themiya/themiya'
    udiskie-umount --lock --detach /run/media/themiya/themiya $argv
end
