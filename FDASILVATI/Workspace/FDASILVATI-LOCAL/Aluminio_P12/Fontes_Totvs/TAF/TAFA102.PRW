#INCLUDE "TAFA102.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFA102
Geracao da Guia Nacional de Recolhimento (GNRE)

@author Rodrigo Aguilar
@since 17/09/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function TAFA102()

Local cXml       := ""  
Local cFileDes   := ""    
Local cAliasQry  := ""
Local cNomWiz    := "A501"
Local aWizard    := {} 
Local aParam     := Array(5)   

If A102Wizard( cNomWiz )	
	If XFUNLoadProf( cNomWiz , @aWizard )		
		
		If !Empty( Alltrim( aWizard[1][6] ) + Alltrim( aWizard[1][7] ) )	
			cFileDes := Alltrim( aWizard[1][6] ) + Alltrim( aWizard[1][7] )   		
									
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Parâmetros para emissao do arquivo magnetico³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aParam[1] := aWizard[1][1]
			aParam[2] := aWizard[1][2]
			aParam[3] := aWizard[1][3]
			aParam[4] := aWizard[1][4]
			aParam[5] := Left( aWizard[1][5], 1 )
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa a Query para emissao das GNRE(s)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			If A102QryPrin( @cAliasQry, aParam )							   						
			    MsgRun( STR0001, "", {|| CursorWait(), cXML := A102GeraXML( cAliasQry ) ,CursorArrow() } )  //"Gerando Arquivo Magnético, Aguarde..."       
				MemoWrite( cFileDes, cXml )     
				MsgInfo( STR0002 ) //"Arquivo Magnético Gerado com Sucesso!"
			Else
				MsgAlert( STR0003 ) //"Não foram encontrados registros com os parâmetros informados!"
			EndIf												
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Fechas o Alias utilizado na emissao das GNRE(s)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			(cAliasQry)->(DbCloseArea())				
		Else
			MsgAlert( STR0004 ) //"Arquivo Não Gerado, informe o driver de destino!"
		EndIf
	EndIf    
EndIf
     	 			   				
Return ( Nil ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} A102GeraXML
Geracao do Arquivo .XML

@Param  cAliasQry - Query Principal para emissao do Aquivo
@return cXML      - String com XML Montado                                                                                        

@author Rodrigo Aguilar
@since 17/09/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function A102GeraXML( cAliasQry )

Local cRetXML    := ""
Local cCmpData   := ""
Local cTpPessoa  := ""
Local lInicioXml := .T. 
Local lPeriodo	 := .F. 
Local lParcela	 := .F.
Local lPartDest	 := .F. 
Local cInsc		 := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Cabecalho do Arquivo XML      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRetXML := A102Cabec( @cRetXML, lInicioXml )

