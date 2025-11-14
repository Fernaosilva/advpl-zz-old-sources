#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TMKC040.CH'


#DEFINE TABELA				 			1
#DEFINE ENTIDADE			 			2
#DEFINE TOTAL_CADASTRADO 				3
#DEFINE TOTAL_NAO_QUALIFICADO 			4
#DEFINE TOTAL_QUALIFICADO 				5
#DEFINE TAXA_QUALIFICACAO 				6
#DEFINE CTEMPO_MEDIO_QUALIFICACAO 		7 
#DEFINE NTEMPO_MEDIO_QUALIFICACAO 		8 
#DEFINE QUALIFICADO_X_NAO_QUALIFICADO	9 

//------------------------------------------------------------------------------
/*/{Protheus.doc} TMKC040 

Analise Gerencial da Conta

@sample			TMKC040(cCodVend)

@param			ExpC1 Codigo do Vendedor						

@return			Verdadeiro

@author			Aline Kokumai
@since			07/05/2013
@version		P12
/*/
//------------------------------------------------------------------------------
Function TMKC040(cCodVend)

Local oDlg 			:= Nil								// Janela principal
Local aSize	 		:= FWGetDialogSize( oMainWnd )		// Array com tamanho da janela.
Local oDlgIdConv	:= Nil								// Janela dos indicadores de conversao
Local oDlgGfConv  	:= Nil								// Janela do grafico dos indicadores de conversao
Local oDlgLtCont	:= Nil								// Janela da lista de Registros
Local oDlgTpPem		:= Nil								// Janela do tempo de permanencia
Local aCbxResA 		:= {STR0002,STR0003} 				// Combo do tipo de gráfico: "Pizza","Barras"
Local aCbxResB 		:= {STR0004,STR0005,STR0006,;		// Combo das opções do gráfico: "Total Cadastrado","Total Não Qualificado",
						STR0007,STR0008,STR0009}   		// "Total Qualificado","Taxa de Qualificação","Tempo Médio de Qualificação","Qualificado x Não Qualificado"
Local cCbxResA 	    := ""								//
Local cCbxResB 	    := ""								//
Local oFWLayer     	:= Nil								// Layer da tela
Local oFWCFactoc 	:= Nil 								// Instancia do grafico
Local oFWChart      := Nil								// Grafico
Local oFWLayerLt    := Nil								// Layer da lista de registros
Local aEntInfo		:= {}								// Array com o conteudo dos indicadores de conversao
Local aCampos		:= {}								// Array com os campos das entidades
Local oColIndCnv	:= Nil								// Colunas da janela indicadores de conversao
Local oBrwEntid		:= Nil								// Browse dos indicadores de conversao 
Local oBrowseRight	:= Nil								// Browse da lista de registros
Local oBrwCad		:= Nil								// Browse da lista de registros e treeview
Local oTree 		:= Nil								// TreeView tempo de permanencia
Local oPnlChrCbx	:= Nil								// Panel para disposição do combo box do gráfico
Local oPnlChart		:= Nil								// Panel para disposição do gráfico
Local oPnlCol 		:= Nil								// Panel da lista de registros
Local oPnlSup  		:= Nil 								// Panel superior da lista de registros
Local oPnlInf  		:= Nil								// Panel inferior da lista de registros
Local oPnlSair		:= Nil								// Panel do botão sair
Local oBtnSair		:= Nil								// Botão sair
Local lDatasInf		:= .F.

Default cCodVend	:= ""

Private aRotina := {}   

// Faz ajustes no grupo de pergunta TMKC040
AjustaSX1()

If Pergunte("TMKC040",.T.)
    
    Processa({|| aEntInfo := TkC40PInd(cCodVend) },STR0047,STR0048) // "Aguarde"##"Gerando os indicadores de conversão..."
    	                                                              
	// Insere no array as colunas da lista de registros da conta
	AAdd(aCampos,{"ACH_FILIAL","ACH_CODIGO","ACH_LOJA","ACH_RAZAO","ACH_DTCAD","ACH_HRCAD"})
	AAdd(aCampos,{"US_FILIAL","US_COD","US_LOJA","US_NOME","US_DTCAD","US_HRCAD"})
	AAdd(aCampos,{"A1_FILIAL","A1_COD","A1_LOJA","A1_NOME","A1_DTCAD","A1_HRCAD"})
	
	//Instancia a dialog dentro do define
	DEFINE DIALOG oDlg TITLE STR0001 FROM aSize[1],aSize[2] TO aSize[3],aSize[4] PIXEL // "Análise Gerencial da Conta"
	
	oFWLayer := FWLayer():New()
	oFWLayer:Init(oDlg,.F.)
	
	/*/
	/// Cria a tabela dos indicadores
	/*/
	oFWLayer:AddLine("LINETOP",25,.T.)
	oFWLayer:AddCollumn("INDICONV",100,.T.,"LINETOP")
	oFWLayer:AddWindow("INDICONV","oDlgIdConv",STR0010,100,.F.,.T.,,"LINETOP")	// "Indicadores de Conversão"
	oDlgIdConv := oFWLayer:getWinPanel( "INDICONV", "oDlgIdConv" ,"LINETOP" )
	
	DEFINE FWBROWSE oBrwEntid DATA ARRAY ARRAY aEntInfo LINE BEGIN 1 CHANGE {|| ;
	/*Atualiza os componentes da tela*/  ;
	Tk40AtInt(oBrwCad,oPnlSup,oBrwEntid,oTree,oFWCFactoc, oFwChart, oPnlChart,;
	cCbxResA, aCbxResA, cCbxResB, aCbxResB, aEntInfo, aCampos)};
	OF oDlgIdConv
		
	//Adiciona colunas da tabela dos indicadores de conversao
	ADD COLUMN oColIndCnv DATA &("{ || aEntInfo[oBrwEntid:At()][2] }") TITLE STR0011 SIZE 10 OF oBrwEntid //Entidade
	ADD COLUMN oColIndCnv DATA &("{ || aEntInfo[oBrwEntid:At()][3] }") TITLE STR0012 SIZE 10 OF oBrwEntid //Total Cadastrado
	ADD COLUMN oColIndCnv DATA &("{ || aEntInfo[oBrwEntid:At()][4] }") TITLE STR0013 SIZE 10 OF oBrwEntid //Total Não Qualificado
	ADD COLUMN oColIndCnv DATA &("{ || aEntInfo[oBrwEntid:At()][5] }") TITLE STR0014 SIZE 10 OF oBrwEntid //Total Qualificado
	ADD COLUMN oColIndCnv DATA &("{ || aEntInfo[oBrwEntid:At()][6]}")  TITLE STR0015 SIZE 10 OF oBrwEntid //Taxa de Qualificação
	ADD COLUMN oColIndCnv DATA &("{ || aEntInfo[oBrwEntid:At()][7]}")  TITLE STR0016 SIZE 10 OF oBrwEntid //Tempo Médio de Qualificação
	
	ACTIVATE FWBROWSE oBrwEntid
	
	/*/
	/// Cria o grafico referente aos indicadores
	/*/
	oFWLayer:AddLine("LINECENTER",70,.T.)
	oFWLayer:AddCollumn("GRAFCONV",40,.T.,"LINECENTER")
	oFWLayer:AddWindow("GRAFCONV","oDlgGfConv",STR0017,100,.F.,.T.,,"LINECENTER")	// "Gráfico Indicadores de Conversão"
	oDlgGfConv := oFWLayer:getWinPanel( "GRAFCONV", "oDlgGfConv" ,"LINECENTER" )
	
	oPnlChrCbx := TPanel():New(000,000,"",oDlgGfConv,,,,,,(oDlgGfConv:nWidth/2),(oDlgGfConv:nHeight/2)*0.10)
	oPnlChrCbx:Align := CONTROL_ALIGN_TOP
	
	//Criação do Combo Box do tipo de gráfico (pizza ou barras)
	@ 04, 05 Say STR0018 Size 050, 008 Pixel Of oPnlChrCbx //"Tipo de Gráfico:"
	@ 02, 50 ComboBox cCbxResA Items aCbxResA Size 055, 010 Pixel Of oPnlChrCbx ;
	On Change ( Tk040Graf(oFWCFactoc, oFwChart, oPnlChart, oBrwEntid, cCbxResA, aCbxResA, cCbxResB, aCbxResB, aEntInfo, aCampos, oPnlSup, oTree))
	
	//Criação do Combo Box
	//Tipo de valor
	@ 04, 115 Say STR0019 Size 060, 008 Pixel Of oPnlChrCbx //"Critério:"
	@ 02, 141 ComboBox cCbxResB Items aCbxResB Size 085, 010 Pixel Of oPnlChrCbx ;
	On Change ( Tk040Graf(oFWCFactoc, oFwChart, oPnlChart, oBrwEntid, cCbxResA, aCbxResA, cCbxResB, aCbxResB, aEntInfo, aCampos, oPnlSup, oTree))
	
	oPnlChart := TPanel():New(000,000,"",oDlgGfConv,,,,,,(oDlgGfConv:nWidth/2),(oDlgGfConv:nHeight/2)*0.90)
	oPnlChart:Align := CONTROL_ALIGN_BOTTOM
	
	// Cria instancia do FWChart
	oFWCFactoc := FWChartFactory():New()
	
		
	/*/
	/// Listagem dos registros (suspect ou prospect ou cliente)
	/*/
	oFWLayer:AddCollumn("LISTCONT",60,.T.,"LINECENTER")
	
	oPnlCol := oFWLayer:GetColPanel( "LISTCONT","LINECENTER" )
	
	oPnlSup := TPanel():New(000,000,"",oPnlCol,,,,,,(oPnlCol:nWidth/2),(oPnlCol:nHeight/2)*0.60)
	oPnlSup:Align := CONTROL_ALIGN_TOP
	
	oPnlInf := TPanel():New(000,000,"",oPnlCol,,,,,,(oPnlCol:nWidth/2),(oPnlCol:nHeight/2)*0.40)
	oPnlInf:Align := CONTROL_ALIGN_BOTTOM
	
	oFWLayerLt := FWLayer():New()
	oFWLayerLt:Init(oPnlInf,.F.)
	
	
	/*/
	/// TreeView tempo de permanencia
	/*/
	oFWLayerLt:AddLine("LINE",100,.T.)
	oFWLayerLt:AddCollumn("TREECTA",100,.T.,"LINE")
	oFWLayerLt:AddWindow("TREECTA","oDlgTpPem",STR0020,100,.F.,.T.,,"LINE")	// "Tempo de Permanência da Conta"
	oDlgTpPem := oFWLayerLt:GetWinPanel( "TREECTA", "oDlgTpPem" ,"LINE" )
	
	// Cria a Tree
	oTree := DBTree():New(001,001,160,260,oDlgTpPem,,,.T.)
	oTree:Align := CONTROL_ALIGN_ALLCLIENT
	
	// Gera gráfico
	Tk040Graf(oFWCFactoc, oFwChart, oPnlChart, oBrwEntid, cCbxResA, aCbxResA, cCbxResB, aCbxResB, aEntInfo, aCampos, oPnlSup, oTree)
	
	//Monta o grid de registros e informações do treeview 
	oBrwCad := Tk040Brw(oPnlSup,oBrwEntid,oTree,aEntInfo,aCampos)
		
	
	/*/
	/// Sair
	/*/	
	oFWLayer:AddLine("LINEBOTTOM",5,.T.)
	oFWLayer:AddCollumn("SAIRTKC040",100,.T.,"LINEBOTTOM")
	oPnlSair := oFWLayer:GetColPanel("SAIRTKC040","LINEBOTTOM")
	
	@001,(oPnlSair:nWidth/2)-43 BUTTON oBtnSair PROMPT STR0021 SIZE 040, 012 OF oPnlSair ACTION oDlg:End() PIXEL //"Sair"
	
	ACTIVATE DIALOG oDlg CENTERED
	
