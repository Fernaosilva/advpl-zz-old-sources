#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "FWBROWSE.CH"
#INCLUDE "OGC110.CH"

/*{Protheus.doc} OGC110
Painel de Comissões Simuladas
@author jean.schulze
@since 16/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
function OGC110()
	Local aFilBrowCtr := {}
	Local nCont       := 0

	Private _cFiltro := nil
	Private _cTabCom := nil
	Private _oBrowse := nil
	Private _aCpsBrowCt := nil

	//-- Proteção de Código
	If .Not. TableInDic('N89') 
		MsgNextRel() //-- É necessário a atualização do sistema para a expedição mais recente
		Return()
	Endif

	// Abre a tela de parâmetros de perguntas
	If !Pergunte("OGC110", .T. )
		Help( ,,STR0001,, STR0002, 1, 0 )   //"Sem pergunta cadastrada"       
		Return
	EndIf

	_cFiltro := fMntFiltro() //apropria filtro

	//campos blocos
	_aCpsBrowCt := {{STR0003 , "COM_STATUS"	, "C", 1, 0	, "@!"	},;	//"Status da Comissão"
					{STR0004 , "N89_CTPMER"	, TamSX3( "N89_CTPMER" )[3]	, TamSX3( "N89_CTPMER" )[1]	, TamSX3( "N89_CTPMER" )[2]	, PesqPict("N89","N89_CTPMER") 	},;
					{STR0005 , "N89_CMOEDA"	, TamSX3( "N89_CMOEDA" )[3]	, TamSX3( "N89_CMOEDA" )[1]	, TamSX3( "N89_CMOEDA" )[2]	, PesqPict("N89","N89_CMOEDA") 	},;
					{STR0006 , "N89_FILIAL"	, TamSX3( "N89_FILIAL" )[3]	, TamSX3( "N89_FILIAL" )[1]	, TamSX3( "N89_FILIAL" )[2]	, PesqPict("N89","N89_FILIAL") 	},; //"Qtd. Take-Up"
					{STR0007 , "N89_CODCTR"	, TamSX3( "N89_CODCTR" )[3]	, TamSX3( "N89_CODCTR" )[1]	, TamSX3( "N89_CODCTR" )[2]	, PesqPict("N89","N89_CODCTR") 	},;
					{STR0008 , "N89_CODCOR"	, TamSX3( "N89_CODCOR" )[3]	, TamSX3( "N89_CODCOR" )[1]	, TamSX3( "N89_CODCOR" )[2]	, PesqPict("N89","N89_CODCOR") 	},;
					{STR0009 , "N89_LOJCOR"	, TamSX3( "N89_LOJCOR" )[3]	, TamSX3( "N89_LOJCOR" )[1]	, TamSX3( "N89_LOJCOR" )[2]	, PesqPict("N89","N89_LOJCOR") 	},;
					{STR0010 , "NOMECORRET"	, TamSX3( "A2_NOME" )[3]	, TamSX3( "A2_NOME" )[1]	, TamSX3( "A2_NOME" )[2]	, PesqPict("SA2","A2_NOME") 	},;
					{STR0004 , "TPMERCADO"	, "C"	, 10	, , "@!"	},;
					{STR0011 , "N89_VRCALC"	, TamSX3( "N89_VRCALC" )[3]	, TamSX3( "N89_VRCALC" )[1]	, TamSX3( "N89_VRCALC" )[2]	, PesqPict("N89","N89_VRCALC") 	},;
					{STR0005 , "NOMEMOEDA"	, "C"	, 3	, , "@!"	},;
					{STR0012 , "N89_DTCALC"	, TamSX3( "N89_DTCALC" )[3]	, TamSX3( "N89_DTCALC" )[1]	, TamSX3( "N89_DTCALC" )[2]	, PesqPict("N89","N89_DTCALC") 	}}  //ValorBase */


	Processa({|| _cTabCom := MontaTabel(_aCpsBrowCt, {{"", "N89_FILIAL+N89_CODCTR+N89_CODCOR+N89_LOJCOR+N89_DTCALC"}})},STR0013)

	Processa({|| fLoadDados(_cFiltro)},STR0014)

	//atalho de pesquisa
	SetKey( VK_F12, { || OGC110F12(.t.) } )

	//Criando o Browser de Visualização
	_oBrowse := FWMBrowse():New()
    _oBrowse:SetAlias(_cTabCom)
    _oBrowse:SetDescription(STR0015 )
    _oBrowse:DisableDetails()
    _oBrowse:SetMenuDef( "OGC110" ) //verifica para coloca as opções de menu aqui - fixar, contrato, etc.
    _oBrowse:SetProfileID("OGC110BRW1")

    //legenda
    _oBrowse:AddLegend( "COM_STATUS == 'S'", "RED"    , STR0016) //"À Fixar"
    _oBrowse:AddLegend( "COM_STATUS == 'A'", "ORANGE" , STR0017) //"Fixação Parcial"
    _oBrowse:AddLegend( "COM_STATUS == 'C'", "YELLOW" , STR0018) //"Trabalhando"
	_oBrowse:AddLegend( "COM_STATUS == 'F'", "GREEN"  , STR0019) //"Fixado"

    For nCont := 4  to Len(_aCpsBrowCt) //desconsiderar STATUS e Tipo
       	_oBrowse:AddColumn( {_aCpsBrowCt[nCont][1]  , &("{||"+_aCpsBrowCt[nCont][2]+"}") ,_aCpsBrowCt[nCont][3],_aCpsBrowCt[nCont][6],iif(_aCpsBrowCt[nCont][3] == "N",2,1),_aCpsBrowCt[nCont][4],_aCpsBrowCt[nCont][5],.f.} )
	    aADD(aFilBrowCtr,  {_aCpsBrowCt[nCont][2], _aCpsBrowCt[nCont][1], _aCpsBrowCt[nCont][3], _aCpsBrowCt[nCont][4], _aCpsBrowCt[nCont][5], _aCpsBrowCt[nCont][6] } )
	Next nCont

    _oBrowse:SetFieldFilter(aFilBrowCtr)
    _oBrowse:Activate()
    
