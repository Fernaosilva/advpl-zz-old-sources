#INCLUDE "acaa695.ch"
#include "protheus.ch"
#Include "MSOLE.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณACAA695   บAutor  ณRafael Rodrigues    บ Data ณ 28/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfigurador de documentos                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ACAA695()
Private cCadastro := STR0001 //"Configurador de documentos"  
Private aVarDel   := {}
Private lExcluiVr := .F.
Private aRotina   := MenuDef()

if !AliasInDic( "JIY" )
	CursorWait()
	GEAtuSX2()
	GEAtuSX3()
	GEAtuSIX()
	GEAtuSXB()
	CursorArrow()
endif

dbSelectArea("JIY")
dbSelectArea("JIZ")

mBrowse( 6, 1,22,75,"JIY",,,,,,/*aCores*/ )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC695Man  บAutor  ณRafael Rodrigues    บ Data ณ 28/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDa manutencao na configuracao do documento                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC695Man(cAlias, nReg, nOpc, aCampos, lDup)
Local aSize1 		:= MsAdvSize()
Local aInfo1		:= {}
Local aInfo2		:= {}
Local aPosObj1		:= {}
Local aPosObj2		:= {}
Local aObjects1		:= {}
Local aObjects2		:= {}
Local nOpcA			:= 0
Local oGroup
Local aButtons		:= {}   

Default lDup		:= .F.

Private aTela[0][0]
Private aGets[0]
Private nSaveSX8	:= GetSX8Len()
Private oDlgDoc, oEnchJIY, oEnchJIZ, oListVar, oBtnUp, oBtnDwn, oContem, oHelp
Private aVars		:= {}
Private cHelp		:= STR0008 //"Aqui vai o Help"

aAdd(aButtons, {'WEB', {|| AC695Emite( M->JIY_CODDOC, nOpc ) } , STR0009 , STR0009 } ) //"Emitir"###"Emitir"

//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado da MsAdvSize()
//******************************************************************************************************************
aAdd( aObjects1, { 100, 042, .T., .F. } )     		// Objeto Superior
aAdd( aObjects1, { 100, 100, .T., .T. } )			// Obejto Inferior

//aSize1[2]	:= aSize1[2] - 12						// Desconsidera a ToolBar Default do Protheus
aInfo1		:= { aSize1[1], aSize1[2], aSize1[3], aSize1[4], 2, 2 }
aPosObj1	:= MsObjSize( aInfo1, aObjects1, .T. )

//******************************************************************************************************************
// Adiciona Objetos para Calculo da Area com base no Resultado do Objeto Inferior
//******************************************************************************************************************
aInfo2		:= { aPosObj1[2,2], aPosObj1[2,1], aPosObj1[2,4], aPosObj1[2,3], 2, 2 }
aAdd( aObjects2, { 100, 100, .F., .T. } )
aAdd( aObjects2, { 100, 100, .T., .T. } )
aPosObj2	:= MsObjSize( aInfo2, aObjects2,, .T. )

// Afasta o painel da direita em 4 pixels
aPosObj2[2,2] := aPosObj2[2,2] + 4

RegToMemory("JIY", nOpc == 3 .and. !lDup)
RegToMemory("JIZ", nOpc == 3 .and. !lDup)

JIZ->( dbSetOrder(1) )
JIZ->( dbSeek( xFilial("JIZ")+M->JIY_CODDOC ) )
while JIZ->( !eof() .and. JIZ_FILIAL+JIZ_CODDOC == xFilial("JIZ")+M->JIY_CODDOC )
	aAdd( aVars, { JIZ->JIZ_NOME, JIZ->JIZ_TIPO, Val(JIZ->JIZ_ORDEM), MSMM( JIZ->JIZ_MEMO1 ) } )
	JIZ->( dbSkip() )
end

if lDup
	M->JIY_CODDOC	:= CriaVar("JIY_CODDOC")
endif

if Len( aVars ) == 0
	aAdd( aVars, { "", "", 0, "" } )
endif

