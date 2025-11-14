#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TMSA155.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} TMSA155()
Tela de Recursos
@author  Gustavo Krug
@since   08/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function TMSA155(cCampF3)
Local   aCoors  := FWGetDialogSize( oMainWnd )
Local   oPnlUpL, oPnlUpR, oPnlMidL, oPnlMidR, oPnlDownL, oPnlDownR
Local   oFWLayer
Local   aColBr1 := {}
Local   aColBr2 := {}
Local   aColBr3 := {}
Local   aColBr4 := {}
Local   aColBr5 := {}
Local   aColBr6 := {}
Local   lRet := .T.
Static  oBrwUpL, oBrwUpR, oBrwMidL, oBrwMidR, oBrwDownL, oBrwDownR
Private oTimer := nil
Private oDlgPrinc

Default cCampF3 := ''

	Define MsDialog oDlgPrinc Title STR0001 From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel
	
	Iif(type('cTM154Ret') != 'U', cTM154Ret := '',)
	
    //Cria o conteiner onde serão colocados os browses
    oFWLayer := FWLayer():New()
    oFWLayer:Init( oDlgPrinc, .F., .T. )

    //Painel Superior
    oFWLayer:AddLine( 'UP', 33, .F. )                       // Cria uma linha com 33% da tela
    oFWLayer:AddCollumn( 'UPLEFT' , 50, .T., 'UP' )         // Na linha criada no topo do conteiner, cria uma coluna com 50% da tamanho para o lado esquerdo
    oFWLayer:AddCollumn( 'UPRIGHT', 50, .T., 'UP' )         // Na linha criada no topo do conteiner, cria uma coluna com 50% da tamanho para o lado direito
    oPnlUpL := oFWLayer:GetColPanel( 'UPLEFT' , 'UP' )      // Pega o objeto do conteiner
    oPnlUpR := oFWLayer:GetColPanel( 'UPRIGHT', 'UP' )      // Pega o objeto do conteiner

    //Painel Central
    oFWLayer:AddLine( 'CENTER', 33, .F. )                    // Cria uma linha com 33% da tela
    oFWLayer:AddCollumn( 'MIDLEFT' ,  50, .T., 'CENTER' )    // Na linha criada no centro do conteiner, cria uma coluna com 50% da tamanho para o lado esquerdo
    oFWLayer:AddCollumn( 'MIDRIGHT',  50, .T., 'CENTER' )    // Na linha criada no centro do conteiner, cria uma coluna com 50% da tamanho para o lado direito
    oPnlMidL := oFWLayer:GetColPanel('MIDLEFT' , 'CENTER')   // Pega o objeto do conteiner
    oPnlMidR := oFWLayer:GetColPanel('MIDRIGHT', 'CENTER')   // Pega o objeto do conteiner

    //Painel Inferior
    oFWLayer:AddLine( 'DOWN', 34, .F. )                      // Cria uma linha com 33% da tela
    oFWLayer:AddCollumn( 'DOWNLEFT' ,  50, .T., 'DOWN' )     // Na linha criada no bottom do conteiner, cria uma coluna com 50% da tamanho para o lado esquerdo
    oFWLayer:AddCollumn( 'DOWNRIGHT',  50, .T., 'DOWN' )     // Na linha criada no bottom do conteiner, cria uma coluna com 50% da tamanho para o lado direiro
    oPnlDownL := oFWLayer:GetColPanel( 'DOWNLEFT' , 'DOWN' ) // Pega o objeto do conteiner
    oPnlDownR := oFWLayer:GetColPanel( 'DOWNRIGHT', 'DOWN' ) // Pega o objeto do conteiner

    //Monta Browses
    
    oBrwUpL:= FWMBrowse():New()
    oBrwUpL:SetOwner( oPnlUpL ) 
    oBrwUpL:SetDescription( STR0002 + STR0005 ) //Próprios Disponíveis
    oBrwUpL:SetMenuDef( '' )                   
    oBrwUpL:DisableDetails()
    oBrwUpL:DisableLocate()
    oBrwUpL:DisableReport()
    oBrwUpL:SetLineHeight(15)
    oBrwUpL:SetDataQuery(.T.)
    oBrwUpL:SetQuery(T155QryBrw('1', cCampF3)) //Monta query para exibição do browse
    oBrwUpL:SetAlias( 'DA3TMP1' )
    aColBr1 := T155Column('1') //Cria colunas a serem exibidas no browse
    oBrwUpL:SetColumns(aColBr1)
    oBrwUpL:SetProfileID( '1' )
    oBrwUpL:SetDoubleClick({||Iif(!Empty(cCampF3),TM154Dbclq('DA3TMP1'),)})
    oBrwUpL:Activate()

    oBrwUpR:= FWMBrowse():New()
    oBrwUpR:SetOwner( oPnlUpR )
    oBrwUpR:SetDescription( STR0002 + STR0006 ) //Próprios em Trânsito 
    oBrwUpR:SetMenuDef( '' )
    oBrwUpR:DisableDetails()
    oBrwUpR:DisableLocate()                       
    oBrwUpR:DisableReport()
    oBrwUpR:SetLineHeight(15)
    oBrwUpR:SetDataQuery(.T.)
    oBrwUpR:SetQuery(T155QryBrw('2', cCampF3)) //Monta query para exibição do browse
    oBrwUpR:SetAlias( 'DA3TMP2' )
    aColBr2 := T155Column('2') //Cria colunas a serem exibidas no browse
    oBrwUpR:SetColumns(aColBr2)
    oBrwUpR:SetProfileID( '2' )
    oBrwUpR:SetDoubleClick({||Iif(!Empty(cCampF3),TM154Dbclq('DA3TMP2'),)})
    oBrwUpR:Activate()

    oBrwMidL:= FWMBrowse():New()
    oBrwMidL:SetOwner( oPnlMidL )
    oBrwMidL:SetDescription( STR0003 + STR0005 ) //Terceiros Disponíveis
    oBrwMidL:SetMenuDef( '' )
    oBrwMidL:DisableDetails()
    oBrwMidL:DisableLocate()                    
    oBrwMidL:DisableReport()
    oBrwMidL:SetLineHeight(15) 
    oBrwMidL:SetDataQuery(.T.)
    oBrwMidL:SetQuery(T155QryBrw('3', cCampF3)) //Monta query para exibição do browse
    oBrwMidL:SetAlias( 'DA3TMP3' )
    aColBr3 := T155Column('3') //Cria colunas a serem exibidas no browse
    oBrwMidL:SetColumns(aColBr3)
    oBrwMidL:SetProfileID( '3' )
    oBrwMidL:SetDoubleClick({||Iif(!Empty(cCampF3),TM154Dbclq('DA3TMP3'),)})
    oBrwMidL:Activate()
    
    oBrwMidR:= FWMBrowse():New()
    oBrwMidR:SetOwner( oPnlMidR )
    oBrwMidR:SetDescription( STR0003 + STR0006 ) //Terceiros em Trânsito
    oBrwMidR:SetMenuDef( '' )
    oBrwMidR:DisableDetails()
    oBrwMidR:DisableLocate()                      
    oBrwMidR:DisableReport()
    oBrwMidR:SetLineHeight(15) 
    oBrwMidR:SetDataQuery(.T.)
    oBrwMidR:SetQuery(T155QryBrw('4', cCampF3)) //Monta query para exibição do browse
    oBrwMidR:SetAlias( 'DA3TMP4' )
    aColBr4 := T155Column('4') //Cria colunas a serem exibidas no browse
    oBrwMidR:SetColumns(aColBr4)
    oBrwMidR:SetProfileID( '4' )
    oBrwMidR:SetDoubleClick({||Iif(!Empty(cCampF3),TM154Dbclq('DA3TMP4'),)})
    oBrwMidR:Activate()

    oBrwDownL:= FWMBrowse():New()
    oBrwDownL:SetOwner( oPnlDownL )
    oBrwDownL:SetDescription( STR0004 + STR0005 ) //Agregados Disponíveis
    oBrwDownL:SetMenuDef( '' )
    oBrwDownL:DisableDetails()
    oBrwDownL:DisableLocate() 
    oBrwDownL:DisableReport()                                      
    oBrwDownL:SetLineHeight(15) 
    oBrwDownL:SetDataQuery(.T.)
    oBrwDownL:SetQuery(T155QryBrw('5', cCampF3)) //Monta query para exibição do browse
    oBrwDownL:SetAlias( 'DA3TMP5' )
    aColBr5 := T155Column('5') //Cria colunas a serem exibidas no browse
    oBrwDownL:SetColumns(aColBr5) 
    oBrwDownL:SetProfileID( '5' )
    oBrwDownL:SetDoubleClick({||Iif(!Empty(cCampF3),TM154Dbclq('DA3TMP5'),)})
    oBrwDownL:Activate()
 
    oBrwDownR:= FWMBrowse():New()
    oBrwDownR:SetOwner( oPnlDownR )
    oBrwDownR:SetDescription( STR0004 + STR0006 ) //Agregados em Trânsito
    oBrwDownR:SetMenuDef( '' )
    oBrwDownR:DisableDetails()
    oBrwDownR:DisableLocate() 
    oBrwDownR:DisableReport()                   
    oBrwDownR:SetLineHeight(15) 
    oBrwDownR:SetDataQuery(.T.)
    oBrwDownR:SetQuery(T155QryBrw('6', cCampF3)) //Monta query para exibição do browse
    oBrwDownR:SetAlias( 'DA3TMP6' )
    aColBr6 := T155Column('6') //Cria colunas a serem exibidas no browse
    oBrwDownR:SetColumns(aColBr6) 
    oBrwDownR:SetProfileID( '6' )
    oBrwDownR:SetDoubleClick({||Iif(!Empty(cCampF3),TM154Dbclq('DA3TMP6'),)})
    oBrwDownR:Activate()
    
    
    //Se for via tela menu, ativa o timer. Se for via F3 de campos, não deve ativar
    If Empty(cCampF3)    	
    	SetKey(VK_F12,{ ||TMA155Par(.T.)} )
    	
    	TMA155Par(.F.)    	
    EndIf    

    Activate MsDialog oDlgPrinc Center
	
	oBrwUpL:DeActivate()
	oBrwUpR:DeActivate()
	oBrwMidL:DeActivate()
	oBrwMidR:DeActivate()
	oBrwDownL:DeActivate()
	oBrwDownR:DeActivate()
	
	FwFreeObj(oBrwUpL)
	FwFreeObj(oBrwUpR)
	FwFreeObj(oBrwMidL)
	FwFreeObj(oBrwMidR)
	FwFreeObj(oBrwDownL)
	FwFreeObj(oBrwDownR)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} T155Column()