return

/*{Protheus.doc} MenuDef
Menu do Browser de Comissões
@author jean.schulze
@since 16/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
Static Function MenuDef()
	Local aRotina 	:= {}

	aAdd( aRotina, { STR0020 , "OGC110PEDC()" , 0, 4, 0, .f. } ) //"Fixar Contrato"
	aAdd( aRotina, { STR0021 , "OGC110VIEW()" , 0, 2, 0, .f. } ) //Aprovar fixação
	aAdd( aRotina, { STR0022 , "OGC110DELT()" , 0, 5, 0, .f. } ) //Excluir Comissão
	aAdd( aRotina, { STR0023 , "OGC110ESTO()" , 0, 5, 0, .f. } ) //Estornar Comissão
	
Return( aRotina )


/*{Protheus.doc} fLoadDados
Consulta para popular tts do browser de dados
@author jean.schulze
@since 16/11/2017
@version 1.0
@return ${return}, ${return_description}
@param cFiltro, characters, descricao
@type function
*/
Static Function fLoadDados(cFiltro)
	Local aArea			:= GetArea()
	Local cAliasN89 	:= GetNextAlias()
	
	DbSelectArea(_cTabCom)
	ZAP
	
	//trata o filtro
	cFiltro := "%" + cFiltro + "%"
	
	//verificado que devemos quebrar por N89_DTCALC****
	BeginSql Alias cAliasN89

		SELECT N89_FILIAL, N89_CODCTR, N89_CODCOR, N89_LOJCOR, N89_CTPMER, SUM(N89_VRCALC) N89_VRCALC, N89_CMOEDA, N89_DTCALC 
	  	  FROM %Table:N89% N89
		WHERE N89.%notDel%
		  %exp:cFiltro% 		
		  AND N89_FILIAL = %exp:FwxFilial("N89")% 
				  
		GROUP BY N89_FILIAL, N89_CODCTR, N89_CODCOR, N89_LOJCOR, N89_CTPMER, N89_CMOEDA, N89_DTCALC 
		  
	EndSQL

	DbselectArea( cAliasN89 )
	DbGoTop()
	while ( cAliasN89 )->( !Eof() )

		Reclock(_cTabCom, .T.)		
					
			(_cTabCom)->COM_STATUS  := "S" //verifica conforme os dados da tabela 
			(_cTabCom)->N89_FILIAL  := ( cAliasN89 )->N89_FILIAL 
			(_cTabCom)->N89_CODCTR  := ( cAliasN89 )->N89_CODCTR
			(_cTabCom)->N89_CODCOR  := ( cAliasN89 )->N89_CODCOR
			(_cTabCom)->N89_LOJCOR  := ( cAliasN89 )->N89_LOJCOR
			(_cTabCom)->NOMECORRET  := Posicione( "SA2", 1, xFilial( "SA2" ) + ( cAliasN89 )->N89_CODCOR + ( cAliasN89 )->N89_LOJCOR, "A2_NOME" ) 
			(_cTabCom)->N89_CTPMER  := ( cAliasN89 )->N89_CTPMER 
			(_cTabCom)->TPMERCADO   := iif(( cAliasN89 )->N89_CTPMER == "1", STR0024, STR0025)
			(_cTabCom)->N89_VRCALC  := ( cAliasN89 )->N89_VRCALC
			(_cTabCom)->N89_CMOEDA  := ( cAliasN89 )->N89_CMOEDA
			(_cTabCom)->NOMEMOEDA   := AGRMVSIMB(( cAliasN89 )->N89_CMOEDA)
			(_cTabCom)->N89_DTCALC  := StoD(( cAliasN89 )->N89_DTCALC)
	
	 	MsUnlock()

		( cAliasN89 )->( dbSkip() )
	Enddo

	( cAliasN89 )->( dbCloseArea() )

