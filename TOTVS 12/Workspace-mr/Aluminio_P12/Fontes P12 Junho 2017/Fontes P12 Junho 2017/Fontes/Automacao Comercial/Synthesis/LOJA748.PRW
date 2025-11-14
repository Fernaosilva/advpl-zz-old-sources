#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'LOJA748.CH'

//--------------------------------------------------------
/*/{Protheus.doc} LOJA748
Log de erro de Exportação (MF4)

@author  Carlos.Gorgulho
@since   20/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Function LOJA748()

Local aObj    	:= {}				// Array para dimensionamento de tela do Dialog
Local aSizeAut	:= {}				// Array para dimensionamento de tela do Dialog
Local aInfo   	:= {}				// Array para dimensionamento de tela do Dialog
Local aPObj   	:= {}	  			// Array para dimensionamento de tela do Dialog
Local aStatus	:= {}				// Array com os status para filtro
Local aWS		:= {}				// Array com os WebServices para filtro
Local aMeto		:= {}				// Array com os metodos para filtro
Local aListMeto := {}				// Array com o WS + Metodo para filtro
Local cMeto		:= ""	 			// Metodo selecionado para filtragem
Local cWS 		:= ""				// WS selecionado para filtragem
Local cFiltro 	:= ""				// Filtro selecionado
Local cStatus	:= ""				// Status selecionado para filtragem
Local cQuery	:= ""				// Query para filtrar os dados do log
Local cAlias	:= GetNextAlias()	// Alias para a query
Local dDeDt 	:= CTOD("")	 		// Data incial selecionada para filtragem
Local dAtDt 	:= CTOD("")	 		// Data final selecionada para filtragem
Local nPosFil	:= 0				// Posicao da opcao no array de filtro
Local nCor		:= 239				// Cor do painel
Local nOpcA		:= 0				// Variavel para confirmacao de gravacao
Local oDlg   	:= Nil				// Objeto do dialogo
Local oCbx    	:= Nil				// Objeto do combobox dos webservices
Local oCbx1   	:= Nil				// Objeto do combobox dos metodos dos webservices
Local oCbs	  	:= Nil

Private cCadastro	:= ""	 			// Nome da rotina no Dialog
Private aRotina		:= {}	  			// Opcoes no menu
  
cCadastro := STR0001		//"Cadastro Log de Exportação"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Defini as opcoes do menu ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aRotina,{ STR0002	,"AxPesqui()" , 0, 1})		//"Pesquisar"
AAdd(aRotina,{ STR0003	,"AxVisual()" , 0, 2})		//"Visualizar"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na tabela de Log ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("MF4")
MF4->(DbGoTop())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta query para filtrar os dados ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT "
cQuery += "		MF4_FILIAL,"

If SuperGetMv("MV_RFID",, .F.) 
	cQuery += "		CASE MF4_ECFLAG WHEN '1' Then '1-Aberto' ELSE '0-Concluido' END AS MF4_ECFLAG,"
Else
	cQuery += "		CASE MF4_STFLAG WHEN 'A' Then 'A-Aberto' ELSE 'X-Concluido' END AS MF4_STFLAG,"
EndIf
 
cQuery += "		MF4_ECWS, "
cQuery += "		MF4_ECMETO "
cQuery += "	FROM " + RetSQLName("MF4") + " MF4 "
cQuery += "WHERE "
cQuery += "		MF4.D_E_L_E_T_ <> '*'	"
cQuery += "GROUP BY "

If SuperGetMv("MV_RFID",, .F.) 
	cQuery += "		MF4_FILIAL, MF4_ECFLAG,  MF4_ECWS,  MF4_ECMETO,  MF4_ECORD "
Else
	cQuery += "		MF4_FILIAL, MF4_STFLAG,  MF4_ECWS,  MF4_ECMETO,  MF4_ECORD "
EndIf	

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
	If SuperGetMv("MV_RFID",, .F.) 
	
		nPosFil	:= Ascan(aStatus,(cAlias)->MF4_ECFLAG)
	
		If (nPosFil == 0)
			aadd(aStatus, (cAlias)->MF4_ECFLAG)
		EndIf
		
	Else
	
		nPosFil	:= Ascan(aStatus,(cAlias)->MF4_STFLAG)
	
		If (nPosFil == 0)
			aadd(aStatus, (cAlias)->MF4_STFLAG)
		EndIf
	
	EndIf	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a opcao de filtro por WS ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosFil	:= Ascan(aWs,(cAlias)->MF4_ECWS)

	If (nPosFil == 0)
		aadd(aWs, (cAlias)->MF4_ECWS)
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica a opcao de filtro por Metodo ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPosFil	:= Ascan(aMeto,(cAlias)->MF4_ECMETO)
	
	If (nPosFil = 0)
		aadd(aListMeto,{(cAlias)->MF4_ECWS,(cAlias)->MF4_ECMETO} )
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

cWS 	:= aWs[1]
cMeto 	:= aMeto[1]
cFiltro := ""
dDeDt 	:= CTOD("01/01/2014")
dAtDt 	:= CTOD("31/12/2049")

dbSelectArea("MF4")
MF4->( DbGoTop() )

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

	oSButton := SButton():New( 015,380,17,{|x| LJ748Filtra(@oDlg,@oBrowse,cStatus,cWs,cMeto,dDeDt,dAtDt)},oDlg,.T.,,) 
		
	oCbs := TComboBox():New( 015,050,{|u| if( Pcount( )>0, cStatus:= u, cStatus )},aStatus,050,017,oDlg,,{|x| LJ748Filtra(@oDlg,@oBrowse,cStatus,cWs,cMeto,dDeDt,dAtDt)},,,,.T.,,,,,,,,,"cStatus")
	oCbx := TComboBox():New( 015,120,{|u| if( Pcount( )>0, cWs:= u, cWs )},aWs,050,026,oDlg,,{|x| LJ748MdaCbx(@oDlg, cWs, @oCbx1, aListmeto)},,,,.T.,,,,,,,,,"cWs")
	oCbx1:= TComboBox():New( 015,190,{|u| if( Pcount( )>0, cMeto:= u, cMeto )},aMeto,050,026,oDlg,,{|x| LJ748Filtra(@oDlg,@oBrowse,cStatus,cWs,cMeto,dDeDt,dAtDt)},,,,.T.,,,,,,,,,"cMeto")
		
	oBrowse := BrGetDDB():New( aPObj[2,1],aPObj[2,2],(aPObj[1,4]-aPObj[1,2]),aPObj[2,4],,,,oDlg,,,,,{|x| LJ748Detalhe()},,,,,,,.F.,"MF4",.T.,,.F.,,, )
	oBrowse:AddColumn( TCColumn():New(STR0012	,{||Posicione("MF3",1, FWXFilial("MF3")+MF4->MF4_ECREFE ,"MF3_LOJA") },"@!",,,"LEFT",,,.F.,,,,,))			//"Filial"

	If SuperGetMv("MV_RFID",, .F.) 
		oBrowse:AddColumn( TCColumn():New(STR0013	,{||MF4->MF4_ECFLAG },"@!(1)",,,"LEFT",,,.F.,,,,,))		//"Status"
	Else	
		oBrowse:AddColumn( TCColumn():New(STR0013	,{||MF4->MF4_STFLAG },"@!(1)",,,"LEFT",,,.F.,,,,,))		//"Status"
	EndIf	

	oBrowse:AddColumn( TCColumn():New(STR0014	,{||MF4->MF4_ECWS },"@!(10)",,,"LEFT",,,.F.,,,,,))		//"WebService"
	oBrowse:AddColumn( TCColumn():New(STR0015	,{||MF4->MF4_ECMETO },"@!(10)",,,"LEFT",,,.F.,,,,,))		//"Metodo"
	oBrowse:AddColumn( TCColumn():New(STR0027	,{||MF4->MF4_ECORD },"@!(10)",,,"LEFT",,,.F.,,,,,))		//"Ordem"

	oBrowse:AddColumn( TCColumn():New(STR0028	,{||Posicione("MF1",4, FWXFilial("MF1")+"A"+MF4->MF4_ECWS+MF4->MF4_ECORD ,"MF1_ECDESC") },"@!(10)",,,"LEFT",,,.F.,,,,,))		//"Desc."

	oBrowse:AddColumn( TCColumn():New(STR0016	,{||MF4->MF4_ECDATA },,,,"LEFT",,,.F.,,,,,))				//"Data"
	oBrowse:AddColumn( TCColumn():New(STR0017	,{||MF4->MF4_ECHORA },,,,"LEFT",,,.F.,,,,,))				//"Hora"

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1, oDlg:End()},{||oDlg:End()},,,,)

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJ748MdaCbx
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
Static Function LJ748MdaCbx(oDlg, cWs, oCbx1, aListmeto)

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
/*/{Protheus.doc} LJ748Filtra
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
Static Function LJ748Filtra(oDlg, oBrowse, cStatus,cWs, cMeto, dDeDt, dAtDt)

