#INCLUDE "JURXFUNB.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} IsJurTab
Calcula a soma de todos os registros de um determinado campo de valor de qualquer tabela do modulo SIGAJURI.
Que faz referência a tabela de Assunto Jurídico (NSZ) através do campo CAJURI

Uso Geral.

@param 	cNomeCampo      	Nome do campo para ser somado
@param 	cAliasTabela 	    Alias da tabela
@param 	cAssuntoJuridico  	Código do Assunto Jurídico (CAJURI)
@param 	cRestricao       	Restrição para soma, notação em SQL
@param 	nValor           	Valor numérico do registro corrente

@Return nRet	         	Valor numérico de retorno

@sample
JURSOMA( 'NT3_VALOR', 'NT3', M->NT3_CAJURI, "AND NT3_MOVFIN = '1' ")                                

@author Raphael Zei
@since 23/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSOMA( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor )
Local nRet   := 0
Local cTmp   := GetNextAlias()
Local cQuery := ''
Local aArea  := GetArea()

ParamType 0 Var cNomeCampo       As Character
ParamType 1 Var cAliasTabela     As Character  
ParamType 2 Var cAssuntoJuridico As Character
ParamType 3 Var cCodigo          As Character
ParamType 4 Var cRestricao       As Character Optional Default ''
ParamType 5 Var nValor           As Numeric 

Do Case
	Case cRestricao == "A"
		cRestricao:="AND NSY_PESOMA = '1'"
	Case cRestricao =="B"
		cRestricao:="AND NSY_V1SOMA = '1'"
	Case cRestricao == "C"
		cRestricao:="AND NSY_V2SOMA = '1'"
	Case cRestricao == "D"
		cRestricao:="AND NSY_TRSOMA = '1'"
EndCase		



cQuery += "SELECT SUM( " + cNomeCampo + " ) SOMA "
cQuery += "  FROM " + RetSqlName( cAliasTabela ) + " " + cAliasTabela 
cQuery += " WHERE " + cAliasTabela + "_FILIAL = '" + xFilial( cAliasTabela ) + "' "
cQuery += "   AND " + cAliasTabela + "_CAJURI =  '" + cAssuntoJuridico + "' "
cQuery += "   AND " + cAliasTabela + "_COD <>  '" + cCodigo + "' "
cQuery += "   AND " + cAliasTabela + ".D_E_L_E_T_ = ' ' "
cQuery += cRestricao
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
                                                                         
If !(cTmp)->( EOF() )
  nRet := (cTmp)->SOMA + nValor
EndIf

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return nRet      


//-------------------------------------------------------------------
/*/{Protheus.doc} JURSITPROC
Verifica a situação do processo e as configurações para poder alterá-lo
com justificativa ou bloquear a alteração

Uso Geral.

@param 	cAssJur      	Código do Assunto Jurídico
@param 	cParametro 	    Nome do parâmetro da tela a verificar a permissão de operações     

@Return lRet	 	.T./.F. As informações são válidas ou não                         

@author Juliana Iwayama Velho
@since 04/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURSITPROC(cAssJur, cParametro, lAltSituac)
Local lRet      := .F.
Local cSituacao := ""
Local dEncerra  := ctod('')
Local aArea     := GetArea()   
Local oModel    := FWModelActive()

If  oModel:GetId() == 'JURA095'           
	dEncerra := If (!Empty(FwFldGet('NSZ_DTENCE')),FwFldGet('NSZ_DTENCE'),NSZ->NSZ_DTENCE)	
	cSituacao:= FwFldGet('NSZ_SITUAC')
	If cSituacao == Posicione('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_SITUAC') .And. lAltSituac
		lAltSituac := .F.
		dEncerra := Posicione('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_DTENCE')
	EndIf	
Else
	cSituacao:= Posicione('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_SITUAC')
	dEncerra := Posicione('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_DTENCE')
EndIf

ParamType 2 Var lAltSituac As Logical Optional default .F.

If (GetMV(cParametro,, '2') == '1') .And.;
	( ( lAltSituac .And. cSituacao == '1') .Or. ( !lAltSituac .And. cSituacao == '2' ) )
	
	If (GetMV('MV_JTVENJF',, '2') == '1')
		
		If MsgYesNo(STR0007 + DTOC(dEncerra) + STR0008)
			FWExecView(STR0003,'JURA166',3,,{||lRet := .T., lRet})
		EndIf
		
		If !lRet
			JurMsgErro(STR0011)
		EndIf
		
	Else
		If cSituacao == '2' .Or. lAltSituac
			JurMsgErro(STR0009)
		Else
			lRet := .T.			
		Endif
	EndIf
Else
	lRet := .T.
EndIf

RestArea( aArea )

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} IsJurTab
Retorna o código do cliente e o número do caso do assunto jurídico.

Uso Geral.

@param 	cAssuntoJuridico  	Código do Assunto Jurídico (CAJURI)
@param 	lTipo           	Informa o tipo de retorno: .T. para utilização do SIGAJURI (com os zeros a esquerda)
                                                       .F. para utilização do GED      (sem os zeros a esquerda)
@Return aRet	         	Array de retorno 1- Código do Cliente, 2- Número do Caso

@sample
JURSOMA( 'NT3_VALOR', 'NT3', M->NT3_CAJURI, "AND NT3_MOVFIN = '1' ")                                

@author Raphael Zei
@since 23/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURCLICAS0( cAssuntoJuridico, lTipo )
Local aRet     := {}
Local cAssunto := GetNextAlias()
Local cQuery   := ''
Local aArea    := GetArea()

ParamType 0 Var cAssuntoJuridico As Character
ParamType 1 Var lTipo            As Logical default .T.

cQuery += "SELECT NSZ_CCLIEN, NSZ_NUMCAS "
cQuery += "  FROM " + RetSqlName( 'NSZ' ) + '"NSZ"'
cQuery += " WHERE NSZ_FILIAL = '" + xFilial( 'NSZ' ) + "' "
cQuery += "   AND NSZ_COD =  '" + cAssuntoJuridico + "' "
cQuery += "   AND NSZ.D_E_L_E_T_ = ' ' "                   

dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cAssunto, .T., .F. )                    

TcSetField( cAssunto, 'NSZ_CCLIEN', 'C', TamSX3('NSZ_CCLIEN')[1], 0 )
TcSetField( cAssunto, 'NSZ_NUMCAS', 'C', TamSX3('NSZ_NUMCAS')[1], 0 )
                                            
if lTipo
  (cAssunto)->( dbEVal( { || aAdd( aRet, { (cAssunto)->NSZ_CCLIEN, (cAssunto)->NSZ_NUMCAS } ) } ,, { || !EOF() } ) )
else
  (cAssunto)->( dbEVal( { || aAdd( aRet, { AllTrim(STR(VAL((cAssunto)->NSZ_CCLIEN))), AllTrim(STR(VAL((cAssunto)->NSZ_NUMCAS))) } ) } ,, { || !EOF() } ) )
endif

(cAssunto)->( dbCloseArea() )

RestArea( aArea )

Return aRet   
              
//-------------------------------------------------------------------
/*/{Protheus.doc} JURQRYRD0
Monta a query de participantes conforme o parâmetro de retorno