EndIf

Return( .T. ) 

//------------------------------------------------------------------------------
/*/{Protheus.doc} TkC40PInd

Processa os indicadores de conversao para as entidades.

@sample		TkC40PInd(cCodVend)

@param		ExpC1 Codigo do Vendedor	

@return		Nenhum

@author		Anderson Silva
@since		31/01/2014
@version	P12                
/*/
//------------------------------------------------------------------------------
Static Function TkC40PInd(cCodVend)
Local aRet := {}

ProcRegua(0)
AAdd(aRet,TkC40AGACH(cCodVend))
AAdd(aRet,TkC40AGSUS(cCodVend))
AAdd(aRet,TkC40AGSA1(cCodVend))

Return(aRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} Tk040Graf

Função que gera os componentes do gráfico.

@sample				Tk040Graf(oFWCFactoc, oFwChart, oPnlChart, oBrwEntid, cTpChart, aCbxResA,;
							 cCritSel, aCbxResB, aEntInfo, aCampos, oPnlSup, oTree)

@param				Exp         oFWCFactoc	- Instancia do grafico
								oFwChart	- Objeto grafico
								oPnlChart	- Panel para disposição do gráfico
								oBrwEntid	- Browse dos indicadores de conversao 
								cTpChart	- Tipo do gráfico selecionado
								aCbxResA	- Combo box tipo de gráfico
								cCritSel	- Opção do gráfico selecionado
								aCbxResB	- Combo box das opções de gráfico
								aEntInfo	- Array com o conteudo dos indicadores de conversao
								aCampos		- Array com os campos das entidades
								oPnlSup		- Panel superior da lista de registros
								oTree		- TreeView tempo de permanencia								

@return			Verdadeiro

@author			Aline Kokumai
@since				20/05/2013
@version			P12
/*/
//------------------------------------------------------------------------------
Static Function Tk040Graf(oFWCFactoc, oFwChart, oPnlChart, oBrwEntid, cTpChart, aCbxResA, cCritSel, aCbxResB, aEntInfo, aCampos, oPnlSup, oTree)

Local aArea		:= GetArea()
Local nX 			:= 0
Local cDescri		:= "" 
Local cNomEntid	:= ""
Local cAlias		:= ""
Local nTpChart  	:= AScan(aCbxResA,{|x| x == cTpChart }) //Recebe a posição do tipo de gráfico selecionado
Local nCritSel  	:= AScan(aCbxResB,{|x| x == cCritSel }) //Recebe a posição da opção do gráfico selecionado
Local nSerie		:= 0  
Local cEntidade	:= ""

	If oFwChart <> NIL
		FreeObj(oFwChart)
	Endif       

	If nTpChart == 1
		oFwChart := oFWCFactoc:getInstance( PIECHART )
	Else
		oFwChart := oFWCFactoc:getInstance( BARCHART )
	EndIf  

	If nCritSel == 1
		cDescri := STR0004 //"Total Cadastrado"
		nSerie := TOTAL_CADASTRADO 
	ElseIf nCritSel == 2      
		cDescri := STR0005 //"Total Não Qualificado"
		nSerie := TOTAL_NAO_QUALIFICADO
	ElseIf nCritSel == 3
		cDescri := STR0006 //"Total Qualificado"
		nSerie := TOTAL_QUALIFICADO 
	ElseIf nCritSel == 4             
		cDescri := STR0007 //"Taxa de Qualificação" 
		nSerie := TAXA_QUALIFICACAO  
	ElseIf nCritSel == 5             
		cDescri := STR0008 //"Tempo Médio de Qualificação"
		nSerie := NTEMPO_MEDIO_QUALIFICACAO
	Else
		cNomEntid := aEntInfo[oBrwEntid:At()][ENTIDADE]      
		cDescri := cNomEntid+" - " + STR0009 //"Qualificado x Não Qualificado" 
		nSerie := QUALIFICADO_X_NAO_QUALIFICADO 
	EndIf
	
	oFWChart:Init( oPnlChart )
	oFWChart:SetTitle(cDescri, CONTROL_ALIGN_CENTER )
	oFWChart:SetLegend( CONTROL_ALIGN_BOTTOM )
	oFWChart:SetMask( " *@* " )
	oFWChart:SetPicture( "" )
	
	If nCritSel <> 6
		For nX := 1 to Len(aEntInfo)
			cNomEntid := 	aEntInfo[nX][ENTIDADE]
			oFWChart:AddSerie(cNomEntid,aEntInfo[nX][nSerie] ) //Adiona as series do gráfico
		Next nX 
	Else
		oFWChart:AddSerie(STR0005,aEntInfo[oBrwEntid:At()][TOTAL_NAO_QUALIFICADO] ) //"Total Não Qualificado"
		oFWChart:AddSerie(STR0006,aEntInfo[oBrwEntid:At()][TOTAL_QUALIFICADO] )	 //"Total Qualificado"	
	EndIf	
	
	oFWChart:Build()	
	
	If nSerie  <> 9 // Qualificado X Não Qualificado	
		//Atualiza os componentes da tela de acordo com a serie do gráfico selecionado	
		oFWChart:SetSerieAction({|nSerie| Tk040Brw(oPnlSup,oBrwEntid,oTree,aEntInfo,aCampos,; 
											IIF(nSerie == 1,"ACH",IIF(nSerie == 2,"SUS","SA1")),;
											IIF(nSerie == 1,STR0022,IIF(nSerie == 2,STR0023,STR0024)))}) //suspects###prospects###clientes
	EndIf 		 
	RestArea(aArea)

Return( .T. )


//------------------------------------------------------------------------------
/*/{Protheus.doc} TkC40AGACH

Analise Gerencial da Conta: Retorna dados para popular a tabela de indicadores de
conversão dos Suspects.

@sample			TkC40AGACH(cCodVend)

@param			ExpC1   Codigo do Vendedor

@return			ExpA 	Array contendo as seguintes informacoes
							aAGACH[1] - Tabela
							aAGACH[2] - Entidade
							aAGACH[3] - Total de Suspects Cadastrados
							aAGACH[4] - Total de Suspects Nao Qualificados
							aAGACH[5] - Total de Suspects Qualificados
							aAGACH[6] - Taxa de Qualificacao
							aAGACH[7] - Tempo Medio de Qualificacao: em texto
							aAGACH[8] - Tempo Medio de Qualificacao: numérico em horas