//******************************************************************************************************************
// Monta a Tela para Exibicao
//******************************************************************************************************************
DEFINE MSDIALOG oDlgDoc TITLE "Configurador de documentos" FROM aSize1[7],0 TO aSize1[6],aSize1[5] OF oMainWnd PIXEL

	//**************************************************************************************************************
	// Enchoice superior
	//**************************************************************************************************************
	oEnchJIY := MsMGet():New("JIY",, nOpc,,,,, aPosObj1[1],,,,,,,,,,,,.T.,,)
	
	//**************************************************************************************************************
	// Grupo esquerdo
	//**************************************************************************************************************									     	
   	oGroup := TGroup():New( aPosObj1[2,1], aPosObj1[2,2], aPosObj1[2,3], aPosObj1[2,4] + 0.5, "Variแveis", oDlgDoc, /*<nClrFore>*/, /*<nClrBack>*/, .T. /*<.lPixel.>*/, /*[<.lDesign.>]*/ )
	if Len(aVars) == 0
	   aAdd( aVars, { "", "", 0, "" } )
	endif
	oListVar := TWBrowse():New( aPosObj2[1,1]+16.5, aPosObj2[1,2]+2, aPosObj2[1,4]-2, aPosObj2[1,3]-78,  {|| }, {STR0010, STR0011}, {}, oDlgDoc,,,,,,,,,,,,,,.T.,,,,,) //"Nome"###"Tipo"
	oListVar:SetArray( aVars )
	oListVar:lHScroll := .F.
	oListVar:bChange := {|| AC695VarCh( aVars, oListVar ) }
	oListVar:aColSizes := { ( oListVar:nWidth / 2 ) - 20, 8 }
	oListVar:bLine := {|| { aVars[oListVar:nAt,1],;	// Nome
							aVars[oListVar:nAt,2] } }	// Tipo
	
	oBtnInc	:= TButton():New( aPosObj2[1,1]+6, aPosObj2[1,2]+2   , STR0004, oDlgDoc, {|| AC695InVar() }, 30, 10, /*<nHelpId>*/, /*<oFont>*/, /*<.default.>*/, .T./*<.pixel.>*/, /*<.design.>*/, /*<cMsg>*/, /*<.update.>*/, /*<{WhenFunc}>*/, /*<{uValid}>*/, /*<.lCancel.>*/ ) //"Incluir"
	oBtnExc	:= TButton():New( aPosObj2[1,1]+6, aPosObj2[1,2]+32.5, STR0006, oDlgDoc, {|| AC695ExVar() }, 30, 10, /*<nHelpId>*/, /*<oFont>*/, /*<.default.>*/, .T./*<.pixel.>*/, /*<.design.>*/, /*<cMsg>*/, /*<.update.>*/, /*<{WhenFunc}>*/, /*<{uValid}>*/, /*<.lCancel.>*/ ) //"Excluir"
	
	oBtnUp	:= TBtnBmp2():New( (aPosObj2[1,1]+6)*2, (oListVar:nWidth - 40), 20, 20, "VCUP"  , /*<cResName2>*/, /*<cBmpFile1>*/, /*<cBmpFile2>*/, {|| aVars[oListVar:nAt,3] := aVars[oListVar:nAt,3] - 1.1, aVars := aSort( aVars,,,{|x,y| x[3] < y[3] } ), oListVar:nAt := aScan( aVars, {|x| x[1] == M->JIZ_NOME } ), oListVar:Refresh() } , oGroup, STR0012 /*<cMsg>*/, /*{|| oListVar:nAt > 1 }*/ /*<{uWhen}>*/, /*<.adjust.>*/, /*<.lUpdate.>*/ ) //"Mover para cima"
	oBtnDwn	:= TBtnBmp2():New( (aPosObj2[1,1]+6)*2, (oListVar:nWidth - 20), 20, 20, "VCDOWN", /*<cResName2>*/, /*<cBmpFile1>*/, /*<cBmpFile2>*/, {|| aVars[oListVar:nAt,3] := aVars[oListVar:nAt,3] + 1.1, aVars := aSort( aVars,,,{|x,y| x[3] < y[3] } ), oListVar:nAt := aScan( aVars, {|x| x[1] == M->JIZ_NOME } ), oListVar:Refresh() } , oGroup, STR0013/*<cMsg>*/, /*{|| oListVar:nAt < Len( aVars ) }*/ /*<{uWhen}>*/, /*<.adjust.>*/, /*<.lUpdate.>*/ ) //"Mover para baixo"
	
	//**************************************************************************************************************
	// Enchoice inferior direita
	//**************************************************************************************************************
	oEnchJIZ	:= MsMGet():New( "JIZ",, nOpc,,,,, { aPosObj2[2,1]+4, aPosObj2[2,2]+4, aPosObj2[2,1]+22/*aPosObj2[2,3]-2*/, aPosObj2[2,4]-4},,,,,,,,,,,,.T.,,)
 	TSay():New( aPosObj2[2,1]+27, aPosObj2[2,2]+4, {|| STR0014 }, oDlgDoc, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, CLR_BLUE/*<nClrText>*/, /*<nClrBack>*/, 60/*<nWidth>*/, 8/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/,/*<.lHtml.>*/ ) //"Conte๚do"
	oContem	:= TMultiGet():New( aPosObj2[2,1]+34, aPosObj2[2,2]+4, {|u| If( PCount() > 0, M->JIZ_CONTEM := u, M->JIZ_CONTEM ) }/*bSETGET(<uVar>)*/, oDlgDoc, aPosObj2[2,4]-aPosObj2[2,2]-8, aPosObj2[2,3]-aPosObj2[2,1]-68, /*<oFont>*/, .F./*<.hscroll.>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<oCursor>*/, .T./*<.pixel.>*/, /*<cMsg>*/, /*<.update.>*/, {|| AC695When() } /*<{uWhen}>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.readonly.>*/, /*<{uValid}>*/, /*[\{|nKey, nFlags, Self| <uChange>\}]*/, /*<.lDesign.>*/, /*[<.lNoBorder.>]*/, /*[<.lNoVScroll.>]*/ )
	oContem:bChange := {|| AC695SetVl(4, M->JIZ_CONTEM) }
	
	oHelp	:= TMultiGet():New( oContem:nHeight-26, oContem:nLeft/2, {|u| If( PCount() > 0, cHelp := u, cHelp ) }/*bSETGET(<uVar>)*/, oDlgDoc, aPosObj2[2,4]-aPosObj2[2,2]-8, 30, /*<oFont>*/, .F./*<.hscroll.>*/, CLR_RED/*<nClrFore>*/, /*<nClrBack>*/, /*<oCursor>*/, .T./*<.pixel.>*/, /*<cMsg>*/, /*<.update.>*/, /*<{uWhen}>*/, /*<.lCenter.>*/, /*<.lRight.>*/, .T./*<.readonly.>*/, /*<{uValid}>*/, /*[\{|nKey, nFlags, Self| <uChange>\}]*/, /*<.lDesign.>*/, .T./*[<.lNoBorder.>]*/, .F./*[<.lNoVScroll.>]*/ )

ACTIVATE MSDIALOG oDlgDoc ON INIT EnchoiceBar(oDlgDoc, { || if(Str(nOpc,1)$"3456" .and. Obrigatorio(aGets,aTela), AC695Grava(nOpc),nil), nOpcA := 1, oDlgDoc:End() },{ || oDlgDoc:End() },, aButtons) CENTER

if Str(nOpc,1)$"3456"
	while GetSX8Len() > nSaveSX8
		if nOpcA == 1
			ConfirmSX8()
		else
			RollBackSX8()
		endif
	end
endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC695GravaบAutor  ณRafael Rodrigues    บ Data ณ 30/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava a configuracao do documento.                          บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC695Grava( nOpc )

Local i := 0              	
Local y := 0

begin transaction
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNos casos onde existem exclusoes de variแveisณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lExcluiVr
	JIZ->( dbSetOrder(1) )
	for y := 1 To Len(aVarDel)
		while JIZ->( dbSeek( xFilial("JIZ")+M->JIY_CODDOC+StrZero(aVarDel[y,3],TamSX3("JIZ_ORDEM")[1]) ) )
			RecLock( "JIZ", .F. )
			MSMM(JIZ->JIZ_MEMO1,,,,2)
			JIZ->( dbDelete() )
			JIZ->( msUnlock() )
		end
	next y
