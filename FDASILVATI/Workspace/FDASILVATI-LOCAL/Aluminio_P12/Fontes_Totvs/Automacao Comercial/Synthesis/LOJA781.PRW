#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'LOJA781.CH' 

//--------------------------------------------------------
/*/{Protheus.doc} LOJA781
Monitor erros integracao ERP(GRAVABATCH)

@author  Carlos.Gorgulho
@since   20/03/2015
@version P11.8

/*/
//--------------------------------------------------------
Function LOJA781()

Local aObj    	:= {}				// Array para dimensionamento de tela do Dialog
Local aSizeAut	:= {}				// Array para dimensionamento de tela do Dialog
Local aInfo   	:= {}				// Array para dimensionamento de tela do Dialog
Local aPObj   	:= {}	  			// Array para dimensionamento de tela do Dialog
Local aStatus	:= {}				// Array com os status para filtro
Local aFilial	:= {}				// Array com os WebServices para filtro
Local aMeto		:= {}				// Array com os metodos para filtro
Local aListMeto	:= {}				// Array com o WS + Metodo para filtro
Local cMeto		:= ""	 			// Metodo selecionado para filtragem
Local cFiltro 	:= ""				// Filtro selecionado
Local cQuery	:= ""				// Query para filtrar os dados do log
Local cAlias	:= GetNextAlias()	// Alias para a query
Local dDeDt 	:= CTOD("")	 		// Data incial selecionada para filtragem
Local dAtDt 	:= CTOD("")	 		// Data final selecionada para filtragem
Local nPosFil	:= 0				// Posicao da opcao no array de filtro
Local nCor		:= 239				// Cor do painel
Local nOpcA		:= 0				// Variavel para confirmacao de gravacao
Local oDlg 		:= Nil				// Objeto do dialogo   
Local oCbx    	:= Nil				// Objeto do combobox dos webservices
Local oCbx1   	:= Nil				// Objeto do combobox dos metodos dos webservices
Local oCbs	  	:= Nil              // Objeto do combobox 
Local cPerg		:= "LOJA781"		// Nome do Pergunte da rotina
Local aFilUsu	:= {}             	// Array filiais acesso usuario
Local cUsuFil	:= ""               // Sring filiais selecionadas
Local lAllFil	:= .F.              // Verifica se possui acesso a todas filiais
Local nX		:= 1                // contador
Local cDoc		:= Space(TamSX3("L1_DOC")[1]) //Numero documento
Local cSerie	:= Space(TamSX3("L1_SERIE")[1])  // Serie
Local cOrcam	:= Space(TamSX3("L1_NUM")[1])    // Numero orcamento     
Local nValTot	:= 0                              // Valor total
Local nQtdTot	:= 0                              // Quantidade total
Local nTimer	:= SuperGetMv( "MV_LJTIMEM",.F., 0)   // Numero timer
Local oFont1	:= Nil              //Objeto Fonte                   
Local oFont2	:= Nil				//Objeto Fonte
Local oTimer	:= Nil     			//Objeto Timer
Local bRefresh  := {|| Nil }             //Refresh para o Timer

Private cCadastro	:= ""	 		// Nome da rotina no Dialog
Private aRotina		:= {}	  		// Opcoes no menu
Private cStatus		:= Space(75)		// Status selecionado para filtragem      
Private cFilSel		:= Space(75)       // String Filiais selecionadas
                                                                                       
DEFINE FONT oFont1  NAME "ARIAL"        SIZE 08,17 BOLD   //Largura x Altura
DEFINE FONT oFont2  NAME "ARIAL"        SIZE 07,14 BOLD   //Largura x Altura
DEFINE FONT oFont3  NAME "ARIAL"        SIZE 06,13 BOLD   //Largura x Altura     

// Define parametros
PutSx1(cPerg,"01",STR0032,STR0032,STR0032,"mv_ch1","D",8,0,0,"G","NaoVazio()","","","S","mv_par01","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"02",STR0033,STR0033,STR0033,"mv_ch2","D",8,0,0,"G","(MV_PAR02 >= MV_PAR01)","","","S","mv_par02","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"03",STR0031,STR0031,STR0031,"mv_ch3","C",Len(cFilSel),0,0,"G","","LJ781B","","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","")

PutSx1(cPerg,"04",STR0034,STR0034,STR0034,"mv_ch4","C",Len(cStatus),0,0,"G","","LJ781A","","","mv_par04","","","","","","","","","","","","","","","","","")        

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
//?ealiza o pergunte: Exportacao ou Importacao ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
Pergunte(cPerg,.T.)

cCadastro := STR0001		//"Cadastro Log de Exporta豫o"

//旼컴컴컴컴컴컴컴컴컴컴컴컴?
//?efini as opcoes do menu ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴?
AAdd(aRotina,{ STR0002	,"AxPesqui()" , 0, 1})		//"Pesquisar"
AAdd(aRotina,{ STR0003	,"AxVisual()" , 0, 2})		//"Visualizar"  

aFilUsu := LJ781Filial() //Valida as filiais que o usuario possui acesso

If Empty(aFilUsu)
	MsgStop(STR0035) 
	Return()
ElseIf !("@" $ aFilUsu[1])
	For nX := 1 To Len(aFilUsu)
	  	If nX = 1
	     	cUsuFil := alltrim(aFilUsu[nX])
	  	Else
		 	cUsuFil += ","+ alltrim(aFilUsu[nX])
	  	Endif 
	Next
	cUsuFil := Iif(Empty(cUsuFil), "''", cUsuFil)
Else
	lAllFil := .T.