DbSelectArea(cAliasQry)                                               
(cAliasQry)->(DbGoTop())                                              
Do While (cAliasQry)->(!Eof())
					   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Defino as variaveis logicas para a construcao dos leiautes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lPeriodo	 := .F. 
	lParcela	 := .F.	
	lPartDest	 := .F.		

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Defino se a Parcela sera preenchida³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasQry)->C09_UF	$ "AM/DF/RS/SC"				
		Do Case		
			Case (cAliasQry)->C09_UF == "AM" .And. (cAliasQry)->C6R_CODIGO $ "100072"
				lParcela := .T.				
			Case (cAliasQry)->C09_UF == "DF" .And. (cAliasQry)->C6R_CODIGO $ "100013/100021/100030/100048/100056/100099/500011/600016"
				lParcela := .T.				
			Case (cAliasQry)->C09_UF == "RS" .And. (cAliasQry)->C6R_CODIGO $ "100072/150010"
				lParcela := .T.				
			Case (cAliasQry)->C09_UF == "SC" .And. (cAliasQry)->C6R_CODIGO $ "100072"
				lParcela := .T.	
		EndCase	
	EndIf	
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Defino se o Periodo sera somente "MES + ANO", ou "PERIODO + MES + ANO"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	 If (cAliasQry)->C09_UF	$ "AC/AM/AP/BA/CE/DF/MA/MS/PE/PR/RO/RR/RS/SE"		
		 Do Case 
		 	Case (cAliasQry)->C09_UF == "AC" .And. (cAliasQry)->C6R_CODIGO $ "100021/100048" 
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "AM" .And. (cAliasQry)->C6R_CODIGO $ "100013/100021/100048/100056/100064/100072/100080/100099/150010/500011"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "AP" .And. (cAliasQry)->C6R_CODIGO $ "100048"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "BA" .And. (cAliasQry)->C6R_CODIGO $ "100013/100021/100030/100048/100099"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "CE" .And. (cAliasQry)->C6R_CODIGO $ "100048"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "DF" .And. (cAliasQry)->C6R_CODIGO $ "100013/100030/100048/500011/600016"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "MA" .And. (cAliasQry)->C6R_CODIGO $ "100013/100021/100030/100048"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "MS" .And. (cAliasQry)->C6R_CODIGO $ "100048"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "PE" .And. (cAliasQry)->C6R_CODIGO $ "100013/100048"     
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "PR" .And. (cAliasQry)->C6R_CODIGO $ "100013/100021/100030/100048"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "RO" .And. (cAliasQry)->C6R_CODIGO $ "100048"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "RR" .And. (cAliasQry)->C6R_CODIGO $ "100013/100048"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "RS" .And. (cAliasQry)->C6R_CODIGO $ "100013/100021/100048"
				lPeriodo := .T.				
			Case (cAliasQry)->C09_UF == "SE" .And. (cAliasQry)->C6R_CODIGO $ "100048/100056/100099"
				lPeriodo := .T.											
		EndCase		
	EndIf			

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Defino se o Participante sera preenchido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasQry)->C09_UF	$ "AL/AM/AP/CE/GO/MA/MG/MS/MT/PB/PI/RN/SE/TO"				
		Do Case		
			Case (cAliasQry)->C09_UF == "AL" .And. (cAliasQry)->C6R_CODIGO $ "100056/100099"
				lPartDest := .T.				
			Case (cAliasQry)->C09_UF == "AM" .And. (cAliasQry)->C6R_CODIGO $ "100021/100030/100099"
				lPartDest := .T.				
			Case (cAliasQry)->C09_UF == "AP" .And. (cAliasQry)->C6R_CODIGO $ "100099"
				lPartDest := .T.				
			Case (cAliasQry)->C09_UF == "CE" .And. (cAliasQry)->C6R_CODIGO $ "100099"
				lPartDest := .T.				
			Case (cAliasQry)->C09_UF == "GO" .And. (cAliasQry)->C6R_CODIGO $ "100056/100099"
				lPartDest := .T.				
			Case (cAliasQry)->C09_UF == "MA" .And. (cAliasQry)->C6R_CODIGO $ "100013/100021/100056/100099"
				lPartDest := .T.				
			Case (cAliasQry)->C09_UF == "MG" .And. (cAliasQry)->C6R_CODIGO $ "100099"
				lPartDest := .T.				
			Case (cAliasQry)->C09_UF == "MS" .And. (cAliasQry)->C6R_CODIGO $ "100056/100099"
				lPartDest := .T.						
			Case (cAliasQry)->C09_UF == "MT" .And. (cAliasQry)->C6R_CODIGO $ "100030/100056/100099"
				lPartDest := .T.						
			Case (cAliasQry)->C09_UF == "PB" .And. (cAliasQry)->C6R_CODIGO $ "100013"
				lPartDest := .T.						
			Case (cAliasQry)->C09_UF == "PE" .And. (cAliasQry)->C6R_CODIGO $ "100099"
				lPartDest := .T.						
			Case (cAliasQry)->C09_UF == "PI" .And. (cAliasQry)->C6R_CODIGO $ "100099"
				lPartDest := .T.						
			Case (cAliasQry)->C09_UF == "RN" .And. (cAliasQry)->C6R_CODIGO $ "100013/100021/100056/100099"
				lPartDest := .T.						
			Case (cAliasQry)->C09_UF == "SE" .And. (cAliasQry)->C6R_CODIGO $ "100056/100099"
				lPartDest := .T.						
			Case (cAliasQry)->C09_UF == "TO" .And. (cAliasQry)->C6R_CODIGO $ "100013/100021/100030/100056/100099"
				lPartDest := .T.						
		EndCase	                                		
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inscricao Estadual do Emitente     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
	dbSelectArea("C1E")
	C1E->(DbSetOrder(3))
	MsSeek(xFilial("C1E")+(cAliasQry)->C0R_FILIAL)
	
	dbSelectArea("C1F")
	C1F->(DbSetOrder(1))  
	If MsSeek(xFilial("C1F")+C1E->C1E_ID+(cAliasQry)->C0R_UF + "1")							
		cInsc := C1F->C1F_IEST
	ElseiF !Empty( SM0->M0_INSC ) .And. SM0->M0_ESTCOB == (cAliasQry)->C09_UF		
		cInsc := SM0->M0_INSC
	EndIf   
                                                     
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa Impressao da GNRE   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRetXML += MontaXML( "TDadosGNRE",,,,,,9,.T.,.F.,.T. )						
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³UF Favorecida (Obrigatorio) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRetXML += MontaXML( "c01_UfFavorecida", (cAliasQry)->C09_UF, , , , , 12, .T., .T., .T. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Codigo da Receita (Obrigatorio) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	cRetXML += MontaXML( "c02_receita", (cAliasQry)->C6R_CODIGO, , , , , 12, .T., .T., .T. )	
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Codigo do Detalhamento da Receita³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( (cAliasQry)->C6S_CODIGO )
		cRetXML += MontaXML( "c25_detalhamentoReceita", (cAliasQry)->C6S_CODIGO, , , , , 12, .T., .T., .T.)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Codigo do Produto  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If !Empty( (cAliasQry)->C6U_CODIGO )
		cRetXML += MontaXML( "c26_produto", (cAliasQry)->C6U_CODIGO, , , , , 12, .T., .T., .T.)
	EndIf
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tipo de Identificacao do Emitente, de acordo com o Layout quando informada        ³
	//³a IE do Emitente este campo deve ser emitido, caso contrario eh exibido "1" (CNPJ)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( cInsc )		
		cRetXML += MontaXML( "c27_tipoIdentificacaoEmitente", "1", , , , , 12, .T., .T., .T.)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³CNPJ do Emitente   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
	If !Empty( SM0->M0_CGC ) .And. Empty( cInsc )  
		cRetXML += MontaXML( "c03_idContribuinteEmitente", , , , , , 12, .T., .F., .T. )  
					
		cRetXML += MontaXML( "CNPJ", SM0->M0_CGC, , , , , 15, .T., .T., .T. )					
			
		cRetXML += MontaXML( "c03_idContribuinteEmitente", , , , , , 12, .F., .T., .T. )  								
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tipo do Documento de Origem  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	If !Empty( (cAliasQry)->C6T_CODIGO )
		cRetXML += MontaXML( "c28_tipoDocOrigem", (cAliasQry)->C6T_CODIGO , , , , , 12, .T., .T., .T. )
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Numero do Documento de Origem|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	If !Empty( (cAliasQry)->C0R_DOCORI )
		cRetXML += MontaXML( "c04_docOrigem", (cAliasQry)->C0R_DOCORI, , , , , 12, .T., .T., .T. )	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valor Original da Guia (Sem Impostos)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If !Empty( (cAliasQry)->C0R_VLRPRC )		
		cRetXML += MontaXML( "c06_valorPrincipal", (cAliasQry)->C0R_VLRPRC, "N", 9, 2, "@R 9999999999999999999.99", 12, .T., .T., .T. )
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Valor Original da Guia (Com Impostos)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
	If !Empty( (cAliasQry)->C0R_VLDA )
		cRetXML += MontaXML( "c10_valorTotal", (cAliasQry)->C0R_VLDA, "N", 9, 2, "@R 9999999999999999999.99", 12, .T., .T., .T. )
	EndIf
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Data de Vencimento da Guia (Obrigatorio) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCmpData := Left( (cAliasQry)->C0R_DTVCT, 4) + "-" + Substr( (cAliasQry)->C0R_DTVCT, 5, 2 ) + "-" + Right( (cAliasQry)->C0R_DTVCT, 2 )
	cRetXML  += MontaXML( "c14_dataVencimento", cCmpData, , , , , 12, .T., .T., .T. )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Codigo do Convenio     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	If !Empty( (cAliasQry)->C0R_CONVEN )
		cRetXML += MontaXML( "c15_convenio", (cAliasQry)->C0R_CONVEN, , , , , 12, .T., .T., .T. )	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Razao Social, de acordo com o Layout quando informada    ³
	//³a IE do Emitente este campo deve ser emitido             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( cInsc )  
		If !Empty( SM0->M0_NOMECOM )
			cRetXML += MontaXML( "c16_razaoSocialEmitente", SM0->M0_NOMECOM, , , , , 12, .T., .T., .T. )
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inscricao Estadual do Emitente     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
	If !Empty( cInsc )

		cRetXML += MontaXML( "c17_inscricaoEstadualEmitente", cInsc, , , , , 12, .T., .T., .T. )			

	Else

    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Endereco do Emitente, de acordo com o Layout quando informada    ³
		//³a IE do Emitente este campo deve ser emitido                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If !Empty( SM0->M0_ENDCOB )
			cRetXML += MontaXML( "c18_enderecoEmitente" , SM0->M0_ENDCOB, , , , , 12, .T., .T., .T. )
		EndIf
       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Municipio do Emitente, de acordo com o Layout quando informada     ³
		//³a IE do Emitente este campo deve ser emitido                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If !Empty( SM0->M0_CODMUN )		
			cRetXML += MontaXML( "c19_municipioEmitente", Right( Alltrim( SM0->M0_CODMUN ), 5 ), , , , , 12, .T., .T., .T. )
		EndIf
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³UF do Emitente, de acordo com o Layout quando informada            ³
		//³a IE do Emitente este campo deve ser emitido                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If !Empty( SM0->M0_ESTCOB )
			cRetXML += MontaXML( "c20_ufEnderecoEmitente" , SM0->M0_ESTCOB, , , , , 12, .T., .T., .T. )
		EndIf
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³CEP do emitente, de acordo com o Layout quando informada           ³
		//³a IE do Emitente este campo deve ser emitido                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		

		If !Empty( SM0->M0_CEPCOB )
			cRetXML += MontaXML( "c21_cepEmitente", SM0->M0_CEPCOB, , , , , 12, .T., .T., .T. )
		EndIf
	
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Telefone do emitente, de acordo com o Layout quando informada      ³
		//³a IE do Emitente este campo deve ser emitido                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				

		If !Empty( SM0->M0_TEL )
			cRetXML += MontaXML( "c22_telefoneEmitente", SM0->M0_TEL, , , , , 12, .T., .T., .T. )
		EndIf

	EndIf
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso seja informado o Participante no cadastro de Guias, deve-se gerar ³
	//³as informacoes de destinatario (Substituicao Tributaria)               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( (cAliasQry)->C0R_CDPART ) .And. lPartDest
		                                                         			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³1 = Pessoa Juridica³
		//³2 = Pessoa Fisica  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cTpPessoa := Iif( (cAliasQry)->C1H_PPES == "1" , "2", "1" )
					 		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tipo de Identificacao do Destinatario³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cRetXML += MontaXML( "c34_tipoIdentificacaoDestinatario", cTpPessoa , , , , , 12, .T., .T., .T. )				  

   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inscricao Estadual do Destinatario³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ       	    
		If !Empty((cAliasQry)->C1H_IE)					
			cRetXML += MontaXML( "c36_inscricaoEstadualDestinatario", AllTrim((cAliasQry)->C1H_IE), , , , , 12, .T., .T., .T. )				
        Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³CPF/CNPJ do Destinatario³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cTpPessoa == "1" 
				If !Empty( (cAliasQry)->C1H_CNPJ ) 
					cRetXML += MontaXML( "c35_idContribuinteDestinatario", , , , , , 12, .T., .F., .T. )  			
					
						cRetXML += MontaXML( "CNPJ", (cAliasQry)->C1H_CNPJ, , , , , 15, .T., .T., .T. )             
						
					cRetXML += MontaXML( "c35_idContribuinteDestinatario", , , , , , 12, .F., .T., .T. )  				
				EndIf
			Else 
				If !Empty( (cAliasQry)->C1H_CPF )                       
					cRetXML += MontaXML( "c35_idContribuinteDestinatario", , , , , , 12, .T., .F., .T. )
					  			
						cRetXML += MontaXML( "CPF", (cAliasQry)->C1H_CPF, , , , , 15, .T., .T., .T. )               
						
					cRetXML += MontaXML( "c35_idContribuinteDestinatario", , , , , , 12, .F., .T., .T. )  			
				EndIf
			EndIf						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Razao Social do Destinatario      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If !Empty( (cAliasQry)->C1H_NOME )
				cRetXML += MontaXML( "c37_razaoSocialDestinatario", (cAliasQry)->C1H_NOME, , , , , 12, .T., .T., .T. )
			EndIf		
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Codigo do Municipio do Destinatario ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
		If !Empty( (cAliasQry)->C1H_CODMUN )   				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Caso encontre o ID na tabela de cadastro de Municipios (C07) realizo a impressao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If A102PosID( "C07", 3, (cAliasQry)->C1H_CODMUN )
				cRetXML += MontaXML( "c38_municipioDestinatario", C07->C07_CODIGO, , , , , 12, .T., .T., .T. )
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Data de Pagamento da Guia (Obrigatorio)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCmpData := Left( (cAliasQry)->C0R_DTPGT, 4) + "-" + Substr( (cAliasQry)->C0R_DTPGT, 5, 2 ) + "-" + Right( (cAliasQry)->C0R_DTPGT, 2 )				
	cRetXML += MontaXML( "c33_dataPagamento", cCmpData, , , , , 12, .T., .T., .T. )			
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Periodo, Mes, Ano e Parcela a qual se refere a Guia ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( (cAliasQry)->C0R_PERIOD )
		cRetXML += MontaXML( "c05_referencia", , , , , , 12, .T., .F., .T. )  							
			
			If lPeriodo
				cRetXML += MontaXML( "periodo", (cAliasQry)->C0R_REFERE, , , , , 15, .T., .T., .T. )
			EndIf
			
			cRetXML += MontaXML( "mes", Left( (cAliasQry)->C0R_PERIOD, 2 ), , , , , 15, .T., .T., .T. )
			cRetXML += MontaXML( "ano", Right( (cAliasQry)->C0R_PERIOD, 4) , , , , , 15, .T. , .T., .T. ) 
			  
			If lParcela			
				If !Empty( (cAliasQry)->C0R_NUMPAR ) 
					cRetXML += MontaXML( "Parcela", (cAliasQry)->C0R_NUMPAR, , , , , 15, .T., .T., .T. )
				EndIf
			EndIf
			
		cRetXML += MontaXML( "c05_referencia" , , , , , , 12, .F. , .T. , .T. )  								
	EndIf 
			                                                            				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifico atrtaves do ID se existem informacoes de campos extras para o documento, caso exista³
	//³realizo a impressao de todos de acordo com o Layout da GNRE Online                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If A102PosID( "C6Q", 1, (cAliasQry)->C0R_ID )
		cRetXML += MontaXML( "c39_camposExtras", , , , , , 12, .T., .F., .T. )
		While C6Q->( !Eof() ) .And. C6Q->C6Q_ID == (cAliasQry)->C0R_ID										
			cRetXML += MontaXML( "campoExtra", , , , , , 15, .T., .F., .T. ) 
			cRetXML += MontaXML( "codigo"    , C6Q->C6Q_CODIGO, , , , , 18, .T., .T., .T. )
			cRetXML += MontaXML( "tipo"      , C6Q->C6Q_TIPO, , , , , 18, .T., .T., .T. )
			cRetXML += MontaXML( "valor"     , C6Q->C6Q_VLRCMP,,,,,18,.T.,.T.,.T.) 										
			cRetXML += MontaXML( "campoExtra", , , , , , 15, .F., .T., .T., .T. )     				
			C6Q->( DbSkip( ) )
		EndDo
		cRetXML += MontaXML( "c39_camposExtras", , , , , , 12, .F., .T., .T., .T. )     
	EndIf	                                                    
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza Impressao da GNRE  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	cRetXML += MontaXML( "TDadosGNRE", , , , , , 9, .F., .T., .T. ) 	
				
	(cAliasQry)->( DbSkip( ) )
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Finaliza Cabecalho do Arquivo XML   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRetXML := A102Cabec( @cRetXML, !lInicioXml )	

Return ( cRetXML )      

//-------------------------------------------------------------------
/*/{Protheus.doc} A102Cabec
Geracao do Cabecalho do Arquivo XML

@Param  cRetXML    - String com Cabecalho XML
@Param  lInicioXML - Define se esta Iniciando ou Finalizando o Arquivo XML

@return cRetXML - String com Cabecalho XML

@author Rodrigo Aguilar
@since 17/09/2012
@version 1.0
/*/
//------------------------------------------------------------------- 	
Static Function A102Cabec( cRetXML, lInicioXML )

If lInicioXML
	cRetXML += MontaXML( "?xml",,,,,,,.T.,.F.,.T.,"version="+'"1.0"'+" encoding="+'"UTF-8" standalone="yes"'+" ?" )
	cRetXML += MontaXML( "TLote_GNRE",,,,,,3,.T.,.F.,.T.,' xmlns="http://www.gnre.pe.gov.br"' )
	cRetXML += MontaXML( "guias",,,,,,6,.T.,.F.,.T. )  
Else
	cRetXML += MontaXML( "guias",,,,,,6,.F.,.T.,.T.,.T. )     
	cRetXML += MontaXML( "TLote_GNRE",,,,,,3,.F.,.T.,.T.,' xmlns="http://www.gnre.pe.gov.br"' )	
EndIf

Return ( cRetXML ) 

//-------------------------------------------------------------------     
/*/{Protheus.doc} A102Wizard   

Funcao responsavel pela montagem do Wizard da rotina

@param cNomWiz - Nome do Wizard utilizado no processamento dos layouts

@return lRet - Flag de sucesso de processamento, .T. = Wizard concluido com sucesso, .F. = Assistente cancelado

@author Rodrigo Aguilar
@since 17/09/2012
@version 1.0  
   
/*/
//------------------------------------------------------------------- 
Static Function A102Wizard ( cNomWiz ) 
                              
Local	cTitObj1		:=	""       
Local   cTitObj2        :=  ""
Local	aTxtApre		:=	{}
Local	aPaineis		:=	{}
Local	lRet			:=	.T.

aAdd ( aTxtApre , STR0005 ) //"Guia Naciona de Recolhimento (GNRE)"
aAdd ( aTxtApre , "" )	
aAdd ( aTxtApre , STR0006 ) //"Emissão da Guia Nacional de Recolhimento (GNRE)"
aAdd ( aTxtApre , STR0007 ) //"Esta rotina tem como objetivo realizar a emissão da Guia Nacional de Recolhimento (GNRE)  "

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montando Wizard ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
aAdd ( aPaineis , {} )
nPos	:=	Len ( aPaineis )
aAdd ( aPaineis[nPos] , "" ) 
aAdd ( aPaineis[nPos] , STR0008 ) //"Definição dos Parâmetros para Geração"
aAdd ( aPaineis[nPos] , {} )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿																	
//³Definicao do Periodo  ³										//³Definicao da UF  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitObj1	:=	STR0009;										cTitObj2	:=	STR0010               //"Período (MMAAAA)"#"UF"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});				aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

cTitObj1	:=	Replicate ("X", 6);								cTitObj2	:=	Replicate ("X", 2)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,6});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,2})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});						aAdd (aPaineis[nPos][3], {0,"",,,,,,})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿  
//³Definicao do Num.Docto De  ³									//³Definicao do Num.Docto Ate ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitObj1	:=	STR0011;		 								cTitObj2	:=	STR0012    				//"Num.Docto De ? "#"Num.Docto Ate ? "
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,});				aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