else
	// Se for exclusao
	if nOpc == 5
		JIZ->( dbSetOrder(1) )
		while JIZ->( dbSeek( xFilial("JIZ")+M->JIY_CODDOC ) )
			RecLock( "JIZ", .F. )
			MSMM(JIZ->JIZ_MEMO1,,,,2)
			JIZ->( dbDelete() )
			JIZ->( msUnlock() )
		end
		
		JIY->( dbSetOrder(1) )
		if JIY->( dbSeek( xFilial("JIY")+M->JIY_CODDOC ) )
			RecLock("JIY", .F. )
			JIY->( dbDelete() )
			JIY->( msUnlock() )
		endif
	else
		JIY->( dbSetOrder(1) )
		if JIY->( dbSeek( xFilial("JIY")+M->JIY_CODDOC ) )
			RecLock( "JIY", .F. )
		else
			RecLock( "JIY", .T. )
			JIY->JIY_FILIAL	:= xFilial("JIY")
		endif
		JIY->JIY_CODDOC	:= M->JIY_CODDOC
		JIY->JIY_DESDOC	:= M->JIY_DESDOC
		JIY->JIY_ARQUIV	:= M->JIY_ARQUIV
		JIY->JIY_STATUS	:= M->JIY_STATUS
		JIY->JIY_GRPERG	:= M->JIY_GRPERG
		JIY->JIY_RESPAU	:= M->JIY_RESPAU
		
		for i := 1 to len( aVars )
			if JIZ->( dbSeek( xFilial("JIZ")+M->JIY_CODDOC+StrZero(aVars[i,3],TamSX3("JIZ_ORDEM")[1]) ) )
				RecLock( "JIZ", .F. )
			else
				RecLock( "JIZ", .T. )
				JIZ->JIZ_FILIAL	:= xFilial("JIZ")
				JIZ->JIZ_CODDOC	:= M->JIY_CODDOC
				JIZ->JIZ_ORDEM 	:= StrZero(i,TamSX3("JIZ_ORDEM")[1])
			endif
			JIZ->JIZ_NOME	:= aVars[i,1]
			JIZ->JIZ_TIPO	:= aVars[i,2]
			MSMM( JIZ->JIZ_MEMO1, 80,, aVars[i,4], 1,,,"JIZ","JIZ_MEMO1" )
			JIZ->( msUnlock() )
		next i
		
		if len( aVars ) > 0
			// Deleta variaveis alem das existentes
			JIZ->( dbSeek( xFilial("JIZ")+M->JIY_CODDOC+StrZero(Len(aVars)+1,TamSX3("JIZ_ORDEM")[1]), .T. ) )
			while JIZ->( !eof() .and. JIZ_FILIAL+JIZ_CODDOC == xFilial("JIZ")+M->JIY_CODDOC .and. Val( JIZ_ORDEM ) > Len(aVars) )
				RecLock( "JIZ", .F. )
				JIZ->( dbDelete() )
				JIZ->( msUnlock() )
				JIZ->( dbSkip() )
			end
			
		endif
	endif
endif

end transaction

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC695Dup  บAutor  ณRafael Rodrigues    บ Data ณ 28/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDuplica o documento atual                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC695Dup(cAlias, nReg, nOpc)
AC695Man(cAlias,nReg,3,,.T.)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC695Dup  บAutor  ณRafael Rodrigues    บ Data ณ 28/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDuplica o documento atual                                   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC695GetF()
Local cMask := STR0015 //"Modelos do Word (*.DOT) |*.dot|"
Local cFile	:= cGetFile( cMask, STR0016, 0,, .F. ) //"Selecione do DOT"

if !Empty( cFile )
	M->JIY_ARQUIV := cFile
endif

Return !Empty( cFile )

//
//
//
Function AC695InVar()
if Len(aVars) == 1 .and. Empty(aVars[1,1])
	aVars[1] := {STR0017, "C", Len(aVars)+1, ""} //"SemNome"
else
	aAdd( aVars, {STR0017, "C", Len(aVars)+1, ""} ) //"SemNome"
endif

if len( aVars ) > 0
	oListVar:nAt := Len(aVars)
	Eval( oListVar:bChange )
	oListVar:Refresh()
endif

oEnchJIZ:Refresh()
oContem:Refresh()

Return .T.

//
//
//
Function AC695ExVar()

if MsgNoYes(STR0018) //"Confirma a exclusใo da variแvel?"
	if len( aVars ) > 0 
	    lExcluiVr := .T.
	    //Gera Clone do Array que deverแ efetuar as exclus๕es posteriormente na tabela JIZ
	    aVarDel := { aVars[oListVar:nAt] }
		aVars 	:= aDel(aVars, oListVar:nAt)
		aVars 	:= aSize(aVars, Len(aVars)-1)
		if Empty(aVars)
			aAdd(aVars,{" "," ",0,""})
		endif
		oListVar:nAt := Min(oListVar:nAt, Len(aVars))
		oListVar:Refresh()
	endif
	oContem:Refresh()
endif

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuHelp   บAutor  ณRafael Rodrigues    บ Data ณ 31/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza texto do help                                      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function AtuHelp()
cHelp := ""

if M->JIZ_TIPO == "A"
	cHelp += STR0019 //"Defina uma expressใo AdvPL que resulte num array bidimensional com 2 colunas, "
	cHelp += STR0020 //"sendo que a primeira contenha o nome da varํavel a ser atualizada no DOT e a "
	cHelp += STR0021+Chr(10) //"segunda coluna contenha o valor a ser passado para a variแvel."
	cHelp += STR0022+Chr(10) //"Exemplo: "
	cHelp += STR0023 //"      { { 'RA', mv_par01 }, { 'Nome', Posicione('JA2',1,xFilial('JA2')+mv_par01,'JA2_NOME') } }"
elseif M->JIZ_TIPO == "C"
	cHelp += STR0024 //"Defina uma expressใo AdvPL que resulte numa string a ser atualizada na variแvel do DOT."
	cHelp += STR0025+Chr(10) //"Exemplos: "
	cHelp += STR0026+Chr(10) //"      1: Posicione('JA2',1,xFilial('JA2')+mv_par01,'JA2_NOME')"
	cHelp += STR0027//Isto ้ uma string validaSTR0028 //"      2: '###'"
elseif M->JIZ_TIPO == "D"
	cHelp += STR0029 //"Defina uma expressใo AdvPL que resulte numa data a ser atualizada na variแvel do DOT."
	cHelp += STR0025+Chr(10) //"Exemplos: "
	cHelp += STR0030+Chr(10) //"      1: DataValida( dDatabase )"
	cHelp += STR0031 //"      2: CToD( '25/12/2005' )"
elseif M->JIZ_TIPO == "N"
	cHelp += STR0032 //"Defina uma expressใo AdvPL que resulte num n๚mero a ser atualizado na variแvel do DOT."
	cHelp += STR0025+Chr(10) //"Exemplos: "
	cHelp += STR0033+Chr(10) //"      1: 2+2"
	cHelp += STR0034 //"      2: JAH->JAH_CARGA "
elseif M->JIZ_TIPO == "L"
	cHelp += STR0035 //"Defina uma expressใo l๓gica em AdvPL para atualizar a variแvel do DOT."
	cHelp += STR0022+Chr(10) //"Exemplo: "
	cHelp += STR0036+Chr(10) //"      JA2->JA2_STATUS == '1'"
