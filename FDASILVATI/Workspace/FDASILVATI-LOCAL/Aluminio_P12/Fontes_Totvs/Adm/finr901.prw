#INCLUDE "PROTHEUS.CH"
#INCLUDE "FINR901.CH"

#DEFINE MAX_LINHA 	   		65 //Número máximo de linhas do relatório.
#DEFINE PRIMEIRA_LINHA 		06 //Posição da primeira linha do relatório. 
#DEFINE PRIMEIRA_COLUNA 	03 //Posição da primeira coluna do relatório. 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FINR901
Relatório Analítico de Recebimento.   

@author    3174 - Valdiney V GOMES
@version   P10
@since     15/12/2010
/*/
//-------------------------------------------------------------------------------------
Function finr901() 
	Local aArea	  		:= getArea()  
	Local cAlias        := 'SE1'   
	                                   
	Private cTitulo 	:= STR0001 //"Relatório Analítico de Recebimento"
	Private m_pag   	:= 01  
	Private aReturn 	:= {"Zebrado", 2, "Administracao", 2, 2, 1,"",1}
	Private cPergunta  	:= "FINR901"   
	Private cTamanho 	:= "G"  	
	Private cFinr901Ra	:= "" 
	Private cFinr901Ser	:= ""    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria o grupo de perguntas.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    AjustaSX()	 
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exibe interface do tipo "Pergunte".³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte(cPergunta,.T.)
	wnrel := SetPrint(cAlias, cPergunta, cPergunta, @cTitulo, "", "", "", .F., {}, .F., cTamanho, ,.F. , .F., , , .F., 'COM1')
		
	If nLastKey == 27
		Set Filter To
		Return
	EndIf     
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia o processamento do relatírio³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
 	SetDefault(aReturn,cAlias)
	RptStatus({|lEnd|  finr901Regra()  },cTitulo)
	
	RestArea(aArea)
Return                    

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FINR901
Definição da lógica do relatório. 

@author    3174 - Valdiney V GOMES
@version   P10
@since     15/12/2010
/*/
//------------------------------------------------------------------------------------- 
Static Function finr901Regra()  	
	Local nColuna  	 	:= PRIMEIRA_COLUNA
	Local nLinha  	 	:= PRIMEIRA_LINHA  
	Local lNewRA 		:= .T.
	Local cCodServico	:= "" 
	Local cServico		:= ""
	Local cNumRA 		:= ""  
	Local cQuery 		:= ""   	     
	Local cAlias 		:= GetNextAlias()	  
	Local dBaixa 		 
	Local nTxMoeda 		:= 0
	   
	Local nDesc         := 0
	Local nMultaPaga    := 0
	Local nJurosPago    := 0
	Local nVlPago       := 0   
		
  	Local nTotReal	 	:= 0
	Local nTotBolsa 	:= 0
	Local nTotDesc  	:= 0
	Local nTotMulta 	:= 0
	Local nTotJuros 	:= 0
	Local nTotVlPag 	:= 0 
	
	Local nSerReal 		:= 0	
	Local nSerBolsa 	:= 0
	Local nSerDesc  	:= 0
	Local nSerMulta 	:= 0
	Local nSerJuros 	:= 0
	Local nSerVlPag 	:= 0        
				
	Private cAlunoDe 	:= mv_par01
	Private cAlunoAte	:= mv_par02    
	Private cServDe 	:= cBIStr(mv_par03)
	Private cServAte 	:= cBIStr(mv_par04)	  
	Private cVencDe		:= DToS(mv_par05)
	Private cVencAte	:= DToS(mv_par06)	 
	Private cEmissaoDe	:= DToS(mv_par07)
	Private cEmissaoAte	:= DToS(mv_par08)	 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a consulta dos dados do relaório.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT "   
	cQuery += " SE1.E1_NUMRA NUMRA, ALUNO.ALU_NOME NOME, SE1.E1_SERVICO SERVICO, SE1.E1_NUM NUMERO, SE1.E1_PARCELA PARCELA, "
	cQuery += " SE1.E1_PREFIXO PREFIXO, SE1.E1_EMISSAO EMISSAO, SE1.E1_VENCTO VENCIMENTO, SE1.E1_VENCREA VENCREA, "
	cQuery += " SE1.E1_CLIENTE CLIENTE, SE1.E1_BAIXA BAIXA, SE1.E1_VLMULTA VLMULTA, SE1.E1_VLBOLSA BOLSA, SE1.E1_DECRESC DECRESC, "
	cQuery += " SE1.E1_ACRESC ACRESC, SE1.E1_VALOR VALOR, SE1.E1_SALDO SALDO, SE1.E1_VALJUR JUROS, SE1.E1_PORCJUR PORCJUR, "
	cQuery += " SE1.E1_MOEDA MOEDA, SE1.E1_TXMOEDA TXMOEDA "
	//Calculo de Juros e Multas: SIGALOJA x SIGAFIN  - Inicio
	/*BEGINDOC
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inserido a coluna E1_TIPO para             ³
	//³realizar a chamada na funcao fajuros, para ³
	//³adequar à regra de cálculo de juros        ³
	//³do controle de lojas                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ENDDOC*/    
	cQuery += ", SE1.E1_TIPO TIPO "
	//Calculo de Juros e Multas: SIGALOJA x SIGAFIN  - Final
	cQuery += " FROM "
	cQuery += retsqlname('SE1') + " SE1 "  
	cQuery += " LEFT JOIN "
	cQuery += " INT_ALUNO ALUNO " 
	cQuery += " ON "
	cQuery += " ALUNO.ALU_NUMRA = SE1.E1_NUMRA "
	cQuery += " WHERE "
	cQuery += "	SE1.E1_FILIAL = '" 	+ xFilial('SE1') + "'"
	cQuery += " AND "	               
	cQuery += " SE1.E1_NUMRA BETWEEN '" 	+ cAlunoDe 		+ "' AND '" + cAlunoAte 	+ "'" 
	cQuery += " AND "	               
	cQuery += " SE1.E1_SERVICO BETWEEN '" 	+ cServDe 		+ "' AND '" + cServAte 		+ "'"
	cQuery += " AND "	               
	cQuery += " SE1.E1_VENCTO BETWEEN '" 	+ cVencDe 		+ "' AND '" + cVencAte 		+ "'"
	cQuery += " AND "	               
	cQuery += " SE1.E1_EMISSAO BETWEEN '" 	+ cEmissaoDe 	+ "' AND '" + cEmissaoAte 	+ "'"
	cQuery += " AND "
	cQuery += " SE1.E1_STATUS = 'B' "
	cQuery += " AND "
	cQuery += " SE1.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY "
	cQuery += " SE1.E1_NUMRA ASC, SE1.E1_SERVICO ASC, SE1.E1_PARCELA ASC, SE1.E1_VENCTO ASC "   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria workarea temporária baseada no resultset da consulta.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := ChangeQuery(cQuery)    
	iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )  

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime o primeiro cabecalho.		 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	finr901Cabec()    
	nLinha ++
	@ nLinha, nColuna	PSAY __PrtThinLine() 
	nLinha ++            
	    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime os títulos selecionados.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While (cAlias)->(!Eof())         
             	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controla a quebra de página. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nLinha > MAX_LINHA  		
			nLinha  := PRIMEIRA_LINHA
			finr901Cabec()
			nLinha ++
			@ nLinha, nColuna	PSAY __PrtThinLine() 
			nLinha ++		
		EndIf  
		 
	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Controla a totalização dos valores. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    		
        cNumRA 			:= (cAlias)->NUMRA   
        cCodServico		:= (cAlias)->SERVICO
        cServico 		:=  allTrim(ClsServName(SERVICO))
  
  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calcula os valores.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nDesc         := 0
		nMultaPaga    := 0
		nJurosPago    := 0
		nVlPago       := 0
		              
		DBSelectArea("SE5")
		SE5->( DBSetOrder(7) )
		SE5->( DBSeek(xFilial("SE5")+ (cAlias)->PREFIXO + (cAlias)->NUMERO + (cAlias)->PARCELA) )
		
		While !Eof() .and. xFilial() + (cAlias)->PREFIXO + (cAlias)->NUMERO + (cAlias)->PARCELA == SE5->E5_FILIAL + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA
			
			If SE5->E5_CLIENTE == (cAlias)->CLIENTE .And. SE5->E5_SITUACA <> "C"  			
				
				If SE5->E5_TIPODOC == "VL" .or. SE5->E5_TIPODOC == "CP" .or. SE5->E5_TIPODOC == "BA"  
					nDesc            += SE5->E5_VLDESCO 
					nMultaPaga       += SE5->E5_VLMULTA
					nJurosPago       += SE5->E5_VLJUROS
					nVlPago          += SE5->E5_VALOR 
				
				ElseIf SE5->E5_TIPODOC == "ES"
					nDesc            := nDesc		-	SE5->E5_VLDESCO
					nMultaPaga       := nMultaPaga	-	SE5->E5_VLMULTA
					nJurosPago       := nJurosPago	-	SE5->E5_VLJUROS
					nVlPago          := nVlPago		-	SE5->E5_VALOR
				EndIf
			EndIf
			
			SE5->(dbskip())
		End
 
   		dBaixa 		:= If(Empty((cAlias)->BAIXA), dDataBase, SToD((cAlias)->BAIXA) )
   		nTxMoeda 	:= If(cPaisLoc=="BRA",(cAlias)->TXMOEDA,0) 
 	  	//Calculo de Juros e Multas: SIGALOJA x SIGAFIN  - Inicio
 		nJuros 		:= faJuros( (cAlias)->VALOR, (cAlias)->SALDO, SToD((cAlias)->VENCIMENTO), (cAlias)->JUROS, (cAlias)->PORCJUR, (cAlias)->MOEDA, SToD((cAlias)->EMISSAO), dBaixa, nTxMoeda, SToD((cAlias)->BAIXA), , ,(cAlias)->PREFIXO, (cAlias)->NUMERO, (cAlias)->PARCELA, (cAlias)->TIPO)
		//Calculo de Juros e Multas: SIGALOJA x SIGAFIN  - Final
		nJuros 		:= iif(nJurosPago>0,nJurosPago,nJuros)
		
		If (dBaixa > SToD((cAlias)->VENCREA))
			nMulta := if( !Empty(( cAlias)->BAIXA ) .and. !Empty(nMultaPaga), nMultaPaga, (cAlias)->VLMULTA )
		else
			nMulta := nMultaPaga
		endif
		 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totaliza por serviço. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
		nSerReal 	+= (cAlias)->VALOR 	  
		nSerBolsa 	+= (cAlias)->BOLSA 			
		nSerDesc  	+= nDesc 	+ (cAlias)->DECRESC       
		nSerMulta 	+= nMulta                        
		nSerJuros 	+= nJuros 	+ (cAlias)->ACRESC    
		nSerVlPag 	+= nVlPago   
		 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Totaliza por aluno. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
		nTotReal 	+= (cAlias)->VALOR 	   
		nTotBolsa 	+= (cAlias)->BOLSA 			
		nTotDesc  	+= nDesc 	+ (cAlias)->DECRESC       
		nTotMulta 	+= nMulta                         
		nTotJuros 	+= nJuros 	+ (cAlias)->ACRESC    
		nTotVlPag 	+= nVlPago                       

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere os valores no relatório. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		If ( lNewRA )                
	  		@ nLinha, nColuna    		PSAY allTrim((cAlias)->NUMRA)  
			@ nLinha, nColuna + 20  	PSAY SubStr(allTrim((cAlias)->NOME), 1, 40)  
			@ nLinha, nColuna + 60 		PSAY SubStr(cServico, 1, 25)  
			
			lNewRA := .F.   
		EndIf   
		  
		@ nLinha, nColuna + 85  	PSAY allTrim((cAlias)->NUMERO) 
		@ nLinha, nColuna + 100  	PSAY allTrim((cAlias)->PARCELA)     		
		@ nLinha, nColuna + 110    	PSAY DToC(SToD((cAlias)->EMISSAO))  		 
		@ nLinha, nColuna + 125   	PSAY DToC(SToD((cAlias)->VENCIMENTO))
		@ nLinha, nColuna + 140    	PSAY finr901Format((cAlias)->VALOR) 
		@ nLinha, nColuna + 154    	PSAY finr901Format((cAlias)->BOLSA) 
		@ nLinha, nColuna + 166    	PSAY finr901Format(nDesc)	
		@ nLinha, nColuna + 178    	PSAY finr901Format(nMulta) 			
		@ nLinha, nColuna + 190   	PSAY finr901Format(nJuros)  				
		@ nLinha, nColuna + 202		PSAY finr901Format(nVlPago) 
	                                                                    	
	    nLinha++    

		(cAlias)->(dbSkip())	
			 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere a linha de subtotal por serviço.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(cCodServico == (cAlias)->SERVICO) .Or. !(cNumRA == (cAlias)->NUMRA)				
			nLinha ++ 
			
			@ nLinha, nColuna + 60   	PSAY SubStr(STR0002 + cServico, 1, 25) //"Total"
			@ nLinha, nColuna + 140		PSAY finr901Format(nSerReal) 
			@ nLinha, nColuna + 154   	PSAY finr901Format(nSerBolsa)   					
			@ nLinha, nColuna + 166    	PSAY finr901Format(nSerDesc) 	
			@ nLinha, nColuna + 178    	PSAY finr901Format(nSerMulta) 				
			@ nLinha, nColuna + 190   	PSAY finr901Format(nSerJuros) 			
			@ nLinha, nColuna + 202		PSAY finr901Format(nSerVlPag) 
			
			nLinha ++      
			
			nSerReal	:= 0
			nSerBolsa 	:= 0
			nSerDesc  	:= 0
			nSerMulta 	:= 0
			nSerJuros 	:= 0
			nSerVlPag 	:= 0
		EndIf		 
  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere a linha de totalização dos valores.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(cNumRA == (cAlias)->NUMRA)				
			lNewRA := .T.
						
			nLinha ++ 
			
			@ nLinha, nColuna + 60   	PSAY allTrim(STR0003) //"Total do Aluno"
			@ nLinha, nColuna + 140		PSAY finr901Format(nTotReal) 
			@ nLinha, nColuna + 154    	PSAY finr901Format(nTotBolsa)   					
			@ nLinha, nColuna + 166    	PSAY finr901Format(nTotDesc)  	
			@ nLinha, nColuna + 178    	PSAY finr901Format(nTotMulta)  				
			@ nLinha, nColuna + 190   	PSAY finr901Format(nTotJuros) 				
			@ nLinha, nColuna + 202		PSAY finr901Format(nTotVlPag) 	
					
			nLinha ++
		   
			@ nLinha, nColuna	PSAY __PrtThinLine()   
				
			nLinha ++ 

			nTotReal 	:= 0			
			nTotBolsa 	:= 0
			nTotDesc  	:= 0
			nTotMulta 	:= 0
			nTotJuros 	:= 0
			nTotVlPag 	:= 0 
		EndIf	 
	EndDo      
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exibe o relatorio em tela caso a impressão seja em disco.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If aReturn[5] = 1
	   	Set Device to Screen
	   	Set Printer To 
	   	dbCommitAll()
	   	OurSpool(wnrel)
	Endif
	
	Ms_Flush() 	
