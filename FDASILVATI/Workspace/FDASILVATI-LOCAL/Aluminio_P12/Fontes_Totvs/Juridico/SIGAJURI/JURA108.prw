#INCLUDE "JURA108.CH"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE "TBICONN.CH"         

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA108
Exportação personalizada

@author Juliana Iwayama Velho
@since 09/12/09
@version 1.0
/*/
//-------------------------------------------------------------------

Function JURA108(oLista)
Local aListBox1 := {}
Local aListBox2 := {}
Local aCodPesq  := {}
Local oGrupList := Nil
Local oDlg      := Nil
Local aP1
Local aP2
Local aP3
Local aP4
Local nI
Local cTipoAs    := JurGetDados('NSZ', 1, GetListaImp(oLista,"NQ3_FILORI") + GetListaImp(oLista,"NQ3_CAJURI") ,'NSZ_TIPOAS')
Local lTitNuz    := IIF(SUPERGETMV("MV_JEXPPTA", .T. , "2")=="1",.T.,.F.)
Local cAnoMes    := ""
Local aValores   := {}
Local lAnoMes    := (SuperGetMV('MV_JVLHIST',, '2') == '1')
Local lTemAnoMes := .F.
Local aAreaSX2   := SX2->( GetArea() )

Static CAMPOSNAOCONFIG := 'NT9_CNOMEA|NT9_CNOMEP'

SX2->( dbSetOrder( 1 ) ) //X2_CHAVE
If SX2->( dbSeek( 'NYZ' ) ) 
	cAnoMes    := Space(TamSx3('NYZ_ANOMES')[1])
	lTemAnoMes := .T. //Caso tenha o campo no dicionário será liberado na tela para uso
EndIf

If LEN(oLista:aCols) > 0 
	
	DEFINE MSDIALOG oDlg TITLE STR0002 FROM C(0),C(0) TO C(485),C(785) PIXEL
	
	// Cria Componentes Padroes do Sistema 
	@ C(006),C(010) Say    STR0034 Size C(115),C(007) COLOR CLR_BLACK PIXEL OF oDlg	
	@ C(030),C(010) Say    STR0001 Size C(115),C(007) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(030),C(200) Say    STR0003 Size C(106),C(008) COLOR CLR_BLACK PIXEL OF oDlg
	@ C(060),C(150) Button STR0004 Size C(045),C(012) PIXEL OF oDlg Action oGrupList:AllToSel ()	
	@ C(080),C(150) Button STR0005 Size C(045),C(012) PIXEL OF oDlg Action oGrupList:OneToSel ()
	@ C(100),C(150) Button STR0007 Size C(045),C(012) PIXEL OF oDlg Action oGrupList:OneToDisp ()
	@ C(120),C(150) Button STR0008 Size C(045),C(012) PIXEL OF oDlg Action oGrupList:AllToDisp()
	@ C(080),C(340) Button STR0009 Size C(050),C(012) PIXEL OF oDlg Action oGrupList:MoveUp()
	@ C(100),C(340) Button STR0010 Size C(050),C(012) PIXEL OF oDlg Action oGrupList:MoveDown()	
	If lTemAnoMes
		@ C(130),C(340) Say    STR0062 Size C(106),C(008) COLOR CLR_BLACK PIXEL OF oDlg  //"Ano-Mês Atualização:"
		@ C(140),C(340) MsGet  oAnoMes Var cAnoMes WHEN JA108WaMes(aValores,oGrupList:aCmpSel,lAnoMes) VALID .T. Size 50,8 Pixel Of oDlg
		@ C(224),C(282) Button STR0011 Size C(050),C(012) PIXEL OF oDlg Action MsgRun(STR0044,STR0013,{|| IIF(JA108Vld(lAnoMes,cAnoMes,aValores, oGrupList),JA108GREXP(oLista,oGrupList:GetCmpSel(),oGrupList:GetConfig(),cAnoMes),) })
	Else
		@ C(224),C(282) Button STR0011 Size C(050),C(012) PIXEL OF oDlg Action MsgRun(STR0044,STR0013,{|| JA108GREXP(oLista,oGrupList:GetCmpSel(),oGrupList:GetConfig()) })
	EndIf
	@ C(224),C(340) Button STR0012 Size C(050),C(012) PIXEL OF oDlg Action oDlg:End()
	
	oGrupList := JurLstBoxD():New()
	//Habilita pesquisa por título dos campos disponíveis e renomear títulos dos campos selecionados
	oGrupList:SetEnabSch(.T.)
	oGrupList:SetEnabRen(.T.)
                   
	oGrupList:SetPosCmbTabela( {015,010,133,007} )
	oGrupList:SetCmbTabela(JA108Tabs(cTipoAs, lTitNuz))	 
    oGrupList:SetSelectTab( { |x|JA108Lista(x, cTipoAs) } ) 
    oGrupList:SetRemove( { |x|JA108Orig(x) } )    

	//Habilita as opções de configuração
	oGrupList:SetEnabConfig(.T.)
	If oGrupList:GetEnabConfig()	
		
		@ C(200),C(010) Say    STR0033 Size C(115),C(007) COLOR CLR_BLACK PIXEL OF oDlg
		If JA162AcRst('12',4)
			@ C(207),C(150) Button STR0032 Size C(045),C(012) PIXEL OF oDlg Action JA108NVCFG(oGrupList:GetCmpSel(),oGrupList,2,cTipoAs)              	
		EndIf
		If JA162AcRst('12',3)
			@ C(207),C(340) Button STR0020 Size C(050),C(012) PIXEL OF oDlg Action JA108NVCFG(oGrupList:GetCmpSel(),oGrupList,1,cTipoAs)              
		EndIf			
		   
		//Coordenadas do combo e get da configuração
		oGrupList:SetPosCmbConfig( {208,010,133,007} )
		oGrupList:SetCmbConfig(JA108Confg(cTipoAs, lTitNuz))	
	  oGrupList:SetPosGetNewConfig( {208,200,133,007} )
	  
    oGrupList:SetNewConfig(CriaVar('NQ5_DESC'))	
    oGrupList:SetSelect( { |x|JA108AtCps(x) } ) 

	EndIf
	
	//Coordenadas do get e button da pesquisa
	oGrupList:SetPosGetSearch( {186,010,133,007} )
	oGrupList:SetPosBtnSearch( {184,150,045,012} )
	
	//Coordenadas do get e button de renomeio
	oGrupList:SetPosGetRename( {186,200,133,007} )
	oGrupList:SetPosBtnRename( {184,340,050,012} )

	//Array de campos disponíveis e coordenadas
	oGrupList:SetCmpDisp(aListBox1)
	oGrupList:SetPosCmpDisp( {038,010,133,140} )    
	
	//Array de campos selecionados e coordenadas
	oGrupList:SetCmpSel(aListBox2)
	oGrupList:SetPosCmpSel( {038,200,133,140} )
	oGrupList:SetDlgWin( oDlg )
	oGrupList:Activate() 
	
	If NW8->(FieldPos('NW8_CAMPH')) > 0 .And. lAnoMes
		aValores := JA108NW8()
	Endif
	
	ACTIVATE MSDIALOG oDlg CENTERED
		
EndIf

RestArea( aAreaSX2 )

Return(.F.)

STatic Function C(nT)
Return nT 

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108Lista
Atualiza o array de campos disponíveis para exportação
Uso Geral. 

@param oGrupList    Objeto da lista		    		    				    
@return aLista	    Lista de campos

@author Juliana Iwayama Velho
@since 05/01/10
@version 1.0
/*/
//-------------------------------------------------------------------  
Function JA108Lista( oGrupList, cTipoAs )
Local aLista   := {}
Local aTab     := {}
Local aCamps   := {}
Local aFormulas:= {}
Local aExporta := oGrupList:GetCmpSel()
Local cTabela  := oGrupList:GetTabela()
Local cConfig  := oGrupList:GetConfig()
Local aArea    := GetArea()
Local aAreaNQ0 := NQ0->( GetArea() )
Local aAreaNQ2 := NQ2->( GetArea() )
Local lInsere  := .F.
Local nI, nJ, nCt, nPos
Local cNQ2Cod  := ""

If !Empty(cTabela)
	
	NQ0->(DBSetOrder(1))
	
	If NQ0->(DBSeek(xFILIAL('NQ0') + cTabela))
		
		nCt := 0
		
		NQ2->( dbSetOrder( 2 ) )
		NQ2->( dbSeek( xFilial( 'NQ2' ) + NQ0->NQ0_TABELA) )
		
		While !NQ2->( EOF() ) .AND. xFilial( 'NQ2' ) + NQ0->NQ0_TABELA == NQ2->NQ2_FILIAL + NQ2->NQ2_TABELA
			If NQ0->NQ0_APELID == NQ2->NQ2_APELID
				nCt := nCt + 1
				cNQ2Cod := NQ2->NQ2_COD
			Endif
			NQ2->( dbSkip() )
		End
		
		// Alterar aTab para que o mesmo traga o nome 		
		//aTab := JA108Camps( NQ0->NQ0_TABELA, NQ0->NQ0_APELID, nCt > 0, cTipoAs ) 
		aCamps := JA108Camps( NQ0->NQ0_TABELA, NQ0->NQ0_APELID, nCt > 0, cTipoAs, cNQ2Cod )
		
		aTab := aCamps[1]
		aFormulas := aCamps[2]
		
		// Copia o conteudo do Array aTab para o array aLista (Campos)
		For nI:= 1 to Len(aTab)    
			aAdd(aLista,aTab[nI])			  
		Next
		// Copia o conteudo do Array aFormulas para o array aLista (Formulas)
		For nI:= 1 to Len(aFormulas)    
			aAdd(aLista,aFormulas[nI])			  
		Next
		
		//Exclui os campos selecionados da lista dos disponíveis
		If !Empty( aExporta )
			For nJ := 1 To Len (aExporta)
				If(Len (aExporta[nJ]) > 5) //Verifica se é uma formula			
					nPos := aScan( aLista, { |x| x[3] == aExporta[nJ][3] .AND. x[7] == aExporta[nJ][7]} )
				Else
					nPos := aScan( aLista, { |x| x[2] == aExporta[nJ][2]} )
				EndIf
					If nPos <> 0
						aDel(aLista, nPos)
						aSize(aLista, LEN(aLista)-1)
					EndIf
			Next
		EndIf
		
	EndIf
	
EndIf

RestArea(aAreaNQ0)
RestArea(aAreaNQ2)
RestArea(aArea)

Return aLista

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108Camps            
Gera a lista de campos disponíveis para exportação
Uso Geral. 
		    				    
@param  cTabela     Nome da tabela
@param  cNomeAp     Nome do apelido
@param  lApelido    Se o apelido será ou não usado

@return aCampos	    Lista de campos

