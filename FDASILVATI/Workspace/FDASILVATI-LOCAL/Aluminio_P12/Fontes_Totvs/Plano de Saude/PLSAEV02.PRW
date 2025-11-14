#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOPCONN.CH"   
#INCLUDE "TBICONN.CH" 
#INCLUDE "PLSAEV02.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadastro de Reajuste RDA   		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLSAEV02()
Local oBrowse
Private aRotina   := MenuDef()
Private cCodTab   := ""

Private cTipArq 	:= "*.HTML|*.htm|*.html|*.HTM" //"*.html|*.HTM" //
Private cRetDArq	:= ""

If ! ( PLSALIASEX("BO3") )
   MsgInfo(STR0030) //"Para executar esta rotina é necessário executar o UPDPLS1D." 
Else

oBrowse := FWmBrowse():New()
oBrowse:SetAlias( 'BO3' )
oBrowse:SetDescription( STR0001 ) //"Reajuste RDA"
oBrowse:Activate()
EndIf

Return( NIL )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Menu da Rotina				  		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MenuDef()
Private aRotina := {}

aAdd( aRotina, { STR0002 ,	'PesqBrw'         , 0, 1, 0, .T. } ) //'Pesquisar'
aAdd( aRotina, { STR0003 ,	'VIEWDEF.PLSAEV02', 0, 2, 0, NIL } ) //'Visualizar'
aAdd( aRotina, { STR0004 ,	'VIEWDEF.PLSAEV02', 0, 3, 0, NIL } ) //'Incluir'
aAdd( aRotina, { STR0005 ,	'VIEWDEF.PLSAEV02', 0, 4, 0, NIL } ) //'Alterar'
aAdd( aRotina, { STR0006 ,	'VIEWDEF.PLSAEV02', 0, 5, 0, NIL } ) //'Excluir'
aAdd( aRotina, { STR0007 ,	'VIEWDEF.PLSAEV02', 0, 8, 0, NIL } ) //'Imprimir'
aAdd( aRotina, { STR0009 ,	'PLSREARDA()'		 , 0, 9, 0, NIL } ) //'Aplicar Reajuste'
aAdd( aRotina, { STR0010 ,	'PLSNOTREA(BO3_CODIGO)'		 , 0, 9, 0, NIL } ) //'Notificação'
	
Return aRotina

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funçao ModelDef				 		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados

Local oStruBO3 := FWFormStruct( 1, 'BO3', , )
Local oStruBO4 := FWFormStruct( 1, 'BO4', , )

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New( STR0001, /*bPreValidacao*/, { |oModel| PLSVLDRDA( oModel ) }, /*bCommit*/, /*bCancel*/ ) //"Reajuste RDA" 

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'BO3MASTER', NIL, oStruBO3 )

