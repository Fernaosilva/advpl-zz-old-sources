#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ                                                          
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R114 ³Autor  ³ GILSON                ³Data  ³ 07.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao de campos para Operadora de Frotas - PAMCARY       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 											              		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function TMS11R114()     

Local aRet       := {{},{},{},{},{},{},{},{},{}}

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
//³ aRet[08] - Funcao especifica para ser executada durante o Update     ³
//³ aRet[09] - Array com os dados SX6                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ     

TMS11R114Des()

aRet[1] := TMSAtuSX2()
aRet[2] := TMSAtuSIX()
aRet[3] := TMS114SX3()    
aRet[4] := TMSAtuSX5()
aRet[7] := TMS114SXB()
aRet[9] := TMSAtuSX6()
TMSAtuHlp()

Return( aRet )          
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX2 ³Autor  ³ Leandro Paulino      ³Data  ³03/10/2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX2                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX2()
Local aSX2      := {}
Local cPath     := Posicione('SX2',1,'DT6','X2_PATH')
Local cNome     := SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)

If !Aliasindic("DYH")
	AAdd(aSX2,{	"DYH",; 						//Chave
					cPath,;						//Path
					"DYH"+cNome,;				//Nome do Arquivo
					"Blq. Pagto.Contrato Carreteiro"	,;	//Nome Port
					"Blq. Pagto.Contrato Transport.",;	//Nome Esp
					"Lock Payment Contract Carter"	,;	//Nome Ing
					0,;							//Delete
					"E",;							//Modo - (C)Compartilhado ou (E)Exclusivo
					"",;							//TTS
					"",;							//Rotina
					"N",;							//Pyme											
					"DYH_FILIAL+DYH_FILORI+DYH_NUMCTC+DYH_SEQBLQ" })//Unico

EndIf

If !Aliasindic("DYI")
	AAdd(aSX2,{	"DYI",; 														//Chave
					cPath,;														//Path
					"DYI"+cNome,;												//Nome do Arquivo
					"Acerto Financeiro de Contratos",;					//Nome Port
					"Hit Contratos Financieros",;							//Nome Esp
					"Hit Financial Contracts"	,;							//Nome Ing
					0,;															//Delete
					"E",;															//Modo - (C)Compartilhado ou (E)Exclusivo
					"",;															//TTS
					"",;															//Rotina
					"N",;										  					//Pyme											
					"DYI_FILIAL+DYI_FILORI+DYI_NUMCTC+DYI_SEQBX" })	//Unico
					
EndIf
		
Return(aSX2)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSIX ³ Autor ³Gilson da Silva        ³ Data ³ 12.Jan.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza a chave do indice 2 da tabela DEL.                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSIX()
Local aSIX := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Motoristas X OPERADORAS ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SIX")

If SIX->(MsSeek("DEL2")) .And. Alltrim(CHAVE) <> "DEL_FILIAL+DEL_CODMOT+DEL_CODOPE+DEL_IDOPE"
	aadd(aSIX,{	"DEL",; 										//Indice
			"2",;                  							//Ordem
			"DEL_FILIAL+DEL_CODMOT+DEL_CODOPE+DEL_IDOPE",;	//Chave
			"Cod. Motorista + Cod. Operad. + Cartao ",; 				//Descricao Port.
			"",;											//Descricao Spa.
			"",;											//Descricao Eng.
			"S",;											//Proprietario
			"",; 											//F3
			"",; 											//NickName
			"S"})											//ShowPesq
EndIf


If !AliasIndic("DYH")
	aadd(aSIX,{	"DYH",; 												//Indice
			"1",;                  									//Ordem
			"DYH_FILIAL+DYH_FILORI+DYH_NUMCTC+DYH_SEQBLQ",;	//Chave
			"Fil.Origem + No.Contrato + Seq.Bloqeuio",; 		//Descricao Port.
			"",;															//Descricao Spa.
			"",;															//Descricao Eng.
			"S",;															//Proprietario
			"",; 															//F3
			"",; 															//NickName
			"S"})															//ShowPesq
EndIf			
			
If !AliasIndic("DYI")
	aadd(aSIX,{	"DYI",; 												//Indice
			"1",;                  									//Ordem
			"DYI_FILIAL+DYI_FILORI+DYI_NUMCTC+DYI_SEQBX",;	//Chave
			"Fil.Origem + No.Contrato + Seq.Baixa",;	 		//Descricao Port.
			"",;															//Descricao Spa.
			"",;															//Descricao Eng.
			"S",;															//Proprietario
			"",; 															//F3
			"",; 															//NickName
			"S"})															//ShowPesq
			
EndIf                    


Return(aSIX)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS114SX3 ³ Autor ³Gilson                 ³ Data ³ 07.12.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS114SX3()

