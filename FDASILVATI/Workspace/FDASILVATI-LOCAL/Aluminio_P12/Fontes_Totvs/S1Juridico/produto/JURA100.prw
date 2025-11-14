#INCLUDE "JURA100.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100
Andamentos

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100
Filtra os andamentos do assunto jurídico
Uso no cadastro de Andamentos.

@param 	cProcesso  	Código do Assunto Jurídico
@sample

@author Juliana Iwayama Velho
@since 23/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100( cProcesso, cNumpro )
Local oBrowse
Local aArea    := GetArea()
Local aAreaNSZ := NSZ->( GetArea() )
Local nFlt:=0
Default cProcesso := ''   

/*IF __cUserID <> "000000"
	Dbselectarea("NZY")
	DbSetOrder(2)
	If !DbSeek(xFilial("NZY")+__cUserID)
		Help(2,"SEMPERM","Usuario não possui perfil configurado.","Solicite ao Administrador do sistema, a configuração do seu perfil de acesso.")
		Return
	Endif	
Endif*/


oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NT4" )
oBrowse:SetLocate()      

If !Empty( cProcesso )
	oBrowse:SetFilterDefault( "NT4_CAJURI == '" + cProcesso + "'" )  
Else	
//   	IF __CUSERID <> "000000"  
  //		cTpAs :=JurAsJProc(__CUSERID,.F.)
	//	cTpAs :=STRTRAN(cTpAs,"'",,,)
	  //	oBrowse:SetFilterDefault( "NT4_CAJURI $ ('"+cTpAs+"')")
//	ENDIF
EndIf	
oBrowse:SetMenuDef( 'JURA100' )
JurSetBSize( oBrowse, '50,50,50' )
JurSetLeg( oBrowse, "NT4"  )
oBrowse:Activate()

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

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA100", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA100", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA100", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA100", 0, 5, 0, NIL } ) // "Excluir"
//aAdd( aRotina, { STR0019, "RelatAnd()", 0, 1, 0, NIL } ) // "Relatório"
aAdd( aRotina, { "Documentos", "MsDocument", 0, 4, 0, NIL } )

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Andamentos

@author Juliana Iwayama Velho
@since 27/05/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA100" )
Local oStruct    := FWFormStruct( 2, "NT4" )

JurSetAgrp( 'NT4',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( "JURA100_VIEW" , oStruct , "NT4MASTER"  )
oView:createHorizontalBox("FORMFIELD", 100)
oView:SetOwnerView( "JURA100_VIEW","FORMFIELD" )
oView:SetDescription( STR0007 ) // "Andamentos"
oView:EnableControlBar( .T. )         

//oView:AddUserButton( STR0015, "TROCO_OCEAN", {| oView | Jura158() } )  comentado enquanto a rotina não está pronta
//oView:AddUserButton( STR0016, "CLIPS", {||MsDocument() } )
oView:setUseCursor(.F.)
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Andamentos

@author Juliana Iwayama Velho
@since 27/05/09                                                 		
@version 1.0

@obs NT4MASTER - Dados do Andamentos

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, "NT4" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA100", /*Pre-Validacao*/, {|oModel| JURA100TOK(oModel)}/*Pos-Validacao*/, {|oModel| JURA100COM(oModel)}/*Commit*/,/*Cancel*/)
oModel:AddFields( "NT4MASTER", NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Andamentos"
oModel:GetModel( "NT4MASTER" ):SetDescription( STR0009 ) // "Dados de Andamentos"     

oModel:SetVldActivate ( { |oModel| JURA100VAL( oModel ) } )      

oModel:SetActivate ( { |oModel| JA100INCPS(oModel) } )

JurSetRules( oModel, "NT4MASTER",, "NT4" )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100Fase
Retorna a fase processual de maior prioridade dos andamentos
Uso no cadastro de Andamentos.

@param 	cAssJur  	Código do Assunto Jurídico
@Return cDescItem	Descrição da fase
@sample

@author Juliana Iwayama Velho
@since 03/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100Fase()
Local cQueryNumP := ""
Local cQueryDescP:= ""
Local cDescItem  := ""
Local cNumItem   := ""
Local aArea      := GetArea()
Local aAreaNT4   := NT4->( GetArea() )
Local cNumPrior  := GetNextAlias()
Local cDesPrior  := GetNextAlias()
Local oModel     := FWModelActive()
Local cAssJur    := oModel:GetValue('NT4MASTER','NT4_CAJURI')

cQueryNumP += "SELECT MAX(NQG_PRIORI) NQG_PRIORI"
cQueryNumP += " FROM "+RetSqlName("NQG")+" NQG,"+RetSqlName("NT4")+" NT4"
cQueryNumP += " WHERE NQG_FILIAL = '"+xFilial("NQG")+"'"
cQueryNumP += " AND NT4_FILIAL = '"+xFilial("NT4")+"'"
cQueryNumP += " AND NT4_CAJURI = '"+cAssJur+"'"
cQueryNumP += " AND NT4_CFASE = NQG_COD"
cQueryNumP += " AND NT4.D_E_L_E_T_ = ' '"
cQueryNumP += " AND NQG.D_E_L_E_T_ = ' '"

cQueryNumP := ChangeQuery(cQueryNumP)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryNumP),cNumPrior,.T.,.T.)

