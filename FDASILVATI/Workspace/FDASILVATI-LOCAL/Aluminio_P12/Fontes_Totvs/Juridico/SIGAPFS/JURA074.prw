#INCLUDE "JURA074.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE 'FWMBROWSE.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA074
Cadastro de Protocolos 

@author Andréia S. N. de Lima
@since 15/03/10                                   
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA074()
Local oBrowse

oBrowse := FWMBrowse():New()
oBrowse:SetDescription( STR0007 )
oBrowse:SetAlias( "NXH" )
oBrowse:SetLocate()
JurSetLeg( oBrowse, "NXH" )
JurSetBSize( oBrowse )
oBrowse:Activate()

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
[n,5] Nivel de acesso
[n,6] Habilita Menu Funcional

@author Andréia S. N. de Lima
@since 15/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0001, "PesqBrw"        , 0, 1, 0, .T. } ) // "Pesquisar"
aAdd( aRotina, { STR0002, "VIEWDEF.JURA074", 0, 2, 0, NIL } ) // "Visualizar"
aAdd( aRotina, { STR0003, "VIEWDEF.JURA074", 0, 3, 0, NIL } ) // "Incluir"
aAdd( aRotina, { STR0004, "VIEWDEF.JURA074", 0, 4, 0, NIL } ) // "Alterar"
aAdd( aRotina, { STR0005, "VIEWDEF.JURA074", 0, 5, 0, NIL } ) // "Excluir"
aAdd( aRotina, { STR0006, "VIEWDEF.JURA074", 0, 6, 0, NIL } ) // "Imprimir"
aAdd( aRotina, { STR0025, 'JAGerAut()'     , 0, 3, 0, NIL } ) // "Geração Automática"
aAdd( aRotina, { STR0013, 'JA074AQry()'    , 0, 3, 0, NIL } ) // "Relat. Protocolo"
aAdd( aRotina, { STR0014, 'JA074BQry()'    , 0, 3, 0, NIL } ) // "Listar Protocolos"

Return aRotina


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Protocolos

@author Andréia S. N. de Lima
@since 15/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel     := FWLoadModel( "JURA074" )
Local oStructNXH := FWFormStruct( 2, "NXH" )
Local oStructNXI := FWFormStruct( 2, "NXI" )
Local oStructNXJ := FWFormStruct( 2, "NXJ" )

oStructNXI:RemoveField( "NXI_CPROT" )
oStructNXJ:RemoveField( "NXJ_CPROT" )

JurSetAgrp( 'NXH',, oStructNXH )      

oView := FWFormView():New()
oView:SetModel( oModel )
oView:AddField( "JURA074_VIEW", oStructNXH, "NXHMASTER"  )

oView:AddGrid(  "JURA074_NXI" , oStructNXI, "NXIDETAIL"  )
oView:AddGrid(  "JURA074_NXJ" , oStructNXJ, "NXJDETAIL"  )

oView:CreateFolder("FOLDER_01")

oView:AddSheet("FOLDER_01", "ABA_01_01", STR0007) //"Protocolo"
oView:AddSheet("FOLDER_01", "ABA_01_02", STR0010) //"Faturas"
oView:AddSheet("FOLDER_01", "ABA_01_03", STR0011) //"Vias do Protocolo"

oView:createHorizontalBox("BOX_01_F01_A01",100,,,"FOLDER_01","ABA_01_01")
oView:createHorizontalBox("BOX_02_F01_A01",100,,,"FOLDER_01","ABA_01_02")
oView:createHorizontalBox("BOX_03_F01_A01",100,,,"FOLDER_01","ABA_01_03")

oView:SetOwnerView( "JURA074_VIEW" , "BOX_01_F01_A01" )
oView:SetOwnerView( "JURA074_NXI"  , "BOX_02_F01_A01" )
oView:SetOwnerView( "JURA074_NXJ"  , "BOX_03_F01_A01" )


