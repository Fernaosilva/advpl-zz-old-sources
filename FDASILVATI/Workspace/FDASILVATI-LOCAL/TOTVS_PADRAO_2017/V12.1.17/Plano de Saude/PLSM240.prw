#DEFINE CRLF chr( 13 ) + chr( 10 )

#Include "Plsmger.ch"
#Include "Colors.ch"
#Include "TopConn.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FILEIO.CH"

#DEFINE BASEINSSPF	1
#DEFINE INSSPF		2
#DEFINE BASEINSSPJ	3
#DEFINE INSSPJ		4
#DEFINE VLRFATURA	5
#DEFINE SALCONTRIB	6
#DEFINE PROLAB   	7
#DEFINE INSSPROLAB 	8

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM240
Integração com o Gestão de Pessoal, Financeiro e TAF para geração do e-Social para os autonomos.
S-1200 - Remuneração de trabalhador vinculado ao Regime Geral de Previd. Social

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Function PLSM240() 
Local aCoors		:=	FWGetDialogSize( oMainWnd )
Local oPanelMain	:= nil
Local oFWLayer		:= nil
Private oDlgPrinc	:= nil
Private oBrwPrinc	:= nil
Private aRet		:= {}	

DEFINE MSDIALOG oDlgPrinc TITLE ".:: e-Social - Plano de Saúde ::." FROM aCoors[ 1 ], aCoors[ 2 ] TO aCoors[ 3 ], aCoors[ 4 ] PIXEL
//--< Montagem da tela principal >---
oFWLayer := FWLayer():New()
oFWLayer:Init( oDlgPrinc,.F.,.T. )
oFWLayer:AddLine( 'LIN_MAIN',100,.F. )
oFWLayer:AddCollumn( 'COL_MAIN',100,.T.,'LIN_MAIN' )
oPanelMain := oFWLayer:GetColPanel( 'COL_MAIN','LIN_MAIN' )

//--< Browse Principal >---
oBrwPrinc := FWMBrowse():New()
oBrwPrinc:SetOwner( oPanelMain )
oBrwPrinc:SetDescription( "e-Social - Plano de Saúde" )
oBrwPrinc:SetAlias( "B5E" )
oBrwPrinc:SetMenuDef( "PLSM240" )
oBrwPrinc:DisableDetails()
oBrwPrinc:ForceQuitButton()
oBrwPrinc:SetProfileID( '0' )
oBrwPrinc:SetWalkthru( .F. )
oBrwPrinc:SetAmbiente( .F. )

oBrwPrinc:addLegend( "B5E_STATUS == '1'", "GREEN",	"Processado " )

oBrwPrinc:Activate()

Activate msDialog oDlgPrinc Center

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
MenuDef - MVC

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
	
	ADD OPTION aRotina Title 'Processar '	Action 'PLSM240PRO()'	OPERATION MODEL_OPERATION_INSERT ACCESS 0	
	ADD OPTION aRotina Title 'Detalhar'		Action 'msgRun( "Abrindo janela de detalhes...","Processando, por favor aguarde",{|| StaticCall( PLSM240,PLSM240Det ) } )'	OPERATION MODEL_OPERATION_VIEW ACCESS 0	
	ADD OPTION aRotina Title 'Excluir'		Action 'Processa({||PLSM240EXC()},"e-Social - Exclusao","Processando...",.T.)'	OPERATION MODEL_OPERATION_DELETE ACCESS 0	
		
Return aRotina

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
ModelDef - MVC

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()
Local oStruB5E := FWFormStruct( 1,'B5E',/*bAvalCampo*/,/*lViewUsado*/ )
Local oModel

//--< DADOS DO LOTE >---
oModel := MPFormModel():New( 'e-Social - Plano de Saúde' )
oModel:AddFields( 'MODEL_B5E',,oStruB5E )
	