Return 
     
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FINR901
Definição do cabeçalho de colunas do reltório. 

@author    3174 - Valdiney V GOMES
@version   P10
@since     15/12/2010
/*/
//-------------------------------------------------------------------------------------    
Static Function finr901Cabec()  
	Local nLinha 	:= PRIMEIRA_LINHA
	Local nColuna 	:= PRIMEIRA_COLUNA	 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o cabeçalho padrão. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Cabec(cTitulo, '', '', cPergunta, cTamanho, 15)  
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o cabeçalho de coluna. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ nLinha, nColuna    		PSAY alltrim("RA")   			
	@ nLinha, nColuna + 20  	PSAY alltrim(STR0004) //"Nome"     		40 Posições   
	@ nLinha, nColuna + 60  	PSAY alltrim(STR0005) //"Serviço"   	25 Posições 
	@ nLinha, nColuna + 85 		PSAY alltrim(STR0006) //"Título"    	15 Posições 
	@ nLinha, nColuna + 100 	PSAY alltrim(STR0007) //"Parcela"   	10 Posições 
	@ nLinha, nColuna + 110    	PSAY alltrim(STR0008) //"Emissão"		15 Posições
	@ nLinha, nColuna + 125    	PSAY alltrim(STR0009) //"Vencimento" 	15 Posições
	@ nLinha, nColuna + 143   	PSAY alltrim(STR0010) //"Valor"       	12 Posições
	@ nLinha, nColuna + 157   	PSAY alltrim(STR0011) //"Bolsa"       	12 Posições
	@ nLinha, nColuna + 169   	PSAY alltrim(STR0012) //"Desconto" 		12 Posições
	@ nLinha, nColuna + 181   	PSAY alltrim(STR0013) //"Multa"	    	12 Posições
	@ nLinha, nColuna + 193   	PSAY alltrim(STR0014) //"Juros" 	   	12 Posições 
	@ nLinha, nColuna + 205		PSAY alltrim(STR0015) //"Valor Pago" 	12 Posições
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FINR901
Consulta padrão de alunos (INT_ALUNO)

@author    3174 - Valdiney V GOMES
@version   P10
@since     15/12/2010
/*/
//------------------------------------------------------------------------------------- 
Function finr901Alu()
	Local cQuery 	:= "" 
	Local aIndices 	:= {}
	Local aHeader 	:= {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a query da consulta padrao	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT " 
	cQuery += " ALUNO.ALU_NUMRA RA, ALUNO.ALU_NOME NOME "
	cQuery += " FROM "
	cQuery += " INT_ALUNO ALUNO "   
	    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta os indices da consulta³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aIndices,{"RA"		,"RA"}) 	//"RA"
	aAdd(aIndices,{"NOME"	,STR0004}) 	//"Nome"   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a aHeader da consulta³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aHeader,{"RA"		,"RA"		,"@!"		,20	,0	,"AlwaysTrue()"	,"€€€€€€€€€€€€€€ ","C","","V"}) //"RA"
	Aadd(aHeader,{STR0004	,"NOME"		,"@!"		,45	,0	,"AlwaysTrue()"	,"€€€€€€€€€€€€€€ ","C","","V"}) //"Nome"   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a consulta padrao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oConsulta:=ClsIntSxb():New()
	oConsulta:cTitle 		:= STR0017 		//"Alunos
	oConsulta:cQuery 		:= cQuery		//Query dos dados a serem apresentados
	oConsulta:aIndex 		:= aIndices		//Indices disponiveis (deve usar os mesmos campos da query)
	oConsulta:aHeader 		:= aHeader      //Header da grid presente consulta (deve usar os mesmos campos da query)
	oConsulta:aReturn		:= {"RA"}  		//Campos de retorno da consulta (deve usar os mesmos campos da query)
	oConsulta:lDataBaseRM 	:= .F.			//Indica se a query eh executada na base do protheus ou da RM
	oConsulta:Show()       
	                           
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta o retorno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(oConsulta:aRetSXB) > 0
		cFinr901Ra := oConsulta:aRetSXB[1]
	EndIf	
