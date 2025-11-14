#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FATA600.CH"
#INCLUDE "DBTREE.CH" 
#INCLUDE "MSOLE.CH"

#DEFINE FIELD_VIRTUAL 14
#DEFINE FIELD_IDFIELD  3
#DEFINE DEF_TFJ_ATIVO '1'			//TFJ_STATUS

Static lCondPgTab		:= .F.			//Flag para indicar se a tabela de preço possui condição de pagamento
Static lBlqProp  		:= Ft600BlqProp()		//Define se a proposta comercial será bloqueada.
Static aCronoFin		:= Ft600Crono()

//-------------------------------------------------------------------
/*/{Protheus.doc} Ft600MdlAct

Após a ativação do Model da Proposta Comercial (MPFormModel) inicializa 
alguns processos..

@author luiz.jesus
@since 18/03/2014
@version 12
/*/
//-------------------------------------------------------------------
Function Ft600MdlAct(oModel)

Local nOperation	:= oModel:GetOperation()
Local oMdlADY		:= oModel:GetModel("ADYMASTER")
Local oGridCusto	:= Nil 
Local lIncBkp		:= Iif( nOperation == 3, .T., .F. )//INCLUI				// Backup das variaveis INCLUI e ALTERA
Local lAltBkp		:= Iif( nOperation == 4, .T., .F. )//ALTERA				// Backup das variaveis INCLUI e ALTERA
Local lFt600Ini	:= ExistBlock("FT600INI")  
Local cRevisa   	:= ""   
Local TMPGIM		:= GetNextAlias()
Local lFirst		:= .T.
Local lOrcPrc	  	:= SuperGetMv("MV_ORCPRC",,.F.)
Local lRemOrcServ	:= nil
Local aItOrcSerRem	:= At600ARIOS()

If lOrcPrc .And. ValType(At740FGPC())=="O"
	At600STabPrc( "", "" )
	AT740FGXML(nil,nil,.T.)
EndIf

If nOperation == MODEL_OPERATION_INSERT

	If !Empty(AD1->AD1_CODCLI) //Considera Cliente
		oMdlADY:SetValue("ADY_CODIGO"	,AD1->AD1_CODCLI)
		oMdlADY:SetValue("ADY_LOJA"		,AD1->AD1_LOJCLI)
		oMdlADY:SetValue("ADY_DESENT"	,Posicione("SA1",1,xFilial("SA1")+AD1->AD1_CODCLI+AD1->AD1_LOJCLI,"A1_NOME"))
		oMdlADY:SetValue("ADY_ENTIDA"	,"1")
	Else //Considera Prospect
		oMdlADY:SetValue("ADY_CODIGO"	,AD1->AD1_PROSPE)
		oMdlADY:SetValue("ADY_LOJA"		,AD1->AD1_LOJPRO)
		oMdlADY:SetValue("ADY_DESENT"	,Posicione("SUS",1,xFilial("SUS")+AD1->AD1_PROSPE+AD1->AD1_LOJPRO,"US_NOME"))
		oMdlADY:SetValue("ADY_ENTIDA"	,"2")
	EndIf
	
	// -----------------------------------------------------+
	//  Carrega Grid Custos - Com todos default igual a SIM |
	// -----------------------------------------------------+
	If nModulo == 88 //Gestão de Transporte de Passageiros
	
	    //-- Recupera objeto grid (Pasta Custpos)
	    oGridCusto := oModel:GetModel("GIOCUSTOS")
	
		If oGridCusto <> NIl
	
			If Select(TMPGIM) > 0
				(TMPGIM)->(DbCloseArea())
			EndIf 
		
			cQuery := " SELECT GIM.GIM_FILIAL, GIM.GIM_COD,"  
			cQuery += " GIM.GIM_DESCRI, GIM.GIM_UM, GIM.GIM_CBASE"
			cQuery += " FROM " + RetSqlName("GIM") + " GIM "
			cQuery	+= " WHERE GIM_FILIAL = '"+xFilial("GIM")+"' "
			cQuery += " AND GIM_DEFAUL = '1' AND D_E_L_E_T_ = ' ' "
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),TMPGIM,.F.,.T.)
			
			(TMPGIM)->(DbGoTop())
					
			While (TMPGIM)->(!Eof() )	
			
				If lFirst 
					lFirst := .F.
				Else
					oGridCusto:AddLine()	
				EndIf		
								
				oGridCusto:SetValue("GIO_CUSTO"		, (TMPGIM)->GIM_COD )
				oGridCusto:SetValue("GIO_DCUSTO"	, (TMPGIM)->GIM_DESCRI )
				oGridCusto:SetValue("GIO_UM"		, (TMPGIM)->GIM_UM )
				oGridCusto:SetValue("GIO_DESUM"		, Posicione("SAH",1,xFilial("SAH")+(TMPGIM)->GIM_UM ,"AH_UMRES") )
				oGridCusto:SetValue("GIO_FORMUL"	, "2" )
				
				//-- Carrega campo Quantidade: 
				//-- Qtdade 1 : Vlr. do custo maior que zero 
				//-- Qtdade 0 : Vlr. do custo igual a zero	
				If (TMPGIM)->GIM_CBASE > 0
					oGridCusto:LoadValue("GIO_QUANT"	, 1 )	
                Else
					oGridCusto:LoadValue("GIO_QUANT"	, 0 )
				EndIf
							
				oGridCusto:LoadValue("GIO_CUSUNI"	, (TMPGIM)->GIM_CBASE )
				oGridCusto:SetValue("GIO_VALTOT"	, (TMPGIM)->GIM_CBASE  )
										
				(TMPGIM)->( DbSkip() )
							
			EndDo
		
			oGridCusto:GoLine(1)
			(TMPGIM)->(DbCloseArea())
		EndIf
	EndIf	
Else
	//Inicializa o Array aTipo9
	IniTp09(oModel)
	
	//Inicializa o cronograma financeiro
	If nOperation <> MODEL_OPERATION_DELETE
		A600CroFinance(oModel,.T.)	//Atualiza cronograma financeiro
	EndIf	
	
	If Len(aCronoFin) == 0
		aAdd(aCronoFin ,{"",Dtoc(dDataBase),0})
	EndIf

EndIf

If lFt600Ini
	ExecBlock( "FT600INI", .F.,.F., {oModel} )
EndIf

lRemOrcServ := .F.	
At600ARROS(lRemOrcServ)
aItOrcSerRem := {}
At600ARIOS(AClone(aItOrcSerRem))

Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} A600Categoria
Aciona rotina de caterorio e selecao de produto (FATA610 e 
preenhe a proposta com os produtos selecionados

@author CRM Vendas

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function A600Categoria(	cOportunida	, cTabPrc	, oGetDad1	, oGetDad2	,;
								oLisDad1	, oLisDad2	, aCOTot	, aCronoFin	,;
								aProdSel	)

Local nPos			:= 0	//Conteudo zero sera substituido pela posicao do campo na FieldGet
Local nC		 	:= 0	//Usado no FOR/NEXT
Local nI		 	:= 0	//Usado no FOR/NEXT
Local lF600CAT	:= ExistBlock("FT600CAT")  //Ponto de entrada para tratar os produtos que sao selecionados atraves da categoria de produtos
Local nValor		:= 0
Local cItemProd	:= "01"
Local nLinAtu		:= 0   
Local cItemPai	:= ""
Local cItemPrd		:= ""
Local lFt600Sel	:= ExistBlock("FT600SEL")
Local nPrcVen		:= 0
Local nValDes		:= 0
Local nVlTotal		:= 0
Local nQtdVen		:= 0 
Local oModel		:= FwModelActive()
Local oMdlAtu		:= Nil
Local oMdlPrd		:= oModel:GetModel("ADZPRODUTO")
Local oMdlAce		:= oModel:GetModel("ADZACESSOR")

// Criado ponto de entrada para usuario montar sua propria rotina de categoria de produtos retornando um array com os produtos/acessorios. 
// Documentar como o array devera ser retornado.
Local lFt600MCPrd 	:= ExistBlock("FT600MCPRD")
Local lFt600CpVar 	:= ExistBlock("FT600CPVAR")
Local cCondPag		:= ""

If	!Empty(cOportunida) .AND. !Empty(cTabPrc) 
	
	A600ChgObrigat(oMdlPrd:GetStruct(),.F.)
	A600ChgObrigat(oMdlAce:GetStruct(),.F.)
		
	If 	aProdSel == Nil
	   	If !lFt600MCPrd	   
   			aProdSel := FATA610() //Rotina de selecao de categoria e produtos
   		Else
   			aProdSel := ExecBlock("FT600MCPRD", .F.,.F., {oMdlPrd,oMdlAce} )   
   			If ValType(aProdSel) <> "A" 
   				aProdSel := {}
   			EndIf
   		EndIf
	EndIf
		
	For nC:=1 To Len(aProdSel)
	
		If	aProdSel[nC,5] == "P"
			oMdlAtu := oModel:GetModel("ADZPRODUTO")		//Produto
		Else
			oMdlAtu := oModel:GetModel("ADZACESSOR")		//Acessorio
		Endif			 

		If !oMdlAtu:IsEmpty() .OR. oMdlAtu:IsDeleted()
			nLinAtu := oMdlAtu:AddLine(.T.)
			oMdlAtu:GoLine(nLinAtu)
		EndIf
				
		nValor := 0
		cItemPrd := StrZero(oMdlAtu:Length(),TamSX3("ADZ_ITEM")[1])
		
		If aProdSel[nC,5] == "P"
			cItemPai	:= cItemPrd
		EndIf
		
		DbSelectArea("DA1")
		DbSetOrder(1)
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		
		If SB1->(DbSeek(xFilial("SB1")+aProdSel[nC,1]))
	
			For nI := 1 To Len(oMdlAtu:aHeader)	
				
				Do Case  
					
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_PRODUT"
						oMdlAtu:LoadValue("ADZ_PRODUT",aProdSel[nC,1])
					
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_DESCRI"
						oMdlAtu:SetValue("ADZ_DESCRI",SB1->B1_DESC)
					
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_UM"
						oMdlAtu:SetValue("ADZ_UM",SB1->B1_UM)
					
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_MOEDA"
						If DA1->(DbSeek(xFilial("DA1") + M->ADY_TABELA + aProdSel[nC,1])) .AND. (DA1->DA1_MOEDA <> 0 )
							oMdlAtu:SetValue("ADZ_MOEDA",Str(DA1->DA1_MOEDA,1))
						Else
							oMdlAtu:SetValue("ADZ_MOEDA",SB1->B1_MCUSTD)
						EndIf
					     
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_CONDPG"
						
						If lFt600CpVar
							cCondPag := ExecBlock("FT600CPVAR",.F.,.F.,{"A600CATEGORIA","ADZ_CONDPG",aProdSel[nC]})
							If ValType(cCondPag) == "C" 
								oMdlAtu:SetValue("ADZ_CONDPG",cCondPag )	
							Else
						   		oMdlAtu:SetValue("ADZ_CONDPG",A600CondPgto(FwFldGet('ADY_TABELA')) )		
							EndIf
						Else
							oMdlAtu:SetValue("ADZ_CONDPG",A600CondPgto(FwFldGet('ADY_TABELA')) )
						EndIf
		
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_TES"
						If !Empty(FwFldGet('ADY_TES'))
							oMdlAtu:SetValue("ADZ_TES",FwFldGet('ADY_TES') )	
						Else
							oMdlAtu:SetValue("ADZ_TES",SB1->B1_TS )
						EndIf
						
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_QTDVEN"
					
						//Ponto de entrada para alterar a quantidade da venda.
						If lFt600CpVar
							nQtdVen := ExecBlock( "FT600CPVAR", .F., .F., { "A600CATEGORIA", "ADZ_QTDVEN", aProdSel[nC,1],aProdSel[nC,2],aProdSel[nC,3],aProdSel[nC,4],aProdSel[nC,5],aProdSel[nC,6] } )				
							If ValType( nQtdVen ) <> "N"
								nQtdVen := 1
							EndIf
						Else
							nQtdVen := aProdSel[nC,6]
						EndIf
								
						oMdlAtu:LoadValue("ADZ_QTDVEN", nQtdVen )
		
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_PRCVEN" 
					
						If	lF600CAT
							//Passa por parametro o codigo do produto
							nValor := ExecBlock("FT600CAT",.F.,.F.,{aProdSel[nC,1],aProdSel[nC,2],aProdSel[nC,3],aProdSel[nC,4],aProdSel[nC,5],aProdSel[nC,6]})
							If 	ValType(nValor) <> "N"
								nValor := 0
							EndIf
						Endif  
						
						If	nValor == 0
							nValor := A600TabPreco(cTabPrc,aProdSel[nC,1])
						Endif
					
						oMdlAtu:SetValue("ADZ_PRCVEN",nValor )
		
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_PRCTAB" 
					
						If	lF600CAT	//Ponto de entrada tambem acionado para o campo ADZ_PRCTAB 
							nValor := ExecBlock("FT600CAT",.F.,.F.,{aProdSel[nC,1],aProdSel[nC,2],aProdSel[nC,3],aProdSel[nC,4],aProdSel[nC,5],aProdSel[nC,6]})
							If 	ValType(nValor) <> "N"
								nValor := 0
							EndIf
						Endif  
							
						If nValor == 0
							nValor := A600TabPreco(cTabPrc,aProdSel[nC,1]) 
						Endif
							
						oMdlAtu:SetValue("ADZ_PRCTAB",nValor )    
						
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_TOTAL"
						oMdlAtu:SetValue("ADZ_TOTAL",aProdSel[nC,6] * nValor )
	
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_DESCON"
						If FwFldGet('ADY_DESCON') > 0
							oMdlAtu:SetValue("ADZ_PRCVEN",FwFldGet('ADY_DESCON') )
							A600AtuDesc(@nPrcVen,@nValDes,@nVlTotal, nValor, aProdSel[nC,6], .T.)							
							oMdlAtu:SetValue("ADZ_PRCVEN",nPrcVen )							
							oMdlAtu:SetValue("ADZ_TOTAL",nVlTotal )
							oMdlAtu:SetValue("ADZ_VALDES",nValDes )
						Else
							oMdlAtu:SetValue("ADZ_DESCON", CriaVar(oMdlAtu:aHeader[nI][2],.T.) )	
						EndIf
					
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_VALDES"
						If FwFldGet('ADY_DESCON') > 0 .And. nValDes > 0
							oMdlAtu:SetValue("ADZ_VALDES",nValDes )
						Else
							oMdlAtu:SetValue("ADZ_VALDES",CriaVar(oMdlAtu:aHeader[nI][2],.T.) )	
						EndIf
					
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_ITPAI" .AND.  aProdSel[nC,5] <> "P"
						oMdlAtu:SetValue("ADZ_ITPAI",cItemPai )
					
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_TPPROD"
						If !Empty(FwFldGet('ADY_TPPROD'))
							oMdlAtu:SetValue("ADZ_TPPROD",FwFldGet('ADY_TPPROD') )
						Else
							oMdlAtu:SetValue("ADZ_TPPROD",CriaVar(oMdlAtu:aHeader[nI][2],.T.) )	
						EndIf
					
					Case AllTrim(oMdlAtu:aHeader[nI,2]) == "ADZ_LOCAL"
						If !Empty(FwFldGet('ADY_LOCAL'))
							oMdlAtu:SetValue("ADZ_LOCAL",FwFldGet('ADY_LOCAL') )
						Else
							oMdlAtu:SetValue("ADZ_LOCAL",CriaVar(oMdlAtu:aHeader[nI][2],.T.) )	
						EndIf				
		                   	
	            EndCase
	
			Next nI
		
		EndIf
		
	 Next nC
	 
	A600ChgObrigat(oMdlPrd:GetStruct(),.T.)
	A600ChgObrigat(oMdlAce:GetStruct(),.T.)
	 
	If lFt600Sel
		ExecBlock( "FT600SEL", .F.,.F., {oMdlPrd,oMdlAce} )
	EndIf
	
	oMdlPrd:GoLine(1)		//Produto
	oMdlAce:GoLine(1)		//Acessorio

ElseIf	Empty(cOportunida)
	MsgAlert(STR0020,STR0019) //#"Informe a oportunidade de venda !","Atencao"
	Return(.F.)
Else
	MsgAlert(STR0021,STR0019) //#"Informe a tabela de preco !","Atencao"
	Return(.F.)
Endif

A600CroFinance() //Atualiza cronograma financeiro


A600Total()	//Atualiza total geral

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} At600Categoria

Load das informações no Model

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function At600Categoria(	cOportunida,cTabPrc,aCOTot,aCronoFin,aProdSel	)

Local nC		 	:= 0	//Usado no FOR/NEXT
Local nI		 	:= 0	//Usado no FOR/NEXT
Local nValor		:= 0
Local nLinAtu		:= 01
Local nPrcVen		:= 0
Local nValDes		:= 0
Local nVlTotal		:= 0
Local nQtdVen		:= 0
Local lContinua		:= .T.
Local lFt600Sel	    := ExistBlock("FT600SEL")
Local lFt600CpVar	:= ExistBlock("FT600CPVAR")
Local lF600CAT		:= FindFunction("U_FT600CAT")  //Ponto de entrada para tratar os produtos que sao selecionados atraves da categoria de produtos
Local oModel		:= FWModelActive()
Local oMdlProd 		:= oModel:GetModel('ADZPRODUTO')
Local oMdlAcess 	:= oModel:GetModel('ADZACESSOR')
Local cFolder		:= ""
 
If	!Empty(cOportunida) .AND. !Empty(cTabPrc)

	oMdlAcess:GoLine(1) 
	
	A600ChgObrigat(oMdlProd:GetStruct(),.F.)
	A600ChgObrigat(oMdlAcess:GetStruct(),.F.)
	
	If 	aProdSel == Nil
		aProdSel := FATA610() //Rotina de selecao de categoria e produtos
	EndIf
 
	For nC:=1 To Len(aProdSel)

		If	aProdSel[nC,5] == "P"
			cFolder := "ADZPRODUTO"
			//Verifica se é a primeira linha e se o model está vazio
			If oMdlProd:GoLine(oMdlProd:GetLine()) > 1 .And. !oMdlAcess:IsEmpty()
				//Verifica se a linha está vazia
				If (Empty(oMdlProd:GetValue("ADZ_DESCRI")) .And. oMdlProd:GetValue("ADZ_PRCTAB") == 0 ) .And. oMdlProd:IsInserted()
					nLinAtu	:= oMdlProd:AddLine()
					oMdlProd:GoLine(nLinAtu)
				EndIf
			EndIf
		Else		
			cFolder := "ADZACESSOR"
			If !oMdlAcess:IsEmpty() .OR. oMdlAcess:IsDeleted()
				nLinAtu	:= oMdlAcess:AddLine(.T.)
				oMdlAcess:GoLine(nLinAtu)
			EndIf
		Endif


		DbSelectArea("DA1")
		DA1->(DbSetOrder(1))

		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))

		If SB1->(DbSeek(xFilial("SB1")+aProdSel[nC,1])) .And. lContinua

			//Zera a variavel de calculo de preço
			nValor := 0
						
			oModel:LoadValue(cFolder,"ADZ_PRODUT", aProdSel[nC,1])
					
			oModel:LoadValue(cFolder,"ADZ_DESCRI", SB1->B1_DESC)
				
			oModel:LoadValue(cFolder,"ADZ_UM", SB1->B1_UM)
	
			If DA1->(DbSeek(xFilial("DA1") + FwFldGet("ADY_TABELA") + aProdSel[nC,1])) .AND. (DA1->DA1_MOEDA <> 0 )
				oModel:LoadValue(cFolder,"ADZ_MOEDA", Str(DA1->DA1_MOEDA,1))
			Else
				oModel:LoadValue(cFolder,"ADZ_MOEDA", SB1->B1_MCUSTD)
			EndIf
		
			oModel:LoadValue(cFolder,"ADZ_CONDPG", A600CondPgto(FwFldGet("ADY_TABELA")))
					
			If !Empty(FwFldGet("ADY_TES"))
				oModel:LoadValue(cFolder,"ADZ_TES", FwFldGet("ADY_TES"))
			Else
				oModel:LoadValue(cFolder,"ADZ_TES", SB1->B1_TS)
			EndIf
			
			//Ponto de entrada para alterar a quantidade da venda.
			If lFt600CpVar
				nQtdVen := ExecBlock( "FT600CPVAR", .F., .F.,{"AT600CATEGORIA","ADZ_QTDVEN",aProdSel[nC,1],aProdSel[nC,2],aProdSel[nC,3],aProdSel[nC,4],aProdSel[nC,5],aProdSel[nC,6]})				
				If ValType( nQtdVen ) <> "N"
					nQtdVen := 1
				EndIf
			Else
				nQtdVen := aProdSel[nC,6]
			EndIf
			
			oModel:LoadValue(cFolder,"ADZ_QTDVEN", nQtdVen)
								
			If	lF600CAT
				//Passa por parametro o codigo do produto
				nValor := U_FT600CAT(aProdSel[nC,1],aProdSel[nC,2],aProdSel[nC,3],aProdSel[nC,4],aProdSel[nC,5],aProdSel[nC,6])
				If 	ValType(nValor) <> "N"
					nValor := 0
				EndIf
			Endif
						
			If nValor == 0
				nValor := A600TabPreco(cTabPrc,aProdSel[nC,1])
			Endif
		
			oModel:LoadValue(cFolder,"ADZ_PRCVEN", nValor)
				
			oModel:LoadValue(cFolder,"ADZ_PRCTAB", nValor)
				
			oModel:SetValue(cFolder,"ADZ_TOTAL", FwFldGet("ADZ_QTDVEN") * nValor)
					
			If FwFldGet("ADY_DESCON") > 0
				oModel:LoadValue(cFolder,"ADZ_DESCON", FwFldGet("ADY_DESCON"))
				A600AtuDesc(@nPrcVen,@nValDes,@nVlTotal, nValor, aProdSel[nC,6], .T., cFolder)
				oModel:LoadValue(cFolder,"ADZ_PRCVEN", nPrcVen)
				oModel:LoadValue(cFolder,"ADZ_TOTAL", nVlTotal)
				oModel:LoadValue(cFolder,"ADZ_VALDES", nValDes)
			Else
				oModel:LoadValue(cFolder,"ADZ_DESCON", 0)
			EndIf
					
			If FwFldGet("ADY_DESCON") > 0 .And. nValDes > 0
				oModel:LoadValue(cFolder,"ADZ_VALDES", nValDes)
			Else
				oModel:LoadValue(cFolder,"ADZ_VALDES", 0)
			EndIf
					
			If aProdSel[nC,5] <> "P"
				oModel:LoadValue(cFolder,"ADZ_ITPAI", oMdlProd:GetValue("ADZ_ITEM"))
			EndIf
				
			If !Empty(FwFldGet("ADY_TPPROD"))
				oModel:LoadValue(cFolder,"ADZ_TPPROD", FwFldGet("ADY_TPPROD"))
			EndIf
				
			If !Empty("M->ADY_LOCAL")
				oModel:LoadValue(cFolder,"ADZ_LOCAL", FwFldGet("ADY_LOCAL"))
			EndIf

		EndIf


	Next nC
	
	A600ChgObrigat(oMdlProd:GetStruct(),.T.)
	A600ChgObrigat(oMdlAcess:GetStruct(),.T.)
Endif

//Posiciona a grid de exibição no primeiro registro
If oMdlAcess:Length() > 1
	oMdlAcess:GoLine( 1 )
EndIf

Return Nil


//-------------------------------------------------------------------
/*/{Protheus.doc} A600TabPreco

Retorna o preço de venda do produto

@author Vendas CRM
@since 18/03/2014
@version 12
/*/
//-------------------------------------------------------------------
Function A600TabPreco(cTabPrc,cCodPro,nMoeda)

Local aAreaAtu	:= GetArea()   						//Guarda a area atual 
Local nNumPRC 	:= 0 								//Preco do produto
Local laRound	:= SuperGetMV("MV_FT600RD",,.F.)   //Aplica arredondamento no preco de venda da tabela de preco.

DEFAULT nMoeda := 1

dbSelectArea("DA1")
dbSetOrder(1)
If	dbSeek(xFilial("DA1")+cTabPrc+cCodPro) .AND. DA1->DA1_PRCVEN > 0  
	nNumPRC := xMoeda(DA1->DA1_PRCVEN,DA1->DA1_MOEDA,nMoeda)
Else 
	dbSelectArea("SB1")
	dbSetOrder(1)	
	If	dbSeek(xFilial("SB1")+cCodPro)	.AND. B1_PRV1 > 0
		nNumPRC := B1_PRV1
	Endif
Endif 

If laRound
	nNumPRC := Round(nNumPRC,TamSX3("ADZ_PRCVEN")[2])
Endif 

RestArea(aAreaAtu)

Return(nNumPRC)