oModel:SetDescription( "e-Social - Plano de Saúde" )
oModel:GetModel( 'MODEL_B5E' ):SetDescription( ".:: e-Social - Plano de Saúde ::." )
oModel:SetPrimaryKey( { "B5E_FILIAL","B5E_SUSEP","B5E_CMPLOT","B5E_NUMLOT","B5E_NMAREN" } )

Return oModel

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef - MVC

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()
Local oView     := nil
Local oModel	:= FWLoadModel( 'PLSM240' )
	
oView := FWFormView():New()
oView:SetModel( oModel )
Return oView

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM240Det
Monta janela PLSM240Det - Detalhes do arquivo

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function PLSM240Det

Local oBrwMovim	
Local oRltMovim
Local oPanelMain 
Local oFWLayer
Local aCoors	:= FWGetDialogSize( oMainWnd )
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Private oDlgSec

Define MsDialog  oDlgSec TITLE ".:: e-Social - Movimentos ::." FROM aCoors[ 1 ], aCoors[ 2 ] TO aCoors[ 3 ], aCoors[ 4 ] PIXEL
	
	//--< Define tamanho das abas superiores >---
	aSize := msAdvSize()
	
	aadd( aObjects,{ 100,100,.T.,.T. } )
	
	aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
	aPosObj := msObjSize( aInfo,aObjects,.T. )

	//--< Montagem da tela principal >---
	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlgSec,.F.,.T. )
	oFWLayer:AddLine( 'LINE', 100, .F. )
	oFWLayer:AddCollumn( 'COL', 100, .T., 'LINE' )
	oPanelMain := oFWLayer:GetColPanel( 'COL', 'LINE' )

	//--< Painel Superior - Contratos >---
	oBrwMovim := FWMBrowse():New()
	oBrwMovim:SetOwner( oPanelMain )
	oBrwMovim:SetDescription( "Movimentos" )
	oBrwMovim:SetAlias( "SRC" )
	oBrwMovim:SetMenuDef( '' )
	oBrwMovim:DisableDetails()
	oBrwMovim:ForceQuitButton()
	oBrwMovim:SetProfileID( '0' )
	oBrwMovim:SetWalkthru( .F. )
	oBrwMovim:SetAmbiente( .F. )
	oBrwMovim:Activate()

	//--< Relacionamento: Arquivos X Movimentos >---
	oRltMovim := FWBrwRelation():New()
	oRltMovim:AddRelation( oBrwPrinc,oBrwMovim, {;
		{ "RC_FILIAL","B5E_FILIAL"	},;		
		{ "RC_LOTPLS","B5E_LOTSRC"	} } )
	oRltMovim:Activate()

		
Activate MsDialog oDlgSec Center
	
Return



