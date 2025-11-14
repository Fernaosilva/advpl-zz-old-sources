#INCLUDE "JURA203D.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'PARMTYPE.CH'
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA203D
Selecionar Faturas Adicionais para incluir na fila de geração de Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA203D( cCliente, cLoja, cContrato, cTipHon, cGrClien)
Local aTemp       := {}
Local aFields     := {}
Local aOrder      := {}
Local aFldsFilt   := {}
Local nI          := 1
Local bseek       := {}
Private oBrw203D  := nil
Private TABLANC   := ''

aTemp	:= J203Filtro('NVV', ,cCliente, cLoja, cContrato, cTipHon, cGrClien)
oTmpTable   := aTemp[1]
aFldsFilt   := aTemp[2]
aOrder      := aTemp[3]
aFields     := aTemp[4]
TABLANC     := oTmpTable:GetAlias()

oBrw203D := FWMarkBrowse():New()
oBrw203D:SetDescription( STR0001 ) //"Associação de Time Sheet da Pré-Faturas"
oBrw203D:SetAlias( TABLANC )
oBrw203D:SetTemporary( .T. )
oBrw203D:SetFields(aFields)

oBrw203D:oBrowse:SetDBFFilter(.T.)
oBrw203D:oBrowse:SetUseFilter()
//oBrw203D:oBrowse:SetSeek(,aOrder) 
//------------------------------------------------------
// Precisamos trocar o Seek no tempo de execucao,pois
// na markBrowse, ele não deixa setar o bloco do seek
// Assim nao conseguiriamos  colocar a filial da tabela 
//------------------------------------------------------

bseek := {|oSeek| MySeek(oSeek,oBrw203D:oBrowse)}
oBrw203D:oBrowse:SetIniWindow({||oBrw203D:oBrowse:oData:SetSeekAction(bseek)})
oBrw203D:oBrowse:SetSeek(.T.,aOrder) 


oBrw203D:oBrowse:SetFieldFilter(aFldsFilt)
oBrw203D:oBrowse:bOnStartFilter := Nil

oBrw203D:SetMenuDef( 'JURA203D' )
oBrw203D:SetFieldMark( 'NVV_OK    ' )
JurSetLeg( oBrw203D, 'NVV' )
JurSetBSize( oBrw203D )
oBrw203D:Activate()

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
2 - Simplesmete Mostra os Campos
3 - Inclui registros no Bancos de Dados
4 - Altera o registro corrente
5 - Remove o registro corrente do Banco de Dados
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

aAdd( aRotina, { STR0002, 'JA203DASS( oBrw203D )', 0, 3, 0, NIL } ) //"Enviar p/ Fila"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados de Time Sheet da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := FWLoadModel( 'JURA203D' )
Local oStruct := FWFormStruct( 2, 'NVV' )

JurSetAgrp( 'NVV',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'JURA203D_VIEW', oStruct, 'NVVMASTER'  )
oView:CreateHorizontalBox( 'FORMFIELD', 100 )
oView:SetOwnerView( 'JURA203D_VIEW', 'FORMFIELD' )
oView:SetDescription( STR0003 ) //"Time Sheet da Pré-Fatura"
oMarkUp:SetFieldMark( 'NVV_OK' )
Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheet da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0

