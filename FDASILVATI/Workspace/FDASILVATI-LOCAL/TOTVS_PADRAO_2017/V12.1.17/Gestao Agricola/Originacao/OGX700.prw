#include 'protheus.ch'
#include 'parmtype.ch'
#INCLUDE "fwMvcDef.ch"

/*{Protheus.doc} OGX700COM
Retorna os componentes disponíveis conforme filtro
@author jean.schulze
@since 17/08/2017
@version undefined
@param cProduto, characters, código do produto
@param cSafra, characters, safra do contrato
@param cQtdNegoc, characters, qtd negociada
@param dDtfixacao, date, data da fixação
@param dDEntrIni, date, data inicial da cadencia
@param dDEntrFim, date, data final da cadencia
@param nMoedactr, numeric, moeda do contrato
@type function
*/
Function OGX700COM (cTp, cProduto, cSafra, cQtdNegoc, dDtfixacao , dDEntrIni , dDEntrFim, nMoedactr, lMulta)
	Local nVrIndice  	:= 0
	Local nVrInd1   	:= 0
	Local nVrInd2  		:= 0
	Local nQtUMPRC    	:= 0
	Local nQt1AUM    	:= 0
	Local cOrdenacao 	:= 0
	Local aCompPrc      := {}
	Local cAliasNK7	    := GetNextAlias()
	Local cFiltro       := ""
	Local cGrupo        := "" //SB1->B1_GRUPO
	Local c1aUM     	:= "" //SB1->B1_UM
	Local cUmPrc        := "" //Unidade de Medida de preço
	Local cTpComp       := "N" //N-Normal / M-Margem
	Local cComp_Idx	    := ""  //--<< contem o componente e o Indice do Componente >>
	
	Private aUMNaoConv 	:= {} 		
	
	/*Busca os dados do Produto*/
	dbSelectArea("SB1")
	SB1->( dbSetOrder(1) )
	If SB1->(DbSeek(xFilial("SB1") + cProduto ))
		cGrupo 		:= SB1->B1_GRUPO
		c1aUM    	:= SB1->B1_UM
		cUmPrc      := AgrUmPrc( cProduto )
	EndIF
	
	/*Filtro de Pesquisa de Componentes*/
	cFiltro  = "  AND ((NK8_CODPRO = '"  +  cProduto +"' AND NK8_GRPPRO = '"+ cGrupo + "') OR (NK8_CODPRO = '"  +  cProduto +"' AND NK8_GRPPRO = ' ') OR (NK8_CODPRO = ' ' AND NK8_GRPPRO = '"+ cGrupo + "')  OR (NK8_CODPRO = ' ' AND NK8_GRPPRO = ' ' ))"
	cFiltro += "  AND (NK7.NK7_APLICA = 'A' OR NK7.NK7_APLICA = '" + cTp + "')"
	cFiltro += "  AND NK7.NK7_UTILIZ ='" + cTpComp+ "'"
	cFiltro += "  AND NK8.NK8_ATIVO = 'S'"
	cFiltro += "  AND NK7.NK7_ATIVO = 'S'"
	
	if lMulta //só traz os componente multa
		cFiltro += "  AND NK7.NK7_CALCUL = 'M'"
	else
		cFiltro += "  AND NK7.NK7_CALCUL <> 'M'"
	endif
	
	cFiltro := "%" + cFiltro + "%" 
	
	/*Consulta os componentes Relacionados*/
	BeginSql Alias cAliasNK7

		SELECT NK8.*, 
		       NK7.*,
		       SB1.B1_GRUPO		      
		  FROM %Table:NK8% NK8
		  LEFT JOIN %Table:SB1% SB1 ON SB1.B1_COD = NK8.NK8_CODPRO
		                           AND SB1.%notDel%
		                           AND SB1.B1_FILIAL =  %xFilial:SB1%
		  LEFT JOIN %Table:NK7% NK7 ON NK7.NK7_CODCOM = NK8.NK8_CODCOM 
		                           AND NK7.%notDel%
		                           AND NK7.NK7_FILIAL =  %xFilial:NK7%	
		 WHERE NK8.%notDel%
		   AND NK8_FILIAL = %xFilial:NK8%
		   %exp:cFiltro% 
		 ORDER BY NK8_CODCOM
				         		           
	EndSQL
	
	DbselectArea( cAliasNK7 )
	DbGoTop()
	While ( cAliasNK7 )->( !Eof() )

		//Valida a Dt. de Entrega
		IF !fValDtEntr( (cAliasNK7)->NK8_DIAINI,(cAliasNK7)->NK8_MESINI,(cAliasNK7)->NK8_DIAFIM,(cAliasNK7)->NK8_MESFIM, dDEntrIni , dDEntrFim )
			(cAliasNK7)->(dbSkip())
			Loop
		EndIF

		//Encontro o Tipo de Cotação do Indice 
		nVrIndice := 0
		dbSelectArea("NK0")
		NK0->( dbSetOrder(1) )
		If NK0->(DbSeek(xFilial("NK0") + (cAliasNK7)->NK8_CODIDX ))
			nVrIndice :=AgrGetInd( NK0->NK0_INDICE,NK0->NK0_TPCOTA, dDtFixacao )
		EndIF

		nTxacomp := fTxaCot( (cAliasNK7)->NK8_MOEDA , nMoedactr,dDtfixacao ) //--<< Conversao de Moeda >>--

		//Conversao de UM do Indice  Para a UM de Preco
		nQtUMPrc := AGRX001( (cAliasNK7)->NK8_UM1PRO ,cUmPrc,1) //agrexps.prw

		IF ! Alltrim( (cAliasNK7)->NK8_UM1PRO ) = Alltrim ( cUmPrc ) // Unidades de medidas sao diferentes
			IF !fValConvUM( (cAliasNK7)->NK8_UM1PRO ,cUmPrc,1)  		//oga420 - Se não foi possivel Converter //
				fMensUM((cAliasNK7)->NK8_UM1PRO ,cUmPrc )
			EndIF
		EndIF

		//Conversao de UM do Indice  Para a 1a UM do Produto	
		nQt1AUM:= AGRX001( (cAliasNK7)->NK8_UM1PRO ,c1aUM,1) //agrexps.prw

		IF ! Alltrim( (cAliasNK7)->NK8_UM1PRO ) = Alltrim ( c1aUM ) 	// Unidades de medidas sao diferentes
			IF !fValConvUM( (cAliasNK7)->NK8_UM1PRO ,c1aUM,1)  		// Se não foi possivel Converter //
				fMensUM((cAliasNK7)->NK8_UM1PRO ,c1aUM )
			EndIF
		EndIF
		
		///revisado
		nVrind1 := OGX700UMVL(nVrIndice,(cAliasNK7)->NK8_UM1PRO,cUmPrc)
		nVrind2 := OGX700UMVL(nVrIndice,(cAliasNK7)->NK8_UM1PRO,c1aUM)

		nVrind1 := ( nVrind1 * nTxaComp )  	//--<< contem o Vr do Indice na   Um de Preco do produto e na Moeda do Contrato>>--
		nVrind2 := ( nVrind2 * nTxaComp ) 	//--<< contem o Vr do Indice na 1aUm          do produto e na Moeda do Contrato>>--

		lAddArray := .f.

		//Logica Garante que sempre Tenha o Componente + Especifico no Array  		    
		IF  Empty( cComp_Idx )
			cComp_Idx := (cAliasNK7)->NK8_CODCOM+(cAliasNK7)->NK8_CODIDX
			lAddArray := .t.
		ElseIF ! cComp_Idx = (cAliasNK7)->NK8_CODCOM + (cAliasNK7)->NK8_CODIDX .and. cTpComp == 'N'
			cComp_Idx := (cAliasNK7)->NK8_CODCOM+(cAliasNK7)->NK8_CODIDX
			lAddArray := .t.
		EndIF
		
		//cria novo array
		IF lAddArray
			aAdd(aCompPrc , Array(25))
		endif
		
		aCompPrc[len(aCompPrc), 01]	:=(cAliasNK7)->NK8_CODCOM 
		aCompPrc[len(aCompPrc), 02]	:=(cAliasNK7)->NK8_ITEMCO
		aCompPrc[len(aCompPrc), 03]	:=(cAliasNK7)->NK8_CODIDX
		aCompPrc[len(aCompPrc), 04]	:=(cAliasNK7)->NK7_DESABR 
		aCompPrc[len(aCompPrc), 05]	:=(cAliasNK7)->NK8_MOEDA
		aCompPrc[len(aCompPrc), 06]	:=nTxaComp //cotação moeda
		aCompPrc[len(aCompPrc), 07]	:=(cAliasNK7)->NK8_UM1PRO // unidade de medida do componente
		aCompPrc[len(aCompPrc), 08]	:=nVrIndice // valor indice - valor inicial do componente
		aCompPrc[len(aCompPrc), 09]	:=nVrIndice //valor componente
		aCompPrc[len(aCompPrc), 10]	:=nVrInd1 //valor na unidade de medida de preço
		aCompPrc[len(aCompPrc), 11]	:=nVrind2 //valor na unidade de medida do produto
		aCompPrc[len(aCompPrc), 12]	:=nQtUMPrc //quantidade na unidade de medida de preço -> SB5->B5_UMPRC
		aCompPrc[len(aCompPrc), 13]	:=nQt1aUM //quantidade na unidade de medida do produto -> SB1->B1_UM
		aCompPrc[len(aCompPrc), 14]	:=(cAliasNK7)->NK7_CALCUL
		aCompPrc[len(aCompPrc), 15]	:=(cAliasNK7)->NK7_ORDEM
		aCompPrc[len(aCompPrc), 16]	:=(cAliasNK7)->NK7_UTILIZ
		aCompPrc[len(aCompPrc), 17]	:=(cAliasNK7)->NK7_TIPPRC //forma de preço 1=Preco Calculado;2=Preco Negociado;3=Preco Demonstrativo;4=Preco de Faturamento                                                
		aCompPrc[len(aCompPrc), 18]	:=(cAliasNK7)->NK7_REGRA 
		aCompPrc[len(aCompPrc), 19]	:=(cAliasNK7)->NK7_FIXAVE 
		aCompPrc[len(aCompPrc), 20]	:= 0 //quantidade a fixar para o componente
		aCompPrc[len(aCompPrc), 21]	:=(cAliasNK7)->NK7_ALTERA 
		aCompPrc[len(aCompPrc), 22]	:= 0 //quantidade fixada para o componente.
		aCompPrc[len(aCompPrc), 23]	:= 0 //quantidade fixada para o componente.
		aCompPrc[len(aCompPrc), 24]	:= '' //tipo de ordem.
		aCompPrc[len(aCompPrc), 25]	:= (cAliasNK7)->NK7_COMPRE //quantidade fixada para o componente.
		//tratamento de margem
		IF cTpComp == 'M' .and. ((lAddArray .and. Empty( (cAliasNK7)->NK8_CODIDX ) .and. (cAliasNK7)->NK7_PRCMAR > 0 ) .or. (!lAddArray .and. nVrIndice == 0 ) ) //--<< Nao Encontrei Indice de Margem Tenho Q Calcular a Margem Com a Precentagem >>--
			aCompPrc[len(aCompPrc), 05]	:= 0 //MOEDAPERCENTUAL 		//--<< Mudo moeda Para percentagem para indicar q o calculo foi por percentual >>--
			aCompPrc[len(aCompPrc), 08]	:= (cAliasNK7)->NK7_PRCMAR
			aCompPrc[len(aCompPrc), 09]	:= (cAliasNK7)->NK7_PRCMAR
		EndIF 
		
		(cAliasNK7)->(dbSkip())
	EndDo
	
	(cAliasNK7)->(dbCloseArea())	
	
	//ordenando o array
	ASORT(aCompPrc, , , { | x,y | x[15] < y[15] } )
	
	//verifica se tem campo de resultado para o produto
	if !lMulta //só traz os componente multa
		if ASCAN(aCompPrc, {|x| AllTrim(x[17]) == "2"}) == 0 //não existe preço faturado.
			Help( , , "Ajuda", , "Não existe Preço Negociado cadastrado. Verificar o cadastro de componentes.", 1, 0 )
		endif
	endif
return(aCompPrc)

/** {Protheus.doc} fValDtEntr
Função que Valida a Data de Entrega
@author: 	Equipe AgroIndustria
@Uso...: 	SIGAAGR
*/
Static Function fValDtEntr(cDiaIni, cMesIni,cDiaFim,cMesFim, dDtEntrFim  )
	Local lOk 		:= .t.
	Local dDtIni 	:= ctod( cDiaIni + '/' + cMesIni +'/'+ strzero(year(ddtentrfim),4) )
	Local dDtFim 	:= ctod( cDiaFim + '/' + cMesFim +'/'+ strzero(year(ddtentrfim),4) )

	If ! Empty(dDtIni)

		IF Month(dDtIni) > Month(dDtFim)
			dDtIni := YearSub( dDtIni , 1 )  //Subtrai um do no da Dt Ini
		Elseif Month(dDtIni) == Month(dDtFim) .and. Day(dDtini) >= Day(dDtFim)
			dDtIni := YearSub( dDtIni , 1 )  //Subtrai um do no da Dt Ini
		EndIF

		//Verifica se a data esta dentro do enterva-lo
		Do Case
			Case dDtEntrFim < dDtIni
			lOk :=.f.
			Case dDtEntrFim > dDtFim
			lok :=.f.
		EndCase
	EndIF
Return( lOk )

/** {Protheus.doc} fTxaCot
Funcao que Encontra indice multiplicador de conversao de moeda
@author: 	Equipe Agroindustria
@since:		30/10/2014
@Uso...: 	SIGAAGR
*/
Static Function fTxaCot( nMoedaComp , nMoedactr,dDtfixacao )
	Local nTxaComp 	:= 0
	Local nTxaCtr	:= 0
    
	//Ao Final do IF, o nTxaComp, Contera um indice multiplicador de conversao de moeda 
	//Baseado na Moeda do Componente e Moeda do Contrato										
	IF ! nMoedaComp = nMoedaCtr //a Moeda do indice não é Igual a Moeda do Ctrato 
		nTxaComp := 0 	//Ctacao da Moeda do Componente 	
		nTxaCtr  := 0 	//Ctacao da Moeda do Ctrato 		
		
		DBSelectArea("SM2")
		SM2->(DBSetOrder(1) )
		SM2->( DbSeek( DtoS( dDtFixacao) ) )

		nTxaComp 	:= &('SM2->M2_MOEDA'+ STRZERO(nMoedaComp,1) )
		nTxaCtr	:= &('SM2->M2_MOEDA'+ STRZERO(nMoedaCtr,1) )

		IF  ! nMoedaCtr == 1 //--<< Se a Moeda do Ctrato não for a Moeda Padrao >>--
			IF  nMoedaComp == 1 //--<< Se a Moeda do componente for a Moeda Padrao >>--
				nTxaComp := 1 / nTxaCtr
			Else  								 //--<< Não é a moeda padrão
				nTxaComp :=  nTxaCtr / nTxaComp
			EndIF
		EndIf
	Else
		nTxacomp := 1
	EndIF
