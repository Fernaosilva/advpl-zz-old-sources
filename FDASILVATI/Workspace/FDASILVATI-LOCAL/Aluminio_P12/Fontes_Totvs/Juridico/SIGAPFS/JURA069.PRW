#INCLUDE "JURA069.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE 'FWMVCDEF.CH'

Function JURA069()
Local oBrowse

oBrowse := FWmBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NWF" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NWF" )
JurSetBSize( oBrowse )
oBrowse:Activate()

Return NIL


//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        	, 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA069"	, 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA069"	, 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA069"	, 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA069"	, 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA069"	, 0, 8, 0, NIL } ) // "Imprimir"
aAdd( aRotina, { STR0008, 'JA069FIN()'      , 0, 6, 0, NIL } ) // "Gera Titulo no Financeiro"
aAdd( aRotina, { STR0016, 'JA069ESTO()'   	, 0, 6, 0, NIL } ) // "Estornar"
aAdd( aRotina, { STR0023, 'JA069REC()'    	, 0, 6, 0, NIL } ) // "Recibo"

Return aRotina




//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel   := FWLoadModel( "JURA069" )
Local oStruNWF := FWFormStruct( 2, "NWF" )

JurSetAgrp( 'NWF',, oStruNWF )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA069_VIEW", oStruNWF, "NWFMASTER" )
oView:CreateHorizontalBox( "FORMFIELD" , 100 )
oView:SetOwnerView( "JURA069_VIEW", "FORMFIELD"  )
oView:SetDescription( STR0001 )
oView:EnableControlBar( .T. )

Return oView

//-------------------------------------------------------------------
Static Function ModelDef()
Local oModel	:= NIL
Local oStruNWF	:= FWFormStruct( 1, "NWF" )

oModel := MPFormModel():New( "JURA069", , { | oX | JA069TUDOK( oX ) }, { |oModel| JA069CM(oModel) }, /*bCancel*/ )
oModel:AddFields( "NWFMASTER", NIL , oStruNWF, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0001 )
oModel:GetModel( "NWFMASTER" ):SetDescription( STR0001 )

JurSetRules( oModel, 'NWFMASTER',, 'NWF' )