//-------------------------------------------------------------------
/*/{Protheus.doc} At600GrvRun
Encapsula a gravação da proposta. 

@author luiz.jesus
@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function At600GrvRun(oModel)

Local nOpcx		:= oModel:GetOperation()
Local lIntECM 	:= SuperGetMv("MV_CRMXECM",,.F.)
Local lRetorno	:= .F.
Local lFT600GRV	:= ExistBlock("FT600GRV") 				//Ponto de entrada acionado antes da gravacao da Proposta Comercial
Local lFT600FGR	:= ExistBlock("FT600FGR") 				//Ponto de entrada acionado após a gravacao da Proposta Comercial e do Orçamento
Local lGrava		:= .T.
Local oMdlADY 		:= oModel:GetModel("ADYMASTER")
Local cPropos		:= oMdlADY:GetValue("ADY_PROPOS")
Local cPRevisa		:= oMdlADY:GetValue("ADY_PREVIS")
Local oMdlAD1		:= oMdlOpor:GetModel("AD1MASTER")
Local oMdlGridADZ	:= oModel:GetModel("ADZPRODUTO") 
Local oMdlADZAce	:= oModel:GetModel("ADZACESSOR") 
Local nRecEst		:= 0
Local cRunMsg		:= ""
Local nX      	:= 0
Local nLinha     	:= 0
Local lCopia		:= .F.
Local nPosRec		:= 0
Local nPosOrc		:= 0
Local nRecno		:= 0
Local nY      	:= 0
Local nDelTFJ 		:= 0

If nOpcx == MODEL_OPERATION_INSERT .Or. nOpcx == MODEL_OPERATION_UPDATE
	
	// Caso seja a cópia deverá ser limpado alguns campos do formulário, para tirar a relação com a proposta que está sendo copiada.. 
	If nOpcx == MODEL_OPERATION_INSERT .AND. AllTrim(oMdlGridADZ:GetValue("ADZ_ORCAME")) <> ""
		
		lCopia := .T.
		//Sendo a operação Cópia, limpar o orçamento de todos os itens para tirar a relção com a porposta que está sendo copiada.
		nLinha := 	oMdlGridADZ:GetLine() // guardando linha inicial
		For nX := 1 to oMdlGridADZ:Length()
			oMdlGridADZ:GoLine(nX)
			If !oMdlGridADZ:IsEmpty() 
				oMdlGridADZ:LoadValue("ADZ_PROPOS", cPropos )
				oMdlGridADZ:LoadValue("ADZ_REVISA", cPRevisa )
				oMdlGridADZ:LoadValue("ADZ_ORCAME","")
			EndIf
		Next nX
		oMdlGridADZ:GoLine(nLinha)
		 
		nLinha := 	oMdlADZAce:GetLine() // guardando linha inicial
		For nX := 1 to oMdlGridADZ:Length()
			oMdlADZAce:GoLine(nX)
			If !oMdlADZAce:IsEmpty() 
				oMdlADZAce:LoadValue("ADZ_PROPOS", cPropos )
				oMdlADZAce:LoadValue("ADZ_REVISA", cPRevisa )
				oMdlADZAce:LoadValue("ADZ_ORCAME","")
	EndIf
		Next nX
		oMdlADZAce:GoLine(nLinha)
		 
	EndIf
	
	//Ponto de entrada acionado antes da gravacao da Proposta Comercial e do Orçamento
	If ( lFT600GRV )
		lGrava := ExecBlock( "FT600GRV", .F., .F., { oModel } )
		If ( ValType( lGrava ) <> 'L' )
			lGrava := .T.
		EndIf
	EndIf
	
	If ( lGrava )
		
		Begin Transaction
			
			If At600RunProp(oModel,lCopia)
				//Realiza a gravação da Proposta e Orçamento
				FATA600AGR(oMdlGridADZ)
				lRetorno := FWFormCommit(oModel)
				
				nPosRec := aScan( oModel:GetModel("ADZPRODUTO"):AHEADER, { |x| AllTrim(x[2]) == "R_E_C_N_O_" })
				nPosOrc := aScan( oModel:GetModel("ADZPRODUTO"):AHEADER, { |x| AllTrim(x[2]) == "ADZ_ORCAME" })
				
				//Atualiza código do orçamento
				For nY:=1 To Len(oModel:GetModel("ADZPRODUTO"):ADATAMODEL)
					nRecno := oModel:GetModel("ADZPRODUTO"):ADATAMODEL[nY][1][1][nPosRec]
					ADZ->(DbGoTo(nRecno))
					If oModel:GetModel("ADZPRODUTO"):ADATAMODEL[nY][1][1][20] <> ADZ->ADZ_ORCAME
						DbSelectArea("ADZ")
						DbSetOrder(3)
						If DbSeek(xFilial("ADZ")+oModel:GetValue("ADYMASTER","ADY_PROPOS")+oModel:GetValue("ADYMASTER","ADY_PREVIS")+oModel:GetValue("ADZPRODUTO","ADZ_FOLDER")+oModel:GetValue("ADZPRODUTO","ADZ_ITEM"))
							ADZ->ADZ_ORCAME := oModel:GetModel("ADZPRODUTO"):ADATAMODEL[nY][1][1][nPosOrc]
			EndIf
					EndIf
				Next nX
			EndIf
		End Transaction
		
		If lRetorno
				
			//Calcula receita estimada da oportunidade a partir da proposta sincronizada 
			If oModel:GetModel("ADYMASTER"):GetValue("ADY_SINCPR")
				nRecEst := Ft300REstPro(oModel:GetModel("ADYMASTER"):GetValue("ADY_PROPOS"))
				If nRecEst > 0
					oMdlAD1:LoadValue("AD1_VERBA",nRecEst)
					DbSelectArea("AD1")
					DbSetOrder(1)
					If DbSeek(xFilial("AD1")+oMdlAD1:GetValue("AD1_NROPOR")+oMdlAD1:GetValue("AD1_REVISA"))
						RecLock("AD1",.F.)
						AD1->AD1_VERBA := nRecEst
						AD1->(MsUnLock())
					EndIf
				EndIf
			EndIf
			
			//Ponto de entrada acionado após a gravacao da Proposta Comercial e do Orçamento
			If ( lFT600FGR )
				ExecBlock( "FT600FGR", .F., .F., { oModel } )
			Endif
			
		EndIf
	EndIf
	
ElseIf nOpcx == MODEL_OPERATION_DELETE
	Begin Transaction
	
	// Existe orçamento de serviços do GS vinculado?
	DbSelectArea("TFJ")
	TFJ->( DbSetOrder( 2 ) )
	// quando TFJ associada a proposta comercial guarda o recno para excluir o orçamento depois
	If TFJ->( DbSeek( xFilial("TFJ")+cPropos+cPRevisa ) )
		nDelTFJ := TFJ->(Recno())
	EndIf

	lRetorno := FWFormCommit(oModel,Nil,{|oModel,cId| A600EXCORC(oModel,cId) }) //Salvando os Dados do Formulario.

	// chama a exclusão do orçamento de serviços
	If lRetorno .And. nDelTFJ > 0
		lRetorno := At740Del( nDelTFJ )
	EndIf

	If !lRetorno
		DisarmTransaction()
	EndIf
	
	End Transaction
EndIf

Return(.T.)

//-------------------------------------------------------------------
/*/{Protheus.doc} At600RunProp

Processa a Proposta Comercial.

@author luiz.jesus
@since 18/03/2014
@version 12
/*/
//-------------------------------------------------------------------
Static Function At600RunProp(oModel,lCopia)

Local cRevisAtu 		:= ""			// Numero da revisão atual
Local cNomeOrigem 	:= ""			// Nome do campo de origem
Local cNomeDest   	:= ""			// Nome do campo de destino
Local cFolder			:= "" 			// Folder atual.
Local nCntFor 		:= 1
Local nPosDest    	:= 0			// Posição dos campos do AGP
Local nRecDelADY  	:= 0 			// Posição na tabela do registro
Local nLoop       	:= 0 			// Contador
Local nRevis      	:= 0			// Variavel para ajustar tamanho do campo Revisao da prosposta
Local nX		  		:= 0			// Incremento utilizado para gravar a configuracao da alocacao de recurso.
Local nI		  		:= 0			// Incremento utilizado para gravar a configuracao da alocacao de recurso.
Local nCont			:= 0
Local nPos		  		:= 0			// Posicao atual do elemento.
Local nPosTotal   	:= 0			// Total definido na configuracao da alocacao de recurso.
Local lStatus      	:= .T.
Local lRet				:= .T.
Local oMdl				:= oModel
Local nOpcx			:= oMdl:GetOperation()
Local aCamposADZ		:= {}
Local oStructADZ		:= Nil
Local oGetDadA		:= Nil
Local oGetDadP		:= Nil
Local lOrcPrc	  	:= SuperGetMv("MV_ORCPRC",,.F.)
Local lRemOrcServ	:= At600ARROS()

DEFAULT lCopia := .F.

//Variáveis para gravação dos benefícios do contrato

nRevis := TamSX3("ADY_PREVIS")[1]  //Recebe tamanho do campo revisao da proposta

DbSelectArea("ADY")

// Verificar se essa proposta é a primeira da oportunidade, se for ela deve ser sincronizada
aArea := GetArea()
ADY->(DbSetOrder(2))	//Filial + Nro da Oportunidade

If !ADY->(DbSeek(xFilial("ADY") + AD1->AD1_NROPOR)) //Busca todas as propostas da oportunidade
	oMdl:SetValue("ADYMASTER","ADY_SINCPR",.T.)
EndIf

RestArea(aArea)

ADY->(dbSetOrder(1))//Filial + Nro da Proposta
ADY->(DbSeek(xFilial("ADY") + oMdl:GetValue("ADYMASTER","ADY_PROPOS")))
	
oMdl:SetValue("ADYMASTER","ADY_DTREVI",dDataBase)
	
//Incrementa a revisao da Proposta           
If nOpcx == MODEL_OPERATION_UPDATE .AND. !Empty(ADY->ADY_PREVIS)

	cRevisAtu := oMdl:GetValue("ADYMASTER","ADY_PREVIS")
	oMdl:SetValue("ADYMASTER","ADY_PREVIS",Soma1( cRevisAtu, nRevis ))
	
	//Efetua a gravacao na tabela espelho a partir da 2o. Revisao.
	DbSelectArea("AGP")
	AGP->(DbSetOrder(1))
	 					
	If oMdl:GetValue("ADYMASTER","ADY_PREVIS") >= "02"
			
		ADY->( Recno() )
		RecLock( "AGP", .T. )
				
		For nLoop := 1 To ADY->( FCount() )
					
			cNomeOrigem := ADY->( FieldName( nLoop ) )
			cNomeDest   := "AGP" + SubStr( cNomeOrigem, 4, 7 )
					
			If AllTrim( cNomeDest ) == "AGP_FILIAL"
				AGP->AGP_FILIAL := xFilial( "AGP" )
			Else
				If !Empty( nPosDest := AGP->( FieldPos( cNomeDest ) ) )
					AGP->( FieldPut( nPosDest, ADY->( FieldGet( nLoop ) ) ) )
				EndIf
			EndIf
					
		Next nLoop
				
		AGP->( MsUnLock() )
		AGP->( FKCommit() )
				
		nRecDelADY := ADY->( Recno() )
	
	EndIf

EndIf
	
//Informa se a Proposta será Bloqueada
If lBlqProp := Ft600BlqProp()	
	oMdl:SetValue("ADYMASTER","ADY_STATUS","F")
Else
	oMdl:SetValue("ADYMASTER","ADY_STATUS","A")
EndIf

If lCopia
	//Grava o orcamento de vendas (SCJ/SCK)
	lRet := At600Orc(oMdl:GetValue("ADYMASTER","ADY_PROPOS")	, oMdl:GetValue("ADYMASTER","ADY_OPORTU")	, oMdl:GetValue("ADYMASTER","ADY_REVISA")	, oMdl:GetValue("ADYMASTER","ADY_ENTIDA")	,;
				oMdl:GetValue("ADYMASTER","ADY_CODIGO"), oMdl:GetValue("ADYMASTER","ADY_LOJA") 	, oMdl:GetValue("ADYMASTER","ADY_DESENT"),  nOpcx,; 
				oMdl:GetValue("ADYMASTER","ADY_TABELA")	, oModel	)
EndIf

//Gravação dos Itens, atribui valores para a revisão e proposta

If oMdl:GetValue("ADYMASTER","ADY_PREVIS") >= "02" .Or. lCopia
	
	oMdl:GetModel('ADZPRODUTO'):SetOnlyQuery(.T.)
	
	//Pega a Estrutura da ADZ para realizar a gravação
	oStructADZ	:= oMdl:GetModel('ADZPRODUTO'):GetStruct()
	aCamposADZ := oStructADZ:GetFields()
		
	//Gravacao dos Itens
	For nCntFor := 1 To oMdl:GetModel('ADZPRODUTO'):Length()

		oMdl:GetModel('ADZPRODUTO'):GoLine(nCntFor)
		If !oMdl:GetModel('ADZPRODUTO'):IsEmpty() .And. !oMdl:GetModel('ADZPRODUTO'):IsDeleted() .And. !Empty(oMdl:GetModel('ADZPRODUTO'):GetValue("ADZ_PRODUT"))
 
			RecLock("ADZ",.T.)
			
			For nX := 1 To Len(aCamposADZ)
					
				If AllTrim(aCamposADZ[nX][MODEL_FIELD_IDFIELD]) <> "R_E_C_N_O_"				
					If !aCamposADZ[nX][MODEL_FIELD_VIRTUAL]					
						FieldPut(FieldPos(aCamposADZ[nX][MODEL_FIELD_IDFIELD]),oMdl:GetModel('ADZPRODUTO'):GetValue(aCamposADZ[nX][MODEL_FIELD_IDFIELD])) 
					EndIf
				EndIf				
				
			Next nX
			
			ADZ->ADZ_REVISA := oMdl:GetValue("ADYMASTER","ADY_PREVIS")
			ADZ->ADZ_PROPOS := oMdl:GetValue("ADYMASTER","ADY_PROPOS")
			ADZ->ADZ_FOLDER := "1" //Folder 2 = Acessorios		                                         
			ADZ->ADZ_FILIAL := xFilial("ADZ")  

			ADZ->(MsUnLock())
         	ADZ->(FKCommit())
 	
		EndIf 
		
	Next nCntFor 
	
	oMdl:GetModel('ADZACESSOR'):SetOnlyQuery(.T.)
	
	//Gravacao dos Itens
	For nCntFor := 1 To oMdl:GetModel('ADZACESSOR'):Length()
		oMdl:GetModel('ADZACESSOR'):GoLine(nCntFor)
		If !oMdl:GetModel('ADZACESSOR'):IsEmpty() .And. !oMdl:GetModel('ADZACESSOR'):IsDeleted() .And. !Empty(oMdl:GetModel('ADZACESSOR'):GetValue("ADZ_PRODUT"))
 
			RecLock("ADZ",.T.)
			
			For nX := 1 To Len(aCamposADZ)
				If AllTrim(aCamposADZ[nX][MODEL_FIELD_IDFIELD]) <> "R_E_C_N_O_"
					If !aCamposADZ[nX][MODEL_FIELD_VIRTUAL]				
						FieldPut(FieldPos(aCamposADZ[nX][MODEL_FIELD_IDFIELD]),oMdl:GetModel('ADZACESSOR'):GetValue(aCamposADZ[nX][MODEL_FIELD_IDFIELD])) 
					EndIf				
				EndIf
			Next nX
			
			ADZ->ADZ_REVISA := oMdl:GetValue("ADYMASTER","ADY_PREVIS")
			ADZ->ADZ_PROPOS := oMdl:GetValue("ADYMASTER","ADY_PROPOS")
			ADZ->ADZ_FOLDER := "2" //Folder 2 = Acessorios		                                         
			ADZ->ADZ_FILIAL	:= xFilial("ADZ")  

			ADZ->(MsUnLock())
         	ADZ->(FKCommit())
		
		Endif
		
	Next nCntFor 
	
	If !EMPTY(oGetDadP)
		A600GrvAloc(oMdl:GetValue("ADYMASTER","ADY_PREVIS"), oGetDadP)
	Else
		oGetDadP := oMdl:GetModel("ADZPRODUTO")
		oGetDadA := oMdl:GetModel("ADZACESSOR")
		A600GrvAloc(oMdl:GetValue("ADYMASTER","ADY_PREVIS"), oGetDadP, oGetDadA)
	EndIf
Else
	If !EMPTY(oGetDadP)
		A600GrvAloc(oMdl:GetValue("ADYMASTER","ADY_PREVIS"), oGetDadP)
	Else
		oGetDadP := oMdl:GetModel("ADZPRODUTO")
		oGetDadA := oMdl:GetModel("ADZACESSOR")
		A600GrvAloc(oMdl:GetValue("ADYMASTER","ADY_PREVIS"), oGetDadP, oGetDadA)
	EndIf
EndIf

//Sicroniza a proposta, caso seja para sincronizar.
If oMdl:GetValue("ADYMASTER","ADY_SINCPR")
	
	aArea := GetArea()
	ADY->(DbSetOrder(2))    //Filial + Nro da Oportunidade
	ADY->( DbGoTop() )

    If ADY->(DbSeek(xFilial("ADY")+ AD1->AD1_NROPOR)) //Busca todas as propostas da oportunidade
    	While ADY->(!Eof() .AND. ADY->ADY_FILIAL == xFilial("ADY") .AND. AD1->AD1_NROPOR==ADY->ADY_OPORTU)
                        
			If ADY->ADY_PROPOS <> FWFLdget( "ADY_PROPOS" )
          		RecLock("ADY",.F.)
             	ADY->ADY_SINCPR := .F. //Atualiza todas as propostas como não sincronizadas
				ADY->(MsUnlock())
			EndIf
                        
			ADY->(DbSkip())
		EndDo
	EndIf
            
	RestArea(aArea)

EndIf


If !lRemOrcServ
	
	//Atualização do número da revisão
	DbSelectArea('TFJ')
	TFJ->( DbSetOrder( 4 ) ) //TFJ_FILIAL+TFJ_STATUS+TFJ_PROPOS+TFJ_PREVIS
		
	If TFJ->( DbSeek( xFilial('TFJ')+DEF_TFJ_ATIVO+oMdl:GetValue("ADYMASTER","ADY_PROPOS")+cRevisAtu ) )
		RecLock("TFJ",.F.)
		TFJ->TFJ_PREVIS	:= oMdl:GetValue("ADYMASTER","ADY_PREVIS") 
		MsUnLock()
	EndIf

Else
	// Remove o orçamento de serviços
	DbSelectArea('TFJ')
	TFJ->( DbSetOrder( 4 ) ) //TFJ_FILIAL+TFJ_STATUS+TFJ_PROPOS+TFJ_PREVIS
		
	If TFJ->( DbSeek( xFilial('TFJ')+DEF_TFJ_ATIVO + oMdl:GetValue("ADYMASTER","ADY_PROPOS")+cRevisAtu ) )
		lRet := lRet .And. At740Del( TFJ->(Recno()) )
	EndIf	
		
EndIf // -> condição de remoção do orçamento de serviço 
	
If lOrcPrc // Zera a tabela de precificação
	At600STabPrc( "", "" )
	AT740FGXML(,,.T.) // elimina as referências de memória do TECA740F
EndIf

If !lCopia
//Grava o orcamento de vendas (SCJ/SCK)
lRet := At600Orc(oMdl:GetValue("ADYMASTER","ADY_PROPOS")	, oMdl:GetValue("ADYMASTER","ADY_OPORTU")	, oMdl:GetValue("ADYMASTER","ADY_REVISA")	, oMdl:GetValue("ADYMASTER","ADY_ENTIDA")	,;
			oMdl:GetValue("ADYMASTER","ADY_CODIGO"), oMdl:GetValue("ADYMASTER","ADY_LOJA") 	, oMdl:GetValue("ADYMASTER","ADY_DESENT"),  nOpcx,; 
			oMdl:GetValue("ADYMASTER","ADY_TABELA")	, oModel	)
EndIf

Return(lRet)


//-------------------------------------------------------------------
/*/{Protheus.doc} A600VdOp
Verifica se tem itens da Proposta Comercial para atualizar na
Oportunidade e atualiza o cabacalho da oportunidade   