Local aSX3      := {}                                             
Local aPropCpos := {}
Local cOrdem    := ""
Local cOrdemOld := "" 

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
If SX3->( MsSeek( "E2_NOMFOR" ) )
	AAdd( aPropCpos[3], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo existente para gravar o Reserv e o Usado (Campo Normal, sem obrigatoriedade)
If SX3->( MsSeek( "DT3_ATALHO" ) )
	AAdd( aPropCpos[4], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf
//--Pesquisa um campo usado em todos os módulos para gravar o Reserv e o Usado (Campo Não Obrigatorio - Alteravel)
If SX3->( MsSeek( "A1_BAIRRO" ) )
	AAdd( aPropCpos[5], {SX3->X3_USADO, SX3->X3_RESERV} )
EndIf                                           

SX3->(DbSetOrder(1))
SX3->(MsSeek("DEG"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DEG"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DEG_CERTDG"))
	
	Aadd(aSX3,{	"DEG",;							//Arquivo
				cOrdem,;						//Ordem
				"DEG_CERTDG",;			    	//Campo
				"C",;							//Tipo
				90,;							//Tamanho
				0,;					   			//Decimal
				"Certif. Dig.",;			    //Titulo
				"Certif. Dig.",;			    //Titulo SPA
				"Dig. Certif.",;			    //Titulo ENG
				"Certificado Digital",;         //Descricao
				"Certificado Digital",;		    //Descricao SPA
				"Digital Certificate",;         //Descricao ENG
				"@!S60",;				  		//Picture
				"",;				            //VALID
				aPropCpos[4][2][1],;			//USADO
				"",;							//RELACAO
				"DIR",;	   						//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;		    //RESERV
				"",;							//CHECK
				"N",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;	  						//CBOX
				"",;							//CBOX SPA
				"",;		 		  			//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"1",;							//FOLDER
				"N"})							//PYME 
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
				
EndIf				


SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DEG_FILCTR"))
	
	Aadd(aSX3,{	"DEG",;							//Arquivo
				cOrdem,;						//Ordem
				"DEG_FILCTR",;	    		    	//Campo
				"C",;							//Tipo
				TamSX3('DT6_FILIAL')[1],;	//Tamanho
				0,;					   			//Decimal
				"Filial Contr",;			    //Titulo
				"Sucursal Con",;			    //Titulo SPA
				"Contr Branch",;			    //Titulo ENG
				"Filial Contratante",;          //Descricao
				"Sucursal Contratante",;	    //Descricao SPA
				"Contracting Branch",;          //Descricao ENG
				"@!",; 	   						//Picture
				"ExistCpo('SM0', cEmpAnt + M->DEG_FILCTR) .And. TMSAE60Vld()",;   //VALID
				aPropCpos[4][2][1],;			//USADO
				"",;							//RELACAO
				"SM0",;   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;	  						//CBOX
				"",;							//CBOX SPA
				"",;		 		  			//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"033",;							//SXG
				"1",;							//FOLDER
				"N"})							//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
				
EndIf


SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DEG_NOMCTR"))
	
	Aadd(aSX3,{"DEG",;						//Arquivo
				cOrdem,;					//Ordem
				"DEG_NOMCTR",; 		    	//Campo
				"C",;						//Tipo
				20,;                 		//Tamanho
				0,;							//Decimal
				"Desc. Filial" ,;					//Titulo
				"Desc. Suc.",;						//Titulo SPA
				"Desc. Branch",;   				//Titulo ENG
				"Descrição Filial Contra.",;	//Descricao
				"Descripcion Suc.Contra",;		//Descricao SPA
				"Contra Branch Description",;	//Descricao ENG
				"@!",; 								//Picture
				"",;  						//VALID
				aPropCpos[4][2][1],;					//USADO
				"If(!Inclui,Posicione('SM0',1,cEmpAnt+DEG->DEG_FILCTR,'M0_FILIAL'),'')",;  //RELACAO
				"",;				   	    //F3
				1,;					    	//NIVEL
				aPropCpos[4][2][2],;		//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"V",;						//VISUAL
				"V",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"",;						//CBOX
				"",;						//CBOX SPA
				"",;						//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",; //INIBRW
				"033",;								//SXG
				"1",;						//FOLDER
				"N"})						//PYME  
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf	   

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DEG_CALPDG"))
	
	Aadd(aSX3,{	"DEG",;						//Arquivo
				cOrdem,;							//Ordem
				"DEG_CALPDG",;	    		   //Campo
				"C",;								//Tipo
				01,;								//Tamanho
				0,;					   		//Decimal
				"Calc.Pedagio",;				//Titulo
				"Calc.Peaje",;				   //Titulo SPA
				"Calc. Toll",;				   //Titulo ENG
				"Calculo do Pedagio",;     //Descricao
				"Calculo del Peaje",;		//Descricao SPA
				"Calculation of the toll",;//Descricao ENG
				"@!",; 		   				//Picture
				'Pertence("12")',;   		//VALID
				aPropCpos[4][2][1],;			//USADO
				"'1'",;								//RELACAO
				"",;			   				//F3
				1,;		   					//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"1=Operadora;2=SIGATMS",;	//CBOX
				"1=Operadora;2=SIGATMS",;	//CBOX SPA
				"1=Operator;2=SIGATMS",;	//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"N"})								//PYME    
								
EndIf


SX3->(DbSetOrder(1))
SX3->(MsSeek("DEL"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DEL"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DEL_STATUS"))
	
	Aadd(aSX3,{	"DEL",;										//Arquivo
				cOrdem,;						  					//Ordem
				"DEL_STATUS",;			     					//Campo
				"C",;												//Tipo
				01,;					  		  					//Tamanho
				0,;					  							//Decimal
				"Status Cart.",;			   				//Titulo
				"Estatus Tarj",;			   				//Titulo SPA
				"Card Status",;			  					//Titulo ENG
				"Status do Cartão",;       				//Descricao
				"Estatus de la tarjeta",;					//Descricao SPA
				"Card Status",; 								//Descricao ENG
				"@!",;				  							//Picture
				"",;				            				//VALID
				aPropCpos[4][2][1],;							//USADO
				"",;												//RELACAO
				"",;	   										//F3
				1,;		   									//NIVEL
				aPropCpos[4][2][2],;		   				//RESERV
				"",;												//CHECK
				"N",;												//TRIGGER
				"S",;												//PROPRI
				"N",;												//BROWSE
				"V",;												//VISUAL
				"R",;												//CONTEXT
				"",;												//OBRIGAT
				"",;												//VLDUSER
				"1=Liberado;2=Bloqueado;3=Cancelado",;	//CBOX
				"1=Liberado;2=Bloqueado;3=Anulado",;	//CBOX SPA
				"1=Released;2=Blocked;3=Canceled",;		//CBOX ENG
				"",;												//PICTVAR
				"",;												//WHEN
				"",;												//INIBRW
				"",;												//SXG
				"1",;												//FOLDER
				"N"})												//PYME 
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf       

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DEL_TIPOID"))
	
	Aadd(aSX3,{"DEL",;														//Arquivo
				cOrdem,;															//Ordem
				"DEL_TIPOID",; 		    									//Campo
				"C",;																//Tipo
				03,;                 										//Tamanho
				0,;																//Decimal
				"Tipo ID" ,;													//Titulo
				"Tipo ID",;														//Titulo SPA
				"ID Type",;   													//Titulo ENG
				"Tipo de Cartão do Favorecido",;							//Descricao
				"Tipo  Tarjeta Favorecido",;								//Descricao SPA
				"Beneficiary Card Type",;									//Descricao ENG
				"@!",; 															//Picture
				"Vazio() .Or. ExistCpo('SX5','ME'+M->DEL_TIPOID)",;//VALID
				aPropCpos[4][2][1],;											//USADO
				"",; 																//RELACAO
				"ME",;				   	    								//F3
				1,;					   									 	//NIVEL
				aPropCpos[4][2][2],;											//RESERV
				"",;				  												//CHECK
				"",;																//TRIGGER
				"S",;																//PROPRI
				"N",;																//BROWSE
				"A",;																//VISUAL
				"R",;																//CONTEXT
				"",;																//OBRIGAT
				"",;																//VLDUSER
				"",;																//CBOX
				"",;																//CBOX SPA
				"",;																//CBOX ENG
				"",;																//PICTVAR
				"",;																//WHEN
				"",; 																//INIBRW
				"",;																//SXG
				"1",;																//FOLDER
				"N"})																//PYME  
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf


SX3->(DbSetOrder(1))
SX3->(MsSeek("DUP"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUP"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DUP_FORPAG"))
	
	Aadd(aSX3,{	"DUP",;															//Arquivo
				cOrdem,;																//Ordem
				"DUP_FORPAG",;			    										//Campo
				"C",;																	//Tipo
				01,;																	//Tamanho
				0,;					   											//Decimal
				"Meio Pg.Frt.",;			    									//Titulo
				"Medio Pg. Fl",;			  									  	//Titulo SPA
				"Fre.Pay.Term",;			    									//Titulo ENG
				"Meio de Pagamento do Frete",;        						//Descricao
				"Medio de Pago del Flete",;		    						//Descricao SPA
				"Freight Payment Term",;         							//Descricao ENG
				"@!",;				  												//Picture
				"",;				          									  	//VALID
				aPropCpos[4][2][1],;												//USADO
				"",;																	//RELACAO
				"",;	   															//F3
				1,;		   														//NIVEL
				aPropCpos[4][2][2],;		    									//RESERV
				"",;																	//CHECK
				"N",;																	//TRIGGER
				"S",;																	//PROPRI
				"N",;																	//BROWSE
				"A",;																	//VISUAL
				"R",;																	//CONTEXT
				"",;																	//OBRIGAT
				"",;																	//VLDUSER
				"0=Não Utiliza;1=Cartao;2=Conta Deposito;3=Ambos",;	//CBOX
				"0=No Utiliza;1=Tarjeta;2=Cuenta Deposito;3=Ambos",;	//CBOX SPA
				"0=Do not use;1=Card;2=Depposit Account;3=Both",;		//CBOX ENG
				"",;																	//PICTVAR
				"",;																	//WHEN
				"",;																	//INIBRW
				"",;																	//SXG
				"1",;																	//FOLDER
				"N"})																	//PYME 
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf    


SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DUP_TPSPDG"))
	
	Aadd(aSX3,{"DUP",;						//Arquivo
				cOrdem,;							//Ordem
				"DUP_TPSPDG",; 		    	//Campo
				"C",;					  			//Tipo
				01,;                 		//Tamanho
				0,;								//Decimal
				"Tp Pgt Pedag" ,;				//Titulo
				"Tp Pag Peaje",;				//Titulo SPA
				"Toll Paym Tp",;   			//Titulo ENG
				"Tipo pagamento Pedagio",;	//Descricao
				"Tipo Pago Peaje",;			//Descricao SPA
				"Toll Payment Type",;		//Descricao ENG
				"@!",; 							//Picture
				"",;  							//VALID
				aPropCpos[4][2][1],;			//USADO
				"",;  							//RELACAO
				"MR",;				   	   //F3
				1,;					    		//NIVEL
				aPropCpos[4][2][2],;			//RESERV
				"",;								//CHECK
				"",;								//TRIGGER
				"S",;								//PROPRI
				"S",;								//BROWSE
				"A",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;								//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",; 								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"N"})								//PYME  
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf   
                  
                
SX3->(DbSetOrder(1))
SX3->(MsSeek("DTQ"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTQ"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DTQ_IDOPE"))
	
	Aadd(aSX3,{	"DTQ",;						//Arquivo
				cOrdem,;							//Ordem
				"DTQ_IDOPE",;			    	//Campo
				"C",;								//Tipo
				20,;								//Tamanho
				0,;					   		//Decimal
				"Id.Ope.Vge.",;			   //Titulo
				"Id.Ope.Vge.",;			   //Titulo SPA
				"Trip Identif",;			   //Titulo ENG
				"Identificador da Viagem",;//Descricao
				"Identificador de Viaje",;	//Descricao SPA
				"Trip Identifier",;			//Descricao ENG
				"@!",;				  			//Picture
				"",;				            //VALID
				aPropCpos[4][2][1],;			//USADO
				"",;								//RELACAO
				"",;	   						//F3
				1,;		   					//NIVEL
				aPropCpos[4][2][2],;		   //RESERV
				"",;								//CHECK
				"N",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"V",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"",;								//CBOX
				"",;								//CBOX SPA
				"",;		 		  				//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"1",;								//FOLDER
				"N"})								//PYME 
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf        
    


SX3->(DbSetOrder(1))
SX3->(MsSeek("DTR"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTR"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

If SX3->(!MsSeek("DTR_CIOT"))
	
	Aadd(aSX3,{"DTR",;							//Arquivo
				cOrdem,;								//Ordem
				"DTR_CIOT",; 		   	 		//Campo
				"C",;									//Tipo
				17,;                 			//Tamanho
				0,;									//Decimal
				"CIOT" ,;							//Titulo
				"CIOT",;								//Titulo SPA
				"CIOT",;   			  				//Titulo ENG
				"Cod. Ident.Operac.Transp.",;	//Descricao
				"Cod. Ident.Operac.Transp.",;	//Descricao SPA
				"Cod. Operat.Ident.Transp.",; //Descricao ENG
				"@!",; 								//Picture
				"",;  								//VALID
				aPropCpos[5][2][1],;				//USADO
				"",;  								//RELACAO
				"",;				   	   		//F3
				1,;					    			//NIVEL
				aPropCpos[5][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",; 									//INIBRW
				"",;									//SXG
				"3",;									//FOLDER
				"N"})	 								//PYME  
				
EndIf


SX3->(DbSetOrder(1))
SX3->(MsSeek("SA2"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA2"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("A2_STRNTRC"))
	
	Aadd(aSX3,{	"SA2",;						//Arquivo
				cOrdem,;							//Ordem
				"A2_STRNTRC",;			    	//Campo
				"C",;								//Tipo
				01,;								//Tamanho
				0,;					   		//Decimal
				"Status RNTRC",;			   //Titulo
				"Stat. RNTRC" ,;			   //Titulo SPA
				"RNTRC Status",;			   //Titulo ENG
				"Status RNTRC",;         	//Descricao
				"",;		   					//Descricao SPA
				"",;         					//Descricao ENG
				"@!",;				  			//Picture
				"",;				            //VALID
				aPropCpos[4][2][1],;			//USADO
				"",;								//RELACAO
				"",;	   						//F3
				1,;		   					//NIVEL
				aPropCpos[4][2][2],;		   //RESERV
				"",;								//CHECK
				"N",;								//TRIGGER
				"S",;								//PROPRI
				"N",;								//BROWSE
				"V",;								//VISUAL
				"R",;								//CONTEXT
				"",;								//OBRIGAT
				"",;								//VLDUSER
				"1=Ativo;2=Inativo",;		//CBOX
				"1=Activo;2=Inactivo",;		//CBOX SPA
				"1= Active; 2=Inactive",;	//CBOX ENG
				"",;								//PICTVAR
				"",;								//WHEN
				"",;								//INIBRW
				"",;								//SXG
				"6",;								//FOLDER
				"N"})								//PYME   
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf       

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("A2_TPRNTRC"))
	
	Aadd(aSX3,{"SA2",;				//Arquivo
				cOrdem,;					//Ordem
				"A2_TPRNTRC",; 		//Campo
				"C",;						//Tipo
				01,;                 //Tamanho
				0,;						//Decimal
				"Tipo RNTRC" ,;		//Titulo
				"Tipo RNTRC",;			//Titulo SPA
				"RNTRC Type",;			//Titulo ENG
				"Tipo do RNTRC",;		//Descricao
				"",;						//Descricao SPA
				"",;						//Descricao ENG
				"@!",; 					//Picture
				"",;  					//VALID
				aPropCpos[4][2][1],;	//USADO
				"",;  					//RELACAO
				"",;				   	//F3
				1,;					   //NIVEL
				aPropCpos[4][2][2],;	//RESERV
				"",;						//CHECK
				"",;						//TRIGGER
				"S",;						//PROPRI
				"N",;						//BROWSE
				"V",;						//VISUAL
				"R",;						//CONTEXT
				"",;						//OBRIGAT
				"",;						//VLDUSER
				"1=TAC;2=ETC;3=CTC",;//CBOX
				"1=TAC;2=ETC;3=CTC",;//CBOX SPA
				"1=TAC;2=ETC;3=CTC",;//CBOX ENG
				"",;						//PICTVAR
				"",;						//WHEN
				"",; 						//INIBRW
				"",;						//SXG
				"6",;						//FOLDER
				"N"})						//PYME  
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf
       
SX3->(DbSetOrder(2))
If SX3->(!MsSeek("A2_EQPTAC"))
	
	Aadd(aSX3,{"SA2",;					//Arquivo
				cOrdem,;						//Ordem
				"A2_EQPTAC",; 		    	//Campo
				"C",;							//Tipo
				01,;                 	//Tamanho
				0,;							//Decimal
				"Equipara TAC" ,;			//Titulo
				"Equipara TAC",;			//Titulo SPA
				"Match TAC",;	   		//Titulo ENG
				"Equipara a um TAC",;	//Descricao
				"Equipara a un TAC",;	//Descricao SPA
				"Match to a TAC",;		//Descricao ENG
				"@!",; 						//Picture
				"",;  						//VALID
				aPropCpos[4][2][1],;		//USADO
				"",;  						//RELACAO
				"",;				   	   //F3
				1,;					    	//NIVEL
				aPropCpos[4][2][2],;		//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"V",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"1=Sim;2=Nao",;			//CBOX
				"1=Si;2=No",;				//CBOX SPA
				"1=Yes;2=No",;				//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",; 							//INIBRW
				"",;							//SXG
				"6",;							//FOLDER
				"N"})							//PYME  
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("A2_TPCONTA"))
	
	Aadd(aSX3,{"SA2",;											//Arquivo
				cOrdem,;												//Ordem
				"A2_TPCONTA",; 			  					 	//Campo
				"C",;													//Tipo
				01,;                 							//Tamanho
				0,;													//Decimal
				"Tipo Conta" ,;									//Titulo
				"Tipo Cuenta",;									//Titulo SPA
				"Account Type",;    								//Titulo ENG
				"Tipo de Conta Bancaria",;						//Descricao
				"Tipo Cuenta Bancaria",;						//Descricao SPA
				"Bank Account Type",;							//Descricao ENG
				"@!",; 												//Picture
				"",;  												//VALID
				aPropCpos[4][2][1],;								//USADO
				"",;  												//RELACAO
				"",;									   	   	//F3
				1,;					    							//NIVEL
				aPropCpos[4][2][2],;								//RESERV
				"",;					  								//CHECK
				"",;													//TRIGGER
				"S",;													//PROPRI
				"N",;													//BROWSE
				"A",;													//VISUAL
				"R",;													//CONTEXT
				"",;													//OBRIGAT
				"",;													//VLDUSER
				"1=Conta Corrente;2=Poupanca",;				//CBOX
				"1=Cuenta Corriente;2=Ahorro",;				//CBOX SPA
				"1=Current Account; 2= Savings Account",;	//CBOX ENG
				"",;													//PICTVAR
				"",;													//WHEN
				"",; 													//INIBRW
				"",;													//SXG
				"2",;													//FOLDER
				"N"})													//PYME  
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf          
  

SX3->(DbSetOrder(1))
SX3->(MsSeek("DA4"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DA4"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DA4_DDD"))
	
	Aadd(aSX3,{	"DA4",;					//Arquivo
				cOrdem,;						//Ordem
				"DA4_DDD",;			    	//Campo
				"C",;							//Tipo
				03,;							//Tamanho
				0,;					   	//Decimal
				"DDD",;			 			//Titulo
				"DDD",;			    		//Titulo SPA
				"Area Code",;			   //Titulo ENG
				"Codigo DDD",;       	//Descricao
				"",;		    				//Descricao SPA
				"",;     			   	//Descricao ENG
				"999",;				  		//Picture
				"",;				         //VALID
				aPropCpos[4][2][1],;		//USADO
				"",;							//RELACAO
				"",;	   					//F3
				1,;		   				//NIVEL
				aPropCpos[4][2][2],;    //RESERV
				"",;							//CHECK
				"N",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"A",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;	  						//CBOX
				"",;							//CBOX SPA
				"",;		 		  			//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"1",;							//FOLDER
				"N"})							//PYME 
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
				
EndIf				


SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DA4_CODMUN"))
	
	Aadd(aSX3,{	"DA4",;												//Arquivo
				cOrdem,;													//Ordem
				"DA4_CODMUN",;	    		   					 	//Campo
				"C",;														//Tipo
				05,;														//Tamanho
				0,;					   								//Decimal
				"Cod. Municip",;			    						//Titulo
				"Cod. Municip",;			    						//Titulo SPA
				"City Code",;			    							//Titulo ENG
				"Codigo IBGE do Municipio",;          			//Descricao
				"Codigo IBGE del Municip",;	    				//Descricao SPA
				"IBGE City Code",;         						//Descricao ENG
				"@!",; 	   											//Picture
				"ExistCpo('CC2',M->DA4_EST+M->DA4_CODMUN)",; //VALID
				aPropCpos[4][2][1],;									//USADO
				"",;														//RELACAO
				"CC2",;   	   										//F3
				1,;		   											//NIVEL
				aPropCpos[4][2][2],;									//RESERV
				"",;														//CHECK
				"",;														//TRIGGER
				"S",;														//PROPRI
				"N",;														//BROWSE
				"A",;														//VISUAL
				"R",;														//CONTEXT
				"",;														//OBRIGAT
				"",;														//VLDUSER
				"",;	  													//CBOX
				"",;														//CBOX SPA
				"",;		 		  										//CBOX ENG
				"",;														//PICTVAR
				"",;														//WHEN
				"",;														//INIBRW
				"",;														//SXG
				"1",;														//FOLDER
				"N"})								 						//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
				
EndIf
                
SX3->(DbSetOrder(1))
SX3->(MsSeek("SE2"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SE2"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("E2_CODOPE"))
	
	Aadd(aSX3,{	"SE2",;																	//Arquivo
				cOrdem,;																		//Ordem
				"E2_CODOPE",;	    												   	//Campo
				"C",;				  															//Tipo
				02,;																			//Tamanho
				0,;															   			//Decimal
				"Cod. Operad.",;				    										//Titulo
				"Cod. Operad.",;			    											//Titulo SPA
				"Operat. Code",;			    											//Titulo ENG
				"Codigo Operadora de Frete",;											//Descricao
				"Cod.de la Operadora Flete"  ,;										//Descricao SPA
				"Operador Code Freigh",;    											//Descricao ENG
				"@!",; 	   																//Picture
				"Vazio().OR.TmsValField('M->E2_CODOPE',.T.,'E2_NOMOPE')",;  //VALID
				aPropCpos[5][2][1],;														//USADO
				"",;																			//RELACAO
				"DEG",;   	   															//F3
				1,;		   																//NIVEL
				aPropCpos[5][2][2],;														//RESERV
				"",;																			//CHECK
				"",;																			//TRIGGER
				"S",;																			//PROPRI
				"N",;																			//BROWSE
				"V",;																			//VISUAL
				"R",;																			//CONTEXT
				"",;																			//OBRIGAT
				"",;																			//VLDUSER
				"",;	  																		//CBOX
				"",;																			//CBOX SPA
				"",;		 		  															//CBOX ENG
				"",;																			//PICTVAR
				"",;																			//WHEN
				"",;																			//INIBRW
				"",;																			//SXG
				"1",;																			//FOLDER
				"N"})																			//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem				
				
EndIf
               
SX3->(DbSetOrder(2))
If SX3->(!MsSeek("E2_NOMOPE"))
	
	Aadd(aSX3,{	"SE2",;																			//Arquivo
				cOrdem,;																				//Ordem
				"E2_NOMOPE",;	    		   													//Campo
				"C",;																					//Tipo
				TamSX3("DEG_NOMOPE")[1],	;													//Tamanho
				0,;					   															//Decimal
				"Nome Operad.",;			  														//Titulo
				"Nom. Operad.",;			    													//Titulo SPA
				"Operat. Name",;			    													//Titulo ENG
				"Nome da Operadora de Frete",;												//Descricao
				"Nom. de la Operadora Flete"  ,;												//Descricao SPA
				"Operador Code Freigh",;    													//Descricao ENG
				"@!",; 	   																		//Picture
				"",;   																				//VALID
				aPropCpos[3][2][1],;																//USADO
				'If(!Inclui,TMSValField("SE2->E2_CODOPE",.F.,"E2_NOMOPE"),"")',;//RELACAO
				"",; 	  	   																		//F3
				1,;		   																		//NIVEL
				aPropCpos[3][2][2],;																//RESERV
				"",;																					//CHECK
				"",;																					//TRIGGER
				"S",;																					//PROPRI
				"N",;																					//BROWSE
				"V",;																					//VISUAL
				"V",;																					//CONTEXT
				"",;																					//OBRIGAT
				"",;																					//VLDUSER
				"",;	  																				//CBOX
				"",;																					//CBOX SPA
				"",;		 		  																	//CBOX ENG
				"",;						  															//PICTVAR
				"",;																					//WHEN
				"",;//INIBRW
				"",;																					//SXG
				"1",;																					//FOLDER
				"N"})																					//PYME
EndIf


SX3->(DbSetOrder(1))
SX3->(MsSeek("DTY"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTY"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DTY_FILLIB"))
	
	Aadd(aSX3,{	"DTY",;												//Arquivo
				cOrdem,;													//Ordem
				"DTY_FILLIB",;	    									//Campo
				"C",;				  										//Tipo
				TamSX3('DT6_FILIAL')[1],;							//Tamanho
				0,;													   //Decimal
				"Fil. Libera.",;				    					//Titulo
				"Suc. Libera.",;			    						//Titulo SPA
				"Brn. Release",;			    						//Titulo ENG
				"Filial de Liberacao",;								//Descricao
				"Sucursal de Loberacion",;							//Descricao SPA
				"Branch Release",;				 					//Descricao ENG
				"@!",; 	   											//Picture
				"ExistCpo('SM0', cEmpAnt + M->DTY_FILLIB)",;	//VALID
				aPropCpos[4][2][1],;									//USADO
				"",;														//RELACAO
				"SM0",;   	   										//F3
				1,;		   											//NIVEL
				aPropCpos[4][2][2],;									//RESERV
				"",;														//CHECK
				"",;														//TRIGGER
				"S",;														//PROPRI
				"N",;														//BROWSE
				"A",;														//VISUAL
				"R",;														//CONTEXT
				"",;														//OBRIGAT
				"",;														//VLDUSER
				"",;	  													//CBOX
				"",;														//CBOX SPA
				"",;		 		  										//CBOX ENG
				"",;														//PICTVAR
				"",;														//WHEN
				"",;														//INIBRW
				"033",;													//SXG
				"1",;														//FOLDER
				"N"})														//PYME    								

	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld	//Guarda o Ultima ordem
	
EndIf

SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DTY_PARCTC"))	
	Aadd(aSX3,{	"DTY",;												//Arquivo
				cOrdem,;													//Ordem
				"DTY_PARCTC",;	    									//Campo
				"C",;				  										//Tipo
				2,;														//Tamanho
				0,;													   //Decimal
				"Parcela Ope.",;				    					//Titulo
				"Parte Opera.",;			    						//Titulo SPA
				"Parcel Ope.",;			    						//Titulo ENG
				"Parcela Operadora",;								//Descricao
				"Parcela portador ",;								//Descricao SPA
				"Parcel Operador ",;				 					//Descricao ENG
				"@99",; 	   											//Picture
				"",;														//VALID
				aPropCpos[4][2][1],;									//USADO
				"",;														//RELACAO
				"",;	   	   										//F3
				1,;		   											//NIVEL
				aPropCpos[4][2][2],;									//RESERV
				"",;														//CHECK
				"",;														//TRIGGER
				"S",;														//PROPRI
				"N",;														//BROWSE
				"V",;														//VISUAL
				"R",;														//CONTEXT
				"",;														//OBRIGAT
				"",;														//VLDUSER
				"",;	  													//CBOX
				"",;														//CBOX SPA
				"",;		 		  										//CBOX ENG
				"",;														//PICTVAR
				"",;														//WHEN
				"",;														//INIBRW
				"",;														//SXG
				"1",;														//FOLDER
				"N"})														//PYME    								
EndIf

SX3->(DbSetOrder(1))
SX3->(MsSeek("DYH"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DYH"
	cOrdemOld  := SX3->X3_ORDEM
Else
	cOrdemOld := '00'	
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))

If SX3->(!MsSeek("DYH_FILIAL"))	
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_FILIAL",;	    		    	//Campo
				"C",;									//Tipo
				TamSX3('DT6_FILIAL')[1],;		//Tamanho
				0,;					   			//Decimal
				"Filial",;						   //Titulo
				"Sucursal",;					   //Titulo SPA
				"Branch",;					    	//Titulo ENG
				"Filial do Sistema",;	      //Descricao
				"Sucursal del Sistema",;	   //Descricao SPA
				"System Branch",;			      //Descricao ENG
				"@!",; 	   						//Picture
				"",;								   //VALID
				aPropCpos[1][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[1][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"033",;								//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_FILORI"))	
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_FILORI",;	    		    	//Campo
				"C",;									//Tipo
				TamSX3('DT6_FILIAL')[1],;		//Tamanho
				0,;					   			//Decimal
				"Fil.Origem",;					   //Titulo
				"Suc. Origen",;					   //Titulo SPA
				"Brn.Origin",;				    	//Titulo ENG
				"Filial de Origem",;		      //Descricao
				"Sucursal de Origen",;		   //Descricao SPA
				"Branch of Origin",;		      //Descricao ENG
				"@!",; 	   						//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"033",;								//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_NUMCTC"))	
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_NUMCTC",;	    		    	//Campo
				"C",;									//Tipo
				9,;									//Tamanho
				0,;					   			//Decimal
				"No.Contrato",;				   //Titulo
				"Nº Contrato",;					   //Titulo SPA
				"Contr.Number",;			    	//Titulo ENG
				"Numero do Contrato",;	      //Descricao
				"Numero del Contrato",;		   //Descricao SPA
				"Contract Number",;		      //Descricao ENG
				"@!",; 	   						//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"018",;								//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_SEQBLQ"))	
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_SEQBLQ",;	    		    	//Campo
				"C",;									//Tipo
				2,;									//Tamanho
				0,;					   			//Decimal
				"Seq.Bloqueio",;				   //Titulo
				"Sec.Bloqueio",;					   //Titulo SPA
				"Blk.Sequence",;			    	//Titulo ENG
				"Sequencia de Bloqueio",;	      //Descricao
				"Secuencia del Bloqeuio",;	//Descricao SPA
				"Blocker Sequence",;		      //Descricao ENG
				"@!",; 	   						//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"018",;								//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_DATBLQ"))	
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_DATBLQ",;	    		    	//Campo
				"D",;									//Tipo
				8,;									//Tamanho
				0,;					   			//Decimal
				"Data Blq.",;					   //Titulo
				"Fecha Cierre",;				   //Titulo SPA
				"Date Locking",;			    	//Titulo ENG
				"Data do Bloqueio",;	      	//Descricao
				"Fecha de Cierre",;				//Descricao SPA
				"Date Locking",;		      	//Descricao ENG
				"",;	 	   						//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_HORBLQ"))	
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_HORBLQ",;	    		    	//Campo
				"C",;									//Tipo
				4,;									//Tamanho
				0,;					   			//Decimal
				"Hora Blq.",;				   //Titulo
				"Hora Cierre",;					   //Titulo SPA
				"Issue Lock.",;			    	//Titulo ENG
				"Hora do Bloqueio",;	      	//Descricao
				"Hora de Cierre",;				//Descricao SPA
				"Issue Locking",;		      	//Descricao ENG
				"@R 99:99",;  						//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_USRBLQ"))
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_USRBLQ",;	    		    	//Campo
				"C",;									//Tipo
				6,;									//Tamanho
				0,;					   			//Decimal
				"Usuario Blq.",;				   //Titulo
				"Usr. Cierre",;					   //Titulo SPA
				"User Locking",;			    	//Titulo ENG
				"Usuario de Bloqueio",;      	//Descricao
				"Usuario de Cierre",;			//Descricao SPA
				"User Locking",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"RetCodUsr()",;					//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_NOMBLQ"))                           
	Aadd(aSX3,{"DYH",;							//Arquivo
		cOrdem,;										//Ordem
		"DYH_NOMBLQ",;								//Campo
		"C",;											//Tipo
		30,;											//Tamanho
		0,;											//Decimal
		"Nome Usr.Blq",;							//Titulo
		"Nom. Usr.Blq",;			   			//Titulo SPA
		"Name Usr.Loc",;			      		//Titulo ENG
		"Nome Usuario de Bloqueio",;			//Descricao
		"Nombre Usuario de Cierre",;			//Descricao SPA
		"Nome Usuario Aprovador",;				//Descricao ENG
		"@!",;	  									//Picture
		"",;											//VALID                           
		aPropCpos[4][2][1],;						//USADO
		"UsrFullName(M->DYH_USRBLQ)",;//RELACAO
		"",;											//F3
		1,;						//NIVEL
		aPropCpos[4][2][2],;				//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"1",;						//FOLDER
		"N"})						//PYME

	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
		
EndIf


If SX3->(!MsSeek("DYH_MOTBLQ"))
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_MOTBLQ",;	    		    	//Campo
				"M",;									//Tipo
				80,;									//Tamanho
				0,;					   			//Decimal
				"Motivo Blq.",;				   //Titulo
				"Razón Blq.",;					   //Titulo SPA
				"Reason Lock.",;			    	//Titulo ENG
				"Motivo de Bloqueio",;      	//Descricao
				"Razón de Cierre",;			//Descricao SPA
				"Reason Locking",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

//--Campos para Liberação
If SX3->(!MsSeek("DYH_DATLIB"))	
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_DATLIB",;	    		    	//Campo
				"D",;									//Tipo
				8,;									//Tamanho
				0,;					   			//Decimal
				"Data Lib.",;					   //Titulo
				"Fecha Lib.",;					   //Titulo SPA
				"Release Date",;			    	//Titulo ENG
				"Data da Liberacao",;	     	//Descricao
				"Fecha Liberacion",;				//Descricao SPA
				"Release Date",;		      	//Descricao ENG
				"",;	 	   						//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_HORLIB"))	
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_HORLIB",;	    		    	//Campo
				"C",;									//Tipo
				4,;									//Tamanho
				0,;					   			//Decimal
				"Hora Lib.",;				   	//Titulo
				"Hora Lib.",;				 	  //Titulo SPA
				"Rel.Issue",;			    		//Titulo ENG
				"Hora da Liberacao",;	      //Descricao
				"Hora de Cierre",;				//Descricao SPA
				"Issue Release",;		      	//Descricao ENG
				"@R 99:99",;  						//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_USRLIB"))
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_USRLIB",;	    		    	//Campo
				"C",;									//Tipo
				6,;									//Tamanho
				0,;					   			//Decimal
				"Usuario Lib.",;				   //Titulo
				"Usuario Lib.",;					   //Titulo SPA
				"User Release",;			    	//Titulo ENG
				"Usuario Liberacao",;      	//Descricao
				"Usuario Liberacion",;			//Descricao SPA
				"User Release",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"RetCodUsr()",;					//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYH_NOMLIB"))                           
	Aadd(aSX3,{"DYH",;							//Arquivo
		cOrdem,;										//Ordem
		"DYH_NOMLIB",;								//Campo
		"C",;											//Tipo
		30,;											//Tamanho
		0,;											//Decimal
		"Nome Usr.LIB",;							//Titulo
		"Nom. Usr.Lib",;			   			//Titulo SPA
		"Name Usr.Rel.",;			      		//Titulo ENG
		"Nome Usuario de Bloqueio",;			//Descricao
		"Nombre Usuario de Cierre",;			//Descricao SPA
		"Nome Usuario Aprovador",;				//Descricao ENG
		"@!",;	  									//Picture
		"",;											//VALID                           
		aPropCpos[4][2][1],;						//USADO
		"UsrFullName(M->DYH_USRLIB)",;//RELACAO
		"",;											//F3
		1,;						//NIVEL
		aPropCpos[4][2][2],;				//RESERV
		"",;						//CHECK
		"",;						//TRIGGER
		"S",;						//PROPRI
		"N",;						//BROWSE
		"V",;						//VISUAL
		"V",;						//CONTEXT
		"",;						//OBRIGAT
		"",;						//VLDUSER
		"",;						//CBOX
		"",;						//CBOX SPA
		"",;						//CBOX ENG
		"",;						//PICTVAR
		"",;						//WHEN
		"",;						//INIBRW
		"",;						//SXG
		"1",;						//FOLDER
		"N"})						//PYME
		
EndIf


If SX3->(!MsSeek("DYH_MOTLIB"))
	Aadd(aSX3,{	"DYH",;							//Arquivo
				cOrdem,;								//Ordem
				"DYH_MOTLIB",;	    		    	//Campo
				"M",;									//Tipo
				80,;									//Tamanho
				0,;					   			//Decimal
				"Motivo Lib.",;				   //Titulo
				"Razon Lib.",;					   //Titulo SPA
				"Reason Release.",;			    	//Titulo ENG
				"Motivo da Liberação",;      	//Descricao
				"Razon de Liberacion",;			//Descricao SPA
				"Reason Release",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"A",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    				
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela de Acerto Fincaneiro de Contrato³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SX3->(DbSetOrder(1))
SX3->(MsSeek("DYI"+"z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DYI"
	cOrdemOld  := SX3->X3_ORDEM
Else
	cOrdemOld := '00'	
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem

SX3->(DbSetOrder(2))

If SX3->(!MsSeek("DYI_FILIAL"))	
	Aadd(aSX3,{	"DYI",;							//Arquivo
				cOrdem,;								//Ordem
				"DYI_FILIAL",;	    		    	//Campo
				"C",;									//Tipo
				TamSX3('DT6_FILIAL')[1],;		//Tamanho
				0,;					   			//Decimal
				"Filial",;						   //Titulo
				"Sucursal",;					   //Titulo SPA
				"Branch",;					    	//Titulo ENG
				"Filial do Sistema",;	      //Descricao
				"Sucursal del Sistema",;	   //Descricao SPA
				"System Branch",;			      //Descricao ENG
				"@!",; 	   						//Picture
				"",;								   //VALID
				aPropCpos[1][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[1][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"033",;								//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYI_FILORI"))	
	Aadd(aSX3,{	"DYI",;							//Arquivo
				cOrdem,;								//Ordem
				"DYI_FILORI",;	    		    	//Campo
				"C",;									//Tipo
				TamSX3('DT6_FILIAL')[1],;		//Tamanho
				0,;					   			//Decimal
				"Fil.Origem",;					   //Titulo
				"Suc. Origen",;					   //Titulo SPA
				"Brn.Origin",;				    	//Titulo ENG
				"Filial de Origem",;		      //Descricao
				"Sucursal de Origen",;		   //Descricao SPA
				"Branch of Origin",;		      //Descricao ENG
				"@!",; 	   						//Picture
				"",;								   //VALID
				aPropCpos[5][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[5][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"033",;								//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYI_NUMCTC"))	
	Aadd(aSX3,{	"DYI",;							//Arquivo
				cOrdem,;								//Ordem
				"DYI_NUMCTC",;	    		    	//Campo
				"C",;									//Tipo
				9,;									//Tamanho
				0,;					   			//Decimal
				"No.Contrato",;				   //Titulo
				"Nº Contrato",;					   //Titulo SPA
				"Contr.Number",;			    	//Titulo ENG
				"Numero do Contrato",;	      //Descricao
				"Numero del Contrato",;		   //Descricao SPA
				"Contract Number",;		      //Descricao ENG
				"@!",; 	   						//Picture
				"",;								   //VALID
				aPropCpos[5][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[5][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"018",;								//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYI_SEQBX"))	
	Aadd(aSX3,{	"DYI",;							//Arquivo
				cOrdem,;								//Ordem
				"DYI_SEQBX",;	    		    	//Campo
				"C",;									//Tipo
				50,;									//Tamanho
				0,;					   			//Decimal
				"Seq.Baixa",;					   //Titulo
				"Sec.Baja",;					   //Titulo SPA
				"Wr.Off.Seq.",;			    	//Titulo ENG
				"Sequencia da Baixa",;	      //Descricao
				"Secuencia de la Baja",;		//Descricao SPA
				"Write Off Sequence",;	      //Descricao ENG
				"@!",; 	   						//Picture
				"",;								   //VALID
				aPropCpos[5][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[5][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"018",;								//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
				
EndIf

//--Campos para Liberação
If SX3->(!MsSeek("DYI_DATBX"))	
	Aadd(aSX3,{	"DYI",;							//Arquivo
				cOrdem,;								//Ordem
				"DYI_DATBX",;	    		    	//Campo
				"D",;									//Tipo
				8,;									//Tamanho
				0,;					   			//Decimal
				"Data Baixa",;					   //Titulo
				"Fecha Baja",;					   //Titulo SPA
				"Date of low",;			    	//Titulo ENG
				"Data da Baixa",;	     			//Descricao
				"Fecha de la baja",;				//Descricao SPA
				"Date of low",;		      	//Descricao ENG
				"",;	 	   						//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYI_HORBX"))	
	Aadd(aSX3,{	"DYI",;							//Arquivo
				cOrdem,;								//Ordem
				"DYI_HORBX",;	    		    	//Campo
				"C",;									//Tipo
				4,;									//Tamanho
				0,;					   			//Decimal
				"Hora Baixa",;				   	//Titulo
				"Hora Baja",;				 	   //Titulo SPA
				"Time Of low",;			    	//Titulo ENG
				"Hora da Baixa",;	      		//Descricao
				"Hora da la Baja",;				//Descricao SPA
				"Time Of low",;		      	//Descricao ENG
				"@R 99:99",;  						//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"",;		  							//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"N",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYI_USRBX"))
	Aadd(aSX3,{	"DYI",;							//Arquivo
				cOrdem,;								//Ordem
				"DYI_USRBX",;	    		    	//Campo
				"C",;									//Tipo
				6,;									//Tamanho
				0,;					   			//Decimal
				"Usuario Bx.",;				   //Titulo
				"Usuario Bj.",;					   //Titulo SPA
				"Low user",;			    	//Titulo ENG
				"Usuario de Baixa",;      	//Descricao
				"Usuario Liberacion",;			//Descricao SPA
				"Low User",;		      	//Descricao ENG
				"@!",;  								//Picture
				"",;								   //VALID
				aPropCpos[4][2][1],;				//USADO
				"RetCodUsr()",;					//RELACAO
				"",;	   	   					//F3
				1,;		   						//NIVEL
				aPropCpos[4][2][2],;				//RESERV
				"",;									//CHECK
				"",;									//TRIGGER
				"S",;									//PROPRI
				"S",;									//BROWSE
				"V",;									//VISUAL
				"R",;									//CONTEXT
				"",;									//OBRIGAT
				"",;									//VLDUSER
				"",;	  								//CBOX
				"",;									//CBOX SPA
				"",;		 		  					//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SXG
				"1",;									//FOLDER
				"N"})									//PYME    
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem				
EndIf

If SX3->(!MsSeek("DYI_NOMBX"))                           
	Aadd(aSX3,{"DYI",;					//Arquivo
		cOrdem,;								//Ordem
		"DYI_NOMBX",;						//Campo
		"C",;									//Tipo
		30,;									//Tamanho
		0,;									//Decimal
		"Nome Usr.Bx",;					//Titulo
		"Nom. Usr.Bj",;			   	//Titulo SPA
		"Name Usr.Rel.",;			      //Titulo ENG
		"Nome Usuario de Bloqueio",;	//Descricao
		"Nombre Usuario de Cierre",;	//Descricao SPA
		"Nome Usuario Aprovador",;		//Descricao ENG
		"@!",;	  							//Picture
		"",;									//VALID                           
		aPropCpos[4][2][1],;				//USADO
		"UsrFullName(M->DYI_USRBX)",;	//RELACAO
		"",;									//F3
		1,;									//NIVEL
		aPropCpos[4][2][2],;				//RESERV
		"",;									//CHECK
		"",;									//TRIGGER
		"S",;									//PROPRI
		"N",;									//BROWSE
		"V",;									//VISUAL
		"V",;									//CONTEXT
		"",;									//OBRIGAT
		"",;									//VLDUSER
		"",;									//CBOX
		"",;									//CBOX SPA
		"",;									//CBOX ENG
		"",;									//PICTVAR
		"",;									//WHEN
		"",;									//INIBRW
		"",;									//SXG
		"1",;									//FOLDER
		"N"})									//PYME
		
EndIf

//Retirar a obrigatoriedade dos campos DEG_CODFOR/DEG_LOJFOR/DEG_IDOPE/DEG_CODACE/DEK_ROTEIR/DEK_CODPER
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DEG_CODFOR")) 
	RecLock("SX3",.F.)
	SX3->X3_USADO  := aPropCpos[4][2][1]
	SX3->X3_RESERV := aPropCpos[4][2][2]
	SX3->X3_OBRIGAT:= " "
	MsUnLock()	 
EndIf	

If SX3->(MsSeek("DEG_LOJFOR")) 
	RecLock("SX3",.F.)
	SX3->X3_USADO  := aPropCpos[4][2][1]
	SX3->X3_RESERV := aPropCpos[4][2][2]
	SX3->X3_OBRIGAT:= " "
	MsUnLock()	 
EndIf	                                                                

If SX3->(MsSeek("DTR_CODOPE")) 
	RecLock("SX3",.F.)
	SX3->X3_VALID:= 'Vazio().OR.(TmsValField("M->DTR_CODOPE",.T.,"DTR_NOMOPE") .AND. TMSA240VLD())'
	MsUnLock()	 
EndIf	                                                                
                                             

If SX3->(MsSeek("DEG_IDOPE")) 
	RecLock("SX3",.F.)
	SX3->X3_USADO  := aPropCpos[4][2][1]
	SX3->X3_RESERV := aPropCpos[4][2][2]
	SX3->X3_OBRIGAT:= " "
	MsUnLock()	 
EndIf	  

If SX3->(MsSeek("DEG_CODACE")) 
	RecLock("SX3",.F.)
	SX3->X3_USADO  := aPropCpos[4][2][1]
	SX3->X3_RESERV := aPropCpos[4][2][2]
	SX3->X3_OBRIGAT:= " "
	MsUnLock()	 
EndIf	

If SX3->(MsSeek("DEK_ROTEIR")) 
	RecLock("SX3",.F.)
	SX3->X3_USADO  := aPropCpos[4][2][1]
	SX3->X3_RESERV := aPropCpos[4][2][2]
	SX3->X3_OBRIGAT:= " "
	MsUnLock()	 
EndIf	

If SX3->(MsSeek("DEK_CODPER")) 
	RecLock("SX3",.F.)
	SX3->X3_USADO  := aPropCpos[4][2][1]
	SX3->X3_RESERV := aPropCpos[4][2][2]
	SX3->X3_OBRIGAT:= " "
	MsUnLock()	 
EndIf	   

//INCLUI A CONSULTA PADRAO <DEL> NO CAMPO DUP_IDOPE
If SX3->(MsSeek("DUP_IDOPE")) 
	RecLock("SX3",.F.)
	SX3->X3_F3  := "DEL"
	MsUnLock()	 
EndIf       
                                            
//MUDAR O X3_VISUAL DO CAMPO DE ALTERAR PARA VISUAL
If SX3->(MsSeek("A2_DTRNTRC")) 
	RecLock("SX3",.F.)
	SX3->X3_VISUAL := "V"
	MsUnLock()	 
EndIf       
                                                    
Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Leandro Paulino        ³ Data ³05/12/2011³±±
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
              
PutHelp('PA2_STRNTRC',{'Status do RNTRC obtido através da ','integração via web service com a ','operadora.'}, {''},	{''},.F.) 
PutHelp('PA2_TPRNTRC',{'Tipo do RNTRC obtido através da ','integração via web service com a ','operadora.1=TAC;2=ETC;3=CTC'}, {''},	{''},.F.) 
PutHelp('PA2_EQPTAC' ,{'Informa se as caracteristicas do ','fornecedor se equipara a um TAC. TAC ','-Transportador Autonomo de Cargas. ETC -',' Empresa de Transportes de Carga. CTC - ','Cooperativa de Transportes de Carga.'}, {''},	{''},.F.) 
PutHelp('PA2_TPCONTA',{'Informe o tipo de conta bancária do ','fornecedor. 1= Conta Corrente 2= Conta ','poupança'}, {''},	{''},.F.) 
PutHelp('PA2_DTRNTRC',{'Informe a data de vencimento do Registro ','Nacional de Transportadores Rodoviários ','de Cargas.'}, {''},	{''},.F.) 
PutHelp('PDA4_DDD'   ,{'Informar o codigo DDD referente ao ','municipio do Motorista.'}, {''},	{''},.F.) 
PutHelp('PDA4_CODMUN',{'Informar o codigo IBGE referente ao ','municipio do motorista.'}, {''},	{''},.F.) 
PutHelp('PDEL_STATUS',{'Informa o status do cartão do ','favorecido. Retorno obtido através da ','integração via Web Service com a ','operadora.'}, {''},	{''},.F.) 
PutHelp('PDEL_TIPOID',{'Informar qual será o orgão ','responsável pelo controle de pagamento ','do pedágio.'}, {''},	{''},.F.)
PutHelp('PDUP_FORPAG',{'Campo de integração com o sistema ','Pamcard. Informar o meio de pagamento ','ao favorecido, sendo cartão para Pessoa ',;
  							  'Física e Conta deposito para Pessoa ','Juridica. Quando existir valor do ','pedágio para a viagem e for Pessoa ',;
  							  'Jurídica a opção tem que ser Ambos, pois o ','valor do pedágio será creditado no ','cartão indicado e o valor do frete será ',;
  							  'depositado no banco/agencia/conta ','indicados no cadastro do favorecido na ','tabela de fornecedores. Para frota ',;
  							  'própria/Terceiros e Agregados pessoa ','fisica o único meio de pagamento que o ','sistema Pamcard disponibiliza neste ',;
  							  'momento é através do cartão, não sendo ','permitido informar outro meio de ','pagamento. Para pessoa Juridica o único ',;
  							  'meio de pagamento que o sistema Pamcard ','disponibiliza neste momento é através ','de Conta deposito e se a viagem tiver ',;
  							  'pedágio segue a regra acima informada e ','o meio de pagamento será “Ambos”.'}, {''},	{''},.F.)      
PutHelp('PDUP_TPSPDG',{'Campo para integração com o sistema ','Pamcard. Informar quem será o ','responsável pelo pagamento do pedágio, ','se for através do sistema Pamcard, ','informe a opção “5=Pamcard”.'}, {''},{''},.F.)
PutHelp('PDTQ_IDOPE' ,{'Identificador único da viagem ou ','contrato no sistema Pamcard.'}, {''},{''},.F.)
PutHelp('PDEG_CERTDG',{'Informe a pasta em que se encontra o ','arquivo de certificado digital enviado ','pela Pamcary. Este arquivo deve se ','encontrar dentro da pasta System.'}, {''},{''},.F.)
PutHelp('PDEG_FILCTR',{'Informe o numero da filial que ','contratou os serviços de integração com ','o sistema Pamcard.'}, {''},{''},.T.)
PutHelp('PDEG_NOMCTR',{'Nome da Filial contratante dos ','serviços de integração com o sistema ','Pamcard.'}, {''},{''},.F.)
PutHelp('PDEG_CALPDG',{'Informa se valor do pedágio será ','calculado pela Operadora de Frete ou ','pelo SIGATMS.'}, {''},{''},.F.)
PutHelp('PE2_CODOPE' ,{'Código da Operadora de Frete ','responsável pela geração do título.'}, {''},{''},.F.)
PutHelp('PE2_NOMOPE' ,{'Nome da Operadora de Frete ','responsável pela geração do título.'}, {''},{''},.F.)
PutHelp('PDTY_FILLIB',{'Filial onde o contrato foi liberado. ','A filial ficara responsavel pelo ','pagamento caso nao exista favorecido nem', ' filial de debito no cadastro do ','fornecedor.'}, {''},{''},.F.)
PutHelp('PDTY_PARCTC',{'Número da Parcela do Contrato na Pamcard','. Identifica a parcela a ser liberada ou',' excluída na pamcard.'}, {''},{''},.F.)
PutHelp('PDYH_FILIAL',{'Filial do Sistema'}, {''},{''},.F.)
PutHelp('PDYH_FILORI',{'Filial de Origem da Viagem do Contrato ','de Carreteiro.'}, {''},{''},.F.)
PutHelp('PDYH_NUMCTC',{'Numero do Contrato de Carreteiro.'}, {''},{''},.F.)
PutHelp('PDYH_SEQBLQ',{'Sequencia do bloqueio do contrato. ','Permite que o usuário tenha o historico ','dos bloqueios e liberações efetuados no ','contrato.'}, {''},{''},.F.)
PutHelp('PDYH_DATBLQ',{'Data que o pagamento do contrato foi ','bloqueado.'}, {''},{''},.F.)
PutHelp('PDYH_HORBLQ',{'Hora que o pagamento do contrato foi ','bloqueado.'}, {''},{''},.F.)
PutHelp('PDYH_USRBLQ',{'Codigo do usuario que efetuou o bloqueio.'}, {''},{''},.F.)
PutHelp('PDYH_NOMBLQ',{'Nome do usuario que efetuou o bloqueio.'}, {''},{''},.F.)
PutHelp('PDYH_MOTBLQ',{'Informe o motivo do bloqueio do ','pagamento do contrato.'}, {''},{''},.F.)
PutHelp('PDYH_DATLIB',{'Data que o pagamento do contrato foi ','liberado.'}, {''},{''},.F.)
PutHelp('PDYH_HORLIB',{'Hora que o pagamento do contrato foi ','liberado.'}, {''},{''},.F.)
PutHelp('PDYH_USRLIB',{'Codigo do usuario que efetuou a ','liberação.'}, {''},{''},.F.)
PutHelp('PDYH_NOMLIB',{'Nome do usuario que efetuou a liberação.'}, {''},{''},.F.)
PutHelp('PDYH_MOTLIB',{'Informo o motivo da liberação do ','pagamento do contrato.'}, {''},{''},.F.)
PutHelp('PDYI_FILIAL',{'Filial do Sistema'}, {''},{''},.F.)
PutHelp('PDYI_FILORI',{'Filial de Origem da Viagem do Contrato ','de Carreteiro.'}, {''},{''},.F.)
PutHelp('PDYI_NUMCTC',{'Numero do Contrato de Carreteiro.'}, {''},{''},.F.)
PutHelp('PDYI_SEQBX' ,{'Sequencia da baixa do contrato no  ','financeiro.'}, {''},{''},.F.)
PutHelp('PDYI_DATBX' ,{'Data que em que o título foi baixado.'}, {''},{''},.F.)
PutHelp('PDYI_HORBX' ,{'Hora que em que o título foi baixado.'}, {''},{''},.F.)
PutHelp('PDYI_USRBX' ,{'Código do usuário que efetuou a baixa ','do título.'}, {''},{''},.F.)
PutHelp('PDYI_NOMBX' ,{'Nome do usuário que efetuou a baixa ','do título.'}, {''},{''},.F.)

Return(.T.)


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX5 ³ Autor ³Gilson da Silva        ³ Data ³27/09/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX5 - Campos        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao TMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSAtuSX5()
Local aSX5    := {}


SX5->(dbSetOrder(1))
If SX5->(!MsSeek(xFilial('SX5')+'00ME'))
	aadd(aSX5,{	'00',; //Tabela
					'ME',; //Chave
					'TIPO ID OPERADORA DE FROTAS',; // Descricao
					'' ,; // Espanhol
					''}) // Ingles

	aadd(aSX5,{	'ME',; //Tabela
					'024',;//Chave
					'PAMCARD							                   ',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles
	
	aadd(aSX5,{ 'ME',; //Tabela
					'025',;//Chave
					'BRADESCO												',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles

	aadd(aSX5,{	'ME',; //Tabela
					'026',;//Chave
					'APISUL		                                            ',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles

	aadd(aSX5,{	'ME',; //Tabela
					'027',;//Chave
					'VALE-PEDAGIO         								    ',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles

	aadd(aSX5,{	'ME',; //Tabela
					'029',;//Chave
					'PORTADOR FRETE									        ',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles
	
	aadd(aSX5,{	'ME',; //Tabela
					'011',;//Chave
					'REPOM			                                      	',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles
EndIf



SX5->(dbSetOrder(1))
If SX5->(!MsSeek(xFilial('SX5')+'00MR'))
	aadd(aSX5,{	'00',; //Tabela
					'MR',; //Chave
					'Solução de Pedágio por Operadora Frota',; // Descricao
					'' ,; // Espanhol
					''}) // Ingles

	aadd(aSX5,{	'MR',; //Tabela
					'1',;//Chave
					'DBTRANS							                   ',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles
	
	aadd(aSX5,{ 'MR',; //Tabela
					'2',;//Chave
					'BRADESCO												',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles

	aadd(aSX5,{	'MR',; //Tabela
					'3',;//Chave
					'REPOM		                                            ',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles

	aadd(aSX5,{	'MR',; //Tabela
					'4',;//Chave
					'SEM PARAR / VIA FACIL         								    ',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles

	aadd(aSX5,{	'MR',; //Tabela
					'5',;//Chave
					'PAMCARD								        ',;// Descricao
					'.',; // Espanhol
					'.'}) // Ingles
EndIf
Return(aSX5)                  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuSX6 ³ Autor ³V.Raspa                ³ Data ³ 22.Out.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX6                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuSX6()
Local aSX6 := {}

SX6->( DbSetOrder(1) )
If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_TMSPRPD", Len( SX6->X6_VAR ) ) ) )

	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_TMSPRPD",;											//--X6_VAR
	"L",;													//--X6_TIPO
	"Apresenta informações da Praça de Pedágio, no ",;	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"calculo do pedágio.",;						//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"F",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_TMSUTSL", Len( SX6->X6_VAR ) ) ) )

	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_TMSUTSL",;											//--X6_VAR
	"L",;													//--X6_TIPO
	"Utiliza Saldo para pagamento do pedágio ",;        	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"F",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_FIMCONT", Len( SX6->X6_VAR ) ) ) )

	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_FIMCONT",;											//--X6_VAR
	"N",;													//--X6_TIPO
	"Indica quantos dias alem da data atual ",;          	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"finalizara o contrato no Pamcard.",;			 		//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"90",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMIRRF", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_PAMIRRF",;											//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo do Debito para IRRF no sistema Pamcard. ",;   	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"1",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMINSS", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_PAMINSS",;											//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo do Debito para INSS no sistema Pamcard. ",;   	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"2",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMSEST", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_PAMSEST",;											//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo Debito para SEST/SENAT no sistema Pamcard.",;  	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"3",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMDEB", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_PAMDEB",;											//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo para outros Debitos no sistema Pamcard. ",;   	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"41",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMCRED", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_PAMCRED",;											//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo para outros Creditos no sistema Pamcard. ",;   	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"42",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMISS", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_PAMISS",;											//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo do Debito para ISS no sistema Pamcard. ",;   	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"61",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMPIS", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_PAMPIS",;											//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo do Debito para PIS no sistema Pamcard. ",;   	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"62",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMCOFI", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_PAMCOFI",;											//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo do Debito para COFINS no sistema Pamcard. ",;  	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"63",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_TMSCFUS", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_TMSCFUS",;											//--X6_VAR
	"L",;													//--X6_TIPO
	"Empresa configurada para Utilizar Saldo do Cartão",;  	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"F",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMCSLL", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   											//--X6_FIL
	"MV_PAMCSLL",;											//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo do Debito para CSLL no sistema Pamcard.",;  	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	"",;			 										//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"241",;													//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMNATC", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   								//--X6_FIL
	"MV_PAMNATC",;										//--X6_VAR
	"C",;													//--X6_TIPO
	"Codigo padrao informado para a natureza das cargas",;	//--X6_DESCRIC
	"",;													//--X6_DSCSPA
	"",;													//--X6_DSCENG
	" na integração Pamcard.",;					//--X6_DESC1
	"",;													//--X6_DSCSPA1
	"",;													//--X6_DSCENG1
	"",;													//--X6_DESC2
	"",;													//--X6_DSCSPA2
	"",;													//--X6_DSCENG2
	"0001",;												//--X6_CONTEUD
	"",;													//--X6_CONTSPA
	"",;													//--X6_CONTENG
	"S",;													//--X6_PROPRI
	"N",;													//--X6_PYME
	"",;													//--X6_VALID
	"",;													//--X6_INIT
	"",;													//--X6_DEFPOR
	"",;													//--X6_DEFSPA
	"" } )												//--X6_DEFENG
EndIf

If !SX6->( DbSeek( Space( Len( SX6->X6_FIL ) ) + Padr( "MV_PAMROTA", Len( SX6->X6_VAR ) ) ) )
	AAdd( aSX6,	{ 	"  ",;		   																//--X6_FIL
	"MV_PAMROTA",;																		//--X6_VAR
	"L",;																					//--X6_TIPO
	"Define se utiliza as rotas cadastradas na pamcard",;					//--X6_DESCRIC
	"Establece el uso de las rutas registradas en ",;						//--X6_DSCSPA
	"Sets using the routes registered in Pamcard",;							//--X6_DSCENG
	"para cálculo do pedágio e inclusão de contrato.",;					//--X6_DESC1
	"Pamcard para el cálculo de peaje y la inclusión del contrato.",;	//--X6_DSCSPA1
	"for toll calculation and inclusion of contract.",;					//--X6_DSCENG1
	"",;														//--X6_DESC2
	"inclusión de contrato.",;							//--X6_DSCSPA2
	"",;														//--X6_DSCENG2
	".T.",;													//--X6_CONTEUD
	".T.",;													//--X6_CONTSPA
	".T.",;													//--X6_CONTENG
	"S",;														//--X6_PROPRI
	"N",;														//--X6_PYME
	"",;														//--X6_VALID
	"",;														//--X6_INIT
	"",;														//--X6_DEFPOR
	"",;														//--X6_DEFSPA
	"" } )													//--X6_DEFENG
EndIf

Return(aSX6)                                            


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS114SXB ³ Autor ³Gilson da Silva        ³ Data ³ 13.Jan.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SXB                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS114SXB()
Local aSXB := {}

Aadd(aSXB,{"DEL",;							// Alias
				'1',;								// Tipo
				"01",;							// Sequencia
				"DB",;							// Coluna
				"Motorista x Operadora de Frota",;		// Descricao	
				"Conductor vs Operadora Flota  ",;		// Descricao - Espanhol
				"Driver vs. Fleet operator     ",;			// Descricao - Ingles
				"DEL" } )						// WContem

Aadd(aSXB,{"DEL",;							// Alias
				'2',;								// Tipo
				"01",;							// Sequencia
				"01",;							// Coluna
				"Item",;				// Descricao	
				"",;				// Descricao - Espanhol
				"",;				// Descricao - Ingles
				"" } )							// WContem	
				
Aadd(aSXB,{"DEL",;		
	  			"3",;					
	  			"01",;			
	  			"01",;			
	  			"Cadastra Novo" ,;		
	  			"Registra Nuevo",;	
	  			"Add New"       ,;	
 	  			"#ConPadDel()" })							

Aadd(aSXB,{"DEL",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"01",;							// Coluna
				"Cod. Operad.",;						// Descricao	
				"Cod. Operad.",;						// Descricao - Espanhol
				"Operat.Cod. ",;						// Descricao - Ingles
				"DEL->DEL_CODOPE" } )					// WContem


Aadd(aSXB,{"DEL",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"02",;							// Coluna
				"Nome Operad.",;					// Descricao	
				"",;				// Descricao - Espanhol
				"",;				// Descricao - Ingles
				"TMSVALFIELD('DEL->DEL_CODOPE',.F.,'DEL_NOMEOPE')" } )				// WContem

Aadd(aSXB,{"DEL",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"03",;							// Coluna
				"Id.Motorista",;					// Descricao	
				"",;				// Descricao - Espanhol
				"",;				// Descricao - Ingles
				"DEL->DEL_IDOPE" } )				// WContem

Aadd(aSXB,{"DEL",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"04",;							// Coluna
				"Status",;					// Descricao	
				"",;				// Descricao - Espanhol
				"",;				// Descricao - Ingles
				"DEL->DEL_STATUS" } )				// WContem				

Aadd(aSXB,{"DEL",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"05",;							// Coluna
				"Desc. Status",;					// Descricao	
				"",;				// Descricao - Espanhol
				"",;				// Descricao - Ingles
				"BSCXBOX('DEL_STATUS', DEL->DEL_STATUS)" } )				// WContem								
				
Aadd(aSXB,{"DEL",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"06",;							// Coluna
				"Tipo Id.",;					// Descricao	
				"",;				// Descricao - Espanhol
				"",;				// Descricao - Ingles
				"DEL->DEL_TIPOID" } )				// WContem 
				
Aadd(aSXB,{"DEL",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"07",;							// Coluna
				"Desc. Tp. Id",;					// Descricao	
				"",;				// Descricao - Espanhol
				"",;				// Descricao - Ingles
				"Tabela('ME', DEL->DEL_TIPOID, .F.)" } )				// WContem										


Aadd(aSXB,{"DEL",;							// Alias
				'5',;								// Tipo
				"01",;							// Sequencia
				"",;								// Coluna
				"",;								// Descricao	
				"",;								// Descricao - Espanhol
				"",;								// Descricao - Ingles
				"DEL->DEL_IDOPE" } )			// WContem

Aadd(aSXB,{"DEL",;							// Alias
				'6',;								// Tipo
				"01",;							// Sequencia
				"",;								// Coluna
				"",;								// Descricao	
				"",;								// Descricao - Espanhol
				"",;								// Descricao - Ingles
				"DEL->DEL_CODMOT == GDFieldGet('DUP_CODMOT',n) .And. DEL->DEL_CODOPE == M->DTR_CODOPE .And. DEL->DEL_STATUS $ ' |1|2'" } )			// WContem
                                                                                                                                            
Return(aSXB)

/*            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R114Des³Autor  ³Gilson da Silva       ³ Data ³ 25.10.11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                 

Function TMS11R114Des()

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

AAdd( aRet, 'TMS11R114')
AAdd( aRet, 'Pamcary - Inclusão de novos campos e Modificação da não obrigatoriedade dos campos DEG_CODFOR/DEG_LOJFOR/DEG_IDOPE/DEG_CODACE')
AAdd( aRet, AliasIndic('DYI') ) 
AAdd( aRet, 'TEPSG8 / 00000005237/2012' )
AAdd( aRet, '' )  
Return( aRet )
