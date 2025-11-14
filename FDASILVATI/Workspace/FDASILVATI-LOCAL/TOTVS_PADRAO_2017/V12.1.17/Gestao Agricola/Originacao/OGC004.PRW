#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "OGC004.CH"
#Include "Protheus.ch"


/*{Protheus.doc} OGC004
Painel de Fixações - Precificação
@author jean.schulze
@since 09/10/2017
@version undefined
@type function
*/
Function OGC004()
	Local aFilBrowCtr := {}
	Local nCont       := 0

	Local oTableAtt   := nil
	Local aWidthColum := {}

	Private _cFiltro := nil
	Private _cTabCtr := nil
	Private _oBrowse := nil
	Private _aCpsBrowCt := nil

	//-- Proteção de Código
	If .Not. TableInDic('N75') .OR. .Not. TableInDic('N79')  .OR. .Not. TableInDic('N7C')
		MsgNextRel() //-- É necessário a atualização do sistema para a expedição mais recente
		Return()
	Endif

	// Abre a tela de parâmetros de perguntas
	If !Pergunte( STR0001, .T. )
		Return
	EndIf

	_cFiltro := fMntFiltro() //apropria filtro

	//campos blocos
	_aCpsBrowCt := {{STR0029 , "FIX_STATUS"	, "C", 1, 0	, "@!"	},;	//"Reserva"
					{STR0030 , "TIPO_CTR"	, "C", 1	, 0	, "@!"	},;	//"Tipo CTR"
					{STR0031 , "NJR_FILIAL"	, TamSX3( "NJR_FILIAL" )[3]	, TamSX3( "NJR_FILIAL" )[1]	, TamSX3( "NJR_FILIAL" )[2]	, PesqPict("NJR","NJR_FILIAL") 	},; //"Qtd. Take-Up"
					{STR0032 , "NJR_CODCTR"	, TamSX3( "NJR_CODCTR" )[3]	, TamSX3( "NJR_CODCTR" )[1]	, TamSX3( "NJR_CODCTR" )[2]	, PesqPict("NJR","NJR_CODCTR") 	},;
					{STR0033 , "NNY_ITEM"	, TamSX3( "NNY_ITEM" )[3]	, TamSX3( "NNY_ITEM" )[1]	, TamSX3( "NNY_ITEM" )[2]	, PesqPict("NNY","NNY_ITEM") 	},;
					{STR0059 , "NNY_MESEMB"	, TamSX3( "NNY_MESEMB" )[3]	, TamSX3( "NNY_MESEMB" )[1]	, TamSX3( "NNY_MESEMB" )[2]	, PesqPict("NNY","NNY_MESEMB") 	},; // Mês/Embarque
					{STR0034 , "NJR_CODNGC"	, TamSX3( "NJR_CODNGC" )[3]	, TamSX3( "NJR_CODNGC" )[1]	, TamSX3( "NJR_CODNGC" )[2]	, PesqPict("NJR","NJR_CODNGC") 	},;
					{STR0035 , "NJR_VERSAO"	, TamSX3( "NJR_VERSAO" )[3]	, TamSX3( "NJR_VERSAO" )[1]	, TamSX3( "NJR_VERSAO" )[2]	, PesqPict("NJR","NJR_VERSAO") 	},;
					{STR0036 , "NJR_CODENT"	, TamSX3( "NJR_CODENT" )[3]	, TamSX3( "NJR_CODENT" )[1]	, TamSX3( "NJR_CODENT" )[2]	, PesqPict("NJR","NJR_CODENT") 	},;	//"Reserva"
			        {STR0037 , "NJR_LOJENT"	, TamSX3( "NJR_LOJENT" )[3]	, TamSX3( "NJR_LOJENT" )[1]	, TamSX3( "NJR_LOJENT" )[2]	, PesqPict("NJR","NJR_LOJENT") 	},;
			        {STR0038 , "NJR_NOMENT"	, TamSX3( "NJR_NOMENT" )[3]	, TamSX3( "NJR_NOMENT" )[1]	, TamSX3( "NJR_NOMENT" )[2]	, PesqPict("NJR","NJR_NOMENT") 	},;	//"Reserva"
					{STR0039 , "NJR_CODSAF"	, TamSX3( "NJR_CODSAF" )[3]	, TamSX3( "NJR_CODSAF" )[1]	, TamSX3( "NJR_CODSAF" )[2]	, PesqPict("NJR","NJR_CODSAF") 	},; //"Qtd. Take-Up"
					{STR0040 , "NJR_CODPRO"	, TamSX3( "NJR_CODPRO" )[3]	, TamSX3( "NJR_CODPRO" )[1]	, TamSX3( "NJR_CODPRO" )[2]	, PesqPict("NJR","NJR_CODPRO") 	},;	//"Reserva"
					{STR0041 , "NJR_DESPRO"	, TamSX3( "NJR_DESPRO" )[3]	, TamSX3( "NJR_DESPRO" )[1]	, TamSX3( "NJR_DESPRO" )[2]	, PesqPict("NJR","NJR_DESPRO") 	},;	//"Reserva"
					{STR0042 , "NJR_QTDCTR"	, TamSX3( "NJR_QTDCTR" )[3]	, TamSX3( "NJR_QTDCTR" )[1]	, TamSX3( "NJR_QTDCTR" )[2]	, PesqPict("NJR","NJR_QTDCTR") 	},; //"Qtd. Take-Up"
					{STR0043 , "QTDAFIXAR"	, TamSX3( "NJR_QTDCTR" )[3]	, TamSX3( "NJR_QTDCTR" )[1]	, TamSX3( "NJR_QTDCTR" )[2]	, PesqPict("NJR","NJR_QTDCTR") 	},;  //agio folha
					{STR0048 , "QTDWORK"	, TamSX3( "NJR_QTDCTR" )[3]	, TamSX3( "NJR_QTDCTR" )[1]	, TamSX3( "NJR_QTDCTR" )[2]	, PesqPict("NJR","NJR_QTDCTR") 	},;  //agio folha
					{STR0049 , "TIPO_FIX"	, "C", 1	, 0	, "@!"	},;	//"Tipo Fixação"
					{STR0044 , "NJR_DATA"	, TamSX3( "NJR_DATA" )[3]	, TamSX3( "NJR_DATA" )[1]	, TamSX3( "NJR_DATA" )[2]	, PesqPict("NJR","NJR_DATA") 	},; //agio cor
					{STR0045 , "NNY_DTLFIX"	, TamSX3( "NNY_DTLFIX" )[3]	, TamSX3( "NNY_DTLFIX" )[1]	, TamSX3( "NNY_DTLFIX" )[2]	, PesqPict("NNY","NNY_DTLFIX") 	},; //agio cor
					{STR0046 , "NNY_DATINI"	, TamSX3( "NNY_DATINI" )[3]	, TamSX3( "NNY_DATINI" )[1]	, TamSX3( "NNY_DATINI" )[2]	, PesqPict("NNY","NNY_DATINI") 	},; //agio hvi
					{STR0047 , "NNY_DATFIM" , TamSX3( "NNY_DATFIM" )[3]	, TamSX3( "NNY_DATFIM" )[1]	, TamSX3( "NNY_DATFIM" )[2]	, PesqPict("NNY","NNY_DATFIM") 	}}  //ValorBase */

	//coloca a quantidade de tamanho padrao
	aWidthColum := {2,2,5,10,3,10,10,3,10,3,20,5,10,15,10,10,10,2,8,8,8,8} //fixando o tamanho das colunas

	//monta a lista de componentes
	fCompDisp(@aWidthColum, _cFiltro)

	Processa({|| _cTabCtr := MontaTabel(_aCpsBrowCt, {{"", "NJR_FILIAL+NJR_CODCTR+NNY_ITEM+FIX_STATUS"}})},STR0011)

	Processa({|| fLoadDados(_cFiltro)},STR0010)

	//atalho de pesquisa
	SetKey( VK_F12, { || OGC04F12(.t.) } )

	//Criando o Browser de Visualização
	_oBrowse := FWMBrowse():New()
    _oBrowse:SetAlias(_cTabCtr)
    _oBrowse:SetDescription( STR0006 )
    _oBrowse:DisableDetails()
    _oBrowse:SetMenuDef( "OGC004" ) //verifica para coloca as opções de menu aqui - fixar, contrato, etc.
    _oBrowse:SetProfileID("OGC004BRW1")

    //legenda
    _oBrowse:AddLegend( "FIX_STATUS == 'P'", "RED"    , STR0012) //"À Fixar"
    _oBrowse:AddLegend( "FIX_STATUS == 'I'", "YELLOW" , STR0013) //"Fixação Parcial"
	_oBrowse:AddLegend( "FIX_STATUS == 'F'", "GREEN"  , STR0014) //"Fixado"
	_oBrowse:AddLegend( "FIX_STATUS == 'T'", "ORANGE" , STR0015) //"Trabalhando"

    For nCont := 2  to Len(_aCpsBrowCt) //desconsiderar STATUS e Tipo
        if substr(_aCpsBrowCt[nCont][2], 1, 3) <> "CEX" //campos de excessao
	        _oBrowse:AddColumn( {_aCpsBrowCt[nCont][1]  , &("{||"+_aCpsBrowCt[nCont][2]+"}") ,_aCpsBrowCt[nCont][3],_aCpsBrowCt[nCont][6],iif(_aCpsBrowCt[nCont][3] == "N",2,1),_aCpsBrowCt[nCont][4],_aCpsBrowCt[nCont][5],.f.} )
	        if _aCpsBrowCt[nCont][2] != "NNY_MESEMB"
	        	aADD(aFilBrowCtr,  {_aCpsBrowCt[nCont][2], _aCpsBrowCt[nCont][1], _aCpsBrowCt[nCont][3], _aCpsBrowCt[nCont][4], _aCpsBrowCt[nCont][5], _aCpsBrowCt[nCont][6] } )
	        endif
	    endif
    Next nCont

    _oBrowse:SetWidthColumns(aWidthColum)
    _oBrowse:SetFieldFilter(aFilBrowCtr)
    _oBrowse:Activate()