cTitObj1	:=	Replicate ("X", 60);							cTitObj2	:=	Replicate ("X", 60)
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,60});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,60})

aAdd (aPaineis[nPos][3], {0,"",,,,,,});						aAdd (aPaineis[nPos][3], {0,"",,,,,,})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define Modelo DA ?  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitObj1	:=	STR0013				//"Modelo DA ? "
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,}); 				aAdd (aPaineis[nPos][3], {0,"",,,,,,})				

aItens1	:=	{}													
aAdd (aItens1, STR0014) 			//"0-DA Estadual"
aAdd (aItens1, STR0015)				//"1-GNRE"									
aAdd (aPaineis[nPos][3], {3,,,,,aItens1,,}); 					aAdd (aPaineis[nPos][3], {0,"",,,,,,})					

aAdd (aPaineis[nPos][3], {0,"",,,,,,});						aAdd (aPaineis[nPos][3], {0,"",,,,,,})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿             						   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Nome do Arquivo    ³			   							   //³Diretorio para gravacao do arquivo .XML gerado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 						               //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTitObj1	:=	STR0017;				 						cTitObj2	:=	STR0016					//"Diretório do Arquivo Destino"#"Nome do Arquivo Destino"
aAdd (aPaineis[nPos][3], {1, cTitObj1,,,,,,}); 				aAdd (aPaineis[nPos][3], {1, cTitObj2,,,,,,})

