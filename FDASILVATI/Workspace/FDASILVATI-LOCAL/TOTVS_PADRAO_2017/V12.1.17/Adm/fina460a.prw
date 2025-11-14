#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#Include "FWBROWSE.CH"
#Include "ApWizard.ch"
#Include "FINA460A.CH"

#DEFINE OPER_BLOQUEAR		10
#DEFINE OPER_DESBLOQUEAR	11
#DEFINE OPER_CANCELAR		12
#DEFINE OPER_INCLUI			13
#DEFINE OPER_ALTERA			14
#DEFINE OPER_EFETIVAR		15
#DEFINE OPER_LIQUIDAR		16
#DEFINE OPER_RELIQUIDAR		17
#DEFINE OPER_VISUALIZAR		02
#DEFINE ENTER				Chr(13)+ Chr(10)

Static lValidou		:= .F.
Static cComiLiq 	:= SuperGetMv("MV_COMILIQ",,"2")
Static lComiLiq		:= ComisBx("LIQ") .AND. cComiLiq == "1"
Static lTpComis		:= GETMV("MV_TPCOMIS") == "O"
Static lJaMarcou	:= .F.
Static lMostraVA	:= .T.
Static lNoMark := .F.
//-------------------------------------------------------------------
/*/{Protheus.doc} FINA460A()
Cadastro de Simulação de liquidação a receber
@author lucas.oliveira
@since 13/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function FINA460A(nPosArotina,xAutoCab,xAutoItens,xOpcAuto,xAutoFil,xNumLiq,xRotAutoVa)

Local oBrowse

Private lOpcAuto		:= (xOpcAuto <> Nil)

Private aRotina			:= {}
Private aPos   			:= {  15,  1, 70, 315 }
Private cCadastro		:= STR0001 //"Liquidação"
Private cLote			:= LoteCont("FIN")
Private lAltera			:= .F.
Private lhlplog 		:= .T.
Private aAutoCab		:= If(xAutoCab<>Nil	,xAutoCab,{})
Private aAutoItens		:= If(xAutoItens<>Nil,xAutoItens,{})
Private nOpcAuto		:= If(xOpcAuto<>Nil	,xOpcAuto,0)
Private cAutoFil		:= If(xAutoFil<>Nil	,xAutoFil,"")
Private cNumLiqCan		:= If(xNumLiq<>Nil	,xNumLiq,"")
Private aRotAutoVA		:= If(xRotAutoVA<>Nil	,xRotAutoVa,{})

Private lOracle 		:= "ORACLE" $ Upper(TcGetDB())
Private cMatApl 		:= " NULL "
Private nCodSer 		:= " NULL "

Private lMsgUnq		:= FWHasEai('FINA460') .AND. FWHasEai('FINA040')//indica se usa geração de título por mensagem unica.
Private cFilMsg		:= "2" //Filtra movimentos de msg unica

Private lRecalcula	:= .F.

Default nPosArotina := 0
DbSelectArea("FO2")
If ColumnPos( 'FO2_TIPO' ) == 0 
	
	HELP(" ",1,"LIQUIDAÇÃO" ,, "Dicionário Desatualizado" ,2,0,,,,,,{"Favor criar um novo campo com as" + CRLF + "caracteristicas abaixo:" + CRLF + CRLF + "Campo: FO2_TIPO" + CRLF +;
							 "Tipo: Caracter"+ CRLF + "Tamanho: 3" +CRLF +" Formato: @! "+ CRLF +;
							"Título: Tipo" + CRLF + "Consulta Padrão: 05" + CRLF + "Obrigatório" +CRLF + "Usado" })
	Return .F. 
Endif
	
HelpLog(.t.)
SetKey (VK_F12,{|a,b| AcessaPerg("AFI460",.T.)})

pergunte("AFI460",.F.)

If nPosArotina > 0
	aRotina := MenuDef()
	dbSelectArea('SE1')
	bBlock := &( "{ || " + aRotina[ nPosArotina,2 ] + " }" )
	Eval( bBlock, Alias(), (Alias())->(Recno()),nPosArotina)
	
Else
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias("FO0")
	oBrowse:SetDescription( OemToAnsi(STR0001) ) // "Simulação de liquidação a receber"
	oBrowse:AddLegend( "FO0_STATUS=='2'"										,"RED"		,	OemToAnsi(STR0002) )	// "Bloqueada"
	oBrowse:AddLegend( "FO0_STATUS=='1' .AND. FO0_DTVALI >= dDatabase"			,"GREEN"	,	OemToAnsi(STR0003) )	// "Vigente"
	oBrowse:AddLegend( "FO0_STATUS=='3'"										,"BLUE"		,	OemToAnsi(STR0004) )	// "Cancelada"
	oBrowse:AddLegend( "FO0_STATUS=='1' .AND. FO0_DTVALI < dDatabase"			,"YELLOW"	,	OemToAnsi(STR0005) )	// "Vencida"
	oBrowse:AddLegend( "FO0_STATUS=='4'"										,"WHITE"	,	OemToAnsi(STR0006) )	// "Gerada"
	oBrowse:AddLegend( "FO0_STATUS=='5'"										,"BLACK"	,	OemToAnsi(STR0007) )	// "Encerrada"
	oBrowse:Activate()
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Função responsavel pelo menu da rotina de simulação de liquidação a receber

@author lucas.oliveira
@since 13/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina := {}

ADD OPTION aRotina Title STR0008	Action 'F460AIncl(7)'    	OPERATION 3 ACCESS 0 //"Incluir"
ADD OPTION aRotina Title STR0011	Action 'F460AltSim(7)' 		OPERATION 4 ACCESS 0 //"Alterar" 	- Função de Recalculo
ADD OPTION aRotina Title STR0009	Action 'F460AEfet(8)'		OPERATION 4 ACCESS 0 //"Efetivar"	- Função de Recalculo
ADD OPTION aRotina Title STR0010	Action 'F460VerSim()'		OPERATION 2 ACCESS 0 //"Visualizar"
ADD OPTION aRotina Title STR0012	Action 'F460ABlqCan(1)'		OPERATION 4 ACCESS 0 //"Bloquear"
ADD OPTION aRotina Title STR0013	Action 'F460ABlqCan(2)'		OPERATION 4 ACCESS 0 //"Estornar Bloqueio"

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Função responsavel pelo modelo de dados da rotina de simulação de liquidação a receber

@author lucas.oliveira
@since 13/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Static Function ModelDef()

Local oModel	:= Nil
Local oStruFO0	:= FWFormStruct(1,"FO0")
Local oStruFO1	:= F460CpoFO1(1)
Local oStruFO2	:= FWFormStruct(1,"FO2")
Local aFO1Rel	:= {}
Local aFO2Rel	:= {}
Local aAuxFO0	:= aClone(oStruFO0:GetFields())
Local aAuxFO1	:= aClone(oStruFO1:GetFields())
Local aAuxFO2	:= aClone(oStruFO2:GetFields())
Local nX		:= 0
Local lGeraSEF	:= SuperGetMv("MV_GRSEFLQ",.F., .F. )
Local aTamVal	:= TamSx3("FO2_VALOR")
Local cCposBloc := ""
Local nTamRazao := TamSX3("A1_NOME")[1]
Local aTamNosNum := TamSX3("E1_NUMBCO")
Local aTamCodBar := TamSX3("E1_CODBAR")
Local aTamCCDeb  := TamSX3("E1_CCD")
Local aTamCCCred := TamSX3("E1_CCC")
Local aTamCTDeb  := TamSX3("E1_DEBITO")
Local aTamCTCred := TamSX3("E1_CREDIT")
Local aTamITDeb  := TamSX3("E1_ITEMD")
Local aTamITCred := TamSX3("E1_ITEMC")
Local aTamClDeb  := TamSX3("E1_CLVLDB")
Local aTamClCred := TamSX3("E1_CLVLCR")
Local aTamRegAca := TamSX3("E1_NUMRA")
Local aTamPerAca := TamSX3("E1_PERLET")
Local aTamMatApl := TamSX3("E1_IDAPLIC")
Local aTamClasse := TamSX3("E1_TURMA")
Local aTamItem   := TamSX3("E1_PRODUTO")

lCmc7 	:= IIF(Type("lCmc7") == "L", lCmc7, .F.)

oModel := MPFormModel():New("FINA460A", /*PreValidacao*/, {|oModel| F460APosVld(oModel)} /*PosValidacao*/, {|oModel| F460ACommit(oModel)} /*bCommit*/)
				
oStruFO0:AddField(			  ;
OemToAnsi(STR0015)			, ;	// [01] Titulo do campo		//"Razão"
OemToAnsi(STR0015)			, ; // [02] ToolTip do campo 	//"Razão"
"FO0_RAZAO"					, ;	// [03] Id do Field
"C"							, ;	// [04] Tipo do campo
nTamRazao					, ;	// [05] Tamanho do campo
0							, ;	// [06] Decimal do campo
{ || .T. }					, ;	// [07] Code-block de validação do campo
{ || .F. }					, ;	// [08] Code-block de validação When do campo
							, ;	// [09] Lista de valores permitido do campo
.F.							, ; // [10] Indica se o campo tem preenchimento obrigatório
FWBuildFeature( STRUCT_FEATURE_INIPAD, "IIF(!INCLUI,Posicione('SA1',1,xFilial('SA1')+FO0->(FO0_CLIENT+FO0_LOJA),'A1_NOME'),'')") ,,,;// [11] Inicializador Padrão do campo
.T.)							//[14] Virtual

oStruFO0:AddField(OemToAnsi(STR0095),OemToAnsi(STR0095), "FO0_VLRLIQ", "N", aTamVal[1], aTamVal[2], {||.T.}, {||.F.}, {}, .F.)
oStruFO0:AddField(OemToAnsi(STR0095),OemToAnsi(STR0095), "FO0_VLRNEG", "N", aTamVal[1], aTamVal[2], {||.T.}, {||.F.}, {}, .F.)

oStruFO2:AddField(OemToAnsi(STR0095),OemToAnsi(STR0095), "FO2_VLPARC", "N", aTamVal[1], aTamVal[2], {||.T.}, {||.F.}, {}, .F.)

//Campos especificos da integração RM -Protheus
oStruFO2:AddField(OemToAnsi(STR0108),OemToAnsi(STR0108), "FO2_NOSNUM"   ,"C", aTamNosNum[1], aTamNosNum[2] ,{||.T.}, {||.F.}, {}, .F.)	//"Nosso Numero"
oStruFO2:AddField(OemToAnsi(STR0109),OemToAnsi(STR0109), "FO2_CODBAR"   ,"C", aTamCodBar[1], aTamCodBar[2] ,{||.T.}, {||.F.}, {}, .F.)	//"Código de Barras"
oStruFO2:AddField(OemToAnsi(STR0110),OemToAnsi(STR0110), "FO2_CCDEBITO" ,"C", aTamCCDeb[1] , aTamCCDeb[2]  ,{||.T.}, {||.F.}, {}, .F.)	//Centro de Custo Debito
oStruFO2:AddField(OemToAnsi(STR0111),OemToAnsi(STR0111), "FO2_CCCREDITO","C", aTamCCCred[1], aTamCCCred[2] ,{||.T.}, {||.F.}, {}, .F.)	//Centro de Custo Credito
oStruFO2:AddField(OemToAnsi(STR0112),OemToAnsi(STR0112), "FO2_CTDEBITO" ,"C", aTamCTDeb[1] , aTamCTDeb[2]  ,{||.T.}, {||.F.}, {}, .F.)	//Conta Contabil Debito
oStruFO2:AddField(OemToAnsi(STR0113),OemToAnsi(STR0113), "FO2_CTCREDITO","C", aTamCTCred[1], aTamCTCred[2] ,{||.T.}, {||.F.}, {}, .F.)	//Conta Contabil Credito
oStruFO2:AddField(OemToAnsi(STR0114),OemToAnsi(STR0114), "FO2_ITDEBITO" ,"C", aTamITDeb[1] , aTamITDeb[2]  ,{||.T.}, {||.F.}, {}, .F.)	//Item Contabil Debito
oStruFO2:AddField(OemToAnsi(STR0115),OemToAnsi(STR0115), "FO2_ITCREDITO","C", aTamITCred[1], aTamITCred[2] ,{||.T.}, {||.F.}, {}, .F.)	//Item Contabil Credito
oStruFO2:AddField(OemToAnsi(STR0116),OemToAnsi(STR0116), "FO2_CLDEBITO" ,"C", aTamClDeb[1] , aTamClDeb[2]  ,{||.T.}, {||.F.}, {}, .F.)	//Classe de Valor Debito
oStruFO2:AddField(OemToAnsi(STR0117),OemToAnsi(STR0117), "FO2_CLCREDITO","C", aTamClCred[1], aTamClCred[2] ,{||.T.}, {||.F.}, {}, .F.)	//Classe de Valor Credito
oStruFO2:AddField(OemToAnsi(STR0118),OemToAnsi(STR0118), "FO2_REGACAD"  ,"C", aTamRegAca[1], aTamRegAca[2] ,{||.T.}, {||.F.}, {}, .F.)	//Registro Academico
oStruFO2:AddField(OemToAnsi(STR0119),OemToAnsi(STR0119), "FO2_PERACAD"  ,"C", aTamPerAcae[1],aTamPerAcae[2],{||.T.}, {||.F.}, {}, .F.)	//Periodo Academico
oStruFO2:AddField(OemToAnsi(STR0120),OemToAnsi(STR0120), "FO2_MATAPLI"  ,"N", aTamMatApl[1] ,aTamMatApl[2] ,{||.T.}, {||.F.}, {}, .F.)	//Matrix Aplicada
oStruFO2:AddField(OemToAnsi(STR0121),OemToAnsi(STR0121), "FO2_IDTPROD"  ,"C", aTamItem[1]   , aTamItem[2]  ,{||.T.}, {||.F.}, {}, .F.)	//Identificador Produto
oStruFO2:AddField(OemToAnsi(STR0122),OemToAnsi(STR0122), "FO2_CLASSE"   ,"C", aTamClasse[1] , aTamClasse[2],{||.T.}, {||.F.}, {}, .F.)	//Classe 


If FwIsInCallStack("F460AIncl") .OR. FwIsInCallStack("F460AltSim") .Or. ( FwIsInCallStack("TMKA271D") .And. !FwIsInCallStack("F460AEfet") ) .Or. FwIsInCallStack("TURLIQAUT")
	oStruFO0:AddField(STR0049/*'Efetiva Liquidação?'*/, STR0050/*"Precisa efetivar a Liquidação?"*/, 'FO0_EFETIVA', 'C', 1, 0, , , {'1='+STR0047/*Sim*/, '2='+STR0048/*Não*/}, .F., FWBuildFeature( STRUCT_FEATURE_INIPAD, '2' ), .F., .F., .T., , )//'2='+STR0048
EndIf

oStruFO0:AddTrigger("FO0_CLIENT", "FO0_RAZAO", { || .T.}, { |oModel| F460AGatCli()})
oStruFO0:AddTrigger("FO0_LOJA"  , "FO0_RAZAO", { || .T.}, { |oModel| F460AGatCli()})

oModel:AddFields("MASTERFO0", /*cOwner*/, oStruFO0, /*bPreVld*/, /*bPosVld*/, /*bLoad*/)

If FwIsInCallStack("FINA460")
	oModel:SetDescription(OemToAnsi(STR0059)) // "Liquidação a Receber"
Else
	oModel:SetDescription(OemToAnsi(STR0014)) // "Simulação de Liquidação a Receber"
EndIf

oModel:AddGrid("TITSELFO1", "MASTERFO0", oStruFO1, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bLinePost*/, /*bLoad*/ )
oModel:AddGrid("TITGERFO2", "MASTERFO0", oStruFO2, { |oModel, nLine, cAction,cField| FO2LINPRE(oModel,nLine,cAction,cField) }/*bLinePre*/, /*bLinePost*/ , /*bPre*/, /*{ |oModel| F460LinOk() } bLinePost*/, /*bLoad*/ )

Aadd(aFO1Rel,{"FO1_FILIAL","xFilial('FO1')"})
Aadd(aFO1Rel,{"FO1_PROCES","FO0_PROCES"})
Aadd(aFO1Rel,{"FO1_VERSAO","FO0_VERSAO"})
oModel:SetRelation("TITSELFO1", aFO1Rel, FO1->(IndexKey(1)))

Aadd(aFO2Rel,{"FO2_FILIAL","xFilial('FO2')"})
Aadd(aFO2Rel,{"FO2_PROCES","FO0_PROCES"})
Aadd(aFO2Rel,{"FO2_VERSAO","FO0_VERSAO"})
oModel:SetRelation("TITGERFO2", aFO2Rel, FO2->(IndexKey(2)))

If !FwIsInCallStack("F460ABlqCan") .AND. !FwIsInCallStack("F460VerSim")

	For nX := 1 To Len(aAuxFO0)
	
		cCposBloc := "FO0_PROCES|FO0_VERSAO|FO0_RAZAO|FO0_NUMLIQ|FO0_DATA|FO0_CLIENT|FO0_LOJA|FO0_NATURE|FO0_STATUS|FO0_MOEDA|FO0_VLRNEG|FO0_VLRLIQ"

		If lCmC7
			cCposBloc += "FO0_TXJRG|FO0_COND|FO0_TIPO"
			
		Endif
			
		If aAuxFO0[nX][3] $ cCposBloc
			oStruFO0:SetProperty( aAuxFO0[nX][3] , MODEL_FIELD_WHEN, {||.F.})
		Else
			oStruFO0:SetProperty( aAuxFO0[nX][3] , MODEL_FIELD_WHEN, {||.T.})			
		Endif
		
		oStruFO0:SetProperty( "FO0_DTVALI" 	, MODEL_FIELD_VALID, {|| A460VldData() } )
		oStruFO0:SetProperty( "FO0_TIPO"   	, MODEL_FIELD_VALID, {|| FA460TIPO("1")  } )
	Next nX
	
	For nX := 1 To Len(aAuxFO1)
		If aAuxFO1[nX][3] $ "FO1_MARK|FO1_TXJUR|FO1_TXMUL|FO1_DESCON|FO1_TXMOED"		
			oStruFO1:SetProperty( aAuxFO1[nX][3] , MODEL_FIELD_WHEN, {||.T.})
			If aAuxFO1[nX][3] $ "FO1_DESCON|FO1_TXMOED"
				If 	aAuxFO1[nX][3] == "FO1_TXMOED"
					oStruFO1:SetProperty("FO1_TXMOED"    , MODEL_FIELD_WHEN, {|oModel,cField,xValue,nLine,xOldValue| F460TxMoed(oModel,cField,xValue,nLine,xOldValue)})
					oStruFO1:SetProperty("FO1_TXMOED"    , MODEL_FIELD_VALID,{|oModel,cField,xValue,nLine,xOldValue| F460AtMoed(oModel,cField,xValue,nLine,xOldValue)})
				Else
					oStruFO1:SetProperty( "FO1_DESCON"	, MODEL_FIELD_VALID , {|oModel,cField,xValue,nLine,xOldValue| F460Desco(oModel,cField, xValue,nLine,xOldValue)})
				EndIf
			EndIf
		ElseIf aAuxFO1[nX][3] $ "FO1_VLJUR|FO1_VLMUL"
			oStruFO1:SetProperty( aAuxFO1[nX][3] , MODEL_FIELD_WHEN, {|oModelFO1| oModelFO1:GetValue("FO1_VENCRE") < dDataBase})
		Else
			oStruFO1:SetProperty( aAuxFO1[nX][3] , MODEL_FIELD_WHEN, {||.F.})
		EndIf
	Next nX			
	If FwIsInCallStack("A460Liquid") .OR. FwIsInCallStack("F460AIncl") .Or. FwIsInCallStack("TMKA271D") .or. FwIsInCallStack("F460ALTSIM")
		For nX := 1 To Len(aAuxFO2)
			oStruFO2:SetProperty( aAuxFO2[nX][3] , MODEL_FIELD_OBRIGAT, .F.)
			
			If ( AllTrim(aAuxFO2[nX][3])) == Alltrim("FO2_NUMCH")  .and. !lGeraSEF
				oStruFO2:SetProperty( aAuxFO2[nX][3] ,  MODEL_FIELD_WHEN, {|| .F. })
			EndIf	

		Next nX
			
		oStruFO2:SetProperty( "FO2_VENCTO" 	, MODEL_FIELD_VALID, {|| a460DataOK() } )
		oStruFO2:SetProperty( "FO2_TIPO"	, MODEL_FIELD_VALID, {|| FA460TIPO("2")  } )
		oStruFO2:SetProperty( "FO2_PREFIX"	, MODEL_FIELD_VALID, {|| a460PreNum("1") } )
		oStruFO2:SetProperty( "FO2_PARCEL" 	, MODEL_FIELD_VALID, {|| a460VldParc()} )
		oStruFO2:SetProperty( "FO2_CONTA" 	, MODEL_FIELD_VALID, {|| a460CtaChq() } )
		oStruFO2:SetProperty( "FO2_EMITEN" 	, MODEL_FIELD_VALID, {|| a460Emit()   } )
		oStruFO2:SetProperty( "FO2_NUMCH" 	, MODEL_FIELD_VALID, {|| a460Cheque() } )
		oStruFO2:SetProperty( "FO2_VALOR"   , MODEL_FIELD_VALID, {|oModel,cField,xValue,nLine,xOldValue| F460Valor(oModel,cField, xValue,nLine,xOldValue) } )
		oStruFO2:SetProperty( "FO2_ACRESC" 	, MODEL_FIELD_VALID, {|oModel,cField,xValue,nLine,xOldValue| F460AcrDcr(oModel,cField, xValue,nLine,xOldValue) } )
		oStruFO2:SetProperty( "FO2_DECRES" 	, MODEL_FIELD_VALID, {|oModel,cField,xValue,nLine,xOldValue| F460AcrDcr(oModel,cField, xValue,nLine,xOldValue) } )
		oStruFO2:SetProperty( "FO2_TOTAL"	, MODEL_FIELD_WHEN , {||.F.})
		oStruFO2:SetProperty( "FO2_TXJUR"	, MODEL_FIELD_INIT , {|oModel,cField,xValue,nLine,xOldValue| F460TxJur(oModel,cField, xValue,nLine,xOldValue) } )
		
		If lCMC7
		//	oStruFO2:SetProperty( "FO2_VALOR"	, MODEL_FIELD_WHEN , {||.F.})
			oStruFO2:SetProperty( "FO2_TXJUR"	, MODEL_FIELD_WHEN , {||.F.})
		Endif
		
	EndIf
	
Else

	oModel:lModify := .T.
	For nX := 1 To Len(aAuxFO0)
		oStruFO0:SetProperty( aAuxFO0[nX][3] , MODEL_FIELD_WHEN, {||.F.})
	Next nX
	
	For nX := 1 To Len(aAuxFO1)
		oStruFO1:SetProperty( aAuxFO1[nX][3] , MODEL_FIELD_WHEN, {||.F.})
	Next nX
	
	For nX := 1 To Len(aAuxFO2)
		oStruFO2:SetProperty( aAuxFO2[nX][3] , MODEL_FIELD_WHEN, {||.F.})
	Next nX
		
EndIf

If FwIsInCallStack("TMKA271D")

	oStruFO0:SetProperty( "FO0_TIPO"	, MODEL_FIELD_INIT , {|| SuperGetMv("MV_TMKTRTR",.F.,"BOL"	) } )
	oStruFO0:SetProperty( "FO0_TIPO"	, MODEL_FIELD_WHEN , {||.F.} )
	
	oStruFO0:SetProperty( "FO0_NATURE"	, MODEL_FIELD_INIT , {|| SuperGetMv("MV_TMKNTCB",.F.,""		) } )
	oStruFO0:SetProperty( "FO0_NATURE"	, MODEL_FIELD_WHEN , {||.F.} )
	
	If FindFunction("TkVldCndPG")
		oStruFO0:SetProperty( "FO0_COND"	, MODEL_FIELD_VALID , {|| TkVldCndPG( oModel:GetModel("MASTERFO0"):GetValue("FO0_COND") ) } )
	EndIf

	oStruFO1:SetProperty( "FO1_DESJUR"	, MODEL_FIELD_WHEN , {|| .T. } )	
	oStruFO1:SetProperty( "FO1_DESJUR"	, MODEL_FIELD_VALID , {|| TkVldCamp("DESJUR", oModel:GetModel("TITSELFO1"):GetValue("FO1_DESJUR"), oModel:GetModel("TITSELFO1"):GetValue("FO1_SALDO"), oModel ) } )
	oStruFO1:SetProperty( "FO1_DESCON"	, MODEL_FIELD_VALID , {|| TkVldCamp("DESCON", oModel:GetModel("TITSELFO1"):GetValue("FO1_DESCON"), oModel:GetModel("TITSELFO1"):GetValue("FO1_SALDO"), oModel  ) } )	
		
	oStruFO2:SetProperty( "FO2_PREFIX"	, MODEL_FIELD_INIT,FwBuildFeature( STRUCT_FEATURE_INIPAD,'SuperGetMv("MV_TMKPRTR",.F.,"REN")' ) )
	oStruFO2:SetProperty( "FO2_PREFIX"	, MODEL_FIELD_WHEN , {|| .F. } )
	
	oStruFO2:SetProperty( "FO2_PARCEL" 	, MODEL_FIELD_VALID, {||.T.})
	oStruFO2:SetProperty( "FO2_VLJUR"	, MODEL_FIELD_WHEN , {||.T.})
	oStruFO2:SetProperty( "FO2_TOTAL"	, MODEL_FIELD_WHEN , {||.T.})
	
EndIf

oStruFO2:SetProperty("FO2_BANCO",MODEL_FIELD_VALID,{||.T.})
oStruFO2:SetProperty( "FO2_TIPO" , MODEL_FIELD_OBRIGAT, .F.)
oStruFO0:SetProperty( "FO0_TIPO" , MODEL_FIELD_OBRIGAT, .F.)	
//Caso seja uma operação de bloqueio, desbloqueio, cancelamento ou efetivação de simulação de liquidação, nao permito a inclusão e deleção de linhas.
If _nOper == OPER_BLOQUEAR .OR. _nOper == OPER_DESBLOQUEAR .OR. _nOper == OPER_CANCELAR .OR. _nOper == OPER_EFETIVAR .OR. _nOper == OPER_ALTERA .OR.;
	_nOper == OPER_VISUALIZAR //.OR. lCMC7
	oModel:GetModel( 'TITSELFO1' ):SetNoInsertLine( .T. )
	oModel:GetModel( 'TITSELFO1' ):SetNoDeleteLine( .T. )
	If _nOper != OPER_ALTERA
		oModel:GetModel( 'TITGERFO2' ):SetNoInsertLine( .T. )
		oModel:GetModel( 'TITGERFO2' ):SetNoDeleteLine( .T. )
	Endif
Endif