EndIf

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴?
//?osiciona na tabela 		  ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴?
dbSelectArea("SL1")
SL1->(DbGoTop())   
If Empty(cStatus)
	cStatus := AllTrim(MV_PAR04)
EndIf

If Empty(cFilSel)
	cFilSel := MV_PAR03
EndIf

cStatus := AllTrim(cStatus)
cFilSel := cFilSel

If !Empty(mv_par03)
	If !Empty(MV_PAR04)
		DbSetFilter( { || (L1_SITUA $(cStatus)) .AND. (L1_FILIAL $(cFilSel)) .AND. !Empty(L1_NUMCFIS) .AND. (DTOS(L1_EMISNF) >= DTOS(MV_PAR01) .AND. DTOS(L1_EMISNF) <= DTOS(MV_PAR02))  }, ;
		' (L1_SITUA $(cStatus)) .AND. (L1_FILIAL $(cFilSel)) .AND. !Empty(L1_NUMCFIS) .AND. (DTOS(L1_EMISNF) >= DTOS(MV_PAR01) .AND. DTOS(L1_EMISNF) <= DTOS(MV_PAR02)) ')
	Else
		DbSetFilter( { || L1_SITUA == 'ER' .AND. (L1_FILIAL $(cFilSel)) .AND. !Empty(L1_NUMCFIS) .AND. (DTOS(L1_EMISNF) >= DTOS(MV_PAR01) .AND. DTOS(L1_EMISNF) <= DTOS(MV_PAR02))  }, ;
		' L1_SITUA == "ER" .AND. (L1_FILIAL $(cFilSel)) .AND. !Empty(L1_NUMCFIS) .AND. (DTOS(L1_EMISNF) >= DTOS(MV_PAR01) .AND. DTOS(L1_EMISNF) <= DTOS(MV_PAR02)) ' )   
	EndIf	                         
Else
	If !Empty(MV_PAR04)
		DbSetFilter( { || (L1_SITUA $(cStatus)) .AND. !Empty(L1_NUMCFIS) .AND. (DTOS(L1_EMISNF) >= DTOS(MV_PAR01) .AND. DTOS(L1_EMISNF) <= DTOS(MV_PAR02))  }, ;
		' (L1_SITUA $(cStatus)) .AND. !Empty(L1_NUMCFIS) .AND. (DTOS(L1_EMISNF) >= DTOS(MV_PAR01) .AND. DTOS(L1_EMISNF) <= DTOS(MV_PAR02)) ' )                             
	Else
		DbSetFilter( { || L1_SITUA == 'ER'  .AND. !Empty(L1_NUMCFIS) .AND. (DTOS(L1_EMISNF) >= DTOS(MV_PAR01) .AND. DTOS(L1_EMISNF) <= DTOS(MV_PAR02))  }, ;
		' L1_SITUA == "ER" .AND. !Empty(L1_NUMCFIS) .AND. (DTOS(L1_EMISNF) >= DTOS(MV_PAR01) .AND. DTOS(L1_EMISNF) <= DTOS(MV_PAR02)) ' )   
	EndIf
EndIf	
	                    
cFiltro := ""
dDeDt := mv_par01
dAtDt := mv_par02

nValTot := 0
nQtdTot := 0

//旼컴컴컴컴컴컴컴컴컴컴컴컴?
//?eta os filtros Defaults ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴?

If !Empty(MV_PAR04)
	cStatus := MV_PAR04
Endif

If !Empty(MV_PAR03)
	cFilSel := MV_PAR03
Endif


dbSelectArea("SL1")
SL1->( DbGoTop() )


While SL1->(!Eof()) 
		nValTot +=	SL1->L1_VLRTOT	
		nQtdTot ++
	DbSkip()
End

SL1->( DbGoTop() )

If nQtdTot <= 0
	MsgStop(STR0047,STR0048) // "N? existem vendas para exibir. Verifique os parametros de filtro.", "Filtro sem resultado"
	Return
EndIf

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
//?onta interface do monitor de Logs ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
aSizeAut  := MsAdvSize()

aADD( aObj, { 100, 030, .T., .F. })
aADD( aObj, { 355, 200, .F., .T. })
aADD( aObj, { 100, 015, .T., .F. })

aInfo := { aSizeAut[1], aSizeAut[2], aSizeAut[3], aSizeAut[4], 3, 3 }

aPObj := MsObjSize( aInfo, aObj)

