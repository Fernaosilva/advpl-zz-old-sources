#INCLUDE "Protheus.ch"
#INCLUDE "TMSA216.CH"
#Include "FWMVCDEF.CH"
#DEFINE USADO CHR(0)+CHR(0)+CHR(1)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Tmsa216    ³ Autor ³ Leandro Paulino ³ Data ³ 16/10/2014	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Vinculo da viagem x carregamento gráfico                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA216                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Function Tmsa216(nOpcX,aVeiculos, cFilOri, cViagem)

Local aObjects  := {}
Local aPosObj   := {}
Local aSize     := MsAdvSize()
Local aInfo     := {aSize[1],aSize[2],aSize[3],aSize[4],3,3}
Local aButtons  := {}
Local nTamMax   := 0
Local nOpcA     := 0
Local aAlter	  := {"DDK_CODVEI","DDK_FILCAR"}//,"DDK_CARREG", "DDK_VERSAO"}
Local cDelOk    := "AllwaysTrue"
Local aSetKeyOld   := aClone(aSetKey)
Local aSavaRotina  := aClone(aRotina)
Local l216Visual 	 := .F.
Local l216Altera	:= .F.
Local aAreaDDK 	:= DDK->(GetArea())
Local nOpc      := GD_INSERT+GD_UPDATE+GD_DELETE
Local nSuperior := 030 
Local nInferior := 105
Local nEsquerda := 002
Local nDireita  := 243


Private oGetVinc
Private aSavCols   := aClone(aCols)
Private aSavHeader := aClone(aHeader)
Private aHeader    := TMA216Head()       
Private aCols      := {}
Private nSavN      := n

Default aVeiculos	:= {}
Default cFilOri	:= ''
Default cViagem	:= '' 
Default nOpcX	:= 3


AjustaHelp()

DDK->(dbSetOrder(1))

If !Altera .And. !Inclui
	l216Visual := .T.
EndIf


aCols := {}
aHeader:= TMA216Head() 
aRotina:= { { "", "", 0, 1 } , { "", "", 0, 2 } ,	 { "", "", 0, 3 } }

MsgRun(STR0001,"",{|| aCols := TMA216Cols(aVeiculos) }) //"Aguarde, verificando carregamentos graficos"

nTamMax := Len(aCols)

If nTamMax > 0				
		
		DEFINE MSDIALOG oDlgVinc TITLE STR0003 FROM 094,104 TO 310,590 PIXEL //--'Vinculo Carreg.Grafico'	
		@ 018, 003 SAY Posicione('SX3',2,'DTR_VIAGEM','X3Titulo()') SIZE 56 ,9 OF oDlgVinc PIXEL
		@ 018, 023 SAY cFilori + ' / ' + cViagem SIZE 56 ,9 OF oDlgVinc PIXEL					 
		oGetVinc := MsNewGetDados():New(nSuperior,nEsquerda,nInferior,nDireita,IIf(l216Visual,2,nOpc),'TmsLOkVin()',{||.T. },,aAlter,,nTamMax,,,cDelOk,oDlgVinc,aHeader,aCols)
						
	ACTIVATE MSDIALOG oDlgVinc 	ON INIT (oGetVinc:Refresh(),EnchoiceBar(oDlgVinc,{||nOpca:=1,oDlgVinc:End()},{||nOpca:=0,oDlgVinc:End()}))
	
	If nOpcA == 1
		aHeaderDDK	:= Aclone(aHeader)
		aVinculo :=  aClone(oGetVinc:aCols)
	EndIf
Else
	Help(' ', 1, 'TMSA21601') //Nao existe carregamento grafico para o(s) veiculo(s) informados.
EndIf

SetKey( VK_F4, NIL )

aRotina := aClone(aSavaRotina)
aHeader := aClone(aSavHeader)
aSetkey := aClone(aSetKeyOld)
aCols	 := aClone(aSavCols)
n       := nSavN

RestArea(aAreaDDK)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMA216Head ³ Autor ³ Leandro Paulino    ³ Data ³ 20/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Montagem do aHeader         							           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMA216Head                    tmsa                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA216                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Function TMA216Head()

Local aRet      := {}
Local aRetUsr   := {}
Local cAcao     := "1"
Local lTm216Cpo := ExistBlock("TM216CPO")
Local cFields   := "DDK_FILCAR|DDK_CARREG|DDK_VERSAO|"    
Local nCont     := 0

aTam := TamSX3("DDK_CODVEI")	
Aadd(aRet,   {RetTitle("DDK_CODVEI"),"DDK_CODVEI",PesqPict("DDK","DDK_CODVEI",aTam[1]),aTam[1],aTam[2],"",USADO, "C" ,""," "}) //"Carregado"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("DDK")

While !EOF() .And. (X3_ARQUIVO == "DDK")
	If X3USO(x3_usado) .And. cNivel >= X3_NIVEL .And. (AllTrim(X3_CAMPO)$cFields)
		AAdd(aRet,{ TRIM(X3Titulo()), X3_CAMPO, X3_PICTURE,;
		X3_TAMANHO, X3_DECIMAL, X3_VALID,;
		X3_USADO, X3_TIPO,X3_F3,X3_CONTEXT } )
	EndIf
	dbSkip()
