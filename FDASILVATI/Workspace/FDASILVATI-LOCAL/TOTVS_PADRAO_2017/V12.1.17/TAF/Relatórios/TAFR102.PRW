#INCLUDE "PROTHEUS.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "RPTDEF.CH"  
#INCLUDE "FWPRINTSETUP.CH"
#INCLUDE "TAFR102.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} TAFR102
Geracao da Guia Nacional de Recolhimento (GNRE) 

@author Rodrigo Aguilar
@since 17/09/2012
@version 1.0
/*/  
//-------------------------------------------------------------------
Function TAFR102()

Local cAliasQry  := ""                 
Local nPrintType := 0
Local nLocal     := 0
Local aDevice    := {}                                                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis Necessarias quando utilizado o Objeto FwPrintsetup() que define as opcoes³
//³necessarias para a emissao do relatorio                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cSession   := GetPrinterSession()
Local cDevice    := GetProfString( cSession, "PRINTTYPE", "SPOOL", .T. )
Local nFlags     := PD_ISTOTVSPRINTER+PD_DISABLEORIENTATION+PD_DISABLEPREVIEW+PD_DISABLEPAPERSIZE

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variavel para criacao do Objeto FwPrintsetup()³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local oSetup     := Nil                  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis para criacao do Objeto FwMsPrinter() que eh utilizado para montagem e ³
//³elaboracao do relatorio                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cPerg    := "TAFR102"  
Private cTitulo  := "GNRE" 			//"Guia Nacional de Recolhimento (GNRE)" 
Private oPrint	 := FWMSPrinter():New( cTitulo, IMP_PDF , .F., , .T., , oSetup )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define os Tipos de Impressao validos para a GNRE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aDevice,"DISCO") 
AADD(aDevice,"SPOOL") 
AADD(aDevice,"EMAIL") 
AADD(aDevice,"EXCEL") 
AADD(aDevice,"HTML" ) 
AADD(aDevice,"PDF"  ) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza as configuracoes necessarias para a impressao da GNRE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nPrintType := aScan(aDevice,{|x| x == cDevice }) 
nLocal     := If(GetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )                                                                                                                                                                                                                         

oSetup := FWPrintSetup():New(nFlags, STR0002)  	//"GNRE"
oSetup:SetUserParms( {|| Pergunte(cPerg, .T.) } ) 
oSetup:SetPropert(PD_PRINTTYPE   , nPrintType)
oSetup:SetPropert(PD_ORIENTATION , 1)
oSetup:SetPropert(PD_DESTINATION , nLocal)
oSetup:SetPropert(PD_MARGIN      , {60,60,60,60})
oSetup:SetPropert(PD_PAPERSIZE   , 2) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Confirmando a tela de Configuracao eu inicio a Impressao do Relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If oSetup:Activate() == PD_OK                		 	
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Caso o Usuario nao tenha acionado o botao de parametros realizo a inicializacao³
	//³das variavies MV_ neste momento                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte( cPerg, .F. )
	
	MsgRun( STR0003, "", {|| CursorWait(), A102Imp( cAliasQry, oSetup ) ,CursorArrow() } )   //"Gerando Guia(s), Aguarde..."			
Else
	MsgInfo( STR0004 )  //"Relatório cancelado pelo usuário."
	oPrint:Deactivate()  //Libera o arquivo criado da memoria para que possa ser usado novamente caso o usuario entre na rotina de novo.
EndIf
			     	 			   				
Return ( Nil )  

//-------------------------------------------------------------------
/*/{Protheus.doc} A102Imp
Monta a Estrutura do Relatorio

@Param  cAliasQry - Query Principal para emissao do Aquivo                                                                                  

