#INCLUDE "CALA51.ch"
#include "protheus.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CALA51   ³ Autor ³  Choite               ³ Data ³ 27/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui saldos iniciais para Grade                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Grade                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function CALA51()

Local j, k
Local bCampo   := { |nCPO| Field(nCPO) }
Private AHEADER := {} // cabecalho do getdados
Private ACOLS := {}	  // Dados dos getdados

CHKTEMPLATE("CAL")

aRotina := {{ "" ,'', 0 , 1},;
{ "" ,'', 0 , 2},;
{ "" ,'', 0 , 3},;
{ "" ,'', 0 , 4, 2},;
{ "" ,'', 0 , 5, 1} }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aProd := {{STR0001  ,"C",15,0},{STR0002 ,"C",40,0},{STR0003 ,"C",2,0},; //"COD"###"DESC"###"LOCAL"
{STR0004 ,"N",12,2},{STR0005 ,"N",12,2},{STR0006 ,"N",14,2},{"OK" ,"C",1,0}} //"QUANT"###"UNITARIO"###"SALDO"

cDbfTemp := CriaTrab(aProd,.T.)
DbUseArea(.T.,,cDbfTemp,"PRO",.F.,.F.)

DbSelectArea("PRO")
DbGoTop()

aHeader := {}
nUsado  := 8
Aadd(aHeader,{ STR0007     ,"COD" 			, "@!"  				,15, 0,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "C", "PRO", "V", "", "ÇÇ" } ) //"Codigo"
Aadd(aHeader,{ STR0008  ,"DESC"			, "@!"  				,30, 0,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "C", "PRO", "V", "", "ÇÇ" } ) //"Descricao"
Aadd(aHeader,{ STR0003  ,"LOCAL" 			, "99"  				,02, 0,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "C", "PRO", "V", "", "ÇÇ" } ) //"Local"
Aadd(aHeader,{ STR0009   ,"QUANT" 	, "9,999,999.99"    	,12, 2,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "N", "PRO", "V", "", "ÇÇ" } ) //"Qtd.Inic.Mes"
Aadd(aHeader,{ STR0010   ,"UNITARIO" 	, "@E 9,999,999.9999"   ,12, 2,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "N", "PRO", "V", "", "ÇÇ" } ) //"Vl.Unitario"
Aadd(aHeader,{ STR0011   ,"SALDO"  	, "@E 999,999,999.99"   ,14, 2,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "N", "PRO", "V", "", "ÇÇ" } ) //"Sld.Ini.Mes"
Aadd(aHeader,{ " "   ,"OK" 		 			, "!"    				,1,  0,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá", "C", "PRO", "V", "", "ÇÇ" } )

DbSelectArea("PRO")

//cLinOk        :="U_LFA18()"
cLinOk        :="AllwaysTrue()"
cTudOk        :="AllwaysTrue()"
cFieldOk      :="U_FOSALDO()"
nOpcG         := 3
nOpc          := nOpcG
nLinhas       := 5
nOpca         := 2

cMascGrad := alltrim(GETMV("MV_MASCGRD"))
cTamPai := val(substr(cMascGrad,1,at(",",cMascGrad)-1))

While .T.
	cProduto	:= space(cTamPai)
	cDescPro	:= space(30)

	// Inclui uma linha em branco
	aCols := {}
	aadd(acols,{space(15),space(30),space(2),0,0,0,space(1),.f.})
	
	DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0012) From 3,0 to 30,88 of oMainWnd //"Saldos Iniciais - Grade"
	@ 020,005 SAY OemtoAnsi(STR0007) OF oDlg PIXEL COLOR CLR_BLUE //"Codigo"
	@ 020,025 MSGET oProduto VAR cProduto PICTURE "@!" valid existcpo("SB4",cProduto,1) .AND. ExibeDesc() F3 "L42" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK
	@ 020,075 MSGET oDescPro VAR cDescPro PICTURE "@!" SIZE 100,4 OF oDlg PIXEL COLOR CLR_BLACK WHEN .F.
	
	oGetDados := MsGetDados():New(35,05,190,344,nOpcG,cLinOk,cTudOk,"",.T.,,,,,cFieldOk)
	oGetDados:nMax:= 1
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||If(TudoSaldo(),oDlg:End(),.f.),nOpca := 1}, {||nOpca := 2,oDlg:End() }) CENTER
	
	IF nOpca==1
		BEGIN TRANSACTION
		FOR K := 1 to len(acols)
			reclock("SB9",.T.)
			SB9->B9_FILIAL	:= xfilial("SB9")
			SB9->B9_COD		:= acols[k,1]
			SB9->B9_LOCAL	:= acols[k,3]
			SB9->B9_QINI	:= acols[k,4]
			SB9->B9_VINI1	:= acols[k,6]
			MsUnlock()
			
			
			// Grava SB2
			aSaldo	:= CalcEst(acols[k,1],acols[k,3],Ctod("31/12/49","ddmmyy"))
			dbSelectArea("SB2")
			DbSetOrder(1)
			dbSeek( xFilial("SB2")+acols[k,1]+acols[k,3])
			If Found()
				RecLock("SB2",.F.)
			Else
				RecLock("SB2",.T.)
				Replace B2_FILIAL With xFilial("SB2"), B2_COD With acols[k,1],;
				B2_LOCAL  With acols[k,3]
			EndIf
			
			Replace B2_QATU  With aSaldo[1] , B2_QTSEGUM With aSaldo[7],;
			B2_VATU1 With aSaldo[2] , B2_VATU2   With aSaldo[3],;
			B2_VATU3 With aSaldo[4] , B2_VATU4   With aSaldo[5],;
			B2_VATU5 With aSaldo[6]
			
			nValCm1 := aSaldo[2]/ABS(aSaldo[1]) * if(aSaldo[1]<0,-1,1)
			
			SB2->B2_CM1 := nValCm1
			
			MsUnlock()
			
		NEXT
		END TRANSACTION
	Else
		Exit
	ENDIF