cTitObj1	:=	Replicate ("X", 20); 					   		cTitObj2	:=	Replicate ("X", 50)							
aAdd (aPaineis[nPos][3], {2,,cTitObj1,1,,,,20});				aAdd (aPaineis[nPos][3], {2,,cTitObj2,1,,,,50})

lRet	:=	XFUNWizard ( aTxtApre , aPaineis , cNomWiz )

Return ( lRet )

//-------------------------------------------------------------------     
/*/{Protheus.doc} A102PosID   

Realiza o posicionamento na tabela de acordo com o ID informado, 
permitindo assim a utilizacao das informacoes do cadastro.

Ex: 
Tenho no campo C0R_UF o ID 000001, assim utilizando esta funcao
temos como retorno o posicionamento na tabela para que possamos
exibir a informacao SP

@Param cAlias   - Alias da tabela de Busca
@Param nIndice  - Indice de busca na tabela
@Param cChave  -  Chave de busca

@Return lRet - Informa se encontrou o registro na tabela

@author Rodrigo Aguilar
@since 25/10/2012
@version 1.0  
   
/*/
//------------------------------------------------------------------- 
Static Function A102PosID( cAlias, nIndice, cChave )

Local lRet := .F. 

(cAlias)->( DbSetOrder ( nIndice ) )
If (cAlias)->( DbSeek ( xFilial( cAlias ) + cChave ) )
	lRet := .T.
