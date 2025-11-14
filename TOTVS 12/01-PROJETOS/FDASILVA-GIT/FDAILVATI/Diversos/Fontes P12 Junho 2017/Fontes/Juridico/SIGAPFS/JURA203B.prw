#INCLUDE "JURA203B.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMBROWSE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA203B
Selecionar pré-fatura para a fila de geração de Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA203B(cCliente, cLoja, cContrato, cTipHon, cGrClien)
Local aTemp       := {}
Local aFields     := {}
Local aFldsFilt   := {}
Local aOrder      := {}
Local cCpSitDesc  := IIf( __Language == 'PORTUGUESE', "X5_DESCRI" , IIf( __Language == 'ENGLISH', "X5_DESCENG" , "X5_DESCSPA" ) )
Local bseek       := {}

Private oBrw203B  := nil
Private TABLANC   := ''

aTemp       := J203Filtro('NX0', ,cCliente, cLoja, cContrato, cTipHon, cGrClien)

oTmpTable   := aTemp[1]
aFldsFilt   := aTemp[2]
aOrder      := aTemp[3]
aFields     := aTemp[4]
TABLANC     := oTmpTable:GetAlias()

oBrw203B := FWMarkBrowse():New()
oBrw203B:SetDescription( STR0001 ) //"Associação de Time Sheet da Pré-Faturas"
oBrw203B:SetAlias( TABLANC )
oBrw203B:SetTemporary( .T. )
oBrw203B:SetFields(aFields)

oBrw203B:oBrowse:SetDBFFilter(.T.) 
oBrw203B:oBrowse:SetUseFilter()    
//------------------------------------------------------
// Precisamos trocar o Seek no tempo de execucao,pois
// na markBrowse, ele não deixa setar o bloco do seek
// Assim nao conseguiriamos  colocar a filial da tabela 
//------------------------------------------------------

bseek := {|oSeek| MySeek(oSeek,oBrw203B:oBrowse)}
oBrw203B:oBrowse:SetIniWindow({||oBrw203B:oBrowse:oData:SetSeekAction(bseek)})
oBrw203B:oBrowse:SetSeek(.T.,aOrder) 


oBrw203B:oBrowse:SetFieldFilter(aFldsFilt)
oBrw203B:oBrowse:bOnStartFilter := Nil

oBrw203B:SetMenuDef( 'JURA203B' )
oBrw203B:SetFieldMark( 'NX0_OK    ' )

//Ajusta as legentas da NX0 para a tabela temporária, onde o campo SITUAC contém o texto a ser exibido.
aTable := JurGetLeg( 'NX0', '' )
aEval( aTable, { |aX| oBrw203B:AddLegend( AllTrim( aX[1] ), AllTrim( aX[2] ) , Posicione( "SX5",1,xFilial("SX5") + "JS" + AllTrim( aX[1] ), cCpSitDesc ) ) } )

JurSetBSize( oBrw203B )
oBrw203B:Activate() 
oBrowseUp:Refresh(.T.)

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

aAdd( aRotina, { STR0002, 'JA203BASS( oBrw203B )', 0, 3, 0, NIL } ) //"Enviar p/ Fila"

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
Local oModel  := FWLoadModel( 'JURA203B' )
Local oStruct := FWFormStruct( 2, 'NX0' )

JurSetAgrp( 'NX0',, oStruct )

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( 'JURA203B_VIEW', oStruct, 'NX0MASTER'  )
oView:CreateHorizontalBox( 'FORMFIELD', 100 )
oView:SetOwnerView( 'JURA203B_VIEW', 'FORMFIELD' )
oView:SetDescription( STR0003 ) //"Time Sheet da Pré-Fatura"
oMarkUp:SetFieldMark( 'NX0_OK' )
Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados de Time Sheet da Pré-Fatura

@author Ernani Forastieri
@since 15/12/09
@version 1.0

@obs NX0MASTER - Dados de Pré-Fatura

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStruct    := FWFormStruct( 1, 'NX0' )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( 'JURA203B', /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( 'NX0MASTER', NIL, oStruct, /*Pre-Validacao*/, /*Pos-Validacao*/ )
oModel:SetDescription( STR0004 ) //"Modelo de Dados de Time Sheet Pré-Fatura"
oModel:GetModel( 'NX0MASTER' ):SetDescription( STR0005 ) //"Dados de Time Sheet da Pré-Fatura"
oModel:SetOnlyView()

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} JA203BASS
Inclui as pré-faturas selecionadas na fila de impressão de Faturas