Local cFiltro	:= ""  		// Condicao de filtragem
Local lRet		:= .T. 		// Variavel de retorno

Default oDlg    := Nil
Default oBrowse := Nil
Default cStatus := ""
Default cWs     := ""
Default cMeto   := ""
Default dDeDt   := CtoD("")
Default dAtDt   := CtoD("")

dbSelectArea("MF4")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta as condicoes para o filtro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If SuperGetMv("MV_RFID",, .F.) 

	If ( Upper(cWs) == Upper(AllTrim(STR0004))) .And. (Upper(cMeto) == Upper(AllTrim(STR0004)))	//"Todos"
		cFiltro := "MF4_ECFLAG = '"+SubStr(cStatus,1,1)+"'"
	Endif
	
	If  (Upper(cWs) <> Upper(AllTrim(STR0004))) .And. (Upper(cMeto) == Upper(AllTrim(STR0004)))	//"Todos"
		cFiltro := "MF4_ECFLAG = '"+SubStr(cStatus,1,1)+"' .AND. MF4_ECWS = '"+cWs+"'"
	Endif
	
	If  (Upper(cWs) == Upper(AllTrim(STR0004))) .And. (Upper(cMeto) <> Upper(AllTrim(STR0004)))	//"Todos"
		cFiltro := "MF4_ECFLAG = '"+SubStr(cStatus,1,1)+"' .AND. MF4_ECMETO = '"+cMeto+"'"
	Endif
	
	If  (Upper(cWs) <> Upper(AllTrim(STR0004))) .And. (Upper(cMeto) <> Upper(AllTrim(STR0004)))	//"Todos"
		cFiltro := "MF4_ECFLAG = '"+SubStr(cStatus,1,1)+"' .AND. MF4_ECWS = '"+cWs+"' .AND. MF4_ECMETO = '"+cMeto+"'"
	Endif