Return .t.

/*{Protheus.doc} MenuDef
Define as operações que serão realizadas pela aplicação
@author 	ana.olegini
@since 		13/03/2017
@version 	1.0
@return 	aRotina , array contendo as operações
*/
Static Function MenuDef()
	Local aRotina 	:= {}

	aAdd( aRotina, { STR0018 , "OGC004FIXA()" , 0, 4, 0, .f. } ) //"Fixar Contrato"
	aAdd( aRotina, { STR0055 , "OGC004VIEW()" , 0,2, 0, .f. } ) //Aprovar fixação
	aAdd( aRotina, { STR0025 , "OGC004FXOK()" , 0, 4, 0, .f. } ) //Aprovar fixação
	aAdd( aRotina, { STR0051 , "OGC004CFIX((_cTabCtr)->NJR_FILIAL , (_cTabCtr)->NJR_CODCTR, (_cTabCtr)->NNY_ITEM)" , 0, 4, 0, .f. } ) // # "Cancelar Fixação"
	aAdd( aRotina, { STR0056 , "OGC004AGLU()" , 0, 4, 0, .f. } ) //"Fixar Contrato"
Return( aRotina )

/*{Protheus.doc} fCompDisp
Lista os componentes Passíveis de Exibição
@author jean.schulze
@since 09/10/2017
@version undefined
@param aWidthColum, array, descricao
@param cFiltro, characters, descricao
@type function
*/
Static Function fCompDisp(aWidthColum, cFiltro)
	Local cAliasNK7 := GetNextAlias()

	//trata o filtro
	cFiltro := "%" + cFiltro + "%"

	BeginSql Alias cAliasNK7

		SELECT NK7.NK7_CODCOM, NK7.NK7_DESABR, NK7.NK7_CALCUL, NK7.NK7_HEDGE
		FROM %Table:NK7% NK7
	    WHERE NK7.%notDel%
	      AND NK7.NK7_ATIVO   = "S"
	      AND NK7.NK7_FIXAVE  = "0"
	      AND (NK7.NK7_CALCUL = "P" OR NK7.NK7_CALCUL = "C" OR (NK7.NK7_CALCUL = "R" AND  NK7.NK7_TIPPRC = "2" ) )
		    //  %exp:cFiltro%
		GROUP BY NK7.NK7_CODCOM, NK7.NK7_DESABR, NK7.NK7_CALCUL, NK7.NK7_HEDGE
		ORDER BY NK7.NK7_CODCOM

	EndSQL

	//apropriação de dados
	DbselectArea( cAliasNK7 )
	DbGoTop()
	While ( cAliasNK7 )->( !Eof() )
		aadd(_aCpsBrowCt, {STR0020 + alltrim((cAliasNK7)->NK7_DESABR)  		, "CMP"+(cAliasNK7)->NK7_CODCOM		, "N",TamSx3("NKA_VLRCOM")[1],TamSx3("NKA_VLRCOM")[2], PesqPict('NKA', 'NKA_VLRCOM')} ) //coloca a descrição da moeda e UM
		aadd(aWidthColum,6)

		if (cAliasNK7)->NK7_CALCUL <> "R"		    
			aAdd(_aCpsBrowCt, {STR0019 + alltrim((cAliasNK7)->NK7_DESABR)  	, "CMP"+(cAliasNK7)->NK7_CODCOM+"1" , "N",TamSx3("NN8_QTDFIX")[1],TamSx3("NN8_QTDFIX")[2], PesqPict('NN8', 'NN8_QTDFIX')} )	//" Qtd Fix"
			aAdd(_aCpsBrowCt, {STR0021 + alltrim((cAliasNK7)->NK7_DESABR) 	, "CMP"+(cAliasNK7)->NK7_CODCOM+"2" , "N",TamSx3("NN8_QTDFIX")[1],TamSx3("NN8_QTDFIX")[2], PesqPict('NN8', 'NN8_QTDFIX')} )	//" Qtd Fix"
			If (cAliasNK7)->NK7_HEDGE = "1" //Sim    
				aAdd(_aCpsBrowCt, {"ORDEM " + alltrim((cAliasNK7)->NK7_DESABR) 	, "CMP"+(cAliasNK7)->NK7_CODCOM+"6" , "C" ,TamSx3("N7C_TIPORD")[1],TamSx3("N7C_TIPORD")[2], PesqPict('N7C', 'N7C_TIPORD')} )	//" Tipo de Ordem"
			EndIf			 
			aAdd(aWidthColum,6)
			aAdd(aWidthColum,6)

			//tratado para não exbir os dados
			aAdd(_aCpsBrowCt, {STR0022 + alltrim((cAliasNK7)->NK7_DESABR)   , "CEX"+(cAliasNK7)->NK7_CODCOM+"3" , "C",TamSx3("N7C_UMCOM")[1],TamSx3("N7C_UMCOM")[2], PesqPict('N7C', 'N7C_UMCOM')} )	//" Qtd Fix"
			aAdd(_aCpsBrowCt, {STR0023 + alltrim((cAliasNK7)->NK7_DESABR)   , "CEX"+(cAliasNK7)->NK7_CODCOM+"4" , "N",TamSx3("N7C_MOEDCO")[1],TamSx3("N7C_MOEDCO")[2], PesqPict('N7C', 'N7C_MOEDCO')} )	//" Qtd Fix"
			aAdd(_aCpsBrowCt, {STR0024 + alltrim((cAliasNK7)->NK7_DESABR)   , "CEX"+(cAliasNK7)->NK7_CODCOM+"5" , "N",TamSx3("N7C_TXCOTA")[1],TamSx3("N7C_TXCOTA")[2], PesqPict('N7C', 'N7C_TXCOTA')} )	//" Qtd Fix"

		endif

		( cAliasNK7 )->( dbSkip() )
	enddo

