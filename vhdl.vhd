##################### -- README -- #######################
## Dies sind generelle Constraints fuer das Digilent    ##
## CMOD A7 Board im Digitaltechnik Labor der Hochschule ##
## Karlsruhe.                                           ##
##                                                      ##
##                  -- VERWENDUNG --                    ##
## (1) Binden Sie die Datei in Ihr Projekt ein. Waehlen ##
##     Sie dabei unbedingt "Copy Files into Project"!   ##
## (2) Entkommentieren Sie die jeweiligen Zeilen zu den ##
##     Pins/Signalen, die Sie verwenden moechten.       ##
##     Entfernen Sie hierzu das '#' Symbol am Anfang    ##
## (3) Passen Sie den Namen der Signale so an, dass sie ##
##     zu den Ports Ihrer Top-Level-Entity passen.      ##
##     Bsp.: ... [get_ports { SIGNALNAME }]; ...        ##
##                            ^^^^^^^^^^                ##
##                                                      ##
##                   -- HINWEIS --                      ##
## Die Constraints wurden aus dem offiziellen Master-   ##
## File von Digilent abgeleitet. Diese sind unter       ##
## https://github.com/Digilent/Cmod-A7-35T-XADC/blob/   ##
## master/src/constraints/CmodA7_Master.xdc zu finden   ##
##########################################################

#########################################################
## ON-BOARD ELEMENTE UND SIGNALE
##-------------------------------
## Dies sind die fest verbauten Buttons, LEDs sowie die
## Clock auf dem CMOD A7 Board
#########################################################

## 12 MHz Takt. Zum Verwenden, die beiden nachfolgenden Zeilen entkommentieren!
#set_property -dict { PACKAGE_PIN L17   IOSTANDARD LVCMOS33 } [get_ports { sysclk }]; #On-Board Oszillator
#create_clock -add -name sys_clk_pin -period 83.33 -waveform {0 41.66} [get_ports {sysclk}]; #Timing-Constraint fuer Takt

## On-Board LEDs
#set_property -dict { PACKAGE_PIN A17   IOSTANDARD LVCMOS33 } [get_ports { led[0] }]; #LED ld1
#set_property -dict { PACKAGE_PIN C16   IOSTANDARD LVCMOS33 } [get_ports { led[1] }]; #LED ld2

## On-Board RGB LED
#set_property -dict { PACKAGE_PIN B17   IOSTANDARD LVCMOS33 } [get_ports { led0_b }]; #LED ld0 - blauer Kanal
#set_property -dict { PACKAGE_PIN B16   IOSTANDARD LVCMOS33 } [get_ports { led0_g }]; #LED ld0 - gruener Kanal
#set_property -dict { PACKAGE_PIN C17   IOSTANDARD LVCMOS33 } [get_ports { led0_r }]; #LED ld0 - roter Kanal

## On-Board Buttons
# set_property -dict { PACKAGE_PIN A18   IOSTANDARD LVCMOS33 } [get_ports { btn0 }]; #Button bnt0
 set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets {btn0_IBUF}]; #WICHTIG: WIRD FUER VERSUCH 2 BENOETIGT. Schema <BUTTON-SIGNAL>_IBUF beachten!
# set_property -dict { PACKAGE_PIN B18   IOSTANDARD LVCMOS33 } [get_ports { btn1 }]; #Button btn1
 set_property CLOCK_DEDICATED_ROUTE FALSE [get_nets {btn1_IBUF}]; #WICHTIG: WIRD FUER VERSUCH 2 BENOETIGT. Schema <BUTTON-SIGNAL>_IBUF beachten!

#########################################################
## GPIO PINS
##-----------
## Dies sind die Allzweck-I/O Pins des CMOD A7 Boards
## zum Anschluss externer Peripherie
#########################################################

##-------------------
## Gruene Gruppe
## Pins 1-8
##-------------------
set_property -dict { PACKAGE_PIN M3    IOSTANDARD LVCMOS33 } [get_ports { switch[0] }]; #GPIO Pin 01
set_property -dict { PACKAGE_PIN L3    IOSTANDARD LVCMOS33 } [get_ports { switch[1] }]; #GPIO Pin 02
set_property -dict { PACKAGE_PIN A16   IOSTANDARD LVCMOS33 } [get_ports { switch[2] }]; #GPIO Pin 03
set_property -dict { PACKAGE_PIN K3    IOSTANDARD LVCMOS33 } [get_ports { switch[3] }]; #GPIO Pin 04
set_property -dict { PACKAGE_PIN C15   IOSTANDARD LVCMOS33 } [get_ports { led[0]    }]; #GPIO Pin 05
set_property -dict { PACKAGE_PIN H1    IOSTANDARD LVCMOS33 } [get_ports { led[1]    }]; #GPIO Pin 06
set_property -dict { PACKAGE_PIN A15   IOSTANDARD LVCMOS33 } [get_ports { led[2]    }]; #GPIO Pin 07
set_property -dict { PACKAGE_PIN B15   IOSTANDARD LVCMOS33 } [get_ports { led[3]    }]; #GPIO Pin 08

##-------------------
## Rote Gruppe
## Pins 9-16
## ACHTUNG: Pins 15 und 16 sind spezielle Eingaenge fuer den Analog-Digital-Wandler und koennen nicht als I/O verwendet werden.
##-------------------
#set_property -dict { PACKAGE_PIN A14   IOSTANDARD LVCMOS33 } [get_ports { pio9  }]; #GPIO Pin 09
#set_property -dict { PACKAGE_PIN J3    IOSTANDARD LVCMOS33 } [get_ports { pio10 }]; #GPIO Pin 10
#set_property -dict { PACKAGE_PIN J1    IOSTANDARD LVCMOS33 } [get_ports { pio11 }]; #GPIO Pin 11
#set_property -dict { PACKAGE_PIN K2    IOSTANDARD LVCMOS33 } [get_ports { pio12 }]; #GPIO Pin 12
#set_property -dict { PACKAGE_PIN L1    IOSTANDARD LVCMOS33 } [get_ports { pio13 }]; #GPIO Pin 13
#set_property -dict { PACKAGE_PIN L2    IOSTANDARD LVCMOS33 } [get_ports { pio14 }]; #GPIO Pin 14