If FwIsInCallStack("TMKA271D")
	oModel:GetModel( 'TITGERFO2' ):SetNoInsertLine( .F. )
	oModel:GetModel( 'TITGERFO2' ):SetNoDeleteLine( .F. )
Endif

oModel:GetModel('TITSELFO1'):SetMaxLine(9990)

oModel:SetActivate( {|oModel| FA460LOAD(oModel) } )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Função responsavel pela View da rotina de simulação de liquidação a receber

@author lucas.oliveira
@since 13/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Static Function ViewDef()

Local oModel	:= FWLoadModel("FINA460A")
Local oView		:= FWFormView():New()
Local oStruFO0	:= FWFormStruct(2,"FO0")
Local oStruFO1	:= F460CpoFO1(2)

Local oStruFO2	:= FWFormStruct(2,"FO2")
Local aAuxFO0	:= aClone(oStruFO0:GetFields())
Local aAuxFO1	:= aClone(oStruFO1:GetFields())
Local aAuxFO2	:= aClone(oStruFO2:GetFields())

Local nTimeOut  := Int(SuperGetMv("MV_FATOUT",.F.,900)*1000) 	//Estabelece 15 minutos para que o usuarios selecione - 
Local nTimeMsg  := Int(SuperGetMv("MV_MSGTIME",.F.,120)*1000) 	//Estabelece 02 minutos para exibir a mensagem para o usuário

Local nX		:= 0

oStruFO0:SetProperty( 'FO0_DATA'	, MVC_VIEW_ORDEM,	'05')
oStruFO0:SetProperty( 'FO0_DTVALI'	, MVC_VIEW_ORDEM,	'06')
oStruFO0:SetProperty( 'FO0_STATUS'	, MVC_VIEW_ORDEM,	'07')
oStruFO0:SetProperty( 'FO0_CLIENT'	, MVC_VIEW_ORDEM,	'08')
oStruFO0:SetProperty( 'FO0_LOJA'	, MVC_VIEW_ORDEM,	'09')
oStruFO0:SetProperty( 'FO0_NUMLIQ'	, MVC_VIEW_ORDEM,	'11')
oStruFO0:SetProperty( 'FO0_COND'	, MVC_VIEW_ORDEM,	'12')
oStruFO0:SetProperty( 'FO0_NATURE'	, MVC_VIEW_ORDEM,	'13')
oStruFO0:SetProperty( 'FO0_TXJUR'	, MVC_VIEW_ORDEM,	'14')
oStruFO0:SetProperty( 'FO0_TXMUL'	, MVC_VIEW_ORDEM,	'15')
oStruFO0:SetProperty( 'FO0_TXJRG'	, MVC_VIEW_ORDEM,	'16')
oStruFO0:SetProperty( 'FO0_TIPO'	, MVC_VIEW_ORDEM,	'17')

oStruFO0:AddField(	"FO0_RAZAO", "10", OemToAnsi(STR0015), OemToAnsi(STR0015), {}, "G", "@!")//"Razão social"

oStruFO0:AddField(	"FO0_VLRLIQ", "18", STR0102, STR0102, {}, "N", PesqPict("FO2","FO2_VALOR") )		//""Valor Total a Liquidar"
oStruFO0:AddField(	"FO0_VLRNEG", "19", STR0103, STR0103, {}, "N", PesqPict("FO2","FO2_VALOR") )		//"Valor Total Negociado"

If FwIsInCallStack("F460AIncl") .OR. FwIsInCallStack("F460AltSim") .Or. ( FwIsInCallStack("TMKA271D") .And. !FwIsInCallStack("F460AEfet") )
	oStruFO0:AddField( 'FO0_EFETIVA', '04', STR0049, STR0050, {	STR0051/*"Para efetivar esta simulação, selecione a "*/, STR0052/*"opção 'Sim' e clique em salvar para que"*/, STR0053 /*" o sistema realize a efetivação."*/}, 'Combo' ,,,,,,,{'1='+STR0047, '2='+STR0048},,'2='+STR0048,.T.,, )
EndIf

oStruFO2:AddField(	"FO2_VLPARC", "12", STR0088, STR0088, {}, "N", PesqPict("FO2","FO2_VALOR") )		//"Vlr. Parc. Gerar"


oStruFO2:SetProperty( 'FO2_PREFIX'	, MVC_VIEW_ORDEM,	'04')
oStruFO2:SetProperty( 'FO2_NUM'		, MVC_VIEW_ORDEM,	'05')
oStruFO2:SetProperty( 'FO2_PARCEL'	, MVC_VIEW_ORDEM,	'06')
oStruFO2:SetProperty( 'FO2_TIPO'	, MVC_VIEW_ORDEM,	'07')
oStruFO2:SetProperty( 'FO2_VALOR'	, MVC_VIEW_ORDEM,	'08')
oStruFO2:SetProperty( 'FO2_TXJUR'	, MVC_VIEW_ORDEM,	'09')
oStruFO2:SetProperty( 'FO2_VLJUR'	, MVC_VIEW_ORDEM,	'11')
oStruFO2:SetProperty( 'FO2_VLPARC'	, MVC_VIEW_ORDEM,	'12')
oStruFO2:SetProperty( 'FO2_ACRESC'	, MVC_VIEW_ORDEM,	'13')
oStruFO2:SetProperty( 'FO2_DECRES'	, MVC_VIEW_ORDEM,	'14')
oStruFO2:SetProperty( 'FO2_TOTAL'	, MVC_VIEW_ORDEM,	'15')
oStruFO2:SetProperty( 'FO2_BANCO'	, MVC_VIEW_ORDEM,	'16')
oStruFO2:SetProperty( 'FO2_AGENCI'	, MVC_VIEW_ORDEM,	'17')
oStruFO2:SetProperty( 'FO2_CONTA'	, MVC_VIEW_ORDEM,	'18')
oStruFO2:SetProperty( 'FO2_NUMCH'	, MVC_VIEW_ORDEM,	'19')
oStruFO2:SetProperty( 'FO2_EMITEN'	, MVC_VIEW_ORDEM,	'20')

oStruFO2:SetProperty( 'FO2_PARCEL'	, MVC_VIEW_PICT,	'@!')

oView:SetModel(oModel)

oView:AddField("VIEW_FO0", oStruFO0, "MASTERFO0")
oView:AddGrid("VIEW_FO1", oStruFO1, "TITSELFO1")
oView:SetNoInsertLine("VIEW_FO1")
oView:SetNoDeleteLine("VIEW_FO1")

oView:AddGrid("VIEW_FO2",	oStruFO2, "TITGERFO2")

oView:CreateHorizontalBox("BOXFO0", 30)
oView:CreateHorizontalBox("BOXFO1", 35)
oView:CreateHorizontalBox("BOXFO2", 35)

oView:SetOwnerView("VIEW_FO0", "BOXFO0")
oView:SetOwnerView("VIEW_FO1", "BOXFO1")
oView:SetOwnerView("VIEW_FO2", "BOXFO2")


oView:AddOtherObject("btnMarcaDesm", {|oPanel,oView| F460Botao(oPanel,oView,oModel)})
oView:SetOwnerView("btnMarcaDesm",'BOXFO1')



oView:SetViewProperty("VIEW_FO1", "GRIDFILTER", {.T.}) 

If _nOper == OPER_LIQUIDAR
	oView:EnableTitleView("VIEW_FO0", OemToAnsi( STR0059 ))//"Liquidação a Receber"
ElseIf _nOper == OPER_RELIQUIDAR
	oView:EnableTitleView("VIEW_FO0", OemToAnsi( STR0060 ))//"Reliquidação a Receber"
EndIf

oView:EnableTitleView("VIEW_FO1", OemToAnsi(STR0016)) // "Títulos Selecionados"
oView:EnableTitleView("VIEW_FO2", OemToAnsi(STR0017)) // "Títulos Gerados"

For nX := 1 To Len(aAuxFO0)
	If aAuxFO0[nX][1] $ "FO0_BKPSTT|FO0_ORIGEM|FO0_CODLIG|"
		oStruFO0:RemoveField( aAuxFO0[nX][1] )
	EndIf
Next nX

For nX := 1 To Len(aAuxFO1)
	If !FwIsInCallStack("TMKA271D")
		If aAuxFO1[nX][1] $ "FO1_FILIAL|FO1_PROCES|FO1_VERSAO|FO1_IDDOC|FO1_DESJUR"
			oStruFO1:RemoveField( aAuxFO1[nX][1] )
		EndIf
	Else
		If aAuxFO1[nX][1] $ "FO1_FILIAL|FO1_PROCES|FO1_VERSAO|FO1_IDDOC"
			oStruFO1:RemoveField( aAuxFO1[nX][1] )
		EndIf	
	EndIf
Next nX

For nX := 1 To Len(aAuxFO2)
	If aAuxFO2[nX][1] $ "FO2_PROCES|FO2_VERSAO|FO2_IDSIM|"
		oStruFO2:RemoveField( aAuxFO2[nX][1] )
	EndIf
Next nX

oView:SetFieldAction("FO0_COND", {|oModel| F460TitGer(oModel, "FO0_COND" )} )
oView:SetFieldAction("FO0_TXJUR",{|oModel| F460JurMul(oModel, "FO0_TXJUR" )} )
oView:SetFieldAction("FO0_TXMUL",{|oModel| F460JurMul(oModel, "FO0_TXMUL" )} )
oView:SetFieldAction("FO0_TXJRG",{|oModel| F460JurMul(oModel, "FO0_TXJRG" )} )

oView:SetFieldAction("FO1_MARK", {|oModel| F460TitGer(oModel, "FO1_MARK" )} )
oView:SetFieldAction("FO1_TXJUR",{|oModel| F460JurMul(oModel, "FO1_TXJUR" )} )
oView:SetFieldAction("FO1_TXMUL",{|oModel| F460JurMul(oModel, "FO1_TXMUL" )} )
oView:SetFieldAction("FO1_VLMUL",{|oModel| F460JurMul(oModel, "FO1_VLMUL" )} )
oView:SetFieldAction("FO1_VLJUR",{|oModel| F460JurMul(oModel, "FO1_VLJUR" )} )
oView:SetFieldAction("FO1_VLDIA",{|oModel| F460JurMul(oModel, "FO1_VLDIA" )} )
oView:SetFieldAction("FO1_DESCON",{|oModel| F460JurMul(oModel, "FO1_DESCON" )} )

oView:SetFieldAction("FO2_TXJUR",{|oModel| F460JurMul(oModel,"FO2_TXJUR")})
oView:SetFieldAction("FO2_VLJUR",{|oModel| F460JurMul(oModel,"FO2_VLJUR")})
oView:SetFieldAction("FO2_VENCTO",{|oModel| F460JurMul(oModel,"FO2_VENCTO")})

//Caso seja uma operação de bloqueio, desbloqueio, cancelamento ou efetivação de simulação de liquidação, nao permito a inclusão e deleção de linhas.
If _nOper == OPER_BLOQUEAR .OR. _nOper == OPER_DESBLOQUEAR .OR. _nOper == OPER_CANCELAR .OR. _nOper == OPER_EFETIVAR
	oView:SetOnlyView("VIEW_FO0")
	oView:SetOnlyView("VIEW_FO1")
	oView:SetOnlyView("VIEW_FO2")
	oView:SetNoInsertLine("VIEW_FO2")
	oView:SetNoDeleteLine("VIEW_FO2")
EndIf

oView:SetTimer( nTimeMsg, { || F460ATime() } )

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} F460AGatCli()
Gatilho disparado dos campos FO0_CLINET E FO0_LOJA

@author lucas.oliveira
@since 14/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function F460AGatCli()

Local oModel	:= FWModelActive()
Local oSubFO0	:= oModel:GetModel("MASTERFO0")
Local cCliente	:= oSubFO0:GetValue("FO0_CLIENT","A1_COD")
Local cLoja		:= oSubFO0:GetValue("FO0_LOJA","A1_LOJA")
Local cNome		:= ""

cLoja := IIF(Empty(cLoja),"",cLoja)
cNome := Posicione("SA1",1,xFilial("SA1")+cCliente+cLoja,'A1_NOME')

Return cNome

//-------------------------------------------------------------------
/*/{Protheus.doc} F460AEfet()
Efetiva uma simulação de liquidação a receber.

@author lucas.oliveira
@since 14/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function F460AEfet()

Local lRet  			:= .T.
Local nOperation		:= 0
Local cPrograma		:= ""
Local cTitulo			:= ""
Local oModelLiq		:= NIL
Local cQuery 			:= ""
Local aEnableButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,OemToAnsi(STR0031)},{.T.,OemToAnsi(STR0032)},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} //"Confirmar"###"Cancelar"

Private nIDAPLIC 		:= 0				//Integracao Protheus x RM Classis
Private cTurma	 	:= ""
Private cNumRA		:= ""

If Type("lRecalcula")=="U"
	PRIVATE lRecalcula := .F.
EndIf


If FO0->FO0_STATUS == "1" .AND. FO0->FO0_DTVALI >= dDataBase		/* nao permite bloqueio de simulações nestes Status. */
	_nOper			:= OPER_EFETIVAR
	oModelLiq 		:= FWLoadModel("FINA460A")//Carrega estrutura do model
	oModelLiq:SetOperation( MODEL_OPERATION_UPDATE ) //Define operação de inclusao
	oModelLiq:Activate()//Ativa o model

	If F460ARec(oModelLiq) //Recalculo Realizado. 
		_lUserButton	:= .T.
	    cTitulo 		:= STR0058 //"Efetivar Liquidação"
	    cPrograma		:= "FINA460A"
	    nOperation		:= MODEL_OPERATION_UPDATE
	    bCancel			:= { |oModelLiq| F460NoAlt(oModelLiq)}
		nRet 			:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } , /*bOk*/ , /*nPercReducao*/, aEnableButtons, bCancel , /*cOperatId*/, /*cToolBar*/,oModelLiq )
		_lUserButton	:= .F.
	EndIf
Else
	If FO0->FO0_STATUS != "1"
		Help(" ",1,"F460AEFET",, STR0057, 1, 0) 	// "Não é possível liquidar um processo que esteja Bloqueado, Cancelado, Gerado ou Encerrado."
	ElseIf FO0->FO0_DTVALI < dDataBase
		Help(" ",1,"F460AEFETV",, STR0098, 1, 0)	//"Não é possível liquidar um processo com data de validade anterior a data base do sistema"
	Endif
	lRet := .F.
EndIf

Return

//-------------------------------------------------------------------
/* {Protheus.doc} F460CpoFO1

Função criar um campo virtual para montagem da grid de seleção dos títulos

@author	Pâmela Bernardo
@since	15/10/2015
@Version	V12.1.8
@Project P12
@aparam  nTipo, indica se é 1 = model ou 2 = view 
@Return	oStruFO1 Estrutura de campos da tabela FO1		
*/
//-------------------------------------------------------------------

Static Function F460CpoFO1(nTipo) 
	Local oStruFO1 := FWFormStruct(nTipo,"FO1")
	Local lMostraMark	:= (FwIsInCallStack("F460AIncl") .Or. FwIsInCallStack("A460Liquid") .Or. FwIsInCallStack("TMKA271D"))
	
	
	Default nTipo := 1 

	If nTipo == 1
		
		oStruFO1:AddField( ""					,"","FO1_MARK"		,"L", 1						,0,,,,.F.,,,,.T.)
		oStruFO1:AddField(OemToAnsi(STR0018)	,"","FO1_PREFIX"	,"C",TamSX3("E1_PREFIXO")[1],0,,,,.F.,,,,.T.)//"Prefixo"
		oStruFO1:AddField(OemToAnsi(STR0019)	,"","FO1_NUM"		,"C",TamSX3("E1_NUM")[1]	,0,,,,.F.,,,,.T.)//"Número"
		oStruFO1:AddField(OemToAnsi(STR0020)	,"","FO1_PARCEL"	,"C",TamSX3("E1_PARCELA")[1],0,,,,.F.,,,,.T.)//"Parcela"
		oStruFO1:AddField(OemToAnsi(STR0021)	,"","FO1_TIPO"		,"C",TamSX3("E1_TIPO")[1]	,0,,,,.F.,,,,.T.)//"Tipo"
		oStruFO1:AddField(OemToAnsi(STR0022)	,"","FO1_NATURE"	,"C",TamSX3("E1_NATUREZ")[1],0,,,,.F.,,,,.T.)//"Natureza"
		oStruFO1:AddField(OemToAnsi(STR0023)	,"","FO1_CLIENT"	,"C",TamSX3("E1_CLIENTE")[1],0,,,,.F.,,,,.T.)//"Cliente"
		oStruFO1:AddField(OemToAnsi(STR0024)	,"","FO1_LOJA"		,"C",TamSX3("E1_LOJA")[1]	,0,,,,.F.,,,,.T.)//"Loja"
		oStruFO1:AddField(OemToAnsi(STR0025)	,"","FO1_EMIS"		,"D",TamSX3("E1_EMISSAO")[1],0,,,,.F.,,,,.T.)//"Emissão"
		oStruFO1:AddField(OemToAnsi(STR0026)	,"","FO1_VENCTO"	,"D",TamSX3("E1_VENCTO")[1]	,0,,,,.F.,,,,.T.)//"Vencimento"
		oStruFO1:AddField(OemToAnsi(STR0097)	,"","FO1_VENCRE"	,"D",TamSX3("E1_VENCREA")[1],0,,,,.F.,,,,.T.)//"Vencimento Real"
		oStruFO1:AddField(OemToAnsi(STR0027)	,"","FO1_BAIXA"		,"D",TamSX3("E1_BAIXA")[1]	,0,,,,.F.,,,,.T.)//"Ult Baixa"
		oStruFO1:AddField(OemToAnsi(STR0028)	,"","FO1_VLBAIX"	,"N",TamSX3("E1_VALOR")[1]	,2,,,,.F.,,,,.T.)//"Valor de baixa"
		oStruFO1:AddField(OemToAnsi(STR0029)	,"","FO1_VALCVT"	,"N",TamSX3("E1_VALOR")[1]	,2,,,,.F.,,,,.T.)//"Vlr Convertido"
		oStruFO1:AddField(OemToAnsi(STR0030)	,"","FO1_HIST"		,"C",TamSX3("E1_HIST")[1]	,0,,,,.F.,,,,.T.)//"Histórico"
			
	Else 
		If lMostraMark
			oStruFO1:AddField("FO1_MARK"	, "01",""					,"",{},"L",""		)
		Endif
		oStruFO1:AddField("FO1_PREFIX"	, "03",OemToAnsi(STR0018)		,"",{},"C","@!"	)
		oStruFO1:AddField("FO1_NUM"		, "04",OemToAnsi(STR0019)		,"",{},"C","@!"	)
		oStruFO1:AddField("FO1_PARCEL"	, "05",OemToAnsi(STR0020)		,"",{},"C","@!"	)
		oStruFO1:AddField("FO1_TIPO"	, "06",OemToAnsi(STR0021)		,"",{},"C","@!"	)
		oStruFO1:AddField("FO1_NATURE"	, "07",OemToAnsi(STR0022)		,"",{},"C","@!"	)
		oStruFO1:AddField("FO1_CLIENT"	, "08",OemToAnsi(STR0023)		,"",{},"C","@!"	)
		oStruFO1:AddField("FO1_LOJA"	, "09",OemToAnsi(STR0024)		,"",{},"C","@!"	)
		oStruFO1:AddField("FO1_EMIS"	, "10",OemToAnsi(STR0025)		,"",{},"D",""	)
		oStruFO1:AddField("FO1_VENCTO"	, "11",OemToAnsi(STR0026)		,"",{},"D",""	)
		oStruFO1:AddField("FO1_VENCRE"	, "12",OemToAnsi(STR0097)		,"",{},"D",""	)
		oStruFO1:AddField("FO1_BAIXA"	, "16",OemToAnsi(STR0027)		,"",{},"D",""	)
		oStruFO1:AddField("FO1_VLBAIX"	, "17",OemToAnsi(STR0028)		,"",{},"N",PesqPict("SE1", "E1_VALOR"))
		oStruFO1:AddField("FO1_VALCVT"	, "18",OemToAnsi(STR0029)		,"",{},"N",PesqPict("SE1", "E1_VALOR"))
		oStruFO1:AddField("FO1_HIST"	, "30",OemToAnsi(STR0030)		,"",{},"C","@!"	)
		
		oStruFO1:SetProperty( 'FO1_FILORI'	, MVC_VIEW_ORDEM,	'02')
		oStruFO1:SetProperty( 'FO1_MOEDA'	, MVC_VIEW_ORDEM,	'13')
		oStruFO1:SetProperty( 'FO1_TXMOED'	, MVC_VIEW_ORDEM,	'14')
		oStruFO1:SetProperty( 'FO1_SALDO'	, MVC_VIEW_ORDEM,	'15')
		oStruFO1:SetProperty( 'FO1_TXJUR'	, MVC_VIEW_ORDEM,	'19')
		oStruFO1:SetProperty( 'FO1_VLDIA'	, MVC_VIEW_ORDEM,	'20')
		oStruFO1:SetProperty( 'FO1_VLJUR'	, MVC_VIEW_ORDEM,	'21')
		oStruFO1:SetProperty( 'FO1_TXMUL'	, MVC_VIEW_ORDEM,	'22')
		oStruFO1:SetProperty( 'FO1_VLMUL'	, MVC_VIEW_ORDEM,	'23')
		oStruFO1:SetProperty( 'FO1_DESCON'	, MVC_VIEW_ORDEM,	'24')
		If FwIsInCallStack("TMKA271D")
			oStruFO1:SetProperty( 'FO1_DESJUR'	, MVC_VIEW_ORDEM,	'25')				
		EndIf
		oStruFO1:SetProperty( 'FO1_VLABT'	, MVC_VIEW_ORDEM,	'26')
		oStruFO1:SetProperty( 'FO1_ACRESC'	, MVC_VIEW_ORDEM,	'27')
		oStruFO1:SetProperty( 'FO1_DECRES'	, MVC_VIEW_ORDEM,	'28')
		oStruFO1:SetProperty( 'FO1_TOTAL'	, MVC_VIEW_ORDEM,	'29')
		
	Endif
 Return oStruFO1
 
//-------------------------------------------------------------------
/*/{Protheus.doc} F460ABlqCan()
Rotina que permite realizar o bloqueio, desbloqueio e cancelamento de uma simulação.

@author Diego Santos
@since 15/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460ABlqCan(nTipo, cFilLiq, cLiqCan )

Local aArea 		:= GetArea()

Local lRet  		:= .T.
Local nOperation	:= 0

Local cPrograma		:= ""
Local cTitulo		:= ""

Local cQuery 		:= ""
Local cAliasCanc
Local aEnableButtons := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,OemToAnsi(STR0031)},{.T.,OemToAnsi(STR0032)},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} //"Confirmar"###"Cancelar"
	
DEFAULT nTipo 	:= 0
DEFAULT cFilLiq	:= ""
DEFAULT cLiqCan	:= ""

If nTipo == 1 //Bloqueio

	If FO0->FO0_STATUS $ '2|3|4|5'		/* nao permite bloqueio de simulações nestes Status. */
		Help(" ",1,"F460ABLQ",, OemToAnsi(STR0033) ,1,0) // "Não é possível o bloqueio de simulações Bloqueadas, Canceladas, Geradas ou Encerradas."
		lRet := .F.
	Else
		_nOper			:= OPER_BLOQUEAR
	    cTitulo	 		:= OemToAnsi(STR0034) //"Bloqueio de Simulação"
	    cPrograma		:= "FINA460A"
	    nOperation		:= MODEL_OPERATION_UPDATE
	    __lUserButton	:= .T.
	   	bCancel      	:=  { |oModel| F460NoAlt(oModel)}	
		nRet 			:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } , /*bOk*/ , /*nPercReducao*/, aEnableButtons, bCancel )	
		_lUserButton := .F.	
	EndIf
	
ElseIf nTipo == 2 //Desbloqueio

	If FO0->FO0_STATUS != '2'	
		Help(" ",1,"F460ABLQ",, OemToAnsi(STR0035) ,1,0) // "Não é possível o desbloqueio de simulações Vigentes, Vencidas, Canceladas, Geradas ou Encerradas."
		lRet := .F.
	Else
		_nOper			:= OPER_DESBLOQUEAR
	    cTitulo 		:= OemToAnsi(STR0036)//"Desbloqueio de Simulação"
	    cPrograma		:= "FINA460A"
	    nOperation		:= MODEL_OPERATION_UPDATE
	    __lUserButton	:= .T.
	    bCancel      	:=  { |oModel| F460NoAlt(oModel)}
		nRet 			:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } , /*bOk*/ , /*nPercReducao*/, aEnableButtons, bCancel )
		_lUserButton := .F.
	EndIf
	
ElseIf nTipo == 3 //Cancelamento

	cQuery 		:= "SELECT * FROM "+ RetSqlName("FO0") + " FO0 "
	cQuery 		+= "WHERE "
	cQuery		+= "FO0.FO0_FILIAL = '"+ cFilLiq +"' AND "
	cQuery		+= "FO0.FO0_NUMLIQ = '"+ cLiqCan +"' AND "
	cQuery 		+= "FO0.D_E_L_E_T_ = ' ' AND "
	cQuery 		+= "FO0_STATUS != '3' "
	
	cQuery 		:= ChangeQuery(cQuery)
	cAliasCanc	:= GetNextAlias()
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasCanc, .F., .T.)
	
	While (cAliasCanc)->(!Eof())	
		Begin Transaction
			RecLock("FO0", .F.)
				FO0->FO0_BKPSTT := FO0->FO0_STATUS
				FO0->FO0_STATUS := "5"
			MsUnlock()
		End Transaction
		(cAliasCanc)->(DbSkip())		
	End
ElseIf nTipo == 4 //Usuário não confirmou o cancelamento das versões. 
				  //Então as versões retornam ao seu status anterior presente no campo FO0_BKPSTT.

	cQuery 		:= "SELECT * FROM "+ RetSqlName("FO0") + " FO0 "
	cQuery 		+= "WHERE "
	cQuery		+= "FO0.FO0_FILIAL = '"+ cFilLiq +"' AND "
	cQuery		+= "FO0.FO0_NUMLIQ = '"+ cLiqCan +"' AND "
	cQuery 		+= "FO0.D_E_L_E_T_ = ' ' AND "
	cQuery 		+= "FO0_STATUS != '3' "
	
	cQuery 		:= ChangeQuery(cQuery)
	cAliasCanc	:= GetNextAlias()
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAliasCanc, .F., .T.)
	Begin Transaction
	While (cAliasCanc)->(!Eof())	
			cStatus := FO0->FO0_STATUS
			RecLock("FO0", .F.)				
				FO0->FO0_STATUS := FO0->FO0_BKPSTT
				FO0->FO0_BKPSTT := cStatus
				FO0->FO0_NUMLIQ := ""				
			MsUnlock()
		(cAliasCanc)->(DbSkip())		
	End
	End Transaction
	
EndIf

