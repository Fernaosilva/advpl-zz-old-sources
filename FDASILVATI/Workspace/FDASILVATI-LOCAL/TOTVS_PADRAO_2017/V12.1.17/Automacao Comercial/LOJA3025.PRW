#INCLUDE 'PROTHEUS.CH'

Static lCenVenda 	:= SuperGetMv("MV_LJCNVDA",,.F.)                       // Cenarios de vendas
Static lNovRegDesc	:= SuperGetMv("MV_LJRGDES",,.F.) .And. RGVldTable()	// Validacao da Nova Regra de Desconto Ativa
Static lTabEspCli	:= SuperGetMv("MV_CONFCLI",,"N")=="S"	// Indica se utiliza a tabela do cliente

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRGDesIte  บAutor  ณ Luiz Strele        บ Data ณ  13/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณEfetua a verificao de regra de desconto por item.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ RGDesIte()                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณExpC1 - Codigo do produto                                   บฑฑ
ฑฑบ          ณExpC2 - Codigo do cliente                                   บฑฑ
ฑฑบ          ณExpC3 - Tipo do produto no ato da venda (Saldao ou Mostr.)  บฑฑ
ฑฑบ          ณExpC4 - Identificao da loja, para calculo o preco do item.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpN1 - Percentual de desconto a ser aplicada no item       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaloja                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function RGDesIte(cProduto, cCliente, cTipoProd, cLoja, ;
				  dDataIni, nQtd	, lPainel)
Local nDescPer := 0                 //Retorno da funcao com percentual de desconto
Local cTipoVd  := ""				//Guarda o tipo de peca de cada item M=Mostruario|S=Saldao
Local lAcumu   := .T.				//Controla se a regra e acumulativa    
Local nCount   := 0					//Contador do total de registro da select    
Local cQuery   := ""				//Armazena a select
Local aHora    := {}				//Vai armanezar a hora de inicio e fim do dia atual da Tabela MB7  
Local nReg     := 1					//Contador do registro atual no while dos dados da select  
Local nA       := 0					//Contador para laco For
Local aMB8     := {}				//Array onde vai armazenar as informacoes da table MB8     
Local nValProd := 0					//Valor Original do produto
Local nValProdA:= 0					//Valor Alterado do produto     
Local cGrpCli  := ""				//Armazena o grupo que o cliente faz parte
Local lValid   := .T.				//Controla se a funcao vai ser aplicada, apatir da validacao de desconto
Local lAplReg  := .T.				//Controla se a regra vai ser aplicada apartir das validacoes  
Local cCatego  := ""				//Armazena a categoria do produto quando existente   
Local lCatego  := .F.				//Informa se existe categoria de produto
Local cAliasB1	 	:= "SB1"		// Alias usado na pesquisa da categoria de produto 		               
Local cCampoB1 		:= "SB1->B1_GRUPO" 
Local lAchouRDVld 	:= .F. 				//Indica se achou alguma regra de desconto valida para aplicar
Local lA1_CLIFUN	:= SA1->(ColumnPos("A1_CLIFUN")) > 0 //Importante: esta valida็ใo deve ser mantida, pois este campo existe no compatibilizador da 11.80 e nใo existe no dicionแrio da 12
Local cCliFun		:= ""				//Cliente Funcionario
Local lAI0_CLIFU	:= AI0->(ColumnPos("AI0_CLIFUN")) > 0 //Foi protegido este campo pois este programa vai subir na release 12.1.16 e campo na posterior


Default cProduto	:= ""			//Variavel vazia para utilizacao da chamada do painel de gesta                                                                    
Default cCliente	:= ""			//Variavel vazia para utilizacao da chamada do painel de gesta
Default cTipoProd	:= ""			//Variavel vazia para utilizacao da chamada do painel de gesta
Default cLoja		:= ""			//Variavel vazia para utilizacao da chamada do painel de gesta      
Default dDataIni	:= CTOD(" ") 	//Data para validar periodo pelo Painel de Gestao                 
Default nQtd		:= 0			//Quantidade vendida do produto
Default lPainel 	:= .F.			//Saber quando for painel de gestao

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe for painel de gestao e nao existir as tabelas da regraณ
//ณ o retorno de desconto sera zerado.                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                          
If lPainel .And. !RGVldTable()
	Return(nDescPer)   