return(.t.)

/*{Protheus.doc} fLoadDados
Carrega os dados da Tabela Temporária
@author jean.schulze
@since 09/10/2017
@version undefined
@param cFiltro, characters, descricao
@type function
*/
Static Function fLoadDados(cFiltro)
	Local nQtdFixTot := 0
	Local cAliasNJR  := GetNextAlias()
	Local cAliasN7M  := GetNextAlias()
	Local cAliasN79  := GetNextAlias()
	Local cAliasN7C  := GetNextAlias()
	Local lFixPar    := .f. //se tem fixação
	Local nDecCompon := TamSx3('N7C_VLRCOM')[2]
	Local dValorComp := 0
	Local dValor     := 0
	Local aCompTrab  := {} //componentes trabalhando
	Local nPos       := 0
	Local nQtdWork   := 0
	
	//limpa a tabela temporária
	DbSelectArea((_cTabCtr))
	DbGoTop()
	If DbSeek((_cTabCtr)->NJR_FILIAL+(_cTabCtr)->NJR_CODCTR+(_cTabCtr)->NNY_ITEM)
		While !(_cTabCtr)->(Eof())

			If RecLock((_cTabCtr),.f.)
				(_cTabCtr)->(DbDelete())
				(_cTabCtr)->(MsUnlock())
			EndIf

			(_cTabCtr)->( dbSkip() )
		EndDo
	EndIF

	cFiltro := "%" + cFiltro + "%"

	//monta a query de busca
	BeginSql Alias cAliasNJR

		SELECT NJR.*, NNY.*
		  FROM %Table:NJR% NJR
		  INNER JOIN %Table:NNY% NNY ON  NNY.NNY_FILIAL = NJR.NJR_FILIAL
		                             AND NNY.NNY_CODCTR = NJR.NJR_CODCTR
		                             AND NNY.%notDel%
		WHERE NNY.%notDel%
		      %exp:cFiltro%
		ORDER BY NJR.NJR_CODCTR

	EndSQL

	//apropriação de dados
	DbselectArea( cAliasNJR )
	DbGoTop()
	While ( cAliasNJR )->( !Eof() )

	    nQtdFixTot := 0 //reset value
	    nQtdWork   := 0
	    aCompTrab  := {} //reset
	    
	    /*Verifica as fixações Trabalhando*/
		BeginSql Alias cAliasN79

			SELECT N79.N79_FILIAL, N79.N79_CODNGC, N79.N79_VERSAO, N79.N79_QTDNGC, N79.N79_DATA, N7A.N7A_CODCAD, N79.N79_FIXAC
		  	  FROM %Table:N79% N79 
		  	  INNER JOIN %Table:N7A% N7A ON  N7A.N7A_FILIAL = N79.N79_FILIAL
		  	  							 AND N7A.N7A_CODNGC = N79.N79_CODNGC
		  	  							 AND N7A.N7A_VERSAO = N79.N79_VERSAO
		  	  							 AND N7A.N7A_USOFIX <> "LBNO" //somente os que estão de fato no negócio.
			WHERE N79.%notDel%
			  AND N79.N79_FILIAL = %exp:(cAliasNJR)->NJR_FILIAL%
			  AND N79.N79_CODCTR = %exp:(cAliasNJR)->NJR_CODCTR%
			  AND N7A.N7A_CODCAD = %exp:(cAliasNJR)->NNY_ITEM%
		 	  AND N79.N79_TIPO   = "2" //fixação
		 	  AND N79.N79_STATUS = 2 //diferente de aprovado ou cancelado
		 	  	    			         		           
		EndSQL
		
		//apropriação de dados
		DbselectArea( cAliasN79 )
		DbGoTop()
		if ( cAliasN79 )->( !Eof() ) //não possso ter mais de 1 negócio em aberto
			
			Reclock(_cTabCtr, .T.)
			
			(_cTabCtr)->FIX_STATUS  := "T" //Trabalhando
			(_cTabCtr)->NJR_FILIAL 	:= (cAliasNJR)->NJR_FILIAL
			(_cTabCtr)->NNY_ITEM	:= (cAliasNJR)->NNY_ITEM
			(_cTabCtr)->NNY_MESEMB	:= (cAliasNJR)->NNY_MESEMB
			(_cTabCtr)->TIPO_CTR 	:=  iif((cAliasNJR)->NJR_TIPO == "1", "C", "V")
			(_cTabCtr)->NJR_CODCTR 	:= (cAliasNJR)->NJR_CODCTR
			(_cTabCtr)->NJR_CODNGC 	:= (cAliasN79)->N79_CODNGC
			(_cTabCtr)->NJR_VERSAO 	:= (cAliasN79)->N79_VERSAO
			(_cTabCtr)->NJR_CODENT 	:= (cAliasNJR)->NJR_CODENT
			(_cTabCtr)->NJR_LOJENT 	:= (cAliasNJR)->NJR_LOJENT
			(_cTabCtr)->NJR_NOMENT 	:= POSICIONE('NJ0',1,XFILIAL('NJ0')+(cAliasNJR)->NJR_CODENT+(cAliasNJR)->NJR_LOJENT,'NJ0_NOME')
			(_cTabCtr)->NJR_CODSAF 	:= (cAliasNJR)->NJR_CODSAF
			(_cTabCtr)->NJR_CODPRO 	:= (cAliasNJR)->NJR_CODPRO
			(_cTabCtr)->NJR_DESPRO 	:= Posicione('SB1',1,xFilial('SB1')+(cAliasNJR)->NJR_CODPRO,'B1_DESC')
			(_cTabCtr)->NJR_DATA 	:= StoD((cAliasN79)->N79_DATA)
			(_cTabCtr)->QTDWORK   	:= (cAliasN79)->N79_QTDNGC
			(_cTabCtr)->NJR_QTDCTR 	:= (cAliasNJR)->NNY_QTDINT
			(_cTabCtr)->NNY_DATINI 	:= StoD((cAliasNJR)->NNY_DATINI)
			(_cTabCtr)->NNY_DATFIM 	:= StoD((cAliasNJR)->NNY_DATFIM)
			(_cTabCtr)->NNY_DTLFIX 	:= StoD((cAliasNJR)->NNY_DTLFIX)
					
			if (cAliasN79)->N79_FIXAC == "1" //Preço
				nQtdWork             := (cAliasN79)->N79_QTDNGC //é fixação de preço 
				nQtdFixTot           += (cAliasN79)->N79_QTDNGC
				(_cTabCtr)->TIPO_FIX := "P"
			else
				(_cTabCtr)->TIPO_FIX := "C"
			endif
			
			//pega os valores 
			BeginSql Alias cAliasN7C
	
				SELECT N7C.*      
				  FROM %Table:N7C% N7C		
				 WHERE N7C.%notDel%
				   AND N7C_FILIAL = %exp:(cAliasN79)->N79_FILIAL%
				   AND N7C_CODNGC = %exp:(cAliasN79)->N79_CODNGC%
				   AND N7C_VERSAO = %exp:(cAliasN79)->N79_VERSAO%
				   AND N7C_CODCAD = %exp:(cAliasN79)->N7A_CODCAD% 
				   AND N7C_QTAFIX > 0 //somente o que teve quantidade			
				 ORDER BY N7C_ORDEM
						         		           
			EndSQL
			
			DbselectArea( cAliasN7C )
			DbGoTop()
			while ( cAliasN7C )->( !Eof() )
				if ASCAN(_aCpsBrowCt, {|x| AllTrim(x[2]) == "CMP"+(cAliasN7C)->N7C_CODCOM}) > 0 //verifica se existe o componente
					
					&("(_cTabCtr)->CMP"+(cAliasN7C)->N7C_CODCOM ) := (cAliasN7C)->N7C_VLRCOM
					
					//include info
										
					if (cAliasN7C)->N7C_TPCALC <> "R"

						aAdd(aCompTrab, {(cAliasN7C)->N7C_CODCOM, (cAliasN7C)->N7C_VLRCOM, (cAliasN7C)->N7C_QTAFIX, (cAliasN7C)->N7C_TXCOTA, (cAliasN7C)->N7C_UMCOM, (cAliasN7C)->N7C_MOEDCO })
												
						&("(_cTabCtr)->CMP"+(cAliasN7C)->N7C_CODCOM +"1") := (cAliasN7C)->N7C_QTAFIX
						&("(_cTabCtr)->CEX"+(cAliasN7C)->N7C_CODCOM +"3") := (cAliasN7C)->N7C_UMCOM
						&("(_cTabCtr)->CEX"+(cAliasN7C)->N7C_CODCOM +"4") := (cAliasN7C)->N7C_MOEDCO
						&("(_cTabCtr)->CEX"+(cAliasN7C)->N7C_CODCOM +"5") := (cAliasN7C)->N7C_TXCOTA

						If ASCAN(_aCpsBrowCt, {|x| AllTrim(x[2]) == "CMP"+(cAliasN7C)->N7C_CODCOM +"6"}) > 0
							&("(_cTabCtr)->CMP"+(cAliasN7C)->N7C_CODCOM +"6") := (cAliasN7C)->N7C_TIPORD
						EndIf	
					
					endif
					
				endif
				(cAliasN7C)->(dbSkip())
			enddo
			(cAliasN7C)->(dbCloseArea())
			
			MsUnlock()
			
			(cAliasN79)->(dbSkip())		
		endif
		(cAliasN79)->(dbCloseArea())

		/*Busca os componentes que tem fixações de preço dinamicamente*/
		dbSelectArea( "NN8" )
		NN8->( dbSetOrder( 2 ) ) //buscando as fixaçoes firmes
		if NN8->( dbSeek( (cAliasNJR)->NJR_FILIAL + (cAliasNJR)->NJR_CODCTR + '1' ) ) /*só as firmes*/
			While !( Eof() ) .And. NN8->( NN8_FILIAL ) + NN8->( NN8_CODCTR ) + '1' ==  (cAliasNJR)->NJR_FILIAL + (cAliasNJR)->NJR_CODCTR + '1'
			    if NN8->( NN8_CODCAD ) == (cAliasNJR)->NNY_ITEM
			    	nQtdFixTot += NN8 ->NN8_QTDFIX
			    endif
				NN8->( dbSkip() )
			EndDo
		endif


		Reclock(_cTabCtr, .T.)

			(_cTabCtr)->NJR_FILIAL 	:= (cAliasNJR)->NJR_FILIAL
			(_cTabCtr)->NNY_ITEM	:= (cAliasNJR)->NNY_ITEM
			(_cTabCtr)->NNY_MESEMB	:= (cAliasNJR)->NNY_MESEMB
			(_cTabCtr)->TIPO_CTR 	:=  iif((cAliasNJR)->NJR_TIPO == "1", "C", "V")
			(_cTabCtr)->NJR_CODCTR 	:= (cAliasNJR)->NJR_CODCTR
			(_cTabCtr)->NJR_CODNGC 	:= (cAliasNJR)->NJR_CODNGC
			(_cTabCtr)->NJR_VERSAO 	:= (cAliasNJR)->NJR_VERSAO
			(_cTabCtr)->NJR_CODENT 	:= (cAliasNJR)->NJR_CODENT
			(_cTabCtr)->NJR_LOJENT 	:= (cAliasNJR)->NJR_LOJENT
			(_cTabCtr)->NJR_NOMENT 	:= POSICIONE('NJ0',1,XFILIAL('NJ0')+(cAliasNJR)->NJR_CODENT+(cAliasNJR)->NJR_LOJENT,'NJ0_NOME')
			(_cTabCtr)->NJR_CODSAF 	:= (cAliasNJR)->NJR_CODSAF
			(_cTabCtr)->NJR_CODPRO 	:= (cAliasNJR)->NJR_CODPRO
			(_cTabCtr)->NJR_DESPRO 	:= Posicione('SB1',1,xFilial('SB1')+(cAliasNJR)->NJR_CODPRO,'B1_DESC')
			(_cTabCtr)->QTDAFIXAR	:= (cAliasNJR)->NNY_QTDINT - nQtdFixTot
			(_cTabCtr)->NJR_DATA 	:= StoD((cAliasNJR)->NJR_DATA)
			(_cTabCtr)->NJR_QTDCTR 	:= (cAliasNJR)->NNY_QTDINT
			(_cTabCtr)->QTDWORK   	:= nQtdWork
			(_cTabCtr)->NNY_DATINI 	:= StoD((cAliasNJR)->NNY_DATINI)
			(_cTabCtr)->NNY_DATFIM 	:= StoD((cAliasNJR)->NNY_DATFIM)
			(_cTabCtr)->NNY_DTLFIX 	:= StoD((cAliasNJR)->NNY_DTLFIX)

		lFixPar  := .f.


		/**Busca os dados*/
		//Realiza a Busca nas Fixações de componente
		BeginSql Alias cAliasN7M
			SELECT N7C_CODCOM, N7C_TPCALC, N7C_UMCOM, N7C_MOEDCO, SUM(N7C_TXCOTA * N7M_QTDFIX) N7C_TXCOTA, SUM(N7M_QTDFIX) N7M_QTDFIX, SUM(N7M_VALOR * N7M_QTDFIX ) N7M_VALOR
			  FROM %Table:N7C% N7C
			  INNER JOIN %Table:N79% N79 ON  N7C.N7C_FILIAL = N79.N79_FILIAL
	                                     AND N7C.N7C_CODNGC = N79.N79_CODNGC
	                                     AND N7C.N7C_VERSAO = N79.N79_VERSAO
	                                     AND N79.%notDel%
			  LEFT JOIN %Table:N7M% N7M ON  N7C.N7C_FILIAL  = N7M.N7M_FILIAL
	                                     AND N7C.N7C_CODNGC = N7M.N7M_CODNGC
	                                     AND N7C.N7C_VERSAO = N7M.N7M_VERSAO
	                                     AND N7C.N7C_CODCAD = N7M.N7M_CODCAD
	                                     AND N7C.N7C_CODCOM = N7M.N7M_CODCOM
	                                     AND N7M.%notDel%
			WHERE N7C.%notDel%
			  AND N79.N79_FILIAL = %exp:(cAliasNJR)->NJR_FILIAL%
			  AND N79.N79_CODCTR = %exp:(cAliasNJR)->NJR_CODCTR%
			  AND N7C.N7C_CODCAD = %exp:(cAliasNJR)->NNY_ITEM%
			  AND (N7C.N7C_TPCALC = "P" OR  N7C.N7C_TPCALC = "C" OR (N7C.N7C_TPCALC = "R" AND N7C.N7C_TPPREC = '2')) //somente custo e preço
	        GROUP BY N7C_CODCOM, N7C_TPCALC , N7C_UMCOM, N7C_MOEDCO
	        ORDER BY N7C_TPCALC //importante para montar o preço médio

		EndSQL

		//apropriação de dados
		DbselectArea( cAliasN7M )
		DbGoTop()
		While ( cAliasN7M )->( !Eof() )

			if ASCAN(_aCpsBrowCt, {|x| AllTrim(x[2]) == "CMP"+(cAliasN7M)->N7C_CODCOM}) > 0 //verifica se existe o componente

				if (cAliasN7M)->N7C_TPCALC == "R" //se é preço - sempre a ultima interação
					//forma o preço
					dValor := 0

					DbselectArea( "N75" )
					DbSetOrder( 1 )
					DbGoTop()
					If dbSeek( xFilial( "N75" ) +  (cAliasN7M)->N7C_CODCOM )
						While !N75->( EoF() ) .And. N75->( N75_FILIAL + N75_CODCOM ) == xFilial( "N75" ) + (cAliasN7M)->N7C_CODCOM
							//tem o componente
							if  ASCAN(_aCpsBrowCt, {|x| AllTrim(x[2]) == "CMP"+N75->N75_CODCOP}) > 0
								//vamos colocar na unidade de medida do componente resultado
								dValorComp := Round(OGX700UMVL(&("(_cTabCtr)->CMP"+N75->N75_CODCOP ), &("(_cTabCtr)->CEX"+N75->N75_CODCOP +"3"),(cAliasN7M)->N7C_UMCOM ) ,nDecCompon )

								//vamos aplicar a cotação
								if (cAliasN7M)->N7C_MOEDCO  <> &("(_cTabCtr)->CEX"+N75->N75_CODCOP +"4")
									if &("(_cTabCtr)->CEX"+N75->N75_CODCOP +"4") > 1 //moeda corrente
										dValorComp := Round(dValorComp * &("(_cTabCtr)->CEX"+N75->N75_CODCOP +"5") ,nDecCompon )
									else
										dValorComp := Round(dValorComp / &("(_cTabCtr)->CEX"+N75->N75_CODCOP +"5") ,nDecCompon ) //retornamos na cotacao
									endif
								endif

								dValor += iif(N75->( N75_OPERAC) == "1", 1, -1) * dValorComp //fazer tratamento de unidade de medida
							endif
							N75->(dbSkip())
						enddo
					endif
							
					&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM ) := dValor //APROPRIA O VALOR DO COMPONENTE

				else
					&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM )     := (cAliasN7M)->N7M_VALOR / (cAliasN7M)->N7M_QTDFIX
					&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM +"1") := (cAliasN7M)->N7M_QTDFIX
					&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM +"2") := (cAliasNJR)->NNY_QTDINT - (cAliasN7M)->N7M_QTDFIX
					&("(_cTabCtr)->CEX"+(cAliasN7M)->N7C_CODCOM +"3") := (cAliasN7M)->N7C_UMCOM
					&("(_cTabCtr)->CEX"+(cAliasN7M)->N7C_CODCOM +"4") := (cAliasN7M)->N7C_MOEDCO
					&("(_cTabCtr)->CEX"+(cAliasN7M)->N7C_CODCOM +"5") := (cAliasN7M)->N7C_TXCOTA / (cAliasN7M)->N7M_QTDFIX
					
					if (nPos := ASCAN(aCompTrab, {|x| AllTrim(x[1]) == (cAliasN7M)->N7C_CODCOM})) > 0 //atribuindo os valores trabalhando
						&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM )     := (&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM ) + ( aCompTrab[nPos][2] * aCompTrab[nPos][3])) / (&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM +"1") + (aCompTrab[nPos][3])) //média ponderada valor
						&("(_cTabCtr)->CEX"+(cAliasN7M)->N7C_CODCOM +"5") := (&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM ) + ( aCompTrab[nPos][4] * aCompTrab[nPos][3])) / (&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM +"1") + (aCompTrab[nPos][3])) //média ponderada cotação
						&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM +"1") +=  aCompTrab[nPos][3]
						&("(_cTabCtr)->CMP"+(cAliasN7M)->N7C_CODCOM +"2") -=  aCompTrab[nPos][3] //menos a quantidade do trabalhando
					endif
						
					if (cAliasN7M)->N7M_QTDFIX > 0 //verifica se tem uma fixação parcial
						lFixPar := .t.
					endif
				endif
			endif

			(cAliasN7M)->(dbSkip())
		enddo
		
		(cAliasN7M)->(dbCloseArea())
		
		//verifica se o status ainda é à fixar
		if !lFixPar .and. len(aCompTrab) > 0
			 For nPos := 1 to Len(aCompTrab)
			 	&("(_cTabCtr)->CMP"+aCompTrab[nPos][1] )     := aCompTrab[nPos][2]
				&("(_cTabCtr)->CMP"+aCompTrab[nPos][1] +"1") := aCompTrab[nPos][3]
				&("(_cTabCtr)->CMP"+aCompTrab[nPos][1] +"2") := (cAliasNJR)->NNY_QTDINT - aCompTrab[nPos][3]
				&("(_cTabCtr)->CEX"+aCompTrab[nPos][1] +"3") := aCompTrab[nPos][5]
				&("(_cTabCtr)->CEX"+aCompTrab[nPos][1] +"4") := aCompTrab[nPos][6]
				&("(_cTabCtr)->CEX"+aCompTrab[nPos][1] +"5") := aCompTrab[nPos][4]				
			 Next nPos
			 
			 lFixPar := .t. //tem um negócio trabalhando
		endif

		if (_cTabCtr)->QTDAFIXAR == 0
		   (_cTabCtr)->FIX_STATUS := "F" //fixado
		elseif lFixPar
		   (_cTabCtr)->FIX_STATUS := "I" //Fixado parcial
		else
		   (_cTabCtr)->FIX_STATUS := "P" //à fixar
		endif

		MsUnlock()
		
		
		
	(cAliasNJR)->(dbSkip())

	enddo

	(cAliasNJR)->(dbCloseArea())