Return ( nTxaComp )

/** {Protheus.doc} fMensUM
Rotina que Monta mensagem informando que não foi possivel executar a conversao entre:
UMs dos componentes de fixação x Um de Preco;
UMs dos componentes de fixação x 1a UM. do produto;
UM  do  Contrato x x 1a UM. do produto;
@param:   Unidade de Medida origem e Destino
Retorno:  Alimenta a variavel cUMNaoConv contendo mensagem informando que não foi possivel executar a conversão 
@author: 	Equipe Agroindustria
@since: 	02/10/2014
@Uso: 		SIGAAGR
*/
Static function fMensUM(UmOri , UmDest)
	Local cUmNaoConv	:=''
	Local nPos			:=0

	cUmNaoConv += "DE:" + '	' + UmOri + '	' + "Para:" + '	' + UmDest   // DE:###Para:
	nPos:=ascan(aUMNaoConv , cUmNaoConv )
	IF npos == 0 //Não consta no array, então eu adiciono 
		aAdd( aUMNaoConv , cUmNaoConv )
	EndIF
Return(nil)

/** {Protheus.doc} OGX700UMVL
Rotina que converte unidade de medida em valores
@param.: 	VlrIndice, Um.Origem, Um.Destino
Retorno: 	Valor do Indice Convertido 
@since.: 	02/10/2014
@Uso...: 	SIGAAGR
*/
Function OGX700UMVL(nVlrIndice, cUMOrig, cUMDest)
	Local aAreaAnt 	:= GetArea()
	Local nValConv 	:= 0
	Local nQtUM		:= 0

	//Encontra o valor da qt
	nQtUM	:= AGRX001(cUMDest, cUMOrig,1)
	
	nValConv := nVlrIndice * nQtUM
	
	RestArea(aAreaAnt)
Return( nValConv )

/*{Protheus.doc} OGX700RECG
//trata as regras dos componentes
@author jean.schulze
@since 09/11/2017
@version undefined
@param aComponent, array, descricao
@param oModel, object, descricao
@type function
*/
function OGX700RECG(aComponent, oModel)
	Local oModelN79  := oModel:GetModel( "N79UNICO" )
	Local nA         := 0
	Local nB         := 0	
	Local cRegra     := ""
	Local aCompClone := aClone(aComponent)  
	Local nPos       := 0
	
	//verifica a regra
	for nA := 1 to len(aCompClone)
	
		if !empty(aCompClone[nA][18]) //trata a regra
			
			cRegra := aCompClone[nA][18] //apropria a regra original
				
			if !OGX700CKRG(cRegra, oModelN79)
			 	//se for para não estar remove do array		
			 	If ( nPos := aScan( aComponent, { |x| AllTrim( x[1] ) == AllTrim( aCompClone[nA][1] ) } ) ) > 0			 	
			 		ADel( aComponent, nPos ) //remove a posição do array
			 		ASize( aComponent, len(aComponent) -1 ) //redimensiona o array
			 	endif	
			endif									
		endif
		
	next nA	
	
return aComponent

/*{Protheus.doc} OGX700CKRG
Checagem de Regra
@author jean.schulze
@since 09/11/2017
@version undefined
@param cRegra, characters, descricao
@param oModelN79, object, descricao
@type function
*/
function OGX700CKRG(cRegra, oModelN79)
	Local lret     := .t.
	Local nB       := 0	
	Local aCmpsN79 :=  oModelN79:GetStruct() 
	
	//replace de dados
	for nB:=1 to Len(aCmpsN79:aFields) 
		cRegra := StrTran( cRegra, aCmpsN79:aFields[nB][3], IIf(aCmpsN79:aFields[nB][4] != "N", '"' + TRANSFORM(oModelN79:GetValue(aCmpsN79:aFields[nB][3]),"@") + '"'  , alltrim(str(oModelN79:GetValue(aCmpsN79:aFields[nB][3]))) )) //array de campos + local de valor
	next nB				

	if !&(cRegra)
		lret := .f.
	endif
	
return lret

/*{Protheus.doc} OGX700LEG
Legenda dos componentes
@author jean.schulze
@since 17/08/2017
@version undefined
@param cTpCalc, characters, descricao
@type function
*/
function OGX700LEG(cTpCalc)
	Local cCor := ""
	
	if cTpCalc = "C"
		cCor := "BR_VERMELHO"
	elseif  cTpCalc = "P"
		cCor := "BR_VERDE"
	elseif  cTpCalc = "I"
		cCor := "BR_AMARELO"
	elseif  cTpCalc = "T"
		cCor := "BR_LARANJA"
	elseif  cTpCalc = "M"
		cCor := "BR_VIOLETA"	
	elseif  cTpCalc = "R"
		cCor := "BR_PRETO"	
	endif
	
return cCor

/*{Protheus.doc} OGX700TLG
Chamada da Legenda
@author jean.schulze
@since 17/08/2017
@version undefined
@param oModel, object, descricao
@param oGridModel, object, descricao
@param cIDField, characters, descricao
@param xValue, , descricao
@param cTarget, characters, descricao
@type function
*/
function OGX700TLG(oModel, oGridModel, cIDField, xValue, cTarget)
	 Local aLegenda := { { "BR_VERMELHO", "Custo" },; // "Custo"
	    				 { "BR_VERDE"   , "Preço" },; // "Preço"
	                     { "BR_AMARELO" , "Informativo" },; // "Informativo"
	                     { "BR_LARANJA" , "Tributo" },; // "Tributo"
	                     { "BR_VIOLETA" , "Multa" },; // "Multa"
	                     { "BR_PRETO"   , "Resultado" } } // "Resultado"
	 Local aLineUpd := 0                    
	 //verifica se é legenda
	 if cIDField = "N7C_STSLEG"
	 	BrwLegenda( "Componentes", "Legenda",  aLegenda)
	 else
	 	//tratamento dos campos
	 	oModel:setValue(oGridModel,cIDField,xValue)	 		 		
	 endif
	 	
return .t.

/*{Protheus.doc} OGX700VUPV
Atualiza valores da View
@author jean.schulze
@since 09/10/2017
@version undefined
@param oView, object, descricao
@type function
*/
Function OGX700VUPV(oView)
	Local oModel     := oView:getModel()
	Local oModelN7C  := oModel:getModel("N7CUNICO")
	Local nLine      := oModelN7C:GetLine()
	
	//atualiza browser
	oView:refresh("VIEW_N7C")
	oView:GetViewObj("VIEW_N7C")[3]:obrowse:GoTo( 1 )
	oView:GetViewObj("VIEW_N7C")[3]:obrowse:GoColumn( oView:GetViewObj("VIEW_N7C")[3]:obrowse:ColPos() - 1 )
	oView:GetViewObj("VIEW_N7C")[3]:obrowse:GoDown( nLine - 1 )
	
return .t.

/*{Protheus.doc} OGX700INDC
Filtro da consulta de indíces.
@author jean.schulze
@since 14/11/2017
@version 1.0
@return ${return}, ${return_description}
@type function
*/
Function OGX700INDC()
	Local oModel  := FwModelActive()
	Local cFiltro := ""
	Local cData   := ""
	
	if valtype(oModel) == "O" //é um objeto
		if oModel:GetId() == "OGA700" //tela negócio
			
			//Monta a data inicial
			cData := SUBSTR(DtoS(oModel:GetValue("N79UNICO" , "N79_DATA")), 1, 4) + SUBSTR(DtoS(oModel:GetValue("N79UNICO" , "N79_DATA")), 5, 2)
				
			//Filtro com todos os indices de mercador para o negócio.
			cFiltro := "@  NK0_CODBOL = '"+oModel:GetValue("N79UNICO" , "N79_BOLSA")+"' AND NK0_CODPRO = '"+oModel:GetValue("N79UNICO" , "N79_CODPRO") +"' AND NK0_MESBOL >= '"+cData+"' "
			
		endif
	endif
	
Return(cFiltro)	

/*******************************************************************
*********************FUNÇÕES DE CALCULO ****************************
/*******************************************************************/

/*{Protheus.doc} OGX700GVLR
Atualiza os valores dos campos de valor
@author jean.schulze
@since 17/08/2017
@version undefined
@param oField, object, descricao
@type function
*/
function OGX700GVLR(oField, cFieldRet)
	Local oModel    := oField:GetModel()
	Local aLineUpd  := 0      
	Local oModelN7C := oModel:GetModel( "N7CUNICO" )
	Local c1aUM 	:= iiF(IsInCallStack("OGX701"),oModel:GetValue("XXXUNICO","XUMPROD"),oModel:GetValue( "N79UNICO","N79_UM1PRO"))
	Local cUmPrc 	:= iiF(IsInCallStack("OGX701"),oModel:GetValue("XXXUNICO","XUMPRC"),oModel:GetValue( "N79UNICO","N79_UMPRC"  )) 
	Local cTipoNgc	:= iiF(IsInCallStack("OGX701"),oModel:GetValue("XXXUNICO","XTIPNGC"),oModel:GetValue( "N79UNICO","N79_TIPO"))
	Local cTipoFix 	:= iiF(IsInCallStack("OGX701"),oModel:GetValue("XXXUNICO","XTIPFIX"),oModel:GetValue( "N79UNICO","N79_FIXAC" )) 
	Local dValor    := 0
	
	//pega a linha original
	aLineUpd := oModelN7C:GetLine()
	 		
	//atualiza os valores do componente na unidade de medida do contrato e produto
	OGX700LNCP(oModelN7C,cUmPrc,c1aUM, iif(cTipoNgc == "2" /*Fixação*/ .and. cTipoFix == "1" /*Preço*/, .T., .F. )) 
	
	dValor := oModelN7C:GetValue(cFieldRet) //valor que será atualizado
	
	if oModelN7C:GetValue("N7C_TPCALC") != "R" //se o campo gatilhado não é resultado
		//atualiza os campos totais
		OGX700CTPP(oModel)
	endif
		
	//atualiza valores na variavel principal
	if !IsInCallStack("OGX701")
		OGX700GTOT(oModel)
	endif
	
	oModelN7C:GoLine(aLineUpd)
	
	
return(dValor)

/*{Protheus.doc} OGX700LNCP
Cálcula a linha do componente
@author jean.schulze
@since 17/08/2017
@version undefined
@param oModel, object, descricao
@param cUmPrc, characters, descricao
@param c1aUmPrd, characters, descricao
@type function
*/
function  OGX700LNCP(oModel,cUmPrc,c1aUmPrd, lExecMedia) 
	Local nDecCompon := TamSx3('N7C_VLRCOM')[2] //casa decimais componentes
	Local nValor     := oModel:GetValue("N7C_VLRCOM")
	Local nValort1   := 0
	Local nValort2   := 0
	
	/*Tratamento para negócios com fixações parciais*/
	if lExecMedia //aplicamos a média do valor
		if oModel:GetValue("N7C_QTAFIX") > 0 //vou estar fixando algo, é pq somente o valor total não me ajuda
			nValor := ((oModel:GetValue("N7C_VLRCOM") * oModel:GetValue("N7C_QTAFIX")) + (oModel:GetValue("N7C_VLRFIX") * oModel:GetValue("N7C_QTDFIX"))) / (oModel:GetValue("N7C_QTAFIX") + oModel:GetValue("N7C_QTDFIX"))  
		else //usamos o valor da fixação obtida no seu total
			nValor := oModel:GetValue("N7C_VLRFIX") 
		endif	
	endif
	
	/*Calcula os valores, conforme a unidade de medida do componente*/
	oModel:SetValue( "N7C_VLRUN1", Round(OGX700UMVL(nValor,oModel:GetValue("N7C_UMCOM"),cUmPrc) ,nDecCompon )) //preco
	oModel:SetValue( "N7C_VLRUN2", Round(OGX700UMVL(nValor,oModel:GetValue("N7C_UMCOM"),c1aUmPrd) ,nDecCompon )) //produto
	
	/*calcula o valor total do componente de forma diferente, não realizando a média ponderada*/
    if oModel:GetValue("N7C_QTAFIX") > 0  // se foi marcado quantidade para o valor a fixar
    	nValort1 := Round(OGX700UMVL(oModel:GetValue("N7C_VLRCOM"),oModel:GetValue("N7C_UMCOM"),c1aUmPrd) ,nDecCompon ) * oModel:GetValue("N7C_QTAFIX")
    endif
	if oModel:GetValue("N7C_VLRFIX") > 0 //se possui valor fixado
		nValort2 := Round(OGX700UMVL(oModel:GetValue("N7C_VLRFIX"),oModel:GetValue("N7C_UMCOM"),c1aUmPrd) ,nDecCompon ) * oModel:GetValue("N7C_QTDFIX")
	endif
	
	oModel:SetValue( "N7C_VLTOTC", Round((nValort1 + nValort2), nDecCompon )) //valor total componente	
    /**/

	if oModel:GetValue("N7C_MOEDA") <> oModel:GetValue("N7C_MOEDCO") // se as moedas forem diferentes...
		/*Aplica Cotação*/
		oModel:SetValue( "N7C_VLRUN1", Round(oModel:GetValue("N7C_VLRUN1") * oModel:GetValue("N7C_TXCOTA") ,nDecCompon ))
		oModel:SetValue( "N7C_VLRUN2", Round(oModel:GetValue("N7C_VLRUN2") * oModel:GetValue("N7C_TXCOTA") ,nDecCompon ))
	endif
		
return( .t. )

