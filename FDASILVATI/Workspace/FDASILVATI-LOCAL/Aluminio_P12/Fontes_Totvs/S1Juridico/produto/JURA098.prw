#INCLUDE "JURA098.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH" 
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA098
Garantia / Alvara

@author Raphael Zei Cartaxo Silva
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA098( cProcesso, cNumPro )
Local oBrowse
Local aArea      := GetArea()
Local aAreaNSZ   := NSZ->( GetArea() )

// Eh criado o alias NT2_SXB para utilizacao na consulta padrao para nao desposicionar a 
// tabela NT2 pois eh feita uma referencia para ela mesma

//IF __cUserID <> "000000"
//	Dbselectarea("NZY")
//	DbSetOrder(2)
//	If !DbSeek(xFilial("NZY")+__cUserID)
//		Help(2,"SEMPERM","Usuario não possui perfil configurado.","Solicite ao Administrador do sistema, a configuração do seu perfil de acesso.")
//		Return
//	Endif	
//Endif


If Select( 'NT2_SXB' ) > 0
	NT2_SXB->( dbCloseArea() )
EndIf

ChkFile( 'NT2',,'NT2_SXB' )

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NT2" )
oBrowse:SetLocate()
If !Empty( cProcesso )
	oBrowse:SetFilterDefault( "NT2_CAJURI == '" + cProcesso + "'" )
Else	
//IF __CUSERID <> "000000"  
//	cTpAs :=JurAsJProc(__CUSERID,.F.)
//	cTpAs :=STRTRAN(cTpAs,"'",,,)
//	oBrowse:SetFilterDefault( "NT2_CAJURI $ ('"+cTpAs+"')")
//ENDIF
EndIf
oBrowse:SetMenuDef( 'JURA098' )   
JurSetBSize( oBrowse, '60,60,60' )
JurSetLeg( oBrowse, "NT2" )
oBrowse:Activate()

IF Select( 'NT2_SXB' ) > 0
	NT2_SXB->( dbCloseArea() )
EndIf
                   
RestArea( aAreaNSZ )
RestArea( aArea )
Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Funcional

@return aRotina - Estrutura
[n,1] Nome a aparecer no cabecalho
[n,2] Nome da Rotina associada
[n,3] Reservado
[n,4] Tipo de Transação a ser efetuada:
1 - Pesquisa e Posiciona em um Banco de Dados
2 - Simplesmente Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
6 - Alteração sem inclusão de registros
7 - Cópia
8 - Imprimir
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Raphael Zei Cartaxo Silva
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}      
//Local cGrpRest:= JurGrpRest() 

