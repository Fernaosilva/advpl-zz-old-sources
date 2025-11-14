#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'LOJA743.CH'

//--------------------------------------------------------
/*/{Protheus.doc} LOJA743
Monitor de Logs

@author  Carlos.Gorgulho
@since   20/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Function LOJA743()

Local aArea		:= GetArea()		// Armazena ultima area utilizada
Local cPerg		:= "LOJA743"		// Nome do Pergunte da rotina

// Define parametros
PutSX1(cPerg,"01",STR0027,STR0027,STR0027,"MV_CH1","N",01,0,0,"C","","","","","MV_PAR01","Importacao","Importacion","Import","","Exportacao","Exportacion","Export","","","","","","","","","")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza o pergunte: Exportacao ou Importacao ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.T.)

If MV_PAR01 == 1

	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Importacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ743Mnt()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exportacao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÙ
	LOJA748()

EndIf


RestArea(aArea)

Return
//--------------------------------------------------------
/*/{Protheus.doc} LJ743Mnt
Log de erro de Importação (MEZ)

@author  Carlos.Gorgulho
@since   20/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Function LJ743Mnt()

Local aObj    		:= {}				// Array para dimensionamento de tela do Dialog
Local aSizeAut		:= {}				// Array para dimensionamento de tela do Dialog
Local aInfo   		:= {}				// Array para dimensionamento de tela do Dialog
Local aPObj   		:= {}	  			// Array para dimensionamento de tela do Dialog
Local aStatus		:= {}				// Array com os status para filtro
Local aWS			:= {}				// Array com os WebServices para filtro
Local aMeto			:= {}				// Array com os metodos para filtro
Local aListMeto 	:= {}				// Array com o WS + Metodo para filtro
Local cMeto			:= ""	 			// Metodo selecionado para filtragem
Local cWS 			:= ""				// WS selecionado para filtragem
Local cFiltro 		:= ""				// Filtro selecionado
Local cStatus		:= ""				// Status selecionado para filtragem
Local cQuery		:= ""				// Query para filtrar os dados do log
Local cAlias		:= GetNextAlias()	// Alias para a query
Local dDeDt 		:= CTOD("")	 		// Data incial selecionada para filtragem
Local dAtDt 		:= CTOD("")	 		// Data final selecionada para filtragem
Local nPosFil		:= 0				// Posicao da opcao no array de filtro
Local nCor			:= 239				// Cor do painel
Local nOpcA			:= 0				// Variavel para confirmacao de gravacao
Local oDlg   	 	:= Nil				// Objeto do dialogo
Local oCbx    		:= Nil				// Objeto do combobox dos webservices
Local oCbx1   		:= Nil				// Objeto do combobox dos metodos dos webservices
Local oCbs	  		:= Nil

Private cCadastro	:= ""	 			// Nome da rotina no Dialog
Private aRotina		:= {}	  			// Opcoes no menu
  
cCadastro := STR0001		//"Cadastro Log de Importação"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as opcoes do menu ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aRotina,{ STR0002	,"AxPesqui()" , 0, 1})		//"Pesquisar"
AAdd(aRotina,{ STR0003	,"AxVisual()" , 0, 2})		//"Visualizar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na tabela de Log ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("MEZ")
MEZ->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta query para filtrar os dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
cQuery += "		MEZ_FILIAL,"
cQuery += "		CASE MEZ_STFLAG WHEN 'A' Then 'A-Aberto' ELSE 'X-Concluido' END AS MEZ_STFLAG," 
cQuery += "		MEZ_ECWS, "
cQuery += "		MEZ_ECMETO "
cQuery += "	FROM " + RetSQLName("MEZ") + " MEZ "
cQuery += "WHERE "
cQuery += "		D_E_L_E_T_ <> '*'	"
cQuery += "GROUP BY "
cQuery += "		MEZ_FILIAL, MEZ_STFLAG,  MEZ_ECWS,  MEZ_ECMETO "

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .T., .T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona opcoes para filtro na tela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aWS       := {STR0004}		//"Todos"
aMeto     := {STR0004}		//"Todos"