@author Rodrigo Aguilar
@since 20/09/2012
@version 1.0               
/*/
//-------------------------------------------------------------------
Static Function A102Imp( cAliasQry, oSetup )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para manipular o tamanho do relatorio alterar essas duas variaveis, assim³
//³o mesmo se dimensionara automaticamente de acordo com os novos valores   ³
//³passados                                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLinIni   := 80  //Linha Inicial de Impressao
Local nTamLin   := 20  //Largura da Linha          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis de controle de criacao dos Boxes³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local nLinFin   := ( nLinIni + nTamLin ) 
Local nBoxPIni  := ( nLinIni - 20 )
Local nBoxPFin  := ( nLinIni + ( nTamLin * 10) ) + 5

Local nlI       := 0  
Local cTpPessoa := ""        
Local cInsEstad := ""     
Local cCodBarra := "" 
Local aParam    := Array(5)      

Local aVertic   := {  {"1º", "", "V", "I", "A", "", "B", "A", "N", "C", "O" , "", "/", "", "F", "I", "S", "C", "O", "", "O", "R", "I", "G", "E", "M" },;
                      {"2º", "", "V", "I", "A", "", "C", "O", "N", "T", "R", "I", "B", "U", "I", "N", "T", "E" },;
                      {"3º", "", "V", "I", "A", "", "C", "O", "N", "T", "R", "I", "B", "U", "I", "N", "T", "E", "", "/", "", "F", "I", "S", "C", "O" } }


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define as variaveis de Fonte utilizadas na impressao do relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private oArial01	:= TFont():New( "Arial", 11, 11, , .T., , , , .T., .F. )
Private oArial02	:= TFont():New( "Arial", 09, 09, , .F., , , , .T., .F. )
Private oArial03	:= TFont():New( "Arial", 06, 06, , .F., , , , .T., .F. )
Private oArial04	:= TFont():New( "Arial", 09, 09, , .T., , , , .T., .F. )
Private oArial05	:= TFont():New( "Arial", 07, 07, , .F., , , , .T., .F. )

//oPrint:lServer := oSetup:GetProperty(PD_DESTINATION)==AMB_SERVER                      
oPrint:SetPortrait()

// ----------------------------------------------
// Define saida de impressão
// ----------------------------------------------
If oSetup:GetProperty(PD_PRINTTYPE) == IMP_SPOOL
	oPrint:nDevice := IMP_SPOOL
	// ----------------------------------------------
	// Salva impressora selecionada
	// ----------------------------------------------
	WriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
	oPrint:cPrinter := oSetup:aOptions[PD_VALUETYPE]
ElseIf oSetup:GetProperty(PD_PRINTTYPE) == IMP_PDF
	oPrint:nDevice := IMP_PDF
	// ----------------------------------------------
	// Define para salvar o PDF
	// ----------------------------------------------
	oPrint:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
Endif 
                                               
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao dos parametros para query³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aParam[1] := MV_PAR01
aParam[2] := MV_PAR02
aParam[3] := MV_PAR03
aParam[4] := MV_PAR04

If Valtype (MV_PAR05) == "N"
	aParam[5] := Iif( MV_PAR05 == 1, "0", "1" )
Else
	aParam[5] := "0"
EndIf	
                                                     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a Query para emissao das GNRE(s)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
A102QryPrin( @cAliasQry, aParam)						

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abrindo o Alias para execucao da rotina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( cAliasQry )
( cAliasQry )->( DbGoTop ( ) )
While ( cAliasQry )->( !Eof( ) )    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³1 = Pessoa Juridica³
	//³2 = Pessoa Fisica  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTpPessoa := Iif( (cAliasQry)->C1H_PPES == "1" , "2", "1" )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca a Inscricao Estadual registrada na UF Favorecida caso³
	//³exista                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cInsEstad := A102InsEst( ( cAliasQry )->C09_UF )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia a Pagina (Para cada pagina sera gerada 3 GNRE(s)  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	oPrint:StartPage()   
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gerando Numeracao do Codigo de Barra³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cCodBarra := A102GCodBar ( ( cAliasQry )->C0R_VLDA )			
                
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Laco para emissao das 3 Vias³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        For nlI := 1 To 3      
        	        	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Impressao do Codigo de Barra da GNRE (Apenas na Segunda Via o mesmo nao deve ser emitido de acordo com o Layout ) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If nlI <> 2	 
				oPrint:Int25( ( nLinIni - 65 ), 015, StrTran( cCodBarra, " ", "" ), 0.60, 30 )
				oPrint:Say( ( nLinIni - 27 ), 055, cCodBarra, oArial05 ) 
			EndIf 
					   									
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta Box Principal ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Box( nBoxPIni,015,nBoxPFin,580,"-4")  
			oPrint:Box( nBoxPIni,015,(nBoxPIni + 15 ),580)  
			oPrint:Say( (nBoxPIni + 10 ), 020, STR0005, oArial01 ) //"Guia Nacional de Recolhimento de Tributos Estaduais - GNRE"
			oPrint:Say( (nBoxPIni + 10 ), 400, STR0006, oArial02 ) //"Auto Atendimento - Versão 2.24.0"
								   			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta Box Secundario³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Box( (nBoxPIni + 20 ),30, (nBoxPFin - 5), 435, "-2" )  
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta Box Terceario ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			oPrint:Box( (nBoxPIni + 20 ), 437, (nBoxPFin - 5 ), 575, "-2" )  	     
            
   			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao do relatorio (Vertical) ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		 	A102Lay( "V", oPrint, nLinIni, 020, , , , aVertic[nlI] ) 
                                                  	            
   			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a impressao do relatorio (Horizontal)     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
			A102Lay( "H", oPrint, @nLinIni, 030, @nLinFin, 350,  STR0007, STR0008, ( ( cAliasQry )->C09_UF + " - " +  ( cAliasQry )->C09_DESCRI ) , nTamLin  )  	// "13"#"UF Favorecida"
			A102Lay( "H", oPrint, @nLinIni, 350, @nLinFin, 435,  STR0009, STR0010, DToC(SToD(( cAliasQry )->C0R_DTVCT)), nTamLin  ) 								// "14"#"Data de Vencimento"
			A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0011, STR0012, Transform( ( cAliasQry )->C09_CODUF, "@R XX-X" ) + " - " +  Alltrim( ( cAliasQry )->C09_DESCRI ) , nTamLin  ) //"01"#"Código da UF Favorecida"		    	 	                                                                                                    	
			A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0013, STR0014, Transform( ( cAliasQry )->C6R_CODIGO, "@R XXXXX-X" ), nTamLin  ) 				// "02"#"Código da Receita"
		  	A102Lay( "H", oPrint, @nLinIni, 030, @nLinFin, 435,  STR0015, STR0016, ( cAliasQry )->C0R_CONVEN, nTamLin  ) 											// "15"#"Nº do Convênio ou Protocolo / Especificação da Mercadoria"			 	  	 										
			A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0017, STR0018, Transform( SM0->M0_CGC, "@R XX.XXX.XXX/XXXX-XX" ), nTamLin  ) 					// "03"#"CNPJ / CPF do Contribuinte"			
			A102Lay( "H", oPrint, @nLinIni, 030, @nLinFin, 300,  STR0019, STR0020,	 SM0->M0_NOMECOM, nTamLin  ) 													// "16"#"Nome da Firma ou Razão Social" 			
			A102Lay( "H", oPrint, @nLinIni, 300, @nLinFin, 435,  STR0021, STR0022, cInsEstad, nTamLin  ) 															// "17"#"Inscrição Estadual na UF Favorecida"		    										                                                                                                                            		    
		    A102Lay( "H", oPrint, @nLinIni, 030, @nLinFin, 435,  STR0023, STR0024, SM0->M0_ENDCOB, nTamLin ) 														// "18"#"Endereço Completo" 		    	
		    A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0025, STR0026, Alltrim( ( cAliasQry )->C0R_DOCORI ), nTamLin  ) 											// "04"#"Nº do Documento de Origem"		    				
			A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0027, STR0028, Left ( ( cAliasQry )->C0R_PERIOD, 2) + "/" + Right( ( cAliasQry )->C0R_PERIOD, 4) + Iif( !Empty( ( cAliasQry )->C0R_NUMPAR )," - "  + ( cAliasQry )->C0R_NUMPAR , " " ), nTamLin  ) // "05"#"Período de Referência / Nº Parcela"		    	
			A102Lay( "H", oPrint, @nLinIni, 030, @nLinFin, 200,  STR0029, STR0030, SM0->M0_BAIRENT, nTamLin  ) 													//"19"#"Municipio" 		    	
			A102Lay( "H", oPrint, @nLinIni, 200, @nLinFin, 230,  STR0031, STR0032, SM0->M0_ESTCOB, nTamLin  ) 													//"20"#"UF" 		    	
			A102Lay( "H", oPrint, @nLinIni, 230, @nLinFin, 300,  STR0033, STR0034, Transform( SM0->M0_CEPCOB, "@R XX.XXX-XXX" ), nTamLin  ) 						//"21"#"CEP" 		    	
			A102Lay( "H", oPrint, @nLinIni, 300, @nLinFin, 435,  STR0035, STR0036, Transform( SM0->M0_TEL, "@R XXX / XXXXXXXXX" ), nTamLin  ) 					//"22"#	"DDD / Telefone"
			A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0037, STR0038, Transform(( cAliasQry )->C0R_VLRPRC, "@E 9,999,999,999,999.99" ) , nTamLin  ) 		//"06"#"Valor Principal"
		    A102Lay( "H", oPrint, @nLinIni, 030, @nLinFin, 435,  STR0039, STR0040, ( cAliasQry )->C0R_DESDOC , nTamLin  ) 										//"23"#"Informações Complementares"
			A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0041, STR0042, Transform( ( cAliasQry )->C0R_ATUMON, "@E 9,999,999,999,999.99" ) , nTamLin  )		//"07"#"Atualização Monetária"
			A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0043, STR0044, Transform( ( cAliasQry )->C0R_JUROS, "@E 9,999,999,999,999.99" ) , nTamLin  )			//"08"#"Juros" 		    							    		    
			A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0045, STR0046, Transform( ( cAliasQry )->C0R_MULTA, "@E 9,999,999,999,999.99" ) , nTamLin  )			//"09"#"Multa"  
		    A102Lay( "H", oPrint, @nLinIni, 437, @nLinFin, 575,  STR0047, STR0048,	Transform( ( cAliasQry )->C0R_VLDA, "@E 9,999,999,999,999.99" ) , nTamLin  )			//"10"#"Total a Recolher"
			A102Lay( "H", oPrint, @nLinIni, 030, @nLinFin, 435,  STR0049, STR0050, , nTamLin  )																	//"24"#"Autenticação"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Para a Terceira Via nao deve ser emitido o separador conforme Layout³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nlI <> 3			
				oPrint:Say( nLinIni, 015, Replicate( " - ", 92 ) , oArial02 )			
			EndIf			
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Redimensiona qual a linha de inicio da impressao de acordo com ³
			//³qual a GNRE que esta sendo emitida                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nlI == 1
				nLinIni     := ( nBoxPFin + 50 )
			Else
				nLinIni     := ( nBoxPFin + 80 )
			EndIf							 
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza a Inicializacao das variaveis para impressao da proxima GNRE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ								    	
			nLinFin     := ( nLinIni + nTamLin )
			nBoxPIni    := ( nLinIni - 20 )
			nBoxPFin    := ( nLinIni + ( nTamLin * 10) ) + 5    
		    							
	Next nlI                                                                                
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza impressao da Pagina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:EndPage()       
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza a Inicializacao das variaveis para impressao da proxima Pagina³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLinIni   := 30 
	nLinFin   := ( nLinIni + nTamLin )
	nBoxPIni  := ( nLinIni - 20 )
	nBoxPFin    := ( nLinIni + ( nTamLin * 10) ) + 5
	 	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Avanca para o Proximo Registro³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	( cAliasQry )->( DbSkip( ) )
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime o Relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oPrint:Preview()

Return(.T.)  

//-------------------------------------------------------------------
/*/{Protheus.doc} A102Lay
Realiza a Impressao das Informacaoes no Relatorio Grafico