Return .t. 
      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FINR901
Consulta padrão de serviços (SSERVICO)

@author    3174 - Valdiney V GOMES
@version   P10
@since     15/12/2010
/*/
//------------------------------------------------------------------------------------- 
Function finr901Ser()
	Local cQuery 	:= "" 
	Local aIndices 	:= {}
	Local aHeader 	:= {}
	Local cEmp		:= substr(SM0->M0_CODIGO,2,1) 
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a query da consulta padrao	³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT " 
	cQuery += " SERVICO.CODSERVICO CODIGO, SERVICO.NOME NOME " 
	cQuery += " FROM " 
	cQuery += " SSERVICO SERVICO "
	cQuery += " WHERE "	
	cQuery += " SERVICO.CODCOLIGADA = '" + cEmp + "'"
		   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta os indices da consulta³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aIndices,{"CODIGO"		, STR0016}) //"Código"
	aAdd(aIndices,{"NOME"		, STR0004}) //"Nome"   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a aHeader da consulta³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Aadd(aHeader,{STR0016		,"CODIGO"		,"@!"		,10	,0	,"AlwaysTrue()"	,"€€€€€€€€€€€€€€ ","C","","V"}) //"Código"
	Aadd(aHeader,{STR0004		,"NOME"			,"@!"		,45	,0	,"AlwaysTrue()"	,"€€€€€€€€€€€€€€ ","C","","V"}) //"Nome"   
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a consulta padrao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oConsulta:=ClsIntSxb():New()
	oConsulta:cTitle 		:= STR0018		//"Servicos"
	oConsulta:cQuery 		:= cQuery		//Query dos dados a serem apresentados
	oConsulta:aIndex 		:= aIndices		//Indices disponiveis (deve usar os mesmos campos da query)
	oConsulta:aHeader 		:= aHeader      //Header da grid presente consulta (deve usar os mesmos campos da query)
	oConsulta:aReturn		:= {"CODIGO"}  	//Campos de retorno da consulta (deve usar os mesmos campos da query)
	oConsulta:lDataBaseRM 	:= .T.			//Indica se a query eh executada na base do protheus ou da RM
	oConsulta:Show()    
	                              
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta o retorno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(oConsulta:aRetSXB) > 0
		cFinr901Ser := oConsulta:aRetSXB[1]
	EndIf	
Return .t. 
    
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FINR901
Formata e alinha os valores numéricos.

@author    3174 - Valdiney V GOMES
@version   P10
@since     15/12/2010
/*/
//-------------------------------------------------------------------------------------           
Static Function finr901Format(cValor)     
	Local cRet 			:= ""
	Local cFormatado 	:= ""
	
	cFormatado 	:=  alltrim(Transform(cValor	,"@E 999,999.99"))                            
    cRet 		:= Replicate(" ",10 - len(cFormatado)) + cFormatado