@author			Aline Kokumai
@since				13/05/2013
@version			P12
/*/
//------------------------------------------------------------------------------
Static Function TkC40AGACH(cCodVend)

Local aAGACH			:= {}		//Array de retorno contendo os indicadores
Local nTotCadas			:= 0		//Total Suspect Cadastrado
Local nTotNQlf			:= 0		//Total Suspect Nao Qualificado
Local nTotQlf			:= 0		//Total Suspect Qualificado
Local nPorcQlf			:= 0		//Taxa de Qualificacao de Suspect
Local aColunas			:= {}		//Array auxiliar para guardar data e hora de cadastro e conversão
Local aDtCadConv		:= {}    	//Matriz auxiliar contendo data e hora de cadastro e conversão para calculo da média de qualificação
Local aMedia			:= {}		//Tempo Medio de Qualificacao
Local cAlias 			:= GetNextAlias() 
Local cFiltro			:= ""
Local cVend				:= ".T."  

Default cCodVend 		:= ""

#IFDEF TOP //TopConnect 
	
	// Filtro do SIGACRM
	If FindFunction("CRMXFilEnt")
		cFiltro := CRMXFilEnt("ACH", .T.)	
	EndIf
	
	//Total Suspect Cadastrado
	cQuery := "SELECT COUNT(*) TOTAL_SUSPECT_CADASTRADO "
	cQuery += "FROM "+RetSqlName("ACH")+" ACH "
	cQuery += "WHERE ACH.ACH_FILIAL = '"+xFilial("ACH")+"' AND "
	cQuery += "ACH.ACH_DTCAD BETWEEN '"+Dtos(MV_PAR01)+"' AND "
	cQuery += "'"+Dtos(MV_PAR02)+"' AND " 

	If Empty(cCodVend)
		If !Empty(cFiltro)
			cQuery += cFiltro+" AND "
		EndIf
		If MV_PAR07 == 1
			cQuery += "ACH.ACH_VEND BETWEEN '"+MV_PAR08+"' AND "
			cQuery += "'"+MV_PAR09+"' AND "
		EndIf
	Else 
		cQuery += "ACH.ACH_VEND = '"+cCodVend+"' AND "	
	EndIf
	
	cQuery += "ACH.D_E_L_E_T_ <> '*' "
	
	TkC40ExQry(cQuery,@cAlias)
	
	nTotCadas := (cAlias)->TOTAL_SUSPECT_CADASTRADO
	
	//Total Suspect Nao Qualificado
	cQuery := "SELECT COUNT(*) TOTAL_SUSPECT_NAO_QUALIFICADO "
	cQuery += "FROM "+RetSqlName("ACH")+" ACH "
	cQuery += "WHERE ACH.ACH_FILIAL = '"+xFilial("ACH")+"' AND "
	cQuery += "ACH.ACH_STATUS <> 6 AND "      
	cQuery += "ACH.ACH_DTCAD BETWEEN '"+Dtos(MV_PAR01)+"' AND "
	cQuery += "'"+Dtos(MV_PAR02)+"' AND " 
	
	If Empty(cCodVend)
		If !Empty(cFiltro)
			cQuery += cFiltro+" AND "
		EndIf
		If MV_PAR07 == 1
			cQuery += "ACH.ACH_VEND BETWEEN '"+MV_PAR08+"' AND "
			cQuery += "'"+MV_PAR09+"' AND "
		EndIf
	Else 
		cQuery += "ACH.ACH_VEND = '"+cCodVend+"' AND "	
	EndIf
	
	cQuery += "ACH.D_E_L_E_T_ <> '*' "
	
	TkC40ExQry(cQuery,@cAlias)
	
	nTotNQlf := (cAlias)->TOTAL_SUSPECT_NAO_QUALIFICADO
	
	//Total Suspect Qualificado
	cQuery := "SELECT COUNT(*) TOTAL_SUSPECT_QUALIFICADO "
	cQuery += "FROM "+RetSqlName("ACH")+" ACH "
	cQuery += "WHERE ACH.ACH_FILIAL = '"+xFilial("ACH")+"' AND "
	cQuery += "ACH.ACH_STATUS = 6 AND "   
	cQuery += "ACH.ACH_DTCAD BETWEEN '"+Dtos(MV_PAR01)+"' AND "
	cQuery += "'"+Dtos(MV_PAR02)+"' AND " 
	
	If Empty(cCodVend)  
		If !Empty(cFiltro)
			cQuery += cFiltro+" AND "
  		EndIf
		If MV_PAR07 == 1
			cQuery += "ACH.ACH_VEND BETWEEN '"+MV_PAR08+"' AND "
			cQuery += "'"+MV_PAR09+"' AND "
		EndIf
	Else 
		cQuery += "ACH.ACH_VEND = '"+cCodVend+"' AND "	
	EndIf
	
	cQuery += "ACH.D_E_L_E_T_<> '*' "
	
	TkC40ExQry(cQuery,@cAlias)
	
	nTotQlf := (cAlias)->TOTAL_SUSPECT_QUALIFICADO
	
	//Taxa de Qualificacao
	nPorcQlf = Round((nTotQlf/nTotCadas)*100,2)
	
	//Tempo Médio de Qualificação
	cQuery := "SELECT ACH.ACH_DTCAD, ACH.ACH_HRCAD, ACH.ACH_DTCONV, ACH.ACH_HRCONV "
	cQuery += "FROM "+RetSqlName("ACH")+" ACH "
	cQuery += "WHERE ACH.ACH_FILIAL='"+xFilial("ACH")+"' AND "
	cQuery += "ACH.ACH_STATUS = 6 AND " 
	cQuery += "ACH.ACH_DTCAD <> ' ' AND "
	cQuery += "ACH.ACH_DTCAD BETWEEN '"+Dtos(MV_PAR01)+"' AND "
	cQuery += "'"+Dtos(MV_PAR02)+"' AND " 
	cQuery += "ACH.ACH_DTCONV <> ' ' AND "

	If Empty(cCodVend)
		If !Empty(cFiltro)
			cQuery += cFiltro+" AND "
		EndIf
		If MV_PAR07 == 1
			cQuery += "ACH.ACH_VEND BETWEEN '"+MV_PAR08+"' AND "
			cQuery += "'"+MV_PAR09+"' AND "
		EndIf
	Else 
		cQuery += "ACH.ACH_VEND = '"+cCodVend+"' AND "	
	EndIf

	cQuery += "ACH.D_E_L_E_T_ <> '*' "
	
	TkC40ExQry(cQuery,@cAlias,ACH->(DbStruct()))
	
	While (cAlias)->(!Eof())
		AAdd(aColunas,(cAlias)->ACH_DTCAD)
		AAdd(aColunas,IIF(Empty((cAlias)->ACH_HRCAD) .OR. (cAlias)->ACH_HRCAD==Nil,"23:59",(cAlias)->ACH_HRCAD))
		AAdd(aColunas,(cAlias)->ACH_DTCONV)
		AAdd(aColunas,IIF(Empty((cAlias)->ACH_HRCONV) .OR. (cAlias)->ACH_HRCONV==Nil,"23:59",(cAlias)->ACH_HRCONV))
		AAdd(aDtCadConv,aColunas)
		aColunas := {}
		(cAlias)->(DbSkip())
	EndDo
	
	//Calcula Tempo Medio de Qualificacao
	aMedia := TkC40Media(aDtCadConv)
	
	aAGACH := { "ACH", STR0022, nTotCadas, nTotNQlf, nTotQlf, nPorcQlf, aMedia[1],aMedia[2]  } //"ACH - Suspects"
	
	//Encerra area temporaria
	IIF(Select(cAlias)>0,(cAlias)->(DbCloseArea()),Nil)

#ELSE //DBF

	DbSelectArea("ACH")
	DbSetOrder(1)
	
	If Empty(cCodVend)  
		If nModulo == 73 .AND. FindFunction("CRMXFilEnt")
			cFiltro := CRMXFilEnt("ACH",.F.)
   		EndIf          
		If Empty(cFiltro) 
			cFiltro := ".T."
		EndIf
		If MV_PAR07 == 1
			cVend := " ACH->ACH_VEND >= '"+MV_PAR08+"' .AND. ACH->ACH_VEND <= '"+MV_PAR09+"' "
		EndIf
	Else
		cFiltro := ".T."
		cVend   := "ACH.ACH_VEND == "+cCodVend
	EndIf
	
	//Total Suspect Cadastrado
	If DbSeek(xFilial("ACH"))
		While ACH->(!Eof() .AND. ACH->ACH_FILIAL == xFilial("ACH"))
			
			If ACH->ACH_DTCAD >= MV_PAR01 .AND. ACH->ACH_DTCAD <= MV_PAR02 .AND. &(cFiltro) .AND. &(cVend)
		   		nTotCadas++   		
		   	EndIf  
		   		
			ACH->(DbSkip())
		End
	EndIf
	
	//Total Suspect Nao Qualificado
	If DbSeek(xFilial("ACH"))
		While ACH->(!Eof() .AND. ACH->ACH_FILIAL == xFilial("ACH"))
            If ( ACH->ACH_DTCAD >= MV_PAR01 .AND. ACH->ACH_DTCAD <= MV_PAR02 ) .AND. ACH->ACH_STATUS <> "6" .AND. &(cFiltro) .AND. &(cVend)
				nTotNQlf++				
			EndIf
			ACH->(DbSkip())
		End
	EndIf
	
	//Total Suspect Qualificado
	If DbSeek(xFilial("ACH"))
		While ACH->(!Eof() .AND. ACH->ACH_FILIAL == xFilial("ACH"))
            If ( ACH->ACH_DTCAD >= MV_PAR01 .AND. ACH->ACH_DTCAD <= MV_PAR02 ) .AND. ACH->ACH_STATUS == "6" .AND. &(cFiltro) .AND. &(cVend)
				nTotQlf++
			EndIf
			ACH->(DbSkip())
		End
	EndIf
	
	//Taxa de Qualificacao
	nPorcQlf = Round((nTotQlf/nTotCadas)*100,2)
	
	//Tempo Médio de Qualificação
	If DbSeek(xFilial("ACH"))
		While ACH->(!Eof() .AND. ACH->ACH_FILIAL == xFilial("ACH")) 
			
			If !Empty(ACH->ACH_DTCAD) .AND. !Empty(ACH->ACH_DTCONV) .AND. ( ACH->ACH_DTCAD >= MV_PAR01 .AND. ACH->ACH_DTCAD <= MV_PAR02 ) .AND. &(cFiltro) .AND. &(cVend)
				AAdd(aColunas,ACH->ACH_DTCAD)
				AAdd(aColunas,IIF(Empty(ACH->ACH_HRCAD) .OR. ACH->ACH_HRCAD=="","23:59",ACH->ACH_HRCAD))
				AAdd(aColunas,ACH->ACH_DTCONV)
				AAdd(aColunas,IIF(Empty(ACH->ACH_HRCONV) .OR. ACH->ACH_HRCONV=="","23:59",ACH->ACH_HRCONV))
				AAdd(aDtCadConv,aColunas)
				aColunas := {}		
			EndIf
			
			ACH->(DbSkip())
			
		EndDo
	EndIf
	
	//Calcula Tempo Medio de Qualificacao
	aMedia := TkC40Media(aDtCadConv)
	
	aAGACH := { "ACH", STR0022, nTotCadas, nTotNQlf, nTotQlf, nPorcQlf, aMedia[1],aMedia[2]  } //"ACH - Suspects"
	
	//Encerra area temporaria
	IIF(Select(cAlias)>0,(cAlias)->(DbCloseArea()),Nil)
	
#ENDIF

Return( aAGACH )

//------------------------------------------------------------------------------
/*/{Protheus.doc} TkC40AGSUS

