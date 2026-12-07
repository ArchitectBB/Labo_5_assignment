# See below some sources i used:

Explaning the dvi to rgb module (source: https://github.com/Digilent/vivado-library/blob/master/ip/dvi2rgb/docs/dvi2rgb.pdf )

![](C:\Users\T-07-DV\Documents\digitale_ontwerpprincipes_labos\lab5_final_project\lab5_assignment\2026-12-01-20-30-45-image.png)

explanation:

pData contains one pixel at once, and using the sync data pVDE (active region), iVSync we can calculate where we are on the display for each pixel 

pData is packages as RBG (so first red then blue and then green

table on page 5 ==> refClk = 200Mhz

DDC => digital data channel

- for communicating which resolution our virtual display is

- SCL = display data channel clock signal

- SDA = display data channel signal



syntax of constraint file DDC 

![](C:\Users\T-07-DV\Documents\digitale_ontwerpprincipes_labos\lab5_final_project\lab5_assignment\2026-12-01-22-18-13-image.png)

**`hdmi_rx_hpd`** ==> annnouncing presence display to computer