/*{Protheus.doc} OGX700GTOT
Retorna o valor do contrato
@author jean.schulze
@since 17/08/2017
@version undefined
@param oModel, object, descricao
@param lDelAcept, logical, descricao
@type function
*/
function OGX700GTOT(oModel, lDelAcept)
	Local oModelN7C := oModel:GetModel( "N7CUNICO" )
	Local oModelN7A := oModel:GetModel( "N7AUNICO" )
	Local nLinha    := oModelN7A:GetLine()
	Local nLinhaCom := oModelN7C:GetLine()
	Local nX        := 0
	Local dValor    := 0
	Local dQtdCad   := 0
	
	Default lDelAcept := .f.
	//busca o componente de resultado e pega o preço .. conforme o cadastro
	//buscar de todas as cadencias e aplicar média ponderada!
	//criar as previsões financeiras conforme os dados informados
	
	if oModel:GetValue( "N79UNICO","N79_TIPFIX" ) == "1" //é fixo 
		nX := 1 //start variable
		//aplica os componentes a todas as cadências
		while nX <= oModelN7A:Length() 
			oModelN7A:GoLine( nX )	
			if (!oModelN7A:IsDeleted() .or. lDelAcept ) .and. oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO" //força deeltado		
			    //busca os componentes que é de resultado
				if !oModelN7C:IsDeleted()  
					if oModelN7C:SeekLine( { {"N7C_TPPREC", "2"  } } ) //preço negociado
						dValor  += oModelN7C:GetValue("N7C_VLRUN1") * oModelN7A:GetValue("N7A_QTDINT")
						dQtdCad += oModelN7A:GetValue("N7A_QTDINT")
					else
						return(.f.)
					endif
				endif				
			endif
			nX++		
		endDo	
	endif 
			
	oModel:SetValue("N79UNICO", "N79_VLRUNI" ,dValor/dQtdCad ) //aplicando média ponderada em valor base - valor unitário
	oModel:SetValue("N79UNICO", "N79_VALOR"  ,dValor ) 
	
	oModelN7A:GoLine(nLinha) //reposiciona a cadencia
	oModelN7C:GoLine(nLinhaCom) //reposiciona linha do componente

return( .t. )

/*{Protheus.doc} OGX700CTPP
Atualiza os valores dos campos totalizadores
@author jean.schulze
@since 17/08/2017
@version undefined
@param oModel, object, descricao
@type function
*/
function OGX700CTPP(oModel) //totalizar os componentes de resultado
	Local oModelN7C  := oModel:GetModel( "N7CUNICO" )
	Local nX         := 0
	Local dValor     := 0
	Local c1aUM 	 := iiF(IsInCallStack("OGX701"),oModel:GetValue("XXXUNICO","XUMPROD"),oModel:GetValue( "N79UNICO","N79_UM1PRO"))
	Local cUmPrc 	 := iiF(IsInCallStack("OGX701"),oModel:GetValue("XXXUNICO","XUMPRC"),oModel:GetValue( "N79UNICO","N79_UMPRC"  )) 
	Local cTipoNgc	 := iiF(IsInCallStack("OGX701"),oModel:GetValue("XXXUNICO","XTIPNGC"),oModel:GetValue( "N79UNICO","N79_TIPO"))
	Local cTipoFix 	 := iiF(IsInCallStack("OGX701"),oModel:GetValue("XXXUNICO","XTIPFIX"),oModel:GetValue( "N79UNICO","N79_FIXAC" )) 
	Local cUmComRes  := ""
	Local dTaxaCom   := ""
	Local cMoedaCom  := ""
	Local nDecCompon := TamSx3('N7C_VLRCOM')[2]
	Local dValorComp := 0 
	Local nLinhaCom  := oModelN7C:GetLine()
	
	//busca os componentes que é de resultado
	For nX := 1 to oModelN7C:Length()
		oModelN7C:GoLine( nX )
		
		if  oModelN7C:GetValue( "N7C_TPCALC") == "R" // é resultado - calcula os valores   
			
			//reset
			dValor    := 0 
			cUmComRes := oModelN7C:GetValue("N7C_UMCOM")
			dTaxaCom  := oModelN7C:GetValue("N7C_TXCOTA")
			cMoedaCom := oModelN7C:GetValue("N7C_MOEDCO")
			
			//procurar na N75 - verificar necessidade de converter os valores (Uniddade de Medida e Moeda)
			DbselectArea( "N75" )
			DbSetOrder( 1 )
			DbGoTop()
			If dbSeek( xFilial( "N75" ) +  oModelN7C:GetValue( "N7C_CODCOM") )
				While !N75->( EoF() ) .And. N75->( N75_FILIAL + N75_CODCOM ) == xFilial( "N75" ) + oModelN7C:GetValue( "N7C_CODCOM") 
					//seekline
					if oModelN7C:SeekLine( { {"N7C_CODCOM", N75->(N75_CODCOP)  } } )
						
						if !oModelN7C:IsDeleted() //pode ter uma regra q está removendo um componente
						
							//vamos colocar na unidade de medida do componente resultado
							dValorComp := Round(OGX700UMVL(oModelN7C:GetValue("N7C_VLRCOM"),oModelN7C:GetValue("N7C_UMCOM"),cUmComRes) ,nDecCompon )
							
							//vamos aplicar a cotação
							if cMoedaCom <> oModelN7C:GetValue("N7C_MOEDCO")
								if oModelN7C:GetValue("N7C_MOEDCO") > 1 //moeda corrente
									dValorComp := Round(dValorComp * oModelN7C:GetValue("N7C_TXCOTA") ,nDecCompon )
								else
									dValorComp := Round(dValorComp / oModelN7C:GetValue("N7C_TXCOTA") ,nDecCompon ) //retornamos na cotacao
								endif
							endif
													
							dValor += iif(N75->( N75_OPERAC) == "1", 1, -1) * dValorComp //fazer tratamento de unidade de medida
						endif
						
					endif					
					//reecoloca na linha correta
					oModelN7C:GoLine( nX )
					
					N75->( dbSkip() )
				enddo
			endif
			
			//reecoloca na linha correta
			oModelN7C:GoLine( nX )
				
			//update da quantidade
		    oModelN7C:LoadValue( "N7C_VLRCOM", dValor) //atualiza os campos resultado
		    	
		    //calcula a linha
		    OGX700LNCP(oModel:GetModel( "N7CUNICO" ),cUmPrc ,c1aUM, iif(cTipoNgc == "2" /*Fixação*/ .and. cTipoFix == "1" /*Preço*/, .T., .F. )) //aplica o valor total
	    endif
	nExt nX
	
	oModelN7C:GoLine(nLinhaCom) //reposiciona linha do componente
	
return(.t.)

/*{Protheus.doc} OGX700RPLI
Replicação de dados do componente
@author jean.schulze
@since 08/11/2017
@version undefined
@param oModel, object, descricao
@param cIDField, characters, descricao
@param xValue, , descricao
@param cCodComp, characters, descricao
@type function
*/
Function OGX700RPLI(oModel, cIDField, xValue, cCodComp)
	Local oModelN79   := oModel:getModel("N79UNICO")
	Local oModelN7A   := oModel:getModel("N7AUNICO")
	Local oModelN7C   := oModel:getModel("N7CUNICO")
	Local nLinhaAtual := oModelN7A:GetLine()
	Local aSaveLines  := FWSaveRows()
	Local nX          := 1 //start variable
	
	//não realizamos a copia quando é quantidade e preço
	if cIDField == "N7C_QTAFIX" .and. oModelN79:GetValue("N79_FIXAC") == "1" //preço
		return .t.		
	endif
	
	//aplica os componentes a todas as cadências
	while nX <= oModelN7A:Length() 
		oModelN7A:GoLine( nX )	
		if !oModelN7A:IsDeleted() .and. oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO" .and. nLinhaAtual <> nX		
		    //posiciona no componente relativo
			if !oModelN7C:IsDeleted()  
				if oModelN7C:SeekLine( { {"N7C_CODCOM", cCodComp } } ) //preço negociado
					oModelN7C:SetValue(cIDField,xValue) 
				else
					return(.f.)
				endif
			endif				
		endif
		nX++		
	endDo	
	
	FWRestRows(aSaveLines)	
	
return .t.

/**********************************************************************************
*********************TRATAMENTOS DE FIXAÇÂO / CANCELAMENTOS ***********************
/**********************************************************************************/

/*{Protheus.doc} OGX700VNGA
verfica se existe um negócio para o contrato "trabalhando"
@author jean.schulze
@since 02/10/2017
@version undefined
@param cFilCtr, characters, descricao
@param cCodCtr, characters, descricao
@type function
*/
function OGX700VNGA(cFilCtr, cCodCtr, cTipo)
 	Local cRet      := ""
 	Local cAliasN79 := GetNextAlias()
	
	BeginSql Alias cAliasN79

		SELECT N79_CODNGC
	  	  FROM %Table:N79% N79 
		WHERE N79.%notDel%
		  AND N79.N79_FILIAL = %exp:cFilCtr% 
		  AND N79.N79_CODCTR = %exp:cCodCtr% 
	 	  AND N79.N79_TIPO   = %exp:cTipo% //fixação ou cancelamento
	 	  AND (N79.N79_STATUS = "1" OR N79.N79_STATUS = "2" OR N79.N79_STATUS = "5")  //diferente de aprovado ou rejeitado
	 	  			         		           
	EndSQL
	
	DbselectArea( cAliasN79 )
	DbGoTop()
	if ( cAliasN79 )->( !Eof() )
	  	cRet :=  ( cAliasN79 )->N79_CODNGC//existe fixação pendente
	Endif
	( cAliasN79 )->( dbCloseArea() )
return cRet

/*{Protheus.doc} OGX700TNN8
Verfica se todas fixações de preço já foram efetuadas
@author jean.schulze
@since 02/10/2017
@version undefined
@param cFilNgc, characters, descricao
@param cCodCtr, characters, descricao
@param cCodCad, characters, descricao
@type function
*/
Function OGX700TNN8(cFilNgc, cCodCtr, cCodCad)
	Local cAliasNN8 := GetNextAlias()
	Local nValorFix := 0
	Local nQtdFix   := 0
	
	//trazer o que já foi aprorpriado -  verifciaçao de saldos etc - só salva no N7o quando se trata de um negócio de fixação de preço
	//não esquecer das que estao trabalhando.
	BeginSql Alias cAliasNN8

		SELECT NN8.NN8_FILIAL, NN8.NN8_CODCTR, NN8.NN8_CODCAD, SUM(NN8_QTDFIX) NN8_QTDFIX
	  	  FROM %Table:NN8% NN8 
		WHERE NN8.%notDel%
		  AND NN8.NN8_FILIAL = %exp:cFilNgc% 
		  AND NN8.NN8_CODCTR = %exp:cCodCtr% 
		  AND NN8.NN8_CODCAD = %exp:cCodCad% 		 		 
        GROUP BY NN8.NN8_FILIAL, NN8.NN8_CODCTR, NN8.NN8_CODCAD      
				         		           
	EndSQL
	
	DbselectArea( cAliasNN8 )
	DbGoTop()
	if ( cAliasNN8 )->( !Eof() )
	 	
	 	nQtdFix   := ( cAliasNN8 )->NN8_QTDFIX
		
		( cAliasNN8 )->( dbSkip() )
	Endif
	
	( cAliasNN8 )->( dbCloseArea() )
		
return nQtdFix

/*{Protheus.doc} OGX700N79S
Obtem a ultima  versão utilizada
@author jean.schulze
@since 25/10/2017
@version undefined
@param cFilNgc, characters, descricao
@param cCodNgc, characters, descricao
@type function
*/
Function OGX700N79S(cFilNgc, cCodNgc)
	Local cAliasN79 := GetNextAlias()
	Local nSeqNgc   := 0
		
	BeginSql Alias cAliasN79

		SELECT N79.N79_VERSAO
	  	  FROM %Table:N79% N79
		WHERE N79.%notDel%
		  AND N79.N79_FILIAL = %exp:cFilNgc% 
		  AND N79.N79_CODNGC = %exp:cCodNgc% 
		ORDER BY N79_VERSAO DESC	 		         		           
	EndSQL
	
	DbselectArea( cAliasN79 )
	DbGoTop()
	if ( cAliasN79 )->( !Eof() )
	 	
	 	nSeqNgc   := VAL(( cAliasN79 )->N79_VERSAO)
		
		( cAliasN79 )->( dbSkip() )
	Endif
	
	( cAliasN79 )->( dbCloseArea() )
		
return nSeqNgc

/*{Protheus.doc} OGX700NN8S
Retorna a ultima sequencia usada na nn8
@author jean.schulze
@since 02/10/2017
@version undefined
@param cFilNgc, characters, descricao
@param cCodCtr, characters, descricao
@param cCodCad, characters, descricao
@type function
*/
Function OGX700NN8S(cFilNgc, cCodCtr, cCodCad)
	Local cAliasNN8 := GetNextAlias()
	Local nSeqFix   := 0
		
	BeginSql Alias cAliasNN8

		SELECT NN8.NN8_ITEMFX
	  	  FROM %Table:NN8% NN8 
		WHERE NN8.%notDel%
		  AND NN8.NN8_FILIAL = %exp:cFilNgc% 
		  AND NN8.NN8_CODCTR = %exp:cCodCtr% 
		  //AND NN8.NN8_CODCAD = %exp:cCodCad% 	
		ORDER BY  NN8_ITEMFX DESC	 		         		           
	EndSQL
	
	DbselectArea( cAliasNN8 )
	DbGoTop()
	if ( cAliasNN8 )->( !Eof() )
	 	
	 	nSeqFix   := VAL(( cAliasNN8 )->NN8_ITEMFX)
		
		( cAliasNN8 )->( dbSkip() )
	Endif
	
	( cAliasNN8 )->( dbCloseArea() )
		
return nSeqFix


/*{Protheus.doc} OGX700N7MS
Retorna a ultima sequencia usada na N7M
@author jean.schulze
@since 02/10/2017
@version undefined
@param cFilNgc, characters, descricao
@param cCodCtr, characters, descricao
@param cCodCad, characters, descricao
@param cCodComp, characters, descricao
@type function
*/
Function OGX700N7MS(cFilNgc, cCodCtr, cCodCad, cCodComp)
	Local cAliasN7M := GetNextAlias()
	Local nSeqFix   := 0
		
	
	//trazer o que já foi aprorpriado - somente vai permitir um negócio ativo por vez!
	BeginSql Alias cAliasN7M

		SELECT N7M_SEQFIX 
	  	  FROM %Table:N7M% N7M 
		WHERE N7M.%notDel%
		  AND N7M.N7M_FILIAL = %exp:cFilNgc% 
		  AND N7M.N7M_CODCTR = %exp:cCodCtr% 
		  AND N7M.N7M_CODCAD = %exp:cCodCad% 	
		  AND N7M.N7M_CODCOM = %exp:cCodComp% 			 		 
        ORDER BY  N7M_SEQFIX DESC	 		   
				         		           
	EndSQL
	
	DbselectArea( cAliasN7M )
	DbGoTop()
	if ( cAliasN7M )->( !Eof() )
	 	
	 	nSeqFix := VAL(( cAliasN7M )->N7M_SEQFIX)
		
		( cAliasN7M )->( dbSkip() )
	Endif
	
	( cAliasN7M )->( dbCloseArea() )
		
return nSeqFix