@obs NVVMASTER - Dados de Pré-Fatura

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, 'NVV' )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( 'JURA203D', /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( 'NVVMASTER', NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0004 ) //"Modelo de Dados de Time Sheet Pré-Fatura"
oModel:GetModel( 'NVVMASTER' ):SetDescription( STR0005 ) //"Dados de Time Sheet da Pré-Fatura"
oModel:SetOnlyView()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203DASS
Inclui as Faturas Adicionais selecionadas na fila de impressão de Faturas

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203DASS( oBrw203D )
Local lRet			:= .T.
Local aArea		:= GetArea()
Local cMarca		:= oBrw203D:Mark()
Local cCmd			:= ''
Local cCmd2		:= ''
Local cCmd3		:= ''
Local cCmd4		:= ''
Local cQryRes		:= GetNextAlias()
Local cQryRes2	:= GetNextAlias()
Local cQryRes3	:= GetNextAlias()
Local cQryRes4	:= GetNextAlias()
Local cFila		:= 0
Local aResult		:= {}
Local lOk			:= .T.
Local lOkFat		:= .T.
Local cMsg			:= STR0009 //"Erro ao incluir a(s) Fatura(s) :" 
Local cFilEsc		:= ''
Local aSequen		:= {}
Local aCliLojCas	:= {""}
Local dDtVenc		:= CToD( '  /  /  ' )
Local cCond		:= ""
Local cCndPgInt	:= SuperGetMv('MV_JCPGINT')    
Local cCndPgNac	:= SuperGetMv('MV_JCPGNAC')
Local cMoedaNac	:= SuperGetMv('MV_JMOENAC',,01)
Local cMemoErr	:= ""
Local cParam		:= ""
Local cCondVld	:= ""
Local lTransact	:= .T.
Local nSaveSX8	:= GetSx8Len()  // guarda a quantidade de registro não confirmados antes da emissão
Local nVLH			:= 0
Local nVLD			:= 0	 	
Local aApagar		:= {}  
Local aRet			:= {}  
Local nI			:= 0
Local dDtEmit		:= CToD( '  /  /  ' )
	
aRet := JURA203G( 'FT', Date(), 'FATEMI'  )

If aRet[2] == .T.
	dDtEmit := aRet[1] 
Else
	lRet := aRet[2]
EndIf

If lRet	
	(TABLANC)->( dbSetOrder(1) )

	(TABLANC)->( dbGoTop() )
	While !(TABLANC)->( EOF() )                             	
		If oMark:IsMark(cMarca)
			aAdd(aSequen, (TABLANC)->NVV_COD)
		EndIf
		
		(TABLANC)->( dbSkip() )
	EndDo
 
	cCmd := " SELECT NVV.NVV_FILIAL, NVV.NVV_COD,    NVV.NVV_CCLIEN, NVV.NVV_CLOJA,  NVV.NVV_PARC, "
	cCmd += "       NVV.NVV_CCONTR, NVV.NVV_DTINIH, NVV.NVV_DTFIMH, NVV.NVV_CMOE1,  NVV.NVV_VALORH," 
	cCmd += "       NVV.NVV_DTINID, NVV.NVV_DTFIMD, NVV.NVV_CMOE2,  NVV.NVV_VALORD, NVV.NVV_CESCR, "	
	cCmd += "       NVV.NVV_CMOE3, NVV.NVV_CGRUPO, "
	cCmd += "       NVV.NVV_TRATS, NVV.NVV_TRADSP, NVV.NVV_CCONTR, NVV.NVV_TRALT, NVV.R_E_C_N_O_ NVVRECNO, "
	cCmd += "       NVV.NVV_CMOE4, NVV.NVV_VALORT, NVV.NVV_DTINIT, NVV.NVV_DTFIMT "
	cCmd += "  FROM "+ RetSqlName( 'NVV' ) + " NVV "
	cCmd +=       " WHERE NVV.NVV_FILIAL = '" + xFilial("NVV") + "' "
	cCmd +=       " AND NVV.NVV_COD IN ('" + AtoC(aSequen, "', '") + "') "
	cCmd +=       " AND (NVV.NVV_SITUAC = '1' OR "
	cCmd +=             " EXISTS ( SELECT NXG.NXG_CFATAD "
	cCmd +=                        " FROM " +RetSqlName( 'NXG' )+ " NXG "
	cCmd +=                          " WHERE NXG.NXG_FILIAL = '"+ xFilial("NXG") +"' "
	cCmd +=                          " AND NXG.NXG_CFATAD = NVV.NVV_COD "
	cCmd +=                          " AND NXG.NXG_CFATUR = '"+ Space(TamSX3("NXG_CFATUR")[1])+ "' "
	cCmd +=                          " AND NXG.NXG_CESCR = '"+ Space(TamSX3("NXG_CESCR")[1])+ "' "
	cCmd +=                          " AND NXG.D_E_L_E_T_ = ' ' "
	cCmd +=                    " ) "
	cCmd +=            " ) " 
	cCmd +=       " AND NVV.D_E_L_E_T_ = ' ' "

	cCmd := ChangeQuery(cCmd, .F.)

	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
	(cQryRes)->(dbgoTop())
	IF !(cQryRes)->(EOF())                             
		While !(cQryRes)->(EOF())
			If JA203VLDIN( (cQryRes)->NVV_CCONTR, (cQryRes)->NVV_COD, 'FA', cMarca )
				BEGIN TRANSACTION
					
					lTransact  := .T.
					nSaveSX8   := GetSx8Len()
										
					cCmd2 := " SELECT NX5.NX5_CCONTR, NX5.R_E_C_N_O_  NX5RECNO,  NX5.NX5_COD "
					cCmd2 +=    " FROM "+ RetSqlName( 'NX5' ) + " NX5 "
					cCmd2 +=     " WHERE NX5.NX5_FILIAL = '" + xFilial("NX5") + "' "
					cCmd2 +=     " AND NX5.NX5_CODUSR <> '"+ __CUSERID +"' "
					cCmd2 +=     " AND NX5.NX5_CFATAD = '" + (cQryRes)->NVV_COD + " ' "
					cCmd2 +=     " AND NX5.D_E_L_E_T_ = ' ' "
					
					cCmd2 := ChangeQuery(cCmd2, .F.)	
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)		
					(cQryRes2)->(dbgoTop())
	
					While !(cQryRes2)->(EOF())

						NX6->( dbGoTop() )
						While NX6->( dbSeek( xFilial('NX6')+ (cQryRes2)->NX5_COD ) )
							RecLock("NX6", .F.)
							NX6->( dbdelete() )
							NX6->(MsUnlock())
							NX6->(DbCommit())
						EndDo
			
						While NX7->( dbSeek( xFilial('NX7')+(cQryRes2)->NX5_COD ) )
							RecLock("NX7", .F.)
							NX7->( dbdelete() )
							NX7->(MsUnlock())
							NX7->(DbCommit())
						EndDo
			
						NX5->( DBGoTo( (cQryRes2)->NX5RECNO ) )
						RecLock('NX5',.F.)
						NX5->(MsUnlock())
						NX5->(DbCommit())

						(cQryRes2)->(dbSkip())
					EndDo
					(cQryRes2)->( dbCloseArea() )			
				
					lOkFat := .T.
					cFila  := JurGetNum('NX5', 'NX5_COD') 

					cFilEsc := JurGetDados('NS7',1,xFilial('NS7')+(cQryRes)->NVV_CESCR    ,'NS7_CFILIA' )
					
					aResult := JA201FConv((cQryRes)->NVV_CMOE3, (cQryRes)->NVV_CMOE1, (cQryRes)->NVV_VALORH, "1", dDtEmit, "", "", cFilEsc )
          			nVLH    := aResult[1]
					aResult := JA201FConv((cQryRes)->NVV_CMOE3, (cQryRes)->NVV_CMOE4, (cQryRes)->NVV_VALORT, "1", dDtEmit, "", "", cFilEsc )
          			nVLH    += aResult[1]          
					aResult := JA201FConv((cQryRes)->NVV_CMOE3, (cQryRes)->NVV_CMOE2, (cQryRes)->NVV_VALORD, "1", dDtEmit, "", "", cFilEsc )
          			nVLD    := aResult[1]
								
					RecLock("NX5", .T.)
					NX5->NX5_FILIAL := xFilial('NX5')
					NX5->NX5_COD    := cFila
					NX5->NX5_CPREFT := ''
					NX5->NX5_CFIXO  := ''
					NX5->NX5_CFATAD := (cQryRes)->NVV_COD
					
					NX5->NX5_CCLIEN := (cQryRes)->NVV_CCLIEN 
					NX5->NX5_CLOJA  := (cQryRes)->NVV_CLOJA 
					NX5->NX5_CCONTR := (cQryRes)->NVV_CCONTR
					NX5->NX5_CJCONT := ''
					NX5->NX5_NPARC  := (cQryRes)->NVV_PARC
					NX5->NX5_DESCH  := 0
					NX5->NX5_CODUSR := __CUSERID
					
					NX5->NX5_FATADC := '1'
					NX5->NX5_VLFIXH := nVLH 
					NX5->NX5_VLFIXD := nVLD
					NX5->NX5_CESCR  := (cQryRes)->NVV_CESCR
					NX5->NX5_CMOEFT := (cQryRes)->NVV_CMOE3 //Moeda da Fatura (NVV_CMOE1 - Moed Hon / NVV_CMOE2 - Moed Desp)
					NX5->NX5_DTLRES := ctod ('  /  /  ')
					NX5->NX5_VLADIA := 0
					NX5->NX5_CALDIS := '1'
					NX5->NX5_TS     := (cQryRes)->NVV_TRATS
					NX5->NX5_DES    := (cQryRes)->NVV_TRADSP
					NX5->NX5_TAB    := (cQryRes)->NVV_TRALT
					NX5->NX5_FIXO   := '2'
					NX5->NX5_DREFIH := sTod( (cQryRes)->NVV_DTINIH )
					NX5->NX5_DREFFH := sTod( (cQryRes)->NVV_DTFIMH )
					NX5->NX5_DREFID := sTod( (cQryRes)->NVV_DTINID )
					NX5->NX5_DREFFD := sTod( (cQryRes)->NVV_DTFIMD )
					NX5->NX5_DREFIT := sTod( (cQryRes)->NVV_DTINIT ) // Futuramente deverá ser criado o campo NVV_DTINIT
					NX5->NX5_DREFFT := sTod( (cQryRes)->NVV_DTFIMT ) // Futuramente deverá ser criado o campo NVV_DTFIMT
					NX5->NX5_TEXFAT := ' ' //NVV_DESREL / NVV_DESCRT
					NX5->NX5_QVIAC  := SuperGetMv('MV_JVIASCA',,1)
					NX5->NX5_QVIAB  := SuperGetMv('MV_JVIASBO',,1)
					NX5->NX5_QVIAR  := SuperGetMv('MV_JVIASRE',,1)
					NX5->NX5_VLFATH := nVLH
					NX5->NX5_VLFATD := nVLD
					NX5->NX5_PDESCH := 0
					NX5->NX5_CGRPCL	:= (cQryRes)->NVV_CGRUPO
					NX5->(MsUnlock())
					NX5->(DbCommit())  

					aAdd(aApagar, (cQryRes)->NVV_COD)
					
					aResult:= JA201FConv(cMoedaNac, (cQryRes)->NVV_CMOE3, 1000, "1", dDtEmit, "", "", cFilEsc )   
				
					IF !(NX6->( DbSeek( xFilial('NX6')+ cFila + (cQryRes)->NVV_CMOE3 ) )) .and. (cQryRes)->NVV_CMOE3 != cMoedaNac
						RecLock("NX6", .T.)
						NX6_FILIAL := xFilial('NX6')
						NX6_CFILA  := cFila
						NX6_CMOEDA := (cQryRes)->NVV_CMOE3
						NX6_COTAC1 := aResult[2]
						NX6_ORIGEM := "1"
						NX6->(msUnlock())
						NX6->(DbCommit())
					EndIf					

					cCmd2 := " SELECT NVW_CODFAD, NVW_CCLIEN, NVW_CLOJA, NVW_CCASO "
					cCmd2 +=      " FROM "+ RetSqlName( 'NVW' ) + " NVW "
					cCmd2 +=       " WHERE NVW.NVW_FILIAL = '" + xFilial("NVW") + "' "
					cCmd2 +=       " AND NVW.NVW_CODFAD = '" + (cQryRes)->NVV_COD + "' "
					cCmd2 +=       " AND NVW.D_E_L_E_T_ = ' ' "

					cCmd2 := ChangeQuery(cCmd2, .F.)	
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)		
					(cQryRes2)->(dbgoTop())
	
					While !(cQryRes2)->(EOF())
						IF !JurIN((cQryRes2)->NVW_CCLIEN+(cQryRes2)->NVW_CLOJA+(cQryRes2)->NVW_CCASO, aCliLojCas)
							RecLock("NX7", .T.)
							NX7->NX7_CFILA  := cFila
							NX7->NX7_CCLIEN := (cQryRes2)->NVW_CCLIEN
							NX7->NX7_CLOJA  := (cQryRes2)->NVW_CLOJA
							NX7->NX7_CCASO  := (cQryRes2)->NVW_CCASO
							NX7->(msUnlock())
							NX7->(DbCommit())
							
							aAdd(aCliLojCas, (cQryRes2)->NVW_CCLIEN+(cQryRes2)->NVW_CLOJA+(cQryRes2)->NVW_CCASO)
						EndIf
						(cQryRes2)->(dbSkip())
					EndDo
					(cQryRes2)->( dbCloseArea() )	
					
					cCmd3 := " SELECT NXG.* "
					cCmd3 +=   " FROM "+ RetSqlName( 'NXG' ) + " NXG  "
					cCmd3 +=    " WHERE NXG.NXG_FILIAL = '" + xFilial("NXG") + "' "
					cCmd3 +=    " AND NXG.NXG_CFATAD = '" + (cQryRes)->NVV_COD + "' "
					cCmd3 +=    " AND NXG.D_E_L_E_T_ = ' ' "

					cCmd3 := ChangeQuery(cCmd3, .F.)	
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd3),cQryRes3,.T.,.T.)		
					(cQryRes3)->(dbgoTop())
	
					While !(cQryRes3)->(EOF())
						   	
							If Empty((cQryRes3)->NXG_CCDPGT)
								If (cQryRes3)->NXG_CMOE == cMoedaNac
									cCond 	:= cCndPgNac
									cParam	:= 'MV_JCPGNAC'
								Else
									cCond 	:= cCndPgInt
									cParam	:= 'MV_JCPGINT'
								EndIf
								
								cCondVld := JurGetDados("SE4",1,Xfilial("SE4")+cCond,"E4_CODIGO") 		
    
   							If Empty(cCondVld)
				       		cMemoErr +=  (STR0012 + (cQryRes)->NVV_COD +CRLF +;    //### "Fatura Adicional: "
  				       		       		  STR0010 + cParam + STR0011 +CRLF +;      //### "A condição de pagamento usada no parametro "+ cParam + ### " não é válida!" 
	  			       		       		  Replicate('-',60) + CRLF ) 
				        	lTransact := .F.
					      EndIf
									
							Else
				 
									cCond := (cQryRes3)->NXG_CCDPGT
							EndIf
						   							   	
							dDtVenc := J203VENCLI(cCond, (cQryRes3)->NXG_CMOE, sTod( (cQryRes3)->NXG_DTVENC ))
							
							NXG->(DbGoTo((cQryRes3)->R_E_C_N_O_))
							RecLock("NXG", .F.)
							NXG->NXG_FILA   := cFila
							NXG->NXG_CPREFT := ""
							If Empty(NXG->NXG_DTVENC)
								NXG->NXG_DTVENC := dDtVenc 
							EndIf							
							NXG->NXG_CCDPGT := cCond
							NXG->(msUnlock())
							NXG->(DbCommit())
							
						(cQryRes3)->(dbSkip())
					EndDo
					(cQryRes3)->( dbCloseArea() )	
					
					cCmd4 := " SELECT NXG.* "
					cCmd4 += "   FROM "+ RetSqlName( 'NXG' ) + " NXG "
					cCmd4 += "  WHERE NXG.NXG_FILIAL = '" + xFilial("NXG") + "' "
					cCmd4 += "    AND NXG.NXG_FILA = '" + cFila + "' "
					cCmd4 += "    AND NXG.D_E_L_E_T_ = ' ' "

					cCmd4 := ChangeQuery(cCmd4, .F.)	
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd4),cQryRes4,.T.,.T.)		
					(cQryRes4)->(dbgoTop())
	
					While !(cQryRes4)->(EOF())

						//Moeda do Pagadores da fatura	 						
						aResult:= JA201FConv(cMoedaNac, (cQryRes4)->NXG_CMOE, 1000, "1", dDtEmit, "", "", cFilEsc )      
					
						IF !(NX6->( DbSeek( xFilial('NX6')+ cFila + (cQryRes4)->NXG_CMOE ) )) .and. (cQryRes4)->NXG_CMOE != cMoedaNac
							RecLock("NX6", .T.)
							NX6_FILIAL := xFilial('NX6')
							NX6_CFILA  := cFila
							NX6_CMOEDA := (cQryRes4)->NXG_CMOE
							NX6_COTAC1 := aResult[2]
							NX6_ORIGEM := "1"
							NX6->(msUnlock())
							NX6->(DbCommit())
						EndIf		

						//Moeda de Honorários diferente da fatura	
						IF !Empty((cQryRes)->NVV_CMOE1)
							aResult:= JA201FConv((cQryRes4)->NXG_CMOE, (cQryRes)->NVV_CMOE1, (cQryRes)->NVV_VALORH, "1", dDtEmit, "", "", cFilEsc )

							If Empty(aResult)
								lOkFat := .F.
								lOk := .F.
							else
								IF !(NX6->( DbSeek( xFilial('NX6')+ cFila + (cQryRes)->NVV_CMOE1 ) )) .and. (cQryRes)->NVV_CMOE1 != cMoedaNac
								  RecLock("NX6", .T.)
									NX6_FILIAL := xFilial('NX6')
									NX6_CFILA  := cFila
									NX6_CMOEDA := (cQryRes)->NVV_CMOE1 
									NX6_COTAC1 := aResult[2]
									NX6_ORIGEM := "2"
									NX6->(msUnlock())
									NX6->(DbCommit())						