@author Juliana Iwayama Velho
@since 26/12/09
@version 1.0
/*/
//-------------------------------------------------------------------  
Static Function JA108Camps( cTabela, cNomeAp, lApelido, cTipoAs, cNQ2Cod )
Local lTitNuz    := IIF(SUPERGETMV("MV_JEXPPTA", .T. , "2")=="1",.T.,.F.)
Local cQuery     := JA108SQL(cTipoAs,lTitNuz)
Local cQueryForm := JA108Formu( )
Local cNomeTab   := ""
Local cApelido   := ""
Local cTabelas   := ""
Local aCampos    := {}
Local aInfCampos := {}
Local aCampos2   := {}
Local aFormulas  := {} 
Local aTabNiveis := JA108TabF(3)
Local cAlias     := GetNextAlias()
Local aArea      := GetArea()
Local aAreaNQ2   := NQ2->( GetArea() )
Local aAreaNQV   := NQV->( GetArea() )
Local aAreaSX3   := SX3->( GetArea() )
Local aAreaNZJ   := NZJ->( GetArea() )
Local nI         := 0
Local aRestNuz   := {}
Local cTitulo    := ''
Local lTabCfg    := J108CfgTab(cTabela, cTipoAs) //Configuração da tabela. Se uma tabela não é configurável, todos os campos devem ser exibidos
Local aRestNuzV  :={}
Local cDescCampo := ''


Default lApelido := .F.
Default cNomeAp  := ''

If lTitNuz
	aRestNuz := J108NuzCpo(cTipoAs)
Endif
		
dbSelectArea( 'SX3' )
SX3->( dbSetOrder( 1 ) )
SX3->( dbSeek( cTabela ) )  
		
If lTitNuz .Or. cTabela == "NSZ"

	While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == cTabela
		//Valida se o campo pode ser usado.
			
		//If X3USO(SX3->X3_USADO) .AND. SX3->X3_CONTEXT <> "V" .AND. SX3->X3_CAMPO <> 'NSZ_COD'
		If X3USO(SX3->X3_USADO) .AND. SX3->X3_CONTEXT <> "V" .AND. SX3->X3_CAMPO <> 'NSZ_COD'
							
			//Valida se o parâmetro de campos usando a NUZ esta ativo..
			
			If aScan(aRestNuz,{ |aX| AllTrim(aX[1]) == AllTrim(SX3->X3_CAMPO) }) > 0 .OR. x3Obrigat( SX3->X3_CAMPO ) .Or. !lTabCfg .Or. (cTabela == "NSZ" .And. !lTitNuz)  //valida parâmetro
			    
				cApelido := Posicione('NQ0', 2 , xFilial('NQ0') + cTabela , 'NQ0_APELID')
			
				//Define o título do campo
				If 	lTitNuz .And. aScan(aRestNuz,{ |aX| aX[1] == SX3->X3_CAMPO }) > 0
					cTitulo := aRestNuz[aScan(aRestNuz, { |aX| aX[1] == SX3->X3_CAMPO })][2]
				Else
					cTitulo := JA023X3Des(SX3->X3_CAMPO)
				Endif
					
				cFiltro := JurGetDados('NQ2',3, xFilial('NQ2') + cApelido, 'NQ2_FILTRO' )
				
				AAdd( aCampos2, JA108MtCps(SX3->X3_CAMPO, SX3->X3_CAMPO, cApelido, cApelido, SX3->X3_ARQUIVO,;
					SX3->X3_ARQUIVO, cFiltro, '', .F., cTitulo,lTitNuz ) )
				aAdd(aCampos,aCampos2[1][1])
				aSize(aCampos2,0)
			EndIf
		EndIf
		SX3->(DbSkip())
	End
		
Endif

For nI:= 1 to Len( aTabNiveis )
	cTabelas := cTabelas + "'"+aTabNiveis[nI][1]+"',"
Next
			
If lApelido
	cQuery :=STRTRAN(cQuery,":CWHERE:","  AND (NQ2_APELID = '"+cNomeAp+"' OR NQ0_APELID='"+cNomeAp+"')")
Else
	cQuery := STRTRAN(cQuery,":CWHERE:"," AND NQ0_TABELA = '"+cTabela+"'")
	If Len( aTabNiveis ) > 0
		cQuery := STRTRAN(cQuery,":CWHERE2:"," AND NQ2_TABELA NOT IN ("+SUBSTRING(cTabelas,1,Len(cTabelas)-1)+")  "+ CRLF)
	Endif
EndIf
cQueryForm := STRTRAN(cQueryForm,":CWHERE:"," AND NQ2_TABELA = '"+cTabela+"'" + " AND NQ2_APELID = '"+cNomeAp+"'" + " AND NZJ_CRELAC = '"+cNQ2Cod+"'")

//Caso as variáveis não estejam preenchidas, retira as mesmas

cQuery := STRTRAN(cQuery,":CWHERE:","")

cQuery := STRTRAN(cQuery,":CWHERE2:","")

cQueryForm := STRTRAN(cQueryForm,":CWHERE:","")

cQuery := ChangeQuery(cQuery)


dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbGoTop() )

SX3->( dbSetOrder( 2 ) )

While !(cAlias)->( EOF() )
	
	//valida parâmetro e campos.
	If (lTitNuz == .T. .And. aScan(aRestNuz,{ |aX| aX[1] == (cAlias)->NQV_CAMPO }) > 0 .Or. !lTabCfg .Or. lTitNuz .Or. !lTitNuz)
		If aScan(aCampos,{ |aX| AllTrim(aX[3]) == AllTrim((cAlias)->NQV_CAMPO) }) == 0 ;
				.Or. (aScan(aCampos,{ |aX| AllTrim(aX[6]) == AllTrim((cAlias)->NQ2_APELID) }) == 0)
				
			 
			SX3->(Dbseek(Trim((cAlias)->NQV_CAMPOT)))
			If (SX3->X3_CONTEXT == "V")   	
				
				cFiltro:= JurGetDados('NQ2',3, xFilial('NQ2') + cNomeAp, 'NQ2_FILTRO' )
			Else
				cFiltro:= (cAlias)->FILTRO
			EndIf
			
			If (lTitNuz == .T.)
				cDescCampo:= Posicione('NUZ', 1 , xFilial('NUZ') + cTipoAs+(cAlias)->NQV_CAMPOT , 'NUZ_DESCPO')
			Else
				cDescCampo:= JA023X3Des((cAlias)->NQV_CAMPOT )
			EndIf	
				
				
			aAdd( 	aCampos2, ;    
									JA108MtCps(	(cAlias)->NQV_CAMPOT	,; //Campo Tela
													(cAlias)->NQV_CAMPO 	,; // Campo
													(cAlias)->NQ0_APELID	,; // Apelido nível 1
													(cAlias)->NQ2_APELID	,; // Apelido nível 2
													(cAlias)->TABMASTER 	,; // Tabela 	nível 1
													(cAlias)->TABDETAIL	,; // Tabela  nível 2
													cFiltro				,; // Filtro
													''						,; // Ordem
													lApelido				,; // Apelido Agrupamento
													cDescCampo				,; // Título do campo 
													lTitNuz				; // Utiliza nomes da NUZ ( perfil )
												))
					
				aAdd(aCampos,aCampos2[1][1])
				aSize(aCampos2,0)
				
				
		EndIf
	EndIf
	(cAlias)->( dbSkip() )
End

(cAlias)->( dbcloseArea() )

RestArea(aAreaNQ2)
RestArea(aAreaNQV)
RestArea(aAreaSX3)
RestArea(aArea   )

//Ordena os campos conforme campo de ordem do dicionário
aSort(aCampos, , , { |x,y| x[8] < y[8] } )    

//Formulas
cAlias := GetNextAlias()
aArea  := GetArea()

cQueryForm := ChangeQuery(cQueryForm)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQueryForm),cAlias,.T.,.T.)

(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	aAdd(aFormulas,{(cAlias)->NZJ_DESC, '  -  ( ' + AllTrim((cAlias)->NZJ_FUNC) + ' ) ', (cAlias)->NZJ_PARAM, (cAlias)->NZJ_CRELAC, SubStr(aCampos[1][3],1,3) })
	(cAlias)->( dbSkip() )
End

(cAlias)->( dbcloseArea() )

RestArea(aAreaNZJ)
RestArea(aArea   )


//Return aCampos
Return {aCampos, aFormulas}
                          
//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108MtCps            
Monta o array dos campos da exportação personalizada
Uso Geral. 

@param cCampoTela	Campo de tela (para substituir no select)
@param cCampo		Campo disponível 
@param cApelido1n	Apelido 1º Nível
@param cApelido2n	Apelido 2º Nível
@param cTab1n		Tabela 1º Nível
@param cTab2n		Tabela 2º Nível
@param cFiltro		Filtro
@param cOrdem		Ordem do campo nas colunas da exportação
@param lApelido		Se o título terá ou não apelido 
@param cTitCampo	Título do campo
				    				    				    		    				    
@return aCampos	    Array com informações do campo

@author Juliana Iwayama Velho
@since 17/12/09
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function JA108MtCps(cCampoTela, cCampo, cApelido1n, cApelido2n, cTab1n, cTab2n, cFiltro, cOrdem, lApelido, cTitCampo, lTitNuz, lFormula)
Local cMudaCampo:= ''
Local cTab      := ''
Local cNomeTab  := ''
Local cTitulo   := ''
Local aInfCampos:= {}
Local aCampos   := {}
Local lAgrupa   := .F.
Local cApelido

Default cTitCampo := ''
Default lTitNuz := .F.
If !lFormula
	cMudaCampo := IIf( Empty( cCampoTela ), AllTrim( cCampo ), AllTrim( cCampoTela ) )
	aInfCampos := AVSX3(cMudaCampo)

 	// Chama a função do qual receberá a descrição do campo passado como parametro
 	//  Caso o título venha da NUZ, utilizar o que veio via parâmetro.

	If Empty( cTitCampo )
		cTitCampo :=  AllTrim( JA023X3Des( cMudaCampo ) )
	ElseIf !lTitNuz
		cTitCampo :=  AllTrim( JA023X3Des( cMudaCampo ) )
	EndIF

	If Empty( cCampoTela )
		cApelido :=	cApelido2n
	Else
		cApelido :=	cApelido1n
	EndIf

	If Empty(JurGetDados('NQ0', 3 , xFilial('NQ0') + cApelido2n, 'NQ0_AGRUPA'))
		lAgrupa   := JurGetDados('NQ0', 3 , xFilial('NQ0') + cApelido1n, 'NQ0_AGRUPA') == '1'
	Else
		lAgrupa   := JurGetDados('NQ0', 3 , xFilial('NQ0') + cApelido2n, 'NQ0_AGRUPA') == '1'
	Endif

	cNomeTab  := AllTrim(JurGetDados('NQ0', 3 , xFilial('NQ0') + cApelido, 'NQ0_DTABEL')  )

	If Empty(cNomeTab)
		cNomeTab  := AllTrim(INFOSX2( cTab2n, 'X2_NOME' )  )
	Endif
	cTitulo  :=  '  -  ( ' + AllTrim(cNomeTab) + ' ) '

	aAdd( aCampos, { cTitCampo, cTitulo, AllTrim( cCampo ), cTab1n, cTab2n, cApelido1n, cApelido2n,;
	IIf ( Empty(cOrdem), (aInfCampos[1]), (cOrdem) ), AInfCampos[2], cFiltro, cCampoTela, lAgrupa } )
Else
	aAdd( aCampos, { cTitCampo, cTitulo, AllTrim( cCampo ), cTab1n, cTab2n, cApelido1n, cApelido2n,;
	IIf ( Empty(cOrdem), (cCampoTela), (cOrdem) ), AInfCampos[2], cFiltro, cCampoTela, lAgrupa } )

EndIf

// Desaloca o contéudo da memoria.
cMudaCampo	:= nil
aInfCampos	:= nil
cTitCampo	:= nil

Return aCampos

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108SQL  (cTipoAs)           
Gera a query para montar a lista de campos disponíveis a partir de 
cadastro.
Uso Geral. 
                                            
@param cTipoAs Código do tipo de assunto jurídico
@param lTitNuz Variável que define se será usada a tabela Nuz ou não.
                                            
@return cQuery          Query montada

@author Juliana Iwayama Velho
@since 26/12/09
@version 1.0
/*/
//-------------------------------------------------------------------                          
Static Function JA108SQL(cTipoAs)                 
Local cQuery := ""
/*
cQuery += "SELECT NQV_CAMPO,NQV_CAMPOT,NQ2_TABELA TABDETAIL,NQ0_TABELA TABMASTER,NQ0_APELID,NQ2_APELID,NQ2_FILTRO FILTRO"+ CRLF
cQuery += "  FROM "+RetSqlName("NZJ")+" NZJ, "+RetSqlName("NQV")+" NQV, "+RetSqlName("NQ2")+" NQ2, "+RetSqlName("NQ0")+" NQ0 " + CRLF
cQuery += " WHERE NZJ_FILIAL = '"+xFilial("NZJ")+"' AND NQV_FILIAL = '"+xFilial("NQV")+"' AND NQ2_FILIAL = '"+xFilial("NQ2")+"'"+ CRLF
cQuery += "   AND NQ0_FILIAL = '"+xFilial("NQ0")+"' AND NZJ_CRELAC = NQ2_COD AND NQV_CRELAC = NQ2_COD AND NQ2_CTABEL = NQ0_COD"+ CRLF
cQuery += "   AND NQ0.D_E_L_E_T_ = ' ' AND NZJ.D_E_L_E_T_ = ' ' AND NQV.D_E_L_E_T_ = ' ' AND NQ2.D_E_L_E_T_ = ' '"+ CRLF
cQuery += "         :CWHERE: :CWHERE2:" + CRLF //usado para acrescentar filtros depois
*/
cQuery += "SELECT NQV_CAMPO,NQV_CAMPOT,NQ2_TABELA TABDETAIL,NQ0_TABELA TABMASTER,NQ0_APELID,NQ2_APELID,NQ2_FILTRO FILTRO" + CRLF 
cQuery += "  FROM "+RetSqlName("NQV")+" NQV "+ CRLF 
cQuery += "       LEFT JOIN "+RetSqlName("NQ2")+" NQ2"+ " ON NQV.NQV_CRELAC = NQ2_COD"+ CRLF 
cQuery += "             AND NQ2.D_E_L_E_T_ = ' ' " + CRLF
cQuery += "             AND NQ2.NQ2_FILIAL = '"+xFilial("NQ2")+"'"+ CRLF       
cQuery += "       LEFT JOIN "+RetSqlName("NQ0")+" NQ0"+ " ON NQ2.NQ2_CTABEL = NQ0.NQ0_COD "+ CRLF
cQuery += "             AND NQ0.D_E_L_E_T_ = ' ' " +CRLF
cQuery += "             AND NQ0.NQ0_FILIAL = '"+xFilial("NQ0")+"'"+ CRLF        
cQuery += "       LEFT JOIN "+RetSqlName("NZJ")+" NZJ"+ " ON NZJ.NZJ_CRELAC = NQ2.NQ2_COD " +CRLF
cQuery += "             AND NZJ.D_E_L_E_T_ = ' ' "+CRLF
cQuery += "             AND NZJ.NZJ_FILIAL = '"+xFilial("NZJ")+"'"+ CRLF
cQuery += " WHERE NQV.D_E_L_E_T_ = ' ' "+CRLF
cQuery += "   AND NQV.NQV_FILIAL = '"+xFilial("NQV")+"'"+ CRLF
cQuery += "           :CWHERE: :CWHERE2:" + CRLF //usado para acrescentar filtros depois

Return cQuery   
                  
//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108GSQL            
Gera a query para montar a exportação personalizada
Uso Geral. 

@param aCamposSel	Array de campos selecionados para exportação
			   		[1] - Título do campo
				    [2] - Título da Tabela
				    [3] - Campo
				    [4] - Tabela 1º Nível
				    [5] - Tabela 2º Nível			    				    				    										
				    [6] - Apelido 1º Nível
				    [7] - Apelido 2º Nível				    
				    [8] - Ordem do campo no dicionário //se mudar esta posição, verificar rotinas de ordenação no código
				    [9] - Tipo do Campo	 
				    [10] - Filtro 	   
				    [11] - Campo de tela (para substituir no select)
				    [12] - Agrupamento				    				    		    				    
@return cQuery	    Query montada

@author Juliana Iwayama Velho
@since 17/12/09
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function JA108GSQL(aCamposSel, lCamposAg, lGar1, cCodigo, lParInt, lTit, cTit, lIncrSQL, cFilBrw)
Local cQuery   	:= ""
Local cCampos  	:= ""
Local cCamposAg	:= ""
Local cCondicao	:= ""
Local aArea    	:= GetArea()
Local aAreaNQ0 	:= NQ0->( GetArea() )
Local nPosAp   	:= 0
Local nPosTab  	:= 0
Local cApProc  	:= JurGetDados('NQ0', 2 , xFilial('NQ0') + 'NSZ' , 'NQ0_APELID')
Local cApNt2   	:= " "
Local nTit		:= 0
Local lSE2		:= .F.		// Necessário, pois ao efetuar
Local aFilUsr 	:= JURFILUSR( __CUSERID, "NSZ" )
Local nX, nJ, nY, nI, nH, nG
Local cCampForm	:= ""
Local aCampForm	:= {}
Local cAliasForm

Default lParInt  := .F.
Default lTit	 := .F.
Default cTit	 := ''
Default lIncrSQL := .F.
Default cFilBrw	 := ""


//concatena os campos para o select
//Apelido dos campos é composto a partir do caracter "_" concatenado com o número do loop
For nX:= 1 to Len(aCamposSel)
	If(Len (aCamposSel[nX]) > 5) //Verifica se é uma formula
		If aCamposSel[nX][12] == lCamposAg .And. !(aCamposSel[nX][3] $ CAMPOSNAOCONFIG)
			cCampos += ", "+AllTrim(aCamposSel[nX][7])+"."+AllTrim(aCamposSel[nX][3])+" "+;
 			J108VerUnd(AllTrim(aCamposSel[nX][3])) +AllTrim(Str(nX))
			
			If aCamposSel[nX][9] == 'M'	
				cCampos += ", "+AllTrim(aCamposSel[nX][7])+".R_E_C_N_O_ "+AllTrim(aCamposSel[nX][7])+"RECNO"	
			EndIf
		EndIf
	EndIf
Next nX

nPosCam := Len(AllTrim(cCampos))

If  (!Empty(cCampos) .And. lCamposAg) .Or. !lCamposAg
	
	cQuery := "SELECT "+AllTrim(cApProc)+"."+"NSZ_FILIAL,"+AllTrim(cApProc)+"."+"NSZ_COD"+SUBSTRING(cCampos,1,nPosCam) +CRLF
	
	For nI:= 1 to Len(aCamposSel)//Adiciona na query da exportação, os campos utilizados como paramentros nas formulas
		If(Len (aCamposSel[nI]) < 6) //Verifica se é uma formula
			cCampForm := aCamposSel[nI][3]
			aCampForm := STRTOKARR(cCampForm, ",") //Cria o array com os paramentros da formula
			For nH:= 1 to Len(aCampForm)
				If (Substr(aCampForm[nH],4,1) == "_") .AND. ((Substr(aCampForm[nH],1,3))->(FieldPos(aCampForm[nH]) > 0)) .AND. !('CAJURI' $ aCampForm[nH]) 
					If !((aScan( aCamposSel, { |x| x[3] == Alltrim(aCampForm[nH]) } ) ) > 0)
						cQuery += "," + Substr(aCampForm[nH],1,3)+"."+aCampForm[nH]
					EndIf
				EndIf
			Next nH
		EndIf
	Next nI
	If lGar1
		cQuery += ",NT2_COD" +CRLF
	EndIf
	
	cQuery += "  FROM "+ RetSqlname('NSZ') +" "+AllTrim(cApProc)
	
	If lCamposAg
		aTabelas := JA108TabF(1)
	Else
		aTabelas := JA108TabF(2)
	EndIf
	
	//monta a query com as tabelas relacionadas a processo
	For nY:= 1 to Len(aCamposSel)
		If(Len (aCamposSel[nY]) > 5) //Verifica se é uma formula
			If aCamposSel[nY][12] == lCamposAg
				If ( nPos := aScan( aTabelas, { |x| x[1] == aCamposSel[nY][4] } ) ) > 0
					nPosAp   := 6    //Apelido 1º nível
					nPosTab  := 4    //Tabela 1º nível
				ElseIf ( nPos := aScan( aTabelas, { |x| x[1] == aCamposSel[nY][5] } ) ) > 0
					nPosAp   := 7    //Apelido 2º nível
					nPosTab  := 5    //Tabela 2º nível
				EndIf
				If nPosAp > 0 .And. nPosTab > 0
					cQuery := JA108Cond( aCamposSel,;
											nY,;
											'NSZ',;
											AllTrim(cApProc),;
											nPosAp, nPosTab, ,;
											At( ' JOIN '+RetSqlname(aCamposSel[nY][nPosTab])+' '+aCamposSel[nY][nPosAp], cQuery ) == 0,;
											cQuery,lCamposAg,;
											,,,,;
											lSE2,;
											lIncrSQL,;
											cFilBrw )
				EndIf
			EndIf
		EndIf
	
	Next nY
	
	//nTit := 0
	//monta o restante dos relacionamentos
	For nJ:= 1 to Len(aCamposSel)
		If(Len (aCamposSel[nJ]) > 5) //Verifica se é uma formula
			If aCamposSel[nJ][12] == lCamposAg
				nTit++
			
				cQuery := JA108Cond( aCamposSel,;
										nJ, aCamposSel[nJ][4],;
										aCamposSel[nJ][6],;
										7,;
										5,;
										aCamposSel[nJ][4] <> aCamposSel[nJ][5],;
										At( ' JOIN '+RetSqlname(aCamposSel[nJ][5])+' '+aCamposSel[nJ][7], cQuery ) == 0 ,;
										cQuery,,;
										lParInt,;
										lTit,;
										cTit,;
										nTit,;
										.F.,;
										lIncrSQL,;
										cFilBrw  )
			EndIf
		EndIf
	Next
	
	nTit := 0
	
	If !lCamposAg
		cQuery += " INNER JOIN "+RetSqlname('NQ3')+" "+RetSqlname('NQ3')+ CRLF
		cQuery += "         ON "+RetSqlname('NQ3')+".NQ3_FILIAL = '"+xFilial("NQ3")+"'"+ CRLF
		cQuery += "        AND "+RetSqlname('NQ3')+".NQ3_FILORI = "+AllTrim(cApProc)+".NSZ_FILIAL"+ CRLF		
		cQuery += "        AND "+RetSqlname('NQ3')+".NQ3_CAJURI = "+AllTrim(cApProc)+".NSZ_COD "+ CRLF
		cQuery += "        AND "+RetSqlname('NQ3')+".NQ3_CUSER  = '"+__CUSERID+"'"+ CRLF
		cQuery += "        AND "+RetSqlname('NQ3')+".NQ3_SECAO  = '"+SubStr(AllTrim(Str(ThreadId())),1,4)+"'"
		cQuery += "        AND "+RetSqlname('NQ3')+".D_E_L_E_T_ = ' '"
	EndIf
	
	For nI:= 1 to Len(aCamposSel)//Adiciona na query da exportação, os campos utilizados como paramentros nas formulas 
		If(Len (aCamposSel[nI]) < 6) //Verifica se é uma formula
			cCampForm := aCamposSel[nI][3]
			aCampForm := STRTOKARR(cCampForm, ",") //Array com os paramentros da formula
		
			For nY:= 1 to Len(aCampForm)
				If (Substr(aCampForm[nY],4,1) == "_") .AND. ((Substr(aCampForm[nY],1,3))->(FieldPos(aCampForm[nY]) > 0)) .AND. !('CAJURI' $ aCampForm[nY])
					If !((aScan( aCamposSel, { |x| x[3] == Alltrim(aCampForm[nY]) } ) ) > 0)
						If !("," + RetSqlname(Substr(aCampForm[nY],1,3)) $ cQuery)
							cQuery += "," + RetSqlname(Substr(aCampForm[nY],1,3)) + " " + SubStr(aCampForm[nY],1,3)
						EndIf
					EndIF
				EndIf
			Next nY
		EndIf
	Next nI

	If !lCamposAg
		cQuery += " WHERE "+AllTrim(cApProc)+".NSZ_FILIAL IN " + FORMATIN(aFilUsr[1],aFilUsr[2]) + CRLF
	Else
		cQuery += " WHERE "+AllTrim(cApProc)+".NSZ_FILIAL = '" + FWxFilial("NSZ",cFilBrw) + "'"+ CRLF
	Endif 		
		
	cQuery += "   AND "+AllTrim(cApProc)+".D_E_L_E_T_ = ' ' "
	
	For nI := 1 to len(aCamposSel)
		If (aCamposSel[nI][4] <> 'NSZ') .And. (aCamposSel[nI][12] == lCamposAg)
			cFiltro   := aCamposSel[nI][10]
			cQuery += IIF( !Empty(Trim((cFiltro))), "AND " + cFiltro + CRLF, "")
		EndIf
	Next nI
	
	If !lCamposAg
		cQuery += " ORDER BY "+AllTrim(cApProc)+".NSZ_FILIAL,"+AllTrim(cApProc)+".NSZ_COD "
	ElseIf lIncrSQL
		cQuery += "   AND "+AllTrim(cApProc)+".NSZ_COD = "
	EndIf
	