//------------------------------------------------------------------------------------------
/*/{Protheus.doc} grava
Grava os dados no padrão MVC

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function grava( nOpc,aCampos,cModel,cLoadModel )
Local oAux
Local oStruct
Local oModel
Local aAux
Local aErro

Local nI
Local nPos

Local lRet := .T.

oModel := FWLoadModel( cLoadModel )
oModel:setOperation( nOpc )
oModel:activate()

oAux	:= oModel:getModel( cModel )
oStruct	:= oAux:getStruct()
aAux	:= oStruct:getFields()

If( nOpc <> MODEL_OPERATION_DELETE )
	begin Transaction
		for nI := 1 to len( aCampos )
			If( nPos := aScan( aAux,{| x | AllTrim( x[ 3 ] ) == AllTrim( aCampos[ nI,1 ] ) } ) ) > 0
				If !( lRet := oModel:setValue( cModel,aCampos[ nI,1 ],aCampos[ nI,2 ] ) )
					aErro := oModel:getErrorMessage()						
					
						autoGrLog( "Id do formulário de origem:" 	+ ' [' + AllToChar( aErro[ 1 ] ) + ']' )
						autoGrLog( "Id do campo de origem: " 		+ ' [' + AllToChar( aErro[ 2 ] ) + ']' )
						autoGrLog( "Id do formulário de erro: " 	+ ' [' + AllToChar( aErro[ 3 ] ) + ']' )
						autoGrLog( "Id do campo de erro: " 			+ ' [' + AllToChar( aErro[ 4 ] ) + ']' )
						autoGrLog( "Id do erro: " 					+ ' [' + AllToChar( aErro[ 5 ] ) + ']' )
						autoGrLog( "Mensagem do erro: " 			+ ' [' + AllToChar( aErro[ 6 ] ) + ']' )
					
						mostraErro()
					
					disarmTransaction()
					exit
				EndIf
			EndIf
		next nI
	end Transaction
EndIf		

If( lRet := oModel:vldData() )
	oModel:commitData()
Else
	aErro := oModel:getErrorMessage()						
	
		autoGrLog( "Id do formulário de origem:" 	+ ' [' + AllToChar( aErro[ 1 ] ) + ']' )
		autoGrLog( "Id do campo de origem: " 		+ ' [' + AllToChar( aErro[ 2 ] ) + ']' )
		autoGrLog( "Id do formulário de erro: " 	+ ' [' + AllToChar( aErro[ 3 ] ) + ']' )
		autoGrLog( "Id do campo de erro: " 			+ ' [' + AllToChar( aErro[ 4 ] ) + ']' )
		autoGrLog( "Id do erro: " 					+ ' [' + AllToChar( aErro[ 5 ] ) + ']' )
		autoGrLog( "Mensagem do erro: " 			+ ' [' + AllToChar( aErro[ 6 ] ) + ']' )
	
		mostraErro()	
	
	disarmTransaction()
EndIf

oModel:deActivate()
oModel:destroy()
freeObj( oModel )
oModel := nil
delClassInf()
Return lRet
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM240PRO
Processa dados e-Social Plano de Saúde

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Function PLSM240PRO
Local cTitulo	:= "Processa dados e-Social Plano de Saúde"
Local cTexto	:= CRLF + CRLF + "Esta é a opção que irá efetuar a leitura das tabelas de impostos do PLS," + CRLF +;
								"processar as informações encontradas para a gravação das tabelas da" + CRLF +;
								"Folha com as informações a serem enviadas referente aos autonomos no e-Social."
Local aOpcoes	:= { "Processar","Cancelar" }
Local nTaman	:= 3
Local nOpc		:= aviso( cTitulo,cTexto,aOpcoes,nTaman )
Local lRet		:= .T.
Local lEnd		:= .F.

Private _oProc:= nil

If nOpc == 1 .And. pergEnvio(aRet)
	
	_oProc := MsNewProcess():New({|| PLESOCIAL( @lEnd, aRet ) },"Aguarde","Processando...",.F.)
    _oProc:Activate()
	
EndIf

Return
	
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} pergEnvio
Perguntas para processamento

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function pergEnvio(aRet)
Local lRet			:= .F.
Local aPergs		:= {}
Local aLocDig		:= {}
Local cOperadora	:= space( 04 )
Local cAno			:= space( 04 )
Local cMes			:= space( 02 )
Local cRDADe		:= space( 06 )
Local cRDAAte		:= space( 06 )
Local cProtDe		:= space( 08 )
Local cProtAte		:= space( 08 )
Local cLocNew		:= ""	
Local nX			:= 1

Private cLocDig		:= space( 250 ) // Necessário ser Private pois eh utilizado no CONPAD1


aadd(/*01*/ aPergs,{ 1,"Operadora",cOperadora,"@!",'.T.','B39PLS',/*'.T.'*/,40,.T. } )
aadd(/*02*/ aPergs,{ 1,"Ano Competência",cAno,"@R 9999",'.T.',,/*'.T.'*/,40,.T. } )
aadd(/*03*/ aPergs,{ 1,"Mês Competência",cMes,"@R 99",'.T.',,/*'.T.'*/,40,.T. } )
aadd(/*04*/ aPergs,{ 1,"RDA De",cRDADe,"@!",'.T.','BAUPLS',/*'.T.'*/,40,.F. } )
aadd(/*05*/ aPergs,{ 1,"RDA Até",cRDAAte,"@!",'.T.','BAUPLS',/*'.T.'*/,40,.T. } )
aadd(/*06*/ aPergs,{ 1,"Local Digit",cLocDig,"@!",'.T.','BCGMON',/*'.T.'*/,100,.T. } )
aadd(/*07*/ aPergs,{ 1,"Protocolo De",cProtDe,"@!",'.T.','BC1PLS',/*'.T.'*/,40,.F. } )
aadd(/*08*/ aPergs,{ 1,"Protocolo Até",cProtAte,"@!",'.T.','BC1PLS',/*'.T.'*/,40,.T. } )
	