While (cAlias)->( !EOF() )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a opcao de filtro por status ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosFil	:= Ascan(aStatus,(cAlias)->MEZ_STFLAG)

	If (nPosFil == 0)
		aadd(aStatus, (cAlias)->MEZ_STFLAG)
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a opcao de filtro por WS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosFil	:= Ascan(aWs,(cAlias)->MEZ_ECWS)

	If (nPosFil == 0)
		aadd(aWs, (cAlias)->MEZ_ECWS)
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a opcao de filtro por Metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosFil	:= Ascan(aMeto,(cAlias)->MEZ_ECMETO)
	
	If (nPosFil = 0)
		aadd(aListMeto,{(cAlias)->MEZ_ECWS,(cAlias)->MEZ_ECMETO} )
	Endif
	
	(cAlias)->( dbSkip() )
	
End 

(cAlias)->( dbCloseArea() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seta os filtros Defaults ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( Len(aStatus) > 0 )
	cStatus := aStatus[1]
Endif

cWS := aWs[1]
cMeto := aMeto[1]
cFiltro := ""
dDeDt := CTOD("01/01/2014")
dAtDt := CTOD("31/12/2049")

dbSelectArea("MEZ")
MEZ->( DbGoTop() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta interface do monitor de Logs ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSizeAut  := MsAdvSize()

aADD( aObj, { 100, 030, .T., .F. })
aADD( aObj, { 355, 200, .F., .T. })
aADD( aObj, { 100, 015, .T., .F. })

aInfo := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }

aPObj := MsObjSize( aInfo, aObj)

DEFINE MSDIALOG oDlg TITLE cCadastro From aSizeAut[7],00 To aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL

	oPanel:= tPanel():New(aPObj[1,1], aPObj[1,2], "", oDlg,,,,,RGB(nCor,nCor,nCor), (aPObj[1,4]-aPObj[1,2]), (aPObj[1,3]-aPObj[1,1]),.T.,.F.)
	@004,001  SAY STR0005		SIZE 30, 09 OF oPanel PIXEL  		// "FILTROS:"
	@004,050  SAY STR0006		SIZE 30, 09 OF oPanel PIXEL 		// "STATUS "
	@004,120  SAY STR0007		SIZE 35, 25 OF oPanel PIXEL  		// "WEBSERVICE"
	@004,190  SAY STR0008		SIZE 30, 09 OF oPanel PIXEL  		// "METODOS"
	@004,260  SAY STR0009		SIZE 30, 09 OF oPanel PIXEL  		// "DATA"
	@014,260  SAY STR0010		SIZE 10, 09 OF oPanel PIXEL  		// "De:"
	@012,270  MSGET dDeDt     	SIZE 40, 09 OF oPanel PIXEL          
	@014,315  SAY STR0011     	SIZE 10, 09 OF oPanel PIXEL  		// "Ate:"
	@012,330  MSGET dAtDt     	SIZE 40, 09 OF oPanel PIXEL  	

	oSButton := SButton():New( 015,380,17,{|x| LJ743Filtra(@oDlg,@oBrowse,cStatus,cWs,cMeto,dDeDt,dAtDt)},oDlg,.T.,,) 
		
	oCbs := TComboBox():New( 015,050,{|u| if( Pcount( )>0, cStatus:= u, cStatus )},aStatus,050,017,oDlg,,{|x| LJ743Filtra(@oDlg,@oBrowse,cStatus,cWs,cMeto,dDeDt,dAtDt)},,,,.T.,,,,,,,,,"cStatus")
	oCbx := TComboBox():New( 015,120,{|u| if( Pcount( )>0, cWs:= u, cWs )},aWs,050,026,oDlg,,{|x| LJ743MdaCbx(@oDlg, cWs, @oCbx1, aListmeto)},,,,.T.,,,,,,,,,"cWs")
	oCbx1:= TComboBox():New( 015,190,{|u| if( Pcount( )>0, cMeto:= u, cMeto )},aMeto,050,026,oDlg,,{|x| LJ743Filtra(@oDlg,@oBrowse,cStatus,cWs,cMeto,dDeDt,dAtDt)},,,,.T.,,,,,,,,,"cMeto")
		
	oBrowse := BrGetDDB():New( aPObj[2,1],aPObj[2,2],(aPObj[1,4]-aPObj[1,2]),aPObj[2,4],,,,oDlg,,,,,{|x| LJ743Detalhe()},,,,,,,.F.,"MEZ",.T.,,.F.,,, )
	oBrowse:AddColumn( TCColumn():New(STR0012	,{||Posicione("MEY",1, FWXFilial("MEY")+MEZ->MEZ_ECREFE ,"MEY_LOJA") },"@!",,,"LEFT",,,.F.,,,,,))	//"Filial"
	oBrowse:AddColumn( TCColumn():New(STR0013	,{||MEZ->MEZ_STFLAG },"@!(1)",,,"LEFT",,,.F.,,,,,))		//"Status"
	oBrowse:AddColumn( TCColumn():New(STR0014	,{||MEZ->MEZ_ECWS },"@!(10)",,,"LEFT",,,.F.,,,,,))		//"WebService"
	oBrowse:AddColumn( TCColumn():New(STR0015	,{||MEZ->MEZ_ECMETO },"@!(10)",,,"LEFT",,,.F.,,,,,))		//"Metodo"
	oBrowse:AddColumn( TCColumn():New(STR0016	,{||MEZ->MEZ_ECDATA },,,,"LEFT",,,.F.,,,,,))				//"Data"
	oBrowse:AddColumn( TCColumn():New(STR0017	,{||MEZ->MEZ_ECHORA },,,,"LEFT",,,.F.,,,,,))				//"Hora"

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1, oDlg:End()},{||oDlg:End()},,,,)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJ743MdaCbx
Seleciona os metodos do webservice selecionado pelo usuario
para o combobox de metodos

