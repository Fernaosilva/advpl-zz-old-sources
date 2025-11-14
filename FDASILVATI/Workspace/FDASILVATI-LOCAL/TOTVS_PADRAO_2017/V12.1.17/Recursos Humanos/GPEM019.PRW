#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEM019.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM019  ³ Autor ³ Leandro Drumond            ³ Data   ³09/08/2013³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Integracoes com a folha de pagamento.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM019()		                   	                             ³±±
±±³ÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Mensal                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³   Data ³   FNC     ³  Motivo da Alteracao                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Esther V.   ³31/03/15³TS9103     ³Ajuste para nao realizar integracao caso    ³±±
±±³            ³        ³           ³não haja verba de VR cadastradas.           ³±±
±±³Allyson M   ³29/12/15³TUCPC2     ³Ajuste p/ permitir a integracao do roteiro  ³±±
±±³            ³        ³           ³BEN (tipo I) no calculo de rescisao.        ³±±
±±³P. Pompeu   ³11/03/16³TUPMBA     ³Adicionado Filtro na Função RchIntFields    ³±±
±±³Allyson M   ³06/06/16³TVBNGB     ³Ajuste na validacao de acesso da filial p/  ³±±
±±³            ³        ³           ³caso de filial compartilhado.        	     ³±±
±±³Esther V.   ³23/06/16³           ³Ajuste no filtro da carga da tela quando vem³±±
±±³		       ³		³           ³do GPEM040. Ajuste na definicao do Menu.    ³±±
±±³Leandro Dr. ³01/07/16³TVNVNU     ³Criaçao de funcionalidade para cancelamento ³±±
±±³            ³        ³           ³da integração.                              ³±±
±±³Gabriel A.  ³15/12/16³98624      ³Ajuste na integração de roteiros com número ³±±
±±³            ³        ³MRH-1083   ³de pagamento diferente do fa Folha.         ³±±
±±³Renan Borges³24/01/17³MRH-5410   ³Ajuste para filtrar os registros corretamen-³±±
±±³            ³        ³           ³te na rotina de integrações.                ³±±
±±³Gabriel A.  ³22/03/17³MRH-8354   ³Ajuste na integração chamada pelo GPEM040   ³±±
±±³            ³        ³           ³para que permita trocar o período do filtro.³±±
±±ºRenan Borges³29/03/17³MRH-8998   ³Ajuste para quando realizar o cancelamento  ³±±
±±º            ³        ³           ³ da integração da rescisão seja retornado   ³±±
±±º            ³        ³           ³aos roteiros originais as verbas integra-   ³±±
±±º            ³        ³           ³das. Para a efetivação da correção é neces  ³±±
±±º            ³        ³           ³sário a integração e cancelamento dos da-   ³±±
±±º            ³        ³           ³dos novamente.                              ³±±
±±³Paulo O I   ³13/04/17³DRHPAG-239 ³Melhoria -  remoção de dependencias do ctree³±±
±±³Gabriel A.  ³08/05/17³DRHPAG-1263³Melhora de performance na integração de     ³±±
±±³            ³        ³           ³férias.                                     ³±±
±±³Eduardo K.  ³27/12/17³MPRIMESP-  ³Ajuste p/ somente permitir integrar pgto de ³±±
±±³            ³        ³12665      ³beneficios com o mesmo numero de pagamento  ³±±
±±³            ³        ³	        ³da folha.									 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/

Function GPEM019()
Local aArea			:= GetArea()
Local aColsMark		:= {}
Local aPerAtual		:= {}
Local cIdCab
Local cIdGrid
Local cFilAux		:= cFilAnt
Local lMarcar		:= .F.
Local lGpem040		:= FunName() == "GPEM040"
Local oPanelUp
Local oTela
Local oPanelDown
Local oGroup
LOcal oFont
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local bIntegra		:= {|| GPM019IniProc(.F.) }
Local bCancela		:= {|| GPM019IniProc(.T.) }

Private aRotMark   	:= {}
Private cFilRCH		:= Space( GetSx3Cache("RCH_FILIAL", "X3_TAMANHO") )
Private cProcFil	:= Space( GetSx3Cache("RCH_PROCES", "X3_TAMANHO") )
Private cRotFil		:= Space( GetSx3Cache("RCH_ROTEIR", "X3_TAMANHO") )
Private cPerFil		:= Space( GetSx3Cache("RCH_PER", "X3_TAMANHO") )
Private cSemFil		:= Space( GetSx3Cache("RCH_NUMPAG", "X3_TAMANHO") )
Private cAliasMark 	:= "TABAUX"
Private oMark
Private oDlgMark	:= Nil

Private oTmpTable := Nil

If lGpem040
	//Utiliza o processo da rescisão
	cFilRCH		:=  xFilial("RCH")
	cProcFil 	:= cProcesso
	cPerFil		:= cPeriodo
	cSemFil		:= cSemana
	
	If Empty(cPerFil)
		fGetPerAtual( @aPerAtual, xFilial("RCH"), SRA->RA_PROCES, fGetRotOrdinar() ) // Busca o periodo aberto da folha
	
		If !Empty(aPerAtual)
			cFilRCH		:=  xFilial("RCH")
			cProcFil	:= 	aPerAtual[1,8]
			//cRotFil	:=	aPerAtual[1,3]
			cPerFil		:=	aPerAtual[1,1]
			cSemFil 	:= 	aPerAtual[1,2]
		Else
			lGpem040	:= .F.
		EndIf
	EndIf
EndIf

If !fCriaTmp()
	Help( ,, STR0030,, STR0004, 1, 0) //"Nenhum dos roteiros aptos a integração possuem período de cálculo ativo."
EndIf

DbSelectArea(cAliasMark)
SET FILTER TO

aColsMark:= fMntColsMark()

aAdvSize	:= MsAdvSize( .F.,.F.,370)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 15 }
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )

Define MsDialog oDlgMark FROM 0, 0 To 500, 800 Title STR0001 Pixel  ////"Integrações com a Folha de Pagamento"

// Cria o conteiner onde serão colocados os paineis
oTela     := FWFormContainer():New( oDlgMark )
cIdCab	  := oTela:CreateHorizontalBox( 13 )
cIdGrid   := oTela:CreateHorizontalBox( 80 )

oTela:Activate( oDlgMark, .F. )

//Cria os paineis onde serao colocados os browses
oPanelUp  	:= oTela:GeTPanel( cIdCab )
oPanelDown  := oTela:GeTPanel( cIdGrid )
 	
	@ 0 , aObjSize[1,2]	GROUP oGroup TO 26,aObjSize[1,4]*0.62 LABEL OemToAnsi(STR0039) OF oPanelUp PIXEL	//"Filtro"
	oGroup:oFont:=oFont
	
	@ aObjSize[1,1]*0.5, aObjSize[1,2]+1 		SAY   OemToAnsi(GetSx3Cache("RCH_FILIAL", "X3_TITULO")) SIZE 038,007 OF oPanelUp PIXEL
	@ (aObjSize[1,1]*0.5)+6, aObjSize[1,2]+1 	MSGET cFilRCH SIZE 010,007	OF oPanelUp PIXEL WHEN !lGpem040 F3 'SM0' HASBUTTON VALID Gp19VldMark(.T.)

	@ aObjSize[1,1]*0.5, aObjSize[1,2]+80 		SAY   OemToAnsi(GetSx3Cache("RCH_PROCES", "X3_TITULO")) SIZE 038,007 OF oPanelUp PIXEL
	@ (aObjSize[1,1]*0.5)+6, aObjSize[1,2]+80 	MSGET cProcFil SIZE 010,007	OF oPanelUp PIXEL WHEN !lGpem040 F3 "RCJ" HASBUTTON VALID Gp19VldMark()
	
	@ aObjSize[1,1]*0.5	, aObjSize[1,2]+160 	SAY   OemToAnsi(GetSx3Cache("RCH_ROTEIR", "X3_TITULO")) SIZE 038,007 OF oPanelUp PIXEL
	@ (aObjSize[1,1]*0.5)+6, aObjSize[1,2]+160	MSGET cRotFil SIZE 010,007	OF oPanelUp PIXEL WHEN !lGpem040 F3 "SRY" HASBUTTON VALID Gp19VldMark()
	
	@ aObjSize[1,1]*0.5	, aObjSize[1,2]+240		SAY   OemToAnsi(GetSx3Cache("RCH_PER", "X3_TITULO")) SIZE 038,007 OF oPanelUp PIXEL
	@ (aObjSize[1,1]*0.5)+6, aObjSize[1,2]+240	MSGET cPerFil SIZE 010,007	OF oPanelUp PIXEL HASBUTTON VALID Gp19VldMark()
	
	@ aObjSize[1,1]*0.5	, aObjSize[1,2]+320		SAY   OemToAnsi(GetSx3Cache("RCH_NUMPAG", "X3_TITULO")) SIZE 038,007 OF oPanelUp PIXEL
	@ (aObjSize[1,1]*0.5)+6, aObjSize[1,2]+320	MSGET cSemFil SIZE 010,007	OF oPanelUp PIXEL HASBUTTON VALID Gp19VldMark()

oMark := FWMarkBrowse():New()