oView:AddIncrementField( "JURA074_NXJ", "NXJ_COD"  )  

oView:SetDescription( STR0007 ) // "Protocolos"
oView:EnableControlBar( .T. )

Return oView


//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
"Protocolos"

@author Andréia S. N. de Lima
@since 15/03/10
@version 1.0

@obs NXHMASTER - "Protocolos"

/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel      := NIL
Local oStructNXH  := FWFormStruct( 1, "NXH" )
Local oStructNXI  := FWFormStruct( 1, "NXI" )
Local oStructNXJ  := FWFormStruct( 1, "NXJ" )

oStructNXI:RemoveField( "NXI_CPROT" )
oStructNXJ:RemoveField( "NXJ_CPROT" )

//-----------------------------------------
//Monta o modelo do formulário
//-----------------------------------------
oModel:= MPFormModel():New( "JURA074",   /*Pre-Validacao*/,/*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
oModel:AddFields( "NXHMASTER", NIL, oStructNXH, /*Pre-Validacao*/, /*Pos-Validacao*/ )

oModel:AddGrid  ( "NXIDETAIL", "NXHMASTER" /*cOwner*/, oStructNXI, /*bLinePre*/, {|oModel| JA074VFAT(oModel)}/*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid  ( "NXJDETAIL", "NXHMASTER" /*cOwner*/, oStructNXJ, /*bLinePre*/, /*bLinePost*/, /*bPre*/,  /*bPost*/ )
      
oModel:GetModel( "NXIDETAIL" ):SetUniqueLine( { "NXI_CFAT", "NXI_CESCR" } )

oModel:SetRelation( "NXIDETAIL", { { "NXI_FILIAL", "xFilial('NXI')" } , { "NXI_CPROT", "NXH_COD" } } , NXI->( IndexKey( 1 ) ) )
oModel:SetRelation( "NXJDETAIL", { { "NXJ_FILIAL", "xFilial('NXJ')" } , { "NXJ_CPROT", "NXH_COD" } } , NXJ->( IndexKey( 1 ) ) )

oModel:SetDescription( STR0008 ) // "Modelo de Dados de Tipo de Protocolos"
oModel:GetModel( "NXHMASTER" ):SetDescription( STR0009 ) // "Dados Protocolos"
oModel:GetModel( "NXIDETAIL" ):SetDescription( STR0010 ) // "Faturas"                               	
oModel:GetModel( "NXJDETAIL" ):SetDescription( STR0011 ) // "Vias do Protocolo"

oModel:GetModel( "NXIDETAIL" ):SetDelAllLine( .T. )
oModel:GetModel( "NXJDETAIL" ):SetDelAllLine( .T. )
oModel:SetOptional( "NXJDETAIL", .T. )

JurSetRules( oModel, 'NXHMASTER',, 'NXH' )
JurSetRules( oModel, 'NXIDETAIL',, 'NXI' )
JurSetRules( oModel, 'NXJDETAIL',, 'NXJ' )

Return oModel  


