# One line for each arch-autoupdate hold or failed install that waits on you; silent otherwise.
status is-interactive; or return
for f in /var/lib/arch-autoupdate/attention-check.txt /var/lib/arch-autoupdate/attention-install.txt
    test -s $f; and cat $f
end