RestArea(aArea)

Return
 
//-------------------------------------------------------------------
/*/{Protheus.doc} F460APosVld() //POS-VALIDACAO
Rotina que realiza a pos-validação do modelo de dados FINA460A

@author Diego Santos
@since 16/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function F460APosVld( oModel, cAliasSE1 )

Local lRet	 	:= .T.
Local nX   	 	:= 0

Local oFO0		:= Nil

oFO0	:= oModel:GetModel('MASTERFO0') 

cFO0Proc:= oFO0:GetValue("FO0_PROCES")

//Tratamento necessário pois, pela construção do model, esta validação é executada:
// - No botão salvar (pos Validação)
// - No oModel:VldData() (Commit do Model)
If !lValidou

	lRet := F460VldFO1(oModel)
	
	If lRet
		lRet := F460VldFO2(oModel)
	EndIf
	
	If lRet .And. FwIsInCallStack("TMKA271D")
		lRet := F460TmkVld(oModel)
	EndIf
	
Else
	lValidou := .F.
Endif

If lRet  .And. !lOpcAuto .And.( _nOper <> OPER_BLOQUEAR .And.  _nOper <> OPER_DESBLOQUEAR) 
 	If _nOper == OPER_EFETIVAR .OR. _nOper == OPER_LIQUIDAR .OR. _nOper == OPER_RELIQUIDAR .Or.;
	( AllTrim(oFO0:GetValue("FO0_EFETIVA")) == '1' .And. FwIsInCallStack("F460AltSim")) 
		//Se deseja cadastrar os valores acessórios na inclusão
		If mv_par07 == 1 .And. lMostraVA	
			//Exibe a pergunta se deseja cadastrar os valores acessórios para os títulos gerados
			If MsgYesNo(STR0124,STR0056) 	
				Fa460VA(.F.,oModel) 
				lMostraVA	:= .F.
			Endif	
		EndIf
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F460ACommit() //COMMIT
Rotina que realiza o commit do modelo de dados FINA460A

@author Rodrigo Pirolo
@since 16/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460ACommit( oModel )

Local cArquivo 
Local nTotal 		:= 0 
Local nHdlPrv 		:= 0
Local nCntFor		:= 0
Local nSe1Rec		:= 0
Local lHeadProva	:= .F.
Local lPadrao		:= .F.
Local cPadrao		
Local lContabiliza	:= .F.
Local lDigita		:= .T.
Local lAglutina		:= .T.
Local lf460Val		:= ExistBlock("F460VAL")
Local lf460SE1		:= ExistBlock("F460SE1")
Local lF460NUM		:= ExistBlock("F460NUM")
Local aComplem		:= {}
Local nValForte		:= 0
Local nMCusto		:= Val(SuperGetMV("MV_MCUSTO"))
Local nMvCusto		:= nMCusto
Local lF460NCC		:= ExistBlock("F460NCC")
Local lGeraNCC		:= .T.
Local lBxAbatim		:= .F.
Local nx
Local aCaixaFin		:= xCxFina()
Local i				:= 0
Local lAcreDecre	:= .F.
Local nValorTotal	:= 0     
Local nValPadrao	:= 0
Local aFlagCTB		:= {}
Local lUsaFlag		:= SuperGetMV( "MV_CTBFLAG" , .T. /*lHelp*/, .F. /*cPadrao*/)
Local aAlt 			:= {}
Local cChaveTit		:= ""
Local cChaveFK7		:= ""

//Rastreamento
Local lRastro		:= FVerRstFin()
Local aRastroOri	:= {}
Local aRastroDes	:= {}
Local nValProces	:= oModel:GetModel("MASTERFO0"):GetValue("FO0_VLRLIQ")

//Controla o Pis Cofins e Csll na baixa (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default))
Local lPccBxCr		:= FPccBxCr()
Local aPccBxCr		:= {0,0,0,0}		//Pcc aqui
Local cPccBxCr		:= ""
Local nPropPcc		:= 1
Local nPis			:= 0
Local nCofins		:= 0
Local nCsll			:= 0
Local nTotPis		:= 0
Local nTotCofins	:= 0
Local nTotCsll		:= 0
Local nTotLiq		:= 0

//Controla IRPJ na baixa
Local lIrPjBxCr		:= FIrPjBxCr()
Local aDadosIR		:= Array(3)
Local cIrBxCr		:= ""
Local nPropIR		:= 1
Local nIrrf			:= 0
Local nTotIr		:= 0   

//639.04 Base Impostos diferenciada
Local lBaseImp		:= F040BSIMP(2)
Local nTotBase		:= 0
Local nBaseImp		:= 0
Local lAtuSldNat	:= .T.
Local nTamSeq		:= TamSX3("E5_SEQ")[1]
Local cSequencia	:= StrZero(0,nTamSeq)

//Controle de abatimento
Local lTitpaiSE1	:= .T.
Local nOrdTitPai	:= 0
Local lMata460		:= .F.
Local cPeriodoLet	:= ''
Local cProdClass	:= ''
Local cTpDoc		:= ''
Local aPcc			:= {}

//Reestruturação SE5
Local oModelBxR		:= FWLoadModel("FINM010")
Local oSubFK1		//Movimentos de baixa a receber
Local oSubFK6		//Valores complementares (juros, multas, acréscimos e etc.)
Local oSubFK7		//Controle de documentos
Local lRet			:= .T.
Local cLog			:= ""
Local cCamposE5		:= ""
Local cChaveFK1		:= ""
Local cIdDoc		:= ""
Local nPipe			:= 0
//Reestruturação SE5

//Variaveis para manipulação do Modelo
Local oSubFO0		:= oModel:GetModel("MASTERFO0")
Local oSubFO1		:= oModel:GetModel("TITSELFO1")
Local oSubFO2		:= oModel:GetModel("TITGERFO2")
Local nTitBxd		:= oSubFO1:Length()

Local aFO0Fields	:= oModel:GetModel("MASTERFO0"):oFormModelStruct:GetFields()
Local aFO1Fields	:= oModel:GetModel("TITSELFO1"):oFormModelStruct:GetFields()
Local aFO2Fields	:= oModel:GetModel("TITGERFO2"):oFormModelStruct:GetFields()

Local cVPosManu		:= oSubFO0:GetValue("FO0_VERSAO")
Local cVAntManu		:= FO0->FO0_VERSAO
Local cSE1Chv2		:= ""
Local cTitPai		:= ""
Local cStatus		:= ""
Local cPLSOrigem	:= ""
Local lCtbPls		:= .F.

Local nFO1			:= 0
Local nFO0Cpo		:= 0
Local nFO1Cpo		:= 0
Local nFO2Cpo		:= 0
Local nFO1Linha		:= 0
Local nFO2Linha		:= 0
Local nLinha		:= 0
Local nSE1Des		:= 0
Local nSE1Jur		:= 0
Local nSE1Multa	:= 0
Local nLFO1			:= 0
Local nCount		:= 0
Local nTotBaixar	:= TotValFO1(oSubFO1)
Local nTotParc	:= TotValFO2(oSubFO2)
Local nTotNcc 	:= 0
Local nSaldoE1		:= 0
Local nValCor		:= 0

Local lNCalImp		:= 0
Local lVersao		:= .F.

Local bWhile		:= {|| !EOF() .And. E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA == LEFT(cSE1Chv2, LEN(cSE1Chv2) -3)}

Local aBaixas		:= {}

//Cálculo diferenciado dos impostos - MV_RTIPFIN
Local lRTipFin		:= SuperGetMv("MV_RTIPFIN",.F.,"F")
Local aBaseImp		:= {0,0,0,0,0,0} // [1]PIS | [2]COFINS | [3]CSLL | [4]IR | [5]INSS | [6]ISS
Local aValorImp		:= {0,0,0,0,0,0} // [1]PIS | [2]COFINS | [3]CSLL | [4]IR | [5]INSS | [6]ISS
Local nTotBasePis	:= 0 
Local nTotBaseCof	:= 0
Local nTotBaseCsl	:= 0
Local nBasePis		:= 0
Local nBaseCof		:= 0
Local nBaseCsl		:= 0
Local nTotValPis		:= 0 
Local nTotValCof		:= 0
Local nTotValCsl		:= 0
Local nValorPis		:= 0
Local nValorCof		:= 0
Local nValorIrf		:= 0
Local nValorIns		:= 0
Local nValorIss		:= 0
Local nTotValIrf	:= 0 
Local nTotValIns	:= 0 
Local nTotValIss	:= 0 
Local nBaseIrf		:= 0
Local nBaseIns		:= 0
Local nBaseIss		:= 0
Local nTotBaseIrf	:= 0
Local nTotBaseIns	:= 0
Local nTotBaseIss	:= 0
//Cálculo diferenciado dos impostos - MV_RTIPFIN


//Tratamento de gravação de filial do processo ou do titulo nas baixas
Local lFilLiq	:= (SuperGetMV("MV_FILLIQ",.F.,"1") == "2") //1 = Filial do Processo 2 = Filial do titulo
Local cFilAtu	:= cFilAnt

Local cBanco 		:= ""
Local cAgencia 	:= ""
Local cConta 		:= ""
Local cContrato 	:= ""
Local cOrigem		:= ""
Local cMvNumLiq		:= SuperGetMV("MV_NUMLIQ")
Local cSldBxCr		:= SuperGetMv("MV_SLDBXCR",,"B")

Local aVATit		:= {}
Local aVaTitGer		:= {}
//Valores acessorios
Local lValAcess		:= ExistFunc("FValAcess") .and. ExistFunc("FSetFK6FKD") 
Local lFxBInsCob	:= ExistFunc("FxBInsCob")
Local lGrvSEF 		:= SuperGetMv("MV_GRSEFLQ",,.F.)  // Indica se deve gravar SEF na liquidacao
Local lF460GNCC		:= ExistBlock("F460GerNCC")
Local lSE5F460		:= ExistBlock("SE5FI460")
Local lF460GSEF 	:= ExistBlock( "F460GRVSEF" )
Local nValorBX		:= 0
Local nTotFO2		:= 0
Local lLOJRREC  := ExistFunc("LOJRREC")              // Relatorio de impressao de Recibo
Local lULOJRREC := ExistFunc("U_LOJRRecibo")         // Relatorio de impressao de Recibo (RDMAKE)
Local __aRelBx	:={} //Array com os titulos baixados para impressao do Recibo
Local __aRelNovos:={} //Array com os Novos Titulos gerados para impressao do Recibo
Local lIMPLJRE  := SuperGetMV( "MV_IMPLJRE",.F., .F.)
Local aAreaSe1  := {}
Local aAreaSe5  := {}
Local aAreaRec  := {} 
Local nRecSE5	:= 0
// Integração SIGAPFS x SIGAFIN
Local lIntPFS       := SuperGetMV("MV_JURXFIN",,.F.)
Local cJurFat       := ""
oModelOld	:= FWLoadModel("FINA460A")

Private nCm			:= 0
Private __LACO
Private aDiario		:= {}
Private nVA			:= 0

//Variáveis para integração RM Classis
cNumRA		:= Iif(Type('cNumRA') 	== 'U'	,"", cNumRA		)
nIDAPLIC	:= Iif(Type('nIDAPLIC') == 'U'	,0 , nIDAPLIC	)
cTurma		:= Iif(Type('cTurma') 	== 'U'	,"", cTurma		)
cPeriodoLet	:= Iif(cPeriodoLet == Nil		,"", cPeriodoLet)
cProdClass	:= Iif(cProdClass == Nil		,"", cProdClass	)
cContrato	:= Iif(cContrato==Nil			,"", cContrato	)

If Type("lMsErroAuto")=="U"
	PRIVATE lMsErroAuto := .F.
EndIf

If Type("lRecalcula")=="U"
	PRIVATE lRecalcula := .F.
EndIf


If lOpcAuto 
	If( Type("aRotAutoVA") == "A")
		
		aVaTitGer		:= Aclone(aRotAutoVA)
		
	EndIf
Else
	aVaTitGer		:= F460AAVA()
EndIf

aFill(aDadosIR,0)

oSubFO1:SetNoDeleteLine(.F.)
oSubFO2:SetNoDeleteLine(.F.)
//verifica se existem os capos de valores de acrescimo e decrescimo no SE5
lAcreDecre := .T.

nSaldoBx := 0

// Zerar variaveis para contabilizar os impostos da lei 10925.
VALOR  := 0
VALOR5 := 0
VALOR6 := 0
VALOR7 := 0
//EECXFIN
//Correcao Monetaria
nCm := 0

// Inicia controle de transacao
Begin Transaction

If (FwIsInCallStack("TA45GerLiq") .Or. FwIsInCallStack("TMKA271D")) .And. !FwIsInCallStack("F460AEfet") .And. !FwIsInCallStack("F460ABlqCan")
	If AllTrim(oSubFO0:GetValue("FO0_EFETIVA")) == '1'
		_nOper := OPER_LIQUIDAR
	Else
		If !FwIsInCallStack("F460AltSim")
			_nOper := OPER_INCLUI
		EndIf
	EndIf
EndIf

If _nOper == OPER_INCLUI .AND. ( FwIsInCallStack("F460AIncl") .Or. FwIsInCallStack("TMKA271D") ) .And. AllTrim(oSubFO0:GetValue("FO0_EFETIVA")) == '2' 
	F460AIncE(oModel, .F.)
ElseIf _nOper == OPER_ALTERA .AND. ( FwIsInCallStack("F460AltSim") .Or. FwIsInCallStack("TMKA271D") ) .And. AllTrim(oSubFO0:GetValue("FO0_EFETIVA")) == '1'
	lVersao:= F460AIncE(oModel, .T.)
EndIf