/*{Protheus.doc} OGX700SLDC
Devolve a quantidade do componente disponível
@author jean.schulze
@since 25/10/2017
@version undefined
@param cFilNgc, characters, descricao
@param cCodNgc, characters, descricao
@param cVersao, characters, descricao
@param cCodCad, characters, descricao
@param cCodComp, characters, descricao
@type function
*/
Function OGX700SLDC(cFilNgc, cCodNgc, cVersao, cCodCad, cCodComp)
	Local cAliasN7M := GetNextAlias()
	Local nQtdFix   := 0
	Local cFiltro   := ""
	
	Default cCodComp :=  ""
	
	if !empty(cCodComp)
		cFiltro := "AND N7M.N7M_CODCOM = '" + cCodComp + "'"	
	endif
	
	cFiltro := "%" + cFiltro + "%"	
	
	BeginSql Alias cAliasN7M

		SELECT N7M_QTDSLD 
	  	  FROM %Table:N7M% N7M 
		WHERE N7M.%notDel%
		  %exp:cFiltro%		
		  AND N7M.N7M_FILIAL = %exp:cFilNgc% 
		  AND N7M.N7M_CODNGC = %exp:cCodNgc% 
		  AND N7M.N7M_VERSAO = %exp:cVersao% 
		  AND N7M.N7M_CODCAD = %exp:cCodCad% 				         		           
	EndSQL
	
	DbselectArea( cAliasN7M )
	DbGoTop()
	if ( cAliasN7M )->( !Eof() )
	 	
	 	nQtdFix := ( cAliasN7M )->N7M_QTDSLD
		
		( cAliasN7M )->( dbSkip() )
	Endif
			
	( cAliasN7M )->( dbCloseArea() )
		
return nQtdFix

/*{Protheus.doc} OGX700SLDP
Devolve a quantidade disponível da negociação.
@author jean.schulze
@since 25/10/2017
@version undefined
@param cFilNgc, characters, descricao
@param cCodNgc, characters, descricao
@param cVersao, characters, descricao
@param cCodCad, characters, descricao
@type function
*/
Function OGX700SLDP(cFilNgc, cCodNgc, cVersao, cCodCad)
	Local cAliasNN8 := GetNextAlias()
	Local nQtdFix   := 0
		
	BeginSql Alias cAliasNN8

		SELECT NN8_QTDFIX, NN8_QTDENT
	  	  FROM %Table:NN8% NN8 
		WHERE NN8.%notDel%
		  AND NN8.NN8_FILIAL = %exp:cFilNgc% 
		  AND NN8.NN8_CODNGC = %exp:cCodNgc%
		  AND NN8.NN8_VERSAO = %exp:cVersao% 	 
		  AND NN8.NN8_CODCAD = %exp:cCodCad% 		 				         		           
	EndSQL
	
	DbselectArea( cAliasNN8 )
	DbGoTop()
	if ( cAliasNN8 )->( !Eof() )
	 	
	 	nQtdFix := ( cAliasNN8 )->NN8_QTDFIX - ( cAliasNN8 )->NN8_QTDENT //saldo do que não foi vinculado
		
		( cAliasNN8 )->( dbSkip() )
	Endif
	
	( cAliasNN8 )->( dbCloseArea() )
		
return nQtdFix

/*{Protheus.doc} OGX700TN7M
@author jean.schulze
@since 25/09/2017
@version undefined
@param cFilNgc, characters, descricao
@param cCodCtr, characters, descricao
@param cCodCad, characters, descricao
@param cCodComp, characters, descricao
@type function
*/
Function OGX700TN7M(cFilNgc, cCodCtr, cCodCad, cCodComp)
	Local cAliasN7M := GetNextAlias()
	Local nValorFix := 0
	Local nQtdFix   := 0
	
	//Somente Buscar os Componentes com Fixações Com Saldos
	BeginSql Alias cAliasN7M

		SELECT N7M_FILIAL, N7M_CODCTR, N7M.N7M_CODCOM, N7M.N7M_CODCAD, SUM(N7M_QTDSLD) N7M_QTDSLD, SUM(N7M_VALOR * N7M_QTDSLD ) N7M_VALOR  
	  	  FROM %Table:N7M% N7M 
		WHERE N7M.%notDel%
		  AND N7M.N7M_FILIAL = %exp:cFilNgc% 
		  AND N7M.N7M_CODCTR = %exp:cCodCtr% 
		  AND N7M.N7M_CODCAD = %exp:cCodCad% 	
		  AND N7M.N7M_CODCOM = %exp:cCodComp% 	
		  AND N7M.N7M_QTDSLD > 0			 		 
        GROUP BY N7M_FILIAL, N7M_CODCTR, N7M.N7M_CODCAD, N7M.N7M_CODCOM       
				         		           
	EndSQL
	
	DbselectArea( cAliasN7M )
	DbGoTop()
	if ( cAliasN7M )->( !Eof() )
	 	
	 	nValorFix := ( cAliasN7M )->N7M_VALOR / ( cAliasN7M )->N7M_QTDSLD
	 	nQtdFix   := ( cAliasN7M )->N7M_QTDSLD
		
		( cAliasN7M )->( dbSkip() )
	Endif
	
	( cAliasN7M )->( dbCloseArea() )
		
return {nValorFix, nQtdFix}

/*{Protheus.doc} OGX700QLMT
Retorna a quantidade disponível para a fixação.
@author jean.schulze
@since 17/10/2017
@version undefined
@param cFilNgc, characters, descricao
@param cCodCtr, characters, descricao
@param cCodCad, characters, descricao
@type function
*/
Function OGX700QLMT(cFilNgc, cCodCtr, cCodCad)
	Local nQtdFixMax  := 0
	
	DbselectArea( "NNY" )
	NNY->(DbGoTop())
	NNY->(DbSetOrder(1))
	if NNY->(DbSeek(cFilNgc+cCodCtr+cCodCad))
		
		//busca a quantidade a ser fixada de preço
		nQtdFixMax := NNY->NNY_QTDINT - OGX700TNN8(cFilNgc, cCodCtr, cCodCad)
		
	endif
	
	NNY->( dbCloseArea() )
			
return nQtdFixMax

/*{Protheus.doc} OGX700QN7M
Retorna a quantidade disponível para fixação de componente.
@author jean.schulze
@since 17/10/2017
@version undefined
@param cFilNgc, characters, descricao
@param cCodCtr, characters, descricao
@param cCodCad, characters, descricao
@param cCodComp, characters, descricao
@type function
/*/
Function OGX700QN7M(cFilNgc, cCodCtr, cCodCad, cCodComp)
	Local cAliasN7M := GetNextAlias()
	Local nQtdFix   := 0
	
	//buscar o total fixado
	BeginSql Alias cAliasN7M

		SELECT N7M_FILIAL, N7M_CODCTR, N7M.N7M_CODCOM, N7M.N7M_CODCAD, SUM(N7M_QTDFIX) N7M_QTDFIX 
	  	  FROM %Table:N7M% N7M 
		WHERE N7M.%notDel%
		  AND N7M.N7M_FILIAL = %exp:cFilNgc% 
		  AND N7M.N7M_CODCTR = %exp:cCodCtr% 
		  AND N7M.N7M_CODCAD = %exp:cCodCad% 	
		  AND N7M.N7M_CODCOM = %exp:cCodComp% 			 		 
        GROUP BY N7M_FILIAL, N7M_CODCTR, N7M.N7M_CODCAD, N7M.N7M_CODCOM       
				         		           
	EndSQL
	
	DbselectArea( cAliasN7M )
	DbGoTop()
	if ( cAliasN7M )->( !Eof() )
	 	
	 	nQtdFix   := ( cAliasN7M )->N7M_QTDFIX
		
		( cAliasN7M )->( dbSkip() )
	Endif
	
	( cAliasN7M )->( dbCloseArea() )
		
return nQtdFix

/*{Protheus.doc} OGX700FIXA
Tratamento para gravação da fixação no contrato. 
@author jean.schulze
@since 02/10/2017
@version undefined
@param oModel, object, descricao
@type function
*/
function OGX700FIXA(oModel)
	Local lRet := .t.
	Local oModelN79 := oModel:GetModel("N79UNICO")
	
	If oModelN79:GetValue("N79_FIXAC") == "1" //fixação de preço
		//verifica se tem componente fixado - componentes fixados N7M e N7O- Negócios fixos X componentes fixos
		lRet := OGX700CPFX(oModel,oModelN79:GetValue("N79_CODCTR"))
		//verifica se é fixação de preço - NN8, NKA e N7N
		if lRet
			lRet := OGX700PRFX(oModel,oModelN79:GetValue("N79_CODCTR")) 
		endif	
	else
		//verifica se tem componente fixado - componentes fixados N7M
		 lRet := OGX700CPFX(oModel,oModelN79:GetValue("N79_CODCTR")) 
	endif 		
	
return lRet

/*{Protheus.doc} OGX700CANC
Proceesa o0 cancelamento de fixações
@author jean.schulze
@since 25/10/2017
@version undefined
@param oModel, object, descricao
@type function
*/
function OGX700CANC(oModel)
	Local lRet       := .t.
	Local oModelN79  := oModel:GetModel("N79UNICO")
	Local oModelN7A  := oModel:GetModel("N7AUNICO")
	Local oModelN7C  := oModel:GetModel("N7CUNICO")
	Local nA	     := 1
	Local nB	     := 1
	Local nQtdCancel := 0
	Local nQtdAbater := 0
	Local aMulta     := {}
	Local nPos       := 0
	
	//verifica se é cancelamento de fixação ou de contrato
	//cancelamento de contrato, procedimento para subtratir o contrato
	
	//cancelamento de fixação	
	if oModelN79:GetValue("N79_FIXAC") == "1" //se for preço     
		
		while nA <= oModelN7A:Length() //percorre as cadencias 
			
			oModelN7A:GoLine( nA )	
						
			If !oModelN7A:IsDeleted() .and. oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO" .and.  oModelN7A:GetValue( "N7A_QTDINT" ) > 0 
				//cancela saldo da NN8
				DbselectArea( "NN8" )
				NN8->(DbGoTop())
				NN8->(DbSetOrder(3)) //CODNGC+VERSAO - consulta por negócio
				
				if NN8->(DbSeek(oModelN79:GetValue("N79_FILIAL")+oModelN79:GetValue("N79_NGCREL")+oModelN79:GetValue("N79_VRSREL") +oModelN7A:GetValue("N7A_CODCAD")+oModelN7C:GetValue("N7C_CODCOM")))  
					
					//percorre os componentes da cadencia
					For nB := 1 to oModelN7C:Length() 
						oModelN7C:GoLine( nB )
						
						if oModelN7C:GetValue("N7C_TPCALC") $ "P|C" //Preço ou Custo
						
							//cancela e retorna saldo das N7M
							nQtdCancel := oModelN7A:GetValue("N7A_QTDINT")
						
							DbSelectArea("N7O")
							N7O->(DbGoTop())
							if N7O->(DbSeek(FwxFilial("N7O")+oModelN79:GetValue("N79_NGCREL")+oModelN79:GetValue("N79_VRSREL")+oModelN7A:GetValue("N7A_CODCAD")+oModelN7C:GetValue("N7C_CODCOM")))
								
								while FwxFilial("N7O")+oModelN79:GetValue("N79_NGCREL")+oModelN79:GetValue("N79_VRSREL")+oModelN7A:GetValue("N7A_CODCAD")+oModelN7C:GetValue("N7C_CODCOM") == N7O->N7O_FILIAL+N7O->N7O_CODNGC+N7O->N7O_VERSAO+N7O->N7O_CODCAD+N7O->N7O_CODCOM .and. nQtdCancel > 0
									
									if N7O->N7O_QTDALO > nQtdCancel
										nQtdAbater := nQtdCancel
									else
										nQtdAbater := N7O->N7O_QTDALO
									endif
																							
									DbselectArea( "N7M" )
									N7M->(DbGoTop())
									N7M->(DbSetOrder(1)) //busca por contrato
																	
									if N7M->(DbSeek(N7O->N7O_FILIAL+N7O->N7O_CODCTR+N7O->N7O_CODCAD+N7O->N7O_CODCOM+N7O->N7O_SEQFIX))
																								
										Reclock("N7M", .F.)
											//verifica se quem criou a fixação foi o negócio de preço, ou se usou fixação de componente anterior
											if alltrim(N7O->N7O_CODNGC+N7O->N7O_VERSAO) <> alltrim(N7M->N7M_CODNGC+N7M->N7M_VERSAO)	 //precisamos retornar os saldos disponíveis		
												N7M->N7M_QTDSLD += nQtdAbater
												N7M->N7M_QTDALO -= nQtdAbater
											else //reset na quantidade
												N7M->N7M_QTDFIX -= nQtdAbater
												N7M->N7M_QTDALO -= nQtdAbater
											endif
				 						N7M->(MsUnlock())     // Destrava o registro																							
																							
									else
										Help( , , "Ajuda", , "Não existe Componente com Saldo para apropriação. Verificar as fixações do componente.", 1, 0 )
										return .f.
									endif	
									
									//remove valores N7N
									DbselectArea( "N7N" )
									N7N->(DbGoTop())
									N7N->(DbSetOrder(1)) //busca por contrato
									if N7N->(DbSeek(N7O->N7O_FILIAL+N7O->N7O_CODCTR+NN8->NN8_ITEMFX+N7O->N7O_CODCOM+N7O->N7O_SEQFIX))
																								
										Reclock("N7N", .F.)
											N7N->N7N_QTDALO -= nQtdAbater
										N7N->(MsUnlock()) // Destrava o registro	
										
									else
										Help( , , "Ajuda", , "Não existe Componente com Saldo para apropriação. Verificar relacionamento de Preços e Componentes.", 1, 0 )
										return .f.
									endif		
																							
									//reset N7O
									Reclock("N7O", .F.)
										N7O->N7O_QTDALO -= nQtdAbater
									N7O->(MsUnlock())     
									
									//apropria a variavel controladora
									nQtdCancel -= nQtdAbater 
									
									N7O->(dbSkip())								
								enddo	
							
							endif
						endif	
						
						//apropria as multas
						if oModelN7C:GetValue("N7C_TPCALC") = "M" //Multa
							//verifica se a quantidade e valor foram preenchidos - vamos ter multa
							if oModelN7C:GetValue("N7C_VLRUN2") > 0 											
								//verifica se a multa já existe
								if (nPos := ASCAN(aMulta, {|x| AllTrim(x[1]) == oModelN7C:GetValue("N7C_CODCOM")}) ) > 0 //existe a multa
									aMulta[nPos][3] += oModelN7C:GetValue("N7C_VLRUN2")
								else								
									//busca os dados da multa e verifica se é a receber ou a pagar
									DbselectArea( "NK7" )
									NK7->(DbGoTop())
									NK7->(DbSetOrder(1)) //busca por contrato
									
									if NK7->(DbSeek(FwXfilial("NK7")+oModelN7C:GetValue("N7C_CODCOM")))										
										if NK7->NK7_GERMUL == "2" //Titulo a receber 
										
											aAdd(aMulta, {oModelN7C:GetValue("N7C_CODCOM"), NK7->NK7_GERMUL , oModelN7C:GetValue("N7C_VLRUN2"), NK7->NK7_MPREFI, NK7->NK7_MTIPO, NK7->NK7_MNATUR })
											
										endif										
									endif									
								endif								
							 endif						
						endif
								
					next nB	
					
					//reset on NN8										
					Reclock("NN8", .F.)
						NN8->NN8_QTDFIX -= oModelN7A:GetValue("N7A_QTDINT") //verificar mais os campos que vamos utiliza.
					NN8->(MsUnlock())     // Destrava o registro																					
																		
				else
					Help( , , "Ajuda", , "Não existe Fixação de Preço Com Saldo Suficiente.", 1, 0 )
					return .f.
				endif					
				
			endif
			
			nA++
		enddo			
		
	else //componente
		//se for componente - cancela as N7M
			
		while nA <= oModelN7A:Length() //percorre as cadencias 
			
			oModelN7A:GoLine( nA )	
						
			If !oModelN7A:IsDeleted() .and. oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO" 
			
				For nB := 1 to oModelN7C:Length() //percorre os componentes da cadencia
					oModelN7C:GoLine( nB )
										
					if oModelN7C:GetValue("N7C_QTAFIX") > 0  .and. oModelN7C:GetValue("N7C_TPCALC") $ "P|C" //Preço ou Custo //fixação e diferente de resultado
						 																				
						DbselectArea( "N7M" )
						N7M->(DbGoTop())
						N7M->(DbSetOrder(2)) //CODNGC+VERSAO - consulta por negócio
						
						if N7M->(DbSeek(oModelN79:GetValue("N79_FILIAL")+oModelN79:GetValue("N79_NGCREL")+oModelN79:GetValue("N79_VRSREL") +oModelN7A:GetValue("N7A_CODCAD")+oModelN7C:GetValue("N7C_CODCOM"))) .and.  N7M->N7M_QTDSLD >= oModelN7C:GetValue("N7C_QTAFIX")
																	
							Reclock("N7M", .F.)
								N7M->N7M_QTDSLD -= oModelN7C:GetValue("N7C_QTAFIX")
								N7M->N7M_QTDFIX -= oModelN7C:GetValue("N7C_QTAFIX")
	 						N7M->(MsUnlock())     // Destrava o registro																					
																				
						else
							Help( , , "Ajuda", , "Não existe Componente com Saldo para apropriação. Verificar as fixações do componente.", 1, 0 )
							return .f.
						endif								
							
					endif
					
					//apropria as multas
					if oModelN7C:GetValue("N7C_TPCALC") = "M" //Multa
						//verifica se a quantidade e valor foram preenchidos - vamos ter multa
						if oModelN7C:GetValue("N7C_VLRUN2") > 0 											
							//verifica se a multa já existe
							if (nPos := ASCAN(aMulta, {|x| AllTrim(x[1]) == oModelN7C:GetValue("N7C_CODCOM")}) ) > 0 //existe a multa
								aMulta[nPos][3] += oModelN7C:GetValue("N7C_VLRUN2")
							else								
								//busca os dados da multa e verifica se é a receber ou a pagar
								DbselectArea( "NK7" )
								NK7->(DbGoTop())
								NK7->(DbSetOrder(1)) //busca por contrato
								
								if NK7->(DbSeek(FwXfilial("NK7")+oModelN7C:GetValue("N7C_CODCOM")))										
									if NK7->NK7_GERMUL == "2" //Titulo a receber 
									
										aAdd(aMulta, {oModelN7C:GetValue("N7C_CODCOM"), NK7->NK7_GERMUL , oModelN7C:GetValue("N7C_VLRUN2"), NK7->NK7_MPREFI, NK7->NK7_MTIPO, NK7->NK7_MNATUR })
										
									endif										
								endif									
							endif								
						 endif						
					endif
					
				next nB	
			endif
			
			nA++
		enddo			
	endif
		
	//verifica se temos que criar as multas
	if len(aMulta) > 0
		For nB := 1 to  len(aMulta) //percorre os componentes da cadencia
			if aMulta[nB][2] == "2" //é multa a receber
				if !OGX700MTRC(oModel, aMulta[nB])
					return .f.
				endif
			endif
		next nB	
	endif
	