@Param  nOpc     - Opcao de Impressao (V - Vertical, H - Horizontal )
@Param  oPrint   - Objeto de Impressao
@Param  nLinIni  - Linha Inicial da Impressao
@Param  nColIni  - Coluna Inicial da Impressao
@Param  nLinFin  - Linha Final da Impressao
@Param  nColFin  - Coluna Final de Impressao
@Param  cNumItem - Primeira String a ser Impressa ( Numero Cardinal )
@Param  xDesItem - Segunda String a Ser Impressa ( Quando impresso na Vertical se Passa Array )
@Param  cValor   - Valor da Coluna que esta sendo emitida
@Param  nTamLin  - Tamanho da Linha Definido Previamente

@author Rodrigo Aguilar
@since 21/09/2012
@version 1.0               
/*/
//-------------------------------------------------------------------
Static Function A102Lay( nOpc, oPrint, nLinIni, nColIni, nLinFin, nColFin, cNumItem, xDesItem, cValor, nTamLin )
    
Local nTamCol  := 10  
Local nTLinha  := 0   
Local nlX      := 0  
Local nPosValN := 14
                    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Esta Variavel Define a Orientacao de impressao das informacoes, para toda GNRE se utiliza   ³
//³como NIL (Sem Alinhamento)																   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local   xAlin  := Nil 

Default cValor := ""
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a impressao do relatorio na orientacao Horizontal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == "H"	                            
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Para os campos referentes ao Box da Direita da GNRE deve-se alinhar seus    ³
	//³conteudos a Direita, para isso alteramos o conteudo da variavel xAlin para 1³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cNumItem $ "01/02/03/04/05/06/07/08/09/10"
		xAlin    :=  1
		nPosValN :=  37 
	EndIf 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Imprime a Informacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPrint:Box(  nLinIni, nColIni, ( nLinFin - nTLinha ), nColFin, "-2" )  
	oPrint:Box(  nLinIni, nColIni, ( nLinIni + nTamCol ), ( nColIni + 12 ) , "-2" ) 
	oPrint:Say( (nLinIni + 8 ), ( nColIni + 02 ), cNumItem, oArial02 ) 
	oPrint:Say( (nLinIni + 8 ), ( nColIni + 14 ), xDesItem, oArial02 )		
	oPrint:SayAlign( (nLinIni + 10), ( nColIni + nPosValN ), cValor, oArial04, 100,100, ,xAlin)
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³De acordo com o Boxe que foi printado eu Seto as variaveis para inicio³
	//³da montagem do proximo Box                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cNumItem $ "01/07/08/09/15/17/04/22" 
		nLinIni := nLinFin   
		nLinFin += nTamLin   
	ElseIf cNumItem == "06"    	
		nLinFin += (nTamLin * 2 )                                                           		
	ElseIf cNumItem == "10"
		nLinIni -= 	nTamLin          
	ElseIf cNumItem == "23"
	    nLinFin -= ( nTamLin * 2)  
		nLinIni := nLinFin  
		nLinFin += nTamLin 
	ElseIf cNumItem == "24"
		nLinIni := ( nLinFin + 15 )  		
	EndIf 
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Impressao do Relatorio na Orientacao Vertical  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ElseIf nOpc == "V"
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Varre o Array que contem as Strings que devem ser Printadas realizando a ³
	//³emissao de acordo com a Via Atual                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nlX := 1 To Len( xDesItem )
		If nlX == 1
	 		nTLinha += 15 
	 	ElseIf Empty( xDesItem[nlX] )
	 		nTLinha += 8
		Else		
	 		nTLinha += 7
		EndIf		
		oPrint:Say( ( nLinIni + nTLinha ), nColIni, xDesItem[nlX], oArial03 )	
	Next 		            
	
EndIf	      
				
Return ( Nil )     

//-------------------------------------------------------------------     
/*/{Protheus.doc} A102InsEst   