EndIf


If nModulo == 23
	cAliasB1 := "SBI" 
	cCampoB1 := "SBI->BI_GRUPO" 
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe existir categoria no produto, vai ser salvo nesta var.ณ
//ณpara pesquisar nas regras por categoria                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู    
//Busca se o Produto contem Categoria x Grupo ou Produto

DbSelectArea("ACV")                              
DbSetOrder(5) //ACV_FILIAL+ACV_CODPRO+ACV_CATEGO
If DbSeek(xFilial("ACV")+cProduto)
	cCatego := ACV->ACV_CATEGO 
	lCatego	:= .T.
Else
	DbSelectArea(cAliasB1)        // SBI e SB1                      
	DbSetOrder(1)
	If DbSeek(xFilial(cAliasB1)+cProduto)
		cGrpProduto := &(cCampoB1)   // alias->B?_Grupo
		DbSelectArea("ACV")                              
		DbSetOrder(2)
		If DbSeek(xFilial("ACV")+cGrpProduto)
			cCatego := ACV->ACV_CATEGO 
			lCatego	:= .T.
		EndIf
	EndIf
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณArmazena no array todas as informacoes do item:          ณ
//ณ  Produto, categoria, valor e percentual Desc., Cod Regraณ
//ณFiltro: Codigo do produto                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("MB8")
DbSetOrder(2) //MB8_FILIAL+MB8_CODPRO
If DbSeek(xFilial("MB8")+cProduto) //MB8_FILIAL+MB8_CODPRO      
	While !MB8->(Eof()) .And. AllTrim(MB8->MB8_CODPRO) == AllTrim(cProduto)
		If MB8->MB8_TPREGR == "1"						
			DbSelectArea("MEI")
			DbSetOrder(1)//MEI_FILIAL+MEI_CODREG
			If DbSeek(xFilial("MEI")+MB8->MB8_CODREG) .And. (MEI->MEI_ATIVA == "1")
	
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณValida o dia e horario da regra                          ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If ValidPer(MEI->MEI_DATDE, MEI->MEI_DATATE, MEI->MEI_CODREG, dDataIni) //Data Inicial, Data Final, Codigo Regra 
				
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณAdiciona ao array as informacoes da tabela MEJ para ser  ณ
					//ณ ordenado pelo campo MEJ->MEJ_PRINUM (ORDE. DA REGRA)    ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
					DbSelectArea("MEJ")
					DbSetOrder(2)//MEJ_FILIAL+MEJ_CODREG
					If DbSeek(xFilial("MEJ") + MB8->MB8_CODREG)  
						
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณVerifica se a regra e para a filial atual                ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู         
						DbSelectArea("MB3")
						DbSetOrder(1) //MB3_FILIAL+MB3_CODREG+MB3_CODEMP+MB3_CODFIL
						If DbSeek(xFilial("MB3") + MB8->MB8_CODREG + cEmpAnt + cFilAnt)
							AADD(aMB8,{	MB8->MB8_CODREG	, MEJ->MEJ_PRINUM, MB8->MB8_CODPRO	, MB8->MB8_CATEGO, ;
									   	MB8->MB8_DESCPR	, MB8->MB8_DESCVL, MEI->MEI_GRPVEN	, MEI->MEI_DESFUN, ;
									   	MEI->MEI_PRDMOS	, MEI->MEI_PRDSLD, MEI->MEI_ACUMUL	, MEI->MEI_CODCLI, ;
									   	MEI->MEI_LOJA  	, 0				 , 0				, MB8->MB8_QTDPRO })  
						EndIf				
					EndIf
				EndIf
			EndIf
		EndIf
		
		MB8->(DbSkip())
	EndDo
