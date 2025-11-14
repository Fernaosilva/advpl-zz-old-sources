#INCLUDE "JURA202D.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202D
Associacao de Lanc.Trabalhado da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA202D( )
Local aTemp       := {}
Local aFields     := {}
Local aOrder      := {}
Local aFldsFilt   := {}
Local aTmpFld     := {}
Local aTmpFilt    := {}
Local cLojaAuto   := SuperGetMv( "MV_JLOJAUT" , .F. , "2" ,  ) //Indica se a Loja do Caso deve ser preenchida automaticamente. (1-Sim; 2-Não)
Local bseek

Private oBrw202D  := nil
Private TABLANC   := ''

aTemp       := J202Filtro('NV4')
oTmpTable   := aTemp[1]
aTmpFilt    := aTemp[2]
aOrder      := aTemp[3]
aTmpFld     := aTemp[4]
TABLANC     := oTmpTable:GetAlias()

If(cLojaAuto == "1")
	AEVAL(aTmpFld  , {|aX| Iif ("NV4_CLOJA " != aX[2],Aadd(aFields  ,aX),)})
	AEVAL(aTmpFilt , {|aX| Iif ("NV4_CLOJA " != aX[1],Aadd(aFldsFilt,aX),)})
Else
	aFields   := aTmpFld
	aFldsFilt := aTmpFilt
EndIf

oBrw202D := FWMarkBrowse():New()
oBrw202D:SetDescription( STR0001 ) //"Associação de Lanc.Trabalhado da Pré-Faturas"
oBrw202D:SetAlias( TABLANC )
oBrw202D:SetTemporary( .T. )
oBrw202D:SetFields(aFields)

oBrw202D:oBrowse:SetDBFFilter(.T.) 
oBrw202D:oBrowse:SetUseFilter()    
//oBrw202D:oBrowse:SetSeek(,aOrder) 
//------------------------------------------------------
// Precisamos trocar o Seek no tempo de execucao,pois
// na markBrowse, ele não deixa setar o bloco do seek
// Assim nao conseguiriamos  colocar a filial da tabela 
//------------------------------------------------------

bseek := {|oSeek| MySeek(oSeek,oBrw202D:oBrowse)}
oBrw202D:oBrowse:SetIniWindow({||oBrw202D:oBrowse:oData:SetSeekAction(bseek)})
oBrw202D:oBrowse:SetSeek(.T.,aOrder) 


oBrw202D:oBrowse:SetFieldFilter(aFldsFilt)
oBrw202D:oBrowse:bOnStartFilter := Nil

oBrw202D:SetMenuDef( 'JURA202D' )
oBrw202D:SetFieldMark( 'NV4_OK')
JurSetLeg( oBrw202D, 'NV4' )
JurSetBSize( oBrw202D )
oBrw202D:Activate()

//Apaga a Tabela temporária
oTmpTable:Delete()

Return NIL
//----------------------------------------------------
// Faz o Seek na tabela
// faz necessario aqui, trocar o seek digitado por
// um com filial, apos isso, restauramos ele para o 
// usuario nao perceba a alteração
//----------------------------------------------------                  

Static Function MySeek(oSeek,oBrowse)
Local xValue  := ""
Local cIndex  := Indexkey()
Local nPosFil := AT("_FILIAL" ,CINDEX)
Local cAlias      
Local cSaveSeek := oSeek:cSeek
If nPosFil > 0
	cAlias := SubStr(cIndex,1,nPosFil-1) 
	oSeek:cSeek := xFilial("NX0") +	oSeek:cSeek 
Endif        
xValue := oBrowse:oData:Seek(oSeek,oBrowse)
oSeek:cSeek := cSaveSeek 
Return xValue


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - SimplesmeNV4 Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro correNV4
5 - Remove o registro correNV4 do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, 'JA202DASS( oBrw202D )', 0, 3, 0, NIL } ) //"Associar"
//aAdd( aRotina, { STR0011, 'J202DSair()'      , 0, 3, 0, NIL } )

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Lanc.Trabalhado da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( 'JURA202D' )
Local oStruct := FWFormStruct( 2, 'NV4' )

JurSetAgrp( 'NV4',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'JURA202D_VIEW', oStruct, 'NV4MASTER'  )
oView:CreateHorizontalBox( 'FORMFIELD', 100 )
oView:SetOwnerView( 'JURA202D_VIEW', 'FORMFIELD' )
oView:SetDescription( STR0003 ) //"Lanc.Trabalhado da Pré-Fatura"
oMarkUp:SetFieldMark( 'NV4_OK' )
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Lanc.Trabalhado da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0