elseif M->JIZ_TIPO == "M"
	cHelp += STR0037 //"Informe o nome da macro do Word que deseja executar no DOT. (sem aspas)"
	cHelp += STR0022+Chr(10) //"Exemplo: "
	cHelp += "      PROTEGER"+Chr(10)
elseif M->JIZ_TIPO == "Q"
	cHelp += STR0038 //"Defina uma query utilizando o m้todo Embedded SQL (detalhes sobre o coneito no DEM). "
	cHelp += STR0039 //"Cada coluna da query alimentarแ uma variแvel no .DOT com o nome da coluna + a linha de retorno"
	cHelp += STR0040 //"Exemplo: query com a coluna JA2_NOME que retorne 2 linhas, gerarแ as variแveis JA2_NOME1 e JA2_NOME2 no DOT."
endif

oHelp:Refresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC695EmiteบAutor  ณRafael Rodrigues    บ Data ณ 30/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEmite o documento configurado                               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC695Emite( cCodDoc, nOpc )
Local cArqDot
Local cPathDot
Local cPathEst := Alltrim(GetMv("MV_DIREST")) // PATH DO ARQUIVO A SER ARMAZENADO NA ESTACAO DE TRABALHO
Local i
Local aAux
Local nPerg

Default nOpc := 0

Private hWord

if Str(nOpc,1)$"34"
	if Aviso( STR0041, STR0042+Chr(10)+Chr(10)+STR0043,{STR0044,STR0045}, 2 ) == 2 //"Grava็ใo"###"Para emitir o relat๓rio ้ necessแrio garantir que a configura็ใo esteja gravada."###"Confirma a grava็ใo deste configura็ใo?"###"Nใo"###"Sim"
		AC695Grava( nOpc )
	else
		Return .F.
	endif
endif

JIY->( dbSetOrder(1) )
if JIY->( !dbSeek( xFilial("JIY")+cCodDoc ) )
	MsgAlert( STR0046 ) //"Configura็ใo do documento nใo encontrada."
	Return .F.
endif

if !Empty( JIY->JIY_GRPERG )
	SX1->( dbSetOrder(1) )
	SX1->( dbSeek( JIY->JIY_GRPERG ) )
	nPerg := 0
	while SX1->( !eof() .and. Alltrim(X1_GRUPO) == JIY->JIY_GRPERG )
		nPerg++
		SX1->( dbSkip() )
	end
	
	if nPerg > 0
		if Empty( JIY->JIY_RESPAU )
			if !Pergunte( JIY->JIY_GRPERG, .T. )
				Return 
			endif
		else
			aAux := Eval( &("{|| "+JIY->JIY_RESPAU+"}") )
			for i := 1 to len( aAux )
				&("mv_par"+StrZero(i,2)) := aAux[i]
			next i
			
			if len(aAux) < nPerg
				if !Pergunte( JIY->JIY_GRPERG, .T. )
				   	Return
				endif
			endif
		endif
	endif
endif

// Salva o tratamento de erro padrใo do sistema
bErrAnt	:= ErrorBlock()

// Substitui o tratamento de erro por um amigavel que nao finaliza o sistema
ErrorBlock({|E| AC695Err(E) })

cArqDot := JIY->JIY_ARQUIV

