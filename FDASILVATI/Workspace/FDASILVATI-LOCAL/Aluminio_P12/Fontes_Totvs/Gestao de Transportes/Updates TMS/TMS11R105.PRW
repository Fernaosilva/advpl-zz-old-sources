#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS10R151 ³Autor  ³ Jefferson Tomaz       ³Data  ³ 08.Abr.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das Tabelas / Campos para o Produtos Perigosos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 																			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R105()     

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

TMS10R151Des()

aRet[1] := TMS105SX2()
aRet[2] := TMS105SIX()
aRet[3] := TMS105SX3()
aRet[7] := TMS105SXB()

//-- Atualizacao dos Helps
TMSAtuHlp()

Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS105SX2 ³ Autor ³Jefferson Tomaz        ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX2                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS105SX2()
Local aSX2   := {}
Local cPath  := Posicione('SX2',1,'DT6','X2_PATH')
Local cNome  := SubStr(Posicione('SX2',1,'DT6','X2_ARQUIVO'),4,5)
	  
SX2->(DbSetOrder(1))	  
IF !SX2->(DbSeek("DY3"))

	AAdd(aSX2,{ "DY3",;                            //Chave
					cPath,;                            //Path
					"DY3"+cNome,;                      //Nome do Arquivo
					"Classificacao ONU",;			  	  //Nome Port
					"La clasificación de ONU",;  		  //Nome Esp
					"ONU Classification",;  			  //Nome Ing
					0,;                                //Delete
					"C",;                              //Modo - (C)Compartilhado ou (E)Exclusivo
					"",;                               //TTS
					"",;                               //Rotina
					"N"})                              //Pyme
EndIf


Return(aSX2)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS105SIX ³ Autor ³Jefferson Tomaz        ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SIX                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS105SIX()
Local aSIX := {}

aadd(aSIX,{"DY3",;																									//Indice
				"1",;																										//Ordem
				"DY3_FILIAL+DY3_ONU+DY3_ITEM",;																	//Chave
				"Nº ONU+ITEM",;																						//Descicao Port.
				"N º ONU + PUNTO",;																					//Descicao Spa.
				"ONU No. + ITEM",;																					//Descicao Eng.
				"S",;																										//Proprietario
				"",;																										//F3
				"",;																										//NickName
				"S"})																										//ShowPesq


aadd(aSIX,{"DY3",;																									//Indice
				"2",;																										//Ordem
				"DY3_FILIAL+DY3_ONU+DY3_CLASSE+DY3_GRPEMB",;													//Chave
				"Nº ONU+CLASSE+GRUPO EMBALA",;																	//Descicao Port.
				"N º ONU + PUNTO",;																					//Descicao Spa.
				"ONU No. + CLASS + Packaging Group",;															//Descicao Eng.
				"S",;																										//Proprietario
				"",;																										//F3
				"",;																										//NickName
				"N"})																										//ShowPesq

Return(aSIX)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS105SX3 ³ Autor ³Jefferson Tomaz        ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS105SX3()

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
//³CAMPOS DA TABELA DY3 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//////////////////////////////////////////////////////////////
// ULTIMO DO DY3                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("DY3"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DY3"
	cOrdemOld  := SX3->X3_ORDEM
EndIf


SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_FILIAL"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_FILIAL",;																		//Campo
"C",;                                                             //Tipo
TamSx3("DT6_FILIAL")[1],;																					//Tamanho
0,;																					//Decimal
"Filial",;																			//Titulo
"Sucursal",;																		//Titulo SPA
"Branch",;																			//Titulo ENG
"Filial do Sistema",;															//Descricao
"Sucursal del Sistema",;														//Descricao SPA
"Branch do Sistema",;															//Descricao ENG
"@!",;																				//Picture
"",;																					//VALID
aPropCpos[1][2][1],;															//USADO
"",;																					//RELACAO
"",;																					//F3
1,;																					//NIVEL
aPropCpos[1][2][2],;															//RESERV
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
"033",;																					//SXG
"",;																					//FOLDER
"S"})																					//PYME


SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_ONU"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_ONU",;			  																//Campo
"C",;                                                             //Tipo
4,;																					//Tamanho
0,;																					//Decimal
"Nº ONU",;			  																//Titulo
"Nº ONU",;																			//Titulo SPA
"UNO N°",;																			//Titulo ENG
"Nº ONU",;				 															//Descricao
"Nº ONU",;																			//Descricao SPA
"UNO N°",;																			//Descricao ENG
"@!",;																				//Picture
'Existchav("DY3",M->DY3_ONU)',;												//VALID
aPropCpos[2][2][1],;															//USADO
"",;																					//RELACAO
"",;																					//F3
1,;																					//NIVEL
aPropCpos[2][2][2],;	 														//RESERV
"",;																					//CHECK
"",;																					//TRIGGER
"S",;																					//PROPRI
"S",;																					//BROWSE
"A",;																					//VISUAL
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
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_ITEM"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_ITEM",;																		//Campo
"C",;                                                             //Tipo
2,;																					//Tamanho
0,;																					//Decimal
"Item",;																				//Titulo
"Item",;																				//Titulo SPA
"Item",;																				//Titulo ENG
"Item",;																				//Descricao
"Item",;																				//Descricao SPA
"Item",;																				//Descricao ENG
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
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_DESCRI"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_DESCRI",;																		//Campo
"C",;                                                             //Tipo
254,;																					//Tamanho
0,;																					//Decimal
"DESCRICAO",;																		//Titulo
"DESCRIPCION",;																	//Titulo SPA
"Description",;																	//Titulo ENG
"DESCRICAO",;																		//Descricao
"DESCRIPCION",;																	//Descricao SPA
"DESCRIPTION",;																	//Descricao ENG
"",;																					//Picture
"",;																					//VALID
aPropCpos[2][2][1],;															//USADO
"",;																					//RELACAO
"",;																					//F3
1,;																					//NIVEL
aPropCpos[2][2][2],;															//RESERV
"",;																					//CHECK
"",;																					//TRIGGER
"S",;																					//PROPRI
"S",;																					//BROWSE
"A",;																					//VISUAL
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
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_CLASSE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_CLASSE",;																		//Campo
"C",;                                                             //Tipo
40,;																					//Tamanho
0,;					  																//Decimal
"Classe",;																			//Titulo
"Clase",;																			//Titulo SPA
"Class",;																			//Titulo ENG
"Classe",;																			//Descricao
"Clase",;																			//Descricao SPA
"Class",;																			//Descricao ENG
"",;																					//Picture
"",;																					//VALID
aPropCpos[2][2][1],;															//USADO
"",;																					//RELACAO
"",;																					//F3
1,;																					//NIVEL
aPropCpos[2][2][2],;															//RESERV
"",;																					//CHECK
"",;																					//TRIGGER
"S",;																					//PROPRI
"N",;																					//BROWSE
"A",;																					//VISUAL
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
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_NRISCO"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_NRISCO",;																		//Campo
"C",;                                                             //Tipo
4,;																					//Tamanho
0,;																					//Decimal
"RISCO",;																			//Titulo
"riesgo",;																			//Titulo SPA
"risk",;																				//Titulo ENG
"Risco",;																			//Descricao
"riesgo",;																			//Descricao SPA
"risk",;																				//Descricao ENG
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
"",;																					//SXG
"",;																					//FOLDER
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_GRPEMB"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_GRPEMB",;																		//Campo
"C",;                                                             //Tipo
6,;																					//Tamanho
0,;																					//Decimal
"GRUPO EMBALA",;																	//Titulo
"GRUPO EMBALA",;																	//Titulo SPA
"PACKG. GRP",;																		//Titulo ENG
"GRUPO EMBALAGEM",;																//Descricao
"GRUPO EMBALAJE",;																//Descricao SPA
"PACKAGE GROUP",;																	//Descricao ENG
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
"",;																					//SXG
"",;																					//FOLDER
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_LIMVEI"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_LIMVEI",;																		//Campo
"N",;                                                             //Tipo
17,;																					//Tamanho
2,;																					//Decimal
"Limite Veic",;																	//Titulo
"Limite Vehic",;																	//Titulo SPA
"Veh.Limit",;																		//Titulo ENG
"Limite Veic por cod. ONU",;													//Descricao
"Limite Vehic por cod. ONU",;													//Descricao SPA
"Vehic.Limit per UN code",;													//Descricao ENG
"@E 99,999,999,999.99",;														//Picture
"Positivo()",;																		//VALID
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
"",;																					//SXG
"",;																					//FOLDER
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_LIMEMB"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_LIMEMB",;																		//Campo
"N",;                                                             //Tipo
17,;																					//Tamanho
2,;																					//Decimal
"Limite Embal",;																	//Titulo
"Limite Embal",;																	//Titulo SPA
"Pack.Limit",;																		//Titulo ENG
"Limite Embalagem",;																//Descricao
"Limite Embalaje",;																//Descricao SPA
"Packaging Limit",;																//Descricao ENG
"@E 99,999,999,999.99",;														//Picture
"Positivo()",;																		//VALID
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
"",;																					//SXG
"",;																					//FOLDER
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("DY3_UN"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSx3,{"DY3",;																//Arquivo
cOrdem,;																				//Ordem
"DY3_UN",;																			//Campo
"C",;                                                             //Tipo
TamSx3("B1_UM")[1],;																					//Tamanho
0,;																					//Decimal
"UN",;																  				//Titulo
"UN",;																				//Titulo SPA
"UN",;																				//Titulo ENG
"Unidade de Medida",;															//Descricao
"Unidad de Medida",;																//Descricao SPA
"Unit of Measurement",;															//Descricao ENG
"@!",;																				//Picture
"ExistCpo('SAH')",;																					//VALID
aPropCpos[4][2][1],;															//USADO
"",;																					//RELACAO
"SAH",;																				//F3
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
"",;																					//SXG
"",;																					//FOLDER
"S"})																					//PYME					