DEFINE MSDIALOG oDlg TITLE cCadastro From aSizeAut[7],00 To aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL

	oPanel:= tPanel():New(aPObj[1,1], aPObj[1,2], "", oDlg,,,,,RGB(nCor,nCor,nCor), (aPObj[1,4]-aPObj[1,2]), (aPObj[1,3]-aPObj[1,1]),.T.,.F.)

	@004,010  SAY STR0006		SIZE 30, 09 OF oPanel PIXEL FONT oFont3		// "STATUS "
	@012,010  MSGET cStatus    	SIZE 75, 09 OF oPanel PIXEL When .F. HASBUTTON   
	oSButton := tButton():New(015,089,"?",oDlg,{|| LJ781F3SIT(@cStatus,@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot)},009,012,,,,.T.,,,,{|| .T.}) //Filtro Situa	

	@004,120  SAY STR0007		SIZE 35, 25 OF oPanel PIXEL FONT oFont3 		// "FILIAL
	@012,120  MSGET cFilSel    	SIZE 75, 09 OF oPanel PIXEL When .F. HASBUTTON 
	oSButton := tButton():New(015,199,"?",oDlg,{|| LJ781F3FIL(@cFilSel,@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot)},009,012,,,,.T.,,,,{|| .T.}) //"Filto Filial	

	@004,235  SAY STR0046		SIZE 50, 09 OF oPanel PIXEL FONT oFont3 		// "Orcamento : "
	@014,235  SAY STR0024		SIZE 30, 09 OF oPanel PIXEL  		// "Orcamento : "
	@012,265  MSGET cOrcam     	SIZE 40, 09 OF oPanel PIXEL  HASBUTTON          

	@004,330  SAY STR0039		SIZE 50, 09 OF oPanel PIXEL FONT oFont3 		// "Documento : "
	@014,330  SAY STR0040		SIZE 30, 09 OF oPanel PIXEL  		// "Nr. Doc : "
	@012,350  MSGET cDoc     	SIZE 40, 09 OF oPanel PIXEL  HASBUTTON          
	@014,392  SAY STR0041     	SIZE 30, 09 OF oPanel PIXEL  		// "Serie:"
	@012,407  MSGET cSerie     	SIZE 30, 09 OF oPanel PIXEL  HASBUTTON 	


	@004,460  SAY STR0009		SIZE 30, 09 OF oPanel PIXEL FONT oFont3 		// "DATA"
	@014,460  SAY STR0010		SIZE 10, 09 OF oPanel PIXEL  		// "De:"
	@012,470  MSGET dDeDt     	SIZE 45, 09 OF oPanel PIXEL HASBUTTON          
	@014,518  SAY STR0011     	SIZE 10, 09 OF oPanel PIXEL  		// "Ate:"
	@012,530  MSGET dAtDt     	SIZE 45, 09 OF oPanel PIXEL HASBUTTON  	

	oSButton := SButton():New(015,605,17,{|x| LJ781Filtra(@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot)},oDlg,.T.,,)    // Filtrar
	
	oBrowse := BrGetDDB():New( aPObj[2,1],aPObj[2,2],(aPObj[1,4]-aPObj[1,2]),aPObj[2,4],,,,oDlg,,,,,{|x| LJ781Detalhe(@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot)},,,,,,,.F.,"SL1",.T.,,.F.,,, )																											
	oBrowse:AddColumn( TcColumn():New("",{|| LoadBitmap(GetResources(),LJ781Leg(AllTrim(SL1->L1_SITUA))) },,,,,010,.T.,.F.,,,,,))                     
	oBrowse:AddColumn( TCColumn():New(STR0013	,{||AllTrim(SL1->L1_SITUA) },"@!(1)",,,"LEFT",,,.F.,,,,,))	//"Status"	
	oBrowse:AddColumn( TCColumn():New(STR0012	,{||AllTrim(SL1->L1_FILIAL) },"@!",,,"LEFT",,,.F.,,,,,))		//"Filial"
	oBrowse:AddColumn( TCColumn():New(STR0030	,{||AllTrim(FWFilialName(cEmpAnt,SL1->L1_FILIAL,1 ))},"@!(20)",,,"LEFT",,,.F.,,,,,))		//"Nome Filial"	
	oBrowse:AddColumn( TCColumn():New(STR0024	,{||AllTrim(SL1->L1_NUM) },"@!(10)",,,"LEFT",,,.F.,,,,,))		//"Orcamento:"
	oBrowse:AddColumn( TCColumn():New(STR0015	,{||AllTrim(SL1->L1_DOC) },"@!(10)",,,"LEFT",,,.F.,,,,,))		//"Doc.Fiscal:"	
	oBrowse:AddColumn( TCColumn():New(STR0026	,{||AllTrim(SL1->L1_SERIE) },"@!(10)",,,"LEFT",,,.F.,,,,,))	//"Serie:"
	oBrowse:AddColumn( TCColumn():New(STR0009	,{||SL1->L1_EMISNF },,,,"LEFT",,,.F.,,,,,))			//"Data"
	oBrowse:AddColumn( TCColumn():New(STR0008	,{||AllTrim(SL1->L1_HORA) },,,,"LEFT",,,.F.,,,,,))				//"Hora"      
	oBrowse:AddColumn( TCColumn():New(STR0025	,{||Transform(SL1->L1_VLRTOT,PesqPict("SL1","L1_VLRTOT",15))},,,,"RIGHT",,,.F.,,,,,))		//"Vlr.Total:"
	oBrowse:AddColumn( TCColumn():New(STR0018	,{||STRTRAN(SL1->L1_ERGRVBT,CHR(10)," -> ") },"@!",,,"LEFT",,,.F.,,,,,))		//"Detalhe do LOG"	

	oPanel1:= tPanel():New(aPObj[3,1], aPObj[3,2], "", oDlg,,,,,RGB(nCor,nCor,nCor), (aPObj[1,4]-aPObj[1,2]), (aPObj[1,3]-aPObj[1,1]),.T.,.F.)

	oSButton := tButton():New(004,007,STR0043,oPanel1,{|| LJ781Len()},030,013,,,,.T.,,,,{|| .T.}) //"Legenda"		

	oSButton := tButton():New(004,050,STR0029,oPanel1,{|| LJ781All(@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cUsuFil,lAllFil,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot)},055,013,,,,.T.,,,,{|| .T.}) //"Reprocessar Todos ER"	- 590
	
	@005,220  SAY STR0044	 SIZE 70, 09 OF oPanel1 PIXEL RIGHT FONT oFont1	// "Quantidade Vendas: "
	@005,260  SAY Transform(nQtdTot,"99999")	 SIZE 40, 09 OF oPanel1 PIXEL RIGHT COLOR CLR_HRED FONT oFont1
	
	@005,330  SAY STR0045	 SIZE 70, 09 OF oPanel1 PIXEL RIGHT FONT oFont1	// "Valor Total Vendas: "
	@005,400  SAY Transform(nValTot,PesqPict("SL1", "L1_VLRTOT" ,,1))	 SIZE 50, 09 OF oPanel1 PIXEL RIGHT COLOR CLR_HRED FONT oFont1

	bRefresh := {|| LJ781Filtra(@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot), 	oBrowse:refresh(),	oDlg:Refresh()    }      

	If nTimer > 0
		nTimer := nTimer * 60
		nTimer := nTimer * 1000
		DEFINE TIMER oTimer INTERVAL nTimer ACTION ( Eval( bRefresh )) OF oDlg
		oTimer:Activate()
	EndIf      
		
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1, oDlg:End()},{||oDlg:End()},,,,)

