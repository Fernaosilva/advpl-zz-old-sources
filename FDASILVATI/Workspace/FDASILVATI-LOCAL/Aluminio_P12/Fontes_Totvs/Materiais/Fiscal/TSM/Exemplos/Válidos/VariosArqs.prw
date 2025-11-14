#INCLUDE "TBICONN.CH"

User Function VariosArqs()
Local	nI	:=	0

Private nII := 0

PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "FIS" TABLES "SF1","SD1","SA1","SA2","SB1","SB2","SF4"
 
Pergunte("MTA950",.F.)

For nI := 131 To 200
	nII := nI
	ProcNorma("SPEDXML.INI","TSM_001"+StrZero(nI,9)+".XML","C:\",)
Next nI

RESET ENVIRONMENT

Return