#Include 'Protheus.ch'
#Include 'COS151.ch'

#Define _Entrada 	0   
#Define _Saida 		1          
//Define dos tipos de Produtos
#Define _CV 			2
#Define _A 			3
#Define _SP 			4
#Define _M			5
#Define _I			6
//Defines das Colunas dos arrays
#DEFINE _TIPO			7
#Define _CEDULA		1
#Define _NOMBRE		2
#Define _MONTO 		3
#Define _CODIGO		4
#Define _Fornece 	1
#Define _Produto 	2
#Define _Total 		3

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³COSA151   ³ Autor ³Everton Mateus Fernandes³ Data ³23.09.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exporta dados de notas de compra e venda para o Excel.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Function COSA151()  
/*Tabelas utilizadas: SF1, SD1, SA1, SA2, SB1, SF2, SD2*/

LOCAL aAreaSF1   	:= SF1->(GetArea())
LOCAL aAreaSD1   	:= SD1->(GetArea())
LOCAL aAreaSF2  	:= SF2->(GetArea())
LOCAL aAreaSD2  	:= SD2->(GetArea())
LOCAL aAreaSA2  	:= SA2->(GetArea())
LOCAL cAliasSF1 	:= "SF1"
LOCAL cQuery
LOCAL cFile 		:= ""
LOCAL cTipo			:= ""
LOCAL nX, nY 
LOCAL aCampos 		:= Array(5,2)  
LOCAL aSoma 		:= {}
LOCAL aDados 		:= {}
Local nTamEsp		:= TamSX3("D2_ESPECIE")[1]