Analise Gerencial da Conta: Retorna dados para popular a tabela de indicadores de
conversão dos Prospects.

@sample			TkC40AGSUS(cCodVend)

@param			ExpC1 Codigo do Vendedor

@return			ExpA Array contendo as seguintes informações
							aAGSUS[1] - Tabela
							aAGSUS[2] - Entidade
							aAGSUS[3] - Total de Prospects Cadastrados
							aAGSUS[4] - Total de Prospects Nao Qualificados
							aAGSUS[5] - Total de Prospects Qualificados
							aAGSUS[6] - Taxa de Qualificacao
							aAGACH[7] - Tempo Medio de Qualificacao: em texto
							aAGACH[8] - Tempo Medio de Qualificacao: numérico em horas

@author			Aline Kokumai
@since				13/05/2013
@version			P12
/*/
//------------------------------------------------------------------------------
Static Function TkC40AGSUS(cCodVend)
	
Local aAGSUS		:= {}		//Array de retorno contendo os indicadores
Local nTotCadas		:= 0		//Total Prospect Cadastrado
Local nTotNQlf		:= 0		//Total Prospect Nao Qualificado
Local nTotQlf		:= 0		//Total Prospect Qualificado
Local nPorcQlf		:= 0		//Taxa de Qualificacao de Prospect
Local aColunas		:= {}		//Array auxiliar para guardar data e hora de cadastro e conversão
Local aDtCadConv	:= {}		//Matriz auxiliar contendo data e hora de cadastro e conversão para calculo da média de qualificação
Local aMedia		:= {}		//Tempo Medio de Qualificacao
Local cAlias		:= GetNextAlias()
Local cVend			:= ".T."
Local cFiltro      	:= ""  

Default cCodVend 	:= "" 

#IFDEF TOP //TopConnect
    
    // Filtro do SIGACRM
	If FindFunction("CRMXFilEnt")
		cFiltro := CRMXFilEnt("SUS",.T.)	
	EndIf                            

	//Total Prospect Cadastrado
	cQuery := "SELECT COUNT(*) TOTAL_PROSPECT_CADASTRADO "
	cQuery += "FROM "+RetSqlName("SUS")+" SUS "
	cQuery += "WHERE SUS.US_FILIAL = '"+xFilial("SUS")+"' AND "
	cQuery += "SUS.US_DTCAD BETWEEN '"+Dtos(MV_PAR03)+"' AND "
	cQuery += "'"+Dtos(MV_PAR04)+"' AND " 
		
	If Empty(cCodVend)
		If !Empty(cFiltro)
			cQuery += cFiltro+" AND "
		EndIf
		If MV_PAR07 == 1
			cQuery += "SUS.US_VEND BETWEEN '"+MV_PAR08+"' AND "
			cQuery += "'"+MV_PAR09+"' AND "
		EndIf
	Else 
		cQuery += "SUS.US_VEND = '"+cCodVend+"' AND "	
	EndIf

	cQuery += "SUS.D_E_L_E_T_ <> '*' "
	
	TkC40ExQry(cQuery,@cAlias)
	
	nTotCadas := (cAlias)->TOTAL_PROSPECT_CADASTRADO
	
	//Total Prospect Nao Qualificado
	cQuery := "SELECT COUNT(*) TOTAL_PROSPECT_NAO_QUALIFICADO "
	cQuery += "FROM "+RetSqlName("SUS")+" SUS "
	cQuery += "WHERE SUS.US_FILIAL = '"+xFilial("SUS")+"' AND "
	cQuery += "SUS.US_STATUS <> 6 AND "
	cQuery += "SUS.US_DTCAD BETWEEN '"+Dtos(MV_PAR03)+"' AND "
	cQuery += "'"+Dtos(MV_PAR04)+"' AND " 
	
	If Empty(cCodVend)
		If !Empty(cFiltro)
			cQuery += cFiltro+" AND "
		EndIf
		If MV_PAR07 == 1
			cQuery += "SUS.US_VEND BETWEEN '"+MV_PAR08+"' AND "
			cQuery += "'"+MV_PAR09+"' AND "
		EndIf
	Else 
		cQuery += "SUS.US_VEND = '"+cCodVend+"' AND "	
	EndIf

	cQuery += "SUS.D_E_L_E_T_ <> '*' "                           
	
	TkC40ExQry(cQuery,@cAlias)
	
	nTotNQlf := (cAlias)->TOTAL_PROSPECT_NAO_QUALIFICADO
	
	//Total Prospect Qualificado
	cQuery := "SELECT COUNT(*) TOTAL_PROSPECT_QUALIFICADO "
	cQuery += "FROM "+RetSqlName("SUS")+" SUS "
	cQuery += "WHERE SUS.US_FILIAL='"+xFilial("SUS")+"' AND "
	cQuery += "SUS.US_STATUS = 6 AND "  
	cQuery += "SUS.US_DTCAD BETWEEN '"+Dtos(MV_PAR03)+"' AND "
	cQuery += "'"+Dtos(MV_PAR04)+"' AND " 
	
	If Empty(cCodVend)
		If !Empty(cFiltro)
			cQuery += cFiltro+" AND "
		EndIf
		If MV_PAR07 == 1
			cQuery += "SUS.US_VEND BETWEEN '"+MV_PAR08+"' AND "
			cQuery += "'"+MV_PAR09+"' AND "
		EndIf
	Else 
		cQuery += "SUS.US_VEND = '"+cCodVend+"' AND "	
	EndIf
		
	cQuery += "SUS.D_E_L_E_T_ <> '*' "
	
	TkC40ExQry(cQuery,@cAlias)
	
	nTotQlf := (cAlias)->TOTAL_PROSPECT_QUALIFICADO
	
	//Taxa de Qualificacao
	nPorcQlf = Round((nTotQlf/nTotCadas)*100,2)
	
	//Tempo Médio de Qualificação
	cQuery := "SELECT SUS.US_DTCAD, SUS.US_HRCAD, SUS.US_DTCONV, SUS.US_HRCONV "
	cQuery += "FROM "+RetSqlName("SUS")+" SUS "
	cQuery += "WHERE SUS.US_FILIAL = '"+xFilial("SUS")+"' AND "
	cQuery += "SUS.US_STATUS = 6 AND "   
	cQuery += "SUS.US_DTCAD <> ' ' AND " 
	cQuery += "SUS.US_DTCAD BETWEEN '"+Dtos(MV_PAR03)+"' AND "
	cQuery += "'"+Dtos(MV_PAR04)+"' AND " 
	cQuery += "SUS.US_DTCONV <> ' ' AND "
	
	If Empty(cCodVend)
		If !Empty(cFiltro)
			cQuery += cFiltro+" AND "
		EndIf
		If MV_PAR07 == 1
			cQuery += "SUS.US_VEND BETWEEN '"+MV_PAR08+"' AND "
			cQuery += "'"+MV_PAR09+"' AND "
		EndIf
	Else 
		cQuery += "SUS.US_VEND = '"+cCodVend+"' AND "	
	EndIf
		
	cQuery += "SUS.D_E_L_E_T_<> '*' "

	
	TkC40ExQry(cQuery,@cAlias,SUS->(DbStruct()))
	
	While (cAlias)->(!Eof())
		AAdd(aColunas,(cAlias)->US_DTCAD)
		AAdd(aColunas,IIF(Empty((cAlias)->US_HRCAD) .OR. (cAlias)->US_HRCAD==Nil,"23:59",(cAlias)->US_HRCAD))
		AAdd(aColunas,(cAlias)->US_DTCONV)
		AAdd(aColunas,IIF(Empty((cAlias)->US_HRCONV) .OR. (cAlias)->US_HRCONV==Nil,"23:59",(cAlias)->US_HRCONV))
		AAdd(aDtCadConv,aColunas)
		aColunas := {}
		DbSkip()
	EndDo
	
	//Calcula Tempo Medio de Qualificacao
	aMedia := TkC40Media(aDtCadConv)
	
	aAGSUS := { "SUS", STR0023, nTotCadas, nTotNQlf, nTotQlf, nPorcQlf, aMedia[1], aMedia[2]  } //"SUS - Prospects"
	
	//Encerra area temporaria
	IIF(Select(cAlias)>0,(cAlias)->(DbCloseArea()),Nil)

#ELSE //DBF

	DbSelectArea("SUS")
	DbSetOrder(1)
		
	If Empty(cCodVend)
		If nModulo == 73 .AND. FindFunction("CRMXFilEnt")
			cFiltro := CRMXFilEnt("SUS",.F.)
			If Empty(cFiltro) 
				cFiltro := ".T."
			EndIf
		EndIf             
		If MV_PAR07 == 1
			cVend := " SUS->US_VEND >= '"+MV_PAR08+"' .AND. SUS->US_VEND <= '"+MV_PAR09+"'"
		EndIf
	Else
		cFiltro := ".T."
		cVend   := "SUS.US_VEND == "+cCodVend
	EndIf
	 
	//Total Suspect Cadastrado
	If DbSeek(xFilial("SUS"))
		While SUS->(!Eof() .AND. SUS->US_FILIAL == xFilial("SUS"))
			If ( SUS->US_DTCAD >= MV_PAR03 .AND. SUS->US_DTCAD <= MV_PAR04 ) .AND. &(cFiltro) .AND. &(cVend)
		  		nTotCadas++
		  	EndIf	
			SUS->(DbSkip())
		End
	EndIf
	
	//Total Suspect Nao Qualificado
	If DbSeek(xFilial("SUS"))
		While SUS->(!Eof() .AND. SUS->US_FILIAL == xFilial("SUS"))
            If ( SUS->US_DTCAD >= MV_PAR03 .AND. SUS->US_DTCAD <= MV_PAR04 ) .AND. SUS->US_STATUS <> "6" .AND. &(cFiltro) .AND. &(cVend)
           		nTotNQlf++
			EndIf
			SUS->(DbSkip())
		End
	EndIf
	
	//Total Suspect Qualificado
	If DbSeek(xFilial("SUS"))
		While SUS->(!Eof() .AND. SUS->US_FILIAL == xFilial("SUS"))
            If ( SUS->US_DTCAD >= MV_PAR03 .AND. SUS->US_DTCAD <= MV_PAR04 ) .AND. SUS->US_STATUS == "6" .AND. &(cFiltro) .AND. &(cVend)
            	nTotQlf++
			EndIf
			SUS->(DbSkip())
		End
	EndIf
	
	//Taxa de Qualificacao
	nPorcQlf = Round((nTotQlf/nTotCadas)*100,2)
	
	//Tempo Médio de Qualificação
	If DbSeek(xFilial("SUS"))
		While SUS->(!Eof() .AND. SUS->US_FILIAL == xFilial("SUS")) 
			
			If &(cFiltro) .AND. &(cVend)
					If !Empty(SUS->US_DTCAD) .AND. !Empty(SUS->US_DTCONV) .AND. ( SUS->US_DTCAD >= MV_PAR03 .AND. SUS->US_DTCAD <= MV_PAR04 )
					AAdd(aColunas,SUS->US_DTCAD)
					AAdd(aColunas,IIF(Empty(SUS->US_HRCAD) .OR. SUS->US_HRCAD=="","23:59",SUS->US_HRCAD))
					AAdd(aColunas,SUS->US_DTCONV)
					AAdd(aColunas,IIF(Empty(SUS->US_HRCONV) .OR. SUS->US_HRCONV=="","23:59",SUS->US_HRCONV))
					AAdd(aDtCadConv,aColunas)
					aColunas := {}
				EndIf
			EndIf
			
			SUS->(DbSkip())
				
		EndDo
	EndIf
	
	//Calcula Tempo Medio de Qualificacao
	aMedia := TkC40Media(aDtCadConv)
	
	aAGSUS := { "SUS", STR0023, nTotCadas, nTotNQlf, nTotQlf, nPorcQlf, aMedia[1],aMedia[2]  } //"SUS - Prospects"
	
	//Encerra area temporaria
	IIF(Select(cAlias)>0,(cAlias)->(DbCloseArea()),Nil)
	
#ENDIF

Return( aAGSUS )

//------------------------------------------------------------------------------
/*/{Protheus.doc} TkC40AGSA1