// Adiciona ao modelo uma estrutura de formulário de edição por grid
oModel:AddGrid( 'BO4DETAIL', 'BO3MASTER', oStruBO4, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

// Faz relaciomaneto entre os compomentes do model
oModel:SetRelation( 'BO4DETAIL', { { 'BO4_FILIAL', 'xFilial( "BO4" ) ' } , { 'BO4_CODIGO', 'BO3_CODIGO' } } ,  BO4->( IndexKey( 1 ) ) )

// Adiciona a descricao do Componente do Modelo de Dados
oModel:GetModel( 'BO3MASTER' ):SetDescription( STR0001 ) //"Reajuste RDA"

// Adiciona a descricao do Modelo de Dados
oModel:SetDescription( STR0001 ) //"Reajuste RDA"

//Valida se existem codigos duplicados no aCols
oModel:GetModel('BO4DETAIL'):SetOptional( .T. ) //para nao obrigada incluir informações no grid

Return oModel

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funçao ViewDef				  		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ViewDef()  

// Cria a estrutura a ser usada na View
Local oModel   := FWLoadModel( 'PLSAEV02' )
Local oStruBO3 := FWFormStruct( 2, 'BO3' ) 
Local oStruBO4 := FWFormStruct( 2, 'BO4',  )
Local oView    := FWFormView():New()

// Define qual o Modelo de dados será utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField( 'VIEW_BO3' , oStruBO3, 'BO3MASTER'   )     

//Adiciona no nosso View um controle do tipo FormGrid(antiga newgetdados)
oView:AddGrid(  'VIEW_BO4' , oStruBO4, 'BO4DETAIL'   )

// Criar "box" horizontal para receber algum elemento da view
oView:CreateHorizontalBox( 'GERAL', 50 )
oView:CreateHorizontalBox( 'GRID', 50 )

// Relaciona o ID da View com o "box" para exibicao
oView:SetOwnerView( 'VIEW_BO3' , 'GERAL'  )
oView:SetOwnerView( 'VIEW_BO4' , 'GRID'  )

oView:EnableTitleView( 'VIEW_BO4' )

// Define campos que terao Auto Incremento
oView:AddIncrementField( 'VIEW_BO4', 'BO4_ITEM' )   

Return oView  

*/
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funçao para buscar os registros que serão reajustados.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLSREARDA()

Local cSQL    	:= ""
Local cReaRda	:= ""
Local cCodRea	:= BO3->BO3_CODIGO
Local lRea		:= .F.
Local lAplicado := .F.
Local lIndice 	:= .F.
Local cCodigo	:= ""
Local cChvBBI	:= ""
Local cChvBCK	:= ""
Local cChvBPI	:= ""   
Local cChvBC0	:= ""
Local cChvBE9	:= ""   
Local cTabPro	:= ""   
Local lReaBC0	:= .F.     
Local lReaBE9	:= .F.  
Local lReaBBI 	:= .F.  
Local lReaBCK 	:= .F.
Local lReaBPI 	:= .F.
Local aArea 	:= GetArea() 
Local aAreaBBI	:= BBI->(GetArea())
Local aAreaBCK	:= BCK->(GetArea())
Local aAreaBPI	:= BPI->(GetArea())
Local aAreaBC0	:= BC0->(GetArea())
Local aAreaBE9	:= BE9->(GetArea())

cSQL := " SELECT BAU_CODIGO, BO3_VLRUS, BO3_BANDA, BO3_UCO, BO3_FILME, BO3_PERCUS, BO3_PERBAN, "
cSQL += " BO3_CODESP, BO3_PERUCO, BO3_PERFIL, BO3_CODIGO, BO3_PLANO, BO3_VIGNOV, BO3_CODLOC, "
cSQL += " BO4_TABINI, BO4_TABFIN, BO4_PROCIN, BO4_PROCFI, BO4_INDREA, BO4_PERCEN "
cSQL += " FROM " + RetSQLName("BAU")+" BAU "
	
cSQL += " INNER JOIN "+RetSQLName("BO3")+" BO3 "
cSQL += " ON BO3_FILIAL  = '"+xFilial("BO3")+"' "
cSQL += " AND BAU_CODIGO >= BO3_RDADE"
cSQL += " AND BAU_CODIGO <= BO3_RDAATE"
cSQL += " AND BAU_MESREA = BO3_MESREA"
cSQL += " AND BAU_TIPPRE = BO3_TIPPRE"
cSQL += " AND BAU_GRPPAG = BO3_GRUPAG"
cSQL += " AND BO3_DTAPLI = '' "
cSQL += " AND BO3.D_E_L_E_T_ <> '*' "
	
cSQL += " LEFT JOIN "+RetSQLName("BO4")+" BO4 "
cSQL += " ON BO4_FILIAL  = '"+xFilial("BO4")+"' "
cSQL += " AND BO3_CODIGO = BO4_CODIGO "
cSQL += " AND BO4.D_E_L_E_T_ <> '*' "
	
cSQL += " WHERE BAU_FILIAL = '" + xFilial("BAU") +"' "
cSQL += " AND BO3_CODIGO = '" + cCodRea +"' "
cSQL += " AND BAU.D_E_L_E_T_ <> '*' "

If Select("PLSBAU") > 0
	PLSBAU->(DbCloseArea())
EndIf
	
PLSQuery(cSQL,"PLSBAU")
	
While !PLSBAU->(EOF())
	dbselectArea("BBI")
	BBI->(dbSetOrder(1))//BBI_FILIAL, BBI_CODIGO, BBI_CODINT, BBI_CODLOC, BBI_CODESP, BBI_CODPRO, BBI_VERSAO
	If BBI->(DbSeek(xFilial("BBI")+AllTrim(PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3)+PLSBAU->BO3_PLANO)))
		While !BBI->(EOF()) .And. xFilial("BBI")+PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3)+PLSBAU->BO3_PLANO ==;
			BBI->BBI_FILIAL+BBI->BBI_CODIGO+BBI->BBI_CODINT+BBI->BBI_CODLOC+BBI->BBI_CODESP+BBI->BBI_CODPRO   
			If BBI->BBI_VIGATE == CTOD("") .And. (cChvBBI <> PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3)+PLSBAU->BO3_PLANO .Or.;
				!lReaBBI)
				
				// encerrando vigencia
				RecLock("BBI",.F.)
				BBI->BBI_VIGATE := dDataBase -1
				MsUnLock()
				
				cCodigo := BBI->BBI_CODIGO
				cCodPro := BBI->BBI_CODPRO
				cAtivo  := BBI->BBI_ATIVO
				nUsRect := BBI->BBI_USRECT
				cBloPag := BBI->BBI_BLOPAG
				cCodTab := BBI->BBI_CODTAB
				cCodInt := BBI->BBI_CODINT
				cCodLoc := BBI->BBI_CODLOC
				cCodEsp := BBI->BBI_CODESP
				cCodSub := BBI->BBI_CODSUB
				cVersao := BBI->BBI_VERSAO
				cCodGru := BBI->BBI_CODGRU
				cGuiMed := BBI->BBI_GUIMED
				nValCh  := BBI->BBI_VALCH
				nBanda  := BBI->BBI_BANDA
				nUco    := BBI->BBI_UCO
				nRec	:= BBI->(RECNO())
				
				//calculo do reajuste RDA X Local Atend X Especialidade X Planos
				RecLock("BBI",.T.)
				BBI->BBI_FILIAL := xFilial("BBI")
				BBI->BBI_CODIGO := cCodigo
				BBI->BBI_CODPRO := cCodPro
				BBI->BBI_ATIVO  := cAtivo
				BBI->BBI_USRECT := nUsRect
				BBI->BBI_BLOPAG := cBloPag
				BBI->BBI_CODTAB := cCodTab
				BBI->BBI_CODINT := cCodInt
				BBI->BBI_CODLOC := cCodLoc
				BBI->BBI_CODESP := cCodEsp
				BBI->BBI_CODSUB := cCodSub
				BBI->BBI_VERSAO := cVersao
				BBI->BBI_VIGDE  := dDataBase
				BBI->BBI_CODGRU := cCodGru
				BBI->BBI_GUIMED := cGuiMed
				BBI->BBI_REARDA := PLSBAU->BO3_CODIGO
				BBI->BBI_REGANT := nRec
				
				BBI->BBI_VALCH := Iif (!Empty(PLSBAU->BO3_VLRUS),PLSBAU->BO3_VLRUS + nValCh,  nValCh + (nValCh * PLSBAU->BO3_PERCUS / 100))
				BBI->BBI_BANDA := Iif (!Empty(PLSBAU->BO3_BANDA),PLSBAU->BO3_BANDA + nBanda,  nBanda + (nBanda * PLSBAU->BO3_PERBAN / 100))
				BBI->BBI_UCO   := Iif (!Empty(PLSBAU->BO3_UCO),  PLSBAU->BO3_UCO + nUco,    nUco + (nUco * PLSBAU->BO3_PERUCO / 100))
				MsUnLock()
				lReaBBI := .T.
				lRea := .T.
			Endif
			
			cChvBBI := PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3)+PLSBAU->BO3_PLANO
			
			dbSelectArea("BAU")
			BAU->(dbSetOrder(1))//BAU_FILIAL, BAU_CODIGO
	   		If BAU->(DbSeek(xFilial("BAU")+PLSBAU->BAU_CODIGO))
				RecLock("BAU",.F.)    
			    BAU->BAU_CODREA := PLSBAU->BO3_CODIGO
				MsUnLock()
	  		EndIf 
			
			BBI->(dbSkip())
		EndDo
	EndIf
	
	RestArea(aAreaBBI)
	
	dbselectArea("BCK")
	BCK->(dbSetOrder(1))//BCK_FILIAL, BCK_CODIGO, BCK_CODINT, BCK_CODLOC, BCK_CODUNI
	If BCK->(DbSeek(xFilial("BCK")+AllTrim(PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC)))
		While !BCK->(EOF()) .And. xFilial("BCK")+PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC ==;
			BCK->BCK_FILIAL+BCK->BCK_CODIGO+BCK->BCK_CODINT+BCK->BCK_CODLOC
			If BCK->BCK_VIGFIN == CTOD("") .And. (cChvBCK <> PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC .Or. !lReaBCK)

				// encerrando vigencia
				RecLock("BCK",.F.)
				BCK->BCK_VIGFIN := dDataBase -1
				MsUnLock()
				
				cCodigo := BCK->BCK_CODIGO
				cCodUni := BCK->BCK_CODUNI
				nDescon := BCK->BCK_DESCON
				cCodInt := BCK->BCK_CODINT
				cCodLoc := BCK->BCK_CODLOC
				nValUs  := BCK->BCK_US
				nRec    := BCK->(RECNO())
				
				//calculo do reajuste RDA X Local Atend X U.S por Unidade Ref US
				RecLock("BCK",.T.)
				BCK->BCK_FILIAL := xFilial("BCK")
				BCK->BCK_CODIGO := cCodigo
				BCK->BCK_CODUNI := cCodUni
				BCK->BCK_DESCON := nDescon
				BCK->BCK_VIGINI := dDataBase
				BCK->BCK_CODINT := cCodInt
				BCK->BCK_CODLOC := cCodLoc
				BCK->BCK_REARDA := PLSBAU->BO3_CODIGO
				BCK->BCK_REGANT := nRec
				
				BCK->BCK_US := Iif (!Empty(PLSBAU->BO3_VLRUS),PLSBAU->BO3_VLRUS + nValUs,  nValUs + (nValUs * PLSBAU->BO3_PERCUS / 100))
				MsUnLock()
				lReaBCK := .T.
				lRea := .T.
			Endif
			
			cChvBCK := PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC
			
			dbSelectArea("BAU")
			BAU->(dbSetOrder(1))//BAU_FILIAL, BAU_CODIGO
	   		If BAU->(DbSeek(xFilial("BAU")+PLSBAU->BAU_CODIGO))
				RecLock("BAU",.F.)    
			    BAU->BAU_CODREA := PLSBAU->BO3_CODIGO
				MsUnLock()
	  		EndIf 
			BCK->(dbSkip())
		EndDo
	EndIf
	RestArea(aAreaBCK)
	
	dbSelectArea("BPI")
	BPI->(dbSetOrder(1))//BPI_FILIAL, BPI_CODIGO, BPI_CODINT, BPI_CODLOC, BPI_SEQFIL, BPI_VIGDE, BPI_VIGATE
	If BPI->(DbSeek(xFilial("BPI")+AllTrim(PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC)))
		While !BPI->(EOF()) .And. xFilial("BPI")+PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC ==;
			BPI->BPI_FILIAL+BPI->BPI_CODIGO+BPI->BPI_CODINT+BPI->BPI_CODLOC
			If BPI->BPI_VIGATE == CTOD("") .And. (cChvBPI <> PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC .Or. !lReaBPI)

				// encerrando vigencia
				RecLock("BPI",.F.)
				BPI->BPI_VIGATE := dDataBase -1
				MsUnLock()
				
				cCodigo := BPI->BPI_CODIGO
				//cSeqFil := BPI->BPI_SEQFIL
				cCodInt := BPI->BPI_CODINT
				cCodLoc := BPI->BPI_CODLOC
				cSeqRel := BPI->BPI_SEQREL
				nVlrFil := BPI->BPI_VLRFIL
				nRec	 := BPI->(RECNO())
				
				//calculo do reajuste RDA X Local Atend. X Filme
				RecLock("BPI",.T.)
				BPI->BPI_FILIAL := xFilial("BPI")
				BPI->BPI_CODIGO := cCodigo
				BPI->BPI_SEQFIL := GETSXENUM('BPI','BPI_SEQFIL',, 1)
				BPI->BPI_VIGDE  := dDataBase
				BPI->BPI_CODINT := cCodInt
				BPI->BPI_CODLOC := cCodLoc
				BPI->BPI_SEQREL := cSeqRel
				BPI->BPI_REARDA := PLSBAU->BO3_CODIGO
				BPI->BPI_REGANT := nRec
				
				BPI->BPI_VLRFIL   := Iif (!Empty(PLSBAU->BO3_FILME), PLSBAU->BO3_FILME + nVlrFil, nVlrFil + (nVlrFil * PLSBAU->BO3_PERFIL / 100))
				MsUnLock()
				lReaBPI := .T.
				lRea := .T.
			Endif
			
			cChvBPI := PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC
			dbSelectArea("BAU")
			BAU->(dbSetOrder(1))//BAU_FILIAL, BAU_CODIGO
	   		If BAU->(DbSeek(xFilial("BAU")+PLSBAU->BAU_CODIGO))
				RecLock("BAU",.F.)    
			    BAU->BAU_CODREA := PLSBAU->BO3_CODIGO
				MsUnLock()
	  		EndIf 
	  		
			BPI->(dbSkip())
		EndDo
	EndIf
	RestArea(aAreaBPI)	
	PLSBAU->(dbSkip())
EndDo  

cChvBBI := ""   
cChvBCK := "" 
cChvBPI := ""   
lReaBBI := .F.  
lReaBCK := .F.
lReaBPI := .F.