Verifica se a filial corrente possui inscrição estadual cadastrada na UF que 
esta sendo processada

@Param cUf - UF que sera verificada

@Return cInscEst - Inscricao estadual encontrada

@author Rodrigo Aguilar
@since 26/09/2012
@version 1.0  
   
/*/
//------------------------------------------------------------------- 
Static Function A102InsEst( cUf )

Local cInscEst := ""

DbSelectArea( "C1F" )
C1F->( DbSetOrder( 1 ) )

DbSelectArea( "C1E" )
C1E->( DbSetOrder( 1 ) )	

If C1E->( DbSeek( xFilial( "C1E" ) + Padr( SM0->M0_CODFIL, Tamsx3( "C1E_CODFIL" ) [1] ) ) )
	If C1F->( DbSeek( xFilial( "C1F" ) + Padr( SM0->M0_CODFIL, Tamsx3( "C1E_CODFIL" ) [1] ) + cUf + "1" ) )
		cInscEst := C1F->C1F_IEST
	EndIf		
EndIf

Return cInscEst

//-------------------------------------------------------------------     
/*/{Protheus.doc} A102GCodBar   

Realiza a Montagem da Numeracao referente ao codigo de barra
que sera impresso na GNRE

@Param nValRec - Valor Total de Recolhimento