DbClearFilter( )  

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJ781MdaCbx
Seleciona as filiais selecionado pelo usuario
para o combobox de filial

@param	oDlg		Objeto do Dialog	
@param	cFilSel		Filial selecionada para a filtragem
@param	oCbx1 		Objeto do combobox dos metodos
@param	aListmeto	Array com todos os metodos encontrados 	
       	
@author  Carlos.Gorgulho
@since   20/03/2015
@version P11.8

/*/
//--------------------------------------------------------
Static Function LJ781MdaCbx(oDlg, cFilSel, oCbx1, aListmeto)

Local aMeto	  		:= {}			// Array dos metodos de filtragem
Local nFor	   		:= 0			// Contador do comando For

Default oDlg		:= Nil
Default cFilSel		:= ""
Default oCbx1		:= Nil
Default aListmeto	:= {}

aMeto := {STR0004}	//"Todos"

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
//?onta array com os metodos para filtro ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
For nFor := 1 to Len(aListmeto)

	If Alltrim(aListmeto[nFor][1]) == Alltrim(cFilSel)
		aADD(aMeto, aListmeto[nFor][2])
	Endif

Next nFor

//旼컴컴컴컴컴컴컴컴컴컴?
//?tualiza a interface ?
//읕컴컴컴컴컴컴컴컴컴컴?
If oDlg <> Nil
	oCbx1:SetItems(aMeto)  
	oCbx1:Refresh()
	oDlg:Refresh()
EndIf	

Return

//--------------------------------------------------------
/*/{Protheus.doc} LJ781Filtra
Monta a condicao de filtragem

@param	oDlg		Objeto do Dialog	
@param	oBrowse		Objeto do browse
@param	cStatus		Status selecionado para a filtragem
@param	cFilSel		WebService selecionado para a filtragem
@param	cMeto		Metodo selecionado para a filtragem
@param	dDeDt 		Data inicial para a filtragem
@param	dAtDt		Data final para a filtragem
       	
@author  Carlos.Gorgulho
@since   20/03/2014
@version P11.8

/*/
//--------------------------------------------------------    

Static Function LJ781Filtra(oDlg,oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,nValTot,nQtdTot)

Local cFiltro	:= ""  		// Condicao de filtragem
Local lRet		:= .T. 		// Variavel de retorno

Default oDlg    := Nil
Default oBrowse := Nil
Default cStatus := ""
Default cFilSel := ""
Default cMeto   := ""
Default dDeDt   := CtoD("")
Default dAtDt   := CtoD("")                                                                         
Default cDoc	:= Space(TamSX3("L1_DOC")[1])
Default cSerie	:= Space(TamSX3("L1_SERIE")[1])                                              
Default cOrcam	:= Space(TamSX3("L1_NUM")[1])      
Default nValTot	:= 0                                                                                                                                      
Default nQtdTot := 0
                                                                                              

DbClearFilter()

dbSelectArea("SL1")

cStatus := AllTrim(cStatus)
cFilSel := AllTrim(cFilSel)

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
//?onta as condicoes para o filtro ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?

cFiltro := "L1_NUMCFIS <> ' ' "

If !Empty(cStatus)
	cFiltro += " .AND. (L1_SITUA $(cStatus)) "
Else
	cFiltro += " .AND. L1_SITUA = 'ER' "
Endif

If  !( Empty(dDeDt) ) .And. !( Empty(dAtDt) )
    cFiltro += " .AND. DTOS(L1_EMISNF) >= '"+DTOS(dDeDt)+"' .AND. DTOS(L1_EMISNF) <= '"+DTOS(dAtDt)+"' "
EndIf   

If  !( Empty(cDoc) ) .And. !( Empty(cSerie) )
    cFiltro += " .AND. L1_DOC = '"+cDoc+"' .AND. L1_SERIE = '"+cSerie+"' "
EndIf   

If  !Empty(cOrcam)
    cFiltro += " .AND. L1_NUM = '"+cOrcam+"' "
EndIf   

If !Empty(cFilSel)
	cFiltro += " .AND. (L1_FILIAL $(cFilSel)) "
Endif

//旼컴컴컴컴컴컴컴컴컴컴컴컴커
//?nsere o filtro na tabela ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴켸
SET FILTER TO &(cFiltro)
SL1->(DbGotop())
               
nValTot := 0
nQtdTot := 0

While SL1->(!Eof()) 
		nValTot +=	SL1->L1_VLRTOT	
		nQtdTot ++
	DbSkip()
End

//旼컴컴컴컴컴컴컴컴컴컴?
//?tualiza a interface ?
//읕컴컴컴컴컴컴컴컴컴컴?
If oDlg <> Nil
	oBrowse:refresh()
	oDlg:Refresh()     
EndIf
	
SL1->(DbGotop())

If nQtdTot <= 0
	MsgStop(STR0047,STR0048) // "N? existem vendas para exibir. Verifique os parametros de filtro.", "Filtro sem resultado"
EndIf

Return lRet

//--------------------------------------------------------
/*/{Protheus.doc} LJ781Detalhe
Interface com o detalhe do erro selecionado