PLSBAU->(dbGoTop())
While !PLSBAU->(EOF())
	dbSelectArea("BC0")
	BC0->(dbSetOrder(1))//BC0_FILIAL, BC0_CODIGO, BC0_CODINT, BC0_CODLOC, BC0_CODESP, BC0_CODTAB, BC0_CODOPC
	
	If BC0->(DbSeek(xFilial("BC0")+AllTrim(PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3))))
		While !BC0->(EOF()) .And. xFilial("BC0")+PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3) ==;
			BC0->(BC0_FILIAL+BC0_CODIGO+BC0_CODINT+BC0_CODLOC+BC0_CODESP)
			If !Empty(PLSBAU->BO4_INDREA)
				nIndice := PLSBUSIND(PLSBAU->BO4_INDREA,SUBSTR(DTOS(PLSBAU->BO3_VIGNOV),1,4),SUBSTR(DTOS(PLSBAU->BO3_VIGNOV),5,2))
				
				If nIndice > 0
					lIndice := .T.
				Else
					lIndice := .F.
				EndIf
			EndIf
			
			If (Empty(PLSBAU->BO4_INDREA) .And. Empty(PLSBAU->BO4_PERCEN)) .Or. (!Empty(PLSBAU->BO4_PERCEN)) .Or.;
				(!Empty(PLSBAU->BO4_INDREA) .And. lIndice .And. nIndice > 0)
				
				If !Empty(PLSBAU->BO4_TABINI) .And.  !Empty(PLSBAU->BO4_TABFIN) .And. !Empty(PLSBAU->BO4_PROCIN) .And. !Empty(PLSBAU->BO4_PROCFI)
					
					If (BC0->BC0_CODPAD >= PLSBAU->BO4_TABINI .And. BC0->BC0_CODPAD <= PLSBAU->BO4_TABFIN) .And.;
						(BC0->BC0_CODOPC >= PLSBAU->BO4_PROCIN .And. BC0->BC0_CODOPC <= PLSBAU->BO4_PROCFI)
						
						If BC0->BC0_VIGATE == CTOD("") .And. (cReaRda <> PLSBAU->BO3_CODIGO .Or.;
							(PLSBAU->BO4_TABINI+PLSBAU->BO4_PROCIN <> BC0->BC0_CODPAD+BC0->BC0_CODOPC .Or.;
							PLSBAU->BO4_TABFIN+PLSBAU->BO4_PROCFI <> BC0->BC0_CODPAD+BC0->BC0_CODOPC).Or.;
							(PLSBAU->BO4_TABINI+PLSBAU->BO4_PROCIN == BC0->BC0_CODPAD+BC0->BC0_CODOPC .And.;
							PLSBAU->BO4_TABFIN+PLSBAU->BO4_PROCFI == BC0->BC0_CODPAD+BC0->BC0_CODOPC))
							
							// encerrando vigencia
							RecLock("BC0",.F.)
							BC0->BC0_VIGATE := dDataBase -1
							MsUnLock()
							
							cCodigo  := BC0->BC0_CODIGO
							cCodInt  := BC0->BC0_CODINT
							cCodLoc  := BC0->BC0_CODLOC
							cCodEsp  := BC0->BC0_CODESP
							cCodSub  := BC0->BC0_CODSUB
							cCodTab  := BC0->BC0_CODTAB
							cCodPad  := BC0->BC0_CODPAD
							cCodOpc  := BC0->BC0_CODOPC
							cNvl     := BC0->BC0_NIVEL
							nValCh   := BC0->BC0_VALCH
							nValRea  := BC0->BC0_VALREA
							cFormula := BC0->BC0_FORMUL
							cExpres  := BC0->BC0_EXPRES
							nPerDes  := BC0->BC0_PERDES
							nPerAcr  := BC0->BC0_PERACR
							cTipo    := BC0->BC0_TIPO
							cNvl01	 := BC0->BC0_CDNV01
							cNvl02 	 := BC0->BC0_CDNV02
							cNvl03 	 := BC0->BC0_CDNV03
							cNvl04	 := BC0->BC0_CDNV04
							nBanda   := BC0->BC0_BANDA
							nUco     := BC0->BC0_UCO
							cCodBlo  := BC0->BC0_CODBLO
							cMotBlo  := BC0->BC0_MOTBLO
							dDatBlo  := BC0->BC0_DATBLO
							cObserv  := BC0->BC0_OBSERV
							nRec	  := BC0->(RECNO())
							
							//calculo do reajuste RDA X Local Atend X Especialidade X Procedimentos Autorizados
							RecLock("BC0",.T.)
							BC0->BC0_FILIAL := xFilial("BC0")
							BC0->BC0_CODIGO := cCodigo
							BC0->BC0_CODINT := cCodInt
							BC0->BC0_CODLOC := cCodLoc
							BC0->BC0_CODESP := cCodEsp
							BC0->BC0_CODSUB := cCodSub
							BC0->BC0_CODTAB := cCodTab
							BC0->BC0_CODPAD := cCodPad
							BC0->BC0_CODOPC := cCodOpc
							BC0->BC0_NIVEL  := cNvl
							BC0->BC0_VALREA := nValRea
							BC0->BC0_FORMUL := cFormula
							BC0->BC0_EXPRES := cExpres
							BC0->BC0_PERDES := nPerDes
							BC0->BC0_PERACR := nPerAcr
							BC0->BC0_TIPO	  := cTipo
							BC0->BC0_CDNV01 := cNvl01
							BC0->BC0_CDNV02 := cNvl02
							BC0->BC0_CDNV03 := cNvl03
							BC0->BC0_CDNV04 := cNvl04
							BC0->BC0_VIGDE  := dDataBase
							BC0->BC0_CODBLO := cCodBlo
							BC0->BC0_MOTBLO := cMotBlo
							BC0->BC0_DATBLO := dDatBlo
							BC0->BC0_OBSERV := cObserv
							BC0->BC0_REARDA := PLSBAU->BO3_CODIGO
							BC0->BC0_REGANT := nRec
							
							If Empty(PLSBAU->BO4_INDREA) .And. Empty(PLSBAU->BO4_PERCEN)
								BC0->BC0_VALCH := Iif (!Empty(PLSBAU->BO3_VLRUS),PLSBAU->BO3_VLRUS + nValCh,  nValCh + (nValCh * PLSBAU->BO3_PERCUS / 100))
								BC0->BC0_BANDA := Iif (!Empty(PLSBAU->BO3_BANDA),PLSBAU->BO3_BANDA + nBanda,  nBanda + (nBanda * PLSBAU->BO3_PERBAN / 100))
								BC0->BC0_UCO   := Iif (!Empty(PLSBAU->BO3_UCO),  PLSBAU->BO3_UCO + nUco,    nUco + (nUco * PLSBAU->BO3_PERUCO / 100))
								
							ElseIf !Empty(PLSBAU->BO4_PERCEN)
								BC0->BC0_VALCH := nValCh + (nValCh * PLSBAU->BO4_PERCEN / 100)
								BC0->BC0_BANDA := nBanda + (nBanda * PLSBAU->BO4_PERCEN / 100)
								BC0->BC0_UCO   := nUco + (nUco * PLSBAU->BO4_PERCEN / 100)
								
							ElseIf !Empty(PLSBAU->BO4_INDREA)
								BC0->BC0_VALCH := nValCh + (nValCh * nIndice / 100)
								BC0->BC0_BANDA := nBanda + (nBanda * nIndice / 100)
								BC0->BC0_UCO   := nUco + (nUco * nIndice / 100)
								
							EndIf
							
							MsUnLock()
							lRea := .T.
						Endif
					Endif 
					
				ElseIf BC0->BC0_VIGATE == CTOD("") .And. (cChvBC0 <> PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3) .Or.;
						!lReaBC0) .Or. cTabPro <> BC0->BC0_CODPAD+BC0->BC0_CODOPC 
					
					// encerrando vigencia
					RecLock("BC0",.F.)
					BC0->BC0_VIGATE := dDataBase -1
					MsUnLock()
					
					cCodigo  := BC0->BC0_CODIGO
					cCodInt  := BC0->BC0_CODINT
					cCodLoc  := BC0->BC0_CODLOC
					cCodEsp  := BC0->BC0_CODESP
					cCodSub  := BC0->BC0_CODSUB
					cCodTab  := BC0->BC0_CODTAB
					cCodPad  := BC0->BC0_CODPAD
					cCodOpc  := BC0->BC0_CODOPC
					cNvl     := BC0->BC0_NIVEL
					nValCh   := BC0->BC0_VALCH
					nValRea  := BC0->BC0_VALREA
					cFormula := BC0->BC0_FORMUL
					cExpres  := BC0->BC0_EXPRES
					nPerDes  := BC0->BC0_PERDES
					nPerAcr  := BC0->BC0_PERACR
					cTipo    := BC0->BC0_TIPO
					cNvl01   := BC0->BC0_CDNV01
					cNvl02   := BC0->BC0_CDNV02
					cNvl03   := BC0->BC0_CDNV03
					cNvl04   := BC0->BC0_CDNV04
					nBanda   := BC0->BC0_BANDA
					nUco     := BC0->BC0_UCO
					cCodBlo  := BC0->BC0_CODBLO
					cMotBlo  := BC0->BC0_MOTBLO
					dDatBlo  := BC0->BC0_DATBLO
					cObserv  := BC0->BC0_OBSERV
					nRec	  := BC0->(RECNO())
					
					//calculo do reajuste RDA X Local Atend X Especialidade X Procedimentos Autorizados
					RecLock("BC0",.T.)
					BC0->BC0_FILIAL := xFilial("BC0")
					BC0->BC0_CODIGO := cCodigo
					BC0->BC0_CODINT := cCodInt
					BC0->BC0_CODLOC := cCodLoc
					BC0->BC0_CODESP := cCodEsp
					BC0->BC0_CODSUB := cCodSub
					BC0->BC0_CODTAB := cCodTab
					BC0->BC0_CODPAD := cCodPad
					BC0->BC0_CODOPC := cCodOpc
					BC0->BC0_NIVEL  := cNvl
					BC0->BC0_VALREA := nValRea
					BC0->BC0_FORMUL := cFormula
					BC0->BC0_EXPRES := cExpres
					BC0->BC0_PERDES := nPerDes
					BC0->BC0_PERACR := nPerAcr
					BC0->BC0_TIPO	  := cTipo
					BC0->BC0_CDNV01 := cNvl01
					BC0->BC0_CDNV02 := cNvl02
					BC0->BC0_CDNV03 := cNvl03
					BC0->BC0_CDNV04 := cNvl04
					BC0->BC0_VIGDE  := dDataBase
					BC0->BC0_CODBLO := cCodBlo
					BC0->BC0_MOTBLO := cMotBlo
					BC0->BC0_DATBLO := dDatBlo
					BC0->BC0_OBSERV := cObserv
					BC0->BC0_REARDA := PLSBAU->BO3_CODIGO
					BC0->BC0_REGANT := nRec
					
					If Empty(PLSBAU->BO4_INDREA) .And. Empty(PLSBAU->BO4_PERCEN)
						BC0->BC0_VALCH := Iif (!Empty(PLSBAU->BO3_VLRUS),PLSBAU->BO3_VLRUS + nValCh,  nValCh + (nValCh * PLSBAU->BO3_PERCUS / 100))
						BC0->BC0_BANDA := Iif (!Empty(PLSBAU->BO3_BANDA),PLSBAU->BO3_BANDA + nBanda,  nBanda + (nBanda * PLSBAU->BO3_PERBAN / 100))
						BC0->BC0_UCO   := Iif (!Empty(PLSBAU->BO3_UCO),  PLSBAU->BO3_UCO + nUco,    nUco + (nUco * PLSBAU->BO3_PERUCO / 100))
					ElseIf !Empty(PLSBAU->BO4_PERCEN)
						BC0->BC0_VALCH := nValCh + (nValCh * PLSBAU->BO4_PERCEN / 100)
						BC0->BC0_BANDA := nBanda + (nBanda * PLSBAU->BO4_PERCEN / 100)
						BC0->BC0_UCO   := nUco + (nUco * PLSBAU->BO4_PERCEN / 100)
					ElseIf !Empty(PLSBAU->BO4_INDREA)
						BC0->BC0_VALCH := nValCh + (nValCh * nIndice / 100)
						BC0->BC0_BANDA := nBanda + (nBanda * nIndice / 100)
						BC0->BC0_UCO   := nUco + (nUco * nIndice / 100)
					EndIf
					
					MsUnLock()
					lReaBC0 := .T.
					lRea := .T.
				Endif
			Endif

			cChvBC0 := PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3)
            cTabPro := BC0->BC0_CODPAD+BC0->BC0_CODOPC 
            
            dbSelectArea("BAU")
			BAU->(dbSetOrder(1))//BAU_FILIAL, BAU_CODIGO
	   		If BAU->(DbSeek(xFilial("BAU")+PLSBAU->BAU_CODIGO))
				RecLock("BAU",.F.)    
			    BAU->BAU_CODREA := PLSBAU->BO3_CODIGO
				MsUnLock()
	  		EndIf 
	  		
			BC0->(dbSkip())
		EndDo
	EndIf
	
	RestArea(aAreaBC0)
	
	PLSBAU->(dbSkip())