Return(.t.)

/** {Protheus.doc} SetDataBlc
Função que monta as Temp-Tables da Rotina
@param:     Nil
@return:    boolean - True ou False
@author:    Equipe Agroindustria
@since:     24/07/2017
@Uso:       OGC040 - Consulta de Blocos/Fardos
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
	cFiltro  =  "  AND NJR.NJR_FILIAL >= '" + MV_PAR01  + "'"
	cFiltro +=  "  AND NJR.NJR_FILIAL <= '" + MV_PAR02  + "'"
	cFiltro +=  "  AND NJR.NJR_CODCTR >= '" + MV_PAR03  + "'"
	cFiltro +=  "  AND NJR.NJR_CODCTR <= '" + MV_PAR04  + "'"
	cFiltro +=  "  AND NJR.NJR_CODENT >= '" + MV_PAR05  + "'"
	cFiltro +=  "  AND NJR.NJR_LOJENT >= '" + MV_PAR06  + "'"
	cFiltro +=  "  AND NJR.NJR_CODENT <= '" + MV_PAR07  + "'"
	cFiltro +=  "  AND NJR.NJR_LOJENT <= '" + MV_PAR08  + "'"
	cFiltro +=  "  AND NJR.NJR_CODSAF >= '" + MV_PAR09  + "'"
	cFiltro +=  "  AND NJR.NJR_CODSAF <= '" + MV_PAR10  + "'"
	cFiltro +=  "  AND NJR.NJR_CODPRO >= '" + MV_PAR11  + "'"
	cFiltro +=  "  AND NJR.NJR_CODPRO <= '" + MV_PAR12  + "'"
	cFiltro +=  "  AND NJR.NJR_TABELA >= '" + MV_PAR13  + "'"
	cFiltro +=  "  AND NJR.NJR_TABELA <= '" + MV_PAR14  + "'"

	if !Empty(MV_PAR15)
		cFiltro +=  "  AND NJR.NJR_DATA   >= '" + dTOs(MV_PAR15)  + "'"
	endif

	if !Empty(MV_PAR16)
		cFiltro +=  "  AND NJR.NJR_DATA   <= '" + dTOs(MV_PAR16)  + "'"
	endif

	if !Empty(MV_PAR17)
		cFiltro +=  "  AND NNY.NNY_DTLFIX >= '" + dTOs(MV_PAR17)  + "'"
	endif

	if !Empty(MV_PAR18)
		cFiltro +=  "  AND NNY.NNY_DTLFIX <= '" + dTOs(MV_PAR18)  + "'"
	endif
	
	cFiltro +=  "  AND NJR.NJR_CODNGC <> ''" //força para mostrar somente aqueles pelo processo novo
return cFiltro

/*{Protheus.doc} OGC04F12
Reexecuta o Filtro de Busca
@author jean.schulze
@since 09/10/2017
@version undefined
@type function
*/
Function OGC04F12(lPergunta)
	// Abre a tela de parâmetros de perguntas
	If lPergunta .and. !Pergunte(STR0001, .T.)
		Return
	EndIf

	//monta filtro
	_cFiltro := fMntFiltro() //apropria filtro

	//limpa o filtro
	_oBrowse:oFwFilter:CleanFilter(.T.)

	//-- Carrega dados e cria arquivos temporários
	Processa( { || fLoadDados(_cFiltro) }, STR0010)	//"Aguarde..."

	_oBrowse:UpdateBrowse()

