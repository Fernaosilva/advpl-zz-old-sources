#Include "Totvs.CH"
#Include "FwMvcDef.CH"
#Include "FwBrowse.CH"
#Include "TAFPNFUNC.CH"

#Define LARGURA_DO_SBUTTON 32

/*------------------------------------------------------------------
{Protheus.doc} TAFPNFUNC                
Painel de Gerenciamento do Trabalhador

@Author Rodrigo Aguilar
@Since 24/02/2014
@Version 1.0
-------------------------------------------------------------------*/
Function TAFPNFUNC()

Local cFilPnl := ""

Local oBrw := FwMBrowse():New()
Local lFiltFil := SuperGetMV( "MV_TAFFPNT", .F., .T. )

Private oBrowse, oPanelBrw, oTree
Private nRecnoFunc	
Private lPainel, lFirstOpe, lExistAlt
Private lMarkAll	:= .F.

If	( FPerAcess(,,,,"TAFA420") .AND. FPerAcess(,,,,"TAFA421") )

	//Monta-se uma browse com todos os trabalhadores vigentes, dos tipos S2100, S2200 e S2300
	oBrw:SetDescription( STR0001 ) //'Painel de Gerenciamento do Trabalhador' 
	oBrw:SetAlias( 'C9V' )
	oBrw:SetMenuDef( 'TafaPnFunc' )
	
	If !lFiltFil
		cFilPnl := "C9V_FILIAL == '" + xFilial( "C9V" ) + "' .AND.  "
	EndIf
	
	cFilPnl += "C9V_ATIVO == '1' .AND. ( C9V_NOMEVE == 'S2100' .OR. C9V_NOMEVE == 'S2200' .OR. C9V_NOMEVE == 'S2300' )"
	
	oBrw:SetFilterDefault( cFilPnl  )
	oBrw:DisableDetails()
	
	oBrw:Activate()
	
EndIf

Return ( Nil )

/*-------------------------------------------------------------------
{Protheus.doc} MenuDef                
Funcao generica MVC com as opcoes de menu

@Return
aRotina - Array com as opções do Menu 

@author Rodrigo Aguilar
@since 24/02/2014
@version 1.0
-------------------------------------------------------------------*/
Static Function MenuDef()

Local aRotina := {}

Add Option aRotina Title STR0002 Action 'VIEWDEF.TAFAPNFUNC' OPERATION 2 ACCESS 0 //'Painel do Trabalhador'
Add Option aRotina Title STR0003 Action 'TafPnSlFun()' OPERATION 2 ACCESS 0 //'Filtro Rápido'

Return ( aRotina )

/*---------------------------------------------------------------------
Funcao generica MVC do View

@Return 
oView - Objeto da View MVC

@author Rodrigo Aguilar
@since 24/02/2014
@version 1.0
---------------------------------------------------------------------*/
Static Function ViewDef()

Local oModel    := FWLoadModel( 'TAFA256' )
Local oView     := FWFormView():New()

Local oStruC9V	:= Nil

oView:SetModel( oModel )

oStruC9V  := FwFormStruct( 2, 'C9V',{ |x| AllTrim( x ) + '|' $ 'C9V_CPF|C9V_NOME|' } ) 

oView:AddField( 'VIEW_C9V', oStruC9V, 'MODEL_C9V' )

//Tree com os Eventos do Trabalhador   					  
oView:AddOtherObject( 'PANEL_TREE',  { |oPanel| FGerTree( oPanel ) } )
							  
//Espaço Vazio
oView:AddOtherObject( 'PANEL_EMPTY', { |oPanel| } )												   

//Browse Com as Informações do trabalhador
oView:AddOtherObject( 'PANEL_BROWSE',{ |oPanel| oPanelBrw := oPanel, FBrowseMon( oPanel ) } ) 		

oView:CreateHorizontalBox( 'INFO_FUNC',   08 ) 
oView:CreateHorizontalBox( 'EVENTO_FUNC', 91 )
oView:CreateHorizontalBox( 'FIM_TELA',    01 )	

oView:CreateVerticalBox( 'INFO_FUNC_ESQ', 100,'INFO_FUNC' )

oView:CreateVerticalBox( 'EVENTO_FUNC_ESQ', 27,'EVENTO_FUNC' )
oView:CreateVerticalBox( 'EVENTO_FUNC_CENTER', 01,'EVENTO_FUNC' )
oView:CreateVerticalBox( 'EVENTO_FUNC_DIR', 72,'EVENTO_FUNC' )

oView:CreateVerticalBox( 'FIM_TELA_EMPTY', 100, 'FIM_TELA' )

oView:SetOwnerView( 'VIEW_C9V', 'INFO_FUNC_ESQ' )
oView:SetOwnerView( 'PANEL_TREE', 'EVENTO_FUNC_ESQ' )
oView:SetOwnerView( 'PANEL_EMPTY', 'EVENTO_FUNC_CENTER' )
oView:SetOwnerView( 'PANEL_BROWSE', 'EVENTO_FUNC_DIR' )
oView:SetOwnerView( 'PANEL_EMPTY', 'FIM_TELA_EMPTY' )

Return( oView )

/*-------------------------------------------------------------------
{Protheus.doc} TafPnSlFun
Função de Filtro rápido de trabalhador para visualização no Painel 
	
@author Rodrigo Aguilar
@since 24/02/2014
@version 1.0		
-------------------------------------------------------------------*/
Function TafPnSlFun()

Local oDlg, oMainWnd

Local cTitle 	:= STR0002 //'Painel do Trabalhador'
Local cMatric	:= ''
Local cCpf    	:= ''
Local cNome   	:= ''