EndDo

cReaRda := ""         
cChvBC0 := ""
lReaBC0 := .F.     

PLSBAU->(dbGoTop())

While !PLSBAU->(EOF())
	dbselectArea("BE9")
	BE9->(dbSetOrder(1))//BE9_FILIAL, BE9_CODIGO, BE9_CODINT, BE9_CODLOC, BE9_CODESP, BE9_CODPLA, BE9_CODPAD, BE9_CODPRO
	
	If BE9->(DbSeek(xFilial("BE9")+AllTrim(PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3)+PLSBAU->BO3_PLANO )))
		While !BE9->(EOF()) .And. xFilial("BE9")+PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3)+PLSBAU->BO3_PLANO ==;
			BE9->BE9_FILIAL+BE9->BE9_CODIGO+BE9->BE9_CODINT+BE9->BE9_CODLOC+BE9->BE9_CODESP+BE9->BE9_CODPLA
			
			
			If !Empty(PLSBAU->BO4_INDREA)
				nIndice := PLSBUSIND(PLSBAU->BO4_INDREA,SUBSTR(DTOS(PLSBAU->BO3_VIGNOV),1,4),SUBSTR(DTOS(PLSBAU->BO3_VIGNOV),5,2))
				
				If nIndice > 0
					lIndice := .T.
				Else
					lIndice := .F.
				EndIf
			EndIf
			
			If (Empty(PLSBAU->BO4_INDREA) .And. Empty(PLSBAU->BO4_PERCEN)) .Or. (!Empty(PLSBAU->BO4_PERCEN)) .Or.;
				(!Empty(PLSBAU->BO4_INDREA) .And. lIndice .And. nIndice > 0)
				
				If !Empty(PLSBAU->BO4_TABINI) .And.  !Empty(PLSBAU->BO4_TABFIN) .And. !Empty(PLSBAU->BO4_PROCIN) .And. !Empty(PLSBAU->BO4_PROCFI)
					If	(BE9->BE9_CODPAD >= PLSBAU->BO4_TABINI .And. BE9->BE9_CODPAD <= PLSBAU->BO4_TABFIN) .And.;
						(BE9->BE9_CODPRO >= PLSBAU->BO4_PROCIN .And. BE9->BE9_CODPRO <= PLSBAU->BO4_PROCFI)
						
						If BE9->BE9_VIGATE == CTOD("") .And. (cReaRda <> PLSBAU->BO3_CODIGO .Or.;
							(PLSBAU->BO4_TABINI+PLSBAU->BO4_PROCIN <> BE9->BE9_CODPAD+BE9->BE9_CODPRO .Or.;
							PLSBAU->BO4_TABFIN+PLSBAU->BO4_PROCFI <> BE9->BE9_CODPAD+BE9->BE9_CODPRO).Or.;
							(PLSBAU->BO4_TABINI+PLSBAU->BO4_PROCIN == BE9->BE9_CODPAD+BE9->BE9_CODPRO .And.;
							PLSBAU->BO4_TABFIN+PLSBAU->BO4_PROCFI == BE9->BE9_CODPAD+BE9->BE9_CODPRO))
							
							// encerrando vigencia
							RecLock("BE9",.F.)
							BE9->BE9_VIGATE := dDataBase -1
							MsUnLock()
							
							cCodigo  := BE9->BE9_CODIGO
							cCodTab  := BE9->BE9_CODTAB
							cCodPad  := BE9->BE9_CODPAD
							cCodPro  := BE9->BE9_CODPRO
							cNvl     := BE9->BE9_NIVEL
							cBloPag  := BE9->BE9_BLOPAG
							nValRea  := BE9->BE9_VALREA
							nUsRect  := BE9->BE9_USRECT
							cAtivo   := BE9->BE9_ATIVO
							nVlRect  := BE9->BE9_VLRECT
							cCodGru  := BE9->BE9_CODGRU
							cCodPla  := BE9->BE9_CODPLA
							nPerDes  := BE9->BE9_PERDES
							cCocLoc  := BE9->BE9_CODLOC
							cCodInt  := BE9->BE9_CODINT
							cCodEsp  := BE9->BE9_CODESP
							cCodSub  := BE9->BE9_CODSUB
							cNvl01   := BE9->BE9_CDNV01
							cNvl02   := BE9->BE9_CDNV02
							cNvl03   := BE9->BE9_CDNV03
							cNvl04   := BE9->BE9_CDNV04
							cAtend   := BE9->BE9_ATEND
							cUrg     := BE9->BE9_URG
							cElet    := BE9->BE9_ELET
							cIndic   := BE9->BE9_INDIC
							cIndAmb  := BE9->BE9_INDAMB
							cNet     := BE9->BE9_NET
							cCall    := BE9->BE9_CALL
							cPF      := BE9->BE9_PF
							cPJ      := BE9->BE9_PJ
							cAteExt  := BE9->BE9_ATEEXT
							nPerAcr  := BE9->BE9_PERACR
							nValCh   := BE9->BE9_VALCH
							nBanda   := BE9->BE9_BANDA
							nUco     := BE9->BE9_UCO
							nRec     := BE9->(RECNO())
							
							//calculo do reajuste RDA X Local Atend X U.S por Unidade Ref US
							RecLock("BE9",.T.)
							BE9->BE9_FILIAL := xFilial("BE9")
							BE9->BE9_CODIGO := cCodigo
							BE9->BE9_CODTAB := cCodTab
							BE9->BE9_CODPAD := cCodPad
							BE9->BE9_CODPRO := cCodPro
							BE9->BE9_NIVEL  := cNvl
							BE9->BE9_BLOPAG := cBloPag
							BE9->BE9_VALREA := nValRea
							BE9->BE9_USRECT := nUsRect
							BE9->BE9_ATIVO  := cAtivo
							BE9->BE9_VLRECT := nVlRect
							BE9->BE9_CODGRU := cCodGru
							BE9->BE9_CODPLA := cCodPla
							BE9->BE9_PERDES := nPerDes
							BE9->BE9_CODLOC := cCocLoc
							BE9->BE9_CODINT := cCodInt
							BE9->BE9_CODESP := cCodEsp
							BE9->BE9_CODSUB := cCodSub
							BE9->BE9_CDNV01 := cNvl01
							BE9->BE9_CDNV02 := cNvl02
							BE9->BE9_CDNV03 := cNvl03
							BE9->BE9_CDNV04 := cNvl04
							BE9->BE9_ATEND  := cAtend
							BE9->BE9_URG    := cUrg
							BE9->BE9_ELET   := cElet
							BE9->BE9_INDIC  := cIndic
							BE9->BE9_INDAMB := cIndAmb
							BE9->BE9_NET    := cNet
							BE9->BE9_CALL   := cCall
							BE9->BE9_PF     := cPF
							BE9->BE9_PJ     := cPJ
							BE9->BE9_VIGDE  := dDataBase
							BE9->BE9_ATEEXT := cAteExt
							BE9->BE9_PERACR := nPerAcr
							BE9->BE9_REARDA := PLSBAU->BO3_CODIGO
							BE9->BE9_REGANT := nRec
							
							If Empty(PLSBAU->BO4_INDREA) .And. Empty(PLSBAU->BO4_PERCEN)
								BE9->BE9_VALCH := Iif (!Empty(PLSBAU->BO3_VLRUS),PLSBAU->BO3_VLRUS + nValCh,  nValCh + (nValCh * PLSBAU->BO3_PERCUS / 100))
								BE9->BE9_BANDA := Iif (!Empty(PLSBAU->BO3_BANDA),PLSBAU->BO3_BANDA + nBanda,  nBanda + (nBanda * PLSBAU->BO3_PERBAN / 100))
								BE9->BE9_UCO   := Iif (!Empty(PLSBAU->BO3_UCO),  PLSBAU->BO3_UCO + nUco,    nUco + (nUco * PLSBAU->BO3_PERUCO / 100))
								
							ElseIf !Empty(PLSBAU->BO4_PERCEN)
								BE9->BE9_VALCH := nValCh + (nValCh * PLSBAU->BO4_PERCEN / 100)
								BE9->BE9_BANDA := nBanda + (nBanda * PLSBAU->BO4_PERCEN / 100)
								BE9->BE9_UCO   := nUco + (nUco * PLSBAU->BO4_PERCEN / 100)
								
							ElseIf !Empty(PLSBAU->BO4_INDREA)
								BE9->BE9_VALCH := nValCh + (nValCh * nIndice / 100)
								BE9->BE9_BANDA := nBanda + (nBanda * nIndice / 10)
								BE9->BE9_UCO   := nUco + (nUco * nIndice / 100)
								
							EndIf
							
							MsUnLock()
							lRea := .T.
						Endif
					EndIf  
					
				ElseIf BE9->BE9_VIGATE == CTOD("") .And. (cChvBC0 <> PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3)+PLSBAU->BO3_PLANO .Or.;
						!lReaBE9) .Or. cTabPro <> BE9->BE9_CODPAD+BE9->BE9_CODPRO 
					
					// encerrando vigencia
					RecLock("BE9",.F.)
					BE9->BE9_VIGATE := dDataBase
					MsUnLock()
					
					cCodigo  := BE9->BE9_CODIGO
					cCodTab  := BE9->BE9_CODTAB
					cCodPad  := BE9->BE9_CODPAD
					cCodPro  := BE9->BE9_CODPRO
					cNvl     := BE9->BE9_NIVEL
					cBloPag  := BE9->BE9_BLOPAG
					nValRea  := BE9->BE9_VALREA
					nUsRect  := BE9->BE9_USRECT
					cAtivo   := BE9->BE9_ATIVO
					nVlRect  := BE9->BE9_VLRECT
					cCodGru  := BE9->BE9_CODGRU
					cCodPla  := BE9->BE9_CODPLA
					nPerDes  := BE9->BE9_PERDES
					cCocLoc  := BE9->BE9_CODLOC
					cCodInt  := BE9->BE9_CODINT
					cCodEsp  := BE9->BE9_CODESP
					cCodSub  := BE9->BE9_CODSUB
					cNvl01   := BE9->BE9_CDNV01
					cNvl02   := BE9->BE9_CDNV02
					cNvl03   := BE9->BE9_CDNV03
					cNvl04   := BE9->BE9_CDNV04
					cAtend   := BE9->BE9_ATEND
					cUrg     := BE9->BE9_URG
					cElet    := BE9->BE9_ELET
					cIndic   := BE9->BE9_INDIC
					cIndAmb  := BE9->BE9_INDAMB
					cNet     := BE9->BE9_NET
					cCall    := BE9->BE9_CALL
					cPF      := BE9->BE9_PF
					cPJ      := BE9->BE9_PJ
					cAteExt  := BE9->BE9_ATEEXT
					nPerAcr  := BE9->BE9_PERACR
					nValCh   := BE9->BE9_VALCH
					nBanda   := BE9->BE9_BANDA
					nUco     := BE9->BE9_UCO
					nRec	  := BE9->(RECNO())
					
					//calculo do reajuste RDA X Local Atend X U.S por Unidade Ref US
					RecLock("BE9",.T.)
					BE9->BE9_FILIAL := xFilial("BE9")
					BE9->BE9_CODIGO := cCodigo
					BE9->BE9_CODTAB := cCodTab
					BE9->BE9_CODPAD := cCodPad
					BE9->BE9_CODPRO := cCodPro
					BE9->BE9_NIVEL  := cNvl
					BE9->BE9_BLOPAG := cBloPag
					BE9->BE9_VALREA := nValRea
					BE9->BE9_USRECT := nUsRect
					BE9->BE9_ATIVO  := cAtivo
					BE9->BE9_VLRECT := nVlRect
					BE9->BE9_CODGRU := cCodGru
					BE9->BE9_CODPLA := cCodPla
					BE9->BE9_PERDES := nPerDes
					BE9->BE9_CODLOC := cCocLoc
					BE9->BE9_CODINT := cCodInt
					BE9->BE9_CODESP := cCodEsp
					BE9->BE9_CODSUB := cCodSub
					BE9->BE9_CDNV01 := cNvl01
					BE9->BE9_CDNV02 := cNvl02
					BE9->BE9_CDNV03 := cNvl03
					BE9->BE9_CDNV04 := cNvl04
					BE9->BE9_ATEND  := cAtend
					BE9->BE9_URG    := cUrg
					BE9->BE9_ELET   := cElet
					BE9->BE9_INDIC  := cIndic
					BE9->BE9_INDAMB := cIndAmb
					BE9->BE9_NET    := cNet
					BE9->BE9_CALL   := cCall
					BE9->BE9_PF     := cPF
					BE9->BE9_PJ     := cPJ
					BE9->BE9_ATEEXT := cAteExt
					BE9->BE9_PERACR := nPerAcr
					BE9->BE9_REARDA := PLSBAU->BO3_CODIGO
					BE9->BE9_REGANT := nRec
					
					If Empty(PLSBAU->BO4_INDREA) .And. Empty(PLSBAU->BO4_PERCEN)
						BE9->BE9_VALCH := Iif (!Empty(PLSBAU->BO3_VLRUS),PLSBAU->BO3_VLRUS + nValCh,  nValCh + (nValCh * PLSBAU->BO3_PERCUS / 100))
						BE9->BE9_BANDA := Iif (!Empty(PLSBAU->BO3_BANDA),PLSBAU->BO3_BANDA + nBanda,  nBanda + (nBanda * PLSBAU->BO3_PERBAN / 100))
						BE9->BE9_UCO   := Iif (!Empty(PLSBAU->BO3_UCO),  PLSBAU->BO3_UCO + nUco,    nUco + (nUco * PLSBAU->BO3_PERUCO / 100))
						
					ElseIf !Empty(PLSBAU->BO4_PERCEN)
						BE9->BE9_VALCH := nValCh + (nValCh * PLSBAU->BO4_PERCEN / 100)
						BE9->BE9_BANDA := nBanda + (nBanda * PLSBAU->BO4_PERCEN / 100)
						BE9->BE9_UCO   := nUco + (nUco * PLSBAU->BO4_PERCEN / 100)
						
					ElseIf !Empty(PLSBAU->BO4_INDREA)
						BE9->BE9_VALCH := nValCh + (nValCh * nIndice / 100)
						BE9->BE9_BANDA := nBanda + (nBanda * nIndice / 10)
						BE9->BE9_UCO   := nUco + (nUco * nIndice / 100)
						
					EndIf
					
					MsUnLock()

					lReaBE9 := .T.
					lRea := .T.
					
				EndIf
			EndIf
			
			cChvBC0 := PLSBAU->BAU_CODIGO+PLSBAU->BO3_CODLOC+SubStr(PLSBAU->BO3_CODESP,5,3)+PLSBAU->BO3_PLANO   
			cTabPro := BE9->BE9_CODPAD+BE9->BE9_CODPRO 
			
			dbSelectArea("BAU")
			BAU->(dbSetOrder(1))//BAU_FILIAL, BAU_CODIGO
	   		If BAU->(DbSeek(xFilial("BAU")+PLSBAU->BAU_CODIGO))
				RecLock("BAU",.F.)    
			    BAU->BAU_CODREA := PLSBAU->BO3_CODIGO
				MsUnLock()
	  		EndIf 
	  		
			BE9->(dbSkip())
		EndDo
		
		cChvBE9 := ""   
		lReaBE9 := .F.  
		RestArea(aAreaBE9)

	EndIf
	
	PLSBAU->(dbSkip())