return .t.

function OGX700MTRC(oModel, aMultaInfo) //multa a receber
	Local aFina040  := {}
	Local nVlrTit   := aMultaInfo[3]
	Local nVlrCrz   := xMoeda( nVlrTit, oModel:GetValue("N79UNICO", "N79_MOEDA"), 1, dDataBase)
	
	Private lMsErroAuto := .F.
	
	dbSelectArea("NJ0")	
	NJ0->( dbSetOrder( 1 ) )
	if NJ0->( dbSeek( xFilial( "NJ0" ) + oModel:GetValue("N79UNICO", "N79_CODENT") + oModel:GetValue("N79UNICO", "N79_LOJENT") ) )  //achou o devedor
		aAdd( aFina040, { "E1_PREFIXO" , aMultaInfo[4]                        , Nil } )
		aAdd( aFina040, { "E1_TIPO"    , aMultaInfo[5]                        , Nil } )
		aAdd( aFina040, { "E1_NATUREZ" , aMultaInfo[6]                        , Nil } )
		aAdd( aFina040, { "E1_NUM"     , oModel:GetValue("N79UNICO", "N79_CODNGC") , Nil } )
		aAdd( aFina040, { "E1_PARCELA" , oModel:GetValue("N79UNICO", "N79_VERSAO") , Nil } )
		aAdd( aFina040, { "E1_CLIENTE" , NJ0->( NJ0_CODCLI )                  , Nil } )
		aAdd( aFina040, { "E1_LOJA"    , NJ0->( NJ0_LOJCLI )                  , Nil } )
		aAdd( aFina040, { "E1_EMISSAO" , dDataBase                            , Nil } )
		aAdd( aFina040, { "E1_VENCTO"  , oModel:GetValue("N79UNICO", "N79_DTMULT") , Nil } )
		aAdd( aFina040, { "E1_VALOR"   , nVlrTit                              , Nil } )
		aAdd( aFina040, { "E1_MOEDA"   , oModel:GetValue("N79UNICO", "N79_MOEDA")  , Nil } ) //moeda negociacao
		aAdd( aFina040, { "E1_VLCRUZ"  , nVlrCrz                              , Nil } )
		aAdd( aFina040, { "E1_ORIGEM"  , "OGA700"                             , Nil } )
		aAdd( aFina040, { "E1_CODSAF"  , oModel:GetValue("N79UNICO", "N79_CODSAF") , Nil } )
		aAdd( aFina040, { "E1_HIST"    , "Multa Contrato: " + oModel:GetValue("N79UNICO", "N79_CODCTR")  , Nil } ) //"Tit. Prov. Ctr. Orig."
		
		//aAdd( aFina040, { "E1_CTROG" , NJR->( NJR_CODCTR )     		, Nil } )
			
		MsExecAuto( { |x,y| Fina040( x, y ) }, aFina040, 3 ) //inclusao de titulos
		If lMsErroAuto
			MostraErro()
			return .f.
		EndIf
	else
		Help( , , "Ajuda", , "Não existe cliente para criar o título de multa a receber.", 1, 0 )
		return .f.
	endif
	
return .t.
/*{Protheus.doc} OGX700MPDC
//Verifica o componente de multa para geração do pedido de compra.
@author roney.maia
@since 07/11/2017
@version 1.0
@return ${return}, ${.T. - Pedido criado, .F. - Erro ao criar o pedido}
@param oModel, object, Objeto modelo da rotina OGA700
@param aMultaInfo, array, Array de multa com os dados necessarios
@type function
*/
Function OGX700MPDC(oModel)
	
	Local aArea			:= GetArea()
	Local aMultaInfo	:= {}
	Local oModelN7C		:= oModel:GetModel("N7CUNICO")
	Local oModelN79		:= oModel:GetModel("N79UNICO")
	Local oModelN7A		:= oModel:GetModel("N7AUNICO")
	Local lRet 			:= .T.
	Local nA			:= 1
	Local nB			:= 1
	
	
	While nA <= oModelN7A:Length() //percorre as cadencias 
		
		oModelN7A:GoLine( nA )				
		If !oModelN7A:IsDeleted() .AND. oModelN7A:GetValue( "N7A_USOFIX" ) != "LBNO" 
				
			For nB := 1 to oModelN7C:Length() //percorre os componentes da cadencia
				oModelN7C:GoLine( nB )
										
				//Verifica os componentes de multa
				If oModelN7C:GetValue("N7C_TPCALC") = "M" //Multa
					//verifica se a quantidade e valor foram preenchidos - vamos ter multa
					If oModelN7C:GetValue("N7C_VLRUN2") > 0 											
						//verifica se a multa já existe
						If (nPos := ASCAN(aMultaInfo, {|x| AllTrim(x[1]) == oModelN7C:GetValue("N7C_CODCOM")}) ) > 0 //existe a multa
							aMultaInfo[nPos][3] += oModelN7C:GetValue("N7C_VLRUN2")
						Else								
							//busca os dados da multa e verifica se é pedido de compra
							DbselectArea( "NK7" )
							NK7->(DbGoTop())
							NK7->(DbSetOrder(1)) //busca por contrato
							
							If NK7->(DbSeek(FwXfilial("NK7")+oModelN7C:GetValue("N7C_CODCOM")))										
								If NK7->NK7_GERMUL == "3" //Pedido de compra 
									aAdd(aMultaInfo, {oModelN7C:GetValue("N7C_CODCOM") /*Codigo do componente [1]*/,;
											 NK7->NK7_GERMUL/*Tipo de multa - Pedido de compra [2]*/,;
											 oModelN7C:GetValue("N7C_VLRUN2")/*Valor do componente de multa [3]*/,;
											 oModelN7C:GetValue("N7C_MOEDCO")/*Moeda.Componente [4]*/,;
											 oModelN7C:GetValue("N7C_TXCOTA")/*Cotação [5]*/,;
											 NK7->NK7_MPRODU /*ProdutoMulta [6]*/,;
											 NK7->NK7_MTES/*TES Multa [7]*/,;
											 NK7->NK7_MCONPG/*Condicao de pagamento multa [8]*/ ,;
											 oModelN79:GetValue("N79_DTMULT") /*Data de vencimento da multa [9]*/,;
											 oModelN79:GetValue("N79_CODCTR") /*Codigo do contrato do negócio [10]*/,;
											 oModelN79:GetValue("N79_CODNGC") /*Codigo do negócio [11]*/,;
											 oModelN7C:GetLine() /*Linha do componente de multa [12]*/,;
											 oModelN7A:GetLine() /*Linha da cadencia [13]*/ })
								EndIf										
							EndIf									
						EndIf								
					 EndIf						
				EndIf
				
			Next nB	
		Endif
		nA++
	EndDo
	
	If Select('NK7') > 0
		NK7->(dbCloseArea())
	EndIf
	
	If len(aMultaInfo) > 0
		For nB := 1 to  len(aMultaInfo) //percorre os componentes da cadencia
			//####################### GERA O PEDIDO DE COMPRA #####################################################
			If aMultaInfo[nB][2] == "3" //é um pedido de compra			
				Processa({|| lRet := OGX700PED(oModel, aMultaInfo[nB])}, "Gerando pedido de compra...") // # Gerando pedido de compra...			
				If !lRet
					Return lRet
				EndIf
			EndIf
			//########################################################################################################
		Next nB	
	EndIf
	
	RestArea(aArea)
	
Return lRet

/*{Protheus.doc} OGX700PED
//Gera o pedido de compra.
@author roney.maia
@since 08/11/2017
@version 1.0
@return ${return}, ${.T. - Pedido criado, .F. - Erro ao criar o pedido}
@param oModel, object, Objeto modelo da rotina OGA700
@param aMultaInfo, array, Array de multa com os dados necessarios
@type function
*/
Function OGX700PED(oModel, aMultaInfo)

	Local aArea			:= GetArea()
	Local oModelN7C		:= oModel:GetModel("N7CUNICO")
	Local oModelN79		:= oModel:GetModel("N79UNICO")
	Local oModelN7A		:= oModel:GetModel("N7AUNICO")
	Local aCab			:= {}
	Local aItens		:= {}
	Local aLinha		:= {}
	Local lRet 			:= .T.
	Local cDoc			:= ""
	Local cObs			:= "Multa Negócio: " + aMultaInfo[11]
	Local cDesc			:= ""
	Local nLinCom		:= aMultaInfo[12] // linha do componente de multa
	Local nLinCad		:= aMultaInfo[13] // linha da cadencia
			
	
	dbSelectArea('NJR')
	cDesc := Posicione('NJR', 1, FwXFilial('NJR') + aMultaInfo[10], 'NJR_DESCRI') // Descrição do contrato
	NJR->(dbCloseArea())
		
	// ###########  Obtém o ultimo número do documento de pedido de compra disponível ##########	
	dbSelectArea("SC7")
	SC7->(dbSetOrder(1))
	SC7->(dbSeek(FwXFilial("SC7")+"zzzzzz",.T.))
	SC7->(dbSkip(-1))
	cDoc := SC7->C7_NUM	
	
	If Empty(cDoc)
		cDoc := StrZero(1,Len(SC7->C7_NUM))
	Else
		cDoc := Soma1(cDoc)
	EndIf
	
	SC7->(dbCloseArea())
	// ##########################################################################################
		
	dbSelectArea("NJ0")	
	NJ0->(dbSetOrder(1))
	if NJ0->(dbSeek( xFilial( "NJ0" ) + oModel:GetValue("N79UNICO", "N79_CODENT") + oModel:GetValue("N79UNICO", "N79_LOJENT")))  //achou o devedor
		aCab := 	{{"C7_NUM"                  	, cDoc										, Nil},;
					{"C7_EMISSAO"                  	, dDataBase									, Nil},;
					{"C7_FORNECE"                  	, NJ0->NJ0_CODFOR 							, Nil},;
					{"C7_LOJA"                      , NJ0->NJ0_LOJFOR 							, Nil},;
					{"C7_COND"                    	, aMultaInfo[8]   							, Nil},;
					{"C7_FILENT"                    , FwXFilial('SC7')							, Nil},;          
					{"C7_TXMOEDA"                   , aMultaInfo[5]   							, Nil},; 
					{"C7_CONTATO"                  	, " "    									, Nil},;
					{"C7_MOEDA"                     , aMultaInfo[4] 							, Nil}}    
	                                                                                                
	    aLinha :=	{{"C7_ITEM"   					,"0001"    									, Nil},;
	             	{"C7_PRODUTO"					, aMultaInfo[6] 							, Nil},;
	             	{"C7_OBS"						, cObs 										, Nil},;          
	             	{"C7_DESCRI"					, cDesc 									, Nil},;
	             	{"C7_QUANT" 					, 1 										, Nil},;
	             	{"C7_PRECO" 					, aMultaInfo[3] 							, Nil},;
	             	{"C7_TOTAL" 					, aMultaInfo[3] 							, Nil},;
	             	{"C7_EMISSAO"					, dDataBase									, Nil},;
	             	{"C7_DATPRF"					, aMultaInfo[9]								, Nil},; 
	             	{"C7_TXMOEDA"   				, aMultaInfo[5]								, Nil},;               
	             	{"C7_MOEDA"    					, aMultaInfo[4]								, Nil},;
	             	{"C7_TES"    					, aMultaInfo[7]								, Nil}}                  
	    
	    aAdd(aItens,aLinha)                           
	    lMsErroAuto := .F.                    
	        
	    MSExecAuto({|u,v,x,y| MATA120(u,v,x,y)},1,aCab,aItens,3) // # Gerando pedido de compra...
	
		If lMsErroAuto
		     MostraErro()
		     NJ0->(dbCloseArea())
		     RestArea(aArea)
		     Return .F.
		Else
			oModelN7A:GoLine(nLinCad)
			oModelN7C:GoLine(nLinCom)
			oModelN7C:SetValue("N7C_NUMPED", cDoc)
		EndIf
	Else
		Help( , , "Ajuda", , "Não existe fornecedor para criar o pedido de compra. ", 1, 0)
		NJ0->(dbCloseArea())
		RestArea(aArea)
		Return .F.
	EndIf
	
	NJ0->(dbCloseArea())
	RestArea(aArea)