EndIf

RestArea(aAreaNQ0)
RestArea(aArea)

Return cQuery

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108Cond            
Atualiza a query com as condições
Uso Geral. 
	
@param aCamposSel   Array de Campos
@param nJ	    	Contador da posição do array
@param cTabela	    Tabela a verificar o relacionamento na SX9
@param cApelido	    Apelido de 1º nível
@param nPosAp	    Posição para o apelido
@param nPosTab	    Posição para a tabela
@param lExecuta	    Indica se o bloco de relacionamento deve ser feito ou não
@param lInsere	    Indica se o bloco de relacionamento já foi inserido ou não
@param cSQL	    	Query atualizada para verificar as condições a serem inseridas
@param lCamposAg	Indica se os campos serão agrupados
		    				    
@return cQuery	    Query montada

@author Juliana Iwayama Velho
@since 28/12/09
@version 1.0
/*/
//------------------------------------------------------------------     
Static Function JA108Cond(aCamposSel, nJ, cTabela, cApelido, nPosAp, nPosTab, lExecuta, lInsere, cSQL, lCamposAg, lParInt, lTit, cTit, nTit, lSE2,lIncrSQL,cFilBrw)
Local cQuery  := cSQL
Local aRelac  := {}
Local aRelac1 := {}
Local aRelac2 := {}
Local nK
Local nIndice := 0 
Local lCasoCli:= (SuperGetMV('MV_JCASO1',, '1') == '1')
Local aFilUsr := JURFILUSR( __CUSERID, "NSZ" )

Default lExecuta	:= .T.
Default lCamposAg	:= .F.
Default lParInt	:= .F.
Default lTit		:= .F.
Default cTit		:= ''
Default nTit		:= 0
Default lSE2		:= .F.
Default lIncrSQL	:= .F.
Default cFilBrw		:= ""

// Tratativa para verificar a utilização do parâmetro MV_JCASO1 
If Alltrim(aCamposSel[nJ][nPosTab]) == "NVE"

	If lCasoCli 	
		aAdd(aRelac, { "NVE_CCLIEN+NVE_LCLIEN+NVE_NUMCAS", "NSZ_CCLIEN+NSZ_LCLIEN+NSZ_NUMCAS", 1 })
	
	Else	
		aAdd(aRelac, { "NVE_NUMCAS", "NSZ_NUMCAS", 1 })	
	Endif	

Else		//<--  verifica os relacionamentos na SX9 -->	
	aRelac := JURSX9(aCamposSel[nJ][nPosTab], cTabela)	
Endif 


If !Empty (aRelac)

	aRelac1 := StrToArray(aRelac[1][1],'+')
	aRelac2 := StrToArray(aRelac[1][2],'+')
	nIndice := aRelac[1][3]

	// monta as condições
	// Tabela - Apelido	
	// Apelido - Filial
	// Apelido - Delete
	If lExecuta .And. lInsere  
		//<- em caso de agrupamento, fazer inner join ->
		If lCamposAg .And. cTabela == 'NSZ'
			cQuery += " INNER JOIN "+RetSqlname(aCamposSel[nJ][nPosTab])+" "+AllTrim(aCamposSel[nJ][nPosAp])+" "+CRLF
		Else
			cQuery += " LEFT JOIN "+RetSqlname(aCamposSel[nJ][nPosTab])+" "+AllTrim(aCamposSel[nJ][nPosAp])+" "+CRLF
		EndIf
		
		lFilial := FWModeAccess(PrefixoCpo(aCamposSel[nJ][nPosTab]),1) == "E" .And. FWModeAccess(PrefixoCpo(aCamposSel[nJ][nPosTab]),2) == "E" .And. FWModeAccess(PrefixoCpo(aCamposSel[nJ][nPosTab]),3) == "E"
		
		If !Empty(cFilBrw)
			cQuery += "   ON "+AllTrim(aCamposSel[nJ][nPosAp])+"."+PrefixoCpo(aCamposSel[nJ][nPosTab])+"_FILIAL = '"+FwxFilial(aCamposSel[nJ][nPosTab],cFilBrw)+"'" +CRLF		
		Elseif lFilial
			cQuery += "   ON "+AllTrim(aCamposSel[nJ][nPosAp])+"."+PrefixoCpo(aCamposSel[nJ][nPosTab])+"_FILIAL IN " +FORMATIN(aFilUsr[1],aFilUsr[2]) +  CRLF
			If RetSqlname(aCamposSel[nJ][nPosTab]) $ 'NUQ||NT9'
				cQuery += "  AND "+AllTrim(aCamposSel[nJ][nPosAp])+".CAJURI = ' ' "+CRLF
				cQuery += "  AND "+AllTrim(aCamposSel[nJ][nPosAp])+".FILIAL = ' ' "+CRLF
			Endif		
		Else		
			cQuery += "   ON "+AllTrim(aCamposSel[nJ][nPosAp])+"."+PrefixoCpo(aCamposSel[nJ][nPosTab])+"_FILIAL = '"+xFilial(aCamposSel[nJ][nPosTab])+"'" +CRLF
		Endif
			
		cQuery += "  AND "+AllTrim(aCamposSel[nJ][nPosAp])+".D_E_L_E_T_ = ' ' "+CRLF
		
		If RetSqlname(aCamposSel[nJ][nPosTab]) == 'NQ3'
				cQuery += "  AND "+AllTrim(aCamposSel[nJ][nPosAp])+"."+PrefixoCpo(aCamposSel[nJ][nPosTab])+"_CUSER = '"+__CUSERID+"'" +CRLF
				cQuery += "  AND "+AllTrim(aCamposSel[nJ][nPosAp])+"."+PrefixoCpo(aCamposSel[nJ][nPosTab])+"_SECAO = '"+SubStr(AllTrim(Str(ThreadId())),1,4)+"'" +CRLF
		EndIf
	EndIf
	
	//Verifica se há filtro a ser inserido e se o mesmo já existe
	If !Empty(aCamposSel[nJ][10])
		If At( 'AND '+AllTrim(aCamposSel[nJ][10]), cQuery ) == 0  .And. ;
		   At( ' JOIN '+RetSqlname(aCamposSel[nJ][5])+' '+AllTrim(aCamposSel[nJ][7]), cQuery ) <> 0
			cQuery += "  AND "+AllTrim(aCamposSel[nJ][10])
		EndIf
	EndIf
	
	If Len(aRelac) == 1 .And. !Empty ( aRelac1 ) .And. !Empty ( aRelac2 )
	   //Verifica se há relacionamento da SX9 a ser inserido e se o mesmo já existe
		For nK:= 1 to Len(aRelac1)
			If nIndice == 1
				If At( 'AND '+AllTrim(aCamposSel[nJ][nPosAp])+"."+aRelac1[nK]+" = "+cApelido+"."+aRelac2[nK], cQuery ) == 0
					cQuery += "  AND "+AllTrim(aCamposSel[nJ][nPosAp])+"."+aRelac1[nK]+" = "+cApelido+"."+aRelac2[nK]
				EndIf
			Else
				If At( 'AND '+cApelido+"."+aRelac1[nK]+" = "+AllTrim(aCamposSel[nJ][nPosAp])+"."+aRelac2[nK], cQuery ) == 0
					cQuery += "  AND "+cApelido+"."+aRelac1[nK]+" = "+AllTrim(aCamposSel[nJ][nPosAp])+"."+aRelac2[nK]
				EndIf
			EndIf											
		Next
		
		//Relacionamento necessário para utilização de multiplas filiais
		If lExecuta .And. lInsere .And. lFilial .And. PrefixoCpo(aCamposSel[nJ][nPosTab]) $ 'NUQ||NT9'
		
			cQuery += "  AND "+cApelido+".NSZ_FILIAL = "+AllTrim(aCamposSel[nJ][nPosAp])+"."+PrefixoCpo(aCamposSel[nJ][nPosTab])+"_FILIAL" +CRLF 
			cQuery += "  AND "+cApelido+".NSZ_COD = "+AllTrim(aCamposSel[nJ][nPosAp])+"."+PrefixoCpo(aCamposSel[nJ][nPosTab])+"_CAJURI" +CRLF 				
													
		Endif		
		
	EndIf

EndIf

Return cQuery
             
//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108TabF            
Verifica as tabelas que são de 1º nível e possuem também 2º nível de campos
Uso Geral. 

@param nAgrupa   Indica o filtro de agrupamento
				 1 - Tabela com agrupamento de campos
 				 2 - Tabela sem agrupamento de campos
				 3 - Todas
				 
@return aTabelas   Array de Tabelas
		    				    
@author Juliana Iwayama Velho
@since 28/12/09
@version 1.0
/*/
//-------------------------------------------------------------------   
Static Function JA108TabF(nAgrupa)   
Local cQuery  := ""     
Local cAlias  := GetNextAlias()
Local aArea   := GetArea()   
Local aTabelas:= {}   

cQuery += "SELECT NQ0_TABELA TABELA, NQ0_APELID APELIDO"+ CRLF 
cQuery += "  FROM "+RetSqlName("NQ0")+" NQ0 "+ CRLF 
cQuery += " WHERE NQ0_FILIAL     = '"+xFilial("NQ0")+"'"+ CRLF
cQuery += "   AND NQ0.D_E_L_E_T_ = ' ' AND NQ0_TABELA IN"+ CRLF    
cQuery += "   ( SELECT NQ2_TABELA FROM "+RetSqlName("NQ2")+" NQ2 "+ CRLF 
cQuery += "      WHERE NQ2_FILIAL     = '"+xFilial("NQ2")+"' AND NQ2.D_E_L_E_T_ = ' ' )"

If nAgrupa < 3
	cQuery += "  AND NQ0_AGRUPA = '"+AllTrim(Str(nAgrupa))+"'"
EndIf

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )
	
	aAdd(aTabelas,{(cAlias)->TABELA, (cAlias)->APELIDO})

	(cAlias)->( dbSkip() )
	
End                        

(cAlias)->( dbcloseArea() )

RestArea(aArea)

Return aTabelas     
                                                
//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108GREXP            
Gera o arquivo em excel da exportação personalizada
Uso Geral. 

@param aCamposSel	Array de campos selecionados para exportação
@param cConfig		Configuração

@author Juliana Iwayama Velho
@since 17/12/09
@version 1.0
/*/
//-------------------------------------------------------------------               
Static Function JA108GREXP(oLista,aCamposSel,cConfig, cAnoMes)
Local aCamposV  := {}
Local aCodigos  := {}
Local aOrdena	  := {}                             
Local aTabAgrupa:= {}
Local aAgrupam  := {}
Local lContinua := .T.
Local lRet      := .T.
Local lGar1     := .F.
Local lSoma     := .F.
Local nAgrupa   := 0
Local nSGaran   := 0 //Envolve garantia
Local nCont     := 0 //Contador de campos tipo numérico
Local nJ
Local nI
Local nH

Default cAnoMes := ""

IncProc()
IncProc()

For nJ:= 1 to Len(oLista:aCols)
	oLista:nAt:= nJ
	aAdd(aCodigos,{GetListaImp(oLista),GetListaImp(oLista,"NQ3_FILORI")})
Next   

aTabAgrupa := JA108TabF(1)                                                   

For nI:= 1 to Len(aTabAgrupa)    
	For nJ:= 1 to Len(aCamposSel)
		If(Len (aCamposSel[nJ]) > 5) //Verifica se é uma formula
			If ( aScan( aTabAgrupa, { |x| x[2] == aCamposSel[nJ][7] } ) ) > 0
				If ( aScan( aAgrupam, { |y| y == aCamposSel[nJ][7] } ) ) == 0
					aAdd(aAgrupam,aCamposSel[nJ][7])
		    		nAgrupa++
	    			Exit
	   			EndIf
			EndIf
		EndIf		
	Next
Next

For nJ:= 1 to Len(aCamposSel)
	If(Len (aCamposSel[nJ]) > 5) //Verifica se é uma formula
		If aCamposSel[nJ][9] == 'N'
			If ( aScan( aCamposV, { |y| y == aCamposSel[nJ][3] } ) ) == 0
				aAdd(aCamposV,aCamposSel[nJ][3])
			EndIf
			nCont := nCont + 1
		EndIf
	
		If (aCamposSel[nJ][4] == 'NT2' .OR. aCamposSel[nJ][5] == 'NT2')
			nSGaran++
		EndIf
	EndIf
Next

If !Empty( aCamposSel )

	If !(nAgrupa > 1)

		If nSGaran > 0
			For nJ := 1 to Len(aCamposSel)
				If(Len (aCamposSel[nJ]) > 5) //Verifica se é uma formula
					If !(aCamposSel[nJ][12])
						aAdd(aOrdena, aCamposSel[nJ])
					EndIF
				EndIf
			Next

			For nJ := 1 to Len(aCamposSel)
				If(Len (aCamposSel[nJ]) > 5) //Verifica se é uma formula
					If (aCamposSel[nJ][12])
						aAdd(aOrdena, aCamposSel[nJ])
					EndIF
				EndIf
			Next
			aCamposSel := aOrdena
		EndIf

		If nCont > 0
			If ApMsgYesNo(STR0055)
				lSoma := .T.
			EndIf
		EndIf
			
		If (nSGaran > 0)
			If ApMsgYesNo(STR0054)
				lGar1 := .T.
			EndIf
		EndIf
    
		//If !Empty (aCamposV)
		//	lContinua := JURA002(aCodigos,,.F.,,aCamposV)
		//EndIf
	
		If lContinua
			Processa( { || JA108EXPOR(LEN(oLista:aCols),aCamposSel,cConfig, lGar1, lSoma, cAnoMes) } , STR0013,STR0043, .F. )
		EndIf
	Else
		JurMsgErro(STR0053)
	EndIf
			
Else
	JurMsgErro(STR0031)
EndIf

Return  

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108EXPOR            
Gera a exportação personalizada
Uso Geral. 

@param nNQ3			Quantidade total de registros da fila de impressão
@param aCamposSel	Array de campos selecionados para exportação
@param cConfig		Configuração

@author Juliana Iwayama Velho
@since 17/06/10
@version 1.0
/*/
//-------------------------------------------------------------------               
Function JA108EXPOR(nNQ3,aCamposSel,cConfig, lGar1, lSoma, cAnoMes)
Local nHdl,nHdlOp
Local nJ, nI, nY, nA, nG, nN
Local cArq, cLinha, cCabec
Local cSQL      	:= JA108GSQL(aCamposSel,.F.,,,,,,.F.)
Local cSQLAg    	:= ''
Local cQueryM   	:= ''
Local cAlias    	:= GetNextAlias()
Local cAliasAg  	:= GetNextAlias()
Local cMemo     	:= GetNextAlias()
Local aArea     	:= GetArea()
Local aAreaNQ5  	:= NQ5->( GetArea() )
Local aSoma     	:= {}
Local aTabVal		:= {}
Local aSaldo		:= {}
Local nCt       	:= 2 // inicia com dois devido as linhas de título da planilha
Local nCtAg     	:= 0
Local nSeq      	:= 0
Local cExtens   	:= "Arquivo XLS | *.xls"
Local cCodigo   	:= ''
Local cClasse   	:= ''
Local cRec      	:= ''
Local cTab      	:= ''
Local cCampo    	:= ''
Local cTexto    	:= ''
Local cTd    		:= ''
Local nCampos   	:= 0
Local nSoma     	:= 0
Local nRecno    	:= 0
Local nJuros		:= 0
Local nLevan		:= 0
Local nSaldoF		:= 0
Local nJurosG  		:= 0
Local nLevanG  		:= 0
Local nSaldoFG 		:= 0
Local nValor		:= 0
Local nCampovlr		:= 0
Local nTJuros  		:= 0
Local nTLevan  		:= 0
Local nTSaldoF 		:= 0
Local cDesConfig	:= IIf( !Empty( cConfig ), Posicione('NQ5', 1 , xFilial('NQ5') + cConfig , 'NQ5_DESC'), '' )
Local lParInt		:= (SuperGetMV('MV_JINTVAL',, '2') == '1')
Local lTit			:= .F.
Local cTit			:= ''   
Local cEnvolvs		:= '' 
Local lEnvolConc	:= .F.    
Local cFinal		:= ""
Local lStatusGrva	:= .F.
Local cVlrCampo	    := ''
Local cFormula	    := ""
Local cParams		:= ""
Local aParams		:= {}
Local aParamQry	    := {}
Local cParamQry	    := {}
Local nP
Local nPos		    := 0
Local aAux			:= {}
Local lHtml	        := (GetRemoteType() == 5) //Valida se o ambiente é SmartClientHtml
Local cFunction     := "CpyS2TW"
Local lMsg          := .F.
Local nLinhaProc    := 1
Local c108Proc      := ''
Local a108Proc      := {}
Local lCampoAgru    := .F.
Local lAgrupImpr    := .F. 
Local cSQLAgExp     := ''
Local cFilialPro    := ''
Local cSQLAgCmp     := ''
Local lPriLinha 	:= .T.	
Local lSaldoGar     := .F.