If( paramBox( aPergs,"Parâmetros - Processa arquivo de envio ANS",aRet,/*bOK*/,/*aButtons*/,/*lCentered*/,/*nPosX*/,/*nPosy*/,/*oDlgWizard*/,/*cLoad*/'PLSM240',/*lCanSave*/.T.,/*lUserSave*/.T. ) )
	If validPergEnvio( aRet ) 
		lRet := .T.
	Else
		lRet := pergEnvio()
	EndIf

	If !Empty(aRet[6])
		aLocDig := strtokarr(AllTrim(aRet[6]),",")
		For nX = 1 To Len(aLocDig)
			cLocNew += "'" + aLocDig[nX] + "'"
			If nX <> Len(aLocDig)
				cLocNew += ","
			EndIf
		Next		
		aRet[6] := "( " + cLocNew + " )"
	EndIf
EndIf
	
Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} validPergEnvio
Valida perguntas para processamento

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function validPergEnvio( aRet )
Local nX		:= 0
Local lRet		:= .T.
Local cMsgErro	:= "Corrija os itens abaixo antes de prosseguir:" + CRLF + CRLF
Local aArea		:= {}
Local cRoteiro  := "AUT"
Local cPeriodo  := ""
Local cProcesso := "00003"
Local aPerAtual := {}
	
	for nX:=1 to len( aRet )
		If( nX == 1 )
			aArea := getArea()
			
			BA0->( dbSetOrder( 1 ) )
			If!( BA0->( dbSeek( xFilial( "BA0" ) + AllTrim( aRet[ 1 ] ) ) ) )
				lRet		:= .F.
				cMsgErro += " - Parâmetro 'Operadora' não cadastrado;" + CRLF
			EndIf
			
			restArea( aArea )
		ElseIf( nX == 2 .and. !empty( aRet[ 2 ] ) .and. len( AllTrim( aRet[ 2 ] ) ) < 4 )
			lRet		:= .F.
			cMsgErro += " - Parâmetro 'Ano Competência' preenchido incorretamente;" + CRLF
		ElseIf( nX == 3 .and. !empty( aRet[ 3 ] ) .and. !AllTrim( strZero( val( aRet[ 3 ] ),2 ) ) $ "01|02|03|04|05|06|07|08|09|10|11|12" )
			lRet		:= .F.
			cMsgErro += " - Parâmetro 'Mês Competência' preenchido incorretamente;" + CRLF
		EndIf
	next nX
	
	// Encontra o periodo e verIfica se esta ativo
	If fGetPerAtual(@aPerAtual, xFilial( "RCH" ), cProcesso, cRoteiro) .And. aPerAtual[1][1] >= (aRet[2]+aRet[3])
		cPeriodo	:= aPerAtual[1][1]
		cSemana		:= aPerAtual[1][2]
		dData 		:= aPerAtual[1][7]

		// VerIfica se o período não se encontra bloqueado
		If !fVldAccess(xFilial("SRC"), dData, cSemana,.F., cRoteiro, "3", "V") 	
			cMsgErro += " -Período se encontra bloqueado;" + CRLF
			lRet		:= .F.
		EndIf

	Else
		cMsgErro += " -Período informado não esta cadastrado ou já foi fechado;" + CRLF
		lRet		:= .F.
	EndIf

	If( !lRet )
		alert( cMsgErro )
	EndIf
Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLESOCIAL
Realiza o processamento daS tabelas BMR, BAU e SRA

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Function PLESOCIAL(lEnd, aRet, lAutoma)
Local cSql 		:= ""
Local cNumLote	:= ""
Local cPLTIPRE	:= GetNewPar("MV_PLTIPRE","1,2,3")
Local cAliasBMR	:= GetNextAlias()
Local nRegua	:= 0
Local nRegPro	:= 0
Local nI		:= 0
Local aCodPD    := { "", "", "", "", "", "", "", "" }
Local aIdCalc   := { "0350", ;  	//Base INSS Autonomo PF e JF
					 "0351", ;  	//INSS Autonomo PF
					 "0353", ;  	//Base INSS Autonomo PJ
					 "0354", ;  	//INSS Autonomo PJ
					 "0314", ;  	//Valor de Fatura Prestacao de Servicos
					 "0288", ;  	//Salario de Contribuicao Inss Outras Empresas
					 "0221",;   	//Sal.Contr.Aut./Pro-Lab. 15%
					 "0064"}    	//desconto de INSS	

