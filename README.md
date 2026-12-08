# See below some sources i used:

Explaning the dvi to rgb module (source: https://github.com/Digilent/vivado-library/blob/master/ip/dvi2rgb/docs/dvi2rgb.pdf )

<img width="1382" height="1122" alt="2026-12-01-20-30-45-image" src="https://github.com/user-attachments/assets/fd587073-2ac3-417a-87ba-f01464b5ce9c" />


explanation:

pData contains one pixel at once, and using the sync data pVDE (active region), iVSync we can calculate where we are on the display for each pixel 

pData is packages as RBG (so first red then blue and then green

table on page 5 ==> refClk = 200Mhz

DDC => digital data channel

- for communicating which resolution our virtual display is

- SCL = display data channel clock signal

- SDA = display data channel signal



syntax of constraint file DDC 

<img width="783" height="671" alt="2026-12-01-22-18-13-image" src="https://github.com/user-attachments/assets/7c8c3c2c-8bed-46e7-9924-2329ec4580bf" />


**`hdmi_rx_hpd`** ==> annnouncing presence display to computer