/*			
									RecLock("NX5", .F.)			
									NX5->NX5_VLFIXH := aResult[1] // Convertido na moeda da Fatura							
									NX5->NX5_VLFATH := aResult[1] // Convertido na moeda da Fatura							
									NX5->(msUnlock())
									NX5->(DbCommit())
*/									
								EndIf
							EndIf
						EndIf
						//Moeda de Despeas da Fatura
						IF !Empty((cQryRes)->NVV_CMOE2) 
							aResult:= JA201FConv((cQryRes4)->NXG_CMOE, (cQryRes)->NVV_CMOE2, (cQryRes)->NVV_VALORD, "1", dDtEmit, "", "", cFilEsc )

							If Empty(aResult)
								lOkFat := .F.
								lOk := .F.
							else
								IF !(NX6->( DbSeek( xFilial('NX6')+ cFila + (cQryRes)->NVV_CMOE2 ) ))  .and. (cQryRes)->NVV_CMOE2 != cMoedaNac
									RecLock("NX6", .T.) 
									NX6_FILIAL := xFilial('NX6')
									NX6_CFILA  := cFila
									NX6_CMOEDA := (cQryRes)->NVV_CMOE2 
									NX6_COTAC1 := aResult[2]
									NX6_ORIGEM := "2"
									NX6->(msUnlock())
									NX6->(DbCommit())