Return(.t.)

/*{Protheus.doc} OGC004FXOK
Aprovação de Fixação
@author jean.schulze
@since 09/10/2017
@version undefined
@type function
*/
Function OGC004FXOK()

	//verifica se é fixação que está trabalhando
	if (_cTabCtr)->FIX_STATUS == "T"
		
		DbselectArea( "N79" )
		DbSetOrder( 1 )
		DbGoTop()
		
		If N79->(dbSeek( (_cTabCtr)->NJR_FILIAL + (_cTabCtr)->NJR_CODNGC))
			if OGA700APVA()
				//reload de browser
				OGC04F12(.f.)							
			endif
		endif
	else //não se trata de fixação trabalhando
		Help( ,,STR0027,, STR0026, 1, 0 ) //"AJUDA"###"A Opção de Aprovação é somente para negócios com status 'Trabalhando'"
		return(.F.) 
	endif
		
return(.t.)

/*{Protheus.doc} OGC004FIXA
Tela para fixação de Preço/Componente
@author jean.schulze
@since 09/10/2017
@version undefined
@type function
/*/
Function OGC004FIXA()

	//verifica se é fixação que está trabalhando
	if (_cTabCtr)->FIX_STATUS $ "I|P"
		
		//posiciona no registro para fixar
		DbselectArea( "N79" )
		N79->(DbGoTop())
		N79->(dbSetOrder(1))
		if N79->(dbSeek((_cTabCtr)->NJR_FILIAL+(_cTabCtr)->NJR_CODNGC+(_cTabCtr)->NJR_VERSAO))
			OGA700FIXA((_cTabCtr)->NNY_ITEM)
		else
			Help( ,,STR0027,, STR0057, 1, 0 ) //"AJUDA"###"Registro Não Encontrado para Fixação"                                                                                                                                                                                                                                                                                                                                                                                                                              
			return(.F.) 
		endif	
		
		//reload de browser
		OGC04F12(.f.)	
	else
		//não se trata de fixação trabalhando
		Help( ,,STR0027,, STR0028, 1, 0 ) //"AJUDA"###"A Opção de Fixação é somente para contratos com Status 'Fixação Parcial e À Fixar'."                                                                                                                                                                                                                                                                                                                                                                                                                               
		return(.F.) 
	endif
		
