-- Xeno standalone key GUI (compatibility revision)
-- Local demonstration only: embedded keys can be extracted and local expiry can be bypassed.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
if not player then
    warn("[KeySystem] LocalPlayer unavailable. Run this as a client script.")
    return
end

local KEY_DATABASE = {
    ["1SG4-NXKF-MLEO-YHU7"] = { tier = "DAY", duration = 86400 },
    ["TMOM-4FJO-00HP-30GW"] = { tier = "DAY", duration = 86400 },
    ["ZYYK-JSC7-OUEY-AR8Y"] = { tier = "DAY", duration = 86400 },
    ["ZQND-LSS7-6E8B-9WNK"] = { tier = "DAY", duration = 86400 },
    ["IQ6P-8VGN-QBKP-3N64"] = { tier = "DAY", duration = 86400 },
    ["FTPJ-NJW9-URLT-I4SL"] = { tier = "DAY", duration = 86400 },
    ["YT1E-8MDL-BE6A-CTVA"] = { tier = "DAY", duration = 86400 },
    ["IOEU-POMN-A0JV-1I3O"] = { tier = "DAY", duration = 86400 },
    ["BSYY-RI33-KM8B-37G3"] = { tier = "DAY", duration = 86400 },
    ["SODM-TLNG-LKLW-2A8D"] = { tier = "DAY", duration = 86400 },
    ["GRY2-8M2C-6JOM-WR1N"] = { tier = "DAY", duration = 86400 },
    ["2E1S-21KD-AR6B-NJ6C"] = { tier = "DAY", duration = 86400 },
    ["40VT-J868-31E8-SAMF"] = { tier = "DAY", duration = 86400 },
    ["RFR3-B6U5-8AW7-JPKF"] = { tier = "DAY", duration = 86400 },
    ["QR8S-5Y0M-GZ99-DKRZ"] = { tier = "DAY", duration = 86400 },
    ["0M7M-LDN0-O978-D5T0"] = { tier = "DAY", duration = 86400 },
    ["BKDP-3TXE-E0DH-SYPT"] = { tier = "DAY", duration = 86400 },
    ["HN9P-DIXS-32PK-FGIK"] = { tier = "DAY", duration = 86400 },
    ["RP8B-RPYE-GJSV-WR1E"] = { tier = "DAY", duration = 86400 },
    ["WV5Q-MRR5-3JAC-EGCU"] = { tier = "DAY", duration = 86400 },
    ["1HDJ-WA52-DXUB-44X6"] = { tier = "DAY", duration = 86400 },
    ["TYMG-CAIV-DS2Q-ASUR"] = { tier = "DAY", duration = 86400 },
    ["K64A-R33C-KDI1-SXNY"] = { tier = "DAY", duration = 86400 },
    ["7HH2-INZ8-LYB2-E4LE"] = { tier = "DAY", duration = 86400 },
    ["E0N7-ADWB-MYE0-0975"] = { tier = "DAY", duration = 86400 },
    ["CUVX-7A6P-96E0-J5RA"] = { tier = "DAY", duration = 86400 },
    ["LL9S-QK36-8SFG-SZAB"] = { tier = "DAY", duration = 86400 },
    ["A0NX-N68B-1JAX-JKDI"] = { tier = "DAY", duration = 86400 },
    ["G1V5-GI7X-3ID2-HTLE"] = { tier = "DAY", duration = 86400 },
    ["J0XG-QCTX-1PUN-UCOS"] = { tier = "DAY", duration = 86400 },
    ["PT8E-T07M-UI0H-EXWI"] = { tier = "DAY", duration = 86400 },
    ["LIIF-A5FI-OR97-E5HH"] = { tier = "DAY", duration = 86400 },
    ["6435-512M-6CJY-N9MZ"] = { tier = "DAY", duration = 86400 },
    ["Y2LH-P8PP-LQ8P-HARU"] = { tier = "DAY", duration = 86400 },
    ["OF4Q-ALNU-8OEH-TN2Z"] = { tier = "DAY", duration = 86400 },
    ["VZE1-992C-5EHQ-MVES"] = { tier = "DAY", duration = 86400 },
    ["TH64-69O5-JTSP-PSGY"] = { tier = "DAY", duration = 86400 },
    ["U0NP-W52R-CUW6-N732"] = { tier = "DAY", duration = 86400 },
    ["E526-TST3-H4QV-72GJ"] = { tier = "DAY", duration = 86400 },
    ["TN77-AYW9-ICI0-16NI"] = { tier = "DAY", duration = 86400 },
    ["QY7S-18CS-GFDB-6O5O"] = { tier = "DAY", duration = 86400 },
    ["FMB7-DOUV-5LWV-U0Z1"] = { tier = "DAY", duration = 86400 },
    ["828V-ZS23-OEZT-6TXL"] = { tier = "DAY", duration = 86400 },
    ["GSV8-TM4I-ZPNV-A9QY"] = { tier = "DAY", duration = 86400 },
    ["WEWO-H9ZK-KSEA-OGKD"] = { tier = "DAY", duration = 86400 },
    ["FKCO-V17W-FOWH-SJLV"] = { tier = "DAY", duration = 86400 },
    ["U846-CEXQ-FOTT-5A32"] = { tier = "DAY", duration = 86400 },
    ["GIK4-FM39-Z56L-K2AK"] = { tier = "DAY", duration = 86400 },
    ["JBYC-8IIS-PGVB-MYUE"] = { tier = "DAY", duration = 86400 },
    ["BOBW-INXB-REFR-T59G"] = { tier = "DAY", duration = 86400 },
    ["D7N0-04M2-VSS3-U8YB"] = { tier = "DAY", duration = 86400 },
    ["4AZC-TDDR-I3C8-743M"] = { tier = "DAY", duration = 86400 },
    ["G9D9-2HSD-GI1B-TFW7"] = { tier = "DAY", duration = 86400 },
    ["VF3B-T6ZW-JP5Q-3G41"] = { tier = "DAY", duration = 86400 },
    ["M3KI-NMT9-S0OF-KSL0"] = { tier = "DAY", duration = 86400 },
    ["1L4M-JMV3-2JJK-1L9U"] = { tier = "DAY", duration = 86400 },
    ["151N-OJP8-4VEJ-W2QS"] = { tier = "DAY", duration = 86400 },
    ["9TFT-EOMT-2TJ7-WM5T"] = { tier = "DAY", duration = 86400 },
    ["1SGX-EP2X-CS0F-TML5"] = { tier = "DAY", duration = 86400 },
    ["OVDJ-Q8PL-UFG1-11SI"] = { tier = "DAY", duration = 86400 },
    ["LZ2M-KTN6-MPFL-6XRK"] = { tier = "DAY", duration = 86400 },
    ["X286-UE9J-FIBC-NH3F"] = { tier = "DAY", duration = 86400 },
    ["U0HJ-UR7I-2IIU-9AEB"] = { tier = "DAY", duration = 86400 },
    ["C99L-73LW-BHLD-UPZ8"] = { tier = "DAY", duration = 86400 },
    ["JXQI-BZKU-Z6B4-8DWV"] = { tier = "DAY", duration = 86400 },
    ["VIUL-D99D-FKRA-V2VQ"] = { tier = "DAY", duration = 86400 },
    ["C1D3-IS36-M381-SCF1"] = { tier = "DAY", duration = 86400 },
    ["61AV-ASRB-RM3Q-ICY4"] = { tier = "DAY", duration = 86400 },
    ["EO0S-IF5O-ZXMB-UEPL"] = { tier = "DAY", duration = 86400 },
    ["0Z8I-LEC4-IYLJ-JTE9"] = { tier = "DAY", duration = 86400 },
    ["6Y8K-Z4FD-H05G-6GUA"] = { tier = "DAY", duration = 86400 },
    ["826N-8WH2-ATSZ-LR8W"] = { tier = "DAY", duration = 86400 },
    ["INWZ-1L9L-FD85-2JIN"] = { tier = "DAY", duration = 86400 },
    ["U503-BWKG-BTP4-P2I2"] = { tier = "DAY", duration = 86400 },
    ["U3HD-CWPN-7XDX-F0B2"] = { tier = "DAY", duration = 86400 },
    ["S97D-PIIV-VPLT-EOR8"] = { tier = "DAY", duration = 86400 },
    ["XAC4-HM9Y-JFI9-4AZZ"] = { tier = "DAY", duration = 86400 },
    ["QLH2-IJP8-HS6Z-C0H6"] = { tier = "DAY", duration = 86400 },
    ["BLIL-3N0V-UNVB-BIGK"] = { tier = "DAY", duration = 86400 },
    ["8HS4-UQR0-EO8J-3V3P"] = { tier = "DAY", duration = 86400 },
    ["L8BO-3YKS-UH19-IGTA"] = { tier = "DAY", duration = 86400 },
    ["MW0S-EUFC-6CLW-222J"] = { tier = "DAY", duration = 86400 },
    ["Z8WG-AREL-QGMO-A7XW"] = { tier = "DAY", duration = 86400 },
    ["6LNU-XDSY-698I-CR4Z"] = { tier = "DAY", duration = 86400 },
    ["2SBD-W5PF-T3U8-QZ6C"] = { tier = "DAY", duration = 86400 },
    ["09TG-TVGL-16WV-SUWU"] = { tier = "DAY", duration = 86400 },
    ["X6MX-SNBQ-G1S3-X4V9"] = { tier = "DAY", duration = 86400 },
    ["2SYP-M5KQ-W2AU-VIAW"] = { tier = "DAY", duration = 86400 },
    ["DKKX-OWQH-O960-8IC1"] = { tier = "DAY", duration = 86400 },
    ["EZYN-3A1Y-7QJF-6RTS"] = { tier = "DAY", duration = 86400 },
    ["RER9-EM8Q-A598-75XE"] = { tier = "DAY", duration = 86400 },
    ["WN8T-QLIZ-IWMN-1D2K"] = { tier = "DAY", duration = 86400 },
    ["BAAT-RR98-ZQ25-9RNF"] = { tier = "DAY", duration = 86400 },
    ["I7C8-RCFA-QNPL-MAIP"] = { tier = "DAY", duration = 86400 },
    ["L1N9-WTA1-3CFD-U8D5"] = { tier = "DAY", duration = 86400 },
    ["0LDA-SBM2-5WE4-WNO1"] = { tier = "DAY", duration = 86400 },
    ["S24T-FYLJ-UEUS-PYVZ"] = { tier = "DAY", duration = 86400 },
    ["GAAN-R8VI-RPA0-8VZY"] = { tier = "DAY", duration = 86400 },
    ["O1CO-USJ9-72IJ-A26R"] = { tier = "DAY", duration = 86400 },
    ["JZ6K-N5G4-LO97-IZSZ"] = { tier = "DAY", duration = 86400 },
    ["AQEU-S6OW-U4I9-6ILW"] = { tier = "DAY", duration = 86400 },
    ["COXB-G9XS-IFQA-7EW0"] = { tier = "DAY", duration = 86400 },
    ["RCNW-W17T-656T-YQEH"] = { tier = "DAY", duration = 86400 },
    ["4SR6-APQ2-88KF-0NWY"] = { tier = "DAY", duration = 86400 },
    ["XDZR-8GAD-WJIS-BYKS"] = { tier = "DAY", duration = 86400 },
    ["LYYP-EK0P-B4JB-I9VJ"] = { tier = "DAY", duration = 86400 },
    ["SIMW-PYK6-F5NV-VR8D"] = { tier = "DAY", duration = 86400 },
    ["W7Y6-0WBH-4GXP-DL8N"] = { tier = "DAY", duration = 86400 },
    ["PIBU-4G34-63P3-0U5U"] = { tier = "DAY", duration = 86400 },
    ["G43Z-ZIF9-ULTM-41NH"] = { tier = "DAY", duration = 86400 },
    ["GRGF-JO9T-EL02-RM3R"] = { tier = "DAY", duration = 86400 },
    ["S37D-5I2R-RPZS-TF6Q"] = { tier = "DAY", duration = 86400 },
    ["FGUQ-U3LY-AU6I-DE63"] = { tier = "DAY", duration = 86400 },
    ["G99H-MDLD-M4BT-PG9H"] = { tier = "DAY", duration = 86400 },
    ["PJHY-OD1O-EK7I-JVGP"] = { tier = "DAY", duration = 86400 },
    ["VP2N-DUZI-E70N-LAY2"] = { tier = "DAY", duration = 86400 },
    ["P5SX-71V4-3A5C-UZF6"] = { tier = "DAY", duration = 86400 },
    ["ZG9A-0RVK-7DAF-NJ4V"] = { tier = "DAY", duration = 86400 },
    ["689L-CNMD-N7EE-R70K"] = { tier = "DAY", duration = 86400 },
    ["Z1NV-7FQA-TJ1M-SB6K"] = { tier = "DAY", duration = 86400 },
    ["3655-COSQ-6THK-0MBH"] = { tier = "DAY", duration = 86400 },
    ["AX2Z-59WR-VPKZ-SLJ7"] = { tier = "DAY", duration = 86400 },
    ["UMCB-6O1W-RQUJ-ETU3"] = { tier = "DAY", duration = 86400 },
    ["ED9N-L3F6-BGSA-VBS9"] = { tier = "DAY", duration = 86400 },
    ["0KBD-I61X-F77B-DBJ4"] = { tier = "DAY", duration = 86400 },
    ["TPE8-1DLB-IT22-T1WQ"] = { tier = "WEEK", duration = 604800 },
    ["ICVN-GNKI-BKUL-OXFK"] = { tier = "WEEK", duration = 604800 },
    ["CZYW-D9QC-SM2H-PXCJ"] = { tier = "WEEK", duration = 604800 },
    ["TTJZ-3X7G-GQQ7-N2C0"] = { tier = "WEEK", duration = 604800 },
    ["LL1E-W4HR-PGGP-SYA6"] = { tier = "WEEK", duration = 604800 },
    ["YSP4-VV8L-1HMF-F96K"] = { tier = "WEEK", duration = 604800 },
    ["E9TR-G22I-E9JF-UC16"] = { tier = "WEEK", duration = 604800 },
    ["YGJN-GQS3-7ZD1-UM1B"] = { tier = "WEEK", duration = 604800 },
    ["8Y7T-STOQ-CPVH-6L2R"] = { tier = "WEEK", duration = 604800 },
    ["50XR-G4WC-QDXQ-A15B"] = { tier = "WEEK", duration = 604800 },
    ["1NAO-FP2M-Z7L3-BN1S"] = { tier = "WEEK", duration = 604800 },
    ["FQXG-37Q6-0XWO-75V8"] = { tier = "WEEK", duration = 604800 },
    ["6R72-JK4D-MTSP-W4OZ"] = { tier = "WEEK", duration = 604800 },
    ["8RUV-LBDD-NWPI-R175"] = { tier = "WEEK", duration = 604800 },
    ["1H26-S9F8-BT7Z-KKM5"] = { tier = "WEEK", duration = 604800 },
    ["RUD3-NKQL-IEV6-JNI0"] = { tier = "WEEK", duration = 604800 },
    ["TBVX-KK5W-G2SO-OMNS"] = { tier = "WEEK", duration = 604800 },
    ["1I5F-5DGH-E1XD-MR13"] = { tier = "WEEK", duration = 604800 },
    ["W8QK-N5VR-U4G1-GWOM"] = { tier = "WEEK", duration = 604800 },
    ["GFV2-SXWG-7FKJ-2B37"] = { tier = "WEEK", duration = 604800 },
    ["9VI2-WJDU-HKXN-0183"] = { tier = "WEEK", duration = 604800 },
    ["CRFW-Z5M4-65K6-BPZH"] = { tier = "WEEK", duration = 604800 },
    ["CN3F-D2VK-WCVB-R82M"] = { tier = "WEEK", duration = 604800 },
    ["0AQE-6PI7-80ES-0NSN"] = { tier = "WEEK", duration = 604800 },
    ["5GCQ-O0MM-20MR-6VUI"] = { tier = "WEEK", duration = 604800 },
    ["J0MV-KHTJ-2E3I-4TM4"] = { tier = "WEEK", duration = 604800 },
    ["I9K0-348Z-KO57-OJYR"] = { tier = "WEEK", duration = 604800 },
    ["JN5N-12MM-JS7P-1ZWR"] = { tier = "WEEK", duration = 604800 },
    ["TWGA-N2UI-RUOX-3436"] = { tier = "WEEK", duration = 604800 },
    ["02XM-Q10L-LKPN-Y7XB"] = { tier = "WEEK", duration = 604800 },
    ["I6UU-VW8O-SALW-Y9IV"] = { tier = "WEEK", duration = 604800 },
    ["KPBY-TKVG-XOE2-QWJ8"] = { tier = "WEEK", duration = 604800 },
    ["MNVW-TQUV-5T75-XKXZ"] = { tier = "WEEK", duration = 604800 },
    ["2NHG-IFPN-1QSY-FYM7"] = { tier = "WEEK", duration = 604800 },
    ["PU2Q-GYRY-BHRD-ZT3F"] = { tier = "WEEK", duration = 604800 },
    ["9PFJ-H0VZ-DBYG-X4I3"] = { tier = "WEEK", duration = 604800 },
    ["X9U3-W1D5-HG3U-NODD"] = { tier = "WEEK", duration = 604800 },
    ["LDC1-TCM8-JDHU-CX0R"] = { tier = "WEEK", duration = 604800 },
    ["BED7-OE4M-CZCY-YLV9"] = { tier = "WEEK", duration = 604800 },
    ["XI2R-ATZC-IUL8-74ED"] = { tier = "WEEK", duration = 604800 },
    ["JXQA-IL17-725W-6VN2"] = { tier = "WEEK", duration = 604800 },
    ["U5BN-ZEY8-BGAH-P52Q"] = { tier = "WEEK", duration = 604800 },
    ["OIT2-BSSL-9VXC-Z4XE"] = { tier = "WEEK", duration = 604800 },
    ["IL3M-DFZD-06IE-BQDR"] = { tier = "WEEK", duration = 604800 },
    ["Q5GZ-Y6R5-TZEH-780W"] = { tier = "WEEK", duration = 604800 },
    ["NEUA-TKKG-7BXY-IUQS"] = { tier = "WEEK", duration = 604800 },
    ["FOI4-VZPQ-GVMH-NZHS"] = { tier = "WEEK", duration = 604800 },
    ["6F8I-F4M8-QL9V-XWB5"] = { tier = "WEEK", duration = 604800 },
    ["HZKK-9ISV-X320-UKJS"] = { tier = "WEEK", duration = 604800 },
    ["8SME-59DN-5P4H-5NEV"] = { tier = "WEEK", duration = 604800 },
    ["LICA-9UB9-6692-M7HR"] = { tier = "WEEK", duration = 604800 },
    ["CZFA-JF38-OJ3L-RC8I"] = { tier = "WEEK", duration = 604800 },
    ["DOJQ-LJXD-H76R-XXIO"] = { tier = "WEEK", duration = 604800 },
    ["EG1W-Q0BN-B22T-9SX0"] = { tier = "WEEK", duration = 604800 },
    ["R29Z-0UQV-RS2R-LLWJ"] = { tier = "WEEK", duration = 604800 },
    ["9SD4-9Z9Q-XF07-UV8Y"] = { tier = "WEEK", duration = 604800 },
    ["NSBA-F1HG-QQ28-UY3P"] = { tier = "WEEK", duration = 604800 },
    ["WA9T-P55U-BD5F-1YH0"] = { tier = "WEEK", duration = 604800 },
    ["GOQB-TTTX-X8WV-TWLO"] = { tier = "WEEK", duration = 604800 },
    ["MSKM-4YK6-JKFF-XACQ"] = { tier = "WEEK", duration = 604800 },
    ["CG3X-U3MG-UWC6-A7RS"] = { tier = "WEEK", duration = 604800 },
    ["I0RG-VYGR-YOA1-57HZ"] = { tier = "WEEK", duration = 604800 },
    ["JCNK-KK9D-XJXI-WTPC"] = { tier = "WEEK", duration = 604800 },
    ["J04V-287Z-SHTY-E9H3"] = { tier = "WEEK", duration = 604800 },
    ["CEDY-56TI-OZJB-ZKSM"] = { tier = "WEEK", duration = 604800 },
    ["6R45-24DZ-A89G-9HNL"] = { tier = "WEEK", duration = 604800 },
    ["8MEC-7L7T-X32E-WYBZ"] = { tier = "WEEK", duration = 604800 },
    ["W8PJ-J9AJ-TWNX-VQ0P"] = { tier = "WEEK", duration = 604800 },
    ["R9AU-RVUV-NW09-VY4S"] = { tier = "WEEK", duration = 604800 },
    ["0WPM-LYVM-HSKL-1VPM"] = { tier = "WEEK", duration = 604800 },
    ["8DRJ-BQ7D-Q8A8-R7F8"] = { tier = "WEEK", duration = 604800 },
    ["204I-KA4M-DPU3-H4RT"] = { tier = "WEEK", duration = 604800 },
    ["07HS-9A52-IKK2-0PZT"] = { tier = "WEEK", duration = 604800 },
    ["STFX-MLST-W7UU-7JVP"] = { tier = "WEEK", duration = 604800 },
    ["9BXN-AR18-CZKF-0Q5R"] = { tier = "WEEK", duration = 604800 },
    ["1W2L-H3ME-ZRN8-N4WZ"] = { tier = "WEEK", duration = 604800 },
    ["AAQ8-HL37-0QKU-79YR"] = { tier = "WEEK", duration = 604800 },
    ["C6WC-7T36-R5MV-EOKX"] = { tier = "WEEK", duration = 604800 },
    ["QBPX-SRIR-PZ5V-5HL1"] = { tier = "WEEK", duration = 604800 },
    ["URLN-66UK-4GI7-Y15E"] = { tier = "WEEK", duration = 604800 },
    ["AAF3-GB48-WI4F-9Y0J"] = { tier = "WEEK", duration = 604800 },
    ["AS2E-F1Q7-XY2O-UND1"] = { tier = "WEEK", duration = 604800 },
    ["TP18-IJBH-HDNH-9JP2"] = { tier = "WEEK", duration = 604800 },
    ["5EJD-6CAF-9RQS-HIF8"] = { tier = "WEEK", duration = 604800 },
    ["1HYX-T4X7-55WF-REDX"] = { tier = "WEEK", duration = 604800 },
    ["MO6J-HZT8-GLSH-18LK"] = { tier = "WEEK", duration = 604800 },
    ["EJOF-F87U-2C9D-O6S2"] = { tier = "WEEK", duration = 604800 },
    ["HAEC-CYKZ-6VKQ-365Q"] = { tier = "WEEK", duration = 604800 },
    ["CITB-NZY5-HHM1-GY9I"] = { tier = "WEEK", duration = 604800 },
    ["G4H6-HOER-0QPC-XXMD"] = { tier = "WEEK", duration = 604800 },
    ["GPCZ-H1B2-1KBP-O7BV"] = { tier = "WEEK", duration = 604800 },
    ["BSY9-NQO7-CQCW-TLED"] = { tier = "WEEK", duration = 604800 },
    ["2JHJ-GPSB-5WAX-A208"] = { tier = "WEEK", duration = 604800 },
    ["U2CO-09AO-MZJY-JT53"] = { tier = "WEEK", duration = 604800 },
    ["51ZJ-55CT-2QKY-Y6RQ"] = { tier = "WEEK", duration = 604800 },
    ["1UQ8-6RF0-3J67-IWFT"] = { tier = "WEEK", duration = 604800 },
    ["T8J3-6MH4-DJO9-2SJD"] = { tier = "WEEK", duration = 604800 },
    ["7DRF-ZSKN-NOG6-E7C5"] = { tier = "WEEK", duration = 604800 },
    ["WHJD-UQGS-X3DF-YG2T"] = { tier = "WEEK", duration = 604800 },
    ["9DCU-65Z2-UV09-WY4Q"] = { tier = "WEEK", duration = 604800 },
    ["NHIC-MORV-DNB4-FFNI"] = { tier = "WEEK", duration = 604800 },
    ["LMLI-V35O-OET1-MEWC"] = { tier = "WEEK", duration = 604800 },
    ["CU6Z-ZJ9Y-QKWF-76P1"] = { tier = "WEEK", duration = 604800 },
    ["KQ86-E9GS-AI0Y-UN2Z"] = { tier = "WEEK", duration = 604800 },
    ["78VG-76OA-ICCE-A8M9"] = { tier = "WEEK", duration = 604800 },
    ["N983-ZI2N-XLZA-DC4D"] = { tier = "WEEK", duration = 604800 },
    ["QR3M-LYOX-XQCJ-9J58"] = { tier = "WEEK", duration = 604800 },
    ["2F0Z-WJU6-8YSB-LJNM"] = { tier = "WEEK", duration = 604800 },
    ["J0EP-JFDW-MEM5-079U"] = { tier = "WEEK", duration = 604800 },
    ["I1G3-5TM5-4XAS-WOZ1"] = { tier = "WEEK", duration = 604800 },
    ["WZSH-KNQ7-X5MB-66S8"] = { tier = "WEEK", duration = 604800 },
    ["S9V4-62BL-BR1U-OB3P"] = { tier = "WEEK", duration = 604800 },
    ["7YEG-Q1QV-K7B0-P8CS"] = { tier = "WEEK", duration = 604800 },
    ["FF8Z-EHUA-QLAU-OR1M"] = { tier = "WEEK", duration = 604800 },
    ["1ATL-YWI3-MNR6-LAIV"] = { tier = "WEEK", duration = 604800 },
    ["LP42-5A1F-RSFB-IWTB"] = { tier = "WEEK", duration = 604800 },
    ["9HLE-BC0I-453B-4WZ4"] = { tier = "WEEK", duration = 604800 },
    ["R6E9-B8P3-90QQ-TSAW"] = { tier = "WEEK", duration = 604800 },
    ["OW8O-T3H7-OVTO-QK4E"] = { tier = "WEEK", duration = 604800 },
    ["QKDP-NCAL-ZCI0-AZ4I"] = { tier = "WEEK", duration = 604800 },
    ["GBHP-HPET-9Q7Z-LQ5Q"] = { tier = "WEEK", duration = 604800 },
    ["VJ0L-VISR-ARNC-YSS7"] = { tier = "WEEK", duration = 604800 },
    ["79OD-4B24-TADN-1O2P"] = { tier = "WEEK", duration = 604800 },
    ["31JP-O2N2-GYHI-B1VW"] = { tier = "WEEK", duration = 604800 },
    ["GUJO-NUHW-KTTB-ZMTD"] = { tier = "WEEK", duration = 604800 },
    ["T1PK-21K7-90W8-D9K0"] = { tier = "YEAR", duration = 31536000 },
    ["9VBG-VAUW-FGOV-6S7Z"] = { tier = "YEAR", duration = 31536000 },
    ["IGKA-1ZC1-CV63-2BYY"] = { tier = "YEAR", duration = 31536000 },
    ["JXNA-DM85-L25R-LHWT"] = { tier = "YEAR", duration = 31536000 },
    ["E35R-U101-VJ9R-IZJP"] = { tier = "YEAR", duration = 31536000 },
    ["QA5C-EHWV-MCLR-0QUI"] = { tier = "YEAR", duration = 31536000 },
    ["3CFZ-AYWD-RH87-OUFB"] = { tier = "YEAR", duration = 31536000 },
    ["347X-0CL3-IIPG-LUM1"] = { tier = "YEAR", duration = 31536000 },
    ["544U-CP2Y-GK49-5SMJ"] = { tier = "YEAR", duration = 31536000 },
    ["JDYJ-C8Q6-8YH0-WKW4"] = { tier = "YEAR", duration = 31536000 },
    ["6ZUO-WNT0-GUSI-BVK3"] = { tier = "YEAR", duration = 31536000 },
    ["JRQI-EZZ9-RAC8-3IG1"] = { tier = "YEAR", duration = 31536000 },
    ["0J6W-KVKU-4JUP-15Y6"] = { tier = "YEAR", duration = 31536000 },
    ["Z04Y-0UG1-IB2C-2OSD"] = { tier = "YEAR", duration = 31536000 },
    ["7U1C-DXJQ-PE1X-B90Y"] = { tier = "YEAR", duration = 31536000 },
    ["V3YI-EPBP-HT1A-ICLG"] = { tier = "YEAR", duration = 31536000 },
    ["BP6U-XOQS-YZ6P-U5MR"] = { tier = "YEAR", duration = 31536000 },
    ["KBR8-SVW8-75EG-WBUE"] = { tier = "YEAR", duration = 31536000 },
    ["TC2V-LJFS-0GDP-XYI2"] = { tier = "YEAR", duration = 31536000 },
    ["9B8Y-5GLW-EKFU-FM75"] = { tier = "YEAR", duration = 31536000 },
    ["CXJQ-HOHK-VG8H-Y92R"] = { tier = "YEAR", duration = 31536000 },
    ["6NPV-QB8I-H7PA-QMMN"] = { tier = "YEAR", duration = 31536000 },
    ["G94M-B4H0-FP2Z-VSQV"] = { tier = "YEAR", duration = 31536000 },
    ["QYXQ-3ZLE-ISV3-POWD"] = { tier = "YEAR", duration = 31536000 },
    ["GFGL-E7OC-AE60-OC80"] = { tier = "YEAR", duration = 31536000 },
    ["0CWC-FJK6-6K2Z-MD64"] = { tier = "YEAR", duration = 31536000 },
    ["RB8C-PFUG-R66F-UDO6"] = { tier = "YEAR", duration = 31536000 },
    ["B22C-6FL0-RS67-ZKJZ"] = { tier = "YEAR", duration = 31536000 },
    ["8YO1-LYQQ-CKEN-8XMJ"] = { tier = "YEAR", duration = 31536000 },
    ["ZC49-0BI3-1VBP-AH4Q"] = { tier = "YEAR", duration = 31536000 },
    ["H0YL-04UJ-MQJH-FXQS"] = { tier = "YEAR", duration = 31536000 },
    ["2V7B-BZQ3-55LH-VCTP"] = { tier = "YEAR", duration = 31536000 },
    ["XWK4-E9GV-PTFY-3TUR"] = { tier = "YEAR", duration = 31536000 },
    ["GQP2-A41C-5DBF-1JKD"] = { tier = "YEAR", duration = 31536000 },
    ["FC7E-V08A-4CWR-HSBG"] = { tier = "YEAR", duration = 31536000 },
    ["YMS4-5GN8-6ZLD-73WF"] = { tier = "YEAR", duration = 31536000 },
    ["1QLR-HITU-WZ4Y-KHMH"] = { tier = "YEAR", duration = 31536000 },
    ["W9NR-2VCU-I45Q-UGV8"] = { tier = "YEAR", duration = 31536000 },
    ["ABW2-AAME-3G8H-3UJ8"] = { tier = "YEAR", duration = 31536000 },
    ["MB5O-MS4Q-MYLP-P4WX"] = { tier = "YEAR", duration = 31536000 },
    ["6DPY-TAFY-CF40-TLCY"] = { tier = "YEAR", duration = 31536000 },
    ["NLV8-74C2-0ATV-DISV"] = { tier = "YEAR", duration = 31536000 },
    ["CK7X-IV6C-1QB4-MM4H"] = { tier = "YEAR", duration = 31536000 },
    ["9UL0-IXH7-0L2X-9TVO"] = { tier = "YEAR", duration = 31536000 },
    ["3517-M040-3LU5-MX8G"] = { tier = "YEAR", duration = 31536000 },
    ["SX5A-1N75-DG3Y-MUBJ"] = { tier = "YEAR", duration = 31536000 },
    ["J2X0-8DIN-KP4P-ZL12"] = { tier = "YEAR", duration = 31536000 },
    ["SY3W-1BE3-ZQ8G-OCMI"] = { tier = "YEAR", duration = 31536000 },
    ["JZ9N-LEOQ-8LUW-W1BG"] = { tier = "YEAR", duration = 31536000 },
    ["N8R7-XGS3-5AVZ-P4U8"] = { tier = "YEAR", duration = 31536000 },
    ["UJZ4-DFHN-3SV9-UL5F"] = { tier = "YEAR", duration = 31536000 },
    ["BTWJ-XLHC-4VIN-TLNI"] = { tier = "YEAR", duration = 31536000 },
    ["FZK2-A4ZR-RNUW-OTDU"] = { tier = "YEAR", duration = 31536000 },
    ["2OEO-398Z-4XDI-0AQT"] = { tier = "YEAR", duration = 31536000 },
    ["YDNF-QO5V-HSTD-M5WM"] = { tier = "YEAR", duration = 31536000 },
    ["3IVZ-KRGG-XSGC-2SBP"] = { tier = "YEAR", duration = 31536000 },
    ["DA1Y-X1CB-61KV-PLRJ"] = { tier = "YEAR", duration = 31536000 },
    ["O16E-LVSI-YFDA-6CBY"] = { tier = "YEAR", duration = 31536000 },
    ["QMKS-5MA1-UK5R-X285"] = { tier = "YEAR", duration = 31536000 },
    ["92YV-7NZK-53ZL-BMBR"] = { tier = "YEAR", duration = 31536000 },
    ["KBQQ-8ZO4-OOOB-700F"] = { tier = "YEAR", duration = 31536000 },
    ["UDXP-TB91-5U88-LZO2"] = { tier = "YEAR", duration = 31536000 },
    ["B62L-DPXZ-5FBI-EJC0"] = { tier = "YEAR", duration = 31536000 },
    ["CY7N-FTSH-H2W5-4ACP"] = { tier = "YEAR", duration = 31536000 },
    ["W7M5-UFKA-EHQB-830I"] = { tier = "YEAR", duration = 31536000 },
    ["9L4U-A11M-QI3S-K44W"] = { tier = "YEAR", duration = 31536000 },
    ["ING4-50YM-10PR-GORO"] = { tier = "YEAR", duration = 31536000 },
    ["6QMH-PN0W-5SMW-3RGP"] = { tier = "YEAR", duration = 31536000 },
    ["PRMK-TDZR-F6JA-57WZ"] = { tier = "YEAR", duration = 31536000 },
    ["PPXU-89Q9-EQY8-0VYX"] = { tier = "YEAR", duration = 31536000 },
    ["5JYO-LFD8-KO2Z-CCK2"] = { tier = "YEAR", duration = 31536000 },
    ["AQI2-WXRG-4E3M-OJR8"] = { tier = "YEAR", duration = 31536000 },
    ["DHH1-FWOI-2TK2-ZNUJ"] = { tier = "YEAR", duration = 31536000 },
    ["4UEW-44C7-OKR3-ZECZ"] = { tier = "YEAR", duration = 31536000 },
    ["VNZT-G28U-HA8Y-9UZQ"] = { tier = "YEAR", duration = 31536000 },
    ["H8LW-2A8X-AXO1-OYHZ"] = { tier = "YEAR", duration = 31536000 },
    ["ZL1K-JJ5F-E01F-93IX"] = { tier = "YEAR", duration = 31536000 },
    ["J2ES-YZK3-3RBD-UK7Q"] = { tier = "YEAR", duration = 31536000 },
    ["9HMP-SYIG-V9F0-9988"] = { tier = "YEAR", duration = 31536000 },
    ["WAHU-2HXB-FG0H-DVL4"] = { tier = "YEAR", duration = 31536000 },
    ["50G1-GN7A-NYAJ-JWOP"] = { tier = "YEAR", duration = 31536000 },
    ["K7PP-6CQ2-ER3J-FI1C"] = { tier = "YEAR", duration = 31536000 },
    ["LKZL-GK4X-ELZK-MKHZ"] = { tier = "YEAR", duration = 31536000 },
    ["SZ9Z-HZMK-K1A7-D9XW"] = { tier = "YEAR", duration = 31536000 },
    ["X7PM-GW0V-OATU-HIMJ"] = { tier = "YEAR", duration = 31536000 },
    ["ROLN-MQNW-OV30-KV07"] = { tier = "YEAR", duration = 31536000 },
    ["WGKG-CKEO-QTTB-4JHA"] = { tier = "YEAR", duration = 31536000 },
    ["OXKL-2PUA-TWD0-5HZ5"] = { tier = "YEAR", duration = 31536000 },
    ["6FWH-M9Q4-1GOI-A478"] = { tier = "YEAR", duration = 31536000 },
    ["IEGP-N82B-OOCY-AVY6"] = { tier = "YEAR", duration = 31536000 },
    ["LVP5-B8VR-T3ZO-ZIML"] = { tier = "YEAR", duration = 31536000 },
    ["BN3S-MBE8-9I32-A982"] = { tier = "YEAR", duration = 31536000 },
    ["V5NE-HNBB-3IQX-UUPD"] = { tier = "YEAR", duration = 31536000 },
    ["FM87-IZ9B-Q93H-TOJ2"] = { tier = "YEAR", duration = 31536000 },
    ["FSPX-XB7L-BF6U-3S1S"] = { tier = "YEAR", duration = 31536000 },
    ["QAVB-ISVL-G7OV-VOO7"] = { tier = "YEAR", duration = 31536000 },
    ["MSCL-T7YN-HJIT-E2B8"] = { tier = "YEAR", duration = 31536000 },
    ["J5CP-LWVF-JF14-NHAH"] = { tier = "YEAR", duration = 31536000 },
    ["AFS6-5HAN-59R7-MGRG"] = { tier = "YEAR", duration = 31536000 },
    ["A4LK-LL8N-CWH0-8VGE"] = { tier = "YEAR", duration = 31536000 },
    ["TBAG-CF57-ZAT7-KHQE"] = { tier = "YEAR", duration = 31536000 },
    ["CGET-JOSX-42IA-KKQ8"] = { tier = "YEAR", duration = 31536000 },
    ["ZWDB-SHZF-JQ78-MMB0"] = { tier = "YEAR", duration = 31536000 },
    ["DBKZ-D6LC-PT3P-F710"] = { tier = "YEAR", duration = 31536000 },
    ["NDGW-CBSE-CE7V-G6FB"] = { tier = "YEAR", duration = 31536000 },
    ["T0ZN-UEOM-32CW-ATES"] = { tier = "YEAR", duration = 31536000 },
    ["DZ3K-B5KR-GG3O-B0VU"] = { tier = "YEAR", duration = 31536000 },
    ["B682-NJMF-WNGW-QX0L"] = { tier = "YEAR", duration = 31536000 },
    ["T1BA-R9KZ-MS05-XMD1"] = { tier = "YEAR", duration = 31536000 },
    ["C0OD-UM5L-L1XW-3FDD"] = { tier = "YEAR", duration = 31536000 },
    ["T2OM-WHEF-AG80-TYJ9"] = { tier = "YEAR", duration = 31536000 },
    ["S00Z-D5W5-D0W1-351C"] = { tier = "YEAR", duration = 31536000 },
    ["1QFD-UUCR-VLUR-3AII"] = { tier = "YEAR", duration = 31536000 },
    ["AHLA-2KYF-FYKA-84SI"] = { tier = "YEAR", duration = 31536000 },
    ["QGG7-LIZO-HGQQ-O0XH"] = { tier = "YEAR", duration = 31536000 },
    ["901W-1XFG-RJ85-047E"] = { tier = "YEAR", duration = 31536000 },
    ["UC5G-4PLQ-3QZ1-2ORW"] = { tier = "YEAR", duration = 31536000 },
    ["B3Q5-2S5H-A2GK-LIJN"] = { tier = "YEAR", duration = 31536000 },
    ["N0HU-8Z37-1U64-7KU7"] = { tier = "YEAR", duration = 31536000 },
    ["JO95-CGPH-EV94-UBK2"] = { tier = "YEAR", duration = 31536000 },
    ["O3MM-E8O3-K36Z-0T7Q"] = { tier = "YEAR", duration = 31536000 },
    ["W78B-S0R2-CO89-H3XS"] = { tier = "YEAR", duration = 31536000 },
    ["D9GQ-354K-NP8V-MG2K"] = { tier = "YEAR", duration = 31536000 },
    ["7R0X-C6X4-3PUM-VZQU"] = { tier = "YEAR", duration = 31536000 },
    ["KGQQ-BOUM-L4Q0-8D11"] = { tier = "YEAR", duration = 31536000 },
    ["AX17-11VY-4N67-DT5N"] = { tier = "LIFETIME", duration = 0 },
    ["0V3F-WG3Z-E9XH-A2AY"] = { tier = "LIFETIME", duration = 0 },
    ["O3WO-OBUH-5LZB-IQ99"] = { tier = "LIFETIME", duration = 0 },
    ["KIIX-CF7P-TH7M-U6TC"] = { tier = "LIFETIME", duration = 0 },
    ["CO0G-0OYF-THL7-E4RY"] = { tier = "LIFETIME", duration = 0 },
    ["VGS1-FGYR-3BOB-4W8B"] = { tier = "LIFETIME", duration = 0 },
    ["KORB-O223-DV44-TNJT"] = { tier = "LIFETIME", duration = 0 },
    ["7657-KMB3-5RPA-UO9G"] = { tier = "LIFETIME", duration = 0 },
    ["QZJT-LZDF-SUW2-88BR"] = { tier = "LIFETIME", duration = 0 },
    ["LM6D-8V25-ZOU6-EF15"] = { tier = "LIFETIME", duration = 0 },
    ["MY3K-L54J-0TRI-P1GQ"] = { tier = "LIFETIME", duration = 0 },
    ["0BS7-VENE-ZMCD-OMF0"] = { tier = "LIFETIME", duration = 0 },
    ["1JMJ-8QJM-19TN-WI7A"] = { tier = "LIFETIME", duration = 0 },
    ["T3WH-SSY5-YDL0-G115"] = { tier = "LIFETIME", duration = 0 },
    ["DS1G-MB63-EDXU-Z9H8"] = { tier = "LIFETIME", duration = 0 },
    ["JRTA-X0F8-Q3BB-JCFP"] = { tier = "LIFETIME", duration = 0 },
    ["J2G0-8CKH-DU69-UNPM"] = { tier = "LIFETIME", duration = 0 },
    ["6MIN-DOWC-2GD2-LFN2"] = { tier = "LIFETIME", duration = 0 },
    ["QTF6-PWAU-W802-HK5V"] = { tier = "LIFETIME", duration = 0 },
    ["NWQS-5Z7H-K6UN-CGJM"] = { tier = "LIFETIME", duration = 0 },
    ["VRBZ-V129-GQW8-NTQJ"] = { tier = "LIFETIME", duration = 0 },
    ["GGIO-RUJV-7F9G-4RA3"] = { tier = "LIFETIME", duration = 0 },
    ["V4K7-RMNX-MDIJ-YSN2"] = { tier = "LIFETIME", duration = 0 },
    ["E46N-YYFT-UAB9-GPAQ"] = { tier = "LIFETIME", duration = 0 },
    ["H3UM-0VY7-EKPG-XGTL"] = { tier = "LIFETIME", duration = 0 },
    ["S29M-PIEF-20LM-VDDV"] = { tier = "LIFETIME", duration = 0 },
    ["UYKK-9YGS-PFHV-P8KP"] = { tier = "LIFETIME", duration = 0 },
    ["IJXW-K2CN-35IW-55YQ"] = { tier = "LIFETIME", duration = 0 },
    ["4VVS-JEH9-BS6Z-FH3C"] = { tier = "LIFETIME", duration = 0 },
    ["UJA3-E0TO-PWFR-AD6E"] = { tier = "LIFETIME", duration = 0 },
    ["IZX5-OWHA-X7ZW-SKUI"] = { tier = "LIFETIME", duration = 0 },
    ["876C-KEG6-0TN9-OQK7"] = { tier = "LIFETIME", duration = 0 },
    ["2QZH-0FFV-AVS8-SYKV"] = { tier = "LIFETIME", duration = 0 },
    ["P8DQ-541I-BHDR-YKXD"] = { tier = "LIFETIME", duration = 0 },
    ["FAA1-CUN2-V1I5-JBRC"] = { tier = "LIFETIME", duration = 0 },
    ["EEIM-QMU4-ZX5Q-DPVO"] = { tier = "LIFETIME", duration = 0 },
    ["SKKU-CGJE-CP49-JWL3"] = { tier = "LIFETIME", duration = 0 },
    ["BXCQ-VU7N-474C-AY1Z"] = { tier = "LIFETIME", duration = 0 },
    ["N7N6-TPLL-Y1H5-SLZ9"] = { tier = "LIFETIME", duration = 0 },
    ["XMT3-5ER7-J5AX-F8MH"] = { tier = "LIFETIME", duration = 0 },
    ["94SR-J29D-3J40-TKLY"] = { tier = "LIFETIME", duration = 0 },
    ["V2X6-CHXR-LLWX-WUGZ"] = { tier = "LIFETIME", duration = 0 },
    ["8Z7B-ISL0-NUFK-KW4U"] = { tier = "LIFETIME", duration = 0 },
    ["SBHH-OOEB-LZ45-VXDT"] = { tier = "LIFETIME", duration = 0 },
    ["929D-B6W3-MQZ2-UIGL"] = { tier = "LIFETIME", duration = 0 },
    ["95KL-O4MX-782O-10TE"] = { tier = "LIFETIME", duration = 0 },
    ["VETY-V5J1-39UR-9NB8"] = { tier = "LIFETIME", duration = 0 },
    ["8FBJ-VVF6-U2PA-KCU3"] = { tier = "LIFETIME", duration = 0 },
    ["HCDY-2VF0-EQ17-QOWE"] = { tier = "LIFETIME", duration = 0 },
    ["1HWO-8NTX-IQ10-CE1N"] = { tier = "LIFETIME", duration = 0 },
    ["72UR-L4T1-NRCO-85N5"] = { tier = "LIFETIME", duration = 0 },
    ["653J-43LB-B3L5-4AY8"] = { tier = "LIFETIME", duration = 0 },
    ["BEDI-QEMV-DZRB-SWBE"] = { tier = "LIFETIME", duration = 0 },
    ["IEWP-YXDI-UAFG-5BLW"] = { tier = "LIFETIME", duration = 0 },
    ["2YKB-DORH-GRI8-IE69"] = { tier = "LIFETIME", duration = 0 },
    ["EEMJ-UJEO-YHA6-9557"] = { tier = "LIFETIME", duration = 0 },
    ["SUQ6-PJZ7-GY22-52HN"] = { tier = "LIFETIME", duration = 0 },
    ["UT4Z-1NSV-11FK-DI4H"] = { tier = "LIFETIME", duration = 0 },
    ["TKWJ-8GH1-WNPH-6XEI"] = { tier = "LIFETIME", duration = 0 },
    ["9W0G-MR32-4S0D-OP8L"] = { tier = "LIFETIME", duration = 0 },
    ["MGHB-95R0-PBN6-KMWB"] = { tier = "LIFETIME", duration = 0 },
    ["MZJN-H6XV-MXGO-W2WH"] = { tier = "LIFETIME", duration = 0 },
    ["0DHP-XN5U-R2M5-DVYZ"] = { tier = "LIFETIME", duration = 0 },
    ["DG9C-68T0-3K93-3BU6"] = { tier = "LIFETIME", duration = 0 },
    ["BSGR-CJVR-0E1W-JB9H"] = { tier = "LIFETIME", duration = 0 },
    ["78MJ-UAG5-4V62-GP8H"] = { tier = "LIFETIME", duration = 0 },
    ["IKDS-N05W-X4WH-FDZF"] = { tier = "LIFETIME", duration = 0 },
    ["TFRH-WFJ6-UCY5-49HJ"] = { tier = "LIFETIME", duration = 0 },
    ["MR8D-ROJL-HV90-ZIZA"] = { tier = "LIFETIME", duration = 0 },
    ["3TUZ-SWCF-G5A1-4ZOR"] = { tier = "LIFETIME", duration = 0 },
    ["PQ1X-0FKO-KVLQ-EG50"] = { tier = "LIFETIME", duration = 0 },
    ["Y4MA-1L5I-83JX-XK8Y"] = { tier = "LIFETIME", duration = 0 },
    ["BNT9-FJL6-XI6K-K44A"] = { tier = "LIFETIME", duration = 0 },
    ["N90Z-TLTO-JM06-PCZ9"] = { tier = "LIFETIME", duration = 0 },
    ["5JYI-16S4-JCXM-3PYP"] = { tier = "LIFETIME", duration = 0 },
    ["VKC5-Z2I9-FDD0-WW5M"] = { tier = "LIFETIME", duration = 0 },
    ["NURC-RHJC-EJLD-NY0O"] = { tier = "LIFETIME", duration = 0 },
    ["TKPO-0IBK-OLJ4-Z4N2"] = { tier = "LIFETIME", duration = 0 },
    ["1RQF-FEKX-KTBD-8TUD"] = { tier = "LIFETIME", duration = 0 },
    ["CVRQ-4MPZ-JZPU-7EIV"] = { tier = "LIFETIME", duration = 0 },
    ["8R0C-NJFA-ZIDQ-MFF2"] = { tier = "LIFETIME", duration = 0 },
    ["6KEQ-NCDP-WROZ-R14D"] = { tier = "LIFETIME", duration = 0 },
    ["8BSU-F1WL-UR0G-8VZ8"] = { tier = "LIFETIME", duration = 0 },
    ["N5K7-AA5U-2083-FW86"] = { tier = "LIFETIME", duration = 0 },
    ["ELW6-6H63-KW7U-OEUW"] = { tier = "LIFETIME", duration = 0 },
    ["6JLF-P9JX-VKPL-W4XL"] = { tier = "LIFETIME", duration = 0 },
    ["31E0-OM6S-CD8W-5PX4"] = { tier = "LIFETIME", duration = 0 },
    ["O43G-LJWP-S3F1-HRNH"] = { tier = "LIFETIME", duration = 0 },
    ["2DPZ-KP7O-FUFD-0SVF"] = { tier = "LIFETIME", duration = 0 },
    ["MTU3-C5IA-GKQM-K6IV"] = { tier = "LIFETIME", duration = 0 },
    ["J3SV-PTPE-XD9O-8EAT"] = { tier = "LIFETIME", duration = 0 },
    ["VJGJ-CQN2-EMV4-FU4L"] = { tier = "LIFETIME", duration = 0 },
    ["L3WM-W4OH-AB7Y-8SCJ"] = { tier = "LIFETIME", duration = 0 },
    ["I62V-EIEC-4F52-WQ4L"] = { tier = "LIFETIME", duration = 0 },
    ["B8VU-C8HA-GX5R-MFUN"] = { tier = "LIFETIME", duration = 0 },
    ["L0U7-0ZRH-2UOE-NWTK"] = { tier = "LIFETIME", duration = 0 },
    ["RIJ7-B6JA-78ZD-QULQ"] = { tier = "LIFETIME", duration = 0 },
    ["XLHO-N2ZG-3JOY-M3WY"] = { tier = "LIFETIME", duration = 0 },
    ["PFH9-K4KT-DU1A-BZKA"] = { tier = "LIFETIME", duration = 0 },
    ["7VAT-CK2X-W4G1-JRQ6"] = { tier = "LIFETIME", duration = 0 },
    ["MJ6K-7I9T-GF1A-4KUQ"] = { tier = "LIFETIME", duration = 0 },
    ["E6G0-JMBH-PAT1-1BJM"] = { tier = "LIFETIME", duration = 0 },
    ["J7T2-O6K4-MFAH-92FL"] = { tier = "LIFETIME", duration = 0 },
    ["48GS-8MQX-XIK1-H5CR"] = { tier = "LIFETIME", duration = 0 },
    ["5G3E-5LJ9-1MOW-JXQN"] = { tier = "LIFETIME", duration = 0 },
    ["QJJQ-45WF-0X5T-380S"] = { tier = "LIFETIME", duration = 0 },
    ["5UJX-6AE3-UBEJ-AOMI"] = { tier = "LIFETIME", duration = 0 },
    ["R191-WNAD-RKDT-0DBT"] = { tier = "LIFETIME", duration = 0 },
    ["RGEP-NDJ8-80GX-D9ID"] = { tier = "LIFETIME", duration = 0 },
    ["66JW-JUN9-WYB7-DX7E"] = { tier = "LIFETIME", duration = 0 },
    ["7HUZ-TV9V-6C8B-FYMI"] = { tier = "LIFETIME", duration = 0 },
    ["VCLM-EZPL-NONC-IS5G"] = { tier = "LIFETIME", duration = 0 },
    ["U3TB-PBY2-M8BI-UX6L"] = { tier = "LIFETIME", duration = 0 },
    ["MYT4-CPZB-SSAV-VBHX"] = { tier = "LIFETIME", duration = 0 },
    ["0EHV-R6YY-Z85C-FG3F"] = { tier = "LIFETIME", duration = 0 },
    ["O5SY-UIGR-H9Q9-NJ7G"] = { tier = "LIFETIME", duration = 0 },
    ["W522-BJE0-SU7X-03P9"] = { tier = "LIFETIME", duration = 0 },
    ["YF7A-GA1Z-EFCZ-I89S"] = { tier = "LIFETIME", duration = 0 },
    ["FRK4-RKG4-60ZF-OAJS"] = { tier = "LIFETIME", duration = 0 },
    ["L7RQ-TW0U-EVEK-D33X"] = { tier = "LIFETIME", duration = 0 },
    ["BUUI-VUHB-81NP-H4CP"] = { tier = "LIFETIME", duration = 0 },
    ["VT5K-U87S-E0EW-74X8"] = { tier = "LIFETIME", duration = 0 },
    ["UOH7-B1PI-362Y-AHW5"] = { tier = "LIFETIME", duration = 0 },
    ["6Q3U-9VPZ-H95F-8V6J"] = { tier = "LIFETIME", duration = 0 },
    ["DGDJ-THP5-HRCE-J7DL"] = { tier = "LIFETIME", duration = 0 }
}

