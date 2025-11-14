#INCLUDE "SM2A120.ch"
#Include 'SM2A120.CH'
#Include 'PROTHEUS.CH'
#Include 'SDIC.CH'

#Define cEol Chr(13)+Chr(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     SM2A120   ³ Autor ³ Rafael O. de Almeida  ³ Data ³ 19/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao de Grade de Produtos                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function SM2A120()
/*****************
* Grade de Produto
*
***/
Local cMascGrd := GetMv('MV_MASCGRD')

Private nOpcA  := 0

Private cCadastro	:= OemToAnsi(STR0001)		 //"Grade de Produtos"
Private aCampos		:= {}
Private nTamRef		:= Val(Substr(cMascGrd,1,2))
Private nTamLin		:= Val(Substr(cMascGrd,4,2))
Private nTamCol		:= Val(Substr(cMascGrd,7,2))
Private aAlter 		:= {}
Private aCols		:= {}
Private aDeleta 	:= {}
Private aRotina		:= menudef()

Return mBrowse('SB4',cCadastro,aRotina)

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{STR0002	,'AxPesqui'	,1})  //"Pesquisar"
Aadd(aRotina,{STR0003	,'A120Visual'	,2})  //"Visualizar"
Aadd(aRotina,{STR0004	,'A120Inclui'	,3})  //"Incluir"
Aadd(aRotina,{STR0005	,'A120Altera'	,4})  //"Alterar"
Aadd(aRotina,{STR0006	,'A120Exclui'	,5})   //"Excluir"

return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A120Visual³ Autor ³ Rafael O. de Almeida  ³ Data ³ 01/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de visualizacao p/ Grade de Produtos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120Visual()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A120Visual()

Local oDlg := MontaTela()

Activate MsDialog oDlg On Init ( EnchoiceBar(oDlg,{||oDlg:End()},{||oDlg:End()}))

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A120Inclui³ Autor ³ Rafael Almeida	    ³ Data ³ 02/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de inclusao de Grade de Produtos                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void A120Inclui()                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A120Inclui()
/********************
* Inclusão da Grade.
*
***/                
Local aAreaOld := GetArea()
Local lRetorno:=.T.
Local nOpca	:= 0

Local oDlg
Local oGetGrd

Private cLinha
Private cColuna                

Private aSize    	:= MsAdvSize()
Private aInfo    	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
Private aObjects 	:= {}
Private aPosObj  	:= {}

Private aHeader := {}
Private aCols	:= {}      

INCLUI := .T.
dbSelectArea('SB4')
dbSetOrder(1)

lRetorno := A120MASC()
If !lRetorno
	Return .F.
Endif

AAdd( aObjects, { 100, 180, .T., .f.} )
AAdd( aObjects, { 90, 100, .T., .T. } )

aSize	:= MsAdvSize()
aInfo	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj	:= MsObjSize(aInfo,aObjects,.T.)

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL

	oDlg:lMaximized := .F.	
	oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],'SB4',3)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 1,If(VldObrigat('SB4'),A120GetInc(),nOpca:=2),;
If(nOpca==1,oDlg:End(),.F.) },{||oDlg:End()})

If __lSx8
	If nOpcA == 1
		ConfirmSx8()
	Else
		RollBackSx8()
	EndIf
EndIf             

RestArea(aAreaOld)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A120Altera³ Autor ³ Rafael Almeida        ³ Data ³ 11/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de alteracao de Grade de Produtos                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ A120Altera()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A120Altera()
/********************
* Altera Grade.
*
***/                
Local aAreaOld := GetArea()
Local nOpca   := 0
Local lRetorno:=.T.

Local oDlg
Local oGetGrd

Private cLinha
Private cColuna                

Private aSize    	:= MsAdvSize()
Private aInfo    	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
Private aObjects 	:= {}
Private aPosObj  	:= {}

dbSelectArea('SB4')
dbSetOrder(1)

lRetorno := A120MASC()
If !lRetorno
	Return .F.
Endif

AAdd( aObjects, { 100, 180, .T., .f.} )
AAdd( aObjects, { 90, 100, .T., .T. } )

aSize	:= MsAdvSize()
aInfo	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
aPosObj	:= MsObjSize(aInfo,aObjects,.T.)

DEFINE MSDIALOG oDlg TITLE OemToAnsi(cCadastro) From aSize[7],0 TO aSize[6],aSize[5] OF oMainWnd PIXEL

	oDlg:lMaximized := .F.	
	oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],'SB4',4)

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpca := 1,If(VldObrigat('SB4'),A120GetInc(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) },{||oDlg:End()})

Return nOpca


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A120Exclui³ Autor ³ Rafael Almeida        ³ Data ³ 11/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de delecao de Grade de Produtos                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120Exclui()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A120Exclui(cAlias,nReg,nOpcx) 
Local lOk	 := .F.
Local cRadical := ''
Local oDlg

dbSelectArea('SB4')
cRadical := SB4->B4_COD

oDlg := MontaTela()

Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{||nOpca:=2,lOk := DeletGrid(SB4->B4_COD),oDlg:End()},{||oDlg:End()})

If lOk              
	Begin Transaction
		/*Exclui o cadastro do produto.*/
		cFilSb1 := xFilial('SB1')
		
		dbSelectArea('SB1')
		dbSetOrder(1)
		dbSeek(cFilSb1+cRadical)
		While SB1->(!Eof()) .And. (SubStr(SB1->B1_CODPROD,1,nTamRef) == cRadical) .And. (cFilSb1 == SB1->B1_FILIAL)
			If SB1->B1_GRADE == 'S'
				RecLock('SB1',.F.)
				SB1->(dbDelete())
				SB1->(MsUnlock())
			EndIf
			
			SB1->(dbSkip())
		EndDo
		                  
		/*Exclui a grade.*/
		dbSelectArea('SB4')
		dbSetOrder(1)
		dbSeek(xFilial('SB4')+cRadical)
 		If SB4->(!Eof())      
			RecLock('SB4',.F.)
			SB4->(dbDelete())
			SB4->(MsUnlock())
			
		EndIf
	End Transaction
	