Analise Gerencial da Conta: Retorna dados para popular a tabela de indicadores de
conversão dos Clientes.

@sample			TkC40AGSA1(cCodVend)

@param			ExpC1 Codigo do Vendedor

@return			ExpA Array contendo as seguintes informacoes
							aAGSA1[1] - Tabela
							aAGSA1[2] - Entidade
							aAGSA1[3] - Total de Clientes Cadastrados
							aAGSA1[4] - Total de Clientes Nao Qualificados
							aAGSA1[5] - Total de Clientes Qualificados
							aAGSA1[6] - Taxa de Qualificacao
							aAGACH[7] - Tempo Medio de Qualificacao: em texto
							aAGACH[8] - Tempo Medio de Qualificacao: numérico em horas

@author			Aline Kokumai
@since				13/05/2013
@version			P12
/*/
//------------------------------------------------------------------------------
Static Function TkC40AGSA1(cCodVend)

Local aAGSA1		:= {}
Local nTotCadas		:= 0
Local nTotNQlf		:= 0
Local nTotQlf		:= 0
Local nPorcQlf		:= 0
Local cAlias		:= GetNextAlias()
Local cVend			:= ".T."
Local cFiltro     	:= "" 

Default cCodVend 	:= ""

#IFDEF TOP //TopConnect
    
	// Filtro do SIGACRM
	If FindFunction("CRMXFilEnt")
		cFiltro := CRMXFilEnt("SA1",.T.)	
	EndIf
		
	//Total Cliente Cadastrado
	cQuery := "SELECT COUNT(*) TOTAL_CLIENTE_CADASTRADO "
	cQuery += "FROM "+RetSqlName("SA1")+" SA1 "
	cQuery += "WHERE SA1.A1_FILIAL = '"+xFilial("SA1")+"' AND "  
	cQuery += "SA1.A1_DTCAD BETWEEN '"+Dtos(MV_PAR05)+"' AND "
	cQuery += "'"+Dtos(MV_PAR06)+"' AND " 
		
	If Empty(cCodVend) 
		If !Empty(cFiltro)
			cQuery += cFiltro+" AND "
		EndIf
		If MV_PAR07 == 1
			cQuery += "SA1.A1_VEND BETWEEN '"+MV_PAR08+"' AND "
			cQuery += "'"+MV_PAR09+"' AND "
		EndIf
	Else 
		cQuery += "SA1.A1_VEND = '"+cCodVend+"' AND "	
	EndIf
	
	cQuery += "SA1.D_E_L_E_T_ <> '*' "
	
	TkC40ExQry(cQuery,@cAlias)
	
	nTotCadas := (cAlias)->TOTAL_CLIENTE_CADASTRADO
	nTotQlf	  := nTotCadas
	aAGSA1 := { "SA1", STR0024, nTotCadas, nTotNQlf, nTotQlf, nPorcQlf, "",0  } //"SA1 - Clientes"
	
	//Encerra area temporaria
	IIF(Select(cAlias)>0,(cAlias)->(DbCloseArea()),Nil)

#ELSE //DBF

	DbSelectArea("SA1")
	DbSetOrder(1)
		
	If Empty(cCodVend) 
		If nModulo == 73 .AND. FindFunction("CRMXFilEnt")
	   		cFiltro := CRMXFilEnt("SA1",.F.)
		EndIf
		If Empty(cFiltro) 
	   		cFiltro := ".T."
   		EndIf 
		If MV_PAR07 == 1
			cVend := " SA1->A1_VEND >= '"+MV_PAR08+"' .AND. SA1->A1_VEND <= '"+MV_PAR09+"' "
		EndIf
	Else 
		cFiltro := ".T."
		cVend   := "SA1.A1_VEND == "+cCodVend
	EndIf
	 
	//Total Cliente Cadastrado
	If DbSeek(xFilial("SA1"))
	
		While SA1->(!Eof() .AND. SA1->A1_FILIAL == xFilial("SA1"))
			If	&(cFiltro) .AND. &(cVend)
				If ( SA1->A1_DTCAD >= MV_PAR05 .AND. SA1->A1_DTCAD <= MV_PAR06 )	
					nTotCadas++
			   	EndIf	
			EndIf
			SA1->(DbSkip())
		End
		
	EndIf
	
	nTotQlf	  := nTotCadas
	aAGSA1 := { "SA1", STR0024, nTotCadas, nTotNQlf, nTotQlf, nPorcQlf, "",0  } //"SA1 - Clientes"
	
	//Encerra area temporaria
	IIF(Select(cAlias)>0,(cAlias)->(DbCloseArea()),Nil)
	
#ENDIF	
	
Return( aAGSA1 )

//------------------------------------------------------------------------------
/*/{Protheus.doc} TkC40ExQry

Executa a query passada como parametro.

@sample			TkC40ExQry(cQuery,cAlias,aStruct)

@param			ExpC Query ANSI
ExpC Alias @Referencia

@return		ExpL Verdadeiro.

@author		Aline Kokumai
@since			13/05/2013
@version		P12
/*/                                                              
//------------------------------------------------------------------------------
Static Function TkC40ExQry(cQuery,cAlias,aStruct)

Local nX := 0

Default aStruct := {}

	IIF(Select(cAlias)>0,(cAlias)->(DbCloseArea()),Nil)
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.)

	For nX := 1 To Len(aStruct)
		If ( aStruct[nX][2]<>"C" ) //AStruct devolve as colunas do mesmo tipo que é no banco
			TcSetField(cAlias,aStruct[nX][1],aStruct[nX][2],aStruct[nX][3],aStruct[nX][4])
		EndIf
	Next nX

Return( .T. )
                                                  

//------------------------------------------------------------------------------
/*/{Protheus.doc} TkC40Media

Calculo tempo médio de duração para qualificação da entidade

@sample		TkC40AGACH(aPeriodo)

@param		aPeriodo - Array com os dados da data e hora de cadastro e data e hora da conversão
						aPeriodo[1] - Data de Cadastro
						aPeriodo[2] - Hora de Cadastro
						aPeriodo[3] - Data da Conversão
						aPeriodo[4] - Hora da Conversão

@return	Array com o período de duração média
						aRetorno[1] - Texto da Duração Média
						aRetorno[2] - Duração Média em Horas (numérico)

@author             Aline Kokumai
@since              13/05/2013
@version            P12
/*/
//------------------------------------------------------------------------------
Function TkC40Media(aDtCadConv)

Local nTempo	 := 0		//duracao total em horas
Local nDias	 := 0		//duracao total em dias
Local nAnos	 := 0		//duracao total em anos
Local cHoras	 := ""		//duracao restante em horas
Local cDurMed	 := "" 		//media do período de duração
Local nCont	 := 0		//contador auxiliar
Local nMedia 	 := 0 		//Media de duracao numerica 
Local aRetorno := {} 		//Retorno da duracao 

	For nCont := 1 to Len(aDtCadConv)
		nTempo += SubtHoras(aDtCadConv[nCont,1],aDtCadConv[nCont,2],aDtCadConv[nCont,3],aDtCadConv[nCont,4])
	Next

	nTempo := (Abs(nTempo))/Len(aDtCadConv) //Calcula a media em horas
	nMedia := nTempo

	While nTempo >= 24  //Tranforma horas em dias
		nTempo := nTempo - 24
		nDias += 1
	EndDo

	cHoras := IntToHora( Abs(nTempo) ) //Recebe as horas que sobraram da duracao

	If nDias >= 365 //Verifica se o numero de dias é maior ou igual a 1 ano
		
		While nDias >= 365 //Calcula o numero de anos
			nDias :=  nDias - 365
			nAnos += 1
		EndDo
	EndIf
	
	// Monta o texto da duração com anos, dias, horas e minutos
	If nAnos <> 0
		cDurMed := cValToChar(nAnos) + " " + STR0025 + " " //"Anos"
	EndIf
	If nDias <> 0
		cDurMed += cValToChar(nDias) + " " + STR0026 + " " //"Dias"
	EndIf
	If substr(cHoras,1,2) <> "00"
		cDurMed += substr(cHoras,1,2) + " " + STR0027 + " " // "Horas"
	EndIf
	If substr(cHoras,4,2) <> "00"
		cDurMed += substr(cHoras,4,2) + " " + STR0028 + " " // "Minutos"
	EndIf
	
	aRetorno := { cDurMed,nMedia }

Return (aRetorno)


//------------------------------------------------------------------------------
/*/{Protheus.doc} TkC40GetCt

