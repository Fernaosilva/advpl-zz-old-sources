#Include "FIVEWIN.CH"
#Include "KEXA020M.CH"
#INCLUDE "VKEY.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA020M บ Autor ณ  Ronaldo           บ Data ณ  14/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Montagem das telas de validacao do Lote(KEXA020L).			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorna   ณ .T. se a validacao estiver correta.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXA020M()

Local aArea 	:= GetArea()
//Local lRet 		:= .F.
Local cTit     := OemToAnsi(STR0009)		//"Consistencia do Lote"
Local _nI
Local nOpc 		:= 1

Private lRet1 := .F.
Private aBackCols:= AClone(aCols)
Private aBackHead:= aClone(aHeader)
Private oGet
Private oBrowse
Private oDlgFecha
Private oButton2,oButton3
Private aRotina     := {{,,0,4}}

Set Key VK_F12 to Fecha1()

//Oculta tela do lote
oDlgLoja:Hide()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriar os campos de cabecalho do  MULTILINEณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader  := {}

DbSelectArea("SX3")
DbSetOrder(2)

DbSeek("PA2_QUANT")
AADD(aHeader,{TRIM(X3TITULO()),"QUANT","@E 9,999.99",7,2,,,"N",})

DbSeek("PA1_ENVELO")
AADD(aHeader,{TRIM(X3TITULO()),"ENVELOPE","@!",10,0,,,"C",})
DbSeek("PA1_CODCLI")
AADD(aHeader,{TRIM(X3TITULO()),"CLIENTE","@!",6,0,,,"C",})
DbSeek("PA1_LOJA")
AADD(aHeader,{TRIM(X3TITULO()),"LOJA","@!",2,0,,,"C",})

DbSeek("PA2_PRODUT")
AADD(aHeader,{TRIM(X3TITULO()),"PRODUTO","@!",15,0,,,"C",})
//Item do tela de digitacao do lote
AADD(aHeader,{STR0002,"ITEM","@E 999999",6,0,,,"N",})			//"Item"

If Upper(Left(cValida,1)) == "N"
	Set Key VK_F12 to
	RestArea(aArea)
	//Retorna aCols e aHeader
	aCols   := {}
	aHeader := {}
	aCols   := AClone(aBackCols)
	aHeader := AClone(aBackHead)
	oDlgLoja:Show()
	Return(.T.)
EndIf

//Montagem do aCols
aCols := {}
For _nI := 1 to Len(aBackCols)
	If aBackCols[_nI,Len(aBackHead)+1] == .F. .And. Empty(aBackCols[_nI,nPosBrinde]) //.And. aBackCols[_nI,nPosValida] == "S"
		//		AADD(aCols,{aBackCols[_nI,nPosEnvelo],aBackCols[_nI,nPosCli],aBackCols[_nI,nPosLoja],0,"",aBackCols[_nI,nPosProd],_nI,aBackCols[_nI,Len(aBackHead)+1]})
		AADD(aCols,{0,aBackCols[_nI,nPosEnvelo],aBackCols[_nI,nPosCli],aBackCols[_nI,nPosLoja],aBackCols[_nI,nPosProd],_nI,aBackCols[_nI,Len(aBackHead)+1]})
	EndIf
Next _nI

