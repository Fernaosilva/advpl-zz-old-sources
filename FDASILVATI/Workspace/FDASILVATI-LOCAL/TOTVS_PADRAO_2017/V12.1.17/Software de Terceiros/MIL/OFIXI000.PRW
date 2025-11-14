// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 04     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#INCLUDE "protheus.ch"        
#INCLUDE "DbTree.ch"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "OFIXI000.CH"
#INCLUDE "TOPCONN.CH"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Funcao    | OFIXI000   | Autor | Thiago		          | Data | 17/03/16 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descricao | Painel de Exportacao do SIR.                                 |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina/Veiculo                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OFIXI000()

// Objeto de Tamanho de Tela 
Local oSize

// Objetos da Tela 
Local oMenuTree
Private oDlgPanOfi
Private oLayer
Private cAliasAtu
Private aCBoxBrw := {}
Private oBrwPainel	// MBrowse do Painel 
Private aRotina := MenuDef()
Private aFilial    := {} 
Private nOpc  := 0

SetStartMod(.t.) // Variavel interna para funcionamento correto dos campos MEMOS na Visualizacao por outras Rotinas

oSize := FwDefSize():New(.f.)

cAliasAtu := ""

DEFINE MSDIALOG oDlgPanOfi TITLE STR0001 PIXEL ; 
	FROM oSize:aWindSize[1], oSize:aWindSize[2] TO oSize:aWindSize[3], oSize:aWindSize[4] // "Painel Exportação do SIR"

//Inicializa o FWLayer com a janela que ele pertencera e se sera exibido o botão de fechar
oLayer := FWLayer():new()
oLayer:Init(oDlgPanOfi,.f.)

//Cria as colunas do Layer
oLayer:addCollumn('Menu',100,.T.)
//oLayer:addCollumn('Browse',80,.F.)  

//Adiciona Janelas as colunas
oLayer:addWindow('Menu','Menu_W01',STR0002,100,.F.,.F., /* bAction */ ,, /* bGotFocus */ )		// "Menu Painel SIR"
//oLayer:addWindow('Browse','Browse_W01',"Notas Fiscais",100,.F.,.F., /* bAction */ ,, /* bGotFocus */ )	// "Notas Fiscais"

//Coloca o botão de split na coluna
oLayer:setColSplit('Menu',CONTROL_ALIGN_RIGHT)

// Cria Menu Lateral //	
OXI000CMENU(oMenuTree)
	
//OXI000CBROWSE("SF2")

oDlgPanOfi:Activate()

Return
                                                              
/*
===============================================================================
###############################################################################
##+----------+-------------+-------+----------------------+------+----------+##
##|Funcao    | OXI000CMENU | Autor |  Thiago		          | Data | 17/03/16 |##
##+----------+-------------+-------+----------------------+------+----------+##
##|Descricao | Cria Menu do Painel                                          |##
##+----------+--------------------------------------------------------------+##
##|Parametro | oMenuTree -> Objeto do Menu                                  |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina/Veiculo                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function OXI000CMENU(oMenuTree)

//Local aAuxAcesso
Local nCont
Local aMenu := {}

oMenuTree := Xtree():New(0, 0, 0, 0, oLayer:getWinPanel('Menu','Menu_W01'))
oMenuTree:Align := CONTROL_ALIGN_ALLCLIENT

/*
  Estrutura da Matriz aMenu
  
  [01] - Nome do Menu
  [02] - Nome do Pai
  [03] - Descricao (Menu)
  [04] - Tabela para Browse
  [05] - Funcao para analisar no Acesso no Menu (XNU)
  [06] - Funcao executada ao selecionar opcao do menu 
  [07] - nOpc da Rotina 
  [08] - Indica se é uma opcao de Inclusao (utilizado so para reposicionar browse)
*/

aAuxAcesso := FMX_LEVXNU(14)

// Menu de Ordem de Servico //
AADD( aMenu , { "NODE_OF"     ,""          ,"SIR","SF2",""        ,"",0,.f.} ) // SIR   
AADD( aMenu , { "NODE_OF_PC"  ,"NODE_OF",STR0003,"SF2","OFIXI019","OFIXI019",0,.f.} )   // Exportar Notas Fiscais de Serviço        
AADD( aMenu , { "NODE_OF_SV"  ,"NODE_OF",STR0004,"SF2","OFIXI020","OFIXI020",2,.f. } )    // Exportar Notas Fiscais de Peças       
AADD( aMenu , { "NODE_OF_AB_A","NODE_OF",STR0005,"SF2","VEIXI003","VEIXI003",2,.f. } ) // Exportar Notas Fiscais de Veículos     
AADD( aMenu , { "NODE_OF_AB_A","NODE_OF",STR0006,"VV1","VEIXI004","VEIXI004",2,.f. } )      // Exportar Estoque de Seminovos