@obs NV4MASTER - Dados do Lanc.Trabalhado da Pré-Fatura

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, 'NV4' )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( 'JURA202D', /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( 'NV4MASTER', NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0004 ) //"Modelo de Dados de Pré Fatura"
oModel:GetModel( 'NV4MASTER' ):SetDescription( STR0005 ) //"Dados de Lanc.Trabalhado da Pré-Fatura"
oModel:SetOnlyView()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA202DASS
Inclui os Tabelados marcadas na pré-fatura selecionada
Inclui os Time-Sheets associadas aos lançamentos

@author David G. Fernandes
@since 25/01/2010
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA202DASS( oBrw202D )
Local aArea      := GetArea()
Local aAreaNX1   := NX1->(GetArea())
Local aAreaNX8   := NX8->(GetArea())
Local cMarca 	:= oBrw202D:Mark()
Local lInverte  := oBrw202D:IsInvert()
Local cQryRes 	:= GetNextAlias()
Local cPreft 	:= NX0->NX0_COD
Local cMoedaPf	:= NX0->NX0_CMOEDA
Local dDtEmitPf	:= NX0->NX0_DTEMI
Local cContr	:= NX0->NX0_CCONTR
Local nPDescH 	:= 0
Local cJContr	:= NX0->NX0_CJCONT
Local cClien	:= ""
Local cLoja		:= ""
Local cCPART	:= ""
Local aConvLanc	:= {}
Local nSomaLTs	:= 0
Local nVTAXA1	:= 0
Local nVTAXA2	:= 0 
Local nCount	:= 0
Local aNX1RECNO	:= {}
Local cFiltTela := oBrw202D:FWFilter():GetExprADVPL()
Local aContr	:= {}
Local nI		:= 0
Local aAjustPf  := {}
Local cContAj   := ""
Local lRevisLD  := (SuperGetMV("MV_JREVILD",.F.,'2') == '1' ) //Controla a integracao da revisão de pré-fatura com o Legal Desk
Local cPartAlt  := ""
Local aLT       := {}
Local cLT       := ""
Local lJ202Ilt  := ExistBlock('JA202ILT')

	IF !((NX0->NX0_SITUAC == '3') .OR. (NX0->NX0_SITUAC == '2') .OR. (NX0->NX0_SITUAC == 'D') .OR. (NX0->NX0_SITUAC == 'E'))
		JurMsgErro( STR0009 ) //"Não é permitido associar lanc. tabelado nessa situação da Pré-Fatura"
		Return Nil
	EndIf

	If !Empty(cFiltTela) // É necessário recolocar o filtro da tela, pois quando é acessado uma rotina por botão o browse remove os filtros!
		(TABLANC)->( dbClearFilter() )
		(TABLANC)->( dbSetFilter( IIf( !Empty( cFiltTela ) , &( ' { || ' + AllTrim( cFiltTela ) + ' } ' ) , '' ), cFiltTela ) )
	EndIf

	(TABLANC)->( dbSetOrder(1) )
	(TABLANC)->( dbgotop() )

	
	NV4->( dbSetOrder( 1 ) )

	BEGIN TRANSACTION

		
		While !((TABLANC)->(EOF()))
			If (Iif(lInverte, (TABLANC)->NV4_OK != cMarca, (TABLANC)->NV4_OK == cMarca ) )

				If (NV4->( dbseek( (TABLANC)->NV4_FILIAL+(TABLANC)->NV4_COD ) ) )
			
					// Verifica cotação do Tabelado
					aConvLanc := JA201FConv(cMoedaPf, NVY->NVY_CMOEDA, NVY->NVY_VALOR, "2", dDtEmitPf, "", cPreft )
					nSomaLTs  += aConvLanc[1]
					nVTAXA1   := aConvLanc[2] // Moeda da condição (DP)
					nVTAXA2   := aConvLanc[3] // Moeda da pré
						
					RecLock("NV4", .F.)
					NV4->NV4_CPREFT    := cPreft
					NV4->NV4_OK        := Iif(lInverte, cMarca, Space(TamSX3("NV4_OK")[1])) // Limpa a marca
					NV4->NV4_COTAC1    := nVTAXA1
					NV4->NV4_COTAC2    := nVTAXA2
					If NV4->(ColumnPos('NV4_COTAC')) > 0 //Proteção
						NV4->NV4_COTAC := JurCotac(nVTAXA1, nVTAXA2)
					EndIf
					If lJ202Ilt
						ExecBlock('JA202ILT',.F.,.F.,{cPreft} )
					Endif	
						
					NV4->(msUnlock())
					NV4->(DbCommit())
					
					NW4->(dbSetOrder(4)) //NW4_FILIAL+NW4_CLTAB+NW4_SITUAC+NW4_PRECNF  
					If !(NW4->( dbSeek( xFilial( 'NW4' ) + NV4->NV4_COD + "1"+cPreft ) ))
						RecLock("NW4",.T.)
						NW4->NW4_FILIAL    	:= xFilial("NW4")
						NW4->NW4_CLTAB		:= NV4->NV4_COD
						NW4->NW4_SITUAC		:= "1"
						NW4->NW4_PRECNF		:= cPreft
						NW4->NW4_CANC			:= "2"
						NW4->NW4_CODUSR		:= __cUserID
						NW4->NW4_CCLIEN		:= NV4->NV4_CCLIEN
						NW4->NW4_CLOJA		:= NV4->NV4_CLOJA
						NW4->NW4_CCASO		:= NV4->NV4_CCASO
						NW4->NW4_CPART1		:= NV4->NV4_CPART
						NW4->NW4_DTCONC		:= NV4->NV4_DTCONC
						NW4->NW4_VALORH		:= NV4->NV4_VLHFAT
						NW4->NW4_CMOEDH		:= NV4->NV4_CMOEH
						NW4->(MsUnlock())
						NW4->(DbCommit())
					 Else
					 	RecLock("NW4",.F.)
						NW4->NW4_SITUAC		:= "1"
						NW4->NW4_CANC			:= "2"
						NW4->NW4_CODUSR		:= __cUserID
						NW4->NW4_CCLIEN		:= NV4->NV4_CCLIEN
						NW4->NW4_CLOJA		:= NV4->NV4_CLOJA
						NW4->NW4_CCASO		:= NV4->NV4_CCASO
						NW4->NW4_CPART1		:= NV4->NV4_CPART
						NW4->NW4_DTCONC		:= NV4->NV4_DTCONC
						NW4->NW4_VALORH		:= NV4->NV4_VLHFAT
						NW4->NW4_CMOEDH		:= NV4->NV4_CMOEH
						NW4->(MsUnlock())
						NW4->(DbCommit())
					EndIf
					
					//Grava na fila de sincronização a alteração
					If !lRevisLD
						J170GRAVA("NV4", xFilial("NV4") + (TABLANC)->NV4_COD, "4")
					EndIf
					
					nCount++

					//Ajusta os contratos
					If aScan( aContr, { | x | x[4] == NV4->(NV4_CCLIEN+NV4_CLOJA+NV4_CCASO) } ) == 0 
					
						If !Empty(aAjustPf := J202BCntPf(cPreft, cContr, cJContr, NV4->NV4_CCLIEN, NV4->NV4_CLOJA, NV4->NV4_CCASO, "TB"))
							cClien  := aAjustPf[1]
							cloja   := aAjustPf[2]
							cContAj := aAjustPf[3]
						EndIf
						
						If aScan( aContr, { | x | x[3] == cContAj } ) == 0
							aAdd( aContr, {cClien, cloja, cContAj, NV4->(NV4_CCLIEN+NV4_CLOJA+NV4_CCASO) } ) 	
						EndIf
  				     
					EndIf  
  				     
  					NX1->(dbSetOrder(1)) //NX1_FILIAL+NX1_CPREFT+NX1_CCLIEN+NX1_CLOJA+NX1_CCONTR+NX1_CCASO
					If !(NX1->( dbSeek( xFilial( 'NX1' )+NV4->(NV4_CPREFT+NV4_CCLIEN+NV4_CLOJA+cContAj+NV4_CCASO) ) )) 
						
						nPDescH := JurGetDados("NVE", 1, xFilial("NVE") + NV4->(NV4_CCLIEN+NV4_CLOJA+NV4_CCASO) , "NVE_DESPAD")
						cCPART	:= JurGetDados("NVE", 1, xFilial("NVE") + NV4->(NV4_CCLIEN+NV4_CLOJA+NV4_CCASO) , "NVE_CPART1") 
						
						RecLock("NX1",.T.)
						NX1->NX1_FILIAL    	:= xFilial("NX1")
						NX1->NX1_CPREFT		:= NV4->NV4_CPREFT
						NX1->NX1_CCONTR		:= cContAj
						NX1->NX1_CCLIEN		:= NV4->NV4_CCLIEN
						NX1->NX1_CLOJA		:= NV4->NV4_CLOJA
						NX1->NX1_CCASO		:= NV4->NV4_CCASO
						NX1->NX1_TS			:= "2"
						NX1->NX1_DESP		:= "2"
						NX1->NX1_LANTAB		:= "1"
						NX1->NX1_PDESCH		:= nPDescH						
						NX1->NX1_VTAB		:= nSomaLTs
						NX1->NX1_CPART		:= cCPART
						NX1->NX1_TSREV		:= "2"
						NX1->NX1_DSPREV		:= "2"
						NX1->NX1_TABREV		:= "2"
						NX1->(MsUnlock())
						NX1->(DbCommit())
						
					Else
						If NX1->NX1_LANTAB == "2"
	               			RecLock("NX1",.F.)
							NX1->NX1_LANTAB	:= "1"
							NX1->NX1_VTAB		+= nSomaLTs
							NX1->NX1_TABREV	:= "2"
							NX1->(MsUnlock())
							NX1->(DbCommit())
	                  EndIf
	                   	
	               	EndIf
                 
					If aScan( aNX1RECNO, { | x | x[1] == NX1->(RECNO()) } ) == 0
						aAdd( aNX1RECNO, {NX1->(RECNO())} )	
					EndIf
				EndIf

				aAdd(aLT, NV4->NV4_COD)
				RecLock( TABLANC, .F. )
				(TABLANC)->( dbDelete() )
				(TABLANC)->(MsUnLock() )
				
			EndIf				
			(TABLANC)->(dbSkip())
		EndDo

		If nCount > 0

			cPartAlt := JurUsuario(__CUSERID)

			//Ajusta os contratos
			NX8->(dbSetOrder(1)) //NX8_FILIAL+NX8_CPREFT+NX8_CCONTR			
			For nI := 1 to Len(aContr) 
				If NX8->( dbSeek( xFilial('NX8')+ cPreft +  aContr[nI][3] ))
					RecLock("NX8",.F.)
					NX8->NX8_LANTAB := '1'
					NX8->(msUnlock())
					NX8->(DbCommit())
				Else
					RecLock("NX8",.T.)
					NX8->NX8_FILIAL	:= xFilial("NX8")
					NX8->NX8_CPREFT	:= cPreft
					NX8->NX8_CCLIEN	:= aContr[nI][1]
					NX8->NX8_CLOJA	:= aContr[nI][2]
					NX8->NX8_CCONTR	:= aContr[nI][3]
					NX8->NX8_CJCONT	:= cJContr
					NX8->NX8_TSREV	:= "2"
					NX8->NX8_DSPREV	:= "2"
					NX8->NX8_TABREV	:= "2"
					NX8->NX8_FIXO	:= "2"
					NX8->NX8_FATADC	:= "2"
					NX8->NX8_TS		:= "2"
					NX8->NX8_DESP	:= "2"
					NX8->NX8_LANTAB	:= "1"
					NX8->(MsUnlock())
					NX8->(DbCommit())
				EndIf
			Next nI			
		EndIf
					
			
		RecLock("NX0",.F.)
		NX0->NX0_LANTAB := '1'
		NX0->NX0_SITUAC := '3'
		NX0->NX0_USRALT := cPartAlt
		NX0->NX0_DTALT	:= date()
		NX0->(msUnlock())
		NX0->(DbCommit())
			
		//atualiza o desconto na pré-fatura 
		J202ADDESC(aNX1RECNO,"NV4",cMoedaPf,dDtEmitPf)
	
		AEval(aLT, {|x| cLT += x + CRLF})
		J202HIST('99', cPreft, cPartAlt, STR0001+":" + CRLF + cLT, "7") //"Associação de Lanc.Tabelado da Pré-Fatura"

	END TRANSACTION		

	If nCount == 0
		JurMsgErro(STR0008) // "Nenhum Lançamento Marcado"
	EndIf
	
	oBrw202D:GoTop()
	oBrw202D:Refresh( .T. )

	RestArea( aAreaNX8 )
	RestArea( aAreaNX1 )
	RestArea( aArea )
	
Return NIL 
