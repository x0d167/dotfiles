function ver
    if test -r /etc/os-release
        cat /etc/os-release
    end
    uname -a
end