//------------------------------
//---Monta o array dos campos---
//------------------------------
aCampos[1] := {"CEDULA",10}
aCampos[2] := {"NOMBRE",60}
aCampos[3] := {"MONTO",13}
aCampos[4] := {"CODIGO",2}  
aCampos[5] := {"TIPO",1}  
cQuery        := "" 

                         
//----------------------------------                                              
//Exibe as perguntas do grupo COS151
//----------------------------------
IF Pergunte("COS151",.T.)
	
	//----------------------------------------------------------------
	//Realiza a consulta das notas e agrupa por Fornecedor e Conceito 
	//----------------------------------------------------------------
	#IFDEF TOP
		cAliasSF1 := "SF1TMP"          
		//NOTAS DE ENTRADA
		cQuery	  := "  SELECT A2_CGC CEDULA, A2_NOME NOMBRE, SUM(D1_TOTAL) MONTO, B1_CONCEPT CODIGO, 0 TIPO, A2_COD FORNECEDOR FROM"
		cQuery	  += "  " + RetSqlName('SB1') + " inner join " + RetSqlName('SD1') + " on D1_COD=B1_COD inner join " + RetSqlName('SA2') + " on D1_FORNECE=A2_COD"
		cQuery	  += "   WHERE D1_FILIAL   = '" + xFilial('SF1')+ "'"
		cQuery	  += "  	AND D1_DTDIGIT between '" + Dtos(mv_par01) + "' and  '" + Dtos(mv_par02) + "'"
		cQuery	  += "  	AND D1_TIPO = 'N' "
		cQuery	  += "		AND " + RetSqlName('SB1') +  ".D_E_L_E_T_  = ' '"
		cQuery	  += "		AND " + RetSqlName('SA2') +  ".D_E_L_E_T_  = ' '"
		cQuery	  += "   GROUP BY A2_CGC, A2_COD, A2_NOME, B1_CONCEPT" 
		dbUseArea ( .T., "TOPCONN", TCGENQRY(,,cQuery), cAliasSF1, .F., .T.)
		
		//-------------------------
		//Realiza o filtro	
		//-------------------------
		While (cAliasSF1)->(!Eof())
			If ((cAliasSF1)->CODIGO = "CV" .and. (cAliasSF1)->MONTO > 2500) .or. ((cAliasSF1)->CODIGO != "CV" .and. (cAliasSF1)->MONTO > 50000)  
				aadd(aDados,{(cAliasSF1)->CEDULA,(cAliasSF1)->NOMBRE,(cAliasSF1)->MONTO,(cAliasSF1)->CODIGO,(cAliasSF1)->TIPO, (cAliasSF1)->FORNECEDOR})
			Endif
			(cAliasSF1)->(DbSkip())
		EndDo	
		(cAliasSF1)->(dbCloseArea())     
		
	#ELSE 
		//-----------------------------
		//Indica os indices das tabelas
		//-----------------------------
		SD1->(DbSetOrder(12)) //Itens Nota de Entrada -> Filial + Data Digit. + Tipo
		SD2->(DbSetOrder(12)) //Itens Nota de Saída   -> Filial + Data Emissao
		SB1->(DbSetOrder(1))  //Produtos 			  -> Filial + Codigo
		SA1->(DbSetOrder(1))  //Clientes			  -> Filial + Codigo
		SA2->(DbSetOrder(1))  //Fornecedores		  -> Filial + Codigo
	
		//----------------------------------------------
		//Seleciona todas as notas de entrada no período
		//----------------------------------------------
		SD1->(DbSeek(xFilial('SD1') + dtos(Iif( (SD1->D1_DTDIGIT>=MV_PAR01 .AND. SD1->D1_DTDIGIT<=MV_PAR02) + 'N',/*.T.*/ SD1->D1_DTDIGIT, /*.F.*/'01/01/1950'/*Endif*/) /*dtos*/)/*dbSeek*/),.T./*SD1*/ )
	
		//-------------------------
		//Enquanto houver notas    
		//-------------------------
		While !SD1->(Eof()) .and.;  //Enquanto houver notas
						 xFilial( 'SD1') + dtos(	Iif(;
	 									(SD1->D1_DTDIGIT>=MV_PAR01 .AND. SD1->D1_DTDIGIT<=MV_PAR02),;
					 					/*.T.*/ SD1->D1_DTDIGIT,;
	 									/*.F.*/'01/01/1950';
	 							/*Endif*/);
					 		 /*dtos*/);
	 		 				 ==; //E a nota atender ao filtro
							(SD1->D1_FILIAL + dtos(	Iif( ;
										(SD1->D1_DTDIGIT>=MV_PAR01 .AND. SD1->D1_DTDIGIT<=MV_PAR02),;
										/*.T.*/ SD1->D1_DTDIGIT, ;
										/*.F.*/'01/01/1950';
								/*Endif*/);
							/*dtos*/);
		  				/*==*/)        
		  				
			//----------------------------------------------------
	   		//Procura o produto da nota e acumula o valor do item
	   		//----------------------------------------------------
	   		If SB1->(DbSeek(xFilial('SB1') + SD1->D1_COD))   
				
				//Se já existe uma ocorrencia do produto no array
	   			nPos:= aScan(aDados,{|x| x[4]  == SB1->B1_CONCEPT .and.  x[5]  == _Entrada .and. x[6]  == SD1->D1_FORNECE})
	
				//Se nao houver adiciona no array [CEDULA][NOMBRE][MONTO][CODIGO][ENTRADA][COD FORNECEDOR]
		    	If nPos == 0 
	    	  		If SA2->(DbSeek(xFilial('SA2') + SD1->D1_FORNECE))
	        			aAdd(aDados, {SA2->A2_CGC, SA2->A2_NOME, SD1->D1_TOTAL,SB1->B1_CONCEPT, _Entrada,SD1->D1_FORNECE})
	        		EndIf
		        Else //Senao, acrescenta o valor do item na coluna MONTO
	    		   	aDados[nPos,3]+= SD1->D1_TOTAL
	        	Endif
		        SD1->(dbskip())
	     	Endif
		EndDo	
	
		//--------------------------------------------
		//Seleciona todas as notas de saída no período
		//--------------------------------------------
		SD2->(DbSeek(xFilial('SD2') + dtos(Iif( (SD2->D2_EMISSAO>=MV_PAR01 .AND. SD2->D2_EMISSAO<=MV_PAR02 + 'N'),/*.T.*/ SD2->D2_EMISSAO, /*.F.*/'01/01/1950'/*Endif*/) /*dtos*/)/*dbSeek*/),.T./*SD2*/ )
	
		//-------------------------
		//Enquanto houver notas    
		//-------------------------
		While !SD2->(Eof()) .and. ; //Enquanto houver notas
							xFilial( 'SD2') + dtos(	Iif(;
	 									(SD2->D2_EMISSAO>=MV_PAR01 .AND. SD2->D2_EMISSAO<=MV_PAR02),;
					 					/*.T.*/ SD2->D2_EMISSAO,;
	 									/*.F.*/'01/01/1950';
	 							/*Endif*/);
					 		 /*dtos*/);
	 		 				 ==; //E a nota atender ao filtro
							(SD2->D2_FILIAL + dtos(	Iif( ;
										(SD2->D2_EMISSAO>=MV_PAR01 .AND. SD2->D2_EMISSAO<=MV_PAR02),;
										/*.T.*/ SD2->D2_EMISSAO, ;
										/*.F.*/'01/01/1950';
								/*Endif*/);
							/*dtos*/);
		  				/*==*/)        
		  				
	   		//----------------------------------------------------
	   		//Procura o produto da nota e acumula o valor do item
	   		//----------------------------------------------------
	   		If SB1->(DbSeek(xFilial('SB1') + SD2-> D2_COD))   
	
				//Verifica se já existe uma ocorrencia do produto no array 
				nPos:= aScan(aDados,{|x| x[4]  == SB1->B1_CONCEPT .and.  x[5]  == _Saida .and. x[6]  == SD2->D2_CLIENTE})
		
				//Se nao houver adiciona no array [CEDULA][NOMBRE][MONTO][CODIGO][ENTRADA][COD FORNECEDOR]
		    	If nPos == 0 
	    	  		If SA1->(DbSeek(xFilial('SA1') + SD2->D2_CLIENTE))
	        			aAdd(aDados, {SA1->A1_CGC, SA1->A1_NOME, SD2->D2_TOTAL,SB1->B1_CONCEPT, _Saida,SD2->D2_CLIENTE})
	        		EndIf
		        Else //Senao, acrescenta o valor do item na coluna MONTO
	    		   	aDados[nPos,3]+= SD2->D2_TOTAL
	        	Endif
		        SD2->(dbskip())         
	     	Endif
		EndDo
		
		//-------------------------
		//Realiza o filtro         
		//-------------------------
		nX := 1
	    WHILE  nX <= Len(aDados)
			If (aDados[nX,4] = "CV" .and. aDados[nX,3] <= 2500) .or. (aDados[nX,4] != "CV" .and. aDados[nX,3] <= 50000)  
				aDel(aDados, nX)  
				aSize(aDados, len(aDados)-1)
			else
				nX+=1
			Endif
		ENDDO 
	
		//----------------------------------------
		//Restaura as areas das tabelas utilizadas
		//----------------------------------------
		RestArea(aAreaSA2)
		RestArea(aAreaSD1)           	
		RestArea(aAreaSF1)
	  	RestArea(aAreaSD2)           	
		RestArea(aAreaSF2)
	#ENDIF              
	
	C151Vendas(@aDados)
	
	//mensagem
	If Empty(aDados)
		MsgAlert(OemToAnsi(STR0003)/*"Não existem dados a serem exportados!"*/,OemToAnsi(STR0004)/*"Atenção!"*/)
	else
		//Abre a tela para o usuário informar o local e nome do arquivo
		cFile := cGetFile('Arquivo TXT|*.TXT','Salvar...',1,'C:\',.F.,GETF_LOCALFLOPPY+GETF_LOCALHARD,.F.)
		//Chama a função para gerar o .TXT
		if AllTrim(cFile)<>""
			msAguarde(C151GerArq(cFile, aCampos, aDados),OemToAnsi(STR0001)/*"Aguarde o termino da geração do arquivo."*/,OemToAnsi(STR0002)/*"Gerando arquivo..."*/)
		endif
	Endif
EndIf//Fim do Pergunte()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³C151GerArq ³ Autor³Everton Mateus Fernandes³ Data ³28.09.2011³±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exporta para TXT                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 : Array com dados                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/               

Static Function C151GerArq(cFile, aCampos, aDados)
Local aArea		:= GetArea()                 	// retorna ambiente anterior
Local nY		:= 0                            // auxiliar do for
Local nX        := 0                            // auxiliar do for
Local cBuffer   := ""                           // recebe as variaveis de valores
Local nHandle   := 0
Local xValor    := Nil                          // Variável que receberá o que será incluído em cada linha 
Local Ext		:=".TXT"						// Extenção do arquivo


//-------------------------------------------------------
//inclui a extensão, caso o usuario nao tenha colocado
//-------------------------------------------------------
if SubStr(Upper(cFile),len(cFile)-3,4)<>Upper(Ext)
	cFile+=lower(Ext)
endif
//----------------------
//Tenta criar o arquivo
//----------------------
If (nHandle := FCreate(cFile)) > 0		
	//------------------------------------
 	//Insere os dados no arquivo
    //aDados{[CEDULA][NOMBRE][MONTO][CODIGO][0/1]} 0=entrada; 1=saida
    //------------------------------------
	For nX := 1 To Len(aDados)
		For nY := 1 to Len(aCampos) - 2
			xValor := aDados[nX][nY]
			//Incluis " " a direita quando necessário.
			xValor := Substr(PadR(xValor,aCampos[nY][2]," "),1,aCampos[nY][2])
		    //Remove as aspas da string
		    cBuffer += xValor
		Next nY                 
		//Inclui o tipo do produto
		if aDados[nX][nY]=="CV" 
			if aDados[nX][nY+1]==_Entrada
				xValor := "C"
			elseif aDados[nX][nY+1]==_Saida
				xValor := "V"
			endif
		else
			xValor := aDados[nX][nY]
		endif
	  	//Concatena a string
	  	cBuffer += xValor
		//Indicador de nova linha
		cBuffer += CRLF
	Next nX	        
        
	//inclui os dados no arquivo
	FWrite(nHandle, cBuffer)
	FClose(nHandle)

	MsgAlert(OemToAnsi(STR0005)/*"Arquivo Gerado com sucesso!"*/)
Else
	MsgStop(OemToAnsi(STR0006)/*"Erro na criacao do arquivo na estacao local. Contate o administrador do sistema"*/) 
EndIf	

RestArea(aArea)
Return


/*
ExpA1 - Array com informações de Vendas
[n,1] - Cédula do Cliente                                 
[n,2] - Razão Social                                       
[n,3] - Valor Total Para o Cliente
[n,4] - "V" (Fixo "V") Conceito Venda                      
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³C151Vendas³ Autor ³Vendas & CRM           ³ Data ³17.11.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera informacoes para o conceito "V" - Vendas               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array que deverá ser alimentada com informacoes    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/               
Static Function C151Vendas(aDados)

Local aArea		:= GetArea()	
Local aEspD2		:= {'NF','NDC','NCE'}		// Especies de Documentos de SD2
Local aEspD1		:= {'NDE','NCC'}			// Especies de Documentos de SD1 
Local aTamEsp		:= TamSX3("D2_ESPECIE")
Local aTamVlr		:= TamSX3("D2_TOTAL")
Local nTamVlr1	:= aTamVlr[1]
Local nTamVlr2	:= aTamVlr[2]
Local cCliente	:= ""	
Local cLoja		:= ""
Local cDocSerie	:= ""
Local cFilter		
Local nX
Local cAlias
Local aStru
Local cArqTrab
Local cNomeInd
		
#IFDEF TOP
	For nX := 1 To Len(aEspD2)		
		aEspD2[nX] := PadR(aEspD2[nX],aTamEsp[1])
	Next nX	
	
	For nX := 1 To Len(aEspD1)		
		aEspD1[nX] := PadR(aEspD1[nX],aTamEsp[1])
	Next nX	
	
	
	cAlias	:= GetNextAlias()
	  
	BeginSQL alias cAlias
	
		COLUMN MONTO AS NUMERIC(nTamVlr1,nTamVlr2)

		SELECT
			A1_COD CLIENTE,
			A1_LOJA LOJA,
			A1_CGC CEDULA,
			A1_NOME NOMBRE,
			SUM(D2_TOTAL * F2_TXMOEDA) MONTO,
			D2_ESPECIE ESPECIE,
			B1_CONCEPT CODIGO			
		FROM
			%table:SD2% SD2
		JOIN
			%table:SA1% SA1 ON (SA1.A1_COD=SD2.D2_CLIENTE AND SA1.A1_LOJA=SD2.D2_LOJA)
		JOIN
			%table:SB1% SB1 ON (SB1.B1_COD=SD2.D2_COD)
		JOIN
			%table:SF2% SF2 ON (
									SF2.F2_DOC=SD2.D2_DOC 
									AND
									SF2.F2_SERIE=SD2.D2_SERIE
									AND
									SF2.F2_CLIENTE=SD2.D2_CLIENTE
									AND
									SF2.F2_LOJA=SD2.D2_LOJA
									AND
									SD2.D2_ESPECIE=SF2.F2_ESPECIE									
									)				
		WHERE
			SD2.D2_EMISSAO BETWEEN %exp:Dtos(mv_par01)% AND %exp:Dtos(mv_par02)%
			AND
			(
				SD2.D2_ESPECIE=%exp:aEspD2[1]%
				OR
				SD2.D2_ESPECIE=%exp:aEspD2[2]%
				OR
				SD2.D2_ESPECIE=%exp:aEspD2[3]%
			)
			AND
			SD2.D2_FILIAL = %xfilial:SD2% 		
			AND
			SD2.%notDel%
			AND
			SA1.%notDel%
			AND
			SB1.%notDel%
		GROUP BY A1_COD,A1_LOJA,A1_CGC,A1_NOME,D2_ESPECIE,B1_CONCEPT
		
		UNION ALL
		
		SELECT
			A1_COD CLIENTE,
			A1_LOJA LOJA,
			A1_CGC CEDULA,
			A1_NOME NOMBRE,
			SUM(D1_TOTAL * F1_TXMOEDA) MONTO,
			D1_ESPECIE ESPECIE,
			B1_CONCEPT CODIGO
		FROM
			%table:SD1% SD1
		JOIN
			%table:SA1% SA1 ON (SA1.A1_COD=SD1.D1_FORNECE AND SA1.A1_LOJA=SD1.D1_FORNECE)
		JOIN
			%table:SB1% SB1 ON (SB1.B1_COD=SD1.D1_COD)
		JOIN
			%table:SF1% SF1 ON (
									SF1.F1_DOC=SD1.D1_DOC 
									AND
									SF1.F1_SERIE=SD1.D1_SERIE
									AND
									SF1.F1_FORNECE=SD1.D1_FORNECE
									AND
									SF1.F1_LOJA=SD1.D1_LOJA
									AND
									SD1.D1_ESPECIE=SF1.F1_ESPECIE									
									)				
		WHERE
			SD1.D1_EMISSAO BETWEEN %exp:Dtos(mv_par01)% AND %exp:Dtos(mv_par02)%
			AND
			(
				SD1.D1_ESPECIE=%exp:aEspD1[1]%
				OR
				SD1.D1_ESPECIE=%exp:aEspD1[2]%
			)
			AND
			SD1.D1_FILIAL = %xfilial:SD1% 		
			AND
			SD1.%notDel%
			AND
			SA1.%notDel%
			AND
			SB1.%notDel%
		GROUP BY A1_COD,A1_LOJA,A1_CGC,A1_NOME,D1_ESPECIE,B1_CONCEPT		
		
		ORDER BY CLIENTE,LOJA,ESPECIE 		
	
	EndSQL	
	
	DbSelectArea(cAlias)	
	
#ELSE
	
	aStru := {}
	AADD(aStru,{ "CLIENTE"	,"C", TamSX3("A1_COD")[1]		, 0				})
	AADD(aStru,{ "LOJA"		,"C", TamSX3("A1_LOJA")[1]		, 0				})
	AADD(aStru,{ "CEDULA"		,"C", TamSX3("A1_CGC")[1]		, 0				})
	AADD(aStru,{ "NOMBRE"		,"C", TamSX3("A1_NOME")[1]		, 0				})
	AADD(aStru,{ "MONTO"		,"N", aTamVlr[1]					, aTamVlr[2]	})
	AADD(aStru,{ "ESPECIE"	,"C", aTamEsp[1]					, 0				})
	AADD(aStru,{ "CODIGO"		,"C", TamSX3("B1_CONCEPT")[1]	, 0				})	
	
	cAlias		:= GetNextAlias()
	cArqTrab	:= CriaTrab(, .F.)
	cNomeInd	:= cArqTrab
		 
	dbCreate( cArqTrab, aStru )
	dbUseArea(.T.,,cArqTrab,cAlias, .F., .F.)
		
    dbCreateIndex( cNomeInd, "CLIENTE+LOJA",;
	    					 { || CLIENTE+LOJA})	
	    					 
	(cAlias)->( dbSetIndex(cNomeInd+".cdx"))
		    					 				    					 		
	DbSelectArea("SA1")
	DbSelectAreA("SB1")
	DbSelectArea("SF2")		

	cFilter := ""	
		
	For nX := 1 To Len(aEspD2)
		cFilter += Iif(nX == 1,""," .OR. ")+"SD2->D2_ESPECIE == "+'"'+ PadR(aEspD2[nX],aTamEsp[1])+'"' 
	Next nX	
	
	DbSelectArea("SD2")
	DbSetOrder(5)	
	DbGoTop()	
	MsSeek(Xfilial("SD2")+Dtos(mv_par01),.T.)
	
	nIn := 0
	nOut:= 0
	
	//Filtra primeiro Docs de Saída.
	While ! SD2->(EOF()) 
	
		If !((Dtos(D2_EMISSAO) >= Dtos(mv_par01) .AND. Dtos(D2_EMISSAO) <= Dtos(mv_par02)) .AND. ( &cFilter ))
			SD2->(DbSkip())    
			Loop
		EndIf		
		
		//Posiciona F2, A1, B1
		If cCliente+cLoja <> SD2->D2_CLIENTE+SD2->D2_LOJA .OR. cDocSerie <> SD2->D2_DOC+SD2->D2_SERIE 
			SF2->(DbSetOrder(1))	
			SF2->(MsSeek(Xfilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA))
		EndIf
		
		If cCliente+cLoja <> SD2->D2_CLIENTE+SD2->D2_LOJA
			SA1->(DbSetOrder(1))
			SA1->(MsSeek(Xfilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA))
		EndIf		
		
		SB1->(DbSetOrder(1))
		SB1->(MsSeek(Xfilial("SB1")+SD2->D2_COD))
		
		//Insert em arquivo temporário
		DbSelectArea(cAlias)
		
		RecLock(cAlias,.T.)
		
		(cAlias)->CLIENTE	:= SA1->A1_COD
		(cAlias)->LOJA	:= SA1->A1_LOJA
		(cAlias)->CEDULA	:= SA1->A1_CGC
		(cAlias)->NOMBRE	:= SA1->A1_NOME
		(cAlias)->MONTO	:= (SD2->D2_TOTAL*SF2->F2_TXMOEDA)
		(cAlias)->ESPECIE	:= SD2->D2_ESPECIE
		(cAlias)->CODIGO	:= SB1->B1_CONCEPT						
		nIn += (cAlias)->MONTO
		MsUnlock()

		cCliente	:= SD2->D2_CLIENTE
		cLoja		:= SD2->D2_LOJA
		cDocSerie	:= SD2->D2_DOC + SD2->D2_SERIE	
		
		DbSelectArea("SD2")
		DbSkip()								
		
	End	
	
	cFilter	:= ""	
	cDocSerie	:= ""
		
	For nX := 1 To Len(aEspD1)
		cFilter += Iif(nX == 1,""," .OR. ")+"SD1->D1_ESPECIE == "+'"'+  PadR(aEspD1[nX],aTamEsp[1])+'"' 
	Next nX		
	
	DbSelectArea("SF1")			
	
	DbSelectArea("SD1")
	DbSetOrder(6)
	DbGoTop()
	MsSeek(Xfilial("SD1")+Dtos(mv_par01),.T.)		
		
	//Filtra Docs de Entrada.
	While ! SD1->(EOF())
	 	
		If !((Dtos(D1_EMISSAO) >= Dtos(mv_par01) .AND. Dtos(D1_EMISSAO) <= Dtos(mv_par02)) .AND. ( &cFilter ))
			SD1->(DbSkip())
			Loop
		EndIf		
		
		//Posiciona F2, A1, B1
		If cCliente+cLoja <> SD1->D1_FORNECE+SD1->D1_LOJA .OR. cDocSerie <> SD1->D1_DOC+SD1->D1_SERIE 
			SF1->(DbSetOrder(1))
			SF1->(MsSeek(Xfilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA))
		EndIf
		
		If cCliente+cLoja <> SD1->D1_FORNECE+SD1->D1_LOJA
			SA1->(DbSetOrder(1))
			SA1->(MsSeek(Xfilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA))
		EndIf		
		
		SB1->(DbSetOrder(1))
		SB1->(MsSeek(Xfilial("SB1")+SD1->D1_COD))
		
		//Insert em arquivo temporário
		DbSelectArea(cAlias)
		
		RecLock(cAlias,.T.)
		
		(cAlias)->CLIENTE	:= SA1->A1_COD
		(cAlias)->LOJA	:= SA1->A1_LOJA
		(cAlias)->CEDULA	:= SA1->A1_CGC
		(cAlias)->NOMBRE	:= SA1->A1_NOME
		(cAlias)->MONTO	:= (SD1->D1_TOTAL*SF1->F1_TXMOEDA)
		(cAlias)->ESPECIE	:= SD1->D1_ESPECIE
		(cAlias)->CODIGO	:= SB1->B1_CONCEPT						
		nOut += (cAlias)->MONTO
		MsUnlock()
		
		cCliente	:= SD1->D1_FORNECE
		cLoja		:= SD1->D1_LOJA
		cDocSerie	:= SD1->D1_DOC + SD1->D1_SERIE			
		
		DbSelectArea("SD1")
		DbSkip()								
		
	End		
	
	DbSelectArea(cAlias)
	DbSetOrder(1)
	DbGoTop()								

#ENDIF

c151ProVen(@aDados,cAlias)

DbCloseArea()

RestArea(aArea)
	
Return


/*
ExpA1 - Array com informações de Vendas
[n,1] - Cédula do Cliente                                 
[n,2] - Razão Social                                       
[n,3] - Valor Total Para o Cliente
[n,4] - "V" (Fixo "V") Conceito Venda  
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³C151ProVen³ Autor ³Vendas & CRM           ³ Data ³21.11.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Processa Alias informado para gerar informacoes de Vendas   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array com informações para popular com vendas      ³±±
±±³          ³ ExpC2 - Alias da Tabela Temporaria                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Static Function c151ProVen(aDados,cAlias)

Local cCliente
Local cLoja
Local aDadosCli	:= {}
Local nDebVenta	:= 0
Local nCredVenta	:= 0
Local nSaiVenta	:= 0
Local nTotVenta	:= 0
Local nDebOtros	:= 0
Local nCredOtros	:= 0
Local nSaiOtros	:= 0
Local nTotOtros	:= 0
Local nTotal		:= 0	
Local nX

While !(cAlias)->(EOF())
		
	cCliente	:=	(cAlias)->CLIENTE
	cLoja		:=	(cAlias)->LOJA
		
	aAdd(aDadosCli,{	cCliente,;
						cLoja,;
						(cAlias)->CEDULA,;
						(cAlias)->NOMBRE,;
						(cAlias)->MONTO,;
						(cAlias)->ESPECIE,;
						(cAlias)->CODIGO,})						
	
	DbSkip()		
	
	//Qdo Muda o Cliente Verifica se deve Listar Conforme Regra de Negócio
	If (cAlias)->(EOF()) .OR. (cCliente+cLoja <> ( (cAlias)->CLIENTE + (cAlias)->LOJA ) )
		
		//Inicializa Totalizadores									
		nDebVenta	:= 0
		nCredVenta	:= 0
		nSaiVenta	:= 0
		nTotVenta	:= 0
		nDebOtros	:= 0
		nCredOtros	:= 0
		nSaiOtros	:= 0
		nTotOtros	:= 0			
		
		//Totaliza Saidas, Debitos e Creditos
		//Separando em conceito "CV" e os Outros
		For nX := 1 To Len(aDadosCli)						
			If Trim(aDadosCli[nX][6]) == "NF"
				If Trim(aDadosCli[nX][7]) == "CV"
					nSaiVenta	+= aDadosCli[nX][5]
				Else
					nSaiOtros	+= aDadosCli[nX][5]
				EndIf
			ElseIf Trim(aDadosCli[nX][6]) $ "NCC|NDE"
				If Trim(aDadosCli[nX][7]) == "CV"
					nCredVenta	+= aDadosCli[nX][5]
				Else
					nCredOtros	+= aDadosCli[nX][5]
				EndIf
			ElseIf Trim(aDadosCli[nX][6]) $ "NCE|NDC"
				If Trim(aDadosCli[nX][7]) == "CV"
					nDebVenta	+= aDadosCli[nX][5]
				Else
					nDebOtros	+= aDadosCli[nX][5]
				EndIf					
			EndIf
		Next
		
		//Após totalizacoes de Saídas, Debitos e Creditos
		//Gera Totais pelos Conceitos
		nTotVenta	:=	nSaiVenta - nCredVenta + nDebVenta
		nTotOtros	:=	nSaiOtros - nCredOtros + nDebOtros
		
		//Arredondamento conforme regra de negócio do país
		nX 			:= nTotVenta - Int(nTotVenta)
		nTotVenta	:= Int(nTotVenta)
		If nX >= 0.5
			nTotVenta += 1
		EndIf
		
		nX			:= nTotOtros - Int(nTotOtros)
		nTotOtros	:= Int(nTotOtros)
		If nX >= 0.5
			nTotOtros += 1
		EndIf
		
		//Se total conceito CV > 2.500.000 ou Outros > 50.000 Inclui no Arquivo			
		If nTotVenta > 2500000 .OR. nTotOtros > 50000
			nTotal := nTotVenta + nTotOtros
			aAdd(aDados,{		aDadosCli[1][3],;	//CEDULA
								aDadosCli[1][4],;	//NOMBRE
								nTotal,;			//MONTO								 
								"V",;			    //Conceito "V"
								_Saida,;			//Saida
								})
		EndIf									
					
		//Limpa Dados do Cliente
		aDadosCli	:= {}
		
	EndIf					
End	

Return aDados