/*			
									RecLock("NX5", .F.)			
									NX5->NX5_VLFIXD := aResult[1] // Convertido na moeda da Fatura							
									NX5->NX5_VLFATD := aResult[1] // Convertido na moeda da Fatura							
									NX5->(msUnlock())
									NX5->(DbCommit())
*/									
								EndIf
							EndIf
						EndIf			

						//Moeda de Tabelado da Fatura
						IF !Empty((cQryRes)->NVV_CMOE4) 
							aResult:= JA201FConv((cQryRes4)->NXG_CMOE, (cQryRes)->NVV_CMOE4, (cQryRes)->NVV_VALORT, "1", dDtEmit, "", "", cFilEsc )

							If Empty(aResult)
								lOkFat := .F.
								lOk := .F.
							else
								IF !(NX6->( DbSeek( xFilial('NX6')+ cFila + (cQryRes)->NVV_CMOE4 ) ))  .and. (cQryRes)->NVV_CMOE4 != cMoedaNac
									RecLock("NX6", .T.) 
									NX6_FILIAL := xFilial('NX6')
									NX6_CFILA  := cFila
									NX6_CMOEDA := (cQryRes)->NVV_CMOE4 
									NX6_COTAC1 := aResult[2]
									NX6_ORIGEM := "2"
									NX6->(msUnlock())
									NX6->(DbCommit())
								
								EndIf
							EndIf
						EndIf	
	
						(cQryRes4)->(dbSkip())
					EndDo
					(cQryRes4)->( dbCloseArea() )	

		    		//Cotação dos Lançamentos
					JA203COTLC( cFila, SuperGetMv('MV_JVINCTS ',,.T.),  NX5->NX5_DES == '1', NX5->NX5_TAB == '1', ;
											(cQryRes)->NVV_CCONTR, (cQryRes)->NVV_CCLIEN, (cQryRes)->NVV_CLOJA, ;
											stod((cQryRes)->NVV_DTINIH), stod((cQryRes)->NVV_DTFIMH), (cQryRes)->NVV_CMOE3 )
	
					//Se ocorreu algum erro, exclui a pré e as cotações da fila
	    			if !lOkFat
	    				cMsg := cMsg + (cQryRes)->NVV_COD + CRLF
						NX6->( dbGoTop() )
						While NX6->( dbSeek( xFilial('NX6')+cFila ) )
							RecLock("NX6", .F.)
							NX6->( dbdelete() )
							NX6->(MsUnlock())
							NX6->(DbCommit())
						EndDo
						While NX7->( dbSeek( xFilial('NX7')+cFila ) )
							RecLock("NX7", .F.)
							NX7->( dbdelete() )
							NX7->(MsUnlock())
							NX7->(DbCommit())
						EndDo
						RecLock("NX5", .F.)
						NX5->( dbdelete() )
						NX5->(MsUnlock())
						NX5->(DbCommit())
					EndIF
					
					dbSelectArea("NX5")
					If lTransact
						While GetSX8Len() > nSaveSX8 
							ConfirmSX8()
						EndDo
					Else
						While (GetSx8Len() > nSaveSX8)  //Libera os registros usados na transação 
							RollBackSX8()
						EndDo 
						DisarmTransaction()	
						Break
					EndIf					
					
				END TRANSACTION
			EndIf
			
			(cQryRes)->(dbSkip())
		EndDo

		(cQryRes)->( dbCloseArea() )
		
		MSUnlockAll() 
        
        if !lOk 
			cMemoErr += cMsg
		EndIf
        
        If !Empty(cMemoErr)
			JurErrLog(cMemoErr,STR0013) //"Erro ao enviar para a Fila de Emissão"
		EndIf

	EndIf

	For nI := 1 to len(aApagar)
		(TABLANC)->( dbGoTop() )
		If (TABLANC)->( dbSeek(xFilial(TABLANC)+ aApagar[nI] ) ) .And. oMark:IsMark(cMarca)
			RecLock( TABLANC, .F. )
			(TABLANC)->( dbDelete() )
			MsUnLock()	
		EndIf	
	Next nI
EndIf
/*	
--JAX: Comentado para excluir apenas os que foram inseridos na NX5
	While !(TABLANC)->( EOF() )                             	
		If oMark:IsMark(cMarca)
			RecLock( TABLANC, .F. )
			(TABLANC)->( dbDelete() )
			MsUnLock()	
		EndIf
		
		(TABLANC)->( dbSkip() )
	EndDo
*/
	oBrw203D:Refresh( .T. )
	oBrw203D:GoTop()
	RestArea( aArea )

Return lRet