For nCont := 1 to Len(aMenu)
	If Empty(aMenu[nCont,2])
		OXI000ADDM(aMenu[nCont],aMenu,oMenuTree)
	EndIf
Next nCont

            
// Adiciona opcao SAIR
oMenuTree:AddTree ( STR0007 , "final", "FINAL", "NODE_SAIR", { || oDlgPanOfi:End() } , /*bRClick*/, /* */ )
oMenuTree:EndTree()
//

Return

/*
===============================================================================
###############################################################################
##+----------+-------------+-------+----------------------+------+----------+##
##|Funcao    | OXI000ADDM  | Autor |  Thiago	             | Data | 17/03/16 |##
##+----------+-------------+-------+----------------------+------+----------+##
##|Descricao | Adiciona Item no Menu                                        |##
##+----------+--------------------------------------------------------------+##
##|Parametro | aParMenu  -> Linha da aMenu a ser Adicionada                 |##
##|          | aMenu     -> Matriz com opcoes do menu                       |##
##|          | oMenuTree -> Objeto do Menu                                  |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina/Veiculo                                              |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function OXI000ADDM(aParMenu,aMenu,oMenuTree)

Local nPosAcesso
Local nCont
                          
If !Empty(aParMenu[6])  
	nPosAcesso := aScan( aAuxAcesso , { |x| x[1] == aParMenu[5] } )
	If nPosAcesso > 0 .and. SubStr(aAuxAcesso[nPosAcesso,2],aParMenu[7],1) == "x"
		oMenuTree:AddTreeItem ( aParMenu[3] , "PMSTASK4", aParMenu[1] , &("{ || OXI000EXEC('" + aParMenu[4] + "','" + aParMenu[6] + "'," + Str(aParMenu[7],2) + "," + IIf(aParMenu[8],".t.",".f.") + ") }"), /*bRClick*/ , &("{ || OXI000EXEC('" + aParMenu[4] + "','" + aParMenu[6] + "'," + Str(aParMenu[7],2) + "," + IIf(aParMenu[8],".t.",".f.") + ") }") )
	Else
		oMenuTree:AddTreeItem ( aParMenu[3] , "PMSTASK1", aParMenu[1] , &("{ || Help(,1,'SEMPERM',,'"+aParMenu[5]+"',4,1) }") )
	EndIf
Else
	oMenuTree:AddTree ( aParMenu[3], "folder5", "FOLDER6", aParMenu[1], , /*bRClick*/, /* */ )
	For nCont := 1 to Len(aMenu)
		If aMenu[nCont,2] == aParMenu[1]
  			OXI000ADDM(aMenu[nCont],aMenu,oMenuTree)
		EndIf
	Next nCont
	oMenuTree:EndTree()
EndIf	

Return