Analise Gerencial da Conta: Retorna dados para popular o tree view da evolução da conta.

@sample			TkC40GetCt(cEntidade,cChave)

@param			cEntidade 	Nome da entidade/tabela (SA1, SUS, ACH)
				cChave		Chave do registro (Filial+Codigo+Loja)

@return    	Matriz com as seguintes informações:
				aRetorno[1][1]-> ACH (Suspect)
				aRetorno[2][1]-> SUS (Prospect)
				aRetorno[3][1]-> SA1 (Cliente)
				aRetorno[x][2]-> .T. se existir a entidade ou .F. se não existir a entidade
				aRetorno[x][3]-> DATA DE CADASTRO
				aRetorno[x][4]-> DATA DE CADASTRO
				aRetorno[x][5]-> HORA DE CADASTRO
				aRetorno[x][6]-> DATA DE CONVERSÃO
				aRetorno[x][7]-> HORA DE CONVERSÃO
				aRetorno[x][8]-> TEMPO DE PERMANENCIA
				
@author 			Aline Kokumai
@since				15/05/2013
@version			P12
/*/
//------------------------------------------------------------------------------
Function TkC40GetCt(cEntidade,cChave)
 
//Matriz de retorno
Local aRetorno   := { {STR0031,.T.," "," "," "," "," "," " },; //Suspect
						{STR0032,.T.," "," "," "," "," "," " },; //Prospect
						{STR0033,.T.," "," "," "," "," "," " } } //Cliente

Default cEntidade := ""
Default cChave  	:= ""


	Do Case
		
		Case cEntidade == "ACH"
			DbSelectArea("ACH")
			DbSetOrder(1)
			If (DbSeek(cChave)) //Verifica se existe o suspect
				//Preenche arra de retorno com dados do Suspect
				aRetorno[1,3] := ACH->ACH_RAZAO
				aRetorno[1,4] := ACH->ACH_DTCAD
				aRetorno[1,5] := ACH->ACH_HRCAD
				aRetorno[1,6] := ACH->ACH_DTCONV
				aRetorno[1,7] := ACH->ACH_HRCONV
				aRetorno[1,8] := TKCalcPer(ACH->ACH_DTCAD,ACH->ACH_HRCAD,ACH->ACH_DTCONV,ACH->ACH_HRCONV)
				
				DbSelectArea("SUS")
				If	(DbSeek(xFilial("SUS")+ACH->ACH_CODPRO+ACH->ACH_LOJPRO)) //Verifica se existe o prospect
					//Preenche arra de retorno com dados do Prospec
					aRetorno[2,3] := SUS->US_NOME
					aRetorno[2,4] := SUS->US_DTCAD
					aRetorno[2,5] := SUS->US_HRCAD
					aRetorno[2,6] := SUS->US_DTCONV
					aRetorno[2,7] := SUS->US_HRCONV
					aRetorno[2,8] := TKCalcPer(SUS->US_DTCAD,SUS->US_HRCAD,SUS->US_DTCONV,SUS->US_HRCONV)
					
					DbSelectArea("SA1")
					
					If (DbSeek(xFilial("SA1")+SUS->US_CODCLI+SUS->US_LOJACLI)) //Verifica se existe o cliente
						//Preenche arra de retorno com dados do Cliente
						aRetorno[3,3] := SA1->A1_NOME
						aRetorno[3,4] := SA1->A1_DTCAD
						aRetorno[3,5] := SA1->A1_HRCAD
						aRetorno[3,6] := DDATABASE
						aRetorno[3,7] := Time()
						aRetorno[3,8] := TKCalcPer(SA1->A1_DTCAD,SA1->A1_HRCAD,DDATABASE,Time())
					Else
						aRetorno[3,2] := .F.
					EndIf
				Else
					aRetorno[2,2] := .F.
					aRetorno[3,2] := .F.
				EndIf
			Else
				aRetorno[1,2] := .F.
				aRetorno[2,2] := .F.
				aRetorno[3,2] := .F.
			EndIf
			
		Case cEntidade == "SUS"
			
			DbSelectArea("SUS")
			DbSetOrder(1)
			If (DbSeek(cChave)) //Verifica se existe o prospect
				//Preenche arra de retorno com dados do Prospect
				aRetorno[2,3] := SUS->US_NOME
				aRetorno[2,4] := SUS->US_DTCAD
				aRetorno[2,5] := SUS->US_HRCAD
				aRetorno[2,6] := SUS->US_DTCONV
				aRetorno[2,7] := SUS->US_HRCONV
				aRetorno[2,8] := TKCalcPer(SUS->US_DTCAD,SUS->US_HRCAD,SUS->US_DTCONV,SUS->US_HRCONV)
				
				DbSelectArea("ACH")
				DbSetOrder(4)
				If	(DbSeek(xFilial("ACH")+SUS->US_COD+SUS->US_LOJA)) //Verifica se existe o suspect
					//Preenche arra de retorno com dados do Suspect	
					aRetorno[1,3] := ACH->ACH_RAZAO
					aRetorno[1,4] := ACH->ACH_DTCAD
					aRetorno[1,5] := ACH->ACH_HRCAD
					aRetorno[1,6] := ACH->ACH_DTCONV
					aRetorno[1,7] := ACH->ACH_HRCONV
					aRetorno[1,8] := TKCalcPer(ACH->ACH_DTCAD,ACH->ACH_HRCAD,ACH->ACH_DTCONV,ACH->ACH_HRCONV)
				Else
					aRetorno[1,2] := .F.
				EndIf
				
				DbSelectArea("SA1")
				DbSetOrder(1)
				If (DbSeek(xFilial("SA1")+SUS->US_CODCLI+SUS->US_LOJACLI)) //Verifica se existe o cliente
					//Preenche arra de retorno com dados do Cliente
					aRetorno[3,3] := SA1->A1_NOME
					aRetorno[3,4] := SA1->A1_DTCAD
					aRetorno[3,5] := SA1->A1_HRCAD
					aRetorno[3,6] := DDATABASE
					aRetorno[3,7] := Time()
					aRetorno[3,8] := TKCalcPer(SA1->A1_DTCAD,SA1->A1_HRCAD,DDATABASE,Time())
				Else
					aRetorno[3,2] := .F.
				EndIf
			Else
				aRetorno[1,2] := .F.
				aRetorno[2,2] := .F.
				aRetorno[3,2] := .F.
			EndIf
			
		Case cEntidade == "SA1"
			
			DbSelectArea("SA1")
			DbSetOrder(1)
			If (DbSeek(cChave)) //Verifica se existe o cliente
				//Preenche arra de retorno com dados do Cliente
				aRetorno[3,3] := SA1->A1_NOME
				aRetorno[3,4] := SA1->A1_DTCAD
				aRetorno[3,5] := SA1->A1_HRCAD
				aRetorno[3,6] := DDATABASE
				aRetorno[3,7] := Time()
				aRetorno[3,8] := TKCalcPer(SA1->A1_DTCAD,SA1->A1_HRCAD,DDATABASE,Time())
				
				DbSelectArea("SUS")
				DbSetOrder(5)
				If	(DbSeek(xFilial("SUS")+SA1->A1_COD+SA1->A1_LOJA)) //Verifica se existe o prospect
					//Preenche arra de retorno com dados do Prospect
					aRetorno[2,3] := SUS->US_NOME
					aRetorno[2,4] := SUS->US_DTCAD
					aRetorno[2,5] := SUS->US_HRCAD
					aRetorno[2,6] := SUS->US_DTCONV
					aRetorno[2,7] := SUS->US_HRCONV
					aRetorno[2,8] := TKCalcPer(SUS->US_DTCAD,SUS->US_HRCAD,SUS->US_DTCONV,SUS->US_HRCONV)
					
					DbSelectArea("ACH")
					DbSetOrder(4)
					If (DbSeek(xFilial("ACH")+SUS->US_COD+SUS->US_LOJA)) //Verifica se existe o suspect
						//Preenche arra de retorno com dados do Suspect
						aRetorno[1,3] := ACH->ACH_RAZAO
						aRetorno[1,4] := ACH->ACH_DTCAD
						aRetorno[1,5] := ACH->ACH_HRCAD
						aRetorno[1,6] := ACH->ACH_DTCONV
						aRetorno[1,7] := ACH->ACH_HRCONV
						aRetorno[1,8] := TKCalcPer(ACH->ACH_DTCAD,ACH->ACH_HRCAD,ACH->ACH_DTCONV,ACH->ACH_HRCONV)
					Else
						aRetorno[1,2] := .F.
					EndIf
				Else
					aRetorno[2,2] := .F.
					aRetorno[1,2] := .F.
				EndIf
			Else
				aRetorno[3,2] := .F.
				aRetorno[2,2] := .F.
				aRetorno[1,2] := .F.
			EndIf
			
	EndCase

Return (aRetorno)


//------------------------------------------------------------------------------
/*/{Protheus.doc} TkC40PrcPm

Calcula o percentual de permanecia da conta em cada entidade.