//Escolha o local para salvar o arquivo
cArq := cGetFile(cExtens,STR0020,,'C:\',.F.,GETF_LOCALHARD+GETF_NETWORKDRIVE)

If At(".xls",cArq) == 0
	cArq += ".xls"
Endif

For nG:=1 to Len(aCamposSel)
	If(Len (aCamposSel[nG]) > 5) //Verifica se é uma formula
		If (aCamposSel[nG][4] == 'NT2' .OR. aCamposSel[nG][5] == 'NT2')
			lTit := .T.
			cTit := 'NT2'
		ElseIf (aCamposSel[nG][4] == 'NT3' .OR. aCamposSel[nG][5] == 'NT3')
			lTit := .T.
			cTit := 'NT3'
		EndIf
	EndIf
Next nG

If cArq <> ".xls"

	nHdl := FCreate(cArq)
	
	If nHdl < 0
		JurMsgErro(STR0014 + cArq + STR0015)
		Return
	Endif
	
	//Valida se o campo de ano-mes foi preenchido e se a query faz referência ao mesmo.
	If !Empty(cAnoMes)
		cSQL := Replace(cSQL,":ANOMES",cAnoMes)
	Endif
	
	cSQL := ChangeQuery(cSQL)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),cAlias,.T.,.T.)
	
	lPriLinha := .T.
	
	//Quantidade de registros a serem exportados
	While !(cAlias)->( Eof() )
		nCt++
		
		If Empty(cFilialPro) .Or. (cFilialPro <> (cAlias)->NSZ_FILIAL) 
			cSQLAgExp   := JA108GSQL(aCamposSel,.T.,,,,,,.T.,(cAlias)->NSZ_FILIAL)
			cFilialPro := (cAlias)->NSZ_FILIAL
        End if
		
		cSQLAg := cSQLAgExp
		  
		For nN:=1 to Len(aCamposSel)
			//<--  verifica os campos que são valores, para realizar a somatória  -->
			If(Len (aCamposSel[nN]) > 5) //Verifica se é uma formula
				If aCamposSel[nN][9] == 'N' .And. aCamposSel[nN][12] == .F.					 
					cTitCampo := SUBSTR( aCamposSel[nN][3] , RAT( "_" , aCamposSel[nN][3])+1 ) + AllTrim(Str(nN))					
					aAdd(aSoma,{(cAlias)->NSZ_COD, (cAlias)->(cTitCampo),(cAlias)->(&(cTitCampo))})
				EndIf
			EndIF
		Next nN 
      
		If !Empty ( cSQLAg )
			
			cSQLAg := cSQLAg + "'"+(cAlias)->NSZ_COD+"'"									
			cSQLAg := ChangeQuery(cSQLAg)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQLAg),cAliasAg,.T.,.T.)
			
			If !EMPTY(cSQLAg)//Guarda o valor dos parametros que serão utilizados nas formulas
				cParamQry := cSQLAg
				cParamQry := Alltrim(SUBSTR(cParamQry,AT("NSZ_COD", cParamQry)+8,Len(cParamQry)-AT(",",cParamQry)+1))
				cParamQry := Alltrim(SUBSTR(cParamQry,1,AT("FROM",cParamQry)-1))
				
				aParamQry := STRTOKARR(cParamQry, ",")
				
				For nJ:=1 to Len(aParamQry)
					cParamQry := Alltrim(SubStr(aParamQry[nJ],AT(" ",aParamQry[nJ])))//Alias do campo
					aParamQry[nJ] := Alltrim(SUBSTR(aParamQry[nJ],8,AT(" ",aParamQry[nJ])-8)) //Nome do campo

					If ('R_E_C_N_O_' $ aParamQry[nJ]) .Or. (TAMSX3(aParamQry[nJ])[3] != "M")
						AADD(aAux, { aParamQry[nJ],(cAliasAg)->(&(cParamQry))} )//Conteudo do campo						
					Else
						If (nPos := aScan(aParamQry, {|aP| 'RECNO' $ aP })) > 0
							nRecno := Alltrim(SubStr(aParamQry[nPos],AT(" ",aParamQry[nPos])))
							cTable := Alltrim(SUBSTR(aParamQry[nJ],1,3))
							(cTable)->(DbGoto((cAliasAg)->(&(nRecno))))
							cMemo := (cTable)->(&(aParamQry[nJ]))
							AADD(aAux, { aParamQry[nJ], cMemo } )
						EndIf
					EndIf					
				Next nJ
			EndIf
			
			aParamQry := Aclone(aAux)			
			
			//<-- Quantidade de registros agrupados a serem exportados  -->
			While !(cAliasAg)->( Eof() )
				nCtAg := nCtAg + 1
					For nJ:=1 to Len(aCamposSel)
						If(Len (aCamposSel[nJ]) > 5) //Verifica se é uma formula
							//<-- Verifica os campos que são valores, para realizar a somatória -->
							If aCamposSel[nJ][9] == 'N' .And. aCamposSel[nJ][12]
								cTitCampo := SUBSTR( aCamposSel[nJ][3] , RAT( "_" , aCamposSel[nJ][3])+1 ) + AllTrim(Str(nJ))
								aAdd(aSoma,{(cAlias)->NSZ_COD, (cAliasAg)->(cTitCampo),(cAliasAg)->(&(cTitCampo))})
							EndIf
						EndIf
					Next nJ
				(cAliasAg)->( dbSkip() )
			End
			(cAliasAg)->( dbcloseArea() )
		EndIf
		
		(cAlias)->( dbSkip() )
	End
	
	//Formatação
	// 5 colunas fixas: Linhas / Linhas de Processo / Seqüência / Filial / Código
	// e verificação para saldos e somatória, para adicionar novas linhas e novas colunas
	
	/*  Caso haja algum problema no cabeçado do arquivo de exportação
		a manutenção deverá ser ma condicional abaixo, adicionando mais um número
		a "Len(aCamposSel)+8) "
	*/

	If lGar1	// Cabeçalho
		If lSoma			
			cCabec := JA108Formt(nCt+nCtAg+1,Len(aCamposSel)+8)			
		Else
			cCabec := JA108Formt(nCt+nCtAg,Len(aCamposSel)+8)			
		EndIf	
	Else
		If lSoma
			cCabec := JA108Formt(nCt+nCtAg+1,Len(aCamposSel)+5)			
		Else
			cCabec := JA108Formt(nCt+nCtAg,Len(aCamposSel)+5)			
		EndIf	
	EndIf
		
	If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
		JurMsgErro(STR0016)
	EndIf

 	If lGar1
 		//cTd := "<td colspan = '"+AllTrim(Str(Len(aCamposSel) + 5))+"' "
 		cTd := "<td colspan = '"+AllTrim(Str(Len(aCamposSel) + 6))+"' "
 	Else
 		cTd := "<td colspan = '"+AllTrim(Str(Len(aCamposSel) + 3))+"' "		
	EndIf
	
	//Cabeçalho com campos fixos
	// 4 colunas fixas: Linhas / Linhas de Processo / Seqüência / Código
	cCabec := "<col style='mso-width-source:userset'>" +;
	"<tr height=21 style='height:15.75pt'>" +;
	"<td height=21 style='height:15.75pt'>"+STR0039+"</td>" +; //linhas
	"<td>"+STR0040+"</td>" +; //linhas do processo
    cTd +;
	"class=xl38 style='border-right:.5pt solid black'>"+;
	"<a name='Print_Area'>"+AllTrim(cDesConfig)+"</a></td>" +;//nome da configuração
	"</tr> "
			
	If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec) 
		JurMsgErro(STR0016)
	EndIf
		
	cCabec:= "<tr height=34 style='mso-height-source:userset;height:25.5pt'>"+;
	"<td height=34 class=xl26 style='height:25.5pt'>T</td>"+;
	"<td class=xl26></td>"+;
	"<td class=xl28 x:str='"+STR0041+"'>"+;
	"<span style='mso-spacerun:yes'> </span>Seqüência </td>"+; //Sequencia
	"<td class=xl27>"+"Filial"+"</td>"+; // codigo interno
	"<td class=xl27>"+STR0042+"</td>" // codigo interno
	
	
	If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
		JurMsgErro(STR0016)
	EndIf  
	
	//Títulos das colunas
	For nJ := 1 to Len(aCamposSel)
			
		cCabec:= " <td class=xl28 x:str='" +AllTrim(aCamposSel[nJ][1])
		cCabec+= +"'><span style='mso-spacerun: yes'> </span>" +AllTrim(aCamposSel[nJ][1])+" </td>"
								
		If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
			If !JurMsgErro(STR0016)                          
				Exit
			EndIf 
		EndIf

		If lGar1 //Verifica se foi solicitado inclusão de saldos das garantias na exportação, para criar as novas colunas de valores.
			nCampovlr := 0
			
			For nG:=1 to Len(aCamposSel)
				If aCamposSel[nG][3] == 'NT2_VALOR' 
					nCampovlr := nCampovlr + 1
				Else
					nCampovlr := nCampovlr + 0
				EndIf
			Next nG
			
			If aCamposSel[nJ][3] == 'NT2_VALOR' .OR. ((nCampovlr == 0) .AND. (Len(aCamposSel) == nJ))						
				For nG:=1 to 3
					Do Case
						Case nG==1
							cTexto := STR0057 //'Total de Juros'
						Case nG==2
							cTexto := STR0058 //'Total de Levantamentos'
						Case nG==3
							cTexto := STR0059 //'Saldo Atual'
					EndCase
						
					cCabec:= " <td class=xl28 x:str='" +cTexto+"'><span style='mso-spacerun: yes'> </span>" +cTexto+" </td>"
																				
					If FWrite(nHdl, cCabec, Len(cCabec)) <> Len(cCabec)
						JurMsgErro(STR0016)
						Exit 
					EndIf					
				Next nG

			EndIf
							
		EndIf
		
		If(Len (aCamposSel[nJ]) > 5) //Verifica se é uma formula				
			//Conta quantos campos não são de agrupamento
			If !aCamposSel[nJ][12]
				nCampos++
			EndIf
		Else
			nCampos++
		EndIf
	Next nJ
	
	dbSelectArea(cAlias)
	
	(cAlias)->(dbGoTop())
	
	nCt := 1
	nSeq:= 1
	
	ProcRegua( nNQ3 )
	
	cFilialPro := ''
	lPriLinha  := .T.		

	//Dados da exportação - tabelas sem agrupamento de campos
	While !(cAlias)->( Eof() )
	
		If cCodigo <> (cAlias)->NSZ_COD 
			cCodigo   := (cAlias)->NSZ_COD
			lPriLinha := .T.
		Else
			lPriLinha := .F.
		EndIf 

	    lCampoAgru := .F.
	    lSaldoGar  := .F.
		
		//Linhas fixas - linhas de processo / sequencia / código interno
		cLinha := "<tr height=34 style='mso-height-source:userset;height:25.5pt'>" +;
		"<td height=34 class=xl26 style='height:25.5pt'>D</td>" +;
		"<td class=xl26>" + AllTrim(Str(nCt)) + "</td>" +;
		"<td class=xl30 x:num>" + AllTrim(Str(nSeq)) + "</td>" +;
		"<td class=xl31>" + (cAlias)->NSZ_FILIAL + "</td>" +;
		"<td class=xl31>" + (cAlias)->NSZ_COD + "</td>"
		
		If FWrite(nHdl, cLinha, Len(cLinha) ) <> Len(cLinha)
			If !JurMsgErro(STR0017)   // "Erro ao gerar linha do arquivo"
				Exit
			EndIf
		EndIf
		
		cLinha := ''
		aSize(a108Proc,0)
		
		For nI:=1 to Len(aCamposSel)
			//---- Verificar se campo de agrupamento está no final da ordenação
			//If nI+1 <= Len(aCamposSel) .and. !lMsg 
			If nI+1 <= Len(aCamposSel)
				If (aCamposSel[nI][12] .and. !aCamposSel[nI+1][12])    
					If !lMsg
						MsgInfo(STR0077,STR0001)
						lMsg:=.T.
					EndIf
				EndIf
			EndIf
			//----
			cVlrCampo := '' 
						
			cTitCampo:= ALLTRIM( J108VerUnd(aCamposSel[nI][3]) +AllTrim(Str(nI)) )
			
			If(Len (aCamposSel[nI]) > 5) //Verifica se é uma formula
				//Formata campo de data
				If aCamposSel[nI][9] == 'D'
					TcSetField( cAlias, (cAlias)->(cTitCampo), 'D', TamSX3(aCamposSel[nI][3])[1], 0 )
				EndIf
						
				If !aCamposSel[nI][12]	//Se não conter agrupamento de campos
					If aCamposSel[nI][9] == 'D'
						cClasse  := " <td class=x144>"
					ElseIf aCamposSel[nI][9] == 'N'
						cClasse := " <td class=xl41 x:num="
					Else
						cClasse := " <td class=xl46>"
					EndIf
				
					If aCamposSel[nI][3] $ CAMPOSNAOCONFIG 
						cEnvolvs   := JA108ENVOL((cAlias)->NSZ_COD, aCamposSel[nI][3]) 
						lEnvolConc := .T. 
					Else
						cEnvolvs   := ''
						lEnvolConc := .F.
					Endif				
				
					If aCamposSel[nI][9] <> 'M'  
						If lEnvolConc
							cVlrCampo := cEnvolvs						
						Else	
							cVlrCampo := X3Combo(AllTrim(aCamposSel[nI][3]),(cAlias)->(&(cTitCampo) )) 							
						Endif	
					Else
						cRec   := "RECNO"
						cTab   := AllTrim(aCamposSel[nI][5])
						cCampo := AllTrim(aCamposSel[nI][3])
						nRecno := (cAlias)->(&(aCamposSel[nI][7]+cRec))
						
						If  nRecno > 0
							&(cTab)->( dbGoTo( nRecno ))
							cVlrCampo := &(PrefixoCpo(cTab)+'->'+cCampo)
						EndIf
					EndIf
				
					If Empty ( cVlrCampo ) .And. !lEnvolConc
						If aCamposSel[nI][9] <> 'M'
							cLinha := cClasse + AllTrim( cValToChar( (cAlias)->(&(cTitCampo) )) )+ "</td>"
						Else
							cLinha := cClasse  + '' + "</td>"
						EndIf							
					Else
						cLinha := cClasse + AllTrim ( cVlrCampo )+ "</td>"
					EndIf
				
				Else // Com Agrupamento de campos
			
					//se o campo for númerico, soma os valores e formata o campo
					If aCamposSel[nI][9] == 'N'
					    
						If Empty(cSQLAgCmp)  
							cSQLAgCmp := JA108GSQL(aCamposSel,.T.,lGar1,cCodigo,,,.F.)
			            End If
						
						cSQLAg := cSQLAgCmp
						
						cClasse := 	" <td class=xl45 x:num="
					
						For nA:= 1 to Len(aSoma)
							If ( (cAlias)->(cTitCampo) == aSoma[nA][2] ) .And. ( (cAlias)->NSZ_COD == aSoma[nA][1] )
								nSoma := nSoma + aSoma[nA][3]
							EndIf
						Next
					
						cLinha  := cClasse + AllTrim(Str(nSoma))+"><span style='mso-spacerun: yes'></span>"+;
						StrTran(AllTrim(Str(nSoma)), '.', ',')+"</td>"
					
						nSoma   := 0
					Else
						cLinha  := "<td class=xl31> - </td>"
					EndIf
				
					If lGar1
								
						If aCamposSel[nI][3] == 'NT2_VALOR' .OR. ((nCampovlr == 0) .AND. (Len(aCamposSel) == nI))

							If !lSaldoGar
								aSaldo    := JA098CriaS(cCodigo)
								lSaldoGar := .T.
							Else
								aSaldo := {}
							EndIf						
						
							If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)						
								If !JurMsgErro(STR0017)
									Exit
								EndIf
							EndIf
						
							For nG := 1 to Len(aSaldo)
								If Len(aSaldo[nG]) >= 7
									If (cAlias)->NSZ_COD == cCodigo .And. IIF(lPriLinha, .T., (cAlias)->NT2_COD == aSaldo[nG][7])	//Validacao para pegar o saldo da garantia posicionada
										If aSaldo[nG][4] == 'J'
											nJurosG := nJurosG + aSaldo[nG][5]
										ElseIf aSaldo[nG][4] == 'A'
											nLevanG 	:= nLevanG + aSaldo[nG][6]										
										ElseIf aSaldo[nG][4] == 'SF'
											nSaldoFG	:= nSaldoFG + aSaldo[nG][5]
										EndIf
									EndIf
								EndIf
							Next		
							
							cLinha  := cClasse + AllTrim(Str(nJurosG))+"><span style='mso-spacerun: yes'></span>"+;
							StrTran(AllTrim(Str(nJurosG)), '.', ',')+"</td>"
						
							cLinha  += cClasse + AllTrim(Str(nLevanG))+"><span style='mso-spacerun: yes'></span>"+;
							StrTran(AllTrim(Str(nLevanG)), '.', ',')+"</td>"

							cLinha  += cClasse + AllTrim(Str(nSaldoFG))+"><span style='mso-spacerun: yes'></span>"+;
							StrTran(AllTrim(Str(nSaldoFG)), '.', ',')+"</td>"

							nJurosG  	:= 0
							nLevanG  	:= 0
							nSaldoFG 	:= 0
						EndIf
					EndIf
				EndIf
				If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
					If !JurMsgErro(STR0017)
						Exit
					EndIf
				EndIf
			Else //Caso seja uma formula

				cClasse := " <td class=xl46>"
				
				cParams := aCamposSel[nI][3]
				
				aParams := STRTOKARR(cParams, ",") 
				
				If Len(aParams) > 0
				
					For nP:= 1 to Len(aParams)
						If (At("CAJURI",aParams[nP]) > 0)
							aParams[nP] := (cAlias)->NSZ_COD
						
						ElseIf (Substr(aParams[nP],4,1) == "_") .AND. (SubStr(aParams[nP],1,3))->(FieldPos(aParams[nP])) > 0
						
							nPos := (aScan( aParamQry, {|aX| aX[1] == Alltrim(aParams[nP]) } ) ) 
							If nPos > 0 
								aParams[nP] := aParamQry[nPos][2] 
							EndIf
						EndIf
					Next nP
				EndIf

				Eval(&("{|| cFormula := "+ Alltrim(Strtran(JurLmpCpo(aCamposSel[nI][2]),"#",""))  +"(aParams)}"))
				
				cLinha  := cClasse + cFormula + "</td>"
				If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
					If !JurMsgErro(STR0017)
						Exit
					EndIf
				EndIf
			EndIf 
			
			c108Proc := ''
			
			If(Len (aCamposSel[nI]) > 5) //Verifica se é uma formula
				If !aCamposSel[nI][12]  .And. !lCampoAgru    
					If Empty(cVlrCampo)
						If aCamposSel[nI][9] <> 'M' .And. !lEnvolConc
							c108Proc := c108Proc + "<td class=xl43>" +AllTrim( cValToChar( (cAlias)->(&(cTitCampo) )) )+ "</td>"
						Else
							c108Proc := c108Proc + "<td class=xl43>" + '' +  "</td>" 
						Endif   	
					Else
  						c108Proc := c108Proc + "<td class=xl43>" +cVlrCampo+ "</td>"
					Endif
				Else
					lCampoAgru := .T.		
				Endif
				
				aAdd(a108Proc,c108Proc)
				c108Proc := ''
			
			EndIf // EndIf verifica formula
		Next nI
		
		cLinha := "</tr>"
		
		If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
			If !JurMsgErro(STR0017)
				Exit
			EndIf
		EndIf
		
		nCt++
		nCtAg  := nSeq - 1
		
		If Empty(cFilialPro) .Or. (cFilialPro <> (cAlias)->NSZ_FILIAL) 
			cSQLAgExp   := JA108GSQL(aCamposSel,.T.,lGar1,cCodigo,.F.,lTit,,.T.,(cAlias)->NSZ_FILIAL)
			cFilialPro := (cAlias)->NSZ_FILIAL
        End if 
		cSQLAg := cSQLAgExp
		
		//agrupamento de campos - várias linhas
		If !Empty ( cSQLAg )
		
			If  RIGHT(Rtrim(cSQLAG), 1) <> "'" 
				cSQLAg := cSQLAg + "'"+cCodigo+"'"
			EndIf
			
			cSQLAg := ChangeQuery(cSQLAg)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQLAg),cAliasAg,.T.,.T.)
			
			nCtAg ++
			
			(cAliasAg)->(dbGoTop())
		
			While !(cAliasAg)->( Eof() )
		
				//Linhas fixas - linhas de processo / sequencia / código interno
				cLinha := "<tr height=34 style='mso-height-source:userset;height:25.5pt'>" +;
				"<td height=34 class=xl26 style='height:25.5pt'> </td>" +;
				"<td class=xl26>" + AllTrim(Str(nCt)) + "</td>" +;
				"<td class=xl43 x:num>" + AllTrim(Str(nCtAg)) + "</td>" +;
				"<td class=xl43>" + (cAliasAg)->NSZ_FILIAL + "</td>" +;
				"<td class=xl43>" + (cAliasAg)->NSZ_COD + "</td>"  
					
				cFinal := cLinha + c108Proc
				
				If FWrite(nHdl, cFinal, Len(cFinal)) <> Len(cFinal)
					If !JurMsgErro(STR0017)
						Exit
					EndIf
				EndIf
				
				cLinha := ''

				For nLinhaProc:= 1 to len(a108Proc) 
					cLinha := cLinha + a108Proc[nLinhaProc]
				Next
				
				If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
					If !JurMsgErro(STR0017)
						Exit
					EndIf
				EndIf
				cLinha     := ''
				lAgrupImpr := .F.
				
				For nY:= 1 to Len(aCamposSel)
					
					cVlrCampo := ''
					If(Len (aCamposSel[nY]) > 5) //Verifica se é uma formula
						If aCamposSel[nY][12] 
						    lAgrupImpr := .T.
							cTitCampo  := AllTrim(SubStr( AllTrim(aCamposSel[nY][3]), J108RetUnd( AllTrim(aCamposSel[nY][3]) )+1, 6 )+AllTrim(Str(nY)))
																	
							//Formata campo de data
							If aCamposSel[nY][9] == 'D'
								TcSetField( cAliasAg, (cAliasAg)->(cTitCampo), 'D', TamSX3(aCamposSel[nY][3])[1], 0 )
								cClasse  := "  <td class=x144>"
							ElseIf aCamposSel[nY][9] == 'N'
								cClasse := 	" <td class=xl41 x:num="																										  
							Else						
								cClasse  := " <td class=xl46>"
							EndIf
						
							If aCamposSel[nY][9] <> 'M' 
								cVlrCampo := X3Combo(AllTrim(aCamposSel[nY][3]),(cAliasAg)->(&(cTitCampo) ))
							Else
								cRec   := "RECNO"
								cTab   := AllTrim(aCamposSel[nY][5])
								cCampo := AllTrim(aCamposSel[nY][3])
							    nRecno := (cAliasAg)->(&(aCamposSel[nY][7]+cRec))
							    
								If  nRecno > 0
									&(cTab)->( dbGoTo( nRecno ))
									cVlrCampo := &(PrefixoCpo(cTab)+'->'+cCampo)
								EndIf
							EndIf
						
							If Empty ( cVlrCampo )
								If aCamposSel[nY][9] <> 'M'
									cLinha := cClasse + AllTrim( cValToChar( (cAliasAg)->(&(cTitCampo) )) )+ "</td>"
								Else
									cLinha := cClasse + '' + "</td>"
								EndIf
							Else
								If aCamposSel[nY][9] == 'N'
									cLinha  := cClasse + AllTrim ( cVlrCampo )+"><span style='mso-spacerun: yes'></span>"+;
									StrTran(AllTrim ( cVlrCampo ), '.', ',')+"</td>"
								Else
									cLinha := cClasse + AllTrim ( cVlrCampo )+ "</td>"
								EndIf
							EndIf

							If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
								If !JurMsgErro(STR0017)
									Exit
								EndIf
							EndIf    

							If lGar1
								If aCamposSel[nY][3] == 'NT2_VALOR' .OR. ((nCampovlr == 0) .AND. (Len(aCamposSel) == nY))							
									For nG := 1 to Len(aSaldo)
										If Len(aSaldo[nG]) >= 7
											If (cAliasAg)->NT2_COD == aSaldo[nG][7]
												If aSaldo[nG][4] == 'J'
													nJuros 	:= nJuros + aSaldo[nG][5]
												ElseIf aSaldo[nG][4] == 'A'
													nLevan 	:= nLevan + aSaldo[nG][6]										
												ElseIf aSaldo[nG][4] == 'SF'
													nSaldoF	:= aSaldo[nG][5]
												EndIf
											EndIf
										EndIf
									Next
								
									For nG := 1 to 3
										Do Case
											Case nG==1
										 		nValor := nJuros
											Case nG==2
												nValor := nLevan
											Case nG==3
												nValor := nSaldoF
										EndCase
								
										cLinha := '<td class=xl41 x:num=' + AllTrim( cValToChar(nValor) ) + "></td>"
																	
										If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
											If !JurMsgErro(STR0017)
												Exit
											EndIf
										EndIf
									
									Next
								
									nTJuros  += nJuros
									nJuros 	 := 0
									nTLevan  += nLevan
									nLevan	 := 0
									nTSaldoF += nSaldoF
									nSaldoF	 := 0
												
								EndIf
							EndIf
						Else 
							If lAgrupImpr
								cLinha := " <td class=xl46>" + "" + "</td>"
								If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
									If !JurMsgErro(STR0017)
										Exit
									EndIf
								EndIf    
							Endif
						EndIf
					EndIf //EndIf Verificaça se é formula
				Next
						 
				cLinha := "</tr>" //Verificar
				
				If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
					If !JurMsgErro(STR0017)
						Exit
					EndIf
				EndIf
								
				nCt++
				(cAliasAg)->( dbSkip() )
			End
			
			c108Proc := ""
			(cAliasAg)->( dbcloseArea() )
			
		EndIf
		
		IncProc()
		(cAlias)->( dbSkip() )
		nSeq++
	End
	
	cLinha := "</tr>"
	
	If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
		JurMsgErro(STR0017)
	EndIf
	
	
	If lSoma
			
		cLinha := "<tr height=34 style='mso-height-source:userset;height:25.5pt'>" +;
		"<td height=34 class=xl26 style='height:25.5pt'>TOT</td>" +;
		"<td class=xl26>" + AllTrim(Str(nCt)) + "</td>" +; 
		"<td class=xl28 style='height:25.5pt'><span style='mso-spacerun: yes'></span>TOTAL</td>" +;
		"<td class=xl48></td>"+;
		"<td class=xl48></td>"
		
		If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
			JurMsgErro(STR0017)
		EndIf
		
		For nI:=1 to Len(aCamposSel)
								
			cTitCampo:= ALLTRIM( J108VerUnd(aCamposSel[nI][3]) +AllTrim(Str(nI)) )
			
			If(Len (aCamposSel[nI]) > 5) //Verifica se é uma formula
				//se o campo for númerico, soma os valores e formata o campo
				If aCamposSel[nI][9] == 'N'					
					cClasse := 	" <td class=xl48 x:num="
					
					For nA:= 1 to Len(aSoma)
						If ( (cAlias)->(cTitCampo) == aSoma[nA][2] )// .And. ( (cAlias)->NSZ_COD == aSoma[nA][1] )
							nSoma := nSoma + aSoma[nA][3]
						EndIf
					Next
										
					cLinha  := cClasse + AllTrim(Str(nSoma))+"><span style='mso-spacerun: yes'></span>"+;
					StrTran(AllTrim(Str(nSoma)), '.', ',')+"</td>"

					nSoma   := 0
					If lGar1
						If aCamposSel[nI][3] == 'NT2_VALOR' .OR. ((nCampovlr == 0) .AND. (Len(aCamposSel) == nI))
							For nG := 1 to 3
								Do Case
									Case nG==1
								 		nValor := nTJuros
									Case nG==2
										nValor := nTLevan
									Case nG==3
										nValor := nTSaldoF
								EndCase
								
								If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
									If !JurMsgErro(STR0017)
										Exit
									EndIf
								EndIf
												
								cLinha  := cClasse + AllTrim(Str(nValor))+"><span style='mso-spacerun: yes'></span>"+;
								StrTran(AllTrim(Str(nValor)), '.', ',')+"</td>"                  
							Next
						EndIF
					EndIf
					
				Else
					cLinha  := "<td class=xl48></td>"
				 	If lGar1
						If aCamposSel[nI][3] == 'NT2_VALOR' .OR. (nCampovlr == 0) .AND. (Len(aCamposSel) == nI)						
							For nG := 1 to 3
								Do Case
									Case nG==1
								 		nValor := nTJuros
									Case nG==2
										nValor := nTLevan
									Case nG==3
										nValor := nTSaldoF
								EndCase
																
								If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
									If !JurMsgErro(STR0017)
										Exit
									EndIf
								EndIf
							
								cLinha  := cClasse + AllTrim(Str(nValor))+"><span style='mso-spacerun: yes'></span>"+;
								StrTran(AllTrim(Str(nValor)), '.', ',')+"</td>"								
							Next
						EndIf
					EndIf	 
				EndIf
			EndIf
		 	If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
		 		If !JurMsgErro(STR0017)
					Exit
				EndIf
			EndIf		

		Next nI

		cLinha := "</tr>"
		
		If FWrite(nHdl, cLinha, Len(cLinha)) <> Len(cLinha)
			JurMsgErro(STR0017)
		EndIf
		
	EndIf
	
	(cAlias)->( dbcloseArea() )
	
	RestArea(aAreaNQ5)
	RestArea(aArea)
	
	FClose(nHdl)
	
	//<------------------- Verifica se o usuário quer abrir o arquivo -------------->//
	If ApMsgYesNo(STR0018 + cArq + STR0019)		
		nHdlOp := FOpen(cArq, 64)
				
		If nHdlOp < 0
			JurMsgErro(STR0014 + cArq + STR0021)
			Return
		Else
			FClose(nHdlOp)
			
			If lHtml .And. FindFunction(cFunction)
				
				&(cFunction+'("'+cArq+'")')
			
			Else
			
				nRet := ShellExecute( 'open', cArq , '', "C:\", 1 )

				If nRet <= 32				
					Do Case
						Case nRet == 2;	JurMsgErro(STR0022)
						Case nRet == 5 .Or. nRet == 55; JurMsgErro(STR0023)
						Case nRet == 15; JurMsgErro(STR0024)
						Case nRet == 31; JurMsgErro(STR0025)
						Case nRet == 32; JurMsgErro(STR0026)
						Case nRet == 72; JurMsgErro(STR0027)
						OTHERWISE
						JurMsgErro(STR0028)
					EndCase				
				EndIf
			EndIf			
		EndIf
		
	EndIf
		
EndIf

Return 

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108ColEx            
Verifica a partir da quantidade de colunas da exportação, qual a letra
da última coluna
Uso Geral. 

@param  nQtdeCols	Número de colunas
@return cColuna     Caracter da coluna

@author Juliana Iwayama Velho
@since 19/12/09
@version 1.0
/*/
//-------------------------------------------------------------------  
Static Function JA108ColEx(nQtdeCols)
Local cColuna := ''

If nQtdeCols <=26
	cColuna := Chr(nQtdeCols+64)
Else   
	If mod(nQtdeCols,26) == 0
	    cColuna := Chr((Int(nQtdeCols/26))+63)
	    cColuna := cColuna + Chr(90)
	Else
   	    cColuna := Chr((Int(nQtdeCols/26))+64)
	    cColuna := cColuna + Chr((mod(nQtdeCols,26))+64)	
	EndIf

EndIf

Return cColuna             
                
//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108Confg            
Monta a lista de configurações a serem utilizadas
Uso Geral. 

@return aRet     Array de configurações

@author Juliana Iwayama Velho
@since 29/12/09
@version 1.0
/*/
//-------------------------------------------------------------------                 
Static Function JA108Confg(cTipoAs, lTitNuz)
Local aRet  := {}
Local aArea := GetArea()
Local cUser := __CUSERID
Local nIndice := 1
Local cChave := xFILIAL('NQ5')
Local cCampos := "NQ5_FILIAL"

Default cTipoAs := ''
Default lTitNuz := .T.	
	
		//Mudar o índice caso o parametro de filtro pela nuz estiver habilitado.
		If lTitNuz
			nIndice := 2
			cChave := xFILIAL('NQ5') + cTipoAs
			cCampos := "NQ5_FILIAL + NQ5_CTPASJ"
		Endif
		
		NQ5->(dbGoTop())
		NQ5->(DBSetOrder(nIndice))
		NQ5->(DBSeek(cChave))
		
		aAdd(aRet,{'',''})
		
		While !NQ5->( EOF() ) .AND. NQ5->(&cCampos) == cChave
			If NQ5->NQ5_TIPO == '2'
				aAdd(aRet,{ NQ5->NQ5_COD+"=", NQ5->NQ5_DESC })
			Elseif NQ5->NQ5_USER == cUser
				aAdd(aRet,{ NQ5->NQ5_COD+"=", NQ5->NQ5_DESC })
			Endif
			NQ5->(dbSkip())
		End
	

	
RestArea(aArea)

Return aRet
  
//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108NVCFG            
Salva a lista de campos selecionados para uma configuração de 
exportação
Uso Geral. 

@param aCampos     Array de campos selecionados
@param cCfg		   Configuração
@param nTipo	   Indica o tipo de operação 
				   1=Salvar nova configuração / 2= Atualizar já existente				   			

@author Juliana Iwayama Velho
@since 30/12/09
@version 1.0
/*/
//-------------------------------------------------------------------                 
Static Function JA108NVCFG(aCampos, oGrupList, nTipo, cTipoAs)
Local nI
Local cConfig  := ''
Local aArea    := GetArea()
Local aAreaNQ5 := NQ5->(GetArea())
Local aAreaNQ8 := NQ8->(GetArea())
Local lOk      := .F.
Local cCfg     := IIf( nTipo == 1, oGrupList:GetNewConfig(), oGrupList:GetConfig() )    
Local cUserCfg := IIF(oGrupList:CCMBCONFIG <> nil, Posicione('NQ5', 1, xFilial('NQ5') + oGrupList:CCMBCONFIG, 'NQ5_USER'),'')
Local cTipo    := '' 
Local cUser    := __CUSERID
Local nSGaran  := 0
Local nNGaran  := 0
Local nJ
Local aTabAgrupa:= {}
Local aAgrupam  := {}
Local nAgrupa   := 0
//Local cTipoAs   := JurGetDados('NSZ', 1, GetListaImp(oLista,"NQ3_FILORI") + GetListaImp(oLista,"NQ3_CAJURI") ,'NSZ_TIPOAS')


If !Empty( cCfg ) .And. !Empty( aCampos )
	
	If cUser <> cUserCfg .And. oGrupList:CCMBCONFIG <> nil .And. !Empty(oGrupList:CCMBCONFIG) .And. nTipo == 2
		
		JurMsgErro(STR0045)//  "Configurações publicas apenas o autor pode alterar ou excluir."
		
	Else
		
		aTabAgrupa := JA108TabF(1)
		
		For nI:= 1 to Len(aTabAgrupa)
			For nJ:= 1 to Len(aCampos)
				If(Len (aCampos[nJ]) > 5) //Verifica se é uma formula
					If ( aScan( aTabAgrupa, { |x| x[2] == aCampos[nJ][7] } ) ) > 0
						If ( aScan( aAgrupam, { |y| y == aCampos[nJ][7] } ) ) == 0
							aAdd(aAgrupam,aCampos[nJ][7])
							nAgrupa++
							Exit
						EndIf
					EndIf
				EndIf
			Next nJ
		Next nI
		
		If !(nAgrupa > 1)
			
			cTipo := JA108TipoConf()
			
			If cTipo <> '0'
				
				If nTipo == 1
					cConfig         := GetSXENum("NQ5","NQ5_COD")
					RecLock('NQ5', .T.)
					
						NQ5->NQ5_FILIAL := xFilial('NQ5')
						NQ5->NQ5_COD    := cConfig
						NQ5->NQ5_DESC   := AllTrim(cCfg)
						NQ5->NQ5_USER   := cUser
						NQ5->NQ5_TIPO   := cTipo
						If NQ5->(FieldPos('NQ5_CTPASJ')) > 0
							NQ5->NQ5_CTPASJ := cTipoAs
						EndIf
					NQ5->( MsUnlock() )
					
					If __lSX8
						ConFirmSX8()
						lOk := .T.
					EndIf
					
				Else
					
					If ApMsgYesNo(STR0037) //"Deseja atualizar a configuração?"
						
						cConfig := cCfg
						
						If NQ5->(FieldPos('NQ5_CTPASJ')) > 0
							NQ5->( dbSetOrder( 1 ) )
							If NQ5->( dbSeek( xFilial('NQ5') + cConfig ) )
								
								While !NQ5->( EOF() ) .AND. ( NQ5->(NQ5_FILIAL + NQ5_COD) == xFilial( 'NQ5' ) + cConfig ).AND. Empty(NQ5->NQ5_CTPASJ)
									
									Reclock( 'NQ5', .F. )
									NQ5->NQ5_CTPASJ := cTipoAs
									
									NQ5->( MsUnlock() )
									NQ5->( dbSkip() )
									
								End
								
								If __lSX8
									ConFirmSX8()
									lOk := .T.
								EndIf
							Else
								conOut("Não encontrado codigo da configuracao " + cConfig + " na NQ5")
							EndIf
						EndIf
						
						dbSelectArea("NQ8")
						NQ8->( dbSetOrder( 1 ) )
						If NQ8->( dbSeek( xFilial('NQ8') + cConfig ) )
							While !NQ8->( EOF() ) .AND. ( NQ8->(NQ8_FILIAL + NQ8_CCONFG) == xFilial( 'NQ8' ) + cConfig )
								
								Reclock( 'NQ8', .F. )
								NQ8->( dbDelete() )
								NQ8->( MsUnlock() )
								
								If Deleted()
									lOk := .T.
								Else
									lOk := .F.
									JurMsgErro(STR0038)
									Exit
								EndIf
								
								NQ8->( dbSkip() )
							End
						Else
							conOut("Não encontrado codigo da configuracao " + cConfig + " na NQ8")
						EndIF
					Else
						lOk := .F.
					EndIf
					
				EndIf
				
				If lOk
					For nI:= 1 to Len(aCampos)
						RecLock('NQ8', .T.)
						NQ8->NQ8_FILIAL := xFilial('NQ8')
						NQ8->NQ8_CCONFG := cConfig
						NQ8->NQ8_ORDEM  := StrZero(nI,4)
						
						If(Len (aCampos[nI]) > 5) //Verifica se é uma formula	
							If !Empty(AllTrim(aCampos[nI][11]))
								
								If !( AllTrim(rettitle(aCampos[nI][11])) == AllTrim(aCampos[nI][1]) )
									NQ8->NQ8_TITCAM := AllTrim(aCampos[nI][1])
								EndIf
								
								If !( AllTrim(aCampos[nI][11]) == AllTrim(aCampos[nI][3]) )
									NQ8->NQ8_CAMPOT := AllTrim(aCampos[nI][11])
								EndIf
								
							ElseIf !( AllTrim(rettitle(aCampos[nI][3])) == AllTrim(aCampos[nI][1]) )
								NQ8->NQ8_TITCAM := AllTrim(aCampos[nI][1])
							EndIf
							
							NQ8->NQ8_CAMPO  := AllTrim(aCampos[nI][3])
							NQ8->NQ8_TAB1NV := AllTrim(aCampos[nI][4])
							NQ8->NQ8_TAB2NV := AllTrim(aCampos[nI][5])
							NQ8->NQ8_APE1NV := AllTrim(aCampos[nI][6])
							NQ8->NQ8_APE2NV := AllTrim(aCampos[nI][7])
							NQ8->NQ8_FILTRO := AllTrim(aCampos[nI][10])
						Else
							If !Empty(AllTrim(aCampos[nI][2]))
								NQ8->NQ8_CAMPO  := SubStr(AllTrim(aCampos[nI][2]),6)//Campos
								NQ8->NQ8_TITCAM := AllTrim(aCampos[nI][1])//Descrição
								NQ8->NQ8_CAMPOT := AllTrim(aCampos[nI][4])//cRelac
								NQ8->NQ8_TAB2NV := AllTrim(aCampos[nI][5])//Alias
								NQ8->NQ8_FILTRO := AllTrim(aCampos[nI][3])//Parametros
							EndIf
						EndIf
						NQ8->(MsUnlock())
					Next nI
					
					
					If __lSX8
						ConFirmSX8()
						
						If nTipo == 1
							oGrupList:SetCmbConfig(JA108Confg(cTipoAs))
							oGrupList:oCmbConfig:SetItems(oGrupList:GetItemsAry(oGrupList:GetCmbConfig()))
							oGrupList:oCmbConfig:Refresh()	
							oGrupList:SetNewConfig(CriaVar('NQ5_DESC'))
							oGrupList:SetConfig(cConfig)
							oGrupList:RefreshConfig()
						EndIf
					EndIf
					
					//JurMsgErro(STR0035)
					MsgInfo(STR0035)
				EndIf
			Endif
			
		Else
			JurMsgErro(STR0056)
		EndIf
	Endif
	
	
ElseIf Empty( aCampos ) .And. nTipo == 2
	
	If cUser <> cUserCfg
		
		JurMsgErro(STR0045) //Configurações publicas apenas o autor pode alterar.
		
	Else
		If JA162AcRst('12',5)
			If ApMsgYesNo(STR0029) //"Esta configuração não possui campos. Deseja excluí-la?"
				
				dbSelectArea("NQ8")
				NQ8->( dbSetOrder( 1 ) )
				If NQ8->( dbSeek( xFilial('NQ8') + cCfg ) )
					
					While !NQ8->( EOF() ) .AND. ( NQ8->(NQ8_FILIAL + NQ8_CCONFG) == xFilial( 'NQ8' ) + cCfg )
						Reclock( 'NQ8', .F. )
						NQ8->( dbDelete() )
						NQ8->( MsUnlock() )
						NQ8->( dbSkip() )
					End
					
					dbSelectArea("NQ5")
					NQ5->( dbSetOrder( 1 ) )
					
					If NQ5->( dbSeek( xFilial('NQ5') + cCfg ) )
						Reclock( 'NQ5', .F. )
						NQ5->( dbDelete() )
						NQ5->( MsUnlock() )
						
						If Deleted()
							oGrupList:SetConfig('')
							oGrupList:SetCmbConfig( JA108Confg(cTipoAs) )
							oGrupList:oCmbConfig:SetItems( oGrupList:GetItemsAry( oGrupList:GetCmbConfig() ) )
							oGrupList:oCmbConfig:Refresh()
							
							oGrupList:RefreshConfig()
							
							ApMsgInfo(STR0030)	// "Configuração excluída"
						EndIf
					EndIf
				EndIf
			EndIf
		Else
			JurMsgErro(STR0052)	// "Não é possível excluir a configuração, verifque a configuração de acesso na restrição do usuário."
		EndIf
	Endif
Else
	JurMsgErro(STR0036) // "É necessário preencher o nome da configuração e selecionar o(s) campo(s)"
EndIf


RestArea(aAreaNQ8)
RestArea(aAreaNQ5)
RestArea(aArea)


Return Nil


//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108AtCps            
Gera o array de campos de uma configuração já existente
cadastro.
Uso Geral. 
		   
@param  oGrupList   Objeto de lista		    				    
@return aCampos	    Array de Campos

@author Juliana Iwayama Velho
@since 04/01/10
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JA108AtCps( oGrupList )
Local cQuery   := ""
Local cAlias   := GetNextAlias()
Local aArea    := GetArea()
Local aCampos  := {}
Local aCampos2 := {}
Local aFormula := {}
Local lApelido := .T.         
Local cConfig  := oGrupList:GetConfig()
Local nI

If !Empty (cConfig)
	
	cQuery += "SELECT NQ8_CAMPO, NQ8_CAMPOT, NQ8_TAB1NV, NQ8_TAB2NV, NQ8_APE1NV, NQ8_APE2NV,"+ CRLF
	cQuery += "       NQ8_FILTRO, NQ8_TITCAM, NQ8_ORDEM"+ CRLF
	cQuery += "  FROM "+RetSqlName("NQ8")+" NQ8, "+RetSqlName("NQ5")+" NQ5 "+ CRLF
	cQuery += " WHERE NQ8_FILIAL = '"+xFilial("NQ8")+"' AND NQ5_FILIAL = '"+xFilial("NQ5")+"'"+ CRLF
	cQuery += "   AND NQ8_CCONFG = NQ5_COD AND NQ8_CCONFG = '"+cConfig+"'"+ CRLF
	cQuery += "   AND NQ8.D_E_L_E_T_ = ' ' AND NQ5.D_E_L_E_T_ = ' '"+ CRLF
	
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)
	
	(cAlias)->( dbGoTop() )
	
	While !(cAlias)->( EOF() )
		If (!Empty((cAlias)->NQ8_APE2NV) .AND. !Empty((cAlias)->NQ8_APE1NV))

			AAdd( aCampos2, JA108MtCps( (cAlias)->NQ8_CAMPOT,;		//cCampoTela
									(cAlias)->NQ8_CAMPO,;		//cCampo
									(cAlias)->NQ8_APE1NV,;		//cApelido1n
									(cAlias)->NQ8_APE2NV,;		//cApelido2n
	   								(cAlias)->NQ8_TAB1NV,;		//cTab1n
	   								(cAlias)->NQ8_TAB2NV,;		//cTab2n
	   								(cAlias)->NQ8_FILTRO,;		//cFiltro
	   								(cAlias)->NQ8_ORDEM,;		//cOrdem
									lApelido,;					//lApelido
									(cAlias)->NQ8_TITCAM,;		//cTitCampo
									.T.   ) )					//lTitNuz
		
			aAdd(aCampos,aCampos2[1][1])
		Else
			aAdd(aFormula,{(cAlias)->NQ8_TITCAM, '  -  ( ' + AllTrim((cAlias)->NQ8_CAMPO) + ' ) ',(cAlias)->NQ8_FILTRO,(cAlias)->NQ8_CAMPOT,NQ8->NQ8_TAB2NV})
		EndIF
		
		aSize(aCampos2,0)
		
		(cAlias)->( dbSkip() )
		
	End
	
	(cAlias)->( dbcloseArea() )
		
EndIf

RestArea(aArea)

//Ordena os campos conforme campo de ordem
aSort(aCampos, , , { |x,y| x[8] < y[8] } )

For nI:=1 to Len(aFormula)
	aAdd(aCampos,aFormula[nI])
Next

Return aCampos
                     
//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108Tabs            
Gera o array de campos de tabelas
Uso Geral. 
		   	    				    
@Param cTipoAs Código do tipo de assunto jurídico.
		   	    				    
@return aRet	    Array de tabelas

@author Juliana Iwayama Velho
@since 08/01/10
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function JA108Tabs(cTipoAs,lTitNuz)
Local aRet     := {} 	         
Local aArea    := GetArea()
Local aAreaNQ0 := NQ0->( GetArea() )  
Local cQryAbas := ''
Local aAbas := {}
Local lInclui := .T.

Default lTitNuz := .F.

//Valida se a preferência de utilizar dados da NUZ está habilitada. Se sim, as tabelas que aparecem serão limitadas de acordo com a NYC.
If lTitNuz
	cQryAbas := "SELECT NYC_TABELA FROM " + RetSqlName("NYC") + " WHERE NYC_CTPASJ='" + cTipoAs + "' AND D_E_L_E_T_ = ' ' AND NYC_FILIAL = '" + xFilial('NYC') + "'"
	aAbas := JurSql(cQryAbas,{"NYC_TABELA"})
Endif

//Abas NUQ, NT9, NXY, NYJ, NYP  

NQ0->(DBSetOrder(1))
NQ0->(DBSeek(xFILIAL('NQ0')))
NQ0->(dbGoTop())

aAdd(aRet,{'','','',''})

While !NQ0->(EOF())

	lInclui := .T.

	// cTitulo := AllTrim( INFOSX2( NQ0->NQ0_TABELA, 'X2_NOME' ) ) + " ("+NQ0->NQ0_APELID+")"	  
	cTitulo := Alltrim( NQ0 -> NQ0_DTABEL) + " ("+NQ0->NQ0_APELID+")"	  

	
	//Validação em vários níveis para avaliar se a tabela deve ou não aparecer.
	
	//Se a aba não estiver presente, não exibir.
	If ( aScan(aAbas,{|aX| aX[1] = NQ0->NQ0_TABELA}) == 0 ) .And. lTitNuz 
		lInclui := .F.
	Endif	  
	
	If ( ! NQ0->NQ0_TABELA $ "NUQ/NT9/NYJ/NYP/NXY") .And. lTitNuz //"NSZ/NUQ/NT9/NT4/NTA/NSY/NT2/NT3/NSU/NYJ/NYP"
		lInclui := .T.
	Endif
	
	//A restrição é a validação maios restritiva. Mesmo habilitada no assunto jurídico ela não aparece caso o usuário não tenha acesso.
	If 	( NQ0->NQ0_TABELA == 'NSZ' .And. JA162AcRst('14') ) .Or. ( NQ0->NQ0_TABELA == 'NUQ' .And. JA162AcRst('14') ) .Or.;
	( NQ0->NQ0_TABELA == 'NT9' .And. JA162AcRst('14') ) .Or. ( NQ0->NQ0_TABELA == 'NYJ' .And. JA162AcRst('14') ) .Or.;
	( NQ0->NQ0_TABELA == 'NYP' .And. JA162AcRst('14') ) .Or. ( NQ0->NQ0_TABELA == 'NXY' .And. JA162AcRst('14') ) .Or.;
	( NQ0->NQ0_TABELA == 'NT4' .And. JA162AcRst('04') ) .Or. ( NQ0->NQ0_TABELA == 'NTA' .And. JA162AcRst('05') ) .Or.;
	( NQ0->NQ0_TABELA == 'NSY' .And. JA162AcRst('06') ) .Or. ( NQ0->NQ0_TABELA == 'NT2' .And. JA162AcRst('07') ) .Or.;
	( NQ0->NQ0_TABELA == 'NT3' .And. JA162AcRst('08') ) .Or. ( NQ0->NQ0_TABELA == 'NSU' .And. JA162AcRst('09') ) 
	//
	Else
		lInclui := .F.
	Endif
		
	
	If lInclui
		aAdd(aRet,{ NQ0->NQ0_COD+"=", cTitulo, NQ0->NQ0_APELID, NQ0->NQ0_TABELA })
	EndIf		
	NQ0->(dbSkip())
End

RestArea(aAreaNQ0)
RestArea(aArea)

Return aRet
                 
//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108Orig            
Gera o array de campos a remover da exportação e inserir na lista de
campos disponíveis
Uso Geral. 

@param  oGrupList   Objeto de lista			   	    				    
@return aRemover    Array de tabelas

@author Juliana Iwayama Velho
@since 08/01/10
@version 1.0
/*/
//------------------------------------------------------------------- 
Function JA108Orig( oGrupList)
Local aArea      := GetArea()
Local aAreaNQ0   := NQ0->( GetArea() )
Local aRemover   := {}
Local aCampos    := oGrupList:GetCmpSel()
Local cTabOrigem := ''
Local cTab       := oGrupList:GetTabela()
Local cApelido   := ''
Local nPos       := oGrupList:oCmpSel:nAt
Local nI
Local nCampo     := 0 //nPos
Local cRelac     := ""

If !Empty( aCampos )
	
	For nI:=1 to Len(aCampos)
		
		If nPos == 0
			nCampo := nI
		EndIf
		
		If(Len (aCampos[nI]) > 5) //Verifica se é uma formula		
			cTabOrigem := Left( aCampos[nI][3], J108RetUnd(aCampos[nI][3] ) -1 )
		Else
			cTabOrigem := aCampos[nI][5]
		EndIf
		//Verifica se o nome da tabela vem do campo inicial ou de tela
		If(Len (aCampos[nI]) > 5) //Verifica se é uma formula
			If !(aCampos[nI][4] == aCampos[nI][5])
				If !Empty( aCampos[nI][11] )
					cTabOrigem := Left( aCampos[nI][11], J108RetUnd( aCampos[nI][11] ) - 1 )
				EndIf
			EndIf
		EndIf
		//Verifica se o campo de tela está preenchido, para utilizar o apelido de 2º nível
		If(Len (aCampos[nI]) > 5) //Verifica se é uma formula
			If Empty( aCampos[nI][11] )
				cApelido :=	aCampos[nI][7]
			Else
				cApelido := aCampos[nI][6]
			EndIf
		Else
			cRelac := aCampos[nI][4]	
		EndIf
		
		NQ0->(DBSetOrder(2))
		
		IF NQ0->(DBSeek(xFILIAL('NQ0') + cTabOrigem ) )
			While !NQ0->( EOF() ) .AND. NQ0->(NQ0_FILIAL + NQ0_TABELA) == xFilial( 'NQ0' ) + cTabOrigem
				
				If(Len (aCampos[nI]) > 5)
					If NQ0->NQ0_COD == cTab .And. NQ0->NQ0_APELID == cApelido .And.( aScan( aRemover, {|x| x == aCampos[nI]} ) == 0 ) 
						aAdd(aRemover,aCampos[nI])
					EndIf
				Else
					If NQ0->NQ0_COD == cTab .And.( aScan( aRemover, {|x| x == aCampos[nI]} ) == 0 ) 
						aAdd(aRemover,aCampos[nI])
					EndIf
				EndIf
			NQ0->( dbSkip() )
			End
		EndIf
		
	Next
	
EndIf

RestArea(aAreaNQ0)
RestArea(aArea)

Return aRemover

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108Formt            
Monta a formatação da planilha em excel
Uso Geral. 

@param nLinhas		Número de linhas
@param nColunas		Número de colunas

@author Juliana Iwayama Velho
@since 17/12/09
@version 1.0
/*/
//-------------------------------------------------------------------   
Static Function JA108Formt(nLinhas,nColunas)
Local cFormato := ''
cFormato := "<html xmlns:v='urn:schemas-microsoft-com:vml'"+;
"xmlns:o='urn:schemas-microsoft-com:office:office'"+;
"xmlns:x='urn:schemas-microsoft-com:office:excel'"+;
"xmlns='http://www.w3.org/TR/REC-html40'>"+;
"<head>"+;
"<meta http-equiv=Content-Type content='text/html; charset=windows-1252'>"+;
"<meta name=ProgId content=Excel.Sheet>"+;
"<meta name=Generator content='Microsoft Excel 9'>"+;
"<link rel=File-List href='./pagina_arquivos/filelist.xml'>"+;
"<link rel=Edit-Time-Data href='./pagina_arquivos/editdata.mso'>"+;
"<link rel=OLE-Object-Data href='./pagina_arquivos/oledata.mso'>"+;
"<!--[if gte mso 9]><xml>"+;
" <o:DocumentProperties>"+;
"  <o:LastAuthor>BCS</o:LastAuthor>"+;
"  <o:LastPrinted>2005-10-14T18:08:09Z</o:LastPrinted>"+;
"  <o:Created>2003-05-28T19:01:01Z</o:Created>"+;
"  <o:LastSaved>2005-10-21T17:33:16Z</o:LastSaved>"+;
"  <o:Version>9.2812</o:Version>"+;
" </o:DocumentProperties>"+;
" <o:OfficeDocumentSettings>"+;
"  <o:DownloadComponents/>"+;
"  <o:LocationOfComponents HRef='file://Mailhost/DRIVERS/suporte/OFFICE/Msoffice2000/msowc.cab'/>"+;
" </o:OfficeDocumentSettings>"+;
"</xml><![endif]-->"+;
"<style>"+;
"<!--"+;
".style18mso-number-format:'_\(\0022R$ \0022* \#\,\#\#0\.00_\)\;_\(\0022R$ \0022* \\\(\#\,\#\#0\.00\\\)\;_\(\0022R$ \0022* \0022-\0022??_\)\;_\(\@_\)';"+;
"mso-style-name:Moeda;"+;
"mso-style-id:4;"+;
"table"+;
"	{mso-displayed-decimal-separator:'\.';"+;
"    mso-displayed-thousand-separator:'\,';}"+;
"@page"+;
"	{margin:.39in .39in .39in .39in;"+;
"	mso-header-margin:.51in;"+;
"	mso-footer-margin:.51in;"+;
"	mso-page-orientation:landscape;"+;
"	mso-horizontal-page-align:center;}"+;
"tr"+;
"	{mso-height-source:auto;}"+;
"col"+;
"	{mso-width-source:auto;}"+;
"br"+;
"	{mso-data-placement:same-cell;}"+;
".style0"+;
"	{mso-number-format:General;"+;
"	text-align:general;"+;
"	vertical-align:bottom;"+;
"	mso-rotate:0;"+;
"	mso-background-source:auto;"+;
"	mso-pattern:auto;"+;
"	font-size:10.0pt;"+;
"	font-weight:400;"+;
"	font-style:normal;"+;
"	text-decoration:none;"+;
"	font-family:Arial;"+;
"	mso-generic-font-family:auto;"+;
"	mso-font-charset:0;	border:none;"+;
"	mso-protection:locked visible;"+;
"	mso-style-name:Normal;"+;
"	mso-style-id:0;}"+;
"td"+;
"	{mso-style-parent:style0;"+;
"	padding-top:1px;"+;
"	padding-right:1px;"+;
"	padding-left:1px;"+;
"	mso-ignore:padding;"+;
"	color:windowtext;"+;
"	font-size:10.0pt;"+;
"	font-weight:400;"+;
"	font-style:normal;"+;
"	text-decoration:none;"+;
"	font-family:Arial;"+;
"	mso-generic-font-family:auto;"+;
"	mso-font-charset:0;"+;
"	mso-number-format:General;"+;
"	text-align:general;"+;
"	vertical-align:bottom;"+;
"	border:none;"+;
"	mso-background-source:auto;"+;
"	mso-pattern:auto;"+;
"	mso-protection:locked visible;"+;
"	mso-rotate:0;}"+;
".xl24"+;
"	  {mso-style-parent:style0;"+;
"	  text-align:center;}"+;
".xl25"+;
"   {mso-style-parent:style0;"+;
"	  mso-number-format:Standard;}"+;
".xl26"+;
"	  {mso-style-parent:style0;"+;
"	  mso-number-format:'\@';"+;
"   text-align:center;"+;
"   vertical-align:middle;}"+;
".xl27"+;
"   {mso-style-parent:style0;"+;
"   font-weight:700;"+;
"   font-family:Arial, sans-serif;"+;
"   mso-font-charset:0;"+;
"   mso-number-format:'_\(\0022R$ \0022* \#\,\#\#0\.00_\)\;_\(\0022R$ \0022* \\\(\#\,\#\#0\.00\\\)\;_\(\0022R$ \0022* \0022-\0022??_\)\;_\(\@_\)';"+;
"   text-align:center;"+;
"   vertical-align:middle;"+;
"   border-top:.5pt solid windowtext;"+;
"   border-right:.5pt solid windowtext;"+;
"   border-bottom:.5pt solid windowtext;"+;
"   border-left:.5pt solid windowtext;"+;
"   background:silver;"+;
"   mso-pattern:auto none;}"+;
".xl28"+;
"   {mso-style-parent:style0;"+;
"	font-weight:700;"+;
"	font-family:Arial, sans-serif;"+;
"   mso-font-charset:0;"+;
"	mso-number-format:'_\(\0022R$ \0022* \#\,\#\#0\.00_\)\;_\(\0022R$ \0022* \\\(\#\,\#\#0\.00\\\)\;_\(\0022R$ \0022* \0022-\0022??_\)\;_\(\@_\)';"+;
"	text-align:center;"+;
"	vertical-align:middle;"+;
"	border-top:.5pt solid black;"+;
"	border-right:.5pt solid black;"+;
"	border-bottom:.5pt solid black;"+;
"   border-left:.5pt solid black;"+;
"	background:silver;"+;
"   mso-pattern:auto none;}"+;
".xl29"+;
"	  {mso-style-parent:style0;"+;
"	  font-weight:700;"+;
"	  font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"	  mso-number-format:Standard;"+;
"	  text-align:center;"+;
"	  vertical-align:middle;"+;
"	  border-top:.5pt solid black;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:.5pt solid black;"+;
"	  background:silver;"+;
"	  mso-pattern:auto none;}"+;
".xl30"+;
"	  {mso-style-parent:style0;"+;
"     mso-number-format:0;"+;
"	  text-align:center;"+;
"	  vertical-align:middle;"+;
"   border-top:.5pt solid black;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:.5pt solid black;}"+;
".xl31"+;
"	  {mso-style-parent:style0;"+;
"	  mso-number-format:'\@';"+;
"	  text-align:center;"+;
"	  vertical-align:middle;"+;
"	  border-top:.5pt solid black;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:.5pt solid black;}"+;
".xl32"+;
"	  {mso-style-parent:style0;"+;
"	  font-weight:700;"+;
"	  font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"	  mso-number-format:Standard;"+;
"	  text-align:right;"+;
"	  vertical-align:middle;"+;
"	  border-top:none;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:none;}"+;
".xl33"+;
"	  {mso-style-parent:style0;"+;
"	  font-weight:700;"+;
"	  font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"	  mso-number-format:Standard;"+;
"	  text-align:center;"+;
"	  vertical-align:middle;"+;
"	  border-top:none;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:none;}"+;
".xl34"+;
"   {mso-style-parent:style0;"+;
"	  font-weight:700;"+;
"	  font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"	  mso-number-format:'_\(\0022R$ \0022* \#\,\#\#0\.00_\)\;_\(\0022R$ \0022* \\\(\#\,\#\#0\.00\\\)\;_\(\0022R$ \0022* \0022-\0022??_\)\;_\(\@_\)';"+;
"	  text-align:center;"+;
"	  vertical-align:middle;"+;
"	  border-top:none;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:.5pt solid black;"+;
"	  background:silver;"+;
"	  mso-pattern:auto none;}"+;
".xl35"+;
"	  {mso-style-parent:style0;"+;
"	  mso-number-format:Standard;"+;
"	  text-align:center;"+;
"	  vertical-align:middle;"+;
"	  border-top:none;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:none;}"+;
".xl36"+;
"	  {mso-style-parent:style0;"+;
"	  font-weight:700;"+;
"	  font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"	  mso-number-format:'_\(\0022R$ \0022* \#\,\#\#0\.00_\)\;_\(\0022R$ \0022* \\\(\#\,\#\#0\.00\\\)\;_\(\0022R$ \0022* \0022-\0022??_\)\;_\(\@_\)';"+;
"	  text-align:center;"+;
"	  vertical-align:middle;"+;
"	  border:.5pt solid windowtext;"+;
"	  background:silver;"+;
"	  mso-pattern:auto none;}"+;
".xl37"+;
"	  {mso-style-parent:style0;"+;
"	  font-weight:700;"+;
"	  font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"	  mso-number-format:'_\(\0022R$ \0022* \#\,\#\#0\.00_\)\;_\(\0022R$ \0022* \\\(\#\,\#\#0\.00\\\)\;_\(\0022R$ \0022* \0022-\0022??_\)\;_\(\@_\)';"+;
"	  text-align:center;"+;
"	  vertical-align:middle;"+;
"	  border-top:.5pt solid black;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:none;"+;
"	  background:silver;"+;
"	  mso-pattern:auto none;}"+;
".xl38"+;
"	  {mso-style-parent:style0;"+;
"	  color:white;"+;
"	  font-size:12.0pt;"+;
"	  font-weight:700;"+;
"	  font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"	  text-align:center;"+;
"	  border-top:.5pt solid windowtext;"+;
"	  border-right:none;"+;
"	  border-bottom:.5pt solid windowtext;"+;
"	  border-left:.5pt solid windowtext;"+;
"	  background:blue;"+;
"	  mso-pattern:auto none;}"+;
".xl39"+;
"	  {mso-style-parent:style0;"+;
"	  color:white;"+;
"	  font-size:12.0pt;"+;
"	  font-weight:700;"+;
"	  font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"	  text-align:center;"+;
"	  border-top:.5pt solid windowtext;"+;
"	  border-right:none;"+;
"	  border-bottom:.5pt solid windowtext;"+;
"   border-left:none;"+;
"	  background:blue;"+;
"	  mso-pattern:auto none;}"+;
".xl40"+;
"	  {mso-style-parent:style0;"+;
"	  color:white;"+;
"	  font-size:12.0pt;	font-weight:700;"+;
"     font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"	  text-align:center;"+;
"     border-top:.5pt solid windowtext;"+;
"	  border-right:.5pt solid windowtext;"+;
"	  border-bottom:.5pt solid windowtext;"+;
"	  border-left:none;"+;
"	  background:blue;"+;
"	  mso-pattern:auto none;}"+;
".xl41"+;
"	  {mso-style-parent:style0;"+;
"	  mso-number-format:'\#\,\#\#0\.00';"+;
"     text-align:right;"+;
"	  vertical-align:middle;"+;
"	  border-top:.5pt solid black;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:.5pt solid black;}"+;
".xl42"+;
"	  {mso-style-parent:style0;"+;
"	  mso-number-format:0;"+;
"	  text-align:center;"+;
"	  vertical-align:middle;}"+;
".xl43"+;
"	  {mso-style-parent:style0;"+;
"   color:white;"+;
"	  mso-number-format:0;"+;
"	  text-align:center;"+;
"	  vertical-align:middle;}"+;
".x144"+;
"	  {mso-style-parent:style0;"+;
"	  mso-number-format:'Short Date';"+;
"	  text-align:left;"+;
"	  vertical-align:middle;"+;
"     border-top:.5pt solid black;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:.5pt solid black;}"+;
".xl45"+;
"	{mso-style-parent:style0;"+;
"	mso-number-format:'\#\,\#\#0\.00';"+;
"   font-weight:700;"+;
"	mso-font-charset:0;"+;
"   text-align:right;"+;
"   vertical-align:middle;"+;
"   border-top:.5pt solid black;"+;
"   border-right:.5pt solid black;"+;
"   border-bottom:.5pt solid black;"+;
"   border-left:.5pt solid black;}"+;
".xl46"+;
"   {mso-style-parent:style0;"+;
"   mso-number-format:General;"+;
"   text-align:left;"+;
"   vertical-align:middle;"+;
"   border-top:.5pt solid black;"+;
"   border-right:.5pt solid black;"+;
"   border-bottom:.5pt solid black;"+;
"   border-left:.5pt solid black;}"+;
".xl48"+;
"   {mso-style-parent:style0;"+;
"		font-weight:700;"+;
"		font-family:Arial, sans-serif;"+;
"   mso-font-charset:0;"+;
"		mso-number-format:'\#\,\#\#0\.00';"+;
"   text-align:right;"+;
"		vertical-align:middle;"+;
"		border-top:.5pt solid black;"+;
"		border-right:.5pt solid black;"+;
"		border-bottom:.5pt solid black;"+;
"   border-left:.5pt solid black;"+;
"		background:silver;"+;
"   mso-pattern:auto none;}"+;
".xl47"+;
"	  {mso-style-parent:style0;"+;
"	  mso-number-format:'\#\,\#\#0\.00';"+;
"	  font-weight:700;"+;
"	  font-family:Arial, sans-serif;"+;
"	  mso-font-charset:0;"+;
"   text-align:rigth;"+;
"	  vertical-align:middle;"+;
"	  border-top:.5pt solid black;"+;
"	  border-right:.5pt solid black;"+;
"	  border-bottom:.5pt solid black;"+;
"	  border-left:none;"+;
"   background:silver;"+;
"	  mso-pattern:auto none;}--></style><!--[if gte mso 9]>"+;
"   <xml> <x:ExcelWorkbook>"+;
"  <x:ExcelWorksheets>"+;
"   <x:ExcelWorksheet>"+;
"    <x:Name>Exportação</x:Name>"+;
"    <x:WorksheetOptions>"+;
"     <x:FitToPage/>"+;
"     <x:Print>"+;
"     <x:FitHeight>30</x:FitHeight>"+;
"     <x:ValidPrinterInfo/>"+;
"     <x:Scale>10</x:Scale>"+;
"      <x:HorizontalResolution>600</x:HorizontalResolution>"+;
"      <x:VerticalResolution>600</x:VerticalResolution>"+;
"     </x:Print>"+;
"     <x:ShowPageBreakZoom/>"+;
"     <x:PageBreakZoom>100</x:PageBreakZoom>"+;
"     <x:Selected/>"+;
"     <x:DoNotDisplayGridlines/>"+;
"     <x:ProtectContents>False</x:ProtectContents>"+;
"     <x:ProtectObjects>False</x:ProtectObjects>"+;
"     <x:ProtectScenarios>False</x:ProtectScenarios>"+;
"    </x:WorksheetOptions>"+;
"   </x:ExcelWorksheet>"+;
"  </x:ExcelWorksheets>"+;
"  <x:WindowHeight>8190</x:WindowHeight>"+;
"  <x:WindowWidth>14700</x:WindowWidth>"+;
"  <x:WindowTopX>600</x:WindowTopX>"+;
"  <x:WindowTopY>435</x:WindowTopY>"+;
"  <x:ProtectStructure>False</x:ProtectStructure>"+;
"  <x:ProtectWindows>False</x:ProtectWindows>"+;
" </x:ExcelWorkbook> <x:ExcelName>"+;
"  <x:Name>_FilterDatabase</x:Name>"+;
"  <x:Hidden/>  <x:SheetIndex>1</x:SheetIndex>"+;
"  <x:Formula>=Exportação!$M$2:$AM$55</x:Formula>"+;
" </x:ExcelName> <x:ExcelName>  <x:Name>Print_Area</x:Name>"+;
"  <x:SheetIndex>1</x:SheetIndex>"+;              
" <x:Formula>=Exportação!$C$1:$"+JA108ColEx(nColunas)+"$"+AllTrim(Str(nLinhas))+"</x:Formula>"+;
" </x:ExcelName> <x:ExcelName> <x:Name>Print_Titles</x:Name>"+;
"  <x:SheetIndex>1</x:SheetIndex>"+;
"  <x:Formula>=Exportação!$1:$2</x:Formula>"+;
" </x:ExcelName></xml><![endif]--><!--[if gte mso 9]>"+;
"<xml> <o:shapedefaults v:ext='edit' spidmax='1030'/></xml><![endif]-->"+;
"</head><body link=blue vlink=purple>"+;
"<table x:str border=0 cellpaddin g=0 cellspacing=0 style='border-collapse:collapse;table-layout:fixed'>"+Chr(13)+Chr(10)

Return cFormato

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108TipoConf()
Seleção do tipo d configuração
Uso Geral. 
@author Clóvis Eduardo Teixeira
@since 11/04/20
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function JA108TipoConf()
Local cTipo     := ''            
Local oGrupTipo := Nil                                  
Local aItems    := {STR0046,STR0047}

	Define MsDialog oDlg Title STR0048 FROM 176, 188  To 320, 500 Pixel STYLE DS_MODALFRAME //Tipo de Configuração
	oDlg:lEscClose  := .F.
  	oCmbTipo := TJurCmbBox():New(020,050,060,010, oDlg, aItems,{|| })
							
		@ 010, 050 Say STR0049 Size 080, 008 Pixel Of oDlg // "Gravar configuração como:" 	
					
		@ 050, 035 BUTTON oBntConf Prompt STR0050    Size 28, 10 Of oDlg Pixel Action (cTipo := SubStr(oCmbTipo:cValor,1,1), oDlg:End()) //Confirmar
		@ 050, 095 BUTTON oBntConf Prompt STR0051 Size 28, 10 Of oDlg Pixel Action (cTipo := '0', oDlg:End()) //Cancelar
			
	Activate MsDialog oDlg Centered
  
Return cTipo


//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108Envol(cAssJur)
Função para concatenar os envolvidos do processo.
Uso Geral. 
@author Clóvis Eduardo Teixeira
@since 24/10/2012
@version 1.0
/*/
//------------------------------------------------------------------- 
Static Function JA108Envol(cAssJur, cCampo)
Local aAreaNT9   := NT9->(GetArea())
Local cCampoNome := "NT9_NOME"
Local cNomeEnvol := ''        

If Existblock("JA108NomeE")
	cCampoNome := ExecBlock("JA108NomeE",.F.,.F.,{cCampoNome})
Endif	

	NT9->( dbSetOrder( 2 ) )
	if NT9->( dbSeek( xFilial( 'NT9' ) + cAssJur) )
			
		While !NT9->(EOF()) .AND. xFilial( 'NT9' ) + cAssJur == NT9->NT9_FILIAL + NT9->NT9_CAJURI
		
		  if Empty(cNomeEnvol) 
		    if cCampo == 'NT9_CNOMEA' .And. NT9->NT9_TIPOEN == '1'
		  		cNomeEnvol := AllTrim(NT9->&(cCampoNome))
			  Elseif cCampo == 'NT9_CNOMEP' .And. NT9->NT9_TIPOEN == '2'
			    cNomeEnvol := AllTrim(NT9->&(cCampoNome))
			  Endif  
			Else    
		    if cCampo == 'NT9_CNOMEA' .And. NT9->NT9_TIPOEN == '1'
		  		cNomeEnvol := cNomeEnvol +' / '+ AllTrim(NT9->&(cCampoNome))
			  Elseif cCampo == 'NT9_CNOMEP' .And. NT9->NT9_TIPOEN == '2'
		  		cNomeEnvol := cNomeEnvol +' / '+ AllTrim(NT9->&(cCampoNome))
		    Endif
		  Endif
    
      NT9->( dbSkip() )
       
    End
                  
  Endif

RestArea( aAreaNT9 )

Return cNomeEnvol

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} J108VerUnd(cAssJur)
Função para verificar se há underlines duplicados apos o nome da tabela
Caso haja, será retirado