@Return cCodBarra - Numeros do Codigo de Barra para sua geracao

@author Rodrigo Aguilar
@since 01/10/2012
@version 1.0  
   
/*/
//------------------------------------------------------------------- 
Static Function A102GCodBar( nValRec ) 

Local cValRec    := StrZero( Val( StrTran( Str( nValRec ), ".", "") ), 11 )
Local cIdEstab   := ""

Local cCBarraAux := ""
Local cCodBkp    := ""                                               

/*-------------------------------------------------------------------
Busco no Cadastro de complemento de Empresa o codigo da Empresa/Organizacao
que ha identifique junto ao Febraban
---------------------------------------------------------------------*/
C1E->(DbSetOrder(3))
If C1E->(MsSeek( xFilial("C1E") + SM0->M0_CODFIL ) )
	cIdEstab   := Alltrim( C1E->C1E_CODFEB )
EndIf

/*-------------------------------------------------------------------
Caso não seja informado o codigo de Identificacao Junto a FEBRABAN
no cadastro de complemento de Empresa utilizo o CNPJ da mesma     
---------------------------------------------------------------------*/
If Empty( cIdEstab ) 
	cIdEstab := Left( SM0->M0_CGC, 8 ) 
EndIf

/*--------------------------------
Gerando o Primeiro Bloco
---------------------------------*/
cCBarraAux := "8" 				   		  		  		
cCBarraAux += "5"	    		   		  		  		
cCBarraAux += "8"				   		  		  		
cCBarraAux += StrZero( Val( Left( cValRec, 7 ) ), 7 )  