Return( .t. )


/*{Protheus.doc} fMntFiltro
Monta o Filtro de Busca de Dados
@author jean.schulze
@since 09/10/2017
@version undefined
@type function
*/
Static Function fMntFiltro()
	Local cFiltro := ""

	//trata os filtros
	cFiltro  =  "  AND N89.N89_CODCTR >= '" + MV_PAR01  + "'"
	cFiltro +=  "  AND N89.N89_CODCTR <= '" + MV_PAR02  + "'"
	cFiltro +=  "  AND N89.N89_CODCOR >= '" + MV_PAR03  + "'"
	cFiltro +=  "  AND N89.N89_LOJCOR >= '" + MV_PAR04  + "'"
	cFiltro +=  "  AND N89.N89_CODCOR <= '" + MV_PAR05  + "'"
	cFiltro +=  "  AND N89.N89_LOJCOR <= '" + MV_PAR06  + "'"
	
	if MV_PAR07 == 1
		cFiltro +=  "  AND N89.N89_CTPMER >= 'I'" //interno
	elseif MV_PAR07 == 2
		cFiltro +=  "  AND N89.N89_CTPMER >= 'E'" //externo
	endif
		
	if !Empty(MV_PAR15)
		cFiltro +=  "  AND N89.N89_DTCALC   >= '" + dTOs(MV_PAR08)  + "'"
	endif

	if !Empty(MV_PAR16)
		cFiltro +=  "  AND N89.N89_DTCALC   <= '" + dTOs(MV_PAR09)  + "'"
	endif

	
return cFiltro

/*{Protheus.doc} MontaTabel
Cria Temp-table de dados
@author jean.schulze
@since 17/11/2017
@version 1.0
@return ${return}, ${return_description}
@param aCpsBrow, array, descricao
@param aIdxTab, array, descricao
@type function
*/
Static Function MontaTabel(aCpsBrow, aIdxTab)
    Local nCont 	:= 0
    Local cTabela	:= ''
	Local aStrTab 	:= {}	//Estrutura da tabela
	Local oArqTemp	:= Nil	//Objeto retorno da tabela

    //-- Busca no aCpsBrow as propriedades para criar as colunas
    For nCont := 1 to Len(aCpsBrow)
        aADD(aStrTab,{aCpsBrow[nCont][2], aCpsBrow[nCont][3], aCpsBrow[nCont][4], aCpsBrow[nCont][5] })
    Next nCont
   	//-- Tabela temporaria de pendencias
   	cTabela  := GetNextAlias()
   	//-- A função AGRCRTPTB está no fonte AGRUTIL01 - Funções Genericas
    oArqTemp := AGRCRTPTB(cTabela, {aStrTab, aIdxTab})
Return cTabela

/*{Protheus.doc} OGC110F12
Reexecuta o Filtro de Busca
@author jean.schulze
@since 09/10/2017
@version undefined
@type function
*/
Function OGC110F12(lPergunta)
	// Abre a tela de parâmetros de perguntas
	If lPergunta .and. !Pergunte("OGC110", .T.)
		Return
	EndIf

	//monta filtro
	_cFiltro := fMntFiltro() //apropria filtro

	//limpa o filtro
	_oBrowse:oFwFilter:CleanFilter(.T.)

	//-- Carrega dados e cria arquivos temporários
	Processa( { || fLoadDados(_cFiltro) }, STR0014)	

	_oBrowse:UpdateBrowse()

Return(.t.)