EndIf

dbSelectArea('SB4')

Return nOpca

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A120GetInc³ Autor ³ Rafael Almeida        ³ Data ³ 11/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa da getdados da inclusao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A120GetInc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A120GetInc()  
/********************
*
*
**/     
Local aAreaOld :=  GetArea()
Local oDlg

Private aHeader	:= {}
Private aCols	:= {}
Private oGetGrd

Help := .T.

cLinha  := M->B4_LINHA
cColuna := M->B4_COLUNA

dbSelectArea('SB4')

MontaGrade(@aHeader,@aCols,cLinha,cColuna,'','')
If Altera
	LoadGrade(aHeader,@aCols,SB4->B4_COD)
EndIf

Define MsDialog oDlg Title cCadastro From 9,0 To 28,80 Of oMainWnd
	@ 1.4 ,.8  Say OemToAnsi(STR0007) 		 //"Codigo: "
	@ 1.4 ,4   Say M->B4_COD

	oGetGrd  := MsGetDados():New(32,1,133,315,aHeader,3,,,'A120LinOk','A120GrdOk',,,,,Len(aCols),,,,)  
	
	oGetGrd:aCols := aCols
	oGetGrd:refresh()
	nOpca := 0
Activate MsDialog oDlg On Init EnchoiceBar(oDlg,{||nOpca:=1,If(oGetGrd:TudoOk(),oDlg:End(),nOpca := 0)},{||oDlg:End()})

If nOpcA == 1

	lRet:=A120GrdOk()
	If !lRet
		Return nOpca
	Endif

	Begin Transaction
		A120Grava()
	End Transaction
EndIf

Help:=.F.                  

RestArea(aAreaOld)

Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A120LinOk ³ Autor ³ Rafael Almeida	    ³ Data ³ 11/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica se a linha digitada esta' Ok                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A120LinOk(o)
/********************
*
*
***/
Local lRet := .T.
Local nLinhas:=0,nColunas:=0
Local n := oGetGrd:nAt

If aCols[n][Len(Acols[n])]
	For nColunas:=2 to Len(aHeader)
		cProduto := Substr(M->B4_COD,1,nTamRef) + aCols[n][1] + Substr(aHeader[nColunas][1],2, nTamCol)
		cProduto := cProduto + Space(15 - Len(cProduto) )
		If aCols[n][nColunas] == 'X'
			lRet:=DeletGrid(cProduto)
			If !lRet
				Exit
			Endif
		Endif
	Next
	If !lRet
		aCols[n][Len(aCols[n])] := .F.
		#IFNDEF WINDOWS
			o:RefreshCurrent()
		#ENDIF

	Endif
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe pelo menos um campo preenchido  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nColunas:=2 to Len(aHeader)
		For nLinhas:=1 to Len(aCols)
			If !Empty(aCols[nLinhas][nColunas] )
				lRet:=.T.
				Exit
			Endif
		Next nLinhas
		If lRet
			Exit
		Endif
	Next nColunas
	If !lRet .And. Empty(M->B4_COD)
		lRet:=.T.
	Endif
Endif
Return lRet


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A120GrdOk ³ Autor ³ Rafael Almeida        ³ Data ³ 10/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se tem algum ponto de grade preenchido            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A120GrdOk()       
/*******************
*
*
***/
Local lRetorno	:= .F.
Local nColunas	:= 1 
Local nLinhas	:= 1 

For nColunas := 2 to Len(aHeader)
	For nLinhas:=1 to Len(aCols)
		If	!Empty(aCols[nLinhas][nColunas])
			lRetorno := .T.
			Exit
		Endif
	Next 

Next 

If !lRetorno        
	Aviso(STR0008,STR0009+cEol+; //"Atencao"###"A grade está vazia!"
		  STR0010,{STR0011}) //"Selecione pelo menos um item para a grade"###"Ok"
Endif

Return lRetorno

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A120Masc  ³ Autor ³ Rafael Almeida        ³ Data ³ 10/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao da Mascara                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMSA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A120MASC()   
/******************
*
*
***/
Local lRetorno:=.T.
  
dbSelectArea('SB1')
If nTamRef+nTamLin+nTamCol > Len(SB1->B1_CODPROD)
	Aviso(STR0008,STR0012,{STR0011}) //"Atencao"###"Verifique a máscara da grade de produto."###"Ok"
	lRetorno := .F.
Endif            

Return lRetorno


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MontaGrade ³ Autor ³ Rafael Almeida        ³ Data ³ 10/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader e aCols para grade                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array de cabeçalho.                                ³±±
±±³            ExpA2 = Array de Itens.                                    ³±±
±±³            ExpC3 = Codigo da linha da grade.                          ³±±
±±³            ExpC4 = Codigo da coluna da grade.                         ³±±
±±³            ExpC5 = Alias para a montagem.                             ³±±
±±³            ExpC6 = Radical do produto.                                ³±±
±±³            ExpC7 = Se é Ordem de Producao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMSA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MontaGrade(aHeaderG,aColsG,cCodLin,cCodCol,cAlias,cRadical,lOp)    
/****************************************************************
* Monta aHeader e aCols para definição da grade.
*
***/          
Local aAreaOld	:= GetArea()   
Local cChave	:= ''
Local nConCol	:= 1 
Local nConLin	:= 1         
Local nXi		:= 1  
Local cCampo	:= ''       
Local cFilSb1 	:= xFilial('SB1')  
Local cFilSbv 	:= xFilial('SBV')
Local aLinhas	:= {}
Local aColunas	:= {}
Local cMascGrd	:= GetMv('MV_MASCGRD')
Local cLinha	:= ''
Local cColuna	:= ''

Local nTamRad	:= Val(Substr(cMascGrd,1,2))
Local nTamLin	:= Val(Substr(cMascGrd,4,2))
Local nTamCol	:= Val(Substr(cMascGrd,7,2))

Default lOp     := .F.

aadd(aHeaderG,{'---','COL_0','@!',02,0,'.F.','','N','','','','','',.F.,'.F.',{} })   