EndIf

Return ( lRet )

//-------------------------------------------------------------------     
/*/{Protheus.doc} A102QryPrin   

Realizada a execucao da Query Principal para emissao da GNRE / Geracao do Arquivo Magnetico

@Param cAliasQry - Alias para geracao da Query
@Param aParm     - Parametros definidos pelo usuario    

@Return lRet - Verifica se foram encontrados registros na Query

@author Rodrigo Aguilar
@since 17/09/2012
@version 1.0  
   
/*/
//------------------------------------------------------------------- 
Function A102QryPrin( cAliasQry, aParam )          

Local lRet      := .T.      
Local cWhere    := "%"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definindo os filtros que serao realizados na query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cWhere  +=  "C0R.C0R_FILIAL = '"+ xFilial("C0R") + "' AND " 
cWhere	+=	"C0R.C0R_PERIOD = '"+ aParam[1] + "' AND "
cWhere  +=	"C0R.C0R_NUMDA >= '" + aParam[3] + "' AND C0R.C0R_NUMDA <= '" + aParam[4] + "' AND "
cWhere  +=	"C0R.C0R_CODDA = '"+ aParam[5] + "' AND " 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para se buscar apenas a UF definida no parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty( aParam[2] ) .And. Alltrim( Upper( aParam[2] ) ) <> "ZZ"         
  	cWhere  +=  "C09.C09_UF='"+ aParam[2]+ "' AND "