@param	oDlg		Objeto do Dialog	
@param	cWs			WebService selecionado para a filtragem
@param	oCbx1 		Objeto do combobox dos metodos
@param	aListmeto	Array com todos os metodos encontrados 	
       	
@author  Carlos.Gorgulho
@since   20/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Static Function LJ743MdaCbx(oDlg, cWs, oCbx1, aListmeto)

Local aMeto	  		:= {}			// Array dos metodos de filtragem
Local nFor	   		:= 0			// Contador do comando For

Default oDlg		:= Nil
Default cWs			:= ""
Default oCbx1		:= Nil
Default aListmeto	:= {}

aMeto := {STR0004}	//"Todos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta array com os metodos para filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nFor := 1 to Len(aListmeto)

	If Alltrim(aListmeto[nFor][1]) == Alltrim(cWs)
		aADD(aMeto, aListmeto[nFor][2])
	Endif

Next nFor

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a interface ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oDlg <> Nil
	oCbx1:SetItems(aMeto)  
	oCbx1:Refresh()
	oDlg:Refresh()
EndIf	

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJ743MdaCbx
Monta a condicao de filtragem

@param	oDlg		Objeto do Dialog	
@param	oBrowse		Objeto do browse
@param	cStatus		Status selecionado para a filtragem
@param	cWs			WebService selecionado para a filtragem
@param	cMeto		Metodo selecionado para a filtragem
@param	dDeDt 		Data inicial para a filtragem
@param	dAtDt		Data final para a filtragem
       	
@author  Carlos.Gorgulho
@since   20/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Static Function LJ743Filtra(oDlg, oBrowse, cStatus,cWs, cMeto, dDeDt, dAtDt)

Local cFiltro	:= ""  		// Condicao de filtragem
Local lRet		:= .T. 		// Variavel de retorno

Default oDlg    := Nil
Default oBrowse := Nil
Default cStatus := ""
Default cWs     := ""
Default cMeto   := ""
Default dDeDt   := CtoD("")
Default dAtDt   := CtoD("")

dbSelectArea("MEZ")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta as condicoes para o filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If ( Upper(cWs) == Upper(AllTrim(STR0004))) .And. (Upper(cMeto) == Upper(AllTrim(STR0004)))	//"Todos"
	cFiltro := "MEZ_STFLAG = '"+SubStr(cStatus,1,1)+"'"
Endif

If  (Upper(cWs) <> Upper(AllTrim(STR0004))) .And. (Upper(cMeto) == Upper(AllTrim(STR0004)))	//"Todos"
	cFiltro := "MEZ_STFLAG = '"+SubStr(cStatus,1,1)+"' .AND. MEZ_ECWS = '"+cWs+"'"
Endif

If  (Upper(cWs) == Upper(AllTrim(STR0004))) .And. (Upper(cMeto) <> Upper(AllTrim(STR0004)))	//"Todos"
	cFiltro := "MEZ_STFLAG = '"+SubStr(cStatus,1,1)+"' .AND. MEZ_ECMETO = '"+cMeto+"'"
Endif

If  (Upper(cWs) <> Upper(AllTrim(STR0004))) .And. (Upper(cMeto) <> Upper(AllTrim(STR0004)))	//"Todos"
	cFiltro := "MEZ_STFLAG = '"+SubStr(cStatus,1,1)+"' .AND. MEZ_ECWS = '"+cWs+"' .AND. MEZ_ECMETO = '"+cMeto+"'"
