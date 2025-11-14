#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"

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

Private vReset   	:= chr(27)+"@"+chr(27)+"C"+chr(66)+chr(27)+"2"
Private vNLQoff  	:= chr(27)+chr(120)+chr(48)
Private vNEGOon  	:= chr(27)+chr(71)
Private vNEGOoff 	:= chr(27)+chr(72)
Private v6lpp    	:= chr(27)+chr(50)
Private v8lpp    	:= chr(27)+chr(48)
Private v40cpl   	:= chr(18)+chr(14)+chr(27)+chr(80)
Private v48cpl   	:= chr(18)+chr(14)+chr(27)+chr(77)
Private v68cpl   	:= chr(15)+chr(14)+chr(27)+chr(80)
Private v80cpl   	:= chr(20)+chr(18)+chr(27)+chr(80)
Private v96cpl   	:= chr(20)+chr(18)+chr(27)+chr(77)
Private v136cpl  	:= chr(20)+chr(15)+chr(27)+chr(80)
Private Anegrito	:= chr(27)+ chr(69)
Private Dnegrito	:= chr(27)+ chr(70)
Private Aexpand 	:= chr(27)+ chr(87)+ chr(1)
Private Dexpand 	:= chr(27)+ chr(87)+ chr(0) 
Private Acarta  	:= chr(27)+ chr(120)+ chr(1)
Private Dcarta  	:= chr(27)+ chr(120)+ chr(0) 
Private Aitalic 	:= chr(27)+ chr(52)
Private Ditalic 	:= chr(27)+ chr(53)
Private Acompri 	:= chr(27)+ chr(15)
Private Dcompri 	:= chr(27)+ chr(18)
Private Dtodos  	:= chr(27)+ chr(64)
private APassaDupla	:= CHR(27)+"G"
private DPassaDupla	:= CHR(27)+"H"

SetPrvt("AAC,ACRA,_XMODULO,CDELFUNC,AROTINA,CCADASTRO")
SetPrvt("CCOLORANT,QTDETI,CCOMP,CPARTN,NPECAS,NCAIXAS,ofont")
SetPrvt("CDESC,CLOTE,_N1QUANETI,_N1PECAETI,CSAVEMENUH,ACA")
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
cProd		:= ''
QtdEti     := 1
cComp      := space(15)
cPartN     := space(15)
nPecas     := 0
cCaixas    := space(10)
cDesc      := space(40)
//cLote      := substr(alltrim(str(year(dDataBase))), 4, 1) + strzero(month(dDataBase), 2)
cLote      := DTOS(ddatabase) //substr(alltrim(str(year(dDataBase))), 4, 1) + strzero(month(dDataBase), 2)
_n1QuanEti := 0
_n1PecaEti := 0

cProd	:= SB1->B1_COD + " " + alltrim(SB1->B1_DESC)

DEFINE MSDIALOG oDlg1 TITLE "Gerar etiquetas" FROM 00, 00 to 150,350 PIXEL

	@ 10, 10 say cProd 								Size 200,009 COLOR CLR_BLACK PIXEL OF oDlg1
	@ 20, 10 say "Quantidade         "				Size 060,009 COLOR CLR_BLACK PIXEL OF oDlg1
	@ 20, 60 MsGet _n1PecaEti Picture "@E 99999.99" Size 050,009 COLOR CLR_BLACK PIXEL OF oDlg1
	@ 30, 10 say "Num. de Etiquetas  " 				Size 060,009 COLOR CLR_BLACK PIXEL OF oDlg1
	@ 30, 60 MsGet _n1QuanEti Picture "9999"        Size 050,009 COLOR CLR_BLACK PIXEL OF oDlg1
	@ 40, 10 say "Lote               " 				Size 060,009 COLOR CLR_BLACK PIXEL OF oDlg1
	@ 40, 60 MsGet cLote                            Size 050,009 COLOR CLR_BLACK PIXEL OF oDlg1
	
	@ 60, 80 Button "Imprimir" 	Size 037,012 PIXEL OF oDlg1 Action Confirma_2()
	//@ 60, 80 button 'Imprimir' 	Size 037,012 PIXEL OF oDlg1 Action Confirma()
	@ 60,120 Button "Sair" 		Size 037,012 PIXEL OF oDlg1 Action Close(oDlg1)

Activate Dialog oDlg1 Centered

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WSZC47    ºAutor  ³Microsiga           º Data ³  12/28/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Confirma()

Local cImpressao := ""

if _n1PecaEti <= 0
   apmsginfo("Quantidade informada esta incorreta.")
   return
endif

if _n1QuanEti <= 0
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

if _n1QuanEti <> 0
	for _i := 1 to _n1QuanEti
		aadd(aQtdEti, {_n1PecaEti})
	next _i
endif

_totalEti   := _n1QuanEti
cDESCRICAO  := SB1->B1_DESC
cCODPECA    := SB1->B1_COD    
nQUANTIDADE := _n1PecaEti     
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
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WSZC47    ºAutor  ³Microsiga           º Data ³  12/28/15   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Confirma_2()