/*{Protheus.doc} OGC110PEDC
função para gerar o ped compra
@author jean.schulze
@since 17/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
function OGC110PEDC()
return .t.

/*{Protheus.doc} OGC110VIEW
função para detalahar o calc
@author jean.schulze
@since 17/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
function OGC110VIEW()
	Local aArea		:= GetArea()
	Local oBrwDetal := nil
	Local cFilDetal := "@ N89_FILIAL = '"+FwxFilial("N89")+"' AND N89_CODCTR = '"+(_cTabCom)->N89_CODCTR+"' AND N89_CODCOR = '"+(_cTabCom)->N89_CODCOR+"' AND N89_LOJCOR = '"+(_cTabCom)->N89_LOJCOR+"' AND N89_CTPMER = '"+(_cTabCom)->N89_CTPMER+"' AND N89_CMOEDA = '"+alltrim(str((_cTabCom)->N89_CMOEDA))+"'  AND N89_DTCALC = '"+dTOs((_cTabCom)->N89_DTCALC)+"'  " 
	Local oDlg      := Nil
	Local oSize     := Nil
	Local aCoors    := FWGetDialogSize( oMainWnd )
	Local aFieldBrw := {}
	
	  		
	oSize := FWDefSize():New(.f.) //desconsiderar o enchoice
	oSize:AddObject('DLG',100,100,.T.,.T.)
	oSize:SetWindowSize(aCoors)
	oSize:lProp 	:= .T.
	oSize:aMargins := {0,0,0,0}
	oSize:Process()

	aFieldBrw := {{STR0008 , "N89_CODCOR"	, TamSX3( "N89_CODCOR" )[3]	, TamSX3( "N89_CODCOR" )[1]	, TamSX3( "N89_CODCOR" )[2]	, PesqPict("N89","N89_CODCOR") 	},; //"Qtd. Take-Up"
				  {STR0009 , "N89_LOJCOR"	, TamSX3( "N89_LOJCOR" )[3]	, TamSX3( "N89_LOJCOR" )[1]	, TamSX3( "N89_LOJCOR" )[2]	, PesqPict("N89","N89_LOJCOR") 	},;
				  {STR0026 , "N89_CODROM"	, TamSX3( "N89_CODROM" )[3]	, TamSX3( "N89_CODROM" )[1]	, TamSX3( "N89_CODROM" )[2]	, PesqPict("N89","N89_CODROM") 	},;
				  {STR0027 , "N89_FILROM"	, TamSX3( "N89_FILROM" )[3]	, TamSX3( "N89_FILROM" )[1]	, TamSX3( "N89_FILROM" )[2]	, PesqPict("N89","N89_FILROM") 	},;
				  {STR0028 , "N89_CODCOM"	, TamSX3( "N89_CODCOM" )[3]	, TamSX3( "N89_CODCOM" )[1]	, TamSX3( "N89_CODCOM" )[2]	, PesqPict("N89","N89_CODCOM") 	},; //"Qtd. Take-Up"
				  {STR0029 , "N89_VRCOMS"	, TamSX3( "N89_VRCOMS" )[3]	, TamSX3( "N89_VRCOMS" )[1]	, TamSX3( "N89_VRCOMS" )[2]	, PesqPict("N89","N89_VRCOMS") 	},;
				  {STR0005 , "N89_CMOEDA"	, TamSX3( "N89_CMOEDA" )[3]	, TamSX3( "N89_CMOEDA" )[1]	, TamSX3( "N89_CMOEDA" )[2]	, PesqPict("N89","N89_CMOEDA") 	},;
				  {STR0030 , "N89_VRCALC"	, TamSX3( "N89_VRCALC" )[3]	, TamSX3( "N89_VRCALC" )[1]	, TamSX3( "N89_VRCALC" )[2]	, PesqPict("N89","N89_VRCALC") 	},;				  
				  {STR0012 , "N89_DTCALC"	, TamSX3( "N89_DTCALC" )[3]	, TamSX3( "N89_DTCALC" )[1]	, TamSX3( "N89_DTCALC" )[2]	, PesqPict("N89","N89_DTCALC") 	},; //"Qtd. Take-Up"
				  {STR0031 , "N89_USER"	    , TamSX3( "N89_USER" )[3]	, TamSX3( "N89_USER" )[1]	, TamSX3( "N89_USER" )[2]	, PesqPict("N89","N89_USER") 	},;
				  {STR0032 , "N89_OBSERV"	, TamSX3( "N89_OBSERV" )[3]	, TamSX3( "N89_OBSERV" )[1]	, TamSX3( "N89_OBSERV" )[2]	, PesqPict("N89","N89_OBSERV") 	}}
				  
	
	oDlg := TDialog():New(  oSize:aWindSize[1], oSize:aWindSize[2], oSize:aWindSize[3], oSize:aWindSize[4], STR0033, , , , , CLR_BLACK, CLR_WHITE, , , .t. )

	oPnl1:= tPanel():New(oSize:aPosObj[1,1],oSize:aPosObj[1,2],,oDlg,,,,,,oSize:aPosObj[1,4],oSize:aPosObj[1,3])
	
	oBrwDetal := FWMBrowse():New()
    oBrwDetal:SetAlias("N89")
    oBrwDetal:SetMenuDef("")
	oBrwDetal:DisableDetails()
	oBrwDetal:AddLegend( "N89_TPCOMS=='1'", "BR_AZUL", X3CboxDesc( "N89_TPCOMS", "1" )   ) 
	oBrwDetal:AddLegend( "N89_TPCOMS=='2'", "BR_VERDE", X3CboxDesc( "N89_TPCOMS", "2" )   )
	oBrwDetal:AddLegend( "N89_TPCOMS=='3'", "BR_AMARELO", X3CboxDesc( "N89_TPCOMS", "3" )   ) 	
	oBrwDetal:SetFields(aFieldBrw)
    oBrwDetal:DisableReport(.T.)
    oBrwDetal:SetProfileID("OGC110DETL")
    oBrwDetal:SetFilterDefault(cFilDetal) 
	oBrwDetal:Activate(oPnl1)
	
	oDlg:Activate( , , , .t., , , )	
	
	Restarea(aArea)
return .t.

/*{Protheus.doc} OGC110DELT
função para deleta simulação
@author jean.schulze
@since 17/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
function OGC110DELT()
	Local aArea		:= GetArea()
	Local aItensBrw := {}
	Local cAliasN89 := GetNextAlias()
	Local nX        := 0
	Local lReturn   := .t.
	
	if (_cTabCom)->COM_STATUS <> "S"
		Help( , , STR0001, , STR0034, 1, 0 )
		return .f.
	endif
	
	//busca todos os recnos do SUM
	BeginSql Alias cAliasN89

		SELECT R_E_C_N_O_ N89_RECNO
	  	  FROM %Table:N89% N89
		WHERE N89.%notDel%		
		  AND N89_FILIAL = %exp:FwxFilial("N89")% 
		  AND N89_CODCTR = %exp:(_cTabCom)->N89_CODCTR% 
		  AND N89_CODCOR = %exp:(_cTabCom)->N89_CODCOR% 
		  AND N89_LOJCOR = %exp:(_cTabCom)->N89_LOJCOR% 
		  AND N89_CTPMER = %exp:(_cTabCom)->N89_CTPMER% 
		  AND N89_CMOEDA = %exp:(_cTabCom)->N89_CMOEDA% 
		  AND N89_DTCALC = %exp:(_cTabCom)->N89_DTCALC%  
		  
	EndSQL

	DbselectArea( cAliasN89 )
	DbGoTop()
	while ( cAliasN89 )->( !Eof() )
					
		aAdd(aItensBrw, ( cAliasN89 )->N89_RECNO)
	
		( cAliasN89 )->( dbSkip() )
	Enddo

	( cAliasN89 )->( dbCloseArea() )
	
	//pergunta se deseja deletar os itens
	if len(aItensBrw) > 0 .and. MsgYesNo(STR0035)
		
		BEGIN TRANSACTION //begin transaction
			
			DbSelectArea( "N89" )
			For nX := 1 to Len( aItensBrw )
				if lReturn
					DbGoTo( aItensBrw[ nX ] ) 	//posiciona no recno
					If lReturn := RecLock( "N89", .f. )
						N89->(dbdelete()) //deleta
						msUnLock()
					EndIf
				endif
			Next nX
			
			//verifcia erros
			if lReturn
				MsgInfo(STR0036, STR0036) //mensagem de sucesso
			else
				DisarmTransaction()
				Help( , , STR0001, ,STR0037, 1, 0 )
				lReturn := .f.	
			endif
			
		END TRANSACTION
		
	endif
	
	Restarea(aArea)
		
	//reload no browser
	OGC110F12(.f.)		 

return .t.

/*{Protheus.doc} OGC110ESTO
funcao para estornar pedido de compra
@author jean.schulze
@since 17/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
function OGC110ESTO()
return .t.