EndDo
	
PLSBAU->(dbGoTop())
If lRea .Or. lReaBBI .Or. lReaBCK .Or. lReaBPI
	dbSelectarea("BO3")
	BO3->(dbSetorder(1))//BO3_FILIAL, BO3_CODIGO
	If BO3->(DbSeek(xFilial("BO3")+PLSBAU->BO3_CODIGO))
		RecLock("BO3",.F.)
		BO3->BO3_DTAPLI := dDataBase
		MsUnLock()
			
		lAplicado := .T.
	EndIf
EndIf

PLSBAU->(DbCloseArea())

If lAplicado
	MsgInfo(STR0011) //"Reajuste Aplicado com Sucesso!"
Else	
	MsgInfo(STR0012) //"O Reajuste não foi Aplicado!"
EndIf

RestArea(aArea)
	
Return //.T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ EV02When   ºAutor  ³Microsiga         º Data ³  20/08/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação do X3_WHEN da BO3.  		                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function EV02When()
Local cCpo    := ReadVar() 
Local lRet    := .F.
Local nPercen := 0  
Local cIndice := ""  
Local oModel  := FwModelActive()
           
If "BO4_INDREA" $ cCpo 
	nPercen := oModel:GetValue('BO4DETAIL','BO4_PERCEN')  
	
	If nPercen == 0
		lRet := .T.
	EndIf