dbSelectArea('SBV')
dbSetOrder(1)//Filial+Tabela+Chave     

If !Empty(cAlias)
	Do Case
		Case cAlias == 'SC1'       
			cCampo := 'C1_QUANT'   
		Case cAlias == 'SC6'
			cCampo := 'C6_QUANT'   
		Case cAlias == 'SC8'
			cCampo := 'C8_QUANT'   
		Case cAlias == 'SD1'       
			cCampo := 'D1_QUANT'   			
		Case cAlias == 'SD2'       
			cCampo := 'D2_QUANT'   			
		Case cAlias == 'SC2'       
			cCampo := 'C2_QUANT'   			
	EndCase
		
	dbSelectArea('SB1')
	dbSetOrder(1)
	dbSeek(cFilSb1+cRadical)    
	While SB1->(!Eof()) .And. cFilSb1 == SB1->B1_FILIAL .And. SubStr(SB1->B1_CODPROD,1,nTamRad) == cRadical
		If SB1->B1_GRADE <> 'S'
			SB1->(dbSkip())
			Loop
		EndIf         
		cLinha	:= SubStr(SB1->B1_CODPROD,nTamRad+1,nTamLin)
		cColuna	:= SubStr(SB1->B1_CODPROD,nTamRad+nTamLin+1,nTamCol)
		If aScan(aLinhas,cLinha) == 0
			aadd(aLinhas,cLinha)
		EndIf

		If aScan(aColunas,cColuna) == 0	
			aadd(aColunas,cColuna)
		EndIf

		SB1->(dbSkip())
	EndDo
	
		SBV->(dbSeek(cFilSbv+cCodCol))    
		While !(SBV->(Eof())) .And. (SBV->BV_TABELA == cCodCol) .And. (cFilSbv == SBV->BV_FILIAL )   
			
			If aScan(aColunas,AllTrim(SBV->BV_CHAVE)) == 0
				SBV->(dbSkip())
				Loop

			EndIf
			cChave := '.'+AllTrim(SBV->BV_CHAVE)+'.' 	
			
			aadd(aHeaderG,{cChave,;
					  	'COL_'+AllTrim(Str(nConCol)),;
						Iif(Left(FieldDic(cCampo,SD_FPICTURE,cAlias),1)<>'F',FieldDic(cCampo,SD_FPICTURE,cAlias),&(FieldDic(cCampo,SD_FPICTURE,cAlias))),;
						FieldDic(cCampo,SD_FSIZE,cAlias),;
						FieldDic(cCampo,SD_FDECIMAL,cAlias),;  
						'FVldPrdGrd()',;
						'',;
						FieldDic(cCampo,SD_FTYPE,cAlias),;
						FieldDic(cCampo,SD_FCONPAD,cAlias),;              
						'',;
						FieldDic(cCampo,SD_FCOMBOBOX,cAlias),;    
						FieldDic(cCampo,SD_FINITPAD,cAlias),;
						.F.,;
						FieldDic(cCampo,SD_FVISUAL,cAlias),;
						FieldFunction(FieldDic(cCampo,SD_FWHEN,cAlias),VM_INSERT),;
						AClone(FieldDic(cCampo,SD_FTRIGGER,cAlias))})
								
			nConCol++
			SBV->(dbSkip())
		EndDo

		SBV->(dbSeek(cFilSbv+cCodLin))    
		While !(SBV->(Eof())) .And. (SBV->BV_TABELA == cCodLin) .And. (cFilSbv == SBV->BV_FILIAL )   
			If aScan(aLinhas,AllTrim(SBV->BV_CHAVE)) == 0
				SBV->(dbSkip())
				Loop

			EndIf
			Aadd(aColsG,Array(Len(aHeaderG)+1))
			For nXi := 1 To Len(aHeaderG)+1
				If (nXi == 1)
					aColsG[nConLin][1] := AllTrim(SBV->BV_CHAVE)
				ElseIf (nXi == Len(aHeaderG)+1)
					aColsG[nConLin][Len(aHeaderG)+1] := .F.       
				Else	 
					aColsG[nConLin][nXi] := 0
		
				EndIf
			Next
					
			nConLin++
			SBV->(dbSkip())
		EndDo

Else

	/*Preenchimento do aHeaderG*/
	SBV->(dbSeek(cFilSbv+cCodCol))    
	While !(SBV->(Eof())) .And. (SBV->BV_TABELA == cCodCol) .And. (cFilSbv == SBV->BV_FILIAL )
		cChave := '.'+AllTrim(SBV->BV_CHAVE)+'.'           
		aadd(aHeaderG,{cChave,'COL_'+AllTrim(Str(nConCol)),'',01,0,'FRet_X()','','C','','','','','',.F.,'.T.',{}})
		nConCol++
	
		SBV->(dbSkip())
	EndDo   
	
	
	/*Preenchimento do aColsG*/
	SBV->(dbSeek(xFilial('SBV')+cCodLin))      
	While !(SBV->(Eof())) .And. (SBV->BV_TABELA == cCodLin)    
		Aadd(aColsG,Array(Len(aHeaderG)+1))
		For nXi := 1 To Len(aHeaderG)+1
			If (nXi == 1)
				aColsG[nConLin][1] := AllTrim(SBV->BV_CHAVE)
			ElseIf (nXi == Len(aHeaderG)+1)
				aColsG[nConLin][Len(aHeaderG)+1] := .F.       
			Else	 
				aColsG[nConLin][nXi] := Space(01)          
	
			EndIf
		Next
				
		nConLin++
		SBV->(dbSkip())
	EndDo   
EndIf	

RestArea(aAreaOld)

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LoadGrade  ³ Autor ³ Rafael Almeida        ³ Data ³ 10/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega aHeader e aCols para grade                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMSA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LoadGrade(aHeader,aCols,cRadical)
/****************************************
*
*
***/
Local cLinha	:= ''  
Local cColuna	:= ''
Local nQtdCol	:= Len(aHeader)
Local nQtdLin	:= Len(aCols)
Local nXi 		:= 1
Local nXj 		:= 1