return(.t.)

/*{Protheus.doc} OGC004VIEW
//Visualização de Fixações
@author jean.schulze
@since 14/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
function OGC004VIEW()
	Local cArea := GetArea()
	
	OGC050((_cTabCtr)->NJR_FILIAL, (_cTabCtr)->NJR_CODCTR, (_cTabCtr)->NNY_ITEM)
	
	//reload de browser
	OGC04F12(.f.)	
	
	Restarea(cArea)
return .t.

/*{Protheus.doc} OGC004AGLU
Chamada para operação de aglutinação
@author jean.schulze
@since 14/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
function OGC004AGLU()
	Local cArea := GetArea()
	
	OGX720((_cTabCtr)->NJR_FILIAL, (_cTabCtr)->NJR_CODCTR, (_cTabCtr)->NNY_ITEM)
	
	//reload de browser
	OGC04F12(.f.)	
	
	Restarea(cArea)
return .t.

/*{Protheus.doc} OGC004CFIX
//Apresenta o browse de cancelamento de fixação.
@author roney.maia
@since 23/10/2017
@version 1.0
@param cCodCtr, characters, Código do Contrato
@type function
*/
Function OGC004CFIX(cFilCtr, cCodCtr, cCodCad, lSeleciona, aStrs)
	Local aArea		:= GetArea()
	Local oExecView	:= FWViewExec():New()
	Local oView    	:= FWFormView():New()
	Local oModel	:= MPFormModel():New("OGC004CFIX", , , {|| .T.}) // Instancia um objeto model
	Local oStruFld  := FWFormModelStruct():New() // Instancia uma Struct do Tipo Model
	Local aButtons 	:= {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F., Nil},{.T., STR0052},{.F., Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} // # "Fechar"
	Local aListNgc  := {}
	Local cFiltDft  := "@ "
	Local nX        := 0
	Local cDescri   := ""
	Local cBtFechar := ""
	Local cBtOpcao  := ""
	Local cBtVisual := ""
	Local aButtons 	:= {}
	Local nCont     := 0
	Local aFilBrowRom := {}

	Private _oMBrwCFix 	:= FWMBrowse():New()
	Private _oFilBrw	:= Nil
	Private _cAliasBrw  := ""
	Private _aCpsBrow   := {}
	
	Default cCodCtr := ""
	Default lSeleciona := .F.
	Default aStrs := Nil
	
	cDescri   := IIF( !lSeleciona, STR0050, aStrs[1] )       // "Cancelamento de Fixação" / Selecionar a Fixação
	cTitulo   := IIF( !lSeleciona, STR0051, aStrs[1] )       //"Cancelamento de Fixação" / 
	cBtFechar := IIF( !lSeleciona, STR0052, aStrs[2] )       // Fechar
	cBtOpcao  := IIF( !lSeleciona, STR0053, aStrs[3] )       //Cancelar / Selecionar
	cBtVisual := IIF( !lSeleciona, STR0054, aStrs[4] )       //Visualizar
	aButtons  := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F., Nil},{.T., cBtFechar},{.F., Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} // # "Fechar"

	If !lSeleciona
	   aListNgc  := OGC004LIST(cFilCtr, cCodCtr, cCodCad)
	   _cAliasBrw  := "N79"
	   dbSelectArea( _cAliasBrw ) // Selecia o alias para realizar a ordenação anteriormente para utilização no browse
	   (_cAliasBrw)->(dbSetOrder(3)) // Seta a ordenacao por data
       if len(aListNgc) == 0 //não encontrou nada
          Help( ,,STR0027,, STR0058, 1, 0 )   //"Não existem negociações com saldo para cancelamento."                                                                                                                                                                                                                                                                                                                                                                                                                             
          RestArea(aArea)
          Return .F.

       elseif len(aListNgc) == 1 //somente 1
          dbSelectArea("N79")
          N79->(dbSetOrder(1)) 

          if N79->(dbSeek(aListNgc[1][1]+aListNgc[1][2]+aListNgc[1][3]))
             OGA700CANC()
          endif 
          RestArea(aArea)
          Return
       else //temos vários negócios
          //monta o filtro com somente os negócios selecionados
          for nX := 1 to len(aListNgc)
             if nX > 1
                cFiltDft += " OR "
             endif
             cFiltDft += " R_E_C_N_O_ = "+alltrim(str(aListNgc[nX][4]))
          next nX
		  _cAliasBrw := "N79" // Selecia o alias para realizar a ordenação anteriormente para utilização no browse
		  (_cAliasBrw)->(dbSetOrder(3)) // Seta a ordenacao por data
          cDescri := STR0050 // # "Cancelamento de Fixação"
          _oMBrwCFix:AddLegend( "N79_FIXAC=='1'", "BR_CINZA", X3CboxDesc( "N79_FIXAC", "1" )   ) //"Preço"
          _oMBrwCFix:AddLegend( "N79_FIXAC=='2'", "BR_VERDE", X3CboxDesc( "N79_FIXAC", "2" )   ) //"Componente"
       EndIf
    Else
	   _cAliasBrw  := GetNextAlias()
	   Processa({|| MntTabFix(cCodCTR, _cAliasBrw )  },"Consultando banco de dados") //"consultando"
    EndIF

	_oMBrwCFix:SetAlias( _cAliasBrw )
	_oMBrwCFix:SetDescription(cDescri)
	_oMBrwCFix:SetMenuDef("")
	_oMBrwCFix:DisableDetails()
	_oMBrwCFix:SetProfileId("OGC004CFIX")

	If .NOT. Empty(cCodCtr) .AND. !lSeleciona  // Se foi passado como parametro o contrato então adicionar o mesmo ao filtro
       _oMBrwCFix:AddButton(cBtOpcao , {|| Iif(OGA700CANC(), _oMBrwCFix:UpdateBrowse(), Nil)} , , 4) // # "Cancelar"
	   _oMBrwCFix:AddButton(cBtVisual, "OGA700VISU", , 2) // # "Visualizar"
	   If .NOT. Empty(cFiltDft) // Se foi passado como parametro o contrato então adicionar o mesmo ao filtro
	      _oMBrwCFix:SetFilterDefault(cFiltDft) // Seta o filtro
	   Else
	   	   _oMBrwCFix:SetFilterDefault("@ N79_CODCTR = '" + cCodCtr + "' AND N79_TIPO = '2' AND N79_STATUS = '3'") // Seta o filtro
	   EndIF
	Else
	   _oMBrwCFix:AddButton(cBtOpcao, {|| OGC004SLFX( oView ), oView:ButtonCancelAction() } , , 4) // # "Selecionar"
	   For nCont := 1  to Len(_aCpsBrow) -1
	       _oMBrwCFix:AddColumn( {_aCpsBrow[nCont][1]  , ;
	                             &("{||"+IIF(_aCpsBrow[nCont][3] == 'N', ;
	                             _aCpsBrow[nCont][2],;
	                             alltrim(_aCpsBrow[nCont][2]))+"}") ,;
	                             _aCpsBrow[nCont][3],;
	                             _aCpsBrow[nCont][6],;
	                             OGC100ALIN(_aCpsBrow[nCont][3]),;
	                             _aCpsBrow[nCont][4],;
	                             _aCpsBrow[nCont][5],;
	                             .f.} )
	        
	       aADD(aFilBrowRom,  {_aCpsBrow[nCont][2], _aCpsBrow[nCont][1], _aCpsBrow[nCont][3], _aCpsBrow[nCont][4], _aCpsBrow[nCont][5], _aCpsBrow[nCont][6] } )
	    Next nCont
	    _oMBrwCFix:SetFieldFilter(aFilBrowRom)
	EndIF
	
	oStruFld:AddField("FLDID", "FLDID", 'FLDID', 'C' , 6 , 0, , , , .T., , , .F., .T.) // Default Model Requerido
	oModel:AddFields("MODEL_FLD",/*cOwner*/,oStruFld,/*bPreValidacao*/,/*bPosValidacao*/,/*bCarga*/)
	oModel:GetModel("MODEL_FLD"):SetDescription(cDescri)// # "Cancelamento de Fixação" | Default Model Requerido
	oModel:SetPrimaryKey({"FLDID"}) // Default Model Requerido
	oModel:SetDescription(cDescri)   //Default Model Requerido 
							
	oView:SetModel(oModel) // Seta o modelo
	oView:AddOtherObject("VIEW_BROWSE", {|oPanel, oObj| _oMBrwCFix:SetOwner(oPanel), _oMBrwCFix:Activate(), _oFilBrw := _oMBrwCFix:FwFilter() }, {|| _oFilBrw:CleanFilter(), _oMBrwCFix:DeActivate()}) // Adiciona o componente browse	
	oView:CreateHorizontalBox( 'BOXBROWSE', 100 ) // Cria o box
	oView:SetOwnerView("VIEW_BROWSE", "BOXBROWSE") // Seta a view proprietária do box

	oExecView:SetView(oView) // Seta a view utilizada no ExecView
	oExecView:SetTitle(cTitulo) // # "Cancelamento de Fixação"
	oExecView:SetOperation(MODEL_OPERATION_INSERT) // Seta operação como inserção
	oExecView:SetReduction(10) // Percentual de redução da tela
	oExecView:SetButtons(aButtons)
	
	//oExecView:SetDescription(cDescri)
	
	oExecView:OpenView(.F.) // Abre a view
	
	RestArea(aArea)