local HttpService = game:GetService("HttpService")
local redeemed = {}
local activeUntil, activeTier = nil, nil
local savedKey = nil

-- Executor-local persistence. The filename is unique to the signed-in Roblox UserId.
-- This is convenience storage only; client-side files can be edited or copied.
local entitlementFile = "XenoKeySystem_" .. tostring(player.UserId) .. ".json"
local function saveEntitlement()
    if type(writefile) ~= "function" then
        return false, "Local file saving is unavailable in this executor."
    end
    local payload = {
        userId = player.UserId,
        key = savedKey,
        tier = activeTier,
        expiresAt = activeUntil == math.huge and 0 or activeUntil,
    }
    local ok, err = pcall(function()
        writefile(entitlementFile, HttpService:JSONEncode(payload))
    end)
    return ok, err
end

local function loadEntitlement()
    if type(isfile) ~= "function" or type(readfile) ~= "function" then
        return false, "Local file loading is unavailable in this executor."
    end
    local existsOk, exists = pcall(isfile, entitlementFile)
    if not existsOk or not exists then return false, "No saved key found." end

    local readOk, raw = pcall(readfile, entitlementFile)
    if not readOk or type(raw) ~= "string" then return false, "Could not read saved key." end
    local decodeOk, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if not decodeOk or type(data) ~= "table" then return false, "Saved key data is invalid." end
    if tonumber(data.userId) ~= player.UserId then return false, "Saved key belongs to another Roblox account." end

    local key = string.upper(tostring(data.key or ""):gsub("%s+", ""))
    local entry = KEY_DATABASE[key]
    if not entry or data.tier ~= entry.tier then return false, "Saved key is not valid." end

    -- Mark it as redeemed even when expired, so relaunching cannot restart its term.
    redeemed[key] = true
    local expiresAt = tonumber(data.expiresAt)
    if not expiresAt then return false, "Saved expiry timestamp is invalid." end
    if expiresAt ~= 0 and expiresAt <= os.time() then
        return false, "Saved access has expired; this key cannot be reactivated."
    end

    savedKey = key
    activeTier = entry.tier
    activeUntil = expiresAt == 0 and math.huge or expiresAt
    return true, entry.tier .. " access restored."
