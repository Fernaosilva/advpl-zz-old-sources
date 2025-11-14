#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R122 ³Autor  ³ Guilherme R. Gaiofatto ³Data ³ 05.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao de campos para Seguradora no Documento         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 											                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMS11R122()     

Local aRet       := {{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - Array com os dados SX2                                    ³
//³ aRet[02] - Array com os dados SIX                                    ³
//³ aRet[03] - Array com os dados SX3                                    ³
//³ aRet[04] - Array com os dados SX5                                    ³
//³ aRet[05] - Array com os dados SX7                                    ³
//³ aRet[06] - Array com os dados SXA                                    ³
//³ aRet[07] - Array com os dados SXB                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     

TMS11R122Des()

aRet[3] := TMS122SX3()   
aRet[5] := TMS122SX7()  
TMSAtuHlp()

Return( aRet )  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS122SX3 ³ Autor ³Guilherme R. Gaiofatto ³ Data ³ 05.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS122SX3()

Local aSX3      := {}                                             
Local aPropCpos := {}
Local cOrdem    := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICA AS PROPRIEDADES DOS CAMPOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
SX3->(DbSetOrder(2))

AAdd( aPropCpos, {'FILIAL'} )
AAdd( aPropCpos, {'OBRIGATORIO-NAO ALTERAVEL'} )
AAdd( aPropCpos, {'VIRTUAL'} )
AAdd( aPropCpos, {'NORMAL'} )
AAdd( aPropCpos, {'OBRIGATORIO-ALTERAVEL'})
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Filial)
If SX3->( MsSeek( "DT6_FILIAL" ) )
	AAdd( aPropCpos[1], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Obrigatorio - Nao Alteravel)
If SX3->( MsSeek( "DTC_LOTNFC" ) )
	AAdd( aPropCpos[2], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Virtual)
If SX3->( MsSeek( "DTY_NOMFOR" ) )
	AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
If SX3->( MsSeek( "DT3_ATALHO" ) )
	AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo OBRIGATORIO existente para gravar o Reserv e o Usado (Campo Obrigatorio - Alteravel)
If SX3->( MsSeek( "DT3_DESCRI" ) )
	AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("DV6"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DV6" .And. Empty(cOrdem)
	cOrdem  := SX3->X3_ORDEM
EndIf    

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DV6_CODSEG"))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DV6",;                                   //Arquivo
				cOrdem,;                                 //Ordem
				"DV6_CODSEG",;                          //Campo
				"C",;                                    //Tipo
				6,;                                     //Tamanho
				0,;                                      //Decimal
				"Cod. Seg. " ,;                        //Titulo
				"Cod. Aseg. ",;                         //Titulo SPA
				"Insurer Code",;                         //Titulo ENG
				"Cod. Seguradora",;    			         //Descricao
				"Cod. Asegurador",;				  		 //Descricao SPA
				"Insurer Code",;    			    	 //Descricao ENG
				"@!",;                                   //Picture
				"ExistCpo('SA2',M->DV6_CODSEG+AllTrim(M->DV6_LOJSEG),1)",;    	 //VALID
				aPropCpos[4][2][1],;                    //USADO
				"",;                                  //RELACAO
				"FOR",;                                     //F3
				1,;                                      //NIVEL
				aPropCpos[4][2][2],;                     //RESERV
				"",;                                     //CHECK
				"",;                                    //TRIGGER
				"S",;                                   //PROPRI
				"S",;                                   //BROWSE
				"A",;                                   //VISUAL
				"R",;                                   //CONTEXT
				"",;                                    //OBRIGAT
				"",;                                    //VLDUSER
				"",;          						    //CBOX
				"",;                                    //CBOX SPA
				"",;                                    //CBOX ENG
				"",;                                    //PICTVAR
				"",;                                    //WHEN
				"",;                                    //INIBRW
				"001",;                                     //SXG
				"",;                                    //FOLDER
				"S"})                                    //PYME
EndIf        

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DV6_LOJSEG"))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DV6",;                                   //Arquivo
				cOrdem,;                                 //Ordem
				"DV6_LOJSEG",;                          //Campo
				"C",;                                    //Tipo
				2,;                                     //Tamanho
				0,;                                      //Decimal
				"Loja Seg." ,;                        //Titulo
				"Tienda Aseg.",;                         //Titulo SPA
				"Insurer Unit",;                         //Titulo ENG
				"Loja Segurado",;    			         //Descricao
				"Tienda Asegurador ",;				  		 //Descricao SPA
				"Insurer Uni",;    			    	 //Descricao ENG
				"@!",;                                   //Picture
				"ExistCpo('SA2',M->DV6_CODSEG+AllTrim(M->DV6_LOJSEG),1)  ",;     								 //VALID
				aPropCpos[4][2][1],;                    //USADO
				"",;                                  //RELACAO
				"",;                                     //F3
				1,;                                      //NIVEL
				aPropCpos[4][2][2],;                     //RESERV
				"",;                                     //CHECK
				"",;                                    //TRIGGER
				"S",;                                   //PROPRI
				"S",;                                   //BROWSE
				"A",;                                   //VISUAL
				"R",;                                   //CONTEXT
				"",;                                    //OBRIGAT
				"",;                                    //VLDUSER
				"",;          						    //CBOX
				"",;                                    //CBOX SPA
				"",;                                    //CBOX ENG
				"",;                                    //PICTVAR
				"",;                                    //WHEN
				"",;                                    //INIBRW
				"002",;                                     //SXG
				"",;                                    //FOLDER
				"S"})                                    //PYME