EndDo

If lTm216Cpo //-- PE - Permite ao usuario adicionar campos no aHeader
	aRetUsr:= ExecBlock("TM216CPO",.F.,.F.,{cAcao})
	If ValType(aRetUsr) == "A"
		For nCont := 1 To Len(aRetUsr)
			Aadd(aRet,aRetUsr[nCont])
		Next	
	EndIf
EndIf


Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMA216Cols ³ Autor ³ Leandro Paulino ³ Data ³ 16/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Montagem do aCols         							              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMA216Cols                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA216                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Function TMA216Cols(aVeiculos)

Local aRet      := {}
Local aDados    := {}
Local nPosVinc  := Ascan(aVinculo,{|x| x[1] == M->DTR_CODVEI})
Local cAliaNew  := ""
Local cQuery    := "" 
Local lTm216Cpo := ExistBlock("TM216CPO")
Local nCont     := 0
Local aDadosUsr := {}
Local nQtdVei	  := 0
Local lLoadvinc := .F. //--Carrega os dados do carregamento grafico já vincluado para os veículos da viagem...
Local nQtdVinc  := 0
Local nPosVei	  := 0

Default aVeiculos := {}

nPosVei	:= Ascan(aHeader, { |x| x[2] == "DDK_CODVEI" } )

nQtdVei := Len(aVeiculos)

//--Preencher aDados se já existir dados no aVinculo
If	!Empty(aVinculo)	
	nQtdVinc := Len(aVinculo)
	For nCont:= 1 To nQtdVinc		
  		If aVinculo[nCOnt][nPosVei] == M->DTR_CODVEI .Or. aVinculo[nCOnt][nPosVei] == M->DTR_CODRB1 .Or. aVinculo[nCOnt][nPosVei]  == M->DTR_CODRB2  
			aDados := {}
			aDados := aClone(aVinculo[nCont])
			Aadd( aRet, aClone(aDados) )
		EndIf	
	Next
			
Else

	For nCont := 1 To (nQtdVei) 
		adados:= {}
		Aadd( aDados, aVeiculos[nCont] )	
		Aadd( aDados,	Space(Len(DDK->DDK_FILCAR)) )
		Aadd( aDados, Space(Len(DDK->DDK_CARREG)) )
		Aadd( aDados, Space(Len(DDK->DDK_VERSAO)) )
		AAdd( aDados, .T. )	
		If lTm216Cpo //-- PE - Permite ao usuario adicionar campos no aCols
			aDadosUsr := ExecBlock("TM216CPO",.F.,.F.,{})
			If ValType(aDadosUsr) == "A"
				For nCont := 1 To Len(aDadosUsr)	
					Aadd(aDados,aDadosUsr[nCont])
				Next		
			EndIf
		EndIf
		Aadd( aRet, aClone(aDados) 				)
	Next
		
		
EndIf


Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TmsLOkVin ³ Autor ³ Leandro Paulino    ³ Data ³ 19/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a linha do vinculo com carregamento grafico			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TmsLOkVin                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA216                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Function TmsLOkVin()

Local lRet := .T.

n       := oGetVinc:nAt

//--Se a linha não estiver deletada
//--verifica se um dos campos de vinculo foram informados
//--se um dos campos foi informado, obriga a informar todos
//--caso não informe nenhum dos campos desconsidera veiculo no vinculo
If	!GDDeleted( n )

	If	!Empty(GdFieldGet('DDK_FILCAR',n)) .Or. !Empty(GdFieldGet('DDK_CARREG',n)) .Or. !Empty(GdFieldGet('DDK_VERSAO',n))   	
		lRet := !Empty(GdFieldGet('DDK_FILCAR',n)) .And. !Empty(GdFieldGet('DDK_CARREG',n)) .And. !Empty(GdFieldGet('DDK_VERSAO',n))
		If !lRet
			Alert(STR0004)//--'Informe todos os dados para o vinculo do veiculo x carregamento grafico!'
		EndIf	   
	EndIf 	
	
EndIf

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaHelp ³ Autor ³ Leandro Paulino    ³ Data ³ 19/10/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajusta Help's do programa                          			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaHelp()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA216                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/


Static Function AjustaHelp()
Local aHlpPor := {}
Local aHlpEsp := {}
Local aHlpIng := {}

//Ajuste de Novos Helps                    
aHlpPor := {"Nao existe carregamento grafico para ", "o(s) veiculo(s) informados."}
aHlpIng := {"Does not exist for the loading ", "graphic(s) vehicle (s) informed."}
aHlpEsp := {"No existe para el vehículo (s) de carga ", "gráfica (s) informado."}
PutHelp("PTMSA21601",aHlpPor ,aHlpIng ,aHlpEsp ,.F.)

Return Nil