/*
===============================================================================
###############################################################################
##+----------+----------------+-------+-------------------+------+----------+##
##|Funcao    | OXI000EXEC     | Autor |  Thiago		       | Data | 17/03/16 |##
##+----------+----------------+-------+-------------------+------+----------+##
##|Descricao | Func. auxiliar para criacao do objeto de Browse              |##
##+----------+--------------------------------------------------------------+##
##|Parametro | cAuxAlias  -> Alias do Browse                                |##
##|          | cAuxRotina -> Rotina a ser executada                         |##
##|          | nAuxOpc    -> nOpc da rotina                                 |##
##|          | lInclusao  -> Indica se é inclusao (Para reposicionar browse)|##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina                                                      |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OXI000EXEC( cAlias, cAuxRotina , nAuxOpc , lInclusao)

Local cBkpFunName := FunName()
Local nRegAtu := 0  
Local cBkpFilial := cFilAnt
Local i := 0 
Local lPainel := .f.

If !lInclusao
	nRegAtu := Recno()
EndIf

Do Case
Case cAuxRotina == "OFIXI019" // Exportar Notas Fiscais de Serviço    
	OXI000FIL()  
	For i := 1 to Len(aFilial) 
		if aFilial[i,1]
			cFilAnt := aFilial[i,2]
			SetFunName("OFIXI019")
			dbSelectArea("SF2")
			OFIXI019(lPainel,aFilial[i,5])
			lPainel := .t.  
			if nOpc == 0 
				Return(.f.)
			Endif
		Endif	
	Next
	cFilAnt := cBkpFilial
Case cAuxRotina == "OFIXI020" // Exportar Notas Fiscais de Peças
	OXI000FIL()  
	For i := 1 to Len(aFilial) 
		if aFilial[i,1]
			cFilAnt := aFilial[i,2]
			SetFunName("OFIXI020")
			dbSelectArea("SF2")
			OFIXI020(lPainel,aFilial[i,5])
			lPainel := .t.  
			if nOpc == 0 
				Return(.f.)
			Endif
		Endif	
	Next
	cFilAnt := cBkpFilial
Case cAuxRotina == "VEIXI003" // Exportar Notas Fiscais de Veículos
	OXI000FIL()  
	For i := 1 to Len(aFilial) 
		if aFilial[i,1]
			cFilAnt := aFilial[i,2]
			SetFunName("VEIXI003")
			dbSelectArea("SF2")
			VEIXI003(lPainel,aFilial[i,5])
			lPainel := .t.  
			if nOpc == 0 
				Return(.f.)
			Endif
		Endif	
	Next
	cFilAnt := cBkpFilial
Case cAuxRotina == "VEIXI004" // Exportar Estoque de Seminovos
	OXI000FIL()  
	For i := 1 to Len(aFilial) 
		if aFilial[i,1]
			cFilAnt := aFilial[i,2]
			SetFunName("VEIXI004")
			dbSelectArea("VV1")
			VEIXI004(lPainel,aFilial[i,5])
			lPainel := .t.  
			if nOpc == 0 
				Return(.f.)
			Endif
		Endif	
	Next
	cFilAnt := cBkpFilial
EndCase
MsgInfo(STR0012,STR0013)

SetFunName(cBkpFunName)

Return

/*
===============================================================================
###############################################################################
##+----------+-------------+-------+----------------------+------+----------+##
##|Funcao    | OXI000FIL   | Autor |  Thiago	             | Data | 21/03/16 |##
##+----------+-------------+-------+----------------------+------+----------+##
##|Descricao | Filiais.					                                        |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OXI000FIL()
Local aFilAtu    := FWArrFilAtu() // carrega os dados da Filial logada ( Grupo de Empresa / Empresa / Filial ) 
Local aSM0       := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. ) // Levanta todas as Filiais da Empresa logada (vetor utilizado no FOR das Filiais)
Local nCont      := 0    
Local aSM0Emp    := {}
Local oOkTik   := LoadBitmap( GetResources() , "LBTIK" )
Local oNoTik   := LoadBitmap( GetResources() , "LBNO" )
Local cBkpFil  := cFilAnt

aFilial := {}
For nCont := 1 to Len(aSM0)      
	aSM0Emp := FWArrFilAtu(cEmpAnt,aSM0[nCont]) 
	cFilAnt := aSM0[nCont]
	aAdd( aFilial, {.f.,aSM0[nCont],aSM0Emp[7],aSM0Emp[18],GetNewPar("MV_MIL0083",0)} )
Next   
cFilAnt := cBkpFil

DEFINE MSDIALOG oDlgFil TITLE "" From 5,25 to 22,92     of oMainWnd
@ 001,001 LISTBOX oLbl FIELDS HEADER "",STR0008,STR0009,STR0010,STR0011 COLSIZES 10,60,80,40,40 SIZE 265,112 OF oDlgFil PIXEL ON DBLCLICK FS_MARCA(oLbl:nAt)
oLbl:SetArray(aFilial)
oLbl:bLine := { || { IIf(aFilial[oLbl:nAt,1],oOkTik,oNoTik),;
aFilial[oLbl:nAt,2],;
aFilial[oLbl:nAt,3],;
aFilial[oLbl:nAt,4],;
aFilial[oLbl:nAt,5]}}

DEFINE SBUTTON FROM 116,170 TYPE 1 ACTION ( nOpca := 1, oDlgFil:End() ) ENABLE OF oDlgFil
DEFINE SBUTTON FROM 116,200 TYPE 2 ACTION ( nOpca := 0, oDlgFil:End() ) ENABLE OF oDlgFil

ACTIVATE MSDIALOG oDlgFil CENTER


Return

/*
===============================================================================
###############################################################################
##+----------+-------------+-------+----------------------+------+----------+##
##|Funcao    | FS_MARCA    | Autor |  Thiago	             | Data | 21/03/16 |##
##+----------+-------------+-------+----------------------+------+----------+##
##|Descricao | Validacao Marca.		                                        |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Static Function FS_MARCA(nLin)

if aFilial[nLin,1] 
	aFilial[nLin,1] := .f.
Else	
	aFilial[nLin,1]  := .t.
Endif           
oLbl:Refresh()


Return(.t.)