end

local function validateKey(raw)
    local key = string.upper(tostring(raw or ""):gsub("%s+", ""))
    local entry = KEY_DATABASE[key]
    if not entry then return false, "Invalid key." end
    if activeUntil and (activeUntil == math.huge or activeUntil > os.time()) then
        return false, "A key is already active on this account."
    end
    if redeemed[key] then return false, "Key already used in this session." end

    redeemed[key] = true
    savedKey = key
    activeTier = entry.tier
    -- Set the absolute expiry exactly once. Launches only reload this timestamp.
    activeUntil = entry.duration == 0 and math.huge or (os.time() + entry.duration)
    local saved, saveError = saveEntitlement()
    if not saved then
        return true, entry.tier .. " access activated (could not save locally)."
    end
    return true, entry.tier .. " access activated and saved!"
end

local function timeLeft()
    if not activeUntil then return "Not activated" end
    if activeUntil == math.huge then return "Lifetime access" end
    local left = math.max(0, activeUntil - os.time())
    if left <= 0 then activeUntil, activeTier, savedKey = nil, nil, nil; return "Expired" end
    return string.format("%dd %02dh %02dm %02ds",
        math.floor(left / 86400),
        math.floor((left % 86400) / 3600),
        math.floor((left % 3600) / 60), left % 60)
end

-- PlayerGui is the supported parent for a Roblox client LocalScript.
local uiParent = player:WaitForChild("PlayerGui")

local previous = uiParent:FindFirstChild("XenoKeySystem")
if previous then previous:Destroy() end

local function new(className, properties, parent)
    local object = Instance.new(className)
    for property, value in pairs(properties) do
        object[property] = value
    end
    object.Parent = parent
    return object
end

local C = {
    background = Color3.fromRGB(18, 20, 29),
    panel = Color3.fromRGB(28, 31, 44),
    field = Color3.fromRGB(39, 43, 59),
    text = Color3.fromRGB(242, 244, 250),
    muted = Color3.fromRGB(155, 164, 184),
    accent = Color3.fromRGB(105, 124, 255),
    green = Color3.fromRGB(91, 218, 150),
    red = Color3.fromRGB(255, 112, 122)
}

local gui = new("ScreenGui", {
    Name = "XenoKeySystem",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling
}, uiParent)

local main = new("Frame", {
    Name = "Window",
    Size = UDim2.fromOffset(370, 300),
    Position = UDim2.new(0.5, -185, 0.5, -150),
    BackgroundColor3 = C.background,
    BorderSizePixel = 0
}, gui)
new("UICorner", {CornerRadius = UDim.new(0, 13)}, main)
new("UIStroke", {Color = Color3.fromRGB(73, 82, 110), Transparency = 0.2}, main)