@sample			TkC40PrcPm(dDtIniAch,cHrIniAch,dDtFimAch,cHrFimAch,dDtIniSus,cHrIniSus,dDtFimSus,cHrFimSus)

@param			dDtIniAch 	Data de Início do Suspect
							dDtIniAch   Data de Cadastro do Suspect
							cHrIniAch	Hora de Cadastro do Suspect
							dDtFimAch	Data de Conversão do Suspect
							cHrFimAch   Hora de Conversão do Suspect
							dDtIniSus 	Data de Cadastro do Prospect
							cHrIniSus	Hora de Cadastro do Prospect
							dDtFimSus	Data de Conversão do Prospect
							cHrFimSus   Hora de Conversão do Prospect

@return    	Tempo de permanencia da conta (em porcentagem) em cada entidade
							posicao[1]-> porcentagem da permanencia do suspect
							posicao[2]-> porcentagem da permanencia do prospect

@author 		Aline Kokumai
@since			15/05/2013
@version		P12
/*/
//------------------------------------------------------------------------------
Function TkC40PrcPm(dDtIniAch,cHrIniAch,dDtFimAch,cHrFimAch,dDtIniSus,cHrIniSus,dDtFimSus,cHrFimSus)

Local aRetorno			:= {0,0}	//array de retorno
Local nTempoAch		:= 0		//duracao total em horas do suspect
Local nTempoSus		:= 0		//duracao total em horas do prospect
Local nTempoTot		:= 0		//duracao total em horas da conta

	/*/
	/// Calcula tempo de permanencia apenas se o suspect foi convertido em prospect
	/// O prospect poderá estar no status cliente (convertido) ou em andamento (não convertido)
	/*/
	If (!Empty(dDtIniAch) .AND. !Empty(dDtFimAch) .AND. !Empty(dDtIniSus))
		cHrFimAch := IIF((Empty(cHrFimAch) .OR. cHrFimAch==Nil),"23:59",cHrFimAch)
		nTempoAch := SubtHoras(dDtIniAch,cHrIniAch,dDtFimAch,cHrFimAch) //Tempo de permanecia do suspect
		
		If Empty(dDtFimSus)
			dDtFimSus := DDATABASE
			cHrFimSus := SubStr(Time(),1,5)
		ElseIf !Empty(dDtFimSus) .AND. Empty(cHrFimSus)
			cHrFim := "23:59"
		EndIf
		
		nTempoSus := SubtHoras(dDtIniSus,cHrIniSus,dDtFimSus,cHrFimSus)//Tempo de permanecia do prospect
		
		nTempoTot := nTempoAch + nTempoSus //Tempo de permanecia da conta
		
		aRetorno[1] := Round((nTempoAch * 100)/nTempoTot,2) //Porcentagem da permanencia do suspect
		aRetorno[2] := Round((nTempoSus * 100)/nTempoTot,2) //Porcentagem da permanencia do prospect
		
	EndIf

Return	(aRetorno) 


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tk40AtInt

Função para atualizar os componentes da tela

@sample 			Tk40AtInt( 	oBrwCad, oPnlSup, oBrwEntid, oTree, oFWCFactoc, oFwChart, oPnlChart,;
		   						cCbxResA, aCbxResA, cCbxResB, aCbxResB, aEntInfo, aCampos)

@param				oBrwCad		- Browse da lista de registros e treeview
					oPnlSup		- Panel superior da lista de registros
					oBrwEntid	- Browse dos indicadores de conversao 
					oTree		- TreeView tempo de permanencia
					oFWCFactoc	- Instancia do grafico
					oFwChart	- Objeto grafico
					oPnlChart	- Panel para disposição do gráfico
					cCbxResA	- Tipo do gráfico selecionado	
					aCbxResA	- Combo box tipo de gráfico
					cCbxResB	- Opção do gráfico selecionado
					aCbxResB	- Combo box das opções de gráfico
					aEntInfo	- Array com o conteudo dos indicadores de conversao
					aCampos		- Array com os campos das entidades

@return			True

@author			Aline Kokumai
@since				16/05/2013
@version			P12
/*/
//------------------------------------------------------------------------------

Static Function Tk40AtInt( 	oBrwCad, oPnlSup, oBrwEntid, oTree, oFWCFactoc, oFwChart, oPnlChart,;
		   						cCbxResA, aCbxResA, cCbxResB, aCbxResB, aEntInfo, aCampos)
Local lRetorno := .T. 


	If ValType(oTree) == "O" .AND. ValType(oBrwCad) == "O"
		oBrwCad:DeActivate()
		oPnlSup:FreeChildren()
		oBrwCad := Tk040Brw(oPnlSup,oBrwEntid,oTree,aEntInfo,aCampos)
		Tk040Graf(oFWCFactoc, oFwChart, oPnlChart, oBrwEntid, cCbxResA, aCbxResA, cCbxResB, aCbxResB, aEntInfo, aCampos, oPnlSup, oTree)	
	EndIf


Return( lRetorno ) 


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tk040Brw

Gera browse para listagem dos registros selecionado na tabela dos indicadores ou na serie do gráfico.

@sample 			Tk040Brw(oPnlSup,oBrwEntid,oTree,aEntInfo,aCampos, cAlias, cNomEntid)

@param				oPnlSup		- Panel superior da lista de registros
					oBrwEntid 	- Browse dos indicadores de conversao 
					oTree		- TreeView tempo de permanencia
					aEntInfo	- Array com o conteudo dos indicadores de conversao
					aCampos		- Array com os campos das entidades
					cAlias		- Tabela selecionada (ACH,SUS,SA1)
					cNomEntid	- Nome da entidade (suspect, prospect ou cliente)

@return			True

@author			Aline Kokumai
@since				16/05/2013
@version			P12
/*/
//------------------------------------------------------------------------------

Static Function Tk040Brw(oPnlSup,oBrwEntid,oTree,aEntInfo,aCampos,cAlias,cNomEntid,cCodVend)

Local oBrowse		:= Nil 
Local nPosEnt		:= 0
Local aCpoEnt		:= {} 
Local cFiltro		:= ""
Local cChave		:= ""

Default cAlias 		:= aEntInfo[oBrwEntid:At()][TABELA] //Recebe alias do browse caso não seja passado da serie do grafico
Default cNomEntid	:= aEntInfo[oBrwEntid:At()][ENTIDADE] //Recebe nome da entidade do browse caso não seja passado pelo grafico
Default cCodVend 	:= ""

nPosEnt := IIF(cAlias=="ACH",1,IIF(cAlias=="SUS",2,3)) //Recebe a posição do registro selecionado
aCpoEnt := aCampos[nPosEnt] //Recebe os campos de acordo com a posição o registro selecionado       

Do Case 
	Case cAlias == "ACH" 
		
		cFiltro :=  " ACH_FILIAL == '" + xFilial("ACH") + "' .AND.  ACH_DTCAD >= '" + Dtos(MV_PAR01) + "' .AND. ACH_DTCAD <= '" + Dtos(MV_PAR02) + "' "
		
		If Empty(cCodVend)
			If nModulo == 73 .AND. FindFunction( "CRMXFilEnt" )
				cFiltro += " .AND. "+CRMXFilEnt("ACH")
			EndIf
			If MV_PAR07 == 1 
				cFiltro += " .AND. ( ACH->ACH_VEND >= '"+MV_PAR08+"' .AND. ACH->ACH_VEND <= '"+MV_PAR09+"' )" 
			EndIf
		Else 
			cFiltro += " .AND. ACH->ACH_VEND == '"+cCodVend+"' "	
		EndIf
		
		cChave	:= "ACH->ACH_FILIAL+ACH->ACH_CODIGO+ACH->ACH_LOJA"
	
	Case cAlias == "SUS" 
		
		cFiltro := " US_FILIAL == '" + xFilial("SUS") + "' .AND.  US_DTCAD >= '" + Dtos(MV_PAR03) + "' .AND. US_DTCAD <= '" + Dtos(MV_PAR04) + "' "
		
		If Empty(cCodVend)
			If nModulo == 73 .AND. FindFunction( "CRMXFilEnt" )
				cFiltro += " .AND. "+CRMXFilEnt("SUS")
			EndIf 
			If MV_PAR07 == 1 
				cFiltro += " .AND. ( SUS->US_VEND >= '"+MV_PAR08+"' .AND. SUS->US_VEND <= '"+MV_PAR09+"' )" 
			EndIf
		Else 
			cFiltro += " .AND. SUS->US_VEND == '"+cCodVend+"' "	
		EndIf		
		
		cChave	:= "SUS->US_FILIAL+SUS->US_COD+SUS->US_LOJA"
	
	Case cAlias == "SA1" 
		
		cFiltro := " A1_FILIAL == '" + xFilial("SA1") + "' .AND.  A1_DTCAD >= '" + Dtos(MV_PAR05) + "' .AND. A1_DTCAD <= '" + Dtos(MV_PAR06) + "' "
		
		If Empty(cCodVend)
			If nModulo == 73 .AND. FindFunction( "CRMXFilEnt" )
				cFiltro += " .AND. "+CRMXFilEnt("SA1") 
			EndIf
			If MV_PAR07 == 1 
			 	cFiltro += " .AND. ( SA1->A1_VEND >= '"+MV_PAR08+"' .AND. SA1->A1_VEND <= '"+MV_PAR09+"' )" 
			EndIf
		Else 
			cFiltro += " .AND. SA1->A1_VEND == '"+cCodVend+"' "	
		EndIf		
		
		cChave	:= "SA1->A1_FILIAL+SA1->A1_COD+SA1->A1_LOJA"
EndCase
	
DbSelectArea(cAlias)
DbSetOrder(1)
	
oBrowse := FWMBrowse():New()                
oBrowse:SetOwner(oPnlSup)
oBrowse:SetAlias(cAlias)
oBrowse:SetOnlyFields(aCpoEnt)
oBrowse:SetMenuDef("")
oBrowse:SetChange({|| Tk040Tree(oTree,cAlias,&(cChave))})
oBrowse:SetFilterDefault(cFiltro)
oBrowse:SetProfileID("2")
oBrowse:DisableDetails()
oBrowse:SetWalkThru(.F.)
oBrowse:SetAmbiente(.F.)
oBrowse:SetDescription(cNomEntid)
	
If(cAlias == "SA1")
	oBrowse:AddButton(STR0034	,{||TkC40Visua("SA1")},,2,,.F.)	//"Visualizar"
ElseIf(cAlias == "SUS")
	oBrowse:AddButton(STR0034	,{||TkC40Visua("SUS")},,2,,.F.)	//"Visualizar"
Else
	oBrowse:AddButton(STR0034	,{||TkC40Visua("ACH")},,2,,.F.)	//"Visualizar"
EndIf		
	
oBrowse:Activate()
	
Return( oBrowse )


//------------------------------------------------------------------------------
/*/{Protheus.doc} Tk040Tree