@author luiz.jesus
@since 18/03/2014
@version 12
/*/
//-------------------------------------------------------------------
Function A600VdOp(	cOportunida	, cRevisao	, cOrcamento	, aItensOrc	,;
							aItemOpor	, oModel, cProposta		)

Local aArea		 	:= GetArea()
Local aAreaADZ	 	:= ADZ->(GetArea())
Local nI         	 	:= 0																	//Indice do laco
Local nPosProdut 		:= 0																	//Posicao do campo produto no array
Local nPosItem	 	:= 0																	//Posicao do campo Item
Local nPosNumOrc 		:= 0																	//Posicao do campo Num. Orcamento
Local nPosPropost		:= 0																	//Posicao do campo Prosposta
Local nAUTDELETA 		:= 0																	//Posicao do AUTDELETA   
Local aHeadItens 		:= oModel:GetModel("ADZPRODUTO"):GetOldData()
Local aHeadAcess		:= oModel:GetModel("ADZACESSOR"):GetOldData()
Local nItItem	 		:= aScan( aHeadItens[1], { |x| AllTrim(x[2]) == "ADZ_ITEM" })		//Posicao do item (produtos da proposta)
Local nItProp	 		:= aScan( aHeadItens[1], { |x| AllTrim(x[2]) == "ADZ_PROPOS" })		//Posicao da proposta (produtos da proposta)
Local nItOrca	 		:= aScan( aHeadItens[1], { |x| AllTrim(x[2]) == "ADZ_ORCAME" })		//Posicao do orcamento(produtos da proposta)
Local nItProd	 		:= aScan( aHeadItens[1], { |x| AllTrim(x[2]) == "ADZ_PRODUT" })		//Posicao do produto (produtos da proposta)
Local nItRecno	 	:= aScan( aHeadItens[1], { |x| AllTrim(x[2]) == "ADZ_REC_WT" })		//Posicao do recno (produtos da proposta)  
Local nItItemOr	 	:= aScan( aHeadItens[1], { |x| AllTrim(x[2]) == "ADZ_ITEMOR" })		//Posicao do item-Orcamento (produtos da proposta)
Local nItItemFol	 	:= aScan( aHeadItens[1], { |x| AllTrim(x[2]) == "ADZ_FOLDER" })		//Posicao do item-Folder (Produtos ou Acessorios)  
Local nPosOport	 	:= 0
Local nPItProOrc		:= 0		//Posicao do item da proposta no item do orcamento 		
Local nPFolder		:= 0		//Posicao do item no folder (Produtos ou Acessorios)										
Local nOpAd1			:= 0
Local cFolder			:= ""
Local oMdlADJ			:= oMdlOpor:GetModel("ADJDETAIL")
Local oStructADJ 		:= oMdlADJ:GetStruct()
Local nOpcADJ		:= SuperGetMv("MV_FATMNTP",,1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³A variavel nOpcADJ, utilizada para  pode ter 3 valores:                                ³
//³1 - Apaga registros manuais e considera somente os das propostas                       ³
//³2 - Mantem o registro lancado na ADJ manualmente e exibe os registros das propostas    ³
//³3 - Mantem os manuais e não exibe (apesar de gravar) os registros gerados por propostas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//Copia os produtos que estão no acols par realizar a busca
For nI := 1 to Len(aHeadItens[2])
	AAdd(aItemOpor,aClone(aHeadItens[2][nI]))	
Next nI

For nI := 1 to Len(aHeadAcess[2])
	AAdd(aItemOpor,aClone(aHeadAcess[2][nI]))	
Next nI


If nOpcADJ == 1
	ADJ->(DbSetOrder(3))
	ADJ->(dbSeek(xFilial("ADJ")+ cOportunida + cRevisao))
		
	While (ADJ->ADJ_NROPOR + ADJ->ADJ_REVISA == cOportunida + cRevisao) .AND. !EOF()
		If	Empty(ADJ->ADJ_PROPOS) .AND. Empty(ADJ->ADJ_NUMORC)
			RecLock("ADJ",.F.)
			ADJ->(dbDelete())
			MsUnlock()
		
		EndIf		
					
		ADJ->(dbSkip())
	End
EndIf

If oModel:GetModel("ADYMASTER"):GetValue("ADY_SINCPR") .OR. ADY->ADY_SINCPR	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Permissao para Grid de Produtos da Oportunidade de Venda. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oStructADJ:SetProperty("*",MODEL_FIELD_WHEN,{||.T.})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Limpa o ModelGrid de Produtos da Oportunidade de Venda. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOpcADJ <> 4
		If 	oMdlADJ:IsOnlyQuery() 
			oMdlADJ:ClearData()
		Else
			For nI := 1 To oMdlADJ:Length()
				oMdlADJ:GoLine(nI)
				oMdlADJ:DeleteLine()
			Next nI
		EndIf
	EndIf
EndIf

If nOpcADJ <> 4
	For nI := 1 To Len(aItensOrc)
		
		nPosProdut	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_PRODUTO" } )
		nPosItem	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_ITEM" } )
		nPosNumOrc	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_NUM" } )
		nPosPropost	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_PROPOST" } )
		nAUTDELETA	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "AUTDELETA" } )
		nPItProOrc	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_ITEMPRO" } )
		nPFolder	:= aScan( aItensOrc[nI], { |x| RTrim(x[1]) == "CK_FOLDER" } )
		
		//Faz a busca pelo produto gravado no orçamento para atualização na proposta	                                           
		nPOsOport := aScan( aItemOpor,{|x| ;
							(AllTrim(x[nItItem]) == AllTrim(aItensOrc[nI][nPItProOrc][2]))		.AND.;
							(AllTrim(x[nItItemFol]) == AllTrim(aItensOrc[nI][nPFolder][2]))		.AND.;
							(AllTrim(x[nItProd]) == AllTrim(aItensOrc[nI][nPosProdut][2]))		.AND.;
							(x[nItProp] == aItensOrc[nI][nPosPropost][2] .OR. Empty(x[nItProp])).AND.;
							(x[nItOrca] == aItensOrc[nI][nPosNumOrc][2]  .OR. Empty(x[nItOrca]))	 ;
							})
				
		If nPOsOport > 0
			If aItemOpor[nPOsOport][nItItemFol] == "1"
				cFolder := "ADZPRODUTO"
			ElseIf aItemOpor[nPOsOport][nItItemFol] == "2"
				cFolder := "ADZACESSOR"
			EndIf
			If !Empty(cFolder)
				oModel:GetModel(cFolder):GoLine(Val(aItemOpor[nPOsOport][nItItem]))
				oModel:GetModel(cFolder):SetValue("ADZ_ORCAME", cOrcamento)
				oModel:GetModel(cFolder):SetValue("ADZ_ITEMOR", aItensOrc[nI][nPosItem][2])
			EndIf
		EndIf
								
		If	nPOsOport <> 0 .AND. aItensOrc[nI][nAUTDELETA][2] == "S"
			nOpAd1 := 5 //Exclui
		ElseIf	nPOsOport == 0 .AND. aItensOrc[nI][nAUTDELETA][2] == "S"
			nOpAd1 := 5 //Exclui
		ElseIf	nPOsOport <> 0
			nOpAd1 := 4 //Altera
		Else
			nOpAd1 := 3 //Inclui
		Endif
					
		A600GrOp(nOpAd1,nI,cOportunida,cRevisao,aItensOrc,cProposta,oModel,oMdlADJ)
		
	Next nI
ELseIf nOpcADJ == 4
	nOpAd1 := 3 //Alteração			
	A600GrOp(nOpAd1,1,cOportunida,cRevisao,aItensOrc,cProposta,oModel,oMdlADJ)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na primeira linha dos Produtos da Oportunidade. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oMdlADJ:Length() > 0
	oMdlADJ:GoLine(1)
EndIf	

If oModel:GetModel("ADYMASTER"):GetValue("ADY_SINCPR")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Permissao para Grid de Produtos da Oportunidade de Venda. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oStructADJ:SetProperty("*",MODEL_FIELD_WHEN,{||.F.})
EndIf

RestArea(aAreaADZ)
RestArea(aArea)

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} A600GrOp
Atualiza os itens da Proposta Comercial na Oportunidade

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function A600GrOp(	nOpcOpor	, nLinha	, cOportunida	, cRevisao	,;
							aItensOrc	, cProposta, oModel,oMdlADJ	 )

Local lInclui	 	:= .F.
Local nPosProdut	:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_PRODUTO" } ) 	//Posicao do campo produto
Local nPosPrUnit	:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_PRCVEN" } )  	//Posicao do campo preco unitario
Local nPosPrTab 	:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_PRCTAB" } )  	//Posicao do campo preco de tabela
Local nPosQtdVen	:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_QTDVEN" } ) 	//Posicao do campo quantidade
Local nPosDescon	:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_DESCONT" } ) 	//Posicao do campo percentual de desconto
Local nPosValdes	:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_VALDESC" } ) 	//Posicao do campo valor do desconto
Local nPosOrcame	:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_NUM" } ) 		//Posicao do campo numero do orcamento
Local nPosItem		:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_ITEM" } ) 		//Posicao do campo Item
Local nPosNumOrc	:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_NUM" } ) 		//Posicao do campo Num. Orcamento
Local nPosPropost	:= aScan( aItensOrc[nLinha], { |x| RTrim( x[1] ) == "CK_PROPOST" } )	//Posicao do campo Prosposta
Local cCategoria 	:= ""
Local nVlrUnit	 	:= 0
Local lDelFceLin	:= .T.																			// Deleta a linha mesmo que a permissao do ModelGrid está configurado pra nao deletar.
Local lAddFceLin	:= .T.		
Local lDelete     := .F.																	// Adiciona linha mesmo que a permissao do ModelGrid está configurado pra nao adicionar novas linhas.
Local nLinAtu		:= 0 																			// Linha atual do ModelGrid de Produtos.
Local lLoadValue	:= .F.
Local nADJPrcUni	:= 0  
Local nADJValor	:= 0
Local oStructADJ	:= oMdlADJ:GetStruct()
Local aCamposADJ	:= oStructADJ:GetFields()
Local lForceLin	:= .T.
Local nY			:= 0
Local nOpcADJ	 	:= SuperGetMv("MV_FATMNTP",,1)
Local cValItem	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Localiza categoria³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 	nOpcOpor <> 5                                                                  

	DbSelectArea("ACV")
	DbSetOrder(5)//ACV_FILIAL+ACV_CODPRO+ACV_CATEGO                                                                                                                                
	
	If 	ACV->(DbSeek(xFilial("ACV")+aItensOrc[nLinha][nPosProdut][2]))  

		cCategoria := ACV->ACV_CATEGO
		
		dbSelectArea("ACU")
		dbSetorder(1)
		
		If	ACU->(DbSeek(xFilial("ACU")+cCategoria))
		
			cCategoria := ACU->ACU_CODPAI
				
			While !EOF()
			
				ACU->(DbSeek(xFilial("ACU")+ACU->ACU_CODPAI))
			
				If	Empty(ACU->ACU_CODPAI)
					cCategoria := ACU->ACU_COD
					Exit
				Endif
				
			Enddo
		
		Endif
	   	
	EndIf
EndIf
 
	
DbSelectArea("ADJ")

//-------------------------------------------------------------------------------
// Quando o ADJ for referente à agrupador grava apenas campos essenciais para
// integridade do relacionamento da ADJ e para não trazer complicações com a
// execução da ExecAuto().
//-------------------------------------------------------------------------------
If nOpcADJ == 4

	ADJ->(DbSetOrder(1))
	lInclui := !ADJ->( DbSeek( xFilial( "ADJ" ) + cOportunida + cRevisao  ) )
	RecLock( "ADJ", lInclui )
	If nOpcOpor <> 5
		ADJ->ADJ_FILIAL    	:= xFilial("ADJ")
		ADJ->ADJ_NROPOR    	:= cOportunida
		ADJ->ADJ_REVISA    	:= cRevisao
		//Grava proposta sincronizada.
		If !Empty( oModel:GetModel( "ADYMASTER" ):GetValue( "ADY_SINCPR" ) )
			ADJ->ADJ_PROPOS		:= cProposta
			ADJ->ADJ_NUMORC		:= aItensOrc[nLinha][nPosOrcame][2]
		EndIf
		ADJ->ADJ_HISTOR		:= "2"
	EndIf
	ADJ->( MsUnlock() )
	
Else
	
	If TamSx3("ADJ_ITEM")[1] > TamSx3("ADZ_ITEM")[1]
		cValItem := StrZero(0,TamSx3("ADJ_ITEM")[1] - TamSx3("ADZ_ITEM")[1] )
	ElseIf	TamSx3("ADJ_ITEM")[1] == TamSx3("ADZ_ITEM")[1]
		cValItem := ""	
	EndIf
	
	ADJ->(DbSetOrder(4)) //ADJ_FILIAL+ADJ_NROPOR+ADJ_REVISA+ADJ_PROPOS+ADJ_NUMORC+ADJ_ITEM
	lInclui := !ADJ->(DbSeek(xFilial("ADJ")+cOportunida+cRevisao+aItensOrc[nLinha][nPosPropost][2]+aItensOrc[nLinha][nPosNumOrc][2]+ Iif(!Empty(cValItem), cValItem +aItensOrc[nLinha][nPosItem][2],aItensOrc[nLinha][nPosItem][2]) ))
	
	RecLock("ADJ", lInclui )
	If nOpcOpor <> 5
		ADJ->ADJ_FILIAL    	:= xFilial("ADJ")
		ADJ->ADJ_NROPOR    	:= cOportunida
		ADJ->ADJ_REVISA    	:= cRevisao
		ADJ->ADJ_CATEG     	:= cCategoria
		ADJ->ADJ_PROD      	:= aItensOrc[nLinha][nPosProdut][2]
		ADJ->ADJ_QUANT     	:= aItensOrc[nLinha][nPosQtdVen][2]
		
		If	aItensOrc[nLinha][nPosValdes][2] > 0 .OR. aItensOrc[nLinha][nPosDescon][2] > 0
			ADJ->ADJ_PRUNIT    	:= (aItensOrc[nLinha][nPosPrUnit][2]*aItensOrc[nLinha][nPosQtdVen][2]-aItensOrc[nLinha][nPosValdes][2])/aItensOrc[nLinha][nPosQtdVen][2]
			ADJ->ADJ_VALOR     	:= (aItensOrc[nLinha][nPosPrUnit][2]*aItensOrc[nLinha][nPosQtdVen][2]-aItensOrc[nLinha][nPosValdes][2])/aItensOrc[nLinha][nPosQtdVen][2]*aItensOrc[nLinha][nPosQtdVen][2]
		Else
			ADJ->ADJ_PRUNIT    	:= aItensOrc[nLinha][nPosPrUnit][2]
			ADJ->ADJ_VALOR     	:= aItensOrc[nLinha][nPosPrUnit][2]*aItensOrc[nLinha][nPosQtdVen][2]
		Endif
		
		//--- CRIAR PONTO DE ENTRADA OU PARAMETRO PARA A GRAVACAO DOS CAMPOS ABAIXO
		//ADJ->ADJ_TPVEND		:= cTpVend
		ADJ->ADJ_PROPOS		:= cProposta
		ADJ->ADJ_NUMORC		:= aItensOrc[nLinha][nPosOrcame][2]
		ADJ->ADJ_ITEM     	:= Iif(!Empty(cValItem), cValItem +aItensOrc[nLinha][nPosItem][2],aItensOrc[nLinha][nPosItem][2])

		ADJ->ADJ_HISTOR		:= "2"
	Else
		ADJ->(DbDelete())
	EndIf
	ADJ->(MsUnlock())
	
	If oModel:GetModel("ADYMASTER"):GetValue("ADY_SINCPR") .AND. nOpcOpor <> 5
		// Sempre inclui novas linhas no ModelGrid de Produtos da Oportunidade.
		If !oMdlADJ:IsEmpty() .OR. oMdlADJ:IsDeleted()
			nLinha := oMdlADJ:AddLine(lForceLin)
			oMdlADJ:GoLine(nLinha)
		EndIf
		
		For nY := 1 To Len(aCamposADJ)
			If !aCamposADJ[nY][MODEL_FIELD_VIRTUAL]
				oMdlADJ:SetValue(aCamposADJ[nY][3]	,&("ADJ->"+aCamposADJ[nY][3]))
			EndIf
		Next nY
		
		oMdlADJ:SetOnlyQuery(.T.)
		oMdlADJ:SetNoInsertLine(.T.)
		oMdlADJ:SetNoDeleteLine(.T.)
		
	EndIf
	
EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Ft600Dsc
Gatilho do Grid

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function Ft600Dsc(nPos, nFolder)
Local cDesc		:= ""
Local oModel		:= FWModelActive()
Local aArea		:= GetArea()
Local nPrcTab		:= 0
Local cCliente	:= ""
Local cLoja		:= ""
Local nDecimais	:= TamSX3("ADZ_DESCON")[2]
Local aPrdSel		:= {}
Local bTotal	  	:= {|nQtd,nUnit,nDecs | Round(nQtd * nUnit,nDecs) }
Local cFolder		:= ""
Local nX			:= 0

Default nPos		:= 0
Default nFolder	:= 1 //1=Produto,2=Acessorio

If nFolder == 1
	cFolder := "ADZPRODUTO"
Else
	cFolder := "ADZACESSOR"
EndIf

If nPos > 0	

	If nPos == 1
		cDesc := Posicione("SB1",1,xFilial("SB1") + oModel:GetModel(cFolder):GetValue("ADZ_PRODUT"),"SB1->B1_DESC")
	ElseIf nPos == 2
		DbSelectArea("SB1")
		SB1->(DbSetOrder(1))
		
		DbSelectArea("DA1")
		DA1->(DbSetOrder(1))
			
		
		If SB1->(DbSeek(xFilial("SB1") + oModel:GetModel(cFolder):GetValue("ADZ_PRODUT") ))
			
			oModel:SetValue(cFolder,"ADZ_PRDALO", "2")
			
			//Verifica se o produto tem algum acessorio
			If (nFolder == 1)
				aPrdSel := At600Prd(oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRODUT"))
			EndIf
				
			If (Len(aPrdSel) > 1)
							
				//Se o produto pai modificado continha filhos, apaga-os
				If oModel:GetModel("ADZACESSOR"):SeekLine({{ "ADZ_ITPAI", oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM") }})
					For nX := 1 to oModel:GetModel("ADZACESSOR"):Length()
						 oModel:GetModel("ADZACESSOR"):GoLine(nX)
						If oModel:GetModel("ADZACESSOR"):GetValue("ADZ_ITPAI") == oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_ITEM")
							oModel:GetModel("ADZACESSOR"):DeleteLine()
						EndIf
					Next nX
				EndIf
				
				At600Categoria(FwFldGet("ADY_OPORTU"), FwFldGet("ADY_TABELA"),Nil,Nil,aPrdSel)
					
				Return(cDesc)
			EndIf
				
				
			//Unidade do Produto
			oModel:SetValue(cFolder,"ADZ_UM", SB1->B1_UM)
			
			
			//Condição de Pgto
			If !Empty(FwFldGet("ADY_CONDPG"))
				oModel:SetValue(cFolder,"ADZ_CONDPG", FwFldGet("ADY_CONDPG")) //Condição de Pagto
			Else
				oModel:SetValue(cFolder,"ADZ_CONDPG", A600CondPgto(FwFldGet("ADY_TABELA"))) //Condição de Pagto
			EndIf
			
			//TES
			If !Empty(FwFldGet("ADY_TES"))
				oModel:SetValue(cFolder,"ADZ_TES", FwFldGet("ADY_TES"))
			Else
				oModel:SetValue(cFolder,"ADZ_TES", SB1->B1_TS)
			EndIf
			
			//Moeda
			If DA1->(DbSeek(xFilial("DA1") + FwFldGet("ADY_TABELA") + oModel:GetModel(cFolder):GetValue("ADZ_PRODUT"))) .AND. (DA1->DA1_MOEDA <> 0)
				oModel:SetValue(cFolder,"ADZ_MOEDA", Str(DA1->DA1_MOEDA,1))
			Else
				oModel:SetValue(cFolder,"ADZ_MOEDA", SB1->B1_MCUSTD)
			EndIf
			
			//Qtd de Venda
			oModel:LoadValue(cFolder,"ADZ_QTDVEN", 1)
			
			// Só executa alteração nos valores quando não for importado do orçamento de serviços
			// Preço Unitário, Prc Tabela e Vlr Total
			If cFolder == "ADZPRODUTO" .And. !IsItOrcServ(oModel:GetModel(cFolder):GetValue("ADZ_ITEM")) //Verifica se o item está vinculado á um Orc. Serviços
				nPrcTab	:= MaTabPrVen(FwFldGet("ADY_TABELA"),oModel:GetModel(cFolder):GetValue("ADZ_PRODUT"),oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),cCliente,cLoja,Val(FwFldGet("ADZ_MOEDA")))//,nMoeda,dDataVld,nTipo,lExec,lAtuEstado)
				oModel:LoadValue(cFolder,"ADZ_PRCVEN", nPrcTab)
				oModel:SetValue(cFolder,"ADZ_PRCTAB", nPrcTab)
				oModel:SetValue(cFolder,"ADZ_TOTAL", Eval(bTotal,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),nPrcTab ,nDecimais))
			EndIf
					   
			If FwFldGet("ADY_DESCON") > 0
				oModel:LoadValue(cFolder,"ADZ_DESCON", FwFldGet("ADY_DESCON"))
				A600AtuDesc(,,,,,,cFolder)
			Else
				oModel:LoadValue(cFolder,"ADZ_DESCON", 0)
				oModel:LoadValue(cFolder,"ADZ_VALDES", 0)
			EndIf
			
			
			//Tipo de Produto
			If !Empty(FwFldGet("ADY_TPPROD"))
				oModel:SetValue(cFolder,"ADZ_TPPROD", FwFldGet("ADY_TPPROD"))
			EndIf
			
			//Local
			If !Empty(FwFldGet("ADY_LOCAL")) 
				oModel:SetValue(cFolder,"ADZ_LOCAL", FwFldGet("ADY_LOCAL"))
			EndIf
			
		EndIf
	
	EndIf

	
EndIf

RestArea(aArea)

Return(cDesc)

//-------------------------------------------------------------------
/*/{Protheus.doc} Ft600PrcV
Gatilho do Preço de Venda. 

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function Ft600PrcV(nPos)

Local aArea  := GetArea()
Local aAreaADZ := ADZ->(GetArea())
Local nVlrTot			:= 0
Local oModel			:= FWModelActive()
Local nDecimais		:= TamSX3("ADZ_DESCON")[2]
Local cFolder			:= ""
Local bTotal	  := {|nQtd,nUnit,nDecs | Round(nQtd * nUnit,nDecs) }