EndIf    

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณArmazena no array todas as informacoes do item:          ณ
//ณ  Produto, categoria, valor e percentual Desc., Cod Regraณ   
//ณFiltro: Codigo da categoria                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lCatego
	DbSelectArea("MB8")
	DbSetOrder(3)//MB8_FILIAL+MB8_CATEGO
	If DbSeek(xFilial("MB8")+cCatego) //MB8_FILIAL+MB8_CATEGO
		While !MB8->(Eof()) .And. AllTrim(MB8->MB8_CATEGO) == AllTrim(cCatego)
			If MB8->MB8_TPREGR == "1"
				DbSelectArea("MEI")
				DbSetOrder(1)//MEI_FILIAL+MEI_CODREG
				If DbSeek(xFilial("MEI")+MB8->MB8_CODREG) .And. (MEI->MEI_ATIVA == "1")
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณValida o dia e horario da regra                          ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If ValidPer(MEI->MEI_DATDE, MEI->MEI_DATATE, MEI->MEI_CODREG, dDataIni) //Data Inicial, Data Final, Codigo Regra
						
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณAdciona ao array as informacoes da tabela MEJ para ser   ณ
						//ณ ordenado pelo campo MEJ->MEJ_PRINUM (ORDE. DA REGRA)    ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
						DbSelectArea("MEJ")
						DbSetOrder(2)//MEJ_FILIAL+MEJ_CODREG
						If DbSeek(xFilial("MEJ")+MB8->MB8_CODREG)
							
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณVerifica se a regra e para a filial atual                ณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							DbSelectArea("MB3")
							DbSetOrder(1)//MB3_FILIAL+MB3_CODREG+MB3_CODEMP+MB3_CODFIL
							If DbSeek(xFilial("MB3") + MB8->MB8_CODREG + cEmpAnt + cFilAnt)
								AADD(aMB8,{	MB8->MB8_CODREG	, MEJ->MEJ_PRINUM, MB8->MB8_CODPRO, MB8->MB8_CATEGO, ;
											MB8->MB8_DESCPR	, MB8->MB8_DESCVL, MEI->MEI_GRPVEN, MEI->MEI_DESFUN, ;
											MEI->MEI_PRDMOS	, MEI->MEI_PRDSLD, MEI->MEI_ACUMUL, MEI->MEI_CODCLI, ;
											MEI->MEI_LOJA  	, 0				 , 0			  , MB8->MB8_QTDPRO })
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
			
			MB8->(DbSkip())
		EndDo
	EndIf
EndIf


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณArmazena no array todas as informacoes do item:          ณ
//ณ  Produto, categoria, valor e percentual Desc., Cod Regraณ   
//ณFiltro: Por todas regras por item com range de valores.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DbSelectArea("MEI")
DbSetOrder(3) //ME1_FILIAL+ME1_CODCLI+ME1_LOJCLI+ME1_CODIGO+ME1_TIPO
If DbSeek(xFilial("MEI") + "I")
	While !MEI->(Eof()) .And. (MEI->MEI_TPIMPD == "I")
		If !(MEI->MEI_ATIVA == "1")   
			MEI->(DbSkip())
			Loop
		EndIf
	    DbSelectArea("MB2")
	    DbSetOrder(1) //MB2_FILIAL+MB2_CODREG+MB2_REFGRD
	    If DbSeek(xFilial("MB2") + MEI->MEI_CODREG) 
			While MB2->(!EOF()) .And. MB2->MB2_FILIAL + MB2->MB2_CODREG == xFilial("MB2") + MEI->MEI_CODREG
				If MB2->MB2_VLRINI == 0 .And. MB2->MB2_VLRFIM == 0 //Valida se range foi informado para considerar registro
					MB2->(DbSkip())
					Loop
				EndIf
				 
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณValida o dia e horario da regra                          ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If ValidPer(MEI->MEI_DATDE, MEI->MEI_DATATE, MEI->MEI_CODREG, dDataIni) //Data Inicial, Data Final, Codigo Regra 
				
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณAdciona ao array as informacoes da tabela MEJ para ser   ณ
					//ณ ordenado pelo campo MEJ->MEJ_PRINUM (ORDE. DA REGRA)    ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
					DbSelectArea("MEJ")
					DbSetOrder(2) ////MEJ_FILIAL+MEJ_CODREG
					If DbSeek(xFilial("MEJ")+MEI->MEI_CODREG)
	
						//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
						//ณVerifica se a regra e para a filial atual                ณ
						//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู         
						DbSelectArea("MB3")
						DbSetOrder(1) //MB3_FILIAL+MB3_CODREG+MB3_CODEMP+MB3_CODFIL
						If DbSeek(xFilial("MB3") + MEI->MEI_CODREG + cEmpAnt + cFilAnt)
							AADD(aMB8,{	MEI->MEI_CODREG	, MEJ->MEJ_PRINUM , ""/*CODPROD*/   	, ""/*CODCAT*/		, ;
									   	MB2->MB2_PDESC	, MB2->MB2_VLRFX  , MEI->MEI_GRPVEN		, MEI->MEI_DESFUN	, ;
									   	MEI->MEI_PRDMOS	, MEI->MEI_PRDSLD , MEI->MEI_ACUMUL 	, MEI->MEI_CODCLI	, ;
									   	MEI->MEI_LOJA	, MB2->MB2_VLRINI , MB2->MB2_VLRFIM		, 0 				})  
						EndIf					
					EndIf
				EndIf
				MB2->(dbSkip())
			EndDo    
	    EndIf
		MEI->(DbSkip())
	EndDo