Return lRet

/*{Protheus.doc} OGX700CPED
//Exclui o Pedido de Venda.
@author roney.maia
@since 09/11/2017
@version 1.0
@return ${return}, ${.T. - Ok, .F. - Pedido não gerado}
@param cFilNgc, characters, Filial do Negócio
@param cCodNgc, characters, Código do Negócio
@param cVersao, characters, Versão do Negócio
@type function
*/
Function OGX700CPED(cFilNgc, cCodNgc, cVersao)

	Local aArea			:= GetArea()
	Local aCab			:= {}
	Local aItens		:= {}
	Local aLinha		:= {}
	Local lRet 			:= .T.
	Local aPedido		:= {}
	Local nIt			:= 0
	
	
	DbselectArea( "N7A" ) // Abre o alias da N7A - Cadencias do negócio
	N7A->(DbGoTop())
	N7A->(dbSetOrder(1))
	
	If N7A->(DbSeek(cFilNgc+cCodNgc+cVersao)) // Posiciona nas cadencias do negócio		
		While N7A->( !Eof() ) .AND. N7A->N7A_USOFIX != "LBNO" .AND. AllTrim(N7A->N7A_FILIAL+N7A->N7A_CODNGC+N7A->N7A_VERSAO) == AllTrim(cFilNgc+cCodNgc+cVersao) // Realiza o loop para verificar os componentes por cadencia
			
			dbSelectArea('N7C') // Abre o alias dos componentes do negócio
			N7C->(dbGoTop())
			N7C->(dbSetOrder(1))
			
			If N7C->(dbSeek(cFilNgc + cCodNgc + cVersao + N7A->N7A_CODCAD))
				While N7C->(!Eof()) .AND. AllTrim(N7C->N7C_FILIAL+N7C->N7C_CODNGC+N7C->N7C_VERSAO+N7C->N7C_CODCAD) == AllTrim(cFilNgc+cCodNgc+cVersao+N7A->N7A_CODCAD)
					If !Empty(N7C->N7C_NUMPED) // Se encontra o numero do pedido de compra no componente
						aAdd(aPedido, N7C->N7C_NUMPED) // Adiciona o pedido ao array
					EndIf
					N7C->(dbSkip())
				EndDo
			EndIf
			N7A->(dbSkip())
		EndDo
		
		N7C->(dbCloseArea())
	EndIf
	
	N7A->(dbCloseArea())
	
	If !Empty(aPedido)	// Se contem um pedido, procura o pedido e realiza a exclusão				
		dbSelectArea("SC7")
		SC7->(dbSetOrder(1))
		For nIt := 1 To Len(aPedido) // Exclui os pedidos referente as multas
			If SC7->(dbSeek(FwXFilial("SC7")+aPedido[nIt]))
				aCab := 		{{"C7_NUM"                  	, SC7->C7_NUM									, Nil},;
								{"C7_EMISSAO"                  	, SC7->C7_EMISSAO								, Nil},;
								{"C7_FORNECE"                  	, SC7->C7_FORNECE 								, Nil},;
								{"C7_LOJA"                      , SC7->C7_LOJA 									, Nil},;
								{"C7_COND"                    	, SC7->C7_COND   								, Nil},;
								{"C7_FILENT"                    , SC7->C7_FILENT								, Nil},;          
								{"C7_TXMOEDA"                   , SC7->C7_TXMOEDA   							, Nil},; 
								{"C7_CONTATO"                  	, SC7->C7_CONTATO   							, Nil},;
								{"C7_MOEDA"                     , SC7->C7_MOEDA 								, Nil}}    
				                                                                                                
				aLinha :=		{{"C7_ITEM"   					, SC7->C7_ITEM    								, Nil},;
				             	{"C7_PRODUTO"					, SC7->C7_PRODUTO 								, Nil},;
				             	{"C7_OBS"						, SC7->C7_OBS 									, Nil},;          
				             	{"C7_DESCRI"					, SC7->C7_DESCRI 								, Nil},;
				             	{"C7_QUANT" 					, SC7->C7_QUANT 								, Nil},;
				             	{"C7_PRECO" 					, SC7->C7_PRECO 								, Nil},;
				             	{"C7_TOTAL" 					, SC7->C7_TOTAL 								, Nil},;
				             	{"C7_EMISSAO"					, SC7->C7_EMISSAO								, Nil},;
				             	{"C7_DATPRF"					, SC7->C7_DATPRF								, Nil},; 
				             	{"C7_TXMOEDA"   				, SC7->C7_TXMOEDA								, Nil},;               
				             	{"C7_MOEDA"    					, SC7->C7_MOEDA									, Nil},;
				             	{"C7_TES"    					, SC7->C7_TES									, Nil},;
				             	{"C7_REC_WT" 					, SC7->(RECNO()) 								, Nil}}    // Campo necessario para exclusão              
				    
			    aAdd(aItens,aLinha)                           
			    lMsErroAuto := .F.                    
			        
			    MSExecAuto({|u,v,x,y| MATA120(u,v,x,y)},1,aCab,aItens,5) // # Excluindo pedido de compra...
			
				If lMsErroAuto
				     MostraErro()
				     SC7->(dbCloseArea())
				     RestArea(aArea)
				     Return .F.
				EndIf
				
				aCab 	:= {} // Reset de variaveis para o proximo pedido
				aItens 	:= {}
				aLinha 	:= {}
		
			Else
				Help( , , "Ajuda", , "Falha ao excluir o pedido de compra. ", 1, 0)
				SC7->(dbCloseArea())
				RestArea(aArea)
				Return .F.
			EndIf
		Next nIt
		
		SC7->(dbCloseArea())
		RestArea(aArea)
	EndIf
				
	RestArea(aArea)
	
Return lRet

/*******************************************************************
*********************TRATAMENTOS NO CONTRATO ***********************
/*******************************************************************/
/*{Protheus.doc} OGX700CTR
Geração do contrato
@author jean.schulze
@since 05/09/2017
@version undefined
@param oModel, object, descricao
@type function
*/
function OGX700CTR(oModel)
	Local oModelN79 := oModel:GetModel("N79UNICO")
	Local oModelNJR	:= Nil
	Local oAux 		:= Nil
	Local oStruct	:= Nil
	Local nI 		:= 0
	Local nJ 		:= 0
	Local nPos 		:= 0
	Local lRet 		:= .T.
	Local aAux 		:= {}
	Local nItErro 	:= 0
	Local lAux 		:= .T.
	Local cNjrCodCtr:= ' '
	
	//verifica se cria o contrato
	if oModel:GetValue("N79UNICO","N79_STATUS") == "3" /*Finalizado*/ .and. oModel:GetValue("N79UNICO","N79_TIPO") == "1" /*Novo Negócio*/ .and. oModel:GetValue("N79UNICO","N79_GERCTR") == '2' /*Contrato Não gerado*/ 
		//apropriar valores nas tabelas correspondentes
		aFldNJR := {}
		aFldNNY := {}
		
		CarrCtrArr(@aFldNJR, @aFldNNY, oModel) //carregar dados da tabela de contrato
	
		//coloca numa transação? yeah
		If oModelN79:GetValue("N79_OPENGC") == '1' //compras
			oModelNJR := FWLoadModel( 'OGA280' )
		ElseIf oModelN79:GetValue("N79_OPENGC") = '2'
			oModelNJR := FWLoadModel( 'OGA290' )
		EndIf
		
		// Temos que definir qual a operação deseja: 3 – Inclusão / 4 – Alteração / 5 - Exclusão
		oModelNJR:SetOperation( 3 )
		// Antes de atribuirmos os valores dos campos temos que ativar o modelo
		oModelNJR:Activate()
		
		// Instanciamos apenas a parte do modelo referente aos dados de cabeçalho
		oAux := oModelNJR:GetModel( 'NJRUNICO' )   
		// Obtemos a estrutura de dados do cabeçalho
		oStruct := oAux:GetStruct()
		aAux    := oStruct:GetFields()
		
		/*Negócios*/
		If lRet
			For nI := 1 To Len( aFldNJR )
				// Verifica se os campos passados existem na estrutura do cabeçalho
				If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) == AllTrim( aFldNJR[nI][1] ) } ) ) > 0
					// È feita a atribuição do dado aos campo do Model do cabeçalho
					If !( lAux := oModelNJR:SetValue( 'NJRUNICO', aFldNJR[nI][1],aFldNJR[nI][2] ) )
						// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
						// o método SetValue retorna .F.
						lRet := .F.
						Exit
					EndIf
				EndIf
			Next
		EndIf
		
		/*Cadências*/
		If lRet
			// Instanciamos apenas a parte do modelo referente aos dados do item
			oAux := oModelNJR:GetModel( 'NNYUNICO' )
			// Obtemos a estrutura de dados do item
			oStruct := oAux:GetStruct()
			aAux := oStruct:GetFields()
			nItErro := 0
			For nI := 1 To Len( aFldNNY )
				// Incluímos uma linha nova
				// ATENÇÃO: O itens são criados em uma estrutura de grid (FORMGRID), portanto já é criada uma primeira linha
				//branco automaticamente, desta forma começamos a inserir novas linhas a partir da 2ª vez
				If nI > 1
					// Incluímos uma nova linha de item
					If ( nItErro := oAux:AddLine() ) <> nI
						// Se por algum motivo o método AddLine() não consegue incluir a linha, // ele retorna a quantidade de linhas já // existem no grid. Se conseguir retorna a quantidade mais 1
						lRet := .F.
						Exit
					EndIf
				EndIf
				For nJ := 1 To Len( aFldNNY[nI] )
					// Verifica se os campos passados existem na estrutura de item
					If ( nPos := aScan( aAux, { |x| AllTrim( x[3] ) == AllTrim( aFldNNY[nI][nJ][1] ) } ) ) > 0
						If !( lAux := oModelNJR:SetValue( 'NNYUNICO', aFldNNY[nI][nJ][1], aFldNNY[nI][nJ][2] ) )
							// Caso a atribuição não possa ser feita, por algum motivo (validação, por exemplo)
							// o método SetValue retorna .F.
							lRet := .F.
							nItErro := nI
							Exit
						EndIf
					EndIf
				Next nJ
				If !lRet
					Exit
				EndIf
			Next nI
		EndIf
		
	
		If lRet
			// Faz-se a validação dos dados, note que diferentemente das tradicionais "rotinas automáticas"
			// neste momento os dados não são gravados, são somente validados.
			If ( lRet := oModelNJR:VldData() ) 
				// Se o dados foram validados faz-se a gravação efetiva dos
				// dados (commit)
				//guarda o código do contrato a ser gravado 
				cNjrCodCtr    := oModelNJR:GetValue("NJRUNICO","NJR_CODCTR")
				lRet := oModelNJR:CommitData()
			EndIf
			 	
		EndIf
		
		If lRet
						
			/******* TRATAMENTOS DE FIXAÇÃO/CANCELAMENTO ******/
			
			If oModelN79:GetValue("N79_FIXAC") == "1" //fixação de preço
				//verifica se tem componente fixado - componentes fixados N7M e N7O- Negócios fixos X componentes fixos
				lRet := OGX700CPFX(oModel,cNjrCodCtr)
				//verifica se é fixação de preço - NN8, NKA e N7N
				if lRet
					lRet := OGX700PRFX(oModel,cNjrCodCtr) 
				endif
			else
				//verifica se tem componente fixado - componentes fixados N7M
				lRet := OGX700CPFX(oModel,cNjrCodCtr) 
			endif 			
			
			if lRet 
				//Altera o campo de gera contrato para 1=SIM
				if oModel:GetOperation() == MODEL_OPERATION_VIEW
					RECLOCK("N79", .F.)
						N79->N79_CODCTR := cNjrCodCtr
						N79->N79_GERCTR := '1'
					MSUNLOCK()
				else
				   oModelN79:SetValue("N79_CODCTR", cNjrCodCtr)		
				   oModelN79:SetValue("N79_GERCTR", "1")	
				endif
			endif			
		Else
			// Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
			aErro := oModelNJR:GetErrorMessage()
			
			AutoGrLog( "Id do formulário de origem:" + ' [' + AllToChar( aErro[1] ) + ']' )
			AutoGrLog( "Id do campo de origem: " + ' [' + AllToChar( aErro[2] ) + ']' )
			AutoGrLog( "Id do formulário de erro: " + ' [' + AllToChar( aErro[3] ) + ']' )
			AutoGrLog( "Id do campo de erro: " + ' [' + AllToChar( aErro[4] ) + ']' )
			AutoGrLog( "Id do erro: " + ' [' + AllToChar( aErro[5] ) + ']' )
			AutoGrLog( "Mensagem do erro: " + ' [' + AllToChar( aErro[6] ) + ']' )
			AutoGrLog( "Mensagem da solução: " + ' [' + AllToChar( aErro[7] ) + ']' )
			AutoGrLog( "Valor atribuído: " + ' [' + AllToChar( aErro[8] ) + ']' )
			AutoGrLog( "Valor anterior: " + ' [' + AllToChar( aErro[9] ) + ']' )
			If nItErro > 0
				AutoGrLog( "Erro no Item: " + ' [' + AllTrim( AllToChar( nItErro ) ) + ']' )
			EndIf
			MostraErro()
			
			lRet := .F.
	
			//Altera o campo de gera contrato para 2= NÃO
			if oModel:GetOperation() == MODEL_OPERATION_VIEW
				RECLOCK("N79", .F.)
					N79->N79_CODCTR := ""
					N79->N79_GERCTR := '2'
				MSUNLOCK()
			else
			   oModelN79:SetValue("N79_CODCTR", "")		
			   oModelN79:SetValue("N79_GERCTR", "2")	
			endif	
			
			Help( ,,"Ajuda",,"Não foi possivel gerar o contrato.", 1, 0 ) //"AJUDA"
			
					
		EndIf
	
		// Desativamos o Model
		oModelNJR:DeActivate()
	endif