Endif

If  !( Empty(dDeDt) ) .And. !( Empty(dAtDt) )
    cFiltro += " .AND. DTOS(MEZ_ECDATA) >= '"+DTOS(dDeDt)+"' .AND. DTOS(MEZ_ECDATA) <= '"+DTOS(dAtDt)+"'"
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Insere o filtro na tabela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET FILTER TO &(cFiltro)
MEZ->( DbGotop() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a interface ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oDlg <> Nil
	oBrowse:refresh()
	oDlg:Refresh()
EndIf
	
Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LJ743MdaCbx
Interface com o detalhe do erro selecionado

@author  Carlos.Gorgulho
@since   20/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Static Function LJ743Detalhe()

Local aAreaMEZ	:= MEZ->( GetArea() )		// Salva a area da tabela MEZ
Local cStatus	:= MEZ->MEZ_STFLAG			// Status do log de erro
Local cNvl		:= MEZ->MEZ_ECNVL			// Nivel da execucao do log de erro
Local cSeq		:= MEZ->MEZ_ECSEQ			// Codigo sequencial do log de erro
Local cRef		:= MEZ->MEZ_ECREFE			// Codigo de referencia a tabela intermediaria
Local cWs		:= MEZ->MEZ_ECWS			// WebService do log de erro
Local cMetWs	:= MEZ->MEZ_ECMETO			// Metodo do log de erro
Local cData		:= MEZ->MEZ_ECDATA			// Data do log de erro
Local cHora		:= MEZ->MEZ_ECHORA			// Hora do log de erro
Local cDetalhe	:= MEZ->MEZ_ECMENS			// Mensagem do log de erro
Local cJob		:= MEZ->MEZ_ECJOB			// Job que gerou o log de erro
Local cSoldt	:= MEZ->MEZ_ECDTS			// Data da Solucao do log de erro
Local cSolHr	:= MEZ->MEZ_ECHRS			// Hora da solucao do log de erro
Local cUser		:= MEZ->MEZ_ECUSER			// Usuario que processou a solucao do log de erro
Local cXML		:= ""						// XML do log de erro
Local cLoja		:= ""
Local nOpcA		:= 0						// Confirmacao da gravacao
Local oDlg1		:= Nil						// Objeto do Dialogo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca o XML na tabela intermediaria ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("MEY")
MEY->( DbSetOrder(1) )
If MEY->( DbSeek(FWxFilial("MEY") + cRef ) )
	cXML  := StrTran(MEY->MEY_ECXML,"><",">"+CRLF+"<") 
	cLoja := AllTrim(MEY->MEY_LOJA)
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta interface do detalhe do Logs ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 TITLE STR0018 Style DS_MODALFRAME FROM 0,0 TO 700,585 OF oMainWnd PIXEL	   			//"Detalhe do LOG"
 
oDlg1:lEscClose:=.F.

@010,010 Say STR0013 Size 30, 09 Of oDlg1 Pixel		//"Status"
If cStatus == "A"
	@009,030 ComboBox oCombo Var cStatus Items {"A-"+STR0019,"X-"+STR0020} Size 45, 09 Of oDlg1 Pixel		//"Aberto"#"Concluido"	
Else
	@009,030 ComboBox oCombo Var cStatus Items {"X-"+STR0020} Size 45, 09 Of oDlg1 Pixel					//"Concluido"
EndIf	                                         

@010,080 Say STR0021 Size 30,09 Of oDlg1 Pixel																//"Nível:"
@009,095 MsGet cLoja When .F. Size 20,09 Of oDlg1 Pixel 
@010,120 Say STR0022 Size 30,09 Of oDlg1 Pixel														 		//"Sequencial:"
@009,150 MsGet cSeq When .F. Size 50,09 Of oDlg1 Pixel                                                	
@010,205 Say STR0023 Size 30,09 Of oDlg1 Pixel													  	  		//"Referencia:"
@009,235 MsGet cRef When .F. Size 50,09 Of oDlg1 Pixel 

@035,010 Say STR0014 Size 40,09 Of oDlg1 Pixel																//"WebService"
@034,042 MsGet cWs When .F. Size 110,09 Of oDlg1 Pixel 
@035,153 Say STR0015 Size 40,09 Of oDlg1 Pixel																//"Metodo"
@034,175 MsGet cMetWs When .F. Size 110,09 Of oDlg1 Pixel

@060,010 Say STR0016 Size 30,09 Of oDlg1 Pixel																//"Data"
@059,030 MsGet cData When .F. Size 40,09 Of oDlg1 Pixel 
@060,075 Say STR0017 Size 30,09 Of oDlg1 Pixel																//"Hora"
@059,090 MsGet cHora When .F. Size 30,09 Of oDlg1 Pixel
@060,130 Say STR0024 Size 20,09 Of oDlg1 Pixel																//"Job:"
@059,145 MsGet cJob When .F. Size 130,09 Of oDlg1 Pixel    

@080,010 TO 115,285 LABEL STR0025 OF oDlg1 PIXEL																//"Solução"
@095,015 Say STR0016 Size 30,09 Of oDlg1 Pixel																//"Data"
@094,030 MsGet cSoldt When .F. Size 40,09 Of oDlg1 Pixel 
@095,080 Say STR0017 Size 30,09 Of oDlg1 Pixel			   													//"Hora"
@094,095 MsGet cSolHr When .F. Size 30,09 Of oDlg1 Pixel
@095,135 Say STR0026 Size 30,09 Of oDlg1 Pixel																//"Usuário:"
@094,158 MsGet cUser When .F. Size 120,09 Of oDlg1 Pixel

@125,010 TO 225,285 LABEL "XML" OF oDlg1 PIXEL
oTMultiget1 := tMultiget():new(135,015, {| u | If( PCount() > 0, cXML := u, cXML ) }, oDlg1, 262,085, , , , , , .T. )

oTMultiget2 := tMultiget():new(230,010, {| u | If( PCount() > 0, cDetalhe := u, cDetalhe ) }, oDlg1, 275,100, , , , , , .T. )

ACTIVATE MSDIALOG oDlg1 CENTER ON INIT EnchoiceBar(oDlg1,{|| nOpcA := 1, IIF(Lj743Atu(oDlg1,cStatus,cSeq,cRef,nOpcA),oDlg1:End(),NIL)},{||oDlg1:End()},,,,)
                                  
RestArea(aAreaMEZ)

Return       


//--------------------------------------------------------
/*/{Protheus.doc} Lj743Atu
Monta a condicao de filtragem

@param	oDlg1		Objeto do Dialog	
@param	cStatus		Status selecionado para a filtragem
@param	cSeq		Codigo sequencial do log de erro
@param	cRef		Codigo de referencia a tabela intermediaria
@param	nOpcA 		Confirmacao da gravacao
       	
@author  Carlos.Gorgulho
@since   20/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Static Function Lj743Atu(oDlg1, cStatus, cSeq, cRef,nOpcA)
 
Local cOrig		:= MEZ->MEZ_STFLAG		// Status antes da gravacao
Local cUser		:= __cUserID			// Codigo do usuario
Local cNomUs	:= ""					// Nome do usuario
Local lRet		:= .T.			   		// Retorno da funcao

Default oDlg1   := Nil
Default cStatus := ""
Default cSeq    := ""
Default cRef    := ""
Default nOpcA   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca o nome do usuario ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PswOrder(2)
If PswSeek(Alltrim(cUser) )
	cNomUs := PswRet(1)[1][2] 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Altera os registros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If nOpcA == 1 .AND. SubStr(cStatus,1,1) <> cOrig

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza registro de Log ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("MEZ")
	MEZ->( dbSetOrder(6) )
	If MEZ->( dbSeek(FWxFilial("MEZ") + cOrig + cSeq ) )
		
		RecLock("MEZ",.F.)
		
		MEZ->MEZ_STFLAG := "X"
		MEZ->MEZ_ECDTS	:= Date()
		MEZ->MEZ_ECHRS	:= Time()
		MEZ->MEZ_ECUSER	:= cUser + " - " + cNomUs
		
		MEZ->( MsUnLock() )
    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza registro da intermediaria ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("MEY")
		MEY->( dbSetOrder(1) )
		If MEY->( dbSeek(FWxFilial("MEY") + cRef ) )
			
			RecLock("MEY",.F.)
			
			MEY->MEY_STFLAG := "A"
			
			MEY->( MsUnLock() )
	
		EndIf
	
	Else
	
		lRet := .F.
	
	EndIf

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a interface ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oDlg1 <> Nil
	oDlg1:Refresh()
EndIf    

Return lRet                       