DEFAULT lAutoma	:= .F.
					 
For nI := 1 To Len(aCodPD)
	aCodPD[nI] := Posicione("SRV", 2, xFilial("SRV")+(aIdCalc[nI]), "RV_COD")
	If Empty(aCodPD[nI])
		Aviso("Atenção", "Verba não cadastrada!" + aIdCalc[nI] + " - " + AllTrim(Tabela("35", aIdCalc[nI])),{"Ok"} ) 
		Return
	EndIf
Next nI	

// Deleta itens da SEFIP para não haver divergencias
PLSA825DEL()

cSql := " SELECT BMR_OPERDA, BMR_CODRDA, BMR_CODLAN, BMR_VLRPAG, BMR.R_E_C_N_O_ Recno, BMR_LOTB5E, "
cSql += " BAU_NOME, BAU_INSS, BAU_COPCRE, BAU_FILFUN, BAU_MATFUN, "
cSql += " RA_CC, RA_PROCES "
cSql += " FROM " + RetSqlName("BMR") + " BMR "
cSql += " INNER JOIN " + RetSQLName("BAU") + " BAU "
cSql += " ON  BAU_FILIAL = '" + xFilial("BAU") + "' "
cSql += " AND BAU_CODIGO = BMR_CODRDA "
cSql += " AND BAU.D_E_L_E_T_ = ' ' "
cSql += " INNER JOIN " + RetSQLName("SRA") + " SRA "
cSql += " ON RA_FILIAL = BAU_FILFUN "
cSql += " AND SRA.D_E_L_E_T_ = ' ' "
cSql += " AND RA_MAT = BAU_MATFUN "
cSql += " WHERE BMR_FILIAL = '" + xFilial("BMR") + "' "
cSql += " AND (BMR_CODRDA >= '" + aRet[4] + "' "
cSql += " AND BMR_CODRDA <= '" 	+ aRet[5] + "') "
cSql += " AND BMR_ANOLOT = '" 	+ aRet[2] + "' "
cSql += " AND BMR_MESLOT = '" 	+ aRet[3] + "' "
cSql += " AND BMR_LOTB5E = ' ' "
cSql += " AND BMR.D_E_L_E_T_ = ' ' "

cSql := ChangeQuery(cSql)

dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cSql),cAliasBMR,.F.,.T.)

nRegua := Contar(cAliasBMR,"!Eof()")
If !lAutoma
	_oProc:SetRegua1(nRegua)