if !Empty( cArqDot )
	while At( "\", cArqDot ) # 0
		cArqDot := SubStr( cArqDot, At( "\", cArqDot ) + 1, Len( cArqDot ) )
	end
	
	cPathDot := Alltrim( GetMv("MV_DIRACA")) + Alltrim( cArqDot ) // PATH DO ARQUIVO MODELO WORD
	
	if !File( cPathDot ) // Verifica a existencia do DOT no ROOTPATH Protheus / Servidor
		MsgStop( STR0047 ) //"O arquivo nใo foi encontrado no servidor."
	else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Criando link de comunicacao com o word                                ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		hWord := OLE_CreateLink()
		OLE_SetProperty( hWord, oleWdVisible, .T. )
		
		//Local HandleWord
		MontaDir(cPathEst)
		
		// Caso encontre arquivo ja gerado na estacao
		//com o mesmo nome apaga primeiramente antes de gerar a nova impressao
		if File( Alltrim( cPathEst + cArqDot ) )
			Ferase( Alltrim( cPathEst + cArqDot ) )
		endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Copia do Server para o Remote, eh necessario para que o wordview e o   ณ
		//ณ proprio word possam preparar o arquivo para impressao e ou visualizacaoณ
		//ณ Copia o DOT que esta no ROOTPATH Protheus para o PATH da estacao,      ณ
		//ณ por exemplo C:\WORDTMP                                                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		CpyS2T( Alltrim( cPathDot ), Alltrim( cPathEst ), .T. )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Gerando novo documento do Word na estacao                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		OLE_NewFile( hWord, Alltrim( cPathEst + cArqDot ) )
		OLE_SetProperty( hWord, oleWdVisible, .T. )
		OLE_SetProperty( hWord, oleWdWindowState, "MAX" )
		
		JIZ->( dbSetOrder(1) )
		JIZ->( dbSeek( xFilial("JIZ")+JIY->JIY_CODDOC ) )
		while JIZ->( !eof() .and. JIZ_FILIAL+JIZ_CODDOC == xFilial("JIZ")+JIY->JIY_CODDOC )
			if JIZ->JIZ_TIPO == "M"
				OLE_ExecuteMacro( hWord, MSMM(JIZ->JIZ_MEMO1) )
			elseif JIZ->JIZ_TIPO == "A"
				aAux := Eval( &("{|| "+MSMM(JIZ->JIZ_MEMO1)+" }"))
				for i := 1 to len( aAux )
					OLE_SetDocumentVar( hWord, aAux[i,1], aAux[i,2] )
				next i
			elseif JIZ->JIZ_TIPO == "Q"
				aAux := ParseQry( MSMM(JIZ->JIZ_MEMO1) )
				
				if Select("QRYDOC") > 0
					QRYDOC->( dbCloseArea() )
				endif
				dbUseArea(.T., "TopConn", TCGenQry(,,aAux[1]), "QRYDOC", .F., .F. )
				for i := 1 to len( aAux[2] )
					TCSetField( "QRYDOC", aAux[2,i,1], aAux[2,i,2], aAux[2,i,3], aAux[2,i,4] )
				next i
				
				while QRYDOC->( !eof() )
					for i := 1 to QRYDOC->( FCount() )
						OLE_SetDocumentVar( hWord, Alltrim(QRYDOC->(FieldName(i)))+Alltrim(Str(i)), QRYDOC->(FieldGet(i)) )
					next i
					QRYDOC->( dbSkip() )
				end
			else
				OLE_SetDocumentVar( hWord, Alltrim(JIZ->JIZ_NOME), Eval( &("{|| "+MSMM(JIZ->JIZ_MEMO1)+" }")) )
			endif
			JIZ->( dbSkip() )
		end
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atualizando variaveis do documento                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		OLE_UpdateFields(hWord)
		OLE_CloseLink( hWord, .F. )
	endif
endif		

// Retorna o tratamento de erro padrao do sistema
ErrorBlock( bErrAnt )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณParseQry  บAutor  ณMicrosiga           บ Data ณ  01/31/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSimula a pre-compilacao de um EmbeddedSQL para ser usado numบฑฑ
ฑฑบ          ณTCGenQry()                                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ParseQry( cSQL )
Local nPos1, nPos2
Local aTrats	:= {}
Local i
Local cCabec
Local cQuery
Local aSetField	:= {}
Local cCampo
Local cTipo
Local nTam
Local nDec

// Separa cabecalho e query
nPos1 := At( "SELECT", Upper(cSQL) )
cCabec	:= Left( Upper(cSQL), nPos1-1 )
cQuery	:= Subs( Upper(cSQL), nPos1 )

if !Empty( cCabec )
	while ( nPos1 := At( "COLUMN", cCabec ) ) > 0
		nPos2	:= At( " AS ", cCabec )
		cCampo	:= Alltrim( Subs( cCabec, nPos1+6, nPos2-nPos1-6 ) )
		cCabec	:= Alltrim( Subs( cCabec, nPos2+4 ) )
		cTipo	:= Left( cCabec, 1 )
		nTam	:= nil
		nDec	:= nil
		if cTipo == "N"
			nPos1	:= at("(", cCabec )
			nPos2	:= at(",", cCabec )
			nTam	:= Val( Alltrim( Subs( cCabec, nPos1+1, nPos2-nPos1-1 ) ) )
			cCabec	:= Alltrim( Subs( cCabec, nPos2+1 ) )

			nPos1	:= at(")", cCabec )
			nDec	:= Val( Alltrim( Left( cCabec, nPos1-1 ) ) )
		endif
		aAdd( aSetField, { cCampo, cTipo, nTam, nDec } )
	end
endif

if !Empty( cQuery )
	aAdd( aTrats, { "%TABLE:"	, {|x| RetSQLName(x) } } )
	aAdd( aTrats, { "%XFILIAL:"	, {|x| "'"+xFilial(x)+"'" } } )
	aAdd( aTrats, { "%NOTDEL"	, {|x| "D_E_L_E_T_ = ' '" } } )
	aAdd( aTrats, { "%EXP:"		, {|x| ToStr(Eval( &('{|| '+x+' }') )) } } )
	
	// Coloca RetSQLName
	for i := 1 to len( aTrats )
		while ( nPos1 := At( aTrats[i,1], cQuery ) ) > 0
			nPos2 := At( "%", Subs( cQuery, nPos1 + 1 ) )
			cToken := Subs( cQuery, nPos1 + Len(aTrats[i,1]), nPos2 - Len(aTrats[i,1]) )
			cQuery := Left( cQuery, nPos1 - 1 )+Eval( aTrats[i,2], cToken )+Subs( cQuery, nPos1 + nPos2 + 1 )
		end
	next i
	
	// Aplica o changequery
	if !("%NOPARSER%"$cCabec)
		cQuery := ChangeQuery( cQuery )
	endif
endif
	
Return { cQuery, aSetField }

Static Function ToStr( uVar )
Local cRet

if ValType( uVar ) == "L"
	cRet := if( uVar, "True", "False" )
elseif ValType( uVar ) == "N"
	cRet := Str( uVar )
elseif ValType( uVar ) == "D"
	cRet := "'"+DToS( uVar )+"'"
elseif ValType( uVar ) == "U"
	cRet := ""
else
	cRet := "'"+uVar+"'"
endif

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC695Err  บAutor  ณRafael Rodrigues    บ Data ณ 31/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTratamento de erro na emissao dos documentos                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC695Err(E)
Aviso( STR0048, STR0049+E:Description, {"Ok"}, 3 ) //"Erro na configura็ใo"###"O seguinte erro ocorreu na tentariva de gerar o documento: "
Return .F.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC695VarChบAutor  ณRafael Rodrigues    บ Data ณ 29/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEvento de troca de linha no ListBox das variaveis           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC695VarCh()

if len( aVars ) > 0
	M->JIZ_NOME 	:= PadR( aVars[oListVar:nAt,1], TamSX3("JIZ_NOME")[1] )
	M->JIZ_TIPO 	:= aVars[oListVar:nAt,2]
	M->JIZ_CONTEM	:= aVars[oListVar:nAt,4]
endif

oEnchJIZ:Refresh()
oContem:Refresh()
oBtnUp:Refresh()
oBtnDwn:Refresh()

AtuHelp()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC695SetVlบAutor  ณRafael Rodrigues    บ Data ณ 29/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao dos campos da JIZ que atualizam os dados na array บฑฑ
ฑฑบ          ณaVars                                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC695SetVl( nPos, cValor )
Default cValor := &(ReadVar())

// Se o campo Nome foi deixado em branco, coloca texto padrใo no list
if nPos == 1 .and. Empty( &(ReadVar()) )
	aVars[oListVar:nAt,nPos] := "SemNome"
else
	aVars[oListVar:nAt,nPos] := cValor
endif
oListVar:Refresh()

AtuHelp()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC695When บAutor  ณRafael Rodrigues    บ Data ณ 29/Jan/2006 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณWhen dos campos da JIZ, para impedir edicao de campos quandoบฑฑ
ฑฑบ          ณo List estiver somente com a linha em branco.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC695When()

if "JIZ_CONTEM"$Upper(ReadVar())
	aVars[oListVar:nAt,4] := &(ReadVar())
endif

Return !Empty(aVars[oListVar:nAt,1])

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGEAtuSX2  ณ Autor ณRafael Rodrigues      ณ Data ณ 20/Dez/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de processamento da gravacao do SX2 - Arquivos      ณฑฑ 
ฑฑณ          ณ Adiciona as tabelas para regra de visibilidade             ณฑฑ 
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao GE                                             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GEAtuSX2()
Local aSX2   := {}							//Array que contem as informacoes das tabelas
Local aEstrut:= {}							//Array que contem a estrutura da tabela SX2
Local i      := 0							//Contador para laco
Local j      := 0							//Contador para laco
Local cPath									//String para caminho do arquivo 
Local cNome									//String para nome da empresa e filial

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG",;
			"X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO","X2_PYME"}

SX2->( dbSetOrder(1) )	
SX2->( dbSeek("JA1") ) //Seleciona a tabela que eh padrao do sistema para pegar algumas informacoes
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)  

/******************************************************************************************
* Adiciona as informacoes das tabelas num array, para trabalho posterior
*******************************************************************************************/
aAdd(aSX2,{	"JIY",; 								//Chave
			cPath,;									//Path
			"JIY"+cNome,;							//Nome do Arquivo
			STR0050,;	//Nome Port //"Configuracao de documentos (header)"
			STR0050,;	//Nome Port //"Configuracao de documentos (header)"
			STR0050,;	//Nome Port //"Configuracao de documentos (header)"
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JIY_FILIAL+JIY_CODDOC",;				//Unico
			"S"})									//Pyme

aAdd(aSX2,{	"JIZ",; 								//Chave
			cPath,;									//Path
			"JIZ"+cNome,;							//Nome do Arquivo
			STR0051,;		//Nome Port //"Variaveis de documentos (itens)"
			STR0051,;		//Nome Port //"Variaveis de documentos (itens)"
			STR0051,;		//Nome Port //"Variaveis de documentos (itens)"
			0,;										//Delete
			"C",;									//Modo - (C)Compartilhado ou (E)Exclusivo
			"",;									//TTS
			"",;									//Rotina
			"JIZ_FILIAL+JIZ_CODDOC+JIZ_ORDEM",;		//Unico
			"S"})									//Pyme
		
/*******************************************************************************************
Realiza a inclusao das tabelas
*******************************************/
For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i,1])
		If SX2->( !dbSeek(aSX2[i,1]) )
			RecLock("SX2",.T.) //Adiciona registro
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			MsUnLock()
		EndIf
	EndIf
