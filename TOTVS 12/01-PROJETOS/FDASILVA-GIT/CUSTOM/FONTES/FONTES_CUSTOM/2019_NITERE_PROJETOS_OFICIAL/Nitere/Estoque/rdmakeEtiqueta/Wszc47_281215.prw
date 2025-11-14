#include "rwmake.ch"
#define ET_ETIQLIN 1
#define ET_LARGURA 56
#define ET_ALTURA  5
#define ET_MARGEM  2
#define ET_ESPELIN 1
#define ET_ESPECOL 1
#define EI_LIGAESTILO    Chr(27) + "!"
#define EI_CONDENSADO    4
#define EI_ENFATIZADO    9
#define EI_PASSADADUPLA  16
#define EI_NORMAL        18

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WSZC47   ³ Autor ³ Paulo R. Melo         ³ Data ³11/08/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de tiqueta ETQITEM                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³       confere relatorios                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Waytec                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Migracao ³ Migrado para Ap6.09 por Eduardo Arcieri em 11/11/2003      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Wszc47()

SetPrvt("AAC,ACRA,_XMODULO,CDELFUNC,AROTINA,CCADASTRO")
SetPrvt("CCOLORANT,QTDETI,CCOMP,CPARTN,NPECAS,NCAIXAS,ofont")
SetPrvt("CDESC,CLOTE,_C1QUANETI,_C1PECAETI,CSAVEMENUH,ACA")
SetPrvt("NOPCA,NLINHA,NCONTADOR,LOKIMP,AQTDETI,_I,CEMPRESA")
SetPrvt("_TOTALETI,CDESCRICAO,CCODPECA,NQUANTIDADE,NORDEMB,CCAIXA")
SetPrvt("COCAIXA,CDESTINO,NORDEMEMB,NCOLUNA,NCONTAUX,CIDETIQUETA")


aAC := { "Abandona","Confirma" }
aCRA:= { "Confirma","Redigita","Abandona" }

_xMODULO  :=""
CDELFUNC := ".T."
aRotina := {{ "Pesquisar" ,"AxPesqui" , 0 , 1},;
             { "Visualizar","AxVisual" , 0 , 2},;
             { "Etiqueta"  ,"U_WSZC48" , 0 , 4}}

cCadastro := OemtoAnsi("SB1 - IMPRESSAO DE ETIQUETA")
mBrowse( 6, 1,22,69,"SB1")

Return .T.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ WSZC48   ³ Autor ³ Paulo R. Melo         ³ Data ³11/08/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de tiqueta ETQITEM                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Waytec                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Migracao ³ Migrado para Ap6.09 por Eduardo Arcieri em 11/11/2003      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Wszc48()        

QtdEti     := 1
cComp      := space(15)
cPartN     := space(15)
nPecas     := 0
nCaixas    := space(10)
cDesc      := space(40)
//cLote      := substr(alltrim(str(year(dDataBase))), 4, 1) + strzero(month(dDataBase), 2)
cLote      := DTOS(ddatabase) //substr(alltrim(str(year(dDataBase))), 4, 1) + strzero(month(dDataBase), 2)
_c1QuanEti := 0
_c1PecaEti := 0

@ 00, 00 to 150,350 Dialog oDlg1 Title "Gerar etiquetas"
@ 10, 10 say SB1->B1_COD + " " + SB1->B1_DESC
@ 20, 10 say "Quantidade         "
@ 20, 60 get _c1PecaEti Picture "@E 99999.99" Size 50,80
@ 30, 10 say "Num. de Etiquetas  "
@ 30, 60 get _c1QuanEti Picture "9999"        Size 50,80
@ 40, 10 say "Lote               "
@ 40, 60 get cLote                            Size 50,80

@ 60, 80 Bmpbutton Type 01 Action Confirma()
@ 60,120 Bmpbutton Type 02 Action Close(oDlg1)

Activate Dialog oDlg1 Centered

Return


*********************************************************************************************************************
Static Function Confirma()

Local cImpressao := ""

if _c1PecaEti <= 0
   apmsginfo("Quantidade informada esta incorreta.")
   return
endif

if _c1QuanEti <= 0
   apmsginfo("Quantidade informada esta incorreta.")
   return
endif

cImpressao := "Impressao com Set Device"

set( 24, "LPT1", .F. )

PrinterWin(.F.)

PreparePrint(.F., "", .F., "LPT1") 

InitPrint(1) 

setprc(0,0)

nLINHA    := 0
nCONTADOR := 0
aQtdEti   := {}

if _c1QuanEti <> 0
	for _i := 1 to _c1QuanEti
		aadd(aQtdEti, {_c1PecaEti})
	next _i
endif

_totalEti   := _c1QuanEti
cDESCRICAO  := SB1->B1_DESC
cCODPECA    := SB1->B1_COD    
nQUANTIDADE := _c1PecaEti     
nORDEMB     := 0              
cOCAIXA     := " "            
cDESTINO    := "   "          
nORDEMEMB   := 1
cEMPRESA    := ""