@param 	cTipo Tipo do retorno dos participantes
	1 - Funcionários Ativos
	2 - Sócios
	3 - Sócios ou Revisores
	4 - Assinam Fatura

@Return cQuery	 	Query montada 

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JQRYRD0AT(cTipo)
	Local cQuery   := ""  
	//1 - Todos os ativos, 2 - Sócios Ativos, 3 - Sócio ou revisores Ativos
	IF cTipo == '1' .OR. cTipo == '2' .OR. cTipo == '3'
		cQuery := "	SELECT RD0.RD0_CODIGO, RD0.RD0_NOME, RD0.R_E_C_N_O_ RD0RECNO"
		cQuery += "   FROM "+RetSqlName("RD0")+" RD0, "
		cQuery += " 			 "+RetSqlName("NUR")+" NUR  "
		cQuery += " WHERE RD0.D_E_L_E_T_ = ' ' "
		cQuery += "   AND NUR.D_E_L_E_T_ = ' ' "
		cQuery += "   AND RD0.RD0_FILIAL = '" + xFilial( "RD0" ) + "'" 
		cQuery += "   AND NUR.NUR_FILIAL = '" + xFilial( "NUR" ) + "'" 
		cQuery += "   AND RD0.RD0_CODIGO = NUR.NUR_CPART  "
		cQuery += "	  AND RD0.RD0_DTADEM = ' ' "

		IF cTipo == '2' 
			cQuery += "   AND NUr.NUR_SOCIO  = '1' 
		Elseif cTipo == '3' 
			cQuery += "   AND (NUr.NUR_SOCIO  = '1' OR  NUR.NUR_REVFAT = '1')
		EndIf

	//4 - Participantes ativos cuja categoria pode assinar fatura
	ElseIf cTipo == '4'
		cQuery := "	SELECT RD0.RD0_CODIGO, RD0.RD0_NOME, RD0.R_E_C_N_O_ RD0RECNO "
		cQuery += "   FROM "+RetSqlName("RD0")+" RD0, "
		cQuery += " 			 "+RetSqlName("NUR")+" NUR  "
		cQuery += " 			 "+RetSqlName("NRN")+" NRN  "
		cQuery += " WHERE RD0.D_E_L_E_T_ = ' ' "
		cQuery += " 	AND NUR.D_E_L_E_T_ = ' ' "
		cQuery += "   AND NRN.D_E_L_E_T_ = ' ' "
		cQuery += "   AND RD0.RD0_FILIAL = '" + xFilial( "RD0" ) + "'" 
		cQuery += "   AND NUR.NUR_FILIAL = '" + xFilial( "NUR" ) + "'" 
		cQuery += "   AND RD0.RD0_FILIAL = NRN.NRN_FILIAL "
		cQuery += "   AND RD0.RD0_CODIGO = NUR.NUR_CPART  "
		cQuery += "   AND NUR.NUR_CCAT   = NRN.NRN_COD    "
		cQuery += " 	AND RD0.RD0_DTADEM = ' '            "
		cQuery += "   AND NRN.NRN_ASSINA = '1'            "
  Else //Se não for de nenhum tipo definido taz o record vazio (where 1=2).
		cQuery := "	SELECT RD0.RD0_CODIGO, RD0.RD0_NOME, RD0.R_E_C_N_O_ RD0RECNO"
		cQuery += "   FROM "+RetSqlName("RD0")+" RD0 "
		cQuery += " WHERE RD0.D_E_L_E_T_ = ' ' "
		cQuery += "   AND RD0.RD0_FILIAL = '" + xFilial( "RD0" ) + "'" 
		cQuery += "	  AND '1' = '2' "
	EndIf

Return cQuery
              
//-------------------------------------------------------------------
/*/{Protheus.doc} JURRD0
Verifica se o valor do campo de participante é válido quando o mesmo o 
digita no campo
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@Return cCampo	    Campo de participante a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não    

@sample
ExistCpo('RD0',M->NTE_CPART,1).AND.JURRD0('NTEDETAIL','NTE_CPART')

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURRD0(cMaster, cCampo, cTipo)

Local lRet     := .T.   
Local aArea    
Local cQuery   
Local cAlias   
Local oModel   

If IsInCallStack("IMPNUQ") .Or. IsInCallStack( "IMPNSZ" )  .Or. IsInCallStack( "IMPNT9" ) // flavio

Else
		lRet     := .F.		
		aArea    := GetArea()
		cQuery   := JQRYRD0AT(cTipo)
		cAlias   := GetNextAlias()
		oModel   := FWModelActive()
		
		cQuery := ChangeQuery(cQuery)
		                                
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
		
		(cAlias)->( dbSelectArea( cAlias ) )
		(cAlias)->( dbGoTop() )
		
		While !(cAlias)->( EOF() )
			If (cAlias)->RD0_CODIGO == oModel:GetValue(cMaster,cCampo)
				lRet := .T.
				Exit
			EndIf
			(cAlias)->( dbSkip() )
		End
		
		If !lRet
			JurMsgErro(STR0010)
		EndIf
		
		(cAlias)->( dbcloseArea() )
		RestArea(aArea)

Endif


Return lRet  
            
//-------------------------------------------------------------------
/*/{Protheus.doc} JURF3RD0
Monta a consulta padrão participantes ativos
Uso Geral.
@param 	cTipo Tipo do retorno dos participantes
	1 - Funcionários Ativos
	2 - Sócios
	3 - Sócios ou Revisores
	4 - Assinam Fatura
	