Return

/*{Protheus.doc} OGC004LIST
Retorna os negócios que possuem saldo a cancelar
@author jean.schulze
@since 14/11/2017
@version 1.0
@return ${return}, ${return_description}
@param cFilCtr, characters, descricao
@param cCodCtr, characters, descricao
@param cCodCad, characters, descricao
@type function
*/
function OGC004LIST(cFilCtr, cCodCtr, cCodCad)
 	Local aListNgcs := {}
 	Local cAliasN79 := GetNextAlias()
 	Local lSaldo    := .f.
	
	BeginSql Alias cAliasN79

	   SELECT N79_FILIAL, N79_CODNGC, N79_VERSAO, N7A_CODCAD, N79_FIXAC , N79.R_E_C_N_O_ N79REC 
	  	  FROM %Table:N79% N79 
  	      INNER JOIN %Table:N7A% N7A ON  N7A.N7A_FILIAL = N79.N79_FILIAL
	  	  							 AND N7A.N7A_CODNGC = N79.N79_CODNGC
	  	  							 AND N7A.N7A_VERSAO = N79.N79_VERSAO
	  	  							 AND N7A.N7A_USOFIX <> "LBNO" //somente os que estão de fato no negócio.
		WHERE N79.%notDel%
		  AND N79.N79_FILIAL = %exp:cFilCtr% 
		  AND N79.N79_CODCTR = %exp:cCodCtr% 
		  AND N7A.N7A_CODCAD = %exp:cCodCad% 
	 	  AND N79.N79_TIPO  <= "2" //fixação e novo negócio
	 	  AND N79.N79_STATUS = "3"  //diferente de aprovado ou rejeitado
	 	  			         		           
	EndSQL
	
	DbselectArea( cAliasN79 )
	DbGoTop()
	while ( cAliasN79 )->( !Eof() )
		
		//reset
		lSaldo := .f.
		
		//verifica se tem saldo
		if ( cAliasN79 )->N79_FIXAC == "1" //preço
			if OGX700SLDP(( cAliasN79 )->N79_FILIAL, ( cAliasN79 )->N79_CODNGC, ( cAliasN79 )->N79_VERSAO, ( cAliasN79 )->N7A_CODCAD) > 0
				lSaldo := .t.
			endif
		else
			if OGX700SLDC(( cAliasN79 )->N79_FILIAL, ( cAliasN79 )->N79_CODNGC, ( cAliasN79 )->N79_VERSAO, ( cAliasN79 )->N7A_CODCAD) > 0
				lSaldo := .t.
			endif
		endif
		
		if lSaldo
			if ASCAN(aListNgcs, {|x| AllTrim(x[1]+x[2]+x[3]) == alltrim(( cAliasN79 )->N79_FILIAL+( cAliasN79 )->N79_CODNGC+( cAliasN79 )->N79_VERSAO)}) == 0
				aAdd(aListNgcs, {( cAliasN79 )->N79_FILIAL, ( cAliasN79 )->N79_CODNGC, ( cAliasN79 )->N79_VERSAO, ( cAliasN79 )->N79REC})
			endif	
		endif
	  	( cAliasN79 )->( dbSkip() )
	enddo
	( cAliasN79 )->( dbCloseArea() )
return aListNgcs




Function OGC004SLFX()
   __aFixacaoSelec := {(_cAliasBrw)->NN8_FILIAL, ; 
                      (_cAliasBrw)->NN8_CODCTR, ;
                      (_cAliasBrw)->NN8_CODCAD, ;
                      (_cAliasBrw)->NN8_CODNGC, ;
                      (_cAliasBrw)->NN8_VERSAO, ;
                      (_cAliasBrw)->NN8_ITEMFX, ;
                      (_cAliasBrw)->NN8_QTDFIX, ;
                      (_cAliasBrw)->NN8_VLRUNI, ;
                      (_cAliasBrw)->NN8_VLRTOT, ;
                      (_cAliasBrw)->NN8_RECNO }