If Len(aCols) > 0
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMontagem da Tela de Validacaoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DEFINE MSDIALOG oDlgFecha FROM  165,250 TO  600,680 TITLE OemtoAnsi(cTit) PIXEL OF	oDlgFecha
	
	//MsGetDados():New(A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q,R)
	//A -> Distancia entre a MsGetDados e o extremidade superior do objeto que a contem
	//B -> Distancia entre a MsGetDados e o extremidade esquerda do objeto que a contem
	//C -> Distancia entre a MsGetDados e o extremidade inferior do objeto que a contem
	//D -> Distancia entre a MsGetDados e o extremidade direita do objeto que a contem
	//E -> Posicao do elemento do vetor aRotina que a MsGetDados usara como referencia
	//F -> Funcao executada para validar o contexto da linha atual do aCols -- NAO PODE SER FUNCAO STATIC --
	//G -> Funcao executada para validar o contexto geral da MsGetDados (todo aCols) -- NAO PODE SER FUNCAO STATIC --
	//H -> Nome dos campos do tipo caracter que utilizarใo incremento automatico
	//		 Este parametro deve ser no formato "+<nome do primeiro campo>+<nome do segundo campo>+..."
	//I -> Habilita deletar linhas do aCols. Valor padrao falso
	//J -> Vetor com os campos que poderao ser alterados
	//K -> Parametro reservado
	//L -> Habilita validacao da primeira coluna do aCols para esta nao poder estar vazia. Valor padrao falso
	//M -> Numero maximo de linhas permitidas. Valor padrใo 99
	//N -> Funcao executada na validacao do campo.
	//O -> Funcao executada quando pressionada as teclas <Ctrl>+<Delete>
	//P -> Parametro reservado
	//Q -> Funcao executada para validar a exclusao de uma linha do aCols
	//R -> Objeto no qual a MsGetDados sera criada

	//Para utilizar os metodos de movimentacao do cursor apos a digitacao e necessario coloca-los
	//na propriedade bEditCol, os comandos sao : GoDown(),GoLeft(),GoRight(),GoUp(), etc 	
	
	oGet:=MsGetDados():New(00,00,195,215,nOpc,,,"",.f.,{"QUANT"},,,,)
	
	oGet:oBrowse:bDelete   :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.T.)}
	oGet:oBrowse:bEditCol  :={ || oGet:oBrowse:GoDown(),oGet:oBrowse:GoLeft(),oGet:LinhaOk()}
	oGet:nMax:=Len(aCols)
	
	@ 200,5    SAY OemToAnsi(STR0010) OF oDlgFecha PIXEL		//"F12 - Tecla de atalho para confirmacao"
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Botoes para confirmacao ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DEFINE SBUTTON FROM 200,150  oButton2 TYPE 1 ENABLE OF oDlgFecha ;
	ACTION (IIF(Dif(),lRet1 := .T.,lRet1:= .F.)) PIXEL
	
	DEFINE SBUTTON FROM 200,180  oButton3 TYPE 2 ENABLE OF oDlgFecha ;
	ACTION (lRet1 := .F.,oDlgFecha:End()) PIXEL
	
	ACTIVATE MSDIALOG oDlgFecha CENTERED
	
Else
	lRet1 := .T.
Endif

Set Key VK_F12 to

RestArea(aArea)

//Retorna aCols e aHeader
aCols   := {}
aHeader := {}
aCols   := AClone(aBackCols)
aHeader := AClone(aBackHead)

//Mostra Tela do lote
oDlgLoja:Show()

Return(lRet1)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ DIF		บ Autor ณ  Ronaldo           บ Data ณ  15/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica as diferencas no Lote.									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorna   ณ .T. se a validacao estiver correta.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Dif()

Local lRetorno 	:= .F.
Local _nV,_nM

Private aDif		:= {}
Private aCopCols 	:= AClone(aCols)
Private aCopHead 	:= AClone(aHeader)

For _nV := 1 to Len(aCols)
	If aCols[_nV,Len(aHeader)+1] == .F. .And. 	aCols[_nV,1] <> aBackCols[aCols[_nV,6],nPosQuant]
		AADD(aDif,{aCols[_nV,2],aCols[_nV,3],aCols[_nV,4],aBackCols[aCols[_nV,6],nPosQuant],aCols[_nV,1],0,"",aCols[_nV,5],aCols[_nV,6],aCols[_nV,7]})
		//	If aCols[_nV,Len(aHeader)+1] == .F. .And. 	aCols[_nV,4] <> aBackCols[aCols[_nV,7],nPosQuant]
		//		AADD(aDif,{aCols[_nV,1],aCols[_nV,2],aCols[_nV,3],aBackCols[aCols[_nV,7],nPosQuant],aCols[_nV,4],0,"",aCols[_nV,6],aCols[_nV,7],aCols[_nV,8]})
	EndIf
Next _nV

If Len(aDif) == 0
	lRetorno := .T.
	
	//Fecha tela da validacao
	oDlgFecha:End()
Else
	aCols := {}
	aCols := AClone(aDif)
	lRetorno := MontaTela()
	If lRetorno
		//Fecha tela da validacao
		oDlgFecha:End()
		
		//Remonta acols inicial com as alteracoes da tela de divergencias
		For _nM := 1 to Len(aCols)
			aBackCols[aCols[_nM,9],nPosQuant] := aCols[_nM,6]
		Next _nM
	Else
		//Mostra tela da validacao
		oDlgFecha:Show()
	Endif
Endif

aCols 	:= {}
AHeader 	:= {}
aCols 	:= AClone(aCopCols)
AHeader 	:= AClone(aCopHead)