Local nAltura	    := 270
Local nLargura      := 400
Local nAlturaBox    := 0
Local nLarguraBox   := 0
Local nLarguraSay   := 0
Local nTop          := 0
Local nPosIni       := 0
Local nAlturaButton := 0
Local nButtons      := 2

Local aButtons := {}

Local lOk := .F.

Define Font oFont Name "Arial" Size 0, -11

Define MsDialog oDlg Title cTitle From 0,0 To nAltura, nLargura Of oMainWnd Pixel

	//Ajustando Tamanho da Tela
	nAlturaBox	:=	( nAltura - 70 ) / 2
	nLarguraBox	:= 	( nLargura- 20 ) / 2
	
	@30,10 To nAlturaBox , nLarguraBox Of oDlg Pixel
	
	cMatric := Space( TamSx3( 'CUP_MATRIC' )[ 1 ] ) 
	cCpf    := Space( TamSx3( 'C9V_CPF' )[ 1 ] )
	
	//Ajustando Tamanho da Tela
	nLarguraSay := 	nLarguraBox - 30
	nTop :=	 10
	
	TSay():New( nTop , 10 , {|| STR0004 } , oDlg , , oFont , .F. , .F. , .F. , .T. , , , nLargura - 25 , 10 , .F. , .F. , .F. , .F. , .F. ) //'Informe a matrícula ou o CPF do Trabalhador que '
	
	//Ajustando Tamanho da Tela
	nTop +=	 10

	TSay():New( nTop , 10 , {|| STR0005 } , oDlg , , oFont , .F. , .F. , .F. , .T. , , , nLargura - 25 , 10 , .F. , .F. , .F. , .F. , .F. ) //'deseja visualizar no Painel:'
	
	//Ajustando Tamanho da Tela
	nTop +=	 20
	
	TSay():New( nTop , 20 , {|| STR0006 } , oDlg , , oFont , .F. , .F. , .F. , .T. , , , nLarguraSay / 2 , 10 , .F. , .F. , .F. , .F. , .F. ) //'Matrícula:'
	TSay():New( nTop , 85 , {|| STR0007 } , oDlg , , oFont , .F. , .F. , .F. , .T. , , , nLarguraSay / 2 , 10 , .F. , .F. , .F. , .F. , .F. ) //'CPF:'
	
	//Ajustando Tamanho da Tela
	nTop += 10
	TGet():New( nTop , 20  , { | u | If( PCount() == 0 , cMatric , cMatric := u ) } , oDlg , 060 , 10 , '@!', {|| FVldFuncPn( @cMatric, cCpf, @cNome, @lOk, 1 ) } , , , ,  , , .T. , , , ,, , , .F. , , 'CUPA' )
	TGet():New( nTop , 85  , { | u | If( PCount() == 0 , cCpf , cCpf := u ) } , oDlg , 85 , 10 , '@R 999.999.999-99',{|| FVldFuncPn( @cMatric, @cCpf, @cNome, @lOk, 2 ) } , , , , .F. , , .T. , , .F. , {|| .T. } , .F. , .F. , , .F. , .F. )
	
	//Ajustando Tamanho da Tela
	nTop += 20
	
	TSay():New( nTop , 20 , {|| STR0008 } , oDlg , , oFont , .F. , .F. , .F. , .T. , , , nLarguraSay / 2 , 10 , .F. , .F. , .F. , .F. , .F. ) //'Nome:'
	
	//Ajustando Tamanho da Tela
	nTop += 10
	
	TGet():New( nTop , 20  , { | u | If( PCount() == 0 , cNome , cNome := u ) } , oDlg , 150 , 10 , '@!', {|| .T. } , , , , .F. , , .T. , , .F. , {|| .F. } , .F. , .F. , , .F. , .F. )
	
	//Ajustando Tamanho da Tela
	nTop += 20
	
	nPosIni := 	( ( nLargura - 20 ) / 2 ) - ( nButtons * LARGURA_DO_SBUTTON )
	nAlturaButton	:= 	nAlturaBox + 10
	
	//Botão Confirmar
	SButton():New( nAlturaButton , nPosIni , 1 , { | o | lOk := .T., o:oWnd:End() } , oDlg , .T. , , )
	
	//Ajustando Tamanho da Tela
	nPosIni	+=	LARGURA_DO_SBUTTON
	
	//Botão Cancelar
	SButton():New( nAlturaButton , nPosIni , 2 , { | o | lOk := .F., o:oWnd:End() } , oDlg , .T. , , )

oDlg:Activate( , , , .T.,, , , , )

//Caso o Trabalhador informado tenha sido localizado abro o Painel para manutenção/visualização
If lOk
	aButtons := { { .F., Nil }, { .F., Nil }, { .F., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., STR0009}, { .T., Nil }, { .T., Nil },{ .T., Nil }, { .T. , Nil }, { .T., Nil }, { .T., Nil } } //"Fechar"  	
	FWExecView( STR0002, 'TAFAPNFUNC', MODEL_OPERATION_UPDATE, , { || .T. }, , ,aButtons )  //'Painel do Trabalhador'	  	
EndIf

Return ( Nil )