Return .T.

/*
Função que monta as Temp-Tables da Rotina
@param:     Nil
@return:    cTabela
@author:    Daniel Maniglia
@since:    03/10/2017
@Uso:       OGC090 - Painel de comissão
*/
Static Function MntTabFix(cCodCtr, cTabela)
    Local lRet      := .F.
    Local nCont 	:= 0
	Local aStrTab 	:= {}	//Estrutura da tabela
	Local oArqTemp	:= Nil	//Objeto retorno da tabe
   

	//_aCpsBrow := {   --{STR0002      , "MARK"    	     , "C"                          , 1                         ,                           , "@!"},; //control utilização
	_aCpsBrow := { {AgrTitulo("NN8_FILIAL"), "NN8_FILIAL"    , TamSX3( "NN8_FILIAL" )[3]	, TamSX3( "NN8_FILIAL" )[1]	, TamSX3( "NN8_FILIAL" )[2]	, PesqPict("NN8", "NN8_FILIAL" ) },; //"Filial"
				   {AgrTitulo("NN8_CODCTR"), "NN8_CODCTR"    , TamSX3( "NN8_CODCTR" )[3]	, TamSX3( "NN8_CODCTR" )[1]	, TamSX3( "NN8_CODCTR" )[2]	, PesqPict("NN8", "NN8_CODCTR" ) },; //"Contrato"
				   {AgrTitulo("NN8_CODCAD"), "NN8_CODCAD"    , TamSX3( "NN8_CODCAD" )[3]	, TamSX3( "NN8_CODCAD" )[1]	, TamSX3( "NN8_CODCAD" )[2]	, PesqPict("NN8", "NN8_CODCAD" ) },; //"Cadência"
				   {AgrTitulo("NN8_CODNGC"), "NN8_CODNGC"    , TamSX3( "NN8_CODNGC" )[3]	, TamSX3( "NN8_CODNGC" )[1]	, TamSX3( "NN8_CODNGC" )[2]	, PesqPict("NN8", "NN8_CODNGC" ) },; //"Negociacao"
				   {AgrTitulo("NN8_VERSAO"), "NN8_VERSAO"    , TamSX3( "NN8_VERSAO" )[3]	, TamSX3( "NN8_VERSAO" )[1]	, TamSX3( "NN8_VERSAO" )[2]	, PesqPict("NN8", "NN8_VERSAO" ) },; //"Versão"
				   {AgrTitulo("NN8_ITEMFX"), "NN8_ITEMFX"    , TamSX3( "NN8_ITEMFX" )[3]	, TamSX3( "NN8_ITEMFX" )[1]	, TamSX3( "NN8_ITEMFX" )[2]	, PesqPict("NN8", "NN8_ITEMFX" ) },; //"Item fixação "
				   {AgrTitulo("NN8_DATA"  ), "NN8_DATA"      , TamSX3( "NN8_DATA"   )[3]	, TamSX3( "NN8_DATA"   )[1]	, TamSX3( "NN8_DATA"   )[2]	, PesqPict("NN8", "NN8_DATA"   ) },; //"Data fixação"
				   {AgrTitulo("NN8_QTDFIX"), "NN8_QTDFIX"    , TamSX3( "NN8_QTDFIX" )[3]	, TamSX3( "NN8_QTDFIX" )[1]	, TamSX3( "NN8_QTDFIX" )[2]	, PesqPict("NN8", "NN8_QTDFIX" ) },; //"Quantidade Fixada"
				   {AgrTitulo("NN8_VLRUNI"), "NN8_VLRUNI"    , TamSX3( "NN8_VLRUNI" )[3]	, TamSX3( "NN8_VLRUNI" )[1]	, TamSX3( "NN8_VLRUNI" )[2]	, PesqPict("NN8", "NN8_VLRUNI" ) },; //"Valor Unitário"
				   {AgrTitulo("NN8_VLRTOT"), "NN8_VLRTOT"    , TamSX3( "NN8_VLRTOT" )[3]	, TamSX3( "NN8_VLRTOT" )[1]	, TamSX3( "NN8_VLRTOT" )[2]	, PesqPict("NN8", "NN8_VLRTOT" ) },; //"Valor Total"
				   {AgrTitulo("NNY_QTDINT"), "NNY_QTDINT"    , TamSX3( "NNY_QTDINT" )[3]	, TamSX3( "NNY_QTDINT" )[1]	, TamSX3( "NNY_QTDINT" )[2]	, PesqPict("NNY", "NNY_QTDINT" ) },; //"Qtde Cadência"
				   {AgrTitulo("RECNO"     ), "NN8_RECNO"     , "N"	                        , 9	                        , 0	                        , "@!"                           } }  //Nr. Registro da NN8
    
    aIdxTab := {{"", "NN8_FILIAL+NN8_CODCTR+NN8_CODCAD+NN8_CODNGC+NN8_VERSAO+NN8_ITEMFX"}} 
	//Processa({|| __cTabRom := MontaTabel(aBrowRom, aIdx)}, "Criando tabela temporária") //"consultando"

    //-- Busca no aCpsBrow as propriedades para criar as colunas
    For nCont := 1 to Len(_aCpsBrow)
        aADD(aStrTab,{_aCpsBrow[nCont][2], _aCpsBrow[nCont][3], _aCpsBrow[nCont][4], _aCpsBrow[nCont][5] })
    Next nCont
   	
   	//-- A função AGRCRTPTB está no fonte AGRUTIL01 - Funções Genericas
    oArqTemp := AGRCRTPTB(cTabela, {aStrTab, aIdxTab})
    //--Monta a Query e executa a consuta.
    ConsultaFix(cCodCtr, aStrTab, cTabela )
    
    lRet := Select(cTabela) > 0

Return lRet 



/*/{Protheus.doc} ConsultaFix
//TODO Descrição auto-gerada.
@author marcelo.ferrari
@since 21/11/2017
@version 1.0
@return ${return}, ${return_description}
@param cCodCtr, characters, descricao
@param aStruTmp, array, descricao
@param cAliasTmp, characters, descricao
@type function
/*/
Static Function ConsultaFix( cCodCtr, aStruTmp, cAliasTmp )
   Local cQuery := ""
   Local cAliasBrw := ""
   
   cQuery := "SELECT NN8_FILIAL, NN8_CODCTR, NN8_CODCAD, " + ; 
                   " NN8_CODNGC, NN8_VERSAO,  NN8_ITEMFX, " + ;
                   " NN8_DATA, NN8_QTDFIX, NN8_VLRUNI, NN8_VLRTOT, " + ;
	               " NNY_QTDINT, NN8.R_E_C_N_O_ NN8_RECNO " + ;
             "FROM " + RetSqlName("NN8") + " NN8 " + ; 
             " INNER JOIN " + RetSqlName("NNY") + " NNY ON NNY.NNY_FILIAL = '" + fwxFilial("NNY") + "' " + ;
                                                     " AND NN8.NN8_CODCTR = NNY_CODCTR " + ;
                                                     " AND NN8.NN8_CODCAD = NNY.NNY_ITEM " + ;
                                                     " AND NNY.D_E_L_E_T_ <> '*' " + ;
             "WHERE 1=1 " + ;
             "AND NN8.NN8_FILIAL = '" + fwxFilial("NN8") + "' " + ;
             "AND NN8.NN8_CODCTR = '" + cCodCtr + "' " + ;
             "AND NN8.NN8_TIPOFX = 1 " + ;
             "AND NN8.NN8_QTDFIX > 0 " + ;
             "AND NN8.D_E_L_E_T_ <> '*' " + ;
             "ORDER BY NN8_CODNGC, NN8_VERSAO, NN8_CODCAD, NN8_ITEMFX"
 
    
    AGRSql2Trb( cQuery, aStruTmp, cAliasTmp )  //Funcao que executa a query e popula os dados na tabela temporária
    
Return