If _nOper == OPER_EFETIVAR .OR. _nOper == OPER_LIQUIDAR .OR. _nOper == OPER_RELIQUIDAR

	//--------------------------------------------------------
	// Baixa dos titulos utilizados na liquidação		
	//--------------------------------------------------------
	__aBaixados :={}
	
	nSldLiq := oSubFO0:GetValue("FO0_VLRNEG")
	
	For nLFO1:= 1 To oSubFO1:Length()
		oSubFO1:GoLine(nLFO1)
		nTotFO2 := oSubFO1:GetValue("FO1_TOTAL")
		If oSubFO1:GetValue("FO1_MARK") .And. nSldLiq > 0
			If nSldLiq  >= nTotFO2
				nValorBX := nTotFO2
				nSldLiq -= nValorBX
			Else
				nValorBX := nSldLiq
				nSldLiq -= nValorBX
			EndIf
			oSubFO1:LoadValue("FO1_TOTAL",nValorBX)
			oSubFO1:LoadValue("FO1_SALDO",nValorBX)

			cSE1Chv2:=	XFILIAL("SE1",oSubFO1:GetValue("FO1_FILORI")) + oSubFO1:GetValue("FO1_CLIENT") + oSubFO1:GetValue("FO1_LOJA") +;
						oSubFO1:GetValue("FO1_PREFIX") + oSubFO1:GetValue("FO1_NUM") + oSubFO1:GetValue("FO1_PARCEL") + oSubFO1:GetValue("FO1_TIPO")
			
			cTitPai:=	oSubFO1:GetValue("FO1_CLIENT") + oSubFO1:GetValue("FO1_LOJA") + oSubFO1:GetValue("FO1_PREFIX") +;
						oSubFO1:GetValue("FO1_NUM") + oSubFO1:GetValue("FO1_PARCEL") + oSubFO1:GetValue("FO1_TIPO")
			
			If FwIsInCallStack("TMKA271D")
				nSE1Des	:= oSubFO1:GetValue("FO1_DESCON") + oSubFO1:GetValue("FO1_DECRES") + oSubFO1:GetValue("FO1_DESJUR")// antigo TRB->DESCON
			Else
				nSE1Des	:= oSubFO1:GetValue("FO1_DESCON") + oSubFO1:GetValue("FO1_DECRES")			
			EndIf
			nSE1Jur := oSubFO1:GetValue("FO1_VLJUR") + oSubFO1:GetValue("FO1_ACRESC") // antigo TRB->JUROS
			
			nSE1Multa 	:= oSubFO1:GetValue("FO1_VLMUL")  
			nVA		 	:= oSubFO1:GetValue("FO1_VACESS")
			
			DbSelectArea("SE1")
			SE1->(DbSetOrder(2)) // Filial+Cliente+Loja+Prefixo+Num+Parcela+Tipo
			
			If SE1->(MsSeek(cSE1Chv2))   // Filial+Cliente+Loja+Prefixo+Num+Parcela+Tipo
				nSE1Rec 	:= SE1->(Recno())
				cPLSOrigem 	:= SE1->E1_ORIGEM
				lCtbPls 	:= ( subStr(SE1->E1_ORIGEM,1,3) == "PLS" .or. ! empty(SE1->E1_PLNUCOB) )
				
			endIf
			
			aAdd(__aBaixados, {SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO })
			__cNroLiqui := oSubFO0:GetValue("FO0_NUMLIQ")
			
			If Empty(__cNroLiqui)
				oSubFO0:LoadValue("FO0_NUMLIQ", cMvNumLiq)
				__cNroLiqui := oSubFO0:GetValue("FO0_NUMLIQ")
			EndIf
			
			If GetNewPar("MV_RMCLASS", .F.) .And. (Empty(cPeriodoLet) .Or. Empty(cProdClass))
				cPeriodoLet := SE1->E1_PERLET
				cProdClass	:= SE1->E1_PRODUTO
			EndIf
	
			If FWHasEAI('FINA460',.T.,,.T.)
				cBanco 		:= SE1->E1_PORTADO
				cAgencia 	:= SE1->E1_AGEDEP
				cConta 		:= SE1->E1_CONTA
				cContrato 	:= SE1->E1_CONTRAT
			EndIf

						
			If oSubFO1:GetValue("FO1_MOEDA") <> oSubFO0:GetValue("FO0_MOEDA")
				nSaldoBx	:= Round(NoRound(xMoeda(nValorBX,oSubFO0:GetValue("FO0_MOEDA"), oSubFO1:GetValue("FO1_MOEDA"),,3,,oSubFO1:GetValue("FO1_TXMOED")),3),2)
			Else
				nSaldoBx	:= nValorBX
			EndIf
			nValBx		:= nSaldoBx - (   nSE1Multa + nSE1Jur - nSE1Des + nVA) 
			//Correcao Monetaria
			nCm := 0
			nValCor	:= Round(NoRound(xMoeda(nValBx,oSubFO0:GetValue("FO0_MOEDA"), oSubFO1:GetValue("FO1_MOEDA"),,3,,oSubFO1:GetValue("FO1_TXMOED")),3),2) 
			If oSubFO1:GetValue("FO1_MOEDA") > 1 .And. oSubFO1:GetValue("FO1_MOEDA") <> oSubFO0:GetValue("FO0_MOEDA")  
				nCm := FA460CORR(nValCor,oSubFO0:GetValue("FO0_MOEDA"),oSubFO1:GetValue("FO1_TXMOED"))
			Endif
		
			nValPadrao	:= nValBx
			nAbatim		:= oSubFO1:GetValue("FO1_VLABT")
			nSaldoE1	:=	SE1->E1_SALDO - nValBx
			
			If Str(nSaldoE1,17,2) == STR(nAbatim,17,2)
				nValBx += nAbatim
				nSaldoE1 -= nAbatim 
				nValPadrao := nValBx
			Endif

			

			//Corrige eventuais problemas de arredondamento da moeda
			If nSaldoE1 <= 0.009 //ABS(nSaldoE1) <= 0.009
				nSaldoE1 := 0
			Endif

			If nTotParc == nTotBaixar
				nTotBaixar := 0
			Elseif nTotParc > nTotBaixar .and. nTotBaixar > 0
				nTotNcc := nTotParc - nTotBaixar
			Endif	
			
			nTitBxd--
	
			nPropPcc		:= nValPadrao/SE1->E1_VALOR
			//Cálculo diferenciado dos impostos - MV_RTIPFIN

			aValorImp[01] += SE1->E1_PIS *	nPropPcc //PIS
			aValorImp[02] += SE1->E1_COFINS * nPropPcc	//COFINS
			aValorImp[03] += SE1->E1_CSLL * nPropPcc	//CSLL
			aValorImp[04] += SE1->E1_IRRF * nPropPcc	//IR
			aValorImp[05] += SE1->E1_INSS * nPropPcc	//INSS
			aValorImp[06] += SE1->E1_ISS * nPropPcc	//ISS

			aBaseImp[01] += SE1->E1_BASEPIS * nPropPcc//PIS
			aBaseImp[02] += SE1->E1_BASECOF	* nPropPcc//COFINS
			aBaseImp[03] += SE1->E1_BASECSL	* nPropPcc//CSLL
			aBaseImp[04] += SE1->E1_BASEIRF	* nPropPcc//IR
			aBaseImp[05] += SE1->E1_BASEINS	* nPropPcc//INSS
			aBaseImp[06] += SE1->E1_BASEISS * nPropPcc//ISS
			//Cálculo diferenciado dos impostos - MV_RTIPFIN

			//---------------------------------------------------------------
			// Baixa titulos no SE1, procurando por abatimentos e 
			// se for o caso, gera NCC para o cliente quando valor
			// dos cheques for maior que o dos titulos selecionados
			//---------------------------------------------------------------
			If SE1->E1_MOEDA > 1
				If nSaldoE1 <= 0.01
					//nSaldoBx := SE1->E1_SALDO
					nCm	:= Iif(Iif(oSubFO1:GetValue("FO1_TXMOED") != RecMoeda(dDataBase,SE1->E1_MOEDA), oSubFO1:GetValue("FO1_TXMOED"), RecMoeda(dDataBase,SE1->E1_MOEDA)) == If(Empty(SE1->E1_TXMOEDA), RecMoeda(SE1->E1_EMISSAO,SE1->E1_MOEDA), SE1->E1_TXMOEDA), 0, nCm)
					nSaldoE1 := 0
				EndIf
			EndIf
			
			DbSelectArea("SE1")
			
			If SE1->(MsSeek(cSE1Chv2))
				nSE1Rec := Recno()
				If !Empty(SE1->E1_NUMLIQ) .AND. _nOper == OPER_RELIQUIDAR // lReliquida
					cStatus := "R"
				Else
					cStatus := "B"
				EndIf
				
				cTipo:= "LIQ" //oSubFO0:GetValue("FO0_TIPO")
				
				//--------------------------------------------------------------------------
				// Valores Acessórios - Atualiza saldo na FKD
				//--------------------------------------------------------------------------
				If lValAcess
					FAtuFKDBx(.F.)
				Endif
				RecLock("SE1",.F.)
					Replace E1_VALLIQ	With nSaldoBx
					Replace E1_SALDO	With nSaldoE1 
					Replace E1_BAIXA	With Iif(dDataBase >= E1_BAIXA, dDataBase, E1_BAIXA)
					Replace E1_MOVIMEN	With dDataBase
					Replace E1_STATUS	With cStatus
					Replace E1_TIPOLIQ	With cTipo
					Replace E1_SDACRES	With 0
					Replace E1_SDDECRE	With 0
					Replace E1_JUROS	With nSE1Jur
					Replace E1_DESCONT	With nSE1Des
					Replace E1_CORREC	With nCm
					Replace E1_MULTA	With nSE1Multa
				SE1->(MsUnlock())
				
				If lAtuSldNat
					AtuSldNat(SE1->E1_NATUREZ, SE1->E1_VENCREA, SE1->E1_MOEDA, "2", "R", SE1->E1_VALOR,SE1->E1_VLCRUZ, "-",,FunName(),"SE1", SE1->(Recno()),0)
				EndIf
				aadd(__aRelBx, {	SE1->E1_NUM				,;	//01-Nro do Titulo
				       	SE1->E1_PREFIXO			,;	//02-Prefixo
				       	SE1->E1_PARCELA			,;	//03-Parcela
				       	SE1->E1_TIPO 			,;	//04-Tipo
				       	SE1->E1_CLIENTE			,;	//5-Cliente
				       	SE1->E1_LOJA			,;	//6-Loja
				       	Dtos(SE1->E1_EMISSAO)	,;	//7-Emissao
				       	Dtos(SE1->E1_VENCTO)	,;	//8-Vencimento
				       	SE1->E1_VLCRUZ			,;	//9-Valor Original
				       	SE1->E1_SALDO			,;	//10-Saldo
				       	SE1->E1_MULTA			,;	//11Multa
				       	SE1->E1_JUROS			,;	//12Juros
				       	SE1->E1_DESCONT			,;	//13Desconto
				        SE1->E1_VALLIQ			})	//14Valor Recebido		
				//Rastreamento - Geradores
				If lRastro
					aadd(aRastroOri,{ SE1->E1_FILIAL, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA,;
										SE1->E1_TIPO, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_VALLIQ } )
				EndIf
				
				//------------------------------------------------------------------------------
				// Função Específica do Modulo Sigapls para atualizar Status de Guias Compradas 
				//------------------------------------------------------------------------------
				PL090TITCP(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,"1")
				
				//---------------------------------------------------------------
				// Integracao Protheus X RM Classis Net (RM Sistemas)
				//---------------------------------------------------------------
				if GetNewPar("MV_RMCLASS", .F.) .and. !Empty(SE1->E1_NUMRA)
					cNumRA 		:= SE1->E1_NUMRA 				 	//Pega o numero do RA do aluno para alimentar o campo E1_NUMRA com a inclusao do novo titulo
					nIDAPLIC 	:= SE1->E1_IDAPLIC 					//Pega o numero do IDENTIFICADOR DA MATRIZ APLICADA para alimentar o campo E1_IDAPLIC com a inclusao do novo titulo
					cTurma 		:= SE1->E1_TURMA 					//Pega a Turma do Aluno para alimentar o campo E1_TURMA com a inclusao do novo titulo
				EndIf
	
				If mv_par05 == 1  // Exclui cheque amarrado ao titulo liquidado
					//---------------------------------------------------------------
					// Verifica se existe um cheque gerado para este TITULO	
					// pois se tiver, dever  ser cancelado                  
					//---------------------------------------------------------------
					Fa460ExcSef(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO)
				EndIf

				//--- Verifica se o título está nas tabelas do Telecobrança e realiza a atualização do seu saldo e status
				If FindFunction("TK180BxAtd")
					TK180BxAtd(SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_FILIAL)
				EndIf
			
				//---------------------------------------------------------------
				// Baixar titulos de abatimento se for baixa total				
				//---------------------------------------------------------------
				If nSaldoE1 == 0 .and. ( oSubFO1:GetValue("FO1_VLABT") > 0 .OR. (SE1->(E1_PIS+E1_COFINS+E1_CSLL+E1_INSS+E1_IRRF+E1_ISS) > 0) )
					dbSelectArea("SE1")
					SE1->(dbSetOrder(2))
					SE1->(MsSeek( Left(cSE1Chv2, Len(cSE1Chv2)-3 ))) 	// Filial+Cliente+Loja+Prefixo+Num+Parcela
					
					If lTitpaiSE1
				 		If (nOrdTitPai:= OrdTitpai()) > 0
	  						
	  						DbSetOrder(nOrdTitPai)
							
							If	DbSeek(xFilial("SE1",SE1->E1_FILORIG)+cTitPai)
		  						bWhile  := {|| !Eof() .And. Alltrim(SE1->E1_TITPAI) == Alltrim(cTitPai)}  
	  						Else
	  							dbSetOrder(2)
		 						SE1->(MsSeek(LEFT(cSE1Chv2,LEN(cSE1Chv2)-3))) 	// Filial+Cliente+Loja+Prefixo+Num+Parcela   
		 					EndIf
	 	   				EndIf
	  				EndIf
					
					While Eval(bWhile)
					
						IF E1_TIPO $ MVABATIM
							RecLock("SE1")
							Replace E1_SALDO	With 0
							Replace E1_BAIXA	With Iif(dDataBase>=E1_BAIXA,dDataBase,E1_BAIXA)
							Replace E1_MOVIMEN  With dDataBase
							Replace E1_STATUS   With "B"
							MsUnlock()
						EndIF
						//---------------------------------------------------------------------------------------------
						// Carrega variavies para contabilizacao dos abatimentos (impostos da lei 10925). 			
						//---------------------------------------------------------------------------------------------
						If E1_TIPO == MVPIABT
							VALOR5 := E1_VALOR			
						ElseIf E1_TIPO == MVCFABT
							VALOR6 := E1_VALOR
						ElseIf E1_TIPO == MVCSABT
							VALOR7 := E1_VALOR						
						Endif		
						
						If lAtuSldNat
							AtuSldNat(SE1->E1_NATUREZ, SE1->E1_VENCREA, SE1->E1_MOEDA, "2", "R", SE1->E1_VALOR,SE1->E1_VLCRUZ, "+",,FunName(),"SE1", SE1->(Recno()),0)
						Endif
				
						dbSkip()
					EndDO
				Endif
				dbSelectArea("SE1")
				SE1->(DbSetOrder(1))
				dbGoto(nSE1Rec)
				/*
				Atualiza o status do titulo no SERASA */
				If FindFunction("F770AltSer")
					If cPaisLoc == "BRA" .and. F770AltSer()
						If SE1->E1_SALDO <= 0
							cChaveTit := xFilial("SE1",SE1->E1_FILORIG) + "|" + SE1->E1_PREFIXO + "|" + SE1->E1_NUM	+ "|" + SE1->E1_PARCELA + "|" +;
										SE1->E1_TIPO + "|" + SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
							cChaveFK7 := FINGRVFK7("SE1",cChaveTit,SE1->E1_FILORIG)
							F770BxRen("2","LIQ",cChaveFK7)
						Endif
					EndIf
				Endif
			
				//PCREQ-9881 Instrução de Cobrança.
				If lFxBInsCob
					If MV_PAR04 == 2 .and. !lOpcAuto	//Todos (exceto quando for rotina automática) 
						FxBInsCob(/**/,'1|2')
					EndIf
				EndIf
				//---------------------------------------------------------------------------------------------
				// Caso tenha processado todos os titulos marcados e exista residuo 
				// (valor dos cheques > valor dos titulos)
				// Grava-se uma NCC para o Cliente        
				//---------------------------------------------------------------------------------------------
				If lF460GNCC
					lGeraNCC := ExecBlock("F460GerNCC",.F.,.F.)
				Endif
				
				If Round(nTotNcc,2) > 0  .AND. Empty(cNumRa) .AND. lGeraNCC .AND. (nTitBxd == 0 .Or. oSubFO1:GetValue("FO1_MARK"))
					A460VerPc( 1, .T., oSubFO0:GetValue("FO0_NUMLIQ") )
					RecLock("SE1",.T.)
						Replace E1_FILIAL	With xFilial("SE1")
						Replace E1_PREFIXO	With "LIQ"
						Replace E1_NUM		With oSubFO0:GetValue("FO0_NUMLIQ")
						Replace E1_PARCELA	With cParc460
						Replace E1_TIPO		With MV_CRNEG
						Replace E1_EMISSAO	With dDataBase
						Replace E1_VENCTO	With dDataBase
						Replace E1_VENCREA	With DataValida(dDataBase)
						Replace E1_SALDO	With nTotNcc
						Replace E1_VALOR	With nTotNcc
						Replace E1_VLCRUZ	With Round(NoRound(xMoeda(nTotNcc,oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)
						Replace E1_MOEDA	With oSubFO0:GetValue("FO0_MOEDA")
						Replace E1_CLIENTE	With oSubFO0:GetValue("FO0_CLIENT")
						Replace E1_LOJA		With oSubFO0:GetValue("FO0_LOJA")
						Replace E1_NOMCLI	With Posicione("SA1",1,xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA, "A1_NOME")
						Replace E1_NUMLIQ	With oSubFO0:GetValue("FO0_NUMLIQ")
						Replace E1_STATUS	With "A"
						Replace E1_SITUACA	With "0"
						Replace E1_VENCORI	With dDataBase
						Replace E1_EMIS1	With dDataBase
						Replace E1_NATUREZ	With oSubFO0:GetValue("FO0_NATURE")
						Replace E1_FILORIG	With oSubFO1:GetValue("FO1_FILIAL")
						Replace E1_ORIGEM		With "FINA460"
						Replace E1_MULTNAT	With "2"
	
					//Integracao Protheus x Classis
					If GetNewPar("MV_RMCLASS",.F.) 
						SE1->E1_NUMRA 	:= cNumRa
						SE1->E1_IDAPLIC := nIdAplic
						SE1->E1_TURMA := cTurma
					Endif
				
					SE1->(MsUnLock())
							
					If lF460NCC
						ExecBlock("F460NCC",.F.,.F.,{nSE1Rec})
					Endif
	
					//Rastreamento - Geradores
					If lRastro
						aadd(aRastroOri,{	SE1->E1_FILIAL, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA,;
										SE1->E1_TIPO, SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_VALLIQ } )
					Endif			
	
					If mv_par01 == 1 .and. !lCtbPls
					
						lPadrao	:= VerPadrao("500")		//Emissão de Contas a Receber
						If !lHeadProva .and. lPadrao .and. mv_par01 == 1
					
							nHdlPrv 	:= HeadProva( cLote, "FINA460", Substr( cUsuario, 7, 6 ), @cArquivo )
							lHeadProva 	:= .T.
						EndIf
						If lPadrao
							nTotal += DetProva( nHdlPrv, "500", "FINA460", cLote, /*nLinha*/, /*lExecuta*/, /*cCriterio*/, /*lRateio*/,;
												/*cChaveBusca*/, /*aCT5*/, /*lPosiciona*/, @aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
							If UsaSeqCor()
								AADD(aDiario,{"SE1",SE1->(recno()),cCodDiario,"E1_NODIA","E1_DIACTB"}) 
							endif
						EndIf
					
						If nTotal > 0 .AND. !lUsaFlag .OR.(SE1->E1_TIPO $ MV_CRNEG)
							RecLock("SE1")
								SE1->E1_LA := "S"
							SE1->(MsUnlock())
						Endif					
					Endif	
					dbGoto(nSE1Rec)
					lGeraNCC := .F.
					nTotParc := 0
					nTotNcc  := 0
				Endif
			EndIf
			SE1->(DbSetOrder(1))
	
			//---------------------------------------------------------------------------------------------
			// Atualiza o Cadastro de Clientes 					
			//---------------------------------------------------------------------------------------------
			dbSelectArea("SE1")
			SE1->(DbSetOrder(2))
		
			DbGoto(nSE1Rec)
			DbSelectArea("SA1")
		
			If SA1->(MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
				//Atualiza "Saldo Duplicatas" do Cliente utilizando mesmo conceito do nValPadrao
				//utilizado na rotina de baixas a receber(FINA070/FINXATU) 
				nValClient := nValPadrao
				IF SE1->E1_MOEDA > 1
					//----------------------------------------------------------------------
					// Caso a Moeda seja > 1, converte o valor para atualização do  
					// cadastro do Cliente a partir do valor da moeda estrangeira   
					// convertida p/ moeda 1 na Data de Emissão do t¡tulo, pois pode
					// ser efetuada uma baixa informando taxa contratada.           
					//----------------------------------------------------------------------
					nValClient:=Round(NoRound(xMoeda(SE1->E1_SALDO,SE1->E1_MOEDA,1,SE1->E1_EMISSAO,3),3),2)
				Endif
	
				AtuSalDup("-",nValClient,1,SE1->E1_TIPO,,SE1->E1_EMISSAO)
	
				RecLock("SA1")
			
				IF (SE1->E1_BAIXA-SE1->E1_VENCREA) > SA1->A1_MATR
					Replace A1_MATR With (SE1->E1_BAIXA-SE1->E1_VENCREA)
				EndIf
				
				//----------------------------------------------------------------------
				// Atualiza Atraso Médio.  Revisao em 07/12/95				     
				//----------------------------------------------------------------------
				Replace A1_NROPAG With A1_NROPAG+1  //Numero de Duplicatas
        		
				If (SE1->E1_BAIXA - SE1->E1_VENCREA) > 0
					SA1->A1_PAGATR	:= A1_PAGATR+SE1->E1_VALLIQ   // Pagamentos Atrasados
					SA1->A1_ATR		:= IIF(A1_ATR==0,0,IIF(A1_ATR < SE1->E1_VALLIQ,0,A1_ATR - SE1->E1_VALLIQ))
					SA1->A1_METR	:=	(A1_METR * (A1_NROPAG-1) + (SE1->E1_BAIXA - SE1->E1_VENCREA)) / (A1_NROPAG)
				Endif
				
				SA1->(MsUnlock())	// Destrava SA1 apos alteracoes...
			EndIf
		
			DbSelectArea("SE1")
			SE1->(DbSetOrder(1))
		
			SE1->(DbGoto(nSE1Rec))
		
			//Tratamento de gravação de filial do processo ou do titulo nas baixas
			lContabiliza := Iif(mv_par01 == 1 .and. !lFilLiq,.T.,.F.)
		
			//---------------------------------------------------------------------------------------------
			// PONTO DE ENTRADA F460SE1                                      
			// Neste ponto de entrada dever  se retornar um array com os da- 
			// dos de campo e conte£do  com dados dos titulos geradores a    
			// serem gravados de forma complementar nos titulos gerados ap¢s 
			// a liquidacao.  									              
			//----------------------------------------------------------------------
			If lf460SE1
				aComplem :=	ExecBlock("F460SE1",.f.,.f.,aComplem)
			EndIf
	
			//----------------------------------------------------------------------
			// Verifica se a contabilização ser  feita neste momento
			// Este programa utiliza os proprios lancamentos padronizados da emissão 
			// e baixa de titulos a receber     
			// 521 em diante, dependendo da carteira               
			// 500 (Emissão de Titulos a Receber)                  
			//----------------------------------------------------------------------
			cPadrao := fa070pad()
			lPadrao:= VerPadrao(cPadrao)
		
			//----------------------------------------------------------------------
			// Localiza a sequencia da baixa ( CP,BA,VL,V2)    			 
			//----------------------------------------------------------------------
			aTipoDoc := {"CP","BA","VL","V2","LJ"}
			
			SE5->(dbSetOrder(2))
		
			For nx:= 1 to len(aTipoDoc)
			
				SE5->(MsSeek(xFilial("SE5",SE1->E1_FILORIG) + aTipoDoc[nx] + SE1->E1_PREFIXO +;
							SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO))
			
				While !SE5->(Eof()) .And.	SE5->E5_FILIAL == xFilial("SE1") .And. SE5->E5_TIPODOC == aTipoDoc[nx] .And.;
											SE5->E5_PREFIXO == SE1->E1_PREFIXO .And. SE5->E5_NUMERO == SE1->E1_NUM .And.;
											SE5->E5_PARCELA == SE1->E1_PARCELA .And. SE5->E5_TIPO == SE1->E1_TIPO .And.;
											SE5->E5_CLIFOR == SE1->E1_CLIENTE .And. SE5->E5_LOJA == SE1->E1_LOJA
					
					If PadL(AllTrim(cSequencia),nTamSeq,"0") < PadL(AllTrim(SE5->E5_SEQ),nTamSeq,"0")
						cSequencia := SE5->E5_SEQ
					EndIf
						
					SE5->(dbSkip())
				EndDo
			
			Next nx
		
			If Len(AllTrim(cSequencia)) < nTamSeq
				cSequencia := PadL(AllTrim(cSequencia),nTamSeq,"0")
			Endif
		
			cSequencia := Soma1(cSequencia,nTamSeq)
	
			If lFilLiq
				cFilAnt := SE1->E1_FILORIG
			Endif
	
			//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
			cCamposE5 += "{{'E5_DTDIGIT', dDataBase}"
			cCamposE5 += ",{'E5_TIPO', SE1->E1_TIPO}"                            
			cCamposE5 += ",{'E5_PREFIXO', SE1->E1_PREFIXO}"
			cCamposE5 += ",{'E5_NUMERO', SE1->E1_NUM}"
			cCamposE5 += ",{'E5_PARCELA', SE1->E1_PARCELA}"
			cCamposE5 += ",{'E5_CLIFOR', SE1->E1_CLIENTE}"
			cCamposE5 += ",{'E5_CLIENTE', SE1->E1_CLIENTE}"
			cCamposE5 += ",{'E5_LOJA', SE1->E1_LOJA}"                            
			cCamposE5 += ",{'E5_BENEF', SE1->E1_NOMCLI}"
			cCamposE5 += ",{'E5_DTDISPO', dDataBase}"
			
			cCamposE5 += ",{'E5_VLJUROS'," + Str(Round(NoRound(xMoeda(nSE1Jur,oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)) +"}"
			cCamposE5 += ",{'E5_VLDESCO'," + Str(Round(NoRound(xMoeda(nSE1Des,oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)) +"}"
			cCamposE5 += ",{'E5_VLCORRE'," + Str(Round(NoRound(xMoeda(nCm,oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)) +"}"
			cCamposE5 += ",{'E5_VLMULTA'," + Str(Round(NoRound(xMoeda(nSE1Multa,oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)) +"}"
		
			If lAcreDecre
				cCamposE5 += ",{'E5_VLACRES'," + Str(Round(NoRound(xMoeda(oSubFO1:GetValue("FO1_ACRESC"),oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)) +"}"
				cCamposE5 += ",{'E5_VLDECRE'," + Str(Round(NoRound(xMoeda(oSubFO1:GetValue("FO1_DECRES"),oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)) +"}"
			EndIf
	
			cCamposE5 += "}"
	
			If oSubFO0:GetValue("FO0_MOEDA") == SE1->E1_MOEDA
				If ((xMoeda(nValorBX,oSubFO0:GetValue("FO0_MOEDA"),SE1->E1_MOEDA,,3)) - nSaldoBx) > 0.01
					nSaldoBX := nValorBX
				EndIf
			EndIf
						 	
		 	oModelBxR:SetOperation( MODEL_OPERATION_INSERT ) //Inclusao
			oModelBxR:Activate()	
			oModelBxR:SetValue( "MASTER", "E5_GRV", .T. ) //Informa se vai gravar SE5 ou não
			oModelBxR:SetValue( "MASTER", "E5_CAMPOS", cCamposE5 ) //Informa os campos da SE5 que serão gravados indepentes de FK5
			oModelBxR:SetValue( "MASTER", "NOVOPROC", .T. ) //Informa que a inclusão será feita com um novo número de processo
			
			oSubFK1	:= oModelBxR:GetModel("FK1DETAIL")
			oSubFK6	:= oModelBxR:GetModel("FK6DETAIL")
			
			cChaveTit	:= xFilial("SE1",SE1->E1_FILORIG) + "|" +  SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_PARCELA + "|" + SE1->E1_TIPO + "|" + SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
			cChaveFK7	:= FINGRVFK7("SE1", cChaveTit, SE1->E1_FILORIG)
			cChaveFk1	:= FWUUIDV4()
			
			//Dados do Processo - Define a chave da FK5 no IDORIG
			oFKA := oModelBxR:GetModel("FKADETAIL")
		
			If !oFKA:IsEmpty()
				oFKA:AddLine()
			Endif
		
			oFKA:SetValue( "FKA_IDORIG", cChaveFk1 )
			oFKA:SetValue( "FKA_TABORI", "FK1" )
		 			
			//Dados da baixa a receber
			oSubFK1:SetValue("FK1_RECPAG","R")
			oSubFK1:SetValue("FK1_HISTOR",OemToAnsi(STR0037))//"Valor Baixado p/Liquidação"
			oSubFK1:SetValue("FK1_DATA",dDataBase)
			oSubFK1:SetValue("FK1_TPDOC","BA")
			oSubFK1:SetValue("FK1_MOTBX","LIQ")
			oSubFK1:SetValue("FK1_SEQ",cSequencia)
			If oSubFO0:GetValue("FO0_MOEDA") == 1	
				oSubFK1:SetValue("FK1_VALOR",nValorBX)							
			Else
				oSubFK1:SetValue("FK1_VALOR",Round(NoRound(xMoeda(nValorBX,oSubFO0:GetValue("FO0_MOEDA"),oSubFO1:GetValue("FO1_MOEDA"),,3),3),2))
			EndIf 
			
			If oSubFO0:GetValue("FO0_MOEDA") == 1 .Or. oSubFO0:GetValue("FO0_MOEDA") == oSubFO1:GetValue("FO1_MOEDA")				
				oSubFK1:SetValue("FK1_VLMOE2",nSaldoBX)
			Else
				If oSubFO1:GetValue("FO1_MOEDA") == 1
					oSubFK1:SetValue("FK1_VLMOE2",Round(NoRound(xMoeda(nSaldoBx,oSubFO1:GetValue("FO1_MOEDA"),oSubFO0:GetValue("FO0_MOEDA"),,3),3),2))
				Else
					oSubFK1:SetValue("FK1_VLMOE2",Round(NoRound(xMoeda(nSaldoBx,oSubFO0:GetValue("FO0_MOEDA"),oSubFO1:GetValue("FO1_MOEDA"),,3),3),2))
				EndIf
			EndIf
				
			oSubFK1:SetValue("FK1_DOC",oSubFO0:GetValue("FO0_NUMLIQ"))
			oSubFK1:SetValue("FK1_NATURE",oSubFO1:GetValue("FO1_NATURE"))
			oSubFK1:SetValue("FK1_FILORI",oSubFO1:GetValue("FO1_FILORI"))
			oSubFK1:SetValue("FK1_SITCOB",SE1->E1_SITUACA)
			oSubFK1:SetValue("FK1_MOEDA",StrZero(oSubFO1:GetValue("FO1_MOEDA"),TamSX3("FK1_MOEDA")[1]))
			oSubFK1:SetValue("FK1_TXMOED",oSubFO1:GetValue("FO1_TXMOED"))
			oSubFK1:SetValue("FK1_LA",IIf(lContabiliza .And. lPadrao,'S',''))
			oSubFK1:SetValue("FK1_IDDOC",cChaveFK7)
			oSubFK1:SetValue("FK1_VENCTO",SE1->E1_VENCTO)
			oSubFK1:SetValue("FK1_ORIGEM","FINA460")
			
			For i := 1 To 5
				//----------------------------------------------------------------------
				// Atualiza a Movimentação Banc ria	   				         
				//----------------------------------------------------------------------
			
				If i == 1
					//Descontos + Descrescimo (o valor de decrescimo e desconto ja vem somado)
					cTpDoc  :="DC"
					cHistMov:= OemToAnsi(STR0038) //"Desconto s/Receb.Titulo"
					nValOp := Round(NoRound(xMoeda(nSE1Des,oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)
				ElseIf i == 2
					//Juros + Acrescimo
					cTpDoc  := "JR"
					cHistMov:= OemToAnsi(STR0039) //"Juros s/Receb.Titulo"
					nValOp := Round(NoRound(xMoeda(oSubFO1:GetValue("FO1_VLJUR") + oSubFO1:GetValue("FO1_ACRESC"),oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)// + IIf(lAcreDecre,Round(NoRound(xMoeda(TRB->ACRESC,nMoeda,1,,3),3),2),0)					
				ElseIf i == 3
					//Correcao monetaria
					cTpDoc  := "CM"
					cHistMov:= OemToAnsi(STR0040) //"Correcao Monet s/Receb.Titulo"
					nValOp := Round(NoRound(xMoeda(nCm,oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)
				ElseIf i == 4
					//Multa do loja
					cTpDoc  := "MT"
					cHistMov:= OemToAnsi(STR0105) //"Multa s/Receb.Titulo"
					nValOp := Round(NoRound(xMoeda(oSubFO1:GetValue("FO1_VLMUL"),oSubFO0:GetValue("FO0_MOEDA"),1,,3),3),2)
				Elseif i == 5 
					//Valores Acessorios
					cTpDoc	:= "VA"
					cHistMov	:= ""		//Valores Acessórios (histórico virá da FKD)
					nValOp	:= 0			//Valores acessórios serão tratados pela rotina abaixo
					//Grava Novos Valores Acessorios (FKD)
					If lValAcess
						FSetFK6FKD(oSubFK6,cChaveFK7,cChaveFk1,"R")
					Endif
				EndIf
				
				If nValOp != 0
					If !oSubFK6:IsEmpty()
						//Inclui a quantidade de linhas necessárias
						oSubFK6:AddLine()	
						//Vai para linha criada
						oSubFK6:GoLine( oSubFK6:Length() )	
					EndIf
				
					oSubFK6:SetValue( "FK6_FILIAL"	, FWxFilial("FK6") )
				    	oSubFK6:SetValue( 'FK6_IDFK6'	, GetSxEnum('FK6','FK6_IDFK6') )
				    	oSubFK6:SetValue( 'FK6_TABORI'	, 'FK1' )
				    	oSubFK6:SetValue( 'FK6_TPDOC'	, cTpDoc )
				    	oSubFK6:SetValue( 'FK6_VALCAL'	, nValOp )  
				    	oSubFK6:SetValue( 'FK6_VALMOV'	, nValOp  )
				    	oSubFK6:SetValue( 'FK6_RECPAG'	, "R" )
				    	oSubFK6:SetValue( 'FK6_HISTOR'	, cHistMov )
					oSubFK6:SetValue( 'FK6_IDORIG'	, cChaveFk1 )	
					
				Endif				
				
				If UsaSeqCor()
					AADD(aDiario,{"SE5",SE5->(recno()),cCodDiario,"E5_NODIA","E5_DIACTB"})
				endif
									
			Next i
			
			If oModelBxR:VldData()
				oModelBxR:CommitData()
						
				nRecSE5 := oModelBxR:GetValue("MASTER","E5_RECNO")
	          	SE5->(dbGoTo(nRecSE5))
	  			//MV_COMILIQ
				If lTpComis .and. lComiLiq
			
					If !MV_CRNEG $ SE1->E1_TIPO .And. !MV_CPNEG $ SE1->E1_TIPO
						aadd(aBaixas,{SE5->E5_MOTBX,SE5->E5_SEQ,SE5->(Recno())})
						Fa440CalcB(aBaixas,.F.,.F.,"FINA460","+",,,.T.,SE1->(Recno()) )
						aBaixas		:= {}
					Endif				

				Endif				
	    
	          	
	          	//----------------------------------------------------------------------
				// PONTO DE ENTRADA			                  
				//----------------------------------------------------------------------
				If lSE5F460
					ExecBlock('SE5FI460',.f.,.F.)
				Endif
 			
	 			If lUsaFlag .And. lContabiliza .And. lPadrao // Armazena em aFlagCTB para atualizar no modulo Contabil
					aAdd( aFlagCTB, {"E5_LA", "S", "SE5", SE5->( Recno() ), 0, 0, 0} )
				EndIf
			
				oModelBxR:DeActivate()
				cCamposE5 := ''
			Else
				cLog := cValToChar(oModelBxR:GetErrorMessage()[4]) + ' - '
				cLog += cValToChar(oModelBxR:GetErrorMessage()[5]) + ' - '
				cLog += cValToChar(oModelBxR:GetErrorMessage()[6])               
				Help( ,,"M010VALID",,cLog, 1, 0 )              
			EndIf
			
			// Contabiliza On Line
			If lContabiliza .and. !lCtbPls  
			
				cAliasAnt := Alias()
			
				DbSelectArea("SA1")
				SA1->( DbSetOrder(1) )
				SA1->( MsSeek( xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA ) )
			
				dbSelectArea(cAliasAnt)
			
				If !lHeadProva .and. lPadrao
					nHdlPrv := HeadProva( cLote, "FINA460", Substr( cUsuario, 7, 6 ), @cArquivo )
					lHeadProva := .T.
				EndIf
			
				If lPadrao
					nTotal += DetProva( nHdlPrv, cPadrao, "FINA460", cLote, /*nLinha*/, /*lExecuta*/, /*cCriterio*/, /*lRateio*/,;
				                    	/*cChaveBusca*/, /*aCT5*/, /*lPosiciona*/, @aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ )
				EndIf
			EndIf
		
			MsUnlock()
			
			aAlt := {}
			aadd( aAlt,{ OemToAnsi(STR0044),'','','',OemToAnsi(STR0045) + Alltrim(oSubFO0:GetValue("FO0_NUMLIQ")) })   //"LIQUIDAÇÃO CR"//"O Título foi baixado pelo processo de liquidação "
		   
			//chamada da Função que cria o Histórico de Cobrança
			FinaCONC(aAlt)
						// Integração SIGAFIN x SIGAPFS
			If lRet .And. FindFunction("JGrvBaixa")
				JGrvBaixa(nSE1Rec, nRecSE5)
				
				If lIntPFS
					cJurFat := SE1->E1_JURFAT
				EndIf
			EndIf
	
		Else
			oSubFO1:SetValue("FO1_MARK",.F.)
		EndIf
	
		DbSelectArea("SE1")
		SE1->(DbSkip())
	Next nLFO1

	//----------------------------------------------------------------------
	// Criacao dos titulos gerados pela liquidacao         
	//----------------------------------------------------------------------
	
	cPadrao	:= "500"
	lPadrao	:= VerPadrao("500")		//Emissão de Contas a Receber
	nTotLiq	:= 0

	//Tratamento de gravação de filial do processo ou do titulo nas baixas
	If lFilLiq
		cFilAnt := cFilAtu
	Endif
	
	//PCC Baixa CR
	//Necessario somar o total da fatura antes da geracao da fatura
	//para proporcionalizar o valor do PCC
	If lPccBxCR .or. lBaseImp .or. lIrPjBxCr
		For nCntFor:=1 To oSubFO2:Length()//
			oSubFO2:Goline(nCntFor)
			
			nTotLiq += oSubFO2:GetValue("FO2_TOTAL")
		
		Next nCntFor
	EndIf

	__aNovosTit := {}
	
	For nCntFor := 1 To oSubFO2:Length()	//FO2
		aVaTit		:= Aclone(aVaTitGer)
		oSubFO2:Goline(nCntFor)
		
		If !oSubFO2:IsDeleted()
		
			//IR Baixa CR
			//Tratamento da proporcionalizacao dos impostos IR
			//para posterior gravacao na parcela gerada
			If lIrPjBxCr .OR. lBaseImp
				nPropIr		:= oSubFO2:GetValue("FO2_TOTAL") / nTotLiq
				nIrrf		:= Round(NoRound(aDadosIR[1] * nPropIr,3),2)
				nBaseImp	:= Round(NoRound(aDadosIR[2] * nPropIr,3),2)
				nTotIr   	+= nIrrf
				nTotBase	:= nBaseImp
				
				//Acerto de eventuais problemas de arredondamento
				If aDadosIR[1] - nTotIr <= 0.01
					nIrrf		+= aDadosIR[1] - nTotIr
				Endif
	
				If aDadosIR[2] - nTotBase <= 0.01
					nBaseImp	+= aDadosIR[2] - nTotBase 
				Endif
	        
			EndIf
	
			DbSelectArea("SE1")
			SE1->(DbSetOrder(1))
			
			cNumTitulo		:= oSubFO2:GetValue("FO2_NUM")
			cTipo   		:= oSubFO2:GetValue("FO2_TIPO")
			
			//Ajusto a origem do titulo ao do processo de liquidação.
			If Empty(cOrigem)
				cOrigem		:= oSubFO0:GetValue("FO0_ORIGEM")
				cOrigem		:= If(Empty(cOrigem), "FINA460",cOrigem)
			EndIf
			 
			If !Empty(cPLSOrigem)
				cOrigem := Iif( upper( left(cPLSOrigem,3) ) == 'PLS', cPLSOrigem, cOrigem)
			EndIf	
			
			cNomeCli := Posicione("SA1",1,xFilial("SA1") + oSubFO0:GetValue("FO0_CLIENT") + oSubFO0:GetValue("FO0_LOJA"), "A1_NOME")
			aTit := {}
			AADD(aTit , {"E1_FILIAL"	, xFilial("SE1")					, NIL})						
			AADD(aTit , {"E1_PREFIXO"	, oSubFO2:GetValue("FO2_PREFIX")	, NIL})
			AADD(aTit , {"E1_NUM"    	, cNumTitulo						, NIL})
			AADD(aTit , {"E1_PARCELA"	, oSubFO2:GetValue("FO2_PARCEL")	, NIL})
			AADD(aTit , {"E1_TIPO"		, oSubFO2:GetValue("FO2_TIPO")		, NIL})
			AADD(aTit , {"E1_NATUREZ"	, oSubFO0:GetValue("FO0_NATURE")	, NIL})
			AADD(aTit , {"E1_SITUACA"	, "0"								, NIL})
			AADD(aTit , {"E1_VENCTO"	, oSubFO2:GetValue("FO2_VENCTO")	, NIL})
			AADD(aTit , {"E1_VENCREA"	, DataValida(oSubFO2:GetValue("FO2_VENCTO"),.T.)	, NIL})
			AADD(aTit , {"E1_VENCORI"	, oSubFO2:GetValue("FO2_VENCTO")	, NIL})
			AADD(aTit , {"E1_EMISSAO"	, dDataBase							, NIL})
			AADD(aTit , {"E1_EMIS1"		, dDataBase							, NIL})
			AADD(aTit , {"E1_CLIENTE"	, oSubFO0:GetValue("FO0_CLIENT")	, NIL})
			AADD(aTit , {"E1_LOJA"		, oSubFO0:GetValue("FO0_LOJA")		, NIL})
			AADD(aTit , {"E1_NOMCLI"	, cNomeCli							, NIL})
			AADD(aTit , {"E1_MOEDA"		, oSubFO0:GetValue("FO0_MOEDA")		, NIL})
			AADD(aTit , {"E1_VALOR"		, oSubFO2:GetValue("FO2_VLPARC")	, NIL})
			AADD(aTit , {"E1_SALDO"		, oSubFO2:GetValue("FO2_VLPARC")	, NIL})
			AADD(aTit , {"E1_VLCRUZ"	, xMoeda(oSubFO2:GetValue("FO2_VLPARC"), oSubFO0:GetValue("FO0_MOEDA"), 1, dDataBase)	, NIL})
			AADD(aTit , {"E1_STATUS"	,"A"								, NIL})
			AADD(aTit , {"E1_FLUXO"		,"S"								, NIL})
			AADD(aTit , {"E1_OCORREN"	,"01"								, NIL})
			AADD(aTit , {"E1_ORIGEM"	,cOrigem							, NIL})
			AADD(aTit , {"E1_NUMLIQ"	,oSubFO0:GetValue("FO0_NUMLIQ")		, NIL})
			AADD(aTit , {"E1_FILORIG"	,cFilAnt							, NIL})
			AADD(aTit , {"E1_EMITCHQ"	,oSubFO2:GetValue("FO2_EMITEN")		, NIL})
			AADD(aTit , {"E1_ACRESC"	,oSubFO2:GetValue("FO2_ACRESC")		, NIL})		// acrescimo
			AADD(aTit , {"E1_DECRESC"	,oSubFO2:GetValue("FO2_DECRES")		, NIL})		// decrescimo
			AADD(aTit , {"E1_SDACRES"	,oSubFO2:GetValue("FO2_ACRESC")		, NIL})		// acrescimo
			AADD(aTit , {"E1_SDDECRE"	,oSubFO2:GetValue("FO2_DECRES")		, NIL})		// decrescimo
			AADD(aTit , {"E1_MULTNAT"	,"2"								, NIL})		
	
			AAdd( __aNovosTit, {oSubFO2:GetValue("FO2_PREFIX"), oSubFO2:GetValue("FO2_NUM"), oSubFO2:GetValue("FO2_PARCEL"), oSubFO2:GetValue("FO2_TIPO")} )
	
			AADD(aTit , {"E1_BCOCHQ"	,oSubFO2:GetValue("FO2_BANCO")		, NIL})
			AADD(aTit , {"E1_AGECHQ"	,oSubFO2:GetValue("FO2_AGENCI")		, NIL})
			AADD(aTit , {"E1_CTACHQ"	,oSubFO2:GetValue("FO2_CONTA")		, NIL})



			aAdd(__aRelNovos, {	xFilial("SE1")										,;	//01-Filial 
									cNumTitulo											,;	//02-Nro do Titulo
						       		oSubFO2:GetValue("FO2_PREFIX")									,;	//03-Prefixo
						       		oSubFO2:GetValue("FO2_PARCEL")											,;	//04-Parcela
						       		oSubFO2:GetValue("FO2_TIPO")		 										,;	//05-Tipo
						       		oSubFO0:GetValue("FO0_CLIENT")											,;	//06-Cliente
						       		oSubFO0:GetValue("FO0_LOJA")													,;	//07-Loja
						       		Dtos(dDatabase)										,;	//08-Emissao
						       		Dtos(DataValida(oSubFO2:GetValue("FO2_VENCTO"),.T.))				,;	//09-Vencimento
						       		xMoeda(oSubFO2:GetValue("FO2_VLPARC"), oSubFO0:GetValue("FO0_MOEDA"), 1, dDataBase)			,;	//10-Valor Original
						       		oSubFO2:GetValue("FO2_VLPARC")									,;	//11-Saldo
						       		0													,;	//12-Multa
						       		0													,;	//13-Juros
						       		0													,;	//14-Desconto
						       		oSubFO2:GetValue("FO2_VLPARC")										,;	//15-Valor Recebido
						       		oSubFO2:GetValue("FO2_NUMCH")									,;	//16-Numero do cheque
						       		oSubFO2:GetValue("FO2_BANCO") 									,;	//17-Banco
						       		oSubFO2:GetValue("FO2_AGENCI") 									,;	//18-Agencia
						       		oSubFO2:GetValue("FO2_CONTA") 									,;	//19-Conta
						       		oSubFO2:GetValue("FO2_NUMCH") 									,;	//20-nro. do cheque
						       		oSubFO2:GetValue("FO2_VALOR") 									})	//21-valor do cheque			


			If lIntPFS
				AADD(aTit , {"E1_JURFAT", cJurFat, NIL})	
			EndIf
			
			//To Do - Ver com Berto	
			If GetNewPar("MV_RMCLASS", .F.) //Integracao Protheus X RM Classis Net (RM Sistemas)
				aAdd(aTit , {'E1_NUMRA'	, cNumRA		, Nil})
				aAdd(aTit , {'E1_IDAPLIC'	, nIDAPLIC		, Nil})
				aAdd(aTit , {'E1_TURMA'	, cTurma		, Nil})
				aAdd(aTit , {'E1_PERLET'	, cPeriodoLet	, Nil})
				aAdd(aTit , {'E1_PRODUTO'	, cProdClass	, Nil})
				aAdd(aTit , {'E1_CONTRAT'	, cContrato		, Nil})
			EndIf
			
			If lIrPjBxCr
				If "IRRF" $ cIrBxCr .and. nIrrf > 0
					AADD(aTit , {"E1_IRRF"   ,  nIrrf			, NIL})
				Endif
			ElseIf lMata460
				AADD(aTit , {"E1_IRRF"   ,  nIrrf				, NIL})			
			Endif
	
			//639.04 Base Impostos diferenciada
			If lBaseImp .and. aDadosIR[2] > 0
				AADD(aTit , {"E1_BASEIRF"  ,  ABS(nBaseImp) 	, NIL})
			Endif

			nPropImp := oSubFO2:GetValue("FO2_TOTAL") / nTotLiq

			//Cálculo diferenciado dos impostos - MV_RTIPFIN
			If lRTipFin
				If nCntFor == 1
					aAdd(aTit, {'E1_IRRF'	, aValorImp[04]	, Nil})
					aAdd(aTit, {'E1_INSS'	, aValorImp[05]	, Nil})
					aAdd(aTit, {'E1_ISS'	, aValorImp[06]	, Nil})
					
					aAdd(aTit, {'E1_BASEIRF', aBaseImp[04]	, Nil})
					aAdd(aTit, {'E1_BASEINS', aBaseImp[05]	, Nil})
					aAdd(aTit, {'E1_BASEISS', aBaseImp[06]	, Nil})
				Else
					aAdd(aTit, {'E1_IRRF'	, 0, Nil})
					aAdd(aTit, {'E1_ISS'	, 0, Nil})
					aAdd(aTit, {'E1_INSS'	, 0, Nil})
					aAdd(aTit, {'E1_BASEIRF', 0, Nil})
					aAdd(aTit, {'E1_BASEINS', 0, Nil})
					aAdd(aTit, {'E1_BASEISS', 0, Nil})
				EndIf
			Else
				// [4]IR | [5]INSS | [6]ISS
				If nCntFor != oSubFO2:Length() 
					nValorIrf := Round(NoRound(aValorImp[04] * nPropImp,3),2)
					nValorIns := Round(NoRound(aValorImp[05] * nPropImp,3),2)
					nValorIss := Round(NoRound(aValorImp[06] * nPropImp,3),2)
					
					nTotValIrf += nValorIrf 
					nTotValIns += nValorIns
					nTotValIss += nValorIss
					
					nBaseIrf := Round(NoRound(aBaseImp[04] * nPropImp,3),2)
					nBaseIns := Round(NoRound(aBaseImp[05] * nPropImp,3),2)
					nBaseIss := Round(NoRound(aBaseImp[06] * nPropImp,3),2)		
		
					nTotBaseIrf += nBaseIrf 
					nTotBaseIns += nBaseIns
					nTotBaseIss += nBaseIss
				Else
					nValorIrf := aValorImp[04] - nTotValIrf
					nValorIns := aValorImp[05] - nTotValIns
					nValorIss := aValorImp[06] - nTotValIss
					
					nBaseIrf := aBaseImp[04] - nTotBaseIrf
					nBaseIns := aBaseImp[05] - nTotBaseIns 
					nBaseIss := aBaseImp[06] - nTotBaseIss 					
				EndIf
				
				aAdd(aTit, {'E1_IRRF'	, nValorIrf, Nil})
				aAdd(aTit, {'E1_INSS'	, nValorIns, Nil})
				aAdd(aTit, {'E1_ISS'	, nValorIss, Nil})			
				
				aAdd(aTit, {'E1_BASEIRF', nBaseIrf, Nil})
				aAdd(aTit, {'E1_BASEINS', nBaseIns, Nil})
				aAdd(aTit, {'E1_BASEISS', nBaseIss, Nil})
			EndIf
			
			// [1]PIS | [2]COFINS | [3]CSLL
			If nCntFor != oSubFO2:Length() 
				nValorPis := Round(NoRound(aValorImp[01] * nPropImp,3),2)
				nValorCof := Round(NoRound(aValorImp[02] * nPropImp,3),2)
				nValorCsl := Round(NoRound(aValorImp[03] * nPropImp,3),2)
				
				nTotValPis += nValorPis 
				nTotValCof += nValorCof
				nTotValCsl += nValorCsl
				
				nBasePis := Round(NoRound(aBaseImp[01] * nPropImp,3),2)
				nBaseCof := Round(NoRound(aBaseImp[02] * nPropImp,3),2)
				nBaseCsl := Round(NoRound(aBaseImp[03] * nPropImp,3),2)		
	
				nTotBasePis += nBasePis 
				nTotBaseCof += nBaseCof
				nTotBaseCsl += nBaseCsl
			Else
				nValorPis := aValorImp[01] - nTotValPis
				nValorCof := aValorImp[02] - nTotValCof
				nValorCsl := aValorImp[03] - nTotValCsl
				
				nBasePis := aBaseImp[01] - nTotBasePis
				nBaseCof := aBaseImp[02] - nTotBaseCof 
				nBaseCsl := aBaseImp[03] - nTotBaseCsl 					
			EndIf
			
			aAdd(aTit, {'E1_PIS'	, nValorPis, Nil})
			aAdd(aTit, {'E1_COFINS'	, nValorCof, Nil})
			aAdd(aTit, {'E1_CSLL'	, nValorCsl, Nil})
			
			aAdd(aTit, {'E1_BASEPIS', nBasePis, Nil})
			aAdd(aTit, {'E1_BASECOF', nBaseCof, Nil})
			aAdd(aTit, {'E1_BASECSL', nBaseCsl, Nil})
			
			aAdd(aTit, {'E1_NUMBCO' , oSubFO2:GetValue("FO2_NOSNUM")  ,Nil})
			aAdd(aTit, {'E1_CODBAR' , oSubFO2:GetValue("FO2_CODBAR")  ,Nil})
			aAdd(aTit, {'E1_CCD'    ,oSubFO2:GetValue('FO2_CCDEBITO') ,NIL})
			aAdd(aTit, {'E1_CCC'    ,oSubFO2:GetValue('FO2_CCCREDITO'),NIL})
			aAdd(aTit, {'E1_DEBITO' ,oSubFO2:GetValue('FO2_CTDEBITO') ,NIL})
			aAdd(aTit, {'E1_CREDIT' ,oSubFO2:GetValue('FO2_CTCREDITO'),NIL})
			aAdd(aTit, {'E1_ITEMD'  ,oSubFO2:GetValue('FO2_ITDEBITO') ,NIL})
			aAdd(aTit, {'E1_ITEMC'  ,oSubFO2:GetValue('FO2_ITCREDITO'),NIL})
			aAdd(aTit, {'E1_CLVLDB' ,oSubFO2:GetValue('FO2_CLDEBITO') ,NIL})
			aAdd(aTit, {'E1_CLVLCR' ,oSubFO2:GetValue('FO2_CLCREDITO'),NIL})
			aAdd(aTit, {'E1_NUMRA'  ,oSubFO2:GetValue('FO2_REGACAD')  ,NIL})
			aAdd(aTit, {'E1_PERLET' ,oSubFO2:GetValue('FO2_PERACAD')  ,NIL})
			aAdd(aTit, {'E1_IDAPLIC',oSubFO2:GetValue('FO2_MATAPLI')  ,NIL})
			aAdd(aTit, {'E1_TURMA'  ,oSubFO2:GetValue('FO2_CLASSE')   ,NIL})
			
			
			If lOpcAuto .And. cMarca <> NIL
				
				aAuxRet := IntProInt(oSubFO2:GetValue('FO2_IDTPROD'), cMarca, /*Versão*/)
							
				If aAuxRet[1]
					
					aAdd(aTit, { "E1_PRODUTO", aAuxRet[2][3] , NIL})
					
				EndIf
			
			Else
			
				aAdd(aTit, { "E1_PRODUTO", oSubFO2:GetValue('FO2_IDTPROD') , NIL})
				
			EndIf
			//Cálculo diferenciado dos impostos - MV_RTIPFIN
			SetFunName("FINA460")	

			MSExecAuto({|A,B,C,D,E,F,G,H| FINA040(A,B,C,D,E,F,G,H)}, aTit, 3, , , , , , aVaTit)		
	      
			//Verifica se a gravacao ocorreu normalmente
			If lMsErroAuto
				lRet:= .F.
				MOSTRAERRO() 
				DisarmTransaction()
				Exit
			EndIf
	
			If lUsaFlag .AND. lPadrao .AND. MV_PAR01 == 1 // Armazena em aFlagCTB para atualizar no modulo Contabil
				aAdd( aFlagCTB, {"E1_LA", "S", "SE1", SE1->( Recno() ), 0, 0, 0} )
			Else
				RecLock("SE1",.F.)
					SE1->E1_LA := Iif(lPadrao .and. mv_par01==1,"S","")
				SE1->( MsUnLock() )
			EndIf
			
			nValorTotal+= SE1->E1_VLCRUZ
			
			//Rastreamento - Gerados
			If lRastro
				aadd(aRastroDes,{	SE1->E1_FILIAL, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA,;
									SE1->E1_TIPO, SE1->E1_CLIENTE, SE1->E1_LOJA,SE1->E1_VALOR } )
			EndIf			
			
			If Alltrim(oSubFO2:GetValue("FO2_TIPO")) == Alltrim(MVCHEQUE) .And. lGrvSEF
				// Se o cheque nao existir no cadastro
				If SEF->(	!MsSeek(xFilial("SEF") + "R" + oSubFO2:GetValue("FO2_BANCO") + oSubFO2:GetValue("FO2_AGENCI") + ;
							oSubFO2:GetValue("FO2_CONTA") + oSubFO2:GetValue("FO2_NUMCH") + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
					
					RecLock("SEF",.T.)
			  		SEF->EF_FILIAL		:= xFilial("SEF")
			  		SEF->EF_BANCO		:= oSubFO2:GetValue("FO2_BANCO") // Banco
			  		SEF->EF_AGENCIA		:= oSubFO2:GetValue("FO2_AGENCI") // Agencia
			  		SEF->EF_CONTA		:= oSubFO2:GetValue("FO2_CONTA") // Conta
			  		SEF->EF_NUM			:= oSubFO2:GetValue("FO2_NUMCH") // nro. do cheque
			  		SEF->EF_VALOR		:= oSubFO2:GetValue("FO2_TOTAL") // valor do cheque			
			  		SEF->EF_VALORBX		:= oSubFO2:GetValue("FO2_TOTAL") // valor do cheque		
			  		SEF->EF_CPFCNPJ		:= Posicione("SA1",1,xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA, "A1_CGC")	
			  		SEF->EF_EMITENT		:= oSubFO2:GetValue("FO2_EMITEN") // Emitente
			  		SEF->EF_DATA		:= dDataBase
			  		SEF->EF_VENCTO		:= oSubFO2:GetValue("FO2_VENCTO") // data de vencimento
			  		SEF->EF_HIST		:= OemToAnsi(STR0041) // "Chq. gerado pela liquidacao"
					SEF->EF_CLIENTE		:= SE1->E1_CLIENTE
					SEF->EF_LOJACLI		:= SE1->E1_LOJA
			  		SEF->EF_PREFIXO		:= SE1->E1_PREFIXO
					SEF->EF_TITULO		:= SE1->E1_NUM
					SEF->EF_PARCELA		:= SE1->E1_PARCELA
					SEF->EF_TIPO		:= SE1->E1_TIPO
					SEF->EF_CART		:= "R"
					SEF->EF_ORIGEM		:= "FINA460"
					// Grava o identificador de que o cheque ja foi utilizado na baixa, devido as
					// baixas parciais, pois nas baixas futuras esses cheques nao podem mais serem utilizados
					// na geracao do movimento bancario
					If cSldBxCr <> "C"
						SEF->EF_USADOBX := "S"
					Endif	
				
					// Ponto de Entrada que permite gravação de campos do usuário
					If lF460GSEF
						ExecBlock( "F460GRVSEF" )
	 				EndIf
	 						
					SEF->( MsUnlock() )
				EndIf
			EndIf
	
			If lf460Val
				ExecBlock("F460VAL",.f.,.f.,aComplem)
			EndIf
			
			// Contabiliza On Line
			If mv_par01 == 1 .and. !lCtbPls 
			
				If !lHeadProva .and. lPadrao
					nHdlPrv := HeadProva( cLote, "FINA460", Substr( cUsuario, 7, 6 ), @cArquivo )
	
					lHeadProva := .T.
				EndIf
	
				If lPadrao
					nTotal += DetProva( nHdlPrv, cPadrao, "FINA460", cLote, /*nLinha*/, /*lExecuta*/, /*cCriterio*/,;
				         	           /*lRateio*/, /*cChaveBusca*/, /*aCT5*/, /*lPosiciona*/, @aFlagCTB, /*aTabRecOri*/, /*aDadosProva*/ ) 
					If UsaSeqCor()
						AADD(aDiario,{"SE1",SE1->(recno()),cCodDiario,"E1_NODIA","E1_DIACTB"}) 
					Endif 
				
				EndIf
			EndIf
		Endif
	Next nCntFor	
	
	//Integração via Mensagem Única
	If FWHasEAI('FINA460',.T.,,.T.)
		FWIntegDef('FINA460')
	EndIf
	
	
	VALOR := 0
	
	VALOR := nValorTotal
	
	If lContabiliza .AND. lPadrao 
	
		//Desposiciono SE1 para nao duplicar
		nSe1Rec := SE1->(RECNO())
		SE1->(dbGoBottom())
		SE1->(dbSkip())
	
		//Contabilizo totalizador - VALOR
		nTotal += DetProva( nHdlPrv, cPadrao, "FINA460", cLote, /*nLinha*/, /*lExecuta*/, /*cCriterio*/, /*lRateio*/,;
					/*cChaveBusca*/, /*aCT5*/, /*lPosiciona*/, @aFlagCTB, /*aTabRecOri*/,/*aDadosProva*/ )
	
		//Reposiciono SE1
		SE1->(DBGOTO(nSe1Rec))
	
	EndIf
EndIf

//
// Gravação do Modelo após a geração da SE1 caso seja Efetivar Liquidação
//
If _nOper == OPER_LIQUIDAR .AND. lVersao
	_nOper := OPER_ALTERA
EndIf

If _nOper == OPER_INCLUI .AND. lRet
	
	For nCount:= 1 To oSubFO1:Length()
		oSubFO1:GoLine(nCount)
		
		If !oSubFO1:GetValue("FO1_MARK")
			oSubFO1:DeleteLine()
		EndIf
		
	Next nCount
	
	oSubFO1:GoLine(1)
	
	If oModel:VldData()
		lRet := FWFormCommit(oModel)
	Else
		lRet := .F.
		cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[6])
		Help(" ",1,"F460ACommit",, cLog, 1, 0) // "Não é possível liquidar um processo que esteja Bloqueado, Cancelado, Gerado ou Encerrado."
		DisarmTransaction()
	EndIf
	
ElseIf _nOper == OPER_ALTERA .AND. lRet

	cVerAnt	:= oSubFO0:GetValue("FO0_VERSAO")
	cVerNova:= Soma1( oSubFO0:GetValue("FO0_VERSAO"), , .F., .T. )
	oSubFO0:LoadValue( "FO0_VERSAO", cVerNova )
	
	For nCount:= 1 To oSubFO1:Length()
		oSubFO1:GoLine(nCount)
		oSubFO1:LoadValue( "FO1_VERSAO", cVerNova )
	Next nCount
	oSubFO1:GoLine(1)
	
	For nCount:= 1 To oSubFO2:Length()
		oSubFO2:GoLine(nCount)
		oSubFO2:LoadValue( "FO2_VERSAO", cVerNova )
	Next nCount
	oSubFO1:GoLine(1)
	
	If oModel:VldData()
		
		FO0->(RecLock("FO0", .F.))
			FO0->FO0_BKPSTT := oSubFO0:GetValue( "FO0_STATUS" )
			FO0->FO0_STATUS := "5"
		FO0->(MsUnlock())
		
		lRet:= FA460GRV(oModel)
		
	Else
		cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[6])
		DisarmTransaction()
	EndIf
	
ElseIf _nOper == OPER_BLOQUEAR .AND. lRet
	
	oSubFO0:LoadValue( "FO0_BKPSTT", oSubFO0:GetValue( "FO0_STATUS" ) )
	oSubFO0:LoadValue( "FO0_STATUS", "2" )
	
	If oModel:VldData()
		lRet := FWFormCommit(oModel)
	Else
		cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[6])
		DisarmTransaction()
	EndIf
	
ElseIf _nOper == OPER_DESBLOQUEAR .AND. lRet
	
	oSubFO0:LoadValue( "FO0_BKPSTT", oSubFO0:GetValue( "FO0_STATUS" ) )
	oSubFO0:LoadValue( "FO0_STATUS", "1" )
		
	If oModel:VldData()
		lRet := FWFormCommit(oModel)
	Else
		cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[6])
		DisarmTransaction()
	EndIf
	
ElseIf _nOper == OPER_EFETIVAR .AND. lRet
	
	If lRecalcula 
		cVerAnt	:= oSubFO0:GetValue("FO0_VERSAO")
		cVerNova:= Soma1( oSubFO0:GetValue("FO0_VERSAO"), , .F., .T. )
		oSubFO0:LoadValue( "FO0_VERSAO", cVerNova )
	
		For nCount:= 1 To oSubFO1:Length()
			oSubFO1:GoLine(nCount)
			oSubFO1:LoadValue( "FO1_VERSAO", cVerNova )
		Next nCount
		oSubFO1:GoLine(1)
	
		For nCount:= 1 To oSubFO2:Length()
			oSubFO2:GoLine(nCount)
			oSubFO2:LoadValue( "FO2_VERSAO", cVerNova )
		Next nCount
		oSubFO1:GoLine(1)
	
		If oModel:VldData()			
			
			FO0->(RecLock("FO0", .F.))
			FO0->FO0_BKPSTT := oSubFO0:GetValue( "FO0_STATUS" )
			FO0->FO0_STATUS := "5"
			FO0->(MsUnlock())
			lRet:= FA460GRV(oModel)
		Else
			cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
			cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
			cLog += cValToChar(oModel:GetErrorMessage()[6])
			DisarmTransaction()
		EndIf
	
	Else
		oSubFO0:LoadValue( "FO0_BKPSTT", oSubFO0:GetValue( "FO0_STATUS" ) )
		oSubFO0:LoadValue( "FO0_STATUS", "4" )
	
		If oModel:VldData()
			lRet := FWFormCommit(oModel)
		Else
			cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
			cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
			cLog += cValToChar(oModel:GetErrorMessage()[6])
			DisarmTransaction()
		EndIf
	EndIf

ElseIf _nOper == OPER_LIQUIDAR .AND. lRet

	oSubFO0:LoadValue( "FO0_BKPSTT", oSubFO0:GetValue( "FO0_STATUS" ) )
	oSubFO0:LoadValue( "FO0_STATUS", "4" )
	
	For nCount:= 1 To oSubFO1:Length()
		oSubFO1:GoLine(nCount)
		
		If !oSubFO1:GetValue("FO1_MARK")
			oSubFO1:DeleteLine()
		EndIf
		
	Next nCount
	
	oSubFO1:GoLine(1)
	
	If oModel:VldData()
		lRet := FWFormCommit(oModel)
	Else
		cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[6])
		DisarmTransaction()
	EndIf

ElseIf _nOper == OPER_RELIQUIDAR .AND. lRet

	oSubFO0:LoadValue( "FO0_BKPSTT", oSubFO0:GetValue( "FO0_STATUS" ) )
	oSubFO0:LoadValue( "FO0_STATUS", "4" )//FO0->FO0_STAANT
	
	If oModel:VldData()
		lRet := FWFormCommit(oModel)
	Else
		cLog := cValToChar(oModel:GetErrorMessage()[4]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[5]) + ' - '
		cLog += cValToChar(oModel:GetErrorMessage()[6])
		DisarmTransaction()
	EndIf

EndIf

//------------------------------------------------------------------------------------------------
// Se a operação for de Liquidar, significa que o facilitador (FO0_EFETIVA = '1') foi utilizado,
// sendo assim, o processo de efetivação do Financeiro e do TMK precisam ser chamados.
//------------------------------------------------------------------------------------------------
If _nOper == OPER_LIQUIDAR .And. !FwIsInCallStack("F460AltSim") .And. !FwIsInCallStack("TA45GerLiq").AND. !FwIsInCallStack("FINA460") .AND. !FwIsInCallStack("FINI460") .and. !lOpcAuto
	F460AEfet()
	If FindFunction("TK271AtuRod")
		TK271AtuRod( M->ACF_CODIGO )
	EndIf
EndIf

//------------------------------------------------------------
// Atualiza Parametro de Ultimo Numero de Liquidacao
// Somente se nao existir o ponto de entrada, pois o mesmo 
// ja atualiza o parametro                                 ³
//------------------------------------------------------------
If !lF460Num     
	cLiquid := FO0->FO0_NUMLIQ
	If GetMv("MV_NUMLIQ",,.T.) < cLiquid
		PutMv("MV_NUMLIQ", cLiquid)
	Endif
Endif

// Finaliza controle de transacao
End Transaction

If lRet .AND. (_nOper == OPER_EFETIVAR .OR. _nOper == OPER_LIQUIDAR .OR. _nOper == OPER_RELIQUIDAR) //nOpcx <> 7
	If nTotal > 0
		RodaProva(  nHdlPrv, nTotal)
					
		lDigita	:=IIF(mv_par02==1,.T.,.F.)
		lAglutina:=IIF(mv_par03==1,.T.,.F.)
		
		cA100Incl( cArquivo, nHdlPrv, 3, cLote, lDigita, lAglutina, /*cOnLine*/, /*dData*/, /*dReproc*/, @aFlagCTB, /*aDadosProva*/, aDiario )
		aFlagCTB := {}  // Limpa o coteudo apos a efetivacao do lancamento
		
	EndIf
	
	VALOR := 0
	
	If Existblock("F460CTB")		// ponto apos a contabilizacao
		Execblock("F460CTB",.F.,.F.)
	EndIf
	
	//Gravacao do rastreamento
	If lRastro
		FINRSTGRV(2, "SE1", aRastroOri, aRastroDes, nValProces) 
	EndIf
EndIf

//Inicia variável de controle SERASA
If FindFunction("F770IniSer")
	F770IniSer()
EndIf	

cFilAnt := cFilAtu
lMostraVA	:= .T.
aVaTitGer	:= F460CLEARVA()

//Faz a impressao do Recibo de pagamento
If lImpLjRe .And. (lLojrRec .Or. lULOJRREC) 
    If Len(__aRelBx) > 0
        aAreaSe1 := SE1->(GetArea())
        aAreaSe5 := SE5->(GetArea())
        aAreaRec := GetArea()
        
        If lULOJRREC
            //Fonte não será mais padrao mas sim um RDMake padrão.
            U_LOJRRecibo("", "", __aRelBx, Nil, __aRelNovos)
        Else
            LOJRREC("", "", __aRelBx, Nil, __aRelNovos)
        EndIf
        
        RestArea(aAreaSe1)
        RestArea(aAreaSe5)
        RestArea(aAreaRec)
    EndIf
EndIf



Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F460AIncl() //Inclusão de Simulação
Rotina que realiza a inclusão de um simulação de liquidação FINA460A.

@author Diego Santos
@since 19/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460AIncl()

Local nOpcx			:= OPER_INCLUI
Local cAliasTMP		:= GetNextAlias()

Local cMvJurTipo	:= SuperGetMv("MV_JURTIPO",,"")  // calculo de Multa do Loja , se JURTIPO == L
Local lMulLoj		:= SuperGetMv("MV_LJINTFS", ,.F.) //Calcula multa conforme regra do loja, se integração com financial estiver habilitada

Local aCpoBro		:= 	{	{ "FO1_MARK"  ,, " "    ,"@!"},;							
							{ "FO1_SALDO" ,, FO1->(RetTitle("FO1_SALDO"))	,"@E 999,999,999.999"},;	//Saldo negociado
							{ "FO1_TXJUR" ,, FO1->(RetTitle("FO1_TXJUR"))	,"@E 99.99"},;  			//Taxa de Juros
							{ "FO1_VLJUR" ,, FO1->(RetTitle("FO1_VLJUR"))	,"@E 9,999,999,999.99"},;  	//Valor do juros
							{ "FO1_TXMUL" ,, FO1->(RetTitle("FO1_TXMUL"))	,"@E 99.99"},;  			//Taxa da multa
							{ "FO1_VLMUL" ,, FO1->(RetTitle("FO1_VLMUL"))	,"@E 9,999,999,999.99"},;  	//Valor da multa
							{ "FO1_DESCON",, FO1->(RetTitle("FO1_DESCON"))	,"@E 9,999,999,999.99"},;  	//Descontos
							{ "FO1_ACRESC",, FO1->(RetTitle("FO1_ACRESC"))	,"@E 9,999,999,999.99"},;  	//Acrescimos
							{ "FO1_DECRES",, FO1->(RetTitle("FO1_DECRES"))	,"@E 9,999,999,999.99"},;  	//Decrescimos
							{ "FO1_VLABT" ,, FO1->(RetTitle("FO1_VLABT"))	,"@E 9,999,999,999.99"},;	//Valor abatido
							{ "FO1_TOTAL" ,, FO1->(RetTitle("FO1_TOTAL"))	,"@E 9,999,999,999.99"},;   //Total 							
							{ "FO1_FILORI",, FO1->(RetTitle("FO1_FILORI"))	,"@!"},;  					//Filial de Origem	
							{ "FO1_MOEDA" ,, FO1->(RetTitle("FO1_MOEDA"))	,"@!"},;					//Moeda
							{ "FO1_TXMOED",, FO1->(RetTitle("FO1_TXMOED"))	,"@E 99.99"},;  			//Taxa da moeda 							
							{ "FO1_VALCVT",, SE1->(RetTitle("E1_VALOR"))	,"@E 9,999,999,999.99"},; 	//Valor convertido na moeda							
							{ "FO1_PREFIX",, SE1->(RetTitle("E1_PREFIXO"))	,"@X"},;   					//Prefixo
							{ "FO1_NUM"   ,, SE1->(RetTitle("E1_NUM"))		,"@!"},; 					//Número do título
							{ "FO1_PARCEL",, SE1->(RetTitle("E1_PARCELA"))	,"@!"},;  					//Parcela
							{ "FO1_TIPO"  ,, SE1->(RetTitle("E1_TIPO"))		,"@!"},;					//Tipo
							{ "FO1_NATURE",, SE1->(RetTitle("E1_NATUREZ"))	,"@!"},;	 				//Natureza
							{ "FO1_CLIENT",, SE1->(RetTitle("E1_CLIENTE"))	,"@!"},;  					//Cliente
							{ "FO1_LOJA"  ,, SE1->(RetTitle("E1_LOJA"))		,"@!"},;  					//Loja do cliente
							{ "FO1_EMIS"  ,, SE1->(RetTitle("E1_EMISSAO"))	,"@D"},;  					//Dt. Emissão
							{ "FO1_VENCTO",, SE1->(RetTitle("E1_VENCTO"))	,"@D"},;  					//Dt. de vencimento
							{ "FO1_VENCRE",, SE1->(RetTitle("E1_VENCREA"))	,"@D"},;  					//Dt. de vencimento
							{ "FO1_BAIXA" ,, SE1->(RetTitle("E1_NUM"))		,"@D"},;  					//Dt. Baixa
							{ "FO1_VLBAIX",, SE1->(RetTitle("E1_VALLIQ"))	,"@E 9,999,999,999.99"},; 	//Valor baixado
							{ "FO1_HIST"  ,, SE1->(RetTitle("E1_HIST"))		,"@!"}}  					//Histórico
							
Local nTamLiq    		:= TamSX3("E1_NUMLIQ")[1]							
							
Private cLiquid			:= Space(nTamLiq)
Private cCliente 		:= Criavar ("E1_CLIENTE",.F.)
Private cLoja    		:= Criavar ("E1_LOJA",.F.)
Private cCli460			:= ""
Private cCliDE			:= Criavar ("E1_CLIENTE",.F.)
Private cLojaDE  		:= Criavar ("E1_LOJA",.F.)
Private cCliAte 		:= Criavar ("E1_CLIENTE",.F.)
Private cLojaAte 		:= Criavar ("E1_LOJA",.F.)
Private cNomeCli		:= CriaVar ("E1_NOMCLI")
Private cNatureza		:= Criavar ("E1_NATUREZ")
Private cTipo			:= Criavar ("E1_TIPO")
Private cCondicao		:= Space(3)			// numero de parcelas automaticas
Private cNumDe			:= CriaVar("E1_NUM")
Private cNumAte			:= CriaVar("E1_NUM")
Private cPrefDe			:= CriaVar("E1_PREFIXO")
Private cPrefAte		:= CriaVar("E1_PREFIXO")
Private cMarca			:= GetMark()
Private cParc460		:= F460Parc()		// controle de parcela (E1_PARCELA)
Private aTmpFil			:= {} 
Private cChvRaNDoc  	:= ""
Private cTurma	 		:= ""
Private cCodDiario		:= ""    
Private nUsado2			:= 0
Private nIntervalo		:= 1
Private nMoeda			:= 1
Private nValor	 		:= 0
Private nQtdTit 		:= 0
Private nValorMax		:= 0				// valor maximo de liquidacao (digitado)
Private nValorDe		:= 0 			   	// valor inicial dos titulos
Private nValorAte		:= 9999999999.99 	// Valor final dos titulos
Private nValorLiq		:= 0				// valor da liquidacao ap¢s mBrowse
Private nNroParc		:= 0				// numero de parcelas digitadas
Private nPosAtu			:= 0
Private nPosAnt			:= 9999
Private nColAnt			:= 9999
Private nValorAcr		:= 0				// valor da liquidacao ap¢s mBrowse
Private nValorDcr		:= 0				// valor da liquidacao ap¢s mBrowse
Private nValorTot		:= 0
Private nSaldoBx		:= 0
Private nIDAPLIC 		:= 0				//Integracao Protheus x RM Classis
Private nContrato   	:= 0
Private dData460I 		:= dDataBase
Private dData460F 		:= dDataBase
Private aHeader 		:= {}
Private aCols  			:= {}
Private aDiario 		:= {}
Private lInverte		:= .F.
Private lReliquida 		:= .F. //Exclusivo para a simulação FINA460A.
Private oGet
Private oValorLiq
Private oValorAcr
Private oValorDcr
Private oValorTot
Private oNroParc
Private oCliAte
Private oLojaAte
Private cMoeda460		:= ""
Private cOutrMoed		:= STR0061 //"2 - Nao Considera"
														
//-------------------------------------------------------------------
// Inicializa array com as moedas existentes.					 
//-------------------------------------------------------------------
 
DbSelectArea("SE1")
cAlias    	:= "SE1"
cCliente  	:= FO0->FO0_CLIENT
cCli460		:= cCliente
cLoja     	:= FO0->FO0_LOJA
cCliDE 		:= FO0->FO0_CLIENT
cLojaDE   	:= FO0->FO0_LOJA
cCliAte   	:= FO0->FO0_CLIENTE
cLojaAte  	:= FO0->FO0_LOJA
dData460I 	:= dDataBase
dData460F 	:= dDataBase
If Empty(cPrefAte)
	cPrefAte := Replicate("Z",TamSx3("E1_PREFIXO")[1])
EndIf
If Empty(cNumAte)
	cNumAte := Replicate("Z",TamSx3("E1_NUM")[1])
EndIf

M->E1_TIPO := cTipo

If cMvJurTipo == "L" .Or. lMulLoj
	aAdd( aCpoBro , {"MULTALJ",,OemToAnsi(STR0063),"@E 9,999,999,999.99"} ) //"Juros" 
EndIf
															
lRet := F460BuscSE1(cAliasTMP,nOpcx,aCpoBro, @cAliasTMP )

If lRet
	lRet := F460SelTit(@cAliasTMP,nOpcx)
EndIf
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F460AltSim() //Alteração de Simulação
Rotina que realiza a alteração e versionamento da um simulação de liquidação FINA460A.

@author Pâmela Bernardo
@since 21/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460AltSim()

Local cPrograma     	:= ""
Local nOperation 		:= MODEL_OPERATION_UPDATE
Local aEnableButtons 	:= {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,OemToAnsi(STR0065)},{.T.,OemToAnsi(STR0042)},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil} }//"Salvar Simulação" //"Fechar"
Local lRet				:= .T.
Local oModelLiq
			
_nOper			:= OPER_ALTERA
oModelLiq 		:= FWLoadModel("FINA460A")//Carrega estrutura do model

oModelLiq:SetOperation( MODEL_OPERATION_UPDATE ) //Define operação de inclusao
oModelLiq:Activate()//Ativa o model

If FO0->FO0_STATUS == "1" .AND. F460ARec(oModelLiq)       //Recalculo Realizado.
	cTitulo      	:= OemToAnsi(STR0046) //"Alterar Simulação" 	
	cPrograma    	:= 'FINA460A'
	__lUserButton  	:= .T.
	bCancel      	:=  { |oModelLiq| F460NoAlt(oModelLiq)}
	FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } ,/*bOk*/ , /*nPercReducao*/, aEnableButtons, bCancel , /*cOperatId*/, /*cToolBar*/,oModelLiq )
	_lUserButton 	:= .F.
	oModelLiq:Deactivate()
	oModelLiq:Destroy
	oModelLiq := NIL
	
Else
	oModelLiq:Deactivate()
	oModelLiq:Destroy
	oModelLiq := NIL
	Help(" ",1,"F460ALTSIM",,OemToAnsi(STR0062), 1, 0) // "Não é possível alterar um processo que esteja Bloqueado, Cancelado, Gerado, Vencido ou Encerrado."
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F460VerSim() //Visualização de Simulação
Rotina que realiza a visualização da simulação de liquidação FINA460A.

@author Pâmela Bernardo
@since 21/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460VerSim()


Local cPrograma     	:= ""
Local nOperation 		:= MODEL_OPERATION_UPDATE
Local aEnableButtons 	:= {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,OemToAnsi(STR0042)},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} //"Fechar"
Local lRet				:= .T.
				
_nOper			:= OPER_VISUALIZAR
cTitulo      	:= OemToAnsi(STR0043) //"Visualizar Simulação" 	
cPrograma    	:= 'FINA460A'
__lUserButton  	:= .T.
bCancel      	:=  { |oModel| F460NoAlt(oModel)}
nRet         	:= FWExecView( cTitulo , cPrograma, nOperation, /*oDlg*/, {|| .T. } ,/*bOk*/ , /*nPercReducao*/, aEnableButtons, bCancel , /*cOperatId*/, /*cToolBar*/,/* oModel*/ )
__lUserButton  	:= .F.
			
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} F460NoAlt() //Visualização de Simulação
Rotina para inibir a pergunta se deseja salvar ou não a visualização da simulação.

@author Pâmela Bernardo
@since 21/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460NoAlt(oModel)

Local oView := FWViewActive()
	
oView:SetModified(.F.)

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} A460VldParc()

Função para validar as parcelas dos títulos a serem gerados

@author julio.teixeira
@since 26/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function A460VldParc()

Local lRet 		:= .T.
Local oModel 	:= FWModelActive()
Local oView 	:= FWViewActive()
Local oModelFO0 := oModel:GetModel('MASTERFO0')
Local oModelFO2 := oModel:GetModel('TITGERFO2')
Local cParcel	:= oModelFO2:GetValue("FO2_PARCEL")
Local cNum		:= oModelFO2:GetValue("FO2_NUM")
Local cTipo 	:= oModelFO2:GetValue("FO2_TIPO")
Local nLinAtu	:= oModelFO2:GetLine()
Local nX := 1

For nX := 1 to oModelFO2:Length()
	oModelFO2:GoLine(nX)
	If cNum+cParcel+cTipo == oModelFO2:GetValue("FO2_NUM")+oModelFO2:GetValue("FO2_PARCEL")+cTipo .AND. nX != nLinAtu .AND. lRet 
		oModel:SetErrorMessage("",,oModel:GetId(),"","F460VLDVEN",OemToAnsi(STR0064)+ cNum + " " + cParcel + " " + cTipo) //'Títulos com parcelas duplicadas. Verifique!'
		lRet := .F.		
		oModelFO2:GoLine(nLinAtu)
		oView:Refresh()
		Exit
	Endif 
Next nX

If !lRet
	oModelFO2:GoLine(nLinAtu)
	Return(lRet)
Endif

If nLinAtu == 1 .AND. lRet .And. !Empty(oModelFO0:GetValue("FO0_TIPO"))
	For nX := 2 to oModelFO2:Length()
		oModelFO2:GoLine(nX)
		cParcel := Soma1(cParcel)
		oModelFO2:LoadValue("FO2_PARCEL",cParcel)
	Next nX
Else
	oModelFO2:GoLine(nLinAtu)
	oModelFO2:LoadValue("FO2_PARCEL",cParcel)
Endif

If lRet 
	oModelFO2:GoLine(1)
	oView:Refresh()
	oModelFO2:GoLine(nLinAtu)
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F460ATime() //Timer tela de simulação
Rotina que irá controlar o tempo em que o usuário poderá permanecer com a 
tela de liquidação aberta.

@author Diego Santos
@since 26/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460ATime()

Local oView		:= FwViewActive()

Local nTimeOut  := Int(SuperGetMv("MV_FATOUT",.F.,900)*1000) 	//Estabelece 15 minutos para que o usuarios selecione - 
Local nTimeMsg  := Int(SuperGetMv("MV_MSGTIME",.F.,120)*1000) 	//Estabelece 02 minutos para exibir a mensagem para o usuário

Local oDlgMsg
Local oTimer2
Local lMsgOk	:= .F.

If !FwIsInCallStack("F460VerSim")

	DEFINE MSDIALOG oDlgMsg TITLE OemToAnsi(STR0056) From 10,10 To 18,45 OF oMainWnd	//"Atencao"
	oDlgMsg:lCentered := .T.
	
	@ 0.5, 1.8 Say OemToAnsi(STR0054)	FONT oDlgMsg:oFont Of oDlgMsg	//"Esta tela sera finalizada automaticamente em "
	@ 1.5, 1.8 Say AllTrim(Str(INT(((nTimeOut-nTimeMsg)/1000)/60))) + OemToAnsi(STR0055)	FONT oDlgMsg:oFont Of oDlgMsg	//" minuto(s), caso continue sem utilizacao."
	
	DEFINE SBUTTON FROM 40,55 TYPE 1 ACTION (lMsgOk := .T., oDlgMsg:End()) ENABLE OF oDlgMsg
	
	oTimer2:= TTimer():New((nTimeOut-nTimeMsg), {|| oDlgMsg:End() }, oDlgMsg)
	oTimer2:Activate()
	
	oDlgMsg:Activate()
	
	If !lMsgOk
		oView:SetModified(.F.)
		oView:ButtonCancelAction()
	EndIf
     
Endif
                                   	
Return

//-------------------------------------------------------------------
/*/
Função para retornar o valor total de tituloas a baixar

@author rodrigo.pirolo
@since 28/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Static Function TotValFO1(oSubFO1)

Local nCount	:= 0
Local nValTot	:= 0

For nCount:= 1 To oSubFO1:Length()
	oSubFO1:GoLine(nCount)
	
	If oSubFO1:GetValue("FO1_MARK")
		nValTot+= oSubFO1:GetValue("FO1_TOTAL")
	EndIf
	
Next nCount

Return nValTot

//-------------------------------------------------------------------
/*/{Protheus.doc} TotValFO2( oSubFO2 )
Função para retornar o valor a ser liquidado.

@author Jose.Gavetti
@since 06/02/2018
@version P12.1.17
/*/
//-------------------------------------------------------------------

Static Function TotValFO2(oSubFO2)

Local nCount	:= 0
Local nValTotLiq	:= 0

For nCount:= 1 To oSubFO2:Length()
	oSubFO2:GoLine(nCount)
	If !oSubFO2:IsDeleted()
		nValTotLiq+= oSubFO2:GetValue("FO2_VALOR")
	EndIf
Next nCount

Return nValTotLiq

//-------------------------------------------------------------------
/*/{Protheus.doc} F460ARec( oModel ) //Recalculo de Simulação.
Rotina que irá verificar se os títulos da simulação sofreram.
baixas parciais ou totais.

@author Diego Santos
@since 27/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Static Function F460ARec( oModel )

Local lRet 			:= .T.
Local nX
Local nY			:= 0 
Local oFO0			:= Nil
Local oFO1			:= Nil
Local cChaveFK7		:= ""
Local cChaveTit		:= ""
Local nLimVld   	:= SuperGetMV("MV_LMVLDLQ",.F.,0)
Local nTxMulta 		:= SuperGetMV("MV_LJMULTA",.F.,0)
Local nTxJuros  	:= SuperGetMV("MV_TXPER",.F.,0)
Local aRecalculo	:= {}

Local nOpcRec		:= 0
Local oDlgRec		:= Nil
Local oModelLiq		:= FWLoadModel("FINA460A")

If FwIsInCallStack("F460AltSim") .Or. FwIsInCallStack("F460AEfet")

	oFO0 := oModel:GetModel('MASTERFO0')
	oFO1 := oModel:GetModel('TITSELFO1')
	oFO2 := oModel:GetModel('TITSELFO2')
	
	For nX := 1 To oFO1:Length()
	
		oFO1:GoLine(nX)
		FK7->(DbSetOrder(1))
		If FK7->(MsSeek(xFilial("FK7",oFO1:GetValue("FO1_FILORI"))+ oFO1:GetValue("FO1_IDDOC")))
		
			cSE1Chv2:= FinFK7Key(FK7->FK7_CHAVE,"")
			If FwIsInCallStack("TMKA271D")		
				nSE1Des	:= oFO1:GetValue("FO1_DESCON") + oFO1:GetValue("FO1_DECRES") + oFO1:GetValue("FO1_DESJUR")
			Else
				nSE1Des	:= oFO1:GetValue("FO1_DESCON") + oFO1:GetValue("FO1_DECRES")			
			EndIf
		
			SE1->(DbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
			If SE1->(DbSeek(cSE1Chv2))
				If oFO1:GetValue("FO1_SALDO") <> SE1->E1_SALDO //Significa que houve alteração do saldo desde a criação da simulação.
					If SE1->E1_SALDO == 0
						aAdd( aRecalculo, { cSE1Chv2, SE1->E1_SALDO, nX, .F. } ) //Baixa Total
					Else
						aAdd( aRecalculo, { cSE1Chv2, SE1->E1_SALDO, nX, .T. } ) //Baixa Parcial							
					EndIf
				EndIf
			EndIf			
		EndIf
					
	Next nX
	
	//Verifica se algum item teve baixa parcial para efetuar o recalculo.
	For nY := 1 to Len(aRecalculo)
		If aRecalculo[nY][4]
			lRecalcula := .T.
			Exit
		EndIf
	Next
	
	//Se houve alguma baixa total e existe titulo sem baixa, deve recalcular a simulação
	If Len(aRecalculo) > 0 .And. ( Len(aRecalculo) < oFO1:Length())
		lRecalcula	:= .T.
	EndIf 
		
	If Len(aRecalculo) > 0
	
		If Len(aRecalculo) <= oFO1:Length() //Ainda existe saldo para se realizar o recalculo.
			
			DEFINE MSDIALOG oDlgRec TITLE OemToAnsi(STR0056) FROM 100,300 TO 210,750 PIXEL OF oMainWnd STYLE DS_MODALFRAME//"Atenção"
			oDlgRec:lCentered := .T.
			
			If lRecalcula
			
				//Exibe Msg perguntando se deseja encerrar ou recalcular a simulação.
				@1,2 Say OemToAnsi(STR0066) +; //"Houveram alterações nos saldos de alguns títulos após a criação desta simulação. "
				 		 ENTER + OemToAnsi(STR0067) Of oDlgRec //"Deseja realizar o recálculo dos valores ou encerrar esta negociação?"	
				
				@40,68   BUTTON OemToAnsi(STR0068) 	SIZE 040, 010 PIXEL OF oDlgRec ACTION ( nOpcRec := 1, oDlgRec:End()) //"Recalcular"
				@40,123  BUTTON OemToAnsi(STR0069)	SIZE 040, 010 PIXEL OF oDlgRec ACTION ( nOpcRec := 2, oDlgRec:End()) //"Encerrar"
				
			Else
				//Exibe Msg perguntando se deseja encerrar ou recalcular a simulação.
				@1,2 Say OemToAnsi(STR0070) +; //"Todos os títulos desta simulação foram baixados em sua totalidade. "
				 		 ENTER + OemToAnsi(STR0071) Of oDlgRec //"Esta solicitação será encerrada."
				 		 
				@40,97  BUTTON OemToAnsi(STR0072) SIZE 040, 010 PIXEL OF oDlgRec ACTION ( nOpcRec := 2, oDlgRec:End()) //"Ok"				 		 
				 		 
			EndIf
			
			ACTIVATE MSDIALOG oDlgRec CENTERED
		  		
			If nOpcRec == 1
				F460ARecalcula( oModel, aRecalculo )
				lRet := .T.				

			ElseIf nOpcRec == 2
				F460AEncerra( oModel, aRecalculo )
				lRet := .F.				
			EndIf
			
		EndIf		
		
	EndIf
	 
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F460ARecalcula( oModel, aRegs ) //Recalculo de Simulação.
Rotina que irá recalcular a simulação caso um ou mais dos seus títulos tenham sofrido.
Baixas Parciais ou Totais.

@author Diego Santos
@since 28/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Static Function F460ARecalcula( oModel, aRegs )

Local aArea 	:= GetArea()
Local aFO0Area	:= FO0->(GetArea())
Local aFO1Area	:= FO1->(GetArea())
Local aFO2Area	:= FO2->(GetArea())

Local oModelFO0 := oModel:GetModel("MASTERFO0")
Local oModelFO1 := oModel:GetModel("TITSELFO1")
Local oModelFO2 := oModel:GetModel("TITGERFO2")

Local nX		:= 0
Local nCond		:= 0

Local aParcelas
Local cCond		:= oModelFO0:GetValue("FO0_COND")

Local nValor	:= 0
Local nDifer	:= 0
Local nValPArc	:= 0
Local nTotNegoc := 0
Local nVlrLiqAnt:= 0 
Local nPropor	:= 0  

oModelFO1:SetNoDeleteLine( .F. )

For nX := 1 To Len(aRegs)

	oModelFO1:GoLine(aRegs[nX][3])	 
	oModelFO1:LoadValue("FO1_SALDO", aRegs[nX][2])
	oModelFO1:LoadValue("FO1_VLJUR", (aRegs[nX][2]/100) * oModelFO1:GetValue("FO1_TXJUR") ) //Recalcula
	oModelFO1:LoadValue("FO1_VLMUL", (aRegs[nX][2]/100) * oModelFO1:GetValue("FO1_TXMUL") ) //Recalcula
	
	oModelFO1:LoadValue("FO1_VALCVT", oModelFO1:GetValue("FO1_VALCVT") - (oModelFO1:GetValue("FO1_VALCVT")-oModelFO1:GetValue("FO1_SALDO"))) 
	oModelFO1:LoadValue("FO1_TOTAL" , oModelFO1:GetValue("FO1_TOTAL")  - (oModelFO1:GetValue("FO1_TOTAL")-oModelFO1:GetValue("FO1_SALDO")))
	
	If aRegs[nx][2] == 0 //Se o titulo foi baixado, exibe deletado na grid.
		oModelFO1:DeleteLine()
	EndIf	
Next nX

For nX := 1 To oModelFO1:Length()
	oModelFO1:GoLine(nX)
	If !oModelFO1:IsDeleted()
		nValor += oModelFO1:GetValue("FO1_SALDO")
	EndIf
Next nX

nVlrLiqAnt := oModelFO0:GetValue("FO0_VLRLIQ")
oModelFO0:LoadValue("FO0_VLRLIQ",nValor)

If !Empty(cCond)
	aParcelas := Condicao (nValor,cCond,,oModelFO0:GetValue("FO0_DATA"))
	//----------------------------------------------------------------------
	// Corrige possiveis diferencas entre o valor selecionado e o 
	// apurado ap¢s a divisao das parcelas						   	
	///----------------------------------------------------------------------
	For nCond := 1 to Len (aParcelas)
		nValParc += aParcelas [ nCond, 2]
	Next nCond
	
	If nValParc != nValor
		nDifer := Round(nValor - nValParc,2)
		aParcelas [ Len(aParcelas), 2 ] += nDifer
	EndIf
Else
	aParcelas	:= {}
	For nX := 1 To oModelFO2:Length()
		oModelFO2:GoLine(nX)
	
		nPropor := nValor * 100 / nVlrLiqAnt
		nValParc := ( oModelFO2:GetValue("FO2_VALOR") * nPropor ) /100 
	
		aadd(aParcelas, {oModelFO2:GetValue("FO2_VENCTO"),nValParc})	
	Next

EndIf

//Atualiza FO2.
For nX := 1 To oModelFO2:Length()
	
	oModelFO2:GoLine(nX)
	oModelFO2:LoadValue("FO2_VALOR",aParcelas [ nX, 2])
	oModelFO2:LoadValue("FO2_VLJUR",(aParcelas [ nX, 2]/100) * oModelFO2:GetValue("FO2_TXJUR"))
	oModelFO2:LoadValue("FO2_TOTAL",oModelFO2:GetValue("FO2_VALOR")+oModelFO2:GetValue("FO2_VLJUR")+oModelFO2:GetValue("FO2_ACRESC")-oModelFO2:GetValue("FO2_DECRES"))
	oModelFO2:LoadValue("FO2_VLPARC",oModelFO2:GetValue("FO2_VALOR")+oModelFO2:GetValue("FO2_VLJUR"))
	nTotNegoc += oModelFO2:GetValue("FO2_TOTAL")
		
Next nX

oModelFO0:LoadValue("FO0_VLRNEG",nTotNegoc)


oModelFO1:SetNoDeleteLine( .T. )

RestArea(aArea)
RestArea(aFO0Area)
RestArea(aFO1Area)
RestArea(aFO2Area)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} F460AEncerra( oModel, aRegs ) //Encerramento de Simulação.
Rotina que irá encerrar a simulação. Altera o campo FO0_STATUS.

@author Diego Santos
@since 28/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Static Function F460AEncerra( oModel, aRegs )

Local aArea 	:= GetArea()
Local aFO0Area	:= FO0->(GetArea())
Local aFO1Area	:= FO1->(GetArea())
Local aFO2Area	:= FO2->(GetArea())

Begin Transaction
	RecLock("FO0",.F.)
		FO0->FO0_BKPSTT := FO0->FO0_STATUS 
		FO0->FO0_STATUS := "5"
	MsUnlock()
End Transaction

RestArea(aArea)
RestArea(aFO0Area)
RestArea(aFO1Area)
RestArea(aFO2Area)

Return

//-------------------------------------------------------------------
/*/
Função para validar a data de validade da simulação

@author julio.teixeira
@since 23/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function A460VldData()

Local lRet 		:= .T.
Local oModel 	:= FWModelActive()
Local oModelFO0 := oModel:GetModel('MASTERFO0')
Local dValid 	:= dDataBase + SuperGetMV("MV_LMVLDLQ",.F.,0)

If oModelFO0:GetValue("FO0_DTVALI") < dDataBase
	oModel:SetErrorMessage("",,oModel:GetId(),"",'F460VLDANT',OemToAnsi(STR0123)) //'Data superior a data de vencimento limite!'
	lRet := .F.
Endif

If lRet
	If oModelFO0:GetValue("FO0_DTVALI") > dValid
		oModel:SetErrorMessage("",,oModel:GetId(),"",'F460VLDVEN',OemToAnsi(STR0073)) //'Data superior a data de vencimento limite!'
		lRet := .F.
	Endif
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} a460DataOK()
Função para validar a data de Vencimento do titulo a ser gerado

@author Mauricio Pequim Jr
@since 22/01/1998
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function a460DataOK()

Local lRet   := .T.
Local oModel := FWModelActive()
Local oModelFO2 := oModel:GetModel('TITGERFO2')

//----------------------------------------------------------------------
// Verifica se data não é menor que database                    
//----------------------------------------------------------------------
If  oModelFO2:GetValue("FO2_VENCTO") < dDataBase
	oModel:SetErrorMessage("",,oModel:GetId(),"","A460DTCHEQ",OemToAnsi(STR0074)) //"Data de validade menor que data atual!"
	lRet := .F.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} F460TmkVld() //Validação se operador pode realizar a liquidação.

Rotina que irá validar os dados do grid antes da geração dos títulos (SIGATMK)

@author Diego dos Santos
@since 01/12/2015
@version P12.1.9
/*/
//-------------------------------------------------------------------

Static Function F460TmkVld(oModel)

Local oView		:= FWViewActive()
Local oModelFO1 := oModel:GetModel('TITSELFO1')
Local oModelFO2 := oModel:GetModel('TITGERFO2')
Local oModelFO0	:= oModel:GetModel('MASTERFO0')

Local lRet 		:= .T.

If FwIsInCallStack("F460AEfet") .Or. ( ( FwIsInCallStack("F460AIncl") .Or. FwIsInCallStack("F460AltSim") ) .And. oModelFO0:GetValue("FO0_EFETIVA") == '1' )
	lRet := TkVldCamp("LIQUIDA", "", 0 , oModel  )
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F460VldFO2() //Validação das linhas da FO2 antes da gravação

Rotina que irá validar os dados do grid antes da geração dos títulos

@author julio.teixeira
@since 27/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Static Function F460VldFO2(oModel)

Local oView		:= FWViewActive()
Local oModelFO0	:= oModel:GetModel('MASTERFO0')
Local oModelFO1 := oModel:GetModel('TITSELFO1')
Local oModelFO2 := oModel:GetModel('TITGERFO2')

Local nX 		:= 0
Local nY		:= 0

Local lRet 		:= .T.
Local lFO2 		:= .T.
Local lAltParc	:= .F.

Local cPrefixo	:= ''
Local cNum		:= ''
Local cParcel	:= ''
Local cTipoTit	:= ''
Local cParAux	:= ''
Local cIDSim	:= ''
Local cNumLiq	:= oModelFO0:GetValue("FO0_NUMLIQ")
Local cChaveAnt:= ""

Local nTotalFO2 := 0
Local nTotalFO1 := 0
Local nTotNegFO2 := 0
Local nValor		:= 0

Local dDataVenc	:= CTOD("  /  /  ") 

lCMC7	:= IIf( type ("lCMC7") == "L",lCMC7 ,.F.)

DbSelectArea("SE1")
SE1->(DbSetOrder(1))

//Verifica se a numeráção está repetida


For nX := 1 to oModelFO2:Length()

	oModelFO2:Goline(nX)
	cPrefixo := oModelFO2:GetValue("FO2_PREFIX")
	cNum     := oModelFO2:GetValue("FO2_NUM")
	cParcel  := oModelFO2:GetValue("FO2_PARCEL")
	cTipoTit := oModelFO2:GetValue("FO2_TIPO")

	nValor	   := oModelFO2:GetValue("FO2_VALOR")
	dDataVenc := oModelFO2:GetValue("FO2_VENCTO")
	
	If nValor = 0 .Or. Empty(dDataVenc)
		lRet	:= .F.
		oModel:SetErrorMessage("",,oModel:GetId(),"","F460VLDVAZ",OemToAnsi(STR0107)) //"Verificar se o valor e a data de vencimento dos títulos a serem gerados estão preenchidos."                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            
		Exit
	EndIf
		
	
	If nX > 1 
		If !oModelFO2:IsDeleted()
			If cChaveAnt == cPrefixo+cNum+cParcel+cTipoTit
				lRet	:= .F.
				oModel:SetErrorMessage("",,oModel:GetId(),"","F460VLDVEN",OemToAnsi(STR0064)+ cPrefixo + " " + cNum + " " + cParcel + " " + cTipoTit ) //'Títulos com parcelas duplicadas. Verifique!'
				Exit
			EndIf
		EndIf	
	EndIf
	cChaveAnt := oModelFO2:GetValue("FO2_PREFIX")+oModelFO2:GetValue("FO2_NUM")+oModelFO2:GetValue("FO2_PARCEL")+oModelFO2:GetValue("FO2_TIPO")

Next

If !lRet
	oModelFO2:Goline(1)
	Return(lRet)
EndIf
	
For nX := 1 to oModelFO2:Length()
	oModelFO2:Goline(nX)
	
	If !oModelFO2:IsDeleted()
	
		cPrefixo := oModelFO2:GetValue("FO2_PREFIX")
		cNum     := oModelFO2:GetValue("FO2_NUM")
		cParcel  := oModelFO2:GetValue("FO2_PARCEL")
		cTipoTit := oModelFO2:GetValue("FO2_TIPO")
		cIDSim	 := oModelFO2:GetValue("FO2_IDSIM")
		
		If Empty(cNum)//Valida se a linha possui um número de título
			oModel:SetErrorMessage("",,oModel:GetId(),"","A460NUM",OemToAnsi(STR0075)) //'Informe um número de título para os títulos a serem gerados.'
			lRet := .F.
			Exit
		Endif
		
		If Empty(cTipoTit)//Valida se a linha possui um número de título
			oModel:SetErrorMessage("",,oModel:GetId(),"","F460TITGER",OemToAnsi(STR0135)) //'Informe um número de título para os títulos a serem gerados.'
			lRet := .F.
			Exit
		Endif

		If Empty(cIDSim)
			oModelFO2:LoadValue("FO2_IDSIM" ,FWUUIDV4() ) //Chave ID tabela FK1.
			oModelFO2:LoadValue("FO2_PROCES",oModelFO0:GetValue("FO0_PROCES")) //Processo
			oModelFO2:LoadValue("FO2_VERSAO",oModelFO0:GetValue("FO0_VERSAO")) //Versão
		Endif 
		
		While SE1->(MsSeek(xFilial("SE1")+cPrefixo+cNum+cParcel+cTipoTit)) .OR. !lFO2
			
			If SE1->E1_NUMLIQ != cNumLiq
			
				F460GerParc(oModelFO2,nX,cPrefixo,@cNum,cTipoTit,@cParcel,.F.)
				
				oModelFO2:Goline(nX)
				oModelFO2:LoadValue("FO2_NUM"   ,cNum)
				oModelFO2:LoadValue("FO2_PARCEL",cParcel)

				lAltParc := .T.
					
			Else
				Exit
			Endif
		Enddo
		
		nTotalFO2 += oModelFO2:GetValue("FO2_TOTAL")
		nTotNegFO2 += oModelFO2:GetValue("FO2_VALOR")
	Endif
Next nX

If FwIsInCallStack("FINA460") .Or. FwIsInCallStack("TMKA271D")  

	If lRet
		
		For nY := 1 To oModelFO1:Length()
			oModelFO1:Goline(nY)
			If oModelFO1:GetValue("FO1_MARK")
				nTotalFO1 += oModelFO1:GetValue("FO1_TOTAL")
			EndIf
		Next nY
	EndIf
	
EndIf

If lRet .and. lAltParc
	Help(" ",1,"F460VldFO2",,OemToAnsi(STR0077), 1, 0) // "As parcelas dos títulos a serem gerados foram alteradas para evitar a duplicação de títulos!")
EndIf

oModelFO2:Goline(1)

If !lOpcAuto
	oView:Refresh()
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F460JurMul //Recalcula os juros e multas

Atualiza os campos de valores através das alterações nos campos de juros e multas

@param oModel
@param cCampo - String com nome do campo que chamou a função
@author julio.teixeira
@since 28/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460JurMul(oModel,cCampo,nlinha)

Local oModelFO0 	:= oModel:GetModel("MASTERFO0")
Local oModelFO1 	:= oModel:GetModel("TITSELFO1")
Local oModelFO2 	:= oModel:GetModel("TITGERFO2")
Local oView 		:= FWViewActive()

Local cCond 		:= oModelFO0:GetValue("FO0_COND")
Local cSE1Chv2		:= ""

Local nMoedaFO0		:= oModelFO0:GetValue("FO0_MOEDA")
Local nTxJur		:= oModelFO0:GetValue("FO0_TXJUR")
Local nTxJrg		:= oModelFO0:GetValue("FO0_TXJRG")
Local nTxMul		:= oModelFO0:GetValue("FO0_TXMUL")
Local nTxMoeda		:= 0
Local nValMul		:= 0
Local nValJur		:= 0
Local nValDesJur	:= 0
Local nX			:= 0
Local nLinFO1		:= 0
Local nLinFO2		:= 0
Local nTotal		:= 0
Local nSaldo		:= 0
Local nTotLiq		:= 0
Local nTotGer		:= 0
Local lUsaMark		:= (FwIsInCallStack("F460AIncl") .Or. FwIsInCallStack("A460Liquid"))

Local aSvLines	:= FWSaveRows()

If cCampo $ "FO0_TXJUR|FO0_TXMUL"

	//Atualiza a taxa de juros em todas as linhas da FO1
	For nX := 1 To oModelFO1:Length() 
		oModelFO1:Goline(nX)
		
		FK7->(DbSetOrder(1))
		If FK7->(MsSeek(xFilial("FK7",oModelFO1:GetValue("FO1_FILORI"))+ oModelFO1:GetValue("FO1_IDDOC")))
		
			cSE1Chv2:= FinFK7Key(FK7->FK7_CHAVE,"")
		
			SE1->(DbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
			If SE1->(DbSeek(cSE1Chv2))		
					
				nTxMoeda:= RecMoeda(dDataBase, nMoedaFO0)
				nSaldo	:= Round(NoRound(xMoeda( oModelFO1:GetValue("FO1_SALDO"), oModelFO1:GetValue("FO1_MOEDA"), nMoedaFO0, , 3, , nTxMoeda), 3), 2)
				//Verifico se o titulo está atrasado
				If oModelFO1:GetValue("FO1_VENCRE") < dDataBase

					oModelFO1:LoadValue("FO1_TXJUR",nTxJur)
					//Calcula o juros e atribui a variável
					nAtraso := dDataBase - oModelFO1:GetValue("FO1_VENCTO")
					If cCampo == "FO0_TXJUR" 
						If nTxJur > 0 
							nValJur := faJuros(	oModelFO1:GetValue("FO1_SALDO"),oModelFO1:GetValue("FO1_SALDO"),oModelFO1:GetValue("FO1_VENCTO"),,;
											nTxJur,oModelFO0:GetValue("FO0_MOEDA"),,dDatabase,,,;
												oModelFO1:GetValue("FO1_VENCRE"),,,,,,/*Recalculo .T. */ , .F. /*Liquidação*/)
						Else
							nValJur	:= 0 
						EndIf
					Else
						nValJur		:= oModelFO1:GetValue("FO1_VLJUR")
					EndIf


					If FwIsInCallStack("TMKA271D")
						nValDesJur := TkDescJur( "DESCJUR", nValJur )
						oModelFO1:LoadValue("FO1_DESJUR", nValDesJur)
					EndIf								 
								 
					oModelFO1:LoadValue("FO1_VLJUR", nValJur)																
					oModelFO1:LoadValue("FO1_TXMUL",nTxMul)
			
					//Calcula o multa e atribui a variável
					nValMul	:= LojxRMul( , , oModelFO1:GetValue("FO1_TXMUL"), nSaldo, oModelFO1:GetValue("FO1_ACRESC"),;
								oModelFO1:GetValue("FO1_VENCRE"), dDataBase, ,/*oModelFO1:GetValue("FO1_VLMUL")*/,,;
								oModelFO1:GetValue("FO1_PREFIX"), oModelFO1:GetValue("FO1_NUM"),;
								oModelFO1:GetValue("FO1_PARCEL"), oModelFO1:GetValue("FO1_TIPO"),;
								oModelFO1:GetValue("FO1_CLIENT"), oModelFO1:GetValue("FO1_LOJA"), ,.F.)
								
					oModelFO1:LoadValue("FO1_VLMUL", Round( NoRound( xMoeda( nValMul, nMoedaFO0, nMoedaFO0, , 3,, nTxMoeda), 3 ), 2 ) )
				EndIf
					
					nTotal	:= nSaldo + oModelFO1:GetValue("FO1_VLJUR") + oModelFO1:GetValue("FO1_VLMUL") + oModelFO1:GetValue("FO1_ACRESC")
					
					If FwIsInCallStack("TMKA271D")
						nTotal 	:= nTotal - oModelFO1:GetValue("FO1_DESCON") - oModelFO1:GetValue("FO1_DECRES") - oModelFO1:GetValue("FO1_DESJUR")
					Else
						nTotal 	:= nTotal - oModelFO1:GetValue("FO1_DESCON") - oModelFO1:GetValue("FO1_DECRES") 
					EndIf		
					oModelFO1:LoadValue("FO1_TOTAL", nTotal)
			
					If oModelFO1:GetValue("FO1_MARK") .or. !lUsaMark
						nTotLiq += nTotal
					Endif
			EndIf
		EndIf
	Next nX
	
	oModelFO0:LoadValue("FO0_VLRLIQ", nTotLiq)
	
	oModelFO1:Goline(1)

//Atualiza a taxa de juros informada em todas as linhas da FO2
ElseIf cCampo == "FO0_TXJRG"
	
	For nX := 1 To oModelFO2:Length() 
		oModelFO2:Goline(nX)
		oModelFO2:LoadValue("FO2_TXJUR",nTxJrg)
		If nTxJrg > 0
			nTxMoeda:= RecMoeda(dDataBase, nMoedaFO0)
			nValJur := faJuros(	oModelFO2:GetValue("FO2_VALOR"),oModelFO2:GetValue("FO2_VALOR"),oModelFO2:GetValue("FO2_VENCTO"),;
								,oModelFO2:GetValue("FO2_TXJUR"),oModelFO0:GetValue("FO0_MOEDA"),,dDatabase,,,;
								oModelFO2:GetValue("FO2_VENCTO"),,,,,,/*Recalculo .T.*/, .T.)
			
			oModelFO2:LoadValue("FO2_VLJUR",  Round(NoRound(xMoeda(nValJur,nMoedaFO0,nMoedaFO0,,3, , nTxMoeda),3),2))
		Else
			oModelFO2:LoadValue("FO2_VLJUR", 0 )
		Endif
		
		nValParc := oModelFO2:GetValue("FO2_VALOR") + oModelFO2:GetValue("FO2_VLJUR")
		oModelFO2:LoadValue("FO2_VLPARC", nValParc)
		
		nTotal := oModelFO2:GetValue("FO2_VALOR") + oModelFO2:GetValue("FO2_VLJUR") + oModelFO2:GetValue("FO2_ACRESC") - oModelFO2:GetValue("FO2_DECRES")
		oModelFO2:LoadValue("FO2_TOTAL", nTotal)
		nTotGer += nTotal
	Next

	oModelFO0:LoadValue("FO0_VLRNEG", nTotGer)

	oModelFO2:Goline(1)
	
//Atualiza a taxa de juros em linha especifica da FO1
ElseIf cCampo $ "FO1_TXJUR|FO1_TXMUL|FO1_VLDIA|FO1_VLJUR|FO1_DESCON|FO1_VLMUL" 
	
	//Calcula o juros e atribua variável
	nLinFO1 := oModelFO1:GetLine()
	
	nTxMoeda:= RecMoeda(dDataBase, nMoedaFO0)
	nSaldo	:= Round(NoRound(xMoeda( oModelFO1:GetValue("FO1_SALDO"), oModelFO1:GetValue("FO1_MOEDA"), nMoedaFO0, dDataBase, 3, , nTxMoeda), 3), 2)
	If cCampo == "FO1_VLJUR"
		oModelFO1:LoadValue("FO1_TXJUR", 0)
		oModelFO1:LoadValue("FO1_VLDIA", 0)
	EndIf
	
	If cCampo == "FO1_TXJUR" .OR. cCampo == "FO1_VLDIA"
		
		//Se a data de pagamento for menor ou igual que o vencimento real nao calculo juros
		If dDataBase <= oModelFO1:GetValue("FO1_VENCRE")
			nAtraso := 0
			nValJur := 0
		Else
			nTxJur  := oModelFO1:GetValue("FO1_TXJUR")
			nAtraso := dDataBase - oModelFO1:GetValue("FO1_VENCRE")
			If nTxJur > 0
				FK7->(DbSetOrder(1))
				If FK7->(MsSeek(xFilial("FK7",oModelFO1:GetValue("FO1_FILORI"))+ oModelFO1:GetValue("FO1_IDDOC")))
		
					cSE1Chv2:= FinFK7Key(FK7->FK7_CHAVE,"")
		
					SE1->(DbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
					If SE1->(DbSeek(cSE1Chv2))			 
						nValJur := faJuros(nSaldo, nSaldo,oModelFO1:GetValue("FO1_VENCTO"),,;
									nTxJur,oModelFO0:GetValue("FO0_MOEDA"),,dDatabase,,,;
									oModelFO1:GetValue("FO1_VENCRE"),,,,,,/*Recalculo .T. */ , .F. /*Liquidação*/)
					EndIf
				EndIf
			Else
				nValJur	:= 0 
			EndIf
		
		EndIf

		If FwIsInCallStack("TMKA271D")
			nValDesJur := TkDescJur( "DESCJUR", nValJur )
			oModelFO1:LoadValue("FO1_DESJUR", nValDesJur)
		EndIf
		
		oModelFO1:LoadValue("FO1_VLJUR", nValJur)
		oModelFO1:LoadValue("FO1_VLDIA", 0)
		
	ElseIf cCampo == "FO1_TXMUL"
		
		nTxMoeda:= RecMoeda(dDataBase, nMoedaFO0)
		
		nValMul := LojxRMul( , , oModelFO1:GetValue("FO1_TXMUL"), nSaldo,;
							oModelFO1:GetValue("FO1_ACRESC"), oModelFO1:GetValue("FO1_VENCRE"), dDataBase, ,;
							, , oModelFO1:GetValue("FO1_PREFIX"), oModelFO1:GetValue("FO1_NUM"),;
							oModelFO1:GetValue("FO1_PARCEL"),oModelFO1:GetValue("FO1_TIPO"),oModelFO1:GetValue("FO1_CLIENT"),;
							oModelFO1:GetValue("FO1_LOJA"), , .F. )
		oModelFO1:LoadValue("FO1_VLMUL", Round( NoRound( xMoeda( nValMul, nMoedaFO0, nMoedaFO0, dDataBase, 3, , nTxMoeda), 3 ), 2 ) )
	
	ElseIf cCampo == "FO1_VLMUL"
		If oModelFO1:GetValue("FO1_VLMUL") > 0
			oModelFO1:LoadValue("FO1_TXMUL",0)
		EndIf
	EndIf
	
	nOldTotal	:= oModelFO1:GetValue("FO1_TOTAL")
	nTotLiq 	:= oModelFO0:GetValue("FO0_VLRLIQ")
	
	nTotal 		:= nSaldo + oModelFO1:GetValue("FO1_VLJUR") + oModelFO1:GetValue("FO1_VLMUL") + oModelFO1:GetValue("FO1_ACRESC")
	
	If FwIsInCallStack("TMKA271D")
		nTotal := nTotal - oModelFO1:GetValue("FO1_DESCON") - oModelFO1:GetValue("FO1_DECRES") - oModelFO1:GetValue("FO1_DESJUR")
	Else
		nTotal := nTotal - oModelFO1:GetValue("FO1_DESCON") - oModelFO1:GetValue("FO1_DECRES")
	EndIf 
	oModelFO1:LoadValue("FO1_TOTAL", nTotal)
	
	If oModelFO1:GetValue("FO1_MARK") .or. !lUsaMark
		nTotLiq		+= (nTotal - nOldTotal) 
		oModelFO0:LoadValue("FO0_VLRLIQ", nTotLiq)
	EndIf
	
 
//Atualiza a taxa de juros em linha especifica da FO2
ElseIf cCampo $ "FO2_VENCTO|FO2_TXJUR|FO2_VLJUR"
	

	nOldTotal	:= oModelFO2:GetValue("FO2_TOTAL")
	nTotLiq 	:= oModelFO0:GetValue("FO0_VLRNEG")
	nValJur		:= oModelFO2:GetValue("FO2_VLJUR")
	nTxMoeda:= RecMoeda(dDataBase, nMoedaFO0)
	
	If nValJur <= 0
		nValJur := faJuros(	oModelFO2:GetValue("FO2_VALOR"),oModelFO2:GetValue("FO2_VALOR"),oModelFO2:GetValue("FO2_VENCTO"),;
							,oModelFO2:GetValue("FO2_TXJUR"),oModelFO0:GetValue("FO0_MOEDA"),,dDatabase,,,;
							oModelFO2:GetValue("FO2_VENCTO"),,,,,,/*Recalculo .T.*/, .T.)
	EndIf
	oModelFO2:LoadValue("FO2_VLJUR",  Round(NoRound(xMoeda(nValJur,nMoedaFO0,nMoedaFO0,,3, , nTxMoeda),3),2))
	
	nValParc := oModelFO2:GetValue("FO2_VALOR") + oModelFO2:GetValue("FO2_VLJUR")
	oModelFO2:LoadValue("FO2_VLPARC", nValParc)
	
	nTotal := oModelFO2:GetValue("FO2_VALOR") + oModelFO2:GetValue("FO2_VLJUR") + oModelFO2:GetValue("FO2_ACRESC") - oModelFO2:GetValue("FO2_DECRES")
	oModelFO2:LoadValue("FO2_TOTAL", nTotal)
	
	nTotLiq		+= (nTotal - nOldTotal) 
	oModelFO0:LoadValue("FO0_VLRNEG", nTotLiq) 

EndIf

If (nLinFO1 > 0 .OR. !(cCampo $ "FO2_TXJUR|FO0_TXJRG|FO2_VENCTO|FO2_VLJUR")) 
	If !lOpcAuto
		F460TitGer( oModel, cCampo, nLinFO1 )//Atualiza FO2
	EndIf
	FWRestRows( aSvLines )
Else
	FWRestRows( aSvLines )
	If !lOpcAuto .And. !FwIsInCallStack("F460ARecalcula") 
		oView:Refresh()
	EndIf
EndIf

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} F460AIncE
Rotina para Verificar se houve alteração na simulação de liquidação 
para somente gerar uma nova versão se houver alteração.

@author Rodrigo Pirolo
@since 29/10/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Static Function F460AIncE(oModel, lIncSim)

Local oSubFO0	:= oModel:GetModel("MASTERFO0")
Local oSubFO2	:= oModel:GetModel("TITGERFO2")

Local cLog		:= ""
Local cNovoVal	:= ""
Local cNLiquid	:= ""

Local aFO2Fields:= oModel:GetModel("TITGERFO2"):oFormModelStruct:GetFields()

Local lVersao	:= .F.

Local nCampo	:= 0
Local nDados	:= 0

If !lIncSim
	For nDados := 1 To oSubFO2:Length()
		oSubFO2:GoLine(nDados)
		DbSelectArea("FO2")
		FO2->(DbSetOrder(1))
	
		If FO2->(MsSeek(oSubFO2:GetValue("FO2_FILIAL") + oSubFO2:GetValue("FO2_PROCES") +;
						oSubFO2:GetValue("FO2_VERSAO") + oSubFO2:GetValue("FO2_IDSIM") ))
			
			For nCampo := 1 To Len(aFO2Fields)
				cCampo := aFO2Fields[nCampo][3]
				If FO2->&(cCampo) <> oSubFO2:GetValue(cCampo)
					lVersao:= .T.
					Exit
				EndIf
			Next nCampo
			
		EndIf
	Next nDados
EndIf

If ( _nOper <> OPER_INCLUI .And. !lRecalcula )  .Or. AllTrim(oSubFO0:GetValue('FO0_EFETIVA')) == '1'
	_nOper := OPER_LIQUIDAR
EndIf

oFO0 := oModel:GetModel('MASTERFO0')
If lIncSim
	//adiciono numero de liquidação na efetivação pela inclusão ou alteração
	cNLiquid := F460NumLiq()
	oFO0:LoadValue( "FO0_NUMLIQ", cNLiquid )
EndIf

Return lVersao

//-------------------------------------------------------------------
/*/{Protheus.doc} F460LinOk
Rotina para acionar a validação da linha nos registros 
da tabela FO2.

@author Diego Santos
@since 12/11/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460LinOk()

Local oModel	:= FWModelActive()

Local lRet := .T.
Local lOk  := .F.

Local oModelFO0 := oModel:GetModel('MASTERFO0')
Local oModelFO2 := oModel:GetModel('TITGERFO2')


If AllTrim(oModelFO2:GetValue("FO2_TIPO")) == AllTrim(MVCHEQUE)

	If  Empty(oModelFO2:GetValue("FO2_NUMCH"))
		oModel:SetErrorMessage("",,oModel:GetId(),"","A460NUMCH","")
		lRet := .F.	
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} F460VldFO1
Rotina para acionar a validação da grid dos títulos selecionados (FO1) 

@author Diego Santos
@since 16/11/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function F460VldFO1(oModel)

Local oView		:= FWViewActive()
Local oModelFO1 := oModel:GetModel('TITSELFO1')
Local oModelFO0	:= oModel:GetModel('MASTERFO0')

Local cFilTit	:= ""
Local cNumTit	:= ""
Local cPreTit	:= ""
Local cParcTit	:= ""
Local cTipoTit	:= ""
Local cChaveTit	:= ""
Local aChaveTit	:= {}

Local lRet := .T.
Local nX   := 0

For nX := 1 to oModelFO1:Length()

	oModelFO1:GoLine(nX)
	
	cFilTit		:= oModelFO1:GetValue("FO1_FILORI")
	cNumTit		:= oModelFO1:GetValue("FO1_NUM")
	cPreTit		:= oModelFO1:GetValue("FO1_PREFIX")
	cParcTit	:= oModelFO1:GetValue("FO1_PARCEL")
	cTipoTit	:= oModelFO1:GetValue("FO1_TIPO")
	cCliTit		:= oModelFO1:GetValue("FO1_CLIENT")
	cLojaTit	:= oModelFO1:GetValue("FO1_LOJA")
	
	If oModelFO1:GetValue("FO1_MARK")
	
		SE1->(DbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If SE1->(DbSeek(cFilTit+cPreTit+cNumTit+cParcTit+cTipoTit))
		
			//----------------------------------------------------
			// Integracao Protheus x CorporeRM (GDP Educacional)
			//----------------------------------------------------
			If GetNewPar('MV_RMBIBLI',.F.) .and. AllTrim(Upper(SE1->E1_ORIGEM)) == 'L'		
				Aviso(OemToAnsi(STR0078),OemToAnsi(STR0079),{OemToAnsi(STR0080)}) //"Procedimento Inválido" //"Não é permitido liquidar/renegociar títulos nativos do RM Biblios" //"Voltar"
				lRet := .F.		
			EndIf
		
			//SERASA
			cChaveTit := SE1->(E1_FILORIG + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO + E1_CLIENTE + E1_LOJA)
			AADD(aChaveTit,cChaveTit)
		
		EndIf
		
	EndIf

Next nX

If FwIsInCallStack("TMKA271D") .And. FwIsInCallStack("F460AEfet") 
	lRet := TkVldSimul( oModelFO0:GetValue("FO0_CODLIG"), oModelFO0:GetValue("FO0_PROCES"), oModelFO0:GetValue("FO0_VERSAO"))
EndIf 

//SERASA 
//- Verifica se os titulos estão em SERASA
//- Caso esteja com status 1 (Selecionado para Serasa)
//- Informa ao usuário sobre esta situação.
//- Caso confirme a baixa, o Status não será atualizado
//- Caso não confirme, a baixa não será efetivada (cancela operação)
If FindFunction("F770AltSer")
	If lRet .AND. F770AltSer() 
		If _nOper == OPER_EFETIVAR .OR. _nOper == OPER_LIQUIDAR .OR. _nOper == OPER_RELIQUIDAR .OR. ;
			( (_nOper == OPER_INCLUI .OR. _nOper == OPER_ALTERA) .AND. Alltrim(oModelFO0:GetValue("FO0_EFETIVA")) == '1') 
		
			If Len(aChaveTit) > 0
				If !F770BxSer(aChaveTit)
					oModel:SetErrorMessage("",,oModel:GetId(),"","A460SERASA",STR0100+CRLF+STR0101 )	//"Existem titulos em lote Serasa com status igual a 'Selecionado'."###"Você optou por não efetivar o processamento."
					lRet := .F.
				Endif
			Endif
		Endif
	Endif
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A460Cheque
Rotina para preencher automaticamente os números de cheque da 
da tabela FO2. (Campo FO2_NUMCH)

@author Diego Santos
@since 16/11/2015
@version P12.1.8
/*/
//-------------------------------------------------------------------

Function A460Cheque()

Local lRet 		:= .T.
Local oModel 		:= FWModelActive()
Local oView 		:= FWViewActive()
Local oModelFO0 	:= oModel:GetModel('MASTERFO0')
Local oModelFO2 	:= oModel:GetModel('TITGERFO2')
Local cCheque		:= oModelFO2:GetValue("FO2_NUMCH")
Local nLinAtu		:= oModelFO2:GetLine()
Local nX 			:= 1
Local lGeraSEF	:= SuperGetMv("MV_GRSEFLQ",.F., .F. )

If lGeraSEF
	If !Empty(cCheque) .and. AllTrim(oModelFO2:GetValue("FO2_TIPO")) == AllTrim(MVCHEQUE)
		For nX := 1 to oModelFO2:Length()
			If nX <> nLinAtu
				oModelFO2:GoLine(nX)				
				If oModelFO2:GetValue("FO2_NUMCH") == cCheque
					lRet	:= .F.
					Help(" ",1,"F460ACHQ",,STR0104, 1, 0) 	// "Não é possível digitar o mesmo número de cheque."				
					Exit					
				EndIf 
			EndIf		
		Next nX
	EndIf
	oModelFO2:GoLine(nLinAtu)
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} A460VerPc
Consiste numero de parcelas na Liquidação

@author Mauricio Pequim Jr
@since 17/04/2000
@version P12.1.8
/*/
//-------------------------------------------------------------------
Static Function A460VerPc(nContad,lNcc,cLiquid)

Local aAmbSE1   := {SE1->(Recno()),SE1->(Indexord())}
Local cOldAlias := Alias()

cParc460 := GetMV("MV_1DUP")

lNcc := Iif(lNcc == NIL, .F., lNcc)

//Verifico se existe o titulo no arquivo nao filtrado
//Este alias e aberto pela SomaAbat() sempre
DbSelectArea("__SE1")
DbSetOrder(1)
 
If cParc460 == "N"
	cParc460 := StrZero(1,TamSx3("E1_PARCELA")[1])
EndIf 

If lNcc
	While .T.
		If MsSeek(xFilial("SE1")+"LIQ"+cLiquid+cParc460+MV_CRNEG)
			cParc460 := Soma1(cParc460)
		Else			
			Exit				
		EndIf
	End
Else
	While .T.
		If MsSeek(xFilial("SE1")+Padr(aCols[nContad,1],TamSX3("E1_PREFIXO")[1])+Padr(aCols[nContad,6],TamSX3("E1_NUM")[1])+Padr(cParc460,TamSX3("E1_PARCELA")[1])+Padr(aCols[nContad,2],TamSX3("E1_TIPO")[1]))
			cParc460 := Soma1(cParc460)
		Else			
			Exit				
		EndIf
	End
EndIf

DbSetOrder(aAmbSE1[2])
DbGoTo(aAmbSE1[1])
DbSelectArea(cOldAlias)

Return .T.


//-------------------------------------------------------------------
/*/{Protheus.doc} F460AcrDcr
Consiste numero de parcelas na Liquidação

@author Mauricio Pequim Jr
@since 12/01/2016
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function F460AcrDcr(oModel,cCampo, xValue, nLine,xOldValue,xRet)

Local nTotal	:= 0 
Local oModelPai := oModel:GetModel('TITGERFO2')		//Model Completo
Local oModelFO0 := oModelPai:GetModel("MASTERFO0")
Local lRet		:= .T.


If xValue < 0
	oModelPai:SetErrorMessage("",,oModelPai:GetId(),"","F460VLNEG",STR0093)	//"Não são permitidos valores negativos para esse campo. Por favor, informe um valor válido."
	lRet := .F.
Endif

If oModel:GetValue("FO2_DECRES") > 0 .and. oModel:GetValue("FO2_ACRESC") > 0
	oModelPai:SetErrorMessage("",,oModelPai:GetId(),"","F460ACDC",STR0096)	//"Não é permitido informar Acréscimos e Decréscimos para uma mesma parcela. Por favor, Verifique."
	lRet := .F.
Endif

If lRet
	nOldTotal := oModel:GetValue("FO2_TOTAL")
	If cCampo == "FO2_ACRESC"
		nTotal := nOldTotal + xValue - xOldValue
	ElseIf ccampo == "FO2_DECRES"
		nTotal := nOldTotal - xValue + xOldValue
		If nTotal <= 0
			oModelPai:SetErrorMessage("",,oModelPai:GetId(),"","F460VLNEG",STR0094)	//"Valor inválido para a parcela. Por favor, verifique."
			lRet := .F.
		Endif
	Endif
	If FwIsInCallStack("TMKA271D")
		If cCampo == "FO2_ACRESC"
			lRet := TkVldCamp("ACRESC", xValue, oModel:GetValue("FO2_TOTAL"), oModel  )
		Else
			lRet := TkVldCamp("DECRES", xValue, oModel:GetValue("FO2_TOTAL"), oModel  )
		Endif
	Endif	
Endif

If lRet
	oModel:LoadValue("FO2_TOTAL", nTotal)
	nTotLiq := oModelFO0:GetValue("FO0_VLRNEG") - nOldTotal + nTotal
	oModelFO0:LoadValue("FO0_VLRNEG",nTotLiq)
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} F460Valor
Validação do campo F02_VALOR

@author Mauricio Pequim Jr
@since 12/01/2016
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function F460Valor(oModel,cField, xValue,nLine,xOldValue)

Local oModelAct := FWModelActive()	//Model Completo
Local lRet 		:= .T.

If xValue > 0
	F460JurMul(oModelAct,"FO2_TXJUR")
Else
	lRet := .F.
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} F460TxJur
Validação do campo FO2_TXJUR

@author Mauricio Pequim Jr
@since 12/01/2016
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function F460TxJur(oModel,cField, xValue,nLine,xOldValue)

Local oModelAct := FWModelActive()	//Model Completo
Local nTxJuros	:= oModelAct:GetValue('MASTERFO0','FO0_TXJRG')

Return nTxJuros

//-------------------------------------------------------------------
/*/{Protheus.doc} F460Desco
Validação do campo FO1_DESCON

@author Mauricio Pequim Jr
@since 12/01/2016
@version P12.1.8
/*/
//-------------------------------------------------------------------
Function F460Desco(oModel,cCampo, xValue, nLine,xOldValue)

Local lRet := .T.
Local nValTot := oModel:GetValue("FO1_TOTAL") 
Local oModelPai := FWModelActive()	//Model Completo

If xValue >= 0
	If xValue >= nValTot
		oModelPai:SetErrorMessage("",,oModelPai:GetId(),"","F460VLDSC",STR0094)	//"Valor inválido para a parcela. Por favor, verifique."	
		lRet := .F.
	Endif
Else
	oModelPai:SetErrorMessage("",,oModelPai:GetId(),"","F460VLDCN",STR0099)	//"Valor inválido para desconto. Por favor, verifique."
	lRet := .F.		
Endif

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} F460TxMoed
Tratamento para edição do campo FO1_TXMOED

@author Simone Mie Sato Kakinoana
@since 23/06/2016
@version P12.1.12
/*/
//-------------------------------------------------------------------
Function F460TxMoed(oModel,cCampo, xValue, nLine,xOldValue)

Local lRet			:= .T.
Local nValTot 		:= oModel:GetValue("FO1_TOTAL")
Local nTxMoeda		:= oModel:GetValue("FO1_TXMOED")

If nTxMoeda == nMoeda
	lRet	:= .F. 	
EndIf

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} F460AtMoed
Tratamento para atualização dos campos a partir do  FO1_TXMOED

@author Simone Mie Sato Kakinoana
@since 23/06/2016
@version P12.1.12
/*/
//-------------------------------------------------------------------
Function F460AtMoed(oModel,cField,xValue,nLine,xOldValue)

Local aSvLines	:= FWSaveRows()

Local oModel		:= FWModelActive()

Local oSubFO0		:= oModel:GetModel("MASTERFO0")
Local oSubFO1		:= oModel:GetModel("TITSELFO1")

Local nX			:= 0 
Local nValOrig		:= oSubFO1:GetValue("FO1_SALDO")
Local nTxMoeda		:= oSubFO1:GetValue("FO1_TXMOED")
Local nMoedTit		:= oSubFO1:GetValue("FO1_MOEDA")
Local nMoedProc	:= oSubFO0:GetValue("FO0_MOEDA")
Local nAbat		:= oSubFO1:GetValue("FO1_VLABT")
Local nDescon		:= oSubFO1:GetValue("FO1_DESCON")
Local nMulta		:= oSubFO1:GetValue("FO1_VLMUL") 
Local nJuros		:= oSubFO1:GetValue("FO1_VLJUR") 
Local nAcresc		:= oSubFO1:GetValue("FO1_ACRESC")
Local nDecres		:= oSubFO1:GetValue("FO1_DECRES")
Local nVA   		:= oSubFO1:GetValue("FO1_VACESS")
Local nValBxd		:= 0 	
Local nTotal		:= 0 	
Local nValCvt		:= 0
Local nLinAtu		:= 0 
Local nTotLiq		:= 0

Local lRet			:= .T.
Local lUsaMark		:= (FwIsInCallStack("F460AIncl") .Or. FwIsInCallStack("A460Liquid"))

nValCvt		:= Round(NoRound(xMoeda(nValOrig, nMoedTit, nMoedProc, , 3, nTxMoeda, ), 3), 2)
nTotal		:= Round(NoRound(xMoeda(nValOrig-nAbat-nValBxd-nDescon+nMulta+nJuros+nAcresc-nDecres+nVA, nMoedTit, nMoedProc, , 3,nTxMoeda , ), 3), 2)

oSubFO1:LoadValue("FO1_TOTAL",nTotal)
oSubFO1:LoadValue("FO1_VALCVT",nValCvt)

nLinAtu	:= oSubFO1:GetLine()
For nX := 1 To oSubFO1:Length() 
	oSubFO1:Goline(nX)
	
	If oSubFO1:GetValue("FO1_MARK") .or. !lUsaMark
		nTotLiq += oSubFO1:GetValue("FO1_TOTAL")
	Endif
Next	
oSubFO1:GoLine(nLinAtu)

oSubFO0:LoadValue("FO0_VLRLIQ", nTotLiq)

FWRestRows( aSvLines )

Return(lRet)

//-------------------------------------------------------------------
/*/{Protheus.doc} FO2LinPre
Tratamento para atualizar o cabeçalho.

@author Simone Mie Sato Kakinoana
@since 28/06/2016
@version P12.1.12
/*/
//-------------------------------------------------------------------
Function FO2LINPRE(oModel,nLine,cAction,cField)

Local aSvLines	:= FWSaveRows()
Local lRet    		:= .T.

Local oModel		:= FWModelActive()
Local oSubFO0		:= oModel:GetModel("MASTERFO0")
Local oSubFO2		:= oModel:GetModel("TITGERFO2")

Local nTotGera		:= oSubFO0:GetValue("FO0_VLRNEG")
   
If cAction $ "DELETE|UNDELETE"
	If cAction == 'DELETE'
		nTotGera -= oSubFO2:GetValue("FO2_TOTAL")
	ElseIf cAction == 'UNDELETE' 
		nTotGera += oSubFO2:GetValue("FO2_TOTAL")
	Endif
	
	oSubFO0:LoadValue("FO0_VLRNEG", nTotGera) 
EndIf

FWRestRows( aSvLines )	

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} FiLF00Cond
Utilizado na consulta padrão do campo F00_COND. Chama a função de filtro 
TkFilCndPg.

@author Simone Mie Sato Kakinoana
@since 04/07/2016
@version P12.1.13
/*/
//-------------------------------------------------------------------
Function FiLF00Cond()

Local aAreaTRB	 	:= GetArea()
Local cRetFiltro  := "@# @#"

If FindFunction("TkFilCndPG")
	cRetFiltro	:= TkFilCndPG()
EndIf

RestArea(aAreaTRB)
Return cRetFiltro

//-------------------------------------------------------------------
/*/ {Protheus.doc} Fa460VA
Função de inclusão de valores acessórios para titulos CR

@author Simone Mie Sato kakinoana
@since 13/10/2016
@version 1.0

@return lRet	se o processo foi concluido com sucesso
/*/
//-------------------------------------------------------------------
Function Fa460VA(lVAAuto,oModel)

Local oModelVA		:= NIL
Local oSubFKD		:= NIL	 
Local cChave		:= ""
Local cIdDoc		:= ""
Local cLog			:= ""
Local lRet			:= .T.
Local nX			:= 0
Local nTamCod		:= TamSx3("FKD_CODIGO")[1]

Local oSubFKA		:= NIL
Local cProcess		:= oModel:GetModel("MASTERFO0"):GetValue("FO0_PROCES")

DEFAULT lVAAuto	:= .F.

If lVAAuto
	//Rotina Automática para VA	
	oModelVA := FWLoadModel('FINA460VA')
	oModelVA:SetOperation( 4 ) //Alteração
	oModelVA:Activate()

	oSubFKD := oModelVA:GetModel('FKDDETAIL')
	
	cChave := xFilial("SE1",SE1->E1_FILORIG) +"|"+ SE1->E1_PREFIXO +"|"+ SE1->E1_NUM +"|"+ SE1->E1_PARCELA +"|"+ SE1->E1_TIPO +"|"+ SE1->E1_CLIENTE +"|"+ SE1->E1_LOJA
	cIdDoc := FINGRVFK7( 'SE1', cChave )
	oModelVA:LoadValue("FK7DETAIL","FK7_IDDOC", cIdDoc )
	
	
	For nX := 1 to Len(aVAAuto)
		If !oSubFKD:IsEmpty()
			oSubFKD:AddLine()
		EndIf
		oSubFKD:SetValue("FKD_CODIGO"	, Padr(aVAAuto[nX,1],nTamCod) )
		oSubFKD:SetValue("FKD_VALOR"	, aVAAuto[nX,2] )
	Next

	If oModelVA:VldData()
		FWFormCommit( oModelVA )
	Else
		lRet	 := .F.
		cLog := cValToChar(oModelVA:GetErrorMessage()[4]) + ' - '
		cLog += cValToChar(oModelVA:GetErrorMessage()[5]) + ' - '
		cLog += cValToChar(oModelVA:GetErrorMessage()[6])        	
		Help( ,,"F040VALAC",,cLog, 1, 0 )
	Endif
	oModelVA:Deactivate()
	oModelVA:Destroy
	oModelVA := NIL

Else
	FINA460VA(cProcess)
Endif	

Return lRet

//-------------------------------------------------------------------
/*/ {Protheus.doc} F460Botao
Função para inclusão do botão Marcar/Desmarcar todos os titulos

@author Ana Paula Nascimento
@since 21/01/2017
@version 1.0

@return 
/*/
//-------------------------------------------------------------------

Function F460Botao(oPanel, oView, oModel)
	Local oButton	:= Nil
	Local oRadio	:= Nil
	Local nRadio	:= 1
	local aObjCoords := {}
	
	aAdvSize		:= MsAdvSize()
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4], 0, 0 }
	aAdd( aObjCoords , { 100 , 100 , .T. , .F. } )	
	aObjSize := MsObjSize( aInfoAdvSize , aObjCoords )
	
	@14,(aObjSize[1,4] / 2 - 120) Radio oRadio VAR nRadio ITEMS STR0129,STR0130 3D SIZE 100,10 OF oPanel PIXEL			//"Marcar todos os títulos"###"Desmarcar todos os títulos"
	@17,(aObjSize[1,4] / 2 - 55) BUTTON oButton PROMPT STR0131  SIZE 80,10 FONT oPanel:oFont ACTION MsgRun(STR0132,STR0133,{|| F460AMarca(oView,oModel,nRadio)}) OF oPanel PIXEL     //"Executar"###"Marca / Desmarca todos os títulos"###"Títulos" 

Return()


//-------------------------------------------------------------------
/*/ {Protheus.doc} F460AMarca
Função validar/marcar todos os titulos

@author Ana Paula Nascimento
@since 21/01/2017
@version 1.0

@return 
/*/
//-------------------------------------------------------------------

Function F460AMarca(oView,oModel,nAcao)
	Local nX		:= 0
	Local lMarca	:= .F.
	Local lMarkAll:= .T.
	Local oModel	:= FWModelActive()
	Local oView := FwViewActive()
	Local oSubFO0		:= oModel:GetModel("MASTERFO0")
	Local oSubFO1		:= oModel:GetModel("TITSELFO1")
	Local oSubFO2		:= oModel:GetModel("TITGERFO2")
	Local cTitBlq		:= ""
	
	lCmc7 	:= IIF(Type("lCmc7") == "L", lCmc7, .F.)


	lNoMark:= .F.

	For nX := 1 To oSubFO1:Length()
		oSubFO1:GoLine(nX)
		
		lMarca := oSubFO1:GetValue("FO1_MARK")
		If nAcao == 1
			lMarca := .T.
		ElseIf nAcao == 2
			lMarca := .F.
			lNoMark:= .F.
		Else
			lMarca := !lMarca
		EndIf
		
		If (lMarca .And. !(oSubFO1:GetValue("FO1_MARK"))) .or. (!lMarca .And.  (oSubFO1:GetValue("FO1_MARK")))
			oSubFO1:LoadValue("FO1_MARK",lMarca) 
			F460TitGer( oModel, "FO1_MARK", oSubFO1,lCmc7,lMarkAll )
					
			If !(oSubFO1:GetValue("FO1_MARK")) .And. lMarca
				cTitBlq +=  STR0125 + SE1->E1_PREFIXO + " - "+ STR0126 + SE1->E1_NUM + " - " + STR0127 + SE1->E1_PARCELA +CRLF
				lNoMark:= .T.             
			EndIf
		EndIf
	Next

	If lNoMark .And. !(oSubFO1:GetValue("FO1_MARK"))// Caso não marcou algum titulo devido a concorrencia de usuários
		Help( ,,"TITBLOQ",,STR0128+ CRLF + CRLF + cTitBlq, 1, 0 )  
	EndIf 
	oSubFO1:GoLine(1)
	oView:Refresh()
	
Return