oMark:SetAlias((cAliasMark))
oMark:SetFields(aColsMark)

//Indica o container onde sera criado o browse
oMark:SetOwner(oPanelDown)

oMark:bAllMark := { || SetMarkAll(oMark:Mark(),lMarcar := !lMarcar ), oMark:Refresh(.T.)  }

// Define o campo que sera utilizado para a marcação
oMark:SetFieldMark( 'TAB_OK')
oMark:SetValid({||.T.})
oMark:AddButton(STR0005, bIntegra,,,, .F., 2 ) //'Integrar'
//Não exibe botão de cancelamento quando chamada for originada pelas rotinas de cálculo.
If !(FunName() $ "GPEM040*GPEM030*GPEM630")
	oMark:AddButton(STR0042, bCancela,,,, .F., 2 ) //"Cancelar Integração"
Else
	oMark:SetMenuDef("GPEM019")
EndIf

oMark:AddLegend( "Empty(TAB_INTEG)", "GREEN", STR0002 ) //Apto a integrar
oMark:AddLegend( "!Empty(TAB_INTEG)", "RED" , STR0003 ) //Integrado

oMark:Activate()

ACTIVATE MSDIALOG oDlgMark CENTERED

oTmpTable:Delete()  
oTmpTable := Nil 

//Retorna a filial para a que estava logada antes da execução da rotina
cFilAnt := cFilAux
RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GPM019IniProc ³ Autor ³ Leandro Drumond     ³ Data ³10/08/13³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicia as integracoes.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 		                                   					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEM019           			                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Function GPM019IniProc(lCancela)
Local bProcesso		:= {|oSelf| GPM019Processa(oSelf)}
Local cCadastro 	:= STR0001 //"Integrações com a Folha de Pagamento"
Local cDescricao	:= STR0006 //"Este programa efetuará a integração dos roteiros previamente marcados com a folha de pagamento"
Local cMarca 		:= oMark:Mark()
Local cProcAux		:= ""
Local lGpem040		:= FunName() == "GPEM040"  

DEFAULT lCancela := .F.

Private aTitle 		:= {}
Private aLog   		:= {}

/*Variaveis usada nas integracoes cde VT, VR e VA*/
Private aTamIt		:= TamSx3("RA_ITEM")
Private aTamClVL	:= TamSx3("RA_CLVL")
Private lTemItem	:= !Empty( aTamIt )
Private lTemClVl	:= !Empty( aTamClVl )

If lCancela
	cDescricao	:= STR0040 //"Este programa efetuará o cancelamento da integração dos roteiros previamente selecionados."
	bProcesso		:= {|oSelf| GPM019Cancela(oSelf)}
Else
	bProcesso		:= {|oSelf| GPM019Processa(oSelf)}
EndIf

DbSelectArea(cAliasMark)
DbGoTop()

While !Eof()
	If oMark:IsMark(cMarca)
		If lCancela .and. !Empty(TAB_INTEG)
			aAdd(aRotMark,{TAB_PROC, TAB_ROT, TAB_PER, TAB_NPAG, TAB_TPROT, TAB_DTREF, TAB_FIL,TAB_DESC})
		ElseIf !lCancela .and. Empty(TAB_INTEG)
			aAdd(aRotMark,{TAB_PROC, TAB_ROT, TAB_PER, TAB_NPAG, TAB_TPROT, TAB_DTREF, TAB_FIL,TAB_DESC})
		EndIf		
	EndIf 
	
	DbSkip()
EndDo

DbGoTop()

If Empty(aRotMark)
	Help( ,, STR0030,, STR0010, 1, 0) //"Nenhum roteiro selecionado."
	SetMarkAll(oMark:Mark(),.F. )
	oMark:Refresh() //Atualiza markbrowse
	Gp19VldMark()	
Else
	tNewProcess():New( "GPEM019" , cCadastro , bProcesso , cDescricao , "",,,,,.T.)
	If lGpem040
		MsgInfo(OemToAnsi(STR0038), OemToAnsi(STR0001)) //Integração realizada com sucesso!
	EndIf
EndIf

If lGpem040
	oDlgMark:End()
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GPM019Processa³ Autor ³ Leandro Drumond     ³ Data ³10/08/13³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa as integracoes.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 		                                   					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEM019           			                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function GPM019Processa(oSelf)

Local aPeriodo		:= {}
Local aCodFol		:= {}
Local aLogAux		:= {}
Local aPerAberto	:= {}
Local cAcessaSRA	:= &( " { || " + IF( Empty( cAcessaSRA := ChkRH( "GPEM019" , "SRA" , "2" ) ) , ".T." , cAcessaSRA ) + " } " )
Local cFilAux		:= ""
Local cFilBkp		:= ""
Local cCposQuery	:= ""
Local cWhere		:= ""
Local cJoin			:= ""
Local cPdEmp   		:= ""
Local cPdFun   		:= ""
Local cAnoMes		:= ""
Local cFilFol 		:= ""
Local cProcFol		:= ""
Local cPerFol		:= ""
Local cSemFol		:= ""
Local cKeyRCH		:= ""
Local dDataRef		:= CtoD("")
Local lIntOk		:= .T.
Local lResFer		:= .F.
Local nPos			:= 0
Local nNumReg		:= 0
Local nNumLog		:= 0
Local nPosSem		:= 0
Local aPerAtual		:= {}
Local lGPM19INTEG	:= ExistBlock("GPM19INTEG")
Local nSobreporB	// Se Sobrepões os lançamentos (integração VA|VR|BEN)


Private cAliasSRA	:= "QSRA"
Private cRotBen		:= ""
Private nSobrepor	:= 0	//Usada nas integraoes de VT/VR/VA/PLA. Nao ira sobrepor lancamentos.
Private cRotFol		:= ""
Private aVbsForn	:= {}	//Usada na integracao do PLA para obter as verbas de empresa especificas por fornecedor

Pergunte("GPEM015A", .F.)	// Carrega o grupo de perguntas, a definição da sobreposição vira do conteúdo gravado, mesmo quando a integração ocorrer pelo GPEM019
nSobreporB := MV_PAR04

cCposQuery 	:= "%SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, SRA.RA_ITEM, SRA.RA_CLVL, SRA.RA_CATFUNC, SRA.RA_PROCES%"

oSelf:SetRegua1(Len(aRotMark))
oSelf:SaveLog( STR0008 + " - " + STR0009) //"Integração com a Folha de Pagamento"##"Inicio do processamento" 

cFilBkp := cFilAnt