//-------------------------------------------------------------------
/*/ { Protheus.doc } JA074SUGES
Rotina para sugerir a Razão Social e o endereço conforme a fatura.

@author Andréia S. N. de Lima
@since 16/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA074SUGES()
Local cQuery  := ''
Local cResQRY := GetNextAlias()
Local aArea   := GetArea()
Local lRet		:= .T.  
Local oModel  := FWModelActive() 
Local cFatura := (M->NXH_FAT)
Local cEsc    := (M->NXH_CESCR)
  
  lRet := ExistCpo('NXA',FWFLDGET('NXH_CESCR')+FWFLDGET('NXH_FAT'),1)


  if lRet.AND.(!Empty(M->NXH_FAT)).AND.(!Empty(M->NXH_CESCR))
  	
  	cQuery += " SELECT NXA.NXA_RAZSOC, NXA.NXA_LOGRAD, NXA.NXA_BAIRRO, NXA.NXA_CIDADE, " 
  	cQuery += "        NXA.NXA_ESTADO, NXA.NXA_PAIS, NXA.NXA_CEP, NXA.NXA_CCONT "
  	cQuery += "   FROM "+ RetSqlName( "NXA" ) +" NXA "
  	cQuery += "  WHERE NXA.D_E_L_E_T_ = ' ' "
  	cQuery += "    AND NXA.NXA_FILIAL = '" + xFilial( "NXH" ) +"' "
  	cQuery += "    AND NXA.NXA_COD  = '" + cFatura +"' "
  	cQuery += "    AND NXA.NXA_CESCR = '" + cEsc +"' "
  	cQuery := ChangeQuery(cQuery)
  			
  	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cResQRY,.T.,.T.)
  	
  	oModel:SetValue("NXHMASTER","NXH_RZSOC",  (cResQRY)->NXA_RAZSOC)
  	oModel:SetValue("NXHMASTER","NXH_LOGRAD", (cResQRY)->NXA_LOGRAD)
  	oModel:SetValue("NXHMASTER","NXH_BAIRRO", (cResQRY)->NXA_BAIRRO)
    oModel:SetValue("NXHMASTER","NXH_UF",     (cResQRY)->NXA_ESTADO)
  	oModel:SetValue("NXHMASTER","NXH_CID",    (cResQRY)->NXA_CIDADE)
  	oModel:SetValue("NXHMASTER","NXH_PAIS",   (cResQRY)->NXA_PAIS)
    oModel:SetValue("NXHMASTER","NXH_CEP",    (cResQRY)->NXA_CEP)  
    oModel:SetValue("NXHMASTER","NXH_CONTAT", Posicione("SU5",1,xFilial("SU5")+(cResQRY)->NXA_CCONT,"U5_CONTAT"))
  	
  	dbSelectArea(cResQRY)
  	dbCloseArea()
  	RestArea( aArea )
  	
  endif
Return lRet   


//-------------------------------------------------------------------
/*/ { Protheus.doc } JA074VFAT
Rotina para validar o código da fatura por escritório.

@author Andréia S. N. de Lima
@since 19/03/10
@version 1.0
/*/
//-------------------------------------------------------------------                 	
Function JA074VFAT(oModel)
Local lRet		:= .T.
	If JurGetDados("NXA",1,xFilial("NXA")+FWFLDGET('NXI_CESCR')+FWFLDGET('NXI_CFAT'),"NXA_SITUAC") <> '1'
  		lRet := .F.
  		JurMsgErro("Fatura cancelada")
  	EndIf
Return lRet   

//-------------------------------------------------------------------
/*/{Protheus.doc} JA074AQry()
Função para gerar o relatório de protocolos