Cria colunas a serem exibidas no browse
@author  Gustavo Krug
@since   08/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function T155Column(cBrw)
Local aColumns := {}
Local cArea   := 'DA3TMP' + cBrw

    //Filial Atual
    AAdd(aColumns,FWBrwColumn():New())  
    aColumns[Len(aColumns)]:SetData( {||(cArea)->DA3_FILATU} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('DA3_FILATU','X3_TITULO')) // Título da coluna 

    //Codigo Veículo
    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cArea)->DA3_COD} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('DA3_COD','X3_TITULO')) // Título da coluna
    
    //Placa
    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cArea)->DA3_PLACA} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('DA3_PLACA','X3_TITULO')) // Título da coluna

    //Tipo Veículo
    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cArea)->DUT_DESCRI} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('DA3_TIPVEI','X3_TITULO')) // Título da coluna

    //Motorista
    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cArea)->DA4_NOME} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('DA3_MOTORI','X3_TITULO')) // Título da coluna 
    
    //Proprietário
    AAdd(aColumns,FWBrwColumn():New())
    aColumns[Len(aColumns)]:SetData( {||(cArea)->A2_NOME} ) // Dado que irá popular o campo
    aColumns[Len(aColumns)]:SetTitle(GetSx3Cache('DA3_CODFOR','X3_TITULO')) //Título da coluna 