Else

	If ( Upper(cWs) == Upper(AllTrim(STR0004))) .And. (Upper(cMeto) == Upper(AllTrim(STR0004)))	//"Todos"
		cFiltro := "MF4_STFLAG = '"+SubStr(cStatus,1,1)+"'"
	Endif
	
	If  (Upper(cWs) <> Upper(AllTrim(STR0004))) .And. (Upper(cMeto) == Upper(AllTrim(STR0004)))	//"Todos"
		cFiltro := "MF4_STFLAG = '"+SubStr(cStatus,1,1)+"' .AND. MF4_ECWS = '"+cWs+"'"
	Endif
	
	If  (Upper(cWs) == Upper(AllTrim(STR0004))) .And. (Upper(cMeto) <> Upper(AllTrim(STR0004)))	//"Todos"
		cFiltro := "MF4_STFLAG = '"+SubStr(cStatus,1,1)+"' .AND. MF4_ECMETO = '"+cMeto+"'"
	Endif
	
	If  (Upper(cWs) <> Upper(AllTrim(STR0004))) .And. (Upper(cMeto) <> Upper(AllTrim(STR0004)))	//"Todos"
		cFiltro := "MF4_STFLAG = '"+SubStr(cStatus,1,1)+"' .AND. MF4_ECWS = '"+cWs+"' .AND. MF4_ECMETO = '"+cMeto+"'"
	Endif

EndIf
	
If  !( Empty(dDeDt) ) .And. !( Empty(dAtDt) )
    cFiltro += " .AND. DTOS(MF4_ECDATA) >= '"+DTOS(dDeDt)+"' .AND. DTOS(MF4_ECDATA) <= '"+DTOS(dAtDt)+"'"
EndIf   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Insere o filtro na tabela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET FILTER TO &(cFiltro)
MF4->( DbGotop() )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza a interface ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oDlg <> Nil
	oBrowse:refresh()
	oDlg:Refresh()
EndIf
	
Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LJ748MdaCbx
Interface com o detalhe do erro selecionado

@author  Carlos.Gorgulho
@since   20/03/2014
@version P11.8