ElseIf "BO4_PERCEN" $ cCpo 
	cIndice := oModel:GetValue('BO4DETAIL','BO4_INDREA')  
	
	If Empty(cIndice)
		lRet := .T.
	EndIf	
EndIf		

Return lRet	

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSEVREA   ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para validaçoes apos clicar no confirmar.           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function PLSVLDRDA(oModel)
Local lRet			:= .T. 
Local nOperation 	:= oModel:GetOperation()
Local aHeadBO2	:= {}
Local aColsBO2	:= {}
Local nPosDado	:= 0
Local nI			:= 0

If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE //Inclusão ou Alteração
	aHeadBO4 := oModel:getModel("BO4DETAIL"):aHeader  
	aColsBO4 := oModel:getModel("BO4DETAIL"):aCols 
	nPosTabIn  := Ascan(aHeadBO4,{ |x| x[2] == "BO4_TABINI"})
	nPosProcIn := Ascan(aHeadBO4,{ |x| x[2] == "BO4_PROCIN"})
	nPosTabFi  := Ascan(aHeadBO4,{ |x| x[2] == "BO4_TABFIN"})
	nPosProcFi := Ascan(aHeadBO4,{ |x| x[2] == "BO4_PROCFI"})
	
	For nI := 1 To Len(aColsBO4)
		If 	nPosTabIn > 0 .And. !Empty(aColsBO4[nI][nPosTabIn])
			If 	nPosTabFi > 0 .And. Empty(aColsBO4[nI][nPosTabFi])
				HELP(,, STR0013,, STR0014 + cValToChar(ni) + STR0015, 1, 0) //'Atenção'###"Informe Pad.Proc.Ate, linha" ###" do Grid!"
				lRet := .F.
			EndIf	
		ElseIf nPosTabFi > 0 .And. !Empty(aColsBO4[nI][nPosTabFi])
			If 	nPosTabIn > 0 .And. Empty(aColsBO4[nI][nPosTabIn])
				HELP(,, STR0013,, STR0016 + cValToChar(ni) + STR0015, 1, 0) //'Atenção'### "Informe Pad.Proc.De, linha" ###" do Grid!"
				lRet := .F.
			EndIf
		EndIf
		
		If 	nPosTabIn > 0 .And. !Empty(aColsBO4[nI][nPosTabIn])
			If 	nPosTabFi > 0 .And. aColsBO4[nI][nPosTabIn] > aColsBO4[nI][nPosTabFi] .And. !Empty(aColsBO4[nI][nPosTabFi])
				HELP(,, STR0013,, STR0017 + cValToChar(ni) + STR0018, 1, 0) //'Atenção'### "O Valor do campo Pad.Proc.De, linha "### " do Grid, não pode ser maior do que o valor dao campo Pad.Proc.Ate!"
				Return .F.
			EndIf	
		EndIf	
		
		If 	nPosTabFi > 0 .And. !Empty(aColsBO4[nI][nPosTabFi])
			If 	nPosTabIn > 0 .And. aColsBO4[nI][nPosTabFi] < aColsBO4[nI][nPosTabIn] .And. !Empty(aColsBO4[nI][nPosTabIn])
				HELP(,, STR0013,, STR0019 + cValToChar(ni) + STR0020, 1, 0) //'Atenção'### "O Valor do campo Pad.Proc.Ate, linha" ###  " do Grid, não pode ser menor do que o valor dao campo Pad.Proc.De!"
				Return .F.
			EndIf	
		EndIf	
		
		If 	nPosProcIn > 0 .And. !Empty(aColsBO4[nI][nPosProcIn])
			If 	nPosProcFi > 0 .And. aColsBO4[nI][nPosProcIn] > aColsBO4[nI][nPosProcFi] .And. !Empty(aColsBO4[nI][nPosProcFi])
				HELP(,, STR0013,, STR0021 + cValToChar(ni) + STR0022, 1, 0) //'Atenção'### "O Valor do campo Proced.De, linha"### " do Grid, não pode ser maior do que o valor dao campo Proced.Ate!" 
				Return .F.
			EndIf	
		EndIf	
		
		If 	nPosProcFi > 0 .And. !Empty(aColsBO4[nI][nPosProcFi])
			If 	nPosProcIn > 0 .And. aColsBO4[nI][nPosProcFi] < aColsBO4[nI][nPosProcIn] .And. !Empty(aColsBO4[nI][nPosProcIn])
				HELP(,, STR0013,, STR0019 + cValToChar(ni) + STR0020, 1, 0) //'Atenção'### "O Valor do campo Proced.Ate, linha" ###" do Grid, não pode ser menor do que o valor dao campo Proced.De!" 
				Return .F.
			EndIf	
		EndIf	
		
	Next nI			
EndIf