EndIf 

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DV6_NOMSEG"))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DV6",;                                   //Arquivo
				cOrdem,;                                 //Ordem
				"DV6_NOMSEG",;                          //Campo
				"C",;                                    //Tipo
				40,;                                     //Tamanho
				0,;                                      //Decimal
				"Nome Seg." ,;                        //Titulo
				"Nom. Aseg. ",;                         //Titulo SPA
				"Insurer name",;                         //Titulo ENG
				"Nome Seguradora",;    			         //Descricao
				"Nombre Asegurador",;				  		 //Descricao SPA
				"Insurer name",;    			    	 //Descricao ENG
				"@!",;                                   //Picture
				"",;     								 //VALID
				aPropCpos[4][2][1],;                    //USADO
				"IF(INCLUI,'',POSICIONE('SA2',1,XFILIAL('SA2')+DV6->DV6_CODSEG+DV6->DV6_LOJSEG,'A2_NOME'))   ",;    //RELACAO
				"",;                                     //F3
				1,;                                      //NIVEL
				aPropCpos[4][2][2],;                     //RESERV
				"",;                                     //CHECK
				"",;                                    //TRIGGER
				"S",;                                   //PROPRI
				"N",;                                   //BROWSE
				"V",;                                   //VISUAL
				"V",;                                   //CONTEXT
				"",;                                    //OBRIGAT
				"",;                                    //VLDUSER
				"",;          						    //CBOX
				"",;                                    //CBOX SPA
				"",;                                    //CBOX ENG
				"",;                                    //PICTVAR
				"",;                                    //WHEN
				"",;                                    //INIBRW
				"",;                                     //SXG
				"",;                                    //FOLDER
				"S"})                                    //PYME
EndIf  

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DV6_APOL"))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"DV6",;                                   //Arquivo
				cOrdem,;                                 //Ordem
				"DV6_APOL",;                             //Campo
				"C",;                                    //Tipo
				15,;                                     //Tamanho
				0,;                                      //Decimal
				"Num. Apolice" ,;                        //Titulo
				"Num. Poliza ",;                         //Titulo SPA
				"Policy No.  ",;                         //Titulo ENG
				"Num. Apolice do Cliente",;    			 //Descricao
				"Numero Poliza de Cliente ",;			 //Descricao SPA
				"Costumer Policy Number",;    			 //Descricao ENG
				"@!",;                                   //Picture
				"",;     								 //VALID
				aPropCpos[4][2][1],;                    //USADO
				"",;                                  //RELACAO
				"",;                                     //F3
				1,;                                      //NIVEL
				aPropCpos[4][2][2],;                     //RESERV
				"",;                                     //CHECK
				"",;                                    //TRIGGER
				"S",;                                   //PROPRI
				"S",;                                   //BROWSE
				"A",;                                   //VISUAL
				"R",;                                   //CONTEXT
				"",;                                    //OBRIGAT
				"",;                                    //VLDUSER
				"",;          						    //CBOX
				"",;                                    //CBOX SPA
				"",;                                    //CBOX ENG
				"",;                                    //PICTVAR
				"",;                                    //WHEN
				"",;                                    //INIBRW
				"",;                                     //SXG
				"",;                                    //FOLDER
				"S"})                                    //PYME
EndIf
       