if !Eof()
	cNumItem := (cNumPrior)->NQG_PRIORI
endif

If !Empty(cNumItem)
	cQueryDescP += "SELECT NQG_DESC"
	cQueryDescP += " FROM "+RetSqlName("NQG")+" NQG"
	cQueryDescP += " WHERE NQG_FILIAL = '"+xFilial("NQG")+"'"
	cQueryDescP += " AND NQG.D_E_L_E_T_ = ' '"	
	cQueryDescP += " AND NQG_COD = (SELECT MAX(NQG_COD) NQG_COD"
	cQueryDescP += " 				FROM "+RetSqlName("NQG")+" NQG"
	cQueryDescP += " WHERE NQG_FILIAL = '"+xFilial("NQG")+"'"
	cQueryDescP += " AND NQG.D_E_L_E_T_ = ' '"	
	cQueryDescP += " AND NQG_PRIORI = '"+cNumItem+"')"

	cQueryDescP := ChangeQuery(cQueryDescP)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryDescP),cDesPrior,.T.,.T.)

	if !Eof()
		cDescItem := (cDesPrior)->NQG_DESC
	endif
	
	(cDesPrior)->(dbCloseArea())
EndIf

(cNumPrior)->(dbCloseArea())
RestArea(aArea)
RestArea(aAreaNT4)

Return cDescItem

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100GFw
Verifica se o ato processual está configurado para sugestão de follow-up
Uso no cadastro de Andamentos.

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 03/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100GFw(oModel)
Local lRet     := .T.
Local aArea    := GetArea()
Local aAreaNRO := NRO->( GetArea() )
Local aAreaNRT := NRT->( GetArea() )
Local cAto     := oModel:GetValue("NT4MASTER","NT4_CATO")

NRO->( dbSetOrder( 1 ) )
If NRO->( dbSeek( xFilial( 'NRO' ) + cAto ) )
	If !Empty(NRO->NRO_CFWPAD)
		NRT->( dbSetOrder( 1 ) )
		If NRT->( dbSeek( xFilial( 'NRT' ) + NRO->NRO_CFWPAD ) )
			If NRT->NRT_TIPOGF == '2'			
				If MsgYesNo(STR0010)
					FWExecView(STR0003,'JURA106',3,,{||.T.})
				EndIf
			ElseIf NRT->NRT_TIPOGF == '1'
				JA100GFWAT(FwFldGet( 'NT4_CAJURI' ), FwFldGet( 'NT4_DTANDA' ), NRT->NRT_CTIPOF )			
			EndIf			
		EndIf
	EndIf
EndIf

RestArea( aAreaNRT )
RestArea( aAreaNRO )
RestArea( aArea )
Return lRet  

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100GFWAT
Rotina para inclusão de follow-ups automático pelo andamento

@param 	cAssJur  	Código do assunto jurídico
@param 	dDtFw  		Data do andamento
@param 	cTipoFw  	Tipo de follow-up a partir do ato processual

@author Juliana Iwayama Velho
@since 26/03/10
@version 1.0