If nOperation == MODEL_OPERATION_DELETE
	If !Empty(BO3->BO3_DTAPLI)
		//BC0
		cSQL := " SELECT R_E_C_N_O_ nRec "
		cSQL += " FROM " + RetSQLName("BC0")+" BC0 "
		cSQL += " WHERE BC0_FILIAL = '" + xFilial("BC0") +"' "
		cSQL += " AND BC0_REARDA = " + BO3->BO3_CODIGO
		cSQL += " AND BC0.D_E_L_E_T_ <> '*' "   
		
		If Select("PLSBC0") > 0
			PLSBC0->(DbCloseArea())
		EndIf
		
		PLSQuery(cSQL,"PLSBC0")
	
		If !PLSBC0->(EOF())
			DbSelectArea("BC0")
			BC0->(DbGoTo(PLSBC0->nRec))
			
			nRecno := BC0->BC0_REGANT
			
			BC0->(RecLock("BC0",.F.))
			BC0->(DbDelete())
			BC0->(MsUnLock())
			
			BC0->(DbGoTo(nRecno))
		
			BC0->(RecLock("BC0",.F.))
			BC0->BC0_VIGATE := CTOD(" / / ")
			BC0->(MsUnLock())
		EndIf	
		If Select("PLSBC0") > 0
			PLSBC0->(DbCloseArea())
		EndIf
		
		//BBI
		cSQL := " SELECT R_E_C_N_O_ nRec "
		cSQL += " FROM " + RetSQLName("BBI")+" BBI "
		cSQL += " WHERE BBI_FILIAL = '" + xFilial("BBI") +"' "
		cSQL += " AND BBI_REARDA = " + BO3->BO3_CODIGO
		cSQL += " AND BBI.D_E_L_E_T_ <> '*' "   
		
		If Select("PLSBBI") > 0
			PLSBBI->(DbCloseArea())
		EndIf
		
		PLSQuery(cSQL,"PLSBBI")
	
		If !PLSBBI->(EOF())
			DbSelectArea("BBI")
			BBI->(DbGoTo(PLSBBI->nRec))
			
			nRecno := BBI->BBI_REGANT
			
			BBI->(RecLock("BBI",.F.))
			BBI->(DbDelete())
			BBI->(MsUnLock())
			
			BBI->(DbGoTo(nRecno))
		
			BBI->(RecLock("BBI",.F.))
			BBI->BBI_VIGATE := CTOD(" / / ")
			BBI->(MsUnLock())
		EndIf	
		If Select("PLSBBI") > 0
			PLSBBI->(DbCloseArea())
		EndIf
		
		//BCK
		cSQL := " SELECT R_E_C_N_O_ nRec "
		cSQL += " FROM " + RetSQLName("BCK")+" BCK "
		cSQL += " WHERE BCK_FILIAL = '" + xFilial("BCK") +"' "
		cSQL += " AND BCK_REARDA = " + BO3->BO3_CODIGO
		cSQL += " AND BCK.D_E_L_E_T_ <> '*' "   
		
		If Select("PLSBCK") > 0
			PLSBCK->(DbCloseArea())
		EndIf
		
		PLSQuery(cSQL,"PLSBCK")
	
		If !PLSBCK->(EOF())
			DbSelectArea("BCK")
			BCK->(DbGoTo(PLSBCK->nRec))
			
			nRecno := BCK->BCK_REGANT
			
			BCK->(RecLock("BCK",.F.))
			BCK->(DbDelete())
			BCK->(MsUnLock())
			
			BCK->(DbGoTo(nRecno))
		
			BCK->(RecLock("BCK",.F.))
			BCK->BCK_VIGFIN := CTOD(" / / ")
			BCK->(MsUnLock())
		EndIf	
		If Select("PLSBCK") > 0
			PLSBCK->(DbCloseArea())
		EndIf
		
		//BE9
		cSQL := " SELECT R_E_C_N_O_ nRec "
		cSQL += " FROM " + RetSQLName("BE9")+" BE9 "
		cSQL += " WHERE BE9_FILIAL = '" + xFilial("BE9") +"' "
		cSQL += " AND BE9_REARDA = " + BO3->BO3_CODIGO
		cSQL += " AND BE9.D_E_L_E_T_ <> '*' "   
		
		If Select("PLSBE9") > 0
			PLSBE9->(DbCloseArea())
		EndIf
		
		PLSQuery(cSQL,"PLSBE9")
	
		If !PLSBE9->(EOF())
			DbSelectArea("BE9")
			BE9->(DbGoTo(PLSBE9->nRec))
			
			nRecno := BE9->BE9_REGANT
			
			BE9->(RecLock("BE9",.F.))
			BE9->(DbDelete())
			BE9->(MsUnLock())
			
			BE9->(DbGoTo(nRecno))
		
			BE9->(RecLock("BE9",.F.))
			BE9->BE9_VIGATE := CTOD(" / / ")
			BE9->(MsUnLock())
		EndIf	
		If Select("PLSBE9") > 0
			PLSBE9->(DbCloseArea())
		EndIf
		
		//BPI
		cSQL := " SELECT R_E_C_N_O_ nRec "
		cSQL += " FROM " + RetSQLName("BPI")+" BPI "
		cSQL += " WHERE BPI_FILIAL = '" + xFilial("BPI") +"' "
		cSQL += " AND BPI_REARDA = " + BO3->BO3_CODIGO
		cSQL += " AND BPI.D_E_L_E_T_ <> '*' "   
		
		If Select("PLSBPI") > 0
			PLSBPI->(DbCloseArea())
		EndIf
		
		PLSQuery(cSQL,"PLSBPI")
	
		If !PLSBPI->(EOF())
			DbSelectArea("BPI")
			BPI->(DbGoTo(PLSBPI->nRec))
			
			nRecno := BPI->BPI_REGANT
			
			BPI->(RecLock("BPI",.F.))
			BPI->(DbDelete())
			BPI->(MsUnLock())
			
			BPI->(DbGoTo(nRecno))
		
			BPI->(RecLock("BPI",.F.))
			BPI->BPI_VIGATE := CTOD(" / / ")
			BPI->(MsUnLock())
		EndIf
		If Select("PLSBPI") > 0
			PLSBPI->(DbCloseArea())
		EndIf
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PlsEViVld  ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para validaçoes de campos.					           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PlsEVVld02()
Local cCpo    := ReadVar() 
Local lRet    := .T.
Local cCodTab := ""
Local cTabIni := ""
Local cTabFin := ""
Local oModel  := FwModelActive()
Local nUsado  := 0
Local nX      := 0 
Local nTabIni	:= 0
Local nTabFin	:= 0
           
aHeadBO4	:= oModel:getModel("BO4DETAIL"):aHeader		
aColsBO4	:= oModel:getModel("BO4DETAIL"):aCols
nUsado		:= Len(aHeadBO4)
nProIni	:= Ascan(aHeadBO4,{|x| Alltrim(x[2])=="BO4_TABINI"})
nProFin	:= Ascan(aHeadBO4,{|x| Alltrim(x[2])=="BO4_TABFIN"})		


If "BO3_MESREA" $ cCpo
	If M->BO3_MESREA == ' 0' .Or. M->BO3_MESREA > '12'  .Or. M->BO3_MESREA == '00' .Or. M->BO3_MESREA == '0 '
		HELP(,, STR0013,, STR0031, 1, 0) //'Atenção'### "Informe um mês valido!"
		lRet := .F.
	EndIf	

ElseIf "BO4_TABINI" $ cCpo
	cTabFin := oModel:GetValue('BO4DETAIL','BO4_TABFIN')  
	If 	M->BO4_TABINI > cTabFin .And. !Empty(cTabFin) 
		HELP('',, '',, STR0023, 1, 0) //"O Valor do campo Pad Proc De nao pode ser maior do que o valor do campo Pad Proc Ate!"
		lRet := .F.
	EndIf	
	cCodTab := &(cCpo)
	
ElseIf "BO4_TABFIN" $ cCpo
	cTabIni := oModel:GetValue('BO4DETAIL','BO4_TABINI')  
	If 	M->BO4_TABFIN < cTabIni .And. !Empty(cTabIni) 
		HELP('',, '',, STR0024, 1, 0) //"O Valor do campo Pad Proc Ate nao pode ser menor do que o valor do campo Pad Proc De!"
		lRet := .F.
	EndIf	
	cCodTab := &(cCpo)
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PLSNOTREA  ºAutor  ³Microsiga         º Data ³  08/07/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para notificaçao de reajuste de RDA.		           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SEGMENTO SAUDE VERSAO 11.5                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PLSNOTREA(cCodRea)
Local aArea 		:= GetArea()
Local cMsgErr		:= ""
Local lEnv			:= .F.
Local lSend			:= .F.
Local cTxtBody		:= ""
Local aCposEData	:= {}
Local aCposAux		:= {}
Local cBcc			:= ""
//Local cEmail 		:= ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o sx1 sob demanda...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Pergunte("PLSNOT",.T.)
	Return()
Else
	cTipNot := MV_PAR01
EndIf

If Empty(MV_PAR02)
	cTxtBody := STR0029 //"Reajuste de RDA"
Else	
	cTxtBody := MV_PAR02
EndIf
	
If At("[",cTxtBody) > 0 .AND. At("]",cTxtBody) > 0
	aCposEData := PPROGETCPO(cTxtBody)
EndIf

If Len(aCposEData) > 0
	aCposAux := aClone(aCposEData)	
EndIf

cSQL := " SELECT BAU_CODIGO,  BAU.R_E_C_N_O_ as nRec, BAU_CODREA, BO3_CODIGO, BO3_ARQNOT "
cSQL += " FROM " + RetSQLName("BAU")+" BAU "
	
cSQL += " INNER JOIN "+RetSQLName("BO3")+" BO3 "
cSQL += " ON BO3_FILIAL  = '"+xFilial("BO3")+"' "
cSQL += " AND BAU_CODIGO >= BO3_RDADE"
cSQL += " AND BAU_CODIGO <= BO3_RDAATE"
cSQL += " AND BAU_MESREA = BO3_MESREA"
cSQL += " AND BAU_TIPPRE = BO3_TIPPRE"
cSQL += " AND BAU_GRPPAG = BO3_GRUPAG"
cSQL += " AND BO3_DTAPLI <> '' "
cSQL += " AND BO3.D_E_L_E_T_ <> '*' "
	