@author Andréia S. N. de Lima
@since 25/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA074AQry()
Local lRet      := .F.
Local cParams   := ''
Local oDlg
Local aCbResult	:= { STR0015, STR0016, STR0017,  STR0018 } //Impressora, Tela, PDF, Excel  /*Faltam "Word" e "RTF" */
Local cCbResult := Space( 25 )      
Local oPnlTop, oPnlBtn, oPnlBtnR, oPnlBtnL     
Local oGetProtIni, oGetProtFim  
Local cProtIni := CriaVar('NXH_COD', .F. )
Local cProtFim := CriaVar('NXH_COD', .F. )
Local aTables := {'AC8','NQ6','NQB','NU3','NWA','SA2','SUA',}

  //                                          Altura x Largura
	DEFINE MSDIALOG oDlg TITLE STR0007 FROM 0,0 TO 180,315  PIXEL // Protocolos
	
 	oPnlTop        := tPanel():New(0,0,'',oDlg,,,,,,0,100)
	oPnlTop:Align  := CONTROL_ALIGN_TOP                                        
	
	@ 008, 010 Say STR0022 Size 100,100 PIXEL OF oPnlTop // Protocolo Inicial 
	
	//                      Alinhamento                                   Tamanho-> Largura x Altura
  oGetProtIni := TGet():New(5,50,{|u|if(PCount()>0,cProtIni:=u,cProtIni)},oPnlTop,100,010,;
	        			          /*"@!"*/,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,'NXH'/*F3*/,'cProtIni',,,,.T. )    

	@ 022, 010 Say STR0023 Size 100,100 PIXEL OF oPnlTop // Protocolo Final
	        			          
  oGetProtFim := TGet():New(20,50,{|u|if(PCount()>0,cProtFim:=u,cProtFim)},oPnlTop,100,010,;
	        			          /*"@!"*/,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,'NXH'/*F3*/,'cProtFim',,,,.T. ) 	        			          

	@ 040, 040 Say STR0019 Size 100,100 PIXEL OF oPnlTop // Resultado
	@ 050, 040 ComboBox cCbResult Items aCbResult Size 090, 019 Pixel Of oDlg	
	@ 065, 040 Button STR0020  Size 044,012 PIXEL OF oDlg  Action  (lRet := .T. , oDlg:End() )  //"Gerar"
	@ 065, 086 Button STR0021  Size 043,012 PIXEL OF oDlg  Action  (lRet := .F. , oDlg:End() )  //"Cancelar"   
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	cCbResult := AllTrim( Str( aScan( aCbResult, cCbResult ) ) )
	
	If lRet
		Do Case
			Case cCbResult = '1'  //Impressora
				cOptions := '2'
			Case cCbResult = '3'  //PDF
				cOptions := '6'
			Case cCbResult = '4'  //Excel
				cOptions := '4'
			Otherwise //Tela
				cOptions := '1'
		EndCase
		cOptions := cOptions + ';0;1;'  
		
  	cParams := cProtIni + ';' //Protocolo Inicial
		cParams += cProtFim + ';'	//Protocolo Final
		
		If lRet
			/*
			CALLCRYS (rpt , params, options), onde:
			rpt = Nome do relatório, sem o caminho.
			params = Parâmetros do relatório, separados por vírgula ou ponto e vírgula. Caso seja marcado este parâmetro, serão desconsiderados os parâmetros marcados no SX1.
			options = Opções para não se mostrar a tela de configuração de impressão , no formato x;y;z;w ,onde:
			x = Impressão em Vídeo(1), Impressora(2), Impressora(3), Excel (4), Excel Tabular(5), PDF(6) e Texto (7) .
			y = Atualiza Dados  ou não(1)
			z = Número de Cópias, para exportação este valor sempre será 1.
			w =Título do Report, para exportação este será o nome do arquivo sem extensão.
			*/
			JCallCrys('JU074A',cParams,cOptions + STR0007,.T.,.F.,.F.,aTables ) // Protocolos
		EndIf
		
	EndIf
	
Return Nil
Return cQuery


