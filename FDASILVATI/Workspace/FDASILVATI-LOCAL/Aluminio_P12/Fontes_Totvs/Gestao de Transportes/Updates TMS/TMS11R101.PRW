#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R101 ³Autor  ³ Jefferson Tomaz       ³Data  ³ 08.Abr.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das Tabelas / Campos para ocorrencia por NF    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R101()     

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

TMS11R101Des()

aRet[1] := TMS101SX2()
aRet[2] := TMS101SIX()
aRet[3] := TMS101SX3()

//-- Atualizacao dos Helps
TMSAtuHlp()

Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS101SIX ³ Autor ³Jefferson Tomaz        ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SIX                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS101SIX()
Local aSIX := {}

aadd(aSIX,{"DV4",;																				//Indice
				"2",;																					//Ordem
				"DV4_FILIAL+DV4_FILPND+DV4_NUMPND",;										//Chave
				"Fil.Orig.Pnd+No.Pendencia",;													//Descicao Port.
				"",;																					//Descicao Spa.
				"",;																					//Descicao Eng.
				"S",;																					//Proprietario
				"",;																					//F3
				"",;																					//NickName
				"S"})																					//ShowPesq
				
aadd(aSIX,{"DY4",;																							//Indice
				"1",;																								//Ordem
				"DY4_FILIAL+DY4_FILDOC+DY4_DOC+DY4_SERIE+DY4_NUMNFC+DY4_SERNFC+DY4_CODPRO",;	//Chave
				"Fil.Docto+N.Docto+Serie Docto+Doc.Cliente+Serie Dc.Cli+Cod. Prod",;//Descicao Port.
				"",;																								//Descicao Spa.
				"",;																								//Descicao Eng.
				"S",;																								//Proprietario
				"",;																								//F3
				"",;																								//NickName
				"S"})																								//ShowPesq


Return(aSIX)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS101SX2 ³ Autor ³Jefferson Tomaz        ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX2                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS101SX2()
Local aSX2   := {}
Local cPath  := Posicione('SX2',1,'DT6','X2_PATH')
Local cNome  := SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)
	  
SX2->(DbSetOrder(1))	  
If !SX2->(DbSeek("DY4"))

	AAdd(aSX2,{ "DY4",;                            //Chave
					cPath,;                            //Path
					"DY4"+cNome,;                      //Nome do Arquivo
					"Doc. Transporte x Doc. Cliente",;			  	  //Nome Port
					"Doc. Transporte x Doc. Cliente",;  		  //Nome Esp
					"Doc. Transporte x Doc. Cliente",;  			  //Nome Ing
					0,;                                //Delete
					"C",;                              //Modo - (C)Compartilhado ou (E)Exclusivo
					"",;                               //TTS
					"",;                               //Rotina
					"S",;                              //Pyme
					""})											// Unico
EndIf


Return(aSX2)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS101SX3 ³ Autor ³Jefferson Tomaz        ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS101SX3()

Local aSX3      := {}
Local aPropCpos := {}
Local cOrdem    := ""
Local cOrdemOld := ""
Local aCampos	  := {}
Local nCount 	  := 1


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
//³CAMPOS DA TABELA DV4 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                                          os