End

DbSelectArea("PRO")
DbCloseArea()
FErase((cDbfTemp))

return()



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FOSALDO  ³ Autor ³  Choite               ³ Data ³ 29/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao de campo da getdados                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Grade                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
USER FUNCTION FOSALDO()
if readvar()#"M->QUANT" .AND. readvar()#"M->SALDO" .AND. readvar()#"M->LOCAL" .AND. readvar()#"M->UNITARIO"
	RETURN(.F.)
endif
if readvar()=="M->LOCAL"
	IF SB9->(DbSeek(xFilial("SB9")+acols[n,1]+M->LOCAL))
		Alert(STR0013) //"Produto+Local ja existe em Saldo Iniciais"
		RETURN(.F.)
	ENDIF
endif

if readvar()=="M->UNITARIO"
	M->SALDO := M->UNITARIO * acols[n,4]
	acols[n,6] := M->SALDO
endif

if readvar()=="M->QUANT"
	M->SALDO := M->QUANT * acols[n,5]
	acols[n,6] := M->SALDO
endif



return(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TudoSaldo³ Autor ³  Choite               ³ Data ³ 29/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao geral de inclusao de saldos inciiais             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Grade                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
static FUNCTION TudoSaldo
RETURN(.T.)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ExibeDesc ³ Autor ³  Choite               ³ Data ³ 29/11/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe dados na tela                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Especifico para Grade                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ExibeDesc()
DbSelectArea("SB4")
DbSetOrder(1)
IF DbSeek(xFilial("SB4")+cProduto)
	cDescPro := SB4->B4_DESC
	oDescPro:refresh()
ENDIF

DbSelectArea("SB9")
DbSetOrder(1) //B9_COD+B9_LOCAL

DbSelectArea("SB1")
DbSetOrder(1)
IF DbSeek(xFilial("SB1")+cProduto)
	acols := {}
	WHILE !eof() .AND. cProduto==substr(SB1->B1_COD,1,cTamPai)
		// NAO CARREGAR SE EXISTIR NO SB9
		IF !SB9->(DbSeek(xFilial("SB9")+SB1->B1_COD+SB1->B1_LOCPAD))
			aadd(aCols,{SB1->B1_COD,SB1->B1_DESC,SB1->B1_LOCPAD,0,0,0,space(1),.F.})
		ENDIF
		DbSkip()
	END
	oGetDados:nMax:= len(acols)
	oGetDados:oBrowse:Refresh()
ENDIF

RETURN(.T.)