EndIf	                                         
cWhere += "%"         

cAliasQry := GetNextAlias()

BeginSql Alias cAliasQry
	SELECT			    	 
		C0R.C0R_PERIOD, C0R.C0R_VLRPRC, C0R.C0R_ATUMON, C0R.C0R_JUROS , C0R.C0R_MULTA  , 
		C0R.C0R_VLDA  , C0R.C0R_DTVCT , C0R.C0R_DTPGT , C0R.C0R_DOCORI, C0R.C0R_CONVEN , 
		C0R.C0R_NUMPAR, C0R.C0R_REFERE, C0R.C0R_CDPART, C0R.C0R_ID    , C0R.C0R_DESDOC ,
		C1H.C1H_PPES  , C1H.C1H_CPF   , C1H.C1H_CNPJ  , C1H.C1H_IE    , C1H.C1H_NOME   , 
		C1H.C1H_CODMUN, C09.C09_CODUF , C09.C09_DESCRI, C09.C09_UF    , C6R.C6R_CODIGO , 
		C6S.C6S_CODIGO, C6U.C6U_CODIGO, C6T.C6T_CODIGO, C0R.C0R_FILIAL, C0R.C0R_UF		,
		C1H.C1H_UF
	FROM 
		%Table:C0R% C0R  		
		LEFT JOIN %Table:C1H% C1H ON ( C1H.C1H_FILIAL = %xFilial:C1H% AND C0R.C0R_CDPART = C1H.C1H_ID AND C1H.%NotDel% )  
		LEFT JOIN %Table:C09% C09 ON ( C09.C09_FILIAL = %xFilial:C09% AND C0R.C0R_UF     = C09.C09_ID AND C09.%NotDel% )
		LEFT JOIN %Table:C6R% C6R ON ( C6R.C6R_FILIAL = %xFilial:C6R% AND C0R.C0R_CODREC = C6R.C6R_ID AND C6R.%NotDel% )
		LEFT JOIN %Table:C6S% C6S ON ( C6S.C6S_FILIAL = %xFilial:C6S% AND C0R.C0R_DETREC = C6S.C6S_ID AND C6S.%NotDel% )
		LEFT JOIN %Table:C6T% C6T ON ( C6T.C6T_FILIAL = %xFilial:C6T% AND C0R.C0R_TIPDOC = C6T.C6T_ID AND C6T.%NotDel% )
		LEFT JOIN %Table:C6U% C6U ON ( C6U.C6U_FILIAL = %xFilial:C6U% AND C0R.C0R_CODPRD = C6U.C6U_ID AND C6U.%NotDel% )
	WHERE              
		%Exp:cWhere%		
		C0R.%NotDel% 
EndSql	 

DbSelectArea( cAliasQry )
( cAliasQry )->( DbGoTop() )  			
If ( cAliasQry )->( Eof() )
	lRet := .F.
EndIf

Return ( lRet )