do case
case SM0->M0_CODIGO == "01"
	cEmpresa := "TECNOL."
case SM0->M0_CODIGO == "02"
	cEmpresa := "COMERC."                           
case SM0->M0_CODIGO == "06"
	cEmpresa := "MANUF."              
endcase        

for _i := 1 to _totalEti
	nCOLUNA     := 0
	nCONTAUX    := 1
	cIDETIQUETA := transform(_i, "999") + "/" + transform(_totalEti, "999")
      
	@ nLINHA, PCol()                     Psay EI_LIGAESTILO + chr(EI_ENFATIZADO + EI_PASSADADUPLA)
	@ nLINHA, ET_MARGEM + nCOLUNA        Psay cEmpresa
	@ nLINHA, PCol()                     Psay EI_LIGAESTILO + chr(EI_CONDENSADO + EI_PASSADADUPLA)
	@ nLINHA, PCol() + len("WAYTEC") + 1 Psay padc(Alltrim(cDESCRICAO),34 - len(cIDETIQUETA), " ")

	nCOLUNA += ET_LARGURA + ET_ESPECOL + 1
    
	@ nLINHA, nCOLUNA - (len(cIDETIQUETA)+1) Psay cIDETIQUETA
	@ nLINHA, PCol()                         Psay EI_LIGAESTILO + chr(EI_CONDENSADO)
    
	nCOLUNA  := 1
	nCONTAUX := 1
	++nLINHA
	nCOLUNA  += ET_LARGURA + ET_ESPECOL + 1
    
	@ nLINHA, ET_MARGEM + 1 Psay replicate("-", nCOLUNA-2)
    
	nCOLUNA  := 1
	nCONTAUX := 1
	++nLINHA
    
	@ nLINHA, ET_MARGEM + nCOLUNA Psay "Codigo.:" + chr(EI_NORMAL) + EI_LIGAESTILO + chr(EI_ENFATIZADO + EI_PASSADADUPLA) + cCODPECA + EI_LIGAESTILO + chr(EI_CONDENSADO) 
    
	nCOLUNA += ET_LARGURA + ET_ESPECOL + 1
   
	@ nLINHA, nCOLUNA - 30 Psay "Qtde:" + chr(EI_NORMAL) + EI_LIGAESTILO + chr(EI_ENFATIZADO + EI_PASSADADUPLA) + transform(aQtdEti[_i][1], "@E 99999.99") + " " + SB1->B1_UM + EI_LIGAESTILO + chr(EI_CONDENSADO)
      
	nCOLUNA  := 1
	nCONTAUX := 1
	++nLINHA
    
	@ nLINHA, ET_MARGEM + nCOLUNA Psay "Data...: " + EI_LIGAESTILO + chr(EI_CONDENSADO + EI_PASSADADUPLA) + dtoc(Date()) + chr(EI_NORMAL) + EI_LIGAESTILO + chr(EI_ENFATIZADO+EI_PASSADADUPLA) +  "  DTT:___"
    
	nCOLUNA += ET_LARGURA + ET_ESPECOL + 1
    
	@ nLINHA, nCOLUNA -13  Psay "   " + EI_LIGAESTILO + chr(EI_CONDENSADO)
    
	nCOLUNA  := 1
	nCONTAUX := 1
	++nLINHA
    
	@ nLINHA, ET_MARGEM + nCOLUNA Psay "Resp...: " + substr(cUsuario, 7, 15)
    
	nCOLUNA += ET_LARGURA + ET_ESPECOL + 1
    
	@ nLINHA, PCol()     Psay chr(EI_NORMAL) + EI_LIGAESTILO + chr(EI_ENFATIZADO) 
//	@ nLINHA, nCOLUNA-36 PSAY "LOTE: " + EI_LIGAESTILO + chr(EI_ENFATIZADO + EI_PASSADADUPLA) + cLOTE
	@ nLINHA, nCOLUNA-32 PSAY "LOTE: " + EI_LIGAESTILO + chr(EI_ENFATIZADO + EI_PASSADADUPLA) + cLOTE
	@ nLINHA, PCol()     Psay EI_LIGAESTILO + Chr(EI_CONDENSADO)

	nLINHA += (ET_ALTURA-5) + ET_ESPELIN
    
	@ nLINHA,PCol() PSAY " " + chr(EI_NORMAL)
	++nLINHA
	@ nLINHA,0 PSAY " "
next _i

set device to screen
set printer to

dbcommitAll()
ms_flush()

QtdEti     := 1
cComp      := space(15)
cPartN     := space(15)
nPecas     := 0
nCaixas    := space(10)
cDesc      := space(40)
//cLote      := substr(alltrim(str(year(dDataBase))),4,1) + strzero(month(dDataBase),2)
cLote      := DTOS(ddatabase) //substr(alltrim(str(year(dDataBase))),4,1) + strzero(month(dDataBase),2)
_c1QuanEti := 0
_c1PecaEti := 0

return