EndIf
(cAliasBMR)->(dbGoTop())

If nRegua > 0
	cNumLote	:= getNumLote(aRet[2]+aRet[3],aRet[1])
Else	
	MsgAlert("Nenhum registro encontrado.")
EndIf

BLR->(DbSetOrder(1))

While !(cAliasBMR)->(Eof())
	nRegPro++
	If !lAutoma
		_oProc:IncRegua1(AllTrim(Str(nRegPro)) +"/"+ AllTrim(Str(nRegua)) + " registros processados ")
	EndIf
	If lEnd 		
		Alert( 'Execução cancelada pelo usuário.' )
		Exit
	EndIf	
	
	If !(EmpTy((cAliasBMR)->(BMR_CODLAN))) .AND. BLR->(MsSeek(xfilial("BLR") + (cAliasBMR)->(BMR_OPERDA) + (cAliasBMR)->(BMR_CODLAN))) .AND. !(empTy(BLR->(BLR_VERBA)))
		gravaSRC(BLR->(BLR_VERBA),  (cAliasBMR)->(BMR_VLRPAG), cAliasBMR, aRet, cNumLote)
	endIf

	(cAliasBMR)->(dbSkip())
EndDo

(cAliasBMR)->(dbCloseArea())

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} gravaSRC
Grava os dados na tabela SRC

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function gravaSRC(cCodPD, nVlrPag, cAlias, aRet, cNumLote)

Local cProcesso := (cAlias)->RA_PROCES 
Local cCenCust	:= (cAlias)->RA_CC
Local cFilFun	:= (cAlias)->BAU_FILFUN
Local cMatFun	:= (cAlias)->BAU_MATFUN
Local cAno		:= aRet[2]
Local cMes		:= aRet[3]
Local cRoteiro  := 'AUT'

SRC->(dbSetOrder(15)) //RC_FILIAL, RC_PROCES, RC_MAT, RC_PERIODO, RC_SEMANA, RC_ROTEIR, RC_PD, RC_CC, RC_ITEM, RC_CLVL, RC_SEQ, RC_DTREF                                                                                                                                            

If ! SRC->(MsSeek(cFilFun+cProcesso+cMatFun+cAno+cMes+'01'+cRoteiro+cCodPD+cCenCust))
	SRC->(RecLock("SRC", .T.))
	SRC->RC_FILIAL := cFilFun
	SRC->RC_MAT    := cMatFun
	SRC->RC_PD     := cCodPD
	SRC->RC_TIPO1  := "V"
	SRC->RC_CC     := cCenCust
	SRC->RC_TIPO2  := "G"
	SRC->RC_PERIODO:= cAno+cMes
	SRC->RC_ROTEIR := cRoteiro
	SRC->RC_PROCES := cProcesso
	SRC->RC_SEMANA := '01'
	SRC->RC_LOTPLS := cAno + cMes + cNumLote
	SRC->RC_CODRDA := (cAlias)->BMR_CODRDA
Else
	SRC->(RecLock("SRC", .F.))
EndIf
SRC->RC_VALOR  += nVlrPag
SRC->(MsUnlock())

flgBMR(cAlias, cAno+cMes+cNumLote)

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} flgBMR
Grava o campo BMR_LOTB5E para marcar que ja foi processada para envio do e-Social

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function flgBMR(cAlias, cLoteSRC )

BMR->(dbSetOrder(1))
BMR->(dbGoTo((cAlias)->(Recno)))

BMR->(RecLock("BMR", .F.))
	BMR->BMR_LOTB5E	:= cLoteSRC
BMR->(MsUnlock())

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} getNumLote
Pega o sequencial para o periodo selecionado.

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Static Function getNumLote(cPeriodo, cCodOpe)
Local cAlias	:= getNextAlias()
Local cNumLote	:= 0
Local aCampos	:= {}