return (lRet)

/*{Protheus.doc} OGX700CPFX
Fixação de componente
@author jean.schulze
@since 08/09/2017
@version undefined
@param oModel, object, descricao
@param cNjrCodCtr, characters, descricao
@type function
*/
Function OGX700CPFX(oModel,cNjrCodCtr) 
	Local oModelN7C  := oModel:GetModel("N7CUNICO") 
	Local oModelN7A	 := oModel:GetModel("N7AUNICO")
	Local oModelN79	 := oModel:GetModel("N79UNICO")
	Local nA         := 1
	Local nB         := 0
	Local nSeqfix    := 0
		
	// para fixações vamos ter que debitar os valores, verificar para tratar em 2 frentes ... coinsumindo componente e criando novo registro... criar 2 modulações...
	
	while nA <= oModelN7A:Length() //percorre as cadencias 
		oModelN7A:GoLine( nA )	
		
				
		If !oModelN7A:IsDeleted() .and. oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO"
					
			For nB := 1 to oModelN7C:Length() //percorre os componentes da cadencia
				oModelN7C:GoLine( nB )
													
				If  !oModelN7C:IsDeleted()  .and. oModelN7C:GetValue("N7C_QTAFIX") > 0 .and. oModelN7C:GetValue("N7C_TPCALC") $ "P|C" //Preço ou Custo calcula os valores   
					
					nSeqfix := OGX700N7MS(FwxFilial("N7M"), cNjrCodCtr, oModelN7A:GetValue("N7A_CODCAD"), oModelN7C:GetValue("N7C_CODCOM")) //reset sequencie	
					
					nSeqfix++ //incremento no sequencie de dados
					
					//popula dados na N7M - Componentes Fixados
					DbSelectArea("N7M")
					Reclock("N7M", .T.)
					
						N7M->N7M_FILIAL := FwxFilial("N7M")
						N7M->N7M_CODCTR := cNjrCodCtr
						N7M->N7M_CODCAD := oModelN7A:GetValue("N7A_CODCAD")
						N7M->N7M_CODCOM := oModelN7C:GetValue("N7C_CODCOM")
						N7M->N7M_SEQFIX := PadL(cValToChar(nSeqfix), TamSX3( "N7M_SEQFIX" )[1], "0")
						N7M->N7M_DATA   := oModelN79:GetValue("N79_DATA")
						N7M->N7M_CODNGC := oModelN79:GetValue("N79_CODNGC")
						N7M->N7M_VERSAO	:= oModelN79:GetValue("N79_VERSAO")
						N7M->N7M_QTDFIX := oModelN7C:GetValue("N7C_QTAFIX")
						N7M->N7M_QTDALO := IIF(oModelN79:GetValue("N79_FIXAC") == "1" /*Preço*/,oModelN7C:GetValue("N7C_QTAFIX"), 0 )
						N7M->N7M_QTDSLD := IIF(oModelN79:GetValue("N79_FIXAC") == "1" /*Preço*/,0, oModelN7C:GetValue("N7C_QTAFIX") ) 
						N7M->N7M_QTDORI := oModelN7C:GetValue("N7C_QTAFIX")
						N7M->N7M_VALOR  := oModelN7C:GetValue("N7C_VLRCOM")
						N7M->N7M_UMCOM  := oModelN7C:GetValue("N7C_UMCOM")
						
					N7M->(MsUnlock()) // Destrava o registro
					
					//se usou para preço vamos colocar na N70	
					if oModelN79:GetValue("N79_FIXAC") == "1" //1-Preço , 2-Componente
						//GRVAR ASSOCIATIVA DE Negócios(Fixados) X Componentes Fixados 
					    DbSelectArea("N7O")
						Reclock("N7O", .T.)
							
							N7O->N7O_FILIAL := FwxFilial("N7O")
							N7O->N7O_CODNGC := oModelN79:GetValue("N79_CODNGC") 
							N7O->N7O_VERSAO	:= oModelN79:GetValue("N79_VERSAO")
							N7O->N7O_CODCAD := oModelN7A:GetValue("N7A_CODCAD")
							N7O->N7O_CODCOM := oModelN7C:GetValue("N7C_CODCOM")
							N7O->N7O_SEQFIX := PadL(cValToChar(nSeqfix), TamSX3( "N7O_SEQFIX" )[1], "0") //sequencia usada no cadastro de componente
							N7O->N7O_CODCTR := cNjrCodCtr
							N7O->N7O_QTDALO := oModelN7C:GetValue("N7C_QTAFIX")
							N7O->N7O_VALOR  := oModelN7C:GetValue("N7C_VLRCOM")
							N7O->N7O_ORINGC := oModelN79:GetValue("N79_CODNGC") //negócio que criou a fixação		
							N7O->N7O_ORIVER := oModelN79:GetValue("N79_VERSAO") //negócio que criou a fixação	
																															
						N7O->(MsUnlock())     // Destrava o registro
					endif
						
				EndIf				
				
			next nB
		EndIf
		nA++		
	endDo	
	
return .t.

/*{Protheus.doc} OGX700PRFX
Fixação de preço
@author jean.schulze
@since 08/09/2017
@version undefined
@param oModel, object, descricao
@param cNjrCodCtr, characters, descricao
@type function
*/
Function OGX700PRFX(oModel,cNjrCodCtr ) 
	Local oModelN7C  := oModel:GetModel("N7CUNICO") 
	Local oModelN7A	 := oModel:GetModel("N7AUNICO")
	Local oModelN79	 := oModel:GetModel("N79UNICO")
	Local cAliasN7M  := GetNextAlias()
	Local nA         := 1
	Local nB         := 0
	Local nSeqfix 	 := 1 
	Local nQtdFixNN8 := 0
	Local aQtdFixN7M := {}
	Local nVlrCompon := 0
	Local nValorComp := 0
	Local nQtAprFix  := 0
	Local nQtUseFix  := 0
	
	while nA <= oModelN7A:Length() //percorre as cadencias 
		oModelN7A:GoLine( nA )	
		
		nSeqfix := OGX700NN8S(oModelN79:GetValue("N79_FILIAL"), oModelN79:GetValue("N79_CODCTR"), oModelN7A:GetValue("N7A_CODCAD")) //reset sequencie
		
		If !oModelN7A:IsDeleted() .and. oModelN7A:GetValue( "N7A_USOFIX" ) <> "LBNO" .and. oModelN7C:GetValue("N7C_QTAFIX") > 0
			
			
			//busca os dados de componente de resultado para grava na NN8
			if !oModelN7C:IsDeleted()  
				//busca o preço negociado
				if oModelN7C:SeekLine( { {"N7C_TPPREC", "2"  } } ) //preço negociado
					
					nSeqfix++ //incremento no sequencie de dados
					
					//grava os dados
					DbSelectArea("NN8")
					Reclock("NN8", .T.)
						
						NN8->NN8_FILIAL := FwxFilial("NN8")
						NN8->NN8_CODCTR := cNjrCodCtr
						NN8->NN8_CODCAD := oModelN7A:GetValue("N7A_CODCAD")
						NN8->NN8_ITEMFX := PadL(cValToChar(nSeqfix), TamSX3( "NN8_ITEMFX" )[1], "0") //sequencia usada na NN8
 						NN8->NN8_CODNGC := oModelN79:GetValue("N79_CODNGC") 
						NN8->NN8_VERSAO	:= oModelN79:GetValue("N79_VERSAO")
 						NN8->NN8_TIPOFX := "1" //fixo
						NN8->NN8_STATUS := "2" //fixo  
						NN8->NN8_DATA   := oModelN79:GetValue("N79_DATA") 
						NN8->NN8_DATINI := oModelN7A:GetValue("N7A_DATINI")
						NN8->NN8_DATFIN := oModelN7A:GetValue("N7A_DATINI")
						NN8->NN8_QTDFIX := oModelN7C:GetValue("N7C_QTAFIX")
						//NN8->NN8_CODIDX := oModelN7C:GetValue("N7C_VLRCOM") - não usado
						NN8->NN8_MOEDA 	:= oModelN7C:GetValue("N7C_MOEDCO")
						NN8->NN8_TXMOED := oModelN7C:GetValue("N7C_TXCOTA")
						
						//valor na moeda corrente
						NN8->NN8_VLRUNI := oModelN7C:GetValue("N7C_VLRCOM") //verifica a necessidade de conversao para estar no valor da unidade de medida de preço
						NN8->NN8_VLRTOT := Round( oModelN7C:GetValue("N7C_VLRCOM") * AGRX001( oModelN7C:GetValue("N7C_UMCOM"), oModelN79:GetValue("N79_CODNGC"), oModelN7C:GetValue("N7C_QTAFIX") ) ,2 )    
						
						//valor sem impostos em R$
						NN8->NN8_VLRLIQ := NN8->NN8_VLRUNI // verificar o tratamento a ser realizado no estudo dos impostos
						NN8->NN8_VLRLQT := NN8->NN8_VLRTOT 
						
						
						//valor em outra moeda
						if oModelN7C:GetValue("N7C_MOEDCO") <> 1 
							
							If oModelN7C:GetValue("N7C_TXCOTA") <= 0 //se a cotação não foi informada
								NN8->NN8_VALUNI := Round(xMoeda( NN8->NN8_VLRUNI, oModelN7C:GetValue("N7C_MOEDCO"), 1, oModelN79:GetValue("N79_DATA") ,TamSX3("NN8_TXMOED")[2] ),TamSX3("NN8_VALUNI")[2] )  
							Else
								NN8->NN8_VALUNI  := Round(NN8->NN8_VLRUNI / oModelN7C:GetValue("N7C_TXCOTA"), TamSX3("NN8_VALUNI")[2] )
							EndIf
							
							//valor na unidade de medida de preço em dólar - converter
							NN8->NN8_VALTOT := Round( NN8->NN8_VALUNI * AGRX001( oModelN7C:GetValue("N7C_UMCOM"), oModelN79:GetValue("N79_CODNGC"), oModelN7C:GetValue("N7C_QTAFIX") ) ,2 )   
							
							//sem imposots na outra moeda
							NN8->NN8_VALLIQ := NN8->NN8_VALUNI 
							NN8->NN8_VALLQT := NN8->NN8_VALTOT  //total da fixação sem impostos
						else //moeda corrente
							//valor na unidade de medida de preço em dólar - converter
							NN8->NN8_VALUNI := NN8->NN8_VLRUNI
							NN8->NN8_VALTOT := NN8->NN8_VLRTOT
							
							//sem imposots na outra moeda
							NN8->NN8_VALLIQ := NN8->NN8_VLRUNI 
							NN8->NN8_VALLQT := NN8->NN8_VLRTOT //total da fixação sem impostos
							
						endif
																
					NN8->(MsUnlock())     // Destrava o registro	
				else
					Help( , , "Ajuda", , "Não existe Preço Negociado cadastrado. Verificar o cadastro de componentes.", 1, 0 )
					return .f.
				endif
			endif	
						
			
			For nB := 1 to oModelN7C:Length() //percorre os componentes da cadencia
				oModelN7C:GoLine( nB )
				
				//apropria o valor padrão para o componente 
				nValorComp := oModelN7C:GetValue("N7C_VLRCOM")
				
				//tratamento para composição de saldos dos componentes fixados - talvez tratar antes de criar novos componentes
				if oModelN79:GetValue("N79_TIPO") == "2"  .and. oModelN7C:GetValue("N7C_TPCALC") $ "P|C" //Preço ou Custo //fixação e diferente de resultado
					 
					nQtAprFix  := oModelN7A:GetValue("N7A_QTDINT") - oModelN7C:GetValue("N7C_QTAFIX") //quanto precisa consumir
						
					if nQtAprFix > 0 //temos componentes fixados para usar
																									
						DbselectArea( "N7M" )
						N7M->(DbGoTop())
						N7M->(dbSetOrder(1))
						if N7M->(DbSeek(oModelN79:GetValue("N79_FILIAL")+oModelN79:GetValue("N79_CODCTR")+oModelN7A:GetValue("N7A_CODCAD")+oModelN7C:GetValue("N7C_CODCOM")))
							
							nValorComp := 0 //reset value
							
							while N7M ->( !Eof() )  .and. nQtAprFix > 0 .and. alltrim(N7M->N7M_FILIAL+N7M->N7M_CODCTR+N7M->N7M_CODCAD+N7M->N7M_CODCOM) == alltrim(oModelN79:GetValue("N79_FILIAL")+oModelN79:GetValue("N79_CODCTR")+oModelN7A:GetValue("N7A_CODCAD")+oModelN7C:GetValue("N7C_CODCOM"))
								
								//debita a N7M
								if N7M->N7M_QTDSLD > 0 
																		
									nQtUseFix := IIF(nQtAprFix > N7M->N7M_QTDSLD, N7M->N7M_QTDSLD, nQtAprFix )	
									
									//grava a NKO
									DbSelectArea("N7O")
									Reclock("N7O", .T.)
										
										N7O->N7O_FILIAL := FwxFilial("N7O")
										N7O->N7O_CODNGC := oModelN79:GetValue("N79_CODNGC")
										N7O->N7O_VERSAO	:= oModelN79:GetValue("N79_VERSAO")
										N7O->N7O_CODCAD := N7M->N7M_CODCAD 
										N7O->N7O_CODCOM := N7M->N7M_CODCOM 
										N7O->N7O_SEQFIX := N7M->N7M_SEQFIX//sequencia usada no cadastro de componente
										N7O->N7O_CODCTR := N7M->N7M_CODCTR
										N7O->N7O_QTDALO := nQtUseFix
										N7O->N7O_VALOR  := N7M->N7M_VALOR
										N7O->N7O_ORINGC := oModelN79:GetValue("N79_CODNGC")//negócio que criou a fixação		
										N7O->N7O_ORIVER := oModelN79:GetValue("N79_VERSAO") //negócio que criou a fixação	
																																		
									N7O->(MsUnlock())     // Destrava o registro
																		
									Reclock("N7M", .F.)
										N7M->N7M_QTDALO += nQtUseFix
										N7M->N7M_QTDSLD -= nQtUseFix
										nValorComp      += N7M->N7M_VALOR * nQtUseFix
										nQtAprFix       -= nQtUseFix  //reduzo a quantidade que estou usando   
			 						N7M->(MsUnlock())     // Destrava o registro																					
									
								endif
								
								N7M ->(dbSkip())	
								
							enddo
							
							nValorComp := nValorComp / (oModelN7A:GetValue("N7A_QTDINT") - oModelN7C:GetValue("N7C_QTAFIX"))
						else
							Help( , , "Ajuda", , "Não existe Componente com Saldo para apropriação. Verificar as fixações do componente.", 1, 0 )
							return .f.
						endif
										
					endif 	
				endif
						
				//grava NKA
				DbSelectArea("NKA")
				Reclock("NKA", .T.)
					
					NKA->NKA_FILIAL := FwxFilial("N7M")
					NKA->NKA_CODCTR := cNjrCodCtr
					NKA->NKA_CODCAD := oModelN7A:GetValue("N7A_CODCAD")
					NKA->NKA_ITEMFX := PadL(cValToChar(nSeqfix), TamSX3( "NKA_ITEMFX" )[1], "0") //sequencia usada na NN8
					NKA->NKA_CODCOM := oModelN7C:GetValue("N7C_CODCOM")
					NKA->NKA_ITEMCO := oModelN7C:GetValue("N7C_ITEMCO")
					NKA->NKA_CODIDX := oModelN7C:GetValue("N7C_CODIDX") //código do indice
					NKA->NKA_DESCRI := ALLTRIM(POSICIONE("NK7",1,XFILIAL("NK7")+oModelN7C:GetValue("N7C_CODCOM"),"NK7_DESABR")) //posione
					NKA->NKA_TPVLR	:= "1" /*Normal*/
					NKA->NKA_MOEDCO := oModelN7C:GetValue("N7C_MOEDCO")
					NKA->NKA_UMCOM 	:= oModelN7C:GetValue("N7C_UMCOM")
					NKA->NKA_VLRIDX := oModelN7C:GetValue("N7C_VLRIDX") //fazer média ponderada ???
					NKA->NKA_VLRCOM := nValorComp //VERIFICAR QUANDO FOR FIXAÇÃO PARA REALIZAR A MÉDIA PONDERADA... OU O COMPONENTE DE RESULTADO JÁ ESTAR TRAVADO
					NKA->NKA_MOEDCT := oModelN7C:GetValue("N7C_MOEDA")
					NKA->NKA_UMPRC 	:= oModelN7C:GetValue("N7C_UMPRC")
					NKA->NKA_VLRUN1 := oModelN7C:GetValue("N7C_VLRUN1") //tomar cuidado para usar valores atualizados - sempre update quando quantidade fixada maior
					NKA->NKA_UMPROD := oModelN7C:GetValue("N7C_UMPROD")
					NKA->NKA_VLRUN2 := oModelN7C:GetValue("N7C_VLRUN2") //tomar cuidado para usar valores atualizados
					NKA->NKA_TXACOT := oModelN7C:GetValue("N7C_TXCOTA")
					NKA->NKA_CODNGC := oModelN79:GetValue("N79_CODNGC") 
					NKA->NKA_VERSAO	:= oModelN79:GetValue("N79_VERSAO")
												
				NKA->(MsUnlock())     // Destrava o registro
				
				//busca as N7O criadas e grava conforme o componente
				DbSelectArea("N7O")
				N7O->(DbGoTop())
				N7O->(DbSeek(FwxFilial("N7O")+oModelN79:GetValue("N79_CODNGC")+oModelN79:GetValue("N79_VERSAO")+oModelN7A:GetValue("N7A_CODCAD")+oModelN7C:GetValue("N7C_CODCOM")))
				while FwxFilial("N7O")+oModelN79:GetValue("N79_CODNGC")+oModelN79:GetValue("N79_VERSAO")+oModelN7A:GetValue("N7A_CODCAD")+oModelN7C:GetValue("N7C_CODCOM") == N7O->N7O_FILIAL+N7O->N7O_CODNGC+N7O->N7O_VERSAO+N7O->N7O_CODCAD+N7O->N7O_CODCOM
					//grava N7N
				    DbSelectArea("N7N")
					Reclock("N7N", .T.)
						
						N7N->N7N_FILIAL := FwxFilial("N7N")
						N7N->N7N_CODCTR := cNjrCodCtr
						N7N->N7N_ITEMFX := PadL(cValToChar(nSeqfix), TamSX3( "N7N_ITEMFX" )[1], "0") //sequencia usada no cadastro de componente
						N7N->N7N_CODCOM := oModelN7C:GetValue("N7C_CODCOM")
						N7N->N7N_SEQFIX := N7O->N7O_SEQFIX
						N7N->N7N_QTDALO := oModelN7C:GetValue("N7C_QTAFIX")
													
					N7N->(MsUnlock())     // Destrava o registro
					
					N7O->(DbSkip())
				enddo						
				
				
			next nB
						
		EndIf
				
		nA++		
	endDo
	