// Classificacao ONU de produtos perigosos 
// Complemento de produtos SB5.

cOrdemOld := ""

SX3->(DbSetOrder(1))
SX3->(MsSeek("SB5"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SB5"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B5_ONU"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		
EndIF

Aadd(aSx3,{"SB5",;																//Arquivo
cOrdem,;																				//Ordem
"B5_ONU",;			  																//Campo
"C",;                                                             //Tipo
4,;																					//Tamanho
0,;																					//Decimal
"Nº ONU",;			  																//Titulo
"Nº ONU",;																			//Titulo SPA
"UNO N°",;																			//Titulo ENG
"Nº ONU",;				 															//Descricao
"Nº ONU",;																			//Descricao SPA
"UNO N°",;																			//Descricao ENG
"@!",;																				//Picture
'ExistCpo("DY3",M->B5_ONU)',;												//VALID
aPropCpos[4][2][1],;															//USADO
"",;																					//RELACAO
"DY3",;																					//F3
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
"5",;																					//FOLDER
"S"})																					//PYME

SX3->(DbSetOrder(2))
If SX3->(MsSeek("B5_ITEM"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		
EndIF

Aadd(aSx3,{"SB5",;																//Arquivo
cOrdem,;																				//Ordem
"B5_ITEM",;																		//Campo
"C",;                                                             //Tipo
2,;																					//Tamanho
0,;																					//Decimal
"Item",;																				//Titulo
"Item",;																				//Titulo SPA
"Item",;																				//Titulo ENG
"Item",;																				//Descricao
"Item",;																				//Descricao SPA
"Item",;																				//Descricao ENG
"@!",;																				//Picture
'ExistCpo("DY3",M->B5_ONU+M->B5_ITEM)',;																					//VALID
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
"",;																					//SXG
"5",;																					//FOLDER
"S"})																					//PYME


Return(aSX3)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS105SXB ³ Autor ³Jefferson Tomaz        ³ Data ³ 13.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SXB                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS105SXB()
Local aSXB := {}

Aadd(aSXB,{"DY3",;							// Alias
				'1',;								// Tipo
				"01",;							// Sequencia
				"DB",;							// Coluna
				"Classificacao ONU",;		// Descricao	
				"Clasificacion ONU",;		// Descricao - Espanhol
				"ONU Classific.",;			// Descricao - Ingles
				"DY3" } )						// WContem

Aadd(aSXB,{"DY3",;							// Alias
				'1',;								// Tipo
				"01",;							// Sequencia
				"DB",;							// Coluna
				"Classificacao ONU",;		// Descricao	
				"Clasificacion ONU",;		// Descricao - Espanhol
				"ONU Classific.",;			// Descricao - Ingles
				"DY3" } )						// WContem

Aadd(aSXB,{"DY3",;							// Alias
				'2',;								// Tipo
				"01",;							// Sequencia
				"01",;							// Coluna
				"Nº Onu+Item",;				// Descricao	
				"Nº Onu+Item",;				// Descricao - Espanhol
				"ONU No.+Item",;				// Descricao - Ingles
				"" } )							// WContem				

Aadd(aSXB,{"DY3",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"01",;							// Coluna
				"Nº ONU",;						// Descricao	
				"Nº Onu",;						// Descricao - Espanhol
				"ONU No.",;						// Descricao - Ingles
				"DY3_ONU" } )					// WContem

Aadd(aSXB,{"DY3",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"02",;							// Coluna
				"Item",;							// Descricao	
				"Item",;							// Descricao - Espanhol
				"Item",;							// Descricao - Ingles
				"DY3_ITEM" } )					// WContem

Aadd(aSXB,{"DY3",;							// Alias
				'4',;								// Tipo
				"01",;							// Sequencia
				"03",;							// Coluna
				"Descricao",;					// Descricao	
				"Descripcion",;				// Descricao - Espanhol
				"Description",;				// Descricao - Ingles
				"DY3_DESCRI" } )				// WContem


Aadd(aSXB,{"DY3",;							// Alias
				'5',;								// Tipo
				"01",;							// Sequencia
				"",;								// Coluna
				"",;								// Descricao	
				"",;								// Descricao - Espanhol
				"",;								// Descricao - Ingles
				"DY3->DY3_ONU" } )			// WContem

Aadd(aSXB,{"DY3",;							// Alias
				'5',;								// Tipo
				"02",;							// Sequencia
				"",;								// Coluna
				"",;								// Descricao	
				"",;								// Descricao - Espanhol
				"",;								// Descricao - Ingles
				"DY3->DY3_ITEM" } )			// WContem
				
Return(aSXB)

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

PutHelp('PDY3_ONU'   ,{'Informe o codigo ONU'},;
{'Informe el Codigo ONU'},;
{'Enter ONU code'},.F.)

PutHelp('PDY3_DESCRI',{'Informe a descricao do codigo ONU'},;
{'Informe la descripcion del codigo ONU'},;
{'Enter description of ONU code'},.F.)

PutHelp('PDY3_ITEM'  ,{'Item do codigo ONU'},;
{'Item do codigo ONU'},;
{'Item of ONU Code'},.F.)

PutHelp('PDY3_CLASSE',{'Informe a classificacao de risco do',' codigo ONU'},;
{'Informe la clasificacion de riesgo ','del codigo ONU'},;
{'Enter classification of ONU code ','risk '},.F.)

PutHelp('PDY3_NRISCO',{'Informe os numeros que indicam o ','tipo e a intensidade do risco.'},;
{'Informe los numeros que indican el','tipo y la intensidad del riesgo'},;
{'Enter numbers indicating type of risk',' intensity'},.F.)

PutHelp('PDY3_GRPEMB',{'Informe o tipo de embalagem'},;
{'Informe el tipo de embalaje'},;
{'Enter packaging type'},.F.)

PutHelp('PDY3_LIMVEI',{'Informe a quantidade maxima em KG do', ' que um veiculo pode transportar por',' codigo ONU'},;
{'Informe la cantidad maxima en KG que ', 'un vehiculo puede transportar por ','codigo ONU'},;
{'Enter maximum amount in KG of the ','vehicle that can transport by a ONU ','code'},.F.)

PutHelp('PDY3_LIMEMB',{'Informe a quantidade maxima por tipo',' de embalagem'},;
{'Informe la cantidad maxima por tipo de embalaje'},;
{'Enter maximum amount by packaging type'},.F.)

PutHelp('PDY3_UN'    ,{'Informe o tipo de unidade de medida ','por tipo de embalagem'},;
{'Informe el tipo de unidad de medida ','por tipo de embalaje'},;
{'Enter type of measurement unit by ','packaging type'},.F.)


PutHelp('PB5_ONU',{'Informe o codigo ONU'},;
{'Informe el Codigo ONU '},;
{'Enter ONU code'},.F.)

PutHelp('PB5_ITEM',{'Item do codigo ONU'},;
{'Item do codigo ONU'},;
{'Item of ONU Code'},.F.)
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS10R151Des³Autor  ³Jefferson Tomaz       ³ Data ³ 12.Jan.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R105Des()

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
AAdd( aRet, 'TMS11R105')
AAdd( aRet, 'Produtos Perigosos')
AAdd( aRet, AliasIndic("DY3") .And. SB5->(FieldPos("B5_ONU")) > 0 )
AAdd( aRet, 'SDDGCD - 00000000983/2011' )
AAdd( aRet, 'Produtos Perigosos - CT-e' )

Return( aRet )