SX3->(DbSetOrder(1))
SX3->(MsSeek("DV4"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DV4"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DV4_FILPND"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem
EndIf

Aadd(aSx3,{"DV4",;																//Arquivo
cOrdem,;																				//Ordem
"DV4_FILPND",;																		//Campo
"C",;                                                             //Tipo
TamSx3("DUA_FILPND")[1],;														//Tamanho
0,;																					//Decimal
"Fil.Orig.Pnd",;																	//Titulo
"Suc.Orig.Pnd",;																	//Titulo SPA
"PendOrig.Brn",;																	//Titulo ENG
"Fil.Orig.Pnd",;																	//Descricao
"Sucursal de Orig.Pendenc.",;													//Descricao SPA
"Pending origin branch",;														//Descricao ENG
"@!",;																				//Picture
"",;																					//VALID
aPropCpos[4][2][1],;															//USADO
"",;																					//RELACAO
"",;																					//F3
1,;																					//NIVEL                       
aPropCpos[4][2][2],;															//RESERV
"",;																					//CHECK
"",;																					//TRIGGER
"S",;																					//PROPRI
"N",;																					//BROWSE
"A",;																					//VISUAL
"R",;																					//CONTEXT
"",;																					//OBRIGAT
"",;																					//VLDUSER
"",;																					//CBOX
"",;																					//CBOX SPA
"",;																					//CBOX ENG
"",;																					//PICTVAR
"",;																					//WHEN
"",;																					//INIBRW
"033",; 																					//SXG   -- /*033 - versao 11*/
"",;																					//FOLDER
"S"})																					//PYME


SX3->(DbSetOrder(2))
If SX3->(MsSeek("DV4_NUMPND"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIf

Aadd(aSx3,{"DV4",;																//Arquivo
cOrdem,;																				//Ordem
"DV4_NUMPND",;			  															//Campo
"C",;                                                             //Tipo
TamSx3("DUA_NUMPND")[1],;														//Tamanho
0,;																					//Decimal
"No.Pendencia",;			  														//Titulo
"Nº Pendencia",;																	//Titulo SPA
"Pend.It.No.",;																	//Titulo ENG
"Numero da Pendencia",;		 													//Descricao
"Numero Pendencia",;																//Descricao SPA
"Pend.Item Number",;																//Descricao ENG
"@!",;																				//Picture
'',;																					//VALID
aPropCpos[4][2][1],;															//USADO
"",;																					//RELACAO
"",;																					//F3
1,;																					//NIVEL
aPropCpos[4][2][2],;	 														//RESERV
"",;																					//CHECK
"",;																					//TRIGGER
"S",;																					//PROPRI
"N",;																					//BROWSE
"A",;																					//VISUAL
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
"S"})																					//PYME

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³CAMPOS DA TABELA DTC ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cOrdemOld := ""

SX3->(DbSetOrder(1))
SX3->(MsSeek("DTC"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTC_NFENTR"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIf

Aadd(aSx3,{"DTC",;																//Arquivo
cOrdem,;																				//Ordem
"DTC_NFENTR",;																		//Campo
"C",;                                                             //Tipo
1,;																					//Tamanho
0,;																					//Decimal
"Sta.Doc.Cli."  ,;																//Titulo
"Sta.Doc.Cli.",;															  			//Titulo SPA
"Sta.Doc.Cli.",;																			//Titulo ENG
"Status Documento Cliente",;													//Descricao
"Doc. de estado de cliente",;											 		//Descricao SPA
"Document Status Client",;												 		//Descricao ENG
"@!",;																				//Picture
"Pertence('123')",;																//VALID
aPropCpos[4][2][1],;															//USADO
"'2'",;																				//RELACAO
"",;																					//F3
1,;																					//NIVEL
aPropCpos[4][2][2],;															//RESERV
"",;																					//CHECK
"",;																					//TRIGGER
"S",;																					//PROPRI
"S",;																					//BROWSE
"V",;																					//VISUAL
"R",;																					//CONTEXT
"",;																					//OBRIGAT
"",;																					//VLDUSER
"1=Entregue;2=Nao Entregue;3=Bloqueada",;									//CBOX
"",;																					//CBOX SPA
"",;																					//CBOX ENG
"",;																					//PICTVAR
"",;																					//WHEN
"X3COMBO('DTC_NFENTR',DTC->DTC_NFENTR)",;									//INIBRW
"",;																					//SXG
"",;																					//FOLDER
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTC_FILOCO"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIf

Aadd(aSx3,{"DTC",;																//Arquivo
cOrdem,;																				//Ordem
"DTC_FILOCO",;																		//Campo
"C",;                                                             //Tipo
TamSx3("DUA_FILOCO")[1],;														//Tamanho
0,;																					//Decimal
"Fil.Ocorre.",;																	//Titulo
"Suc. Ocurre.",;																	//Titulo SPA
"Occurr.Brch.",;																	//Titulo ENG
"Filial da Ocorrencia",;														//Descricao
"Sucursal de la Ocurrencia",;													//Descricao SPA
"Occurrence Branch",;															//Descricao ENG
"@!",;																				//Picture
"",;																					//VALID
aPropCpos[4][2][1],;															//USADO
"",;																					//RELACAO
"",;																					//F3
1,;																					//NIVEL
aPropCpos[4][2][2],;															//RESERV
"",;																					//CHECK
"",;																					//TRIGGER
"S",;																					//PROPRI
"N",;																					//BROWSE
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
"033",;																					//SXG
"",;																					//FOLDER
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTC_NUMOCO"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIf

Aadd(aSx3,{"DTC",;																//Arquivo
cOrdem,;																				//Ordem
"DTC_NUMOCO",;																		//Campo
"C",;                                                             //Tipo
TamSX3("DUA_NUMOCO")[1],;														//Tamanho
0,;					  																//Decimal
"No. Ocorre.",;																	//Titulo
"Nº Ocurre.",;																		//Titulo SPA
"Occurr.No",;																		//Titulo ENG
"No. Ocorre.",;																	//Descricao
"Numero Ocurrencia",;															//Descricao SPA
"Occurrence Number",;															//Descricao ENG
"@!",;																				//Picture
"",;																					//VALID
aPropCpos[4][2][1],;															//USADO
"",;																					//RELACAO
"",;																					//F3
1,;																					//NIVEL
aPropCpos[4][2][2],;															//RESERV
"",;																					//CHECK
"",;																					//TRIGGER
"S",;																					//PROPRI
"N",;																					//BROWSE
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
"S"})																					//PYME


Aadd(aCampos, "FILIAL")
Aadd(aCampos, "FILORI")
Aadd(aCampos, "LOTNFC")	
Aadd(aCampos, "NUMNFC")	
Aadd(aCampos, "SERNFC")	
Aadd(aCampos, "CODPRO")	
Aadd(aCampos, "QTDVOL")	
Aadd(aCampos, "CLIREM")	
Aadd(aCampos, "LOJREM")
Aadd(aCampos, "FILDOC")
Aadd(aCampos, "DOC")
Aadd(aCampos, "SERIE")

For nCount := 1 to Len(aCampos)
	
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek( Padr( ("DTC_" + aCampos[nCount]) , Len(SX3->X3_CAMPO) ) ))
		
		Aadd(aSx3,{"DY4",;    //Arquivo
		AllTrim((StrZero(nCount,2))),;   //Ordem
		"DY4_"+aCampos[nCount],;         //Campo
		SX3->X3_TIPO,;          //Tipo
		SX3->X3_TAMANHO,;        //Tamanho
		SX3->X3_DECIMAL,;       //Decimal
		SX3->X3_TITULO,;        //Titulo
		SX3->X3_TITSPA,;        //Titulo SPA
		SX3->X3_TITENG,;        //Titulo ENG
		SX3->X3_DESCRIC,;       //Descricao
		SX3->X3_DESCSPA,;       //Descricao SPA
		SX3->X3_DESCENG,;       //Descricao ENG
		SX3->X3_PICTURE,;       //Picture
		"",;				         //VALID
		SX3->X3_USADO,;         //USADO
		SX3->X3_RELACAO,;       //RELACAO
		SX3->X3_F3,;            //F3
		SX3->X3_NIVEL,;         //NIVEL
		SX3->X3_RESERV,;        //RESERV
		SX3->X3_CHECK,;         //CHECK
		SX3->X3_TRIGGER,;       //TRIGGER
		SX3->X3_PROPRI,;        //PROPRI
		SX3->X3_BROWSE,;        //BROWSE
		SX3->X3_VISUAL,;        //VISUAL
		SX3->X3_CONTEXT,;       //CONTEXT
		SX3->X3_OBRIGAT,;       //OBRIGAT
		SX3->X3_VLDUSER,;       //VLDUSER
		SX3->X3_CBOX,;          //CBOX
		SX3->X3_CBOXSPA,;       //CBOX SPA
		SX3->X3_CBOXENG,;       //CBOX ENG
		SX3->X3_PICTVAR,;       //PICTVAR
		SX3->X3_WHEN,;          //WHEN
		SX3->X3_INIBRW,;        //INIBRW
		SX3->X3_GRPSXG,;        //SXG
		SX3->X3_FOLDER,;        //FOLDER
		SX3->X3_PYME})          //PYME
		
	EndIf
Next nCount

Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Jefferson Tomaz        ³ Data ³ 12.Jan.10³±±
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

PutHelp('PDTC_NFENTR',;
{"Indica qual o Status do documento do ", "cliente"},;
{"¿Qué indica el estado del documento ", "del cliente"},;
{"Which indicates the status of the ", "client's document"},.F.)

PutHelp('PDTC_FILOCO',;
{"Filial que indicou a entrega do ", "documento do cliente"},;
{"Rama indicó que la entrega del ", "documento del cliente"},;
{"Branch stated that the delivery ", "of the client's document"},.F.)

PutHelp('PDTC_NUMOCO',;
{"Nº da ocorrencia que indicou a ", "entrega do documento do cliente"},;
{"N º de ocurrencia indicó que ", "la entrega del documento del cliente"},;
{"No. of occurrence indicated that ", "the delivery of the client's "},.F.)

PutHelp('PDV4_FILPND',;
{"Filial de origem da pendencia, este ", "campo sera gravado ao lançar uma ", "ocorrencia do tipo 'Gera Pendencia'"},;
{"Sucursal de origen de la pendencia. ", "Este campo se grabara al registrar ", "una ocurrencia del tipo 'Genera Pendencia'"},;
{"Origin Branch of the Pending issue.", "This field will be saved when ", "entering an occurrency type ", "'Generate Pending Issue'"},.F.)

PutHelp('PDV4_NUMPND',;
{"Numero da Pendencia, este campo sera ", "gravado ao lançar uma ocorrencia do ", "tipo 'Gera Pendencia'"},;
{"Numero de pendencia. Este campo se ", "grabara al registrar una ocurrencia del", " tipo 'Genera Pendencias'"},;
{"Number of pending issue. This field ", "will be saved when entering an ", "occurrence type 'Generate Pending Issue'"},.F.)

PutHelp('PTMSA360A7',;
{"Selecione o Documento do cliente ", "pendente."},;
{"Seleccione el documento a la ", "espera del cliente"},;
{"Select the document pending ", "the client"},.F.)

PutHelp('PTMSA360A8',;
{"Documento do cliente já selecionado ", "em ocorrência anterior."},;
{"Documento cliente ya seleccionados ", "en la ocurrencia anterior"},;
{"Document client already selected ", "in previous occurrence"},.F.)

PutHelp('PTMSA360A9',;
{"Não foi possível atualizar o status ", "dos documento de cliente"},;
{"No fue posible actualizar el estado ", "de los documentos del cliente"},;
{"It was not possible to upgrade the ", "status of the client documents"},.F.)
PutHelp('PTMSA500A1',;
{"Documento está bloqueado!"},;
{"¡ El documento esta bloqueado!"},;
{"The Document is Locked!"},.F.)

PutHelp('PTMSA54018',;
{"A pendência do tipo 04 não pode ser ", "indenizada, só encerrada"},;
{"La tramitación de tipo 04 no puede ", "ser compensado, sólo se cierra"},;
{"The pendency of type 04 can not be ","compensated, only closed"},.F.)

PutHelp('PTMSA54019',;
{"Documento do cliente não encontrado"},;
{"Documento del cliente no se encuentra"},;
{"Customer Document Not Found"},.F.)


PutHelp('PTMSA54019',;
{"Existem viagens mais recentes para este documento"},;
{"Hay viajes de más reciente a este documento"},;
{"There are more recent trips to this document"},.F.)


PutHelp('PDY4_FILIAL',;
{"Filial do Sistema"},;
{"Sucursal del sistema"},;
{"Branch of the system"},.F.)

PutHelp('PDY4_FILORI',;
{"Este campo será preenchido automati- ", "camente, com o código da Filial que estiver ", "incluindo a Nota Fiscal"},;
{"Este campo se rellenara automatica-","mente con el codigo de la Sucursal que incluya ","la Factura" },;
{"This field is automatically entered ","with the Branch code that includes the ", "Invoice"},.F.)

PutHelp('PDY4_LOTNFC',;
{"Número do Lote para ","digitação da Nota Fiscal"},;
{"Numero del Lote para la ","digitacion de la Factura"},;
{"Number to enter Invoice"},.F.)

PutHelp('PDY4_NUMNFC',;
{"Informe o No. do documento do cliente ","para Transporte"},;
{"Informe el Nº del documento del cliente ","para Transporte"},;
{"Enter the customer's document number ","for transportation"},.F.)

PutHelp('PDY4_SERNFC',;
{"Informe a Série do Documento do ","Cliente para Transporte"},;
{"Informe la serie del Documento del ","Cliente para Transporte"},;
{"Enter the Customer's series number ","for transportation"},.F.)

PutHelp('PDY4_CODPRO',;
{"Informe o Código do Produto da Nota ","Fiscal"},;
{"Informe el codigo de producto de ","factura"},;
{"Enter the invoice product code"},.F.)

PutHelp('PDY4_QTDVOL',;
{"Quantidade de Volumes da Nota Fiscal ","do Cliente"},;
{"Cantidad de Volumenes de la Factura ","del Cliente"},;
{"Number of Volumes of the Customer ","Invoice"},.F.)

PutHelp('PDY4_CLIREM',;
{"Código do Cliente Remetente"},;
{"Codigo del cliente remitente"},;
{"Code of the Sender Customer "},.F.)

PutHelp('PDY4_LOJREM',;
{"Loja do Cliente Remetente"},;
{"Tienda del cliente remitente"},;
{"Store of the Dispatching Customer"},.F.)

PutHelp('PDY4_FILDOC',;
{"Identifica a Filial do documento ","gerado pelo Calculo do Frete, para ","a Nota Fiscal"},;
{"Identifica la Sucursal del documento ","que se genero por el Calculo del Flete ","para la Factura"},;
{"Identifies the Branch of the document ","generated by Freight Calculation, ","for the Invoice"},.F.)

PutHelp('PDY4_SERIE',;
{"Identifica a serie do documento gerado ","pelo Calculo do Frete, para a Nota ","Fiscal"},;
{"Identifica la serie del documento ","generado por el calculo del flete, para ","la factura"},;
{"Identifies the series of the document ","generated by the freight calculation ","for the invoice"},.F.)

PutHelp('PDY4_DOC',;
{"Identifica o no. do documento gerado ","pelo Calculo do Frete, para a Nota ","Fiscal"},;
{"Identifica el nº del documento ","generado por el Calculo del Flete, ","para la Factura"},;
{"Indicate the document number generated ","by Freight Calculation for the ","Invoice"},.F.)

PutHelp('PTMSA02008',;
{"O tipo de ocorrência '06-Gera ","Pendência' e Tipo Pendência '04-Retorno"," Dc. Cliente' deve ser utilizado ", "somente para serviços de  transporte ", "'3-Entrega'"},;
{"El tipo de ocurrencia '06-pendiente' ", "y controversias de tipo '04-Volver Dc. ", "Cliente' se debe utilizar sólo para los", " servicios de transporte '3 de la ", "entrega.'"},;
{"The type of occurrence '06-Pending' ","and type Dispute '04-Return Dc. ", "Customer' should be used only for ", "transportation services '3-Delivery'"},.F.)

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R101Des³Autor  ³Jefferson Tomaz       ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R101Des()

Local aRet := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ ESTRUTURA DO ARRAY aRET:                                             ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ aRet[01] - (C) Nome da Function                                      ³
//³ aRet[02] - (C) Descritivo do Update                                  ³
//³ aRet[03] - (L) Situacao para determinar se o Update ja foi executado ³
//³ aRet[04] - (C) Numero do Chamado / Numero do BOPS                    ³
//³ aRet[05] - (C) Boletim tecnico publicado no FTP (Nome do Arquivo)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd( aRet, 'TMS11R101')
AAdd( aRet, 'Ocorrencia por NF')
AAdd( aRet, AliasInDic("DTC") .And. DTC->(FieldPos("DTC_NFENTR")) > 0 )
AAdd( aRet, '00000016898/2010 - SCSTJW' )
AAdd( aRet, '' )

Return( aRet )