SX3->(DbSetOrder(1))
SX3->(MsSeek("SA2"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA2" .And. Empty(cOrdem)
	cOrdem  := SX3->X3_ORDEM
EndIf    

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("A2_APOLICE"))
	cOrdem := Soma1(cOrdem)
	Aadd(aSX3,{"SA2",;                                   //Arquivo
				cOrdem,;                                 //Ordem
				"A2_APOLICE",;                          //Campo
				"C",;                                    //Tipo
				15,;                                     //Tamanho
				0,;                                      //Decimal
				"Num. Apolice" ,;                        //Titulo
				"Num. Poliza ",;                         //Titulo SPA
				"Policy No.  ",;                         //Titulo ENG
				"Num. Apolice",;    			         //Descricao
				"Numero Poliza ",;				  		 //Descricao SPA
				"Policy Number",;    			    	 //Descricao ENG
				"@!",;                                   //Picture
				"",;     								 //VALID
				aPropCpos[4][2][1],;                    //USADO
				"",;                                  //RELACAO
				"",;                                     //F3
				1,;                                      //NIVEL
				aPropCpos[4][2][2],;                     //RESERV
				"",;                                     //CHECK
				"",;                                    //TRIGGER
				"S",;                                   //PROPRI
				"S",;                                   //BROWSE
				"A",;                                   //VISUAL
				"R",;                                   //CONTEXT
				"",;                                    //OBRIGAT
				"",;                                    //VLDUSER
				"",;          						    //CBOX
				"",;                                    //CBOX SPA
				"",;                                    //CBOX ENG
				"",;                                    //PICTVAR
				"",;                                    //WHEN
				"",;                                    //INIBRW
				"",;                                     //SXG
				"6",;                                    //FOLDER
				"S"})                                    //PYME
EndIf    
          

Return aSX3
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS122SX7 ³ Autor ³Guilherme R. Gaiofatto ³ Data ³ 11.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX7                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS122SX7()

Local aSX7    := {}
Local lExist  := .F.

	SX7->(DbSetOrder(1))
	If SX7->(!dbSeek('DV6_CODSEG'))
		While SX7->(!EoF()) .AnD. SX7->X7_CAMPO == 'DV6_CODSEG'
		    If SX7->X7_SEQUENC == "001" .And. SX7->X7_CAMPO == 'DV6_CODSEG'
		    	lExist := .T.
		    EndIf
			SX7->(DbSkip())
		EndDo
		If !lExist
		Aadd(aSX7,{	'DV6_CODSEG',; //Campo
					"001",;				//Sequencia
					"SA2->A2_NOME",;		//Regra
					"DV6_NOMSEG",;   	//Campo Dominio
					"P",;             //Tipo
					"S",;  				//Posiciona?
					"SA2",;					//Alias
					1,;					//Ordem do Indice
					'xFilial("SA2")+M->DV6_CODSEG+M->DV6_LOJSEG',;//Chave
					"S",;					//Proprietario
					""})//Condicao 
		EndIf			
	EndIf 
	If SX7->(!dbSeek('DV6_LOJSEG'))
		While SX7->(!EoF()) .AnD. SX7->X7_CAMPO == 'DV6_LOJSEG'
		    If SX7->X7_SEQUENC == "001" .And. SX7->X7_CAMPO == 'DV6_LOJSEG'
		    	lExist := .T.
		    EndIf
			SX7->(DbSkip())
		EndDo
		If !lExist
		Aadd(aSX7,{	'DV6_LOJSEG',; //Campo
					"001",;				//Sequencia
					"SA2->A2_NOME",;		//Regra
					"DV6_NOMSEG",;   	//Campo Dominio
					"P",;             //Tipo
					"S",;  				//Posiciona?
					"SA2",;					//Alias
					1,;					//Ordem do Indice
					'xFilial("SA2")+M->DV6_CODSEG+M->DV6_LOJSEG',;//Chave
					"S",;					//Proprietario
					""})//Condicao 
		EndIf			
	EndIf 

Return aSX7

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Guilherme R. Gaiofatto ³ Data ³05/12/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ    
              
									
PutHelp('PDV6_CODSEG',{'Código da Seguradora ','do Cliente.'},;        
						{'Código de la Asegurador','de Cliente.'},;
						{'Insurer code of the','Customer.'},.F.)   
						
PutHelp('PDV6_LOJSEG',{'Loja da Seguradora ','do Cliente.'},;        
						{'Tienda de la Asegurador','de Cliente.'},;
						{'Insurer unit of the','Customer.'},.F.)  
						
PutHelp('PDV6_NOMSEG',{'Nome da Seguradora ','do Cliente.'},;        
						{'nombre de la Asegurador','de Cliente.'},;
						{'Insurer name of the','Customer.'},.F.)	 

PutHelp('PDV6_APOL',{'Número da Apólice da Seguradora','do Cliente.'},;        
						{'Asegurador Número de Póliza del','Cliente.'},;
						{'Insurer Policy Number of the','Costumer.'},.F.)

PutHelp('PA2_APOLICE',{'Número da Apólice da Seguradora','do Fornecedor.'},;        
						{'Asegurador Número de Póliza del','Proveedor.'},;
						{'Insurer Policy Number of the','Supplier.'},.F.)	 
																								
						
Return(.T.)

/*            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R122Des³Autor  ³Guilherme R. Gaiofatto³ Data ³ 05.09.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                 

Function TMS11R122Des()

Local aRet 	:= {}                                                                       

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³                                              
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

AAdd( aRet, 'TMS11R122')
AAdd( aRet, 'Seguradora para CTE')
AAdd( aRet, AliasIndic("DV6") .And. DV6->(FieldPos('DV6_APOL')) > 0 ) 
AAdd( aRet, ' TFTLQD / 00000020579/2012')
AAdd( aRet, '' )           

Return( aRet )