##-------------------
## Blaue Gruppe
## Pins 17-24
## ACHTUNG: Pin 24 liegt permanent auf 3,3 V
##-------------------
#set_property -dict { PACKAGE_PIN M1    IOSTANDARD LVCMOS33 } [get_ports { pio17 }]; #GPIO Pin 17
#set_property -dict { PACKAGE_PIN N3    IOSTANDARD LVCMOS33 } [get_ports { pio18 }]; #GPIO Pin 18
#set_property -dict { PACKAGE_PIN P3    IOSTANDARD LVCMOS33 } [get_ports { pio19 }]; #GPIO Pin 19
#set_property -dict { PACKAGE_PIN M2    IOSTANDARD LVCMOS33 } [get_ports { pio20 }]; #GPIO Pin 20
#set_property -dict { PACKAGE_PIN N1    IOSTANDARD LVCMOS33 } [get_ports { pio21 }]; #GPIO Pin 21
#set_property -dict { PACKAGE_PIN N2    IOSTANDARD LVCMOS33 } [get_ports { pio22 }]; #GPIO Pin 22
#set_property -dict { PACKAGE_PIN P1    IOSTANDARD LVCMOS33 } [get_ports { pio23 }]; #GPIO Pin 23

##-------------------
## Gelbe Gruppe
## Pins 25-32
## ACHTUNG: Pin 25 liegt permanent auf GND
##-------------------
#set_property -dict { PACKAGE_PIN R3    IOSTANDARD LVCMOS33 } [get_ports { pio26 }]; #GPIO Pin 26
#set_property -dict { PACKAGE_PIN T3    IOSTANDARD LVCMOS33 } [get_ports { pio27 }]; #GPIO Pin 27
#set_property -dict { PACKAGE_PIN R2    IOSTANDARD LVCMOS33 } [get_ports { pio28 }]; #GPIO Pin 28
#set_property -dict { PACKAGE_PIN T1    IOSTANDARD LVCMOS33 } [get_ports { pio29 }]; #GPIO Pin 29
#set_property -dict { PACKAGE_PIN T2    IOSTANDARD LVCMOS33 } [get_ports { pio30 }]; #GPIO Pin 30
#set_property -dict { PACKAGE_PIN U1    IOSTANDARD LVCMOS33 } [get_ports { pio31 }]; #GPIO Pin 31
#set_property -dict { PACKAGE_PIN W2    IOSTANDARD LVCMOS33 } [get_ports { pio32 }]; #GPIO Pin 32

##-------------------
## Lila Gruppe
## Pins 33-40
##-------------------
#set_property -dict { PACKAGE_PIN V2    IOSTANDARD LVCMOS33 } [get_ports { pio33 }]; #GPIO Pin 33
#set_property -dict { PACKAGE_PIN W3    IOSTANDARD LVCMOS33 } [get_ports { pio34 }]; #GPIO Pin 34
#set_property -dict { PACKAGE_PIN V3    IOSTANDARD LVCMOS33 } [get_ports { pio35 }]; #GPIO Pin 35
#set_property -dict { PACKAGE_PIN W5    IOSTANDARD LVCMOS33 } [get_ports { pio36 }]; #GPIO Pin 36
#set_property -dict { PACKAGE_PIN V4    IOSTANDARD LVCMOS33 } [get_ports { pio37 }]; #GPIO Pin 37
#set_property -dict { PACKAGE_PIN U4    IOSTANDARD LVCMOS33 } [get_ports { pio38 }]; #GPIO Pin 38
#set_property -dict { PACKAGE_PIN V5    IOSTANDARD LVCMOS33 } [get_ports { pio39 }]; #GPIO Pin 39
#set_property -dict { PACKAGE_PIN W4    IOSTANDARD LVCMOS33 } [get_ports { pio40 }]; #GPIO Pin 40

##-------------------
## Pinke Gruppe
## Pins 41-48
##-------------------
#set_property -dict { PACKAGE_PIN U5    IOSTANDARD LVCMOS33 } [get_ports { pio41 }]; #GPIO Pin 41
#set_property -dict { PACKAGE_PIN U2    IOSTANDARD LVCMOS33 } [get_ports { pio42 }]; #GPIO Pin 42
#set_property -dict { PACKAGE_PIN W6    IOSTANDARD LVCMOS33 } [get_ports { pio43 }]; #GPIO Pin 43
#set_property -dict { PACKAGE_PIN U3    IOSTANDARD LVCMOS33 } [get_ports { pio44 }]; #GPIO Pin 44
#set_property -dict { PACKAGE_PIN U7    IOSTANDARD LVCMOS33 } [get_ports { pio45 }]; #GPIO Pin 45
#set_property -dict { PACKAGE_PIN W7    IOSTANDARD LVCMOS33 } [get_ports { pio46 }]; #GPIO Pin 46
#set_property -dict { PACKAGE_PIN U8    IOSTANDARD LVCMOS33 } [get_ports { pio47 }]; #GPIO Pin 47
#set_property -dict { PACKAGE_PIN V8    IOSTANDARD LVCMOS33 } [get_ports { pio48 }]; #GPIO Pin 48