Uso Geral. 
@author Rafael Rezende Costa
@since 23/09/2013
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J108VerUnd(cCmp)
local cRet		:= ''	
Local nCarac	:= 0
Local nTmpNum	:= 0
Local nI		:= 0
Local lCont	:= .T.

Default cCmp := ''

	If cCmp <> ''
	
		cCmp	 := Alltrim(cCmp)
		nTmpNum := Len(cCmp)
		nCarac	 := J108RetUnd(cCmp)	
		
		If nCarac > 0
		
			cRet := RIGHT( cCmp,(nTmpNum - nCarac))	
			
			IF left( cRet, 1) == '_'				
				lCont := .T.
				nI := 1
			Else
				lCont := .F.
			EndIF
						
			WHILE lCont
			  cRet := RIGHT( cCmp,(nTmpNum - nCarac) - nI )
			  
			  IF left( cRet, 1) <> '_'
				lCont := .F.
				  Else
			  	nI++		  
			  EndIF
			ENDDO 	
		EndIf

	EndIf
	
Return cRet

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} J108RetUnd(cConteud, lRetQtdUnd)
Função para verificar a quantidade de underlines na expressão 
passada como parametro

Uso Geral. 
@author Rafael Rezende Costa
@since 02/10/2013
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J108RetUnd(cConteud, lRetQtdUnd)
Local nRet		:= 0
Local nQdade	:= 0
Local nTmpUnd	:= 0
Local nTot		:= 0