Gera Tree View para exibir a evolução da conta.

@sample				Tk040Tree(oTree,cEntidade,cChave)

@param				oTree 		Objeto do TreeView
					cEntidade	Nome da Entidade
					cChave		Chave do registro (Filial+Codigo+Loja)

@return			True

@author			Aline Kokumai
@since				16/05/2013
@version			P12                
/*/
//------------------------------------------------------------------------------

Static Function Tk040Tree(oTree,cEntidade,cChave)

Local aConta := TkC40GetCt(cEntidade,cChave) //Busca dados da conta
Local nAuxCont	:= 0
Local nAuxTree	:= 0
Local cAuxTree	:= ""

oTree:Reset()

	For nAuxCont:=1 to Len(aConta) //Adiciona opção no tree para cada entidade da conta
		
		If (aConta[nAuxCont,2] == .T.) //Valida se existe a entidade
			
			// Insere item no tree
			nAuxTree++
			cAuxTree := "00"+ cValToChar(nAuxTree)
			oTree:AddItem(aConta[nAuxCont,1] + ": " + aConta[nAuxCont,3] + Space(35),cAuxTree, "CLIENTE" ,,,,1)
			
			If oTree:TreeSeek(cAuxTree) //Se encontrar item do tree
				
					nAuxTree++
					cAuxTree := "00"+ cValToChar(nAuxTree)	
				If(aConta[nAuxCont,8] <> "") //Adiciona o tempo de permanencia se não for vazio
					oTree:AddItem(STR0029 + " " + cValToChar(aConta[nAuxCont,8]),cAuxTree, "FWOCN_MNU_MRU",,,,2) // "Tempo de Permanência:"
				Else //Se for vazio adiciona como indefinido
					oTree:AddItem(STR0029 + " " + STR0030,cAuxTree, "FWOCN_MNU_MRU",,,,2) // "Tempo de Permanência:" "Indefinido"
				EndIf
				
			EndIf
			
			oTree:TreeSeek(cAuxTree) // Retorna ao primeiro nível
			
		EndIf
	Next    

	If !oTree:IsEmpty()
		oTree:EndTree() // Indica o término da contrução da Tree  
	EndIf

Return( .T. )

//------------------------------------------------------------------------------
/*/{Protheus.doc} TkC40Visua

Função para visualizar o registro selecionado no grid

@sample			TkC40Visua(cAlias)

@param			cAlias - Alias da entidade

@return		True

@author		Aline Kokumai
@since			16/05/2013
@version		P12                
/*/
//------------------------------------------------------------------------------
Function TkC40Visua(cAlias)

Local lRetorno := .T.
Private cCadastro := ""

	If (cAlias == "SA1")
		aRotina	:= {{STR0034, "A030Visual" , 0 , 2,0   , NIL}} //"Visualizar" 
		cCadastro := STR0024 //"Clientes"
		A030Visual("SA1",SA1->(RecNo()),1)
		aRotina   := {}
		cCadastro := ""
	ElseIf(cAlias == "SUS")
		FWExecView(STR0034,"VIEWDEF.TMKA260",1,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/) //"Visualizar" 
	Else
		FWExecView(STR0034,"VIEWDEF.TMKA341",1,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/) //"Visualizar" 
	EndIf
	
Return (lRetorno)        

//------------------------------------------------------------------------------
/*/{Protheus.doc} AjustaSX1

Funcao para ajustar o grupo de perguntas TMKC040.

@sample		AjustaSX1()

@param		Nenhum	

@return		Nenhum

@author		Anderson Silva
@since		31/01/2014
@version	P12                
/*/
//------------------------------------------------------------------------------
Static Function AjustaSX1() 

Local aArea    := GetArea()
Local aAreaDic := SX1->( GetArea() )
Local aEstrut  := {}
Local aStruDic := SX1->( dbStruct() )
Local aDados   := {}
Local nI       := 0
Local nJ       := 0
Local nTam1    := Len( SX1->X1_GRUPO )
Local nTam2    := Len( SX1->X1_ORDEM )

aEstrut := { 'X1_GRUPO'  , 'X1_ORDEM'  , 'X1_PERGUNT', 'X1_PERSPA' , 'X1_PERENG' , 'X1_VARIAVL', 'X1_TIPO'   , ;
             'X1_TAMANHO', 'X1_DECIMAL', 'X1_PRESEL' , 'X1_GSC'    , 'X1_VALID'  , 'X1_VAR01'  , 'X1_DEF01'  , ;
             'X1_DEFSPA1', 'X1_DEFENG1', 'X1_CNT01'  , 'X1_VAR02'  , 'X1_DEF02'  , 'X1_DEFSPA2', 'X1_DEFENG2', ;
             'X1_CNT02'  , 'X1_VAR03'  , 'X1_DEF03'  , 'X1_DEFSPA3', 'X1_DEFENG3', 'X1_CNT03'  , 'X1_VAR04'  , ;
             'X1_DEF04'  , 'X1_DEFSPA4', 'X1_DEFENG4', 'X1_CNT04'  , 'X1_VAR05'  , 'X1_DEF05'  , 'X1_DEFSPA5', ;
             'X1_DEFENG5', 'X1_CNT05'  , 'X1_F3'     , 'X1_PYME'   , 'X1_GRPSXG' , 'X1_HELP'   , 'X1_PICTURE', ;
             'X1_IDFIL'   }

//
// Perguntas TMKC040
//
aAdd( aDados, {'TMKC040','01','Suspect de: ?','¿De suspect: ?','From Suspect ?','MV_CH1','D',8,0,0,'G','NaoVazio()','MV_PAR01','','','','01/01/2000','','','','','','','','','','','','','','','','','','','','','','','','.TMKC04001.','',''} )
aAdd( aDados, {'TMKC040','02','Suspect até: ?','¿A suspect: ?','To Suspect ?','MV_CH2','D',8,0,0,'G','NaoVazio()','MV_PAR02','','','','01/12/2014','','','','','','','','','','','','','','','','','','','','','','','','.TMKC04002.','',''} )
aAdd( aDados, {'TMKC040','03','Prospect de: ?','¿De prospect: ?','From Prospect ?','MV_CH3','D',8,0,0,'G','NaoVazio()','MV_PAR03','','','','01/01/2000','','','','','','','','','','','','','','','','','','','','','','','','.TMKC04003.','',''} )
aAdd( aDados, {'TMKC040','04','Prospect até: ?','¿A prospect: ?','To Prospect ?','MV_CH4','D',8,0,0,'G','NaoVazio()','MV_PAR04','','','','01/12/2014','','','','','','','','','','','','','','','','','','','','','','','','.TMKC04004.','',''} )
aAdd( aDados, {'TMKC040','05','Cliente de: ?','¿De cliente: ?','From Customer ?','MV_CH5','D',8,0,0,'G','NaoVazio()','MV_PAR05','','','','01/01/2000','','','','','','','','','','','','','','','','','','','','','','','','.TMKC04005.','',''} )
aAdd( aDados, {'TMKC040','06','Cliente até: ?','¿A cliente: ?','To Customer ?','MV_CH6','D',8,0,0,'G','NaoVazio()','MV_PAR06','','','','01/12/2014','','','','','','','','','','','','','','','','','','','','','','','','.TMKC04006.','',''} )
aAdd( aDados, {'TMKC040','07','Filtrar por vendedor ?','¿Filtrar por vendedor ?','Filter by sales rep. ?','MV_CH7','C',1,0,1,'C','NaoVazio()','MV_PAR07','Sim','Si','Yes','1','','Não','No','No','','','','','','','','','','','','','','','','','','','','.TMKC04007.','',''} )
aAdd( aDados, {'TMKC040','08','Vendedor de: ?','¿Vendedor de: ?','From sales rep. ?','MV_CH8','C',6,0,0,'G','Vazio() .Or. ExistCpo("SA3")','MV_PAR08','','','','','','','','','','','','','','','','','','','','','','','','','SA3','','','.TMKC04008.','',''} )
aAdd( aDados, {'TMKC040','09','Vendedor ate: ?','¿De vendedor: ?','To Sales Rep. ?','MV_CH9','C',6,0,0,'G','NaoVazio()','MV_PAR09','','','','ZZZZZZ','','','','','','','','','','','','','','','','','','','','','SA3','','','.TMKC04009.','',''} )


//
// Atualizando dicionário
//
dbSelectArea( 'SX1' )
SX1->( dbSetOrder( 1 ) )

For nI := 1 To Len( aDados )
	If !SX1->( dbSeek( PadR( aDados[nI][1], nTam1 ) + PadR( aDados[nI][2], nTam2 ) ) )
		RecLock( 'SX1', .T. )
		For nJ := 1 To Len( aDados[nI] )
			If aScan( aStruDic, { |aX| PadR( aX[1], 10 ) == PadR( aEstrut[nJ], 10 ) } ) > 0
				SX1->( FieldPut( FieldPos( aEstrut[nJ] ), aDados[nI][nJ] ) )
			EndIf
		Next nJ
		MsUnLock()
	EndIf
Next nI

RestArea( aAreaDic )
RestArea( aArea )

Return Nil