@author  Carlos.Gorgulho
@since   20/03/2015
@version P11.8

/*/
//--------------------------------------------------------
Static Function LJ781Detalhe(oDlg,oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,nValTot,nQtdTot)
		
Local aAreaSL1	:= SL1->( GetArea() )		// Salva a area da tabela SL1
Local cSitua	:= SL1->L1_SITUA			// Status do log de erro
Local cCliente	:= SL1->L1_CLIENTE            // Cliente
Local cLoja		:= SL1->L1_LOJA              //Loja
Local cFilOrc	:= SL1->L1_FILIAL			// Filial do orcamento
Local cNF		:= SL1->L1_DOC			// Documento Fiscal
Local cSerNF	:= SL1->L1_SERIE           // Serie
Local cData		:= SL1->L1_EMISNF			// Data emissao NF
Local cHora		:= SL1->L1_HORA			// Hora 
Local cDetalhe	:= SL1->L1_ERGRVBT			// Mensagem do erro GRVBATCH
Local cOrc		:= Iif(SuperGetMV("MV_LJSYNT",,"0") == "1", SL1->L1_ORCPOS ,SL1->L1_NUM)			// Numero do Orcamento
Local cPDV		:= SL1->L1_PDV               // Numero PDV
Local cOper		:= SL1->L1_OPERADO           //oPERADOR
Local cVlrTot	:= SL1->L1_VLRTOT            // Valor total
Local nOpcA		:= 0						// Confirmacao da gravacao
Local oDlg1		:= Nil						// Objeto do Dialogo
Local cL1Num	:= SL1->L1_NUM             // Numero do orcamento                                                  

Default oDlg		:= Nil
Default oBrowse		:= Nil
Default cStatus 	:= ""
Default cFilSel 	:= ""
Default cMeto 		:= ""
Default dDeDt 		:= ""
Default dAtDt 		:= ""
Default cDoc 	    := ""
Default cSerie	 	:= ""
Default cOrcam 		:= ""
Default nValTot     := 0
Default nQtdTot     := 0

cSitua	:= SL1->L1_SITUA

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
//?onta interface do detalhe do Logs ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
DEFINE MSDIALOG oDlg1 TITLE STR0018 Style DS_MODALFRAME FROM 0,0 TO 510,585 OF oMainWnd PIXEL	   			//"Detalhe do LOG"
 
oDlg1:lEscClose:=.F.

@010,010 Say STR0013 Size 30, 09 Of oDlg1 Pixel		//"Status"

If cSitua == "ER"
	@009,030 ComboBox oCombo Var cSitua Items {"ER-"+STR0019,"RX-"+STR0020} Size 60, 09 Of oDlg1 Pixel		//"Erro"#"Reprocessar"	
Else
	@009,030 ComboBox oCombo Var cSitua Items {"RX-"+STR0020} Size 60, 09 Of oDlg1 Pixel					//"Reprocessar"
EndIf	     

@025,010 TO 055,285 LABEL OF oDlg1 PIXEL
@035,015 Say STR0014 Size 30,09 Of oDlg1 Pixel																//Filal
@034,040 MsGet cFilOrc When .F. Size 35,09 Of oDlg1 Pixel 
@035,105 Say STR0024 Size 30,09 Of oDlg1 Pixel																//"Orcamento"
@034,140 MsGet cOrc When .F. Size 40,09 Of oDlg1 Pixel
@035,205 Say STR0025 Size 30,09 Of oDlg1 Pixel																//"Vlr.Total"
@034,235 MsGet cVlrTot When .F. Size 40,09 Of oDlg1 Pixel

@065,010 TO 095,285 LABEL OF oDlg1 PIXEL
@075,015 Say STR0022 Size 30,09 Of oDlg1 Pixel																//"Cliente"
@074,040 MsGet cCliente When .F. Size 50,09 Of oDlg1 Pixel 
@075,120 Say STR0023 Size 30,09 Of oDlg1 Pixel																//"Loja"
@074,140 MsGet cLoja When .F. Size 20,09 Of oDlg1 Pixel

@105,010 TO 140,285 LABEL OF oDlg1 PIXEL
@121,015 Say STR0015 Size 50,09 Of oDlg1 Pixel																//"NF"
@120,050 MsGet cNF When .F. Size 60,09 Of oDlg1 Pixel 
@121,120 Say STR0026 Size 30,09 Of oDlg1 Pixel																//"SERIE"
@120,140 MsGet cSerNF When .F. Size 25,09 Of oDlg1 Pixel

@150,010 TO 185,285 LABEL OF oDlg1 PIXEL																
@165,015 Say STR0016 Size 30,09 Of oDlg1 Pixel																//"PDV"
@164,035 MsGet cPDV When .F. Size 30,09 Of oDlg1 Pixel
@165,110 Say STR0017 Size 30,09 Of oDlg1 Pixel																//"Operador:"
@164,140 MsGet cOper When .F. Size 30,09 Of oDlg1 Pixel

oTMultiget2 := tMultiget():new(195,010, {| u | If( PCount() > 0, cDetalhe := u, cDetalhe ) }, oDlg1, 275,040, , , , , , .T. )

ACTIVATE MSDIALOG oDlg1 CENTER ON INIT EnchoiceBar(oDlg1,{|| nOpcA := 1, IIF(Lj781Atu(oDlg1,cSitua,cCliente,cLoja,nOpcA,cL1Num,cFilOrc),oDlg1:End(),NIL)},{||oDlg1:End()},,,,)
                                  
If oDlg <> Nil
	LJ781Filtra(@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot)   
	oBrowse:refresh()
	oDlg:Refresh()
	SL1->(DbGotop())
EndIf

RestArea(aAreaSL1)


Return       

//--------------------------------------------------------
/*/{Protheus.doc} Lj781Atu