/*/
//-------------------------------------------------------------------
Function JA100GFWAT(cAssJur, dDtFw , cTipoFw)
Local aArea      := GetArea()
J106GFWAUT(cAssJur, '', dDtFw, cTipoFw )
RestArea( aArea )
Return nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100CAN
Verifica se o processo está cancelado e o parametro de configuração. Se sim, só é possível
visualizar o andamento

@param 	cAssJur  	Código do assunto jurídico
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 03/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100CAN(cAssJur)
Local lRet       := .T.
Local cCancelado := ''
If !Empty(cAssJur)	
	cCancelado := Posicione('NSZ', 1 , xFilial('NSZ') + cAssJur, 'NSZ_CANCEL')
	
	If (GetMV('MV_JANDCAN',, '2') == '1') .And. (cCancelado == '1')
		JurMsgErro(STR0011)
		lRet := .F.
	EndIf
EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100VAL
Verifica situação do processo e se o mesmo está cancelado, para permitir ou não operações 
de andamento

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 03/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100VAL(oModel)
Local lRet    := .T.
Local cAssJur := ''
Local nOpc    := oModel:GetOperation()

If IsInCallStack('JURA106COM') .And. (nOpc > 2 .Or. nOpc > 3)
	cAssJur := NTA->NTA_CAJURI
ElseIf (  IsInCallStack( 'JURA095' ) .Or. IsInCallStack( 'JURA162' )  .And. nOpc > 2 ) .Or. ;
   ( !IsInCallStack( 'JURA095' ) .And. !IsInCallStack( 'JURA162' ) .And. nOpc > 3 )
	cAssJur := If(Empty(NT4->NT4_CAJURI),FWFLDGET('NSZ_COD'),NT4->NT4_CAJURI)	
EndIf
                                                                              
If !Empty(cAssJur)
	lRet := JURA100CAN(cAssJur)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100DTD
Verifica se a data do andamento é menor que a data de distribuição do processo
ou maior que a data atual, conforme configuração de parametro
Uso no cadastro de Andamentos.

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 03/08/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100DTD()
Local lRet      := .T.
Local dDistrib
Local oModel    := FWModelActive()
Local cAssJur   := oModel:GetValue("NT4MASTER","NT4_CAJURI")
Local dAndam    := oModel:GetValue("NT4MASTER","NT4_DTANDA")

dDistrib := Posicione('NUQ', 2 , xFilial('NUQ') + cAssJur, 'NUQ_DTDIST')

if GetMV('MV_JTRVADT',, '2') == '1'
	If !Empty(dDistrib) .And. ((dAndam < dDistrib).Or.(dAndam > Date()))
		JurMsgErro(STR0012)
		lRet := .F.
	EndIf
endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100TOK
Valida as informações de andamento
Uso no cadastro de Andamentos.

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 05/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100TOK(oModel)
Local lRet      := .T.
Local aArea     := GetArea()
Local aAreaNT4  := NT4->( GetArea() )
Local nOpc      := oModel:GetOperation()     
Local nX
Local aRet:={}
Local cRet:=""

If nOpc == 3 .Or. nOpc == 4
	
	If nOpc == 3 .And. ( !IsInCallStack( 'JURA095' ) .And. !IsInCallStack( 'JURA162' ) )
		lRet := JURA100CAN(oModel:GetValue("NT4MASTER","NT4_CAJURI"))
	EndIf

	If lRet
		lRet := JURA100DTD()
	EndIf    
	
	If lRet
		If nOpc == 4
			oModel:SetValue("NT4MASTER",'NT4_DTALTE' ,DATE())
			oModel:LoadValue("NT4MASTER",'NT4_USUALT',PadR( USRRETNAME(__CUSERID), TamSX3('NT4_USUALT')[1] ) )
		EndIf
	EndIf
	          		
ElseIf nOpc == 5
	
	lRet := .T. // - criar tratamento para excluir o anexo ao remover.    JurExcAnex ('NT4',oModel:GetValue("NT4MASTER","NT4_COD"))
	
EndIf    

If nOpc > 2 .And. lRet

		lRet := JURSITPROC(oModel:GetValue("NT4MASTER","NT4_CAJURI"), 'MV_JTVENAN')	

EndIf

If lRet .And. nOpc == 3
	If Empty(M->NT4_CAJURI)
		Help(2,"ERRO", "O campo NT4_CAJURI não foi preenchido.","Informe o número do processo através da consulta padrão")
		lRet := .F.
	EndIf
EndIf	


RestArea(aAreaNT4)
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100COM
Salvar as informações de andamento e verifica a sugestão de follow-up

@param 	oModel  	Model a ser verificado

@author Juliana Iwayama Velho
@since 31/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100COM(oModel)
Local nOpc  := oModel:GetOperation()

FWFormCommit(oModel)
	//NT4->( dbSeek( xFilial( 'NT4' )  + FwFldGet( 'NT4_COD' ) ) )
If nOpc == 3
  	JURA100GFw(oModel)
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100MP
Verifica se o ato processual é utilizado pelo Ministério Público
Uso no cadastro de Andamentos.

@param 	cAto  	Código do ato processual
@Return lRet	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 14/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100MP(cAto)
Local lRet      := .F.
Local aArea     := GetArea()
Local aAreaNRO  := NRO->( GetArea() )

If !Empty(cAto)

	NRO->( dbSetOrder( 1 ) )
	If NRO->( dbSeek( xFilial( 'NRO' ) + cAto ) )
		lRet := (NRO->NRO_MINPUB == '1')
	EndIf

EndIf

RestArea(aArea)
RestArea(aAreaNRO)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA100JZ
Verifica se o ato processual é utilizado pelo Ministério Público e
do tipo Decisão ou Relevante, para habilitar campos de juiz
Uso no cadastro de Andamentos.

@param 	oModel  	Model a ser verificado
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 14/07/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA100JZ()
Local lRet      := .F.
Local oModel    := FWModelActive()
Local cAto      := oModel:GetValue("NT4MASTER","NT4_CATO")
Local aArea     := GetArea()
Local cTipo     := ''

If !Empty(oModel:GetValue("NT4MASTER","NT4_CAJURI"))
	
	If (JURA100MP(cAto))
		
		cTipo := Posicione('NRO', 1 , xFilial('NRO') + cAto, 'NRO_TIPO')
		lRet := cTipo == '1' .Or. cTipo == '4'
		
	EndIf
	
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100WHJZ
Verifica se o campo de juiz deve ser habilitado conforme informações da 
instância atual

@param 	cCampo  	Nome do campo
@Return lRet	 	.T./.F. As informações são válidas ou não
@sample

@author Juliana Iwayama Velho
@since 13/08/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100WHJZ(cCampo) 
Local lRet      := .F.
Local cInstan   := ''
Local cQuery    := ''   
Local cAlias    := GetNextAlias() 
Local aArea     := GetArea()

cQuery := "SELECT NUQ_INSTAN INSTANCIA"
cQuery += " FROM "+RetSqlName("NUQ")+" NUQ "
cQuery += " WHERE NUQ_FILIAL = '"+xFilial("NUQ")+"'"
cQuery += "   AND NUQ_INSATU = '1'"
cQuery += "   AND NUQ_CAJURI = '"+FwFldGet("NT4_CAJURI")+"'
cQuery += "   AND NUQ.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

If !(cAlias)->( EOF() )
	cInstan := (cAlias)->INSTANCIA
EndIf

(cAlias)->( dbcloseArea() )              
	
If !Empty(cInstan)
	
	Do Case
		Case "NT4_CJZREL" $ cCampo
			lRet := cInstan == '1'
		Case "NT4_CJZREV" $ cCampo
			lRet := cInstan == '2'
		Case "NT4_CJZVOG" $ cCampo
			lRet := cInstan == '3'
	End Case
		
EndIf
	
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100SGDES
Função para sugerir o preenchimento do campo de descrição do andamento 
quando a inclusão do mesmo é a partir da inclusão de um follow-up
Uso no cadastro de Andamentos.

@Return cRet	   	Descrição do andamento

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100SGDES()
Local cRet := ''

If IsInCallStack('JURA106COM')
	
	aVar := JA106GETXV()
	
	If aVar <> NIL
		If !Empty( aVar[4] ) .And. ( aVar[4] <> '  :  ' .Or. aVar[4] <> '00:00' )
			
			If !Empty ( AllTrim (aVar[1] ) )
				//sugestão de descricao do andamento a partir do tipo de follow-up / data - hora
				cRet := AllTrim( aVar[1] ) + ' ' +  DTOC( aVar[3] ) + ' - ' + aVar[4]
			Else
				//descricao do follow-up / data - hora
				cRet := AllTrim( aVar[5] ) + ' ' +  DTOC( aVar[3] ) + ' - ' + aVar[4]
			EndIf
			
		Else
			
			If !Empty ( AllTrim( aVar[1] ) )
				//sugestão de descricao do andamento a partir do tipo de follow-up / data
				cRet := AllTrim( aVar[1] ) + ' ' +  DTOC( aVar[3] )
			Else
				//descricao do follow-up / data
				cRet := AllTrim( aVar[5] ) + ' ' +  DTOC( aVar[3] )
			EndIf
			
		EndIf
	EndIf 
		
EndIf 

Return cRet
           
//-------------------------------------------------------------------
/*/{Protheus.doc} JA100SGATO
Função para sugerir o preenchimento do campo de ato processual 
quando a inclusão do andamento é a partir da inclusão de um follow-up
Uso no cadastro de Andamentos.