EndIf		


If Len(aMB8) > 0
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณOrdena o array pelo segundo campo MEJ->MEJ_PRINUM        ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 	
	aMB8 := aSort(aMB8,,,{|x,y| x[2] < y[2]})
	
	For nA := 1 To Len(aMB8)
		
		lAcumu := IIF(aMB8[nA][11] == "N",.F.,.T.) //Verifica se a regra eh acumulativa
		
		//Quando identificar uma regra que nao eh acumulativa e ja tiver encontrado alguma outra regra valida, 
		//entao desconsidera a regra de nao eh acumulativa
		If lAchouRDVld .And. !lAcumu
			Loop
		EndIf
		
   		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPassarแ para a variแvel de refer๊ncia                          ณ
		//ณSe lRgAcumul = .F., nใo prosseguirแ as pr๓ximas regras.        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู				
		If FindFunction( "LJSETRACUMUL" )
			LjSetRAcumul( lAcumu )
		EndIf	
		
	   	lAplReg := .T.	
	    
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe a regra estiver cadastrada com cliente compara com o clienteณ
	    //ณ da venda atual. 											  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
		If !Empty(AllTrim(aMB8[nA][12]) + AllTrim(aMB8[nA][13])) .And. !((AllTrim(aMB8[nA][12]) + AllTrim(aMB8[nA][13])) == (AllTrim(cCliente) + AllTrim(cLoja)))
			lAplReg := .F.
		EndIf       

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe a regra estiver cadastrada com grupo de cliente compara com ณ
    	//ณ o grupo que o cliente da venda atual.         				  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	             
		If !Empty(AllTrim(aMB8[nA][7])) .And. !(AllTrim(GetAdvFVal("SA1","A1_GRPVEN",xFilial("SA1")+cCliente,1,"")) == aMB8[nA][7])
			lAplReg := .F.
		EndIf 
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe a regra for por desconto de funcionario, porem no cad de cliณ
	    //ณ nao estiver como desconto de funcionario nao se aplica a regraณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If (aMB8[nA][8] == "S") 
			If lAI0_CLIFU	
				cCliFun := GetAdvFVal("AI0","AI0_CLIFUN",xFilial("AI0")+cCliente+cLoja,1,"2")
			EndIf
			
			If Empty(cCliFun) 
				If  lA1_CLIFUN 
					 cCliFun := GetAdvFVal("SA1","A1_CLIFUN",xFilial("SA1")+cCliente+cLoja,1,"2")
				EndIf		
			EndIf
			
			If !(cCliFun == "1")
				lAplReg := .F.
			EndIf 
		EndIf	
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe a regra for por desconto de saldao ou mostruario, porem o   ณ
		//ณ	tipo de produto no ato da venda for diferente ele nao executa ณ
		//ณ	a regra 													  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		// 9 = Mostruario ; 10 = Saldao
		If	cTipoProd == "N" .And. !(aMB8[nA][9] == "N" .And. aMB8[nA][10] == "N") .Or.;
			(cTipoProd == "M" .And. aMB8[nA][9] == "N" ) .Or. ( cTipoProd == "S" .And. aMB8[nA][10] == "N")
			lAplReg := .F.
		EndIf
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณValida se atinge a quantidade minima para aplicar a regra.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If aMB8[nA][16] > 0 .And. nQtd < aMB8[nA][16]
			lAplReg := .F.
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDepois de verificar todas as valicoes sera aplicada a regra.   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		If lAplReg    
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAdd na var. o valor total do item, para calcular o percentual  ณ	
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	 
			If nValProdA == 0
				nValProd  	:= RGDesIteVlProd(cProduto, dDataIni, lPainel, cCliente, cLoja )  
				nValProd	:= (nValProd * nQtd)
				nValProdA 	:= nValProd
			EndIf	
	        
   			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAplica o desconto de acordo com tipo (R$ ou %)                 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
			If (aMB8[nA][14] > 0 .Or. aMB8[nA][15] > 0)
				If (aMB8[nA][14] > nValProdA) .Or. (aMB8[nA][15] < nValProdA) 
					lAplReg := .F.
				EndIf
			EndIf 
			
			If lAplReg
				lAchouRDVld := .T.
			
				If aMB8[nA][5] > 0  //Percentual                                                                
					If !(aMB8[nA][5] > 99.99) .And. !((nValProdA - (nValProdA * (aMB8[nA][5] / 100 ))) < 0.01)
						nValProdA := nValProdA - (nValProdA * (aMB8[nA][5] / 100 ))  
					Else
						lValid := .F.	
					EndIf
				Else   					//Valor
					If (!aMB8[nA][6] > nValProdA) .And. !((nValProdA - aMB8[nA][6]) < 0.01)
           		    	nValProdA := (nValProdA - aMB8[nA][6])	
					Else
						lValid := .F.	                		
					EndIf              
				EndIf
			
	   			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณQuando o desconto for maior que o valor do produto, ja vai sairณ
				//ณ da aplicacao da regra e calcula o produto com valor de 0.01   ณ			
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	       	    If !lValid	       	    	
    	   	    	nDescPer := CalPerc(nValProd, 0.01)
					Return(nDescPer)		
				EndIf 	    
			EndIf	    
		EndIf
	Next nA
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณJa calculou o valor total de desconto, entao vai retornar qual ณ
	//ณ sera o percentual.                                            ณ			
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nDescPer := CalPerc(nValProd, nValProdA)	
	