Return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} FINR901
Inclusão de perguntas e consulta padrão no dicionário de dados. 

@author    3174 - Valdiney V GOMES
@version   P10
@since     15/12/2010
/*/
//-------------------------------------------------------------------------------------           
Static Function AjustaSX()  
	Local aRegs 	:= {}
	Local i 		:= 0
	Local j 		:= 0 
	Local aCampos 	:= {}

	If !SX1->(dbSeek(cPergunta))  
	
		aAdd(aRegs,{cPergunta, "01","Aluno de ?"		,"De Alumno ?"		,"From Student ?"	, "mv_ch1"   , "C",15	,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","FRA_RM",""}) 
		aAdd(aRegs,{cPergunta, "02","Aluno ate ?"		,"A Alumno ?"		,"To Student ?"		, "mv_ch2"   , "C",15	,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","FRA_RM" ,""}) 
		aAdd(aRegs,{cPergunta, "03","Servico De ?"		,"De Servicio ?"	,"From service ?"	, "mv_ch3"   , "C",10	,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","FRS_RM" ,""}) 
		aAdd(aRegs,{cPergunta, "04","Servico Ate ?"		,"A Servicio ?"		,"To service ?"		, "mv_ch4"   , "C",10	,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","FRS_RM" ,""}) 
		aAdd(aRegs,{cPergunta, "05","Vencimento de ?"	,"De Vencimiento ?"	,"From due date ?"	, "mv_ch5"   , "D",8	,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","" ,""}) 
		aAdd(aRegs,{cPergunta, "06","Vencimento ate ?"	,"A Vencimiento ?"	,"To due date ?"	, "mv_ch6"   , "D",8	,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","" ,""}) 
		aAdd(aRegs,{cPergunta, "07","Emissao de ?"		,"De Emision ?"		,"From issue date ?", "mv_ch7"   , "D",8	,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","" ,""}) 
		aAdd(aRegs,{cPergunta, "08","Emissao ate ?"		,"A Emision ?"		,"To issue date ?"	, "mv_ch8"   , "D",8	,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","" ,""}) 
					
		dbSelectArea("SX1")
		SX1->(dbSetOrder(1))   
		
		For i:=1 to Len(aRegs)
			RecLock("SX1",.T.)
			For j:=1 to FCount()
				If j <= Len(aRegs[i])
					FieldPut(j,aRegs[i,j])
				Endif
			Next
			SX1->(MsUnlock())
		Next  
	Endif  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria a consulta padrao FRA_RM (Alunos). ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SXB')
	SXB->(dbSetOrder(1))
	if SXB->(!dbSeek('FRA_RM'))
		aCampos := {}
		aAdd( aCampos, {'FRA_RM',"1","01","RE", "Aluno" 			,"Alumno" 		    ,"Student" 		 	,"SE1"           		," "} )
		aAdd( aCampos, {'FRA_RM',"2","01","01","" 					,"" 				,""  				,"finr901Alu()"	   		," "} )
		aAdd( aCampos, {'FRA_RM',"5","01","  ",""          			,"" 	         	,""          		,"cFinr901Ra" 	   		," "} )

		
		For i := 1 to len(aCampos)
			SXB->( Reclock("SXB", .T.) )
			SXB->XB_ALIAS   := aCampos[i, 1]
			SXB->XB_TIPO    := aCampos[i, 2]
			SXB->XB_SEQ     := aCampos[i, 3]
			SXB->XB_COLUNA  := aCampos[i, 4]
			SXB->XB_DESCRI  := aCampos[i, 5]
			SXB->XB_DESCSPA := aCampos[i, 6]
			SXB->XB_DESCENG := aCampos[i, 7]
			SXB->XB_CONTEM  := aCampos[i, 8]
			SXB->XB_WCONTEM := aCampos[i, 9]
			SXB->(MsUnlock())
		Next i
	endif    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria a consulta padrao FRS_RM (Serviços). ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SXB')
	SXB->(dbSetOrder(1))
	if SXB->(!dbSeek('FRS_RM'))
		aCampos := {}
		aAdd( aCampos, {'FRS_RM',"1","01","RE", "Serviço" 			,"Servicio" 		,"Service" 		 	,"SE1"           		," "} )
		aAdd( aCampos, {'FRS_RM',"2","01","01","" 					,"" 				,""  				,"finr901Ser()"	   		," "} )
		aAdd( aCampos, {'FRS_RM',"5","01","  ",""          			,"" 	         	,""          		,"cFinr901Ser" 	   		," "} )

		
		For i := 1 to len(aCampos)
			SXB->( Reclock("SXB", .T.) )
			SXB->XB_ALIAS   := aCampos[i, 1]
			SXB->XB_TIPO    := aCampos[i, 2]
			SXB->XB_SEQ     := aCampos[i, 3]
			SXB->XB_COLUNA  := aCampos[i, 4]
			SXB->XB_DESCRI  := aCampos[i, 5]
			SXB->XB_DESCSPA := aCampos[i, 6]
			SXB->XB_DESCENG := aCampos[i, 7]
			SXB->XB_CONTEM  := aCampos[i, 8]
			SXB->XB_WCONTEM := aCampos[i, 9]
			SXB->(MsUnlock())
		Next i
	endif 
Return