/*-------------------------------------------------------------------
Função que verifica se a matricula ou CPF informado existem na base de dados 
de acordo com a seguinte regra:

Quando informado o CPF o SEEK é exato, ou seja, logicamente só deve existir um 
trabalhador com seu CPF.

Quando informada a Matrícula e a mesma existe exise para dois trabalhadores é montado 
um MsSelect para que seja selecionado o trabalhador que deseja visualizar 
	
@param	
cMatric - Matricula informado pelo usuário 
cCpf    - CPF informado pelo usuário
cNome   - Nome do Trabalhador
lOk     - Indica se algum trabalhador foi selecionado
nOpc    - Indica de qual campo a funçaõ foi chamada

@return 
lOk - Indica se o CPF ou Matrícula informado foi encontrado

@author Rodrigo Aguilar
@since 24/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FVldFuncPn( cMatric, cCpf, cNome, lOk, nOpc )

Local cChvVinc := ""

Local aFunc := {}

Local aAreaCUP := CUP->(GetArea())
Local aAreaC9V := C9V->(GetArea())
	
//Campo Matricula
If nOpc == 1	
	//Apenas valido se o usuário informou a matricula do trabalhador
	If !Empty( cMatric ) 
		
		cChvVinc := Alltrim( xFilial( 'CUP' ) + cMatric ) 
		
		DbSelectArea( 'CUP' )
		CUP->( DbSetOrder( 3 ) ) //Filial + Matricula
		CUP->( DbGoTop() )
		
		DbSelectArea( 'C9V' )
		C9V->( DbSetOrder( 2 ) ) //Filial + Id + Ativo	
		C9V->( DbGoTop() )
				
		//Verifica se a matricula informada existe na base de dados, como podem existir matriculas
		//iguais para CPF´s diferentes eh aberta uma tela para que o usuario selecione qual 
		//trabalhador deseja analisar no painel
		If CUP->( MsSeek( cChvVinc ) )
			While CUP->( !Eof() ) .And. cChvVinc == Alltrim( CUP->(  xFilial( 'CUP' ) + CUP_MATRIC ) ) 
				If C9V->( MsSeek( xFilial( 'C9V' ) + CUP->CUP_ID + '1' ) )
					If C9V->C9V_NOMEVE $ "S2100|S2200|S2300"
						aAdd( aFunc, { C9V->C9V_NOMEVE, C9V->C9V_CPF, C9V->C9V_NOME, C9V->( Recno() ) } )
					EndIf
				EndIf
				CUP->( DbSkip() )
			EndDo
		EndIf		
		
		//Zero o campo rferente ao CPF do trabalhador
		cCpf    := Space( TamSx3( 'C9V_CPF' )[ 1 ] )
		
	EndIf 	

//Campo CPF
ElseIf nOpc == 2
		
	//Apenas valido a informação se o usuário informou o CPF do trabalhador
	If !Empty( cCpf ) 
				
		cChvVinc := xFilial( 'C9V' ) + Alltrim( cCpf ) + '1'
		
		DbSelectArea( 'C9V' )
		C9V->( DbSetOrder( 3 ) ) //Filial + CPF + Ativo		  
		C9V->( DbGoTop() )			
		
		//Verifica se o CPF informado existe na base de dados
		If C9V->( MsSeek( cChvVinc ) )			 
			 Aadd( aFunc, { C9V->C9V_NOMEVE, C9V->C9V_CPF, C9V->C9V_NOME, C9V->( Recno() ) } )
		EndIf		
		
		//zero o campo referente a matricula do trabalhador
		cMatric := Space( TamSx3( 'CUP_MATRIC' )[ 1 ] )	
	EndIf		 		
EndIf

//Caso os campos referentes a matricula e CPF nao tenham sido informados nenhuma ação deve ser realizada
If !( ( nOpc == 1 .And. Empty( cMatric ) ) .Or. ( nopc == 2 .And. Empty( cCpf ) ) )
	
	//Verifico se foi encontrado trabalhador com os filtros indicados
	If Len( aFunc ) > 0		
		
		//Verifico se existe apenas um trabalhador com os filtros indicados
		If Len( aFunc ) > 1
		
			//Monto tela para seleção do trabalhador desejado no caso de encontrar mais de um registro
			//para o filtro
			FMultFunc( aFunc, @lOk )			
			
			//Alimento o nome com o trabalhador escolhido
			If lOk
				cNome := C9V->C9V_NOME
			EndIf
		Else
			
			//No caso de existir apenas um retorno para a consulta posiciono no registro corrente
			C9V->( DbGoTo( aFunc[ 1, 4 ] ) )
			
			//Alimento o nome com o trabalhador escolhido
			cNome := C9V->C9V_NOME
			lOk := .T.
		EndIf	
		
		nRecnoFunc := C9V->( Recno() )
		
	Else
	
		//Caso não encontre nenhum trbalhador com o CPF/MATRICULA informada retorno .F.	
		lOk := .F.
	EndIf
Else
	lOk := .T.
EndIf

If !lOk
	CUP->( RestArea( aAreaCUP ) )
	C9V->( RestArea( aAreaC9V ) )
EndIf

Return ( lOk )

/*-------------------------------------------------------------------
{Protheus.doc} FMultFunc
Monta tela para seleção no caso de Multiplos Vínculos( Matrícula repetida )
	
@param	
aFunc - Array com as informações de todos os trabalhadores encontrados
lOk   - Indica se algum Trabalhador foi selecionado

@return 
lOk - Indica se algum Trabalhador foi selecionado

@author Rodrigo Aguilar
@since 24/02/2014
@version 1.0
-------------------------------------------------------------------*/
Static Function FMultFunc( aFunc, lOk )

Local cArq := ""

Local nlI := 0

Local _stru   := {}
Local aCpoBro := {}

Local lConfirm := .F.

Local oDlgLocal, oMark 

Local lInverte  := .F.
Local lRegSel   := .F.
Local lRet      := .F.

Local cMark   := GetMark()

Local cAliasTRB := GetNextAlias()