EndIf

Return(nDescPer)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณValProd   บAutor  ณ Luiz Strele        บ Data ณ  17/05/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o valor do item, apartir da tab. de preco.          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ RGDesIteVlProd()                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ          ณExpC1 - Codigo do produto                                   บฑฑ
ฑฑบ          ณExpD1 - Data de pesquisa da tabela de preco                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpN1 - Valor do item.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณLoja701                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/    
Function RGDesIteVlProd( cCodProd, dDataIni, lPainel, cCodCli, cLoja)      

Local nPrecoTab 	:= 0  			//Retorno da Funcao com valor do produto
Local dDataAtu		:= Date()		//Data atual para validacao da regra  
Local cTime    		:= Time()		//Horario atual da chamada da funcao para validar com horario da regra
Local aDA0			:= {}			//Array para armazenar dados da DA0 quando dDataIni estiver preenchido
Local cRefGrd		:= ""			//Codigo fixo do produto, utilizado na Grade de Produto
Local cTabPad  		:= AllTrim(SuperGetMv("MV_TABPAD"))			// Tabela de preco padrao
Local cTabela		:= ""           //Tabela de Pre็o

Default cCodProd 	:= ""			//Codigo do produto para validacao
Default dDataIni 	:= CTOD(" ")  	//Data de verificao da tabela de preco  
Default lPainel 	:= .F.    		//Data de verificao da tabela de preco 
Default cCodCli     := "" //Codigo do Cliente
Default cLoja		:= "" //Codigo da Loja

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณValida a existencia do produto, mais utilizando na funcao ณ
//ณ do painel de gestao. 				     				 	  ณ
	//ณValidacao: Venda Assistida								  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nModulo <> 23
	If !Empty(AllTrim(cCodProd))
		DbSelectArea("SB1")
		DbSetOrder(1) //B1_FILIAL+B1_COD
		If !DbSeek(xFilial("SB1") + cCodProd)
			Return(nPrecoTab)
		EndIf
	EndIf