For nPos := 1 to Len(aRotMark)

	oSelf:IncRegua1(STR0008 + " - " + aRotMark[nPos,1] + "/" + aRotMark[nPos,3] + "/" + aRotMark[nPos,2] + " - " + aRotMark[nPos,8])
	
	If cKeyRCH <> aRotMark[nPos,7] + aRotMark[nPos,1] + aRotMark[nPos,3] + aRotMark[nPos,4] .Or. aRotMark[nPos,5] $ "3*4" .Or. (nPos - 1 > 0 .And. aRotMark[nPos,5] $ "3*4") .Or. lResFer
	
		DbSelectArea("RCH")
		DbSetOrder(1)
		If cKeyRCH <> aRotMark[nPos,7] + aRotMark[nPos,1] + aRotMark[nPos,3] + aRotMark[nPos,4] .Or. lResFer
			cKeyRCH := aRotMark[nPos,7] + aRotMark[nPos,1] + aRotMark[nPos,3] + aRotMark[nPos,4]
			If !Dbseek(cKeyRCH + fGetRotOrdinar()) //Busca período da folha
				If !Dbseek(cKeyRCH + fGetCalcRot("9")) //Busca período autonomo
					If !( fGetPerAtual(aPerAtual,aRotMark[nPos,7],aRotMark[nPos,1],fGetRotOrdinar() ) )
						If !( fGetPerAtual(aPerAtual,aRotMark[nPos,7],aRotMark[nPos,1],fGetCalcRot("9") ) )
							Loop //Não possui período para integrar
						Else
							If !( RCH->( MsSeek( aRotMark[nPos,7] + aPerAtual[1][8] + aPerAtual[1][1] + aPerAtual[1][2] + aPerAtual[1][3] ) ) )
								Loop
							EndIf
						EndIf
					Else
						If !( RCH->( MsSeek( aRotMark[nPos,7] + aPerAtual[1][8] + aPerAtual[1][1] + aPerAtual[1][2] + aPerAtual[1][3] ) ) )
							Loop
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf 
		lResFer := aRotMark[nPos,5] $ "3*4"	 //Sempre executa a query de Funcionarios e posiciona na RCH quando o ultimo roteiro processado foi FER ou RES

		If ( Select( cAliasSRA ) > 0 )
			( cAliasSRA )->( dbCloseArea() )
		EndIf
		
		cFilFol := RCH->RCH_FILIAL
		cProcFol:= RCH->RCH_PROCES
		cRotFol	:= RCH->RCH_ROTEIR
		cPerFol	:= RCH->RCH_PER
		cSemFol	:= RCH->RCH_NUMPAG
		
		cWhere := "%"
		cWhere += " SRA.RA_PROCES = '" + cProcFol + "' AND"
		If !(aRotMark[nPos,5] $ "3*4*C")
			cWhere += " NOT EXISTS( SELECT RG_FILIAL, RG_MAT FROM " + RetSqlName( "SRG" ) + " SRG WHERE SRG.D_E_L_E_T_ = ' ' AND SRG.RG_FILIAL = SRA.RA_FILIAL AND SRG.RG_MAT = SRA.RA_MAT AND SRG.RG_EFETIVA <> 'N' ) AND "
		EndIf
		cWhere += " RCH.RCH_FILIAL = '" + cFilFol + "' AND"
		cWhere += " RCH.RCH_PROCES = '" + cProcFol + "' AND"
		cWhere += " RCH.RCH_ROTEIR = '" + cRotFol + "' AND"
		cWhere += " RCH.RCH_PER = '" + cPerFol + "' AND"
		cWhere += " RCH.RCH_NUMPAG = '" + cSemFol + "'"
		
		If FunName() == "GPEM040"
			cWhere += " AND SRA.RA_FILIAL = '" + SRA->RA_FILIAL + "' AND SRA.RA_MAT = '" + SRA->RA_MAT + "' "
		EndIf
			
		cWhere += "%"
	
		cJoin := "%"
		cJoin += FWJoinFilial( "RCH", "SRA" )
		cJoin += "%"
	
		//Obtem quantidade de registro para a regua de processamento
		If !(aRotMark[nPos,5] $ "3*4")
			BeginSql alias cAliasSRA   
				SELECT Count(*) AS NUMREG
				FROM %table:SRA% SRA
				INNER JOIN  %table:RCH% RCH
				ON 			%exp:cJoin%
				WHERE %exp:cWhere% AND
				SRA.%notDel% AND
				RCH.%notDel%
			EndSql
			
			nNumReg := (cAliasSRA)->NUMREG 
			
			( cAliasSRA )->( dbCloseArea() )
			
			BeginSql alias cAliasSRA   
				SELECT %exp:cCposQuery%
				FROM %table:SRA% SRA
				INNER JOIN  %table:RCH% RCH
				ON 			%exp:cJoin%
				WHERE %exp:cWhere% AND
				SRA.%notDel% AND
				RCH.%notDel%	
				ORDER BY RA_FILIAL, RA_MAT
			EndSql
		ElseIF aRotMark[nPos,5] == "3"
			BeginSql alias cAliasSRA   
				SELECT Count(*) AS NUMREG
				FROM %table:SRA% SRA
				INNER JOIN  %table:RCH% RCH ON %exp:cJoin%
				WHERE %exp:cWhere% AND
				EXISTS(SELECT DISTINCT SRH.RH_FILIAL, SRH.RH_MAT FROM %table:SRH% SRH WHERE SRH.RH_FILIAL = SRA.RA_FILIAL AND SRH.RH_MAT = SRA.RA_MAT AND SRH.RH_PROCES = SRA.RA_PROCES AND SRH.RH_PERIODO = %exp:cPerFol% AND SRH.RH_ROTEIR = %exp:aRotMark[nPos,2]% AND SRH.RH_NPAGTO = %exp:cSemFol% AND SRH.D_E_L_E_T_= ' ') AND
				SRA.%notDel% AND
				RCH.%notDel%
			EndSql
			
			nNumReg := (cAliasSRA)->NUMREG
			
			( cAliasSRA )->( dbCloseArea() )
			
			BeginSql alias cAliasSRA   
				SELECT DISTINCT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, SRA.RA_ITEM, SRA.RA_CLVL, SRA.RA_CATFUNC, SRA.RA_PROCES
				FROM %table:SRA% SRA
				INNER JOIN  %table:RCH% RCH ON %exp:cJoin%
				WHERE %exp:cWhere% AND
				EXISTS(SELECT DISTINCT SRH.RH_FILIAL, SRH.RH_MAT FROM %table:SRH% SRH WHERE SRH.RH_FILIAL = SRA.RA_FILIAL AND SRH.RH_MAT = SRA.RA_MAT AND SRH.RH_PROCES = SRA.RA_PROCES AND SRH.RH_PERIODO = %exp:cPerFol% AND SRH.RH_ROTEIR = %exp:aRotMark[nPos,2]% AND SRH.RH_NPAGTO = %exp:cSemFol% AND SRH.D_E_L_E_T_= ' ') AND
				SRA.%notDel% AND
				RCH.%notDel%
				ORDER BY RA_FILIAL, RA_MAT
			EndSql		
		Else
			BeginSql alias cAliasSRA   
				SELECT Count(*) AS NUMREG
				FROM %table:SRA% SRA
				INNER JOIN  %table:RCH% RCH ON %exp:cJoin%
				WHERE %exp:cWhere% AND
				EXISTS(SELECT DISTINCT SRG.RG_FILIAL, SRG.RG_MAT FROM %table:SRG% SRG WHERE SRG.RG_FILIAL = SRA.RA_FILIAL AND SRG.RG_MAT = SRA.RA_MAT AND SRG.RG_PROCES = SRA.RA_PROCES AND SRG.RG_PERIODO = %exp:cPerFol% AND SRG.RG_ROTEIR = %exp:aRotMark[nPos,2]% AND SRG.RG_SEMANA = %exp:cSemFol% AND SRG.D_E_L_E_T_= ' ') AND
				SRA.%notDel% AND
				RCH.%notDel%
			EndSql
			
			nNumReg := (cAliasSRA)->NUMREG
			
			( cAliasSRA )->( dbCloseArea() )
			
			BeginSql alias cAliasSRA   
				SELECT DISTINCT SRA.RA_FILIAL, SRA.RA_MAT, SRA.RA_NOME, SRA.RA_CC, SRA.RA_ITEM, SRA.RA_CLVL, SRA.RA_CATFUNC, SRA.RA_PROCES
				FROM %table:SRA% SRA
				INNER JOIN  %table:RCH% RCH ON %exp:cJoin%
				WHERE %exp:cWhere% AND
				EXISTS(SELECT DISTINCT SRG.RG_FILIAL, SRG.RG_MAT FROM %table:SRG% SRG WHERE SRG.RG_FILIAL = SRA.RA_FILIAL AND SRG.RG_MAT = SRA.RA_MAT AND SRG.RG_PROCES = SRA.RA_PROCES AND SRG.RG_PERIODO = %exp:cPerFol% AND SRG.RG_ROTEIR = %exp:aRotMark[nPos,2]% AND SRG.RG_SEMANA = %exp:cSemFol% AND SRG.D_E_L_E_T_= ' ') AND
				SRA.%notDel% AND
				RCH.%notDel%
				ORDER BY RA_FILIAL, RA_MAT
			EndSql
		EndIf
	Else
		(cAliasSRA)->(DbGoTop())
	EndIf

	If aRotMark[nPos,5] $ "3*4"
		DbSelectArea("RCH")
		DbSetOrder(RetOrder("RCH","RCH_FILIAL+RCH_PROCES+RCH_PER+RCH_NUMPAG+RCH_ROTEIR"))

		DbSeek(aRotMark[nPos,7]+aRotMark[nPos,1]+aRotMark[nPos,3]+aRotMark[nPos,4]+aRotMark[nPos,2])
		
		fRetPerComp(RCH->RCH_MES, RCH->RCH_ANO,aRotMark[nPos,7], aRotMark[nPos,1],fGetRotOrdinar(),@aPerAberto )
		
		If Empty(aPerAberto)
			fRetPerComp(RCH->RCH_MES, RCH->RCH_ANO,aRotMark[nPos,7], aRotMark[nPos,1],fGetCalcRot("9"),@aPerAberto )			
		EndIf

		If Empty(aPerAberto)
			If aRotMark[nPos,5] == "3"
				aAdd(aTitle, OemToAnsi(STR0022))  //"Nao foi encontrado período da folha com a mesma competência do período de férias para integração."
			Else
				aAdd(aTitle, OemToAnsi(STR0027))  //"Nao foi encontrado período da folha com a mesma competência do período de rescisão para integração."
			EndIf
			aAdd(aLog,{})
			aAdd(aLog[Len(aLog)] , STR0023 + aRotMark[nPos,1] + " " + STR0024 + aRotMark[nPos,3] + " " + STR0025 + aRotMark[nPos,4]) //"Processo: ### Período: ### Núm. Pagto: ### "
			Loop
		Else
			If aRotMark[nPos,5] == "3"
				aAdd(aTitle, OemToAnsi(STR0026))  //"Funcionários já possuem dados de Férias integrados"
			Else
				aAdd(aTitle, OemToAnsi(STR0028))  //"Funcionários já possuem dados de Rescisão integrados"
			EndIf
			aAdd(aLog,{})		
			cProcFol 	:= aRotMark[nPos,1]
			cRotFol		:= aPerAberto[1,8]
			cPerFol		:= aPerAberto[1,1]
			cSemFol		:= aPerAberto[1,2]
		EndIf
		DbSelectArea("RGB")
		DbSetOrder(RetOrder("RGB","RGB_FILIAL+RGB_PROCES+RGB_MAT+RGB_PERIOD+RGB_SEMANA+RGB_ROTEIR+RGB_PD+RGB_CC+RGB_ITEM+RGB_CLVL+RGB_SEQ+DTOS(RGB_DTREF)"))
		If aRotMark[nPos,5] == "4"
			DbSelectArea("SRH")
			DbSetOrder(RetOrder("SRH","RH_FILIAL+RH_MAT+RH_ROTEIR+DTOS(RH_DTRECIB)"))
		EndIf
	ElseIf aRotMark[nPos,5] == "8" //Vale Transporte
		aAdd(aTitle, OemToAnsi(STR0014))  //"Funcionários já possuem dados de Vale Transporte integrados"
		aAdd(aLog,{})
		cRotBen := fGetCalcRot("8")
	ElseIf aRotMark[nPos,5] == "C"		//Plano de Saude
		cAnoMes	:=	aRotMark[nPos,3]
		nOrdSRA	:= RetOrder( "SRA", "RA_FILIAL+RA_MAT" )
		aAdd(aTitle, OemToAnsi(STR0021))  //"Funcionários já possuem dados de Plano de Saude integrados"
		aAdd(aLog,{})
	ElseIf aRotMark[nPos,5] == "D"		//Vale Refeicao
		aAdd(aTitle, OemToAnsi(STR0015))  //"Funcionários já possuem dados de Vale Transporte integrados"
		aAdd(aLog,{})
		cRotBen := fGetCalcRot("D")	
	ElseIf aRotMark[nPos,5] == "E"		//Vale Alimentacao
		aAdd(aTitle, OemToAnsi(STR0016))  //"Funcionários já possuem dados de Vale Transporte integrados"
		aAdd(aLog,{})
		cRotBen := fGetCalcRot("E")
	ElseIf aRotMark[nPos,5] == "H"		//Ponto Eletronico
		aAdd(aTitle, OemToAnsi(STR0031))  //"Funcionário já possui dados do Ponto Eletronico integrados"
		aAdd(aLog,{})
		cRotBen := fGetCalcRot("H")	
	ElseIf aRotMark[nPos,5] == "I"
		aAdd(aTitle, OemToAnsi(STR0032))  //"Funcionário já possui dados de Outros Beneficios integrados"
		aAdd(aLog,{})
		cRotBen := fGetCalcRot("H")	
	ElseIf aRotMark[nPos,5] == "K"
		aAdd(aTitle, OemToAnsi(STR0043))  //"Funcionário já possui dados de Valores Extras integrados"
		aAdd(aLog,{})
	EndIf
	
	dDataRef := aRotMark[nPos,6]
	
	oSelf:SetRegua2(nNumReg)
	
	cFilAux := ""
	
	Begin Transaction

		While (cAliasSRA)->( !Eof() )
			oSelf:IncRegua2('')
			
			cFilAnt := (cAliasSRA)->RA_FILIAL
			
			If oSelf:lEnd
				lFechOk := .F.
				DisarmTransaction() 
				Break
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Consiste Filiais e Acessos                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !( (cAliasSRA)->RA_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRA )
				dbSelectArea(cAliasSRA)
				dbSkip()
				Loop
			EndIf
			
			If cFilAux <> (cAliasSRA)->RA_FILIAL
				If !Fp_CodFol(@aCodFol , (cAliasSRA)->RA_FILIAL, .T.) //Carrega verbas
					lFechOk := .F.
					DisarmTransaction() 
					Break
				EndIf
				
				If aRotMark[nPos,5] == "E" //Vale Alimentacao
					aLogAux := aLog //SetMnemonicos zera variavel aLog, pois aLog eh um mnemonico
					SetMnemonicos((cAliasSRA)->RA_FILIAL,NIL,.T.)
					aLog 		:= aLogAux //Retorna conteudo de aLog
					cPdEmp		:= cValToChar(P_PDVAEMP)//-- Base parte Empresa - Vale Alimentação
					cPdFun		:= cValToChar(P_PDVADES)//-- Vale Alimentação
					If Empty(cPdEmp) .or. Empty(cPdFun)
						aAdd(aTitle, OemToAnsi(STR0017))
						aAdd(aLog,{})
						aAdd(aLog[Len(aLog)] , STR0018 ) //"Nao foram informdas as verbas de vale alimentação nos mnemonicos P_PDVAEMP e/ou P_PDVADES. Vale alimentação não foi integrado."
						lIntOk := .F.
						DisarmTransaction()
						Exit
					EndIf	
				EndIf
				cFilAux := (cAliasSRA)->RA_FILIAL
			EndIf
			
			If aRotMark[nPos,5] $ "D*E*I" //Vale refeição/alimentação/outros beneficios
				nSobrepor := nSobreporB
				If nSobrePor == 1 //So apaga a RGB se for para sobrepor.
					fLimpaRGB((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,cProcFol,cPerFol,cSemFol,aRotMark[nPos,2])
				EndIf
			Else
				fLimpaRGB((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,cProcFol,cPerFol,If(aRotMark[nPos,5] == "K", aRotMark[nPos,4], cSemFol),aRotMark[nPos,2])
			EndIf
			
			If aRotMark[nPos,5] == "3"			//Ferias
				lIntOk := fIntegraFer((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,cProcFol,aRotMark[nPos,2],cRotFol,aRotMark[nPos,3],cPerFol,aRotMark[nPos,4],cSemFol,aCodFol)
			ElseIf aRotMark[nPos,5] == "4"   	//Rescisao
				nSobrepor := 1
				lIntOk := fIntegraRes((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,cProcFol,aRotMark[nPos,2],cRotFol,aRotMark[nPos,3],cPerFol,aRotMark[nPos,4],cSemFol)
				nSobrePor := 0
			ElseIf aRotMark[nPos,5] == "8"		//Vale Transporte
				cPdEmp	 := aCodFol[210,1]		//-- Base parte Empresa - Vale Transporte
				cPdFun	 := aCodFol[051,1]		//-- Vale Transporte
				lIntOk   := fIntegraVT(cPdEmp, cPdFun, aCodFol, cProcFol, cPerFol, cSemFol, dDataRef )  //GPEM015
			ElseIf aRotMark[nPos,5] == "C"		//Plano de Saude
				DbSelectArea( "SRA" )
				DbSetOrder( nOrdSRA )
				DbSeek( (cAliasSRA)->(RA_FILIAL+RA_MAT),.F.)
				lIntOk := fIntegraPLS(aCodFol,cAnoMes,cRotFol,cPerFol,cSemFol)			
			ElseIf aRotMark[nPos,5] == "D"		//Vale Refeicao
				cPdEmp	:= aCodFol[212,1]		//-- Base parte Empresa - Vale Refeição
				cPdFun	:= aCodFol[050,1]		//-- Vale Refeição
				If Empty(cPdEmp) .or. Empty(cPdFun) 
					aAdd(aTitle, OemToAnsi(STR0036)) //"Falha na integracao do Vale Refeicao"
					aAdd(aLog,{})
					aAdd(aLog[Len(aLog)] , STR0037 ) //"Identificadores de Calculo não encontrados. Verificar cadastro das verbas de Vale Refeição."
					lIntOk := .F.
					DisarmTransaction()
					Exit
				EndIf		
				lIntOk := fIntegraVRA(cPdEmp, cPdFun, cProcFol, cPerFol, cSemFol, dDataRef, "1") //GPEM015
			ElseIf aRotMark[nPos,5] == "E"		//Vale Alimentacao
				lIntOk := fIntegraVRA(cPdEmp, cPdFun, cProcFol, cPerFol, cSemFol, dDataRef, "2") //GPEM015
			ElseIf aRotMark[nPos,5] == "H"
				lIntOk := fImpPonto(,,,,@aLog)
			ElseIf aRotMark[nPos,5] == "I"		//Outros Beneficios
				lIntOk := fIntegraOUT((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,(cAliasSRA)->RA_PROCES,cProcFol,cRotFol,cPerFol,cSemFol,aRotMark[nPos,2],aRotMark[nPos,3],aRotMark[nPos,4])
			ElseIf aRotMark[nPos,5] == "K"		//VALORES EXTRAS
				lIntOk := fIntegraVEX((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,(cAliasSRA)->RA_PROCES,cProcFol,cRotFol,cPerFol,cSemFol,aRotMark[nPos,2],aRotMark[nPos,3],aRotMark[nPos,4])
			Else
				//Para outros tipos de roteiro, que devam ser integrados, verifica se o ponto de entrada existe, caso nao exista, e exibida mensagem informativa.
				If lGPM19INTEG
					lIntOk := ExecBlock("GPM19INTEG",.F.,.F.)
				Else
					aAdd(aTitle, OemToAnsi(STR0033)) //Falha na integracao de roteiro do usuario
					aAdd(aLog,{})
					aAdd(aLog[Len(aLog)] , STR0034 + aRotMark[nPos,2] +  STR0035) //"O roteiro " ### " foi definido para ser integrado com a folha porém não foi criado rotina para integração. (Ponto de Entrada 'GPM19INTEG')"
				EndIf
			EndIf
			
			If !lIntOk
				DisarmTransaction()
				Exit
			EndIf
			
			(cAliasSRA)->( DbSkip() )
	
		EndDo 

	End Transaction
		
	If lIntOk .and. !(FunName() == "GPEM040")
		DbSelectArea("RCH")
		DbSetOrder(1) //RCH_FILIAL+RCH_PROCES+RCH_PER+RCH_NUMPAG+RCH_ROTEIR
		If DbSeek(aRotMark[nPos,7]+aRotMark[nPos,1]+aRotMark[nPos,3]+aRotMark[nPos,4]+aRotMark[nPos,2])
			RecLock("RCH",.F.)
			RCH->RCH_DTINTE  := dDataBase
			RCH->( MsUnlock() )
		EndIf
		UpdTabMark(aRotMark[nPos,1],aRotMark[nPos,2],aRotMark[nPos,3],aRotMark[nPos,4],aRotMark[nPos,7])
	EndIf
	
	If Len(aLog) > 0 .and. Empty(aLog[Len(aLog)]) .and. lIntOk
		aDel(aLog,Len(aLog))
		aDel(aTitle,Len(aTitle))
		aSize(aLog,Len(aLog)-1)
		aSize(aTitle,Len(aTitle)-1)		
	EndIf	

Next nPos

cFilAnt := cFilBkp

If ( Select( cAliasSRA ) > 0 )
	DbSelectArea(cAliasSRA)
	DbCloseArea()
EndIf

oSelf:SaveLog( STR0008+" - "+STR0019) //"Integração com a Folha de Pagamento"##"Fim do processamento"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apresenta com Log de erros                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fMakeLog(aLog,aTitle,,,STR0020,STR0008,"M","P",,.F.)  //"LOG de Ocorrencias"## - Integração com a Folha de Pagamento"

SetMarkAll(oMark:Mark(),.F. )
aRotMark := {}

oMark:Refresh() //Atualiza markbrowse

Gp19VldMark()

aTitle := {}	//Zera os logs
aLog   := {}	//Zera os logs

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³GPM019Cancela³ Autor ³ Leandro Drumond     ³ Data ³01/07/16³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Processa as integracoes.									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 		                                   					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GPEM019           			                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function GPM019Cancela(oSelf)

Local cAcessaSRA	:= &( " { || " + IF( Empty( cAcessaSRA := ChkRH( "GPEM019" , "SRA" , "2" ) ) , ".T." , cAcessaSRA ) + " } " )
Local cCposQuery	:= ""
Local cWhere		:= ""
Local cJoin			:= ""
Local nPos			:= 0
Local nNumReg		:= 0
Local cAliasSRA		:= GetNextAlias()

If ( Select( cAliasSRA ) > 0 )
	( cAliasSRA )->( dbCloseArea() )
EndIf

oSelf:SetRegua1(Len(aRotMark))
oSelf:SaveLog( STR0041 + " - " + STR0009) //"Cancelamento da Integração"##"Inicio do processamento" 

For nPos := 1 to Len(aRotMark)
	//aAdd(aRotMark,{TAB_PROC, TAB_ROT, TAB_PER, TAB_NPAG, TAB_TPROT, TAB_DTREF, TAB_FIL})
	cProcesso	:= aRotMark[nPos,1]
	cRoteiro	:= aRotMark[nPos,2]
	cPeriodo	:= aRotMark[nPos,3]
	cNumPag		:= aRotMark[nPos,4]	

	cCposQuery 	:= "%SRA.RA_FILIAL, SRA.RA_MAT%"
	
	cWhere := "%"
	cWhere += " RCH.RCH_PROCES = '" + cProcesso + "' AND"
	cWhere += " RCH.RCH_FILIAL = '" + aRotMark[nPos,7] + "' AND"
	cWhere += " RCH.RCH_ROTEIR = '" + cRoteiro + "' AND"
	cWhere += " RCH.RCH_PER = '" + cPeriodo + "' AND"
	cWhere += " RCH.RCH_NUMPAG = '" + cNumPag + "'"
	cWhere += "%"
	
	cJoin := "%"
	cJoin += FWJoinFilial( "RCH", "SRA" )
	cJoin += "%"
	
	//Obtem quantidade de registro para a regua de processamento
	BeginSql alias cAliasSRA   
		SELECT Count(*) AS NUMREG
		FROM %table:SRA% SRA
		INNER JOIN  %table:RCH% RCH
		ON 			%exp:cJoin%
		WHERE %exp:cWhere% AND
		EXISTS(SELECT * FROM %table:RGB% RGB WHERE RGB_FILIAL = RA_FILIAL AND RGB_MAT = RA_MAT AND RGB.RGB_PROCES = %exp:cProcesso% AND RGB.RGB_PERIOD = %exp:cPeriodo% AND RGB.RGB_ROTORI = %exp:aRotMark[nPos,2]% AND RGB.RGB_SEMANA = %exp:cNumPag% AND RGB.%notDel%) AND 
		SRA.%notDel% AND
		RCH.%notDel%
	EndSql
	
	nNumReg := (cAliasSRA)->NUMREG 
	
	( cAliasSRA )->( dbCloseArea() )
	
	BeginSql alias cAliasSRA   
		SELECT %exp:cCposQuery%
		FROM %table:SRA% SRA
		INNER JOIN  %table:RCH% RCH
		ON 			%exp:cJoin%
		WHERE %exp:cWhere% AND
		EXISTS(SELECT * FROM %table:RGB% RGB WHERE RGB_FILIAL = RA_FILIAL AND RGB_MAT = RA_MAT AND RGB.RGB_PROCES = %exp:cProcesso% AND RGB.RGB_PERIOD = %exp:cPeriodo% AND RGB.RGB_ROTORI = %exp:aRotMark[nPos,2]% AND RGB.RGB_SEMANA = %exp:cNumPag% AND RGB.%notDel%) AND
		SRA.%notDel% AND
		RCH.%notDel%	
		ORDER BY RA_FILIAL, RA_MAT
	EndSql

	oSelf:SetRegua2(nNumReg)

	Begin Transaction

		While (cAliasSRA)->( !Eof() )
			oSelf:IncRegua2('')
			
			cFilAnt := (cAliasSRA)->RA_FILIAL
			
			If oSelf:lEnd
				lFechOk := .F.
				DisarmTransaction() 
				Break
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Consiste Filiais e Acessos                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !( (cAliasSRA)->RA_FILIAL $ fValidFil() ) .or. !Eval( cAcessaSRA )
				dbSelectArea(cAliasSRA)
				dbSkip()
				Loop
			EndIf
			
			//Apaga dados da RGB
			fLimpaRGB((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,cProcesso,cPeriodo,cNumPag,cRoteiro)
			fVoltaRGB((cAliasSRA)->RA_FILIAL,(cAliasSRA)->RA_MAT,cProcesso,cPeriodo,cNumPag,cRoteiro)

			(cAliasSRA)->( DbSkip() )
	
		EndDo 

		DbSelectArea("RCH")
		DbSetOrder(1) //RCH_FILIAL+RCH_PROCES+RCH_PER+RCH_NUMPAG+RCH_ROTEIR
		If DbSeek(aRotMark[nPos,7]+aRotMark[nPos,1]+aRotMark[nPos,3]+aRotMark[nPos,4]+aRotMark[nPos,2])
			RecLock("RCH",.F.)
			RCH->RCH_DTINTE  := CtoD("")
			RCH->( MsUnlock() )
		EndIf
		UpdTabMark(aRotMark[nPos,1],aRotMark[nPos,2],aRotMark[nPos,3],aRotMark[nPos,4],aRotMark[nPos,7],.T.)

	End Transaction
	
	( cAliasSRA )->( dbCloseArea() )
		
	oSelf:IncRegua1(STR0008)

Next nPos

oSelf:SaveLog( STR0041+" - "+STR0019) //"Cancelamento da Integração"##"Fim do processamento"

SetMarkAll(oMark:Mark(),.F. )
aRotMark := {}

oMark:Refresh() //Atualiza markbrowse

Gp19VldMark()

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fCriaTmp       ³ Autor ³ Leandro Drumond    ³ Data ³ 09/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria tabela temporaria para uso no FWMarkBrowse      			³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fCriaTmp()				                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³GPEM019					                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fCriaTmp()
Local aColumns	 := {}
Local cArqTmp	 := ''
Local cQuery	 := ''
Local cKeyAux	 := ''
Local cAliasRCH	 := 'QRCH'
Local cAcessaSRA := &( " { || " + IF( Empty( cAcessaSRA := ChkRH( "GPEM019" , "SRA" , "2" ) ) , ".T." , cAcessaSRA ) + " } " )
Local lRet		 := .F.
Local aPerAtual  := {}
Local cNumPag	 := ''
	
If Select(cAliasMark) > 0
	DbSelectArea(cAliasMark)
	DbCloseArea()
EndIf 

fGetPerAtual( @aPerAtual, xFilial("RCH"), SRA->RA_PROCES, fGetRotOrdinar() ) // Busca o periodo aberto da folha
If Len(aPerAtual) > 0
	cNumPag := aPerAtual[1][2]
EndIf

aAdd( aColumns, { "TAB_OK"		,"C",02,00 })
aAdd( aColumns, { "TAB_ROT"		,"C",TAMSX3("RY_CALCULO")[1],TAMSX3("RY_CALCULO")[2]})
aAdd( aColumns, { "TAB_DESC"	,"C",TAMSX3("RY_DESC")[1],TAMSX3("RY_DESC")[2]})
aAdd( aColumns, { "TAB_PROC"	,"C",TAMSX3("RCH_PROCES")[1],TAMSX3("RCH_PROCES")[2]})
aAdd( aColumns, { "TAB_PER"		,"C",TAMSX3("RCH_PER")[1],TAMSX3("RCH_PER")[2]})
aAdd( aColumns, { "TAB_NPAG"	,"C",TAMSX3("RCH_NUMPAG")[1],TAMSX3("RCH_NUMPAG")[2]})
aAdd( aColumns, { "TAB_TPROT"	,"C",TAMSX3("RY_TIPO")[1],TAMSX3("RY_TIPO")[2]})
aAdd( aColumns, { "TAB_INTEG"	,"D",8,0})
aAdd( aColumns, { "TAB_DTREF"	,"D",8,0})
aAdd( aColumns, { "TAB_FIL"		,"C",TAMSX3("RCH_FILIAL")[1],TAMSX3("RCH_FILIAL")[2]})

oTmpTable := FWTemporaryTable():New(cAliasMark)
oTmpTable:SetFields( aColumns )
oTmpTable:AddIndex( "IND", { "TAB_FIL", "TAB_PROC", "TAB_ROT", "TAB_PER", "TAB_NPAG" } )
oTmpTable:Create() 

dbSelectArea( "RCH" )
DbSetOrder(RetOrdem("RCH","RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG"))

cQuery := "SELECT RY_DESC, RY_TIPO, RCH_FILIAL, RCH_PROCES, RCH_ROTEIR, RCH_PER, RCH_NUMPAG, RCH_DTINTE, RCH_DTINI"
cQuery += 		" FROM " + RetSqlName("RCH") + " RCH"
cQuery +=			" INNER JOIN " + RetSqlName("SRY") + " SRY"
cQuery +=			" ON RCH_ROTEIR = RY_CALCULO AND "
cQuery +=			FWJoinFilial( "RCH", "SRY" )
cQuery +=		" WHERE"

If FunName() == "GPEM030"
	cQuery +=			" RY_TIPO = '3' AND RY_INTEGRA = '1' AND" //Ferias
ElseIf FunName() == "GPEM040"
	cQuery +=			" RY_TIPO IN  ('3','8','C','D','E','H','I') AND RY_INTEGRA = '1' AND" //Ferias/Vale Transporte/Plano de Saude/Vale Refeicao/Vale Alimentacao/Ponto Eletronico/Outros Beneficios
	cQuery += 			" RCH_FILIAL = '"+cFilRCH+"' AND RCH_PROCES = '"+cProcFil+"' AND RCH_PER = '"+cPerFil+"' AND RCH_NUMPAG = '"+cSemFil+"' AND "
Else
	If !Empty(cNumPag)
		cQuery +=			" RY_INTEGRA ='1' AND RCH_NUMPAG = '"+cNumPag+"' AND " //Ferias/Rescisao/Vale Transporte/Plano de Saude/Vale Refeicao/Vale Alimentacao
	Else
		cQuery +=			" RY_INTEGRA ='1' AND" //Ferias/Rescisao/Vale Transporte/Plano de Saude/Vale Refeicao/Vale Alimentacao
	EndIf	
EndIf

cQuery +=			" RCH_PERSEL = '1' AND"
cQuery +=			" SRY.D_E_L_E_T_ <> '*' AND RCH.D_E_L_E_T_ <> '*'"
cQuery += 		" ORDER BY " + SqlOrder(RCH->(IndexKey()))

cQuery := ChangeQuery( cQuery )

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasRCH)

TcSetField(cAliasRCH,"RCH_DTINTE","D",8,0)

DbSelectArea(cAliasRCH)

DbSelectArea(cAliasMark)

While (cAliasRCH)->(!Eof())
	If cKeyAux <> (cAliasRCH)->(RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG)
		
		cKeyAux := (cAliasRCH)->(RCH_FILIAL+RCH_PROCES+RCH_ROTEIR+RCH_PER+RCH_NUMPAG)
		
		If ( !(Empty((cAliasRCH)->RCH_FILIAL)) .And. !(AllTrim((cAliasRCH)->RCH_FILIAL) $ fValidFil()) ) .Or. !Eval( cAcessaSRA )
			(cAliasRCH)->(DbSkip())
			Loop
		EndIf
		lRet := .T.

		RecLock(cAliasMark,.T.)
		(cAliasMark)->TAB_FIL 	:= (cAliasRCH)->RCH_FILIAL
		(cAliasMark)->TAB_ROT 	:= (cAliasRCH)->RCH_ROTEIR
		(cAliasMark)->TAB_DESC 	:= (cAliasRCH)->RY_DESC
		(cAliasMark)->TAB_PROC	:= (cAliasRCH)->RCH_PROCES
		(cAliasMark)->TAB_PER	:= (cAliasRCH)->RCH_PER
		(cAliasMark)->TAB_NPAG	:= (cAliasRCH)->RCH_NUMPAG
		(cAliasMark)->TAB_INTEG	:= (cAliasRCH)->RCH_DTINTE
		(cAliasMark)->TAB_TPROT	:= (cAliasRCH)->RY_TIPO
		(cAliasMark)->TAB_DTREF	:= StoD((cAliasRCH)->RCH_DTINI)
		
		MsUnLock()		
	EndIf

	(cAliasRCH)->(DbSkip())

EndDo

( cAliasRCH )->( dbCloseArea() )

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fMntColsMark³ Autor ³ Leandro Drumond       ³ Data ³ 10/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta dados dos campos da tabela temporaria                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ fMntColsMark()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function fMntColsMark()
Local aArea		:= GetArea()
Local aColsAux 	:=`{}
Local aColsSX3	:= {}
Local aCampos  	:= {"RCH_FILIAL","RCH_PROCES","RCH_PER","RY_CALCULO","RY_DESC","RCH_NUMPAG","RCH_DTINTE"}
Local aDados	:= {{||(cAliasMark)->TAB_FIL},{||(cAliasMark)->TAB_PROC},{||(cAliasMark)->TAB_PER},{||(cAliasMark)->TAB_ROT}, {||(cAliasMark)->TAB_DESC},{||(cAliasMark)->TAB_NPAG},{||(cAliasMark)->TAB_INTEG}}
Local nX		:= 0

DbSelectArea("SX3")
DbSetOrder(2)

For nX := 1 to Len(aCampos)
	If SX3->( dbSeek(aCampos[nX]) )
	    aColsSX3 := {X3Titulo(),aDados[nX], SX3->X3_TIPO, SX3->X3_PICTURE,1,SX3->X3_TAMANHO,SX3->X3_DECIMAL,.F.,,,,,,,,1}
	    aAdd(aColsAux,aColsSX3)
	    aColsSX3 := {}
	EndIf
Next nX

RestArea(aArea)

Return aColsAux

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SetMarkAll  ³ Autor ³ Leandro Drumond       ³ Data ³ 10/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca/desmarca todos os itens 			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SetMarkAll(cMarca,lMarcar )                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetMarkAll(cMarca,lMarcar )

Local aAreaMark  := (cAliasMark)->( GetArea() )

dbSelectArea(cAliasMark)
(cAliasMark)->( dbGoTop() )

While !(cAliasMark)->( Eof() )
	RecLock( (cAliasMark), .F. )
	(cAliasMark)->TAB_OK := IIf( lMarcar .and. Empty((cAliasMark)->TAB_INTEG), cMarca, '  ' )
	MsUnLock()
	(cAliasMark)->( dbSkip() )
EndDo

RestArea( aAreaMark )

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdTabMark  ³ Autor ³ Leandro Drumond       ³ Data ³ 11/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza dados da tabela temporaria		                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ UpdTabMark()					                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function UpdTabMark(cProcAux,cRotAux,cPerAux,cSemAux,cFilAux,lCancela)

Local aArea		 := GetArea()
Local aAreaMark  := (cAliasMark)->( GetArea() )

DEFAULT lCancela := .F.

dbSelectArea(cAliasMark)
(cAliasMark)->( dbGoTop() )

While !(cAliasMark)->( Eof() )
	If (cAliasMark)->TAB_FIL == cFilAux .and. (cAliasMark)->TAB_PROC == cProcAux .and. (cAliasMark)->TAB_ROT == cRotAux .and. (cAliasMark)->TAB_PER == cPerAux .and. (cAliasMark)->TAB_NPAG == cSemAux
		RecLock( (cAliasMark), .F. )
		(cAliasMark)->TAB_INTEG := If(lCancela,CtoD(""),dDataBase)		
		MsUnLock()
	EndIf
	(cAliasMark)->( dbSkip() )
EndDo

RestArea( aAreaMark )
RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Gp19VldMark ³ Autor ³ Leandro Drumond       ³ Data ³ 13/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida selecao de periodo do markbrowse		                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RchIntFields()		                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Gp19VldMark(lAtuFil)

	DEFAULT lAtuFil := .F. 
	
	If lAtuFil .and. !Empty(cFilRCH)
		DbSelectArea("SRA")
		DbSeek(AllTrim(cFilRCH))
		cFilRCH := xFilial("RCH",SRA->RA_FILIAL) //Altera o cFilCalc para ficar de acordo com o compartilhamento utilizado.
	EndIf
	
	DbSelectArea(cAliasMark)
	SET FILTER TO

	SetMarkAll(oMark:Mark(),.F. )
	oMark:Refresh() 
	
	DbSelectArea(cAliasMark)
	
	If Empty(cFilRCH)
		If !Empty(cProcFil) .and. !Empty(cPerFil) .and. !Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_PROC == cProcFil .And.  TAB_PER ==  cPerFil .And. TAB_NPAG ==cSemFil .And.  TAB_ROT  ==   cRotFil
		ElseIf !Empty(cProcFil) .and. !Empty(cPerFil) .and. !Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_PROC == cProcFil .And.  TAB_PER ==  cPerFil .And. TAB_NPAG ==cSemFil 
		ElseIf !Empty(cProcFil) .and. !Empty(cPerFil) .and. Empty(cSemFil) .and. !Empty(cRotFil)
		 	SET FILTER TO TAB_PROC == cProcFil .And.  TAB_PER ==  cPerFil .And.  TAB_ROT  ==   cRotFil
		ElseIf !Empty(cProcFil) .and. Empty(cPerFil) .and. !Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_PROC == cProcFil .And. TAB_NPAG == cSemFil .And. TAB_ROT == cRotFil
		ElseIf !Empty(cProcFil) .and. Empty(cPerFil) .and. !Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_PROC == cProcFil .And. TAB_NPAG ==cSemFil 
		ElseIf !Empty(cProcFil) .and. Empty(cPerFil) .and. Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_PROC == cProcFil .And. TAB_ROT  == cRotFil
		ElseIf !Empty(cProcFil) .and. !Empty(cPerFil) .and. Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_PROC == cProcFil .And.  TAB_PER == cPerFil
		ElseIf !Empty(cProcFil) .and. Empty(cPerFil) .and. Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_PROC == cProcFil
		ElseIf Empty(cProcFil) .and. !Empty(cPerFil) .and. Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_PER == cPerFil
		ElseIf Empty(cProcFil) .and. !Empty(cPerFil) .and. !Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_PER == cPerFil .And. TAB_NPAG == cSemFil .And. TAB_ROT == cRotFil
		ElseIf Empty(cProcFil) .and. !Empty(cPerFil) .and. !Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_PER == cPerFil .And. TAB_NPAG == cSemFil
		ElseIf Empty(cProcFil) .and. !Empty(cPerFil) .and. Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO  TAB_PER ==  cPerFil .And.  TAB_ROT  ==   cRotFil
		ElseIf Empty(cProcFil) .and. Empty(cPerFil) .and. !Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO  TAB_NPAG == cSemFil .And.  TAB_ROT == cRotFil
		ElseIf Empty(cProcFil) .and. Empty(cPerFil) .and. !Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_NPAG == cSemFil
		ElseIf Empty(cProcFil) .and. Empty(cPerFil) .and. Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_ROT == cRotFil
		EndIf
	Else
		If !Empty(cProcFil) .and. !Empty(cPerFil) .and. !Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PROC == cProcFil .And.  TAB_PER ==  cPerFil .And. TAB_NPAG ==cSemFil .And.  TAB_ROT  ==   cRotFil
		ElseIf !Empty(cProcFil) .and. !Empty(cPerFil) .and. !Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PROC == cProcFil .And.  TAB_PER ==  cPerFil .And. TAB_NPAG ==cSemFil 
		ElseIf !Empty(cProcFil) .and. !Empty(cPerFil) .and. Empty(cSemFil) .and. !Empty(cRotFil)
		 	SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PROC == cProcFil .And.  TAB_PER ==  cPerFil .And. TAB_ROT  ==   cRotFil
		ElseIf !Empty(cProcFil) .and. Empty(cPerFil) .and. !Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PROC == cProcFil .And. TAB_NPAG == cSemFil .And. TAB_ROT == cRotFil
		ElseIf !Empty(cProcFil) .and. Empty(cPerFil) .and. !Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PROC == cProcFil .And. TAB_NPAG ==cSemFil 
		ElseIf !Empty(cProcFil) .and. Empty(cPerFil) .and. Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PROC == cProcFil .And. TAB_ROT  == cRotFil
		ElseIf !Empty(cProcFil) .and. !Empty(cPerFil) .and. Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PROC == cProcFil .And.  TAB_PER == cPerFil
		ElseIf !Empty(cProcFil) .and. Empty(cPerFil) .and. Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PROC == cProcFil
		ElseIf Empty(cProcFil) .and. !Empty(cPerFil) .and. Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PER == cPerFil
		ElseIf Empty(cProcFil) .and. !Empty(cPerFil) .and. !Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PER == cPerFil .And. TAB_NPAG == cSemFil .And. TAB_ROT == cRotFil
		ElseIf Empty(cProcFil) .and. !Empty(cPerFil) .and. !Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PER == cPerFil .And. TAB_NPAG == cSemFil
		ElseIf Empty(cProcFil) .and. !Empty(cPerFil) .and. Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_PER ==  cPerFil .And.  TAB_ROT  ==   cRotFil
		ElseIf Empty(cProcFil) .and. Empty(cPerFil) .and. !Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_NPAG == cSemFil .And.  TAB_ROT == cRotFil
		ElseIf Empty(cProcFil) .and. Empty(cPerFil) .and. !Empty(cSemFil) .and. Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_NPAG == cSemFil
		ElseIf Empty(cProcFil) .and. Empty(cPerFil) .and. Empty(cSemFil) .and. !Empty(cRotFil)
			SET FILTER TO TAB_FIL == cFilRCH .And. TAB_ROT == cRotFil
		Else
			SET FILTER TO TAB_FIL == cFilRCH
		EndIf	
	EndIf	
	oMark:GoTop(.T.)
	oMark:Refresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RchIntFields³ Autor ³ Leandro Drumond       ³ Data ³ 10/01/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consulta especifica do cadastro de periodos                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RchIntFields()		                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RchIntFields()
Local aArea		:= GetArea()
Local cAliasQry	:= "QRCH"
Local cJoin		:= ""
Local cWhere	:= ""
Local cKeyAux	:= ""
Local lOK     	:= .F.
Local nPosLbxA	:= 0.00
Local oPesq		:= NIL
Local oDlg		:= NIL
Local oLbxA		:= NIL
Local nOpca		:= 0
Local aAdvSize	:= {}
Local aInfoAdvSize	:= {}
Local aObjCoords	:= {}
Local aObjSize 	:= {}

Local bSet15 := {|| NIL}
Local bSet24 := {|| NIL}     

aLbxA := {}

VAR_IXB := {"","","","",""}

cJoin := "% "
cJoin += FWJoinFilial( "RCH", "SRY" ) + " AND "
cJoin += " RCH.RCH_ROTEIR 	  = SRY.RY_CALCULO "
cJoin += "%"

cWhere := "%"
cWhere += " (SRY.RY_TIPO 	= '1' OR SRY.RY_TIPO 	= '9') AND "
cWhere += " RCH.RCH_DTFECH 		= '' "

if(VerSenha(114)) /*Se pode visualizar registros de outras filiais...*/
	if(Type("cFilRCH") == "C") /*Caso essa função seja chamada em outro fonte...*/
		if(!(Empty(AllTrim(cFilRCH))))
			cWhere += " AND RCH_FILIAL LIKE '%"+ AllTrim(cFilRCH) +"%' "
		endIf	
	endIf
	
	aFilVld := Separa(fValidFil(),"/")
	cIn := ""
	aEval(aFilVld,{|x|IIF(Empty(x),,cIn+= "'" + xFilial("RCH",x) + "',")})
	cIn := SubStr(cIn,1,Len(cIn)- 1)
	cWhere += " AND RCH_FILIAL IN ("+ cIn + ")"	
Else /*Caso contrário apenas da Filial corrente.*/
	cWhere += " AND RCH_FILIAL = '" + xFilial("RCH") + "'"
endIf

cWhere += "%"

BeginSql alias cAliasQry
	SELECT 		RCH_FILIAL, RCH_PROCES, RCH_ROTEIR, RCH_PER, RCH_NUMPAG
	FROM 		%table:RCH% RCH
	INNER JOIN  %table:SRY% SRY
	ON 			%exp:cJoin%
	WHERE 		%exp:cWhere% AND
				RCH.%NotDel% AND
				SRY.%NotDel%
	ORDER BY RCH_FILIAL, RCH_PROCES, RCH_PER				
EndSql

While (cAliasQry)->( !Eof() )
	If cKeyAux <> (cAliasQry)->( RCH_FILIAL + RCH_PROCES + RCH_ROTEIR + RCH_PER + RCH_NUMPAG )
		(cAliasQry)->( aAdd( aLbxA, { RCH_FILIAL, RCH_PROCES, RCH_ROTEIR, RCH_PER, RCH_NUMPAG } ) )
		cKeyAux := (cAliasQry)->( RCH_FILIAL + RCH_PROCES + RCH_ROTEIR + RCH_PER + RCH_NUMPAG )
	EndIf
	(cAliasQry)->( dbSkip() )
EndDo

If Empty(aLbxA)
	aAdd( aLbxA , {'','','','','' } )
EndIf

( cAliasQry )->( dbCloseArea() )

aAdvSize		:= MsAdvSize( , .T., 390)
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 15 , 5 }
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize := MsObjSize( aInfoAdvSize , aObjCoords )

//Abaixo utilizamos o tamanho da janela como na versão 10, pois cada objeto tem seu posicionamento específico, 
//o cada qual eh realocado conforme a resolução da tela do usuário 
DEFINE FONT oFont NAME "Arial" SIZE 0,-11 BOLD 
DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE OemToAnsi(STR0029) PIXEL		// "Selecione o periodo de destino"
    
	@  aObjSize[1,1], aObjSize[1,2] LISTBOX oLbxA FIELDS HEADER GetSx3Cache("RCH_FILIAL", "X3_TITULO") , GetSx3Cache("RCH_PROCES", "X3_TITULO"),;
	 GetSx3Cache("RCH_ROTEIR", "X3_TITULO"), GetSx3Cache("RCH_PER", "X3_TITULO"), GetSx3Cache("RCH_NUMPAG", "X3_TITULO") SIZE 290,130;	
	OF oDlg PIXEL ON DBLCLICK ( lOk := .T., nPosLbxA:=oLbxA:nAt,oDlg:End() )
	
	oLbxA:SetArray(aLbxA)
	oLbxA:bLine := { || {aLbxA[oLbxA:nAt,1],aLbxA[oLbxA:nAt,2],aLbxA[oLbxA:nAt,3],aLbxA[oLbxA:nAt,4],aLbxA[oLbxA:nAt,5]}}
	
	bSet15 := { || nOpca := 1, lOk := .T., nPosLbxA:=oLbxA:nAt,oDlg:End()}
	bSet24 := { || nOpca := 0, lOk := .F., oDlg:End() }
	
ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg, bSet15, bSet24))

If ( lOk )
	VAR_IXB[1] := aLbxA[nPosLbxA,1]
	VAR_IXB[2] := aLbxA[nPosLbxA,2]
	VAR_IXB[3] := aLbxA[nPosLbxA,3]
	VAR_IXB[4] := aLbxA[nPosLbxA,4]
	VAR_IXB[5] := aLbxA[nPosLbxA,5]
EndIf
	
RestArea( aArea )

Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fLimpaRGB  ºAutor  ³Leandro Drumond    º Data ³  17/04/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Limpa incidencias							      			  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fLimpaRGB(cFil,cMat,cProcesso,cPeriodo,cNumPag,cRoteiro)

Local cQuery := ""

cQuery := "DELETE FROM " + RetSqlName("RGB") + " "
cQuery += "WHERE RGB_FILIAL='" + cFil + "' AND "
cQuery += "RGB_PROCES='" + cProcesso + "' AND "
cQuery += "RGB_PERIOD='" + cPeriodo + "' AND "	
cQuery += "RGB_SEMANA='" + cNumPag + "' AND "
cQuery += "RGB_ROTORI='" + cRoteiro + "' AND "
cQuery += "RGB_MAT='" + cMat + "' "

TcSqlExec( cQuery )

TcRefresh( InitSqlName("RGB") )

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fvoltaRGB  ºAutor  ³Renan Borges       º Data ³  29/03/17   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Volta incidencias							      			  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function fVoltaRGB(cFil,cMat,cProcesso,cPeriodo,cNumPag,cRoteiro)

Local cQuery := ""

cQuery := "UPDATE " + RetSqlName("RGB") + " "
cQuery += "SET RGB_ROTEIR=RGB_ROTORI, RGB_ROTORI='' "
cQuery += "WHERE RGB_FILIAL='" + cFil + "' AND "
cQuery += "RGB_PROCES='" + cProcesso + "' AND "
cQuery += "RGB_PERIOD='" + cPeriodo + "' AND "	
cQuery += "RGB_SEMANA='" + cNumPag + "' AND "
cQuery += "RGB_ROTEIR='" + cRoteiro + "' AND "
cQuery += "RGB_ROTORI <> '' AND RGB_ROTORI <> RGB_ROTEIR AND "
cQuery += "RGB_MAT='" + cMat + "' "

TcSqlExec( cQuery )

TcRefresh( InitSqlName("RGB") )

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    ³ Autor ³ Leandro Drumond       ³ Data ³ 09/08/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu Funcional                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef()                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()

	Local aRotina   := {}

	//ADD OPTION aRotina TITLE STR0005	ACTION 'GPM019IniProc()'	OPERATION 2 ACCESS 0 	//"Integrar"

Return aRotina

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunction³fIntegraVEX    ºAutor  ³Leandro Drumond  º Data ³ 22/02/2014  º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.   ³Integra Valores Extras    com a folha.                        º±±
±±º        ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso     ³Roteiros de Calculo			                                  º±±
±±ÈÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fIntegraVEX(cFil, cMat, cProcBen, cProcFol, cRotFol, cPerFol, cSemFol, cRotBen, cPerBen, cSemBen)
Local aArea		:= GetArea()
Local aVerbas	:= {"SRC->RC_PD","RIQ->RIQ_PD1","RIQ->RIQ_PD2"}
Local aValAux	:= {"RIQ->RIQ_VALBEN","RIQ->RIQ_VLRFUN","RIQ->RIQ_VLREMP"}
Local cKeySRC	:= cFil + cMat + cProcBen  + cRotBen + cPerBen 
Local cPdAux	:= ""
Local cTpBenAux	:= ""
Local cCodAux	:= ""
Local cSeq		:= ""
Local lGrava	:= .T.
Local lAtualiza	:= .F.
Local nHrsAux   := 0
Local nValAux	:= 0
Local nX		:= 0
Local nRecRCH	:= 0


DbSelectArea("SRA")
DbSetOrder(1)
DbSeek(cFil + cMat)

DbSelectArea("RGB")
DbSetOrder(RetORder("RGB","RGB_FILIAL+RGB_PROCES+RGB_PERIOD+RGB_SEMANA+RGB_ROTEIR+RGB_MAT+RGB_PD+RGB_SEQ"))

DbSelectArea("SRC")//RC_FILIAL, RC_MAT, RC_PROCES, RC_ROTEIR, RC_PERIODO, RC_SEMANA, R_E_C_N_O_, D_E_L_E_T_
DbSetOrder(6)

If(DbSeek(cKeySRC))
	While SRC->(!Eof() .and. RC_FILIAL+RC_MAT+RC_PROCES+RC_ROTEIR+RC_PERIODO == cKeySRC )
		If !Empty(cSemBen) .and. SRC->RC_SEMANA <> cSemBen
			SRC->(DbSkip())
			Loop			
		EndIf   
		
		cPdAux := SRC->RC_PD
		cSeq := ""
		nHrsAux := SRC->RC_HORAS
		nValAux := SRC->RC_VALOR
					
		If RGB->(DbSeek(cFil + cProcFol + cPerFol + cSemFol + cRotFol + cMat + cPdAux))
		  	If Val(PosSRV(  cPdAux , cFil , "RV_QTDLANC" )) > 1
		  		If Empty(cSeq)
		  			cSeq := "1"
		  		Else
					Soma1(cSeq)
				EndIf
				if RGB->(DbSeek(cFil + cProcFol + cPerFol + cSemFol + cRotFol + cMat + cPdAux+cSeq))
					RGB->( RecLock( "RGB" , .F. ) )
				Else							
					RGB->( RecLock( "RGB" , .T. ) )
				Endif
			Else
				nHrsAux := RGB->RGB_HORAS
		  		nValAux := RGB->RGB_VALOR
		  		RGB->( RecLock( "RGB" , .F. ) )
			EndIf					
		Else
			RGB->( RecLock( "RGB" , .T. ) )
		EndIf
		
		RGB->RGB_FILIAL	:= SRC->RC_FILIAL
		RGB->RGB_MAT 	:= SRC->RC_MAT
		RGB->RGB_CC		:= SRA->RA_CC
		RGB->RGB_PD		:= cPdAux
		RGB->RGB_TIPO1	:= PosSRV(  cPdAux , cFil , "RV_TIPO" )
		RGB->RGB_TIPO2	:= "G"
		RGB->RGB_HORAS  := nHrsAux
		RGB->RGB_VALOR	:= nValAux
		RGB->RGB_PARCEL	:= 0
		RGB->RGB_ITEM 	:= SRA->RA_ITEM
		RGB->RGB_CLVL 	:= SRA->RA_CLVL
		RGB->RGB_PROCES	:= cProcFol
      	RGB->RGB_PERIOD	:= cPerFol
		RGB->RGB_ROTEIR	:= cRotFol
		RGB->RGB_SEMANA	:= cSemFol
      	RGB->RGB_ROTORI	:= cRotBen
      	RGB->RGB_SEQ	:= cSeq
      	
	 	RGB->(MsUnLock())
		
			
		SRC->(DbSkip())
	EndDo	
EndIf

RestArea(aArea)

Return .T.  