Default cConteud := ''
Default lRetQtdUnd := .F.
	
	If cConteud <> ''
		
		If ( nRet:= AT("_", cConteud, 5) ) == 0
			nRet := 4
			
		Else /*Há mais de um underscore */			

			nRet:= AT("_", cConteud, nRet)

			If lRetQtdUnd	
				/* Quantidade de underscore*/
				nAux := 0
				While( nRet := AT("_", cConteud, nRet+1 ) > 0)
					nAux++
				End

				nRet := nAux
			EndIF

		EndIf
	EndIf
Return nRet


//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} J108Extrat(cConteud)

Função para verificar a existência de algum registro na NV3 (Extrato) 
de acordo com os parametros.

Uso Geral. 

@author Rafael Rezende Costa
@since 15/10/2013
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J108Extrat()
Local lRet		:= .F.
Local cSQL		:= ''
Local aArea	:= GetArea()
Local cAlias	:= GetNextAlias()

	cSQL  := "SELECT COUNT(*) QTD FROM "+ RetSqlname('NV3') +" NV3 "+CRLF 
	cSQL  += " WHERE NV3.D_E_L_E_T_ = ' ' " +CRLF
	cSQL  += " AND NV3.NV3_FILIAL = '" + xFilial('NV3') + "'" 
									
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
	
	If !(cAlias)->( EOF() )
		If (cAlias)->QTD > 0
			lRet := .T.
		EndIf
	EndIf	

	(cAlias)->( dbcloseArea() )