Return(lRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXA020M บ Autor ณ  Ronaldo           บ Data ณ  14/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Montagem da tela para digitacao das divergencias.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorna   ณ .T. se a validacao estiver correta.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MontaTela()

//Local lRet		:= .F.
Local cTit     := STR0003		//"Divergencias do Lote"
Local nOpc 		:= 1

Private lRet2 := .F.
Private oGet
Private oBrowse
Private oDlgDif
Private oButton4,oButton5
Private aRotina     := {{,,0,4}}
Private aTecla

aTecla := GetTecla() //grava e limpa as teclas

Set Key VK_F12 to Fecha2()

//Oculta Tela da validacao
oDlgFecha:Hide()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCriar os campos de cabecalho do  MULTILINEณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader  := {}

DbSelectArea("SX3")
DbSetOrder(2)
DbSeek("PA1_ENVELO")
AADD(aHeader,{TRIM(X3TITULO()),"ENVELOPE","@!",10,0,,,"C",})
DbSeek("PA1_CODCLI")
AADD(aHeader,{TRIM(STR0011),"CLIENTE","@!",6,0,,,"C",})		//"Cliente"
DbSeek("PA1_LOJA")
AADD(aHeader,{TRIM(STR0012),"LOJA","@!",2,0,,,"C",})		//"Lj"
//Quantidade digitada
AADD(aHeader,{TRIM(STR0004),"DIGQUANT","@E 9,999.99",7,2,,,"N",})		//"Quant. Digitada"
//Quantidade Validada
AADD(aHeader,{TRIM(STR0013),"VALQUANT","@E 9,999.99",7,2,,,"N",})		//"Quant. Consistida"		
//Quantidade Real
AADD(aHeader,{TRIM(STR0006),"QUANT","@E 9,999.99",7,2,,,"N",})			//"Quantidade Real"
//Coluna de separacao
AADD(aHeader,{"","C1","",1,0,,,"C",})
DbSeek("PA2_PRODUT")
AADD(aHeader,{TRIM(X3TITULO()),"PRODUTO","@!",15,0,,,"C",})
//Item do tela de digitacao do lote
AADD(aHeader,{STR0002,"ITEM","@E 999999",6,0,,,"N",})			//"Item"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMontagem da Tela de Validacaoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlgDif FROM  100,160 TO  400,820 TITLE OemtoAnsi(cTit) PIXEL OF	oDlgDif

oGet:=MsGetDados():New(00,00,130,330,nOpc,,,"",.f.,{"QUANT"},,,,)

oGet:oBrowse:bDelete   :={ || aCols[n,Len(Acols[n])]:=!aCols[n,Len(Acols[n])],oGet:LinhaOk(),oGet:oBrowse:Refresh(.T.)}
oGet:oBrowse:bEditCol  :={ || oGet:oBrowse:GoDown(),oGet:oBrowse:GoLeft(),oGet:LinhaOk()}
oGet:nMax:=Len(aCols)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Botoes para confirmacao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

@ 135,5    SAY OemToAnsi(STR0010) OF oDlgDif PIXEL	//"F12 - Tecla de atalho para confirmacao"

DEFINE SBUTTON FROM 135,270  oButton4 TYPE 1 ENABLE OF oDlgDif ;
ACTION (IIF(VerQuant(),(lRet2 := .T.,oDlgDif:End()),lRet2 := .F.)) PIXEL

DEFINE SBUTTON FROM 135,300  oButton5 TYPE 2 ENABLE OF oDlgDif ;
ACTION (lRet2 := .F.,oDlgDif:End()) PIXEL

ACTIVATE MSDIALOG oDlgDif CENTERED

Set Key VK_F12 to

GetTecla(aTecla)

Return(lRet2)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVerQuant  บ Autor ณ  Ronaldo           บ Data ณ  14/05/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se todas as quantidades foram digitadas.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorna   ณ .T. se a validacao estiver correta.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function VerQuant()

Local lRetorno := .T.
Local _nB

For _nB := 1 To Len(aCols)
	If aCols[_nB,Len(aHeader)+1] == .F. .And. aCols[_nB,6] <= 0
		MsgInfo(OemToAnsi(STR0007)+STR(_nB)+CHR(13)+OemToAnsi(STR0008))
		//"A quantidade informada no item : " ### "deve ser maior que Zero !"
		lRetorno := .F.
		Exit
	EndIf
Next _nB

Return(lRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFecha1    บ Autor ณ  Ronaldo           บ Data ณ  04/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tecla de atalho para confirmacao da consistencia.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorna   ณ .T. se a validacao estiver correta.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Fecha1()

IF Dif()
	lRet1 := .T.
Else
	lRet1 := .F.
EndIf	

Return(lRet1)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFecha2    บ Autor ณ  Ronaldo           บ Data ณ  04/06/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Tecla de atalho para confirmacao das divergencias.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorna   ณ .T. se a validacao estiver correta.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Kodak                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Fecha2()

IF VerQuant()
	lRet2 := .T.
	oDlgDif:End()
Else
	lRet2 := .F.
EndIf	

Return(lRet2)