Atualiza registro para reprocessar 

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
Static Function Lj781Atu(oDlg1,cSitua,cCliente,cLoja,nOpcA,cL1Num,cFilOrc)
 
Local cOrig		 := SL1->L1_SITUA		// Status antes da gravacao
Local lRet		 := .T.			   		// Retorno da funcao

Default oDlg1    := Nil
Default cSitua   := ""
Default cCliente := ""
Default cLoja    := ""
Default nOpcA    := 0                                            
Default cL1Num	 := ""   
Default cFilOrc	 := FWxFilial("SL1")

cOrig := SL1->L1_SITUA

//旼컴컴컴컴컴컴컴컴컴커
//?ltera os registros ?
//읕컴컴컴컴컴컴컴컴컴켸 
If nOpcA == 1 .AND. SubStr(cSitua,1,1) <> cOrig

	//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
	//?tualiza registro para reprocessar ?
	//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
	dbSelectArea("SL1")
	SL1->(dbSetOrder(1))
	If SL1->(dbSeek(cFilOrc+ cL1Num))	  	
		If !(SL1->L1_SITUA $ "OK|AG|RX|RY")
			RecLock("SL1",.F.)		
			SL1->L1_SITUA 	:= "RX"  //ER=Erro RX=Reprocessar		
			SL1->L1_ERGRVBT	:= ""
			SL1->(MsUnLock())   
		Else 
			MsgInfo(STR0037)
			lRet := .F.
		EndIf
	Else	
		lRet := .F.	
	EndIf

EndIf

//旼컴컴컴컴컴컴컴컴컴컴?
//?tualiza a interface ?
//읕컴컴컴컴컴컴컴컴컴컴?
If oDlg1 <> Nil
	oDlg1:Refresh()
EndIf    

Return lRet  

//--------------------------------------------------------
/*/{Protheus.doc} Lj781ALL
Reprocessar todos com status ER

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

Static Function Lj781All(oDlg,oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cUsuFil,lAllFil,cDoc,cSerie,cOrcam,nValTot,nQtdTot)

Local lRet		:= .T. 		// Variavel de retorno

Default oDlg    := Nil
Default oBrowse := Nil
Default cStatus := ""
Default cFilSel := ""
Default cMeto   := ""
Default dDeDt   := CtoD("")
Default dAtDt   := CtoD("")
Default cUsuFil	:= ""
Default lAllFil := .F.                                                                           
Default cDoc	:= Space(TamSX3("L1_DOC")[1])
Default cSerie	:= Space(TamSX3("L1_SERIE")[1])
Default cOrcam	:= Space(TamSX3("L1_NUM")[1])           

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?
//?tualiza registro para reprocessar ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴?

While SL1->(!Eof()) 
	If !(SL1->L1_SITUA $ "OK|AG|RX|RY")
  		RecLock("SL1",.F.)		
		SL1->L1_SITUA 	:= "RX"  //ER=Erro RX=Reprocessar		
		SL1->L1_ERGRVBT	:= ""
		SL1->(MsUnLock())     
	EndIf
	
	DbSkip()
End

//旼컴컴컴컴컴컴컴컴컴컴?
//?tualiza a interface ?
//읕컴컴컴컴컴컴컴컴컴컴?
If oDlg <> Nil
	oDlg:Refresh()
EndIf    

LJ781Filtra(@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot)

Return lRet

/*/
複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複複?
굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇?
굇旼컴컴컴컴컫컴컴컴컴컴컴컴컴컫컴컴컴컫컴컴컴컴컴컴컴컴컴컴쩡컴컴컫컴컴컴컴컴엽?
굇?un뇚o    ?LJ781Filial     ?utor  ?OTVS               ?Data ?28/09/15 낢?
굇쳐컴컴컴컴컵컴컴컴컴컴컴컴컴컨컴컴컴컨컴컴컴컴컴컴컴컴컴컴좔컴컴컨컴컴컴컴컴눙?
굇?escri뇚o ?Valida as filiais que o usuario possui acessos                 낢?
굇쳐컴컴컴컴컵컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴눙?
굇?Uso      ?Indicadores Gerenciais                                         낢?
굇읕컴컴컴컴컨컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴袂?
굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇굇?
賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽賽?
/*/
Static Function LJ781Filial()

Local aUsrFil	:= {}	// Retorna vetor com informa寤es do usu?io
Local aGrupo    := ""	// Grupos que o usuario pertence
Local nX        := 0	// Vari?el de la? For
Local nxFil     := 0	// Vari?el de la? For
Local nInc      := 0	// Vari?el de la? For
Local aFilUsr   := {}	// Array de retorno com as fili?s de acesso do usu?io

PswOrder(1)
If PswSeek( __cUserID, .T. )
	aUsrFil := PswRet()[2,6] 					// Retorna vetor com informa寤es do usu?io   
  	
  	If Empty(aUsrFil) .And. PswRet()[2,11]  	// Verifica se prioriza os acessos do grupo do usuario
    	aGrupo := PswRet()[1,10]   				// Grupos que o usuario pertence
       	For nX := 1 To  Len(aGrupo)  			// Busca as filiais dos grupos q o usuario tem acesso
    	  	PswSeek( aGrupo[nX], .F. ) 
	  	  	For nxFil := 1 To Len(PswRet()[1,11]) 
	    		AADD(aUsrFil, PswRet()[1,11][nXFil])
		    Next
	   	Next
  	Endif   
	
	// Adiciona as filiais que o usuario tem permiss?            
	If Len( aUsrFil ) >= 0
		If !EMPTY(mv_par03) 
	   		If "@" $ aUsrFil[1]
				For nInc := 1 To Len( aUsrFil )
			   		AADD(aFilUsr, Right( aUsrFil[nInc],LEN(aUsrFil[nInc])-2 ))
		    	Next	
			Else
	   			For nInc := 1 To Len( aUsrFil )    
					AADD(aFilUsr, Right( aUsrFil[nInc],LEN(aUsrFil[nInc])-2 ))
				Next
			Endif
		Else
			For nInc := 1 To Len( aUsrFil )
				AADD(aFilUsr,Right( aUsrFil[nInc],LEN(aUsrFil[nInc])-2 ))
			Next	
		Endif	
	Endif
Endif

Return aFilUsr                                                                            

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} LJ781Leg
Fun豫o para defini豫o da legenda da venda

@author    Vendas.Varejo
@version   11.8
@since     29/09/2015

@param cStatus 	Status da venda (L1_SITUA)
@return cRet		String do bitmap da legenda

/*/
//------------------------------------------------------------------------------------------
Function LJ781Leg(cStatus)