RestArea(aArea)
	
Return lRet

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} J108NuzCpo(cTipoAs)

Função que retorna um array com todos os campos disponíveis na tela
de acordo com o assunto jurídico.

Uso Geral. 

@param cTipoAs Código do tipo de assunto jurídico

@return aRet Array com os campos

@author André Spirigoni Pinto
@since 15/10/2013
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J108NuzCpo(cTipoAs)
Local aRet := {}
Local cSQL		:= ''
Local aArea	:= GetArea()
Local cAlias	:= GetNextAlias()

	cSQL  := "SELECT NUZ.NUZ_CAMPO, NUZ.NUZ_DESCPO FROM "+ RetSqlname('NUZ') +" NUZ "+CRLF 
	cSQL  += " WHERE NUZ.D_E_L_E_T_ = ' ' " +CRLF
	cSQL  += " AND NUZ.NUZ_CTAJUR = '"+cTipoAs+"' " +CRLF
	cSQL  += " AND NUZ.NUZ_FILIAL = '" + xFilial('NUZ') + "'"
	cSQL  += " UNION "
	cSQL  += "SELECT NUZ.NUZ_CAMPO, NUZ.NUZ_DESCPO FROM "+ RetSqlname('NUZ') +" NUZ JOIN "+RetSqlname('NYB')+" NYB "+CRLF
	cSQL  += " ON (NUZ.NUZ_CTAJUR = NYB.NYB_CORIG AND NYB.NYB_COD = '"+cTipoAs+"')"+CRLF
	cSQL  += " WHERE NUZ.D_E_L_E_T_ = ' ' " +CRLF
	cSQL  += " AND NUZ.NUZ_FILIAL = '" + xFilial('NUZ') + "'"
	cSQL  += " AND NYB.NYB_FILIAL = '" + xFilial('NYB') + "'"
	cSQL  += " AND NOT EXISTS (SELECT 1 FROM "+RetSqlName("NYD")+" NYD WHERE NYD_CTPASJ ='"+ cTipoAs + "' AND NYD_CAMPO = NUZ.NUZ_CAMPO AND NYD.D_E_L_E_T_ = ' ') "
									
	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
	
	While !(cAlias)->( EOF() )
		aAdd(aRet,{(cAlias)->NUZ_CAMPO,(cAlias)->NUZ_DESCPO})
		(cAlias)->( dbSkip() )	
	End

	(cAlias)->( dbcloseArea() )

