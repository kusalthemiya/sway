function usbmount --wraps='udiskie-mount -r /dev/disk/by-uuid/e345fd96-81d9-4249-b86a-f04cdf5fb4f8' --description 'alias usbmount udiskie-mount -r /dev/disk/by-uuid/e345fd96-81d9-4249-b86a-f04cdf5fb4f8'
    udiskie-mount -r /dev/disk/by-uuid/e345fd96-81d9-4249-b86a-f04cdf5fb4f8 $argv
end