Local cRet := ""    // Variavel de retorno

DEFAULT cStatus := ""

If cStatus == "OK" //OK
	cRet := "BR_VERDE"
ElseIf cStatus == "ER" //Erro
	cRet := "BR_VERMELHO"	
ElseIf cStatus == "RX" //Erro
	cRet := "BR_AZUL"	
EndIf

Return cRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} LJ781Len
Fun豫o para exibicao da legenda

@author    Vendas.Varejo
@version   11.8
@since     29/09/2015

/*/
//------------------------------------------------------------------------------------------

Function LJ781Len()

Local aCores := {	{"BR_VERDE"		,OemToAnsi("OK-Concluido")},;	//"OK-Concluido"
{"BR_VERMELHO"	,OemToAnsi("ER-Erro")},;	//"ER-Erro"
{"BR_AZUL" 		,OemToAnsi("RX-Reprocessar")}}	//"RX-Reprocessar"

BrwLegenda("Legenda",STR0038,aCores) //"Status das vendas: "

Return()

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} LJ781F3SIT
Fun豫o para exibir os status das vendas a partir de um F3

@author    Vendas.Varejo
@version   11.8
@since     01/10/2015

/*/
//------------------------------------------------------------------------------------------

Function LJ781F3SIT(cDado,oDlg,oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,nValTot,nQtdTot)

Local aArea     	:= GetArea()         //Area
Local K_OK      	:= 0                  // opc ok
Local oDlg1                               // Objeto Dialog
Local nOpca     	:= 0                  // opcao
Local nPosStatus	:= 0                  // posicao array status
Local bOK       	:= { || nOpca := K_OK, oDlg1:End() }    // confirma
Local bCancel   	:= { || oDlg1:End() }                    // cancela
Local oCritica                                                // objeto
Local cQuery                                                  // string query
Local aCritica	 	:= {}                                    // array status
Local nInd                                                   // contador
Local cAlias		:= GetNextAlias()	// Alias para a query

Default cDado		:= ""                                                                                                                                                                       
Default oDlg        := nil
Default oBrowse     := nil                                                                             
Default cStatus		:= ""
Default cFilSel		:= ""
Default cMeto		:= ""
Default dDeDt		:= ""
Default dAtDt     	:= ""
Default cDoc		:= ""
Default cSerie   	:= ""                                                                               
Default cOrcam 		:= ""
                                                                                  
cDado    := AllTrim(cDado)

//旼컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴커
//?onta query para filtrar os dados ?
//읕컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴컴켸
cQuery := "SELECT "
cQuery += "		L1_SITUA,"
cQuery += "		CASE L1_SITUA WHEN 'ER' Then 'Erro' WHEN 'RX' Then 'Reprocessar' ELSE 'Concluido' END AS DESC_SITUA"
cQuery += "	FROM " + RetSQLName("SL1") + " SL1 "
cQuery += "WHERE "  
cQuery += "	SL1.L1_NUMCFIS <> ' '	"   
cQuery += "	AND	SL1.D_E_L_E_T_ <> '*'	"      
cQuery += " GROUP BY L1_SITUA  	"  

cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .T., .T.)

While ! (cAlias)->(Eof())

	nPosStatus	:= aScan(aCritica,{|x| x[1] == (cAlias)->L1_SITUA})

	If (nPosStatus == 0)
		aadd(aCritica,{(cAlias)->L1_SITUA,(cAlias)->DESC_SITUA,If((cAlias)->L1_SITUA$cDado,.T.,.F.)})
	EndIf

	(cAlias)->(DbSkip())

EndDo

(cAlias)->(DbCloseArea())

RestArea(aArea)

DEFINE MSDIALOG oDlg1 TITLE STR0013 FROM 10,10 TO 28,65 OF GetWndDefault() //"Status: "

oCritica := TcBrowse():New( 008, 012, 195, 110,,,, oDlg1,,,,,,,,,,,, .F.,, .T.,, .F., )
                                            