/*/
//--------------------------------------------------------
Static Function LJ748Detalhe()

Local aAreaMF4	:= MF4->( GetArea() )		// Salva a area da tabela MF4
Local cStatus	:= MF4->MF4_STFLAG			// Status do log de erro
Local cSeq		:= MF4->MF4_ECSEQ			// Codigo sequencial do log de erro
Local cRef		:= MF4->MF4_ECREFE			// Codigo de referencia a tabela intermediaria
Local cWs		:= Posicione("MF1",4, FWXFilial("MF1")+"A"+MF4->MF4_ECWS+MF4->MF4_ECORD ,"MF1_ECDESC") //MF4->MF4_ECWS	// WebService do log de erro
Local cECVCHV	:= Posicione("MF3",1, FWXFilial("MF3")+MF4->MF4_ECREFE ,"MF3_ECVCHV") // Chave dos campos MF3
Local cECCCHV	:= Posicione("MF3",1, FWXFilial("MF3")+MF4->MF4_ECREFE ,"MF3_ECCCHV") // Chave dos registros MF3
Local cXML		:= Posicione("MF3",1, FWXFilial("MF3")+MF4->MF4_ECREFE ,"MF3_ECXML") // XML de envio MF3
Local cLoja		:= Posicione("MF3",1, FWXFilial("MF3")+MF4->MF4_ECREFE ,"MF3_LOJA") // Loja
Local cMetWs	:= MF4->MF4_ECMETO			// Metodo do log de erro
Local cData		:= MF4->MF4_ECDATA			// Data do log de erro
Local cHora		:= MF4->MF4_ECHORA			// Hora do log de erro
Local cDetalhe	:= MF4->MF4_ECMENS			// Mensagem do log de erro
Local cJob		:= MF4->MF4_ECJOB			// Job que gerou o log de erro
Local cSoldt	:= MF4->MF4_ECDTS			// Data da Solucao do log de erro
Local cSolHr	:= MF4->MF4_ECHRS			// Hora da solucao do log de erro
Local cUser		:= MF4->MF4_ECUSER			// Usuario que processou a solucao do log de erro
Local nOpcA		:= 0						// Confirmacao da gravacao
Local oDlg1		:= Nil						// Objeto do Dialogo

If SuperGetMv("MV_RFID",, .F.) 
	cStatus	:= MF4->MF4_ECFLAG
EndIf
          
cXML := StrTran(cXML,"><",">"+CRLF+"<")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta interface do detalhe do Logs ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg1 TITLE STR0018 Style DS_MODALFRAME FROM 0,0 TO 700,585 OF oMainWnd PIXEL	   			//"Detalhe do LOG"
 
oDlg1:lEscClose:=.F.

@010,010 Say STR0013 Size 30, 09 Of oDlg1 Pixel		//"Status"

If SuperGetMv("MV_RFID",, .F.) 
	If cStatus == "1"
		@009,030 ComboBox oCombo Var cStatus Items {"1-"+STR0019,"0-"+STR0020} Size 45, 09 Of oDlg1 Pixel		//"Aberto"#"Concluido"	
	Else
		@009,030 ComboBox oCombo Var cStatus Items {"0-"+STR0020} Size 45, 09 Of oDlg1 Pixel					//"Concluido"
	EndIf	     
Else
	If cStatus == "A"
		@009,030 ComboBox oCombo Var cStatus Items {"A-"+STR0019,"X-"+STR0020} Size 45, 09 Of oDlg1 Pixel		//"Aberto"#"Concluido"	
	Else
		@009,030 ComboBox oCombo Var cStatus Items {"X-"+STR0020} Size 45, 09 Of oDlg1 Pixel					//"Concluido"
	EndIf	 
EndIf		                                    

@010,090 Say STR0022 Size 30,09 Of oDlg1 Pixel														 		//"Sequencial:"
@009,120 MsGet cSeq When .F. Size 50,09 Of oDlg1 Pixel                                                	
@010,185 Say STR0023 Size 60,09 Of oDlg1 Pixel													  	  		//"Referencia:"
@009,235 MsGet cRef When .F. Size 50,09 Of oDlg1 Pixel 

@030,010 Say STR0014 Size 40,09 Of oDlg1 Pixel																//"WebService"
@029,047 MsGet cWs When .F. Size 110,09 Of oDlg1 Pixel 
@030,163 Say STR0015 Size 40,09 Of oDlg1 Pixel																//"Loja"
@029,185 MsGet cLoja When .F. Size 090,09 Of oDlg1 Pixel

@050,010 Say STR0029 Size 40,09 Of oDlg1 Pixel																//"Chave campos MF3"
@049,047 MsGet cECCCHV When .F. Size 230,09 Of oDlg1 Pixel 

@070,010 Say STR0030 Size 40,09 Of oDlg1 Pixel																//"Chave Registro MF3"
@069,047 MsGet cECVCHV When .F. Size 230,09 Of oDlg1 Pixel 

@090,010 Say STR0016 Size 30,09 Of oDlg1 Pixel																//"Data"
@089,025 MsGet cData When .F. Size 40,09 Of oDlg1 Pixel 
@090,075 Say STR0017 Size 30,09 Of oDlg1 Pixel																//"Hora"
@089,090 MsGet cHora When .F. Size 30,09 Of oDlg1 Pixel
@090,130 Say STR0024 Size 20,09 Of oDlg1 Pixel																//"Job:"
@089,145 MsGet cJob When .F. Size 130,09 Of oDlg1 Pixel    

@109,010 Say STR0032 Size 20,09 Of oDlg1 Pixel																//"XML:"
oTMultiget2 := tMultiget():new(119,010, {| u | If( PCount() > 0, cDetalhe := u, cDetalhe ) }, oDlg1, 275,070, , , , , , .T. ) //Detalhe

@200,010 Say STR0031 Size 20,09 Of oDlg1 Pixel																//"XML:"
oTMultiget2 := tMultiget():new(210,010, {| u | If( PCount() > 0, cXML := u, cXML ) }, oDlg1, 275,070, , , , , , .T. )   // XML

@290,010 TO 330,285 LABEL STR0025 OF oDlg1 PIXEL															//"Solução"35
@305,015 Say STR0016 Size 30,09 Of oDlg1 Pixel																//"Data"
@304,030 MsGet cSoldt When .F. Size 40,09 Of oDlg1 Pixel 
@305,080 Say STR0017 Size 30,09 Of oDlg1 Pixel			   													//"Hora"
@304,095 MsGet cSolHr When .F. Size 30,09 Of oDlg1 Pixel
@305,135 Say STR0026 Size 30,09 Of oDlg1 Pixel																//"Usuário:"
@304,158 MsGet cUser When .F. Size 120,09 Of oDlg1 Pixel


ACTIVATE MSDIALOG oDlg1 CENTER ON INIT EnchoiceBar(oDlg1,{|| nOpcA := 1, IIF(Lj748Atu(oDlg1,cStatus,cSeq,cRef,nOpcA),oDlg1:End(),NIL)},{||oDlg1:End()},,,,)
                                  
RestArea(aAreaMF4)

Return       


//--------------------------------------------------------
/*/{Protheus.doc} Lj748Atu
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
Static Function Lj748Atu(oDlg1, cStatus, cSeq, cRef,nOpcA)
 