@Return lRet	 	.T./.F. As informações são válidas ou não       
@sample
Consulta padrão específica RD0ATV

@author Juliana Iwayama Velho
@since 14/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURF3RD0AT(cTipo)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JQRYRD0AT(cTipo)
Local aPesq    := {"RD0_CODIGO","RD0_NOME"}

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aArea )

If JurF3Qry( cQuery, 'JURRD0', 'RD0RECNO', @uRetorno, { 0, 0, 400, 600 }, aPesq )
	RD0->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURGRUPOAJ
Separa os campos em grupos na tela para inclusão das informações de 
assunto jurídico
Uso Geral.

@param cTabela  	Tabela a ser utilizada, para verificar se possui folders
@param oStruct	    FWFormStruct a ser verificado
@param aCampos	 	Array dos campos referentes ao Assunto Juridico (segundo grupo)
@param cTitGrupo1	Título do primeiro grupo
@param cTitGrupo2	Título do segundo grupo

@sample
JURGRUPOAJ( 'NTA', oStruct, {'NTA_CCLIEN','NTA_LCLIEN','NTA_DCLIEN','NTA_NUMCAS','NTA_PATIVO','NTA_PPASSI',;
			'NTA_DSITUA','NTA_NUMPRO','NTA_DTDIST'},STR0009, STR0020 )

@author Juliana Iwayama Velho
@since 17/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURGRUPOAJ( cTabela, oStruct, aCampos, cTitGrupo1, cTitGrupo2 )
Local aArea      := GetArea()
Local aAreaSXA   := SXA->( GetArea() )
Local lTemFolder := .F.
Local nI         := 0

SXA->( dbSetOrder( 1 ) )
lTemFolder := SXA->( dbSeek( cTabela ) ) //ainda não está sendo utilizado

oStruct:AddGroup(cTitGrupo1, "1", {} )
oStruct:AddGroup(cTitGrupo2, "2", {} )

aEval( oStruct:aFields, { |x,y| oStruct:SetGroupField(oStruct:aFields[y][1],"1") } )

For nI := 1 To Len( aCampos )
	oStruct:SetGroupField(aCampos[nI],"2")
Next         

RestArea( aAreaSXA )
RestArea( aArea )

Return NIL
                 
//-------------------------------------------------------------------
/*/{Protheus.doc} JAVLDCAMPO
Verifica se o valor informado para um campo pertence a um registro validado por outro campo
Uso Geral.

@param 	cMaster  		Fields ou Grid a ser verificado
@param  cCampo	  	Campo do Fields ou Grid a ser verificado
@param 	cTabela   	Tabela que será consultada
@param 	cTabCampo 	Campo da Tabela de consulta que será validado
@param 	cValValido	Valor que indicará se o campo da tabela é valido

@Return lRet	 	.T./.F. As informações são bcválidas ou não    

@sample
(ExistCpo('NRB',M->NSZ_CAREAJ,1).AND.(JAVLDCAMPO('NSZMASTER', 'NSZ_CAREAJ', 'NRB', 'NRB_ATIVO', '1' ))).OR.Vazio()

(ExistCpo('CTO',M->NRE_MOEDA,1).AND.(JAVLDCAMPO('NREMASTER', 'NRE_MOEDA', 'CTO', 'CTO_BLOQ', '2' ))).OR.Vazio()

@author Juliana Iwayama Velho / David Gonçalves Fernandes
@since 25/09/09
@version 1.0                                                
/*/
//-------------------------------------------------------------------
Function JAVLDCAMPO(cMaster, cCampo, cTabela, cTabCampo , cValValido)
Local lRet     := .F.
Local aArea    := GetArea()   
Local oModel   := FWModelActive()
                        
lRet := Posicione(cTabela, 1 , xFilial(cTabela) + oModel:GetValue(cMaster,cCampo) , cTabCampo) == cValValido

If !lRet
	JurMsgErro(STR0010)
EndIf