Local cImpressao := ""

if _n1PecaEti <= 0
   apmsginfo("Quantidade informada esta incorreta.")
   return
endif

if _n1QuanEti <= 0
   apmsginfo("Quantidade informada esta incorreta.")
   return
endif

cImpressao := "Impressao com Set Device"

set( 24, "LPT1", .F. )

PrinterWin(.F.)

PreparePrint(.F., "", .F., "LPT1") 

InitPrint(1) 

setprc(0,0)

setpgeject(.F.)

nLINHA    := 0
nCONTADOR := 0
aQtdEti   := {}

if _n1QuanEti <> 0
	for _i := 1 to _n1QuanEti
		aadd(aQtdEti, {_n1PecaEti})
	next _i
endif

_totalEti   := _n1QuanEti
cDESCRICAO  := SB1->B1_DESC
cCODPECA    := SB1->B1_COD    
nQUANTIDADE := _n1PecaEti     
nORDEMB     := 0              
cOCAIXA     := " "            
cDESTINO    := "   "          
nORDEMEMB   := 1
cEMPRESA    := "Nitere"

//do case
//case SM0->M0_CODIGO == "01"
//	cEmpresa := "TECNOL."
//case SM0->M0_CODIGO == "02"
//	cEmpresa := "COMERC."                           
//case SM0->M0_CODIGO == "06"
//	cEmpresa := "MANUF."              
//endcase        

@ 000,000 		PSAY vReset                	// Reseta configuração da impressao
@ 000,pcol()	PSAY Chr(15)               	// Compressao de Impressao
@ 000,pcol() 	PSAY v6lpp					// passa para 1/6

for _i := 1 to _totalEti
	nCOLUNA     := 0
	nCONTAUX    := 1
	cIDETIQUETA := transform(_i, "999") + "/" + transform(_totalEti, "999")
      
	@ nLINHA, PCol()                    Psay Acompri + APassaDupla + Anegrito
	@ nLINHA, ET_MARGEM + nCOLUNA       Psay cEmpresa
	@ nLINHA, PCol()                    Psay DPassaDupla + Dnegrito
	@ nLINHA, PCol() + 3 				Psay padc(Alltrim(cDESCRICAO),34 - len(cIDETIQUETA), " ")

	nCOLUNA += ET_LARGURA + ET_ESPECOL + 1
    
	//@ nLINHA, nCOLUNA - (len(cIDETIQUETA)) Psay cIDETIQUETA
	@ nLINHA, nCOLUNA - (len(cIDETIQUETA)+3) Psay cIDETIQUETA
    
	nCOLUNA  := 0
	nCONTAUX := 0
	++nLINHA
	nCOLUNA  += ET_LARGURA + ET_ESPECOL + 1
    
	@ nLINHA, ET_MARGEM + 1 Psay replicate("-", nCOLUNA-2)
    
	nCOLUNA  := 0
	nCONTAUX := 0
	++nLINHA
    
	@ nLINHA, ET_MARGEM + nCOLUNA 	Psay "Codigo.:" 
    @ nLINHA, pcol() 				Psay Acompri + APassaDupla + Anegrito
    @ nLINHA, pcol() 				Psay alltrim(cCODPECA)
	@ nLINHA, pcol() 				Psay DPassaDupla + Dnegrito
    
	nCOLUNA += ET_LARGURA + ET_ESPECOL + 1
   
	@ nLINHA, pcol()				Psay " Qtde:"
	@ nLINHA, pcol()				Psay Acompri + APassaDupla + Anegrito
	@ nLINHA, pcol()	 			Psay transform(aQtdEti[_i][1], "@E 99999.99") + " " + SB1->B1_UM
	@ nLINHA, pcol() 				Psay DPassaDupla + Dnegrito
      
	nCOLUNA  := 0
	nCONTAUX := 0
	++nLINHA
    
	@ nLINHA, ET_MARGEM + nCOLUNA 	Psay "Data...: " + dtoc(Date())
	@ nLINHA, pcol()				Psay Acompri + APassaDupla + Anegrito
	@ nLINHA, pcol()				Psay "  DTT:___"
	@ nLINHA, pcol() 				Psay DPassaDupla + Dnegrito
    
	nCOLUNA += ET_LARGURA + ET_ESPECOL + 1
    
	nCOLUNA  := 0
	nCONTAUX := 0
	++nLINHA
    
	@ nLINHA, ET_MARGEM + nCOLUNA 	Psay "Resp...: " + substr(cUsuario, 7, 15)    
	@ nLINHA, pcol()				Psay Acompri + APassaDupla + Anegrito
	@ nLINHA, pcol()	 			PSAY "LOTE: " + cLOTE
	@ nLINHA, pcol() 				Psay DPassaDupla + Dnegrito

	nLINHA += (ET_ALTURA-5) + ET_ESPELIN
    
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