@Return cRet	   	Código do ato processual

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100SGATO()
Local cRet:= ''

If IsInCallStack('JURA106COM')
	
	aVar := JA106GETXV()
	
	If aVar <> NIL
		cRet := aVar[2]
	EndIf
	
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100CAJUR
Verifica o preenchimento do campo de código de assunto jurídico
Uso no cadastro de Andamentos.

@Return cRet	 	Código do assunto jurídico

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100CAJUR(cOpc)
Local cRet := ''   
Local aVar := {}

Default cOpc :="1"

If IsInCallStack( 'JURA095' ) .Or. IsInCallStack( 'JURA162' ) .Or. IsInCallStack( 'JS1A095' )

	If cOpc == '1'
		cRet := If (!Empty(M->NSZ_COD),M->NSZ_COD,NSZ->NSZ_COD)
	Else 
		cRet := If (!Empty(M->NSZ_NUMPRO),M->NSZ_NUMPRO,NSZ->NSZ_NUMPRO)
	Endif	

ElseIf IsInCallStack('JURA106COM')

    If cOpc == '1'
    	aVar := JA106GETXV()	  
	    If aVar <> NIL
		    cRet:= aVar[6]
		EndIf  	
	Else
		cRet:= NSZ->NSZ_NUMPRO
	Endif