//Estrutura da tabela temporaria
Aadd( _stru,{ "OK", "C"	, 2	,	0	} )
Aadd( _stru,{ "NOMEVE", "C"	, 10	,0	} )
Aadd( _stru,{ "CPF"   , "C"	, 20	,0	} )
Aadd( _stru,{ "NOME"  , "C"	, 200	,0	} )
Aadd( _stru,{ "RECNO" , "N"	, 10	,0	} )

cArq := Criatrab( _stru, .T. )
DbUseArea( .T., , carq, cAliasTRB )

//Alimentando a tabela com os trabalhadores encontrados com a mesma matricula
For nlI := 1 To Len( aFunc )
	RecLock( cAliasTRB, .T. )
		(cAliasTRB)->NOMEVE := aFunc[nlI,1]
		(cAliasTRB)->CPF    := aFunc[nlI,2]
		(cAliasTRB)->NOME   := aFunc[nlI,3]
		(cAliasTRB)->RECNO  := aFunc[nlI,4]
	(cAliasTRB)->( MsUnlock() ) 
Next

//Definindo a visualização das informações
aCpoBro	:= {{ "OK"		,, " "   ,"@!"},;	
				{ "NOMEVE"	,,"Evento"  ,"@!"},;
				{ "CPF"		,, "CPF"     ,"@R 999.999.999-99" },;			
				{ "NOME"	,, "Nome"    ,"@!" } } 
				
//Posicionando no inicio da tabela temporaria
DbSelectArea( cAliasTRB )
(cAliasTRB)->( DbGoTop() )

Define Font oFont Name "Arial" Size 0, -11

Define MsDialog oDlgLocal Title STR0010 From 9,0 To 315,800 Pixel //"Múltiplos Trabalhadores"
	
	TSay():New( 5 , 1 , {|| STR0011 } , oDlgLocal , , oFont , .F. , .F. , .F. , .T. , , , 200 , 10 , .F. , .F. , .F. , .F. , .F. ) //"Selecione o Trabalhador que deseja visualizar"
	oMark := MsSelect():New( cAliasTRB, "OK", "", aCpoBro, @lInverte, @cMark,{17,1,150,400},,,,,{})
	oMark:bMark := {| | FAltSel( cAliasTRB, cMark, oMark, @lRegSel )}

Activate MsDialog oDlgLocal Centered On Init EnchoiceBar( oDlgLocal,{ || lConfirm := .T., oDlgLocal:End() }, { || oDlgLocal:End() } )

//Verifica se o usuário acionou o botão confirmar da tela
If lConfirm
	
	//Verifico se algum trabalhador foi selecionado
	(cAliasTRB)->( DbGoTop() )
	While (cAliasTRB)->( !Eof() )
		If !Empty( (cAliasTRB)->OK ) 
			
			//Posiciono no trabalhador selecionado pelo usuário
			C9V->( DbGoto( (cAliasTRB)->RECNO ) )
			
			lOk := .T.
			Exit
		EndIf 
		(cAliasTRB)->( DbSkip() )
	Enddo	
Else
	//Caso nenhum trabalhador tenha sido selecionado retorno como .F.
	lOk := .F.
EndIf	

//Fecho o Alias de Trabalho utilizado
(cAliasTRB)->(DbCloseArea())
			
Return ( lOk )  
 
 //-------------------------------------------------------------------
/*{Protheus.doc} FAltSel
Tratamento para mudança de seleção do MsSelect da escolha do trabalhador
a ser visualizado no Painel
	
@param	
cAliasTRB - Alias Utilizado para montar o MsSelect
cMark     - Variável de controle de seleção
oMark     - Objeto do MsSelect
lRegSel   - Variável que indica se já existe algum registro do MsSelect selecionado, 
			 apenas pode ser escolhido um funcionário por vez.

@return ( Nil )

@author Rodrigo Aguilar
@since 07/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
 Static Function FAltSel( cAliasTRB, cMark, oMark, lRegSel )
 
 RecLock( cAliasTRB, .F. )
 	If Marked( "Ok" )
 		If !lRegSel	
 			(cAliasTRB)->OK := cMark
 			lRegSel := .T.
 		Else
 			(cAliasTRB)->OK := ""
 		EndIf
 	Else	
 		(cAliasTRB)->OK := ""
 		lRegSel := .F.
 	Endif             
 (cAliasTRB)->(MsUnlock() )
 
 //Atualizo o MsSelect
 oMark:oBrowse:Refresh()
 
 Return ( Nil )
 
/*-------------------------------------------------------------------
{Protheus.doc} FChcTpFunc
Retorna o cadastro que deve ser aberto de acordo com o tipo do trabalhador
ou qual o nível da árvore que o usuário selecionou

@Param
cIdTreePos - Nível da àrvore que o trabalhador selecionou
	
@Return 
aRet - Array com as informações do cadastro que deve ser aberto

@author Rodrigo Aguilar
@since 11/02/2014
@version 1.0
-------------------------------------------------------------------*/
Static Function FChcTpFunc( cIdTreePos )

Local aRet    := Array( 04 )

Local cCpfTrab := ""
Default cIdTreePos := ""

cCpfTrab := IIf(FunName() == "TAFMONTES",(cAliasTrb)->C9V_CPF,M->C9V_CPF)

C9V->( DbSetOrder(4) )