Next i

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGEAtuSX3  ณ Autor ณRafael Rodrigues      ณ Data ณ 20/Dez/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao GE                                             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GEAtuSX3()
Local aSX3           := {}				//Array com os campos das tabelas
Local aEstrut        := {}              //Array com a estrutura da tabela SX3
Local i              := 0				//Laco para contador
Local j              := 0				//Laco para contador
Local cUsadoKey		 := ''				//String que servira para cadastrar um campo como "USADO" em campos chave
Local cReservKey	 := ''				//String que servira para cadastrar um campo como "Reservado" em campos chave
Local cUsadoObr		 := ''				//String que servira para cadastrar um campo como "USADO" em campos obrigatorios
Local cReservObr	 := ''				//String que servira para cadastrar um campo como "Reservado" em campos obrigatorios
Local cUsadoOpc		 := ''				//String que servira para cadastrar um campo como "USADO" em campos opcionais
Local cReservOpc	 := ''				//String que servira para cadastrar um campo como "Reservado" em campos opcionais
Local cUsadoNao		 := ''				//String que servira para cadastrar um campo como "USADO" em campos fora de uso
Local cReservNao	 := ''				//String que servira para cadastrar um campo como "Reservado" em campos fora de uso

/*******************************************************************************************
Define a estrutura do array
*******************************************/
aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER", "X3_PYME"}

SX3->( dbSetOrder(2) )

/*******************************************************************************************
Seleciona as informacoes de alguns campos para uso posterior
*******************************************/
If SX3->( dbSeek("JAE_CODIGO") ) //Este campo eh chave
	cUsadoKey	:= SX3->X3_USADO
	cReservKey	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JAE_DESC") ) //Este campo eh obrigatorio e permite alterar
	cUsadoObr	:= SX3->X3_USADO
	cReservObr	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JAE_DISPAI") ) //Este campo eh opcional e permite alterar
	cUsadoOpc	:= SX3->X3_USADO
	cReservOpc	:= SX3->X3_RESERV
EndIf

If SX3->( dbSeek("JAE_FILIAL") ) //Este campo nao eh usado
	cUsadoNao	:= SX3->X3_USADO
	cReservNao	:= SX3->X3_RESERV
EndIf