oModel:SetVldActivate( { | oX | JA069PREVL( oX ) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA069FIN()
Função para incluir um titulo no contas a Receber


@author SisJur
@since 01/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA069FIN(oModel)
Local aArea     := GetArea()
Local cPrefixo 	:= GETMV("MV_JADTPRF")
Local cTipo		:= GETMV("MV_JADTTP")
Local cParcela 	:= GETMV("MV_JADTPAR")
Local cNatureza	:= GETMV("MV_JADTNAT")
Local aCabItem	:= {}
Local cNumTit	:= ""
Local cCodNWF  	:= NWF->NWF_COD
Local cFil      := ""
Local cFilSE1   := ""
Local cFilSav   := ""
Local cHist		:= LmpCpoHis( NWF->NWF_HIST )
Local aValConv  := {}
Local cMoedNac  := SuperGetMV( 'MV_JMOENAC',, '01' )

//Variaveis para Ponto de Entrada para adicionar campos ao SE1 - Alexandre 10/2010
Local aAux	:= {}
Local nLoop	:= 0

SED->( DbSetOrder(1) )

If ValType(cNatureza) == "U" .Or. Empty(cNatureza) .Or. !SED->( DbSeek( xFilial("SED") + AvKey(cNatureza,"ED_CODIGO") ) )
	MsgAlert(STR0029) //"Nao foi possivel gerar o titulo de contas a receber pois a natureza informada no parametro MV_JADTNAT nao e valida."
	Return
EndIf

  cFil    := POSICIONE("NS7",1,xFilial("NS7") + NWF->NWF_CESCR , "NS7_CFILIA")
  cFilSE1 := FWxFilial("SE1",cFil)

  If NWF->NWF_SITUAC == "1"

		If NWF->NWF_TITGER == '2'

			cPrefixo := AvKey( cPrefixo, "E1_PREFIXO" )
			cNumTit  := AllTrim(cPrefixo) + cCodNWF

			If Len(cNumTit) < 9
				nTam := Len(cCodNWF) + Len(AllTrim(cPrefixo))
				nTamStrZero := 9 - nTam
				cNumTit := AllTrim(cPrefixo) + StrZero( Val(cCodNWF),Len(cCodNWF) + nTamStrZero)
			Endif

			aCabItem := {}

			Aadd( aCabItem , { "E1_FILIAL",    cFilSE1,		                 NIL } )
			Aadd( aCabItem , { "E1_PREFIXO",   cPrefixo,	                 NIL } )
			Aadd( aCabItem , { "E1_NUM",       cNumTit,			             NIL } )
			Aadd( aCabItem , { "E1_PARCELA",   cParcela,      	             NIL } )
			Aadd( aCabItem , { "E1_TIPO",      cTipo,      		             NIL } )
			Aadd( aCabItem , { "E1_NATUREZ",   cNatureza,  	                 NIL } )
			Aadd( aCabItem , { "E1_CLIENTE",   NWF->NWF_CCLIAD,              NIL } )
			Aadd( aCabItem , { "E1_LOJA",      NWF->NWF_CLOJAD,				 NIL } )
			Aadd( aCabItem , { "E1_EMISSAO",   dDataBase,  		             NIL } )
			Aadd( aCabItem , { "E1_VENCTO",    dDataBase,    	             NIL } )
			Aadd( aCabItem , { "E1_VENCREA",   DataValida( dDataBase, .T. ), NIL } )
			Aadd( aCabItem , { "E1_HIST",      cHist,						 NIL } )
			Aadd( aCabItem , { "E1_FLUXO",     'S',        	  	             NIL } )
			Aadd( aCabItem , { "CBCOAUTO",     NWF->NWF_BANCO,               NIL } )
			Aadd( aCabItem , { "CAGEAUTO",     NWF->NWF_AGENCIA,             NIL } )
			Aadd( aCabItem , { "CCTAAUTO",     NWF->NWF_CONTA,	             NIL } )
			Aadd( aCabItem , { "E1_ORIGEM",    'JURA069' ,          	     NIL } )

			If NWF->NWF_CMOE <> cMoedNac
				aValConv   := JA201FConv(cMoedNac, NWF->NWF_CMOE, NWF->NWF_VALOR, "1", dDatabase )
			    Aadd( aCabItem , { "E1_MOEDA",     Val(NWF->NWF_CMOE),       NIL } )
				aAdd( aCabItem,  { "E1_TXMOEDA",   aValConv[2],			     NIL } )
			EndIf

			Aadd( aCabItem , { "E1_VALOR",     NWF->NWF_VALOR,               NIL } )

			//Ponto de Entrada para adicionar campos ao SE1 - Alexandre 10/2010
			If ExistBlock('JA069TIT')

				aAux := ExecBlock('JA069TIT',.F.,.F.)
				If ValType(aAux) == 'A'

					For nLoop := 1 To Len(aAux)
						aAdd(aCabItem,aClone(aAux[nLoop]))
					Next nLoop

				EndIf

			EndIf

		    cFilSav	 := cFilAnt
		    cFilAnt  := cFil

			If Len( aCabItem ) > 0
				BEGIN TRANSACTION
					lMSErroAuto := .F.
					MSExecAuto( {|x,y| SE1->(Fina040(x,y)) }, aCabItem, 3 )
					If lMSErroAuto
						mostraerro()
				       	//cTexto := STR0011 + cPrefixo + " / " + cNumTit + ", "
				       	//ACS181Grv( cTexto )
					Else
						DbSelectArea("NWF")
						DbSetOrder(1)
						If dbSeek( xFilial("NWF") + cCodNWF )
							RecLock("NWF", .F.)
								NWF->NWF_TITGER	:= "1"
								NWF->NWF_TITULO	:= cNumTit
							MsUnlock()

						    JA069DPR("1") // deleta o titulo provisório

							APMsgInfo(STR0012) //'Financeiro gerado com sucesso!'

						Endif
					Endif
				End TRANSACTION
			EndIf
			cFilAnt := cFilSav

		Else
			JurMsgErro(STR0013)//"O título já foi gerado"
		EndIf
	Else
		JurMsgErro(STR0015)// "O Adiantamento esta cancelado."
	EndIF

	RestArea(aArea)

Return


//-------------------------------------------------------------------
/*/{Protheus.doc} JA069TUDOK()
Função para validar o model


@author SisJur
@since 01/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA069TUDOK ( oModel )
Local lRet 		:= .T.
Local aArea     := GetArea()
Local cNumTit	:= ""
Local cPrefixo	:= GETMV("MV_JADTPRF")
Local cParcela 	:= GETMV("MV_JADTPAR")
Local cTipo		:= GETMV("MV_JADTTP")
Local cNatureza	:= GETMV("MV_JADTNAT")
Local nTamStrZero
Local nTam
Local cFil      := ""
Local cFilSE1   := "" //xFilial do SE1 para o escritorio relacionado
Local cFilSav

cFil    := POSICIONE("NS7",1,xFilial("NS7") + NWF->NWF_CESCR , "NS7_CFILIA")
cFilSE1 := FWxFilial("SE1",cFil)

If oModel:GetOperation() == OP_INCLUIR

	SED->( DbSetOrder(1) )

	If ValType(cNatureza) == "U" .Or. Empty(cNatureza) .Or. !SED->( DbSeek( xFilial("SED") + AvKey(cNatureza,"ED_CODIGO") ) )
		JurMsgErro(STR0031) //"Não será possível efetuar a geração de títulos de contas a receber pois o parâmetro MV_JADTNAT está preenchido incorretamente. Operação não realizada."
		lRet := .F.
	EndIf

ElseIf oModel:GetOperation() == OP_EXCLUIR
	If NWF_TITGER == "1" .AND. NWF_SITUAC == "1"
		lRet	:= .F.
		JurMsgErro( STR0009 )
	Endif

ElseIf oModel:GetOperation() == OP_ALTERAR

	SED->( DbSetOrder(1) )

	If ValType(cNatureza) == "U" .Or. Empty(cNatureza) .Or. !SED->( DbSeek( xFilial("SED") + AvKey(cNatureza,"ED_CODIGO") ) )
		JurMsgErro(STR0031) //"Não será possível efetuar a geração de títulos de contas a receber pois o parâmetro MV_JADTNAT está preenchido incorretamente. Operação não realizada."
		lRet := .F.
	EndIf

	If lRet
		lRet := JA069VldDt(Fwfldget('NWF_VENCTO'),1)
	EndIf

	If lRet
		lRet := JA069VldDt(Fwfldget('NWF_DATAIN'),2)
	EndIf

	If lRet .And. FwFldGet("NWF_SITUAC") == "2" .AND. NWF_TITGER == "1" .AND. !Empty(NWF_TITULO)

		cPrefixo := AvKey( cPrefixo, "E1_PREFIXO" )
		cNumTit  := NWF->NWF_TITULO

		If Len(cNumTit) < 9
			nTam := Len(NWF->NWF_TITULO) + Len(AllTrim(cPrefixo))
			nTamStrZero := 9 - nTam
			cNumTit := AllTrim(cPrefixo) + StrZero( Val(NWF->NWF_TITULO),Len(NWF->NWF_TITULO) + nTamStrZero)
		Endif

		DbSelectArea("SE1")
		DbSetOrder(1)
		If dbSeek( cFilSE1 + cPrefixo + cNumTit )
			If !Empty(SE1->E1_BAIXA) .AND. SE1->E1_STATUS == "B"
				lRet	:= .F.
				JurMsgErro( STR0010 )
			Else
				aCabItem := {}
				Aadd( aCabItem , { "E1_PREFIXO",   cPrefixo,  NIL } )
				Aadd( aCabItem , { "E1_NUM",       cNumTit ,  NIL } )
				Aadd( aCabItem , { "E1_PARCELA",   cParcela,  NIL } )
				Aadd( aCabItem , { "E1_TIPO",      cTipo,     NIL } )

				cFilSav	:= cFilAnt
				cFilAnt := cFil   //alterando a variavel Global de filial do Protheus

				lMSErroAuto := .F.
				MSExecAuto( {|x,y| Fina040(x,y) }, aCabItem, 5 )
				If lMSErroAuto
					mostraerro()
					//cTexto := STR0011 + cPrefixo + " / " + cNumTit + ", "
					//ACS181Grv( cTexto )
				Else
					RecLock("NWF", .F.)
					NWF->NWF_TITULO	:= ""
					NWF->NWF_TITGER := "2"
					NWF->(MsUnlock())
				Endif
				cFilAnt := cFilSav
			Endif
		Endif
	Endif
Endif

If lRet .And. (oModel:GetOperation() == 3 .Or. oModel:GetOperation() == 4)
	lRet := Posicione("SA6",1,XFILIAL("SA6")+FwFldGet("NWF_BANCO")+FwFldGet("NWF_AGENCI")+FwFldGet("NWF_CONTA"),"A6_BLOCKED") == "2"
	If !lRet
		JurMsgErro(STR0014) // "Esta conta esta bloqueada!"
	EndIf
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA069PREVL()
Função para pre validar o model


@author SisJur
@since 01/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA069PREVL ( oModel )
Local lRet 		:= .T.
Local aArea     := GetArea()
Local cFil      := ""
Local cFilSE1   := "" //xFilial do SE1 para o escritorio relacionado

cFil    := POSICIONE("NS7",1,xFilial("NS7") + NWF->NWF_CESCR , "NS7_CFILIA")
cFilSE1 := FWxFilial("SE1",cFil)

If oModel:GetOperation() == MODEL_OPERATION_DELETE
	If NWF->NWF_TITGER == "1" .AND. NWF->NWF_SITUAC == "1"
		lRet	:= .F.
		JurMsgErro( STR0009 )
	Endif
Endif

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J069VLDCP()
Função para validar campo

@author SisJuri
@since 16/09/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function J069VLDCP(cCampo)
Local lRet      := .T.
Local oModel    := FWModelActive()
	//              Alias, Strunct    , Cod. Grupo  , Cod. Cliente, Cod. Loja  , Cod. Caso  , Des. Grupo  , Des. Cliente, Des. Caso
	lRet := JRVLDCP("NWF", "NWFMASTER", "NWF_CGRPCL", "NWF_CCLIEN", "NWF_CLOJA", "NWF_CCASO", "NWF_DGRPCL", "NWF_DCLIEN", "NWF_DCASO" )

	If lRet .And. cCampo == 'NWF_CLOJAD'  .And. !Empty(FwFldGet('NWF_CCLIAD')) .AND. !Empty(FwFldGet('NWF_CLOJAD'))
		If !Empty(FwFldGet('NWF_CCLIAD')) .AND. !Empty(FwFldGet('NWF_CLOJAD'))
			lRet := ExistCpo("SA1",FwFldGet('NWF_CCLIAD') + FwFldGet('NWF_CLOJAD'), 1)
			If lRet
				If !(lRet := JurGetDados('NUH',1,xFilial('NUH') + FwFldGet('NWF_CCLIAD') + FwFldGet('NWF_CLOJAD') ,'NUH_CESCR2') == FwFldGet('NWF_CESCR'))
					JurMsgErro(STR0033, ,STR0034) //#"O cliente do adiantamento não faz parte do escritório do adiantamento." ##"Selecione um cliente que faça parte do escritório ou altere a situação do andamento para 'Cancelado', confirme e em seguida altere o escritório."
				EndIf
			EndIf
		EndIf

		If !Empty(Posicione("SA1", 1, xFilial("SA1") + FwFldGet('NWF_CCLIAD') + FwFldGet('NWF_CLOJAD'), "A1_GRPVEN" ))
			oModel:LoadValue ("NWFMASTER", "NWF_DCLIAD",;
			 				  Posicione("SA1",1,xFilial('SA1')+FwFldGet('NWF_CCLIAD')+FwFldGet('NWF_CLOJAD'), 'A1_NOME' ) )
		Else
			oModel:ClearField( "NWFMASTER", "NWF_DCLIAD" )
		EndIf
	EndIf

	If lRet .And. cCampo == 'NWF_CCLIAD' .AND. Empty(FwFldGet('NWF_CCLIAD'))
		oModel:ClearField("NWFMASTER", 'NWF_CLOJAD')
		oModel:ClearField( "NWFMASTER", "NWF_DCLIAD" )
	EndIf

	If lRet .And. cCampo == 'NWF_CLOJAD' .AND. Empty(FwFldGet('NWF_CLOJAD'))
		oModel:ClearField( "NWFMASTER", "NWF_DCLIAD" )
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA069ESTO()
Função para Estornar o Titulo

@author Felipe Bonvicini Conti

@since 16/09/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA069ESTO()
Local aArea     := GetArea()
Local aAreaM    := M->( GetArea() )
Local aAreaSE1  := SE1->( GetArea() )
Local cAliasSE5 := GetNextAlias()
Local aTit      := {}
Local cPrefixo  := GETMV("MV_JADTPRF")
Local cParcela  := GETMV("MV_JADTPAR")  //space( TamSX3( "E1_PARCELA" )[ 1 ] )
Local cTipo     := GETMV("MV_JADTTP")
Local cFil      := ""
Local cFilSE1   := ""
Local cNRedz    := ""
Local cFilSav   := ""

	If NWF->NWF_TITGER == '1'

		If MsgYesNo(STR0017) //"Realmente deseja estornar o titulo?"

			cFil     := POSICIONE("NS7",1,xFilial("NS7") + NWF->NWF_CESCR , "NS7_CFILIA")
			cFilSE1  := FWxFilial("SE1",cFil)
			cPrefixo := AvKey( cPrefixo, "E1_PREFIXO" )


			SE1->( DbSetOrder(1) )
			if SE1->( dbSeek( cFilSE1 + cPrefixo + NWF->NWF_TITULO + cParcela + cTipo ) )

				//Verifica se existem baixas no contas a receber para o titulo em questão
				if SE1->E1_VALOR != SE1->E1_SALDO

					APMsgInfo(STR0019) //"Este título já contém movimentações de baixa e não pode ser estornado."

				Else
					//É preciso inicializar as variáveis de memória para usar as funções do financeiro
					M->E1_FILIAL	:= SE1->E1_FILIAL
					M->E1_PREFIXO	:= SE1->E1_PREFIXO
					M->E1_NUM       := SE1->E1_NUM
					M->E1_PARCELA   := SE1->E1_PARCELA
					M->E1_TIPO      := SE1->E1_TIPO
					M->E1_CLIENTE   := SE1->E1_CLIENTE
					M->E1_LOJA      := SE1->E1_LOJA

					cNRedz := Posicione("SA1", 1, xFilial("SA1")+(SE1->E1_CLIENTE)+(SE1->E1_LOJA) , "SA1->A1_NREDUZ" )
					aTit := {}
					AADD(aTit , {"E1_FILIAL"  , cFilSE1			, NIL})
					AADD(aTit , {"E1_PREFIXO" , SE1->E1_PREFIXO , NIL})
					AADD(aTit , {"E1_NUM"     , SE1->E1_NUM     , NIL})
					AADD(aTit , {"E1_PARCELA" , SE1->E1_PARCELA , NIL})
					AADD(aTit , {"E1_TIPO"    , SE1->E1_TIPO    , NIL})
					AADD(aTit , {"E1_CLIENTE" , SE1->E1_CLIENTE , NIL})
					AADD(aTit , {"E1_LOJA"    , SE1->E1_LOJA    , NIL})
					AADD(aTit , {"E1_NOMCLI"  , cNRedz  		, NIL})

					cFilSav	:= cFilAnt
					cFilAnt := cFil   //alterando a variavel Global de filial do Protheus

					lMSErroAuto := .F.

					MSExecAuto( { | x, y | FINA040( x, y ) }, aTit, 5 )

					If lMSErroAuto
						MostraErro()
				    Else

						//Atualiza o saldo das duplicatas em clientes, valor acumulado e saldo bancario
						FaAvalSE1( 2, "JURA069" )

						//Limpa as referencias de apuracao de impostos
						FaAvalSE1( 4, "JURA069" )
						FImpExcSFQ( "SE1", SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_CLIENTE, SE1->E1_LOJA )

						RecLock('NWF',.F.)
						NWF->NWF_TITGER := "2"
						NWF->NWF_TITULO := ""
						NWF->(MsUnLock())

						APMsgInfo(STR0020) // "Estornado!"

						If MsgYesNo(STR0025) //"Deseja gerar um titulo provisório para esse adiantamento?"
							JA069IPR("1") // gera novo titulo provisório
						Else
							RecLock('NWF',.F.)
							NWF->NWF_SITUAC := "2"  // Estorna, não gerando titulo provisório e cancelando o Adiantamento
							NWF->(MsUnLock())
						EndIf

						If __lSX8
							ConfirmSX8()
						EndIf

					EndIf

					cFilAnt := cFilSav  // Retornando a variavel Global Protheus de filial original
				EndIf

		    SE1->( DbCloseArea() )

			Else
	       		Alert(STR0021) //"Titulo não encontrado!"

			EndIF
		Else
			Alert(STR0026) //"Operação cancelada."
		EndIf

	Else

		APMsgInfo(STR0018) //"Este adiantamento não possui titulo gerado!"

	EndIF


	RestArea( aAreaSE1)
	RestArea( aAreaM)
	RestArea(aArea)


Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} JA069REC()
Função que irá imprimir o recibo do Adiantamento (Crystal)

@author Jorge Heitor Toledo de Oliveira
@since 25/10/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function JA069REC()

Local cIdioma := Posicione("NUH",1,xFilial("NUH")+NWF->NWF_CCLIEN+NWF->NWF_CLOJA,"NUH_CIDIO")
Local cEmpresa := cEmpAnt
Local cEscritorio := NWF->NWF_CESCR
Local cAdiantamento := NWF->NWF_COD
Local cParams := cIdioma +";"+ cEscritorio +";"+ cAdiantamento +";"+ cEmpresa
Local cOptions := '1;0;1;'
Local aTables := {'AC8','NQ6','NQB','NU3','NWA','SA2','SUA',}

//Efetua chamada do relatorio
JCallCrys('JU069',cParams,cOptions + STR0022,.T.,.F.,.F.,aTables ) //"Recibo de Adiantamento"

Return Nil



//-------------------------------------------------------------------
/*/{Protheus.doc} JA069IPR()
Função para incluir um titulo provisório no contas a Receber

@Param nOpção, se for 1 - posiciona no registro fisico; 2 - posiciona no registro do model

@author Luciano Pereira dos Santos
@since 01/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA069IPR(nOpcao)
Local oModel 	:= Nil
Local aArea     := GetArea()
Local cPrefixo 	:= GETMV("MV_JADTPRF",,"NWF") // prefixo
Local cTipo		:= GETMV("MV_JADTTPR",,"PR") // titulo provisório
Local cParcela 	:= GETMV("MV_JADTPAR")
Local cNatureza	:= GETMV("MV_JADTNAT")
Local aCabItem	:= {}
Local cNumTit	:= ""
Local cCodNWF  	:= ""
Local dDtIncl	:= ""
Local dDTvenc	:= ""
Local cCescrt 	:= ""
Local cHist   	:= ""
Local cClient 	:= ""
Local cLoja		:= ""
Local nVAlor  	:= ""
Local cMoeda  	:= ""
Local cBanco  	:= ""
Local cAgenc  	:= ""
Local cConta  	:= ""
Local cCaso 	:= ""
Local cTpAdi	:= ""
Local cFil      := ""
Local cFilSE1   := ""
Local cFilSav   := ""

//Variaveis para Ponto de Entrada para adicionar campos ao SE1 - Alexandre 10/2010
Local aAux		:= {}
Local nLoop		:= 0
Local aValConv  := {}
Local cMoedNac  := SuperGetMV( 'MV_JMOENAC',, '01' )

Default nOpcao := "1"

SED->( DbSetOrder(1) )

If ValType(cNatureza) == "U" .Or. Empty(cNatureza) .Or. !SED->( DbSeek( xFilial("SED") + AvKey(cNatureza,"ED_CODIGO") ) )
	MsgAlert(STR0030) //"Nao foi possivel gerar o titulo provisorio de contas a receber pois a natureza informada no parametro MV_JADTNAT nao e valida."
	Return
EndIf

If nOpcao == "1"    // informação do endereço fisico
	cCodNWF := NWF->NWF_COD
	dDtIncl	:= NWF->NWF_DATAIN
	dDTvenc	:= NWF->NWF_VENCTO
	cCescrt := NWF->NWF_CESCR
	cHist   := NWF->NWF_HIST
	cClient := NWF->NWF_CCLIAD
	cLoja	:= NWF->NWF_CLOJAD
	nVAlor  := NWF->NWF_VALOR
	cMoeda  := NWF->NWF_CMOE
	cBanco  := NWF->NWF_BANCO
	cAgenc  := NWF->NWF_AGENCIA
	cConta  := NWF->NWF_CONTA

ElseIf nOpcao== "2" // informação do model
	oModel 	:= FWModelActive()
	cCodNWF := FwFldGet("NWF_COD")
	dDtIncl	:= FwFldGet("NWF_DATAIN")
	dDTvenc	:= FwFldGet("NWF_VENCTO")
	cCescrt := FwFldGet("NWF_CESCR")
	cHist   := FwFldGet("NWF_HIST")
	cClient := FwFldGet("NWF_CCLIAD")
	cLoja	:= FwFldGet("NWF_CLOJAD")
	nVAlor  := FwFldGet("NWF_VALOR")
	cMoeda  := FwFldGet("NWF_CMOE")
	cBanco  := FwFldGet("NWF_BANCO")
	cAgenc  := FwFldGet("NWF_AGENCIA")
	cConta  := FwFldGet("NWF_CONTA")

EndIf

cHist    := LmpCpoHis( cHist )

cFil     := POSICIONE("NS7",1,xFilial("NS7") + cCescrt , "NS7_CFILIA")
cFilSE1  := FWxFilial("SE1",cFil)
cPrefixo := AvKey( cPrefixo, "E1_PREFIXO" )

cNumTit := AllTrim(cPrefixo) + cCodNWF
If Len(cNumTit) < 9
	nTam := Len(cCodNWF) + Len(AllTrim(cPrefixo))
	nTamStrZero := 9 - nTam
	cNumTit := AllTrim(cPrefixo) + StrZero( Val(cCodNWF),Len(cCodNWF) + nTamStrZero)
Endif

DbSelectArea("SE1")
SE1->( DbSetOrder(1) )
If !SE1->( dbSeek( cFilSE1 + cPrefixo + cNumTit + cParcela + cTipo ) )

	Aadd( aCabItem , { "E1_FILIAL",    cFilSE1,                      NIL } )
	Aadd( aCabItem , { "E1_PREFIXO",   cPrefixo,                     NIL } )
	Aadd( aCabItem , { "E1_NUM",       cNumTit,                      NIL } )
	Aadd( aCabItem , { "E1_PARCELA",   cParcela,                     NIL } )
	Aadd( aCabItem , { "E1_TIPO",      cTipo,                        NIL } )
	Aadd( aCabItem , { "E1_NATUREZ",   cNatureza,                    NIL } )
	Aadd( aCabItem , { "E1_CLIENTE",   cClient,                      NIL } )
	Aadd( aCabItem , { "E1_LOJA",      cLoja,                        NIL } )
	Aadd( aCabItem , { "E1_EMISSAO",   dDtIncl,                      NIL } )
	Aadd( aCabItem , { "E1_VENCTO",    dDTvenc,                      NIL } )
	Aadd( aCabItem , { "E1_VENCREA",   DataValida(dDTvenc, .T. ),    NIL } )
	Aadd( aCabItem , { "E1_HIST",      cHist,                        NIL } )
	Aadd( aCabItem , { "E1_FLUXO",     'S',                          NIL } )
	Aadd( aCabItem , { "CBCOAUTO",     cBanco ,                      NIL } )
	Aadd( aCabItem , { "CAGEAUTO",     cAgenc,                       NIL } )
	Aadd( aCabItem , { "CCTAAUTO",     cConta,                       NIL } )
	Aadd( aCabItem , { "E1_ORIGEM",    'JURA069' ,                   NIL } )

	If cMoeda <> cMoedNac
		aValConv   := JA201FConv(cMoedNac, cMoeda, nVAlor, "1", dDatabase )
		aAdd( aCabItem , { "E1_MOEDA",     Val(cMoeda),              NIL } )
		aAdd( aCabItem,  { "E1_TXMOEDA", 	aValConv[2],             NIL } )
	EndIf

	Aadd( aCabItem , { "E1_VALOR",     nVAlor,                       NIL } )

	//Ponto de Entrada para adicionar campos ao SE1 - Alexandre 10/2010
	If ExistBlock('JA069TIT')

		aAux := ExecBlock('JA069TIT',.F.,.F.)
		If ValType(aAux) == 'A'

			For nLoop := 1 To Len(aAux)
				aAdd(aCabItem,aClone(aAux[nLoop]))
			Next nLoop

		EndIf

	EndIf

	cFilSav	:= cFilAnt
    cFilAnt := cFil   //alterando a variavel Global de filial do Protheus

	If Len( aCabItem ) > 0
		BEGIN TRANSACTION
		lMSErroAuto := .F.
		MSExecAuto( {|x,y| SE1->(Fina040(x,y)) }, aCabItem, 3 )
		If lMSErroAuto
			mostraerro()
			//cTexto := STR0011 + cPrefixo + " / " + cNumTit + ", "
			//ACS181Grv( cTexto )
		Else
			If nOpcao == "1"    // informação do endereço fisico
				DbSelectArea("NWF")
				DbSetOrder(1)
				If dbSeek( xFilial("NWF") + cCodNWF )
					RecLock("NWF", .F.)
					NWF->NWF_TITPRV	:= cNumTit
					NWF->(MsUnlock())
				Endif
			ElseIf nOpcao== "2" // informação do model
				oModel:LoadValue( "NWFMASTER", "NWF_TITPRV", cNumTit )
			Endif
		EndIf
		End TRANSACTION
	EndIf
	cFilAnt := cFilSav  // Retornando a variavel de filial original

Else

	If nOpcao == "1"    // informação do endereço fisico
		DbSelectArea("NWF")
		DbSetOrder(1)
		If dbSeek( xFilial("NWF") + cCodNWF )
			RecLock("NWF", .F.)
			NWF->NWF_TITPRV	:= cNumTit
			NWF->(MsUnlock())
		Endif
	ElseIf nOpcao== "2" // informação do model
		oModel:LoadValue( "NWFMASTER", "NWF_TITPRV", cNumTit )
	Endif

	MsgAlert(STR0024) //"Já existe um título provisório para esse adiantamento"
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA069APR()
Função para atualizar um titulo provisório no contas a Receber

@Param nOpção, se for 1 - posiciona no registro fisico; 2 - posiciona no registro do model

@author Luciano Pereira dos Santos
@since 02/08/11
@version 1.1 (removido processo de alteração de titulo e incluido rotina de excluir e incluir titulo)
/*/
//-------------------------------------------------------------------
Function JA069APR(nOpcao)
Local aArea     := GetArea()
Local cPrefixo 	:= GETMV("MV_JADTPRF",,"NWF") // prefixo
Local cParcela 	:= GETMV("MV_JADTPAR")        // parcela
Local cTipo		:= GETMV("MV_JADTTPR",,"PR") // titulo provisório
Local cNumTit	:= FwFldGet("NWF_TITPRV")
Local cSituac  	:= FwFldGet("NWF_SITUAC")
Local cTitGer	:= FwFldGet("NWF_TITGER")
Local cCescrt   := FwFldGet("NWF_CESCR")
Local cFil      := ""
Local cFilSE1   := ""


If cTitGer== "2"  // não foi gerado

	If cSituac == "1"

		cFil     := POSICIONE("NS7",1,xFilial("NS7") + cCescrt , "NS7_CFILIA")
		cFilSE1  := FWxFilial("SE1",cFil)
		cPrefixo := AvKey( cPrefixo, "E1_PREFIXO" )

		DbSelectArea("SE1")
		SE1->( DbSetOrder(1) )
		If (SE1->( dbSeek( cFilSE1 + cPrefixo + cNumTit + cParcela + cTipo ) ))
			IF JA069DPR(nOpcao) // Remove o titulo provisorio
				JA069IPR(nOpcao) // Inclue o novo titulo alterado
			EndIf
	  	Else
	  		JA069IPR(nOpcao)  // Se não existir, inclui o titulo provisório
		EndIf

		SE1->( DbCloseArea() )

	ElseIf cSituac == "2" // Se cancelar o adiantamento

		JA069DPR(nOpcao) // Remove o titulo provisorio

	EndIF

Else
	JurMsgErro(STR0013)//"O título já foi gerado"
EndIf

RestArea(aArea)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} JA069DPR()
Função para deletar um titulo provisório no contas a Receber

@Param Opção, se for 1 - posiciona no registro fisico; 2 - posiciona no registro do model

@author Luciano Pereira dos Santos
@since 01/08/11
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function JA069DPR(nOpcao)
Local lRet		:= .T.
Local aArea     := GetArea()
Local aAreaSE1  := SE1->( GetArea() )
Local aAreaM    := M->( GetArea() )
Local cPrefixo 	:= GETMV("MV_JADTPRF",,"NWF") // prefixo
Local cTipo		:= GETMV("MV_JADTTPR",,"PR") // titulo provisório
Local cParcela 	:= GETMV("MV_JADTPAR")  //space( TamSX3( "E1_PARCELA" )[ 1 ] )
Local cNumTit	:= ""
Local cCodNWF  	:= ""
Local aTitPrv	:= {}
Local oModel    := Nil
Local cNRedz    := ""

If nOpcao == "1"     // informação do endereço fisico
	cNumTit	:=  NWF->NWF_TITPRV
	cCodNWF :=  NWF->NWF_COD
	cCescrt :=  NWF->NWF_CESCR
ElseIf nOpcao== "2" // informação do model
	oModel 	:= FWModelActive()
	cNumTit	:= FwFldGet("NWF_TITPRV")
	cCodNWF := FwFldGet("NWF_COD")
	cCescrt := FwFldGet("NWF_CESCR")
EndIf

cFil     := POSICIONE("NS7",1,xFilial("NS7") + cCescrt , "NS7_CFILIA")
cFilSE1  := FWxFilial("SE1",cFil)
cPrefixo := AvKey( cPrefixo, "E1_PREFIXO" )

DbSelectArea("SE1")
SE1->( DbSetOrder(1) )
If (SE1->( dbSeek( cFilSE1 + cPrefixo + cNumTit + cParcela + cTipo ) ))    //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

	cNRedz := Posicione("SA1", 1, xFilial("SA1")+(SE1->E1_CLIENTE)+(SE1->E1_LOJA) , "SA1->A1_NREDUZ" )

	cFilSav	:= cFilAnt
	cFilAnt := cFil

	//É preciso inicializar as variáveis de memoria para usar as funções do financeiro
	M->E1_FILIAL	:= SE1->E1_FILIAL
	M->E1_PREFIXO	:= SE1->E1_PREFIXO
	M->E1_NUM       := SE1->E1_NUM
	M->E1_PARCELA   := SE1->E1_PARCELA
	M->E1_TIPO      := SE1->E1_TIPO
	M->E1_CLIENTE   := SE1->E1_CLIENTE
	M->E1_LOJA      := SE1->E1_LOJA

   	AADD(aTitPrv , {"E1_FILIAL"  , cFilSE1 		   , NIL})
	AADD(aTitPrv , {"E1_PREFIXO" , SE1->E1_PREFIXO , NIL})
	AADD(aTitPrv , {"E1_NUM"     , SE1->E1_NUM     , NIL})
	AADD(aTitPrv , {"E1_PARCELA" , SE1->E1_PARCELA , NIL})
	AADD(aTitPrv , {"E1_TIPO"    , SE1->E1_TIPO    , NIL})
	AADD(aTitPrv , {"E1_CLIENTE" , SE1->E1_CLIENTE , NIL})
	AADD(aTitPrv , {"E1_LOJA"    , SE1->E1_LOJA    , NIL})
	AADD(aTitPrv , {"E1_NOMCLI"  , cNRedz 		   , NIL})

	If Len( aTitPrv ) > 0
		BEGIN TRANSACTION
			lMSErroAuto := .F.
			MSExecAuto( { | x, y | FINA040( x, y ) }, aTitPrv, 5 )
			If lMSErroAuto
				mostraerro()
				//cTexto := STR0011 + cPrefixo + " / " + cNumTit + ", "
				//ACS181Grv( cTexto )
			Else
				DbSelectArea("NWF")
				DbSetOrder(1)
				If dbSeek( xFilial("NWF") + cCodNWF )
					RecLock("NWF", .F.)
					NWF->NWF_TITPRV	:= " "
					NWF->(MsUnlock())
				Endif
			Endif
		END TRANSACTION
	EndIf

	//Atualiza o saldo das duplicatas em clientes, valor acumulado e saldo bancario
	FaAvalSE1( 2, "JURA069" )

	//Limpa as referencias de apuracao de impostos
	FaAvalSE1( 4, "JURA069" )
	FImpExcSFQ( "SE1", SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_CLIENTE, SE1->E1_LOJA )

	cFilAnt := cFilSav

EndIF

SE1->( DbCloseArea() )

RestArea( aAreaSE1)
RestArea( aAreaM)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} LmpCpoHis()

Função para remove/converte caracteres não permitidos no histórico do financeiro

@Param cCpoLmp conteudo do campo há ser tratado

@author Adaptação da função original JurLmpCpo
@since 02/08/11
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function LmpCpoHis( cCpoLmp )
Local cAcentos  := "Ã§Ã‡â‚¬â€¡Ã¡Ã©Ã­Ã³ÃºÃ?Ã‰Ã?Ã“ÃšÃ¢ÃªÃ®Ã´Ã»Ã‚ÃŠÃŽÃ”Ã›Ã Ã©Ã­Ã³ÃºÃ?Ã‰Ã?Ã“ÃšÃ¤Ã«Ã¯Ã¶Ã¼Ã„Ã‹Ã?Ã–ÃœÃ£ÃµÃƒÃ•Å½ï¿½Ã€Ã…â€¦â€ Â â€žÂ¦Ã¥ï¿½ÃˆË†â€šÃ¨ÃŒÂ¡ï¿½Ã’Ã–â€œâ€?â€¢Â¢Â§Ã°Ã™Â£ï¿½Ã¹Ã‘Ã±%$Ã¾Ã·Ã?Â°ÂºÂªÂ¬"
Local cAcSubst  := "cCCcaeiouAEIOUaeiouAEIOUaeiouAEIOUaeiouAEIOUaoAOAAAAaaaaaaEEeeeIiiOOooooooUuuuNnPScoiooaq"
//Local cCaraPont := "/\.,;:!@#$%&*()-+='[]{}~<>|?¨`'""
Local nI        := 0
Local nPos      := 0

cCpoLmp := AllTrim( cCpoLmp )
//cCpoLmp := NoAcento( OemToAnsi( cCpoLmp ) )

// Troca Acentos
For nI := 1 To Len( cCpoLmp )
	If ( nPos := At( SubStr( cCpoLmp, nI, 1 ), cAcentos ) ) > 0
		cCpoLmp := SubStr( cCpoLmp, 1, nI - 1 ) + SubStr( cAcSubst, nPos, 1 ) +  SubStr( cCpoLmp, nI + 1 )
	EndIf
Next

// Tira Caracteres de pontuacao
/*
For nI := 1 To Len( cCpoLmp )
	If ( nPos := At( SubStr( cCpoLmp, nI, 1 ), cCaraPont ) ) > 0
		cCpoLmp := SubStr( cCpoLmp, 1, nI - 1 ) + ' ' + SubStr( cCpoLmp, nI + 1 )
	EndIf
Next
*/

Return cCpoLmp


//-------------------------------------------------------------------
/*/{Protheus.doc} JA144DESCS
Funções para retorna a descrição dos título do caso

@Return cRet	 	Informação da descrição caso

@author Luciano Pereira dos Santos
@since 03/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA069DESC()
Local cRet     := ""
Local aArea     := GetArea()

cRet := Posicione('NVE',1,xFilial('NVE')+NWF->NWF_CCLIEN+NWF->NWF_CLOJA+NWF->NWF_CCASO,'NVE_TITULO')

RestArea(aArea)
Return cRet



//-------------------------------------------------------------------
/*/{Protheus.doc} J069FCasF
Filtro Caso para tabela NWF

@author Luciano Pereira dos Santos
@since 03/08/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J069FCasF()
Local cRet  	:= "@#@#"

If GetMV('MV_JCASO1') == '1' .And. Empty(FwFldGet('NWF_CCLIEN'))
	cRet := "@#'1'=='2'@#"
Else

	If !Empty(FwFldGet('NWF_CCLIEN')) .And. !Empty(FwFldGet('NWF_CLOJA'))
		cRet := "@#NVE->NVE_CCLIEN == '" + FwFldGet('NWF_CCLIEN') + "' .AND. NVE->NVE_LCLIEN == '" + FwFldGet('NWF_CLOJA')+ "'@#"
	ElseIf !Empty(FwFldGet('NWF_CGRPCL'))
		cRet := "@#NVE->NVE_CGRPCL == '"+FwFldGet('NWF_CGRPCL')+"'@#"
	ElseIf !Empty(FwFldGet('NWF_CCLIEN')) .And. !Empty(FwFldGet('NWF_CLOJA'))
		cRet := "@#NVE->NVE_CCLIEN == '" + FwFldGet('NWF_CCLIEN') + "' .AND. NVE->NVE_LCLIEN == '" + FwFldGet('NWF_CLOJA')+ "'@#"
	Else
		cRet := "@#@#"
	EndIf
EndIf

Return cRet

///-------------------------------------------------------------------
/*/{Protheus.doc} JA069CM
Commit dos dados da tela de adiantamento de caso.

@author Luciano Pereira dos Santos
@since 01/03/12
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function JA069CM( oModel )
Local aArea    	:= GetArea()
Local lRet	   	:= .T.
Local nOper		:= oModel:GetOperation()

If (lRet := oModel:VldData())

	Do Case
		Case (nOper == 3)
			If (lRet := FWFormCommit( oModel ))
				If (FwFldGet("NWF_SITUAC")) == "1"
					JA069IPR("1") // inclui titulo provisório
				EndIf
			EndIf
		Case (nOper == 4)
			If (lRet := FWFormCommit( oModel ))
				JA069APR("1") // altera titulo provisório
			EndIf
		Case (nOper == 5)
			If (JA069DPR("1")) // deleta titulo provisório
				lRet := FWFormCommit( oModel )
			EndIf
	EndCase

EndIf


RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA069VldDt()
Valid data de vencimento
@param 	cDate  Data a ser validada
@param 	nOp		 1 = < / 2 = >
@Return lRet 	.T./.F.

@author Jorge Luis Branco Martins Junior
@since 31/05/12
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA069VldDt(cDate,nOp)
Local lRet := .T.

If nOp == 1
	If cDate < dDataBase
		JurMsgErro(STR0027)//Data de vencimento não pode ser menor que a data base
		lRet := .F.
	EndIf
ElseIf nOp == 2
	If cDate > dDataBase
		JurMsgErro(STR0028)//Data de inclusão não pode ser maior que a data base
		lRet := .F.
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J069WHEN()
Função genérica para o WHEN do programa JURA069.PRW
@param cCampo nome do campo que chamou a função J069WHEN().

@author Julio de Paula Paz
@since 20/10/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function J069WHEN(cCampo)
Local lRet  := .T.

Do Case
	Case cCampo == "NWF_SITUAC"
		lRet := !INCLUI .And.(Empty(FwFldGet("NWF_TITULO")) .And. FwFldGet("NWF_TITGER") == "2")

	Case cCampo $ "NWF_DATAIN|NWF_CGRPCL|NWF_CCLIEN|NWF_CLOJA|NWF_CCLIAD |NWF_CLOJAD|NWF_TPADI|NWF_CMOE|NWF_CMOE|NWF_VALOR|NWF_HIST|NWF_VENCTO|NWF_BANCO|NWF_AGENCI|NWF_CONTA"
		lRet := INCLUI .Or. Empty(FwFldGet("NWF_TITULO"))

	Case cCampo == "NWF_CESCR"
		lRet := INCLUI .Or.(Empty(FwFldGet("NWF_TITULO")) .And. Empty(FwFldGet("NWF_TITPRV")))
EndCase

Return lRet