RestArea( aArea )

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} JIndiceConstante 
/*/
//-------------------------------------------------------------------
Function JIndiceConstante (oView, cModel, cCampo)     
  JConstante ( 'I', cModel, cCampo ) 
  oView:Refresh()
Return Nil

Function JJurosConstante (oView, cModel, cCampo)     
  JConstante ( 'J', cModel, cCampo ) 
  oView:Refresh()
Return Nil

Function JConstante ( cTipo, cModel, cCampo )
Local aArea     := GetArea()
Local oModel    := FWModelActive()  
Local cIdBrowse := ''
Local oDlg           
Local oTela    
Local oPnlBrw
Local oBtnVlrBase
Local oBtnVlrAtual    
Local oBtnIndBase
Local oBtnIndAtual
Local oBtnAbreSoma
Local oBtnFechaSoma
Local oBtnVlrJuros
Local oBtnQtdDias
Local oBtnQtdMeses
Local oBtnSair

aCoord := { 0, 0, 400, 200 } 

nOperacao := oModel:GetOperation()

if nOperacao > 2 .and. nOperacao < 6 
                                                    
  Define MsDialog oDlg FROM aCoord[1], aCoord[2] To aCoord[3], aCoord[4] Pixel 
  
  oTela     := FWFormContainer():New( oDlg )
  cIdBrowse := oTela:createHorizontalBox( 100 )
  oTela:Activate( oDlg, .F. )
  oPnlBrw   := oTela:GeTPanel( cIdBrowse )
  
  if cTipo = 'I'
  
    oBtnVlrBase  :=tButton():New(05,25,'Valor Base'      ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {VAL_BASE}'  ), oDlg:End()},50,12,,,,.T.)  
    oBtnIndBase  :=tButton():New(20,25,'Índice Base'     ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {IND_BASE}'  ), oDlg:End()},50,12,,,,.T.)  
    oBtnIndAtual :=tButton():New(35,25,'Índice Atual'    ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {IND_ATUAL}' ), oDlg:End()},50,12,,,,.T.)            
    oBtnAbreSoma :=tButton():New(50,25,'Abrir Somatória' ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + '['            ), oDlg:End()},50,12,,,,.T.)            
    oBtnFechaSoma:=tButton():New(65,25,'Fechar Somatória',oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ']'            ), oDlg:End()},50,12,,,,.T.)                    
    
  elseif cTipo = 'J'                    
  
    oBtnVlrAtual:=tButton():New(05,25,'Valor Atual',oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {VAL_ATUAL}' ), oDlg:End()},50,12,,,,.T.)  
    oBtnVlrJuros:=tButton():New(20,25,'Valor Juros',oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {VAL_JUROS}' ), oDlg:End()},50,12,,,,.T.)      
    oBtnQtdDias :=tButton():New(35,25,'Qtde. Dias' ,oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {QTD_DIAS}'  ), oDlg:End()},50,12,,,,.T.)  
    oBtnQtdMeses:=tButton():New(50,25,'Qtde. Meses',oDlg,{||oModel:SetValue( cModel, cCampo, Alltrim( fwfldget( cCampo ) ) + ' {QTD_MESES}' ), oDlg:End()},50,12,,,,.T.)          
      
  endif;
          
  oBtnSair:=tButton():New(185,25,'Sair',oDlg,{||oDlg:End()},50,12,,,,.T.)
  
  Activate MsDialog oDlg Centered                   
  
endif  

RestArea( aArea )              
  
Return NIL

Function JurLoadCon( oGrid, cAlias, cEntida, cChvEnt )
Local aArea      := GetArea()
Local aAreaSU5   := GetArea()
Local aLine      := {}
Local aRet       := {}
Local aStruct    := {}
Local cQuery     := ''
Local cSelect    := ''
Local cTmp       := ''
Local nX         := 0
Local nI         := 0
Local oModel     := oGrid:GetModel()
Local oModelAC8
nOperation := oModel:GetOperation()

SU5->( dbSetOrder( 1 ) )

If !( nOperation == MODEL_OPERATION_INSERT )
	aStruct   := oGrid:oFormModelStruct:GetFields()
	
	For nX := 1 To Len( aStruct )
		If aStruct[nX][MODEL_FIELD_TIPO] <> "M" .AND. ( cAlias )->( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) <> 0
			cSelect += ", " + aStruct[nX][MODEL_FIELD_IDFIELD]
		EndIf
	Next nX
	
	cSelect := SubStr( cSelect, 2 ) + " "
	
	If  cAlias == 'AC8'
		cQuery := " SELECT " + PrefixoCpo( cAlias ) + "_FILIAL, R_E_C_N_O_ RECNO, " + cSelect
		cQuery += "   FROM " + RetSqlName( cAlias ) + " " + cAlias + " "
		cQuery += "  WHERE AC8_FILIAL = '" + xFilial( 'AC8' ) + "' "
		cQuery += "    AND AC8_FILENT = '" + xFilial( cEntida ) + "' "
		cQuery += "    AND AC8_ENTIDA = '" + cEntida + "' "
		cQuery += "    AND AC8_CODENT = '" + cChvEnt + "' "
		cQuery += "    AND AC8.D_E_L_E_T_ = ' ' "
		cQuery += "    AND D_E_L_E_T_ = ' ' "
		
		cTmp := GetNextAlias()
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
		
		For nX := 1 To Len( aStruct )
			If ( aStruct[nX][MODEL_FIELD_TIPO] <> "C" .AND. (cTmp)->( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) <> 0 )
				TcSetField( cAlias, aStruct[nX][MODEL_FIELD_IDFIELD], aStruct[nX][MODEL_FIELD_TIPO], aStruct[nX][MODEL_FIELD_TAMANHO], aStruct[nX][MODEL_FIELD_DECIMAL] )
			EndIf
		Next
		
		While !(cTmp)->( EOF() )
			aLine := {}
			
			For nX := 1 To Len( aStruct )
				
				If (cTmp)->( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) <> 0
					aAdd( aLine, (cTmp)->( FieldGet( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) ) )
				Else
					aAdd( aLine, CriaVar( aStruct[nX][MODEL_FIELD_IDFIELD]  ) )
				EndIf
				
			Next nX
			
			aAdd( aRet, { (cTmp)->RECNO, aLine } )
			
			(cTmp)->( dbSkip() )
		End
		
		(cTmp)->( dbCloseArea() )
		
	ElseIf cAlias == 'SU5'
		
		oModelAC8 := oModel:GetModel( 'AC8DETAIL' )
		
		For nI := 1 To oModelAC8:GetQtdLine()
			oModelAC8:GoLine( nI )
			cCodCont := oModelAC8:GetValue( 'AC8_CODCON' )
			
			If SU5->( dbSeek( xFilial( 'SU5' ) + cCodCont )  )
				aLine := {}
				
				For nX := 1 To Len( aStruct )
					
					If  (cAlias)->( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) <> 0
						aAdd( aLine, (cAlias)->( FieldGet( FieldPos( aStruct[nX][MODEL_FIELD_IDFIELD] ) ) ) )
					Else
						aAdd( aLine, CriaVar( aStruct[nX][MODEL_FIELD_IDFIELD]  ) )
					EndIf
					
				Next nX
				
				aAdd( aRet, { (cAlias)->( RECNO()) , aLine } )
				
			EndIf
		Next
		
	EndIf
	
EndIf

If Empty( aRet )
	aLine := {}
	For nX := 1 To Len( aStruct )
		aAdd( aLine, CriaVar( aStruct[nX][MODEL_FIELD_IDFIELD] ) )
	Next
	aAdd( aRet, { 0, aLine } )
EndIf

RestArea( aAreaSU5 )
RestArea( aArea )

Return aRet

Function JurSetCon( oModel, cEntida, cChvEnt )
Local lRet    := .T.
Local cFilEnt := xFilial( cEntida )
Local cFilAC8 := xFilial('AC8')
Local nI
//Local nOperation := oModel:GetOperation()

oModelSU5  := oModel:GetModel( 'SU5DETAIL' )
oModelAC8  := oModel:GetModel( 'AC8DETAIL' )

nQtdLinAC8 := oModelAC8:GetQtdLine()

For nI := 1 To Len( oModelSU5:aCols )//oModelSU5:GetQtdLine()
	
	oModelSU5:GoLine( nI )
	
	If nI > nQtdLinAC8  .or. INCLUI
		
		If !oModelSU5:IsDeleted()

			// Grava dados de relacionamento
			If nI > 1
				oModelAC8:AddLine()
			EndIf
			
			If !(oModelAC8:LoadValue( 'AC8_FILIAL', cFilAC8 ) .AND. ;
				oModelAC8:LoadValue(  'AC8_FILENT', cFilEnt ) .AND. ;
				oModelAC8:LoadValue(  'AC8_ENTIDA', cEntida ) .AND. ;
				oModelAC8:LoadValue(  'AC8_CODENT', cChvEnt ) .AND. ;
				oModelAC8:LoadValue(  'AC8_CODCON', oModelSU5:GetValue('U5_CODCONT') ) )
				JurMsgErro( 'Erro ao gravar na tabela de relacionamento de contato' )
				lRet := .F.
			Endif

		EndIf

	Else
		
		If oModelSU5:IsDeleted()
			// Deletou o contato deleta a relacao
			oModelAC8:GoLine( nI )
			oModelAC8:DeleteLine()
			// Retorna a SU5 porque quem é deletado é so a relacao
			oModelSU5:UnDeleteLine()
		Endif
		
	EndIf
	
Next

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURGENF3
Cria uma consulta padrão com os campos que fazem parte da tabela

@param	cTabela   Identificador da tabela que será carregado os dados
@sample
JURGENF

@author Clóvis Eduardo Teixeira
@since 29/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURGENF3() 
 
Local aCpos     := {}       //Array com os dados
Local aRet      := {}       //Array do retorno da opcao selecionada
Local oDlg                  //Objeto Janela
Local oLbx                  //Objeto List box
Local cTitulo   := STR0009  //Titulo da janela --Campos do sitema
Local cNoCpos   := ""   
Local cDescr    := STR0012 
Local cTabela   := "NSZ"
	    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procurar campo no SX3³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
SX3->(dbSetOrder(1))
SX3->(dbSeek(M->cTabela))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega o vetor com os campos da tabela selecionada³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While !SX3->(Eof()) .And. X3_ARQUIVO == M->cTabela
   
   If X3USO(SX3->X3_USADO) .AND. SX3->X3_CONTEXT <> "V" .AND. !AllTrim(SX3->X3_CAMPO) $ cNoCpos
	   aAdd( aCpos, { SX3->X3_CAMPO, SX3->&cDescr } )
   EndIf
   
   SX3->(DbSkip())
   
Enddo

If Len( aCpos ) > 0

	DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,500 PIXEL
	
	   @ 10,10 LISTBOX oLbx FIELDS HEADER STR0010, STR0011  SIZE 230,95 OF oDlg PIXEL	
	
	   oLbx:SetArray( aCpos )
	   oLbx:bLine     := {|| {aCpos[oLbx:nAt,1], aCpos[oLbx:nAt,2]}}
	   oLbx:bLDblClick := {|| {oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]}}} 	                   

	DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION (oDlg:End(), aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2]})  ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg CENTER
	
	//M->ADI_CAMPO  := iIF(Len(aRet) > 0, aRet[1],"")
    //M->ADI_CPODES := iIF(Len(aRet) > 0, aRet[2],"") 
	
	oEnch:Refresh()
	
EndIf	

Return aRet
           
//-------------------------------------------------------------------
/*/{Protheus.doc} JA094VNT9
Valida se o envolvido pertence ao processo.
Uso Geral.