//Verifico se a função esta sendo chamada para montar a Browse Inicial, neste caso, verifico qual cadastro
//alimentará a Browse de acordo com o tipo do Trabalhador, respeitando a ordem: ( Cadastro Inicial, Admissão e
//Trabalhador sem vínculo ) oque ocorrer primeiro alimenta a Browse.
If Empty( cIdTreePos )
		
	//Cadastro Inicial do Vínculo
	If C9V->( MsSeek( xFilial( "C9V" ) + cCpfTrab + "S2100" + "1" ) )
		aRet[1] := 'TAFA256'
		aRet[2] := 'C9V'
		aRet[3] := "C9V_ATIVO == '1' .And. C9V_NOMEVE == 'S2100' .And. C9V_ID == '" + C9V->C9V_ID + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
		aRet[4] := STR0012 //"Cadastro Inicial do Vínculo"		
		
	//Admissão do Trabalhador
	ElseIf C9V->( MsSeek( xFilial( "C9V" ) + cCpfTrab + "S2200" + "1" ) )
		aRet[1] := 'TAFA278'
		aRet[2] := 'C9V'	
		aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2200' .And. C9V_ID == '" + C9V->C9V_ID + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
		aRet[4] := STR0013 //"Admissão do Trabalhador"
		
	//Trabalhador sem Vínculo
	ElseIf C9V->( MsSeek( xFilial( "C9V" ) + cCpfTrab + "S2300" + "1" ) )
		aRet[1] := 'TAFA279'
		aRet[2] := 'C9V'
		aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2300' .And. C9V_ID == '" + C9V->C9V_ID + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
		aRet[4] := STR0014 //"Trabalhador sem Vínculo"
				
	EndIf		
	