/*--------------------------------
Gerando o Segundo Bloco
---------------------------------*/
cCBarraAux += Right( cValRec, 4 )  		  		
cCBarraAux += Left( cIdEstab, 7 )        		

/*--------------------------------
Gerando o Terceiro Bloco
---------------------------------*/
cCBarraAux += SubStr( cIdEstab, 8, 11 )
If Len( SubStr( cIdEstab, 8, 11 ) ) < 11
	cCBarraAux += StrZero( 0, 11 - Len( SubStr( cIdEstab, 8, 11 ) ) )
EndIf

/*--------------------------------
Gerando o Quarto Bloco
---------------------------------*/
cCBarraAux += SubStr( cIdEstab, 19, 11 )
If Len( SubStr( cIdEstab, 19, 11 ) ) < 11
	cCBarraAux += StrZero( 0, 11 - Len( SubStr( cIdEstab, 19, 11 ) ) )
EndIf	

/*--------------------------------------------------
Guardo o Backup do Codigo de Barra Gerado e inicio
o calculo dos digitos verificadores
----------------------------------------------------*/
cCodBkp    := cCBarraAux
cCBarraAux := " "                                     

/*-----------------------------------------------
Calculando o Digito Verificador e Estruturando
o Primeiro Bloco
------------------------------------------------*/
cBlocoAux  := Substr( cCodBkp, 1, 3 )
cBlocoAux  += A102FDigV( cCodBkp )
cBlocoAux  += Substr( cCodBkp, 4, 7 )
cBlocoAux  += " "
cBlocoAux  += A102FDigV( cBlocoAux )