@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 16/10/09
@version 1.0
/*/
//-------------------------------------------------------------------  
Function JAVLDNT9( cEnvolv, cAssJur )
Local aArea    := GetArea()
Local aAreaNT9 := NT9->( GetArea() )
Local lRet     := .F.

If !Empty(cEnvolv)
	
	NT9->( dbSetOrder( 2 ) )
	If NT9->( dbSeek( xFilial( 'NT9' ) + cAssJur ) )
		
		While !NT9->( EOF() ) .AND. xFilial( 'NT9' ) + cAssJur == NT9->NT9_FILIAL + NT9->NT9_CAJURI
			If (cEnvolv == NT9->NT9_COD)
				lRet := .T.
				Exit
			Endif
			NT9->( dbSkip() )
		End
		
	EndIf
	
	If !lRet
		JurMsgErro( STR0010 )
	EndIf
	
Else
	lRet := .T.
EndIf

RestArea( aAreaNT9 )
RestArea( aArea )

Return lRet

Function JQRYNRL(cTipoA, cTipoS,cArea)
Local cQuery  := ""    

cQuery := "	SELECT NRL.NRL_COD, NRL.NRL_DESC, NRL.R_E_C_N_O_ NRLRECNO"
cQuery += "   FROM "+RetSqlName("NRL")+" NRL, "
cQuery += " 	   "+RetSqlName("NRB")+" NRB  "
cQuery += " WHERE NRL.D_E_L_E_T_ = ' ' "
cQuery += "   AND NRB.D_E_L_E_T_ = ' ' "
cQuery += "   AND NRL.NRL_FILIAL = '" + xFilial( "NRL" ) + "'"
cQuery += "   AND NRL.NRL_ATIVO  = '"+cTipoS+"'"
cQuery += "   AND NRL.NRL_CAREA  =  '"+cArea+"'"
cQuery += "   AND NRL.NRL_CAREA  =  NRB.NRB_COD"
cQuery += "   AND NRB.NRB_FILIAL = '" + xFilial( "NRB" ) + "'"
cQuery += "   AND NRB.NRB_ATIVO  = '"+cTipoA+"'"

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JURNRLV
Verifica se o valor do campo de subárea é válido conforme a área ativa 
e se a subárea está ativa também
Uso Geral.

@param 	cMaster  	Fields ou Grid a ser verificado
@param  cCampo	    Campo de código da subárea a ser verificado   
@param  cTipoA		Se a área está ativa ou não (1=Sim;2=Não)
@param  cTipoS		Se a subárea está ativa ou não (1=Sim;2=Não)
@param  cArea		Área a ser verificada
@Return lRet	 	.T./.F. As informações são válidas ou não    

@sample
(ExistCpo('NRL',M->NSZ_CSUBAR,1).AND.(JURNRLV('NSZMASTER','NSZ_CSUBAR','1','1',M->NSZ_CAREAJ))).OR.Vazio()

@author Juliana Iwayama Velho
@since 02/09/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNRLV(cMaster, cCampo, cTipoA, cTipoS, cArea)
Local lRet     := .F.
Local aArea    := GetArea()
Local cQuery   := JQRYNRL(cTipoA,cTipoS,cArea)
Local cAlias   := GetNextAlias()
Local oModel   := FWModelActive()

cQuery := ChangeQuery(cQuery)
                                
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NRL_COD == oModel:GetValue(cMaster,cCampo)
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0010)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet  
            
//-------------------------------------------------------------------
/*/{Protheus.doc} JURNRLF3
Monta a consulta padrão de subárea
Uso Geral.
@param  cTipoA		Se a área está ativa ou não (1=Sim;2=Não)
@param  cTipoS		Se a subárea está ativa ou não (1=Sim;2=Não)
	