BeginSQL Alias cAlias
	SELECT MAX( B5E_NUMLOT ) NUMLOT
	FROM %table:B5E% B5E
	WHERE
	B5E_FILIAL = %xFilial:B5E% AND
	B5E_PERIOD  = %exp:cPeriodo% AND	
	B5E.%notDel%
EndSQL

( cAlias )->( dbGoTop() )
cNumLote :=  strZero( iIf( !empty( ( cAlias )->( NUMLOT ) ),val( ( cAlias )->( NUMLOT ) ), 0 ) + 1, 4 )

( cAlias )->( dbCloseArea() )

aAdd( aCampos,{ "B5E_FILIAL"	,xFilial( "B5E" ) 	} )		// Filial
aAdd( aCampos,{ "B5E_CODINT"	,cCodOpe 			} )		// Operadora
aAdd( aCampos,{ "B5E_NUMLOT"	,cNumLote 			} )		// Lote
aAdd( aCampos,{ "B5E_STATUS"	,'1' 				} )		// Status
aAdd( aCampos,{ "B5E_CODUSR"	,retCodUsr() 		} )		// Codigo usuario corrente
aAdd( aCampos,{ "B5E_PERIOD"	,cPeriodo 			} )		// Periodo
aAdd( aCampos,{ "B5E_DATPRO"	,dDataBase 			} )		// Data Base
aAdd( aCampos,{ "B5E_HORPRO"	,AllTrim( time() ) 	} )		// Horario base
aAdd( aCampos,{ "B5E_LOTSRC"	,cPeriodo +cNumLote	} )		// RC_LOTPLS

grava( 3,aCampos,'MODEL_B5E','PLSM240' )

Return cNumLote

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSM240EXC
Realiza a exclusão do lote.

@author    Lucas Nonato
@version   V12
@since     15/01/2018
/*/
//------------------------------------------------------------------------------------------
Function PLSM240EXC(cChave, lAutoma)
Local cSql		:= ""
Local nRet		:= 0

DEFAULT cChave	:= AllTrim( B5E->B5E_PERIOD ) + AllTrim( B5E->B5E_NUMLOT )
DEFAULT lAutoma	:= .F.

If !lAutoma 
	If !MsgYesNo("Confirma a exclusão de todos as movimentações do lote [" + B5E->B5E_PERIOD + "]" + AllTrim(B5E->B5E_NUMLOT) + " ? ")
		Return
	EndIf
EndIf

SRC->(dbSetOrder( RetOrder( "SRC", "RC_FILIAL+RC_LOTPLS" ) ))	// RC_FILIAL, RC_LOTPLS
B5E->(dbSetOrder( 1 )) 	// B5E_FILIAL, B5E_PERIOD

Begin Transaction

ProcRegua(-1)

// BMR
cSql := " UPDATE " + RetSqlName('BMR') + " SET BMR_LOTB5E = ' ' " 
cSql += " WHERE BMR_FILIAL = '" + xFilial('BMR') + "' " 
cSql += " AND BMR_LOTB5E = '" + cChave + "' " 
cSql += " AND D_E_L_E_T_ = ' ' "  

nRet := TCSQLEXEC(cSql) 
If nRet >= 0 .AND. SubStr(Alltrim(Upper(TCGetDb())),1,6) == "ORACLE" 
   	nRet := TCSQLEXEC("COMMIT") 
EndIf

// SRC
While SRC->(MsSeek(xFilial('SRC') + cChave)) 
	IncProc("Excluindo registros " + Posicione("SRA", 1, xFilial("SRA")+ SRC->RC_MAT, "RA_NOME" ))
	SRC->(RecLock("SRC",.F.))
		SRC->(DbDelete())
	SRC->(MsUnLock())
EndDo

// B5E
If B5E->(MsSeek(xFilial('B5E') + cChave)) 
	B5E->(RecLock("B5E",.F.))
		B5E->(DbDelete())
	B5E->(MsUnLock())
EndIf

End Transaction

Return