@author David G. Fernandes
@since 22/02/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA203BASS( oBRW, lAutomato, cAutoMarca )
Local lRet      := .T.
Local aArea     := GetArea()
Local lInvert   := Iif(!lAutomato, oBRW:IsInvert(), .F.)
Local cMarca    := Iif(!lAutomato, oBRW:Mark()    , cAutoMarca)
Local cCmd      := ''
Local cCmd2     := ''
Local cQryRes   := GetNextAlias()
Local cQryRes2  := GetNextAlias() 
Local aResult := {}
Local cFila 	:= 0
Local nSequen := 1
Local dDtIniTs
Local dDtFimTs
Local dDtIniDp
Local dDtFimDp
Local dDtIniTb
Local dDtFimTb
Local dDtIniFx
Local dDtFimFx

Local dDtIniH
Local dDtFimH
Local dDtIniD
Local dDtFimD
Local dDtIniT
Local dDtFimT

Local aSequen    := {}
Local aCliLojCas := {""}
Local cMemoErr   := ""
Local aTemp 		 := {}
Local aFields		 := {}
Local cFilJ202 	 := ""  
Local aApagar    := {}  
Local nI         := 0
Local a203G      := {}
Local oTmpTable  := nil

Default lAutomato  := .F.
Default cAutoMarca := ""
Default oBRW       := nil

a203G := JURA203G( 'FT', Date(), 'FATEMI'  )

If a203G[2] == .F.
	lRet := .F.
EndIf