dbSelectArea('SB1')
dbSetOrder(1)

For nXi := 2 To nQtdCol
	For nXj := 1 To nQtdLin
		cColuna := SubStr(aHeader[nXi][1],2,nTamCol)
		cLinha	:= SubStr(aCols[nXj][1],1,nTamLin)
		SB1->(dbSeek(xFilial('SB1')+cRadical+cLinha+cColuna))
		If SB1->(!Eof())
			aCols[nXj][nXi] := 'X'
		EndIf
		
	Next

Next

Return Nil       
                       
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DeletGrid ³ Autor ³ Rafael Almeida        ³ Data ³ 10/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a grade pode ser excluída                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMSA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DeletGrid(cRadical)
/***************************
*
*
**/
Local aAreaOld := GetArea()

/*Validações para exclusão do produto*/
dbSelectArea('SB2')
dbSetOrder(1)
dbSeek(xFilial('SB2')+cRadical)
If SB2->(!Eof())
	MsgStop(STR0013+cEol+; //"Produto não pode ser excluído!"
			STR0014) //"Ocorreram movimentações para este produto."
	Return(.F.)
	
EndIf        

dbSelectArea('SC6')
dbSetOrder(2)
dbSeek(xFilial('SC6')+cRadical)
If SC6->(!Eof())
	MsgStop(STR0013+cEol+; //"Produto não pode ser excluído!"
			STR0014) //"Ocorreram movimentações para este produto."
	Return(.F.)
	
EndIf

dbSelectArea('SC8')
dbSetOrder(3)
dbSeek(xFilial('SC8')+cRadical)
If SC8->(!Eof())         
	MsgStop(STR0013+cEol+; //"Produto não pode ser excluído!"
			STR0014) //"Ocorreram movimentações para este produto."
	Return(.F.)
	
EndIf 

dbSelectArea('SD1')
dbSetOrder(3)
dbSeek(xFilial('SD1')+cRadical)
If SD1->(!Eof()) 
	MsgStop(STR0013+cEol+; //"Produto não pode ser excluído!"
			STR0014) //"Ocorreram movimentações para este produto."
	Return(.F.)
	
EndIf 

dbSelectArea('SD2')
dbSetOrder(3)
dbSeek(xFilial('SD2')+cRadical)
If SD1->(!Eof())   
	MsgStop(STR0013+cEol+; //"Produto não pode ser excluído!"
			STR0014) //"Ocorreram movimentações para este produto."
	Return(.F.)
	
EndIf              

dbSelectArea('SD3')
dbSetOrder(1)
dbSeek(xFilial('SD3')+cRadical)
If SD1->(!Eof())
	MsgStop(STR0013+cEol+; //"Produto não pode ser excluído!"
			STR0014) //"Ocorreram movimentações para este produto."
	Return(.F.)
	
EndIf  

dbSelectArea('SG1')
dbSetOrder(1)
dbSeek(xFilial('SG1')+cRadical)
If SD1->(!Eof())          
	MsgStop(STR0013+cEol+; //"Produto não pode ser excluído!"
			STR0014) //"Ocorreram movimentações para este produto."
	Return(.F.)
	
EndIf       

dbSelectArea('SBX')
dbSetOrder(1)
dbSeek(xFilial('SBX')+cRadical)
If SD1->(!Eof())                 
	MsgStop(STR0013+cEol+; //"Produto não pode ser excluído!"
			STR0014) //"Ocorreram movimentações para este produto."
	Return(.F.)
	
EndIf               

RestArea(aAreaOld)