cSQL += " WHERE BAU_FILIAL = '" + xFilial("BAU") +"' "
cSQL += " AND BAU.D_E_L_E_T_ <> '*' " 
cSQL += " AND BAU_CODREA = '"+cCodRea+"' "
cSQL += " AND BO3_CODIGO = '"+cCodRea+"' "
cSQL += " GROUP BY BAU_CODIGO, BAU.R_E_C_N_O_, BAU_CODREA, BO3_CODIGO, BO3_ARQNOT "     
	
If Select("PLSBAU") > 0
	PLSBAU->(DbCloseArea())
EndIf
	
PLSQuery(cSQL,"PLSBAU")

If cTipNot == 1
	While !PLSBAU->(EOF())
		
		//P
		BB8->(dbSetOrder(1))//BB8_FILIAL, BB8_CODIGO, BB8_CODINT, BB8_CODLOC, BB8_LOCAL
		If BB8->(MsSeek(xFilial("BB8") + PLSBAU->BAU_CODIGO)) 
		
			While xFilial("BB8") + PLSBAU->BAU_CODIGO == BB8->(BB8_FILIAL+BB8_CODIGO)
				If !Empty(BB8->BB8_EMAIL)
					PLSPROCTXT(@cTxtBody, @aCposEData)
					
					If !Empty(cTxtBody)//(BOJ->BOJ_TEXTO)
						aCposEData := {{"TEXTO",cTxtBody}} // HTML PARA O CORPO DA MENSAGEM
					EndIf
					
					//cEMail := BB8->BB8_EMAIL
					lEnv := .T.
					cBcc += IIf(!Empty(cBcc),";","") + Alltrim(BB8->BB8_EMAIL)
				EndIf	
				BB8->(dbSkip())
			EndDo
		EndIf
		
		If Empty(cBcc)
			BAU->(dbSetOrder(1))//BAU_FILIAL, BAU_CODIGO
			If BAU->(MsSeek(xFilial("BAU") + PLSBAU->BAU_CODIGO))
				If !Empty(BAU->BAU_EMAIL)
					PLSPROCTXT(@cTxtBody, @aCposEData)
							
					If !Empty(cTxtBody)//(BOJ->BOJ_TEXTO)
						aCposEData := {{"TEXTO",cTxtBody}} // HTML PARA O CORPO DA MENSAGEM
					EndIf
					//cEMail := BAU->BAU_EMAIL
					lEnv := .T.
					lSend := .T.
					cBcc += IIf(!Empty(cBcc),";","") + Alltrim(BAU->BAU_EMAIL)
				Else
					If Empty(cMsgErr)
						cMsgErr += STR0025 + Chr(10)+Chr(13) //"A(s) seguinte(s) RDA(s) não possui(em) email cadastrado:"
					EndIf
					cMsgErr += Alltrim(BAU->BAU_NOME) + Chr(10)+Chr(13)
				EndIf
			EndIf	
		EndIf
		
		If lEnv
			PlsProcWF("000001", STR0026, cTxtBody, cTxtBody, "", "", cBcc, PLSBAU->BO3_ARQNOT, aCposEData,,,@lEnv) //"Notificação de Reajuste RDA"
			CoNOUT("Notificação Enviada")
			
			dbselectArea("BAU")
			BAU->(dbSetOrder(1))//BAU_FILIAL, BAU_CODIGO
			If BAU->(DbSeek(xFilial("BAU")+PLSBAU->BAU_CODIGO))
				RecLock("BAU",.F.)
				BAU->BAU_NOTREA := '1'
				BAU->BAU_DATNOT := dDataBase
				MsUnLock()
			EndIf	
		EndIf
		
		lEnv := .F. 
		//cEMail := ""
		
		PLSBAU->(dbSkip())
	EndDo
	
	ApMsgInfo( If(	lSend,STR0027 + Chr(10)+Chr(13), cMsgErr+STR0028 ) ) //"Notificação Enviada com Sucesso! " ###"Notificação não Enviada!" 
	RestArea( aArea )
Else
	PLSRREARDA()
EndIf

Return()

//---------------------------------------------------------------------------
// PLSPROCTXT - atribui o valor no array com os campos extraidos do texto   |
// chamada no momento do(s) Alias posicionados nos registros desejados	   |
// e atualiza o texto com os valroes											   |
//---------------------------------------------------------------------------
Static Function PLSPROCTXT(cTexto,aData)
Local cTxtAux		:= ""
Local nAt1, nAt2, nPos
Local nI := 0
Default cTexto := ""

For nI := 1 To Len(aData)
	If Alltrim(aData[nI, 1]) != "TEXTO"
		aData[nI, 2] := &(aData[nI, 1])
		// Substitui a sintaxe no texto pelo dado propriamente dito
		If !Empty(cTexto)	
			cTexto := StrTran(cTexto, "["+aData[nI, 1]+"]", aData[nI, 2])  
		EndIf
	EndIf 
Next nI

Return()       

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsProcWF  ºAutor  ³TTOVS			     º Data ³  30/12/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Função para processamento de WorkFlow                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PlsProcWF(cCodProcess, cDescProcess, cSubject, cBody, cToWF, cCCWF, cBccWF, cHtmlFile, aCposEDataWF, xAttach, lPrcCpo,lEnv)

Local cMsgTrk			:= ""
Local oProcess		:= nil		
Local cTo				:= ""
Local cCC				:= ""
Local cBCC 		   	:= ""
Local cWFID		   	:= ""
Local nL				:= 0
Local nI				:= 0
Local oHtml 			
Local lRetArq := .F. 			

Default aCposEDataWF	:= {}
Default cCodProcess	:= "000001"
Default cDescProcess	:= "WF Informativo"
Default cSubject		:= "WF Informativo"
Default cBody			:= ""
Default cToWF			:= ""
Default cCCWF			:= ""
Default cBccWF		:= ""
Default cHtmlFile		:= ""//\workflow\testeWF.htm"
Default xAttach		:= ""
Default lPrcCpo		:= .F.

Begin Sequence
	//For nL := 1 To Len(aDestinatarios)		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Utiliza o componente padrao TWFProcess  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//oProcess	:= TWFProcess():New(/*cCodProcess*/,/*cDescrProcess*/)
	oProcess	:= TWFProcess():New(cCodProcess, cDescProcess) 
	
	If !Empty(cHtmlFile)
	
		If FILE(cHtmlFile)
			lRetArq := .T.
		Else
			MsgInfo("O Arquivo informado no cadastro de Reajuste da RDA nao exite!")	  
			lEnv := .F.
			Return
		EndIf	
		//aArquivos   := directory(cHtmlFile) //directory(cDirOri+"*.html")
		//cDirOri+"*.html" é o caminho completo do arquivo...
		//len(aArquivos) = 0 
	EndIf

	If !Empty(cHtmlFile)
		oProcess:NewTask("Preparando WorkFlow de Autorizacao"  + cDescProcess, cHtmlFile)
		//oHtml 		:= oProcess:oHTML
		//Conout(STR0031 + oProcess:fProcessID + " - Task: " + oProcess:fTaskID ) //"(INICIO)Processo: " //"(INICIO)Processo: "
	EndIf
	// Arquivo Anexo
	If Valtype(xAttach) == "C" // Caracter com arquivo pra anexar ou array com mais de um anexo
		If !Empty(xAttach)
			oProcess:AttachFile(xAttach)
	EndIf
	ElseIf Valtype(xAttach) == "A"
		For nI := 1 To Len(xAttach)
			If !Empty(xAttach[nI])
				oProcess:AttachFile(xAttach[nI])
			EndIf
		Next nI 
	EndIf
	oProcess:cSubject	:= cSubject
	oProcess:cBody		:= cBody
	oProcess:UserSiga	:= __cUserId
	cWFID				:= oProcess:fProcessID + oProcess:fTaskId
		
	If Empty(cToWF) .AND. Empty(cCCWF) .AND. Empty(cBccWF) 
		cMsgTrk	:= "Endereço do destinatário não informado! [" + cCodProcess+"|"+cDescProcess + "]" //
		ConOut(cMsgTrk)
		oProcess:Track( cCodProcess, cMsgTrk)
	Else
		If !Empty(cToWF)
			oProcess:cTo := cToWF
		EndIf
		If !Empty(cCCWF)
			oProcess:cCC := cCCWF
		EndIf
		If !Empty(cBccWF)
			oProcess:cBcc := cBccWF
		EndIf
	EndIf
	//aCposEData := aClone(aDestinatarios[nL,3])
	If Len(aCposEDataWF) > 0
		For nI := 1 To Len(aCposEDataWF)
			If oProcess:oHTML <> NIL .And. oProcess:oHTML:ExistField(1, aCposEDataWF[nI,1])
				oProcess:oHTML:ValByName( aCposEDataWF[nI,1],If(lPrcCpo,&(aCposEDataWF[nI,2]),aCposEDataWF[nI,2]))
			EndIf
		Next nI
	EndIf
	oProcess:Start()
	//Next nL               
End Sequence 

Return(cWFID)