Endif

If lCenVenda .And. lNovRegDesc  	
	If (dDataIni == CTOD(" ")) .And. !(Empty(cCodProd)) .And. !lPainel
	
		If lTabEspCli .AND. !Empty(cCodCli) .AND. !Empty(cLoja) .AND. SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja)) .AND. !Empty(SA1->A1_TABELA)
			cTabPad := SA1->A1_TABELA
		EndIf
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณLocaliza as tabelas de preco pelo produto, e utiliza      ณ
		//ณ as que a data de vigencia esta dentro do periodo atual.  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("DA1")
		DA1->( DbSetOrder(2) )			//DA1_FILIAL+DA1_CODPRO+DA1_CODTAB+DA1_ITEM
		If DA1->( DbSeek(xFilial("DA1") + cCodProd) )
			While !DA1->( Eof() ) .AND. (DA1->DA1_CODPRO == cCodProd) .AND. (nPrecoTab == 0)
				DbSelectArea("DA0")
				DA0->( DbSetOrder(1) )	//DA0_FILIAL+DA0_CODTAB
				If DA0->( DbSeek(xFilial("DA0") + cTabPad) )
					While !DA0->( Eof() ) .AND. (DA1->DA1_CODTAB == DA0->DA0_CODTAB) .And. (nPrecoTab == 0)
						If VldDateTabPreco() // avalia se a tabela de preco eh valida.
							nPrecoTab := DA1->DA1_PRCVEN
						EndIf
						DA0->( DbSkip() )
					EndDo
				EndIf
				DA1->( DbSkip() )
			EndDo
		Else
			//-----------------------------------------------------
			// verifica se existe desconto para a Grade de Produtos
			//-----------------------------------------------------
			cRefGrd := LjRetRfGrd(cCodProd)
			If !Empty(cRefGrd)
				If cPaisLoc == "BRA"
					DA1->( DbSetOrder(6) )	//DA1_FILIAL, DA1_REFGRD, DA1_CODTAB, DA1_ITEM
				Else

					// Se nใo for ambiente Brasil, o ํndice 4 fica desabilitado, 
					// assim, a ordem de ํndices abertos ficarแ 1, 2, 3, 5, 6
					// e serแ o quinto da ordem
					DA1->( DbSetOrder(5) )	//DA1_FILIAL, DA1_REFGRD, DA1_CODTAB, DA1_ITEM

				EndIf
				If DA1->( DbSeek(xFilial("DA1") + cRefGrd) )
					While !DA1->( Eof() ) .AND. (DA1->DA1_REFGRD == cRefGrd) .AND. (nPrecoTab == 0)
						DbSelectArea("DA0")
						DA0->( DbSetOrder(1) )	//DA0_FILIAL+DA0_CODTAB
						If DA0->( DbSeek(xFilial("DA0") + cTabPad) )
							While !DA0->( Eof() ) .AND. (DA1->DA1_CODTAB == DA0->DA0_CODTAB) .AND. (nPrecoTab == 0)
								If VldDateTabPreco() // avalia se a tabela de preco eh valida.
									nPrecoTab := DA1->DA1_PRCVEN
								EndIf
								DA0->( DbSkip() )
							EndDo
						EndIf
						DA1->( DbSkip() )
					EndDo
				EndIf
			EndIf

		EndIf	
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIdentifica todas as tabelas de preco com data informada e ณ
		//ณ add. no array para ser validada depois.                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cTabela := ""
		If lTabEspCli .AND. !Empty(cCodCli) .AND. !Empty(cLoja) .AND. SA1->(DbSeek(xFilial("SA1")+cCodCli+cLoja)) .AND. !Empty(SA1->A1_TABELA)
			cTabela := SA1->A1_TABELA
		EndIf		
		DbSelectArea("DA1")
		DbSetOrder(2)//DA1_FILIAL+DA1_CODPRO+DA1_CODTAB+DA1_ITEM
		If DbSeek(xFilial("DA1") + cCodProd)
			While !DA1->(Eof()) .And. (DA1->DA1_CODPRO == cCodProd)
				DbSelectArea("DA0")
				DbSetOrder(1)//DA0_FILIAL+DA0_CODTAB
				If Empty(cTabela)
					cTabela := DA1->DA1_CODTAB
				EndIf
				If DbSeek(xFilial("DA0") + cTabela)
					While !DA0->(Eof()) .And. (cTabela == DA0->DA0_CODTAB)
    	                If (DA0->DA0_DATDE>=dDataIni) .And. ((DA0->DA0_DATATE<=dDataIni) .Or. (DA0->DA0_DATATE == CTOD(" ")))   ///// inverter
        	            	AADD(aDA0,{"DA0",DA0->DA0_CODTAB, DA0->DA0_DATDE,cCodProd})
            	        EndIf
						DA0->(DbSkip())
					EndDo						
				EndIf
				DA1->(DbSkip())
			EndDo
		EndIf  
		
		DbSelectArea("SAY")
		DbSetOrder(2) // AY_FILIAL+AY_PRODUTO
		If DbSeek(xFilial("SAY") + cCodProd)
			While !SAY->(Eof()) .And. (SAY->AY_PRODUTO == cCodProd)
				DbSelectArea("SAX")
				DbSetOrder(1) //AX_FILIAL+AX_CODIGO
				If DbSeek(xFilial("SAX") + SAY->AY_CODIGO)
					While !SAX->(Eof()) .And. (SAX->AX_CODIGO == SAY->AY_CODIGO)
    	                If (dDataIni <= SAX->AX_DATAINI)                           
        	            	AADD(aDA0,{"SAX",SAX->AX_CODIGO, SAX->AX_DATAINI,cCodProd})        //// campo produto.
            	        EndIf
						SAX->(DbSkip())
					EndDo						
				EndIf
				SAY->(DbSkip())
			EndDo
		EndIf  		
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณOrdena todas as tabelas de preco por data de, e utiliza a ณ                                                 
		//ณ primeira com data mais proxima de ser aplicada.          ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Len(aDA0) > 0 	
			aDA0 := aSort(aDA0,,,{|x,y| x[2] < y[2]})
			
			If aDA0[1][1] == "DA0"
				DbSelectArea("DA1")
				DbSetOrder(2)//DA1_FILIAL+DA1_CODTAB+DA1_CODPRO+DA1_INDLOT+DA1_ITEM
				If DbSeek(xFilial("DA1") + aDA0[1][2] + aDA0[1][4])     
					nPrecoTab := DA1->DA1_PRCVEN 		
				EndIf
			ElseIf aDA0[1][1] == "SAX"        
				DbSelectArea("SAY")
				DbSetOrder(1)//AY_FILIAL+AY_CODIGO+AY_PRODUTO     ////// INDICE MUDAR PARA (um)
				If DbSeek(xFilial("SAY") + aDA0[1][2] + aDA0[1][4])   ///// CORRIGIR TEM VIRGURLA ---EH O SINAL DE MAIS.
					nPrecoTab := SAY->AY_PRCSUG		
				EndIf			
			EndIf	
		EndIf
	EndIf	