//-------------------------------------------------------------------
/*/{Protheus.doc} JA074BQry()
Função para gerar o relatório de listagem de protocolos

@author Andréia S. N. de Lima
@since 26/03/10
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA074BQry()
Local lRet      := .F.
Local cParams   := ''
Local oDlg
Local aCbResult	:= { STR0015, STR0016, STR0017,  STR0018 } //Impressora, Tela, PDF, Excel  /*Faltam "Word" e "RTF" */
Local cCbResult := Space( 25 )      
Local oPnlTop, oPnlBtn, oPnlBtnR, oPnlBtnL     
Local oGetProtIni, oGetProtFim, oGetPTipo
Local cProtIni := CriaVar('NXH_COD', .F. )
Local cProtFim := CriaVar('NXH_COD', .F. )
Local cProtTip := CriaVar('NXH_CTIPO', .F. )
Local aTables := {'AC8','NQ6','NQB','NU3','NWA','SA2','SUA',}

  //                                          Altura x Largura
	DEFINE MSDIALOG oDlg TITLE STR0014 FROM 0,0 TO 200,290  PIXEL // Listar Protocolos
	
 	oPnlTop        := tPanel():New(0,0,'',oDlg,,,,,,0,150)
	oPnlTop:Align  := CONTROL_ALIGN_TOP                                        
	
	@ 008, 010 Say STR0022 Size 100,100 PIXEL OF oPnlTop // Protocolo Inicial 
	
	//                      Alinhamento                                   Tamanho-> Largura x Altura
  oGetProtIni := TGet():New(5,60,{|u|if(PCount()>0,cProtIni:=u,cProtIni)},oPnlTop,80,010,;
	        			          /*"@!"*/,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,'NXH'/*F3*/,'cProtIni',,,,.T. )    

	@ 022, 010 Say STR0023 Size 100,100 PIXEL OF oPnlTop // Protocolo Final
	        			          
  oGetProtFim := TGet():New(20,60,{|u|if(PCount()>0,cProtFim:=u,cProtFim)},oPnlTop,80,010,;
	        			          /*"@!"*/,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,'NXH'/*F3*/,'cProtFim',,,,.T. ) 
	        			          
	@ 036, 010 Say STR0024 Size 100,100 PIXEL OF oPnlTop // Tipo de Protocolo 
	        			          
  oGetPTipo  := TGet():New(35,60,{|u|if(PCount()>0,cProtTip:=u,cProtTip)},oPnlTop,80,010,;
	        			          /*"@!"*/,,0,,,.F.,,.T.,,.F.,,.F.,.F.,,.F.,.F.,'NSO'/*F3*/,'cProtTip',,,,.T. ) 	
	        			                 			          
	@ 052, 030 Say STR0019 Size 100,100 PIXEL OF oPnlTop // Resultado
	@ 063, 030 ComboBox cCbResult Items aCbResult Size 090, 019 Pixel Of oDlg	
	@ 075, 030 Button STR0020  Size 044,012 PIXEL OF oDlg  Action  (lRet := .T. , oDlg:End() )  //"Gerar"
	@ 075, 076 Button STR0021  Size 043,012 PIXEL OF oDlg  Action  (lRet := .F. , oDlg:End() )  //"Cancelar"   
	
	ACTIVATE MSDIALOG oDlg CENTERED
	
	cCbResult := AllTrim( Str( aScan( aCbResult, cCbResult ) ) )
	
	If lRet
		Do Case
			Case cCbResult = '1'  //Impressora
				cOptions := '2'
			Case cCbResult = '3'  //PDF
				cOptions := '6'
			Case cCbResult = '4'  //Excel
				cOptions := '4'
			Otherwise //Tela
				cOptions := '1'
		EndCase
		cOptions := cOptions + ';0;1;'  
		
  	cParams := cProtIni + ';' //Protocolo Inicial
		cParams += cProtFim + ';'	//Protocolo Final
  	cParams += cProtTip + ';'	//Tipo de Protocolo
		
		If lRet
			/*
			CALLCRYS (rpt , params, options), onde:
			rpt = Nome do relatório, sem o caminho.
			params = Parâmetros do relatório, separados por vírgula ou ponto e vírgula. Caso seja marcado este parâmetro, serão desconsiderados os parâmetros marcados no SX1.
			options = Opções para não se mostrar a tela de configuração de impressão , no formato x;y;z;w ,onde:
			x = Impressão em Vídeo(1), Impressora(2), Impressora(3), Excel (4), Excel Tabular(5), PDF(6) e Texto (7) .
			y = Atualiza Dados  ou não(1)
			z = Número de Cópias, para exportação este valor sempre será 1.
			w =Título do Report, para exportação este será o nome do arquivo sem extensão.
			*/
			JCallCrys('JU074A',cParams,cOptions + STR0007,.T.,.F.,.F.,aTables ) // Protocolos
		EndIf
		
	EndIf
	
Return Nil
Return cQuery
                   