Return(.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GetGrade   ³ Autor ³ Rafael Almeida        ³ Data ³ 12/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chama a montagem da grade de acordo com o cadastro         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMSA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                           
Function GetGrade(cAlias, cGrade, lOp)
Local cMascGrd 	:= GetMv('MV_MASCGRD')
Local nTamRad	:= Val(Substr(cMascGrd,1,2))
Local nTamLin	:= Val(Substr(cMascGrd,4,2))
Local nTamCol	:= Val(Substr(cMascGrd,7,2))
Local aAreaOld	:= GetArea()
Local aColsOri	
Local aHeadOri	
Local cVarCodPrd:= ReadVar()
Local cItem     := ""
Local cModelDet := ""
Local cPreCpo   := ""
Local cCodProd  := ""
Local nPosQtdPrd:= 0   
Local nPosCodPrd:= 0  
Local nPosUndMed:= 0
Local nPosItmPed:= 0
Local nPosPrcUni:= 0
Local nPosPrcTot:= 0    
Local nPosDscPrd:= 0  
Local nPosArmPrd:= 0
Local nPosSegUM	:= 0           
Local nPosQtdSeg:= 0
Local nTamAcOri	:= 0
Local nTamAhOri	:= 0
Local nTamAhAux	:= 0
Local nCntLin	:= 1
Local nXi		:= 1
Local nXj 		:= 1
Local nVlrUnt	:= CriaVar('SC6','C6_PRCUNI')
Local oModel    := FWModelActive()
Local oView      
Local oModelDet  
Local aErro     := {}

Private aColsAux := {}
Private aHeadAux := {}     
Private cRadical	:= ''
Private cCadastro	:= STR0001 //"Grade de Produtos"
Private nOpca		:= 0
Private oGetGrd

Default cAlias := ''  
Default cGrade := ''
Default lOp    := .F.

cRadical	:= IIf(Empty(cGrade), SubStr(&cVarCodPrd,1,nTamRad), IIf(Len(cGrade) > nTamRad,SubStr(cGrade,1,nTamRad),cGrade) )	

If !lOp
	If Type('oGetDados:aCols') == 'U'
	
		If oModel:GetId() == "SM4M010"
			cModelDet  := "SC6DETAIL"
			cPreCpo    := "C6"
		ElseIf oModel:GetId() == "SM4M030"
			cModelDet  := "SD2DETAIL"
			cPreCpo    := "D2"
		ElseIf oModel:GetId() == "SM2M030"
			cModelDet  := "SC8DETAIL"
			cPreCpo    := "C8"
		ElseIf oModel:GetId() == "SM2M010MVC"
			cModelDet  := "SC1DETAIL"
			cPreCpo    := "C1"
		ElseIf oModel:GetId() == "SM2M040"
			cModelDet  := "SD1DETAIL"
			cPreCpo    := "D1"			
		EndIf
		
		oView                := FWViewActive()
		oModelDet            := oModel:GetModel( cModelDet )
		aColsOri	         := oModelDet:aCols
		aHeadOri	         := oModelDet:aHeader     
		nTamAcOri	         := Len(oModelDet:aCols)   
		nTamAhOri	         := Len(oModelDet:aHeader)				   
	Else
		aColsOri	:= oGetDados:aCols
		aHeadOri	:= oGetDados:aHeader     
		nTamAcOri	:= Len(oGetDados:aCols)   
		nTamAhOri	:= Len(oGetDados:aHeader)   
	EndIf
EndIf

dbSelectArea('SB1')                   
dbSetOrder(1)                         

dbSelectArea('SB4')
dbSetOrder(1)


SB1->(dbSeek(xFilial('SB1')+cRadical))
If SB1->(Eof()) .Or. SB1->B1_GRADE <> 'S' .Or. (Len(cRadical) <> nTamRad)
	Return .T.
EndIf
      
Do Case
	Case cAlias == 'SC1'                                
		nPosQtdPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C1_QUANT'})       
		nPosCodPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C1_CODPROD'})      
		nPosUndMed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C1_CODUM'})
		nPosItmPed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C1_ITEM'})  
		nPosDscPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C1_DESCRI'})   
		nPosArmPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C1_LOCAL'})    
		nPosSegUM := aScan(aHeadOri,{|x|Alltrim(x[2])=='C1_SEGUM'})   
		nPosQtdSeg:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C1_UNSVEN'})       
		
	Case cAlias == 'SC6'                                
		nPosQtdPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_QUANT'})       
		nPosCodPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_CODPROD'})      
		nPosUndMed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_CODUM'})
		nPosItmPed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_ITEM'})  
		nPosPrcUni:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_PRCUNI'})    
		nPosPrcTot:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_TOTAL'})    
		nPosArmPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_LOCAL'})    
		nPosDscPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_DESCRI'})   
		nPosSegUM := aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_SEGUM'})    
		nPosQtdSeg:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C6_UNSVEN'})       
		
	Case cAlias == 'SC8'                                
		nPosQtdPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_QUANT'})       
		nPosCodPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_CODPROD'})      
		nPosUndMed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_CODUM'})
		nPosItmPed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_ITEM'})  
		nPosPrcUni:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_PRCUNI'})    
		nPosPrcTot:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_TOTAL'})    
		nPosDscPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_DESCRI'})    
		nPosArmPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_LOCAL'})    
		nPosSegUM := aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_SEGUM'})    
		nPosQtdSeg:= aScan(aHeadOri,{|x|Alltrim(x[2])=='C8_UNSVEN'})       

	Case cAlias == 'SD1'                                
		nPosQtdPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_QUANT'})       
		nPosCodPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_CODPROD'})      
		nPosUndMed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_CODUM'})
		nPosItmPed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_ITEM'})  
		nPosPrcUni:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_PRCUNI'})    
		nPosPrcTot:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_TOTAL'})    
		nPosArmPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_LOCAL'})    
		nPosDscPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_DESCRI'})    
		nPosSegUM := aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_SEGUM'})    
		nPosQtdSeg:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D1_UNSVEN'})       

	Case cAlias == 'SD2'                                
		nPosQtdPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D2_QUANT'})       
		nPosCodPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D2_CODPROD'})      
		nPosUndMed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D2_CODUM'})
		nPosItmPed:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D2_ITEM'})  
		nPosPrcUni:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D2_PRCUNI'})    
		nPosPrcTot:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D2_TOTAL'})    
		nPosArmPrd:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D2_LOCAL'})    
		nPosSegUM := aScan(aHeadOri,{|x|Alltrim(x[2])=='D2_SEGUM'})    
		nPosQtdSeg:= aScan(aHeadOri,{|x|Alltrim(x[2])=='D2_UNSVEN'})       

EndCase              

If SB4->(dbSeek(xFilial('SB4')+cRadical))

	cCodCol := SB4->B4_COLUNA
	cCodLin := SB4->B4_LINHA
	
	MontaGrade(@aHeadAux,@aColsAux,cCodLin,cCodCol,cAlias,cRadical,lOp)
	
	If GetRemoteType() <> -1 //REST == -1
		Define MsDialog oDlg Title cCadastro From 100,111 TO 380,740 Of oMainWnd PIXEL
		
			If !(cAlias $ 'SC1') .And. !lOp
				SB1->(dbSeek(xFilial('SB1')+cRadical))
				nVlrUnt := SB1->B1_PRV1
				@19,011 Say 	STR0015 	Size 28,07 Pixel	 //"Vlr. Unit.:"
				@19,035 MsGet 	nVlrUnt Picture '@E 999,999,999,999.99' Of oDlg Pixel Size 50,08
			EndIf
			
			oGetGrd  := MsGetDados():New(35,1,138,315,aHeadAux,4,,,'AllWaysTrue()','AllWaysTrue()',,,,,Len(aColsAux),,,,) 				
			
			oGetGrd:aCols := aColsAux
			oGetGrd:Refresh()
		Activate MsDialog oDlg CENTER On Init EnchoiceBar(oDlg,{||nOpca:=1,If(oGetGrd:TudoOk(),oDlg:End(),nOpca := 0)},{||oDlg:End()})
	ElseIf VlType(oModelDet) == "O" .And. oModelDet:GetId() == "SM2M040"
	
		nVlrUnt := oModelDet:GetValue("D1_QUANT")
		nOpca 	:= 1
	
	EndIf
	
	If nOpca == 1
	
		If lOp
			DbSelectArea("SG1")
			DbSetOrder(1)
			
			lAtuVarMem := .T.
			aColsAux := AClone(oGetGrd:aCols)
			inclui := .F.
			altera := .T.
			nTamAhAux := Len(aHeadAux)
	
			For nXj := 1 To Len(aColsAux) 
				If !(aColsAux[nXj][nTamAhAux+1])
					For nXi := 2 To nTamAhAux
						If aColsAux[nXj][nXi] > 0
							cCodPrd := cRadical+SubStr(aColsAux[nXj][1],1,nTamLin)+SubStr(aHeadAux[nXi][1],2,nTamCol)
							If M->C2_QUANT == 0
				                M->C2_CODPROD := cCodPrd  // Carga na primeira variável de memoria do GET aberto
								If SB1->(dbSeek(xFilial('SB1')+cCodPrd))
									M->C2_LOCAL := SB1->B1_LOCAL
									M->C2_CODUM := SB1->B1_CODUM
								EndIf
								M->C2_QUANT   := aColsAux[nXj][nXi]
							Else
								// Informar OPs...
								If Type("aOpGrade") == "A"
									cCodProd   := ""
									nQuant     := 0
	
					                cCodProd   := cCodPrd  // Carga na primeira variável de memoria do GET aberto
					                
									If SB1->(dbSeek(xFilial('SB1')+cCodProd))
										If SB1->B1_ATIVO == '2'
											Help(2,"M3060GRADE",STR0026,STR0027 + cCodProd) //"Produto Inativo."###"Verifique cadastro de produto "
											cCodProd := ""
										EndIf
									Else
										Help(2,"M3060GRADE",STR0028,STR0027 + cCodProd) //"Produto não existe."###"Verifique cadastro do produto "
										cCodProd := ""
									EndIf
									
									If !SG1->(dbSeek(xFilial('SG1')+cCodPrd))
										Help(2,"M3060GRADE",STR0029 + cCodProd,STR0030) //"Não existe estrutura para o produto "###"Verifique cadastro de estrutura de produto."
										cCodProd := ""
									EndIf
	
									If !Empty(cCodProd)
										nQuant     := aColsAux[nXj][nXi]
										aAdd(aOpGrade, {cCodProd, nQuant})
									EndIf
								EndIf
							EndIf
			   			EndIf
					Next nXi
	   			EndIf
			Next nXj
		ElseIf ValType(oModel) == "O" .And. oModel:GetID() $ "SM2M030|SM2M040|SM4M010|SM4M030"
			oView      := FWViewActive()
			oModelDet  := oModel:GetModel( cModelDet )
	
			lAtuVarMem := .T.
			nCntLin    := oModelDet:GetQtdLine()
			inclui := .F.
			altera := .T.
			nTamAhAux  := Len(aHeadAux)                
			nI         := oModelDet:GetLine()
			aColsAux   := AClone(oGetGrd:aCols)
			
			DbSelectArea("SF4")
			DbSetOrder(1)
			
			For nXj := 1 To Len(aColsAux) 
				If !(aColsAux[nXj][nTamAhAux+1])
					For nXi := 2 To nTamAhAux
						If aColsAux[nXj][nXi] > 0
							cItem := oModel:GetValue(cModelDet, cPreCpo+"_ITEM")
							If oModelDet:GetQtdLine() < nCntLin  
								//oGetDados:LinhaOk()
								If nI == oModelDet:AddLine()
									aErro := oModel:GetErrorMessage()
									Help(2,aErro[5],aErro[6], "")
								Else
									cItem := Soma1(cItem)
									nI := oModelDet:GetLine()
								EndIf
							Else
								oModelDet:GoLine(nCntLin)
							EndIf              
			
							cCodPrd := cRadical+SubStr(aColsAux[nXj][1],1,nTamLin)+SubStr(aHeadAux[nXi][1],2,nTamCol)
			                If nCntLin == oModelDet:GetLine() .And. lAtuVarMem
				                &cVarCodPrd := cCodPrd  // Carga na primeira variável de memoria do GET aberto
				                lAtuVarMem := .F.
				   			EndIf
	
							If SB1->(dbSeek(xFilial('SB1')+cCodPrd))
								
								If !Empty(SB1->B1_TS)
						   			If cAlias $ "SC6|SD2|SC8|SD1"
										MaFisIniLoad(nI)	
									EndIf
			
									oModel:LoadValue(cModelDet, cPreCpo+"_ITEM", cItem)
									oModel:SetValue(cModelDet, cPreCpo+"_CODPROD", cCodPrd)
			
									oModel:SetValue(cModelDet, cPreCpo+"_QUANT", aColsAux[nXj][nXi])
									
									oModel:SetValue(cModelDet, cPreCpo+"_PRCUNI", nVlrUnt)
									
									oModel:SetValue(cModelDet, cPreCpo+"_TES", SB1->B1_TS)
			
						   			If cAlias $ "SC6|SD2|SC8|SD1"
										MaFisEndLoad(nI)
									EndIf
									nCntLin++
								Else
									Help(2,"TES","TES não configurada para o produto " + cCodPrd)
								EndIf	
							EndIf	
						EndIf		
					Next
				EndIf
			Next            
		Else
			lAtuVarMem := .T.
			aColsAux   := AClone(oGetGrd:aCols)
			oGetDados:nMode := 4   
			inclui     := .F.
			altera     := .T.
			nCntLin    := Len(oGetDados:aCols)
			bGotFocBkp := oGetDados:oBrowse:bGotFocus
			nTamAhAux  := Len(aHeadAux)                
			nI         := oGetDados:nAt
		
			For nXj := 1 To Len(aColsAux) 
				If !(aColsAux[nXj][nTamAhAux+1])
					For nXi := 2 To nTamAhAux
						If aColsAux[nXj][nXi] > 0
							If Len(oGetDados:aCols) < nCntLin  
								//oGetDados:LinhaOk()
								Eval(oGetDados:oBrowse:bGotFocus)
								oGetDados:AddLine(.T.)
								oGetDados:SetArray()   
								nI := oGetDados:nAt
							EndIf              
			
							cCodPrd := cRadical+SubStr(aColsAux[nXj][1],1,nTamLin)+SubStr(aHeadAux[nXi][1],2,nTamCol)
			                If nCntLin == oGetDados:nAt .And. lAtuVarMem
				                &cVarCodPrd := cCodPrd  // Carga na primeira variável de memoria do GET aberto
				                lAtuVarMem := .F.
				   			EndIf
				   			If cAlias $ 'SC6/SD2/SD1/SC8'
								MaFisIniLoad(nI)	
							EndIf
							SB1->(dbSeek(xFilial('SB1')+cCodPrd))
							oGetDados:aCols[nCntLin][nPosCodPrd] := cCodPrd 
							If cAlias $ 'SC6/SD2/SD1/SC8'
								MaFisAlt('IT_PRODUTO',cCodPrd,nI)			
								MaFisLoad('IT_PRODUTO',cCodPrd,nI)
							EndIf
							oGetDados:aCols[nCntLin][nPosUndMed]:= SB1->B1_CODUM   
							oGetDados:aCols[nCntLin][nPosSegUM]	:= SB1->B1_SEGUM   
							If nPosDscPrd > 0
								oGetDados:aCols[nCntLin][nPosDscPrd] := SB1->B1_DESCRI
							EndIf
							oGetDados:aCols[nCntLin][nPosQtdPrd] := aColsAux[nXj][nXi] 
							oGetDados:aCols[nCntLin][nPosQtdSeg] := SMConvUM(cCodPrd,aColsAux[nXj][nXi],"2")
							
							If cAlias $ 'SC6/SD2/SD1/SC8'
								MaFisAlt('IT_QUANT', aColsAux[nXj][nXi],nI)
								MaFisLoad('IT_QUANT',aColsAux[nXj][nXi],nI)
							EndIf
							
							If !(cAlias $ 'SC1')
								oGetDados:aCols[nCntLin][nPosPrcUni] := nVlrUnt   
								If cAlias $ 'SC6/SD2/SD1/SC8'
									MaFisAlt('IT_PRCUNI',nVlrUnt,nI)
									MaFisLoad('IT_PRCUNI',nVlrUnt,nI)     
								EndIf
								oGetDados:aCols[nCntLin][nPosPrcTot] := nVlrUnt * aColsAux[nXj][nXi]  
								If cAlias $ 'SC6/SD2/SD1/SC8'
									MaFisAlt('IT_VALMERC',nVlrUnt * aColsAux[nXj][nXi],nI)
									MaFisLoad('IT_VALMERC',nVlrUnt * aColsAux[nXj][nXi],nI)
								EndIf
							EndIf
							oGetDados:aCols[nCntLin][nPosArmPrd] := SB1->B1_LOCAL    
							If cAlias $ 'SC6/SD2/SD1/SC8'
								MaFisEndLoad(nI)
							EndIf
			                
							If nPosDscPrd > 0
								oGetDados:aCols[nCntLin][nPosDscPrd] := SB1->B1_DESCRI
							EndIf
		
		
							nCntLin++				
								
						EndIf		
					Next
				EndIf
			Next            
		 
			oGetDados:Refresh()
			oGetDados:oBrowse:SetFocus()
		EndIf
	EndIf

Else
	HELP (2, "NOGRADE", STR0029, STR0030)
EndIf

RestArea(aAreaOld)

Return .T.

                                                    
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FRet_X    ³ Autor ³ Rafael Almeida        ³ Data ³ 10/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava X no aCols                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMSA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FRet_X()
/****************
* Preenche a grade com X.
*
**/

Local cVar := ReadVar()

If !Empty(&cVar)
	&cVar := 'X'
EndIf

Return (.T.)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A120Grava ³ Autor ³ Rafael Almeida	    ³ Data ³ 09/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava grade de produtos				                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A120Grava()
/*******************
* Grava SB4 E SB1.
*
***/          

Local aAreaOld	:= GetArea()
Local aDescCol	:= {}
Local aDescLin	:= {}

Local nLinGrd	:= 1
Local nColGrd	:= 2
Local nXi		:= 1

/*Tabelas*/
dbSelectArea('SB1')
dbSetOrder(1)

dbSelectArea('SBV')
dbSetOrder(1)

SBV->(dbSeek(xFilial('SBV')+M->B4_LINHA))
While SBV->(!Eof()) .And. (SBV->BV_TABELA == M->B4_LINHA)
	Aadd(aDescLin,Alltrim(SBV->BV_DESCRI))
	SBV->(dbSkip())
End

SBV->(dbSeek(xFilial('SBV')+M->B4_COLUNA))
While SBV->(!Eof()) .And. (SBV->BV_TABELA == M->B4_COLUNA)
	Aadd(aDescCol,Alltrim(SBV->BV_DESCRI))
	SBV->(dbSkip())
End


/*Grava SB4*/
dbSelectArea('SB4')
RecLock('SB4',Inclui)
For nXi := 1 to fCount()
	If FieldName(nXi) # 'B4_FILIAL'
		FieldPut(nXi, &('M->'+FieldName(nXi)))
	EndIf
Next 
SB4->B4_FILIAL := xFilial('SB4')  
SB4->(MsUnlock())

For nLinGrd := 1 to Len(aCols)
	For nColGrd := 2 to Len(aHeader)
		If Upper(aCols[nLinGrd, nColGrd]) == 'X' .And. !(aCols[nLinGrd, Len(Acols[nLinGrd])])
			cProduto := Substr(M->B4_COD, 1, nTamRef) + aCols[nLinGrd, 1] + Substr(aHeader[nColGrd, 1], 2, nTamCol)
			cProduto := cProduto + Space(15 - Len(cProduto) )

			SB1->(dbSeek(xFilial('SB1')+cProduto))
			If (SB1->(Eof()))
				RecLock('SB1', .T.)
				Replace B1_CODPROD	With cProduto, ;
						B1_FILIAL	With xFilial('SB1'), ;
						B1_GRADE	With 'S'

			Else
				RecLock('SB1',.F.)
			Endif        
			
			Replace B1_DESCRI	With AllTrim(M->B4_DESC)+' '+ aDescLin[nLinGrd]+'/'+aDescCol[nColGrd-1]
			Replace B1_TIPO		With M->B4_TIPO
			Replace B1_CODUM	With M->B4_UM
			Replace B1_LOCAL	With M->B4_LOCPAD
			Replace B1_CQ		With M->B4_CQ
			Replace B1_CODGRP	With M->B4_GRUPO
			Replace B1_TE		With M->B4_TE
			Replace B1_TS		With M->B4_TS
			Replace B1_PRV1		With M->B4_PRV1
			Replace B1_PRV2		With M->B4_PRV2
			Replace B1_PRV3		With M->B4_PRV3
			Replace B1_PESO		With M->B4_PESO
			Replace B1_PICM		With M->B4_PICM
			Replace B1_IPI		With M->B4_IPI
			Replace B1_ALIQISS	With M->B4_ALIQISS
			Replace B1_CLFISC	With M->B4_CLASFIS 
			Replace B1_ATIVO	With '1'
			Replace B1_SEGUM	With M->B4_SEGUM
			Replace B1_CONV		With M->B4_CONV
			Replace B1_TIPCONV  With M->B4_TIPCONV
			Replace B1_ORIGEM	With M->B4_ORIGEM
			Replace B1_RASTRO   With M->B4_RASTRO
			SB1->(MsUnlock())

		Endif

	Next nColGrd

Next nLinGrd

RestArea(aAreaOld)

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldPrdSb1³ Autor ³ Rafael Almeida         ³ Data ³ 11/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a referencia que esta sendo cadastrada         ³±±
±±³          ³ ja existe como produto normal                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldPrdSb1()
/*******************
*
*
***/
Local lRetorno:=.T.

dbSelectArea('SB1')
dbSetOrder(1)
dbSeek(xFilial('SB1')+M->B4_COD)
If Found()
	Help(STR0016,1,STR0017,; //"Radical"###"Já existe este radical para um produto normal!"
		STR0018,"", 3, 0) //"Escolha outro radical."
	lRetorno := .F.
Endif                         

Return lRetorno


                                                  
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FVldPrdGrd³ Autor ³ Rafael Almeida        ³ Data ³ 22/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se o produto existe para escolha da quantidade.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMSA120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FVldPrdGrd()
/********************
*
*
***/
Local aAreaOld := GetArea()

Local cMascGrd 	:= GetMv('MV_MASCGRD')

Local lRetorno := .T.      

Local nNumCol	:= Val(SubStr(ReadVar(),8,4))+1
Local nNumLin	:= oGetGrd:nAt
//Local nTamRad	:= Val(Substr(cMascGrd,1,2))
Local nTamLin	:= Val(Substr(cMascGrd,4,2))
Local nTamCol	:= Val(Substr(cMascGrd,7,2))

dbSelectArea('SB1')
dbSetOrder(1)
dbSeek(xFilial('SB1')+cRadical+SubStr(aColsAux[nNumLin][1],1,nTamLin)+SubStr(aHeadAux[nNumCol][1],2,nTamCol))
If SB1->(Eof())
	MsgStop(STR0019) //"Produto não existe!"
	lRetorno := .F.
EndIf



RestArea(aAreaOld)

Return lRetorno


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FValLinCol³ Autor ³ Rafael O. de Almeida  ³ Data ³ 22/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o preenchimento dos campos de linha e coluna da grade³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FValLinCol()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SM2A120                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function FValLinCol()
/********************
*
*
***/           
Local aAreaOld	:= GetArea()
Local cVar 		:= ReadVar()
Local lRetorno	:= .T.

dbSelectArea('SBV')
dbSetOrder(1)
dbSeek(xFilial('SBV')+&cVar)
If SBV->(!Eof())
	If SubStr(cVar,At('>',cVar)+1,Len(cVar)) $ 'B4_LINHA' .And. SBV->BV_TIPO $ '2'
		Help(STR0020,1,STR0021,; //"Linha "###"Você escolheu uma tabela do tipo coluna!"
		STR0022,"", 3, 0) //"Escolha uma tabela do tipo linha."
		lRetorno := .F.
		
	ElseIf SubStr(cVar,At('>',cVar)+1,Len(cVar)) $ 'B4_COLUNA'  .And. SBV->BV_TIPO $ '1'
		Help(STR0023,1,STR0024,; //"Coluna "###"Você escolheu uma tabela do tipo linha!"
		STR0025,"", 3, 0) //"Escolha uma tabela do tipo coluna."
		lRetorno := .F.
	
	EndIf

EndIf

RestArea(aAreaOld)

Return lRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} MontaTela
Função para montagem da tela de grade de produto.

@author Rafael Machado
@since 14/02/214
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function MontaTela()

Local oDlg
Local oGetGrd
Local oEnchoice

dbSelectArea('SB4')
If LastRec() == 0
	Return .T.
Endif

Private aCols 		:= {}
Private aHeader 	:= {}   

Private aSize    	:= MsAdvSize()
Private aInfo    	:= {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
Private aObjects 	:= {}
Private aPosObj  	:= {}

dbSelectArea('SB4')

AADD(aObjects,{100,100,.T.,.T.,.F.})//ENCHOICE
AADD(aObjects,{200,200,.T.,.T.,.F.})//GETDADOS

aPosObj:=MsObjSize(aInfo,aObjects)
MontaGrade(@aHeader,@aCols,SB4->B4_LINHA,SB4->B4_COLUNA,'','')
LoadGrade(aHeader,@aCols,SB4->B4_COD)

Define MsDialog oDlg Title cCadastro From 9,0 To 28,80 Of oMainWnd

oEnchoice := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],'SB4',2)
oGetGrd  := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],aHeader,2,,,'AllWaysTrue()','A120GrdOk',,,,,Len(aCols),,,,)                                            

oGetGrd:aCols := aCols
oGetGrd:Refresh()
	
Return oDlg