#INCLUDE "Protheus.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R116 ³Autor  ³ Leandro Paulino       ³Data  ³ 01.05.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao de campos para Integracao com TOTVS-Colaboracao    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TMS11R116()

Local aRet := {{},{},{},{},{},{},{},{},{}}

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

TMS11R116Des()

aRet[1] := tms116SX2()
aRet[2] := tms116SIX()
aRet[3] := tms116SX3()

TMSAtuHlp()

Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS116SX2 ³ Autor ³Leandro Paulino        ³ Data ³01.05.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX2                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS116SX2()
Local aSX2   := {}
Local cPath  := Posicione('SX2',1,'DT6','X2_PATH')
Local cNome  := SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)
	  
SX2->(DbSetOrder(1))
If !SX2->(DbSeek("DEV"))
	AAdd(aSX2,{	"DEV",;						//Chave
				cPath,;						//Path
				"DEV"+cNome,;				//Nome do Arquivo
				"Nf-e não Importadas",;		//Nome Port
				"Nf-e no se importan",;		//Nome Esp
				"Nf-e not imported",;		//Nome Ing
				0,;							//Delete
				"C",;						//Modo - (C)Compartilhado ou (E)Exclusivo
				"",;						//TTS
				"",;						//Rotina
				"N",;						//Pyme
				'DEV_FILIAL+DEV_NFEID',;	//X2_UNICO
				"E",;						//X2_MODOEMP
				"E",;						//X2_MODOUN
				43})						//X2_MODULO
EndIf
Return(aSX2)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³tms116SIX ³ Autor ³Gilson da Silva        ³ Data ³ 12.Jan.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SIX                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function tms116SIX()
Local aSIX := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nf-e não importadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aadd(aSIX,{	"DEV",; 						//Indice
			"1",;                  		//Ordem
			"DEV_FILIAL+DEV_NFEID",;	//Chave
			"Chave da Nota Fiscal",; 	//Descricao Port.
			"Clave de la eFact y SEFAZ",;								//Descricao Spa.
			"SEFAZ Nfe Key",;								//Descricao Eng.
			"S",;								//Proprietario
			"",; 								//F3
			"",; 								//NickName
			"S"})								//ShowPesq
			
aadd(aSIX,{	"DEV",; 						//Indice
			"2",;                  		//Ordem
			"DEV_FILIAL+DEV_STATUS",;	//Chave
			"Status",; 						//Descricao Port.
			"Estado",;								//Descricao Spa.
			"Status",;								//Descricao Eng.
			"S",;								//Proprietario
			"",; 								//F3
			"",; 								//NickName
			"S"})								//ShowPesq
			
aadd(aSIX,{	"DEV",; 														//Indice
			"3",;                  										//Ordem
			"DEV_FILIAL+DEV_CGCREM+DEV_NFEID",;						//Chave
			"CNPJ/CPF do Remetente + Chave da Nota Fiscal",;	//Descricao Port.
			"CNPJ/CPF del Remetente+ Clave de la eFact y SEFAZ",;	//Descricao Spa.
			"CNPJ/CPF Sender + SEFAZ Nfe Key",;						//Descricao Eng.
			"S",;																//Proprietario
			"",; 																//F3
			"",; 																//NickName
			"S"})																//ShowPesq			
                                                                              

aadd(aSIX,{	"DUY",; 														//Indice
			"6",;                  										//Ordem
			"DUY_FILIAL+DUY_EST+DUY_CODMUN",;						//Chave
			"Estado + Cod.Municipio",;									//Descricao Port.
			"Estado + Cod.del Municipio",;							//Descricao Spa.
			"State + Municipality Code",;								//Descricao Eng.
			"S",;																//Proprietario
			"",; 																//F3
			"",; 																//NickName
			"S"})																//ShowPesq			

Return(aSIX)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS116SX3 ³ Autor ³Leandro Paulino        ³ Data ³ 01.Mai.12³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS116SX3()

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
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAMPOS DA TABELA DEV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//////////////////////////////////////////////////////////////
// ULTIMO DO DY3                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("DEV"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DEV"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem    := cOrdemOld		//Guarda o Ultima ordem


SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DEV_FILIAL"))
	cOrdem  :=  (SX3->X3_ORDEM)

	Aadd(aSx3,{"DEV",;																			//Arquivo
				cOrdem,;																				//Ordem
				"DEV_FILIAL",;																		//Campo
				"C",;                                                             //Tipo
				TamSx3("DT6_FILIAL")[1],;														//Tamanho
				0,;																					//Decimal
				"Filial",;																			//Titulo
				"Sucursal",;																		//Titulo SPA
				"Branch",;																			//Titulo ENG
				"Filial do Sistema",;															//Descricao
				"Sucursal del Sistema",;														//Descricao SPA
				"Branch do Sistema",;															//Descricao ENG
				"@!",;																				//Picture
				"",;																					//VALID
				aPropCpos[1][2][1],;																//USADO
				"",;																					//RELACAO
				"",;																					//F3
				1,;																					//NIVEL
				aPropCpos[1][2][2],;																//RESERV
				"",;																					//CHECK
				"",;																					//TRIGGER
				"S",;																					//PROPRI
				"N",;																					//BROWSE
				"",;																					//VISUAL
				"",;																					//CONTEXT
				"",;																					//OBRIGAT
				"",;																					//VLDUSER
				"",;																					//CBOX
				"",;																					//CBOX SPA
				"",;																					//CBOX ENG
				"",;																					//PICTVAR
				"",;																					//WHEN
				"",;																					//INIBRW
				"033",;																				//SXG
				"",;																					//FOLDER
				"N"})																					//PYME
				
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								
EndIf
	