EndIf                                  

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J100HABCAJ
Verifica se a tela de andamento não está sendo chamada a partir de Assunto Jurídico
nem Follow-up e se a operação é de inclusão, para habilitar o campo de
Código de Assunto Jurídico para preenchimento pelo usuário

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 20/10/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function J100HABCAJ()
Local lRet  := .F.
lRet:= !IsInCallStack( 'JURA095' ) .AND. !IsInCallStack( 'JURA162' ) .AND. !IsInCallStack( 'JURA106COM' ) .AND. INCLUI             
Return lRet        

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100INCPS
Verifica se os campos devem ser preenchidos ao entrar na tela. Utilização
desta rotina ao invés de inicializador padrão em cada campo
Uso no cadastro de Andamentos.

@param 	oModel  	Model a ser verificado
@sample

@author Juliana Iwayama Velho
@since 17/11/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA100INCPS(oModel)    
Local aArea  := GetArea() 
Local nOpc   := oModel:GetOperation() 
         
If nOpc == 3

	oModel:SetValue("NT4MASTER",'NT4_CATO'  ,JA100SGATO())
	oModel:SetValue("NT4MASTER",'NT4_DESC'  ,JA100SGDES())
	
EndIf

RestArea( aArea )

Return Nil                 

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100QYNQH
Monta a query de juizes para trazer conforme a instância atual do
processo

@param  cAssJur	 	Código do assunto jurídico
@Return cQuery	 	Query montada

