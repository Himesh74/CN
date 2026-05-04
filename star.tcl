set ns [new Simulator]

set tracefile [open star.tr w]
$ns trace-all $tracefile
set namfile [open star.nam w]
$ns namtrace-all $namfile

set n0 [$ns node]
set n1 [$ns node]
set n2 [$ns node]
set n3 [$ns node]
set n4 [$ns node]

$ns duplex-link $n0 $n1 1Mb 10ms DropTail
$ns duplex-link $n0 $n2 1Mb 10ms DropTail
$ns duplex-link $n0 $n3 1Mb 10ms DropTail
$ns duplex-link $n0 $n4 1Mb 10ms DropTail

set tcp12 [new Agent/TCP]
$ns attach-agent $n1 $tcp12
set sink12 [new Agent/TCPSink]
$ns attach-agent $n2 $sink12
$ns connect $tcp12 $sink12
set ftp12 [new Application/FTP]
$ftp12 attach-agent $tcp12

set tcp23 [new Agent/TCP]
$ns attach-agent $n2 $tcp23
set sink23 [new Agent/TCPSink]
$ns attach-agent $n3 $sink23
$ns connect $tcp23 $sink23
set ftp23 [new Application/FTP]
$ftp23 attach-agent $tcp23

set tcp34 [new Agent/TCP]
$ns attach-agent $n3 $tcp34
set sink34 [new Agent/TCPSink]
$ns attach-agent $n4 $sink34
$ns connect $tcp34 $sink34
set ftp34 [new Application/FTP]
$ftp34 attach-agent $tcp34

set tcp41 [new Agent/TCP]
$ns attach-agent $n4 $tcp41
set sink41 [new Agent/TCPSink]
$ns attach-agent $n1 $sink41
$ns connect $tcp41 $sink41
set ftp41 [new Application/FTP]
$ftp41 attach-agent $tcp41

$ns at 1.0 "$ftp12 start"
$ns at 1.2 "$ftp23 start"
$ns at 1.4 "$ftp34 start"
$ns at 1.6 "$ftp41 start"

$ns at 4.0 "$ftp12 stop"
$ns at 4.0 "$ftp23 stop"
$ns at 4.0 "$ftp34 stop"
$ns at 4.0 "$ftp41 stop"

proc finish {} {
global ns tracefile namfile
$ns flush-trace
close $tracefile
close $namfile
exec nam star.nam &
exit 0
}

$ns at 5.0 "finish"
$ns run