If SX3->(!MsSeek("DEV_DATIMP"))

	Aadd(aSx3,{"DEV",;																			//Arquivo
 			cOrdem,;																				//Ordem
			"DEV_DATIMP",;			  															//Campo
			"D",;                                                    	     	//Tipo
			8,;																					//Tamanho
			0,;																					//Decimal
			"Data Importa",;			  														//Titulo
			"Fecha Import",;												  					//Titulo SPA
			"Date Imports",;																	//Titulo ENG
			"Data da Importacao",;															//Descricao
			"Fecha da las Importciones",;													//Descricao SPA
			"Date Of Imports",;																//Descricao ENG
			"",;																					//Picture
			"",;																						//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;		 														//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								
EndIf


If SX3->(!MsSeek("DEV_HORIMP"))
	Aadd(aSx3,{"DEV",;																			//Arquivo
 			cOrdem,;																				//Ordem
			"DEV_HORIMP",;			  															//Campo
			"C",;                                                    	     	//Tipo
			4,;																					//Tamanho
			0,;																					//Decimal
			"Hora Importa",;			  														//Titulo
			"Hora Importa",;												  					//Titulo SPA
			"Time Imports",;																	//Titulo ENG
			"Hora da Importacao",;															//Descricao
			"Hora da las Importciones",;													//Descricao SPA
			"Time Of Importation",;																//Descricao ENG
			"@R 99:99",;																				//Picture
			"",;																						//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;		 														//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME

	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								     
EndIf

If SX3->(!MsSeek("DEV_DOC"))
	Aadd(aSx3,{"DEV",;			 																//Arquivo
			cOrdem,;	  																			//Ordem
			"DEV_DOC",;																			//Campo
			"C",;                                                             //Tipo
			9,;																					//Tamanho
			0,;																					//Decimal
			"Num.Doc.",;																		//Titulo
			"Num.Doc.",;																		//Titulo SPA
			"Doc.Num.",;																		//Titulo ENG
			"Numero do documento",;															//Descricao
			"Document Number",;																//Descricao SPA
			"Número de documento",;															//Descricao ENG
			"@!",;																				//Picture
			"",;																					//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;																//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"018",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME

	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								
			
EndIf			
			
If SX3->(!MsSeek("DEV_SERIE"))
	Aadd(aSx3,{"DEV",;																//Arquivo
			cOrdem,;																				//Ordem
			"DEV_SERIE",;																		//Campo
			"C",;                                                             //Tipo
			3,;																					//Tamanho
			0,;																					//Decimal
			"Serie",;																			//Titulo
			"Serie",;																			//Titulo SPA
			"Series",;																			//Titulo ENG
			"Serie do documento",;															//Descricao
			"Serie do documento",;															//Descricao SPA
			"Series do document",;															//Descricao ENG
			"@!",;																				//Picture
			"",;																					//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;																//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME
			
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								
EndIf

If SX3->(!MsSeek("DEV_CGCREM"))
	Aadd(aSx3,{"DEV",;																//Arquivo
			cOrdem,;																				//Ordem
			"DEV_CGCREM",;																		//Campo
			"C",;                                                             //Tipo
			14,;																					//Tamanho
			0,;					  																//Decimal
			"CNPJ Remet.",;																	//Titulo
			"CNPJ RemIt.",;																	//Titulo SPA
			"Sender CNPJ",;																	//Titulo ENG
			"CNPJ do Remetente",;															//Descricao
			"CNPJ do Remitente",;															//Descricao SPA
			"Sender's CNPJ",;																	//Descricao ENG
			"@R 99.999.999/9999-99",;														//Picture
			"",;							 														//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;																//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME
			
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem											
EndIf			

If SX3->(!MsSeek("DEV_NOMREM"))
	Aadd(aSx3,{"DEV",;																//Arquivo
			cOrdem,;																				//Ordem
			"DEV_NOMREM",;																		//Campo
			"C",;                                                             //Tipo
			40,;																					//Tamanho
			0,;																					//Decimal
			"Remetente",;																		//Titulo
			"Remetente",;			 															//Titulo SPA
			"Senders",;																			//Titulo ENG
			"Nome do Remetente",;															//Descricao
			"Nombre del Remitente",;														//Descricao SPA
			"Sender's name",;																	//Descricao ENG
			"@!",;																				//Picture
			"",;																					//VALID
			aPropCpos[3][2][1],;																//USADO
			"If(!INCLUI,POSICIONE('SA1',3,XFILIAL('SA1')+DEV->DEV_CGCREM,'A1_NREDUZ'),'')",;	//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[3][2][2],;																//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"V",;																					//CONTEXT
			"",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"POSICIONE('SA1',3,XFILIAL('SA1')+DEV->DEV_CGCREM,'A1_NREDUZ')",;	//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME
			
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								
EndIf

If SX3->(!MsSeek("DEV_NFEID"))
	Aadd(aSx3,{"DEV",;																			//Arquivo
 			cOrdem,;																				//Ordem
			"DEV_NFEID",;			  															//Campo
			"C",;                                                    	     	//Tipo
			44,;																					//Tamanho
			0,;																					//Decimal
			"Chave NF-e",;			  															//Titulo
			"Clave NF-e",;													  					//Titulo SPA
			"Key NF-e",;																		//Titulo ENG
			"Chave de Acesso NF-e",;														//Descricao
			"Clave de Acceso NF-e",;														//Descricao SPA
			"Access Key NE-e",;																//Descricao ENG
			"@!",;																				//Picture
			"",;																						//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;		 														//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								
EndIf				               

If SX3->(!MsSeek("DEV_ARQUIV"))
	Aadd(aSx3,{"DEV",;																			//Arquivo
			cOrdem,;																				//Ordem
			"DEV_ARQUIV",;																		//Campo
			"C",;                                                             //Tipo
			80,;																					//Tamanho
			0,;																					//Decimal
			"Arquivo",;																			//Titulo
			"Archivo",;																			//Titulo SPA
			"File",;																				//Titulo ENG
			"Nome do arquivo XML",;															//Descricao
			"Nombre del archivo XML",;														//Descricao SPA
			"Name of the file XML",;														//Descricao ENG
			"@!",;																				//Picture
			"",;																					//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;															//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME
			
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								
EndIf			

If SX3->(!MsSeek("DEV_MOTERR"))
	Aadd(aSx3,{"DEV",;																//Arquivo
			cOrdem,;																				//Ordem
			"DEV_MOTERR",;																		//Campo
			"C",;                                                             //Tipo
			50,;																					//Tamanho
			0,;																					//Decimal
			"Motivo",;																			//Titulo
			"Razon",;																			//Titulo SPA
			"Reason",;					  														//Titulo ENG
			"Motivo do Erro",;																//Descricao
			"La razon para el error",;														//Descricao SPA
			"Reason for the error",;														//Descricao ENG
			"@!",;																				//Picture
			"",;																					//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;															//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								
EndIf	

If SX3->(!MsSeek("DEV_DETERR"))
	Aadd(aSx3,{"DEV",;																			//Arquivo
			cOrdem,;																				//Ordem
			"DEV_DETERR",;																		//Campo
			"M",;                                                             //Tipo
			80,;																					//Tamanho
			0,;																					//Decimal
			"Detalhe",;																			//Titulo
			"Detalle",;																			//Titulo SPA
			"Detail",;					  														//Titulo ENG
			"Detalhe do Erro",;																//Descricao
			"Detalle para el error",;														//Descricao SPA
			"Detail for the error",;														//Descricao ENG
			"@!",;																				//Picture
			"",;																					//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;																//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME			
	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem											
EndIf

If SX3->(!MsSeek("DEV_STATUS"))
	Aadd(aSx3,{"DEV",;  																			//Arquivo
			cOrdem,;																				//Ordem
			"DEV_STATUS",;																		//Campo
			"C",;                                                             //Tipo
			1,;																					//Tamanho
			0,;																					//Decimal
			"Status",;																			//Titulo
			"Estado",;																			//Titulo SPA
			"Status",;																			//Titulo ENG
			"Status do Arquivo",;															//Descricao
			"Estado de Archivo",;															//Descricao SPA
			"Status File",;																	//Descricao ENG
			"@!",;																				//Picture
			"Pertence('123')",;																//VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;																//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"N",;																					//BROWSE
			"A",;																					//VISUAL
			"R",;																					//CONTEXT
			"€",;																					//OBRIGAT
			"",;																					//VLDUSER
			"1= Nao Importado; 2= Importado; 3= Reprocessado",;					//CBOX
			"1= No Importado; 2= Importado; 3= Reprocesado",;						//CBOX SPA
			"1= Not Imported; 2= Imported; 3= Reprocessed",;						//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME

	cOrdemOld := Val(RetAsc(cOrdem,2,.F.)) + 1
	cOrdemOld := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem    := cOrdemOld		//Guarda o Ultima ordem								
			
EndIf		

If SX3->(!MsSeek("DEV_OK"))
	Aadd(aSx3,{"DEV",;																			//Arquivo
			cOrdem,;																				//Ordem
			"DEV_OK",;																			//Campo
			"C",;                                                             //Tipo
			2,;																					//Tamanho
			0,;																					//Decimal
			"Marca",;															  				//Titulo
			"Marca",;																			//Titulo SPA
			"Mark",;																				//Titulo ENG
			"Marca",;																			//Descricao
			"Marca",;																			//Descricao SPA
			"Mark",;																				//Descricao ENG
			"@!",;																				//Picture
			"",;																					//VALID
			aPropCpos[4][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[4][2][2],;																//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"V",;																					//VISUAL
			"R",;																					//CONTEXT
			"",;																					//OBRIGAT
			"",;																					//VLDUSER
			"",;																					//CBOX
			"",;																					//CBOX SPA
			"",;																					//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME
			
EndIf
//////////////////////////////////////////////////////////////
// ULTIMO DO SA7                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("SA7"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SA7"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do SA7
SX3->(DbSetOrder(2))
If SX3->(!MsSeek("A7_UMNFE"))
	Aadd(aSx3,{"SA7",;																			//Arquivo
			cOrdem,;																				//Ordem
			"A7_UMNFE",;																		//Campo
			"C",;                                                             //Tipo
			1,;																					//Tamanho
			0,;																					//Decimal
			"UM p/ NFe",;														  				//Titulo
			"UM p/ Fact",;																		//Titulo SPA
			"MU f/ eFI",;																		//Titulo ENG
			"Unidade de Medida p/ NFe",;													//Descricao
			"Unidad de Medida p/ NFe",;													//Descricao SPA
			"Unit of Measure for NFe",;													//Descricao ENG
			"@!",;																				//Picture
			"Pertence('12')", ;				         									//X3_VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;																//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"A",;																					//VISUAL
			"R",;																					//CONTEXT
			"",;																					//OBRIGAT
			"",;																					//VLDUSER
			"1=1ª UM;2=2ª UM",;																//CBOX
			"1=1ª UM;2=2ª UM",;																//CBOX SPA
			"1=1ª UM;2=2ª UM",;																//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME					
EndIf
//////////////////////////////////////////////////////////////
// ULTIMO DO DE7                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("DE7"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DE7"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DEV
SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DE7_UMNFE"))
	Aadd(aSx3,{"DE7",;																			//Arquivo
			cOrdem,;																				//Ordem
			"DE7_UMNFE",;																		//Campo
			"C",;                                                             //Tipo
			1,;																					//Tamanho
			0,;																					//Decimal
			"UM p/ NFe",;															  			//Titulo
			"UM p/ Fact",;																		//Titulo SPA
			"MU f/ eFI",;																		//Titulo ENG
			"Unidade de Medida p/ NFe ",;													//Descricao
			"Unidad de Medida p/ NFe  ",;													//Descricao SPA
			"Unit of Measure for NFe  ",;													//Descricao ENG
			"@!",;																				//Picture
			'Pertence("12")', ;																//X3_VALID
			aPropCpos[5][2][1],;																//USADO
			"",;																					//RELACAO
			"",;																					//F3
			1,;																					//NIVEL
			aPropCpos[5][2][2],;																//RESERV
			"",;																					//CHECK
			"",;																					//TRIGGER
			"S",;																					//PROPRI
			"S",;																					//BROWSE
			"A",;																					//VISUAL
			"R",;																					//CONTEXT
			"",;																					//OBRIGAT
			"",;																					//VLDUSER
			"1=1ª UM;2=2ª UM",;																//CBOX
			"1=1ª UM;2=2ª UM",;																//CBOX SPA
			"1=1ª UM;2=2ª UM",;																//CBOX ENG
			"",;																					//PICTVAR
			"",;																					//WHEN
			"",;																					//INIBRW
			"",;																					//SXG
			"",;																					//FOLDER
			"N"})																					//PYME								

EndIf
//////////////////////////////////////////////////////////////
// ULTIMO DO DE5                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("DE5"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DE5"
	cOrdemOld  := SX3->X3_ORDEM
EndIf		
cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DEV
SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DE5_SEQEND"))
	Aadd(aSx3,{"DE5",;																							//Arquivo
			cOrdem,;																								//Ordem
			"DE5_SEQEND",;																						//Campo
			"C",;                                               									//Tipo
			TamSx3("DT5_SEQEND")[1],;																		//Tamanho
			0,;																									//Decimal
			"Seq.Endereco",;													  								//Titulo
			"Sec.Direccio",;																					//Titulo SPA
			"Address Seq.",;																					//Titulo ENG
			"Sequencia de Endereco",;																		//Descricao
			"Sec.Direccion",;																					//Descricao SPA
			"Address Seq.",;																					//Descricao ENG
			"@!",;																								//Picture
			'ExistCpo("DUL",Posicione("SA1",3,xFilial("SA1")+M->DE5_CGCDES,"A1_COD+A1_LOJA")+M->DE5_SEQEND,2)',;	//X3_VALID
			aPropCpos[4][2][1],;																				//USADO
			"",;																									//RELACAO
			"DLT",;																								//F3
			1,;																									//NIVEL
			aPropCpos[4][2][2],;																				//RESERV
			"",;																									//CHECK
			"",;																									//TRIGGER
			"S",;																									//PROPRI
			"S",;																									//BROWSE
			"A",;																									//VISUAL
			"R",;																									//CONTEXT
			"",;																									//OBRIGAT
			"",;																									//VLDUSER
			"",;																									//CBOX
			"",;																									//CBOX SPA
			"",;																									//CBOX ENG
			"",;																									//PICTVAR
			"",;																									//WHEN
			"",;																									//INIBRW
			"",;																									//SXG
			"",;																									//FOLDER
			"N"})																									//PYME	
EndIf			


//////////////////////////////////////////////////////////////
// ULTIMO DO DUX                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("DUX"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DUX"
	cOrdemOld  := SX3->X3_ORDEM
EndIf		
cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DEV
SX3->(DbSetOrder(2))
If SX3->(!MsSeek("DUX_EDITMS"))                                                                               		
Aadd(aSx3,{"DUX",;																							//Arquivo
			cOrdem,;																								//Ordem
			"DUX_EDITMS",;																						//Campo
			"C",;                                               									//Tipo
			1,;																									//Tamanho
			0,;																									//Decimal
			"EDI TMS?",;														  								//Titulo
			"EDI TMS?",;																						//Titulo SPA
			"EDI TMS?",;																						//Titulo ENG
			"Utiliza no EDI",;																				//Descricao
			"Utiliza en el EDI",;																			//Descricao SPA
			"Use it in EDI",;																					//Descricao ENG
			"@!",;																								//Picture
			"Pertence('12')",;																				//X3_VALID
			aPropCpos[4][2][1],;																				//USADO
			"'2'",;																								//RELACAO
			"",;																									//F3
			1,;																									//NIVEL
			aPropCpos[4][2][2],;																				//RESERV
			"",;																									//CHECK
			"",;																									//TRIGGER
			"S",;																									//PROPRI
			"S",;																									//BROWSE
			"A",;																									//VISUAL
			"R",;																									//CONTEXT
			"",;																									//OBRIGAT
			"",;																									//VLDUSER
			"1=Sim; 2=Nao",;																					//CBOX
			"1=Si;  2=No",;																					//CBOX SPA
			"1=Yes; 2=No",;																					//CBOX ENG
			"",;																									//PICTVAR
			"",;																									//WHEN
			"",;																									//INIBRW
			"",;																									//SXG
			"",;																									//FOLDER
			"N"})																									//PYME				
EndIf	  

//--LIMPAR O SX3_RELACAO 
If SX3->(MsSeek("DTC_SERTMS")) 
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := ""
	MsUnLock()
EndIf		                     

Return(aSX3)			

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Leandro Paulino        ³ Data ³01.Mai.12³±±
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
              
PutHelp('PDEV_FILIAL',{'Filial do Sistema.'}, {''},{''},.F.) 
PutHelp('PDEV_DATIMP',{'Data em que houve a tentativa de ','importacao da NF-e para o EDI do SIGATMS.'}													, {''},	{''},.F.) 
PutHelp('PDEV_HORIMP',{'Hora em que houve a tentativa da ','importacao da NF-e para o EDI do SIGATMS.'}													, {''},	{''},.F.) 
PutHelp('PDEV_DOC'	,{'Numero do documento, que não foi ','importado devido a algum erro ','na importação.'}											, {''},	{''},.F.) 
PutHelp('PDEV_SERIE' ,{'Serie do documento, que não foi ' ,'importado devido a algum erro ','na importação.'}											, {''},	{''},.F.) 
PutHelp('PDEV_CGCREM',{'CNPJ/CPF do Remetente da Nf-e, que não ','foi importada devido a algum erro ','na importação.'}	  							, {''},	{''},.F.) 
PutHelp('PDEV_NOMREM',{'Nome Fantasia do Remetente da Nf-e, que',' não foi importada devido a algum ','erro na importação.'}						, {''},	{''},.F.) 
PutHelp('PDEV_NFEID' ,{'Chave de acesso da Nf-e, que não foi '  ,'importada devido a algum erro na ' ,'importação.'}									, {''},	{''},.F.) 
PutHelp('PDEV_ARQUIV',{'Nome do Arquivo XML, que não foi ', 'importado para o EDI.'}																			, {''},	{''},.F.)
PutHelp('PDEV_MOTERR',{'Motivo pelo qual a Nf-e não foi ' ,'importada para o EDI.'}																				, {''},	{''},.F.)      
PutHelp('PDEV_DETERR',{'Detalhe do erro, que impossibilitou a ','importação da Nf-e para o EDI.'}															, {''},	{''},.F.)
PutHelp('PDEV_STATUS',{'Status do Arquivo. ','1 = Não importado para o EDI','2 = Importado para o EDI','3 = Reprocessado'}							, {''},	{''},.F.)
PutHelp('PDEV_OK'		,{'Campo que controla os registros que ','serão enviados para o TSS.'}																	, {''},	{''},.F.)
PutHelp('PA7_UMNFE'	,{'Unidade de Medida que será considerada',' na NF-e.'}																						, {''},	{''},.F.)
PutHelp('PDE7_UMNFE' ,{'Unidade de Medida que será considerada',' na NF-e.'}																						, {''},	{''},.F.)
PutHelp('PDE5_SEQEND',{'Sequencia de Endereço, este campo deve',' ser preenchido de acordo com a ','sequencia de endereço do solicitante.',}	, {''},{''},.F.)
PutHelp('PDUX_EDITMS',{'Informa se o item do contrato é ','utilizado no EDI TMS.'}																			, {''},{''},.F.)

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R16Des³Autor  ³Leandro               ³ Data ³ 19.06.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/                                 

Function TMS11R116Des()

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

AAdd( aRet, 'TMS11R116')
AAdd( aRet, 'TOTVS COLABORAÇÃO 2a Fase - Docto Cliente p/ Transporte')
AAdd( aRet, AliasIndic("DEV") )
AAdd( aRet, 'TFGADE' )
AAdd( aRet, '' )

Return( aRet )