local header = new("Frame", {
    Size = UDim2.new(1, 0, 0, 56),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, main)
new("UICorner", {CornerRadius = UDim.new(0, 13)}, header)
new("Frame", {
    Size = UDim2.new(1, 0, 0, 12),
    Position = UDim2.new(0, 0, 1, -12),
    BackgroundColor3 = C.panel,
    BorderSizePixel = 0
}, header)

local logo = new("TextLabel", {
    Position = UDim2.fromOffset(15, 11),
    Size = UDim2.fromOffset(34, 34),
    BackgroundColor3 = C.accent,
    Text = "K",
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    BorderSizePixel = 0
}, header)
new("UICorner", {CornerRadius = UDim.new(0, 9)}, logo)

new("TextLabel", {
    Position = UDim2.fromOffset(59, 9),
    Size = UDim2.new(1, -105, 0, 22),
    BackgroundTransparency = 1,
    Text = "ACCESS KEY",
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

new("TextLabel", {
    Position = UDim2.fromOffset(59, 30),
    Size = UDim2.new(1, -105, 0, 15),
    BackgroundTransparency = 1,
    Text = "500-KEY AUTHENTICATION",
    TextColor3 = C.muted,
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, header)

local close = new("TextButton", {
    Position = UDim2.new(1, -39, 0, 13),
    Size = UDim2.fromOffset(27, 27),
    BackgroundColor3 = C.field,
    Text = "X",
    TextColor3 = C.muted,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    BorderSizePixel = 0
}, header)
new("UICorner", {CornerRadius = UDim.new(0, 7)}, close)
close.MouseButton1Click:Connect(function() gui:Destroy() end)

new("TextLabel", {
    Position = UDim2.fromOffset(18, 70),
    Size = UDim2.new(1, -36, 0, 22),
    BackgroundTransparency = 1,
    Text = "Welcome, " .. player.Name,
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left
}, main)

new("TextLabel", {
    Position = UDim2.fromOffset(18, 94),
    Size = UDim2.new(1, -36, 0, 16),
    BackgroundTransparency = 1,
    Text = "USER ID  |  " .. tostring(player.UserId),
    TextColor3 = C.muted,
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, main)

new("TextLabel", {
    Position = UDim2.fromOffset(18, 124),
    Size = UDim2.new(1, -36, 0, 16),
    BackgroundTransparency = 1,
    Text = "LICENSE KEY",
    TextColor3 = C.muted,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left
}, main)

local input = new("TextBox", {
    Position = UDim2.fromOffset(18, 145),
    Size = UDim2.new(1, -36, 0, 42),
    BackgroundColor3 = C.field,
    Text = "",
    PlaceholderText = "Enter your key",
    PlaceholderColor3 = C.muted,
    TextColor3 = C.text,
    Font = Enum.Font.Gotham,
    TextSize = 13,
    ClearTextOnFocus = false,
    BorderSizePixel = 0
}, main)
new("UICorner", {CornerRadius = UDim.new(0, 8)}, input)
new("UIStroke", {Color = Color3.fromRGB(68, 77, 100), Transparency = 0.4}, input)

local redeem = new("TextButton", {
    Position = UDim2.fromOffset(18, 199),
    Size = UDim2.new(0.5, -23, 0, 39),
    BackgroundColor3 = C.accent,
    Text = "UNLOCK ACCESS",
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    BorderSizePixel = 0
}, main)
new("UICorner", {CornerRadius = UDim.new(0, 8)}, redeem)

-- Copies the purchase destination so users can open it in their browser.
local getKey = new("TextButton", {
    Position = UDim2.new(0.5, 5, 0, 199),
    Size = UDim2.new(0.5, -23, 0, 39),
    BackgroundColor3 = C.field,
    Text = "GET KEY",
    TextColor3 = C.text,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    BorderSizePixel = 0
}, main)
new("UICorner", {CornerRadius = UDim.new(0, 8)}, getKey)
new("UIStroke", {Color = Color3.fromRGB(68, 77, 100), Transparency = 0.4}, getKey)

local status

getKey.MouseButton1Click:Connect(function()
    if type(setclipboard) == "function" then
        local copied = pcall(setclipboard, "website")
        if copied then
            getKey.Text = "COPIED!"
            getKey.BackgroundColor3 = Color3.fromRGB(45, 145, 104)
            status.Text = "Purchase destination copied to clipboard."
            status.TextColor3 = C.green
        else
            getKey.Text = "COPY FAILED"
        end
    else
        getKey.Text = "CLIPBOARD UNAVAILABLE"
        status.Text = "Clipboard access is unavailable in this environment."
        status.TextColor3 = C.red
    end

    task.delay(1.5, function()
        if getKey and getKey.Parent then
            getKey.Text = "GET KEY"
            getKey.BackgroundColor3 = C.field
        end
    end)
end)

status = new("TextLabel", {
    Position = UDim2.fromOffset(18, 246),
    Size = UDim2.new(1, -36, 0, 18),
    BackgroundTransparency = 1,
    Text = "Enter a key to continue.",
    TextColor3 = C.muted,
    Font = Enum.Font.Gotham,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left
}, main)

local expiry = new("TextLabel", {
    Position = UDim2.fromOffset(18, 269),
    Size = UDim2.new(1, -36, 0, 17),
    BackgroundTransparency = 1,
    Text = "ACCESS  |  NOT ACTIVATED",
    TextColor3 = C.muted,
    Font = Enum.Font.GothamBold,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left
}, main)

-- Restore an existing entitlement before asking the user to enter a key.
local restored, restoreMessage = loadEntitlement()
if restored then
    status.Text = restoreMessage
    status.TextColor3 = C.green
    input.PlaceholderText = "Saved key active for this UserId"
    redeem.Text = "ALREADY ACTIVATED"
    redeem.BackgroundColor3 = Color3.fromRGB(45, 145, 104)
    -- A previously validated, unexpired key can open the main panel directly.
    gui.Enabled = false
elseif restoreMessage ~= "No saved key found." then
    status.Text = restoreMessage
    status.TextColor3 = C.red
end

local function redeemKey()
    local ok, message = validateKey(input.Text)
    status.Text = message
    status.TextColor3 = ok and C.green or C.red
    if ok then
        input.Text = ""
        redeem.Text = "ACTIVATED"
        redeem.BackgroundColor3 = Color3.fromRGB(45, 145, 104)
        expiry.Text = "ACCESS  |  " .. tostring(activeTier) .. "  |  " .. timeLeft()
        expiry.TextColor3 = C.green

        -- Only reveal the owner panel after the key has validated successfully.
        local playerGui = player:WaitForChild("PlayerGui")
        local ownerGui = playerGui:FindFirstChild("OwnerControlPanel")
        if ownerGui then ownerGui.Enabled = true end
        local runtimeGui = playerGui:FindFirstChild("LUAX_RuntimeLayer")
        if runtimeGui then runtimeGui.Enabled = true end
        gui.Enabled = false
    end
end

--========================================================
-- LUA X - OWNER CONTROL PANEL
-- Roblox Studio / Luau
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts
-- Replace OWNER_USER_ID with your Roblox UserId.
--========================================================



local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- Keep every event connection so the Panic Button and panel controls can be safely managed.
local ScriptUnloaded = false
local ScriptConnections = {}
local function trackConnection(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(ScriptConnections, connection)
    return connection
end


local Settings = {
    ESP = false,
    AimAssist = false,
    AimInput = "MouseButton2", -- MouseButton1 or MouseButton2
    AimMode = "CamLock", -- CamLock or MouseCursor
    Fly = false,
    NoClip = false,

    TeamCheck = true,
    AimFOV = 250,
    AimMaxDistance = 500, -- Maximum aim-assist range in studs
    AimSmoothness = 0.18,
    Notifications = true,
    FlySpeed = 65,
    VisibleOnly = false,
    PlayerSpeed = 40,
    PlayerSpeedEnabled = false,
    SpinEnabled = false,
    SpinSpeed = 250,
    JumpPower = 50,
    CameraFOV = (workspace.CurrentCamera and workspace.CurrentCamera.FieldOfView) or 70,
    ESPName = true,
    ESPDistance = true,
    ESPBox = false,
    ESPBones = false,
    ESPChams = true,
    ESPHealth = true,
    ESPTeamColor = true,
}

local espByPlayer = {}
local aimHeld = false
local flying = false
local flyAttachment
local flyVelocity
local flyConnection
local noClipConnection
local originalCollision = {}

local function applyNoClip()
    local character = LocalPlayer.Character
    if not character then
        return
    end

    for _, descendant in ipairs(character:GetDescendants()) do
        if descendant:IsA("BasePart") then
            if originalCollision[descendant] == nil then
                originalCollision[descendant] = descendant.CanCollide
            end
            descendant.CanCollide = false
        end
    end
end

local function stopNoClip()
    if noClipConnection then
        noClipConnection:Disconnect()
        noClipConnection = nil
    end

    for part, originalValue in pairs(originalCollision) do
        if part and part.Parent then
            part.CanCollide = originalValue
        end
        originalCollision[part] = nil
    end
end

local function startNoClip()
    stopNoClip()
    applyNoClip()
    noClipConnection = trackConnection(RunService.Stepped, function()
        if ScriptUnloaded then return end
        if not Settings.NoClip then
            stopNoClip()
            return
        end
        applyNoClip()
    end)
end

--========================================================
-- MODERN OWNER GUI
--========================================================

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "LUAX_RuntimeLayer"
ScreenGui.ResetOnSpawn = false
ScreenGui.DisplayOrder = 50
-- Use viewport coordinates consistently so the FOV circle and target scan
-- share the exact screen center (no top-bar inset offset).
ScreenGui.IgnoreGuiInset = true
ScreenGui.Parent = player:WaitForChild("PlayerGui")
-- Persistent key-expiration indicator. Keep it in its own ScreenGui so
-- hiding the main panel never hides the countdown.
local expiryOverlay = Instance.new("ScreenGui")
expiryOverlay.Name = "LUAX_KeyExpiryOverlay"
expiryOverlay.ResetOnSpawn = false
expiryOverlay.IgnoreGuiInset = true
expiryOverlay.DisplayOrder = 10000
expiryOverlay.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
expiryOverlay.Parent = player:WaitForChild("PlayerGui")

local KeyExpiryLabel = Instance.new("TextLabel")
KeyExpiryLabel.Name = "KeyExpiryIndicator"
KeyExpiryLabel.AnchorPoint = Vector2.new(1, 1)
KeyExpiryLabel.Position = UDim2.new(1, -18, 1, -16)
KeyExpiryLabel.Size = UDim2.fromOffset(190, 32)
KeyExpiryLabel.BackgroundColor3 = Color3.fromRGB(18, 20, 29)
KeyExpiryLabel.BackgroundTransparency = 0.05
KeyExpiryLabel.BorderSizePixel = 0
KeyExpiryLabel.Font = Enum.Font.GothamBold
KeyExpiryLabel.TextSize = 13
KeyExpiryLabel.TextColor3 = Color3.fromRGB(105, 225, 160)
KeyExpiryLabel.TextXAlignment = Enum.TextXAlignment.Center
KeyExpiryLabel.Text = ""
KeyExpiryLabel.ZIndex = 100
KeyExpiryLabel.Visible = false
KeyExpiryLabel.Parent = expiryOverlay

local keyExpiryCorner = Instance.new("UICorner")
keyExpiryCorner.CornerRadius = UDim.new(0, 8)
keyExpiryCorner.Parent = KeyExpiryLabel

local keyExpiryStroke = Instance.new("UIStroke")
keyExpiryStroke.Color = Color3.fromRGB(75, 80, 100)
keyExpiryStroke.Transparency = 0.45
keyExpiryStroke.Parent = KeyExpiryLabel

local keyExpiryExpired = false

local function updateKeyExpiryIndicator()
    local remaining = timeLeft()

    if remaining == "Expired" then
        keyExpiryExpired = true
        KeyExpiryLabel.Visible = true
        KeyExpiryLabel.Text = "EXPIRED"
        KeyExpiryLabel.TextColor3 = Color3.fromRGB(255, 100, 105)
    elseif remaining == "Lifetime access" then
        keyExpiryExpired = false
        KeyExpiryLabel.Visible = true
        KeyExpiryLabel.Text = "LIFETIME"
        KeyExpiryLabel.TextColor3 = Color3.fromRGB(105, 225, 160)
    elseif remaining == "Not activated" then
        KeyExpiryLabel.Visible = keyExpiryExpired
        if keyExpiryExpired then
            KeyExpiryLabel.Text = "EXPIRED"
            KeyExpiryLabel.TextColor3 = Color3.fromRGB(255, 100, 105)
        else
            KeyExpiryLabel.Text = ""
        end
    else
        keyExpiryExpired = false
        KeyExpiryLabel.Visible = true
        KeyExpiryLabel.Text = remaining
        KeyExpiryLabel.TextColor3 = Color3.fromRGB(105, 225, 160)
    end
end

updateKeyExpiryIndicator()
task.spawn(function()
    while expiryOverlay.Parent do
        task.wait(1)
        updateKeyExpiryIndicator()
    end
end)
-- Keep the main interface hidden until a valid key is entered (or restored).
ScreenGui.Enabled = true

local Theme = {
    Background = Color3.fromRGB(12, 12, 14),
    Surface = Color3.fromRGB(22, 22, 25),
    SurfaceHover = Color3.fromRGB(35, 29, 30),
    Accent = Color3.fromRGB(245, 35, 42),
    AccentDark = Color3.fromRGB(105, 18, 24),
    Text = Color3.fromRGB(246, 242, 242),
    Muted = Color3.fromRGB(145, 139, 141),
    Green = Color3.fromRGB(89, 220, 151),
    Red = Color3.fromRGB(255, 65, 70),
}

local Main = Instance.new("Frame")
Main.Name = "Main"
Main.Size = UDim2.fromOffset(760, 720)
Main.Position = UDim2.new(0, 28, 0.5, -360)
Main.BackgroundColor3 = Theme.Background
Main.BorderSizePixel = 0
Main.Parent = ScreenGui
Main.Visible = false -- Legacy controls remain available to the preserved runtime, but the redesigned GUI is shown instead.

local panelScale = Instance.new("UIScale")
panelScale.Parent = Main
local function updatePanelScale()
    local viewport = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
    if viewport then
        panelScale.Scale = math.min(1, viewport.X / 800, viewport.Y / 760)
    end
end
updatePanelScale()

-- Keep the panel comfortably inside the viewport on smaller displays.
local function bindViewportScaling()
    local camera = workspace.CurrentCamera
    if not camera then return end
    trackConnection(camera:GetPropertyChangedSignal("ViewportSize"), updatePanelScale)
end
bindViewportScaling()

local function uiTween(object, duration, properties)
    local tween = TweenService:Create(object, TweenInfo.new(duration or 0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), properties)
    tween:Play()
    return tween
end

local mainGradient = Instance.new("UIGradient")
mainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(18, 19, 35)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(11, 14, 25)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(17, 12, 31)),
})
mainGradient.Rotation = 35
mainGradient.Parent = Main

local shadow = Instance.new("ImageLabel")
shadow.Name = "SoftShadow"
shadow.AnchorPoint = Vector2.new(0.5, 0.5)
shadow.Position = UDim2.fromScale(0.5, 0.5)
shadow.Size = UDim2.new(1, 54, 1, 54)
shadow.BackgroundTransparency = 1
shadow.Image = "rbxassetid://6014261993"
shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
shadow.ImageTransparency = 0.35
shadow.ScaleType = Enum.ScaleType.Slice
shadow.SliceCenter = Rect.new(49, 49, 450, 450)
shadow.ZIndex = 0
shadow.Parent = Main
Main.ZIndex = 1

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 16)
mainCorner.Parent = Main

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(76, 35, 38)
mainStroke.Thickness = 1.5
mainStroke.Parent = Main

-- A restrained outer accent gives the panel a cleaner, layered finish.
local outerStroke = Instance.new("UIStroke")
outerStroke.Name = "OuterAccentStroke"
outerStroke.Color = Theme.Accent
outerStroke.Thickness = 1
outerStroke.Transparency = 0.68
outerStroke.Parent = Main

local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 76)
Header.BackgroundColor3 = Color3.fromRGB(27, 18, 20)
Header.BorderSizePixel = 0
Header.Parent = Main
Header.ZIndex = 3

local headerGradient = Instance.new("UIGradient")
headerGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(85, 18, 23)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(37, 20, 22)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 22)),
})
headerGradient.Rotation = 0
headerGradient.Parent = Header

local headerCorner = Instance.new("UICorner")
headerCorner.CornerRadius = UDim.new(0, 16)
headerCorner.Parent = Header

local headerAccent = Instance.new("Frame")
headerAccent.Size = UDim2.new(1, 0, 0, 3)
headerAccent.Position = UDim2.new(0, 0, 1, -3)
headerAccent.BackgroundColor3 = Theme.Accent
local accentGradient = Instance.new("UIGradient")
accentGradient.Color = ColorSequence.new(Theme.Accent, Color3.fromRGB(255, 55, 60))
accentGradient.Parent = headerAccent
headerAccent.BorderSizePixel = 0
headerAccent.Parent = Header

local logo = Instance.new("Frame")
logo.Size = UDim2.fromOffset(46, 46)
logo.Position = UDim2.fromOffset(15, 15)
logo.BackgroundColor3 = Theme.AccentDark
logo.BorderSizePixel = 0
logo.Parent = Header
Instance.new("UICorner", logo).CornerRadius = UDim.new(0, 12)

local logoText = Instance.new("TextLabel")
logoText.Size = UDim2.fromScale(1, 1)
logoText.BackgroundTransparency = 1
logoText.Text = "X"
logoText.TextColor3 = Theme.Text
logoText.Font = Enum.Font.GothamBlack
logoText.TextSize = 25
logoText.Parent = logo

local title = Instance.new("TextLabel")
title.Name = "BrandTitle"
title.AnchorPoint = Vector2.new(0.5, 0)
title.Position = UDim2.new(0.5, 0, 0, 5)
title.Size = UDim2.new(0, 260, 0, 39)
title.BackgroundTransparency = 1
title.Text = "LUA X"
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.TextXAlignment = Enum.TextXAlignment.Center
title.TextYAlignment = Enum.TextYAlignment.Center
title.Font = Enum.Font.GothamBlack
title.TextSize = 30
title.TextStrokeColor3 = Color3.fromRGB(255, 45, 55)
title.TextStrokeTransparency = 0.48
title.Parent = Header

local titleGradient = Instance.new("UIGradient")
titleGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(255, 110, 115)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 55, 65)),
})
titleGradient.Parent = title

local titleGlow = Instance.new("UIStroke")
titleGlow.Color = Color3.fromRGB(255, 55, 65)
titleGlow.Thickness = 0.7
titleGlow.Transparency = 0.35
titleGlow.Parent = title

local subtitle = Instance.new("TextLabel")
subtitle.AnchorPoint = Vector2.new(0.5, 0)
subtitle.Position = UDim2.new(0.5, 0, 0, 45)
subtitle.Size = UDim2.new(0, 300, 0, 15)
subtitle.BackgroundTransparency = 1
subtitle.Text = "ADVANCED CONTROL PANEL  •  LUA X"
subtitle.TextColor3 = Theme.Muted
subtitle.TextXAlignment = Enum.TextXAlignment.Center
subtitle.Font = Enum.Font.GothamMedium
subtitle.TextSize = 10
subtitle.Parent = Header

local minimizeButton = Instance.new("TextButton")
minimizeButton.Name = "Minimize"
minimizeButton.Size = UDim2.fromOffset(30, 30)
minimizeButton.Position = UDim2.new(1, -43, 0, 22)
minimizeButton.BackgroundColor3 = Color3.fromRGB(55, 45, 76)
minimizeButton.Text = "—"
minimizeButton.TextColor3 = Theme.Text
minimizeButton.Font = Enum.Font.GothamBold
minimizeButton.TextSize = 16
minimizeButton.AutoButtonColor = true
minimizeButton.Parent = Header
Instance.new("UICorner", minimizeButton).CornerRadius = UDim.new(0, 9)

local statusPill = Instance.new("Frame")
statusPill.Name = "OwnerStatus"
statusPill.Size = UDim2.fromOffset(104, 25)
statusPill.Position = UDim2.new(1, -158, 0, 25)
statusPill.BackgroundColor3 = Color3.fromRGB(31, 61, 53)
statusPill.BorderSizePixel = 0
statusPill.Parent = Header
statusPill.Visible = true
Instance.new("UICorner", statusPill).CornerRadius = UDim.new(1, 0)
local statusDot = Instance.new("Frame")
statusDot.Size = UDim2.fromOffset(7, 7)
statusDot.Position = UDim2.fromOffset(10, 9)
statusDot.BackgroundColor3 = Theme.Green
statusDot.BorderSizePixel = 0
statusDot.Parent = statusPill
Instance.new("UICorner", statusDot).CornerRadius = UDim.new(1, 0)
local statusText = Instance.new("TextLabel")
statusText.Position = UDim2.fromOffset(23, 0)
statusText.Size = UDim2.new(1, -28, 1, 0)
statusText.BackgroundTransparency = 1
statusText.Text = "OWNER MODE"
statusText.TextColor3 = Theme.Green
statusText.Font = Enum.Font.GothamBold
statusText.TextSize = 8

-- Live key entitlement timer shown in the main panel header.
local keyTimer = Instance.new("TextLabel")
keyTimer.Name = "KeyTimeRemaining"
keyTimer.Position = UDim2.new(1, -245, 0, 7)
keyTimer.Size = UDim2.fromOffset(190, 16)
keyTimer.BackgroundTransparency = 1
keyTimer.Text = "KEY TIME: " .. timeLeft()
keyTimer.TextColor3 = Theme.Green
keyTimer.TextXAlignment = Enum.TextXAlignment.Right
keyTimer.Font = Enum.Font.GothamBold
keyTimer.TextSize = 10
keyTimer.Parent = Header
keyTimer.ZIndex = 5
keyTimer.Visible = true

task.spawn(function()
    while ScreenGui.Parent do
        local remaining = timeLeft()
        keyTimer.Text = "KEY TIME: " .. string.upper(remaining)

        if remaining == "Expired" then
            keyTimer.TextColor3 = Theme.Red
            ScreenGui.Enabled = false
            local redesigned = LocalPlayer:WaitForChild("PlayerGui"):FindFirstChild("OwnerControlPanel")
            if redesigned then redesigned.Enabled = false end
            gui.Enabled = true
            status.Text = "Your key has expired. Enter a new valid key."
            status.TextColor3 = C.red
            expiry.Text = "ACCESS  |  EXPIRED"
            expiry.TextColor3 = C.red
        elseif remaining == "Lifetime access" then
            keyTimer.TextColor3 = Theme.Green
        else
            keyTimer.TextColor3 = Theme.Green
        end
        task.wait(1)
    end
end)
statusText.TextXAlignment = Enum.TextXAlignment.Left
statusText.Parent = statusPill

local TabBar = Instance.new("Frame")
TabBar.Name = "TabBar"
TabBar.Position = UDim2.fromOffset(14, 91)
TabBar.Size = UDim2.new(0, 112, 1, -145)
TabBar.BackgroundTransparency = 1
TabBar.Parent = Main

local tabLayout = Instance.new("UIListLayout")
tabLayout.FillDirection = Enum.FillDirection.Vertical
tabLayout.Padding = UDim.new(0, 9)
tabLayout.SortOrder = Enum.SortOrder.LayoutOrder
tabLayout.Parent = TabBar

local navPanel = Instance.new("Frame")
navPanel.Name = "NavigationPanel"
navPanel.Position = UDim2.fromOffset(12, 88)
navPanel.Size = UDim2.new(0, 148, 1, -132)
navPanel.BackgroundColor3 = Color3.fromRGB(17, 17, 19)
navPanel.BorderSizePixel = 0
navPanel.Parent = Main
Instance.new("UICorner", navPanel).CornerRadius = UDim.new(0, 13)
TabBar.Parent = navPanel
TabBar.Position = UDim2.fromOffset(7, 12)
TabBar.Size = UDim2.new(1, -14, 1, -24)

local navCaption = Instance.new("TextLabel")
navCaption.Name = "NavCaption"
navCaption.Position = UDim2.fromOffset(8, 0)
navCaption.Size = UDim2.new(1, -16, 0, 18)
navCaption.BackgroundTransparency = 1
navCaption.Text = "NAVIGATION"
navCaption.TextColor3 = Theme.Muted
navCaption.Font = Enum.Font.GothamBold
navCaption.TextSize = 8
navCaption.TextXAlignment = Enum.TextXAlignment.Left
navCaption.Parent = navPanel
TabBar.Position = UDim2.fromOffset(7, 25)
TabBar.Size = UDim2.new(1, -14, 1, -37)

local PagesHolder = Instance.new("Frame")
PagesHolder.Name = "PagesHolder"
PagesHolder.Position = UDim2.fromOffset(178, 91)
PagesHolder.Size = UDim2.new(1, -192, 1, -145)
PagesHolder.BackgroundTransparency = 1
PagesHolder.Parent = Main

local function createPage(name)
    local page = Instance.new("ScrollingFrame")
    page.Name = name .. "Page"
    page.Size = UDim2.fromScale(1, 1)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.ScrollBarThickness = 4
    page.ScrollBarImageColor3 = Theme.Accent
    page.Visible = false
    page.Parent = PagesHolder

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 9)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = page

    local intro = Instance.new("Frame")
    intro.Name = "PageIntro"
    intro.Size = UDim2.new(1, -4, 0, 66)
    intro.BackgroundColor3 = Color3.fromRGB(22, 25, 43)
    intro.BorderSizePixel = 0
    intro.LayoutOrder = 0
    intro.Parent = page
    local introAccent = Instance.new("Frame")
    introAccent.Name = "AccentRail"
    introAccent.Size = UDim2.new(0, 3, 1, -20)
    introAccent.Position = UDim2.fromOffset(0, 10)
    introAccent.BackgroundColor3 = Theme.Accent
    introAccent.BorderSizePixel = 0
    introAccent.Parent = intro
    Instance.new("UICorner", introAccent).CornerRadius = UDim.new(1, 0)
    Instance.new("UICorner", intro).CornerRadius = UDim.new(0, 12)
    local introStroke = Instance.new("UIStroke")
    introStroke.Color = Color3.fromRGB(74, 62, 119)
    introStroke.Transparency = 0.35
    introStroke.Parent = intro
    local introTitle = Instance.new("TextLabel")
    introTitle.Position = UDim2.fromOffset(15, 10)
    introTitle.Size = UDim2.new(1, -30, 0, 23)
    introTitle.BackgroundTransparency = 1
    introTitle.Text = string.upper(name) .. " CONTROL"
    introTitle.TextColor3 = Theme.Text
    introTitle.Font = Enum.Font.GothamBold
    introTitle.TextSize = 15
    introTitle.TextXAlignment = Enum.TextXAlignment.Left
    introTitle.Parent = intro
    local introSub = Instance.new("TextLabel")
    introSub.Position = UDim2.fromOffset(15, 34)
    introSub.Size = UDim2.new(1, -30, 0, 18)
    introSub.BackgroundTransparency = 1
    introSub.Text = "Configure your owner tools and live settings"
    introSub.TextColor3 = Theme.Muted
    introSub.Font = Enum.Font.Gotham
    introSub.TextSize = 10
    introSub.TextXAlignment = Enum.TextXAlignment.Left
    introSub.Parent = intro

    return page
end

local CombatPage = createPage("Combat")
local PlayersPage = createPage("Players")
local VisualsPage = createPage("Visuals")
local SettingsPage = createPage("Settings")
local UIPage = createPage("UI")
local Content = CombatPage

local function createTab(name, order, page)
    local button = Instance.new("TextButton")
    button.Name = name .. "Tab"
    button.LayoutOrder = order
    button.Size = UDim2.new(1, 0, 0, 43)
    button.BackgroundColor3 = Theme.Surface
    button.BorderSizePixel = 0
    local tabGlyphs = {Combat = "✦", Players = "◈", Visuals = "◎", Settings = "⚙", UI = "◉"}
    button.Text = "   " .. (tabGlyphs[name] or "•") .. "    " .. string.upper(name)
    button.TextXAlignment = Enum.TextXAlignment.Left
    button.TextColor3 = Theme.Muted
    button.Font = Enum.Font.GothamSemibold
    button.TextSize = 10
    button.AutoButtonColor = false
    button.Parent = TabBar
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 9)
    local activeRail = Instance.new("Frame")
    activeRail.Name = "ActiveRail"
    activeRail.Size = UDim2.new(0, 3, 0, 0)
    activeRail.Position = UDim2.new(0, 0, 0.5, 0)
    activeRail.BackgroundColor3 = Theme.Text
    activeRail.BorderSizePixel = 0
    activeRail.Parent = button
    Instance.new("UICorner", activeRail).CornerRadius = UDim.new(1, 0)
    local tabStroke = Instance.new("UIStroke")
    tabStroke.Color = Color3.fromRGB(43, 47, 64)
    tabStroke.Thickness = 1
    tabStroke.Parent = button
    trackConnection(button.MouseButton1Click, function()
        for _, child in ipairs(PagesHolder:GetChildren()) do
            if child:IsA("ScrollingFrame") then child.Visible = false end
        end
        page.Visible = true
        for _, tab in ipairs(TabBar:GetChildren()) do
            if tab:IsA("TextButton") then
                local selected = tab == button
                uiTween(tab, 0.16, {BackgroundColor3 = selected and Theme.AccentDark or Theme.Surface})
                tab.TextColor3 = selected and Theme.Text or Theme.Muted
                local rail = tab:FindFirstChild("ActiveRail")
                if rail then uiTween(rail, 0.16, {Size = UDim2.new(0, 3, selected and 0.58 or 0, 0)}) end
                local stroke = tab:FindFirstChildOfClass("UIStroke")
                if stroke then uiTween(stroke, 0.16, {Color = selected and Theme.Accent or Color3.fromRGB(43, 47, 64)}) end
            end
        end
    end)
    trackConnection(button.MouseEnter, function()
        if page.Visible then return end
        uiTween(button, 0.14, {BackgroundColor3 = Theme.SurfaceHover})
    end)
    trackConnection(button.MouseLeave, function()
        if page.Visible then return end
        uiTween(button, 0.14, {BackgroundColor3 = Theme.Surface})
    end)
    return button