cCBarraAux := cBlocoAux

/*-----------------------------------------------
Calculando o Digito Verificador e Estruturando
o Segundo Bloco
------------------------------------------------*/
cBlocoAux  := " "
cBlocoAux  += Substr( cCodBkp, 11, 11 )
cBlocoAux  += " "
cBlocoAux  += A102FDigV( cBlocoAux )

cCBarraAux += cBlocoAux

/*-----------------------------------------------
Calculando o Digito Verificador e Estruturando
o Terceiro Bloco
------------------------------------------------*/
cBlocoAux  := " "
cBlocoAux  += Substr( cCodBkp, 22, 11 )
cBlocoAux  += " "
cBlocoAux  += A102FDigV( cBlocoAux )

cCBarraAux += cBlocoAux

/*-----------------------------------------------
Calculando o Digito Verificador e Estruturando
o Quarto Bloco
------------------------------------------------*/
cBlocoAux  := " "
cBlocoAux  += Substr( cCodBkp, 33, 11 )
cBlocoAux  += " "
cBlocoAux  += A102FDigV( cBlocoAux )

cCBarraAux += cBlocoAux

/*-------------------------------------
Finalizando o Codigo de Barra Criado
--------------------------------------*/
cCBarraAux := Alltrim( cCBarraAux )

Return ( cCBarraAux )                             

//-------------------------------------------------------------------     
/*/{Protheus.doc} A102FDigV   

Realiza o Calculo dos Digitos do codigo de Barra

@Param cAuxCBar - Trecho do Codigo de Barra para calculo
do digito

@Return cRet - Digito Calculado

@author Rodrigo Aguilar
@since 01/10/2012
@version 1.0  
   
/*/
//------------------------------------------------------------------- 
Static Function A102FDigV( cAuxCBar )

Local cRet      := ""
Local nTotSom   := 0        
Local nlZ       := 0 
Local nValDig   := 0   
Local nMod11    := 4        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza o calculo do digito verificador ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nlZ := 1 To Len( cAuxCBar )   
	If !Empty(Substr(cAuxCBar, nlZ, 1))
		nTotSom += ( Val( Substr(cAuxCBar, nlZ, 1) ) * nMod11 )
		nMod11 -= 1
	
		If nMod11 == 1
			nMod11 := 9
		EndIf                  
	EndIf
Next   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega-se o valor total calculado e se divide por 11, guardando o resto da divisao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValDig := Mod( nTotSom, 11 )	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o resto da divisao seja 0 ou 1 deve-se levar 0 para o digito, caso³
//³contrario deve-se levar a diferenca de 11 para o valor encontrado      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nValDig <= 1
	cRet := "0"
 Else
    cRet :=	Alltrim( Str( 11 - Mod( nTotSom, 11 ) ) )  
EndIf	

Return ( cRet )