/*******************************************************************************************
Monta o array com os campos das tabelas/*
*******************************************/
aAdd(aSX3,{	"JIY",;								//Arquivo
			"01",;								//Ordem
			"JIY_FILIAL",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			"Filial",;					    //Titulo
			"Filial",;					   	//Titulo SPA
			"Filial",;		    			//Titulo ENG
			"Filial",;						//Descricao
			"Filial",;						//Descricao SPA
			"Filial",;						//Descricao ENG
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME
			
aAdd(aSX3,{	"JIY",;								//Arquivo
			"02",;								//Ordem
			"JIY_CODDOC",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			STR0064,;					    //Titulo //"Codigo"
			STR0064,;					   	//Titulo SPA //"Codigo"
			STR0064,;		    			//Titulo ENG //"Codigo"
			STR0064,;						//Descricao //"Codigo"
			STR0064,;						//Descricao SPA //"Codigo"
			STR0064,;						//Descricao ENG //"Codigo"
			"@!",;								//Picture
			'ExistChav("JIY",M->JIY_CODDOC) .and. FreeForUse("JIY",M->JIY_CODDOC)',;								//VALID
			cUsadoKey,;							//USADO
			'GetSXENum("JIY","JIY_CODDOC")',;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservKey,;						//RESERV
			"","","","S","V",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JIY",;								//Arquivo
			"03",;								//Ordem
			"JIY_DESDOC",;						//Campo
			"C",;								//Tipo
			40,;								//Tamanho
			0,;									//Decimal
			STR0052,;					    //Titulo //"Descricao"
			STR0052,;					   	//Titulo SPA //"Descricao"
			STR0052,;		    			//Titulo ENG //"Descricao"
			STR0052,;						//Descricao //"Descricao"
			STR0052,;						//Descricao SPA //"Descricao"
			STR0052,;						//Descricao ENG //"Descricao"
			"@S30",;								//Picture
			"",;								//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME	
			
			
aAdd(aSX3,{	"JIY",;								//Arquivo
			"04",;								//Ordem
			"JIY_ARQUIV",;						//Campo
			"C",;								//Tipo
			255,;								//Tamanho
			0,;									//Decimal
			STR0065,;					    //Titulo //"Arquivo DOT"
			STR0065,;					    //Titulo //"Arquivo DOT"
			STR0065,;					    //Titulo //"Arquivo DOT"
			STR0065,;					    //Titulo //"Arquivo DOT"
			STR0065,;					    //Titulo //"Arquivo DOT"
			STR0065,;					    //Titulo //"Arquivo DOT"
			"@S30",;								//Picture
			"Vazio().or.File(M->JIY_ARQUIV)",;		//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"JIY001",;							//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME	
			
aAdd(aSX3,{	"JIY",;								//Arquivo
			"05",;								//Ordem
			"JIY_STATUS",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			STR0053,;					    	//Titulo //"Status"
			STR0053,;					    	//Titulo //"Status"
			STR0053,;					    	//Titulo //"Status"
			STR0053,;					    	//Titulo //"Status"
			STR0053,;					    	//Titulo //"Status"
			STR0053,;					    	//Titulo //"Status"
			"",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			'"1"',;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","S","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"1=Disponivel;2=Indisponivel","1=Disponivel;2=Indisponivel","1=Disponivel;2=Indisponivel",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 
			
			
aAdd(aSX3,{	"JIY",;								//Arquivo
			"06",;								//Ordem
			"JIY_GRPERG",;						//Campo
			"C",;								//Tipo
			6,;								//Tamanho
			0,;									//Decimal
			STR0054,;				    //Titulo //"Gr.Perguntas"
			STR0054,;				    //Titulo //"Gr.Perguntas"
			STR0054,;				    //Titulo //"Gr.Perguntas"
			STR0054,;				    //Titulo //"Gr.Perguntas"
			STR0054,;				    //Titulo //"Gr.Perguntas"
			STR0054,;				    //Titulo //"Gr.Perguntas"
			"@!",;								//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME	 
			
aAdd(aSX3,{	"JIY",;								//Arquivo
			"07",;								//Ordem
			"JIY_RESPAU",;						//Campo
			"C",;								//Tipo
			255,;									//Tamanho
			0,;									//Decimal
			STR0055,;						    //Titulo //"Resp.Autom."
			STR0055,;						    //Titulo //"Resp.Autom."
			STR0055,;						    //Titulo //"Resp.Autom."
			STR0055,;						    //Titulo //"Resp.Autom."
			STR0055,;						    //Titulo //"Resp.Autom."
			STR0055,;						    //Titulo //"Resp.Autom."
			"@S30",;									//Picture
			"",;								//VALID
			cUsadoOpc,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservOpc,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME 
			
aAdd(aSX3,{	"JIZ",;								//Arquivo
			"01",;								//Ordem
			"JIZ_FILIAL",;						//Campo
			"C",;								//Tipo
			2,;									//Tamanho
			0,;									//Decimal
			STR0056,;						    //Titulo //"Filial"
			STR0056,;						   	//Titulo SPA //"Filial"
			STR0056,;			    			//Titulo ENG //"Filial"
			STR0056,;							//Descricao //"Filial"
			STR0056,;							//Descricao SPA //"Filial"
			STR0056,;							//Descricao ENG //"Filial"
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JIZ",;								//Arquivo
			"02",;								//Ordem
			"JIZ_CODDOC",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			STR0057,;						    //Titulo //"Cod.Docto."
			STR0057,;						    //Titulo //"Cod.Docto."
			STR0057,;						    //Titulo //"Cod.Docto."
			STR0057,;						    //Titulo //"Cod.Docto."
			STR0057,;						    //Titulo //"Cod.Docto."
			STR0057,;						    //Titulo //"Cod.Docto."
			"@!",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JIZ",;								//Arquivo
			"03",;								//Ordem
			"JIZ_ORDEM",;						//Campo
			"C",;								//Tipo
			3,;									//Tamanho
			0,;									//Decimal
			STR0058,;						    //Titulo //"Ordem"
			STR0058,;						    //Titulo //"Ordem"
			STR0058,;						    //Titulo //"Ordem"
			STR0058,;						    //Titulo //"Ordem"
			STR0058,;						    //Titulo //"Ordem"
			STR0058,;						    //Titulo //"Ordem"
			"999",;								//Picture
			"",;								//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","V",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME


aAdd(aSX3,{	"JIZ",;								//Arquivo
			"04",;								//Ordem
			"JIZ_NOME",;						//Campo
			"C",;								//Tipo
			20,;								//Tamanho
			0,;									//Decimal
			STR0010,;						    //Titulo //"Nome"
			STR0010,;						   	//Titulo SPA //"Nome"
			STR0010,;			    			//Titulo ENG //"Nome"
			STR0010,;							//Descricao //"Nome"
			STR0010,;							//Descricao SPA //"Nome"
			STR0010,;							//Descricao ENG //"Nome"
			"",;								//Picture
			"AC695SetVl(1)",;					//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","AC695When()","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JIZ",;								//Arquivo
			"05",;								//Ordem
			"JIZ_TIPO",;						//Campo
			"C",;								//Tipo
			1,;									//Tamanho
			0,;									//Decimal
			STR0011,;						    //Titulo //"Tipo"
			STR0011,;						    //Titulo //"Tipo"
			STR0011,;						    //Titulo //"Tipo"
			STR0011,;						    //Titulo //"Tipo"
			STR0011,;						    //Titulo //"Tipo"
			STR0011,;						    //Titulo //"Tipo"
			"",;								//Picture
			'Pertence("CDNLMQ") .and. AC695SetVl(2)',;		//VALID
			cUsadoObr,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservObr,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"A=Array;C=Char;D=Date;N=Number;L=Logical;M=Macro;Q=Query","A=Array;C=Char;D=Date;N=Number;L=Logical;M=Macro;Q=Query","A=Array;C=Char;D=Date;N=Number;L=Logical;M=Macro;Q=Query",;							//CBOX, CBOX SPA, CBOX ENG
			"","AC695When()","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JIZ",;								//Arquivo
			"06",;								//Ordem
			"JIZ_MEMO1",;						//Campo
			"C",;								//Tipo
			6,;									//Tamanho
			0,;									//Decimal
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			"",;								//Picture
			"",;		//VALID
			cUsadoNao,;							//USADO
			"",;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

aAdd(aSX3,{	"JIZ",;								//Arquivo
			"07",;								//Ordem
			"JIZ_CONTEM",;						//Campo
			"M",;								//Tipo
			80,;									//Tamanho
			0,;									//Decimal
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			STR0059,;						    //Titulo //"Conteudo"
			"",;								//Picture
			"AC695SetVl(4)",;					//VALID
			cUsadoNao,;							//USADO
			'If(Inclui,"",MSMM(JIZ->JIZ_MEMO1))',;								//RELACAO
			"",;								//F3
			1,;									//NIVEL
			cReservNao,;						//RESERV
			"","","","N","",;					//CHECK, TRIGGER, PROPRI, BROWSE, VISUAL
			"V","","",;							//CONTEXT, OBRIGAT, VLDUSER
			"","","",;							//CBOX, CBOX SPA, CBOX ENG
			"","AC695When()","","","","S"})				//PICTVAR, WHEN, INIBRW, SXG, FOLDER, PYME

/******************************************************************************************
Grava informacoes do array no banco de dados
******************************************************************************************/
ProcRegua(Len(aSX3))

SX3->(DbSetOrder(2))	

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i,1])
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])
				If FieldPos(aEstrut[j])>0 .And. aSX3[i,j] != NIL
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			MsUnLock()
		Endif
	EndIf
Next i

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGEAtuSIX  ณ Autor ณRafael Rodrigues      ณ Data ณ 20/Dez/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao GE                                             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GEAtuSIX()
Local aSix      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SiX
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco
Local lDelInd   := .F.
/*********************************************************************************************
Define estrutura do array
*********************************************************************************************/
aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3",;
		   "NICKNAME","SHOWPESQ"}

aAdd(aSIX,{	"JIY",;   										//Indice
			"1",;                 								//Ordem
			"JIY_FILIAL+JIY_CODDOC",;  							//Chave
			STR0060,;     						//Descicao Port. //"Codigo do documento"
			STR0060,;     						//Descicao Port. //"Codigo do documento"
			STR0060,;     						//Descicao Port. //"Codigo do documento"
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd(aSIX,{	"JIY",;   										//Indice
			"2",;                 								//Ordem
			"JIY_FILIAL+JIY_DESDOC+JIY_CODDOC",;  							//Chave
			STR0061,;     						//Descicao Port. //"Descricao + Codigo do documento"
			STR0061,;     						//Descicao Port. //"Descricao + Codigo do documento"
			STR0061,;     						//Descicao Port. //"Descricao + Codigo do documento"
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

aAdd(aSIX,{	"JIZ",;   										//Indice
			"1",;                 								//Ordem
			"JIZ_FILIAL+JIZ_CODDOC+JIZ_ORDEM",;  							//Chave
			STR0062,;     						//Descicao Port. //"Codigo do documento + Ordem"
			STR0062,;     						//Descicao Port. //"Codigo do documento + Ordem"
			STR0062,;     						//Descicao Port. //"Codigo do documento + Ordem"
			"S",; 												//Proprietario
			"",;  												//F3
			"",;  												//NickName
			"S"}) 												//ShowPesq  

/*********************************************************************************************
Grava as informacoes do array na tabela six
*********************************************************************************************/
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
			lDelInd := .F.
		Else
			RecLock("SIX",.F.)
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		EndIf
		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			MsUnLock()
			If lDelInd
				TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
			Endif	
		EndIf
	EndIf
Next i

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณGEAtuSXB  ณ Autor ณRafael Rodrigues      ณ Data ณ 20/Dez/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Funcao para atualiza็ใo das consultas padroes do sistema   ณฑฑ
ฑฑณ          ณ para quando o cliente for utilizar visibilidade            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao GE                                             ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function GEAtuSXB()
Local aSXB      := {}						//Array que armazenara os indices
Local aEstrut   := {}				        //Array com a estrutura da tabela SXB
Local i         := 0 						//Contador para laco
Local j         := 0 						//Contador para laco

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine estrutura do arrayณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aEstrut:= {"XB_ALIAS", "XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI", "XB_DESCSPA", "XB_DESCENG", "XB_CONTEM", "XB_WCONTEM"}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine os novos conteudos dos filtros das consultasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd(aSXB,{	"JIY001","1","01","RE",;				// ALIAS, TIPO, SEQ, COLUNA
			STR0063,;					// DESCRI //"Buscar arquivo DOT"
			STR0063,;					// DESCRI //"Buscar arquivo DOT"
			STR0063,;					// DESCRI //"Buscar arquivo DOT"
			"JIY", "" })					// CONTEM, WCONTEM

aAdd(aSXB,{	"JIY001","2","01","01",;				// ALIAS, TIPO, SEQ, COLUNA
			STR0063,;					// DESCRI //"Buscar arquivo DOT"
			STR0063,;					// DESCRI //"Buscar arquivo DOT"
			STR0063,;					// DESCRI //"Buscar arquivo DOT"
			"AC695GetF()", "" })					// CONTEM, WCONTEM

aAdd(aSXB,{	"JIY001","5","01","",;					// ALIAS, TIPO, SEQ, COLUNA
			"",;									// DESCRI
			"",;									// DESC SPA
			"",;									// DESC ENG
			"M->JIY_ARQUIV", ""})					// CONTEM, WCONTEM

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessa consultas para alteracao                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(dbSetOrder(1)) //XB_ALIAS+XB_TIPO+XB_SEQ	
For i := 1 To Len(aSXB)
	If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
		RecLock("SXB",.T.)
	Else
		RecLock("SXB",.F.)
	EndIf
	For j:=1 To Len(aSXB[i])
		If FieldPos(aEstrut[j]) > 0
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	MsUnLock()
Next i

Return
                                                                                       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDEF  บ Autor ณKaren Honda         บ Data ณ05/05/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Implementa menu funcional                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Menus                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Array contendo as Rotinas a executar do programa      ณ
//ณ ----------- Elementos contidos por dimensao ------------     ณ
//ณ 1. Nome a aparecer no cabecalho                              ณ
//ณ 2. Nome da Rotina associada                                  ณ
//ณ 3. Usado pela rotina                                         ณ
//ณ 4. Tipo de Transao a ser efetuada                          ณ
//ณ    1 - Pesquisa e Posiciona em um Banco de Dados             ณ
//ณ    2 - Simplesmente Mostra os Campos                         ณ
//ณ    3 - Inclui registros no Bancos de Dados                   ณ
//ณ    4 - Altera o registro corrente                            ณ
//ณ    5 - Remove o registro corrente do Banco de Dados          ณ
//ณ    6 - Replicar o registro corrente do Banco de Dados        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local aRotina   := {	{ STR0002	,"AxPesqui",0,1},; //"Pesquisar"
						{ STR0003	,"AC695Man",0,2},; //"Visualizar"
						{ STR0004	,"AC695Man",0,3},; //"Incluir"
						{ STR0005	,"AC695Man",0,4},; //"Alterar"
						{ STR0006	,"AC695Man",0,5},; //"Excluir"
						{ STR0007	,"AC695Dup",0,6}} //"Replicar"


Return aRotina