Endif

If nModulo == 23 .And. !lNovRegDesc	
	If !Empty(AllTrim(cCodProd))
		DbSelectArea("SBI")
		DbSetOrder(1)//BI_FILIAL+BI_COD
		If DbSeek(xFilial("SBI") + cCodProd)
			nPrecoTab := SBI->BI_PRV
		EndIf
	EndIf     
Endif

Return(nPrecoTab)

//-------------------------------------------------------------------
/*{Protheus.doc} VldDateTabPreco
Avalia se a tabela de preco eh valida de acordo com a data e hora especificadas.

@author Leandro F. Dourado
@since 21/08/2012
@version P11.7
*/
//-------------------------------------------------------------------

Static Function VldDateTabPreco()
Local lRet 		:= .F.
Local cHoraAtual	:= SUBSTR(Time(), 1, 5) // Pego apenas as horas e minutos atuais.

//Caso o tipo de horario seja unico (Regra eh valida da hora inicial do primeiro dia at้ a hora final do ๚ltimo dia)	
	If DA0->DA0_TPHORA == "1" 	
	
	// Caso a data atual esteja entre a Data Inicial e a Data Final
	If dDataBase > DA0->DA0_DATDE .And. (dDataBase < DA0->DA0_DATATE .Or. Empty(DA0->DA0_DATATE)) 	
		lRet := .T.
	
	//Caso a data atual seja maior que a data inicial e a data final esteja em branco.
	ElseIf dDataBase > DA0->DA0_DATDE .AND. Empty(DA0->DA0_DATATE) 				
		lRet := .T.
	
	// Caso a Data atual seja igual a Data Inicial	
	ElseIf dDataBase == DA0->DA0_DATDE 
	
		//Se a hora atual for maior ou igual que a hora inicial
		If cHoraAtual >= DA0->DA0_HORADE 	
			lRet := .T.
		EndIf
		
	// Caso a Data atual seja igual a Data Final
	ElseIf dDataBase == DA0->DA0_DATATE 	
	
		//Se a hora atual for menor ou igual que a hora final
		If cHoraAtual <= DA0->DA0_HORATE 	
			lRet := .T.
		EndIf	
	EndIf