//Caso contrário a função esta sendo chamada pelo Tree	
Else
					
	//Referentes a Trabalhadores com Vínculo ( Inicial / Admissão )
	If cIdTreePos $ '001|004|005|006|007|008|009|010|011|012|013|014|015|016|017|018|019|020|'
		
		//Posiciono no registro correto para que possa ser realizado o Filtro na Browse de acordo com
		//o id do Trabalhador
		If C9V->( MsSeek( xFilial( "C9V" ) + cCpfTrab + "S2100" + "1" ) ) .Or. ;
			C9V->( MsSeek( xFilial( "C9V" ) + cCpfTrab + "S2200" + "1" ) )
	
			//Cadastro Inicial do Vínculo / Admissão
			If cIdTreePos = '001' .And. C9V->C9V_NOMEVE = 'S2100'
				aRet[1] := 'TAFA256'
				aRet[2] := 'C9V'
				aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2100' .And. C9V_ID == '" + C9V->C9V_ID + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
				aRet[4] := STR0015 //'Cadastro Inicial do Vínculo'		
			
			//Admissão do Trabalhador						
			ElseIf cIdTreePos = '001' .And. C9V->C9V_NOMEVE = 'S2200'			
					aRet[1] := 'TAFA278'
					aRet[2] := 'C9V'	
					aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2200' .And. C9V_ID == '" + C9V->C9V_ID + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
					aRet[4] := STR0016 //'Admissão do Trabalhador'
												
			//Alteração Cadastral
			ElseIf cIdTreePos = '004'
				aRet[1] := 'TAFA275'
				aRet[2] := 'C9V'
				aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2220' .And. C9V_CPF == '" + C9V->C9V_CPF + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
				aRet[4] := STR0017 //"Alteração Cadastral"	
			
			//Alteração Contratual
			ElseIf cIdTreePos = '005'
				aRet[1] := 'TAFA276'
				aRet[2] := 'C9V'
				aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2240' .And. C9V_CPF == '" + C9V->C9V_CPF + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
				aRet[4] := STR0018 //"Alteração Contratual"
			
			//CAT
			ElseIf cIdTreePos = '006'
				aRet[1] := 'TAFA257'
				aRet[2] := 'CM0'
				aRet[3] := "CM0_ATIVO == '1' .And. CM0_TRABAL == '" + C9V->C9V_ID + "' .AND. CM0_FILIAL == '" + xFilial( "CM0" ) + "'"
				aRet[4] := STR0019 //"Comun. Acidente de Trabalho"
				
			//Atestado de Saúde Ocupacional	
			ElseIf cIdTreePos = '007'
				aRet[1] := 'TAFA258'
				aRet[2] := 'C8B'
				aRet[3] := "C8B_ATIVO == '1' .And. C8B_FUNC == '" + C9V->C9V_ID + "' .AND. C8B_FILIAL == '" + xFilial( "C8B" ) + "'"
				aRet[4] := STR0020 //"Atestado de Saúde Ocupacional"
		
			//Afastamento Temporário	
			ElseIf cIdTreePos = '008'
				aRet[1] := 'TAFA261'
				aRet[2] := 'CM6'
				aRet[3] := "CM6_ATIVO == '1' .And. CM6_FUNC == '" + C9V->C9V_ID + "' .AND. CM6_FILIAL == '" + xFilial( "CM6" ) + "'"
				aRet[4] := STR0021 //"Afastamento Temporário"
		
			//Alteração de Motivo de Afastamento	
			ElseIf cIdTreePos = '009'
				aRet[1] := 'TAFA281'
				aRet[2] := 'CRE'
				aRet[3] := "CRE_ATIVO == '1' .And. CRE_FUNC == '" + C9V->C9V_ID + "' .AND. CRE_FILIAL == '" + xFilial( "CRE" ) + "'"
				aRet[4] := STR0022 //"Alteração do Motivo de Afastamento" 
		
			//Retorno de Afastamento Temporário	
			ElseIf cIdTreePos = '010'
				aRet[1] := 'TAFA291'
				aRet[2] := 'CRF'
				aRet[3] := "CRF_ATIVO == '1' .And. CRF_FUNC == '" + C9V->C9V_ID + "' .AND. CRF_FILIAL == '" + xFilial( "CRF" ) + "'"
				aRet[4] := STR0023 //"Retorno Afastamento Temporário"
		
			//Inicio da Estabilidade	
			ElseIf cIdTreePos = '011'
				aRet[1] := 'TAFA260'
				aRet[2] := 'CM5'
				aRet[3] := "CM5_ATIVO == '1' .And. CM5_TRABAL == '" + C9V->C9V_ID + "' .AND. CM5_FILIAL == '" + xFilial( "CM5" ) + "'"
				aRet[4] := STR0024 //"Início da Estabilidade"
		
			//Final da Estabilidade	
			ElseIf cIdTreePos = '012'
				aRet[1] := 'TAFA287'
				aRet[2] := 'CRH'
				aRet[3] := "CRH_ATIVO == '1' .And. CRH_TRABAL == '" + C9V->C9V_ID + "' .AND. CRH_FILIAL == '" + xFilial( "CRH" ) + "'"
				aRet[4] := STR0025 //"Final da Estabilidade"
		
			//Inicio Cond.Dif.Trabalho	
			ElseIf cIdTreePos = '013'
				aRet[1] := 'TAFA264'
				aRet[2] := 'CM9'
				aRet[3] := "CM9_ATIVO == '1' .And. CM9_FUNC == '" + C9V->C9V_ID + "' .AND. CM9_FILIAL == '" + xFilial( "CM9" ) + "'"
				aRet[4] := STR0026 //"Inicio Cond.Dif.Trabalho"
		
			//Final Cond.Dif.Trabalho	
			ElseIf cIdTreePos = '014'
				aRet[1] := 'TAFA282'
				aRet[2] := 'CRI'
				aRet[3] := "CRI_ATIVO == '1' .And. CRI_FUNC == '" + C9V->C9V_ID + "' .AND. CRI_FILIAL == '" + xFilial( "CRI" ) + "'"
				aRet[4] := STR0027 //"Final Cond.Dif.Trabalho"
		
			//Aviso Prévio	
			ElseIf cIdTreePos = '015'
				aRet[1] := 'TAFA263'
				aRet[2] := 'CM8'
				aRet[3] := "CM8_ATIVO == '1' .And. CM8_TRABAL == '" + C9V->C9V_ID + "' .AND. CM8_FILIAL == '" + xFilial( "CM8" ) + "'"
				aRet[4] := STR0028 //"Aviso Prévio"
		
			//Cancelamento do Aviso Prévio	
			ElseIf cIdTreePos = '016'
				aRet[1] := 'TAFA286'
				aRet[2] := 'CRG'
				aRet[3] := "CRG_ATIVO == '1' .And. CRG_TRABAL == '" + C9V->C9V_ID + "' .AND. CRG_FILIAL == '" + xFilial( "CRG" ) + "'"
				aRet[4] := STR0029 //"Cancelamento do Aviso Prévio"
		
			//Desligamento	
			ElseIf cIdTreePos = '017'
				aRet[1] := 'TAFA266'
				aRet[2] := 'CMD'
				aRet[3] := "CMD_ATIVO == '1' .And. CMD_FUNC == '" + C9V->C9V_ID + "' .AND. CMD_FILIAL == '" + xFilial( "CMD" ) + "'"
				aRet[4] := STR0030 //"Desligamento"
		
			//Reintegração	
			ElseIf cIdTreePos = '018'
				aRet[1] := 'TAFA267'
				aRet[2] := 'CMF'
				aRet[3] := "CMF_ATIVO == '1' .And. CMF_FUNC == '" + C9V->C9V_ID + "' .AND. CMF_FILIAL == '" + xFilial( "CMF" ) + "'"
				aRet[4] := STR0031 //"Reintegração"					
																										
			//Folha de Pagamento
			ElseIf cIdTreePos = '019'
				aRet[1] := 'TAFA250'
				aRet[2] := 'C91'
				aRet[3] := "C91_ATIVO == '1' .And. C91_TRABAL == '" + C9V->C9V_ID + "' .AND. C91_FILIAL == '" + xFilial( "C91" ) + "'"
				aRet[4] :=STR0032 // "Folha de Pagamento"

			//Pagamento de rendimentos do trabalho
			ElseIf cIdTreePos = '020'
				aRet[1] := 'TAFA407'
				aRet[2] := 'T3P'
				aRet[3] := "T3P_ATIVO == '1' .And. T3P_BENEFI == '" + C9V->C9V_ID + "' .AND. T3P_FILIAL == '" + xFilial( "T3P" ) + "'"
				aRet[4] :='Pgto. Rend. Trab'
																														
			EndIf	
		EndIf
		
		//Referentes a Trabalhadores com Vínculo ( Inicial / Admissão )
	ElseIf cIdTreePos $ '101|104|105|106|107|108|109|110|111|112|113|114|115|116|117|118|119'

		//Posiciono no registro correto para que possa ser realizado o Filtro na Browse de acordo com
		//o id do Trabalhador
		If C9V->( MsSeek( xFilial( "C9V" ) + cCpfTrab+ "S2300" + "1" ) ) 
	
			//Cadastro Inicial do Vínculo / Admissão
			If cIdTreePos = '101' 
				aRet[1] := 'TAFA278'
				aRet[2] := 'C9V'
				aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2300' .And. C9V_ID == '" + C9V->C9V_ID + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
				aRet[4] := STR0015 //'Cadastro Inicial do Vínculo'		
															
			//Alteração Cadastral
			ElseIf cIdTreePos = '103'
				aRet[1] := 'TAFA275'
				aRet[2] := 'C9V'
				aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2220' .And. C9V_CPF == '" + C9V->C9V_CPF + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
				aRet[4] := STR0017 //"Alteração Cadastral"				
			
			//CAT
			ElseIf cIdTreePos = '104'
				aRet[1] := 'TAFA257'
				aRet[2] := 'CM0'
				aRet[3] := "CM0_ATIVO == '1' .And. CM0_TRABAL == '" + C9V->C9V_ID + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
				aRet[4] := STR0019 //"Comun. Acidente de Trabalho"				

			//Alteração Contratual	
			ElseIf cIdTreePos = '105'
				aRet[1] := 'TAFA277'
				aRet[2] := 'C9V'
				aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2620' .And. C9V_CPF == '" + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
				aRet[4] := STR0018 //"Alteração Contratual"

			//Término do Contrato	
			ElseIf cIdTreePos = '106'
				aRet[1] := 'TAFA280'
				aRet[2] := 'C9V'
				aRet[3] := "C9V_ATIVO == '1' .and. C9V_NOMEVE == 'S2680' .And. C9V_CPF == '" + "' .AND. C9V_FILIAL == '" + xFilial( "C9V" ) + "'"
				aRet[4] := STR0033 //"Término do Contrato"																																															
			EndIf	
		EndIf			
	EndIf