end

createTab("Combat", 1, CombatPage)
createTab("Players", 2, PlayersPage)
createTab("Visuals", 3, VisualsPage)
createTab("Settings", 4, SettingsPage)
createTab("UI", 5, UIPage)
CombatPage.Visible = true
local firstTab = TabBar:FindFirstChild("CombatTab")
if firstTab then
    firstTab.BackgroundColor3 = Theme.AccentDark
    firstTab.TextColor3 = Theme.Text
    local stroke = firstTab:FindFirstChildOfClass("UIStroke")
    if stroke then stroke.Color = Theme.Accent end
    local rail = firstTab:FindFirstChild("ActiveRail")
    if rail then rail.Size = UDim2.new(0, 3, 0.58, 0) end
end

-- Persistent footer gives quick feedback without taking space from the pages.
local footer = Instance.new("Frame")
footer.Name = "StatusFooter"
footer.Position = UDim2.new(0, 174, 1, -39)
footer.Size = UDim2.new(1, -190, 0, 25)
footer.BackgroundColor3 = Color3.fromRGB(17, 19, 30)
footer.BorderSizePixel = 0
footer.Parent = Main
Instance.new("UICorner", footer).CornerRadius = UDim.new(0, 8)
local footerDot = Instance.new("Frame")
footerDot.Size = UDim2.fromOffset(7, 7)
footerDot.Position = UDim2.fromOffset(10, 9)
footerDot.BackgroundColor3 = Theme.Green
footerDot.BorderSizePixel = 0
footerDot.Parent = footer
Instance.new("UICorner", footerDot).CornerRadius = UDim.new(1, 0)
local footerText = Instance.new("TextLabel")
footerText.Name = "StatusText"
footerText.Position = UDim2.fromOffset(24, 0)
footerText.Size = UDim2.new(1, -32, 1, 0)
footerText.BackgroundTransparency = 1
footerText.Text = "LUA X  •  READY"
footerText.TextColor3 = Theme.Muted
footerText.Font = Enum.Font.GothamMedium
footerText.TextSize = 9
footerText.TextXAlignment = Enum.TextXAlignment.Left
footerText.Parent = footer

local function makeSection(label, order, parent)
    parent = parent or Content
    local section = Instance.new("TextLabel")
    section.Name = label:gsub("%W", "") .. "Section"
    section.Size = UDim2.new(1, 0, 0, 17)
    section.BackgroundTransparency = 1
    section.LayoutOrder = order
    section.Text = label
    section.TextColor3 = Theme.Muted
    section.TextXAlignment = Enum.TextXAlignment.Left
    section.Font = Enum.Font.GothamBold
    section.TextSize = 10
    section.Parent = parent
    return section
end

local function makeDropdown(label, order, parent)
    parent = parent or Content
    local group = Instance.new("Frame")
    group.Name = label:gsub("%W", "") .. "Dropdown"
    group.Size = UDim2.new(1, 0, 0, 43)
    group.AutomaticSize = Enum.AutomaticSize.Y
    group.LayoutOrder = order
    group.BackgroundColor3 = Theme.Surface
    group.BorderSizePixel = 0
    group.Parent = parent
    Instance.new("UICorner", group).CornerRadius = UDim.new(0, 11)
    local groupStroke = Instance.new("UIStroke")
    groupStroke.Color = Color3.fromRGB(54, 59, 82)
    groupStroke.Thickness = 1
    groupStroke.Parent = group

    local layout = Instance.new("UIListLayout")
    layout.FillDirection = Enum.FillDirection.Vertical
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Padding = UDim.new(0, 7)
    layout.Parent = group

    local header = Instance.new("TextButton")
    header.Name = "DropdownHeader"
    header.Size = UDim2.new(1, 0, 0, 43)
    header.LayoutOrder = 1
    header.BackgroundColor3 = Color3.fromRGB(25, 29, 47)
    header.BorderSizePixel = 0
    header.Text = ""
    header.AutoButtonColor = false
    header.Parent = group
    Instance.new("UICorner", header).CornerRadius = UDim.new(0, 10)

    local titleLabel = Instance.new("TextLabel")
    titleLabel.Position = UDim2.fromOffset(14, 0)
    titleLabel.Size = UDim2.new(1, -55, 1, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = label
    titleLabel.TextColor3 = Theme.Text
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 13
    titleLabel.Parent = header

    local arrow = Instance.new("TextLabel")
    arrow.Name = "Arrow"
    arrow.Size = UDim2.fromOffset(34, 43)
    arrow.Position = UDim2.new(1, -40, 0, 0)
    arrow.BackgroundTransparency = 1
    arrow.Text = "▼"
    arrow.TextColor3 = Theme.Accent
    arrow.Font = Enum.Font.GothamBold
    arrow.TextSize = 12
    arrow.Parent = header

    local body = Instance.new("Frame")
    body.Name = "DropdownContent"
    body.Size = UDim2.new(1, -12, 0, 0)
    body.AutomaticSize = Enum.AutomaticSize.Y
    body.Position = UDim2.fromOffset(6, 0)
    body.LayoutOrder = 2
    body.BackgroundTransparency = 1
    body.Visible = false
    body.Parent = group

    local bodyLayout = Instance.new("UIListLayout")
    bodyLayout.FillDirection = Enum.FillDirection.Vertical
    bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder
    bodyLayout.Padding = UDim.new(0, 7)
    bodyLayout.Parent = body

    local bodyPadding = Instance.new("UIPadding")
    bodyPadding.PaddingBottom = UDim.new(0, 7)
    bodyPadding.Parent = body

    local opened = false
    trackConnection(header.MouseButton1Click, function()
        opened = not opened
        body.Visible = opened
        arrow.Text = opened and "▲" or "▼"
        groupStroke.Color = opened and Theme.AccentDark or Color3.fromRGB(54, 59, 82)
    end)
    trackConnection(header.MouseEnter, function() header.BackgroundColor3 = Theme.SurfaceHover end)
    trackConnection(header.MouseLeave, function() header.BackgroundColor3 = Color3.fromRGB(25, 29, 47) end)
    return body
end

local function makeButton(label, order, parent)
    parent = parent or Content
    local button = Instance.new("TextButton")
    button.Name = label:gsub("%W", "") .. "Button"
    button.Size = UDim2.new(1, 0, 0, 43)
    button.LayoutOrder = order
    button.BackgroundColor3 = Theme.Surface
    button.BorderSizePixel = 0
    button.Text = ""
    button.AutoButtonColor = false
    button.Parent = parent
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 11)
    local buttonGradient = Instance.new("UIGradient")
    buttonGradient.Color = ColorSequence.new(Color3.fromRGB(25, 29, 47), Color3.fromRGB(18, 22, 36))
    buttonGradient.Rotation = 90
    buttonGradient.Parent = button

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(43, 47, 64)
    stroke.Thickness = 1
    stroke.Parent = button

    local name = Instance.new("TextLabel")
    name.Name = "ButtonLabel"
    name.Position = UDim2.fromOffset(14, 0)
    name.Size = UDim2.new(1, -100, 1, 0)
    name.BackgroundTransparency = 1
    name.Text = label
    name.TextColor3 = Theme.Text
    name.TextXAlignment = Enum.TextXAlignment.Left
    name.Font = Enum.Font.GothamSemibold
    name.TextSize = 13
    name.Parent = button

    local pill = Instance.new("Frame")
    pill.Name = "StatePill"
    pill.Size = UDim2.fromOffset(61, 25)
    pill.Position = UDim2.new(1, -73, 0.5, -12)
    pill.BackgroundColor3 = Color3.fromRGB(48, 52, 67)
    pill.BorderSizePixel = 0
    pill.Parent = button
    Instance.new("UICorner", pill).CornerRadius = UDim.new(1, 0)

    local state = Instance.new("TextLabel")
    state.Name = "StateText"
    state.Size = UDim2.fromScale(1, 1)
    state.BackgroundTransparency = 1
    state.Text = "OFF"
    state.TextColor3 = Theme.Muted
    state.Font = Enum.Font.GothamBold
    state.TextSize = 10
    state.Parent = pill

    trackConnection(button.MouseEnter, function()
        uiTween(button, 0.14, {BackgroundColor3 = Theme.SurfaceHover})
        uiTween(stroke, 0.14, {Color = Theme.AccentDark})
    end)
    trackConnection(button.MouseLeave, function()
        uiTween(button, 0.14, {BackgroundColor3 = Theme.Surface})
        uiTween(stroke, 0.14, {Color = Color3.fromRGB(43, 47, 64)})
    end)

    return button
end

local function refreshToggle(button, label, enabled)
    local pill = button:FindFirstChild("StatePill")
    local state = pill and pill:FindFirstChild("StateText")
    if state then
        state.Text = enabled and "ON" or "OFF"
        state.TextColor3 = enabled and Theme.Green or Theme.Muted
        pill.BackgroundColor3 = enabled
            and Color3.fromRGB(35, 75, 65)
            or Color3.fromRGB(48, 52, 67)
    end
    local stroke = button:FindFirstChildOfClass("UIStroke")
    if stroke then
        stroke.Color = enabled and Theme.AccentDark or Color3.fromRGB(43, 47, 64)
    end
end