Local cOrig		:= MF4->MF4_STFLAG		// Status antes da gravacao
Local cUser		:= __cUserID			// Codigo do usuario
Local cNomUs	:= ""					// Nome do usuario
Local lRet		:= .T.			   		// Retorno da funcao

Default oDlg1   := Nil
Default cStatus := ""
Default cSeq    := ""
Default cRef    := ""
Default nOpcA   := 0

If SuperGetMv("MV_RFID",, .F.) 
	cOrig		:= MF4->MF4_ECFLAG
EndIf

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
	dbSelectArea("MF4")
	MF4->( dbSetOrder(3) )
	If MF4->( dbSeek(FWxFilial("MF4") + cSeq ) )
		
		RecLock("MF4",.F.)
		
		If SuperGetMv("MV_RFID",, .F.) 
			MF4->MF4_ECFLAG := "0"  //0=Inativo 1=Ativo 2=Erro 
		Else
			MF4->MF4_STFLAG := "X"
		EndIf
		
		MF4->MF4_ECDTS	:= Date()
		MF4->MF4_ECHRS	:= Time()
		MF4->MF4_ECUSER	:= cUser + " - " + cNomUs
		
		MF4->( MsUnLock() )
    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza registro da intermediaria ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("MF3")
		MF3->( dbSetOrder(1) )
		If MF3->( dbSeek(FWxFilial("MF3") + cRef ) )
			
			RecLock("MF3",.F.)
			
			If SuperGetMv("MV_RFID",, .F.) 
				MF3->MF3_ECFLAG := "1"
			Else
				MF3->MF3_STFLAG := "A"
			EndIf
			
			MF3->( MsUnLock() )
	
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