oCritica:AddColumn(TcColumn():New(" ",{ || IF(aCritica[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
         "@!",nil,nil,nil,012,.T.,.T.,nil,nil,nil,.T.,nil))     

oCritica:AddColumn(TcColumn():New(STR0013 ,{ || OemToAnsi(aCritica[oCritica:nAt,1]) },;
         "@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))  //"Codigo"   

oCritica:AddColumn(TcColumn():New(STR0042 ,{ || OemToAnsi(aCritica[oCritica:nAt,2]) },;
         "@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))  //"Descricao"   

oCritica:SetArray(aCritica)         
oCritica:bLDblClick := { || aCritica[oCritica:nAt,3] := IF(aCritica[oCritica:nAt,3],.F.,.T.) }

ACTIVATE MSDIALOG oDlg1 ON INIT EnChoiceBar(oDlg1,bOK,bCancel,.F.,{})

If nOpca == K_OK
                  
   cDado := ""
   For nInd := 1 To Len(aCritica)
       If aCritica[nInd,3]
          cDado += aCritica[nInd,1]+","
       Endif 
   Next
   cDado := Substr(cDado,1,Len(cDado)-1)
Endif
                        
cStatus := cDado

If oDlg <> Nil
	oBrowse:refresh()
	oDlg:Refresh()
	LJ781Filtra(@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot)
EndIf

Return(cDado)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} LJ781F3FIL
Fun豫o para exibir as filiais que o usuario possui acesso a partir de um F3

@author    Vendas.Varejo
@version   11.8
@since     02/10/2015

/*/
//------------------------------------------------------------------------------------------

Function LJ781F3FIL(cDado,oDlg,oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,nValTot,nQtdTot)   

Local aArea     	:= GetArea()   // area selecionada
Local K_OK      	:= 0            // apcao ok
Local oDlg2                          // objeto dialog
Local nOpca     	:= 0             // opcao
Local nPosStatus	:= 0             // posicao array filial
Local nX			:= 0               // contador
Local bOK       	:= { || nOpca := K_OK, oDlg2:End() } // ok
Local bCancel   	:= { || oDlg2:End() }               // cancela
Local oCritica                                           // obejto seleciona filial
Local cQuery                                              // string query
Local cUsuFil		:= ""                                  // string usuario filial
Local lAllFil		:= .F.                                 // todas filiais
Local aCritica	 	:= {}                                  // array selecao
Local aFilial		:= {}                                  // array filiais
Local aFilUsu		:= {}                                  // array filial usuario acesso
Local aCloneFil		:= {}                                  // array auxiliar filial
Local nInd                                                  // contador
Local cAlias		:= GetNextAlias()	// Alias para a query

Default cDado		:= ""                                                                                                                                                                       
Default oDlg        := nil
Default oBrowse     := nil                                                                             
Default cStatus		:= ""
Default cFilSel		:= ""
Default cMeto		:= ""
Default dDeDt		:= ""
Default dAtDt     	:= ""
Default cDoc		:= ""
Default cSerie   	:= ""                                                                               
Default cOrcam		:= ""

cDado    := AllTrim(cDado)

aFilial := FWAllFilial(,,,.F.)

aFilUsu := LJ781Filial() //Valida as filiais que o usuario possui acesso

If Empty(aFilUsu)
	MsgStop(STR0035) 
	Return()
ElseIf !("@" $ aFilUsu[1])
	For nX := 1 To Len(aFilUsu)
	  	If nX = 1
	     	cUsuFil := alltrim(aFilUsu[nX])
	  	Else
		 	cUsuFil += ","+ alltrim(aFilUsu[nX])
	  	Endif 
	Next
	cUsuFil := Iif(Empty(cUsuFil), "''", cUsuFil)
Else
	lAllFil := .T.
EndIf

If lAllFil
	aCloneFil := aClone(aFilial) 
Else	
	aCloneFil := aClone(aFilUsu) 
EndiF

For nX := 1 To Len(aCloneFil)

	nPosStatus	:= aScan(aCritica,aCloneFil[nX])

	If (nPosStatus == 0)
		aadd(aCritica,{aCloneFil[nX],FWFilialName(cEmpAnt,aCloneFil[nX],1),If(aCloneFil[nX]$cDado,.T.,.F.)})
	EndIf

Next

RestArea(aArea)

DEFINE MSDIALOG oDlg2 TITLE STR0012 FROM 10,10 TO 28,65 OF GetWndDefault() //"Filial "

oCritica := TcBrowse():New( 008, 012, 195, 110,,,, oDlg2,,,,,,,,,,,, .F.,, .T.,, .F., )
                                            
oCritica:AddColumn(TcColumn():New(" ",{ || IF(aCritica[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
         "@!",nil,nil,nil,012,.T.,.T.,nil,nil,nil,.T.,nil))     

oCritica:AddColumn(TcColumn():New(STR0012 ,{ || OemToAnsi(aCritica[oCritica:nAt,1]) },;
         "@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))  //"Codigo"   

oCritica:AddColumn(TcColumn():New(STR0042 ,{ || OemToAnsi(aCritica[oCritica:nAt,2]) },;
         "@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))  //"Descricao"   

oCritica:SetArray(aCritica)         
oCritica:bLDblClick := { || aCritica[oCritica:nAt,3] := IF(aCritica[oCritica:nAt,3],.F.,.T.) }

ACTIVATE MSDIALOG oDlg2 ON INIT EnChoiceBar(oDlg2,bOK,bCancel,.F.,{})

If nOpca == K_OK
                  
   cDado := ""
   For nInd := 1 To Len(aCritica)
       If aCritica[nInd,3]
          cDado += aCritica[nInd,1]+","
       Endif 
   Next
   cDado := Substr(cDado,1,Len(cDado)-1)
Endif
                        
cFilSel := cDado
 
If oDlg <> Nil
	oBrowse:refresh()
	oDlg:Refresh()
	LJ781Filtra(@oDlg,@oBrowse,cStatus,cFilSel,cMeto,dDeDt,dAtDt,cDoc,cSerie,cOrcam,@nValTot,@nQtdTot)
EndIf

Return(cDado)