EndIf

Return ( aRet )

/*-------------------------------------------------------------------
{Protheus.doc} FGerTree
Função responsável por montar o Tree de navegação

@Param
oPanel - Painel onde será montado o Tree 

@Author Rodrigo Aguilar
@since 24/02/2014
@version 1.0
-------------------------------------------------------------------*/
Static Function FGerTree( oPanel )

Local lEnd :=  .F.
Local aCoors := FWGetDialogSize( oPanel )

Local bChange := { || Processa( { || FChgTree()  }, STR0002, STR0034 ) } //"Painel do Trabalhador"#"Atualizando Informações do Browse..."

Local aRet := {} 

Local cCpfTrab := M->C9V_CPF	

C9V->( DbSetOrder(4) )

// Cria a Tree
oTree := DbTree():New( aCoors[1] + 10 ,aCoors[2] + 10,aCoors[3]-10,aCoors[4]-10, oPanel, bChange , , .T. )
		
If C9V->( MsSeek( xFilial( "C9V" ) + cCpfTrab + "S2100" + "1" ) )
	oTree:AddTree( STR0012, .T., "FOLDER10" ,"FOLDER11",,,"001" ) //"Cadastro Inicial do Vínculo"
	
ElseIf C9V->( MsSeek( xFilial( "C9V" ) + cCpfTrab+ "S2200" + "1" ) )
	oTree:AddTree( STR0013 , .T., "FOLDER10" ,"FOLDER11",,,"001" )//"Admissão do Trabalhador"
		
EndIf

If C9V->( MsSeek( xFilial( "C9V" ) + cCpfTrab+ "S2300" + "1" ) )
	oTree:AddItem( STR0014, "101", "FOLDER10" ,"FOLDER11",,,1 ) //"Trabalhador Sem Vínculo"
EndIf

If oTree:TreeSeek( "001" )
	
	oTree:AddItem( STR0056, "002", "FOLDER5","FOLDER6",,,2) //"Eventos Não Periódicos"
	oTree:AddItem( STR0057, "003", "FOLDER5","FOLDER6",,,2) //"Eventos Periódicos"
	
	//Periódicos 
	If oTree:TreeSeek("002") 
		//oTree:AddItem( STR0037, "004", "PMSEDT3",,,,2 )//"Alter.Dados Cadastrais"
		//oTree:AddItem( STR0038, "005", "PMSEDT3",,,,2 ) //"Alter.Dados Contratuais"
		oTree:AddItem( STR0039, "006", "PMSEDT3",,,,2 ) //"Com.Acidente Trabalho"
		oTree:AddItem( STR0040, "007", "PMSEDT3",,,,2 ) //"Atest.Saúde Ocupacional"
		oTree:AddItem( STR0041, "008", "PMSEDT3",,,,2 ) // "Afast. Temporário"
		//oTree:AddItem( STR0042, "009", "PMSEDT3",,,,2 ) //"Alter.Motivo Afast."
		//oTree:AddItem( STR0043, "010", "PMSEDT3",,,,2 ) //"Ret.Afast.Temporário"
		//oTree:AddItem( STR0044, "011", "PMSEDT3",,,,2 ) //"Início da Estabilidade"
		//oTree:AddItem( STR0045, "012", "PMSEDT3",,,,2 ) //"Término da Estabilidade"
		//oTree:AddItem( STR0046, "013", "PMSEDT3",,,,2 ) //"Inicio Cond.Dif.Trab."
		//oTree:AddItem( STR0047, "014", "PMSEDT3",,,,2 ) //"Término Cond.Dif.Trab."
		oTree:AddItem( STR0048, "015", "PMSEDT3",,,,2 ) //"Aviso Prévio"
		//oTree:AddItem( STR0049, "016", "PMSEDT3",,,,2 ) //"Cancel.Aviso Prévio"
		oTree:AddItem( STR0050, "017", "PMSEDT3",,,,2 ) // "Desligamento"	
		oTree:AddItem( STR0051, "018", "PMSEDT3",,,,2 ) //"Reintegração"		
	Endif	
	
	//Mensais
	If oTree:TreeSeek( "003" ) 
		oTree:AddItem( STR0032, "019", "PMSEDT3",,,,2 ) //"Folha de Pagamento"
		oTree:AddItem( 'Pgto. Rend. Trab', "020", "PMSEDT3",,,,2 ) 		
	Endif
Endif 

