#INCLUDE "Protheus.ch"
#INCLUDE "FINA910.CH"

Static __cFilTef := ""

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FINA910
Conciliação TEF

@type Function
@author Rafael Rosa da Silva
@since 05/08/2009
@version 12
/*/
//-------------------------------------------------------------------------------------
Function FINA910()

Local aLegenda 		:= {{"FIF_STATUS == '1'","BR_VERDE"		},; //#"Não Processado"
						{"FIF_STATUS == '2'","BR_VERMELHO"	},; //#"Conciliado Normal"
						{"FIF_STATUS == '3'","BR_AMARELO"	},; //#"Divergente"
						{"FIF_STATUS == '4'","BR_AZUL"		},; //#"Conciliado Manual"
						{"FIF_STATUS == '5'","BR_BRANCO"	},; //#"Descartado"
						{"FIF_STATUS == '6'","BR_LARANJA"	},; //#"Ant. Nao Processada"	 
						{"FIF_STATUS == '7'","BR_PINK"		}}  //#"Antecipado"			 
						
Private cCadastro 	:= "Conciliacao SITEF"
Private cString 	:= "FIF"
Private aRotina 	:= {{STR0085 	,"AxPesqui"		,0,1},; //#"Pesquisar"
             			{STR0086	,"FINA910B"		,0,3},; //#"Imp Arq SITEF"
             			{STR0087	,"FINA910A"		,0,2},; //#"Conciliacao"
             			{STR0088	,"A910VISUAL"	,0,2},; //#"Visualizar"
             			{STR0089	,"A910EDITA"	,0,4},; //#"Alterar"
             			{STR0090 	,"FINA910C"		,0,4},; //#"Listagem Reg"
             			{STR0084	,"A910LEGEND"	,0,5}}	//#"Legenda"

__cFilTef := cFilAnt //salva a filial logada para gerar o mov. de lote no fina110.
dbSelectArea(cString)
dbSetOrder(1)

mBrowse(6,1,22,75,cString,,,,,,aLegenda)

__cFilTef := ""

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} A910LEGEND
Rotina que monta a legenda de status do Conciliador TEF
@type Function
@author Rafael Rosa da Silva
@since 05/08/2009
@version 12
/*/
//-------------------------------------------------------------------------------------
Function A910LEGEND()

BrwLegenda("Conciliacao TEF","Legenda",{{"BR_VERDE"		,STR0078 },; //#"Não Processado"
										{"BR_VERMELHO"	,STR0079 },; //#"Conciliado Normal"
										{"BR_AMARELO"	,STR0080 },; //#"Divergente"
										{"BR_AZUL"		,STR0081 },; //#"Conciliado Manual"
										{"BR_BRANCO"	,STR0082 },; //#"Descartado"
										{"BR_LARANJA"	,STR0091 },; //#"Ant. Nao Processada"	
										{"BR_PINK"		,STR0092 }}) //#"Antecipado"			

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} A910VISUAL
Rotina para visualização do registro posicionado
@type Function
@author Rogério Melônio
@since 18/01/2018
@version 12
/*/
//-------------------------------------------------------------------------------------
Function A910VISUAL
Local nRecno := FIF->(Recno())

A910ALTERA("FIF",nRecno,2)

Return Nil

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} A910EDITA
Rotina para edição do registro posicionado
@type Function
@author Unknown
@since 18/01/2018
@version 12
/*/
//-------------------------------------------------------------------------------------
Function A910EDITA
Local nRecno := FIF->(Recno())

A910ALTERA("FIF",nRecno,4)

Return Nil

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} A910ALTERA
Rotina para visualização ou alteração do registro posicionado
@type Function
@author Unknown
@since 06/08/2009
@version 12
/*/
//-------------------------------------------------------------------------------------
Function A910ALTERA(cAlias,nReg,nOpc)                                                          		
Local aCpoEnch		:= {}
Local aAlterEnch	:= {}
Local nModelo		:= 3	// Se for diferente de 1 desabilita execucao de gatilhos estrangeiros                           
Local lF3			:= .F.	// Indica se a enchoice esta sendo criada em uma consulta F3 para utilizar variaveis de memoria 
Local lMemoria		:= .T.	// Indica se a enchoice utilizara variaveis de memoria ou os campos da tabela na edicao         
Local lColumn		:= .F.	// Indica se a apresentacao dos campos sera em forma de coluna                                  
Local caTela		:= ""	// Nome da variavel tipo "private" que a enchoice utilizara no lugar da propriedade aTela       
Local lNoFolder		:= .F.	// Indica se a enchoice nao ira utilizar as Pastas de Cadastro (SXA)                            
Local lProperty		:= .T.	// Indica se a enchoice nao utilizara as variaveis aTela e aGets, somente suas propriedades com os mesmos nomes
Local aButtons		:= {}
Local lRet			:= .F.
Local nI			:= 0
Local oDlg			// Dialog Principal
Local aSize	:= MsAdvSize()
Local aPos  := {}
Local oSize := FWDefSize():New(.T.)

//Monto os campos da Enchoice deixando somente os campos customizados e o FIF_STATUS para alterar
dbSelectArea("SX3")
dbSetOrder(1)
If SX3->( dbSeek( cAlias ) )
	While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == cAlias
		aAdd(aCpoEnch,SX3->X3_CAMPO)
		If (Alltrim(SX3->X3_PROPRI) == "U" .Or. Alltrim(SX3->X3_CAMPO) == "FIF_STATUS") .And. nOpc <> 2
			aAdd(aAlterEnch,SX3->X3_CAMPO)
		EndIf
		SX3->( dbSkip() )
	End
EndIf

oSize:AddObject( "ENCHOICE", 100,100, .T., .T. )
oSize:Process()
aPos := {oSize:GetDimension("ENCHOICE","LININI"),oSize:GetDimension("ENCHOICE","COLINI"),oSize:GetDimension("ENCHOICE","LINEND"),oSize:GetDimension("ENCHOICE","COLEND")}

DEFINE MSDIALOG oDlg TITLE STR0083 + " - " + If(ALTERA,STR0089,STR0088) FROM aSize[7],0 to aSize[6],aSize[5] Of oMainWnd PIXEL // ##"Conciliador TEF" ##"Alterar" ##"Visualizar"
	RegToMemory(cAlias, INCLUI, .F.)
	Enchoice(cAlias,,nOpc,,,,aCpoEnch,aPos,aAlterEnch,nModelo,,,,oDlg,lF3,lMemoria,lColumn,caTela,lNoFolder,lProperty)

ACTIVATE MSDIALOG oDlg CENTERED  ON INIT EnchoiceBar(oDlg, {|| lRet := .T.,oDlg:End()},{||lRet := .F.,oDlg:End()},,aButtons)

If lRet .And. nOpc <> 2 .And. Len(aAlterEnch) > 0
	RecLock(cAlias,.F.)
	For nI := 1 to Len(aAlterEnch)
		(cAlias)->&(aAlterEnch[nI]) :=  M->&(aAlterEnch[nI])
	Next nI
	(cAlias)->( MsUnLock() )
EndIf

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc}FilBxLote
Retornar a filial em que será gerada o movimento totalizador de baixa por lote

@author Sivaldo Oliveira
@since  18/02/2017
@version 12
/*/
//-------------------------------------------------------------------------------------
Function FilBxLote()

Return __cFilTef