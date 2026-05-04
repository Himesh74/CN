set ns [new Simulator]

set tracefile [open ring.tr w]
$ns trace-all $tracefile
set namfile [open ring.nam w]
$ns namtrace-all $namfile

set n0 [$ns node]
set n1 [$ns node]
set n2 [$ns node]
set n3 [$ns node]
set n4 [$ns node]

$ns duplex-link $n0 $n1 1Mb 10ms DropTail
$ns duplex-link $n1 $n2 1Mb 10ms DropTail
$ns duplex-link $n2 $n3 1Mb 10ms DropTail
$ns duplex-link $n3 $n4 1Mb 10ms DropTail
$ns duplex-link $n4 $n0 1Mb 10ms DropTail

set udp0 [new Agent/UDP]
$ns attach-agent $n0 $udp0
set null1 [new Agent/Null]
$ns attach-agent $n1 $null1
$ns connect $udp0 $null1

set udp1 [new Agent/UDP]
$ns attach-agent $n1 $udp1
set null2 [new Agent/Null]
$ns attach-agent $n2 $null2
$ns connect $udp1 $null2

set udp2 [new Agent/UDP]
$ns attach-agent $n2 $udp2
set null3 [new Agent/Null]
$ns attach-agent $n3 $null3
$ns connect $udp2 $null3

set udp3 [new Agent/UDP]
$ns attach-agent $n3 $udp3
set null4 [new Agent/Null]
$ns attach-agent $n4 $null4
$ns connect $udp3 $null4

set udp4 [new Agent/UDP]
$ns attach-agent $n4 $udp4
set null0 [new Agent/Null]
$ns attach-agent $n0 $null0
$ns connect $udp4 $null0

set cbr0 [new Application/Traffic/CBR]
$cbr0 attach-agent $udp0
$cbr0 set rate_ 500Kb

set cbr1 [new Application/Traffic/CBR]
$cbr1 attach-agent $udp1
$cbr1 set rate_ 500Kb

set cbr2 [new Application/Traffic/CBR]
$cbr2 attach-agent $udp2
$cbr2 set rate_ 500Kb

set cbr3 [new Application/Traffic/CBR]
$cbr3 attach-agent $udp3
$cbr3 set rate_ 500Kb

set cbr4 [new Application/Traffic/CBR]
$cbr4 attach-agent $udp4
$cbr4 set rate_ 500Kb

$ns at 1.0 "$cbr0 start"
$ns at 1.2 "$cbr1 start"
$ns at 1.4 "$cbr2 start"
$ns at 1.6 "$cbr3 start"
$ns at 1.8 "$cbr4 start"

$ns at 4.0 "$cbr0 stop"
$ns at 4.0 "$cbr1 stop"
$ns at 4.0 "$cbr2 stop"
$ns at 4.0 "$cbr3 stop"
$ns at 4.0 "$cbr4 stop"

proc finish {} {
global ns tracefile namfile
$ns flush-trace
close $tracefile
close $namfile
exec nam ring.nam &
exit 0
}

$ns at 5.0 "finish"
$ns run