If oTree:TreeSeek( "101" )
	oTree:AddItem( STR0035, "102", "FOLDER5", "FOLDER6",,,2 ) //"Eventos Periódicos"

	//Periódicos 
	If oTree:TreeSeek( "102" ) 
		oTree:AddItem( STR0052, "103", "PMSEDT3",,,,2 ) //"Alteração Cadastral"
		oTree:AddItem( STR0053, "104", "PMSEDT3",,,,2 ) //"Comun. Acidente de Trabalho"
		oTree:AddItem( STR0054, "105", "PMSEDT3",,,,2 ) //"Alteração Contratual"
		oTree:AddItem( STR0055, "106", "PMSEDT3",,,,2 ) //"Término do Contrato"	
	Endif	
			
EndIf

oTree:TreeSeek( "001" )

Return ( Nil )

/*-------------------------------------------------------------------
{Protheus.doc} FBrowseMon
Monta o Browse de visualização das informações

@Param
oPanel     - Painel onde será montado o Tree
cFonteTree - Nome do Fonte a ser utilizado para construção da Browse
cAliasTree - Nome do Alias a ser utilizado para construção da Browse
cFiltroBrw - Filtro a ser utilizado para construção da Browse
cDescBrw   - Título a ser utilizado na Browse

@Author Rodrigo Aguilar
@since 24/02/2014
@version 1.0
-------------------------------------------------------------------*/
Static Function FBrowseMon( oPanel, cFonteTree, cAliasTree, cFiltroBrw, cDescBrw )

Local cCPF      := C9V->C9V_CPF
Local cEvento   := ""
Local aInf      := {}
Local aFields   := {}
Local aButtons  := {}
Local aArea     := {}
Local lShowBrw  := .T.

Default cFonteTree := ""   
Default cAliasTree := ""
Default cFiltroBrw := ""
Default cDescBrw   := ""

//Caso não tenha sido informado os parametros da função significa que não estamos navegando
//na browse mas sim na abertura da tela 
If Empty( cFonteTree ) .And. Empty( cAliasTree )
	aInf := FChcTpFunc()
	
	cFonteTree := aInf[1]   
	cAliasTree := aInf[2]
	cFiltroBrw := aInf[3]
	cDescBrw   := aInf[4]
EndIf                                  
  
//Tratamento para eventos de alteracao cadastral/contratual do trabalhador
If cFonteTree $ "TAFA275|TAFA276|TAFA277|TAFA280"

	lPainel   := .T.
	lFirstOpe := .F.
	lExistAlt := .T.

	Do Case
		Case cFonteTree == "TAFA275"
			cEvento := "S2220"
		Case cFonteTree == "TAFA276"
			cEvento := "S2240"
		Case cFonteTree == "TAFA277"
			cEvento := "S2620"
		Case cFonteTree == "TAFA280"
			cEvento := "S2680"
	EndCase

	aArea := C9V->( GetArea() )

	C9V->( DBSetOrder( 4 ) )
	If !C9V->( MsSeek( xFilial( "C9V" ) + cCPF + cEvento + "1" ) )
		If MsgYesno( "Não existem alterações cadastradas para o trabalhador, deseja incluir ? " )
			lFirstOpe := .T.
			aButtons := { { .F., Nil }, { .F., Nil }, { .F., Nil }, { .T., Nil }, { .T., Nil }, { .T., Nil }, { .T., "Salvar" }, { .T., "Cancelar" }, { .T., Nil }, { .T., Nil },{ .T., Nil }, { .T. , Nil }, { .T., Nil }, { .T., Nil } } //#"Salvar" #"Cancelar"
			RestArea( aArea )
			lShowBrw := FwExecView( "Inclusao por FwExecView", cFonteTree + "VIEW", MODEL_OPERATION_UPDATE, , { || .T. }, , , aButtons ) == 0
		Else
			lShowBrw := .F.
		EndIf
	EndIf

	RestArea( aArea )

EndIf

//Monta-se a Browse
If lShowBrw
	oBrowse := FWmBrowse():New()

	oBrowse:SetOwner( oPanel )
	oBrowse:SetDescription( cDescBrw )
	oBrowse:SetAlias( cAliasTree )

	aFields := xFunGetSX3( cAliasTree )
	oBrowse:aFields := {}

	oBrowse:SetFields( aFields )
	oBrowse:SetMenuDef( cFonteTree )
	oBrowse:DisableDetails()
	oBrowse:SetFilterDefault( cFiltroBrw )

	oBrowse:Activate()

//Tratamento para eventos de alteracao cadastral/contratual do trabalhador
Else

	oTree:TreeSeek( "001" )
	FChgTree( "001" )

EndIf

Return ( Nil )     

/*-------------------------------------------------------------------
{Protheus.doc} FBrowseMon
Função executada na mudança de seleção do Tree

@Param
cIdTreePos - Identificacao do item a ser posicionado.

@Author Rodrigo Aguilar
@since 24/02/2014
@version 1.0
-------------------------------------------------------------------*/
Function FChgTree( cIdTreePos )

Local aInfTree := {}

Default cIdTreePos := oTree:GetCargo()

//Verifico se o item da Tree selecionado deve ser atualizado
If ! ( cIdTreePos $ "|002|003|102|" )  
	oPanelBrw:FreeChildren()
	oBrowse:DeActivate()	
	aInfTree := FChcTpFunc( cIdTreePos )
	
	If FPerAcess(,,,,aInfTree[1])
		FBrowseMon( oPanelBrw, aInfTree[1], aInfTree[2], aInfTree[3], aInfTree[4] )
	EndIf	

EndIf
oBrowse:Refresh()
	
Return ( Nil )