If lRet

	If IsInCallStack( 'JURA202' ) .OR. lAutomato

		aTemp     := J203Filtro('NX0', , , , , , , lAutomato)
		oTmpTable := aTemp[1]
		TABLANC   := oTmpTable:GetAlias()
		aFields   := aTemp[2]

		If !LockByName( 'JURA203' + __cUserId, .T., .F. )
			ApMsgStop( STR0015 ) //"A rotina de emissão de Faturas/Minutas só pode ser executada uma vez por usuário"
			Return NIL
		EndIf

	EndIf

	(TABLANC)->( dbSetOrder(1) )
	(TABLANC)->( dbgotop() )
	dbSelectArea('NX0')
	
	IF IsInCallStack( 'JURA202' ) // Para gerar minuta de pré-fatura o filtro deve ser mesmo do browser da JURA202.
		cFilJ202 := oBRW:FWFilter():GetExprADVPL()
		
		If !Empty(cFilJ202)
			(TABLANC)->( dbClearFilter() )
			(TABLANC)->( dbSetFilter( &( ' { || ' + AllTrim( cFilJ202 ) + ' } ' ), cFilJ202 ) )
		EndIf
	EndIf
	
	(TABLANC)->( dbGoTop() )
	While !(TABLANC)->( EOF() )                             	
		If (TABLANC)->NX0_OK == Iif(!lInvert, cMarca, Space(TamSX3("NX0_OK")[1]))
			aAdd(aSequen, (TABLANC)->NX0_COD)
		EndIf
		
		(TABLANC)->( dbSkip() )
	EndDo
	
	If !Empty(aSequen)

		cCmd := " SELECT NX0.NX0_COD,    NX0.NX0_CCLIEN, NX0.NX0_CLOJA,  NX0.NX0_CCONTR, NX0.NX0_CJCONT,  " + CRLF
		cCmd += "        NX0.NX0_CODEXI, NX0.NX0_FATADC, NX0.NX0_VLFATH, NX0.NX0_VTS,    NX0.NX0_VDESCT,  " + CRLF
		cCmd += "        NX0.NX0_VLFATD, NX0.NX0_CESCR,  NX0.NX0_CMOEDA, NX0.NX0_TS,     NX0.NX0_DESP,    " + CRLF
		cCmd += "        NX0.NX0_LANTAB, NX0.NX0_FIXO ,  NX0.NX0_VLFATH, NX0.NX0_VLFATD, NX0.R_E_C_N_O_ as NX0RECNO, " + CRLF
		cCmd += "        NX0.NX0_DINITS, NX0.NX0_DFIMTS, NX0.NX0_DINIDP, NX0.NX0_DFIMDP,                   " + CRLF
		cCmd += "        NX0.NX0_DINITB, NX0.NX0_DFIMTB, NX0.NX0_DINIFX, NX0.NX0_DFIMFX, NX0.NX0_CGRUPO,   " + CRLF
		cCmd += "        NX0.NX0_ACRESH, NX0.NX0_PACREH, NX0.NX0_CFTADC " + CRLF
		cCmd += "   FROM "+ RetSqlName( 'NX0' ) + " NX0 " + CRLF
		cCmd += "  WHERE NX0.NX0_FILIAL = '" + xFilial("NX0") + "' " + CRLF
		//cCmd += "    AND NX0.NX0_OK     = '" + cMarca + "' "
		cCmd += "    AND NX0.NX0_COD IN ('" + AtoC(aSequen, "', '") + "') " + CRLF
		If IsInCallStack( 'JURA202' )
		    cCmd += "    AND NX0.NX0_SITUAC  in ( '5', '9' )"  + CRLF // Emitir Minuta / Minuta Sócio
		Else
		    cCmd += "    AND NX0.NX0_SITUAC  IN ( '4' ,  '6' ) "  + CRLF // Emitir Fatura / Minuta Emitida
		EndIf  
		cCmd += "    AND NX0.D_E_L_E_T_ = ' '"	
		cCmd += "    AND NOT EXISTS (SELECT NX5.NX5_CPREFT " + CRLF
		cCmd += "                    FROM "+ RetSqlName( 'NX5' ) + " NX5 " + CRLF
		cCmd += "                    WHERE NX5.D_E_L_E_T_ = ' ' " + CRLF
		cCmd += "                      AND NX5.NX5_FILIAL  = '" + xFilial("NX5") + "' " + CRLF
		cCmd += "                      AND NX5.NX5_CPREFT  = NX0.NX0_COD " + CRLF
		/*Condição retirada, pois o Sistema estava permitindo enviar a mesma Pre-Fatura para Fila por Usuarios distintos.
		cCmd += "                      AND NX5.NX5_CODUSR = '"+ __CUSERID  +"' " + CRLF
		*/
		cCmd += "                   ) " + CRLF
	
		cCmd := ChangeQuery(cCmd, .F.)	
	
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd),cQryRes,.T.,.T.)		
		(cQryRes)->(dbgoTop())
		
		If (cQryRes)->( Eof() )
			APMsgInfo( STR0014 ) // "A(s) Pré-Fatura(s) selecionada(s) já foi(ram) enviada(s) para Fila por outro Usuário, verifique!"
		EndIf
	
		While !(cQryRes)->(EOF())
			If JA203VLDIN( (cQryRes)->NX0_CCONTR, (cQryRes)->NX0_COD, 'PF', cMarca, lAutomato )
	
				BEGIN TRANSACTION
					cCmd2 := " SELECT NX5.NX5_COD, NX5.R_E_C_N_O_  NX5RECNO" + CRLF
					cCmd2 += "   FROM "+ RetSqlName( 'NX5' ) + " NX5" + CRLF
					cCmd2 += "  WHERE NX5.D_E_L_E_T_ = ' '" + CRLF
					cCmd2 += "    AND NX5.NX5_FILIAL = '" + xFilial("NX5") + "'" + CRLF
					cCmd2 += "    AND NX5.NX5_CODUSR <> '"+ __CUSERID +"'" + CRLF
					cCmd2 += "    AND NX5.NX5_CPREFT  =  '" + (cQryRes)->NX0_COD + "'" + CRLF
					
					cCmd2 := ChangeQuery(cCmd2, .F.)	
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)		
					(cQryRes2)->(dbgoTop())
	
					While !(cQryRes2)->(EOF())
					
						NX6->( dbGoTop() )
						While NX6->( dbSeek( xFilial('NX6')+ (cQryRes2)->NX5_COD ) )
							RecLock("NX6", .F.)
							NX6->(dbdelete())
							NX6->(msUnlock())
							NX6->(DbCommit())
						EndDo
				
						While NX7->( dbSeek( xFilial('NX7')+(cQryRes2)->NX5_COD ) )
							RecLock("NX7", .F.)
							NX7->(dbdelete())
							NX7->(msUnlock())
							NX7->(DbCommit())
						EndDo
				
						NX5->( DBGoTo( (cQryRes2)->NX5RECNO ) )
						RecLock('NX5',.F.)
						NX5->(DbDelete())
						NX5->(MsUnlock())
						NX5->(DbCommit())
	
						(cQryRes2)->(dbSkip())				
						
					EndDo
					(cQryRes2)->( dbCloseArea() )			
	                /*
					dDtIniTs := IIf( Empty( (cQryRes)->NX0_DINITS ), stod('19000101') , sTod( (cQryRes)->NX0_DINITS ) )
					dDtFimTs := IIf( Empty( (cQryRes)->NX0_DFIMTS ), MsDate()         , sTod( (cQryRes)->NX0_DFIMTS ) )
					dDtIniDp := IIf( Empty( (cQryRes)->NX0_DINIDP ), stod('19000101') , sTod( (cQryRes)->NX0_DINIDP ) )
					dDtFimDp := IIf( Empty( (cQryRes)->NX0_DFIMDP ), MsDate()         , sTod( (cQryRes)->NX0_DFIMDP ) )
					dDtIniTb := IIf( Empty( (cQryRes)->NX0_DINITB ), stod('19000101') , sTod( (cQryRes)->NX0_DINITB ) )
					dDtFimTb := IIf( Empty( (cQryRes)->NX0_DFIMTB ), MsDate()         , sTod( (cQryRes)->NX0_DFIMTB ) )
					dDtIniFx := IIf( Empty( (cQryRes)->NX0_DINIFX ), stod('19000101') , sTod( (cQryRes)->NX0_DINIFX ) )
					dDtFimFx := IIf( Empty( (cQryRes)->NX0_DFIMFX ), MsDate()         , sTod( (cQryRes)->NX0_DFIMFX ) )
	                */
					dDtIniH := IIf( (cQryRes)->NX0_FIXO == "1", sTod( (cQryRes)->NX0_DINIFX ) , sTod( (cQryRes)->NX0_DINITS ) )
					dDtFimH := IIf( (cQryRes)->NX0_FIXO == "1", sTod( (cQryRes)->NX0_DFIMFX ) , sTod( (cQryRes)->NX0_DFIMTS ) )
					dDtIniD := sTod( (cQryRes)->NX0_DINIDP )
					dDtFimD := sTod( (cQryRes)->NX0_DFIMDP )
					dDtIniT := sTod( (cQryRes)->NX0_DINITB )
					dDtFimT := sTod( (cQryRes)->NX0_DFIMTB )
	
					//NUE->( dbgoto( (cQryRes)->NUERECNO  ) )
					RecLock("NX5", .T.)
					cFila := JurGetNum('NX5', 'NX5_COD')
					NX5->NX5_FILIAL := xFilial('NX5')
					NX5->NX5_COD    := cFila
					NX5->NX5_CPREFT := (cQryRes)->NX0_COD 
					NX5->NX5_CFIXO  := ''
					NX5->NX5_CFATAD := (cQryRes)->NX0_CFTADC
					//NX5->NX5_CEXITO := ''			
					NX5->NX5_CCLIEN := (cQryRes)->NX0_CCLIEN 
					NX5->NX5_CLOJA  := (cQryRes)->NX0_CLOJA 
					NX5->NX5_CCONTR := (cQryRes)->NX0_CCONTR
					NX5->NX5_CJCONT := (cQryRes)->NX0_CJCONT 
					NX5->NX5_NPARC  := '0'
					NX5->NX5_DESCH  := (cQryRes)->NX0_VDESCT
					NX5->NX5_PDESCH := 0
					NX5->NX5_ACRESH := (cQryRes)->NX0_ACRESH
					NX5->NX5_PACREH := (cQryRes)->NX0_PACREH 
					NX5->NX5_CODUSR := __CUSERID
					//NX5->NX5_EXITO  := (cQryRes)->NX0_CODEXI 
					NX5->NX5_FATADC := (cQryRes)->NX0_FATADC 
					NX5->NX5_VLFIXH := 0 //(cQryRes)->NX0_VLFATH
					NX5->NX5_VLFIXD := 0 //(cQryRes)->NX0_VLFATD 
					NX5->NX5_CESCR  := (cQryRes)->NX0_CESCR
					NX5->NX5_CMOEFT := (cQryRes)->NX0_CMOEDA
					NX5->NX5_DTLRES := ctod ('  /  /  ')
					NX5->NX5_VLADIA := 0
					NX5->NX5_CALDIS := '1'
					NX5->NX5_TS     := (cQryRes)->NX0_TS 
					NX5->NX5_DES    := (cQryRes)->NX0_DESP 
					NX5->NX5_TAB    := (cQryRes)->NX0_LANTAB 
					NX5->NX5_FIXO   := (cQryRes)->NX0_FIXO 
					NX5->NX5_DREFIH := dDtIniH
					NX5->NX5_DREFFH := dDtFimH
					NX5->NX5_DREFID := dDtIniD
					NX5->NX5_DREFFD := dDtFimD
					NX5->NX5_DREFIT := dDtIniT
					NX5->NX5_DREFFT := dDtFimT
					NX5->NX5_TEXFAT := ' '
					NX5->NX5_QVIAC  := SuperGetMv('MV_JVIASCA',,1)
					NX5->NX5_QVIAB  := SuperGetMv('MV_JVIASBO',,1)
					NX5->NX5_QVIAR  := SuperGetMv('MV_JVIASRE',,1)
					NX5->NX5_VLFATH := (cQryRes)->NX0_VLFATH
					NX5->NX5_VLFATD := (cQryRes)->NX0_VLFATD 
					NX5->NX5_CGRPCL	:= (cQryRes)->NX0_CGRUPO
					NX5->(MsUnlock())
					NX5->(DbCommit()) 
					
					aAdd(aApagar, (cQryRes)->NX0_COD)
	
					cCmd2 := " SELECT NX1.NX1_CPREFT, NX1.NX1_CCLIEN, NX1.NX1_CLOJA, NX1.NX1_CLOJA, NX1.NX1_CCASO, "
					cCmd2 += "        NX1_CCONTR                                     "
					cCmd2 += "   FROM "+ RetSqlName( 'NX1' ) + " NX1                 "
					cCmd2 += "  WHERE NX1.D_E_L_E_T_ = ' '                            "
					cCmd2 += "    AND NX1.NX1_FILIAL = '" + xFilial("NUT") + "'      "
					cCmd2 += "    AND NX1.NX1_CPREFT = '" + (cQryRes)->NX0_COD + "'  "
	
					cCmd2 := ChangeQuery(cCmd2, .F.)	
					dbUseArea(.T.,"TOPCONN",TcGenQry(,,cCmd2),cQryRes2,.T.,.T.)		
					(cQryRes2)->(dbgoTop())
	
					While !(cQryRes2)->(EOF())
						IF !JurIN((cQryRes2)->NX1_CCLIEN+(cQryRes2)->NX1_CLOJA+(cQryRes2)->NX1_CCASO, aCliLojCas)
							RecLock("NX7", .T.)
							NX7->NX7_CFILA  := cFila
							NX7->NX7_CCLIEN := (cQryRes2)->NX1_CCLIEN
							NX7->NX7_CLOJA  := (cQryRes2)->NX1_CLOJA
							NX7->NX7_CCASO  := (cQryRes2)->NX1_CCASO
							NX7->(MsUnlock())
							NX7->(DbCommit())
							
							aAdd(aCliLojCas, (cQryRes2)->NX1_CCLIEN+(cQryRes2)->NX1_CLOJA+(cQryRes2)->NX1_CCASO)
						EndIf
						(cQryRes2)->(dbSkip())
					EndDo
					(cQryRes2)->( dbCloseArea() )	
	
					//Inclui na fila as cotações usadas na Pré-fatura 
					JA203COTPF( (cQryRes)->NX0_COD , cFila )
	
	        //Inclui a cotação de pagadores que foram inclusos pós emissão da Pré-Fatura
	       	aResult := JA203COTPG( (cQryRes)->NX0_COD )
	                                
					If !Empty(aResult)
						JA203INNX6(cFila, aResult, "1")
					EndIf
	
					aResult := J203BNXG( cFila, (cQryRes)->NX0_COD )
	
					If !aResult[1]
				   		cMemoErr += aResult[2]
				   		DisarmTransaction()
				   		Break
					EndIf                
	
				END TRANSACTION
			    
			 	MSUnlockAll()
			 	nSequen++	
			Else
				aSequen[nSequen] := ''		
			EndIf //validação
			
			IF IsInCallStack( 'JURA202' )
		
				//Limpa a Flag de Marcação
				NX0->( DBGoto( (cQryRes)->NX0RECNO ) )
				RecLock( 'NX0', .F. )
				NX0->NX0_OK := Iif(lInvert, cMarca, Space(TamSX3("NX0_OK")[1])) // Limpa flag de marcacao
				NX0->(MsUnlock())
				NX0->(DbCommit())
			
			EndIf
	
			(cQryRes)->(dbSkip())
			
			While GetSX8Len() > 0 
				ConfirmSX8()
			EndDo
		EndDo
		(cQryRes)->( dbCloseArea() )
		//EndIf
		
		If !Empty(cMemoErr)
			JurErrLog(cMemoErr,STR0012) //"Erro ao enviar para a Fila de Emissão"
		EndIf
	
		For nI := 1 to len(aApagar)
			(TABLANC)->( dbGoTop() )
			If (TABLANC)->( dbSeek(xFilial(TABLANC)+ aApagar[nI] ) ) .And. (TABLANC)->NX0_OK == Iif(!lInvert, cMarca, Space(TamSX3("NX0_OK")[1]))
				RecLock( TABLANC, .F. )
				(TABLANC)->( dbDelete() )
				(TABLANC)->(MsUnLock())
			EndIf	
		Next nI
	Else
		JurErrLog(STR0016,STR0012) //"Nenhuma Pré-fatura enviada para a fila de emissão." "Erro ao enviar para a Fila de Emissão" 
	EndIf

	IF IsInCallStack( 'JURA202' )
		oBRW:AddFilter(  STR0013,"!(NX0_COD $ '" +AtoC(aSequen, " | ")+ "')",.F.     ,.T.      ,      ,          ,          ,__CUSERID)
		
		UnlockByName( 'JURA203' + __cUserId, .T., .F. )
	EndIf