local function makeSlider(label, minValue, maxValue, initialValue, order, onChanged, parent)
    parent = parent or Content
    local row = Instance.new("Frame")
    row.Name = label:gsub("%W", "") .. "SliderRow"
    row.Size = UDim2.new(1, 0, 0, 58)
    row.LayoutOrder = order
    row.BackgroundColor3 = Theme.Surface
    row.BorderSizePixel = 0
    row.Parent = parent
    Instance.new("UICorner", row).CornerRadius = UDim.new(0, 11)
    local rowGradient = Instance.new("UIGradient")
    rowGradient.Color = ColorSequence.new(Color3.fromRGB(25, 29, 47), Color3.fromRGB(17, 21, 35))
    rowGradient.Rotation = 90
    rowGradient.Parent = row

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(43, 47, 64)
    stroke.Thickness = 1
    stroke.Parent = row

    local caption = Instance.new("TextLabel")
    caption.Position = UDim2.fromOffset(14, 5)
    caption.Size = UDim2.new(1, -90, 0, 20)
    caption.BackgroundTransparency = 1
    caption.Text = label
    caption.TextColor3 = Theme.Text
    caption.TextXAlignment = Enum.TextXAlignment.Left
    caption.Font = Enum.Font.GothamSemibold
    caption.TextSize = 12
    caption.Parent = row

    local valueLabel = Instance.new("TextLabel")
    valueLabel.Name = "Value"
    valueLabel.Position = UDim2.new(1, -65, 0, 5)
    valueLabel.Size = UDim2.fromOffset(51, 20)
    valueLabel.BackgroundTransparency = 1
    valueLabel.Text = tostring(initialValue)
    valueLabel.TextColor3 = Theme.Text
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    valueLabel.Font = Enum.Font.GothamBold
    valueLabel.TextSize = 12
    valueLabel.Parent = row

    local track = Instance.new("Frame")
    track.Name = "Track"
    track.Position = UDim2.new(0, 14, 0, 37)
    track.Size = UDim2.new(1, -28, 0, 6)
    track.BackgroundColor3 = Color3.fromRGB(52, 55, 72)
    track.BorderSizePixel = 0
    track.Parent = row
    Instance.new("UICorner", track).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Name = "Fill"
    fill.Size = UDim2.new((initialValue - minValue) / (maxValue - minValue), 0, 1, 0)
    fill.BackgroundColor3 = Theme.Accent
    fill.BorderSizePixel = 0
    fill.Parent = track
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Name = "Knob"
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    knob.Position = UDim2.new((initialValue - minValue) / (maxValue - minValue), 0, 0.5, 0)
    knob.Size = UDim2.fromOffset(14, 14)
    knob.BackgroundColor3 = Theme.Text
    knob.BorderSizePixel = 0
    knob.Parent = track
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)
    local knobStroke = Instance.new("UIStroke")
    knobStroke.Color = Theme.Accent
    knobStroke.Thickness = 2
    knobStroke.Parent = knob

    local currentValue = initialValue
    local dragging = false

    local function setValueFromX(x)
        local width = math.max(track.AbsoluteSize.X, 1)
        local alpha = math.clamp((x - track.AbsolutePosition.X) / width, 0, 1)
        currentValue = math.floor(minValue + (maxValue - minValue) * alpha + 0.5)
        local shownAlpha = (currentValue - minValue) / (maxValue - minValue)
        fill.Size = UDim2.new(shownAlpha, 0, 1, 0)
        knob.Position = UDim2.new(shownAlpha, 0, 0.5, 0)
        valueLabel.Text = tostring(currentValue)
        onChanged(currentValue)
    end

    trackConnection(track.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setValueFromX(input.Position.X)
        end
    end)

    trackConnection(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            setValueFromX(input.Position.X)
        end
    end)

    trackConnection(UserInputService.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    return row
end

-- Drag the panel from its header.
do
    local dragging = false
    local dragStart
    local startPosition

    trackConnection(Header.InputBegan, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPosition = Main.Position
        end
    end)

    trackConnection(UserInputService.InputChanged, function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
            or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            Main.Position = UDim2.new(
                startPosition.X.Scale, startPosition.X.Offset + delta.X,
                startPosition.Y.Scale, startPosition.Y.Offset + delta.Y
            )
        end
    end)

    trackConnection(UserInputService.InputEnded, function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1
            or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

local footer = Instance.new("TextLabel")
footer.Name = "Footer"
footer.Size = UDim2.new(1, -34, 0, 25)
footer.Position = UDim2.new(0, 17, 1, -35)
footer.BackgroundTransparency = 1
footer.Text = "RIGHT SHIFT  •  TOGGLE MENU     /     LUA X  •  OWNER BUILD"
footer.TextColor3 = Theme.Muted
footer.Font = Enum.Font.GothamMedium
footer.TextSize = 9
footer.Parent = Main

local function updateFooterTelemetry()
    footer.Text = string.format(
        "RIGHT SHIFT  •  TOGGLE MENU     /     %d PLAYERS IN SERVER     /     OWNER BUILD",
        #Players:GetPlayers()
    )
end
updateFooterTelemetry()
trackConnection(Players.PlayerAdded, updateFooterTelemetry)
trackConnection(Players.PlayerRemoving, updateFooterTelemetry)

for _, navigationButton in ipairs(TabBar:GetChildren()) do
    if navigationButton:IsA("TextButton") then
        trackConnection(navigationButton.MouseEnter, function()
            if navigationButton.BackgroundColor3 ~= Theme.AccentDark then
                navigationButton.BackgroundColor3 = Theme.SurfaceHover
            end
        end)
        trackConnection(navigationButton.MouseLeave, function()
            if navigationButton.BackgroundColor3 == Theme.SurfaceHover then
                navigationButton.BackgroundColor3 = Theme.Surface
            end
        end)
    end
end

local expanded = true
trackConnection(minimizeButton.MouseButton1Click, function()
    expanded = not expanded
    TabBar.Visible = expanded
    navPanel.Visible = expanded
    PagesHolder.Visible = expanded
    footer.Visible = expanded
    Main.Size = expanded and UDim2.fromOffset(760, 720) or UDim2.fromOffset(760, 76)
    minimizeButton.Text = expanded and "—" or "+"
end)

--========================================================
-- TARGET SELECTION
--========================================================

local function isValidTarget(player)
    if player == LocalPlayer then
        return false
    end

    if Settings.TeamCheck
        and LocalPlayer.Team ~= nil
        and player.Team == LocalPlayer.Team then
        return false
    end

    local character = player.Character
    if not character then
        return false
    end

    local humanoid = character:FindFirstChildOfClass("Humanoid")
    local root = character:FindFirstChild("HumanoidRootPart")

    return humanoid ~= nil
        and humanoid.Health > 0
        and root ~= nil
end

local function isTargetVisible(player)
    local character = player and player.Character
    if not character then
        return false
    end

    local targetPart = character:FindFirstChild("Head")
        or character:FindFirstChild("HumanoidRootPart")
    if not targetPart then
        return false
    end

    Camera = workspace.CurrentCamera
    if not Camera then
        return false
    end

    local origin = Camera.CFrame.Position
    local direction = targetPart.Position - origin

    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = {
        LocalPlayer.Character,
    }
    params.IgnoreWater = true

    local result = workspace:Raycast(origin, direction, params)
    return result ~= nil and result.Instance:IsDescendantOf(character)
end

local function getClosestTarget(requireInFOV, useMouseCursor)
    Camera = workspace.CurrentCamera
    if not Camera then
        return nil
    end

    local center = useMouseCursor and UserInputService:GetMouseLocation() or (Camera.ViewportSize / 2)
    local localCharacter = LocalPlayer.Character
    local localRoot = localCharacter and localCharacter:FindFirstChild("HumanoidRootPart")
    if not localRoot then
        return nil
    end

    local bestTarget = nil
    local bestDistance = Settings.AimFOV

    for _, player in ipairs(Players:GetPlayers()) do
        if isValidTarget(player)
            and (not Settings.VisibleOnly or isTargetVisible(player)) then
            local root = player.Character:FindFirstChild("HumanoidRootPart")
            local worldDistance = (root.Position - localRoot.Position).Magnitude
            local withinReach = worldDistance <= Settings.AimMaxDistance
            local screenPoint, onScreen = Camera:WorldToViewportPoint(root.Position)

            if withinReach and onScreen and screenPoint.Z > 0 then
                local distance = (
                    Vector2.new(screenPoint.X, screenPoint.Y) - center
                ).Magnitude

                if (not requireInFOV or distance <= Settings.AimFOV)
                    and distance < bestDistance then
                    bestDistance = distance
                    bestTarget = player
                end
            end
        end
    end

    return bestTarget
end

--========================================================
-- ESP
--========================================================

local BONE_LINKS = {
    {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
    {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"}, {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
    {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"}, {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
    -- R6 fallback links
    {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"},
    {"Torso", "Left Leg"}, {"Torso", "Right Leg"},
}

local function destroyESPObjects(player)
    local data = espByPlayer[player]
    if not data then return end
    for _, object in ipairs(data.Objects) do
        if object and object.Parent then object:Destroy() end
    end
    espByPlayer[player] = nil
end

local function removeESP(player)
    destroyESPObjects(player)
end

local function addBoneBeam(character, partA, partB, objects)
    if not partA or not partB then return end
    local attachmentA = Instance.new("Attachment")
    attachmentA.Name = "OwnerESP_BoneA"
    attachmentA.Parent = partA
    local attachmentB = Instance.new("Attachment")
    attachmentB.Name = "OwnerESP_BoneB"
    attachmentB.Parent = partB

    local beam = Instance.new("Beam")
    beam.Name = "OwnerESP_Bone"
    beam.Attachment0 = attachmentA
    beam.Attachment1 = attachmentB
    beam.FaceCamera = true
    beam.Width0 = 0.035
    beam.Width1 = 0.035
    beam.LightEmission = 0.8
    beam.Color = ColorSequence.new(Color3.fromRGB(90, 220, 255))
    beam.Transparency = NumberSequence.new(0.05)
    beam.Parent = character
    table.insert(objects, attachmentA)
    table.insert(objects, attachmentB)
    table.insert(objects, beam)
end

local function createESP(player)
    if player == LocalPlayer then return end
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not character or not humanoid or humanoid.Health <= 0 or not root then return end

    local highlight = Instance.new("Highlight")
    highlight.Name = "OwnerESPChams"
    highlight.Adornee = character
    local teamColor = (Settings.ESPTeamColor and player.Team and player.Team.TeamColor.Color) or Theme.Accent
    highlight.FillColor = teamColor
    highlight.OutlineColor = Color3.fromRGB(255, 245, 245)
    highlight.FillTransparency = 0.72
    highlight.OutlineTransparency = 0.08
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Enabled = Settings.ESPChams
    highlight.Parent = character

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "OwnerESPInfo"
    billboard.Adornee = root
    billboard.Size = UDim2.fromOffset(210, 34)
    billboard.StudsOffset = Vector3.new(0, 3.6, 0)
    billboard.AlwaysOnTop = true
    billboard.Enabled = Settings.ESPName or Settings.ESPDistance
    billboard.Parent = ScreenGui

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Name = "InfoText"
    nameLabel.Size = UDim2.fromScale(1, 1)
    nameLabel.BackgroundTransparency = 1
    nameLabel.TextColor3 = Color3.fromRGB(245, 248, 255)
    nameLabel.TextStrokeTransparency = 0.2
    nameLabel.Font = Enum.Font.GothamBold
    nameLabel.TextSize = 13
    nameLabel.Parent = billboard

    local healthBack = Instance.new("Frame")
    healthBack.Name = "HealthBack"
    healthBack.AnchorPoint = Vector2.new(0.5, 0)
    healthBack.Position = UDim2.new(0.5, 0, 1, 2)
    healthBack.Size = UDim2.new(0.78, 0, 0, 4)
    healthBack.BackgroundColor3 = Color3.fromRGB(35, 35, 38)
    healthBack.BorderSizePixel = 0
    healthBack.Visible = Settings.ESPHealth
    healthBack.Parent = billboard
    Instance.new("UICorner", healthBack).CornerRadius = UDim.new(1, 0)

    local healthFill = Instance.new("Frame")
    healthFill.Name = "HealthFill"
    healthFill.Size = UDim2.fromScale(1, 1)
    healthFill.BackgroundColor3 = Color3.fromRGB(90, 220, 125)
    healthFill.BorderSizePixel = 0
    healthFill.Parent = healthBack
    Instance.new("UICorner", healthFill).CornerRadius = UDim.new(1, 0)

    local box = Instance.new("BoxHandleAdornment")
    box.Name = "OwnerESPBox"
    box.Adornee = root
    box.Size = Vector3.new(4.2, 6.2, 2.2)
    box.Color3 = teamColor
    box.Transparency = 0.22
    box.AlwaysOnTop = true
    box.ZIndex = 5
    box.Visible = Settings.ESPBox
    box.Parent = root

    local objects = {highlight, billboard, nameLabel, healthBack, healthFill, box}
    for _, link in ipairs(BONE_LINKS) do
        addBoneBeam(character, character:FindFirstChild(link[1]), character:FindFirstChild(link[2]), objects)
    end

    espByPlayer[player] = {Objects = objects, Character = character, Highlight = highlight,
        Billboard = billboard, NameLabel = nameLabel, HealthBack = healthBack,
        HealthFill = healthFill, Box = box}
end

local function updateESP()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            if Settings.ESP then
                local currentCharacter = player.Character
                local existing = espByPlayer[player]
                if existing and existing.Character ~= currentCharacter then
                    destroyESPObjects(player)
                    existing = nil
                end
                if not existing then
                    createESP(player)
                    existing = espByPlayer[player]
                end

                local character = currentCharacter
                local root = character and character:FindFirstChild("HumanoidRootPart")
                if existing and root then
                    local distance = (Camera.CFrame.Position - root.Position).Magnitude
                    local pieces = {}
                    if Settings.ESPName then table.insert(pieces, player.DisplayName) end
                    if Settings.ESPDistance then table.insert(pieces, tostring(math.floor(distance)) .. " studs") end
                    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
                    if Settings.ESPTeamColor and player.Team then
                        local teamColor = player.Team.TeamColor.Color
                        existing.Highlight.FillColor = teamColor
                        existing.Box.Color3 = teamColor
                    else
                        existing.Highlight.FillColor = Theme.Accent
                        existing.Box.Color3 = Theme.Accent
                    end
                    if Settings.ESPHealth and humanoid then
                        local ratio = math.clamp(humanoid.Health / math.max(humanoid.MaxHealth, 1), 0, 1)
                        existing.HealthBack.Visible = true
                        existing.HealthFill.Size = UDim2.fromScale(ratio, 1)
                        existing.HealthFill.BackgroundColor3 = ratio > 0.6 and Color3.fromRGB(85, 220, 125) or (ratio > 0.3 and Color3.fromRGB(255, 190, 65) or Color3.fromRGB(255, 65, 70))
                    else
                        existing.HealthBack.Visible = false
                    end
                    if humanoid and Settings.ESPHealth then
                        table.insert(pieces, string.format("%d/%d HP", math.floor(humanoid.Health), math.floor(humanoid.MaxHealth)))
                    end
                    existing.NameLabel.Text = table.concat(pieces, "  •  ")
                    existing.Billboard.Enabled = #pieces > 0
                    existing.Highlight.Enabled = Settings.ESPChams
                    existing.Box.Visible = Settings.ESPBox
                    -- Bones are beams parented to the target's body parts. Hide/show them together.
                    for _, object in ipairs(existing.Objects) do
                        if object:IsA("Beam") then object.Enabled = Settings.ESPBones end
                    end
                end
            else
                removeESP(player)
            end
        end
    end
end

--========================================================
-- FLY
--========================================================

local function stopFly()
    flying = false

    if flyConnection then
        flyConnection:Disconnect()
        flyConnection = nil
    end

    if flyVelocity then
        flyVelocity:Destroy()
        flyVelocity = nil
    end

    if flyAttachment then
        flyAttachment:Destroy()
        flyAttachment = nil
    end

    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if humanoid then
        humanoid.PlatformStand = false
        humanoid.AutoRotate = true
        humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
    end
end

local function startFly()
    stopFly()

    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")

    if not root or not humanoid then
        return
    end

    flying = true
    humanoid.PlatformStand = true
    humanoid.AutoRotate = false

    flyAttachment = Instance.new("Attachment")
    flyAttachment.Name = "OwnerFlyAttachment"
    flyAttachment.Parent = root

    flyVelocity = Instance.new("LinearVelocity")
    flyVelocity.Name = "OwnerFlyVelocity"
    flyVelocity.Attachment0 = flyAttachment
    flyVelocity.RelativeTo = Enum.ActuatorRelativeTo.World
    flyVelocity.VelocityConstraintMode = Enum.VelocityConstraintMode.Vector
    flyVelocity.MaxForce = 1000000
    flyVelocity.VectorVelocity = Vector3.zero
    flyVelocity.Parent = root

    flyConnection = trackConnection(RunService.RenderStepped, function()
        if ScriptUnloaded then return end
        if not flying or not root.Parent then
            stopFly()
            return
        end

        Camera = workspace.CurrentCamera
        if not Camera then
            return
        end

        local direction = Vector3.zero
        local look = Camera.CFrame.LookVector
        local right = Camera.CFrame.RightVector

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then
            direction += look
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then
            direction -= look
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then
            direction += right
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then
            direction -= right
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            direction += Vector3.yAxis
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
            direction -= Vector3.yAxis
        end

        if direction.Magnitude > 0 then
            direction = direction.Unit
        end

        flyVelocity.VectorVelocity = direction * Settings.FlySpeed
    end)
end

--========================================================
-- TAB CONTROLS
--========================================================

-- COMBAT TAB
local aimSettings = makeDropdown("AIM ASSIST", 1, CombatPage)
local aimButton = makeButton("Aim Assist", 1, aimSettings)
local aimInputButton = makeButton("Aim Input: Right Mouse", 2, aimSettings)
local aimModeButton = makeButton("Aim Mode: CamLock", 3, aimSettings)
local visibleOnlyButton = makeButton("Visible Only", 4, aimSettings)
local teamButton = makeButton("Team Check", 5, aimSettings)
makeSlider("FOV Circle Size", 50, 800, Settings.AimFOV, 6, function(value)
    Settings.AimFOV = value
end, aimSettings)
makeSlider("Aim Assist Max Reach (studs)", 50, 2000, Settings.AimMaxDistance, 7, function(value)
    Settings.AimMaxDistance = value
end, aimSettings)
makeSlider("Aim Smoothness", 1, 50, math.floor(Settings.AimSmoothness * 100), 8, function(value)
    Settings.AimSmoothness = value / 100
end, aimSettings)

-- PLAYERS TAB: each feature has its own expandable settings panel.
local flightSettings = makeDropdown("FLIGHT", 1, PlayersPage)
local flyButton = makeButton("Flight", 1, flightSettings)
makeSlider("Fly Speed", 16, 250, Settings.FlySpeed, 2, function(value)
    Settings.FlySpeed = value
end, flightSettings)

local noClipSettings = makeDropdown("NO CLIP", 2, PlayersPage)
local noClipButton = makeButton("No Clip", 1, noClipSettings)

local playerSpeedSettings = makeDropdown("PLAYER SPEED", 3, PlayersPage)
local playerSpeedButton = makeButton("CFrame Player Speed", 1, playerSpeedSettings)
makeSlider("CFrame Speed", 1, 150, Settings.PlayerSpeed, 2, function(value)
    Settings.PlayerSpeed = value
end, playerSpeedSettings)

local spinSettings = makeDropdown("SPIN", 5, PlayersPage)
local spinButton = makeButton("Visual Spin", 1, spinSettings)
makeSlider("Spin Speed", 0, 500, Settings.SpinSpeed, 2, function(value)
    Settings.SpinSpeed = math.clamp(value, 0, 500)
end, spinSettings)

local jumpSettings = makeDropdown("JUMP POWER", 4, PlayersPage)
makeSlider("Jump Power", 0, 150, Settings.JumpPower, 1, function(value)
    Settings.JumpPower = value
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = value
    end
end, jumpSettings)

-- VISUALS TAB
local playerVisualSettings = makeDropdown("PLAYER ESP", 1, VisualsPage)
local espButton = makeButton("Player ESP", 1, playerVisualSettings)
local espNameButton = makeButton("Player Names", 2, playerVisualSettings)
local espDistanceButton = makeButton("Distance", 3, playerVisualSettings)
local espBoxButton = makeButton("Box ESP", 4, playerVisualSettings)
local espBonesButton = makeButton("Skeleton / Bones", 5, playerVisualSettings)
local espChamsButton = makeButton("Chams / Highlight", 6, playerVisualSettings)
local espHealthButton = makeButton("Health Bar / HP", 7, playerVisualSettings)
local espTeamColorButton = makeButton("Team Colors", 8, playerVisualSettings)

local cameraSettings = makeDropdown("CAMERA", 2, VisualsPage)
makeSlider("Camera FOV", 40, 120, math.clamp(Settings.CameraFOV, 40, 120), 1, function(value)
    Settings.CameraFOV = value
    Camera = workspace.CurrentCamera
    if Camera then Camera.FieldOfView = value end
end, cameraSettings)

--========================================================
-- UI THEME TAB
-- Presets and custom HEX colors apply to the main control panel.
--========================================================
local originalAccent = Theme.Accent
local originalAccentDark = Theme.AccentDark

local function colorsMatch(a, b)
    return a == b
end

local function applyThemeColor(newAccent)
    if typeof(newAccent) ~= "Color3" then return false end

    local oldAccent = Theme.Accent
    local oldAccentDark = Theme.AccentDark
    local newAccentDark = newAccent:Lerp(Color3.new(0, 0, 0), 0.62)

    Theme.Accent = newAccent
    Theme.AccentDark = newAccentDark

    -- Recolor existing UI elements that were using the previous accent.
    for _, object in ipairs(Main:GetDescendants()) do
        if object:IsA("GuiObject") then
            if colorsMatch(object.BackgroundColor3, oldAccent) then
                object.BackgroundColor3 = newAccent
            elseif colorsMatch(object.BackgroundColor3, oldAccentDark) then
                object.BackgroundColor3 = newAccentDark
            end
        end

        if object:IsA("TextLabel") or object:IsA("TextButton") or object:IsA("TextBox") then
            if colorsMatch(object.TextColor3, oldAccent) then
                object.TextColor3 = newAccent
            end
        end

        if object:IsA("UIStroke") then
            if colorsMatch(object.Color, oldAccent) then
                object.Color = newAccent
            elseif colorsMatch(object.Color, oldAccentDark) then
                object.Color = newAccentDark
            end
        elseif object:IsA("UIGradient") then
            local points = {}
            for _, point in ipairs(object.Color.Keypoints) do
                local color = point.Value
                if colorsMatch(color, oldAccent) then
                    color = newAccent
                elseif colorsMatch(color, oldAccentDark) then
                    color = newAccentDark
                end
                table.insert(points, ColorSequenceKeypoint.new(point.Time, color))
            end
            object.Color = ColorSequence.new(points)
        end

        if object:IsA("ScrollingFrame") and object.ScrollBarImageColor3 == oldAccent then
            object.ScrollBarImageColor3 = newAccent
        end
    end

    -- Refresh the selected navigation tab and controls that are accent-driven.
    for _, tab in ipairs(TabBar:GetChildren()) do
        if tab:IsA("TextButton") then
            local stroke = tab:FindFirstChildOfClass("UIStroke")
            if tab.BackgroundColor3 == oldAccentDark then
                tab.BackgroundColor3 = newAccentDark
            end
            if stroke and stroke.Color == oldAccent then
                stroke.Color = newAccent
            end
        end
    end

    return true
end

local themeStatus

local function makeThemeChoice(label, color, order)
    local choice = Instance.new("TextButton")
    choice.Name = label:gsub("%W", "") .. "ThemeChoice"
    choice.Size = UDim2.new(1, 0, 0, 43)
    choice.LayoutOrder = order
    choice.BackgroundColor3 = Theme.Surface
    choice.BorderSizePixel = 0
    choice.AutoButtonColor = false
    choice.Text = ""
    choice.Parent = UIPage
    Instance.new("UICorner", choice).CornerRadius = UDim.new(0, 10)

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(43, 47, 64)
    stroke.Thickness = 1
    stroke.Parent = choice

    local title = Instance.new("TextLabel")
    title.BackgroundTransparency = 1
    title.Position = UDim2.fromOffset(13, 0)
    title.Size = UDim2.new(1, -65, 1, 0)
    title.Font = Enum.Font.GothamSemibold
    title.TextSize = 12
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.TextColor3 = Theme.Text
    title.Text = label
    title.Parent = choice

    local swatch = Instance.new("Frame")
    swatch.Name = "ColorSwatch"
    swatch.Size = UDim2.fromOffset(25, 25)
    swatch.Position = UDim2.new(1, -39, 0.5, -12)
    swatch.BackgroundColor3 = color
    swatch.BorderSizePixel = 0
    swatch.Parent = choice
    Instance.new("UICorner", swatch).CornerRadius = UDim.new(1, 0)
    local swatchStroke = Instance.new("UIStroke")
    swatchStroke.Color = Color3.fromRGB(220, 220, 230)
    swatchStroke.Transparency = 0.65
    swatchStroke.Parent = swatch

    trackConnection(choice.MouseEnter, function()
        choice.BackgroundColor3 = Theme.SurfaceHover
    end)
    trackConnection(choice.MouseLeave, function()
        choice.BackgroundColor3 = Theme.Surface
    end)
    trackConnection(choice.MouseButton1Click, function()
        applyThemeColor(color)
        if themeStatus then
            themeStatus.Text = "Active theme: " .. label
            themeStatus.TextColor3 = Theme.Green
        end
    end)
    return choice
end

makeSection("PRESET ACCENT COLORS", 1, UIPage)
local themePresets = {
    {"Ruby Red", Color3.fromRGB(245, 35, 42)},
    {"Purple", Color3.fromRGB(139, 92, 246)},
    {"Ocean Blue", Color3.fromRGB(45, 145, 255)},
    {"Cyan", Color3.fromRGB(0, 200, 210)},
    {"Emerald", Color3.fromRGB(35, 190, 120)},
    {"Gold", Color3.fromRGB(235, 175, 45)},
    {"Rose Pink", Color3.fromRGB(235, 85, 155)},
    {"White", Color3.fromRGB(225, 230, 240)},
}

for index, preset in ipairs(themePresets) do
    makeThemeChoice(preset[1], preset[2], index + 1)
end

makeSection("CUSTOM COLOR", 20, UIPage)
local customColorRow = Instance.new("Frame")
customColorRow.Name = "CustomColorRow"
customColorRow.Size = UDim2.new(1, 0, 0, 48)
customColorRow.LayoutOrder = 21
customColorRow.BackgroundColor3 = Theme.Surface
customColorRow.BorderSizePixel = 0
customColorRow.Parent = UIPage
Instance.new("UICorner", customColorRow).CornerRadius = UDim.new(0, 10)

local hexInput = Instance.new("TextBox")
hexInput.Name = "HexColorInput"
hexInput.Position = UDim2.fromOffset(10, 7)
hexInput.Size = UDim2.new(1, -112, 0, 34)
hexInput.BackgroundColor3 = Color3.fromRGB(39, 43, 59)
hexInput.BorderSizePixel = 0
hexInput.ClearTextOnFocus = false
hexInput.Font = Enum.Font.GothamSemibold
hexInput.TextSize = 12
hexInput.TextColor3 = Theme.Text
hexInput.PlaceholderColor3 = Theme.Muted
hexInput.PlaceholderText = "HEX color, e.g. #8B5CF6"
hexInput.Text = ""
hexInput.Parent = customColorRow
Instance.new("UICorner", hexInput).CornerRadius = UDim.new(0, 7)

local applyCustomButton = Instance.new("TextButton")
applyCustomButton.Name = "ApplyCustomColor"
applyCustomButton.Position = UDim2.new(1, -92, 0, 7)
applyCustomButton.Size = UDim2.fromOffset(82, 34)
applyCustomButton.BackgroundColor3 = Theme.Accent
applyCustomButton.BorderSizePixel = 0
applyCustomButton.Text = "APPLY"
applyCustomButton.TextColor3 = Color3.new(1, 1, 1)
applyCustomButton.Font = Enum.Font.GothamBold
applyCustomButton.TextSize = 11
applyCustomButton.Parent = customColorRow
Instance.new("UICorner", applyCustomButton).CornerRadius = UDim.new(0, 7)

themeStatus = Instance.new("TextLabel")
themeStatus.Name = "ThemeStatus"
themeStatus.Size = UDim2.new(1, 0, 0, 28)
themeStatus.LayoutOrder = 22
themeStatus.BackgroundTransparency = 1
themeStatus.Text = "Choose a preset or enter a HEX color."
themeStatus.TextColor3 = Theme.Muted
themeStatus.Font = Enum.Font.GothamMedium
themeStatus.TextSize = 10
themeStatus.TextXAlignment = Enum.TextXAlignment.Left
themeStatus.Parent = UIPage

trackConnection(applyCustomButton.MouseButton1Click, function()
    local hex = hexInput.Text:gsub("#", ""):gsub("%s", "")
    if #hex ~= 6 or not hex:match("^%x%x%x%x%x%x$") then
        themeStatus.Text = "Invalid HEX. Enter 6 digits, e.g. #8B5CF6."
        themeStatus.TextColor3 = Theme.Red
        return
    end

    local ok, color = pcall(function()
        return Color3.fromHex(hex)
    end)
    if not ok or not color then
        themeStatus.Text = "Could not read that color."
        themeStatus.TextColor3 = Theme.Red
        return
    end

    applyThemeColor(color)
    themeStatus.Text = "Custom theme applied: #" .. string.upper(hex)
    themeStatus.TextColor3 = Theme.Green
end)

-- SETTINGS TAB
makeSection("INTERFACE", 1, SettingsPage)
local infoRow = Instance.new("TextLabel")
infoRow.Size = UDim2.new(1, 0, 0, 58)
infoRow.BackgroundColor3 = Theme.Surface
infoRow.BorderSizePixel = 0
infoRow.Text = "Right Shift  •  Show / Hide\nDrag the title bar to move this panel"
infoRow.TextColor3 = Theme.Muted
infoRow.Font = Enum.Font.GothamMedium
infoRow.TextSize = 11
infoRow.Parent = SettingsPage
Instance.new("UICorner", infoRow).CornerRadius = UDim.new(0, 10)

local menuKey = Enum.KeyCode.RightShift
local keybindButton = makeButton("Menu Keybind: RightShift", 2, SettingsPage)
local notificationsButton = makeButton("Notifications", 3, SettingsPage)

-- Language selector: translations are applied to the visible interface labels.
local currentLanguage = "English"
local languageOrder = {"English", "Español", "Français", "Deutsch"}
local languageButton = makeButton("Language: English", 4, SettingsPage)
local languageHint = Instance.new("TextLabel")
languageHint.Name = "LanguageHint"
languageHint.Size = UDim2.new(1, 0, 0, 27)
languageHint.BackgroundTransparency = 1
languageHint.Text = "Changes the interface language immediately."
languageHint.TextColor3 = Theme.Muted
languageHint.Font = Enum.Font.Gotham
languageHint.TextSize = 10
languageHint.TextXAlignment = Enum.TextXAlignment.Left
languageHint.LayoutOrder = 5
languageHint.Parent = SettingsPage

local translations = {
    ["Español"] = {
        ["NAVIGATION"] = "NAVEGACIÓN", ["COMBAT CONTROL"] = "CONTROL DE COMBATE",
        ["PLAYERS CONTROL"] = "CONTROL DE JUGADORES", ["VISUALS CONTROL"] = "CONTROL VISUAL",
        ["SETTINGS CONTROL"] = "CONTROL DE AJUSTES", ["UI CONTROL"] = "CONTROL DE INTERFAZ",
        ["Configure your owner tools and live settings"] = "Configura tus herramientas y ajustes",
        ["INTERFACE"] = "INTERFAZ", ["Right Shift  •  Show / Hide\nDrag the title bar to move this panel"] = "Right Shift  •  Mostrar / Ocultar\nArrastra la barra superior para mover",
        ["Notifications"] = "Notificaciones", ["Save Settings (This Session)"] = "Guardar ajustes (sesión)",
        ["Load Settings"] = "Cargar ajustes", ["PANIC BUTTON"] = "BOTÓN DE EMERGENCIA",
        ["KILL / CLOSE CHEAT"] = "CERRAR PANEL", ["PRESET ACCENT COLORS"] = "COLORES PREDEFINIDOS",
        ["CUSTOM COLOR"] = "COLOR PERSONALIZADO", ["Apply Custom Color"] = "Aplicar color personalizado",
        ["Combat"] = "Combate", ["Players"] = "Jugadores", ["Visuals"] = "Visuales",
        ["Settings"] = "Ajustes", ["UI"] = "Interfaz",
        ["Changes the interface language immediately."] = "Cambia el idioma de la interfaz al instante.",
        ["   ✦    COMBAT"] = "   ✦    COMBATE", ["   ◈    PLAYERS"] = "   ◈    JUGADORES",
        ["   ◎    VISUALS"] = "   ◎    VISUALES", ["   ⚙    SETTINGS"] = "   ⚙    AJUSTES",
        ["   ◉    UI"] = "   ◉    INTERFAZ", ["Aim Assist"] = "Asistencia de apuntado",
        ["Flight"] = "Vuelo", ["No Clip"] = "Sin colisión", ["Player ESP"] = "ESP de jugadores",
        ["Player Names"] = "Nombres de jugadores", ["Distance"] = "Distancia",
        ["Camera FOV"] = "Campo de visión de cámara"
    },
    ["Français"] = {
        ["NAVIGATION"] = "NAVIGATION", ["COMBAT CONTROL"] = "CONTRÔLE DU COMBAT",
        ["PLAYERS CONTROL"] = "CONTRÔLE DES JOUEURS", ["VISUALS CONTROL"] = "CONTRÔLE VISUEL",
        ["SETTINGS CONTROL"] = "PARAMÈTRES", ["UI CONTROL"] = "INTERFACE",
        ["Configure your owner tools and live settings"] = "Configurez vos outils et paramètres",
        ["INTERFACE"] = "INTERFACE", ["Right Shift  •  Show / Hide\nDrag the title bar to move this panel"] = "Right Shift  •  Afficher / Masquer\nFaites glisser l'en-tête pour déplacer",
        ["Notifications"] = "Notifications", ["Save Settings (This Session)"] = "Enregistrer les paramètres",
        ["Load Settings"] = "Charger les paramètres", ["PANIC BUTTON"] = "ARRÊT D'URGENCE",
        ["KILL / CLOSE CHEAT"] = "FERMER LE PANNEAU", ["PRESET ACCENT COLORS"] = "COULEURS PRÉDÉFINIES",
        ["CUSTOM COLOR"] = "COULEUR PERSONNALISÉE", ["Apply Custom Color"] = "Appliquer la couleur",
        ["Combat"] = "Combat", ["Players"] = "Joueurs", ["Visuals"] = "Visuels",
        ["Settings"] = "Paramètres", ["UI"] = "Interface",
        ["Changes the interface language immediately."] = "Change la langue de l'interface immédiatement.",
        ["   ✦    COMBAT"] = "   ✦    COMBAT", ["   ◈    PLAYERS"] = "   ◈    JOUEURS",
        ["   ◎    VISUALS"] = "   ◎    VISUELS", ["   ⚙    SETTINGS"] = "   ⚙    PARAMÈTRES",
        ["   ◉    UI"] = "   ◉    INTERFACE", ["Aim Assist"] = "Assistance à la visée",
        ["Flight"] = "Vol", ["No Clip"] = "Traverser les objets", ["Player ESP"] = "ESP des joueurs",
        ["Player Names"] = "Noms des joueurs", ["Distance"] = "Distance",
        ["Camera FOV"] = "Champ de vision caméra"
    },
    ["Deutsch"] = {
        ["NAVIGATION"] = "NAVIGATION", ["COMBAT CONTROL"] = "KAMPFSTEUERUNG",
        ["PLAYERS CONTROL"] = "SPIELERSTEUERUNG", ["VISUALS CONTROL"] = "VISUELLE STEUERUNG",
        ["SETTINGS CONTROL"] = "EINSTELLUNGEN", ["UI CONTROL"] = "OBERFLÄCHE",
        ["Configure your owner tools and live settings"] = "Werkzeuge und Einstellungen konfigurieren",
        ["INTERFACE"] = "OBERFLÄCHE", ["Right Shift  •  Show / Hide\nDrag the title bar to move this panel"] = "Right Shift  •  Einblenden / Ausblenden\nKopfzeile ziehen, um das Fenster zu bewegen",
        ["Notifications"] = "Benachrichtigungen", ["Save Settings (This Session)"] = "Einstellungen speichern",
        ["Load Settings"] = "Einstellungen laden", ["PANIC BUTTON"] = "NOTAUS-TASTE",
        ["KILL / CLOSE CHEAT"] = "FENSTER SCHLIESSEN", ["PRESET ACCENT COLORS"] = "AKZENTFARBEN",
        ["CUSTOM COLOR"] = "BENUTZERDEFINIERTE FARBE", ["Apply Custom Color"] = "Farbe übernehmen",
        ["Combat"] = "Kampf", ["Players"] = "Spieler", ["Visuals"] = "Anzeige",
        ["Settings"] = "Einstellungen", ["UI"] = "Oberfläche",
        ["Changes the interface language immediately."] = "Ändert sofort die Sprache der Oberfläche.",
        ["   ✦    COMBAT"] = "   ✦    KAMPF", ["   ◈    PLAYERS"] = "   ◈    SPIELER",
        ["   ◎    VISUALS"] = "   ◎    ANZEIGE", ["   ⚙    SETTINGS"] = "   ⚙    EINSTELLUNGEN",
        ["   ◉    UI"] = "   ◉    OBERFLÄCHE", ["Aim Assist"] = "Zielhilfe",
        ["Flight"] = "Flug", ["No Clip"] = "Kollision deaktivieren", ["Player ESP"] = "Spieler-ESP",
        ["Player Names"] = "Spielernamen", ["Distance"] = "Entfernung",
        ["Camera FOV"] = "Kamera-Sichtfeld"
    }
}

local function applyLanguage(language)
    currentLanguage = language
    local dictionary = translations[language] or {}
    for _, object in ipairs(ScreenGui:GetDescendants()) do
        if object:IsA("TextLabel") or object:IsA("TextButton") then
            if object:GetAttribute("LUA_X_EnglishText") == nil then
                object:SetAttribute("LUA_X_EnglishText", object.Text)
            end
            local englishText = object:GetAttribute("LUA_X_EnglishText")
            object.Text = dictionary[englishText] or englishText
        end
    end
    languageHint.Text = dictionary["Changes the interface language immediately."] or "Changes the interface language immediately."
    local label = languageButton:FindFirstChild("ButtonLabel")
    if label then label.Text = "Language: " .. language end
    local state = languageButton:FindFirstChild("StatePill")
    if state then
        local stateLabel = state:FindFirstChildWhichIsA("TextLabel")
        if stateLabel then stateLabel.Text = string.upper(language == "English" and "EN" or language == "Español" and "ES" or language == "Français" and "FR" or "DE") end
    end
end

local languageIndex = 1
trackConnection(languageButton.MouseButton1Click, function()
    languageIndex = (languageIndex % #languageOrder) + 1
    applyLanguage(languageOrder[languageIndex])
end)
local languageState = languageButton:FindFirstChild("StatePill")
if languageState then
    languageState.BackgroundColor3 = Theme.AccentDark
    local languageStateText = languageState:FindFirstChildWhichIsA("TextLabel")
    if languageStateText then languageStateText.Text = "EN" end
end

local saveSettingsButton = makeButton("Save Settings (This Session)", 6, SettingsPage)
local loadSettingsButton = makeButton("Load Settings", 7, SettingsPage)
local panicButton = makeButton("PANIC BUTTON", 8, SettingsPage)
local killButton = makeButton("KILL / CLOSE CHEAT", 9, SettingsPage)
local killState = killButton:FindFirstChild("StatePill")
local killStroke = killButton:FindFirstChildOfClass("UIStroke")
if killState then killState.BackgroundColor3 = Color3.fromRGB(85, 28, 28) end
if killStroke then killStroke.Color = Color3.fromRGB(220, 55, 55) end
local panicState = panicButton:FindFirstChild("StatePill")
local panicStroke = panicButton:FindFirstChildOfClass("UIStroke")
if panicState then panicState.BackgroundColor3 = Color3.fromRGB(75, 35, 43) end
if panicStroke then panicStroke.Color = Color3.fromRGB(180, 65, 80) end

local function notify(message)
    if not Settings.Notifications then return end
    pcall(function()
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "LUA X", Text = message, Duration = 3
        })
    end)
end

local savedSettings = nil

local function unloadScript()
    if ScriptUnloaded then return end
    ScriptUnloaded = true

    Settings.ESP = false
    Settings.AimAssist = false
    Settings.Fly = false
    Settings.NoClip = false
    Settings.PlayerSpeedEnabled = false
    Settings.SpinEnabled = false

    stopFly()
    stopNoClip()

    for player in pairs(espByPlayer) do
        removeESP(player)
    end

    for _, connection in ipairs(ScriptConnections) do
        if connection and connection.Connected then
            connection:Disconnect()
        end
    end
    table.clear(ScriptConnections)

    if ScreenGui and ScreenGui.Parent then
        ScreenGui:Destroy()
    end

    -- Remove the separate bottom-right key-expiry countdown when LUA X is killed.
    if expiryOverlay and expiryOverlay.Parent then
        expiryOverlay:Destroy()
    end

    print("LUA X unloaded.")
    if script then
        script.Disabled = true
    end
end

-- Panic disables optional controls but leaves the panel and its buttons running.
local function panicReset()
    Settings.ESP = false
    Settings.AimAssist = false
    Settings.Fly = false
    Settings.NoClip = false
    Settings.PlayerSpeedEnabled = false
    Settings.SpinEnabled = false
    aimHeld = false
    aimHeld = false
    stopFly()
    stopNoClip()
    for player in pairs(espByPlayer) do removeESP(player) end
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then
        humanoid.WalkSpeed = 16
        humanoid.UseJumpPower = true
        humanoid.JumpPower = 50
    end
    Camera = workspace.CurrentCamera
    if Camera then Camera.FieldOfView = 70 end
    Settings.CameraFOV = 70
    Settings.JumpPower = 50
    Settings.FlySpeed = 65
    Settings.PlayerSpeed = 40
    refreshToggle(espButton, "Player ESP", false)
    refreshToggle(aimButton, "Aim Assist", false)
    refreshToggle(flyButton, "Flight", false)
    refreshToggle(noClipButton, "No Clip", false)
    refreshToggle(playerSpeedButton, "CFrame Player Speed", false)
    refreshToggle(spinButton, "Visual Spin", false)
    refreshToggle(espNameButton, "Player Names", Settings.ESPName)
    refreshToggle(espDistanceButton, "Distance", Settings.ESPDistance)
    refreshToggle(espBoxButton, "Box ESP", Settings.ESPBox)
    refreshToggle(espBonesButton, "Skeleton / Bones", Settings.ESPBones)
    refreshToggle(espChamsButton, "Chams / Highlight", Settings.ESPChams)
    refreshToggle(espHealthButton, "Health Bar / HP", Settings.ESPHealth)
    refreshToggle(espTeamColorButton, "Team Colors", Settings.ESPTeamColor)
    aimModeButton:FindFirstChild("ButtonLabel").Text = "Aim Mode: " .. Settings.AimMode
    refreshToggle(visibleOnlyButton, "Visible Only", Settings.VisibleOnly)
    refreshToggle(teamButton, "Team Check", Settings.TeamCheck)
    notify("Panic reset: optional features disabled")
end

trackConnection(panicButton.MouseButton1Click, panicReset)
trackConnection(killButton.MouseButton1Click, unloadScript)
trackConnection(keybindButton.MouseButton1Click, function()
    keybindButton:FindFirstChild("ButtonLabel").Text = "Press a key..."
    local capture
    capture = UserInputService.InputBegan:Connect(function(input, processed)
        if processed or input.UserInputType ~= Enum.UserInputType.Keyboard then return end
        menuKey = input.KeyCode
        keybindButton:FindFirstChild("ButtonLabel").Text = "Menu Keybind: " .. menuKey.Name
        capture:Disconnect()
    end)
    table.insert(ScriptConnections, capture)
end)
trackConnection(notificationsButton.MouseButton1Click, function()
    Settings.Notifications = not Settings.Notifications
    refreshToggle(notificationsButton, "Notifications", Settings.Notifications)
end)
trackConnection(saveSettingsButton.MouseButton1Click, function()
    savedSettings = table.clone(Settings)
    notify("Settings saved for this session")
end)
trackConnection(loadSettingsButton.MouseButton1Click, function()
    if not savedSettings then notify("No saved settings yet"); return end
    for key, value in pairs(savedSettings) do Settings[key] = value end
    refreshToggle(espButton, "Player ESP", Settings.ESP)
    refreshToggle(aimButton, "Aim Assist", Settings.AimAssist)
    aimInputButton:FindFirstChild("ButtonLabel").Text = Settings.AimInput == "MouseButton2" and "Aim Input: Right Mouse" or "Aim Input: Left Mouse"
    aimModeButton:FindFirstChild("ButtonLabel").Text = "Aim Mode: " .. Settings.AimMode
    refreshToggle(flyButton, "Flight", Settings.Fly)
    refreshToggle(noClipButton, "No Clip", Settings.NoClip)
    refreshToggle(playerSpeedButton, "CFrame Player Speed", Settings.PlayerSpeedEnabled)
    refreshToggle(spinButton, "Visual Spin", Settings.SpinEnabled)
    if Settings.Fly then startFly() else stopFly() end
    if Settings.NoClip then startNoClip() else stopNoClip() end
    notify("Settings loaded for this session")
end)

refreshToggle(espButton, "Player ESP", Settings.ESP)
refreshToggle(espNameButton, "Player Names", Settings.ESPName)
refreshToggle(espDistanceButton, "Distance", Settings.ESPDistance)
refreshToggle(espBoxButton, "Box ESP", Settings.ESPBox)
refreshToggle(espBonesButton, "Skeleton / Bones", Settings.ESPBones)
refreshToggle(espChamsButton, "Chams / Highlight", Settings.ESPChams)
refreshToggle(espHealthButton, "Health Bar / HP", Settings.ESPHealth)
refreshToggle(espTeamColorButton, "Team Colors", Settings.ESPTeamColor)
refreshToggle(aimButton, "Aim Assist", Settings.AimAssist)
aimInputButton:FindFirstChild("ButtonLabel").Text = Settings.AimInput == "MouseButton2" and "Aim Input: Right Mouse" or "Aim Input: Left Mouse"
    aimModeButton:FindFirstChild("ButtonLabel").Text = "Aim Mode: " .. Settings.AimMode
refreshToggle(notificationsButton, "Notifications", Settings.Notifications)
refreshToggle(visibleOnlyButton, "Visible Only", Settings.VisibleOnly)
refreshToggle(flyButton, "Flight", Settings.Fly)
refreshToggle(noClipButton, "No Clip", Settings.NoClip)
refreshToggle(teamButton, "Team Check", Settings.TeamCheck)
refreshToggle(playerSpeedButton, "CFrame Player Speed", Settings.PlayerSpeedEnabled)
refreshToggle(spinButton, "Visual Spin", Settings.SpinEnabled)

trackConnection(espButton.MouseButton1Click, function()
    Settings.ESP = not Settings.ESP
    refreshToggle(espButton, "Player ESP", Settings.ESP)
    if not Settings.ESP then
        for player in pairs(espByPlayer) do removeESP(player) end
    end
end)

local function bindESPOption(button, settingName, label)
    trackConnection(button.MouseButton1Click, function()
        Settings[settingName] = not Settings[settingName]
        refreshToggle(button, label, Settings[settingName])
        if not Settings[settingName] then
            -- Apply immediately; updateESP also keeps the state synchronized each frame.
            for _, data in pairs(espByPlayer) do
                if settingName == "ESPChams" and data.Highlight then
                    data.Highlight.Enabled = false
                elseif settingName == "ESPBox" and data.Box then
                    data.Box.Visible = false
                elseif settingName == "ESPHealth" and data.HealthBack then
                    data.HealthBack.Visible = false
                elseif settingName == "ESPName" or settingName == "ESPDistance" then
                    if data.Billboard then
                        data.Billboard.Enabled = Settings.ESPName or Settings.ESPDistance
                    end
                elseif settingName == "ESPBones" then
                    for _, object in ipairs(data.Objects) do
                        if object:IsA("Beam") then object.Enabled = false end
                    end
                end
            end
        end
    end)
end

bindESPOption(espNameButton, "ESPName", "Player Names")
bindESPOption(espDistanceButton, "ESPDistance", "Distance")
bindESPOption(espBoxButton, "ESPBox", "Box ESP")
bindESPOption(espBonesButton, "ESPBones", "Skeleton / Bones")
bindESPOption(espChamsButton, "ESPChams", "Chams / Highlight")
bindESPOption(espHealthButton, "ESPHealth", "Health Bar / HP")
bindESPOption(espTeamColorButton, "ESPTeamColor", "Team Colors")


trackConnection(aimButton.MouseButton1Click, function()
    Settings.AimAssist = not Settings.AimAssist
    refreshToggle(aimButton, "Aim Assist", Settings.AimAssist)
end)

trackConnection(aimInputButton.MouseButton1Click, function()
    Settings.AimInput = Settings.AimInput == "MouseButton2" and "MouseButton1" or "MouseButton2"
    aimInputButton:FindFirstChild("ButtonLabel").Text = Settings.AimInput == "MouseButton2"
        and "Aim Input: Right Mouse" or "Aim Input: Left Mouse"
    aimHeld = false
end)
trackConnection(aimModeButton.MouseButton1Click, function()
    Settings.AimMode = Settings.AimMode == "CamLock" and "MouseCursor" or "CamLock"
    aimModeButton:FindFirstChild("ButtonLabel").Text = "Aim Mode: " .. Settings.AimMode
    notify("Aim mode: " .. Settings.AimMode)
end)

trackConnection(visibleOnlyButton.MouseButton1Click, function()
    Settings.VisibleOnly = not Settings.VisibleOnly
    refreshToggle(visibleOnlyButton, "Visible Only", Settings.VisibleOnly)
end)

trackConnection(flyButton.MouseButton1Click, function()
    Settings.Fly = not Settings.Fly
    refreshToggle(flyButton, "Flight", Settings.Fly)
    if Settings.Fly then startFly() else stopFly() end
end)

trackConnection(noClipButton.MouseButton1Click, function()
    Settings.NoClip = not Settings.NoClip
    refreshToggle(noClipButton, "No Clip", Settings.NoClip)
    if Settings.NoClip then startNoClip() else stopNoClip() end
end)

trackConnection(teamButton.MouseButton1Click, function()
    Settings.TeamCheck = not Settings.TeamCheck
    refreshToggle(teamButton, "Team Check", Settings.TeamCheck)
end)

trackConnection(playerSpeedButton.MouseButton1Click, function()
    Settings.PlayerSpeedEnabled = not Settings.PlayerSpeedEnabled
    refreshToggle(playerSpeedButton, "CFrame Player Speed", Settings.PlayerSpeedEnabled)
end)

trackConnection(spinButton.MouseButton1Click, function()
    Settings.SpinEnabled = not Settings.SpinEnabled
    refreshToggle(spinButton, "Visual Spin", Settings.SpinEnabled)
end)

local function applyJumpPower(character)
    local humanoid = character and character:WaitForChild("Humanoid", 10)
    if humanoid then
        humanoid.UseJumpPower = true
        humanoid.JumpPower = Settings.JumpPower
    end
end

--========================================================
-- AIM FOV DISPLAY
--========================================================

local FOVCircle = Instance.new("Frame")
FOVCircle.Name = "AimFOVCircle"
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.Size = UDim2.fromOffset(Settings.AimFOV * 2, Settings.AimFOV * 2)
FOVCircle.BackgroundTransparency = 1
FOVCircle.Visible = false
FOVCircle.Parent = ScreenGui

local fovCorner = Instance.new("UICorner")
fovCorner.CornerRadius = UDim.new(1, 0)
fovCorner.Parent = FOVCircle

local fovStroke = Instance.new("UIStroke")
fovStroke.Color = Color3.fromRGB(170, 115, 255)
fovStroke.Thickness = 1.5
fovStroke.Parent = FOVCircle


--========================================================
-- INPUT AND UPDATE
--========================================================

trackConnection(UserInputService.InputBegan, function(input, processed)
    if processed then
        return
    end

    if input.KeyCode == menuKey then
        Main.Visible = false -- The redesigned GUI owns the menu visibility.
    elseif input.UserInputType.Name == Settings.AimInput then
        aimHeld = true
    end
end)

trackConnection(UserInputService.InputEnded, function(input)
    if input.UserInputType.Name == Settings.AimInput then
        aimHeld = false
    end
end)

local spinTrackedHumanoid = nil
local spinOriginalAutoRotate = nil

trackConnection(RunService.RenderStepped, function(deltaTime)
    if ScriptUnloaded then return end
    Camera = workspace.CurrentCamera
    if not Camera then
        return
    end

    updateESP()

    -- Cosmetic in-place rotation. Disable Humanoid AutoRotate while active so
    -- walking input cannot overwrite the spin; movement itself remains enabled.
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")

    if Settings.SpinEnabled and humanoid and root and humanoid.Health > 0 then
        if spinTrackedHumanoid ~= humanoid then
            if spinTrackedHumanoid and spinOriginalAutoRotate ~= nil and spinTrackedHumanoid.Parent then
                spinTrackedHumanoid.AutoRotate = spinOriginalAutoRotate
            end
            spinTrackedHumanoid = humanoid
            spinOriginalAutoRotate = humanoid.AutoRotate
        end
        humanoid.AutoRotate = false
        -- 500 now reaches 10,000 degrees/second (about 27.8 turns/second).
        local degreesPerSecond = 5 + (Settings.SpinSpeed / 500) * 9995
        root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(degreesPerSecond) * deltaTime, 0)
    elseif spinTrackedHumanoid then
        if spinTrackedHumanoid.Parent and spinOriginalAutoRotate ~= nil then
            spinTrackedHumanoid.AutoRotate = spinOriginalAutoRotate
        end
        spinTrackedHumanoid = nil
        spinOriginalAutoRotate = nil
    end

    -- Keep the selected camera field of view applied if Roblox replaces CurrentCamera.
    if math.abs(Camera.FieldOfView - Settings.CameraFOV) > 0.01 then
        Camera.FieldOfView = Settings.CameraFOV
    end

    -- CFrame-based movement speed: uses the Humanoid's movement direction,
    -- independent of WalkSpeed. Intended for this game's owner/admin controls.
    if Settings.PlayerSpeedEnabled and not Settings.Fly then
        local character = LocalPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if humanoid and root and humanoid.MoveDirection.Magnitude > 0 then
            local displacement = humanoid.MoveDirection * Settings.PlayerSpeed * deltaTime
            root.CFrame = root.CFrame + displacement
        end
    end

    FOVCircle.Visible = Settings.AimAssist
    FOVCircle.Size = UDim2.fromOffset(Settings.AimFOV * 2, Settings.AimFOV * 2)
    local viewportCenter = Camera.ViewportSize * 0.5
    local aimOrigin = Settings.AimMode == "MouseCursor"
        and UserInputService:GetMouseLocation() or viewportCenter
    FOVCircle.Position = UDim2.fromOffset(
        math.floor(aimOrigin.X + 0.5),
        math.floor(aimOrigin.Y + 0.5)
    )

    if Settings.AimAssist and aimHeld then
        local target = getClosestTarget(true, Settings.AimMode == "MouseCursor")
        local head = target and target.Character and target.Character:FindFirstChild("Head")

        if head then
            local desired = CFrame.lookAt(Camera.CFrame.Position, head.Position)
            Camera.CFrame = Camera.CFrame:Lerp(desired, Settings.AimSmoothness)
        end
    end
end)

trackConnection(Players.PlayerRemoving, removeESP)

trackConnection(LocalPlayer.CharacterAdded, function(character)
    stopFly()
    Settings.Fly = false
    refreshToggle(flyButton, "Flight", false)
    task.defer(applyJumpPower, character)

    if Settings.NoClip then
        task.defer(startNoClip)
    end
end)

if LocalPlayer.Character then
    task.defer(applyJumpPower, LocalPlayer.Character)
end

-- Executor-only combat hooks (filtergc / hookmetamethod / hookfunction) are
-- intentionally omitted from this UI-compatible LocalScript. They are not
-- Roblox Studio APIs and would terminate execution before the UI handlers bind.
print("Owner control panel loaded. Executor-only combat hooks are disabled.")


redeem.MouseButton1Click:Connect(redeemKey)
input.FocusLost:Connect(function(enterPressed)
    if enterPressed then redeemKey() end
end)

-- Drag the panel by its header.
local dragging, dragStart, startPos
header.InputBegan:Connect(function(inputObject)
    if inputObject.UserInputType == Enum.UserInputType.MouseButton1
        or inputObject.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = inputObject.Position
        startPos = main.Position
        inputObject.Changed:Connect(function()
            if inputObject.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(inputObject)
    if dragging and (inputObject.UserInputType == Enum.UserInputType.MouseMovement
        or inputObject.UserInputType == Enum.UserInputType.Touch) then
        local delta = inputObject.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

task.spawn(function()
    while gui.Parent do
        if activeUntil then
            local remaining = timeLeft()
            if activeUntil then
                expiry.Text = "ACCESS  |  " .. tostring(activeTier) .. "  |  " .. remaining
                expiry.TextColor3 = C.green
            else
                expiry.Text = "ACCESS  |  EXPIRED"
                expiry.TextColor3 = C.red
                status.Text = "Your access has expired."
                status.TextColor3 = C.red
                redeem.Text = "UNLOCK ACCESS"
                redeem.BackgroundColor3 = C.accent
            end
        end
        task.wait(1)
    end
end)

print("[KeySystem] GUI loaded. 500 local demo keys are included.")

--========================================================
-- REDESIGNED LUA X GUI (INTEGRATED WITH ORIGINAL SCRIPT)
--========================================================
--========================================================
-- LUA X | OWNER PANEL - REDESIGNED INTERFACE
-- Client-side GUI launcher (executor or LocalScript).
-- UI only: controls are visual previews, not gameplay/remote actions.
--========================================================

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    repeat task.wait() until Players.LocalPlayer
    LocalPlayer = Players.LocalPlayer
end

local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local old = PlayerGui:FindFirstChild("OwnerControlPanel")
if old then old:Destroy() end

local Theme = {
    Background = Color3.fromRGB(15, 15, 22),
    Sidebar = Color3.fromRGB(19, 19, 28),
    Surface = Color3.fromRGB(25, 25, 36),
    Surface2 = Color3.fromRGB(31, 31, 44),
    Stroke = Color3.fromRGB(52, 49, 68),
    Accent = Color3.fromRGB(151, 105, 225),
    AccentSoft = Color3.fromRGB(65, 48, 91),
    Text = Color3.fromRGB(244, 242, 250),
    Muted = Color3.fromRGB(151, 147, 166),
    Green = Color3.fromRGB(100, 218, 158),
    Red = Color3.fromRGB(238, 112, 130),
}

local function create(class, parent, name, props)
    local obj = Instance.new(class)
    obj.Name = name
    for key, value in pairs(props or {}) do obj[key] = value end
    obj.Parent = parent
    return obj
end

local function round(obj, radius)
    create("UICorner", obj, "Corner", {CornerRadius = UDim.new(0, radius or 10)})
end

local function outline(obj, color, thickness, transparency)
    create("UIStroke", obj, "Outline", {
        Color = color or Theme.Stroke,
        Thickness = thickness or 1,
        Transparency = transparency or 0,
    })
end

local function text(parent, name, value, pos, size, fontSize, color, bold)
    return create("TextLabel", parent, name, {
        BackgroundTransparency = 1,
        Position = pos,
        Size = size,
        Text = value,
        TextColor3 = color or Theme.Text,
        TextSize = fontSize or 12,
        Font = bold and Enum.Font.GothamBold or Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        TextWrapped = true,
    })
end

local gui = create("ScreenGui", PlayerGui, "OwnerControlPanel", {
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 50,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    Enabled = restored == true,
})

local main = create("Frame", gui, "MainWindow", {
    AnchorPoint = Vector2.new(.5, .5),
    Position = UDim2.fromScale(.5, .5),
    Size = UDim2.fromOffset(820, 570),
    BackgroundColor3 = Theme.Background,
    BorderSizePixel = 0,
})
round(main, 16)
outline(main, Theme.Accent, 1.5, .15)

local top = create("Frame", main, "TopBar", {
    Size = UDim2.new(1, 0, 0, 72),
    BackgroundColor3 = Color3.fromRGB(23, 22, 32),
    BorderSizePixel = 0,
})
round(top, 16)
create("Frame", top, "TopBarMask", {
    Position = UDim2.new(0, 0, 1, -14),
    Size = UDim2.new(1, 0, 0, 14),
    BackgroundColor3 = top.BackgroundColor3,
    BorderSizePixel = 0,
})
local brand = text(top, "Brand", "LUA X", UDim2.fromOffset(24, 8), UDim2.fromOffset(220, 34), 25, Color3.fromRGB(205, 174, 255), true)
local sub = text(top, "Subtitle", "OWNER CONTROL CENTER  •  REDESIGNED", UDim2.fromOffset(26, 42), UDim2.fromOffset(300, 17), 9, Theme.Muted, true)
local ownerPill = create("TextLabel", top, "OwnerPill", {
    AnchorPoint = Vector2.new(1, .5),
    Position = UDim2.new(1, -62, .5, 0),
    Size = UDim2.fromOffset(112, 27),
    BackgroundColor3 = Color3.fromRGB(34, 58, 47),
    Text = "OWNER MODE",
    TextColor3 = Theme.Green,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    BorderSizePixel = 0,
})
round(ownerPill, 8)

local close = create("TextButton", top, "CloseButton", {
    AnchorPoint = Vector2.new(1, .5),
    Position = UDim2.new(1, -17, .5, 0),
    Size = UDim2.fromOffset(32, 32),
    BackgroundColor3 = Color3.fromRGB(59, 36, 46),
    Text = "×",
    TextColor3 = Theme.Red,
    Font = Enum.Font.GothamBold,
    TextSize = 22,
    BorderSizePixel = 0,
})
round(close, 9)

local sidebar = create("Frame", main, "Sidebar", {
    Position = UDim2.fromOffset(0, 72),
    Size = UDim2.new(0, 190, 1, -72),
    BackgroundColor3 = Theme.Sidebar,
    BorderSizePixel = 0,
})
text(sidebar, "NavigationLabel", "NAVIGATION", UDim2.fromOffset(20, 18), UDim2.new(1, -35, 0, 20), 9, Theme.Muted, true)

local content = create("Frame", main, "Content", {
    Position = UDim2.fromOffset(190, 72),
    Size = UDim2.new(1, -190, 1, -72),
    BackgroundTransparency = 1,
})
local pageTitle = text(content, "PageTitle", "HOME  /  OWNER PANEL", UDim2.fromOffset(25, 17), UDim2.new(1, -50, 0, 26), 15, Theme.Text, true)
local pageSubtitle = text(content, "PageSubtitle", "Manage your owner interface and development options.", UDim2.fromOffset(25, 44), UDim2.new(1, -50, 0, 20), 10, Theme.Muted, false)

local pages = {}
local navButtons = {}
local currentPage = "Home"

local function makePage(name)
    local page = create("ScrollingFrame", content, name .. "Page", {
        Position = UDim2.fromOffset(24, 78),
        Size = UDim2.new(1, -48, 1, -98),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        ScrollBarImageColor3 = Theme.Accent,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
    })
    create("UIListLayout", page, "Layout", {
        Padding = UDim.new(0, 12),
        SortOrder = Enum.SortOrder.LayoutOrder,
    })
    pages[name] = page
    return page
end

local function section(parent, titleText, description)
    local card = create("Frame", parent, titleText:gsub("%W", "") .. "Card", {
        Size = UDim2.new(1, -2, 0, 60),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Theme.Surface,
        BorderSizePixel = 0,
    })
    round(card, 12)
    outline(card, Theme.Stroke, 1, .15)
    text(card, "SectionTitle", titleText, UDim2.fromOffset(16, 10), UDim2.new(1, -32, 0, 22), 12, Theme.Text, true)
    if description then
        text(card, "SectionDescription", description, UDim2.fromOffset(16, 32), UDim2.new(1, -32, 0, 20), 9, Theme.Muted, false)
    end
    local list = create("Frame", card, "Controls", {
        Position = UDim2.fromOffset(14, description and 60 or 38),
        Size = UDim2.new(1, -28, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
    })
    create("UIListLayout", list, "Layout", {Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder})
    return card, list
end

local function updateCardHeight(card, list)
    task.defer(function()
        card.Size = UDim2.new(1, -2, 0, list.AbsoluteSize.Y + list.Position.Y.Offset + 12)
    end)
end

local function addToggle(parent, labelText, default, onChanged)
    local row = create("Frame", parent, labelText:gsub("%W", "") .. "Row", {
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundColor3 = Theme.Surface2,
        BorderSizePixel = 0,
    })
    round(row, 8)
    text(row, "Label", labelText, UDim2.fromOffset(12, 0), UDim2.new(1, -80, 1, 0), 11, Theme.Text, true)
    local state = default == true
    local toggle = create("TextButton", row, "Toggle", {
        AnchorPoint = Vector2.new(1, .5),
        Position = UDim2.new(1, -10, .5, 0),
        Size = UDim2.fromOffset(46, 24),
        BackgroundColor3 = state and Theme.Accent or Color3.fromRGB(62, 60, 72),
        Text = state and "ON" or "OFF",
        TextColor3 = Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        BorderSizePixel = 0,
    })
    round(toggle, 12)
    toggle.MouseButton1Click:Connect(function()
        state = not state
        toggle.Text = state and "ON" or "OFF"
        TweenService:Create(toggle, TweenInfo.new(.15), {
            BackgroundColor3 = state and Theme.Accent or Color3.fromRGB(62, 60, 72)
        }):Play()
        if onChanged then onChanged(state) end
    end)
    return row
end

local function addSlider(parent, labelText, minValue, maxValue, defaultValue, onChanged)
    local row = create("Frame", parent, labelText:gsub("%W", "") .. "Slider", {
        Size = UDim2.new(1, 0, 0, 62),
        BackgroundColor3 = Theme.Surface2,
        BorderSizePixel = 0,
    })
    round(row, 8)
    local value = defaultValue or minValue
    local titleLabel = text(row, "Label", labelText, UDim2.fromOffset(12, 4), UDim2.new(1, -90, 0, 24), 11, Theme.Text, true)
    local valueLabel = text(row, "Value", tostring(value), UDim2.new(1, -72, 0, 4), UDim2.fromOffset(58, 24), 10, Theme.Accent, true)
    valueLabel.TextXAlignment = Enum.TextXAlignment.Right
    local track = create("Frame", row, "Track", {
        Position = UDim2.fromOffset(12, 39),
        Size = UDim2.new(1, -24, 0, 5),
        BackgroundColor3 = Color3.fromRGB(58, 56, 70),
        BorderSizePixel = 0,
    })
    round(track, 4)
    local fill = create("Frame", track, "Fill", {
        Size = UDim2.new((value-minValue)/math.max(1,maxValue-minValue), 0, 1, 0),
        BackgroundColor3 = Theme.Accent,
        BorderSizePixel = 0,
    })
    round(fill, 4)
    local knob = create("TextButton", track, "Knob", {
        AnchorPoint = Vector2.new(.5, .5),
        Position = UDim2.new((value-minValue)/math.max(1,maxValue-minValue), 0, .5, 0),
        Size = UDim2.fromOffset(13, 13),
        BackgroundColor3 = Theme.Text,
        Text = "",
        BorderSizePixel = 0,
        AutoButtonColor = false,
    })
    round(knob, 8)
    local dragging = false
    local function setFromX(x)
        local alpha = math.clamp((x-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X), 0, 1)
        value = math.floor(minValue + (maxValue-minValue)*alpha + .5)
        local ratio = (value-minValue)/math.max(1,maxValue-minValue)
        fill.Size = UDim2.new(ratio, 0, 1, 0)
        knob.Position = UDim2.new(ratio, 0, .5, 0)
        valueLabel.Text = tostring(value)
        if onChanged then onChanged(value) end
    end
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging=true; setFromX(input.Position.X) end
    end)
    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging=true end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then setFromX(input.Position.X) end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging=false end
    end)
    return row
end

local function addButton(parent, labelText, warning)
    local b = create("TextButton", parent, labelText:gsub("%W", "") .. "Button", {
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = warning and Color3.fromRGB(68, 37, 48) or Theme.Surface2,
        Text = labelText,
        TextColor3 = warning and Theme.Red or Theme.Text,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        BorderSizePixel = 0,
    })
    round(b, 8)
    outline(b, warning and Color3.fromRGB(125, 55, 70) or Theme.Stroke, 1, .2)
    return b
end

local home = makePage("Home")
local _, homeControls = section(home, "OWNER DASHBOARD", "Your original LUA X functions are retained behind this redesigned interface.")
addToggle(homeControls, "Owner mode", true)
addToggle(homeControls, "Notifications", Settings.Notifications, function(v) Settings.Notifications = v end)
local openDesignButton = addButton(homeControls, "Open UI Design")

local combat = makePage("Combat")
local _, combatGeneral = section(combat, "COMBAT SETTINGS", "Controls are connected to the original script wherever the original function exists.")
addToggle(combatGeneral, "Aim Assist", Settings.AimAssist, function(v) Settings.AimAssist = v end)
addToggle(combatGeneral, "Silent Aim (UI only)", false)
addToggle(combatGeneral, "Team Check", Settings.TeamCheck, function(v) Settings.TeamCheck = v end)
addToggle(combatGeneral, "Visible Only", Settings.VisibleOnly, function(v) Settings.VisibleOnly = v end)
addSlider(combatGeneral, "Aim FOV", 0, 1000, Settings.AimFOV, function(v) Settings.AimFOV = v end)
addSlider(combatGeneral, "Aim Smoothness", 1, 100, math.floor(Settings.AimSmoothness * 100 + 0.5), function(v) Settings.AimSmoothness = v / 100 end)
local _, combatExtra = section(combat, "WEAPON OPTIONS", "These options are shown for layout continuity; the old script has no matching weapon implementation.")
addToggle(combatExtra, "Instant Hit (UI only)", false)
addToggle(combatExtra, "Rapid Fire (UI only)", false)
addSlider(combatExtra, "Rapid Fire Delay (ms)", 0, 2000, 50)
local aimInputButton = addButton(combatExtra, "Aim Input: " .. (Settings.AimInput == "MouseButton2" and "Right Mouse" or "Left Mouse"))
local aimModeButton = addButton(combatExtra, "Aim Mode: " .. tostring(Settings.AimMode))

local playerPage = makePage("Players")
local _, playerMove = section(playerPage, "PLAYER OPTIONS", "The original movement functions are retained.")
addToggle(playerMove, "Flight", Settings.Fly, function(v)
    Settings.Fly = v
    if v then startFly() else stopFly() end
end)
addToggle(playerMove, "No Clip", Settings.NoClip, function(v)
    Settings.NoClip = v
    if v then startNoClip() else stopNoClip() end
end)
addToggle(playerMove, "Player Speed Enabled", Settings.PlayerSpeedEnabled, function(v) Settings.PlayerSpeedEnabled = v end)
addToggle(playerMove, "Visual Spin", Settings.SpinEnabled, function(v) Settings.SpinEnabled = v end)
addSlider(playerMove, "Fly Speed", 0, 200, Settings.FlySpeed, function(v) Settings.FlySpeed = v end)
addSlider(playerMove, "Player Speed", 0, 200, Settings.PlayerSpeed, function(v) Settings.PlayerSpeed = v end)
addSlider(playerMove, "Spin Speed", 0, 1000, Settings.SpinSpeed, function(v) Settings.SpinSpeed = math.clamp(v, 0, 500) end)
addSlider(playerMove, "Jump Power", 0, 200, Settings.JumpPower, function(v)
    Settings.JumpPower = v
    local character = LocalPlayer.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid then humanoid.UseJumpPower = true; humanoid.JumpPower = v end
end)

local visuals = makePage("Visuals")
local _, esp = section(visuals, "PLAYER VISUALS", "ESP options update the original ESP renderer for all other players.")
addToggle(esp, "Player ESP", Settings.ESP, function(v)
    Settings.ESP = v
    if not v then for target in pairs(espByPlayer) do removeESP(target) end end
end)
addToggle(esp, "Player Names", Settings.ESPName, function(v) Settings.ESPName = v end)
addToggle(esp, "Distance", Settings.ESPDistance, function(v) Settings.ESPDistance = v end)
addToggle(esp, "Box ESP", Settings.ESPBox, function(v) Settings.ESPBox = v end)
addToggle(esp, "Skeleton / Bones", Settings.ESPBones, function(v) Settings.ESPBones = v end)
addToggle(esp, "Chams / Highlight", Settings.ESPChams, function(v) Settings.ESPChams = v end)
addToggle(esp, "Health Bar", Settings.ESPHealth, function(v) Settings.ESPHealth = v end)
addToggle(esp, "Team Colors", Settings.ESPTeamColor, function(v) Settings.ESPTeamColor = v end)
addSlider(esp, "Camera FOV", 40, 120, math.clamp(Settings.CameraFOV, 40, 120), function(v)
    Settings.CameraFOV = v
    local camera = workspace.CurrentCamera
    if camera then camera.FieldOfView = v end
end)

local settings = makePage("Settings")
local _, settingsControls = section(settings, "INTERFACE", "Session settings and panel controls.")
local menuKey = Enum.KeyCode.RightShift
local keyButton = addButton(settingsControls, "Menu Keybind: RightShift")
addToggle(settingsControls, "Notifications", Settings.Notifications, function(v) Settings.Notifications = v end)
local saveButton = addButton(settingsControls, "Save Settings (This Session)")
local loadButton = addButton(settingsControls, "Load Settings")
local panic = addButton(settingsControls, "PANIC BUTTON", true)
local kill = addButton(settingsControls, "KILL / CLOSE PANEL", true)
local savedSettings = nil

aimInputButton.MouseButton1Click:Connect(function()
    Settings.AimInput = Settings.AimInput == "MouseButton2" and "MouseButton1" or "MouseButton2"
    aimInputButton.Text = "Aim Input: " .. (Settings.AimInput == "MouseButton2" and "Right Mouse" or "Left Mouse")
    aimHeld = false
end)
aimModeButton.MouseButton1Click:Connect(function()
    Settings.AimMode = Settings.AimMode == "CamLock" and "MouseCursor" or "CamLock"
    aimModeButton.Text = "Aim Mode: " .. Settings.AimMode
end)
keyButton.MouseButton1Click:Connect(function()
    menuKey = menuKey == Enum.KeyCode.RightShift and Enum.KeyCode.Insert or Enum.KeyCode.RightShift
    keyButton.Text = "Menu Keybind: " .. menuKey.Name
end)
saveButton.MouseButton1Click:Connect(function()
    savedSettings = table.clone(Settings)
    if notify then notify("Settings saved for this session") end
end)
loadButton.MouseButton1Click:Connect(function()
    if not savedSettings then return end
    for k, v in pairs(savedSettings) do Settings[k] = v end
    if Settings.Fly then startFly() else stopFly() end
    if Settings.NoClip then startNoClip() else stopNoClip() end
end)
panic.MouseButton1Click:Connect(function()
    Settings.AimAssist = false
    Settings.ESP = false
    Settings.Fly = false
    Settings.NoClip = false
    Settings.PlayerSpeedEnabled = false
    Settings.SpinEnabled = false
    stopFly()
    stopNoClip()
    for target in pairs(espByPlayer) do removeESP(target) end
end)
kill.MouseButton1Click:Connect(function()
    if unloadScript then unloadScript() end
    gui:Destroy()
end)

local design = makePage("UI Design")
local _, designControls = section(design, "APPEARANCE", "Choose an accent color for the interface.")
local swatches = {
    {"Purple", Color3.fromRGB(151,105,225)},
    {"Blue", Color3.fromRGB(70,150,220)},
    {"Green", Color3.fromRGB(55,180,135)},
    {"Rose", Color3.fromRGB(220,105,130)},
}
for _, data in ipairs(swatches) do
    local swatch = addButton(designControls, data[1])
    swatch.MouseButton1Click:Connect(function()
        Theme.Accent = data[2]
        for _, obj in ipairs(gui:GetDescendants()) do
            if obj:IsA("UIStroke") and obj.Name == "AccentOutline" then obj.Color = data[2] end
        end
        outline(main, data[2], 1.5, .15)
        brand.TextColor3 = data[2]
        pageTitle.TextColor3 = data[2]
    end)
end
addButton(designControls, "Edit individual objects in Explorer / Properties")

local navItems = {
    {"Home", "⌂"},
    {"Combat", "✦"},
    {"Players", "◈"},
    {"Visuals", "◎"},
    {"Settings", "⚙"},
    {"UI Design", "◉"},
}
local function showPage(name)
    currentPage = name
    for pageName, page in pairs(pages) do page.Visible = (pageName == name) end
    pageTitle.Text = string.upper(name) .. "  /  LUA X"
    pageSubtitle.Text = name == "UI Design" and "Adjust the appearance of your owner interface." or "Manage your owner interface and development options."
    for navName, button in pairs(navButtons) do
        button.BackgroundColor3 = navName == name and Theme.AccentSoft or Theme.Sidebar
        button.TextColor3 = navName == name and Theme.Text or Theme.Muted
    end
end

openDesignButton.MouseButton1Click:Connect(function() showPage("UI Design") end)

for index, item in ipairs(navItems) do
    local name, symbol = item[1], item[2]
    local button = create("TextButton", sidebar, name .. "Tab", {
        Position = UDim2.fromOffset(12, 52 + (index-1)*46),
        Size = UDim2.new(1, -24, 0, 38),
        BackgroundColor3 = name == "Home" and Theme.AccentSoft or Theme.Sidebar,
        Text = "   " .. symbol .. "     " .. name,
        TextColor3 = name == "Home" and Theme.Text or Theme.Muted,
        TextXAlignment = Enum.TextXAlignment.Left,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        BorderSizePixel = 0,
    })
    round(button, 8)
    button.MouseButton1Click:Connect(function() showPage(name) end)
    navButtons[name] = button
end
text(sidebar, "VersionLabel", "LUA X  •  OWNER BUILD", UDim2.fromOffset(17, 530), UDim2.new(1, -30, 0, 18), 8, Theme.Muted, true)

-- Drag the window by its top bar.
local dragging, dragStart, startPos = false, nil, nil
top.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = main.Position
    end
end)
top.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

close.MouseButton1Click:Connect(function() gui.Enabled = false end)
UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == menuKey then gui.Enabled = not gui.Enabled end
end)

showPage("Home")
print("LUA X redesigned GUI integrated with the original script runtime.")