//-------------------------------------------------------------------
/*/{Protheus.doc} JAGerAut()
Efetua a chamada da MarkBrowse de faturas (tela de WO de Faturas).

@author Cristina Cintra Santos
@since 24/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JAGerAut()

	JURA141()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA074SET()
Verifica se há faturas marcadas para chamar a tela de opções de Geração
Automática.

@author Cristina Cintra Santos
@since 24/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function JA074SET(oBrowse)
Local aArea      := GetArea()
Local aAreaNXA   := NXA->(GetArea())
Local cMarca		   := oBrowse:Mark()
Local cFiltro    := oBrowse:FWFilter():GetExprADVPL()
Local cDefFiltro := "NXA_TIPO = 'FT' .AND. NXA_SITUAC == '1'"
Local cAux       := ""
Local nCountNXA  := 0
Local lHabilita  := .T.

	If Empty(cFiltro)
		cFiltro += "(NXA_OK == '" + cMarca + "')"
	Else
		cFiltro += " .And. (NXA_OK == '" + cMarca + "')"
	EndIf

	cAux := &( '{|| ' + cFiltro + ' }')
	NXA->( dbSetFilter( cAux, cFiltro ) )
	NXA->( dbSetOrder(1) )
	
	NXA->(DbEval({||nCountNXA++}))
	
	If nCountNXA == 0
		JurMsgErro(STR0026)	 //"Necessário marcar ao menos uma fatura para geração do protocolo." 
	Else
		//Chama a tela para preenchimento do Tipo de Protocolo (obrigatório)
		//e da opção de geração (desabilitado caso tenha sido marcada apenas
		//uma fatura.
		If nCountNXA == 1
			lHabilita := .F.
		EndIf
		JA074OPC(lHabilita)		
	EndIf

	RestArea( aAreaNXA )
	RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} JA074OPC()
Tela para escolha do Tipo de Protocolo e do Tipo de Geração que será 
usado na Geração Automática de Protocolo.

@author Cristina Cintra Santos
@since 27/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA074OPC(lHabilita)
Local oGetTpProt  := Nil
Local oRadioTp    := Nil
Local cGetTpProt  := Criavar( 'NXH_CTIPO' ) 
Local nRadioTp    := 0
Local aParBox     := {}
Local lRet        := .T.
Local nButtons    := 90

Default lHabilita := .T.

	If lHabilita
	
		DEFINE MSDIALOG oDlg TITLE STR0025 FROM 0,0 TO 230,300 PIXEL // "Geração Automática"
	
		oGetTpProt := TJurPnlCampo():New(05,05,60,22,oDlg, , 'NXH_CTIPO',{|| },{|| cGetTpProt := oGetTpProt:Valor},,,,'NSO') //"Tipo de Protocolo"
		oGetTpProt:oCampo:bValid := {|| Empty(Alltrim(oGetTpProt:Valor)) .OR. ExistCpo('NSO',oGetTpProt:Valor,1) }
	
		@ 035,005 TO 080,150 LABEL STR0027 PIXEL OF oDlg //"Tipos de Geração Automática de Protocolo:"
		@ 045,010 Radio oRadioTp Var nRadioTp Items STR0028, STR0029, STR0030 3D Size 150,100 PIXEL OF oDlg //"Protocolo para cada fatura""Protocolo agrupando faturas de mesmo cliente" "Protocolo para todas as faturas marcadas"
	
	Else
		
		DEFINE MSDIALOG oDlg TITLE STR0025 FROM 0,0 TO 120,280 PIXEL // "Geração Automática"
		
		oGetTpProt := TJurPnlCampo():New(05,05,60,22,oDlg, , 'NXH_CTIPO',{|| },{|| cGetTpProt := oGetTpProt:Valor},,,,'NSO') //"Tipo de Protocolo"
	
		nButtons := 35 
		
	EndIf

	@ nButtons,020 Button STR0020 Size 050,012 PIXEL OF oDlg  Action (Iif(JA074VALID(lHabilita, nRadioTp, cGetTpProt) == .T., (	MsgRun(STR0034 , ,{|| lRet := JA074GERA(cGetTpProt,nRadioTp) })), lRet := .F.), IIf(lRet == .T.,oDlg:End(),.F.) ) //"Gerar"
	@ nButtons,080 Button STR0031 Size 050,012 PIXEL OF oDlg  Action (oDlg:End(),lRet == .T.) //"Sair"


	ACTIVATE MSDIALOG oDlg CENTERED 

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA074GERA()
Função para geração automática de Protocolos de Fatura.

@Params    cTpProto      Tipo de Protocolo de Fatura
						nTpGerAut     Tipo de Geração Automática 

@author Cristina Cintra Santos
@since 27/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA074GERA(cTpProto, nTpGerAut)
Local aArea      := GetArea()
Local oModel     := FWLoadModel( "JURA074" )
Local cFiltro    := oBrowse:FWFilter():GetExprADVPL()
Local cMarca		   := oBrowse:Mark()
Local cAux       := ""
Local cDefFiltro := "NXA_TIPO = 'FT' .AND. NXA_SITUAC == '1'"
Local aFaturas   := {}
Local nI
Local nAux       := 0
Local lRet       := .T.
Local lNovoProt  := .T.

Default cTpProto   := ""
Default nTpGerAut  := 0

	If Empty(cFiltro)
		cFiltro += "(NXA_OK == '" + cMarca + "')"
	Else
		cFiltro += " .And. (NXA_OK == '" + cMarca + "')"
	EndIf

	cAux := &( '{|| ' + cFiltro + ' }')
	NXA->( dbSetFilter( cAux, cFiltro ) )
	
	NXA->( dbSetOrder(1) )
	NXA->(DbGoTop())
	While !NXA->(Eof())
		//Escritório, Número, Nome do Contato, Cliente e Loja Pagadores, todos da Fatura
		aAdd(aFaturas, {Alltrim(NXA->NXA_CESCR), NXA->NXA_COD, Alltrim(JurGetDados('SU5',1,xFilial('SU5')+NXA->NXA_CCONT,"U5_CONTAT")), NXA->NXA_CLIPG, NXA->NXA_LOJPG })
		NXA->(dbSkip())
	EndDo

	If nTpGerAut == 1 .Or. nTpGerAut == 0  //"Protocolo para cada fatura"
		For nI := 1 To Len(aFaturas)
			
			oModel:SetOperation(MODEL_OPERATION_INSERT)
			oModel:Activate()

			oModel:SetValue('NXHMASTER',"NXH_CTIPO",cTpProto)
			oModel:SetValue('NXHMASTER',"NXH_CESCR",aFaturas[nI][1] ) 
			oModel:SetValue('NXHMASTER',"NXH_FAT",aFaturas[nI][2] ) 
			oModel:SetValue('NXHMASTER',"NXH_CONTAT",aFaturas[nI][3] )
		
			oModel:SetValue('NXIDETAIL',"NXI_CESCR",aFaturas[nI][1]) 
			oModel:SetValue('NXIDETAIL',"NXI_CFAT",aFaturas[nI][2]) 

			If oModel:VldData()
				oModel:CommitData()
			Else	 
				JurMsgErro( , "JURA074" )
			EndIf

			oModel:Deactivate()

		Next
	
	ElseIf nTpGerAut == 2 //"Protocolo agrupando faturas de mesmo cliente" 
	
		aSort(aFaturas, , , {|X,Y| X[4] + X[5] + X[2] < Y[4] + Y[5] + Y[2]})	
		
		For nI := 1 To Len(aFaturas)
			
			If lNovoProt
				oModel:SetOperation(MODEL_OPERATION_INSERT)
				oModel:Activate()
	
				oModel:SetValue('NXHMASTER',"NXH_CTIPO",cTpProto)
				oModel:SetValue('NXHMASTER',"NXH_CESCR",aFaturas[nI][1] ) 
				oModel:SetValue('NXHMASTER',"NXH_FAT",aFaturas[nI][2] ) 
				oModel:SetValue('NXHMASTER',"NXH_CONTAT",aFaturas[nI][3] )
			EndIf
			
			If !JMdlNewLine(oModel:GetModel('NXIDETAIL'))
				oModel:GetModel('NXIDETAIL'):AddLine()
  		EndIf	
			oModel:SetValue('NXIDETAIL',"NXI_CESCR",aFaturas[nI][1]) 
			oModel:SetValue('NXIDETAIL',"NXI_CFAT",aFaturas[nI][2]) 
			
			nAux := nI+1
			If (nI == Len(aFaturas)) .Or. ( aFaturas[nAux][4] <> aFaturas[nI][4] .Or. aFaturas[nAux][5] <> aFaturas[nI][5] )
				lNovoProt := .T.  
				If oModel:VldData()
					oModel:CommitData()
					oModel:Deactivate()
				Else	 
					JurMsgErro( , "JURA074" )
				EndIf
			Else
					lNovoProt := .F.
			EndIf
		
		Next
	
	ElseIf nTpGerAut == 3 //"Protocolo para todas as faturas marcadas"

		oModel:SetOperation(MODEL_OPERATION_INSERT)
		oModel:Activate()

		oModel:SetValue('NXHMASTER',"NXH_CTIPO",cTpProto)
		oModel:SetValue('NXHMASTER',"NXH_CESCR",aFaturas[1][1] ) 
		oModel:SetValue('NXHMASTER',"NXH_FAT",aFaturas[1][2] ) 
		oModel:SetValue('NXHMASTER',"NXH_CONTAT",aFaturas[1][3] )
		
		For nI := 1 To Len(aFaturas)
			
			If !JMdlNewLine(oModel:GetModel('NXIDETAIL'))
				oModel:GetModel('NXIDETAIL'):AddLine()
  		EndIf	

			oModel:SetValue('NXIDETAIL',"NXI_CESCR",aFaturas[nI][1]) 
			oModel:SetValue('NXIDETAIL',"NXI_CFAT",aFaturas[nI][2])

		Next	 
	
		If oModel:VldData()
			oModel:CommitData()
		Else	 
			JurMsgErro( , "JURA074" )
		EndIf

		oModel:Deactivate()

	EndIf

	NXA->(DbGoTop())
	While !NXA->(Eof())
		RecLock('NXA', .F.)
		NXA->NXA_OK := Space(TamSX3("NX0_OK")[1]) // Limpa a marca
		NXA->(MsUnlock())
		NXA->(DbCommit())
		NXA->(dbSkip())
	EndDo

	cAux := &( "{|| "+cDefFiltro+" }")  //Retorna o Filtro padrão 
	NXA->( dbSetFilter( cAux, cDefFiltro ) )
	
//oBrowse:SetFilterDefault( cDefFiltro )
	oBrowse:Refresh() 
	oBrowse:GoTop()
	
	oModel:Deactivate()  

	RestArea( aArea )
		
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA074VALID()
Valida o preenchimento do Tipo de Protocolo e da opção de geração 
automática.

@author Cristina Cintra Santos
@since 27/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA074VALID(lHabilita, nRadioTp, cGetTpProt)
Local lRet := .T.

Default nRadioTp   := 0
Default cGetTpProt := ""

	If lHabilita .And. (Empty(nRadioTp) .Or. Empty(cGetTpProt))
		lRet := .F.
		JurMsgErro(STR0032) //"Necessário preencher o tipo de protocolo e o tipo de Geração Automática!"
	ElseIf !lHabilita .And. Empty(cGetTpProt)	
		lRet := .F.
		JurMsgErro(STR0033) //"Necessário preencher o tipo de Geração Automática!"
	EndIf

Return lRet