/* 
	Caso o tipo de horario seja recorrente (Regra valida do dia inicial ao final, somente durante os horarios
	que estiverem entre o horario inicial e o horario final).
*/	
ElseIf DA0->DA0_TPHORA == "2"
			
	// Caso a data atual seja maior ou igual a data inicial
	If dDataBase >= DA0->DA0_DATDE 
											
		// Caso a data atual seja menor ou igual a data final, ou caso a data final esteja vazia
		If dDataBase <= DA0->DA0_DATATE .OR. Empty(DA0->DA0_DATATE)	
													
			// Caso a hora atual seja maior ou igual que a hora inicial E menor ou igual que a hora final
			If cHoraAtual >= DA0->DA0_HORADE .AND. cHoraAtual <= DA0->DA0_HORATE																				
				lRet := .T.
			EndIf				
		EndIf
	EndIf													
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณRGVldTableบAutor  ณ Luiz Strele        บ Data ณ  21/06/11   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValidacao das tabelas da regra de desconto.                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ RGVldTable()                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpL1 - Existencia de todas as tabelas da regra de desc.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณLoja701                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/    
Function RGVldTable()   

Local lRet 		:= .T.  	// Retorno
Local aTable 	:= {"MB8","MB7","MB6","MB5","MB4","MB3","MB2","MEI","MEJ"}  // Array de Tabelas
Local nA		:= 0		// Contador

For nA := 1 To Len(aTable) 
	If (SELECT(aTable[nA]) == 0) .And. lRet
		lRet := CHKFILE(aTable[nA])	
	EndIf
Next nA         

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJRETRFGRDบAutor  ณ Vendas e DL        บ Data ณ  03/06/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna o codigo fixo da Grade de Produtos                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณ LjRetRfGrd( cCodProd )									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpC1 - Codigo fixo da Grade de Produtos					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณRGDesIteVlProd											  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/   
Static Function LjRetRfGrd( cCodProd )

Local cMaskProd 	:= SuperGetMV("MV_MASCGRD",,"")
Local nPos			:= 0
Local nTamCodFixo	:= 0
Local cRefGrd		:= ""

//posicao da virgula que separa os valores da mascara de grade
nPos := At(",", cMaskProd)
//obtemos a quantidade de digitos do codigo do produto fixo
nTamCodFixo	:= Val( SubStr(cMaskProd, 1, nPos) )
//obtemos o codigo do produto fixo
cRefGrd := SubStr(cCodProd, 1, nTamCodFixo)
cRefGrd := PadR( cRefGrd, TamSX3("DA1_REFGRD")[1] )

Return cRefGrd