RestArea(aArea)
	
Return aRet


//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} J108CfgTab(cTabela, cTipoAs)

Função que verifica se a tabela recebida como parâmetro possui configuração de campos ou não.

Uso Geral. 

@param cTabela Nome da Tabela
@param cTipoAs Código do tipo de assunto jurídico

@return lRet .T. - Configuração, .F. - Não possui configuração

@author André Spirigoni Pinto
@since 25/04/2014
@version 1.0
/*/
//------------------------------------------------------------------- 
Function J108CfgTab(cTabela, cTipoAs)
Local lRet := .F.
Local cSQL		:= ''
Local aArea	:= GetArea()
Local cAlias	

cSQL  := "SELECT NYC.NYC_TABELA FROM "+ RetSqlname('NYC') +" NYC "+CRLF 
cSQL  += " WHERE NYC.D_E_L_E_T_ = ' ' " +CRLF
cSQL  += " AND NYC.NYC_CTPASJ = '"+cTipoAs+"' " +CRLF
cSQL  += " AND NYC.NYC_TABELA = '" + cTabela + "'"
cSQL  += " AND NYC.NYC_FILIAL = '" + xFilial('NYC') + "'"
									
If cTabela $ "NSZ/NTA/NT4"
	lRet := .T.
Else

	cAlias	:= GetNextAlias()

	cSQL := ChangeQuery(cSQL)
	dbUseArea(.T., 'TOPCONN', TcGenQry( ,, cSQL ) , cAlias, .T., .F.)
	
	While !(cAlias)->( EOF() )
		lRet := .T.
		(cAlias)->( dbSkip() )	
	End
	
	(cAlias)->( dbcloseArea() )
Endif

RestArea(aArea)
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA108NW8()
Função utilizada para pegar a lista de todos os valores históricos 
dos valores atualizáveis
Uso Geral.
@Return 	Array com os campos da NW8
@author André Spirigoni Pinto
@since 20/08/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA108NW8()
Local cQuery  := ""
Local cAlias  := GetNextAlias()
Local aArea   := GetArea()
Local aCampos := {}

cQuery := "SELECT DISTINCT NW8_CAMPH CAMPH FROM "+RetSqlName("NW8")+" NW8 "+ CRLF
cQuery += " WHERE NW8_FILIAL = '"+xFilial("NW8")+"' AND NW8.D_E_L_E_T_ = ' ' AND NW8.NW8_CAMPH > ''"

cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

(cAlias)->( dbGoTop() )

While !(cAlias)->( EOF() )

	aAdd(aCampos,Substr(AllTrim( (cAlias)->CAMPH ),1,At('_',AllTrim( (cAlias)->CAMPH ))))
	(cAlias)->( dbSkip() )

End

(cAlias)->( dbcloseArea() )

RestArea(aArea)

Return aCampos

//-------------------------------------------------------------------
/*/{Protheus.doc} JA108WaMes()
Função utilizada para determinar se o campo de ano mes deve estar habilitado ou não.
Uso Geral.
@Return 	Array com os campos da NW8
@author André Spirigoni Pinto
@since 20/08/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA108WaMes(aValores, aCampos, lAnoMes)
Local lRet := .F.
Local nI

If lAnomes
	For  nI := 1 to len(aCampos)
		If (aScan(aValores,{|x| At(x,aCampos[nI][3])>0}) > 0)
			lRet := .T.
			Exit
		Endif	
	Next
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} JA108Vld()
Função utilizada para validar se a exportação pode prosseguir ou não.
Uso Geral.
@Return 	Array com os campos da NW8
@author André Spirigoni Pinto
@since 20/08/14
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function JA108Vld(lAnoMes,cAnoMes, aValores, oGrupList)
Local lRet := .T.
Local lCmpAnoMes := JA108WaMes(aValores,oGrupList:aCmpSel,lAnoMes) 

If lRet .And. lAnoMes
	lRet := ((lCmpAnoMes .And. !Empty(cAnoMes)) .Or. (!lCmpAnoMes))  
	if !lRet
		JurMsgErro(STR0061) //"É obrigatório informar um ano-mês de referência quando uma tabela de histórico de valores é escolhida. Verificar."
	Endif
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GetListaImp(oLstFila, cCampo)
Retorna conteudo do campo passado no parametro cCampo, referente ao objeto grid da fila de impressao
Uso Exportacao Persolizada.
@param		oLstFila	- Grid da Fila de impressao
@param		cCampo		- Nome do campo que ira retornar o conteudo
@param		nLinha		- Numero da linha que deve retornar o conteudo
@Return 	cRetorno	- Conteudo do campo
@author Rafael Tenorio da Costa
@since 20/03/15
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GetListaImp(oLstFila, cCampo, nLinha)

	Local nPosCol 	:= 0
	Local cRetorno	:= ""
	
	Default cCampo 	:= "NQ3_CAJURI"
	Default nLinha	:= oLstFila:NAT
	
	If Len(oLstFila:aCols) > 0 
	
		nPosCol := aScan(oLstFila:aHeader,{ |z| Alltrim(z[2]) == cCampo })
		
		If nPosCol > 0 
			cRetorno := oLstFila:aCols[nLinha][nPosCol]
		Endif 	
	Endif
	
Return cRetorno

//-------------------------------------------------------------------                                                   
/*/{Protheus.doc} JA108Formu            
Função para as formulas na tabela cadastradas para a tabela 
Uso Geral. 

@return cQueryForm  Lista de formulas

@author Wellington Coelho
@since 03/06/15
@version 1.0
/*/
//-------------------------------------------------------------------  

Static Function JA108Formu( )
Local cQueryForm := ""

cQueryForm += "SELECT NZJ_DESC, NZJ_FUNC, NZJ_PARAM, NZJ_CRELAC "+ CRLF
cQueryForm += "  FROM "+RetSqlName("NZJ")+" NZJ, "+RetSqlName("NQ2")+" NQ2 " + CRLF
cQueryForm += " WHERE  NZJ_FILIAL = '"+xFilial("NZJ")+"'" + CRLF
cQueryForm += "   AND NQ2_FILIAL = '"+xFilial("NQ2")+"'" + CRLF
cQueryForm += "   AND NZJ.D_E_L_E_T_ = ' ' AND NQ2.D_E_L_E_T_ = ' '"+ CRLF
cQueryForm += "   :CWHERE:"+ CRLF

Return cQueryForm