@Return lRet	 	.T./.F. As informações são válidas ou não       
@sample

@author Juliana Iwayama Velho
@since 24/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURNRLF3(cTipoA, cTipoS)
Local lRet     := .F.
Local aArea    := GetArea()
Local cAreaNRL := ""
Local cQuery   := ""    
Local oModel
Local aPesq			:= {"NRL_COD", "NRL_DESC"}

Default cTipoA := '1'
Default cTipoS := '1'

If IsPesquisa()

  If !Empty(M->NSZ_CAREAJ)
    cAreaNRL := M->NSZ_CAREAJ
  EndIf
    
Else

	oModel   := FwModelActive()
	
	If  oModel:GetId() == 'JURA095'  .Or. oModel:GetId() == 'JURA055'
		cAreaNRL := FwFldGet( 'NSZ_CAREAJ' )
	ElseIf  oModel:GetId() == 'JURA070'
		If "NUU_CSUBAR" $ readvar()
			cAreaNRL := FwFldGet( 'NUU_CAREAJ' )
		Else
			cAreaNRL := FwFldGet( 'NVE_CAREAJ' )
		EndIf
	EndIf  
	
EndIf

cQuery := ChangeQuery(JQRYNRL(cTipoA,cTipoS,cAreaNRL), .F. )

uRetorno := ''

RestArea( aArea )

If JurF3Qry( cQuery, 'JURNRL', 'NRLRECNO', @uRetorno, { 0, 0, 400, 600 }, aPesq )
	NRL->( dbGoto( uRetorno ) )
	lRet := .T.  
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURCORVLRS
Realiza a correção monetária dos valores conforme assunto jurídico
Uso Geral.

@param  cTabela		Nome da tabela
	
@Return lRet	 	.T./.F. As informações são válidas ou não       
@sample

@author Juliana Iwayama Velho
@since 15/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURCORVLRS(cTabela)
Local nC
Local lRet 	  := .T.
Local aArea   := GetArea()
//Local aAreaSX3:= SX3->( GetArea() )
Local aCampos := {}
Local cAssJur := &(cTabela+'->'+cTabela+'_CAJURI')

If MsgYesNo(STR0014)
	
	/*
	dbSelectArea( 'SX3' )
	SX3->( dbSetOrder( 1 ) )
	SX3->( dbSeek( cTabela ) )
	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == cTabela
		If X3USO(SX3->X3_USADO) .AND. SX3->X3_CONTEXT <> "V" .AND. SX3->X3_TIPO == 'N'
			aAdd( aCampos, X3_CAMPO )
		EndIf
		SX3->(DbSkip())
	End	
	*/
  	aCpos:=SmallBra()
	nAt := aScan(aCpos, {|aX|  aX[1] == cTabela})
	For nC:=1 to len(aCpos[nAt][4])
		IF X3USO(aCpos[nAt][4][nC][1]) .AND. (FieldDIC(aCpos[nAt][4][nC][1],2, cTabela )=='N')
			aAdd( aCampos, aCpos[nAt][4][nC][1] )
		ENDIF
	Next nC
	    
	If !Empty(cAssJur)
		lRet := JURA002({ cAssJur },,,,aCampos,cTabela)
	EndIf
	
	If lRet
		JurMsgErro(STR0015)
	EndIf
Else
	lRet := .F.
EndIf

//RestArea(aAreaSX3)
RestArea(aArea   )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JurValTpAs
Valida se o código do assunto jurídico pode ser utilizado pelo usuário
conforme o tipo de assunto jurídico vinculado ao mesmo.
Uso Geral.

@param  cAssJur		Código do assunto jurídico
	
@Return lRet	 	.T./.F. As informações são válidas ou não       
@sample