Default nPos		:= 0

	If nPos == 1
		cFolder := "ADZPRODUTO"
	Else
		cFolder := "ADZACESSOR"
	EndIf

	If oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN") >= 0

	//Calcula o valor total baseado no novo preço unitário.
	nVlrTot	:= Eval(bTotal,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN"),nDecimais)
			
	//Zera o desconto, pois a rotina automática não aceita desconto
	//sobre preço unitário informado manualmente.  
	oModel:LoadValue(cFolder,"ADZ_DESCON", 0)
	oModel:LoadValue(cFolder,"ADZ_VALDES", 0)

	EndIf

RestArea(aAreaADZ)
RestArea(aArea)

Return nVlrTot

//-------------------------------------------------------------------
/*/{Protheus.doc} Ft600VDesc
Gatilho do valor do desconto. 

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function Ft600VDesc(nPos)

Local nVlrTot 	:= 0
Local nValTot		:= 0
Local oModel		:= FWModelActive()
Local nDecimais	:= TamSX3("ADZ_DESCON")[2]
Local nPVlDesc	:= 0
Local cFolder		:= ""

Local bTotal	  := {|nQtd,nUnit,nDecs | Round(nQtd * nUnit,nDecs) }
Local bPrUnit   := {|nQtd,nPrTab,nValDesc,nDecs| Round(nPrTab - (nValDesc/nQtd),nDecs) }
Local bDesc     := {|nTotal,nTotalAt,nDecs | Round(  nTotal - nTotalAt  ,nDecs) }

Default nPos		:= 0

If nPos == 1
	cFolder := "ADZPRODUTO"
Else
	cFolder := "ADZACESSOR"
EndIf

If (oModel:GetModel(cFolder):GetValue("ADZ_VALDES") >= 0) .AND. (oModel:GetModel(cFolder):GetValue("ADZ_VALDES") < (oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN") * oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN")))
		
	//guardando o valor total Real
	If FwFldGet("ADZ_PRCTAB") > 0
		nValTot := oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN") * oModel:GetModel(cFolder):GetValue("ADZ_PRCTAB")
	Else
		nValTot := oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN") * oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN")
	EndIf
		
	If FwFldGet("ADZ_PRCTAB") > 0
		oModel:LoadValue(cFolder,"ADZ_TOTAL", Eval(bPrUnit,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCTAB"),oModel:GetModel(cFolder):GetValue("ADZ_VALDES"), nDecimais))
	Else
		oModel:LoadValue(cFolder,"ADZ_TOTAL", Eval(bPrUnit,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN"),oModel:GetModel(cFolder):GetValue("ADZ_VALDES"), nDecimais))
	EndIf
		
	//Calcula o valor unitário com o desconto informado.
	If FwFldGet("ADZ_PRCTAB") > 0
		oModel:LoadValue(cFolder,"ADZ_PRCVEN", Eval(bPrUnit,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCTAB"),oModel:GetModel(cFolder):GetValue("ADZ_VALDES"), nDecimais))
	Else
		oModel:LoadValue(cFolder,"ADZ_PRCVEN", Eval(bPrUnit,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN"),oModel:GetModel(cFolder):GetValue("ADZ_VALDES"), nDecimais))
	EndIf
					
	//Calcula o valor total baseado no novo preço unitário.
	nVlrTot	:= Eval(bTotal,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN"),nDecimais)
					
	//Verificando se bate o desconto com o informado.
	If FwFldGet("ADZ_VALDES") > 0
		oModel:LoadValue(cFolder,"ADZ_VALDES", Eval(bDesc,nValTot,nVlrTot ,nDecimais))
	EndIf
	              
	//Pega o percentual relativo ao valor do desconto informado.
	oModel:LoadValue(cFolder,"ADZ_DESCON", Round((oModel:GetModel(cFolder):GetValue("ADZ_VALDES")/(oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN") * oModel:GetModel(cFolder):GetValue("ADZ_PRCTAB"))) * 100,nDecimais))
		
EndIf

Return nVlrTot

//-------------------------------------------------------------------
/*/{Protheus.doc} Ft600PDesc
Gatilho da porcentagem de desconto. 

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function Ft600PDesc(nPos)

Local nVlrTot		:= 0
Local oModel		:= FWModelActive()
Local nDecimais	:= TamSX3("ADZ_DESCON")[2]
Local nPVlDesc	:= 0
Local cFolder		:= ""
Local bTotal		:= {|nQtd,nUnit,nDecs | Round(nQtd * nUnit,nDecs) }
Local bPrUnit 	:= {|nQtd,nPrTab,nValDesc,nDecs| Round(nPrTab - (nValDesc/nQtd),nDecs) }
Local bDesc   	:= {|nTotal,nTotalAt,nDecs | Round(  nTotal - nTotalAt  ,nDecs) }

Default nPos		:= 0

	If nPos == 1
		cFolder := "ADZPRODUTO"
	Else
		cFolder := "ADZACESSOR"
	EndIf

	If (oModel:GetModel(cFolder):GetValue("ADZ_DESCON") >= 0) .AND. (oModel:GetModel(cFolder):GetValue("ADZ_DESCON") < 100)
	
		//Pega o valor relativo ao percentual do desconto informado.			
		If FwFldGet("ADZ_PRCTAB") > 0
			nPVlDesc := (((oModel:GetModel(cFolder):GetValue("ADZ_PRCTAB") * oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN")) * oModel:GetModel(cFolder):GetValue("ADZ_DESCON")) /100)
		Else
			nPVlDesc := (((oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN") * oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN")) * oModel:GetModel(cFolder):GetValue("ADZ_DESCON")) /100)
		EndIf
					
		//Calcula o valor unitário com o desconto informado.
		If FwFldGet("ADZ_PRCTAB") > 0	
			oModel:LoadValue(cFolder,"ADZ_PRCVEN", Eval(bPrUnit,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCTAB"),nPVlDesc, nDecimais))
		Else
			oModel:LoadValue(cFolder,"ADZ_PRCVEN", Eval(bPrUnit,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN"),nPVlDesc, nDecimais))
		EndIf
		//Calcula o valor total baseado no novo preço unitário.
			nVlrTot	:= Eval(bTotal,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN"),nDecimais)
		
		//Verificando se bate o desconto com o informado.
		If FwFldGet("ADZ_PRCTAB") > 0
			oModel:LoadValue(cFolder,"ADZ_VALDES", Eval(bDesc,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN") * oModel:GetModel(cFolder):GetValue("ADZ_PRCTAB"), nVlrTot,nDecimais))
	    Else
			oModel:LoadValue(cFolder,"ADZ_VALDES", Eval(bDesc,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN") * oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN"), nVlrTot,nDecimais))  
	    EndIf
	    
	EndIf

Return nVlrTot

//-------------------------------------------------------------------
/*/{Protheus.doc} Ft600Gqtd
Gatilho da Quantidade 

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function Ft600Gqtd(nPos)

Local aArea  := GetArea()
Local aAreaADZ := ADZ->(GetArea())
Local nVlrTot			:= 0
Local oModel			:= FWModelActive()
Local nPrcTab			:= 0
Local nPrcUni			:= 0
Local cCliente		:= ""
Local cLoja			:= ""
Local nDecimais		:= TamSX3("ADZ_DESCON")[2]
Local cFolder		:= ""
Local bTotal	  := {|nQtd,nUnit,nDecs | Round(nQtd * nUnit,nDecs) }
Local bPrUnit   := {|nQtd,nPrTab,nValDesc,nDecs | Round(nPrTab - (nValDesc/nQtd),nDecs) }
Local bDesc     := {|nTotal,nTotalAt,nDecs | Round(  nTotal - nTotalAt  ,nDecs) }

Default nPos		:= 0

	If nPos == 1
		cFolder := "ADZPRODUTO"
	Else
		cFolder := "ADZACESSOR"
	EndIf

	If FwFldGet("ADY_ENTIDA") == "1"
		cCliente	:= FwFldGet("ADY_CODIGO")
		cLoja		:= FwFldGet("ADY_LOJA")
	EndIf
	
	If oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN") >= 0
	//Calcula o valor total.
		nPrcTab	:= MaTabPrVen(FwFldGet("ADY_TABELA"),oModel:GetModel(cFolder):GetValue("ADZ_PRODUT"),oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),cCliente,cLoja,Val(oModel:GetModel(cFolder):GetValue("ADZ_MOEDA")))//,nMoeda,dDataVld,nTipo,lExec,lAtuEstado)
		
		If nPrcTab == 0			
			
			nPrcUni := oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN")
			
			oModel:LoadValue(cFolder,"ADZ_PRCVEN", nPrcUni)
			oModel:SetValue(cFolder,"ADZ_PRCTAB", nPrcTab)
			
			nVlrTot	:= Eval(bTotal,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),nPrcUni,nDecimais)
		Else				
			oModel:LoadValue(cFolder,"ADZ_PRCVEN", nPrcTab)
			oModel:SetValue(cFolder,"ADZ_PRCTAB", nPrcTab)
			
			nVlrTot	:= Eval(bTotal,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),nPrcTab,nDecimais)
		EndIf
					
	//Só calcula o desconto total se foi dado algum desconto.
		If oModel:GetModel(cFolder):GetValue("ADZ_VALDES") > 0 .Or. oModel:GetModel(cFolder):GetValue("ADZ_DESCON") > 0
		//Calcula o desconto total.
			oModel:LoadValue(cFolder,"ADZ_VALDES",((oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN")* nPrcTab) - nVlrTot))
			If oModel:GetModel(cFolder):GetValue("ADZ_VALDES") == 0
				oModel:LoadValue(cFolder,"ADZ_DESCON", 0)
			EndIf
		EndIf
	EndIf

RestArea(aAreaADZ)
RestArea(aArea)

Return nVlrTot

//-------------------------------------------------------------------
/*/{Protheus.doc} At600Prd
Preenche a lista de produtos acessorios referentes ao item atual  

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function At600Prd(cProduto)

Local aArea		:= GetArea()
Local aAreaSB1	:= SB1->(GetArea())
Local aRet		:= {}
Local cCateg	:= ""

DbSelectArea("SB1")
DbSetOrder(1)

If DbSeek(xFilial("SB1")+cProduto)

	AAdd(aRet,{SB1->B1_COD,SB1->B1_DESC,cCateg,"000000","P",1})
	
	//Valida a existencia de acessorios (KIT) para o produto selecionado
	A610Acessorio(SB1->B1_COD,cCateg,@aRet)
		
EndIf

RestArea(aAreaSB1)
RestArea(aArea)

Return aRet
  
//-------------------------------------------------------------------
/*/{Protheus.doc} IniTp09
Inicializa o vetor aTipo09 com as parcelas previamente salvas.   

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function IniTp09(oModel)
Local aArea		:= GetArea()
Local aAreaSCJ	:= SCJ->(GetArea())
Local aAreaSCK	:= SCK->(GetArea())
Local nAba			:= 0
Local nIt			:= 0
Local aCols		:= {}
Local aHeader		:= {}
Local nPProd		:= 0
Local nPOrc		:= 0
Local nPOrcIt		:= 0
Local nPItem 		:= 0
Local nNumParc	:= SuperGetMv("MV_NUMPARC")
Local cProxParc	:= ""
Local dDtVenc		:= Nil
Local nVlParc		:= 0
Local nPc			:= 0
Local oMdlPrd		:= oModel:GetModel('ADZPRODUTO')
Local aModelPrd 	:= oMdlPrd:GetOldData()
Local oMdlAces	:= oModel:GetModel('ADZACESSOR')
Local aModelAces 	:= oMdlAces:GetOldData()

dbSelectArea("SE4")	//E4_FILIAL+E4_CODIGO
dbSetOrder(1)

DbSelectarea("SCJ")	//CJ_FILIAL+CJ_NUM+CJ_CLIENTE+CJ_LOJA
DbSetOrder(1)

DbSelectArea("SCK")
DbSetOrder(1)  		//CK_FILIAL+CK_NUM+CK_ITEM+CK_PRODUTO

For nAba := 1 to 2
	
	If nAba == 1
		aCols	:= aModelPrd[2]
		aHeader	:= aModelPrd[1]
	Else
		aCols	:= aModelAces[2]
		aHeader	:= aModelAces[1]
	EndIf

	nPProd	:= aScan(aModelPrd[1],{|x| AllTrim(x[2]) == "ADZ_PRODUT" })
	nPOrc	:= aScan(aModelPrd[1],{|x| AllTrim(x[2]) == "ADZ_ORCAME" })
	nPOrcIt	:= aScan(aModelPrd[1],{|x| AllTrim(x[2]) == "ADZ_ITEMOR" })
	nPItem	:= aScan(aModelPrd[1],{|x| AllTrim(x[2]) == "ADZ_ITEM" })
               
	For nIt := 1 to Len(aCols)
		
		If  SCK->(DbSeek(xFilial("SCK") + aCols[nIt][nPOrc] + aCols[nIt][nPOrcIt] + aCols[nIt][nPProd]))
			 
			SCJ->(DbSeek(xFilial("SCJ") + SCK->CK_NUM + SCK->CK_CLIENTE + SCK->CK_LOJA ))
			SE4->(DbSeek(xFilial("SE4") + SCJ->CJ_CONDPAG))
			
			If	SE4->E4_TIPO == "9"
				
				cProxParc := "0"
			
				For nPc:=1 To nNumParc
					
					cProxParc := Soma1(cProxParc)
					
					dDtVenc := &("SCJ->CJ_DATA"+cProxParc)
					nVlParc	:= &("SCJ->CJ_PARC"+cProxParc)
						
					//produto / data de vencimento / valor / condicao de pagamento / Item
					If	nVlParc > 0
						aadd( aTipo09,{SCK->CK_PRODUTO, dDtVenc , nVlParc ,SCJ->CJ_CONDPAG, aCols[nIt][nPItem] } )
					Endif
						
				Next
			
			Endif
				
		EndIf
		
	Next nIt
	
Next nAba

RestArea(aAreaSCJ)
RestArea(aAreaSCK)
RestArea(aArea)

Return Nil
 
//-------------------------------------------------------------------
/*/{Protheus.doc} A600Pack
Remove os itens nao selecionados do array(aCols ou nao)

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function A600Pack(_aArray, _laCols)

Local _nCont	:=	0
Local _aRet		:=	{}

_laCols := IIf( _laCols == NIL, .F., _laCols)

If _laCols
	
	// aPack para aCols
	For _nCont := 1 to Len(_aArray)
		//Se a linha nao foi deletada
		If !ATail(_aArray[_nCont])
			aAdd(_aRet,_aArray[_nCont])
		EndIf
	Next _nCont
	
Else
	
	// aPack para qualquer Array
	For _nCont := 1 to Len(_aArray)
		
		//Se o elemento nao foi deletado
		If _aArray[_nCont] <> NIL
			If ValType(_aArray[_nCont]) == "A"
				_aArray[_nCont] := A600Pack(_aArray[_nCont])
				If !Empty(_aArray[_nCont])
					aAdd(_aRet,_aArray[_nCont])
				EndIf
			Else
				aAdd(_aRet,_aArray[_nCont])
			EndIf
		EndIf
		
	Next _nCont
	
EndIf

Return _aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A600Del
Delecao de itens

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function A600Del(nGetNum, oModelPar)

Local lRet			:= .T.    
Local oModel		:= If( ValType(oModelPar) = "O", oModelPar, FwModelActive() )
Local oMdlProd	:= oModel:GetModel( "ADZPRODUTO" )
Local oMdlAces	:= oModel:GetModel( "ADZACESSOR" )         
Local nPItem		:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ITEM"  })
Local nPItPai		:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ITPAI" })
Local nPCodVis	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_CODVIS"})
Local nPItemVi	:= aScan(aHeader,{|x| AllTrim(x[2]) == "ADZ_ITEMVI"})
Local nPDel		:= Len(aCols[N])
Local lDelet		:= aCols[N][nPDel]
Local cItemDel	:= aCols[N][nPItem]  
Local cCodVis		:= ""
Local cItemVi		:= ""
Local nX			:= 0
Local lCtrlDel	:= SuperGetMv("MV_PROPDEL",,.T.) 
Local lFt600EXC	:= ExistBlock("FT600EXC")		//Ponto de entrada para validacao do usuario
Local cFolder		:= If(nGetNum == 1,"ADZPRODUTO","ADZACESSOR")
Local lIsOrc		:= .T.
Local lRemOrcServ	:= .T.

If oModel <> Nil

	lIsOrc		:= IsItOrcServ( oMdlProd:GetValue("ADZ_ITEM") )
	lRemOrcServ	:= At600ARROS()
	
	                   
	If (lRemOrcServ .Or. ( nGetNum == 1 .And. lIsOrc ) ) .And. ;
		!oMdlProd:IsDeleted() .And. ! IsInCallStack("At600SeExc")
		lRet := .F.
		Help(,,'DELORCSER',, STR0204,1,0) // 'Não é possível excluir diretamente um orçamento de serviços, realize pela opção no ações relacionadas'
	ElseIf oMdlProd:IsDeleted() .And. lIsOrc
		lRet := .F.
		Help(,,'DELLINSERV',, STR0211,1,0) // 'Não é permitido reativar uma linha deletada pela importação dos produtos referência'
	EndIf
	
	If lRet
		
		If !Empty(oModel:GetModel(cFolder):GetValue("ADZ_CODVIS")) .AND. !Empty(oModel:GetModel(cFolder):GetValue("ADZ_ITEMVI"))
			cCodVis		:= oModel:GetModel(cFolder):GetValue("ADZ_CODVIS")
			cItemVi		:= oModel:GetModel(cFolder):GetValue("ADZ_ITEMVI")
			dbSelectArea("AAU")
			dbSetOrder(1)
			If dbSeek(xFilial("AAU")+cCodVis+cItemVi)
				If AllTrim(AAU->AAU_OBRIG) == "1"
					lRet := .F.
					MsgAlert(STR0179,STR0096 )    //"Este Item não pode ser Deletado pois é um produto Obrigatório","Ateção!"
					Return lRet
				EndIf
			EndIf
		EndIf
		
		If lCtrlDel
			//Caso o ponto de entrada seja criado pelo usuario o tratamento de
			//exclusao feita pela rotina FATA600 nao sera considerado, apenas
			//o ponto de entrada.
			If	lFt600EXC
				lRet := ExecBlock( "FT600EXC", .F.,.F., {oModel} )
  				If	ValType(lRet) <> "L"
  					lRet := .F.
  		   			Return (lRet)
				EndIf
			Else
				
				If nGetNum == 1 //Aba de produtos
					
					For nX := 1 to oMdlAces:Length()
						
						oMdlAces:GoLine(nX)
						
						//Produto pai sendo deletado / acessorios sendo excluidos
						If (oMdlAces:GetValue("ADZ_ITPAI") == oMdlProd:GetValue("ADZ_ITEM")) .AND. !oMdlProd:IsDeleted()
							oMdlAces:DeleteLine()
						EndIf
						
						//Produto pai sendo restaurado / acessorios sendo restaurados
						If (oMdlAces:GetValue("ADZ_ITPAI") == oMdlProd:GetValue("ADZ_ITEM")) .AND. oModel:GetModel('ADZPRODUTO'):IsDeleted()
							oMdlAces:UnDeleteLine()
						EndIf
						
					Next nX
					
					oMdlAces:GoLine(1)
					
				EndIf
				
			Endif
			
		Endif
		
	EndIf
	
	A600CroFinance( oModel, .T. )	//Atualiza cronograma financeiro
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} A600CondPgto
Preenche a condicao de pagamento do produto

@author luiz.jesus

@since 18/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function A600CondPgto( cTabPrc )

Local cCondPg		:= SuperGetMV("MV_INICOND",,"") //Condicao de pagamento
Local cEntidade	:= FwFldGet("ADY_ENTIDA")
Local cCodEnt		:= FwFldGet("ADY_CODIGO")
Local cLojEnt		:= FwFldGet("ADY_LOJA")
Local aArea		:= GetArea()

If	Empty(cCondPg)

	DbSelectArea("DA0")
	DA0->(DbSetOrder(1))
	
	If	DA0->(DbSeek(xFilial("DA0")+cTabPrc)) .AND. !Empty(DA0->DA0_CONDPG)
		cCondPg := DA0->DA0_CONDPG
		lCondPgTab := .T.
	Else
		If !Empty(M->ADY_CONDPG)
			cCondPg := FwFldGet("ADY_CONDPG")
		Else
			If cEntidade == "1" //1=Cliente / 2=Prospect
				DbSelectArea("SA1")
				SA1->(DbSetOrder(1))
				If	SA1->(DbSeek(xFilial("SA1")+cCodEnt+cLojEnt))
					cCondPg := SA1->A1_COND
				Else
					DbSelectArea("SE4")
					SE4->(DbSetOrder(1))
					SE4->(DbGotop())
					cCondPg := SE4->E4_CODIGO
				Endif
			Else
				DbSelectArea("SE4")
				SE4->(DbSetOrder(1))
				SE4->(DbGotop())
				cCondPg := SE4->E4_CODIGO
			Endif
		EndIf
	EndIf

EndIf

RestArea(aArea)

Return(cCondPg)

//------------------------------------------------------------------------------
/*/{Protheus.doc} A600EntNm
Retorna o nome da entidade para os parametros informados  

@sample		A600EntNm(cEnt,cCod,cLoja)

@since		02/04/2014
@version	P12

@param 		cEnt,cCod,cLoja, código das entidades

@return 	cRet, Caracter, Descrição da entidade
/*/
//------------------------------------------------------------------------------
Function A600EntNm( cEnt, cCod, cLoja )

Local cRet		:= ""
Local aArea		:= GetArea()
Local cCpoRet   := ""

Do case
Case cEnt == "SA1"
	cCpoRet	:= "A1_NOME"
Case cEnt == "SUS"
	cCpoRet	:= "US_NOME"
Case cEnt == "ACH"
	cCpoRet	:= "ACH_RAZAO"
EndCase

If !Empty(cCpoRet)
	cRet := Posicione(cEnt,1,xFilial(cEnt)+cCod+cLoja,cCpoRet)
EndIf

RestArea(aArea)

Return cRet

//------------------------------------------------------------------------------
/*/{Protheus.doc} A600DescEnt
Retorna o nome da entidade para os parametros informados  

@sample		A600DescEnt(cTipoEnt, cCodEnt, cLojEnt)

@since		02/04/2014
@version	P12

@param 		cTipoEnt,cCodEnt,cLojEnt, código das entidades

@return 	cRet, Caracter, Descrição da entidade
/*/
//------------------------------------------------------------------------------
Function A600DescEnt(cTipoEnt, cCodEnt, cLojEnt)

Local aArea 	:= GetArea()
Local cNomeEnt	:= Space(TamSX3("ADY_DESENT")[1])

iF	cTipoEnt == "1" //Cliente
	dbSelectArea("SA1")
	dbSetOrder(1)
	If	dbSeek(xFilial("SA1") + cCodEnt + cLojEnt)
		cNomeEnt := SA1->A1_NOME
	Endif
Else
	dbSelectArea("SUS")
	dbSetOrder(1)
	If	dbSeek(xFilial("SUS") + cCodEnt + cLojEnt)
		cNomeEnt := SUS->US_NOME
	Endif
Endif

RestArea(aArea)

Return(cNomeEnt)

//------------------------------------------------------------------------------
/*/{Protheus.doc} A600ReplcAlt
Replica as alterações para o Acols, utilizado no valid dos campos ADY_CONDPG/ADY_TES/ADY_DESCON
ADY_TPPROD/ADY_LOCAL

@sample		A600ReplcAlt(nPos)

@since		02/04/2014
@version	P12

@return 	lRet, Logico, .T. se houve sucesso
/*/
//------------------------------------------------------------------------------
Function A600ReplcAlt(nPos)
Local lRet 		:= .T.
Local nX			:= 0
Local nPrcVen		:= 0
Local nVlTotal	:= 0
Local nValDes		:= 0
Local oModel		:= FwModelActive()
Local nValor		:= 0
Local oView		:= FWViewActive()
		
Do Case
	
	//Alteração da forma de pagamento
	Case nPos == 1
		//Só vai replicar quando a tabela de preço não possui condição de pagamento.
		If !lCondPgTab
			For nX:= 1 To oModel:GetModel('ADZPRODUTO'):Length()
				oModel:GetModel('ADZPRODUTO'):GoLine(nX)
				If (FwFldGet("ADY_CONDPG") <> oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_CONDPG")) .And. !Empty(oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_PRODUT")) .And. ;
						(oModel:GetModel('ADZPRODUTO'):IsUpdated() .Or. oModel:GetModel('ADZPRODUTO'):IsInserted()) .And. !( IsItOrcServ( oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_ITEM") ) )
					oModel:SetValue('ADZPRODUTO',"ADZ_CONDPG", FwFldGet("ADY_CONDPG"))
				EndIf
			Next nX
			
			For nX:= 1 To oModel:GetModel('ADZACESSOR'):Length()
				oModel:GetModel('ADZACESSOR'):GoLine(nX)
				If (FwFldGet("ADY_CONDPG") <> oModel:GetModel('ADZACESSOR'):GetValue("ADZ_CONDPG")) .And. !Empty(oModel:GetModel('ADZACESSOR'):GetValue("ADZ_PRODUT")) .AND. (oModel:GetModel('ADZACESSOR'):IsUpdated() .Or. oModel:GetModel('ADZACESSOR'):IsInserted())
					oModel:SetValue('ADZACESSOR',"ADZ_CONDPG", FwFldGet("ADY_CONDPG"))
				EndIf
			Next nX
			
		EndIf
		
		//Alteração da porcentagem de desconto
	Case nPos == 2
		If !Empty(oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_PRODUT"))
			For nX:= 1 To oModel:GetModel('ADZPRODUTO'):Length()
				oModel:GetModel('ADZPRODUTO'):GoLine(nX)
				If (FwFldGet("ADY_DESCON") <> oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_DESCON")) .AND. !(IsItOrcServ( oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_ITEM") ) )
					oModel:LoadValue('ADZPRODUTO',"ADZ_DESCON", FwFldGet("ADY_DESCON"))
					A600AtuDesc(@nPrcVen,@nValDes,@nVlTotal, oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_PRCTAB"), oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_QTDVEN"), .T. , "ADZPRODUTO")
					oModel:LoadValue('ADZPRODUTO',"ADZ_PRCVEN", nPrcVen )
					oModel:SetValue('ADZPRODUTO',"ADZ_TOTAL", nVlTotal)
					oModel:LoadValue('ADZPRODUTO',"ADZ_VALDES", nValDes )
				EndIf
			Next nX
			oModel:GetModel('ADZPRODUTO'):GoLine(1)
		EndIf
		
		If !Empty(oModel:GetModel('ADZACESSOR'):GetValue("ADZ_PRODUT"))
			For nX:= 1 To oModel:GetModel('ADZACESSOR'):Length()
				oModel:GetModel('ADZACESSOR'):GoLine(nX)
				If (FwFldGet("ADY_DESCON") <> oModel:GetModel('ADZACESSOR'):GetValue("ADZ_DESCON")) .AND. (oModel:GetModel('ADZACESSOR'):IsUpdated() .Or. oModel:GetModel('ADZACESSOR'):IsInserted())
					oModel:LoadValue('ADZACESSOR',"ADZ_DESCON", FwFldGet("ADY_DESCON"))
					A600AtuDesc(@nPrcVen,@nValDes,@nVlTotal, oModel:GetModel('ADZACESSOR'):GetValue("ADZ_PRCTAB"), oModel:GetModel('ADZACESSOR'):GetValue("ADZ_QTDVEN"), .T., "ADZACESSOR")
					oModel:LoadValue('ADZACESSOR',"ADZ_PRCVEN", nPrcVen )
					oModel:SetValue('ADZACESSOR',"ADZ_TOTAL", nVlTotal)
					oModel:LoadValue('ADZACESSOR',"ADZ_VALDES", nValDes )
				EndIf
			Next nX
			oModel:GetModel('ADZACESSOR'):GoLine(1)
		EndIf
		nPrcVen	:= 0
		nVlTotal	:= 0
		nValDes	:= 0
		
		//Alteração da TES
	Case nPos == 3
		For nX:= 1 To oModel:GetModel('ADZPRODUTO'):Length()
			oModel:GetModel('ADZPRODUTO'):GoLine(nX)
			If (FwFldGet("ADY_TES") <> oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_TES")) .And. !Empty(oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_PRODUT")) .And. (oModel:GetModel('ADZPRODUTO'):IsUpdated() .Or. oModel:GetModel('ADZPRODUTO'):IsInserted()) .And. ;
					!(IsItOrcServ( oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_ITEM") ) )
				oModel:SetValue('ADZPRODUTO',"ADZ_TES", FwFldGet("ADY_TES"))
			EndIf
		Next nX
		
		For nX:= 1 To oModel:GetModel('ADZACESSOR'):Length()
			oModel:GetModel('ADZACESSOR'):GoLine(nX)
			If (FwFldGet("ADY_TES") <> oModel:GetModel('ADZACESSOR'):GetValue("ADZ_TES")) .And. !Empty(oModel:GetModel('ADZACESSOR'):GetValue("ADZ_PRODUT")) .AND. (oModel:GetModel('ADZACESSOR'):IsUpdated() .Or. oModel:GetModel('ADZACESSOR'):IsInserted())
				oModel:SetValue('ADZACESSOR',"ADZ_TES", FwFldGet("ADY_TES"))
			EndIf
		Next nX
		
		//Alteração do tipo do Produto
	Case nPos == 4
		For nX:= 1 To oModel:GetModel('ADZPRODUTO'):Length()
			oModel:GetModel('ADZPRODUTO'):GoLine(nX)
			If (FwFldGet("ADY_TPPROD") <> oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_TPPROD")) .And. !Empty(oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_PRODUT")) .And. (oModel:GetModel('ADZPRODUTO'):IsUpdated() .Or. oModel:GetModel('ADZPRODUTO'):IsInserted()) .And. ;
					!(IsItOrcServ( oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_ITEM") ) )
				oModel:SetValue('ADZPRODUTO',"ADZ_TPPROD", FwFldGet("ADY_TPPROD"))
			EndIf
		Next nX
		
		For nX:= 1 To oModel:GetModel('ADZACESSOR'):Length()
			oModel:GetModel('ADZACESSOR'):GoLine(nX)
			If (FwFldGet("ADY_TPPROD") <> oModel:GetModel('ADZACESSOR'):GetValue("ADZ_TPPROD")) .And. !Empty(oModel:GetModel('ADZACESSOR'):GetValue("ADZ_PRODUT")) .AND. (oModel:GetModel('ADZACESSOR'):IsUpdated() .Or. oModel:GetModel('ADZACESSOR'):IsInserted())
				oModel:SetValue('ADZACESSOR',"ADZ_TPPROD", FwFldGet("ADY_TPPROD"))
			EndIf
		Next nX
		
		//Alteração do tipo do Produto
	Case nPos == 5
		For nX:= 1 To oModel:GetModel('ADZPRODUTO'):Length()
			oModel:GetModel('ADZPRODUTO'):GoLine(nX)
			If (FwFldGet("ADY_LOCAL") <> oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_LOCAL")) .And. !Empty(oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_PRODUT")) .And. (oModel:GetModel('ADZPRODUTO'):IsUpdated() .Or. oModel:GetModel('ADZPRODUTO'):IsInserted()) .And. ;
					!(IsItOrcServ( oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_ITEM")) )
				oModel:SetValue('ADZPRODUTO',"ADZ_LOCAL", FwFldGet("ADY_LOCAL"))
			EndIf
		Next nX
		
		For nX:= 1 To oModel:GetModel('ADZACESSOR'):Length()
			oModel:GetModel('ADZACESSOR'):GoLine(nX)
			If (FwFldGet("ADY_LOCAL") <> oModel:GetModel('ADZACESSOR'):GetValue("ADZ_LOCAL")) .And. !Empty(oModel:GetModel('ADZACESSOR'):GetValue("ADZ_PRODUT")) .And. (oModel:GetModel('ADZACESSOR'):IsUpdated() .Or. oModel:GetModel('ADZACESSOR'):IsInserted())
				oModel:SetValue('ADZACESSOR',"ADZ_LOCAL", FwFldGet("ADY_LOCAL"))
			EndIf
		Next nX
		
		//Alteração da tabela de preço
	Case nPos == 6
		For nX:= 1 To oModel:GetModel('ADZPRODUTO'):Length()
			oModel:GetModel('ADZPRODUTO'):GoLine(nX)
			If !Empty(oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_PRODUT")) .And. !(oModel:GetModel('ADZPRODUTO'):IsDeleted())
				nValor	:= A600TabPreco(FwFldGet("ADY_TABELA"),oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_PRODUT"))
				oModel:LoadValue('ADZPRODUTO',"ADZ_PRCVEN", nValor)
				oModel:LoadValue('ADZPRODUTO',"ADZ_PRCTAB", nValor)
				oModel:LoadValue('ADZPRODUTO',"ADZ_DESCON", 0)
				oModel:LoadValue('ADZPRODUTO',"ADZ_VALDES", 0)
				oModel:SetValue('ADZPRODUTO',"ADZ_TOTAL", nValor*oModel:GetModel('ADZPRODUTO'):GetValue("ADZ_QTDVEN"))
			EndIf
		Next nX
		
		For nX:= 1 To oModel:GetModel('ADZACESSOR'):Length()
			oModel:GetModel('ADZACESSOR'):GoLine(nX)
			If !Empty(oModel:GetModel('ADZACESSOR'):GetValue("ADZ_PRODUT")) .And. !(oModel:GetModel('ADZACESSOR'):IsDeleted())
				nValor	:= A600TabPreco(FwFldGet("ADY_TABELA"),oModel:GetModel('ADZACESSOR'):GetValue("ADZ_PRODUT"))
				oModel:LoadValue('ADZACESSOR',"ADZ_PRCVEN", nValor)
				oModel:LoadValue('ADZACESSOR',"ADZ_PRCTAB", nValor)
				oModel:LoadValue('ADZACESSOR',"ADZ_DESCON", 0)
				oModel:LoadValue('ADZACESSOR',"ADZ_VALDES", 0)
				oModel:SetValue('ADZACESSOR',"ADZ_TOTAL", nValor*oModel:GetModel('ADZACESSOR'):GetValue("ADZ_QTDVEN"))
			EndIf
		Next nX
		A600CroFinance( oModel, .T. ) 	//Atualiza cronograma financeiro
		
EndCase

If ValType( oView ) == 'O' 
	oView:Refresh()
EndIf

Return(lRet)


//------------------------------------------------------------------------------
/*/{Protheus.doc} At600AtuDesc
Atualiza o Preço de venda quando um % de Desconto for dado no campo ADY_DESCON

@sample	At600AtuDesc(nPrcVen,nValDes,nVlTotal,nValor,nQTDVen,lCateg)

@since		02/04/2014
@version	P12

@return 	lRet, Logico, .T. se houve sucesso
/*/
//------------------------------------------------------------------------------
Static Function A600AtuDesc(nPrcVen,nValDes,nVlTotal,nValor,nQTDVen,lCateg,cFolder)
Local lRet 		:= .T.
Local aArea		:= GetArea()
Local nDecimais	:= TamSX3("ADZ_DESCON")[2]
Local oModel		:= FwModelActive()

Default lCateg := .F.

//Fórmula para o cálculo do total:
//Quantidade * Preço unitário
//Fórmula para o cálculo do preço unitário:
//Preço de tabela - (Valor total de desconto/Quantidade)
bTotal		:= {| nQtd, nUnit	, nDecs				| Round(nQtd * nUnit,nDecs) }
bPrUnit	:= {| nQtd, nPrTab	, nValDesc	, nDecs	| Round(nPrTab - (nValDesc/nQtd),nDecs) }

If lCateg

	If (FwFldGet("ADY_DESCON") >= 0) .AND. (FwFldGet("ADY_DESCON") < 100)
	
		//Pega o valor relativo ao percentual do desconto informado.
		nValDes	:= ((nValor * nQTDVen) * FwFldGet("ADY_DESCON")) / 100
				
		//Calcula o valor unitário com o desconto informado.
		nPrcVen	:= Eval(bPrUnit, nQTDVen, nValor, nValDes, nDecimais )

		//Calcula o valor total baseado no novo preço unitário.			
		nVlTotal	:= Eval(bTotal, nQTDVen,nPrcVen,nDecimais)
	Else
		lRet := .F.
	EndIf
Else

	If (FwFldGet("ADY_DESCON") >= 0) .AND. (FwFldGet("ADY_DESCON") < 100)
		//Valor relativo ao percentual do desconto informado.
		oModel:LoadValue(cFolder,"ADZ_VALDES",((oModel:GetModel(cFolder):GetValue("ADZ_PRCTAB") * oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN")) * FwFldGet("ADY_DESCON")) / 100)
				
		//Calcula o valor unitário com o desconto informado.
		oModel:LoadValue(cFolder,"ADZ_PRCVEN",Eval(bPrUnit, oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCTAB"), oModel:GetModel(cFolder):GetValue("ADZ_VALDES"), nDecimais ))
		
		//Calcula o valor total baseado no novo preço unitário.				
		oModel:SetValue(cFolder,"ADZ_TOTAL",Eval(bTotal,oModel:GetModel(cFolder):GetValue("ADZ_QTDVEN"),oModel:GetModel(cFolder):GetValue("ADZ_PRCVEN"),nDecimais))
	Else
		lRet := .F.
	EndIf

EndIf
		
RestArea(aArea)

		
Return(lRet)

//------------------------------------------------------------------------------
/*/{Protheus.doc} A600OpcImp
Verifica se há necessidade de habilitar a opção de impressão da proposta comercial.

@sample 	A600OpcImp()  
@since		11/03/2013       
@version	P12
/*/
//------------------------------------------------------------------------------
Function A600OpcImp()
Local aArea			:= GetArea() 
Local aSaveLines	:= FWSaveRows()
Local lRet 			:= .F.      						    // Retorno da Funcao
Local lDocument		:= .F.                               	// Define se o modelo de documento word ("DOT") foi encontrado no servidor
Local lFunction  	:= .F.                               	// Define se o RdMake para impressao de proposta foi compilada no RPO
Local cUsrFunc	 	:= ""                                	// Nome do RdMake
Local lFT600IMP		:= FindFunction("U_FT600IMP")		   	// Ponto de entrada para customizar a impressao da proposta
Local cPathServer	:= Alltrim(SuperGetMv("MV_DOCAR"))	// Diretorio que estao os DOTS originais ("\sigaadv\samples\documents\crm\portugues")
Local cExt	     	:= ".DOT"
Local aInfo			:= GetApoInfo("FT600IMP.PRW")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso ponto de entrada lFT600IMP for compilado ³
//³no RPO, habilitar a opcao de impressao.	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If (lFT600IMP .And. Len(aInfo) > 0 .And. aInfo[4] <> CtoD("26/07/2016") .And. aInfo[5] <> "14:07:26") .Or.;
	(lFT600IMP .And. Len(aInfo) == 0)
	lRet := .T.
	Return( lRet )
EndIf

DbSelectArea("AG1")
AG1->(DbSetOrder(1))

DbSelectArea("AG2")
AG2->(DbSetOrder(1))

DbSelectArea("AG4")
AG4->(DbSetOrder(1))

If AG1->(DbSeek(xFilial("AG1")))

	While AG1->(!EOF())  .AND. AG1->AG1_FILIAL == xFilial("AG1")
		
		If AG2->(DbSeek(xFilial("AG2")+AG1->AG1_CODIGO))
			
			While AG2->(!EOF()) .AND. AG2->AG2_FILIAL == xFilial("AG2")
				
				If AG4->(DbSeek(xFilial("AG4")+AG2->AG2_COMPAS))
					
					If !Empty(AG4->AG4_FUNCAO)
						cUsrFunc  := "U_"+AllTrim(AG4->AG4_FUNCAO)
						lFunction := FindFunction(cUsrFunc)
					EndIf
					
					If !Empty(AG4->AG4_DOCWOR)
						cDocWord := AllTrim(AG4->AG4_DOCWOR)
						If File(cPathServer+cDocWord+cExt)
							lDocument := .T.
						EndIf
					EndIf
					
					If lFunction .AND. lDocument
						lRet := .T.
						Return( lRet )
					EndIf
					
				EndIf
				
				AG2->(DbSkip())
			End
			
		EndIf
		
		AG1->(DbSkip())
	End

EndIf

FWRestRows( aSaveLines )
RestArea(aArea)

Return( lRet )

//------------------------------------------------------------------------------
/*/{Protheus.doc} A600Servicos
Aciona o Simulador de Serviços

@sample 	A600Servicos(cProposta, cOportunida, cTabPrc)  

@param		oModel - Modelo de Dados da Proposta Comercial.
			
@author	Vendas CRM
@since		25/02/2008       
@version	P12
/*/
//------------------------------------------------------------------------------
Function A600Servicos(oModel)

Local aArea		:= GetArea()
Local aAreaSB1		:= SB1->(GetArea())
Local aAreaDA1		:= DA1->(GetArea())
Local aAreaAF1		:= AF1->(GetArea())
Local oMdlADY		:= oModel:GetModel("ADYMASTER")
Local cProposta	:= oMdlADY:GetValue("ADY_PROPOS")
Local cOportunida	:= oMdlADY:GetValue("ADY_OPORTU")
Local cTabPrc		:= oMdlADY:GetValue("ADY_TABELA")
Local oMdlProd		:= oModel:GetModel('ADZPRODUTO')
Local oMdlAces		:= oModel:GetModel('ADZACESSOR')
Local aHeadSrv		:= {}
Local aColsSrv 	:= {}
Local lRet			:= .T.
Local nPrTab		:= 0
Local nX			:= 0
Local cLoja	   	:= ""
Local cTpModelo  	:= "2"   										// Tipo de modelo a ser utilizado no simulador 2=Proposta
Local nPrcVen		:= 0 
Local nValDes		:= 0
Local nVlTotal		:= 0
Local lDelLine		:= .F.
Local lSeekLine	:= .F.
Local nLinha		:= 0
Local aRetSimula	:= {}
Local aCposObrig	:= { 'ADY_OPORTU', 'ADY_TABELA', 'ADY_TES' }		//Campos necessários para adicionar uma linha na grid de produtos

DbSelectArea('AF1')	//Orçamentos
AF1->(DbSetOrder(4))	//AF1_FILIAL + AF1_CODORC + AF1_TIPO

If ( Empty( A600CondPgto( M->ADY_TABELA ) ) )
	AAdd( aCposObrig, 'ADY_CONDPG' )
EndIf

If ( ValidarCampos( aCposObrig ) )
	
	aRetSimula := FATA530B(3, cProposta)
	//ToDo: Verificar se a rotina FATA530B precisa ser alterada por conta da conversão para MVC do FATA600 

	If 	Len(aRetSimula) > 0
	
		If	aRetSimula[1]
	
			AF1->( DbSetOrder(9) )	//AF1_FILIAL+AF1_CODORC+AF1_ORCAME+AF1_VERSAO
			cAF1Seek := cProposta + aRetSimula[2] + aRetSimula[3]
		
			//Verifica se há orçamento para a proposta
			If ( AF1->( DbSeek( xFilial("AF1") + cAF1Seek ) ) )
				Ft530Prod( @aHeadSrv, @aColsSrv, AF1->AF1_ORCAME, , AF1->AF1_VERSAO )
				//ToDo: Verificar se a rotina Ft530Prod precisa ser alterada por conta da conversão para MVC do FATA600
			Endif		

			//---------------------------------------------------------
			// Apaga itens deletados do orçamento do PMS na Proposta
			//---------------------------------------------------------
			If ( !oMdlProd:IsEmpty() )
		
				For nX := 1 To oMdlProd:Length()

					lDelLine := .F.
					oMdlProd:GoLine(nX)
				
					If ( AllTrim( oMdlProd:GetValue("ADZ_PMS") ) == AllTrim( AF1->AF1_ORCAME ) ) .And. ( oMdlProd:GetValue("ADZ_PMSVER") == AF1->AF1_VERSAO )
						lDelLine := .T.
					EndIf
				
					If ( lDelLine )
					
						lDelLine := ( AScan( aColsSrv, { |x| AllTrim( x[1] ) == AllTrim( oMdlProd:GetValue("ADZ_PRODUT") ) } ) == 0 )
					
						If ( lDelLine .And. !oMdlProd:IsDeleted() )
							oMdlProd:DeleteLine()
						EndIf
					
					EndIf
			
				Next nX
		
			EndIf			
		
			If	Len( aColsSrv ) > 0			

				//Atualiza os produtos da Proposta Comercial de acordo com a simulação
				AtualizarProdutos( @oMdlProd, @oMdlAces, aHeadSrv, aColsSrv )
				
				//ToDo: Verificar se precisa alterar as funções
				A600CroFinance() 		//Atualiza cronograma financeiro 
				A600Total()			//Atualiza total geral

			Endif
		Endif			 	
	Endif
	
EndIf                                       

RestArea(aAreaDA1)
RestArea(aAreaSB1)
RestArea(aAreaAF1)
RestArea(aArea)

Return

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} AtualizarProposta
 Atualiza os produtos da proposta conforme o Simulador.

@sample	AtualizarProposta( @oMdlProd, @oMdlAces, aHeadSrv, aColsSrv )

@param		oMdlProd	Modelo de dados de produtos da proposta comercial (Passado por parâmetro)
			oMdlAces	Modelo de dados de acessórios da proposta comercial (Passado por parâmetro)
			aHeadSrv	Array com os dados de cabeçalho dos produtos do simulador
			aColsSrv	Array com os dados de produtos do simulador

@return 	lRet -  Indica se a atualização de produtos na proposta foi bem sucedida

@author	Danilo Dias
@since		29/04/2014
@version	12 
/*/
//-----------------------------------------------------------------------------------------
Static Function AtualizarProposta( oMdlProd, oMdlAces, aHeadSrv, aColsSrv )

Local nX			:= 0									//Contador genérico para loops
Local nLinha		:= 0									//Número de linhas do grid para controlar o AddLine
Local lRet			:= .T.									//Retorno da função
Local cTabPrc		:= M->ADY_TABELA						//Código da tabela de preço informado na Proposta
Local nPrTab		:= 0									//Preço do produto na Tabela de Preços
Local cCondPgto	:= A600CondPgto( M->ADY_TABELA )	//Condição de pagamento
Local cMoedaPr 	:= '1'									//Moeda utilizada na proposta de acordo com a tabela de preços
Local cCliente		:= ''									//Código do cliente da proposta
Local cLoja	   	:= ''									//Loja do cliente da Proposta
Local nPrcVen		:= 0 									//Preço de venda do produto
Local nValDes		:= 0									//Valor de desconto do produto
Local nVlTotal		:= 0									//Valor total do item
Local lSeekLine	:= .F.									//Controla se o produto simulado existe na proposta
Local lFt600CpVar	:= ExistBlock("FT600CPVAR")

DbSelectArea('DA1')	//Itens da Tabela de Preço
DA1->(DbSetOrder(1))	//DA1_FILIAL + DA1_CODTAB + DA1_CODPRO + DA1_INDLOT + DA1_ITEM

DbSelectArea('SB1')	//Cadastro de Produtos
SB1->(DbSetOrder(1))	//B1_FILIAL + B1_COD

If ( M->ADY_ENTIDA == '1' )		//Cliente
	cCliente	:= M->ADY_CODIGO
	cLoja		:= M->ADY_LOJA
EndIf

If ( Empty( cCondPgto ) )
	cCondPgto := M->ADY_CONDPG
EndIf

//---------------------------------------------------------
// Inclui os produtos contidos no simulador de horas
//---------------------------------------------------------
For nX := 1 To Len(aColsSrv)

	If ( SB1->( DbSeek (xFilial("SB1") + aColsSrv[nX,1] ) ) )
		
		If ( DA1->( DbSeek(xFilial("DA1") + M->ADY_TABELA + aColsSrv[nX,1])) .And. ( DA1->DA1_MOEDA <> 0 ) )
			cMoedaPr := Str( DA1->DA1_MOEDA, 1 )
		ElseIf ( Val( SB1->B1_MCUSTD ) <> 0 )
			cMoedaPr := Alltrim( Str( Val( SB1->B1_MCUSTD ) ) )
		Endif

	EndIf
	
	nPrTab	:= MaTabPrVen( cTabPrc, aColsSrv[nX,1], aColsSrv[nX,4], cCliente, cLoja, Val(cMoedaPr) )
	
	If ( lFt600CpVar )
	
		cMoedaPr := ExecBlock( "FT600CPVAR", .F., .F., { "A600SERVICOS", "ADZ_MOEDA", oMdlProd, oMdlAces, aHeadSrv, aColsSrv, nX } )
		
		If ( ValType( cMoedaPr ) <> "C" )
			
			If ( DA1->( DbSeek( xFilial("DA1") + M->ADY_TABELA + aColsSrv[nC,1] ) ) ) .And. ( DA1->DA1_MOEDA <> 0 )
				cMoedaPr := Str( DA1->DA1_MOEDA, 1 )
			ElseIf ( Val( SB1->B1_MCUSTD ) <> 0 )
				cMoedaPr := Alltrim( Str( Val( SB1->B1_MCUSTD ) ) )
			EndIf	
			
		EndIf
		
		nPrTab := ExecBlock( "FT600CPVAR", .F., .F., { "A600SERVICOS", "ADZ_PRCTAB", oMdlProd, oMdlAces, aHeadSrv, aColsSrv, nX } )	
		
		If ( ValType( nPrTab ) <> "N" )
			nPrTab	:= MaTabPrVen( cTabPrc, aColsSrv[nC,1], aColsSrv[nC,4], cCliente, cLoja, Val( cMoedaPr ) )
		EndIf
		
	EndIf
	
	lSeekLine := oMdlProd:SeekLine( { { "ADZ_PRODUT", AllTrim( aColsSrv[nX][1] ) }, { "ADZ_PMS", AllTrim( AF1->AF1_ORCAME ) } } )

	//Se o produto não está na proposta, insere
	If ( !lSeekLine )						
		//Verifica se a Grid está vazia antes de adicionar uma nova linha
		If ( !oMdlProd:IsEmpty() )
			nLinha := oMdlProd:Length()
		
			If ( oMdlProd:AddLine() <= nLinha )
				MsgAlert( STR0240 ) //Não foi possível inserir uma nova linha na grade.'
				Return ( .F. )
			EndIf
		EndIf
		
		oMdlProd:SetValue('ADZ_PRODUT', aColsSrv[nX,1] )						//Codigo do produto
		oMdlProd:SetValue('ADZ_DESCRI', aColsSrv[nX,2] )						//Descricao
		oMdlProd:SetValue('ADZ_UM', aColsSrv[nX,3] )							//Unidade de medida
		oMdlProd:SetValue('ADZ_MOEDA', cMoedaPr )								//Moeda
		
		If ( !Empty( M->ADY_TES ) )												//TES
			oMdlProd:SetValue( 'ADZ_TES', M->ADY_TES )
		Else
			oMdlProd:SetValue( 'ADZ_TES', SB1->B1_TS )
		EndIf
		
		oMdlProd:SetValue('ADZ_CONDPG', A600CondPgto( M->ADY_TABELA ) )		//Condicao de pagamento
		oMdlProd:SetValue('ADZ_QTDVEN', aColsSrv[nX,4] )						//Quantidade
		oMdlProd:SetValue('ADZ_PRCTAB', nPrTab )								//Preco de venda (tabela de preço)
		oMdlProd:SetValue('ADZ_PMS', AF1->AF1_ORCAME )						//ORCAMENTO PMS
		oMdlProd:SetValue('ADZ_PMSVER', AF1->AF1_VERSAO )						//ORCAMENTO PMS
							
		If  M->ADY_DESCON > 0
			
			oMdlProd:SetValue('ADZ_DESCON', M->ADY_DESCON )					//Desconto
			A600AtuDesc( @nPrcVen, @nValDes, @nVlTotal, nPrTab, aColsSrv[nX,4], .T. )
			oMdlProd:SetValue('ADZ_PRCVEN', nPrcVen )							//Preço de Venda
			oMdlProd:SetValue('ADZ_TOTAL', nVlTotal )							//Valor Total
			oMdlProd:SetValue('ADZ_VALDES', nValDes )							//Valor Desconto
		Else
			oMdlProd:SetValue('ADZ_PRCVEN', nPrTab )							//Preco de venda
			oMdlProd:SetValue('ADZ_TOTAL', aColsSrv[nX,4] * nPrTab )			//Valor total
		EndIf
		
		If !Empty("M->ADY_TPPROD")	
			oMdlProd:SetValue('ADZ_TPPROD', M->ADY_TPPROD )					//Tipo de Produto
		EndIf
		
		If !Empty("M->ADY_LOCAL")
			oMdlProd:SetValue('ADZ_LOCAL', M->ADY_LOCAL )						//Local
		EndIf
	Else 
		oMdlProd:SetValue('ADZ_QTDVEN', aColsSrv[nX,4] )						//Quantidade
		oMdlProd:SetValue('ADZ_PRCTAB', nPrTab )								//Preco de venda
		oMdlProd:SetValue('ADZ_PRCTAB', nPrTab )								//Preco de venda (tabela de preco)
		oMdlProd:SetValue('ADZ_TOTAL', aColsSrv[nX,4] * nPrTab )				//Valor total
		oMdlProd:SetValue('ADZ_PMSVER', AF1->AF1_VERSAO )						//VERSAO PMS		
	Endif	

Next nX

oMdlProd:GoLine(1)
				
Return lRet

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} FT600DefEnt
Define o tipo da entidade da oportunidade

@sample	FA600DefEnt() 

@return 	cEntidade	Tipo da entidade. 1=Cliente e 2=Prospect

@author	Danilo Dias
@since		29/04/2014
@version	12
/*/
//-----------------------------------------------------------------------------------------
Function FT600DefEnt()

Local cEntidade := '1'

If ( !Empty( AD1->AD1_CODCLI ) )
	cEntidade := '1'
Else
	cEntidade := '2'
EndIf

Return cEntidade

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600Impr
Impressao de proposta comercial.

@sample	A600Impr() 

@author	Vendas CRM
@since		15/10/2008
@version	11
/*/
//-----------------------------------------------------------------------------------------
Function A600Impr() 

Local lFT600IMP	:= FindFunction("U_FT600IMP")	//Ponto de entrada para customizar a impressao da proposta
Local aInfo		:= GetApoInfo("FT600IMP.PRW")

//----------------------------------------------------------------------------------
// Caso o ponto de entrada FT600IMP exista a impressao da proposta           
// comercial sera feita atraves dele caso contrario sera usada a rotina padrao
// FATR600                                                                    
//----------------------------------------------------------------------------------
If (lFT600IMP .And. Len(aInfo) > 0 .And. aInfo[4] <> CtoD("26/07/2016") .And. aInfo[5] <> "14:07:26") .Or.;
	(lFT600IMP .And. Len(aInfo) == 0)
	lRetorno := U_FT600IMP()
	If	ValType(lRetorno) == "L"
		lRetorno := .T.
	EndIf
Else 
	FATR600()
EndIf

Return()

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600LProp

Localiza proposta bloqueada.

@sample  A600LProp(cCodVSup) 

@Param   cCodVSup - Codigo do supervisor
@Param   lMSG     - Indica se deverá mostras mensagens

@return  lAchou -  Variavel lógica com flag informando se achou ou não

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------

Function A600LProp(cCodVSup,lMSG)

Local aArea := GetArea()  													//Guarda area atual.
Local cQuery   := ""     							   						//Armazena a query.
Local cCodInt  := IIF( nModulo <> 73, POSICIONE("SA3",1,xFilial("SA3")+cCodVSup,"A3_NVLSTR"),POSICIONE("AO3",1,xFilial("AO3")+cCodVSup,"AO3_IDESTN")) 	//Codigo inteligente.
Local aVendSub := Ft520Sub(cCodInt)              							//Array com vendedores subordinados.
Local cVendSub := ""                                                        //Vendedores superiores.
Local cAlias   := "LCPBLQ"                                                  //Tabela temporaria.
Local lAchou	   := .F.
Local nX 	   := 0                  									    //Incremento utilizado no laco For.

Default lMSG   := .F. 

If Len(aVendSub) > 0
	
	For nX := 1 to Len(aVendSub)
		cVendSub += "'"+aVendSub[nX]+"',"
	Next nX
	
	cVendSub := Substr(cVendSub,1,Len(cVendSub)-1)
	
	cQuery := "SELECT 1 RETORNO "
	
	If Alltrim(TcGetDB()) == "DB2"
		cQuery += " FROM TABLE (VALUES 1) AS TBX "
	ElseIf Alltrim(TcGetDB()) == "ORACLE"
		cQuery += " FROM DUAL "  
	Else 		
		cQuery += " FROM "+ RetSqlName('ADY') + " TBX "  
  	EndIf
	
	cQuery	+= " WHERE EXISTS(SELECT ADY_STATUS FROM " + RetSqlName("ADY")
	cQuery	+= " WHERE ADY_FILIAL = '"+xFilial("ADY")+"' AND ADY_VEND IN ("+cVendSub+")  AND  ADY_STATUS = 'F' AND D_E_L_E_T_ = ' ')"
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
	
	If (cAlias)->(!EOF())  .AND. (cAlias)->RETORNO > 0
		lAchou := .T.
	Else
		If lMSG
			AVISO(STR0096,STR0098,{STR0099},1)  //"Não há proposta(s) bloqueada(s) para aprovação"//"Fechar"
		EndIf		
	EndIf
	
	(cAlias)->(dbclosearea())
	
Else
	If lMSG
		AVISO(STR0096,STR0315,{STR0099},1)  //"Não possui permissão para acessar está rotina !"
	EndIf
EndIf

RestArea(aArea)

Return(lAchou)

//------------------------------------------------------------------------------
/*/{Protheus.doc} FT600RetProp

Função para retornar as propostas marcadas

@sample			FT600RetProp( aRet, aListBox )

@param1			aRet
@param2			aListBox

@author		CRM e Serviços
@since			17/06/2013
@version		P1180                
/*/
//------------------------------------------------------------------------------
Function FT600RetProp( aRet,aListBox )

Local nI    := 0
Local lRetorno := .F.

aRet := {}

For nI := 1 To Len( aListBox )
	If aListBox[nI][1]
		aAdd( aRet, { aListBox[nI][2] } )
		lRetorno := .T.
	EndIf
Next nI

Return lRetorno

//------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600Marca

Função para marcar as propostas comerciais para comparação

@sample			Ft600Marca( lMarca, aListBox, oLbx )

@param1			lMarca 
@param2			aListBox 
@param3			oLbx

@author		CRM e Serviços
@since			17/06/2013
@version		P1180                
/*/
//------------------------------------------------------------------------------
Function Ft600Marca( lMarca, aListBox, oLbx )

Local  nI := 0

For nI := 1 To Len( aListBox )
	aListBox[nI][1] := lMarca
Next nI

oLbx:Refresh()

Return NIL

//------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600VerTodos

Função para verficar se a proposta está marcada ou não

@sample			Ft600VerTodos( aListBox, lChk, oChkMar )

@param1		aListBox
@param2		lChk
@param3		oChkMar

@author		CRM e Serviços
@since		29/04/2014
@version	P12              
/*/
//------------------------------------------------------------------------------
Function Ft600VerTodos( aListBox, lChk, oChkMar )

Local lTTrue := .T.
Local nI     := 0

For nI := 1 To Len( aListBox )
	lTTrue := IIf( !aListBox[nI][1], .F., lTTrue )
Next nI

lChk := IIf( lTTrue, .T., .F. )
oChkMar:Refresh()

Return NIL

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600Vis

Visualizacao da Oportunidade de Venda do comparador.

@sample  Ft600Vis

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600Vis(aRevisoes,nLinha)

DbSelectArea(aRevisoes[nLinha,Len(aRevisoes[nLinha])-1])
MsGoTo(aRevisoes[nLinha,Len(aRevisoes[nLinha])])

VisualProp(Recno())

Return Nil

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600Tree

Funcao que monta o Tree da Prosposta Comercial.

@sample  Ft600Tree

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600Tree(aCmp)

Local aTree    := {}
Local aArea    := GetArea()
Local aStru		:= {}
Local bCampo   := {|cCampo|(aCmp[1])->(FieldGet((aCmp[1])->(FieldPos(aCmp[1]+"_"+cCampo))))}
Local cCargoPai:= ""
Local cCargo   := ""
Local cPropor	:= ""
Local cPrevisa	:= ""
Local cAliasADZ:= "ADZ"
Local cAliasAux:= "ADZ"
Local cQuery	:= ""
Local nStru		:= 1

//Insere a Proposta Comercial
DbSelectArea(aCmp[1])
dbGoTo(aCmp[2])

cPropor	:= Eval(bCampo,"PROPOS")
cPrevis	:= Eval(bCampo,"PREVIS")

cCargoPai:= Pad("ADYAGP"+Eval(bCampo,"FILIAL")+cPropor,50)
aAdd(aTree,{aCmp[1],Eval(bCampo,"FILIAL")+cPropor+cPrevis,STR0078+"  "+ cPropor+" - "+STR0079+cPrevis,cCargoPai,StrZero(0,50),"N",.F.,"",""})//"Proposta"##"Revisão "

DbSelectArea("ADZ")
DbSetOrder(3)

	cAliasADZ := GetNextAlias()
	aStru		 := ADZ->(dbStruct())

	cQuery := "SELECT * "
	cQuery += "FROM "+RetSqlName("ADZ")+" ADZ "
	cQuery += "WHERE ADZ.ADZ_FILIAL='"+xFilial("ADZ")+"' AND "
	cQuery +=       "ADZ.ADZ_PROPOS='"+cPropor+"' AND "
	cQuery +=       "ADZ.ADZ_FOLDER='1'           AND "
	cQuery +=       "ADZ.ADZ_REVISA='"+cPrevis+"' AND "
	cQuery +=       "ADZ.D_E_L_E_T_='' "
	cQuery += "ORDER BY "+SqlOrder(ADZ->(IndexKey()))

	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasADZ,.T.,.T.)
	For nStru := 1 To Len(aStru)
		If aStru[nStru,2] <> "C"
			TcSetField(cAliasADZ,aStru[nStru,1],aStru[nStru,2],aStru[nStru,3],aStru[nStru,4])
		EndIf
	Next nStru

While !Eof() .AND. (cAliasADZ)->ADZ_FILIAL+(cAliasADZ)->ADZ_PROPOS+(cAliasADZ)->ADZ_REVISA ==;
		xFilial("ADZ")+cPropor+cPrevis
   	If !Empty((cAliasADZ)->ADZ_PRODUT).AND.(cAliasADZ)->ADZ_FOLDER == "1" //Produto
		cCargo:= Pad("ADZ"+(cAliasADZ)->ADZ_FILIAL+(cAliasADZ)->ADZ_PROPOS +(cAliasADZ)->ADZ_FOLDER+(cAliasADZ)->ADZ_ITEM,50)
		aAdd(aTree,{"ADZ",(cAliasADZ)->ADZ_FILIAL+(cAliasADZ)->ADZ_PROPOS+(cAliasADZ)->ADZ_REVISA+(cAliasADZ)->ADZ_FOLDER+(cAliasADZ)->ADZ_ITEM,(cAliasADZ)->ADZ_DESCRI,cCargo,cCargoPai,"N",.F.,"1",(cAliasADZ)->ADZ_PRODUT+(cAliasADZ)->ADZ_FOLDER})
   	EndIf
	dbSkip()
End

DbSelectArea("ADZ")
DbSetOrder(3)

	cAliasAUX := GetNextAlias()
	aStru		 := ADZ->(dbStruct())

	cQuery := "SELECT * "
	cQuery += "FROM "+RetSqlName("ADZ")+" ADZ "
	cQuery += "WHERE ADZ.ADZ_FILIAL='"+xFilial("ADZ")+"' AND "
	cQuery +=       "ADZ.ADZ_PROPOS='"+cPropor+"' AND "
	cQuery +=       "ADZ.ADZ_FOLDER='2'           AND "
	cQuery +=       "ADZ.ADZ_REVISA='"+cPrevis+"' AND "
	cQuery +=       "ADZ.D_E_L_E_T_='' "
	cQuery += "ORDER BY "+SqlOrder(ADZ->(IndexKey()))

	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasAUX,.T.,.T.)
	For nStru := 1 To Len(aStru)
		If aStru[nStru,2] <> "C"
			TcSetField(cAliasAUX,aStru[nStru,1],aStru[nStru,2],aStru[nStru,3],aStru[nStru,4])
		EndIf
	Next nStru

While !Eof() .AND. (cAliasAUX)->ADZ_FILIAL+(cAliasAUX)->ADZ_PROPOS+(cAliasAUX)->ADZ_REVISA ==;
		xFilial("ADZ")+cPropor+cPrevis
   	If !Empty((cAliasAUX)->ADZ_PRODUT).AND.(cAliasAUX)->ADZ_FOLDER == "2" //Acessorios
		cCargo:= Pad("ADZ"+(cAliasAUX)->ADZ_FILIAL+(cAliasAUX)->ADZ_PROPOS+(cAliasAUX)->ADZ_FOLDER+(cAliasAUX)->ADZ_ITEM,50)
		aAdd(aTree,{"ADZ",(cAliasAUX)->ADZ_FILIAL+(cAliasAUX)->ADZ_PROPOS+(cAliasAUX)->ADZ_REVISA+(cAliasAUX)->ADZ_FOLDER+(cAliasAUX)->ADZ_ITEM,(cAliasAUX)->ADZ_DESCRI,cCargo,cCargoPai,"N",.F.,"2",(cAliasADZ)->ADZ_PRODUT+(cAliasADZ)->ADZ_FOLDER})
   	EndIf
	ADZ->(DbSkip())
EndDo

DbSelectArea(cAliasADZ)
DbCloseArea()
DbSelectArea("ADZ")
DbSelectArea(cAliasAUX)
DbCloseArea()

RestArea(aArea)

Return(aTree)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600Rev

Retorna as revisoes das Propostas de Vendas.

@sample  Ft600Rev

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600Rev(cNrPro, aLstHeader, aLstCols, cLine,cNrOpr,aPropos)

Local aArea    	:= GetArea()
Local aAreaSX3		:= SX3->(GetArea())
Local aAreaADY		:= ADY->(GetArea())
Local aRevisoes	:= {}
Local nConta		:= 0
Local cAliasAGP 	:= "AGP"
Local lQuery		:= .F.
Local aCampos   	:= {}
Local aCamposUsu	:= {}

Local cPropos		:= ""	
Local nI			:= 0
 
Local aStru		:= {}
Local cQuery	:= ""
Local nStru		:= 1 

Default aPropos	:= {}
Default cNrOpr		:= ""

aCampos	:= {	"ADY_PROPOS"	,;
				"ADY_PREVIS"	,;
				"ADY_ENTIDA"	,;
				"ADY_CODIGO"	,;
				"ADY_LOJA"	    ,;
				"ADY_TABELA"    ,;
				"ADY_DATA"        }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona campos do usuário.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nConta := 1 To Len(aCamposUsu)
	aAdd(aCampos, "")
	aIns(aCampos, aCamposUsu[nConta][2])
	aCampos[aCamposUsu[nConta][2]] := aCamposUsu[nConta][1]
Next nConta

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega todas as revisoes da oportunidade de venda.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("AGP")
DbSetOrder(1)
	
	If Len(aPropos) > 0
		For nI := 1 To Len(aPropos)
			If Empty(cPropos)
				cPropos += "'"+aPropos[nI][1]+"'"
			Else
				cPropos += "," + "'"+aPropos[nI][1]+"'"
			EndIf	
		Next nI
	EndIf
	
	lQuery    := .T.
	cAliasAGP := GetNextAlias()
	aStru	  := AGP->(dbStruct())
	
	cQuery := "SELECT AGP.*, AGP.R_E_C_N_O_ AGPRECNO "
	cQuery += "FROM "+RetSqlName("AGP")+" AGP "
	cQuery += "WHERE AGP.AGP_FILIAL='"+xFilial("AGP")+"' AND "
	If !Empty(cPropos) 
		cQuery +=       "AGP.AGP_PROPOS IN("+cPropos+") AND "
	Else
		cQuery +=       "AGP.AGP_PROPOS='"+cNrPro+"' AND "
	EndIf
	cQuery +=       "AGP.D_E_L_E_T_='' "
	cQuery += "ORDER BY "+SqlOrder(AGP->(IndexKey()))

	cQuery := ChangeQuery(cQuery)
	
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasAGP,.T.,.T.)
	For nStru := 1 To Len(aStru)
		If aStru[nStru,2] <> "C"
			TcSetField(cAliasAGP,aStru[nStru,1],aStru[nStru,2],aStru[nStru,3],aStru[nStru,4])
		EndIf
	Next nStru

	While !Eof() .AND. (xFilial("AGP") + cNrOpr == (cAliasAGP)->AGP_FILIAL + (cAliasAGP)->AGP_OPORTU)
		aAdd(aRevisoes,{})
		aAdd(aRevisoes[Len(aRevisoes)], .F.)
		For nConta := 1 To Len(aCampos)
			aAdd(aRevisoes[Len(aRevisoes)], (cAliasAGP)->&(StrTran(aCampos[nConta], "ADY", "AGP")))
		Next
		
		If aRevisoes[Len(aRevisoes)][4] == '1'
			aRevisoes[Len(aRevisoes)][4] := STR0071 //"Cliente"
		Else
			aRevisoes[Len(aRevisoes)][4] := STR0072 //"Prospect"
		EndIf
				
		aAdd(aRevisoes[Len(aRevisoes)], "AGP")
		aAdd(aRevisoes[Len(aRevisoes)], If(lQuery,(cAliasAGP)->AGPRECNO,(cAliasAGP)->(Recno())))	
		dbSkip()
	End
	
DbSelectArea("ADY")
ADY->(DbSetOrder(1))

For nI := 1 To Len(aPropos)
	If ADY->(DbSeek(xFilial("ADY")+aPropos[nI][1]))
		If ADY->ADY_PREVIS > "01"
			aAdd(aRevisoes,{})
			aAdd(aRevisoes[Len(aRevisoes)], .F.)
			For nConta := 1 To Len(aCampos)
				aAdd(aRevisoes[Len(aRevisoes)], &("ADY->" + aCampos[nConta]))			
			Next nConta
			If aRevisoes[Len(aRevisoes)][4] == '1'
				aRevisoes[Len(aRevisoes)][4] := STR0071 //"Cliente"
			Else
				aRevisoes[Len(aRevisoes)][4] := STR0072 //"Prospect"
			EndIf 

			aAdd(aRevisoes[Len(aRevisoes)], "ADY")
			aAdd(aRevisoes[Len(aRevisoes)], ADY->(Recno()))
		EndIf		
	EndIf	
Next nI

aSort(aRevisoes,,,{ |x,y| X[2]+X[3] < Y[2]+Y[3] } )

If lQuery
	DbSelectArea(cAliasAGP)
	DbCloseArea()
	DbSelectArea("AGP")
EndIf

//Monta o Header e o Cols do LISTBOX.
SX3->(DbSetOrder(2))

aLstHeader	:= {""}
aLstCols	:= aRevisoes
cLine		:= "{||{ If(aLstCols[oList:nAt,1],oOk,oNo),"
For nConta := 1 To Len(aCampos)
	SX3->(DbSeek(aCampos[nConta]))
	aAdd(aLstHeader, RetTitle(aCampos[nConta]))
	If SX3->X3_TIPO == "N"
		cLine += "PadL(AllTrim(Transform(aLstCols[oList:nAt,"+LTrim(Str((nConta+1)))+"],'"+Trim(SX3->X3_PICTURE)+"')),"+cValToChar(SX3->X3_TAMANHO)+"),"
	Else
		cLine += "aLstCols[oList:nAt," + AllTrim(Str((nConta+1))) + "],"
	EndIf
Next nConta
cLine := SubStr(cLine, 0, Len(cLine)-1) + "}}"

RestArea(aAreaSX3)
RestArea(aAreaADY)
RestArea(aArea)

Return(.T.)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600Click

Verifica se seleciona ou nao a revisao da oportunidade de venda.

@sample  Ft600Click

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------

Function Ft600Click(aRevisoes,nLinha)

Local nRevisoes := 0

If aRevisoes[nLinha,1]
	aRevisoes[nLinha,1]:=.F.
Else
	aEval(aRevisoes,{|x| If(x[1],nRevisoes++,)})
	If nRevisoes < 2
		aRevisoes[nLinha,1]:=.T.
	EndIf
EndIf

Return Nil

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600Compara

Compara as revisoes da Proposta de venda em forma de array.

@sample  Ft600Compara

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600Compara(aOrigem,aDestino)

Local aArea    	:= GetArea()
Local aOpVComp 	:= {}
Local nItem    	:= 0
Local nPos     	:= 0
Local nTamChave 	:= Len(xFilial("ADY"))+TamSX3("ADY_PROPOS")[1]

//Realiza a comparacao de todos os itens das revisoes da Proposta
//e informa se existem modificacoes ou nao.

//Analisa a estrutura da revisao base.
For nItem:= 1 To Len(aOrigem)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o item da Proposta comercial a ser comparada.   ³ 
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos:= Ascan(aDestino,{|x| x[4] == aOrigem[nItem,4]})
	If (nPos > 0)
		If Ft600Check(aOrigem[nItem,1],aDestino[nPos,1],aOrigem[nItem,2],aDestino[nPos,2])
			Aadd(aOpVComp,{aDestino[nPos,1],aDestino[nPos,2],aDestino[nPos,3],;
							aDestino[nPos,4],aDestino[nPos,5],aDestino[nPos,6],aDestino[nPos,7],aDestino[nPos,8]})
		Else
			Aadd(aOpVComp,{aDestino[nPos,1],aDestino[nPos,2],Alltrim(aDestino[nPos,3]) + STR0080,; //" - Modificado"
							aDestino[nPos,4],aDestino[nPos,5],"M",aDestino[nPos,7],aDestino[nPos,8]})
		EndIf
	Else
		If SubStr(aOrigem[1][2],Len(XFilial("ADY"))+1,TamSX3("ADY_PROPOS")[1]) == SubStr(aDestino[1][2],Len(XFilial("ADY"))+1,TamSX3("ADY_PROPOS")[1])          
			Aadd(aOpVComp,{aOrigem[nItem,1],aOrigem[nItem,2],AllTrim(aOrigem[nItem,3]) + STR0081,; //" - Excluido"
							aOrigem[nItem,4],aOrigem[nItem,5],"E",aOrigem[nItem,7],aOrigem[nItem,8]})
		EndIf
	EndIf
Next nItem

//Analisa a existencia de novos itens na estrutura.
For nItem:= 1 To Len(aDestino)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe o item no projeto a ser comparado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPos:= Ascan(aOrigem,{|x| x[4] == aDestino[nItem,4]})
	If (nPos == 0)
		If SubStr(aOrigem[1][2],Len(XFilial("ADY"))+1,TamSX3("ADY_PROPOS")[1]) == SubStr(aDestino[1][2],Len(XFilial("ADY"))+1,TamSX3("ADY_PROPOS")[1])
			Aadd(aOpVComp,{aDestino[nItem,1],AllTrim(aDestino[nItem,2]),AllTrim(aDestino[nItem,3]) + STR0082,; //" - Incluido"
							aDestino[nItem,4],aDestino[nItem,5],"I",aDestino[nItem,7],aDestino[nItem,8]})
		Else
			If Len(aOrigem) >= nItem
				nPos:= Ascan(aDestino,{|x| x[9] == aOrigem[nItem,9]})
			Else
				nPos := 0
			EndIf	
			If (nPos > 0)
				If Ft600Check(aOrigem[nItem,1],aDestino[nPos,1],aOrigem[nItem,2],aDestino[nPos,2],.T.)
					Aadd(aOpVComp,{aDestino[nPos,1],aDestino[nPos,2],aDestino[nPos,3],;
							aDestino[nPos,4],aDestino[nPos,5],aDestino[nPos,6],aDestino[nPos,7],aDestino[nPos,8]})
				Else
					Aadd(aOpVComp,{aDestino[nPos,1],aDestino[nPos,2],Alltrim(aDestino[nPos,3]) + STR0080,; //" - Modificado"
							aDestino[nPos,4],aDestino[nPos,5],"M",aDestino[nPos,7],aDestino[nPos,8]})
				EndIf
			Else
				Aadd(aOpVComp,{aDestino[nItem,1],AllTrim(aDestino[nItem,2]),AllTrim(aDestino[nItem,3]),; //" - Incluido"
							aDestino[nItem,4],aDestino[nItem,5],"I",aDestino[nItem,7],aDestino[nItem,8]})		
			EndIf
		EndIf						
	EndIf
Next nItem

RestArea(aArea)

Return(aOpVComp)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600Check

Verifica os dados das revisoes da Proposta de venda.

@sample  Ft600Check

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------

Static Function Ft600Check(cAliasOrig,cAliasDest,cOrigem,cDestino,lPropos)

Local lRet  	:= .T.
Local aStrut	:= {}
Local aDados	:= {}
Local nCampo	:= 0
Local cCampo	:= ""
Local cPrefx	:= ""

Default lPropos	:= .F.

//Analisa cada item das versoes do projeto para identificar as alteracoes.
DbSelectArea(cAliasOrig)
If cAliasOrig == "ADZ"
	DbsetOrder(3)
Else
	DbSetOrder(1)
EndIf
If DbSeek(cOrigem,.T.)
	aStrut:= &(cAliasOrig + "->(dbStruct())")
	aDados:= Array(1,Len(aStrut))

	aEval(aStrut,{|cValue,nIndex| aDados[1,nIndex]:= {aStrut[nIndex,1],FieldGet(FieldPos(aStrut[nIndex,1]))}})
	
	DbSelectArea(cAliasDest)
	If cAliasDest == "ADZ"
		DbsetOrder(3)
	Else
		DbSetOrder(1)
	EndIf
	
	If DbSeek(cDestino,.T.)
		cPrefx := PrefixoCpo(cAliasDest)	
		For	nCampo:= 1 To Len(aDados[1])
			cCampo := cPrefx + SUBSTRING(aDados[1,nCampo,1],AT("_",aDados[1,nCampo,1]),Len(aDados[1,nCampo,1]))
			If !("REVISA" $ aDados[1,nCampo,1]) .AND. !("PREVIS" $ aDados[1,nCampo,1]) .AND. !("HISTOR" $ aDados[1,nCampo,1]) .AND. (aDados[1,nCampo,2] <> (cAliasDest)->&(cCampo)  )
				If lPropos .And. !((cCampo) == "ADZ_ITEMOR" .Or. (cCampo) == "ADZ_ORCAME" .Or. (cCampo) == "ADZ_PROPOS" .Or. (cCampo) == "ADZ_ITEM" .Or. (cCampo) == "ADZ_REVISA") 
					lRet:= .F.
					Exit
				ElseIf !lPropos
					lRet:= .F.
					Exit
				EndIf	
			EndIf
		Next
	EndIf
EndIf

Return(lRet)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600MontaTree

Cria o tree a partir do array.

@sample  Ft600MontaTree

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600MontaTree(oTree,aTree)

Local nItem := 0
Local cRes  := ""
Local cTipo := ""

//Monta um tree a partir do array com a estrutura informados.
ProcRegua(Len(aTree))

oTree:Reset()
oTree:BeginUpdate()	

For nItem:= 1 To Len(aTree)
	cTipo:= aTree[nItem,6]

	Do Case
		//Verifica os bitmaps da Proposta Comercial.
		Case (aTree[nItem,1] $ "AGPADY")
			If (cTipo == "N")
				cRes:= "BPMSEDT4"
			Else
				cRes:= "BPMSEDT1"
			EndIf
			
		//Verifica os bitmaps do Produto.
    	Case (aTree[nItem,8] == "1")
			If (cTipo == "N")
				cRes:= "PMSTASK4"
			ElseIf (cTipo == "I")
				cRes:= "BMPINCLUIR"
			ElseIf (cTipo == "E")
				cRes:= "EXCLUIR"
			ElseIf (cTipo == "P")
				cRes:= "BPMSTSK4A_MDI"
			Else
				cRes:= "NOTE"
			EndIf
			
		//Verifica os bitmaps do Acessorio.
    	Case (aTree[nItem,8] == "2")
			If (cTipo == "N")
				cRes:= "PMSTASK2"
			ElseIf (cTipo == "I")
				cRes:= "SDUSETDEL"
			ElseIf (cTipo == "E")
				cRes:= "SDUDRPTBL"
			ElseIf (cTipo == "P")
				cRes:= "BPMSTSK2A_MDI"
			Else
				cRes:= "S4WB005N"
			EndIf
    End Case
    
	oTree:TreeSeek(aTree[nItem,5])
	If nItem == 1
		oTree:AddItem(aTree[nItem,3]+Space(100),aTree[nItem,4],cRes,cRes,,,2)
	Else 
		oTree:AddItem(aTree[nItem,3],aTree[nItem,4],cRes,cRes,,,2)
	EndIf	
	IncProc()

Next nItem

DBENDTREE oTree
oTree:TreeSeek(aTree[1,4])
oTree:EndUpdate()
oTree:Refresh()

Return(.T.)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600VisDet

	Visualiza Oportunidade de Venda comparada.

@sample  Ft600VisDet

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------

Function Ft600VisDet(oTree,aTree)

Local cCargo:= oTree:GetCargo()
Local aArea := {}
Local nPos  := Ascan(aTree,{|x| x[4] == cCargo})
Local cAlias:= aTree[nPos,1]
Local cSeek := aTree[nPos,2]

If !Empty(cSeek)
	aArea := GetArea()
	DbSelectArea(cAlias)

	If cAlias == "ADZ"
		(cAlias)->(DbsetOrder(3))
	Else
		(cAlias)->(DbSetOrder(1))
	
	EndIf

	If (cAlias)->(DbSeek(cSeek))
		If cAlias == "AGP"
			FwExecView(STR0023, "VIEWDEF.FATA600C", MODEL_OPERATION_VIEW) //"Visualizar"
		Else
			FwExecView(STR0023, "VIEWDEF.FATA600", MODEL_OPERATION_VIEW) //"Visualizar"
		
		EndIf
	EndIf

	RestArea(aArea)
	aSize( aArea, 0 )

EndIf

Return(.T.)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600Item

Funcao que exibe os dados a serem comparados.

@sample  Ft600Item

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600Item(	oTree,	oTree2,	aOrigem,	aOpVComp,;
							aCmp1,	aCmp2)
Local aArea    := GetArea()       
Local aDados   := {}
Local aStrut   := {}
Local nPosComp := 0
Local nPosOrig := 0
Local cAlias   := ""
Local cSeekComp:= ""
Local cSeekOrig:= ""
Local cRevisa1	:= ""
Local cRevisa2	:= ""
Local bCampo1  := {|cCampo|(aCmp1[1])->(FieldGet((aCmp1[1])->(FieldPos(aCmp1[1]+"_"+cCampo))))}
Local bCampo2  := {|cCampo|(aCmp2[1])->(FieldGet((aCmp2[1])->(FieldPos(aCmp2[1]+"_"+cCampo))))}

Local cPosOrig	:= ""

DbSelectArea(aCmp1[1])
dbGoTo(aCmp1[2])
cRevisa1	:= Eval(bCampo1,"PREVIS")

DbSelectArea(aCmp2[1])
dbGoTo(aCmp2[2])
cRevisa2	:= Eval(bCampo2,"PREVIS")

Aadd(aDados,{"",{STR0079 +cRevisa1,CLR_BLACK},{STR0079+cRevisa2,CLR_BLACK},"_PREVIS"}) //"Revisão "

//Verifica as informacoes do item que se deseja comparar.
nPosComp := Ascan(aOpVComp,{|x| x[4] == oTree2:GetCargo()})
If (nPosComp > 0)
	cAlias   := aOpVComp[nPosComp,1]
	cSeekComp:= aOpVComp[nPosComp,2]
	oTree:TreeSeek(aOpVComp[nPosComp,4])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona e armazena os dados do item a ser comparado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias)
	If cAlias == "ADZ"
		DbsetOrder(3)
	Else
		DbSetOrder(1)
	EndIf	
	If DbSeek(cSeekComp)
		aStrut:= Ft600Strut(cAlias)
	
		aEval(aStrut,{|cValue,nIndex| Aadd(aDados,{ aStrut[nIndex,1],;
													{"",CLR_BLACK}	 ,;
													{If(aOpVComp[nPosComp,6] <> "E",If(Empty(aStrut[nIndex,3]).AND. aStrut[nIndex][8]=="C",FieldGet(FieldPos(aStrut[nIndex,2])),Transform(FieldGet(FieldPos(aStrut[nIndex,2])),aStrut[nIndex,3])),;
													""),;
													CLR_BLACK},;
													SubStr(aStrut[nIndex][2],at("_",astrut[nIndex][2]),Len(aStrut[nIndex][2]))})})
	EndIf
EndIf

//Verifica os dados dos itens a serem comparados.
nPosOrig:= Ascan(aOrigem,{|x| x[4] == oTree2:GetCargo()})
If (nPosOrig > 0)
	cAlias   := aOrigem[nPosOrig,1]
	cSeekOrig:= aOrigem[nPosOrig,2]
	oTree2:TreeSeek(aOrigem[nPosOrig,4])

	//Posiciona e armazena os dados do item comparado.
	DbSelectArea(cAlias)
	If cAlias == "ADZ"
		DbsetOrder(3)
	Else
		DbSetOrder(1)
	EndIf
	If DbSeek(cSeekOrig)	
		aStrut:= Ft600Strut(cAlias)	
		Ft600MtDad(aStrut,@aDados,cAlias)
	EndIf
ElseIf nPosComp == 1
	cAlias   := aOrigem[nPosComp,1]
	cSeekOrig:= aOrigem[nPosComp,2]
	oTree2:TreeSeek(aOrigem[nPosComp,4])	
	
	//Posiciona e armazena os dados do item comparado.
	DbSelectArea(cAlias)
	If cAlias == "ADZ"
		DbsetOrder(3)
	Else
		DbSetOrder(1)
	EndIf
	
	If DbSeek(cSeekOrig)	
		aStrut:= Ft600Strut(cAlias)	
		Ft600MtDad(aStrut,@aDados,cAlias)
	EndIf
		
ElseIf nPosComp > 1 .And. SubStr(oTree:GetCargo(),Len(aCmp1[1])+Len(xFilial(aCmp1[1]))+1,TamSX3("ADY_PROPOS")[1]) <> SubStr(oTree2:GetCargo(),Len(aCmp1[1])+Len(xFilial(aCmp1[1]))+1,TamSX3("ADY_PROPOS")[1])
	cPosOrig:= SubStr(oTree2:GetCargo(),Len(aCmp1[1])+Len(xFilial(aCmp1[1]))+1 + TamSX3("ADY_PROPOS")[1],3)
	If cPosOrig > "0"
		cAlias   := SubStr(oTree2:GetCargo(),1,Len(aCmp1[1]))
		cSeekOrig:= aOrigem[1][2] + cPosOrig
		oTree2:TreeSeek(cAlias + SubStr(aOrigem[1][2],1,Len(xFilial(aCmp1[1])) + TamSX3("ADY_PROPOS")[1]) + cPosOrig)
	
		//Posiciona e armazena os dados do item comparado.
		DbSelectArea(cAlias)
		If cAlias == "ADZ"
			DbsetOrder(3)
		Else
			DbSetOrder(1)
		EndIf
		If DbSeek(cSeekOrig)	
			aStrut:= Ft600Strut(cAlias)	
			Ft600MtDad(aStrut,@aDados,cAlias)
		EndIf
	Else
		aEval(aStrut,{|cValue,nIndex| (aDados[nIndex+1,2,2]:= aDados[nIndex+1,3,2]:=If(aDados[nIndex+1,2,1] == aDados[nIndex+1,3,1],CLR_BLACK,CLR_HRED)) })
	EndIf	
Else
	aEval(aStrut,{|cValue,nIndex| (aDados[nIndex+1,2,2]:= aDados[nIndex+1,3,2]:=If(aDados[nIndex+1,2,1] == aDados[nIndex+1,3,1],CLR_BLACK,CLR_HRED)) })
EndIf

PmsDispBox(aDados,3,"",{40,120,120},,3,,RGB(250,250,250))

Return(.T.)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600Strut

Funcao que retorna a estrutura do alias selecionado.

@sample  Ft600Strut

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600Strut(cAlias)

Local aArea:= GetArea()
Local aRet := {}                  

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek(cAlias)
While !EOF() .AND. (X3_ARQUIVO == cAlias)
	If X3Uso(X3_USADO) .AND. cNivel >= X3_NIVEL .AND. (!TRIM(SX3->X3_CAMPO) $ "_FILIAL") .AND.;
		 (X3_CONTEXT <> "V") .AND. (X3_TIPO <> "M")
		AADD(aRet,{	TRIM(X3TITULO()),;
						X3_CAMPO,;
						X3_PICTURE,;
						X3_TAMANHO,;
						X3_DECIMAL,;
						X3_VALID,;
						X3_USADO,;
						X3_TIPO,;
						X3_ARQUIVO,;
						X3_CONTEXT 	} )
	EndIf
	dbSkip()
End

RestArea(aArea)

Return(aRet)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600MtDad

Preenche os dados da tabela de origem na estrutura de comparação.

@sample  Ft600MtDad

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------

Static Function Ft600MtDad(aStrut,aDados,cAlias)

Local nLin	:= 0
Local cPref	:= PrefixoCpo(cAlias)
Local cCampo:= ""
Local nCpo	:= 0

For nLin := 2 to Len(aDados)
	
	cCampo	:= AllTrim(cPref + aDados[nLin,4])
	nCpo	:= aScan(aStrut,{|x| AllTrim(x[2]) == cCampo })
	
	If nCpo > 0
		If Empty(aStrut[nCpo,3]) .AND. aStrut[nCpo][8]=="C"
			aDados[nLin,2,1]:= FieldGet(FieldPos(aStrut[nCpo,2]))
		Else
			aDados[nLin,2,1]:= Transform(FieldGet(FieldPos(aStrut[nCpo,2])), aStrut[nCpo,3] )
		EndIf
		
		If	(ValType(aDados[nLin,2,1]) == "C" .AND. AllTrim(aDados[nLin,2,1]) == AllTrim(aDados[nLin,3,1]) ) .OR.;
			(aDados[nLin,2,1] == aDados[nLin,3,1])
			
			aDados[nLin,2,2]:= CLR_BLACK
			aDados[nLin,3,2]:= CLR_BLACK
			
		Else
		
			aDados[nLin,2,2]:= CLR_HRED
			aDados[nLin,3,2]:= CLR_HRED
		
		EndIf
	EndIf
Next nLin

Return Nil

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600CtrMenu

Funcao que controla as propriedades do Menu PopUp.

@sample  Ft600CtrMenu

@author  Serviços/CRM
@since   29/04/2014
@version P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600CtrMenu(nTree,oMenu,oTree)

Local cAlias	:= SubStr(oTree:GetCargo(),1,3)

If (cAlias $ "ADYAGP")
	oMenu:aItems[1]:Enable()
	If (nTree == 2)
		oMenu:aItems[2]:Enable()
	EndIf
Else
	oMenu:aItems[1]:Disable()
	If (nTree == 2)
		oMenu:aItems[2]:Enable()
	EndIf
EndIf

Return(.T.)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600LdPROD
Prepara array de produtos para load no beneficio

@sample     A600LdPROD( oModel )

@param             oModel             Modelo de dados.

@author     Serviços/CRM
@since       01/08/2013
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function A600LdPROD( oModel )   

Local aRet                := {}
Local oMdlProd           := oModel:GetModel('ADZPRODUTO')
Local nI                  := 0

For nI := 1 to oMdlProd:Length()
       oMdlProd:GoLine(nI)
       
       If ( !oMdlProd:IsDeleted() )
             AAdd( aRet, { PadR( FwFldGet('ADY_PROPOS'), 15 ), '1', FwFldGet('ADY_PREVIS'), oMdlProd:GetValue('ADZ_PRODUT'), oMdlProd:GetValue('ADZ_DESCRI'), oMdlProd:GetValue('ADZ_ITEM') } )
       EndIf
Next nI

Return (aRet)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} Ft600IncItem
Prepara array de itens para load no beneficio

@sample     A600LdPROD( oModel )

@param             oModel             Modelo de dados.

@author     Serviços/CRM
@since       01/08/2013
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function Ft600IncItem( oMdl, cCampo )

Local cRet          := '01'
Local nUltLinha     := oMdl:Length()
Local cTemp         := oMdl:GetValue(cCampo,nUltLinha)

If !Empty(cTemp)
	cRet := Soma1(cTemp)
EndIf

Return cRet

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600ECM
Cria um processo de aprovacao de proposta no ECM

@sample     A600ECM()

@author     Serviços/CRM
@since       31/01/2011
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Static Function A600ECM(cProposta)

Local aArea		:= GetArea()
Local aAreaADY 	:= ADY->(GetArea())  //Guarda a area atual
Local aRet 	   	:= {} 	//Array com retorno da funcao BIStartTask.
Local cECMUser          //Usuario com acesso ao ECM
Local cECMPsw           //Senha de acesso ao ECM
Local cCodInt   		//Codigo inteligente do vendedor.
Local aVendSup          //Retorna array vendedores superior
Local aUsrSup 	:= {}   //Usuarios dos vendedores superior
Local cXML 		:= '' 	//Retorna XML com os dados da proposta.
Local nPos 		:= 0    //Posicao do array utilizado no tratamento de erro.
Local nX   		:= 0    //Incremento utilizado no laco For.
Local cId        := ''
Local lErro    := .F.
Local aCardData
Local lFluig := SuperGetMv("MV_CRMWFFG",,.T.)
Local aUser
Local cEmail
Local cUserId

DbSelectArea("ADY")
DbSetOrder(1)

If DbSeek(xFilial("ADY")+cProposta)

	If nModulo != 73
		cCodInt := POSICIONE("SA3",1,xFilial("SA3")+ADY->ADY_VEND,"A3_NVLSTR")		//Codigo inteligente do vendedor.
	Else
		cCodInt := POSICIONE("AO3",2,xFilial("AO3")+ADY->ADY_VEND,"AO3_IDESTN")		//Codigo inteligente do vendedor.
	EndIf
	aVendSup := Ft520Sup(cCodInt)  												//Retorna array vendedores superior

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta array com usuarios dos vendedores superior ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	For nX := 1 to Len(aVendSup)
		If Len(aVendSup[nX][2]) > 2 .AND. !Empty(aVendSup[nX][3])
			
			If lFluig
				// ID do usuario no Fluig
				cUserId := FWWFColleagueId(AllTrim(aVendSup[nX][3]))

				If !Empty(cUserId)
					Aadd(aUsrSup, cUserId) // ID do usuario no Fluig
				EndIf
			
			Else
				aAdd(aUsrSup,AllTrim(aVendSup[nX][3]))
			EndIf
		EndIf
	Next nX


	If lFluig
		If Len(aUsrSup) > 0
			If !Empty(SA3->A3_CODUSR)
				// ID do usuario no Fluig
				cUserId := FWWFColleagueId(AllTrim(SA3->A3_CODUSR))
			EndIf

			aCardData := A600CardData(ADY->ADY_PROPOS)
			
			cId := AllTrim(Str(FWECMStartProcess(SuperGetMv("MV_FATPROC",,"FATA600"), /*nNextTask*/, STR0121, aCardData, /*aAttach*/, cUserId, aUsrSup, .T.))) // Proposta bloqueada.
			
			If FWWFIsError()
				lErro := .T.
				msgStop(STR0120+ FWWFGetError()[2])
			ElseIf cId <> ""
				MsgInfo(I18n( STR0304, { cId } ),"Fluig") //"Processo Proposta Comercial(#1) iniciado com sucesso."
			EndIf
		Else
			MsgStop( STR0290 ) // "O superior não possui usuário no Fluig, a solicitação não pode ser iniciada"
		EndIf
		
	ElseIf Len(aUsrSup) > 0
		cECMUser  := SuperGetMv("MV_ECMUSER",,"adm")                                  //Usuario com acesso ao ECM
		cECMPsw   := SuperGetMv("MV_ECMPSW",,"adm")                                  //Senha de acesso ao ECM
		cXML := A600PXML(ADY->ADY_PROPOS)
		aRet := BIStartTask("FATA600",ADY->ADY_PROPOS+ADY->ADY_PREVIS,"FATA600",STR0121,cXML,{},.T.,0,aUsrSup,cECMUser,"MD5:" + md5(cECMPsw))  //Proposta bloqueada.
		
		nPos := aScan( aRet, { |x| x[1] == "ERROR" } )
		if nPos > 0
			lErro := .T.
			msgStop(STR0120+ aRet[nPos][2] )
		else
			cId := aRet[2][2]
		endif
	EndIf


	If Len(aVendSup) > 0 .AND. !lErro
		
		DbSelectArea("AGY")
		DbSetOrder(1)
		
		For nX := 1 To Len(aVendSup)
			RecLock("AGY",.T.)
			AGY->AGY_FILIAL	:= xFilial("AGY")
			AGY->AGY_IDECM 	:= cId
			AGY->AGY_PROPOS := ADY->ADY_PROPOS
			AGY->AGY_REVPRO := ADY->ADY_PREVIS
			AGY->AGY_CODUSR	:= aVendSup[nX][3]
			AGY->AGY_USER	:= AllTrim(UsrRetName(aVendSup[nX][3]))
			MsUnLock()
		Next nX
		
	EndIf
EndIf

RestArea(aAreaADY) //Restaura a area
RestArea(aArea)

Return(.T.)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600ATProp
Atualiza o status da proposta

@sample     A600ATProp()

@author     Serviços/CRM
@since       31/01/2011
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function A600ATProp(cProposta,cParams,cIdECM)

Local aAreaADY := ADY->(GetArea())  //Guarda a area atual
Local cStatus  := Substr(cParams,Len(cParams),1)  //Retorna o status de aprovacao da proposta.
Local cUsuario := Substr(cParams,1,At("|",cParams)-1)
 
If cStatus == "S"
	
	DbSelectArea("ADY")
	DbSetOrder(1)
	     
	If DbSeek(xFilial("ADY")+cProposta)
		
		If 	ADY->ADY_STATUS == "F"
			RecLock("ADY",.F.)
			ADY->ADY_STATUS := "A"
			MsUnlock()
		EndIf 
		
	EndIf
	
	DbSelectArea("AGY")
	DbSetOrder(1)
	
	If AGY->(DbSeek(xFilial("AGY")+PADR(cIdECM,AGY->(TAMSX3("AGY_IDECM")[1]))+PADR(AllTrim(UsrRetName(cUsuario)),AGY->(TAMSX3("AGY_CODUSR")[1]))))
		
		If Empty(AGY->AGY_STATUS) .AND. Empty(AGY->AGY_TPAPV)
			RecLock("AGY",.F.)
			AGY->AGY_STATUS := cStatus
			AGY->AGY_TPAPV  := "U"
			AGY->AGY_DTFIM  := DDATABASE
			MsUnLock()
			
			StartJob("A600ATECM",GetEnvServer(),.F.,cEmpAnt,cFilAnt,cProposta,cIdECM,cStatus,.T.)
			
		EndIf
	EndIf
	
ElseIf cStatus == "N"
	
	DbSelectArea("AGY")
	DbSetOrder(1)
	
	If AGY->(DbSeek(xFilial("AGY")+PADR(cIdECM,AGY->(TAMSX3("AGY_IDECM")[1]))+PADR(AllTrim(UsrRetName(cUsuario)),AGY->(TAMSX3("AGY_CODUSR")[1]))))
		
		If Empty(AGY->AGY_STATUS) .AND. Empty(AGY->AGY_TPAPV)
			RecLock("AGY",.F.)
			AGY->AGY_STATUS := cStatus
			AGY->AGY_TPAPV  := "U"
			AGY->AGY_DTFIM  := DDATABASE
			MsUnLock()
			
			StartJob("A600ATECM",GetEnvServer(),.F.,cEmpAnt,cFilAnt,cProposta,cIdECM,cStatus,.T.)
			
		EndIf
	EndIf
EndIf

RestArea(aAreaADY) //Restaura a area

Return(.T.)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600PXML
Cria XML com os dados da proposta

@sample     A600PXML()

@author     Serviços/CRM
@since       31/01/2011
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function A600PXML(cProposta)

Local aAreaADY  := ADY->(GetArea())						   						//Guarda a area atual
Local aAreaACA  := ACA->(GetArea())						   						//Guarda a area atual
Local aAreaAD1  := AD1->(GetArea())                           						//Guarda a area atual
Local aAreaADZ  := ADZ->(GetArea()) 						   						//Guarda a area atual
Local cSimb 	:= Alltrim(SuperGetMv("MV_SIMB1"))+Space(1)   						//Moeda padrao
Local cCodRepr  := ""															    //Codigo do grupo representante
Local cNomVend  := ""															    //Nome do vendedor
Local cEntidad  := ""
Local cNome 	:= ""
Local cXml 		:= ""  										   						//Armazena XML com os dados da proposta
Local cSimbVar  := ""               												//Moeda variavel
Local cDscOp    := ""               						 					    //Descricao da oportunidade
Local cDescRep  := ""                                        					    //Descricao do representante
Local dDtCad    := ""              							   						//Data de cadastro da oportunidade
Local nTotProp 	:= 0                 						 						//Valor total da proposta
Local nPMxDesc  := 0 			     						   						//Percentual maximo de desconto.
Local nVMxDesc  := 0 		         						   						//Valor maximo de desconto.
Local nPMxAcr   := 0 				 						   						//Percentual maximo para acrescimo.
Local nVMxAcr   := 0 		        						  						//Valor maximo para acrescimo.

DbSelectArea("ADY")
DbSetOrder(1)

If DbSeek(xFilial("ADY")+cProposta)
	
	cCodRepr  := POSICIONE("SA3",1,xFilial("SA3")+ADY->ADY_VEND,"A3_GRPREP")    //Codigo do grupo representante
	cNomVend  := POSICIONE("SA3",1,xFilial("SA3")+ADY->ADY_VEND,"A3_NOME")      //Nome do vendedor
	
	DbSelectArea("AD1")
	DbSetOrder(1)
	
	If DbSeek(xFilial("AD1")+ADY->ADY_OPORTU)
		cDscOp   := Alltrim(AD1->AD1_DESCRI)
		dDtCad	 := AD1->AD1_DATA
	EndIf
	
	DbSelectArea("ACA")
	DbSetOrder(1)
	
	If DbSeek(xFilial("ACA")+cCodRepr)
		
		cDescRep := Alltrim(ACA->ACA_DESCRI)
		nPMxAcr  := ACA->ACA_PACRMX
		nVMxAcr  := ACA->ACA_VACRMX
		nPMxDesc := ACA->ACA_PDSCMX
		nVMxDesc := ACA->ACA_VDSCMX
		
	EndIf
	
	If ADY->ADY_ENTIDA == "1"
		cEntidad := Upper(STR0122) //"Cliente"
		cNome := POSICIONE("SA1",1,xFilial("SA1")+ADY->ADY_CODIGO+ADY->ADY_LOJA,"A1_NOME")
	Else
		cEntidad := Upper(STR0123)   //"Prospect"
		cNome := POSICIONE("SUS",1,xFilial("SSU")+ADY->ADY_CODIGO+ADY->ADY_LOJA,"US_NOME")
	EndIf
	
	cXml += '<?xml version="1.0" encoding="ISO-8859-1"?>'
	cXml += '<?xml-stylesheet type="text/xsl" href="proposta.xsl"?>'
	cXml += '<FATA600>'
	cXml += '<ADY_PROPOS>'
	cXml += '<value>'+ADY->ADY_PROPOS+'</value>'
	cXml += '</ADY_PROPOS>'
	cXml += '<ADY_OPORTU>'
	cXml += '<value>'+ADY->ADY_OPORTU+'</value>'
	cXml += '</ADY_OPORTU>'
	cXml += '<AD1_DESCRI>'
	cXml += '<value>'+AllTrim(cDscOp)+'</value>'
	cXml += '</AD1_DESCRI>'
	cXml += '<ADY_ENTIDA>'
	cXml += '<value>'+cEntidad+'</value>'
	cXml += '</ADY_ENTIDA>'
	cXml += '<ADY_CODIGO>'
	cXml += '<value>'+AllTrim(cNome)+'</value>'
	cXml += '</ADY_CODIGO>'
	cXml += '<A3_COD>'
	cXml += '<value>'+AllTrim(ADY->ADY_VEND)+'</value>'
	cXml += '</A3_COD>'
	cXml += '<A3_NOME>'
	cXml += '<value>'+AllTrim(cNomVend)+'</value>'
	cXml += '</A3_NOME>'
	cXml += '<AD1_DATA>'
	cXml += '<value>'+DToc(dDtCad)+'</value>'
	cXml += '</AD1_DATA>'
	cXml += '<ACA_GRPREP>'
	cXml += '<value>'+cCodRepr+'</value>'
	cXml += '</ACA_GRPREP>'
	cXml += '<ACA_DESCRI>'
	cXml += '<value>'+Alltrim(cDescRep)+'</value>'
	cXml += '</ACA_DESCRI>'
	cXml += '<ACA_PACRMX>'
	cXml += '<value>'+Alltrim(cValToChar(nPMxAcr))+" %"+'</value>'
	cXml += '</ACA_PACRMX>'
	cXml += '<ACA_VACRMX>'
	cXml += '<value>'+cSimb+Alltrim(cValToChar(Transform(nVMxAcr,"@E 999,999,999.99")))+'</value>'
	cXml += '</ACA_VACRMX>'
	cXml += '<ACA_PDSCMX>'
	cXml += '<value>'+Alltrim(cValToChar(nPMxDesc))+" %"+'</value>'
	cXml += '</ACA_PDSCMX>'
	cXml += '<ACA_VDSCMX>'
	cXml += '<value>'+cSimb+Alltrim(cValToChar(Transform(nVMxDesc,"@E 999,999,999.99")))+'</value>'
	cXml += '</ACA_VDSCMX>'
	cXml += '<STATUS>'
	cXml += '<value>'+Upper(STR0128)+'</value>' //Em aprovacao
	cXml += '</STATUS>'
	
	cXml += '<itens>'
	
	DbSelectArea("ADZ")
	DbSetOrder(3)
	
	If DbSeek(xFilial("ADZ")+ADY->ADY_PROPOS+ADY->ADY_PREVIS)
		
		While ADZ->(!EOF()) .AND. ADZ->ADZ_FILIAL == xFilial("ADZ") .AND.  ADZ->ADZ_PROPOS == ADY->ADY_PROPOS .AND. ADZ->ADZ_REVISA == ADY->ADY_PREVIS
			
			cSimbVar := Alltrim(SuperGetMv("MV_SIMB"+ADZ->ADZ_MOEDA))+Space(1) // Moeda selecionada pelo usuario
			
			cXml += '<item>'
			cXml += '<ADZ_ITEM>'
			cXml += '<value>'+ADZ->ADZ_ITEM+'</value>'
			cXml += '</ADZ_ITEM>'
			cXml += '<ADZ_PRODUT>'
			cXml += '<value>'+AllTrim(ADZ->ADZ_PRODUT)+'</value>'
			cXml += '</ADZ_PRODUT>'
			cXml += '<ADZ_DESCRI>'
			cXml += '<value>'+AllTrim(ADZ->ADZ_DESCRI)+'</value>'
			cXml += '</ADZ_DESCRI>'
			cXml += '<ADZ_UM>'
			cXml += '<value>'+ADZ->ADZ_UM+'</value>'
			cXml += '</ADZ_UM>'
			cXml += '<ADZ_CONDPG>'
			cXml += '<value>'+AllTrim(POSICIONE("SE4",1,xFilial("SE4")+ADZ->ADZ_CONDPG,"E4_DESCRI"))+'</value>'
			cXml += '</ADZ_CONDPG>'
			cXml += '<ADZ_QTDVEN>'
			cXml += '<value>'+cValToChar(ADZ->ADZ_QTDVEN)+'</value>'
			cXml += '</ADZ_QTDVEN>'
			cXml += '<ADZ_PRCVEN>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_PRCVEN,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_PRCVEN>'
			cXml += '<ADZ_PRCTAB>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_PRCTAB,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_PRCTAB>'
			cXml += '<ADZ_DESCON>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_DESCON,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_DESCON>'
			cXml += '<ADZ_VALDES>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_VALDES,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_VALDES>'
			cXml += '<ADZ_TOTAL>'
			cXml += '<value>'+cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_TOTAL,"@E 999,999,999.99")))+'</value>'
			cXml += '</ADZ_TOTAL>'
			cXml += '</item>'
			
			nTotProp += ADZ->ADZ_TOTAL
			
			ADZ->(DbSkip())
			
		End
	EndIf
	
	cXml += '</itens>'
	cXml += '<ADZ_NTOTP>'
	cXml += '<value>'+Alltrim(SuperGetMv("MV_SIMB1"))+Space(1)+AllTrim(cValToChar(Transform(nTotProp,"@E 999,999,999.99")))+'</value>'
	cXml += '</ADZ_NTOTP>'
	cXml += '</FATA600>'
	
EndIf

RestArea(aAreaADY) //Restaura area
RestArea(aAreaACA) //Restaura area
RestArea(aAreaAD1) //Restaura area
RestArea(aAreaADZ) //Restaura area

Return(cXML)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600CardData
Cria vetor com os dados da proposta

@sample     A600CardData()

@author     Serviços/CRM
@since       31/01/2011
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Static Function A600CardData(cProposta)

Local aAreaADY  := ADY->(GetArea())						   						//Guarda a area atual
Local aAreaACA  := ACA->(GetArea())						   						//Guarda a area atual
Local aAreaAD1  := AD1->(GetArea())                           						//Guarda a area atual
Local aAreaADZ  := ADZ->(GetArea()) 						   						//Guarda a area atual
Local cSimb 	:= Alltrim(SuperGetMv("MV_SIMB1"))+Space(1)   						//Moeda padrao
Local cCodRepr  := ""															    //Codigo do grupo representante
Local cNomVend  := ""															    //Nome do vendedor
Local cEntidad  := ""
Local cNome 	:= ""
//Local cXml 		:= ""  										   						//Armazena XML com os dados da proposta
Local cSimbVar  := ""               												//Moeda variavel
Local cDscOp    := ""               						 					    //Descricao da oportunidade
Local cDescRep  := ""                                        					    //Descricao do representante
Local dDtCad    := Ctod("")              							   						//Data de cadastro da oportunidade
Local nTotProp 	:= 0                 						 						//Valor total da proposta
Local nPMxDesc  := 0 			     						   						//Percentual maximo de desconto.
Local nVMxDesc  := 0 		         						   						//Valor maximo de desconto.
Local nPMxAcr   := 0 				 						   						//Percentual maximo para acrescimo.
Local nVMxAcr   := 0 		        						  						//Valor maximo para acrescimo.
Local oView
Local oModelADY
Local oModelACA
Local oModelADZ
Local lFirst := .T.
Local aCardData := {}

DbSelectArea("ADY")
DbSetOrder(1)

If DbSeek(xFilial("ADY")+cProposta)

	oView := FwLoadView('WFFATA600')
	oView:oModel:SetOperation(3)
	oView:oModel:Activate()
	
	oModelADY := oView:GetModel('ADYMASTER')
	oModelACA := oView:GetModel('ACAGRID')
	oModelADZ := oView:GetModel('ADZGRID')
	
	cCodRepr  := POSICIONE("SA3",1,xFilial("SA3")+ADY->ADY_VEND,"A3_GRPREP")    //Codigo do grupo representante
	cNomVend  := POSICIONE("SA3",1,xFilial("SA3")+ADY->ADY_VEND,"A3_NOME")      //Nome do vendedor
	
	
	DbSelectArea("AD1")
	DbSetOrder(1)
	
	If DbSeek(xFilial("AD1")+ADY->ADY_OPORTU)
		cDscOp   := Alltrim(AD1->AD1_DESCRI)
		dDtCad	 := AD1->AD1_DATA
	EndIf
	
	DbSelectArea("ACA")
	DbSetOrder(1)
	
	If DbSeek(xFilial("ACA")+cCodRepr)
		
		cDescRep := Alltrim(ACA->ACA_DESCRI)
		nPMxAcr  := ACA->ACA_PACRMX
		nVMxAcr  := ACA->ACA_VACRMX
		nPMxDesc := ACA->ACA_PDSCMX
		nVMxDesc := ACA->ACA_VDSCMX
		
	EndIf
	
	
	If ADY->ADY_ENTIDA == "1"
		cEntidad := Upper(STR0122) //"Cliente"
		cNome := POSICIONE("SA1",1,xFilial("SA1")+ADY->ADY_CODIGO+ADY->ADY_LOJA,"A1_NOME")
	Else
		cEntidad := Upper(STR0123)   //"Prospect"
		cNome := POSICIONE("SUS",1,xFilial("SSU")+ADY->ADY_CODIGO+ADY->ADY_LOJA,"US_NOME")
	EndIf
	
	
	oModelADY:SetValue('ADY_PROPOS', ADY->ADY_PROPOS)
	oModelADY:SetValue('ADY_OPORTU', ADY->ADY_OPORTU)
	oModelADY:SetValue('AD1_DESCRI', cDscOp)
	oModelADY:SetValue('ADY_ENTIDA', cEntidad)
	oModelADY:SetValue('A1_NOME', cNome)
	oModelADY:SetValue('ACA_GRPREP', cCodRepr)
	oModelADY:SetValue('ACA_DESCRI', cDescRep)
	oModelADY:SetValue('ADY_VEND', ADY->ADY_VEND)
	oModelADY:SetValue('A3_NOME', cNomVend)
	oModelADY:SetValue('AD1_DATA', dDtCad)
	
	//TODO: nao adicionou as 2 linhas
	
	oModelACA:SetValue('TYPE', STR0105) // "acréscimo"
	oModelACA:SetValue('PMAX', Alltrim(cValToChar(nPMxAcr))+" %")
	oModelACA:SetValue('VMAX', cSimb+Alltrim(cValToChar(Transform(nVMxAcr,"@E 999,999,999.99"))))
	
	oModelACA:AddLine()
	oModelACA:SetValue('TYPE', Capital(STR0112)) // "desconto"
	oModelACA:SetValue('PMAX', Alltrim(cValToChar(nPMxDesc))+" %")
	oModelACA:SetValue('VMAX', cSimb+Alltrim(cValToChar(Transform(nVMxDesc,"@E 999,999,999.99"))))
	
	DbSelectArea("ADZ")
	DbSetOrder(3)
	
	If DbSeek(xFilial("ADZ")+ADY->ADY_PROPOS+ADY->ADY_PREVIS)
		
		While ADZ->(!EOF()) .AND. ADZ->ADZ_FILIAL == xFilial("ADZ") .AND.  ADZ->ADZ_PROPOS == ADY->ADY_PROPOS .AND. ADZ->ADZ_REVISA == ADY->ADY_PREVIS
			
			cSimbVar := Alltrim(SuperGetMv("MV_SIMB"+ADZ->ADZ_MOEDA))+Space(1) // Moeda selecionada pelo usuario
			
			If lFirst
				lFirst := .F.
			Else
				oModelADZ:AddLine()
			EndIf
			
			oModelADZ:SetValue('ADZ_ITEM', ADZ->ADZ_ITEM) 
			oModelADZ:SetValue('ADZ_PRODUT', ADZ->ADZ_PRODUT)
			oModelADZ:SetValue('ADZ_DESCRI', ADZ->ADZ_DESCRI)
			oModelADZ:SetValue('ADZ_QTDVEN', ADZ->ADZ_QTDVEN)
			oModelADZ:SetValue('ADZ_PRCVEN', cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_PRCVEN,"@E 999,999,999.99"))))
			oModelADZ:SetValue('ADZ_PRCTAB', cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_PRCTAB,"@E 999,999,999.99"))))
			oModelADZ:SetValue('ADZ_TOTAL', cSimbVar+AllTrim(cValToChar(Transform(ADZ->ADZ_TOTAL,"@E 999,999,999.99"))))
			
			nTotProp += ADZ->ADZ_TOTAL
			
			ADZ->(DbSkip())
			
		End
	EndIf
	
	oModelADY:SetValue('ADZ_TOTAL', Alltrim(SuperGetMv("MV_SIMB1"))+Space(1)+AllTrim(cValToChar(Transform(nTotProp,"@E 999,999,999.99"))))
	
	aCardData := FWViewCardData(oView)
EndIf

RestArea(aAreaADY) //Restaura area
RestArea(aAreaACA) //Restaura area
RestArea(aAreaAD1) //Restaura area
RestArea(aAreaADZ) //Restaura area

Return(aCardData)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600AProp

Aprova proposta bloqueada.

@sample     A600AProp(  )

@param		 ExpO1 - Objeto Browse  

@return     ExpL: Verdadeiro/Falso 

@author     Victor Bitencourt
@since      08/09/2014
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function A600AProp(oBrwPBlq)

Local aAreaADY := ADY->(GetArea())     		   	 //Guarda area atual
Local cProposta  := oBrwPBlq:aArray[oBrwPBlq:nAt,1] //Codigo da proposta
Local lFecha   := .F.         						 //Fecha a tela proposta(s) bloqueada(s)
Local lIntECM := SuperGetMv("MV_CRMXECM",,.F.)
Local cIdECM := ""

DbSelectArea("ADY")
DbSetOrder(1)

If DbSeek(xFilial("ADY")+cProposta)
	
	If ADY->ADY_STATUS == "F"
		
		If MSGYESNO(STR0095,STR0096) //"&Aprovar" //"Deseja fazer aprovação desta proposta?"//"Atenção!"
			
			RecLock("ADY",.F.)
			ADY->ADY_STATUS := "A"
			MsUnlock()
			
			If lIntECM
				
				DbSelectArea("AGY")
				DbSetOrder(2)
				
				If DbSeek(xFilial("AGY")+ADY->ADY_PROPOS+ADY->ADY_PREVIS)
					cIdECM := AllTrim(AGY->AGY_IDECM)
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Atualiza o status da proposta no ECM.³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If Empty(AGY->AGY_STATUS) .AND. Empty(AGY->AGY_TPAPV)
						MsgRun(STR0129,,{|| A600ATECM(cEmpAnt,cFilAnt,cProposta,cIdECM,"S")}) //"Aprovando a proposta no By You ECM..."
					EndIf
						
				EndIf
				
			EndIf
			
			aDel(oBrwPBlq:aArray,oBrwPBlq:nAt)
			aSize(oBrwPBlq:aArray,Len(oBrwPBlq:aArray)-1)
			
		EndIf
		
	ElseIf ADY->ADY_STATUS == "A"
		AVISO(STR0096,STR0124,{STR0099},1) //"Atenção!"//"Proposta já foi aprovada por outro usuário!"//"Fechar"
		aDel(oBrwPBlq:aArray,oBrwPBlq:nAt)
		aSize(oBrwPBlq:aArray,Len(oBrwPBlq:aArray)-1)
	EndIf
	
	If Len(oBrwPBlq:aArray) == 0
		lFecha := .T.
	Else
		oBrwPBlq:Refresh()
	EndIf
	
EndIf

RestArea(aAreaADY)

Return(lFecha)
//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600RProp
Atualiza o Browse	  

@sample     A600RProp(  )

@param		 ExpO1 - Objeto Browse  
@param		 ExpC1 - Codigo do Vendendor		

@return     ExpL: Verdadeiro/Falso 

@author     Victor Bitencourt
@since      08/09/2014
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function A600RProp(oBrwPBlq,cCodVSup)

Local aBrwRProp := A600BProp(cCodVSup)
Local lFecha  := .F.

oBrwPBlq:SetArray(aBrwRProp)

oBrwPBlq:bLine := {|| {;
aBrwRProp[oBrwPBlq:nAt,1],;
aBrwRProp[oBrwPBlq:nAt,2],;
aBrwRProp[oBrwPBlq:nAt,3],;
aBrwRProp[oBrwPBlq:nAt,4]}}

If Len(oBrwPBlq:aArray) == 0
	lFecha := .T.
	AVISO(STR0096,STR0098,{STR0099},1)  //"Não há proposta(s) bloqueada(s) para aprovação"//"Fechar"
	aBrwRProp := {}
Else
	oBrwPBlq:Refresh()
EndIf

oBrwPBlq:Refresh()

Return(lFecha)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600BProp
Busca propostas bloqueadas.  

@sample     A600BProp(  )

@param		 ExpC - Codigo do Vendedor superior	

@return     ExpA1: Propostas Bloqueadas	

@author     Victor Bitencourt
@since      08/09/2014
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function A600BProp(cCodVSup)

Local aArea     := GetArea()  													//Guarda area atual.
Local cQuery    := ""     							   						//Armazena a query.
Local cEntidad  := ""       													//Entidade Cliente ou  Prospect.
Local cNome     := ""                 										//Nome.
Local cCodInt  := IIF( nModulo <> 73, POSICIONE("SA3",1,xFilial("SA3")+cCodVSup,"A3_NVLSTR"),POSICIONE("AO3",1,xFilial("AO3")+cCodVSup,"AO3_IDESTN")) 	//Codigo inteligente.
Local aVendSub  := Ft520Sub(cCodInt)              							//Array com vendedores subordinados.
Local cVendSub  := ""                                                        //Vendedores superiores.
Local cAlias    := "TMPBLQ"                                                  //Tabela temporaria.
Local aRet := {}
Local nX 	    := 0                  									    //Incremento utilizado no laco For.

If Len(aVendSub) > 0
	
	For nX := 1 to Len(aVendSub)
		cVendSub += "'"+aVendSub[nX]+"',"
	Next nX
	
	cVendSub := Substr(cVendSub,1,Len(cVendSub)-1)
	
	cQuery	:= "SELECT ADY_PROPOS,ADY_DATA,ADY_ENTIDA,ADY_CODIGO,ADY_LOJA,R_E_C_N_O_ FROM " + RetSqlName("ADY")
	cQuery	+= " WHERE ADY_FILIAL = '"+xFilial("ADY")+"' AND ADY_VEND IN ("+cVendSub+")  AND  ADY_STATUS = 'F' AND D_E_L_E_T_ = ' '"
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.T.)
	
	While (cAlias)->(!EOF())
		
		If (cAlias)->ADY_ENTIDA == "1"
			cEntidad := STR0122 //"Cliente"
			cNome := POSICIONE("SA1",1,xFilial("SA1")+(cAlias)->ADY_CODIGO+(cAlias)->ADY_LOJA,"A1_NOME")
		Else
			cEntidad := STR0123 //"Prospect"
			cNome := POSICIONE("SUS",1,xFilial("SSU")+(cAlias)->ADY_CODIGO+(cAlias)->ADY_LOJA,"US_NOME")
		EndIf
		
		aAdd(aRet,{(cAlias)->ADY_PROPOS,STOD((cAlias)->ADY_DATA),cEntidad,cNome,(cAlias)->R_E_C_N_O_})
		
		(cAlias)->(DbSkip())
	End
	
	(cAlias)->(dbclosearea())
	
EndIf

RestArea(aArea)

Return(aRet)

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600CRMDPC

Desbloqueia proposta comercial - Chamado somente da Area de Trabalho do CRM

@sample     A600CRMDPC( )

@param		 ExpC - Codigo do Vendedor superior	

@return     Nenhum

@author     Victor Bitencourt
@since      08/09/2014
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function A600CRMDPC(cCodVSup)

Local lPermissao := .F.
Local aArea      := GetArea()

Default cCodVSup := ""

If !Empty(cCodVSup)
	lPermissao := A600LProp(cCodVSup,.T.)
	If lPermissao 
		A600DesbP(cCodVSup)
	EndIf	
EndIf

RestArea(aArea)

Return

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} A600Pesq

Localiza as propostas bloqueadas no objeto browse  

@sample     A600Pesq( )

@param		 ExpO1 - Objeto Browse  
@param		 ExpC1 - String a ser localizada    
@param		 ExpL1 - Procura desde o inicio	

@return     ExpL: Verdadeiro/Falso 

@author     Victor Bitencourt
@since      08/09/2014
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function A600Pesq(oBrowse,cString,lInicio)

Static nStartLine                // Controle de proxima procura
Static nStartCol                 // Coluna inicial
Local nCount := 0                // Contador temporário
Local nCount2 := 0               // Contador temporário
Local lAchou := .F.              // Se encontrou a informacao desejada

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa a variável da linha inicial de procura.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(nStartLine) <> "N"
       nStartLine := 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa a variável da coluna inicial de procura.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(nStartCol) <> "N"
       nStartCol := 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se é para procurar desde o início.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lInicio
       nStartLine   := 1
       nStartCol    := 1
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Procura em todas as linhas e colunas pelo conteúdo solicitado.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCount := nStartLine To Len(oBrowse:aArray)
       For nCount2 := nStartCol To Len(oBrowse:aArray[nCount])
             If ValType(oBrowse:aArray[nCount][nCount2]) $('C,D')
                    If Upper(AllTrim(cString)) $ Upper(AllTrim(oBrowse:aArray[nCount][nCount2]))
                           oBrowse:nAt := nCount
                           oBrowse:Refresh()
                           nStartLine   := nCount
                           nStartCol    := nCount2 + 1
                           lAchou := .T.
                           Exit
                    EndIf
             EndIf
       Next
       
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
       //³Se já encontrou um resultado, saia.³
       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       If lAchou
             Exit
       Else
             nStartCol := 1
       EndIf
Next

Return lAchou

//-----------------------------------------------------------------------------------------
/*/{Protheus.doc} VisualProp

Responsavel pela visualizacao	 

@sample     VisualProp( )

@param		 ExpN1 - Posicao do registro   

@return     ExpL: Verdadeiro/Falso 

@author     Victor Bitencourt
@since      08/09/2014
@version    P12
/*/
//-----------------------------------------------------------------------------------------
Function VisualProp(nReg)  

Local aArea 	 := GetArea()
Local aAdyArea := {} 

Default nReg := 0 

If nReg > 0 
	
	If Select("ADY") > 0
		aAdyArea := ADY->(GetArea())
	Else	
		DbSelectArea("ADY")//Proposta Comercial
	EndIf
	ADY->(DbGoTo(nReg))
	FWExecView(Upper(STR0023),"VIEWDEF.FATA600",MODEL_OPERATION_VIEW,/*oDlg*/,/*bCloseOnOk*/,/*bOk*/,/*nPercReducao*/)
	If Len( aAdyArea ) > 0
		RestArea(aAdyArea)
	EndIf
	RestArea(aArea)

EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} Ft600ImpCo()
Imprime o contrato de locação

@sample Ft600ImpCo()

@param oModel ( Modelo Ativo) 
	   	 
@return lNenhum

@author Gestão de Transporte de Passageiros
@since  08/10/2014
@version P12
/*/
//-----------------------------------------------------------------------
Function Ft600ImpCo(oModel)

Local cItinerario	:= ""
Local hWord		:= 0
Local cPath		:= Alltrim(SuperGetMv( "MV_DIRDOC", .F., "\DIRDOC\" ) )
Local cArqDot		:= Alltrim(SuperGetMv( "MV_MODCON", .F., "CONTRATOGTP.DOT" )  )
Local aDados  	:= {}
Local nCont 		:= 0
Local nInd    	:= 0
Local nTotProd 	:= 0
Local aParc		:= {}


If SubStr(cPath,-1) <> "\"
	cPath += "\" 
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criando link de comunicacao com o word                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
hWord := OLE_CreateLink()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Exibe ou oculta a janela principal da aplicacao Word                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
OLE_SetProperty( hWord, oleWdVisible, .T. )
	
If hWord == "-1"
	MsgBox(STR0311, ProcName()) // "Impossível estabelecer comunicação com o Microsoft Word."
Else
	nTotProd := 0
	SB1->(DbSetOrder(1))
	For nCont := 1 To oModel:GetModel("ADZPRODUTO"):Length()
		oModel:GetModel("ADZPRODUTO"):GoLine(nCont)
		SB1->(MsSeek(xFilial("SB1")+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_PRODUT")))
		If Alltrim(SB1->B1_TIPO) == "SV" // Soma apenas os produtos tipo Serviço
			nTotProd += oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_TOTAL")
		Endif	
	Next
	// Posiciona no cliente e na TES
	SA1->(MsSeek(xFilial("SA1")+oModel:GetModel("ADYMASTER"):GetValue("ADY_CLIENT")+oModel:GetModel("ADYMASTER"):GetValue("ADY_LOJA")))
	SF4->(MsSeek(xFilial("SF4")+oModel:GetModel("ADZPRODUTO"):GetValue("ADZ_TES")))
	
	/*If oMdlOpor == Nil
		Aadd(aDados, {"nrcontrato", "" })
	Else
		Aadd(aDados, {"nrcontrato", oMdlOpor:GetModel("AD1MASTER"):GetValue("AD1_NROPOR")})
	EndIf*/
	
	Aadd(aDados, {"nrcontrato", oModel:GetModel("ADYMASTER"):GetValue("ADY_PROPOS")})
	Aadd(aDados, {"nomecontratante", SA1->A1_NOME })
	Aadd(aDados, {"CPFCNPJContrate", Transform(SA1->A1_CGC, If(Len(Alltrim(SA1->A1_CGC))==14, "@R 99.999.999/999-99", "@R 999.999.999-99")) })
	Aadd(aDados, {"IEContratante", SA1->A1_INSCR })
	Aadd(aDados, {"Endcontratante", SA1->A1_END })
	Aadd(aDados, {"Bairrocontratante", SA1->A1_BAIRRO })
	Aadd(aDados, {"Cidadecontratante", SA1->A1_MUN })
	Aadd(aDados, {"UFcontratante", SA1->A1_EST })   
	Aadd(aDados, {"Telcontratante", SA1->A1_TEL })
	Aadd(aDados, {"RGcontratante", SA1->A1_RG })
	
	Aadd(aDados, {"nomecontratada", SM0->M0_NOMECOM })  
	Aadd(aDados, {"CFOPcontratada", SF4->F4_CF })
	Aadd(aDados, {"Endcontratada", SM0->M0_ENDCOB })
	Aadd(aDados, {"Bairrocontratada", SM0->M0_BAIRCOB })
	Aadd(aDados, {"Cidadecontratada", SM0->M0_CIDCOB })
	Aadd(aDados, {"UFcontratada", SM0->M0_ESTCOB })
	Aadd(aDados, {"CNPJcontratada", Transform(SM0->M0_CGC, "@R 99.999.999/999-99" ) })
	Aadd(aDados, {"IEcontratada", SM0->M0_INSC })
	Aadd(aDados, {"agencia", SM0->M0_CIDCOB })
	Aadd(aDados, {"QtdePassageiros", oModel:GetModel("GIPVEICULO"):GetValue("GIP_POLTR") })
	Aadd(aDados, {"QtdeCarro", oModel:GetModel("GIPVEICULO"):GetValue("GIP_QUANT") })
	
	// Primeira linha
	oModel:GetModel("GINVIAESP"):Goline(1) 
	Aadd(aDados, {"horaini", Transform(oModel:GetModel("GINVIAESP"):GetValue("GIN_HSAIDA"), PesqPict("GIN","GIN_HSAIDA")) })
	Aadd(aDados, {"dataini", oModel:GetModel("GINVIAESP"):GetValue("GIN_DSAIDA") })
	cItinerario := Alltrim(oModel:GetModel("GINVIAESP"):GetValue("GIN_DESLO")) + " - " + Alltrim(oModel:GetModel("GINVIAESP"):GetValue("GIN_DESLD")) 
	
	Aadd(aDados, {"localembraque", oModel:GetModel("GINVIAESP"):GetValue("GIN_ENDEM") })
	
	// Ultima linha
	//oModel:GetModel("GINVIAESP"):Goline(oModel:GetModel("GINVIAESP"):Length())
	Aadd(aDados, {"horafim", Transform(oModel:GetModel("GINVIAESP"):GetValue("GIN_HVOLTA"), PesqPict("GIN","GIN_HVOLTA")) })
	Aadd(aDados, {"datafim", oModel:GetModel("GINVIAESP"):GetValue("GIN_DVOLTA") })
	cItinerario += " - " + Alltrim(oModel:GetModel("GINVIAESP"):GetValue("GIN_DESLD"))
	
	Aadd(aDados, {"itinerario", cItinerario })
	
	Aadd(aDados, {"valor", Transform(nTotProd, PesqPict("ADZ", "ADZ_TOTAL"))+ " ("+Extenso(nTotProd)+" )"  })
	Aadd(aDados, {"kmrodados", Transform(oModel:GetModel("GIPVEICULO"):GetValue("GIP_KMCONT"), PesqPict("GIP","GIP_KMCONT")) })
	Aadd(aDados, {"kmexcedente", Transform(oModel:GetModel("GIPVEICULO"):GetValue("GIP_KMEXCE"), PesqPict("GIP","GIP_KMEXCE")) })
	
	// -----------------------------+
	// -- Define numero de parcelas |
	// -----------------------------+
	aParc := Condicao(nTotProd,oModel:GetModel("ADYMASTER"):GetValue("ADY_CONDPG"), ,  )
	If Len(aParc) > 0
		Aadd(aDados, {"condpag", Str( Len(aParc) ) + "X" })	
	Else
		Aadd(aDados, {"condpag", "" })	
	EndIf
	
	
	Aadd(aDados, {"cidade", SM0->M0_CIDCOB })
	
	Aadd(aDados, {"disponibilidade", If(Empty(oModel:GetModel("GIPVEICULO"):GetValue("GIP_DISPVE")),"Sim",oModel:GetModel("GIPVEICULO"):GetValue("GIP_DISPVE")) } ) 
	
	If !Empty(ADY->ADY_OBS)
		Aadd(aDados, {"claususaadicional", "DÉCIMA QUINTA: " + ADY->ADY_OBS } )
	Else
		Aadd(aDados, {"claususaadicional", "" } )	
	Endif	  
	//Local HandleWord (onde sera criado o arquivo local)
	MontaDir("C:\")
	// Caso encontre arquivo ja gerado na estacao
	//com o mesmo nome apaga primeiramente antes de gerar a nova impressao
	If File( Alltrim( "C:\" + cArqDot ) )
		Ferase( Alltrim( "C:\" + cArqDot ) )
	Endif
	//
	//Copia do Server para o Remote, eh necessario para que o wordview e o   
	//proprio word possam preparar o arquivo para impressao e ou visualizacao
	//Copia o DOT que esta no ROOTPATH Protheus para o PATH da estacao,     
	// por exemplo C:\WORDTMP                                               
	//
	CpyS2T( cPath+cArqDot, "C:\", .T. )
	//
	//Gerando novo documento do Word na estacao                             ³
	//
	OLE_NewFile( hWord, Alltrim( "C:\"+cArqDot ) )
	
	//
	// Deixa a janela do documento visivel ou nao. .T. ou .F. (opcional)     
	//
	OLE_SetProperty( hWord, oleWdVisible, .T. )
	//
	// Ativa ou desativa impressao em segundo plano. (opcional)              
	//
	OLE_SetProperty( hWord, oleWdPrintBack, .T. )
	//
	// Essa eh a parte mais importante.                                      
	// Gerando variaveis do documento                                        
	//
	For nInd := 1 to Len( aDados )
		OLE_SetDocumentVar(hWord, aDados[nInd,1], aDados[nInd,2] )
	Next nInd
	For nInd := 1 To 4
		OLE_SetDocumentVar(hWord, 'via', nInd)
		//
		// Atualizando a exibicao das variaveis do documento                     
		//
		OLE_UpdateFields(hWord)
		//
		//Imprime o documento.
		//
		OLE_PrintFile( hWord, "ALL",,, 1 )
		Sleep(2000)	// Espera 2 segundos pra dar tempo de imprimir.
	Next	
	//
	// Fecha o documento.                                                    
	//
	OLE_CloseFile( hWord )
	//
	// Fecha a comunicacao com o Word.                                       
	//
	OLE_CloseLink( hWord )
	//
	// Apaga o arquivo de trabalho
	//
	If File( Alltrim( "C:\" + cArqDot ) )
		Ferase( Alltrim( "C:\" + cArqDot ) )
	Endif
Endif

Return Nil

//-----------------------------------------------------------------------
/*/{Protheus.doc} FtV600Pedag()

Atualiza valor do custo (pedagio) Custo unitario/Custo total (aba custos) com a 
soma dos valores do pedagio ida/volta (aba Percurso).

@sample FtV600Pedag()

@param oModel - Modelo de dados 
	   	 
@return lNenhum

@author Lucas.brustolin
@since  21/10/2014
@version P12
/*/
//-----------------------------------------------------------------------
Function FtV600Pedag(oModel)
 
Local oGridPerc	:= Nil
Local oGridCusto	:= Nil
Local aSaveLines	:= Nil

Local nVlrPedag	:= 0
Local nI			:= 0

oModel		:= FwModelActive()
oGridPerc	:= oModel:GetModel("GINVIAESP") --// Aba Percurso
oGridCusto	:= oModel:GetModel("GIOCUSTOS") --// Aba Custos


If oGridPerc <> Nil .And. oGridCusto <> Nil
	
	//-- Soma Valor Pedagio Ida/Volta
	nVlrPedag := oGridPerc:GetValue('GIN_PEDIDA') + oGridPerc:GetValue('GIN_PEDVOL')
	
	//---------------------------------------------+
	// Atualiza Valor do pedágio da Grid Custos    |
	//---------------------------------------------+
	
	aSaveLines  := FWSaveRows()
		
	For nI := 1 To oGridCusto:Length()		
		oGridCusto:GoLine(nI)
		
		 //-- Procura Custo do tipo  Pedágio 
		If oGridCusto:SeekLine( {{ "GIO_UM", "PD" }} )

			//-- Atualiza valor Custo unitario 
			oGridCusto:LoadValue('GIO_CUSUNI', nVlrPedag  )	
			
			//-- Atualiza quantidade: 
			//-- Qtdade 1 : Vlr. do pegagio maior que zero 
			//-- Qtdade 0 : Vlr. do pedagio igual a zero	
			If nVlrPedag > 0
				oGridCusto:LoadValue("GIO_QUANT"	, 1 )	
			Else
				oGridCusto:LoadValue("GIO_QUANT"	, 0 )
			EndIf
			
			//-- Atualiza Valor Total
			oGridCusto:SetValue("GIO_VALTOT"	, 1 * nVlrPedag )
		EndIf
		
	Next
	
	FWRestRows( aSaveLines )
	
EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} A600GIOCUSTO()
Proposta Comercial - Aba Custos (SIGAGTP)
Rotina executada pelo gatilho interno GIO_CUSTO, tem como objetivo
gatilhar os seguintes campos:
1. Descrição do custo	
2. Unidade de Medida
3. Descricao Unidade Medida
4. Quantidade ou Quilometragem. (Inicializa com zero)
5. Custo Unitario
6. Valor Total. (Inicializa com zero)

@sample A600GIOCUSTO()

@param oModel - Modelo de dados 
	   	 
@return nValTot = Inicializa o valor total (ZERO)

@author Lucas.brustolin
@since  27/10/2014
@version P12
/*/
//-----------------------------------------------------------------------
Function A600GIOCUSTO(oModel)

Local aArea		:= GetArea()
Local oGridCusto	:= Nil
Local cDescri		:= ""
Local cCodCusto	:= ""
Local cCodUM		:= ""
Local cUmRes		:= ""
Local nQtd			:= 0
Local nCustoUnit	:= 0
Local nValTot		:= 0


oModel	 	:= FwViewActive() 
oGridCusto	:= oModel:GetModel("GIOCUSTOS") --// Aba Custos


If oGridCusto <> Nil

	cCodCusto := oGridCusto:GetValue("GIO_CUSTO")

	If !Empty(cCodCusto)
	
		//-- Gatilha campo descrição do custo		
		cDescri := Posicione("GIM",1, xFilial("GIM") + cCodCusto, "GIM_DESCRI")
		oGridCusto:SetValue("GIO_DCUSTO", cDescri )  
		
   		//-- Gatilha campo Unidade de Medida        
   		cCodUM := Posicione("GIM", 1, xFilial("GIM") + cCodCusto, "GIM_UM" )
   		oGridCusto:SetValue("GIO_UM", cCodUM)  
   		
   		//-- Gatilha campo Descricao Unidade Medida 
   		cUmRes := Posicione("SAH", 1, xFilial("SAH")+ cCodUM, "AH_UMRES" )
   		oGridCusto:SetValue("GIO_DESUM", cUmRes ) 
   		
   		//-- Gatilha Quantidade ou Quilometragem
   		oGridCusto:LoadValue("GIO_QUANT", nQtd )
   		
   		//-- Gatilha campo Custo Unitario do custo           
   		nCustoUnit := Posicione("GIM",1, xFilial("GIM")+ cCodCusto, "GIM_CBASE")
   		oGridCusto:LoadValue("GIO_CUSUNI", nCustoUnit  )
   		                   
	EndIf

EndIf

RestArea(aArea)

Return (nValTot)