return .t.



/*{Protheus.doc} CarrCtrArr
CarRega o array de dados do contrato
@author jean.schulze
@since 08/09/2017
@version undefined
@param aFldNJR, array, descricao
@param aFldNNY, array, descricao
@param oModel, object, descricao
@type function
*/
Static Function CarrCtrArr(aFldNJR, aFldNNY, oModel)
	Local oModelN79 := oModel:GetModel("N79UNICO")  
	Local oModelN7A := oModel:GetModel("N7AUNICO")  
	Local oModelN7B := oModel:GetModel("N7BUNICO")   
	Local aAux	    := {}
	Local cX	    := {}
	
	//dados NJR
	aAdd( aFldNJR, { 'NJR_MODELO', '1'} ) 								//1=Pre-Contrato;2=Contrato;3=Automatico 
	aAdd( aFldNJR, { 'NJR_TIPO'  , If( oModelN79:GetValue("N79_OPENGC") == '1', '1','2')} ) 		//1 = compra / 2 = vendas 
	aAdd( aFldNJR, { 'NJR_DESCRI', oModelN79:GetValue('N79_DESCTR')} )
	aAdd( aFldNJR, { 'NJR_DATA'  , oModelN79:GetValue('N79_DATA')} )
	aAdd( aFldNJR, { 'NJR_CODENT', oModelN79:GetValue('N79_CODENT')} )
	aAdd( aFldNJR, { 'NJR_LOJENT', oModelN79:GetValue('N79_LOJENT')} )
	aAdd( aFldNJR, { 'NJR_CODOPE', oModelN79:GetValue('N79_CODOPE')} )
	aAdd( aFldNJR, { 'NJR_CODSAF', oModelN79:GetValue('N79_CODSAF')} )
	aAdd( aFldNJR, { 'NJR_CODPRO', oModelN79:GetValue('N79_CODPRO')} )
	aAdd( aFldNJR, { 'NJR_UM1PRO', oModelN79:GetValue('N79_UM1PRO')} )
	
	If !Empty(oModelN79:GetValue('N79_TABELA'))
		aAdd( aFldNJR, { 'NJR_TABELA', oModelN79:GetValue('N79_TABELA')} )
	EndIf
	
	aAdd( aFldNJR, { 'NJR_TESEST', oModelN79:GetValue('N79_TESEST')} )
	aAdd( aFldNJR, { 'NJR_QTDINI', oModelN79:GetValue('N79_QTDNGC')} )
	aAdd( aFldNJR, { 'NJR_QTDCTR', oModelN79:GetValue('N79_QTDNGC')} )
	aAdd( aFldNJR, { 'NJR_TIPFIX', oModelN79:GetValue('N79_TIPFIX')} )
	
	aAdd( aFldNJR, { 'NJR_VLRBAS', iif(oModelN79:GetValue('N79_VLRUNI') > 0, oModelN79:GetValue('N79_VLRUNI'), 0)} ) 
	aAdd( aFldNJR, { 'NJR_VLRTOT', iif(oModelN79:GetValue('N79_VALOR')  > 0, oModelN79:GetValue('N79_VALOR'), 0)} ) //verifica a unidade de medida
	aAdd( aFldNJR, { 'NJR_VLRUNI', iif(oModelN79:GetValue('N79_VLRUNI') > 0, oModelN79:GetValue('N79_VLRUNI'), 0)} ) //verifica a unidade de medida
		
	aAdd( aFldNJR, { 'NJR_UMPRC',  oModelN79:GetValue('N79_UMPRC')} )
	aAdd( aFldNJR, { 'NJR_TPFRET', oModelN79:GetValue('N79_TPFRET')} )
	aAdd( aFldNJR, { 'NJR_MOEDA',  oModelN79:GetValue('N79_MOEDA')} )
	aAdd( aFldNJR, { 'NJR_MODAL',  oModelN79:GetValue('N79_MODAL')} )
	aAdd( aFldNJR, { 'NJR_CODNGC', oModelN79:GetValue('N79_CODNGC')} )
	aAdd( aFldNJR, { 'NJR_VERSAO', oModelN79:GetValue('N79_VERSAO')} )
	aAdd( aFldNJR, { 'NJR_BOLSA', oModelN79:GetValue('N79_BOLSA')} )
	
	
	//dados cadencias
	For cX := 1 to oModelN7A:Length()
		oModelN7A:GoLine( cX )
		
		aAux := {}
		aAdd(aAux, {'NNY_ITEM',   oModelN7A:GetValue('N7A_CODCAD')})
		aAdd(aAux, {'NNY_DATINI', oModelN7A:GetValue('N7A_DATINI')})
		aAdd(aAux, {'NNY_DATFIM', oModelN7A:GetValue('N7A_DATFIM')})
		aAdd(aAux, {'NNY_MESEMB', oModelN7A:GetValue('N7A_MESEMB')})
		aAdd(aAux, {'NNY_QTDINT', oModelN7A:GetValue('N7A_QTDINT')})
		aAdd(aAux, {'NNY_DTLFIX', oModelN7A:GetValue('N7A_DTLFIX')})
		aAdd(aAux, {'NNY_MESBOL', oModelN7A:GetValue('N7A_MESBOL')})
		aAdd(aAux, {'NNY_ENTORI', oModelN7A:GetValue('N7A_ENTORI')})
		aAdd(aAux, {'NNY_LOJORI', oModelN7A:GetValue('N7A_LOJORI')})
		aAdd(aAux, {'NNY_ENTDES', oModelN7A:GetValue('N7A_ENTDES')})
		aAdd(aAux, {'NNY_LOJDES', oModelN7A:GetValue('N7A_LOJDES')})
		aAdd(aAux, {'NNY_MESANO', oModelN7A:GetValue('N7A_MESANO')})
		aAdd(aAux, {'NNY_IDXNEG', oModelN7A:GetValue('N7A_IDXNEG')})
		aAdd(aAux, {'NNY_IDXCTF', oModelN7A:GetValue('N7A_IDXCTF')})
		
		
		aAdd( aFldNNY, aAux )
	Next cX  
	
return .T.

/*{Protheus.doc} OGX700GRCT
Regerar Contrato
@author jean.schulze
@since 08/09/2017
@version undefined
@type function
*/
Function OGX700GRCT()
	Local lRetorno 	:= .T.
	Local oModel 	:= FwLoadModel("OGA700") 	
	Local cCodCtr   := ""
	Local cMsg      := ""
	
	If !(N79->N79_TIPO == "1" .and. !Empty(N79->N79_CODCTR) )/*Contrato Não gerado*/ .and. (N79->N79_STATUS == "3"  .or. IsInCallStack("OGA700APVA") ) //oriundo da aprovação ou com status 3 - finalizado
		//travar a execução quando já tem dados do novo negócio
		oModel:SetOperation(MODEL_OPERATION_VIEW)	//1 - visualizar
		//*Verificando se o Activate Falhou
   		If !oModel:Activate()	
			cMsg := oModel:GetErrorMessage()[3] + oModel:GetErrorMessage()[6]
			Help( ,,"Ajuda",,cMsg, 1, 0 ) //"AJUDA"
			Return(.F.)
		else
			Begin Transaction
				lRetorno := OGA700UPDN(oModel) //gerar contrato
			End Transaction	
		EndIf		

	ElseIf N79->N79_TIPO == "1" .and. !Empty(N79->N79_CODCTR)
		Help( ,,"Ajuda",,"Contrato já gerado. Favor verficar. Contrato: "+Alltrim(N79->N79_CODCTR), 1, 0 ) //"AJUDA"
		lRetorno := .F.
	EndIf	

Return(lRetorno)

/*{Protheus.doc} OGX700ERRO
Trata erro do model
@author jean.schulze
@since 01/11/2017
@version undefined
@param oModel, object, descricao
@type function
*/
Function OGX700ERRO(oModel)
	Local aErros := {}
	
	if oModel:HasErrorMessage()
		
		aErros := oModel:GetErrorMessage()
		if empty(aErros[6]) //exibe toda pilha de erro do model
			AutoGrLog( "Id do formulário de origem:" + ' [' + AllToChar( aErros[1] ) + ']' )
			AutoGrLog( "Id do campo de origem: " + ' [' + AllToChar( aErros[2] ) + ']' )
			AutoGrLog( "Id do formulário de erro: " + ' [' + AllToChar( aErros[3] ) + ']' )
			AutoGrLog( "Id do campo de erro: " + ' [' + AllToChar( aErros[4] ) + ']' )
			AutoGrLog( "Id do erro: " + ' [' + AllToChar( aErros[5] ) + ']' )
			AutoGrLog( "Mensagem do erro: " + ' [' + AllToChar( aErros[6] ) + ']' )
			AutoGrLog( "Mensagem da solução: " + ' [' + AllToChar( aErros[7] ) + ']' )
			AutoGrLog( "Valor atribuído: " + ' [' + AllToChar( aErros[8] ) + ']' )
			AutoGrLog( "Valor anterior: " + ' [' + AllToChar( aErros[9] ) + ']' )
			MostraErro()
		else //montamos um help
			Help( ,,"Ajuda",,aErros[6], 1, 0 ) //"AJUDA"
		endif
		
		return .t.
		
	endif
	
return .f.