@author Juliana Iwayama Velho
@since 27/04/10
@version 1.0
/*/
//-------------------------------------------------------------------          
Static Function JA100QYNQH(cAssJur)
Local cQuery   := ""

If !Empty(cAssJur)
	
	cQuery += "SELECT DISTINCT NQH_COD, NQH_NOME, NQH.R_E_C_N_O_ NQHRECNO "
	cQuery += " FROM "+RetSqlName("NQH")+" NQH, "+RetSqlName("NTD")+" NTD, "+RetSqlName("NUQ")+" NUQ "
	cQuery += " WHERE NUQ.D_E_L_E_T_ = ' '"
	cQuery += "   AND NQH.D_E_L_E_T_ = ' '"
	cQuery += "   AND NTD.D_E_L_E_T_ = ' '"
	cQuery += "   AND NUQ_FILIAL = '"+xFilial("NUQ")+"'"
	cQuery += "   AND NQH_FILIAL = '"+xFilial("NQH")+"'"
	cQuery += "   AND NTD_FILIAL = '"+xFilial("NTD")+"'"
	cQuery += "   AND NUQ_INSATU = '1'"
	cQuery += "   AND NUQ_CAJURI = '"+cAssJur+"'"
	cQuery += "   AND NQH_COD    = NTD_CODJUI"
	cQuery += "   AND NQH_TIPO   = NUQ_INSTAN"
	cQuery += "   AND NTD_CCOMAR = NUQ_CCOMAR"
	cQuery += "   AND NTD_CFORO  = NUQ_CLOC2N"
	cQuery += "   AND NTD_CVARA  = NUQ_CLOC3N" 
	
Else	

	cQuery += "SELECT DISTINCT NQH_COD, NQH_NOME, NQH.R_E_C_N_O_ NQHRECNO "
	cQuery += " FROM "+RetSqlName("NQH")+" NQH "
	cQuery += " WHERE NQH.D_E_L_E_T_ = ' '"
	cQuery += "   AND NQH_FILIAL = '"+xFilial("NQH")+"'"
	
EndIf

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100F3NQH
Customiza a consulta padrão de juiz conforme a instância atual

@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100F3NQH()
Local lRet   := .F.
Local aArea  := GetArea()
Local cQuery := ''
Local oModel
Local aPesq  := {"NQH_COD","NQH_NOME"}

If JURA100JZ() 

	If isPesquisa()
		cQuery := JA100QYNQH('')     
	Else  
		oModel := FWModelActive() 
		cQuery := JA100QYNQH(oModel:GetValue('NT4MASTER','NT4_CAJURI'))     
	EndIf
	
	cQuery := ChangeQuery(cQuery, .F.)
	uRetorno := ''
	RestArea( aArea )
	
	If JurF3Qry( cQuery, 'JA100F3NQH', 'NQHRECNO', @uRetorno,,aPesq )
		NQH->( dbGoto( uRetorno ) )
		lRet := .T.
	EndIf
	
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA100VLNQH
Verifica se o valor do campo de juiz é válido

@Return cCampo	    Campo de juiz a ser validado
@Return lRet	 	.T./.F. As informações são válidas ou não

@author Juliana Iwayama Velho
@since 27/04/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA100VLNQH(cCampo)
Local lRet     := .F.
Local aArea    := GetArea()
Local oModel   := FWModelActive()
Local cQuery   := JA100QYNQH(oModel:GetValue('NT4MASTER','NT4_CAJURI'))
Local cAlias   := GetNextAlias()

If JURA100JZ()
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	(cAlias)->( dbSelectArea( cAlias ) )
	(cAlias)->( dbGoTop() )
	
	While !(cAlias)->( EOF() )
		If (cAlias)->NQH_COD == oModel:GetValue('NT4MASTER',cCampo)
			lRet := .T.
			Exit
		EndIf
		(cAlias)->( dbSkip() )
	End
	
	If !lRet
		JurMsgErro(STR0013)
	EndIf
	
	(cAlias)->( dbcloseArea() )
	
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RelatAnd()
Modelo de dados de Andamentos

@author Clóvis Eduardo Teixeira
@since 24/06/10                                                 		
@version 1.0

/*/
//-------------------------------------------------------------------
Function RelatAnd() 
Local cRelat   := "JUR100"
Local cOptions := "1;0;1;Relatório de Andamento" 
Local cNumPag  := 'S' 
Local cFasePro := ''
Local cDtAnda  := ''
Local cAtoPro  := ''
Local cAndam   := ''    
Local cCajuri  := NT4->NT4_CAJURI
Local cParams   

cParams := cNumPag
cParams += ';' +cCajuri
cParams += ';' +cFasePro
cParams += ';' +cDtAnda
cParams += ';' +cAtoPro
cParams += ';' +cAndam + ';'

CallCrys(cRelat, cParams, cOptions,.T.) //Chamada da função de impressão do relatório       

Return Nil



// Importa Andamento processual - JuridicoWEb
//-------------------------------------------------------------------
Function ImpNT4(  cMaster, aCpoMaster  )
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

cMaster := "NT4"