@author Juliana Iwayama Velho
@since 21/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurValTpAs(cAssJur)
Local lRet  := .T.
Local cSQL  := ""
Local cAlias:= GetNextAlias()
Local aArea := GetArea()

If !IsPesquisa() .And. !Empty(cAssJur)
	
	cSQL := "SELECT NSZ_COD CODIGO FROM "+RetSqlName("NSZ")+" NSZ"
	cSQL += " WHERE NSZ_FILIAL = '"+xFilial("NSZ")+"' "
	cSQL += "   AND NSZ.D_E_L_E_T_ = ' ' "
	cSQL += "   AND NSZ.NSZ_COD = '"+cAssJur+"'"
	
/*	if IsInCallStack( 'JURA076' ) .And. oCmbConfig <> NIL
		cSQL += "AND NSZ_TIPOAS IN (" + JurTpAsJr(__CUSERID,,oCmbConfig:cValor) + ") "
	elseif IsInCallStack( 'JURA162' )
		cSQL += "   AND NSZ.NSZ_TIPOAS IN (" + JurTpAsJr(__CUSERID) + ") "
	endif	*/
	
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cAlias,.T.,.T.)
	
	If (cAlias)->(EOF())
		lRet := .F.
		JurMsgErro(STR0016)
	EndIf
	
	(cAlias)->( dbcloseArea() )
	
EndIf

RestArea(aArea)

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurVDtDist
Valida se a data é superior a atual ou inferior a data de distribuição
Uso Geral.

@param  cCampoAs		Campo de assunto jurídico
@param  cCamposDt		Campo de data
	
@Return lRet	 	.T./.F. As informações são válidas ou não       
@sample

@author Juliana Iwayama Velho
@since 22/06/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurVDtDist(cCampoAs,cCampoDt)
Local lRet      := .T.
Local cAssJur   := FwFldGet(cCampoAs)
Local dData     := FwFldGet(cCampoDt)
Local dDistrib  := ''
Local oModel    := FWModelActive()
Local oModelNUQ := oModel:GetModel('NUQDETAIL')
Local nCt

If oModelNUQ <> Nil
	For nCt := 1 To oModelNUQ:GetQtdLine()
		oModelNUQ:GoLine( nCt )
		If oModelNUQ:GetValue('NUQ_INSATU') == '1' .And. !oModelNUQ:IsDeleted()
			dDistrib := oModelNUQ:GetValue('NUQ_DTDIST')
		EndIf
	Next
EndIf

If !Empty(cAssJur) .And. !Empty(dDistrib) .And. !Empty(dData)
	If dData > Date()
		JurMsgErro(STR0019 + AllTrim(RetTitle(cCampoDt)) + STR0017)
		lRet := .F.
	Else
		If GetMV('MV_JBLQDIS',, '1') == '1'
			If !Empty(dDistrib)
				If (dData < dDistrib)
					JurMsgErro(STR0019 + AllTrim(RetTitle(cCampoDt)) + STR0018)
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JurTpAsJr
Função que verifica os tipo de assuntos jurídicos que o usuário esta
habilitado para filtrar os registros dos cadastros filhos, como Andamento,
Follow-up, Garantias, Despesas.

@Param  	cUser       Código do usuário                               
@param  	lSepara 	Boleano para concatenar os tipos para consulta padrão (.T./.F.)

@Return 	cTipoAj		Código(s) do(s) tipo(s) de assunto jurídico

@author Juliana Iwayama Velho
@since 05/07/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JurTpAsJr(cUser,lSepara,dConf)

Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local aVetor    := {}
Local cTipoAj   := ''
Local nI
Local cQry

Default lSepara := .T.

cPerfil:=POSICIONE("NZY",2,XFILIAL("NZY")+CUSER,'NZY_RESTPF') 

cQry:="SELECT DISTINCT NZZ.NZZ_RESTJW FROM NZZ,SX5,NZY "
cQry+=" WHERE NZZ.NZZ_FILIAL = '"+xFilial("NZZ")+"' AND SX5.X5_FILIAL = '"+xFilial("SX5")+"' AND NZY.NZY_FILIAL = '"+xFilial("NZY")+"'" 
cQry+=" AND SX5.X5_TABELA = 'JW' AND NZY_CODUSR = '"+cuser+"'" 
cQry+=" AND NZZ_COD IN ("+cPerfil+")"
cQry+=" AND NZZ.D_E_L_E_T_= ' ' AND SX5.D_E_L_E_T_= ' ' AND NZY.D_E_L_E_T_= ' '"
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cAliasQry,.T.,.F.)
dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())

While !(cAliasQry)->( EOF())
	
	aAdd(aVetor, (cAliasQry)->NZZ_RESTJW )
	(cAliasQry)->(DbSkip())
	
End

If Len(aVetor) == 0
	Return cTipoAj
ElseIf Len(aVetor) == 1
	cTipoAj := aVetor[1]
	IF AT(",", cTipoAj )  == 1
 		cTipoAj:=STRTRAN(cTipoAj,",",,,1)
 	Endif	
Else
	If lSepara
		For nI := 1 to LEN(aVetor)
			If nI > 1
				cTipoAj+=","
			Endif
			cTipo := aVetor[nI]  
			cTipo:=STRTRAN(cTipo,",",,,)
			cTipoAj +=cTipo
		Next
	Else
		cTipoAj := "'  "
		For nI := 1 to LEN(aVetor)
			cTipoAj += "/"+aVetor[nI]+""                                                               '
		Next
		cTipoAj += "'"
	EndIf
Endif

(cAliasQry)->(dbCloseArea())

RestArea(aArea)

Return cTipoAj

//-------------------------------------------------------------------
/*/{Protheus.doc} JurCliLj

/*/
//-------------------------------------------------------------------
Function JurCliLj(cUser,lSepara,dConf)

Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local aVetor    := {}
Local cCliLJ   := '00'
Local nI
Local cQry
Default lSepara := .T.