aAdd( aRotina, { STR0001, "PesqBrw"          , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA098"  , 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA098"  , 0, 3, 0, NIL } ) // "Incluir"
AAdd( aRotina, { STR0004, "VIEWDEF.JURA098"  , 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA098"  , 0, 5, 0, NIL } ) // "Excluir"   
aAdd( aRotina, { STR0012, "JURCORVLRS('NT2')", 0, 3, 0, NIL } ) // "Correção Valores"
aAdd( aRotina, { STR0039, "JA098LEV(1)"      , 0, 3, 0, NIL } )

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Garantia / Alvara

@author Raphael Zei Cartaxo Silva
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( "JURA098" )
Local oStruct := FWFormStruct( 2, "NT2" )    
//Local cGrpRest:= JurGrpRest() 

JurSetAgrp( 'NT2',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA098_VIEW", oStruct, "NT2MASTER"  )
oView:CreateHorizontalBox( "FORMFIELD", 100 )
oView:SetOwnerView( "JURA098_VIEW", "FORMFIELD" )
oView:SetDescription( STR0007 ) // "Garantia / Alvara"
oView:EnableControlBar( .T. )    
//oView:AddUserButton( STR0010, "CLIPS", {|| MsDocument()} )

//If !Empty(cGrpRest) .And. JA162AcRst('07')
//	oView:SetViewProperty("*","DISABLELOOKUP")
//EndIf

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Garantia / Alvara

@author Raphael Zei Cartaxo Silva
@since 27/05/09
@version 1.0

@obs NT2MASTER - Dados do Garantia / Alvara

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NT2" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA098", /*Pre-Validacao*/, {|oModel| JURA098TOK(oModel)}/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NT2MASTER", NIL, oStruct, /*Pre-Validacao*/,/*Pos-Validacao*/ )
oModel:SetDescription( STR0008 ) // "Modelo de Dados de Garantia / Alvara"
oModel:GetModel( "NT2MASTER" ):SetDescription( STR0009 ) // "Dados de Garantia / Alvara"

JurSetRules( oModel, 'NT2MASTER',, 'NT2' )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA098TOK
Verifica se os 3 campos de data, moeda e valor foram preenchidos

@param 	oModel  	Model a ser verificado	
@Return lTudoOk	    Valor lógico de retorno

@sample
{|oModel| JURA098TOK(oModel)}

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JURA098TOK( oModel )
Local lTudoOk := .T.
Local nOpc    := oModel:GetOperation()

If nOpc > 2
	
	lTudoOk := JURSITPROC(oModel:GetValue("NT2MASTER","NT2_CAJURI"), 'MV_JTVENGA')
	
	If lTudoOk
		
		If nOpc == 5
			
			lTudoOk :=.T.// JurExcAnex ('NT2',oModel:GetValue("NT2MASTER","NT2_COD"))
			
		EndIf	
		
	endIf                   
	
	If lTudoOk .And. (nOpc == 3 .Or. nOpc == 4)
		lTudoOk := JurVDtDist("NT2_CAJURI","NT2_DATA")	
	EndIf 
	
	If lTudoOk .And. oModel:lModify .And. nOpc == 4
		MsgAlert('Alteração realizada com sucesso!','Alterar')
	Endif 	

	If lTudoOk .And. nOpc == 3
		If Empty(M->NT2_CAJURI)
			Help(2,"ERRO", "O campo NT2_CAJURI não foi preenchido.","Informe o número do processo através da consulta padrão")
			lTudoOk := .F.
		EndIf
	EndIf	
	
	
endIf

Return lTudoOk

//-------------------------------------------------------------------
/*/{Protheus.doc} JUR98G
Função geral que retorna o resultado do calculo conforme o tipo solicitado

@param Tipo de retorno: 1=Garantia Atualizado
												2=Alvara
												3=Alvara Liquido
												4=Saldo Juizo
												5=Saldo Juizo Atualizado

@Return nRet	         	Valor numérico de retorno

@sample
JUR98G('NT2','1')

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR98G ( cTipo)
local nRet    := 0
Local aArea   := GetArea()
Local oModel  := FWModelActive()
Local cAssJur := oModel:GetValue("NT2MASTER", "NT2_CAJURI"  )
Local nValor1 := 0
Local nValor2 := 0
Local aSaldo  := {} 
Local nI    

ParamType 0 Var cTipo As Character

aSaldo := JA068CriaS(cAssJur)	

if cTipo = '1'
	   
    nRet   := 0    
    
    For nI:= 1 to Len(aSaldo)
    	If aSaldo[nI][4] == 'G' .Or. aSaldo[nI][4] == 'J' 	
	    	nRet := nRet + aSaldo[nI][5]
	    EndIf
    Next
    
elseif cTipo = '2'

    nRet   := 0    
    
    For nI:= 1 to Len(aSaldo)
    	If aSaldo[nI][4] == 'A'   	
	    	nRet := nRet + aSaldo[nI][6]
	    EndIf
    Next	  
    
elseif cTipo = '3'
		
    For nI:= 1 to Len(aSaldo)
    	If aSaldo[nI][4] == 'A'
	    	nValor1 := nValor1 + aSaldo[nI][6]
	    EndIf
    Next	
						
	nValor2 := JA098Total( "NT2_CPMF", "NT2", cAssJur ) + JA098Total( "NT2_IR", "NT2", cAssJur ) + ;
 			   JA098Total( "NT2_TEFBAN", "NT2", cAssJur )						 
	
	nRet := nValor1 - nValor2								 								 
	
elseif cTipo = '4' 
	
    nRet   := 0    
    
    For nI:= 1 to Len(aSaldo)
    	If aSaldo[nI][4] == 'SFSA' 
	    	nRet := nRet + aSaldo[nI][5]
	    EndIf
    Next
	
elseif cTipo = '5'
	
    nRet   := 0    
    
    For nI:= 1 to Len(aSaldo)
    	If aSaldo[nI][4] == 'SF' 
	    	nRet := nRet + aSaldo[nI][5]
	    EndIf
    Next
    	
else
	
	nRet  := 0
	
endif

RestArea( aArea )

Return nRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR98SJUIZ
Função para calculo do Saldo em Juízo Jurídico

@param 	cAssuntoJuridico  	Código do Assunto Jurídico (CAJURI)
@param 	cCodigo         	Código do registro corrente

@Return nRet	         	Valor numérico de retorno

@sample
JUR98SJUIZ(cAssuntoJuridico, cCodigo)

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR98SJUIZ (cAssuntoJuridico, cCodigo, nValor, cNomeCampo)
Local nRet       := 0
Local nSaldoParc := 0
Local nSaldoAux  := 0
Local cTmp       := GetNextAlias()
Local aArea      := GetArea()
Local aGar       := {}
Local aAlv       := {}
Local nI
Local nJ

ParamType 0 Var cAssuntoJuridico As Character
ParamType 1 Var cCodigo          As Character

oModel   := FWModelActive()
cCod     := oModel:GetValue("NT2MASTER", "NT2_COD"     )
cGar     := oModel:GetValue("NT2MASTER", "NT2_CGARAN"  )
cMovFin  := oModel:GetValue("NT2MASTER", "NT2_MOVFIN"  )
dData    := oModel:GetValue("NT2MASTER", "NT2_DATA"    )
nJuros   := oModel:GetValue("NT2MASTER", "NT2_JUROS"   )
nCredito := oModel:GetValue("NT2MASTER", "NT2_CREDIT"  )
nDebito  := oModel:GetValue("NT2MASTER", "NT2_DEBITO"  )


If SuperGetMV('MV_JTPSGAR',,1) == 1
	
	aGar := JUR98GVET( 'NT2_COD', cAssuntoJuridico, cCodigo, " ", cNomeCampo )
	aAdd(aGar,{cCod, cMovFin, dData, nValor, nJuros, nCredito, nDebito})
	aSort( aGar, , , { |aX,aY| aX[3] < aY[3] } )
	
	for nI := 1 to len(aGar)
		
		if aGar[nI][2] = '1'
			nRet := nRet + aGar[nI][4]
		else
			nRet := nRet - (aGar[nI][4] + aGar[nI][5] + aGar[nI][6] - aGar[nI][7])
		endif
		
	next
	
else

	aGar := JUR98GVET( 'NT2_COD'   , cAssuntoJuridico, cCodigo, "AND NT2_MOVFIN = 1 ", cNomeCampo )
	aAlv := JUR98GVET( 'NT2_CGARAN', cAssuntoJuridico, cCodigo, "AND NT2_MOVFIN = 2 AND NT2_CGARAN <> ' ' ",cNomeCampo )
	
	if cMovFin = '1'
		
		if cCod <> ''
			aAdd(aGar,{cCod, cMovFin, dData, nValor, nJuros, nCredito, nDebito})
		endif
		
	else
		
		if cGar <> ''
			aAdd(aAlv,{cGar, cMovFin, dData, nValor, nJuros, nCredito, nDebito})
		endif
		
	endif
	
	aSort( aGar, , , { |aX,aY| aX[1] + DTOS(aX[3]) < aY[1] + DTOS(aY[3]) } )
	aSort( aAlv, , , { |aX,aY| aX[1] + DTOS(aX[3]) < aY[1] + DTOS(aY[3]) } )
	
	for nI := 1 to len(aGar)
		
		nSaldoAux := 0
		
		if aGar[nI][2] = '1'
			nSaldoParc := nSaldoParc + aGar[nI][4]
		endif
		
		for nJ := 1 to len(aAlv)
			
			if aGar[nI][1] = aAlv[nJ][1] .and. aAlv[nJ][2] = '2'
				nSaldoParc := nSaldoParc - (aAlv[nJ][4] + aAlv[nJ][5] + aAlv[nJ][6] - aAlv[nJ][7])
			endif
			
		next
		
		nSaldoAux := nSaldoAux + nSaldoParc
		
	next
	
	nRet := nRet + nSaldoAux
	
endif

RestArea( aArea )

Return nRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR98GVET
Função que retorna vetor de dados para calculo do Saldo em Juízo Jurídico

@param 	cCampoChave   		Campo chave para agrupamento de garantia (NT2_COD) ou alvará (NT2_CGARAN)
@param 	cAssuntoJuridico   	Código do Assunto Jurídico (CAJURI)
@param 	cCodigo    			Código do registro corrente
@param 	cRestricao         	Restrição para soma, notação em SQL

@Return aVet	         	Vetor de retorno

@sample
JUR98GVET( 'NT2_CGARAN', cAssuntoJuridico, cCodigo, "AND NT2_MOVFIN = 2 AND NT2_CGARAN <> ' ' " )

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR98GVET(cCampoChave, cAssuntoJuridico, cCodigo, cRestricao, cNomeCampo)
Local cTmp   := GetNextAlias()
Local cQuery := ''
Local aArea  := GetArea()
Local aVet   := {}
local nI

ParamType 0 Var cCampoChave      As Character
ParamType 1 Var cAssuntoJuridico As Character
ParamType 2 Var cCodigo          As Character
ParamType 3 Var cRestricao       As Character
ParamType 4 Var cNomeCampo       As Character

cQuery += "SELECT "+cCampoChave+" CAMPOCHAVE , NT2_MOVFIN, NT2_DATA, SUM("+cNomeCampo+") NT2_VALOR, "+ CRLF
cQuery += "       SUM(NT2_JUROS) NT2_JUROS , SUM(NT2_CREDIT) NT2_CREDIT, SUM(NT2_DEBITO) NT2_DEBITO "+ CRLF
cQuery += "  FROM " + RetSqlName( 'NT2' ) + " NT2 "+ CRLF
cQuery += " WHERE NT2_FILIAL = '" + xFilial( 'NT2' ) + "' "+ CRLF
cQuery += "   AND NT2_CAJURI =  '" + cAssuntoJuridico + "' "+ CRLF
cQuery += "   AND NT2_COD <>  '" + cCodigo + "' " + CRLF
cQuery += "   AND NT2.D_E_L_E_T_ = ' ' "+ CRLF
cQuery += cRestricao
cQuery += " GROUP BY NT2_FILIAL, NT2_CAJURI, "+cCampoChave+", NT2_MOVFIN, NT2_DATA " 
cQuery := ChangeQuery( cQuery )

dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

TcSetField( cTmp, 'NT2_DATA'  , 'D', TamSX3('NT2_DATA'  )[1], 0                       )
TcSetField( cTmp, 'NT2_VALOR' , 'N', TamSX3('NT2_VALOR' )[1], TamSX3('NT2_VALOR' )[2] )
TcSetField( cTmp, 'NT2_JUROS' , 'N', TamSX3('NT2_JUROS' )[1], TamSX3('NT2_JUROS' )[2] )
TcSetField( cTmp, 'NT2_CREDIT', 'N', TamSX3('NT2_CREDIT')[1], TamSX3('NT2_CREDIT')[2] )
TcSetField( cTmp, 'NT2_DEBITO', 'N', TamSX3('NT2_DEBITO')[1], TamSX3('NT2_DEBITO')[2] )

(cTmp)->( dbEVal( { || aAdd( aVet, { (cTmp)->CAMPOCHAVE, (cTmp)->NT2_MOVFIN, (cTmp)->NT2_DATA, (cTmp)->NT2_VALOR, (cTmp)->NT2_JUROS, (cTmp)->NT2_CREDIT, (cTmp)->NT2_DEBITO } ) } ,, { || !EOF() } ) )

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return aVet


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR98SGAR
Função para retorna o saldo de garantias do Assunto Jurídico corrente

@param 	cMovFin		      	Tipo de movimentação financeira jurídica
@param 	cNomeCampo      	Nome do campo para ser somado
@param 	cAliasTabela 	    Alias da tabela
@param 	cAssuntoJuridico  	Código do Assunto Jurídico (CAJURI)
@param 	cRestricao       	Restrição para soma, notação em SQL
@param 	nValor           	Valor numérico do registro corrente

@Return nRet	         	Valor numérico de retorno

@sample
JUR98SGAR (cMovFin, cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor )

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR98SGAR (cMovFin, cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor )
Local nRet := 0

ParamType 0 Var cMovFin          As Character
ParamType 1 Var cNomeCampo       As Character
ParamType 2 Var cAliasTabela     As Character
ParamType 3 Var cAssuntoJuridico As Character
ParamType 4 Var cCodigo          As Character
ParamType 5 Var cRestricao       As Character Optional Default ''
ParamType 6 Var nValor           As Numeric

if cMovFin = '1'
	nRet := JURSOMA ( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor )
else
	nRet := JURSOMA ( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, 0 )
endif

Return nRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JUR98SALV
Função para retorna o saldo de alvarás do Assunto Jurídico corrente

@param 	cMovFin		      	Tipo de movimentação financeira jurídica
@param 	nCalc		      	Calculo de acrescimo ou desconto somado ao saldo de alvará
@param 	cNomeCampo      	Nome do campo para ser somado
@param 	cAliasTabela 	    Alias da tabela
@param 	cAssuntoJuridico  	Código do Assunto Jurídico (CAJURI)
@param 	cRestricao       	Restrição para soma, notação em SQL
@param 	nValor           	Valor numérico do registro corrente

@Return nRet	         	Valor numérico de retorno

@sample
JUR98SALV (cMovFin, (oModel:GetValue("NT2MASTER", "NT2_JUROS") + oModel:GetValue("NT2MASTER", "NT2_CREDIT") - oModel:GetValue("NT2MASTER", "NT2_DEBITO")), cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor )

@author Raphael Zei
@since 09/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JUR98SALV (cMovFin, nCalc, cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor, nOper )
Local nRet := 0

ParamType 0 Var cMovFin          As Character
ParamType 1 Var nCalc            As Numeric
ParamType 2 Var cNomeCampo       As Character
ParamType 3 Var cAliasTabela     As Character
ParamType 4 Var cAssuntoJuridico As Character
ParamType 5 Var cCodigo          As Character
ParamType 6 Var cRestricao       As Character Optional Default ''
ParamType 7 Var nValor           As Numeric
ParamType 7 Var nOper            As Numeric Optional Default 1

if cMovFin = '2'
	nRet := JURSOMA ( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, nValor )
else
	nRet := JURSOMA ( cNomeCampo, cAliasTabela, cAssuntoJuridico, cCodigo, cRestricao, 0 )
endif

If nOper == 1
	nRet  := nRet + nCalc
ElseIf nOper == 2
	nRet  := nRet - nCalc
EndIf

Return nRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JA098CAJUR
Verifica o preenchimento do campo de código de assunto jurídico
Uso no cadastro de Garantia / Alvara.

@Return cRet	 	Código do assunto jurídico

@author Juliana Iwayama Velho
@since 21/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA098CAJUR(cOpc)
Local cRet := ''       

Default cOpc :="1"

If FWIsInCallStack( 'JURA095' ) .Or. FWIsInCallStack( 'JURA162' ) .Or. FWIsInCallStack( 'JS1A095' )
	If cOpc == '1'
		cRet := If (!Empty(M->NSZ_COD),M->NSZ_COD,NSZ->NSZ_COD)
	Else 
		cRet := If (!Empty(M->NSZ_NUMPRO),M->NSZ_NUMPRO,NSZ->NSZ_NUMPRO)
	Endif	
EndIf                                  

Return cRet            

//-------------------------------------------------------------------
/*/{Protheus.doc} JA098HABCJ
Verifica se a tela não está sendo chamada a partir de Assunto Jurídico
e se a operação é de inclusão, para habilitar o campo de
Código de Assunto Jurídico para preenchimento pelo usuário

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 21/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA098HABCJ()
Local lRet  := .F.
lRet:= !IsInCallStack( 'JURA095' ) .AND. !IsInCallStack( 'JURA162' ) .AND. INCLUI             
Return lRet         

//-------------------------------------------------------------------
/*/{Protheus.doc} JA098NT2            
Monta a query de garantias a partir do assunto jurídico
Uso no cadastro de Garantia/Alvará

@param cAssJur	    Campo de código de Assunto Jurídico
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA098NT2(cAssJur)
Local cQuery   := ""   

cQuery += "SELECT NT2_COD, NT2_DATA, NQW_DESC, NT2_VALOR, NT2.R_E_C_N_O_ NT2RECNO "
cQuery += " FROM "+RetSqlName("NT2")+" NT2,"+RetSqlName("NQW")+" NQW"
cQuery += " WHERE NT2_FILIAL = '"+xFilial("NT2")+"'"
cQuery += " AND NQW_FILIAL = '"+xFilial("NQW")+"'"
cQuery += " AND NT2_CTPGAR = NQW_COD"
cQuery += " AND NT2_MOVFIN = '1'"
cQuery += " AND NT2.D_E_L_E_T_ = ' '"
cQuery += " AND NQW.D_E_L_E_T_ = ' '"
cQuery += " AND NT2_CAJURI = '"+cAssJur+"'"  
cQuery += " ORDER BY NT2_DATA "

Return cQuery        

//-------------------------------------------------------------------
/*/{Protheus.doc} JA098VNT2            
Verifica se o valor do campo de garantia é válido
Uso no cadastro de Garantia/Alvará

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA098VNT2()
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   := FWModelActive()
Local cQuery   := ""
Local cAlias   := GetNextAlias()
Local cAssJur  := oModel:GetValue("NT2MASTER","NT2_CAJURI")

If Empty(cAssJur)
	cAssJur := NT2->NT2_CAJURI
EndIf

cQuery := JA098NT2( cAssJur )

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbSelectArea( cAlias ) )
(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	If (cAlias)->NT2_COD == oModel:GetValue("NT2MASTER",'NT2_CGARAN')
		lRet := .T.
		Exit
	EndIf
	(cAlias)->( dbSkip() )
End

If !lRet
	JurMsgErro(STR0011)
EndIf

(cAlias)->( dbcloseArea() )
RestArea(aArea)

Return lRet              
         
//-------------------------------------------------------------------
/*/{Protheus.doc} JA098F3NT2             
Customiza a consulta padrão de garantias
Uso no cadastro de Garantia/Alvará

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA098F3NT2()
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   := FWModelActive()
Local cQuery   := JA098NT2( oModel:GetValue("NT2MASTER","NT2_CAJURI") )

cQuery := ChangeQuery(cQuery, .F.)

uRetorno := ''

RestArea( aArea )

If JurF3Qry( cQuery, 'JURA098F3', 'NT2RECNO', @uRetorno )
	NT2_SXB->( dbGoto( uRetorno ) )
	lRet := .T.
EndIf

Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA098Total             
Realiza a soma do campo por processo

@param cNomeCampo  		Nome do campo a realizar a soma
@param cAliasTabela		Nome da tabela
@param cAssuntoJuridico	Código do assunto

@Return nRet	 		Total

@author Juliana Iwayama Velho
@since 09/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA098Total( cNomeCampo, cAliasTabela, cAssuntoJuridico )
Local nRet   := 0
Local cTmp   := GetNextAlias()
Local cQuery := ''
Local aArea  := GetArea()

ParamType 0 Var cNomeCampo       As Character
ParamType 1 Var cAliasTabela     As Character  
ParamType 2 Var cAssuntoJuridico As Character

cQuery += "SELECT SUM( " + cNomeCampo + " ) SOMA " + CRLF
cQuery += "  FROM " + RetSqlName( cAliasTabela )+ " "+ cAliasTabela 
cQuery += " WHERE " + cAliasTabela + "_FILIAL = '" + xFilial( cAliasTabela ) + "' " + CRLF
cQuery += "   AND " + cAliasTabela + "_CAJURI =  '" + cAssuntoJuridico + "' " + CRLF
cQuery += "   AND " + cAliasTabela + ".D_E_L_E_T_ = ' ' " + CRLF
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

If !(cTmp)->( EOF() )
  nRet := (cTmp)->SOMA
EndIf

(cTmp)->( dbCloseArea() )

RestArea( aArea )

Return nRet      

//-------------------------------------------------------------------
/*/{Protheus.doc} JA098SVinc             
Retorna o array de garantias/alvaras do processo, calculando a conta
corrente sem vínculo entre os registros

@param cAssJur		Código do assunto

@Return aDados   	Array de valores

@author Juliana Iwayama Velho
@since 10/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA098SVinc(cAssJur)
Local cTmp      := GetNextAlias()
Local cQuery    := ''
Local aArea     := GetArea()
Local aReg      := {}    
Local aDados    := {}
Local cDtCorte  := DTOS(DATE())
Local nValorCorr:= 0
Local cFormaCor := ''
Local cDataAtu  := ''
Local nValorAtu := 0
Local nSaldoAlv := 0
Local nSaldoGar := 0
Local nSaldoParc:= 0
Local nSaldo    := 0
Local nSaldoAnt := 0
Local nSomaCorr := 0
Local nSomaJuros:= 0
Local nSaldoJur := 0
Local nSaldoFim := 0
Local nSaldoFSJ := 0
Local nI        := 1
Local nIdSaldo  := 1

ParamType 0 Var cAssJur  As Character

cQuery += "SELECT  NT2_CAJURI, NT2_COD, NT2_MOVFIN, NT2_DATA, NT2_VALOR, NT2_VLRATU, NT2_CCOMON CORRECAO"+ CRLF
cQuery += "  FROM " + RetSqlName( 'NT2' ) + " NT2 " + CRLF  
cQuery += " WHERE NT2_FILIAL = '" + xFilial( 'NT2' ) + "' " + CRLF
cQuery += "   AND NT2_CAJURI = '" + cAssJur + "' AND NT2.D_E_L_E_T_ = ' ' " + CRLF
cQuery += "   ORDER BY NT2_DATA,NT2_MOVFIN " + CRLF

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

TcSetField( cTmp, 'NT2_DATA' , 'D', TamSX3('NT2_DATA' )[1], 0 )
TcSetField( cTmp, 'NT2_VALOR', 'N', TamSX3('NT2_VALOR')[1], TamSX3('NT2_VALOR')[2] )

While !(cTmp)->( EOF() )
	aAdd(aReg, { (cTmp)->NT2_CAJURI, (cTmp)->NT2_COD, (cTmp)->NT2_MOVFIN, (cTmp)->NT2_DATA, (cTmp)->NT2_VALOR,(cTmp)->CORRECAO, (cTmp)->NT2_VLRATU })
	(cTmp)->( dbSkip() )
End

(cTmp)->( dbCloseArea() )

While nI <= Len(aReg)
	
	cFormaCor:= IIf( Empty( aReg[nI][6] ), Posicione('NSZ', 1 , xFilial('NSZ') + cAssJur , 'NSZ_CFCORR'), aReg[nI][6] )
	nValorAtu:= aReg[nI][5]
	cDataAtu := DTOS(aReg[nI][4])
	cDtCorte := DTOS(DATE())
	
	If aReg[nI][3] == '2'
		
		If nI+1 < Len(aReg)
			cDtCorte  := DTOS(aReg[nI+1][4])
		EndIf
		
		aAdd(aDados,{nIdSaldo,cDataAtu,'','A',0,nValorAtu})
		
		nSaldoAlv := nSaldoAlv + nValorAtu
		
		If nI+1 <= Len(aReg)
			
			nSaldoParc:= nValorAtu
			nIdSaldo++
			nSaldo    := nSaldoAnt - nSaldoParc
			aAdd(aDados,{nIdSaldo,cDataAtu,'','S',nSaldo,0})
			nSomaCorr := 0
			nSomaJuros:= 0
			
			cQuery := ''
			cQuery += "SELECT  NT2_COD, NT2_VALOR"+ CRLF
			cQuery += "  FROM " + RetSqlName( 'NT2' ) + " NT2 "+ CRLF
			cQuery += " WHERE NT2_FILIAL = '" + xFilial( 'NT2' ) + "' " + CRLF
			cQuery += "   AND NT2_CAJURI = '" + cAssJur + "' AND NT2.D_E_L_E_T_ = ' ' " + CRLF
			cQuery += "   AND NT2_MOVFIN = '1' AND NT2_DATA = '"+cDataAtu+"'"
			cQuery += "   ORDER BY NT2_DATA,NT2_MOVFIN "
			
			cQuery := ChangeQuery(cQuery)
			
			dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
			
			TcSetField( cTmp, 'NT2_VALOR', 'N', TamSX3('NT2_VALOR')[1], TamSX3('NT2_VALOR')[2] )
			
			While !(cTmp)->( EOF() )
				nValorCorr:= JA002Valor( cFormaCor, nSaldo, cDataAtu, cDtCorte, DTOS(DATE()) )
				
				If nValorCorr <= 0
					nValorCorr := nSaldo
				EndIf
				
				nSomaJuros:= nSomaJuros + nValorCorr - nSaldo
				nSomaCorr := nSomaCorr + nValorCorr
			End
			
			(cTmp)->( dbCloseArea() )
			
			nSaldoJur := nSaldoJur + nSomaJuros
			nIdSaldo++
			aAdd(aDados,{nIdSaldo,cDataAtu,cDtCorte,'J',nSomaJuros,0})
			nSaldo    := (nSaldoAnt - nSaldoParc) + nSomaJuros
			nIdSaldo++
			aAdd(aDados,{nIdSaldo,cDtCorte,'','S',nSaldo,0})
			nSaldoAnt := nSaldo
			
		EndIf
		
	Else
		
		aAdd(aDados,{nIdSaldo,cDataAtu,'','G',nValorAtu,0})
		
		nSaldoGar := nSaldoGar + nValorAtu
		
		If nI+1 <= Len(aReg)
			
			nSomaCorr := 0
			nSomaJuros:= 0
			nValorCorr:= JA002Valor( cFormaCor, nValorAtu, cDataAtu, cDtCorte, DTOS(DATE()) )
			
			If nValorCorr <= 0
				If !Empty(aReg[nI][7])
					nValorCorr := aReg[nI][7]
				Else
					nValorCorr := nValorAtu
				Endif
			EndIf
			
			nSomaJuros:= nSomaJuros + nValorCorr - nValorAtu
			nSomaCorr := nSomaCorr + nValorCorr
			nSaldoJur := nSaldoJur + nSomaJuros
			nIdSaldo++
			aAdd(aDados,{nIdSaldo,cDataAtu,cDtCorte,'J',nSomaJuros,0})
			nSaldo    := nValorAtu + nSomaJuros
			nIdSaldo++
			aAdd(aDados,{nIdSaldo,cDtCorte,'','S',nSaldo,0})
			nSaldoAnt := nSaldo
			
		EndIf
		
	EndIf
	
	If nI == Len(aReg)
		nSomaCorr := 0
		nSomaJuros:= 0
		nValorCorr:= JA002Valor( cFormaCor, nValorAtu, cDataAtu, cDtCorte, DTOS(DATE()) )
		
		If nValorCorr <= 0
			If !Empty(aReg[nI][7])
				nValorCorr := aReg[nI][7]
			Else
				nValorCorr := nValorAtu
			Endif
		EndIf
		
		nSomaJuros:= nSomaJuros + nValorCorr - nValorAtu
		nSomaCorr := nSomaCorr + nValorCorr
		nSaldoJur := nSaldoJur + nSomaJuros
		nIdSaldo++
		aAdd(aDados,{nIdSaldo,cDataAtu,cDtCorte,'J',nSomaJuros,0})
		nSaldo    := nValorAtu + nSomaJuros
		nIdSaldo++
		aAdd(aDados,{nIdSaldo,cDtCorte,'','S',nSaldo,0})
		nSaldoFim := nSaldoGar + nSaldoJur - nSaldoAlv
		nIdSaldo++
		aAdd(aDados,{nIdSaldo,cDtCorte,'','SF',nSaldoFim,0})
		nSaldoFSJ := nSaldoGar - nSaldoAlv
		nIdSaldo++
		aAdd(aDados,{nIdSaldo,cDtCorte,'','SFSA',nSaldoFSJ,0})
	EndIf
	
	nI++
	nIdSaldo++
	
End

If Empty(aDados)
	aAdd(aDados,{0,'','','',0,0})
EndIf

RestArea( aArea )

Return aDados 

//-------------------------------------------------------------------
/*/{Protheus.doc} JA098CVinc             
Retorna o array de garantias/alvaras do processo, calculando a conta
corrente com vínculo entre os registros

@param cAssJur		Código do assunto

@Return aDados  	Array de valores

@author Juliana Iwayama Velho
@since 10/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA098CVinc(cAssJur)
Local cAlias    := GetNextAlias()
Local cQuery    := ''
Local aArea     := GetArea()
Local aGarantia := {}    
Local aAlvara   := {}    
Local aDados    := {}
Local cDtCorte  := DTOS(DATE())
Local nValorCorr:= 0
Local cFormaCor := ''
Local cDataAtu  := ''
Local cDataBase := ''
Local cDataAnt  := ''
Local cDtMesMes := ''
Local cDtBaseFim:= '' 
Local cDataPas  := ''
Local cTipo     := ''
Local cDataJuros:= ''
Local cCampoJur := ''
Local nValorAtu := 0
Local nSaldo    := 0
Local nSaldoAnt := 0
Local nJuros    := 0
Local nVrlACorr := 0
Local nQtdeAlv  := 0
Local nGarAlv   := 0
Local nIdSaldo  := 1 
Local nValorFim := 0  
Local nValorAlv := 0
Local nI,nJ, nCont     

ParamType 0 Var cAssJur  As Character

cQuery += "SELECT  NT2_CAJURI, NT2_COD, NT2_MOVFIN, NT2_DATA, NT2_VALOR, NT2_CCOMON CORRECAO"+ CRLF
cQuery += "  FROM " + RetSqlName( 'NT2' ) + " NT2 "
cQuery += " WHERE NT2_FILIAL = '" + xFilial( 'NT2' ) + "' "
cQuery += "   AND NT2_CAJURI = '" + cAssJur + "' AND NT2.D_E_L_E_T_ = ' ' "
cQuery += "   AND NT2_MOVFIN = '1' "
cQuery += "   ORDER BY NT2_DATA,NT2_COD "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cAlias, .T., .F. )

TcSetField( cAlias, 'NT2_DATA' , 'D', TamSX3('NT2_DATA' )[1], 0 )
TcSetField( cAlias, 'NT2_VALOR', 'N', TamSX3('NT2_VALOR')[1], TamSX3('NT2_VALOR')[2] )

While !(cAlias)->( EOF() )
	aAdd(aGarantia, { (cAlias)->NT2_CAJURI, (cAlias)->NT2_COD, (cAlias)->NT2_MOVFIN, (cAlias)->NT2_DATA,(cAlias)->NT2_VALOR,;
	                  (cAlias)->CORRECAO})
	(cAlias)->( dbSkip() )
End

(cAlias)->( dbCloseArea() )

cTipo  := Posicione('NW8', 1 , xFilial('NW8') + 'NT2' + 'NT2_VALOR' , 'NW8_DJUROS')

If cTipo == '1' 
	cDataJuros := DTOS(Posicione('NUQ', 2 , xFilial('NUQ') + cAssJur , 'NUQ_DTDIST'))
ElseIf cTipo == '2'
	cDataJuros := DTOS(Posicione('NSZ', 1 , xFilial('NSZ') + cAssJur , 'NSZ_DTENTR'))
EndIf

For nI:= 1 to Len(aGarantia)
	
	cQuery := ''
	cQuery += "SELECT  NT2_CAJURI, NT2_COD, NT2_MOVFIN, NT2_DATA, NT2_VALOR+NT2_JUROS+NT2_CREDIT-NT2_DEBITO NT2_VALOR,"+ CRLF
	cQuery += "        NT2_CCOMON CORRECAO, NT2_CGARAN"+ CRLF
	cQuery += "  FROM " + RetSqlName( 'NT2' ) + " NT2 "
	cQuery += " WHERE NT2_FILIAL = '" + xFilial( 'NT2' ) + "' "
	cQuery += "   AND NT2_CAJURI = '" + cAssJur + "' AND NT2.D_E_L_E_T_ = ' ' "
	cQuery += "   AND NT2_MOVFIN = '2' AND NT2_CGARAN ='"+aGarantia[nI][2]+"'"
	cQuery += "   ORDER BY NT2_DATA,NT2_COD "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cAlias, .T., .F. )
	
	TcSetField( cAlias, 'NT2_DATA' , 'D', TamSX3('NT2_DATA' )[1], 0 )
	TcSetField( cAlias, 'NT2_VALOR', 'N', TamSX3('NT2_VALOR')[1], TamSX3('NT2_VALOR')[2] )
	
	While !(cAlias)->( EOF() )
		aAdd(aAlvara, { (cAlias)->NT2_CAJURI, (cAlias)->NT2_COD, (cAlias)->NT2_MOVFIN, (cAlias)->NT2_DATA,(cAlias)->NT2_VALOR,;
						(cAlias)->CORRECAO, (cAlias)->NT2_CGARAN})
		(cAlias)->( dbSkip() )
	End
	
	(cAlias)->( dbCloseArea() )
	
Next                    

For nI:= 1 to Len(aGarantia)
	
	cFormaCor:= IIf( Empty( aGarantia[nI][6] ), Posicione('NSZ', 1 , xFilial('NSZ') + cAssJur , 'NSZ_CFCORR'), aGarantia[nI][6] )

	If cTipo == '3'
		cDataJuros := DTOS(aGarantia[nI][4])
	ElseIf cTipo == '4'
		cCampoJur  := Posicione('NW8', 1 , xFilial('NW8') + 'NT2' + 'NT2_VALOR' , 'NW8_CDATAJ')
		cDataJuros := DTOS(Posicione('NT2', 1 , xFilial('NT2') + aGarantia[nI][2] , cCampoJur))
	EndIf

	cQuery := ''
	cQuery += "SELECT COUNT(NT2_CGARAN) QTDE, NT2_CGARAN"+ CRLF
	cQuery += "  FROM " + RetSqlName( 'NT2' ) + " NT2 "
	cQuery += " WHERE NT2_FILIAL = '" + xFilial( 'NT2' ) + "' "
	cQuery += "   AND NT2_CAJURI = '" + cAssJur + "' AND NT2.D_E_L_E_T_ = ' ' "
	cQuery += "   AND NT2_MOVFIN = '2' AND NT2_CGARAN ='"+aGarantia[nI][2]+"'"
	cQuery += "   GROUP BY NT2_CGARAN "
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cAlias, .T., .F. )
	
	If (cAlias)->( EOF() )
		nQtdeAlv := 0
		nGarAlv  := '0'
	Else
		nQtdeAlv := (cAlias)->QTDE
		nGarAlv  := ((cAlias)->NT2_CGARAN)
	EndIf
	
	(cAlias)->( dbCloseArea() )   
	                                          
	
	nValorAtu:= aGarantia[nI][5]
	cDataAtu := DTOS(aGarantia[nI][4])	
	
	aAdd(aDados,{nIdSaldo,cDataAtu,'','G',nValorAtu,0})
	
	nCont := 1
	
	For nJ:= 1 to Len(aAlvara)
		
//		If aScan( aAlvara, { |x| x[7] == aGarantia[nI][2] } ) <> 0  
		If aAlvara[nJ][7] == aGarantia[nI][2]
			
			nValorAtu := aAlvara[nJ][5]
			cDataAtu  := DTOS(aAlvara[nJ][4])    
			nValorAlv := aAlvara[nJ][5]
			
			If nQtdeAlv == 1 .Or. (nQtdeAlv > 1 .And. nCont == 1)
				nVrlACorr := aGarantia[nI][5]
				cDataBase := DTOS(aGarantia[nI][4])
				If nQtdeAlv == 1
					cDataAnt := cDataAtu
				EndIf
			Else
				cDataBase := cDataAnt
				nVrlACorr := nSaldoAnt
			EndIf
			
			cDtMesMes := DTOS(aAlvara[nJ][4])
			nValorCorr:= JA002Valor( cFormaCor, nVrlACorr, cDataBase, cDtMesMes, cDataJuros )   
			
			if nValorCorr == 0
			  nValorCorr := aGarantia[nI][5] 
			Endif  			
			
			nJuros    := nValorCorr - nVrlACorr
			nIdSaldo++
			aAdd(aDados,{nIdSaldo,cDataBase,cDtMesMes,'J',nJuros,0})
			nIdSaldo++
			aAdd(aDados,{nIdSaldo,cDtMesMes,'','S',nValorCorr,0})
			nIdSaldo++
			aAdd(aDados,{nIdSaldo,cDtMesMes,'','A',0,nValorAtu})
			nIdSaldo++
			nSaldo    := nValorCorr - nValorAtu
			aAdd(aDados,{nIdSaldo,cDtMesMes,'','S',nSaldo,0})
			
			cDataAnt  := cDataAtu
			nSaldoAnt := nSaldo
			
			If nQtdeAlv == nCont
				nValorFim := nSaldo
				cDtBaseFim:= cDataAnt
			Endif  
			
			nIdSaldo++
			nCont++

			If cTipo == '3'
				cDataJuros := DTOS(aAlvara[nJ][4])
			ElseIf cTipo == '4'
				cCampoJur  := Posicione('NW8', 1 , xFilial('NW8') + 'NT2' + 'NT2_VALOR' , 'NW8_CDATAJ')
				cDataJuros := DTOS(Posicione('NT2', 1 , xFilial('NT2') + aAlvara[nJ][2] , cCampoJur))
			EndIf	
		
		Else
			
		EndIf
		
	Next

	cDtMesMes := cDtCorte
	
	If nQtdeAlv > 0 .And. aGarantia[nI][2] == nGarAlv
	  cDataPas  := DTOS(JurPrxData( STOD(cDtCorte) ,  1, 'M', 2 ))
		cDtMesMes := StrZero(Year(STOD(cDataPas)),4) + StrZero(Month(STOD(cDataPas)),2) +'01'
	Else
		nValorFim := aGarantia[nI][5]
		cDtBaseFim:= DTOS(aGarantia[nI][4]) 		
		cDataJuros:= cDtCorte		
	EndIf 

	nValorCorr:= JA002Valor( cFormaCor, nValorFim, cDtBaseFim, cDtMesMes, cDataJuros )    
	
	if (nValorCorr == 0) .And. nGarAlv == '0'
	  nValorCorr := aGarantia[nI][5] 
	Endif  
	 	
	nJuros := nValorCorr - nValorFim
	nIdSaldo++
	aAdd(aDados,{nIdSaldo,cDtBaseFim,cDtCorte,'J',nJuros,0})
	nIdSaldo++
	aAdd(aDados,{nIdSaldo,cDtCorte,'','SF',nValorCorr,0})
	nIdSaldo++
	aAdd(aDados,{nIdSaldo,cDtCorte,'','SFSA',nValorFim,0})
	nIdSaldo++	
	
Next

If Empty(aDados)
	aAdd(aDados,{0,'','','',0,0})
EndIf

RestArea( aArea )

Return aDados

//-------------------------------------------------------------------
/*/{Protheus.doc} JA068CriaS             
Retorna o array de garantias/alvaras do processo conforme parâmetro de
vínculo

@param cAssJur		Código do assunto

@Return aReg    	Array de valores

@author Juliana Iwayama Velho
@since 10/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA068CriaS(cAssJur)
Local aReg := {}
If SuperGetMV('MV_JTPSGAR',,1) == 1
	aReg := JA098CVinc(cAssJur)
Else
	aReg := JA098SVinc(cAssJur)	
EndIf

Return aReg

//-------------------------------------------------------------------
/*/{Protheus.doc} JA098LEV             
Levantamento Automatico

@author Ernani Forastieri
@since 10/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA098LEV( nTipo )
Local cMsg        := ''
Local cTipo       := GetMV( 'MV_JTPLEAU',, '' )

If Empty( cTipo )
	JurMsgErro( STR0038 ) // "Informe o tipo no parametro MV_JTPLEAU."
	Return NIL
EndIf


If !MayIUseCode( 'NT2' + xFilial( 'NT2' ) + NT2->NT2_CAJURI )
	JurMsgErro( STR0014 + NT2->NT2_CAJURI ) // 'Ja esta sendo feito o levantamento em outra estacao para o assunto '
	Return NIL
EndIf

cMsg :=  STR0015 + NT2->NT2_CAJURI + CRLF // 'Será realizado o levantamento para as garantias do assunto juridico '
cMsg +=  STR0016 + cTipo + ' ' + AllTrim( GetAdvFVal( 'NQW', "NQW_DESC", xFilial( 'NQW' ) + GetMV( 'MV_JTPLEAU',, '' ), 1, "" ) ) // 'O tipo utilizado será '
cMsg +=  STR0017 + CRLF // ', com o valor total da garantia. Este processo nao sera realizado para garantias ja com levantamento parcial.'
cMsg +=  STR0018 // 'Deseja continuar ?'

If MsgYesNo( cMsg, STR0019 ) // 'LEVANTAMENTO AUTOMATICO'
	Processa( { || JA098LEVAux( cTipo ) },STR0020,STR0021,.F.) // 'Processando','Efetuando Levantamento Automatico...'
EndIf

FreeUsedCode()

Return NIL


//-------------------------------------------------------------------
/*/{Protheus.doc} JA098LEVAUX
Rotina auxiliar de levantamento Automatico

@author Ernani Forastieri
@since 10/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA098LEVAUX( cTipo )
Local aArea       := GetArea()
Local aStruct     := ''
Local cQuery      := ''
Local cWhere      := ''
Local cTmp        := ''
Local lContinua   := .F.
Local nCt         := 0
Local nI          := 0
Local cAssJur     := NT2->NT2_CAJURI
Local oDlg       := Nil
Local oLbx       := Nil
Local aVetor     := {}
Local cDescTipo  := ''
Local aRet       := {}
Local nTop       := 0
Local cValor     := ''
Local cDescMoeda := ''
Local dData      := ctod('')
Local aCheck     := {}
Local oBtnConf , oBtnCancel
Local oPnlT, oPnlBtn

cQuery := "SELECT COUNT(*) QTD FROM " + RetSqlName( 'NT2' ) + " NT2 "
cWhere := " WHERE NOT EXISTS "
cWhere += "	 ( SELECT NT2B.R_E_C_N_O_ FROM " + RetSqlName( 'NT2' ) + " NT2B "
cWhere += "	    WHERE NT2B.NT2_FILIAL = NT2.NT2_FILIAL "
cWhere += "	      AND NT2B.NT2_CGARAN = NT2.NT2_COD "
cWhere += "	      AND NT2B.NT2_CAJURI = NT2.NT2_CAJURI "
cWhere += "	      AND NT2B.NT2_MOVFIN = '2' "
cWhere += "	      AND NT2B.D_E_L_E_T_ = ' ' ) "
cWhere += "   AND NT2.NT2_FILIAL = '" + NT2->NT2_FILIAL + "' "
cWhere += "   AND NT2.NT2_CAJURI = '" + cAssJur + "' "
cWhere += "   AND NT2.NT2_MOVFIN = '1' "
cWhere += "   AND NT2.D_E_L_E_T_ = ' ' "  

cQuery := ChangeQuery( cQuery + cWhere )

cTmp   := GetNextAlias()
dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )

nCt := (cTmp)->QTD

(cTmp)->( dbCloseArea() )

If nCt == 0
	JurMsgErro( STR0022 ) //"Não há garantias a serem levantadas para este assunto juridico."
	Return NIL
Else
	ProcRegua( nCt )
	
	cQuery := "SELECT NT2_DATA, NT2_VALOR, NT2_VLRATU, NT2_CMOEDA, NT2_CTPGAR, NT2_COD FROM " + RetSqlName( 'NT2' ) + " NT2"
	                                         
	cQuery := ChangeQuery( cQuery + cWhere )
	
	cTmp   := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
	
	While !(cTmp)->( EOF() )
		
		cDescMoeda:= POSICIONE('CTO',1,XFILIAL('CTO')+(cTmp)->NT2_CMOEDA,'CTO_SIMB')
		
		cDescTipo := Posicione("NQW",1,xFilial("NQW")+(cTmp)->NT2_CTPGAR,"NQW_DESC")
		
		aAdd(aVetor, { (cTmp)->NT2_DATA, cDescMoeda, (cTmp)->NT2_VALOR, (cTmp)->NT2_VLRATU, cDescTipo,(cTmp)->NT2_COD })
		(cTmp)->( dbSkip() )
	End
	
	(cTmp)->( dbCloseArea() )
	
	DEFINE DIALOG oDlg TITLE STR0019 FROM 0,0 TO 300,500 PIXEL
	oPnlT         := TScrollBox():New(oDlg,0,0,0,0,.T.,.T.,.T.)
	oPnlBtn       := tPanel():New(0,0,'',oDlg,,,,,,20,20)
	oPnlBtn:Align := CONTROL_ALIGN_BOTTOM
	oPnlT:Align   := CONTROL_ALIGN_ALLCLIENT
	
	For nI := 1 To Len(aVetor)
		dData   := STOD(aVetor[nI][1])
		
		If (aVetor[nI][4]) == 0 
			cValor := PadR(AllTrim(Transform((aVetor[nI][3]),'@R 9999999999999.99')),16)
		Else
			cValor := PadR(AllTrim(Transform((aVetor[nI][4]),'@R 9999999999999.99')),16)		   	
        Endif
        		
		cTXT    := PadR( DTOC(dData) , 15) + aVetor[nI][2] + ' ' + cValor + aVetor[nI][5]
		aAdd(aRet, TJurCheckBox():New(nTop, 01, cTXT ,{|| },oPnlT,200,010,,,,,,,,.T.,,,) )
		aRet[nI]:lCheckJur := .F.
		nTop += 10
	Next
	
	@ oPnlBtn:nTop + 5, oPnlBtn:nLeft +150 Button oBtnConf  Prompt STR0040 Size 28 , 12 Of oPnlBtn Pixel Action ( J98SELLEV(aRet,aVetor,cTipo,cAssJur,cWhere), oDlg:End())
	
	@ oPnlBtn:nTop + 5, oPnlBtn:nLeft +210 Button oBtnCancel Prompt STR0041 Size 28 , 12 Of oPnlBtn Pixel Action ( oDlg:End())
	
	ACTIVATE MSDIALOG oDlg CENTER
	
EndIf

RestArea( aArea )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} JA098LEVAUX
Rotina que realiza o levantamento automático das garantias selecionadas

@author Juliana Iwayama Velho
@since 06/01/11
@version 1.0
/*/
//-------------------------------------------------------------------
Function J98SELLEV( aRet, aVetor, cTipo, cAssJur,cWhere)
Local aArea       := GetArea()
Local nI          := 0
Local nJ          := 0
Local nCt         := 0
Local nX          := 0
Local lErro       := .F.
Local lRet        := .T.
Local aCamposView := {}
Local lCampo      := .T.
Local cMsg        := ''
Local lSeleciona  := .F.
Local oModel, oMaster
Local xAux, xValue

For nX:= 1 to len(aRet)
	IF aRet[nX]:lCheckJur == .T.
		lSeleciona := .T.
		Exit
	EndIf
Next

If lSeleciona
	
	cQuery := "SELECT * FROM " + RetSqlName( 'NT2' ) + " NT2 "
	
	cQuery := ChangeQuery( cQuery + cWhere )
	
	cTmp   := GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ) , cTmp, .T., .F. )
	
	aStruct := NT2->( dbStruct() )
	
	For nI := 1 To Len( aStruct )
		If aStruct[nI][2] <> 'C'
			TCSetField( cTmp, aStruct[nI][1], aStruct[nI][2], aStruct[nI][3], aStruct[nI][4] )
		EndIf
	Next
	
	aStruct := (cTmp)->( dbStruct() )
	
	nJ := 1
	
	While !(cTmp)->( EOF() )
		
		IncProc( STR0023 ) //"Gerando ..."
		
		IF aRet[nJ]:lCheckJur == .T.
			
			oView := FWLoadView( 'JURA098' ) // Pego os campos da view por causa da ordem de preenchimento
			xAux  := oView:GetViewStruct( 'NT2MASTER' )
			aCamposView := xAux:GetFields()
			
			oModel := FWLoadModel( 'JURA098' )
			oModel:SetOperation( 3 )
			oModel:Activate()
			
			oMaster := oModel:GetModel( 'NT2MASTER' )
			
			aSort( aCamposView,,, { | aX, aY | aX[MVC_VIEW_FOLDER_NUMBER] + aX[MVC_VIEW_GROUP_NUMBER] + aX[MVC_VIEW_ORDEM] <= aY[MVC_VIEW_FOLDER_NUMBER] + aY[MVC_VIEW_GROUP_NUMBER] + aY[MVC_VIEW_ORDEM] } )
			
			For nI := 1 To Len( aCamposView )
				
				lCampo := .T.
				If     aCamposView[nI][MVC_VIEW_IDFIELD ] == "NT2_CTPGAR"
					xValue := cTipo
				ElseIf aCamposView[nI][MVC_VIEW_IDFIELD ] == "NT2_MOVFIN"
					xValue := '2'
				ElseIf aCamposView[nI][MVC_VIEW_IDFIELD ] == "NT2_DATA"
					xValue := Date()
				ElseIf aCamposView[nI][MVC_VIEW_IDFIELD ] == "NT2_COD"
					lCampo := .F.
				ElseIf aCamposView[nI][MVC_VIEW_IDFIELD ] == "NT2_CGARAN"
					xValue := (cTmp)->NT2_COD
				ElseIf aCamposView[nI][MVC_VIEW_IDFIELD ] == "NT2_DESC"
					xValue := STR0019 //"Levantamento Automatico"           
				ElseIf aCamposView[nI][MVC_VIEW_IDFIELD ] == "NT2_VALOR"
					if !Empty((cTmp)->NT2_VLRATU)
					  xValue := (cTmp)->NT2_VLRATU
					else
					  xValue := (cTmp)->NT2_VALOR
					endif    
				ElseIf aCamposView[nI][MVC_VIEW_IDFIELD ] == "NT2_CAJURI" 				
					If IsInCallStack( 'JURA162' )
						lCampo := .F.
					Else
						xValue := cAssJur
					EndIf
				Else
					If aScan( aStruct, { | aX | aX[1] == aCamposView[nI][MVC_VIEW_IDFIELD] } ) > 0
						xValue := (cTmp)->( &( aCamposView[nI][MVC_VIEW_IDFIELD ] ) )
					Else
						lCampo := .F.
					EndIf
				EndIf
				
				If lCampo .And. oMaster:CanSetValue( aCamposView[nI][MVC_VIEW_IDFIELD] )
					If !oMaster:SetValue( aCamposView[nI][MVC_VIEW_IDFIELD], xValue )
						lErro := .T.
						aErro := oModel:GetErrorMessage()
						
						cMsg  := ""
						cMsg  += STR0024 + '[' + AllToChar( aErro[1] ) + ']' + CRLF //"Id do formulário de origem: "
						cMsg  += STR0025 + '[' + AllToChar( aErro[2] ) + ']' + CRLF //"Id do campo de origem: "
						cMsg  += STR0026 + '[' + AllToChar( aErro[3] ) + ']' + CRLF //"Id do formulário de erro: "
						cMsg  += STR0027 + '[' + AllToChar( aErro[4] ) + ']' + CRLF //"Id do campo de erro: "
						cMsg  += STR0028 + '[' + AllToChar( aErro[5] ) + ']' + CRLF //"Id do erro: "
						cMsg  += STR0029 + '[' + AllToChar( aErro[6] ) + ']' + CRLF //"Mensagem do erro: "
						cMsg  += STR0030 + '[' + AllToChar( aErro[7] ) + ']' + CRLF //"Mensagem da solução: "
						cMsg  += STR0031 + '[' + AllToChar( aErro[8] ) + ']' + CRLF //"Valor atribuido: "
						cMsg  += STR0032 + '[' + AllToChar( aErro[9] ) + ']' + CRLF //"Valor anterior: "
						
						Alert( STR0033 + aCamposView[nI][MVC_VIEW_IDFIELD] + CRLF + cMsg ) //"Erro na Geracao Campo: "   
						Exit
					EndIf
				EndIf
			Next
			
			If !lErro
				If oModel:VldData()
					nCt++
					oModel:CommitData()
				Else
					lErro := .T.
					
					aErro := oModel:GetErrorMessage()
					
					cMsg  := ""
					cMsg  += STR0024 + '[' + AllToChar( aErro[1] ) + ']' + CRLF //"Id do formulário de origem: "
					cMsg  += STR0025 + '[' + AllToChar( aErro[2] ) + ']' + CRLF //"Id do campo de origem: "
					cMsg  += STR0026 + '[' + AllToChar( aErro[3] ) + ']' + CRLF //"Id do formulário de erro: "
					cMsg  += STR0027 + '[' + AllToChar( aErro[4] ) + ']' + CRLF //"Id do campo de erro: "
					cMsg  += STR0028 + '[' + AllToChar( aErro[5] ) + ']' + CRLF //"Id do erro: "
					cMsg  += STR0029 + '[' + AllToChar( aErro[6] ) + ']' + CRLF //"Mensagem do erro: "
					cMsg  += STR0030 + '[' + AllToChar( aErro[7] ) + ']' + CRLF //"Mensagem da solução: "
					cMsg  += STR0031 + '[' + AllToChar( aErro[8] ) + ']' + CRLF //"Valor atribuido: "
					cMsg  += STR0032 + '[' + AllToChar( aErro[9] ) + ']' + CRLF //"Valor anterior: "
					
					Alert( STR0034 + CRLF + cMsg ) //"Erro na Geracao Validacao: "
					Exit
				EndIf
			EndIf
			
		EndIf
		nJ++
		
		(cTmp)->( dbSkip() )
	End
	
	(cTmp)->( dbCloseArea() )

	If lErro
		JurMsgErro( STR0035 + AllTrim( Str( nCt ) ) + STR0036 ) //"Houve erro na geracao de um dos levantamentos. Foram gerados até o momento apenas "###" novos levantamentos."
	Else
		JurMsgErro( STR0037 + AllTrim( Str( nCt ) ) + STR0036 ) //"Foram gerados "###" novos levantamentos."
	EndIf
	
Else
	JurMsgErro( STR0042 )
EndIf

RestArea( aArea )

Return lRet
	  	              
//-------------------------------------------------------------------
/*/{Protheus.doc} JA098RelG
Rotina que realiza a impressão do extrato de garantias
@author Clóvis Eduardo Teixeira
@since 08/08/11
@version 1.0
/*/
//-------------------------------------------------------------------	  	  	  	  
Function JA098RelG() 
Local lRet    := .T. 
Local cAssJur := NT2->NT2_CAJURI
Local aSaldo  := JA068CriaS(cAssJur)



Return lRet



// Importa Garantias processuais - juridicoWeb
//-------------------------------------------------------------------
Function ImpNT2(  cMaster, aCpoMaster  )
Local  oModel, oAux, oStruct
Local  nI        := 0   
Local  nII  	 := 0
Local  nJ        := 0
Local  nPos      := 0
Local  lRet      := .T.
Local  aAux	     := {}
Local  aC  	     := {}
Local  aH        := {}
Local  nItErro   := 0
Local  lAux      := .T.   

Local  cCodigo   	:= ""    
Local  cCodInterno  := ""
Local  cProcesso    := ""
Local  cPrazo		:= ""

cMaster := "NT2"

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JURA098' )
oModel:SetOperation( 3 )

lRet := oModel:Activate()    
lRet:=omodel:lactivate

If lRet
	oAux    := oModel:GetModel( cMaster + 'MASTER' )
	oStruct := oAux:GetStruct()
	aAux	:= oStruct:GetFields()
	
	If lRet
		For nI := 1 To Len( aCpoMaster )   
		
		
				lRet    := .T.                   
				cCodigo := GetSXENum("NT2","NT2_COD")  // contador
				
				
//				If Len(aCpoMaster[nI]) < 34  // numero de colunas do TXT
				If Len(aCpoMaster[nI]) < 15  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][1],"NT2","Faltam colunas está menor que 34!!")
				Endif				

				If aCpoMaster[nI][9] <> "G"  // se diferente de GARANTIA não incluir.
					lRet    := .F. 
				Endif					
				
				
			    ///////////////////  Localiza o PROCESSO e retorna o numero interno.
				                
				DbSelectArea( "NSZ" ) // tabela de TRIBUNAL e FORO
				DbSetOrder( 15 ) 
//				NSZ->(DBGotop())      
               	cCodInterno     	:= "" 
               	cProcesso     		:= ""
                                                
				If !DbSeek(xFilial("NSZ")+STRZERO(VAL(aCpoMaster[nI][1]),10))  // Localiza o processo pelo código interno do JURIDICOWEB.
					LogErro(oModel,aCpoMaster[nI][1],"NT2","Processo não encontrado!")
					lRet:=.F.    
				else
		               	cCodInterno     	:= NSZ->NSZ_COD      // novo codigo interno
                        cProcesso     		:= NSZ->NSZ_NUMPRO   // numero do processo					
				Endif                                                             

		
               
 				If lRet
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_COD', cCodigo ) ) // Novo código contador .
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])
						EndIf     
						
						
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_NUMPRO', cProcesso ) ) .And. lRet  // Código do Processo.NT2_CAJURI
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1],,cProcesso,)
						EndIf     

//						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_CAJURI', cCodInterno ) ) .And. lRet // Novo código INTERNO.
//							lRet    := .F.  
 //							LogErro(oModel,aCpoMaster[nI][1])
  //						EndIf     
						
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_CTPGAR', STRZERO(VAL(aCpoMaster[nI][8]),3) ) ) .And. lRet // Código do TIPO.
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])
						EndIf  

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_MOVFIN', "1" ) ) .And. lRet // Código do TIPO. - tabela NQW
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])
						EndIf  

 						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_DATA', Ctod(aCpoMaster[nI][2]) ) ) .And. lRet // DATA
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])
						EndIf  
						
						nVlr:=aCpoMaster[nI][3]
//						nVlr := strtran(nVlr, ".", "")
						nVlr := strtran(nVlr, ",", ".")
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_VALOR', VAL(nVlr) ) ).And. lRet // VALOR.
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])       //NT2_PRAZO  
						EndIf  


						If Empty(aCpoMaster[nI][10])
						   cPrazo := "2"
						Endif

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_PRAZO', cPrazo  ) ) .And. lRet // Prazo 1=Determinado;2=Indeterminado.
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])      
						EndIf  
                              
						If cPrazo == "1"

							If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_DTVENC', Ctod(aCpoMaster[nI][10])  ) ) .And. lRet // Data de vencimento.
								lRet    := .F.  
								LogErro(oModel,aCpoMaster[nI][1])      
							EndIf  							
						
						Endif                                      
 /// atenção moeda.
						//If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_CMOEDA', '02'  ) ) .And. lRet // 02= R$
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT2_CMOEDA', '01'  ) ) .And. lRet // 02= R$
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][1])      
						EndIf						

							
						If lRet
							If ( lRet := oModel:VldData() ) 
								lRet := oModel:CommitData() 
								else
								LogErro(oModel,aCpoMaster[nI][1],,cProcesso)
							EndIf
						EndIf		  
						// ApagaTabelaNT2
				Endif	

				If !lRet 
					ApagaTabelaNT2()
					lRet    := .F.
					Exit		
				Endif	

		Next
	EndIf
EndIf     



// Apaga numeração de sequência para assumir a nova numeração

	//Numero inicial
	DbSelectArea("SXF")
	DbGoTop()
	While !Eof()
		If XF_ALIAS == cMaster
			MsRLock(Recno())	
			DbDelete()
			MsRUnlock(Recno())
			Exit
		EndIf
		DbSkip()
	End
	
	//Proximo numero
	DbSelectArea("SXE")
	DbGoTop()
	While !Eof()
		If XE_ALIAS == cMaster
			MsRLock(Recno())	
			DbDelete()
			MsRUnlock(Recno())
			Exit
		EndIf
		DbSkip()	
	End
	

oModel:DeActivate()
Return lRet


/// --------------------------------------------------------------------
// Gera Log de erro.
Static Function LogErro(oModel,cCodigo, cTabela , cMsg)  

		Default cTabela := ""  
		Default cMsg	:= ""
		
		aErro   := oModel:GetErrorMessage()
		//fazer a gravação do erro no arquivo de log
		//criar estrutura para gerar um arquivo (DBF) de log.   
		AutoGrLog( "Código do registro         :" + ' [' + AllToChar( cCodigo  ) + ']' )
		AutoGrLog( "Id do formulário de origem:" + ' [' + AllToChar( aErro[1] + cTabela  ) + ']' )
		AutoGrLog( "Id do campo de origem:     " + ' [' + AllToChar( aErro[2]  ) + ']' )
		AutoGrLog( "Id do formulário de erro:  " + ' [' + AllToChar( aErro[3]  ) + ']' )
		AutoGrLog( "Id do campo de erro:       " + ' [' + AllToChar( aErro[4]  ) + ']' )
		AutoGrLog( "Id do erro:                " + ' [' + AllToChar( aErro[5]  ) + ']' )
		AutoGrLog( "Mensagem do erro:          " + ' [' + AllToChar( aErro[6] + cMsg  ) + ']' )
		AutoGrLog( "Mensagem da solução:       " + ' [' + AllToChar( aErro[7]  ) + ']' )
		AutoGrLog( "Valor atribuido:           " + ' [' + AllToChar( aErro[8]  ) + ']' )
		AutoGrLog( "Valor anterior:            " + ' [' + AllToChar( aErro[9]  ) + ']' )
Return           

/// --------------------------------------------------------------------

Static Function ApagaTabelaNT2 

	DbSelectArea( "NT2" ) 
	DbSetOrder( 1 )      
	DbGoTop("NT2")      
	
		
	DO While NT2->(!EOF()) 
		RecLock("NT2",.F.) // Define que será realizada uma alteração no registro posicionado
		DbDelete() // Efetua a exclusão lógica do registro posicionado.
		MsUnLock() // Confirma e finaliza a operação
		NT2->(DbSkip())
	EndDo 
Return    