dbSelectArea( cMaster )
dbSetOrder( 2 )

oModel := FWLoadModel( 'JURA100' )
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
				cCodigo := GetSXENum("NT4","NT4_COD")  // contador
				
				
		If Len(aCpoMaster[nI]) < 22  // numero de colunas do TXT
					lRet    := .F. 
					LogErro(oModel,aCpoMaster[nI][8],"NT4","Faltam colunas está menor que 22!!")
				Endif				
				
				
			    ///////////////////  Localiza o PROCESSO e retorna o numero interno.
				
				If lRet                
					DbSelectArea( "NSZ" ) // tabela de TRIBUNAL e FORO
					DbSetOrder( 15 ) 
   
        	       	cCodInterno     	:= "" 
            	   	cProcesso     		:= ""
                    
//                    If nI =="3931"                            
  //                  	Alert("linha")
    //                Endif	
					If !DbSeek(xFilial("NSZ")+STRZERO(VAL(aCpoMaster[nI][8]),10))  // Localiza o processo pelo código interno do JURIDICOWEB.
					LogErro(oModel,aCpoMaster[nI][8],"NT4","Processo não encontrado!")
					lRet:=.F.    
					else
		               	cCodInterno     	:= NSZ->NSZ_COD      // novo codigo interno
                        cProcesso     		:= NSZ->NSZ_NUMPRO   // numero do processo					
					Endif                                                             
				Endif	

 				If lRet
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT4_COD', cCodigo ) )  .And. lRet // Novo código contador .
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][8])
						EndIf     
						
						
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT4_NUMPRO', cProcesso ) ) .And. lRet  // Código do Processo. 
							lRet    := .F.  
							LogErro(oModel,aCpoMaster[nI][8],,cProcesso,)
						EndIf     

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT4_CAJURI', cCodInterno ) ) .And. lRet // Novo código INTERNO.
							lRet    := .F.  
 							LogErro(oModel,aCpoMaster[nI][8])
  						EndIf     
						
						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT4_DTANDA', Ctod(aCpoMaster[nI][1]) ) ) .And. lRet // Data do andamento.
							lRet    := .F.  
 							LogErro(oModel,aCpoMaster[nI][8])
  						EndIf     

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT4_DTINCL', Ctod(aCpoMaster[nI][3]) ) ) .And. lRet // Data de Inclusão.
							lRet    := .F.  
 							LogErro(oModel,aCpoMaster[nI][8])
  						EndIf     

						If Len(aCpoMaster[nI]) > 12
							If !Empty(aCpoMaster[nI][12])
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT4_CATO', STRZERO(val(aCpoMaster[nI][12]),3)  ) ) .And. lRet // Código Fase Processual
									lRet    := .F.  
		 							LogErro(oModel,aCpoMaster[nI][8])
  								EndIf     
  							Endif	
						
							If !Empty(aCpoMaster[nI][13])
								If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT4_CFASE', STRZERO(val(aCpoMaster[nI][13]),3)  ) ) .And. lRet // Código Fase Processual
									lRet    := .F.  
		 							LogErro(oModel,aCpoMaster[nI][8])
  								EndIf     
  							Endif	
  						Endif	

						If !( lAux := oModel:SetValue( cMaster + 'MASTER', 'NT4_DESC', aCpoMaster[nI][2]  ) ) .And. lRet // Descrição do Andamento
							lRet    := .F.  
 							LogErro(oModel,aCpoMaster[nI][8])
  						EndIf     
						
						If lRet
							If ( lRet := oModel:VldData() ) 
								lRet := oModel:CommitData() 
								else
								LogErro(oModel,aCpoMaster[nI][8],,cProcesso)
							EndIf
						EndIf		 

				Endif		

	  			If !lRet 
					ApagaTabelaNT4()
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

Static Function ApagaTabelaNT4 

	DbSelectArea( "NT4" ) 
	DbSetOrder( 1 )      
	DbGoTop("NT4")      
	
		
	DO While NT4->(!EOF()) 
		RecLock("NT4",.F.) // Define que será realizada uma alteração no registro posicionado
		NT4->(DbDelete()) // Efetua a exclusão lógica do registro posicionado.
		NT4->(MsUnLock()) // Confirma e finaliza a operação
		NT4->(DbSkip())
	EndDo 
Return 