EndIf

	If(!lAutomato)
		oBRW:Refresh( .T. )
		oBRW:GoTop()
	EndIf
	RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} J203BNXG
Função utilizada para inserir os percentuais para os clientes de divisão da Pré-Fatura

@author Felipe Bonvicini Conti    
@since 31/03/10

@Alterado por Jacques Alves Xavier
@Date 03/08/2011
Alteração para inserir na fila de impressão os pagadores da pre-fatura

@version 1.0
/*/
//-------------------------------------------------------------------
Static Function J203BNXG(cFila, cCodPre)
Local aArea 	:= GetArea()
Local aRet		:= {.T.,'J203BNXG'} 
Local cSQL  	:= ""
Local aNXG  	:= {}   
Local nQtd  	:= 0  
Local nI    	:= 0
Local dDtVenc   := CToD( '  /  /  ' )
Local cCndPgInt := SuperGetMv('MV_JCPGINT')    
Local cCndPgNac := SuperGetMv('MV_JCPGNAC')
Local cMoedaNac := SuperGetMv('MV_JMOENAC',,01)
Local cParam  	:= ""
Local cCondVld 	:= ""

cSQL := " SELECT NXG.R_E_C_N_O_ NXGRECNO, NXG.NXG_CCDPGT, NXG.NXG_CMOE "
cSQL += "   FROM " +RetSqlName( 'NXG' )+ " NXG "
cSQL += "		WHERE NXG.D_E_L_E_T_ = ' ' "
cSQL += "    	AND NXG.NXG_FILIAL = '"+ xFilial("NXG") +"' "
cSQL += "		AND NXG.NXG_CPREFT = '"+ cCodPre  +"'   "
   
aNXG := JurSQL(cSQL, {"NXGRECNO","NXG_CCDPGT","NXG_CMOE"})	
  
nQtd := Len(aNXG)

For nI := 1 To nQtd
    
	If Empty(aNXG[nI][2])
		If aNXG[nI][3] == cMoedaNac
			aNXG[nI][2] := cCndPgNac
			cParam		:= 'MV_JCPGNAC'
		Else
			aNXG[nI][2] := cCndPgInt
			cParam		:= 'MV_JCPGINT'
		EndIf	
	    
		cCondVld := JurGetDados("SE4",1,Xfilial("SE4")+aNXG[nI][2],"E4_CODIGO") 		
    
    	If Empty(cCondVld)
       		aRet := {.F., STR0011 + cCodPre +CRLF +;          //### "Pré-fatura: "
       		       		  STR0009 + cParam + STR0010 +CRLF +; //### "A condição de pagamento usada no parametro "+ cParam + ### " não é válida!" 
       		       		  Replicate('-',60) + CRLF } 
        	Exit
       	EndIf
	EndIf
	
	If aRet[1]	
		dDtVenc := J203VENCLI(aNXG[nI][2], aNXG[nI][3])
	
		NXG->( DBGoto( aNXG[nI][1] ) )
		RecLock( 'NXG', .F. )
		NXG->NXG_FILA 	:= cFila
		NXG->NXG_DTVENC := dDtVenc
		NXG->NXG_CCDPGT := aNXG[nI][2]
	
		NXG->(MsUnlock())
		NXG->(DbCommit())
    EndIf

Next nI

While GetSX8Len()>0
	ConfirmSX8()
EndDo
	
NXG->(dbcloseArea())
RestArea(aArea)

Return aRet