Return aColumns


//-------------------------------------------------------------------
/*/{Protheus.doc} T155QryBrw()
Retorna query para montar browse
@author  Gustavo Krug  
@since   08/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Static Function T155QryBrw(cBrw, cCampF3)
Local cQuery := ''
Local cAliasQry := GetNextAlias()
Local cDbType := TCGetDB()
Local cFNull := ''

	Do Case
        Case cDbType $ "DB2/POSTGRES"
            cFNull	:= "COALESCE"
        Case cDbType $ "ORACLE/INFORMIX"
            cFNull	:= "NVL"
        Otherwise
            cFNull	:= "ISNULL"
	EndCase
 

    If cBrw == '1' //Próprios Disponíveis
        cQuery := " SELECT DA3_FILATU, DA3_COD, DA3_PLACA, DUT_DESCRI ," + cFNull + "(DA4_NOME,' ') DA4_NOME, A2_NOME "
        cQuery += " FROM " 		 + RetSqlName("DA3") + " DA3TMP1 "
        cQuery += " INNER JOIN " + RetSqlName("DUT") + " ON DA3_TIPVEI = DUT_TIPVEI "
        cQuery += " LEFT JOIN " + RetSqlName("DA4") + " ON DA3_MOTORI = DA4_COD "
        cQuery += " INNER JOIN " + RetSqlName("SA2") + " ON DA3_CODFOR = A2_COD "
        cQuery += " WHERE 		DA3TMP1.DA3_FILIAL = '" + xFilial('DA3') + "' "
        cQuery += " AND 		DA3TMP1.DA3_GSTDMD = '1' "
        cQuery += " AND 		DA3TMP1.DA3_FROVEI = '1' "
        cQuery += " AND 		DA3TMP1.DA3_STATUS <> '3' "
        cQuery += " AND 		DA3TMP1.DA3_ATIVO = '1' "
        If cCampF3 == "DL9_CODVEI"
        	cQuery += " AND 		DUT_CATVEI IN ('1', '2', '4', '5') "
        ElseIf cCampF3 == "DL9_CODRB"
        	cQuery += " AND 		DUT_CATVEI = '3' "
        EndIf
        cQuery += " AND 		DA3TMP1.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
    ElseIf cBrw == '2' //Próprios em Trânsito
        cQuery := " SELECT DA3_FILATU, DA3_COD, DA3_PLACA, DUT_DESCRI ," + cFNull + "(DA4_NOME,' ') DA4_NOME, A2_NOME "
        cQuery += " FROM " 		 + RetSqlName("DA3") + " DA3TMP2 "
        cQuery += " INNER JOIN " + RetSqlName("DUT") + " ON DA3_TIPVEI = DUT_TIPVEI "
        cQuery += " LEFT JOIN " + RetSqlName("DA4") + " ON DA3_MOTORI = DA4_COD "
        cQuery += " INNER JOIN " + RetSqlName("SA2") + " ON DA3_CODFOR = A2_COD "
        cQuery += " WHERE 		DA3TMP2.DA3_FILIAL = '" + xFilial('DA3') + "' "
        cQuery += " AND 		DA3TMP2.DA3_GSTDMD = '1' "
        cQuery += " AND 		DA3TMP2.DA3_FROVEI = '1' "
        cQuery += " AND 		DA3TMP2.DA3_STATUS = '3' "
        cQuery += " AND 		DA3TMP2.DA3_ATIVO = '1' "
        If cCampF3 == "DL9_CODVEI"
        	cQuery += " AND 		DUT_CATVEI IN ('1', '2', '4', '5') "
        ElseIf cCampF3 == "DL9_CODRB"
        	cQuery += " AND 		DUT_CATVEI = '3' "
        EndIf
        cQuery += " AND 		DA3TMP2.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
    ElseIf cBrw == '3' //Terceiros Disponíveis
        cQuery := " SELECT DA3_FILATU, DA3_COD, DA3_PLACA, DUT_DESCRI ," + cFNull + "(DA4_NOME,' ') DA4_NOME, A2_NOME "
        cQuery += " FROM " 		 + RetSqlName("DA3") + " DA3TMP3 "
        cQuery += " INNER JOIN " + RetSqlName("DUT") + " ON DA3_TIPVEI = DUT_TIPVEI "
        cQuery += " LEFT JOIN " + RetSqlName("DA4") + " ON DA3_MOTORI = DA4_COD "
        cQuery += " INNER JOIN " + RetSqlName("SA2") + " ON DA3_CODFOR = A2_COD "
        cQuery += " WHERE 		DA3TMP3.DA3_FILIAL = '" + xFilial('DA3') + "' "
        cQuery += " AND 		DA3TMP3.DA3_GSTDMD = '1' "
        cQuery += " AND 		DA3TMP3.DA3_FROVEI = '2' " 
        cQuery += " AND 		DA3TMP3.DA3_STATUS <> '3' "
        cQuery += " AND 		DA3TMP3.DA3_ATIVO = '1' "
        If cCampF3 == "DL9_CODVEI"
        	cQuery += " AND 		DUT_CATVEI IN ('1', '2', '4', '5') "
        ElseIf cCampF3 == "DL9_CODRB"
        	cQuery += " AND 		DUT_CATVEI = '3' "
        EndIf
        cQuery += " AND 		DA3TMP3.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
    ElseIf cBrw == '4' //Terceiros em Trânsito
        cQuery := " SELECT DA3_FILATU, DA3_COD, DA3_PLACA, DUT_DESCRI ," + cFNull + "(DA4_NOME,' ') DA4_NOME, A2_NOME "
        cQuery += " FROM " 		 + RetSqlName("DA3") + " DA3TMP4 "
        cQuery += " INNER JOIN " + RetSqlName("DUT") + " ON DA3_TIPVEI = DUT_TIPVEI "
        cQuery += " LEFT JOIN " + RetSqlName("DA4") + " ON DA3_MOTORI = DA4_COD "
        cQuery += " INNER JOIN " + RetSqlName("SA2") + " ON DA3_CODFOR = A2_COD "
        cQuery += " WHERE 		DA3TMP4.DA3_FILIAL = '" + xFilial('DA3') + "' "
        cQuery += " AND 		DA3TMP4.DA3_GSTDMD = '1' "
        cQuery += " AND 		DA3TMP4.DA3_FROVEI = '2' "
        cQuery += " AND 		DA3TMP4.DA3_STATUS = '3' "
        cQuery += " AND 		DA3TMP4.DA3_ATIVO = '1' "
        If cCampF3 == "DL9_CODVEI"
        	cQuery += " AND 		DUT_CATVEI IN ('1', '2', '4', '5') "
        ElseIf cCampF3 == "DL9_CODRB"
        	cQuery += " AND 		DUT_CATVEI = '3' "
        EndIf
        cQuery += " AND 		DA3TMP4.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
    ElseIf cBrw == '5' //Agregados Disponíveis
        cQuery := " SELECT DA3_FILATU, DA3_COD, DA3_PLACA, DUT_DESCRI ," + cFNull + "(DA4_NOME,' ') DA4_NOME, A2_NOME "
        cQuery += " FROM " 		 + RetSqlName("DA3") + " DA3TMP5 "
        cQuery += " INNER JOIN " + RetSqlName("DUT") + " ON DA3_TIPVEI = DUT_TIPVEI "
        cQuery += " LEFT JOIN " + RetSqlName("DA4") + " ON DA3_MOTORI = DA4_COD "
        cQuery += " INNER JOIN " + RetSqlName("SA2") + " ON DA3_CODFOR = A2_COD "
        cQuery += " WHERE 		DA3TMP5.DA3_FILIAL = '" + xFilial('DA3') + "' "
        cQuery += " AND 		DA3TMP5.DA3_GSTDMD = '1' "
        cQuery += " AND 		DA3TMP5.DA3_FROVEI = '3' "
        cQuery += " AND 		DA3TMP5.DA3_STATUS <> '3' "
        cQuery += " AND 		DA3TMP5.DA3_ATIVO = '1' "
        If cCampF3 == "DL9_CODVEI"
        	cQuery += " AND 		DUT_CATVEI IN ('1', '2', '4', '5') "
        ElseIf cCampF3 == "DL9_CODRB"
        	cQuery += " AND 		DUT_CATVEI = '3' "
        EndIf
        cQuery += " AND 		DA3TMP5.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
    ElseIf cBrw == '6' //Agregados em Trânsito
        cQuery := " SELECT DA3_FILATU, DA3_COD, DA3_PLACA, DUT_DESCRI ," + cFNull + "(DA4_NOME,' ') DA4_NOME, A2_NOME "
        cQuery += " FROM " 		 + RetSqlName("DA3") + " DA3TMP6 "
        cQuery += " INNER JOIN " + RetSqlName("DUT") + " ON DA3_TIPVEI = DUT_TIPVEI "
        cQuery += " LEFT JOIN " + RetSqlName("DA4") + " ON DA3_MOTORI = DA4_COD "
        cQuery += " INNER JOIN " + RetSqlName("SA2") + " ON DA3_CODFOR = A2_COD "
        cQuery += " WHERE 		DA3TMP6.DA3_FILIAL = '" + xFilial('DA3') + "' "
        cQuery += " AND 		DA3TMP6.DA3_GSTDMD = '1' "
        cQuery += " AND 		DA3TMP6.DA3_FROVEI = '3' "
        cQuery += " AND 		DA3TMP6.DA3_STATUS = '3' "
        cQuery += " AND 		DA3TMP6.DA3_ATIVO = '1' "
        If cCampF3 == "DL9_CODVEI"
        	cQuery += " AND 		DUT_CATVEI IN ('1', '2', '4', '5') "
        ElseIf cCampF3 == "DL9_CODRB"
        	cQuery += " AND 		DUT_CATVEI = '3' "
        EndIf
        cQuery += " AND 		DA3TMP6.D_E_L_E_T_ = ' ' "
        cQuery := ChangeQuery(cQuery)
        dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
    EndIf

    (cAliasQry)->(dbCloseArea())

Return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} TM154Dbclq
Double clique no registro 
@author  Ruan Ricardo Salvador  
@since   14/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
Function TM154Dbclq(cAliasTemp)
	If type('cTM154Ret') != 'U'
		cTM154Ret := (cAliasTemp)->DA3_COD
		oDlgPrinc:End()
	EndIf
Return

/*/{Protheus.doc} TMA155Par
//Executa o pergunte para o tempo
@author Wander Horongoso
@since 18/05/2018
@version 12.1.17
@param
lShow: indica se o pergunte será exibido em tela
/*/
Function TMA155Par(lShow)
Local lRet := .F.
	 
	lRet := Pergunte('TMSA155', lShow) 
	If lRet .Or. !lShow
		If ValType(oTimer) == 'U'
			oTimer := TTimer():New(,,oDlgPrinc)
		EndIf
		
		oTimer:DeActivate()
		oTimer:nInterval := MV_PAR01*60*1000
		oTimer:bAction := {|| TMA155Refr() }
		oTimer:Activate()
	EndIf
   	
Return nil


/*/{Protheus.doc} TMA155Refr
/Faz o refresh da tela e atualiza os grids

Parâmetros:
oBrowse: browse que seá atualizado.
@author Wander Horongoso
@since 18/05/2018
@version 12.1.17
/*/

Function TMA155Refr()

	oBrwUpL:SetQuery(T155QryBrw('1', ''))
	oBrwUpL:Refresh()
	oBrwUpR:SetQuery(T155QryBrw('2', ''))
	oBrwUpR:Refresh()
	oBrwMidL:SetQuery(T155QryBrw('3', ''))
	oBrwMidL:Refresh()
	oBrwMidR:SetQuery(T155QryBrw('4', ''))
	oBrwMidR:Refresh()
	oBrwDownL:SetQuery(T155QryBrw('5', ''))
	oBrwDownL:Refresh()
	oBrwDownR:SetQuery(T155QryBrw('6', ''))
	oBrwDownR:Refresh()
	
Return nil