cPerfil:=POSICIONE('NZY',2,XFILIAL('NZY')+cUser,'NZY_RESTPF')
	
cQry:="SELECT DISTINCT NZZ.NZZ_COD FROM NZZ,SX5,NZY "
cQry+=" WHERE NZZ.NZZ_FILIAL = '"+xFilial("NZZ")+"' AND SX5.X5_FILIAL = '"+xFilial("SX5")+"' AND NZY.NZY_FILIAL = '"+xFilial("NZY")+"'" 
cQry+=" AND SX5.X5_TABELA = 'JW' AND NZY_CODUSR = '"+cuser+"'" 
cQry+=" AND NZZ_COD IN ("+cPerfil+")"
cQry+=" AND NZZ.D_E_L_E_T_= ' ' AND SX5.D_E_L_E_T_= ' ' AND NZY.D_E_L_E_T_= ' '"
	
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cAliasQry,.T.,.F.)
dbSelectArea(cAliasQry)
(cAliasQry)->(DbgoTop())

While !(cAliasQry)->( EOF())
	
	aAdd(aVetor, POSICIONE("NZZ",1,XFILIAL("NZZ")+(cAliasQry)->NZZ_COD,"NZZ_RESTSA" ))
	(cAliasQry)->(DbSkip())
	
End
	

If Len(aVetor) == 0
	Return cCliLJ
ElseIf Len(aVetor) == 1
	cCliLJ := aVetor[1]
Else
	If lSepara
		cCliLJ := "''"
		For nI := 1 to LEN(aVetor)
			cCliLJ += ", '"+aVetor[nI]+"'"
		Next
	Else
		cCliLJ := "'  "
		For nI := 1 to LEN(aVetor)
			cCliLJ += "/"+aVetor[nI]+""
		Next
		cCliLJ += "'"
	EndIf
Endif


RestArea(aArea)

Return cCliLJ


//-------------------------------------------------------------------
/*/{Protheus.doc} JurPrf

/*/
//-------------------------------------------------------------------
Function JurPrf(cUser,lSepara,dConf)

Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local aVetor    := {}
Local cProc   := '00'
Local nI

Default lSepara := .T.

	
cQry:="SELECT DISTINCT NZY_RESTPF, NZY_COD FROM " + RetSqlName( 'NZY' ) + " NZY" 
cQry+=" WHERE NZY_FILIAL = '" +xFilial("NZY")+"' AND NZY.D_E_L_E_T_ = ' ' "
cQry+=" AND NZY_CODUSR = '"+cUser+"'"

cQry := ChangeQuery(cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"PRF",.T.,.F.)
	

dbSelectArea("PRF")
PRF->(DbgoTop())

While !PRF->( EOF())
	
	aAdd(aVetor, PRF->NZY_COD )
	PRF->(DbSkip())
	
End

If Len(aVetor) == 0
	Return cProc
ElseIf Len(aVetor) == 1
	cProc := aVetor[1]
Else
	If lSepara
		For nI := 1 to LEN(aVetor)
			cProc += ","+aVetor[nI]
		Next
	Else
		cProc := "'  "
		For nI := 1 to LEN(aVetor)
			cProc += "/"+aVetor[nI]+""
		Next
		cProc += "'"
	EndIf
Endif

PRF->(dbCloseArea())

RestArea(aArea)

Return cProc     


Function JurAsJProc(cUser,lSepara,dConf)

Local aArea     := GetArea()
Local cAliasQry := GetNextAlias()
Local aVetor    := {}
Local cProc   := '00'
Local nI

Default lSepara := .T.

	
cQry:="SELECT DISTINCT NSZ_COD FROM " + RetSqlName( 'NSZ' ) + " NSZ" 
cQry+=" WHERE NSZ_FILIAL = '" +xFilial("NSZ")+"' AND NSZ.D_E_L_E_T_ = ' ' "
//cQry+=" AND NSZ_TIPOAS IN ("+ JurTpAsJr(__CUSERID)+")


cQry := ChangeQuery(cQry)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"FILTRO",.T.,.F.)
	

dbSelectArea("FILTRO")
FILTRO->(DbgoTop())

While !FILTRO->( EOF())
	
	aAdd(aVetor, FILTRO->NSZ_COD )
	FILTRO->(DbSkip())
	
End

If Len(aVetor) == 0
	Return cProc
ElseIf Len(aVetor) == 1
	cProc := aVetor[1]
Else
	If lSepara
		For nI := 1 to LEN(aVetor)
			cProc += ","+aVetor[nI]
		Next
	Else
		cProc := "'  "
		For nI := 1 to LEN(aVetor)
			cProc += "/"+aVetor[nI]+""
		Next
		cProc += "'"
	EndIf
Endif

FILTRO->(dbCloseArea())

RestArea(aArea)

Return cProc     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AllToChar³ Autor ³ Wilson de Godoy       ³ Data ³ 11/04/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte tipos de variaveis Num,Char,Date e Logic para CHAR³±±
±±³          ³ conforme a picture.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGA Advanced for Windows (Planilha)                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AllToChar( xPar , cPict , lDtos )

Local cRet		:= ""
Local cType		:= ""

DEFAULT lDtos	:= .F.

IF ( ( cType := ValType( xPar ) ) == "N" )
	cPict := IF( cPict == NIL , "9999999999" , cPict )
	cPict := IF( Empty( cPict ) , "9999999999" , cPict )
	cRet  := Transform( xPar , ALLTRIM( cPict ) )
ElseIF ( cType == "C" )
	cPict := IF( cPict == NIL , "" , cPict )
	IF !Empty( cPict )
		cRet  := Transform( xPar , AllTrim( cPict ) )
	Else
		cRet  := xPar
	EndIF
ElseIF ( cType == "L" )
	cRet := IF( xPar , ".T." , ".F." )
ElseIF ( cType == "D" )
	IF ( lDtos )
		cRet := Dtos( xPar )
	Else
		cRet := DToC( xPar )
	EndIF	
Else
	cRet := " "
EndIF

Return( cRet )
