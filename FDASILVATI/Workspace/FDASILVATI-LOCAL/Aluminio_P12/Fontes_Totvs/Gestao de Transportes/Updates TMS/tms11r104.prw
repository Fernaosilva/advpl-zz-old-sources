#INCLUDE "Protheus.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R001 ³Autor  ³ Adalberto SM  		³Data  ³ 31.Mar.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao das Tabelas / Campos para o CT-e               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³BOPS      ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R104()
Local aRet := {{},{},{},{},{},{},{}}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                            	
//³ Campo criado na primeira versao do Ct-e                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If SIX->(MsSeek("DTP"+"4",.F.)) .AND. (SIX->Chave <> "DTP_FILIAL+DTP_FILORI+DTP_TIPLOT+DTP_STATUS")
	MsgAlert ("O indice de Ordem 4, já existe na base. Favor alterar sua ordem para que o mesmo não seja perdido!","Atenção")	
	Return(aRet)
EndIf				               

If SIX->(dbSeek("DT6"+"D")) .AND. (SIX->Chave <> "DT6_FILIAL+DT6_FILDOC+DT6_SITCTE")       
	MsgAlert("O indice de Ordem: D, já existe na base. Favor alterar sua ordem para que o mesmo não seja perdido!","Atenção")	
	Return(aRet)
EndIf                                	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna a Descricao do Update                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TMS11R104Des()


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

aRet[2] := TMS140SIX()
aRet[3] := TMS140SX3()
aRet[4] := TMS140SX5()
aRet[7] := TMS140SXB()


//-- Atualizacao dos Helps
TMSAtuHlp()


Return( aRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS140SIX ³ Autor ³Leandro Paulino        ³ Data ³19.04.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SIX                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS140SIX()
Local aSIX      := {}

		aadd(aSIX,{"DT6",;																		//Indice
					  "D",;																			//Ordem
					  "DT6_FILIAL+DT6_FILDOC+DT6_SITCTE",;									//Chave
					  "Fil.Docto.+Situacao Cte.",;											//Descicao Port.
					  "Suc.Docto.+Situación Cte",;											//Descicao Spa.
					  "Brn.Doct.+Situation Cte",;												//Descicao Eng.
					  "S",;																			//Proprietario
					  "",;																			//F3
					  "",;																			//NickName
					  "S"})																			//ShowPesq

		aadd(aSIX,{"DTP",;																//Indice
				  		"4",;																//Ordem
						"DTP_FILIAL+DTP_FILORI+DTP_TIPLOT+DTP_STATUS",;			//Chave
						"Fil.Origem.+Tp.Lote+Status Lote",;							//Descicao Port.
						"Suc.Origen.+Tp.Lote+Estatus Lote",;						//Descicao Spa.
						"Brn.Origin.+Lot Type+Lot Status",;							//Descicao Eng.
						"S",;																	//Proprietario
						"",;																	//F3
						"",;																	//NickName
						"S"})																	//ShowPesq                                                                                      				
						
Return(aSIX)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS140SX3 ³ Autor ³Helio Novais           ³ Data ³ 13.Nov.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX3                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS140SX3()
Local aPropCpos := {}
Local aSX3      := {}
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
		

If SX3->( MsSeek( "DTP_TIPLOT" ) )
	Aadd(aSX3,{"DTP",;						//Arquivo
					SX3->X3_ORDEM,;
					SX3->X3_CAMPO,;
					SX3->X3_TIPO,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_TITULO,;
					SX3->X3_TITSPA,;
					SX3->X3_TITENG,;
					SX3->X3_DESCRIC,;
					SX3->X3_DESCSPA,;
					SX3->X3_DESCENG,;
					SX3->X3_PICTURE,;
					'Pertence("123") .And. TmsA170Vld()',; //SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					SX3->X3_RESERV,;
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					"S",; // SX3->X3_BROWSE,;
					SX3->X3_VISUAL,;
					SX3->X3_CONTEXT,;
					SX3->X3_OBRIGAT,;
					SX3->X3_VLDUSER,;
					'1=Normal;2=Refaturamento;3=Eletronico',; //SX3->X3_CBOX,;
					'1=Normal;2=Refaturamento;3=Eletronico',;
					'1=Normal;2=Rating;3=Electronic',;
					SX3->X3_PICTVAR,;
					SX3->X3_WHEN,;
					SX3->X3_INIBRW,;
					SX3->X3_GRPSXG,;
					SX3->X3_FOLDER,;
					SX3->X3_PYME})
EndIf

If SX3->(MsSeek("DTP_SITCTE"))
	RecLock('SX3',.F.)
	DbDelete()
	MsUnlock()
EndIf

If SX3->(MsSeek("B1_TIPCAR"))
	RecLock('SX3',.F.)
	SX3->X3_USADO := "Œ€€€€‰A€€€€€€€€"
	SX3->X3_VALID := 'Vazio() .Or. ExistCpo("DB0")'
	MsUnLock()
EndIf

//////////////////////////////////////////////////////////////
// ULTIMO DO DT6                                            //
////////////////////////////////////////////////////////////// 
/*
SX3->(DbSetOrder(1)) 
If SX3->(MsSeek("DT6"))
	cOrdemDT6 := '03'
	
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"	
		IF X3_ORDEM <> "01" .and. alltrim(X3_CAMPO) <> 'DT6_LOTNFC' .and. alltrim(X3_CAMPO) <> 'DT6_SITCTE'
			cOrdem	:= Val(RetAsc(cOrdemDT6,2,.F.)) + 1
			cOrdem	:= RetAsc(Str(cOrdem),2,.T.)
			
			cOrdemDT6 := cOrdem
			
	   	RecLock('SX3',.F.)
	   	SX3->X3_ORDEM := cOrdem
	   	MsUnLock()
      EndIF
		SX3->(dbSkip())
	EndDo
	
EndIF
*/
//////////////////////////////////////////////////////////////
// Status do lote DT6                                      //
////////////////////////////////////////////////////////////// 

//////////////////////////////////////////////////////////////
// ULTIMO DO DT6                                            //
////////////////////////////////////////////////////////////// 
SX3->(DbSetOrder(1))
SX3->(MsSeek("DT6"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
	cOrdemOld  := SX3->X3_ORDEM
EndIf


//////////////////////////////////////////////////////////////
// "DT6_IDRCTE"                                             //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DT6_SITCTE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DT6",;						//Arquivo
				cOrdem,;						//Ordem
				"DT6_SITCTE",;				//Campo
				"C",;						   //Tipo
				1,;						   //Tamanho
				0,;							//Decimal
				"Situacao CTe",;	      //Titulo
				"Situación CTe",; 		//Titulo SPA
				"Situation CTe",;   		//Titulo ENG
				"Situacao CTe",;        //Descricao
				"Situación CTe",;			//Descricao SPA
				"Situation CTe",;			//Descricao ENG
				"@!",;					   //Picture
				'Pertence("0123456")',;	//VALID
				aPropCpos[4][2][1],;	//USADO
				"'0'",;						//RELACAO
				"",;							//F3
				1,;							//NIVEL
				aPropCpos[4][2][2],;	//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"S",;							//BROWSE
				"V",;							//VISUAL
				"R",;							//CONTEXT
				"",;							//OBRIGAT
				"",;							//VLDUSER
				'0=Nao Se Aplica;1=Aguardando;2=Autorizado;3=Nao Autorizado;4=Em Contingencia;5=Falha Comunicacao;6=Nao Transmitido',;	//CBOX
				"0=No es aplicable,1=La espera,2=Autorizado,3=No autorizado,4=De contingencia,5=Fallo de comunicación;6=No se Transmite",;//CBOX SPA
				"0=it is not Applied;1=awaiting;2=authorized;3=no Authorized;4=in Contingency;5=it fails Communication;6=Not Transmitted",;//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"",;							//FOLDER			
				"N"})							//PYME	
				

//////////////////////////////////////////////////////////////
// ULTIMO DO DT6                                            //
////////////////////////////////////////////////////////////// 
/*SX3->(DbSetOrder(1))
SX3->(MsSeek("DT6"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DT6"
	cOrdemOld  := SX3->X3_ORDEM
EndIf
*/

//////////////////////////////////////////////////////////////
// "DT6_IDRCTE"                                             //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DT6_IDRCTE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DT6",;						//Arquivo
				cOrdem,;						//Ordem
				"DT6_IDRCTE",;				//Campo
				"C",;						   //Tipo
				3,;						   //Tamanho
				0,;							//Decimal
				"ID Rej.CTe",;  	      //Titulo
				"ID Rej.CTe",;   			//Titulo SPA
				"ID Rej.CTe",;     		//Titulo ENG
				"ID Rejeicao do CTe",;  //Descricao
				"ID rechazo do CTe",;	//Descricao SPA
				"ID Rejeição of CTe",;	//Descricao ENG
				"@!",;					   //Picture
				"",;							//VALID
				aPropCpos[4][2][1],;		//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				aPropCpos[4][2][2],;		//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"V",;							//VISUAL
				"R",;							//CONTEXT 
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"1",;							//FOLDER			
				"N"})							//PYME


//////////////////////////////////////////////////////////////
// "DT6_PROCTE"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DT6_PROCTE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DT6",;						//Arquivo
				cOrdem,;						//Ordem
				"DT6_PROCTE",;				//Campo
				"C",;						   //Tipo
				15,;						   //Tamanho
				0,;							//Decimal
				"Protoco. CTE",;	      //Titulo
				"Protoco. CTE",;			//Titulo SPA
				"Protoco. CTE",;	  		//Titulo ENG
				"Protocolo SEFAZ/CTe",; //Descricao
				"Protocolo SEFAZ/CTe",;	//Descricao SPA
				"Protocol SEFAZ/CTe",;	//Descricao ENG
				"@!",;					   //Picture
				"",;							//VALID
				aPropCpos[4][2][1],;		//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				aPropCpos[4][2][2],;		//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"V",;							//VISUAL	"A"
				"R",;							//CONTEXT  ""
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"1",;							//FOLDER			
				"N"})							//PYME


//////////////////////////////////////////////////////////////
// "DT6_CHVCTE"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DT6_CHVCTE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DT6",;						//Arquivo
				cOrdem,;						//Ordem
				"DT6_CHVCTE",;				//Campo
				"C",;						   //Tipo
				44,;						   //Tamanho
				0,;							//Decimal
				"Chave Acesso",;	      //Titulo
				"Clave de acceso",;		//Titulo SPA
				"Key Access",;     		//Titulo ENG
				"Chave de Acesso SEFAZ/CTe",; 	//Descricao
				"Clave de acceso SEFAZ/CTe",;		//Descricao SPA
				"Key of Acesso SEFAZ/CTe",;   	//Descricao ENG
				"@!",;					   //Picture
				"",;							//VALID
				aPropCpos[4][2][1],;	//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				aPropCpos[4][2][2],;	//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"V",;							//VISUAL	"A"
				"R",;							//CONTEXT  ""
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SXG
				"1",;										//FOLDER			
				"N"})										//PYME       
				
//////////////////////////////////////////////////////////////
// "DT6_CHVCTG"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DT6_CHVCTG"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DT6",;						//Arquivo
				cOrdem,;						//Ordem
				"DT6_CHVCTG",;				//Campo
				"C",;						   //Tipo
				44,;						   //Tamanho
				0,;							//Decimal
				"Chave contigencia",;	      //Titulo
				"Clave contigencia",;		//Titulo SPA
				"Key Access",;     		//Titulo ENG
				"Chave de contigencia SEFAZ/CTe",; 	//Descricao
				"Clave de contigencia SEFAZ/CTe",;		//Descricao SPA
				"Key of contigencia SEFAZ/CTe",;   	//Descricao ENG
				"@!",;					   //Picture
				"",;							//VALID
				aPropCpos[4][2][1],;	//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				aPropCpos[4][2][2],;	//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"V",;							//VISUAL	"A"
				"R",;							//CONTEXT  ""
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SXG
				"1",;										//FOLDER			
				"N"})										//PYME				
        
//////////////////////////////////////////////////////////////
// "DT6_RETCTE"                                             //
//////////////////////////////////////////////////////////////     


If SX3->(MsSeek("DT6_RETCTE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DT6",;												//Arquivo
				cOrdem,;												//Ordem
				"DT6_RETCTE",;										//Campo
				"C",;						   						//Tipo
				150,;						   						//Tamanho
				0,;													//Decimal
				"Ret da Sefaz",;	      						//Titulo
				"Ret de Sefaz",;									//Titulo SPA
				"Ret of Sefaz",; 		    						//Titulo ENG
				"Código de retorno da SEFAZ/CTe",; 			//Descricao
				"El código de retorno de SEFAZ/CTe",;		//Descricao SPA
				"Return code of SEFAZ/CTe",;   	//Descricao ENG
				"@!",;					   //Picture
				"",;							//VALID
				aPropCpos[4][2][1],;	//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				aPropCpos[4][2][2],;	//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"V",;							//VISUAL	"A"
				"R",;							//CONTEXT  ""
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"1",;							//FOLDER			
				"N"})							//PYME                    
				
				
//////////////////////////////////////////////////////////////
// "DT6_AMBIEN"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DT6_AMBIEN"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIf
Aadd(aSX3,{"DT6",;															//Arquivo
				cOrdem,;															//Ordem
				"DT6_AMBIEN",;													//Campo
				"N",;						   									//Tipo
				1,;						   									//Tamanho
				0,;																//Decimal
				"Ambiente Cte",;	      								//Titulo
				"Ambiente Cte",;										//Titulo SPA
				"Environm Cte",;     									//Titulo ENG
				"Código de retorno da SEFAZ/CTe",; 						//Descricao
				"Medio Ambiente que se generó Ct-e",;					//Descricao SPA
				"Environment that was generated and the Ct-e",;   	//Descricao ENG
				"9",;					   	//Picture
				"",;							//VALID
				aPropCpos[4][2][1],;	//USADO
				"",;							//RELACAO
				"",;							//F3
				1,;							//NIVEL
				aPropCpos[4][2][2],;	//RESERV
				"",;							//CHECK
				"",;							//TRIGGER
				"S",;							//PROPRI
				"N",;							//BROWSE
				"V",;							//VISUAL	"A"
				"R",;							//CONTEXT  ""
				"",;							//OBRIGAT
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SXG
				"1",;							//FOLDER			
				"N"})							//PYME
				
//////////////////////////////////////////////////////////////
// ULTIMO DO DTC                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("DTC"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DTC"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

//////////////////////////////////////////////////////////////
// "DTC_BASEICM"                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DTC_BASICM"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  :=  cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DTC",;						//Arquivo
				cOrdem,;															//Ordem
				"DTC_BASICM",;													//Campo
				"N",;					  											//Tipo
				14,;					  											//Tamanho
				2,;					  											//Decimal
				"Base p/ ICMS",;		 										//Titulo
				"Base ICMS",;		 											//Titulo SPA
				"ICMSTax Base",;												//Titulo ENG
				"Base de Calculo para ICMS",;								//Descricao
				"Bases para la ICMS",;										//Descricao SPA
				"ICMS Tax Base",;												//Descricao ENG
				"@E 999,999,999.99",;										//Picture
				"",; 							//Valid
				aPropCpos[4][2][1],;	//Usado
				"",;							//Relacao
				"",;							//F3
				1,;							//Nivel
				aPropCpos[4][2][2],;	//Reserv
				"",;							//Check
				"",;							//TRIGGER
				"S",;							//Propri
				"S",; 						//SX3->X3_BROWSE,;
				"A",;							//VISUAL
				"R",;							//Context
				"",;							//Obrigat
				"",;							//VLDUSER
				"",;							//CBOX
				"",;							//CBOX SPA
				"",;							//CBOX ENG
				"",;							//PICTVAR
				"",;							//WHEN
				"",;							//INIBRW
				"",;							//SGX
				"",;							//FOLDER
				"N"})							//PYME
        

//////////////////////////////////////////////////////////////
// "DTC_VALICM"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DTC_VALICM"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else 
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  :=  cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DTC",;						//Arquivo
				cOrdem,;						//Ordem
				"DTC_VALICM",;				//Campo
				"N",;									//Tipo
				14,;	 								//Tamanho
				2,;									//Decimal
				"Valor ICMS",;						//Titulo
				"ICMS Valor",;						//Titulo SPA
				"ICMS Value",;						//Titulo ENG
				"Valor ICMS da Nota Fiscal",;			//Descricao
				"Valor ICMS de la Nota Fiscal",;		//Descricao SPA
				"Value ICMS Invoice",;					//Descricao ENG
				"@E 999,999,999.99",; 				//Picture
				"",; 										//Valid
				aPropCpos[4][2][1],; 				//Usado
				"",;										//Relacao
				"",;			 							//F3
				1,;		  								//Nivel
				aPropCpos[4][2][2],; 				//Reserv
				"",;		 								//Check
				"",;										//TRIGGER
				"S",;			 							//Propri
				"S",; 				  					//SX3->X3_BROWSE,;
				"A",;										//VISUAL
				"R",;	  									//Context
				"",;	 									//Obrigat
				"",;		  								//VLDUSER
				"",;	  									//CBOX
				"",;	 									//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;		 								//SGX
				"",;										//FOLDER
				"N"})										//PYME

//////////////////////////////////////////////////////////////
// "DTC_BASESU"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DTC_BASESU"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 :=  cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DTC",;	  								//Arquivo
				cOrdem,;									//Ordem
				"DTC_BASESU",;							//Campo
				"N",;										//Tipo
				14,;										//Tamanho
				2,;										//Decimal
				"Base ST Tran",;						//Titulo
				"Base ST Tran",;						//Titulo SPA
				"Trans.ST Bas",;						//Titulo ENG
				"Base ICMS ST Transporte",;		//Descricao
				"Base ICMS ST Transporte",;	//Descricao SPA
				"Transport.ICMS ST Base",;			//Descricao ENG
				"@E 999,999,999.99",;				//Picture
				"",; 										//Valid
				aPropCpos[4][2][1],;					//Usado
				"",;										//Relacao
				"",;										//F3
				1,;										//Nivel
				aPropCpos[4][2][2],;		  			//Reserv
				"",;										//Check
				"",;										//TRIGGER
				"S",;										//Propri
				"S",;		 								//SX3->X3_BROWSE,;
				"A",;										//VISUAL
				"R",;										//Context
				"",;										//Obrigat
				"",;										//VLDUSER
				"",;										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SGX
				"",;										//FOLDER
				"N"})										//PYME


//////////////////////////////////////////////////////////////
// "DTC_VALIST"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DTC_VALIST"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 :=  cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DTC",;									//Arquivo
				cOrdem,;									//Ordem
				"DTC_VALIST",;							//Campo
				"N",;										//Tipo
				14,;										//Tamanho
				2,;										//Decimal
				"Val. ST Tran",;						//Titulo
				"Val. ST Tran",;						//Titulo SPA
				"T.Sys.Value",;					//Titulo ENG
				"Valor ICMS ST Transporte",;	//Descricao
				"Relación ICMS Transporte ST",;//Descricao SPA
				"Transport S.ICMS Value",;		//Descricao ENG
				"@E 999,999,999.99",;			//Picture
				"",; 										//Valid
				aPropCpos[4][2][1],;		 			//Usado
				"",;										//Relacao
				"",;										//F3
				1,;										//Nivel
				aPropCpos[4][2][2],;					//Reserv
				"",;										//Check
				"",;										//TRIGGER
				"S",;										//Propri
				"S",; 									//Browse,;
				"A",;										//VISUAL
				"R",;										//Context
				"",;										//Obrigat
				"",;										//VLDUSER
				"",;										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SGX
				"",;										//FOLDER
				"N"})										//PYME



//////////////////////////////////////////////////////////////
// "DTC_NOTA FISCAL ELETRONICA"                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DTC_NFEID"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 :=  cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DTC",;									//Arquivo
				cOrdem,;									//Ordem
				"DTC_NFEID",;							//Campo
				"C",;										//Tipo
				44,;										//Tamanho
				0,;										//Decimal
				"Chave NF-e",;							//Titulo
				"Clave eFact",;						//Titulo SPA
				"NFe Key",;								//Titulo ENG
				"Chave da NFe SEFAZ",;				//Descricao
				"Clave de la eFact y SEFAZ",;		//Descricao SPA
				"SEFAZ NFe Key",;						//Descricao ENG
				"@!",;									//Picture
				"",; 										//Valid
				aPropCpos[4][2][1],;				//Usado
				"",;										//Relacao
				"",;										//F3
				1,;										//Nivel
				aPropCpos[4][2][2],;		  			//Reserv
				"",;										//Check
				"",;										//TRIGGER
				"S",;										//Propri
				"S",; 									//Browse,;
				"A",;										//VISUAL
				"R",;										//Context
				"",;										//Obrigat
				"",;										//VLDUSER
				"",;										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SGX
				"",;										//FOLDER
				"N"})										//PYME
				                                       
				
//////////////////////////////////////////////////////////////
// "DTC_TIPNFC" TIPO NF CLIENTE                       		//
//////////////////////////////////////////////////////////////

If SX3->( MsSeek( "DTC_TIPNFC" ) )
	Aadd(aSX3,{"DTC",;						//Arquivo
					SX3->X3_ORDEM,;
					SX3->X3_CAMPO,;
					SX3->X3_TIPO,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_TITULO,;
					SX3->X3_TITSPA,;
					SX3->X3_TITENG,;
					SX3->X3_DESCRIC,;
					SX3->X3_DESCSPA,;
					SX3->X3_DESCENG,;
					SX3->X3_PICTURE,;
					'Pertence("01234")',;		//SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					SX3->X3_RESERV,;
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,;
					SX3->X3_VISUAL,;
					SX3->X3_CONTEXT,;
					SX3->X3_OBRIGAT,;
					SX3->X3_VLDUSER,;
					'0=Normal;1=Devolucao;2=SubContratacao;3=Docto Nao Fiscal;4=Redespacho',;				//SX3->X3_CBOX,;
					'0=Normal;1=Devolucion Parcial;2=Sub-contrataci¾n,3=No Fiscal;4=La redistrib',;		//SX3->X3_CBOXSPA,;
					'0=Regular;1=Partial Return;2=2=Sub-hiring;3=Not Fiscal;4=Redispatching',;				//SX3->X3_CBOXENG,;
					SX3->X3_PICTVAR,;
					SX3->X3_WHEN,;
					SX3->X3_INIBRW,;
					SX3->X3_GRPSXG,;
					SX3->X3_FOLDER,;
					SX3->X3_PYME})
EndIf

 
//////////////////////////////////////////////////////////////
// "DTC_TIPANT" TIPO DOCUMENTO ANTERIOR                     //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DTC_TIPANT"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 :=  cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DTC",;									//Arquivo
				cOrdem,;									//Ordem
				"DTC_TIPANT",;							//Campo
				"C",;										//Tipo
				1,;										//Tamanho
				0,;										//Decimal
				"Tp. Doc.Ant.",;						//Titulo
				"Tp. Doc.Ant.",;						//Titulo SPA
				"Prev.Dc.Type",;						//Titulo ENG
				"Tipo Documento Anterior",;		//Descricao
				"Tipo Documento Anterior",;		//Descricao SPA
				"Previous Document Type",;			//Descricao ENG
				"@!",;									//Picture
				"",; 										//Valid
				aPropCpos[4][2][1],;				//Usado
				"",;										//Relacao
				"",;										//F3
				1,;										//Nivel
				aPropCpos[4][2][2],;				//Reserv
				"",;										//Check
				"",;										//TRIGGER
				"S",;										//Propri
				"S",; 									//Browse,;
				"A",;										//VISUAL
				"R",;										//Context
				"",;										//Obrigat
				"",;										//VLDUSER
				"0=CTRC;2=ACT;3=Nota Fiscal;4=AWB;5=Outros",;			//CBOX
				"0=CTRC;2=ACT;3=Nota Fiscal;4=AWB;5=Outros",;			//CBOX SPA
				"0=CTRC;2=ACT;3=Invoice;4=AWB;5=Others",;					//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SGX
				"3",;										//FOLDER
				"N"})										//PYME


//////////////////////////////////////////////////////////////
// "DTC_CTRDPC" CTRC DESPACHANTE                      		//
//////////////////////////////////////////////////////////////

If SX3->( MsSeek( "DTC_CTRDPC" ) )
	Aadd(aSX3,{"DTC",;						//Arquivo
					SX3->X3_ORDEM,;
					SX3->X3_CAMPO,;
					SX3->X3_TIPO,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_TITULO,;
					SX3->X3_TITSPA,;
					SX3->X3_TITENG,;
					SX3->X3_DESCRIC,;
					SX3->X3_DESCSPA,;
					SX3->X3_DESCENG,;
					SX3->X3_PICTURE,;
					SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					SX3->X3_RESERV,;
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,;
					SX3->X3_VISUAL,;
					SX3->X3_CONTEXT,;
					SX3->X3_OBRIGAT,;
					SX3->X3_VLDUSER,;
					SX3->X3_CBOX,;
					SX3->X3_CBOXSPA,;
					SX3->X3_CBOXENG,;
					SX3->X3_PICTVAR,;
					SX3->X3_WHEN,;
					SX3->X3_INIBRW,;
					SX3->X3_GRPSXG,;
					'3',;						//SX3->X3_FOLDER,;
					SX3->X3_PYME})
EndIf

 
//////////////////////////////////////////////////////////////
// "DTC_SERDPC" SERIE CTRC DESPACHANTE                      //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DTC_SERDPC"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 :=  cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DTC",;									//Arquivo
				cOrdem,;									//Ordem
				"DTC_SERDPC",;							//Campo
				"C",;										//Tipo
				3,;										//Tamanho
				0,;										//Decimal
				"Serie CTRC",;							//Titulo
				"Serie CTRC",;							//Titulo SPA
				"CTRC Series",;						//Titulo ENG
				"Serie CTRC Despachante",;			//Descricao
				"Serie CTRC Despachante",;			//Descricao SPA
				"Broker CTRC Series",;				//Descricao ENG
				"@!",;									//Picture
				"",; 										//Valid
				aPropCpos[4][2][1],;				//Usado
				"",;										//Relacao
				"",;										//F3
				1,;										//Nivel
				aPropCpos[4][2][2],;				//Reserv
				"",;										//Check
				"",;										//TRIGGER
				"S",;										//Propri
				"S",; 									//Browse,;
				"A",;										//VISUAL
				"R",;										//Context
				"",;										//Obrigat
				"",;										//VLDUSER
				"",;										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SGX
				"3",;										//FOLDER
				"N"})										//PYME


//////////////////////////////////////////////////////////////
// "DTC_DPCEMI" EMISSAO CTRC DESPACHANTE                    //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DTC_DPCEMI"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 :=  cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DTC",;									//Arquivo
				cOrdem,;									//Ordem
				"DTC_DPCEMI",;							//Campo
				"D",;										//Tipo
				8,;										//Tamanho
				0,;										//Decimal
				"Dt. Doc.Ant.",;						//Titulo
				"Dt. Doc.Ant.",;						//Titulo SPA
				"Prev. Date",;							//Titulo ENG
				"Data Emissao Doc. Ant.",;			//Descricao
				"Data Emissao Doc. Ant.",;			//Descricao SPA
				"Issuance Date Doc Ant.",;			//Descricao ENG
				"@!",;									//Picture
				"",; 										//Valid
				aPropCpos[4][2][1],;				//Usado
				"",;										//Relacao
				"",;										//F3
				1,;										//Nivel
				aPropCpos[4][2][2],;				//Reserv
				"",;										//Check
				"",;										//TRIGGER
				"S",;										//Propri
				"S",; 									//Browse,;
				"A",;										//VISUAL
				"R",;										//Context
				"",;										//Obrigat
				"",;										//VLDUSER
				"",;										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SGX
				"3",;										//FOLDER
				"N"})										//PYME


//////////////////////////////////////////////////////////////
// "DTC_CTEANT" CHAVE CT-E DOCUMENTO ANTERIOR               //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DTC_CTEANT"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 :=  cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DTC",;									//Arquivo
				cOrdem,;									//Ordem
				"DTC_CTEANT",;							//Campo
				"C",;										//Tipo
				44,;										//Tamanho
				0,;										//Decimal
				"CTe Doc.Ant.",;						//Titulo
				"CTe Doc.Ant.",;						//Titulo SPA
				"CTe Doc.Ant.",;						//Titulo ENG
				"Chave CT-e Doc. Ant.",;			//Descricao
				"Chave CT-e Doc. Ant.",;			//Descricao SPA
				"Key CT-e Previous Doc.",;			//Descricao ENG
				"@!",;									//Picture
				"",; 										//Valid
				aPropCpos[4][2][1],;				//Usado
				"",;										//Relacao
				"",;										//F3
				1,;										//Nivel
				aPropCpos[4][2][2],;				//Reserv
				"",;										//Check
				"",;										//TRIGGER
				"S",;										//Propri
				"S",; 									//Browse,;
				"A",;										//VISUAL
				"R",;										//Context
				"",;										//Obrigat
				"",;										//VLDUSER
				"",;										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SGX
				"3",;										//FOLDER
				"N"})										//PYME


//////////////////////////////////////////////////////////////
// ULTIMO DO DE5                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("DE5"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DE5"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

//////////////////////////////////////////////////////////////
// "DE5_CFOPNF"                                             //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(2))
If SX3->(MsSeek("DE5_CFOPNF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DE5",;									//Arquivo
				cOrdem,;									//Ordem
				"DE5_CFOPNF",;							//Campo
				"C",;										//Tipo
				5,;										//Tamanho
				0,;										//Decimal
				"Cod. Fiscal",;						//Titulo
				"Cod. Fiscal",;						//Titulo SPA
				"Fiscal Code",;						//Titulo ENG
				"Codigo Fiscal da Operacao",;		//Descricao
				"Cod. Fiscal de la Ópera.",;		//Descricao SPA
				"Operation tax code",;				//Descricao ENG
				"@!",;									//Picture
				"",;										//Valid
				aPropCpos[4][2][1],;				//Usado
				"",;										//Relacao
				"13",;									//F3
				1,;										//Nivel
				aPropCpos[4][2][2],;				//Reserv
				"",;										//Check
				"",;										//TRIGGER
				"S",;										//Propri
				"S",; 									//Browse
				"A",;		  								//VISUAL
				"R",;	  									//Context
				"",;	  									//Obrigat
				"",;	 									//VLDUSER
				"",;	  									//CBOX
				"",;	  									//CBOX SPA
				"",;	 									//CBOX ENG
				"",;	  									//PICTVAR
				"",;	 									//WHEN
				"",;	 									//INIBRW
				"",;	 									//SGX
				"",;	  									//FOLDER
				"N"})	  									//PYME
				
				
//////////////////////////////////////////////////////////////
// "DE5_BASEICM"                                            //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DE5_BASEIC"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DE5",;				 						//Arquivo
				cOrdem,;				 						//Ordem
				"DE5_BASEIC",;							//Campo
				"N",;					  						//Tipo
				14,;					  						//Tamanho
				2,;					  						//Decimal
				"Base p/ ICMS",;		 					//Titulo
				"Base ICMS",;		 						//Titulo SPA
				"ICMSTax Base",;							//Titulo ENG
				"Base de Calculo para ICMS",;			//Descricao
				"Bases para la ICMS",;					//Descricao SPA
				"ICMS Tax Base",;							//Descricao ENG
				"@E 999,999,999.99",;					//Picture
				"",; 							//Valid
				aPropCpos[4][2][1],;	//Usado
				"",;			//Relacao
				"",;			//F3
				1,;			//Nivel
				aPropCpos[4][2][2],;	//Reserv
				"",;			//Check
				"",;			//TRIGGER
				"S",;			//Propri
				"S",;										// Browse
				"A",;			//VISUAL
				"R",;			//Context
				"",;			//Obrigat
				"",;			//VLDUSER
				"",;			//CBOX
				"",;			//CBOX SPA
				"",;			//CBOX ENG
				"",;			//PICTVAR
				"",;			//WHEN
				"",;			//INIBRW
				"",;			//SGX
				"",;			//FOLDER
				"N"})				//PYME

//////////////////////////////////////////////////////////////
// "DE5_VALICM"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DE5_VALICM"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DE5",;			  					//Arquivo
				cOrdem,;			  					//Ordem
				"DE5_VALICM",;		 				//Campo
				"N",;									//Tipo
				14,;	 								//Tamanho
				2,;									//Decimal
				"Valor ICMS",;						//Titulo
				"ICMS Valor",;						//Titulo SPA
				"ICMS Value",;						//Titulo ENG
				"Valor do ICMS",;					//Descricao
				"Valor dell ICMS",;				//Descricao SPA
				"ICMS Value",;		  				//Descricao ENG
				"@E 999,999,999.99",;			//Picture
				"",; 									//Valid
				aPropCpos[4][2][1],; 			//Usado
				"",;		  							//Relacao
				"",;			 						//F3
				1,;		  							//Nivel
				aPropCpos[4][2][2],; 			//Reserv
				"",;		 							//Check
				"",;									//TRIGGER
				"S",;		 							//Propri
				"S",; 			  					//SX3->X3_BROWSE,;
				"A",;									//VISUAL
				"R",;	  								//Context
				"",;	 								//Obrigat
				"",;		  							//VLDUSER
				"",;	  								//CBOX
				"",;	 								//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;		 							//SGX
				"",;									//FOLDER
				"N"})									//PYME
					

//////////////////////////////////////////////////////////////
// "DE5_BASIST"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DE5_BASIST"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DE5",;						//Arquivo
				cOrdem,;						//Ordem
				"DE5_BASIST",;				//Campo
				"N",;									//Tipo
				14,;									//Tamanho
				2,;									//Decimal
				"Base ST Tran",;					//Titulo
				"Base ST Tran",;					//Titulo SPA
				"T.Sys.Basis",;					//Titulo ENG
				"Base ICMS ST transporte",;	//Descricao
				"Base de transporte ICMS ST",;//Descricao SPA
				"Transport S.ICMS Basis",;		//Descricao ENG
				"@E 999,999,999.99",;			//Picture
				"",; 									//Valid
				aPropCpos[4][2][1],;			//Usado
				"",;									//Relacao
				"",;									//F3
				1,;									//Nivel
				aPropCpos[4][2][2],;			//Reserv
				"",;									//Check
				"",;									//TRIGGER
				"S",;									//Propri
				"S",; 								//SX3->X3_BROWSE,;
				"A",;									//VISUAL
				"R",;									//Context
				"",;									//Obrigat
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SGX
				"",;									//FOLDER
				"N"})									//PYME



//////////////////////////////////////////////////////////////
// "DE5_VALIST"                                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DE5_VALIST"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld		//Guarda o Ultima ordem do DTC
EndIF

Aadd(aSX3,{"DE5",;							 	 //Arquivo
				cOrdem,;							    //Ordem
				"DE5_VALIST",;					    //Campo
				"N",;									 //Tipo
				14,;									 //Tamanho
				2,;									 //Decimal
				"Val. ST Tran",;					 //Titulo
				"Val. ST Tran",;					 //Titulo SPA
				"T.Sys.Value",;					 //Titulo ENG
				"Valor ICMS ST transporte",;	 //Descricao
				"Relación ICMS transporte ST",;//Descricao SPA
				"Transport S.ICMS Value",;		 //Descricao ENG
				"@E 999,999,999.99",;			 //Picture
				"",;							 		 //Valid
				aPropCpos[4][2][1],;			//Usado
				"",;									//Relacao
				"",;									//F3
				1,;									//Nivel
				aPropCpos[4][2][2],;			//Reserv
				"",;									//Check
				"",;									//TRIGGER
				"S",;									//Propri
				"S",; 								//Browse,;
				"A",;									//VISUAL
				"R",;									//Context
				"",;									//Obrigat
				"",;									//VLDUSER
				"",;									//CBOX
				"",;									//CBOX SPA
				"",;									//CBOX ENG
				"",;									//PICTVAR
				"",;									//WHEN
				"",;									//INIBRW
				"",;									//SGX
				"",;									//FOLDER
				"N"})									//PYME


//////////////////////////////////////////////////////////////
// "DE5_NOTA FISCAL ELETRONICA"                             //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DE5_NFEID"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	 :=  cOrdemOld		//Guarda o Ultima ordem do DE5
EndIF

Aadd(aSX3,{"DE5",;									//Arquivo
				cOrdem,;									//Ordem
				"DE5_NFEID",;							//Campo
				"C",;										//Tipo
				44,;										//Tamanho
				0,;										//Decimal
				"Chave NF-e",;							//Titulo
				"Clave eFact",;						//Titulo SPA
				"NFe Key",;								//Titulo ENG
				"Chave da NFe SEFAZ",;				//Descricao
				"Clave de la eFact y SEFAZ",;		//Descricao SPA
				"SEFAZ NFe Key",;						//Descricao ENG
				"@!",;									//Picture
				"",; 										//Valid
				aPropCpos[4][2][1],;				//Usado
				"",;										//Relacao
				"",;										//F3
				1,;										//Nivel
				aPropCpos[4][2][2],;				//Reserv
				"",;										//Check
				"",;										//TRIGGER
				"S",;										//Propri
				"S",; 									//Browse,;
				"A",;										//VISUAL
				"R",;										//Context
				"",;										//Obrigat
				"",;										//VLDUSER
				"",;										//CBOX
				"",;										//CBOX SPA
				"",;										//CBOX ENG
				"",;										//PICTVAR
				"",;										//WHEN
				"",;										//INIBRW
				"",;										//SGX
				"",;										//FOLDER
				"N"})										//PYME
 

//////////////////////////////////////////////////////////////
// ULTIMO DO SF1                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("SF1"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SF1"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

//////////////////////////////////////////////////////////////
// "F1_CHVNFE"                                             //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(2))
If SX3->(MsSeek("F1_CHVNFE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld
EndIf

AADD(aSX3,{	"SF1",;						// Arquivo
				cOrdem,;						// Ordem
				"F1_CHVNFE",;				// Campo
				"C",;							// Tipo
				44,;							// Tamanho
				0,;							// Decimal
				"Chave Nfe",;				// Titulo
				"Chave Nfe",;				// Titulo SPA
				"Nfe Key",;				// Titulo ENG
				"Chave Nfe",;				// Descricao
				"Chave Nfe",;				// Descricao SPA
				"Chave Nfe",;				// Descricao ENG
				"@!",;						// Picture
				"",;							// Valid
				aPropCpos[4][2][1],;	// Usado
				"",;							// Relacao
				"",;							// F3
				1,;							// Nivel
				aPropCpos[4][2][2],;	// Reserv
				"",;							// Check
				"",;							// Trigger
				"S",;							// Propri
				"N",;							// Browse
				"",;							// Visual
				"",;							// Context
				"",;							// Obrigat
				"",;							// VldUser
				"",;							// Cbox
				"",;							// Cbox Spa
				"",;							// Cbox Eng
				"",;							// Pictvar
				"",;							// When
				"",;							// IniBrw
				"",;							// Sgw
				"",;        				// Folder
				""})    			    		// Pyme
     

//////////////////////////////////////////////////////////////
// ULTIMO DO SF2                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("SF2"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SF2"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

//////////////////////////////////////////////////////////////
// "F2_CHVNFE"                                             //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(2))
If SX3->(MsSeek("F2_CHVNFE"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld
EndIf

AADD(aSX3,{"SF2",;						// Arquivo
				cOrdem,;						// Ordem
				"F2_CHVNFE",;				// Campo
				"C",;							// Tipo
				44,;							// Tamanho
				0,;							// Decimal
				"Chave Nfe",;				// Titulo
				"Chave Nfe",;				// Titulo SPA
				"Chave Nfe",;				// Titulo ENG
				"Chave Nfe",;				// Descricao
				"Chave Nfe",;				// Descricao SPA
				"Chave Nfe",;				// Descricao ENG
				"@!",;						// Picture
				"",;							// Valid
				aPropCpos[4][2][1],;	// Usado
				"",;							// Relacao
				"",;							// F3
				1,;							// Nivel
				aPropCpos[4][2][2],;	// Reserv
				"",;							// Check
				"",;							// Trigger
				"S",;							// Propri
				"N",;							// Browse
				"",;							// Visual
				"",;							// Context
				"",;							// Obrigat
				"",;							// VldUser
				"",;							// Cbox
				"",;							// Cbox Spa
				"",;							// Cbox Eng
				"",;							// Pictvar
				"",;							// When
				"",;							// IniBrw
				"",;							// Sgw
				"",;        				// Folder
				""})    			    		// Pyme


//////////////////////////////////////////////////////////////
// "DV1_TIPNFC"                                             //
//////////////////////////////////////////////////////////////

If SX3->( MsSeek( "DV1_TIPNFC" ) )
	Aadd(aSX3,{"DV1",;						//Arquivo
					SX3->X3_ORDEM,;
					SX3->X3_CAMPO,;
					SX3->X3_TIPO,;
					SX3->X3_TAMANHO,;
					SX3->X3_DECIMAL,;
					SX3->X3_TITULO,;
					SX3->X3_TITSPA,;
					SX3->X3_TITENG,;
					SX3->X3_DESCRIC,;
					SX3->X3_DESCSPA,;
					SX3->X3_DESCENG,;
					SX3->X3_PICTURE,;
					'Pertence("01234")',;		//SX3->X3_VALID,;
					SX3->X3_USADO,;
					SX3->X3_RELACAO,;
					SX3->X3_F3,;
					SX3->X3_NIVEL,;
					SX3->X3_RESERV,;
					SX3->X3_CHECK,;
					SX3->X3_TRIGGER,;
					SX3->X3_PROPRI,;
					SX3->X3_BROWSE,;
					SX3->X3_VISUAL,;
					SX3->X3_CONTEXT,;
					SX3->X3_OBRIGAT,;
					SX3->X3_VLDUSER,;
					'0=Normal;1=Devolucao;2=SubContratacao;3=Docto Nao Fiscal;4=Redespacho',;				//SX3->X3_CBOX,;
					'0=Normal;1=Devolucion Parcial;2=Sub-contrataci¾n,3=No Fiscal;4=La redistrib',;		//SX3->X3_CBOXSPA,;
					'0=Regular;1=Partial Return;2=2=Sub-hiring;3=Not Fiscal;4=Redispatching',;			//SX3->X3_CBOXENG,;
					SX3->X3_PICTVAR,;
					SX3->X3_WHEN,;
					SX3->X3_INIBRW,;
					SX3->X3_GRPSXG,;
					SX3->X3_FOLDER,;
					SX3->X3_PYME})
EndIf

 
//////////////////////////////////////////////////////////////
// ULTIMO DO SF3                                            //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(1))
SX3->(MsSeek("SF3"+"Z",.T.))
SX3->(dbSkip(-1))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SF3"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

//////////////////////////////////////////////////////////////
// "F3_CODRSEF"                                             //
//////////////////////////////////////////////////////////////
SX3->(DbSetOrder(2))
If SX3->(MsSeek("F3_CODRSEF"))
	cOrdem  :=  (SX3->X3_ORDEM)
Else
	cOrdemOld  := Val(RetAsc(cOrdemOld,2,.F.)) + 1
	cOrdemOld  := RetAsc(Str(cOrdemOld),2,.T.)
	cOrdem  	  := cOrdemOld
EndIf
			
AADD(aSX3,{"SF3",;								// Arquivo
				cOrdem,;								// Ordem
				"F3_CODRSEF",;						// Campo
				"C",;									// Tipo
				3,;									// Tamanho
				0,;									// Decimal
				"Retorno SEFA",;					// Titulo
				"Retorno SEFA",;					// Titulo SPA
				"Return SEFA",;					// Titulo ENG
				"Codigo de retorno SEFAZ",;	// Descricao
				"Codigo de retorno SEFAZ",;	// Descricao SPA
				"Return code SEFAZ",;			// Descricao ENG
				"@!",;								// Picture
				"",;									// Valid
				aPropCpos[4][2][1],;			// Usado
				"",;									// Relacao
				"",;									// F3
				1,;									// Nivel
				aPropCpos[4][2][2],;			// Reserv
				"",;									// Check
				"",;									// Trigger
				"S",;									// Propri
				"N",;									// Browse
				"",;									// Visual
				"",;									// Context
				"",;									// Obrigat
				"",;									// VldUser
				"",;									// Cbox
				"",;									// Cbox Spa
				"",;									// Cbox Eng
				"",;									// Pictvar
				"",;									// When
				"",;									// IniBrw
				"",;									// Sgw
				"",;        						// Folder
				""})    			    				// Pyme


SX3->(DbSetOrder(1))
SX3->(MsSeek("DUE",.T.))
If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "SF3"
	cOrdemOld  := SX3->X3_ORDEM
EndIf

SX3->(DbSetOrder(2))
//////////////////////////////////////////////////////////////
// Codigo do Municipio do Solicitante - DUE_CODMUN          //
//////////////////////////////////////////////////////////////
If SX3->(MsSeek("DUE_CODMUN")) .And. SX3->X3_F3 <> "CC2SA1"
	RecLock('SX3',.F.)
	SX3->X3_F3    := "CC2SA1"
	SX3->X3_VALID := "ExistCpo('CC2',M->DUE_EST+M->DUE_CODMUN)"
	MsUnLock()
EndIf


//////////////////////////////////////////////////////////////////
// Codigo do Municipio do Endereco do Solicitante - DUL_CODMUN  //
//////////////////////////////////////////////////////////////////
If SX3->(MsSeek("DUL_CODMUN")) .And. SX3->X3_F3 <> "CC2SA1"
	RecLock('SX3',.F.)
	SX3->X3_F3 := "CC2SA1"
	SX3->X3_VALID := "ExistCpo('CC2',M->DUL_EST+M->DUL_CODMUN)"
	MsUnLock()
EndIf

Return(aSX3)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS140SX5 ³ Autor ³Andre Godoi            ³ Data ³04.Maio.10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SX5                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS140SX5()
Local aSX5      := {}
Local cEspecie  := 'CTE'

//-- Grava o Tipo do Documento na SX5.
dbSelectArea("SX5")
SX5->(DbSetOrder(1))

If !SX5->(MsSeek(xFilial("SX5")+"42"+cEspecie))
	Aadd(aSX5,{	"42",;
					cEspecie,;
					"CONHECIMENTO DE TRANSPORTE ELETRONICO",;
					"CONOCIMIENTO DE ELECTRONICA DE TRANSPORTE",;
					"KNOWLEDGE OF ELECTRONIC TRANSPORT"})
EndIf

Return(aSX5)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS140SXB ³ Autor ³Jefferson              ³ Data ³ 24.12.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao do SXB                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMS140SXB()
Local aSXB := {}    
                            

SXB->(dbSetOrder(1))
If !SXB->(MsSeek('DLC1'))
	
	Aadd(aSXB,{"DLC1",;			// Alias
	'1',;								// Tipo
	"01",;							// Sequencia
	"RE",;							// Coluna
	"Tipo",;							// Descricao
	"Tipo",;							// Descricao - Espanhol
	"Type",;							// Descricao - Ingles
	"DT2",;					     	// Conteudo
	"" } )			      		// WContem
	
	Aadd(aSXB,{"DLC1",;			// Alias
	'2',;								// Tipo
	"01",;							// Sequencia
	"01",;							// Coluna
	"Tipo",;							// Descricao
	"Tipo",;							// Descricao - Espanhol
	"Type",;			 				// Descricao - Ingles
	"TmsTipoCTE()",;		     	// Conteudo
	"" } )		      			// WContem
	
	Aadd(aSXB,{"DLC1",;			// Alias
	'5',;								// Tipo
	"01",;							// Sequencia
	"",;								// Coluna
	"",;								// Descricao
	"",;								// Descricao - Espanhol
	"",;								// Descricao - Ingles
	"VAR_IXB",;				     	// Conteudo
	"" } )		      			// WContem
	
EndIf

Return(aSXB)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSAtuHlp ³ Autor ³Adalberto SM			  ³ Data ³ 31.03.09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os dados para atualizacao dos Helps                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSAtuHlp()
Local aHelpPor :=	{}
Local aHelpSpa :=	{}
Local aHelpEng :=	{}
	
		     				 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustando os Helps de Campos                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ         
          

aHelpPor :=	{"ID de Rejeicao retornado pela SEFAZ."," Quando o estiver em branco,"," indica que o CTe foi Autorizado."}
aHelpSpa :=	{"ID de Rejeicao retornado por la SEFAZ.", " Cuando lo estuviera en blanco, indica "," que el CTe fue Autorizado."}
aHelpEng :=	{"Rejection of ID returned by the SEFAZ." ," Quando is blank, indicates that the ", "CTe has been authorized."}
PutHelp('PDT6_IDRCTE',aHelpPor,aHelpEng,aHelpSpa,.F.)
        
           
aHelpPor :=	{"Numero do Protocolo Gerado pela SEFAZ"}
aHelpSpa :=	{"Numero del Protocolo Generado por la SEFAZ"}
aHelpEng :=	{"Number Protocol Generated by SEFAZ"}
PutHelp('PDT6_PROCTE',aHelpPor,aHelpEng,aHelpSpa,.F.)
             
             
aHelpPor :=	{"Chave de acesso gerada para o Cte"}
aHelpSpa :=	{"Llave de acceso generada para el Cte"}
aHelpEng :=	{"Passkey generated for Cte"}
PutHelp('PDT6_CHVCTE',aHelpPor,aHelpEng,aHelpSpa,.F.)

aHelpPor :=	{"Situacao do Doc. no Processo CTe"}
aHelpSpa :=	{"Situacao del Doc. en el Proceso CTe"}
aHelpEng :=	{"Status of Doc. in CTe Process"}
PutHelp('PDT6_SITCTE',aHelpPor,aHelpEng,aHelpSpa,.F.)                       

aHelpPor :=	{"Base de calculo do ICMS da NF do cliente"}
aHelpSpa :=	{"Base de calculo del ICMS de la NF del cliente"}
aHelpEng :=	{"Basis of calculation of the ICMS NF Customer"}
PutHelp('PDTC_BASICM',aHelpPor,aHelpEng,aHelpSpa,.F.)
           

aHelpPor :=	{"Informar o Valor de ICMS da Nota ", "Fiscal do Cliente"}
aHelpSpa :=	{"Informar el Valor de ICMS de la ","Factura del Cliente."}
aHelpEng :=	{"Enter ICMS value of Customer's Invoice."}
PutHelp('PDTC_VALICM',aHelpPor,aHelpEng,aHelpSpa,.F.)
            

aHelpPor :=	{"Informar o Valor da Base de ", "Substituição Tributária da Nota Fiscal" ," do Cliente."}
aHelpSpa :=	{"Informar el Valor de la Base de", "Sustitucion Tributaria de la Factura ","del Cliente."}
aHelpEng :=	{"Enter Base value of Tax Replacement of", "Customer Invoice."}
PutHelp('PDTC_BASESU',aHelpPor,aHelpEng,aHelpSpa,.F.)


aHelpPor :=	{"Valor da substituicao tributaria"}
aHelpSpa :=	{"Valor de la substituicao tributaría"}
aHelpEng :=	{"Tax replacement value"}
PutHelp('PDTC_VALIST',aHelpPor,aHelpEng,aHelpSpa,.F.)


aHelpPor :=	{"Informar a chave da NFe SEFAZ"}
aHelpSpa :=	{"Informar la clave de la NFe SEFAZ "}
aHelpEng :=	{"Enter key of eTI and SEFAZ"}
PutHelp('PDTC_NFEID',aHelpPor,aHelpEng,aHelpSpa,.F.)


aHelpPor :=	{"Base de calculo do ICMS da NF do Cliente"}
aHelpSpa :=	{"Base de calculo del ICMS de la ", "NF del Cliente"}
aHelpEng :=	{"Calculation base of ICMS of Customer's TI"}
PutHelp('PDE5_BASEIC',aHelpPor,aHelpEng,aHelpSpa,.F.)


aHelpPor :=	{"Valor do ICMS da NF do cliente"}
aHelpSpa :=	{"Valor del ICMS de la NF del cliente"}
aHelpEng :=	{"ICMS value of customer's TI"}
PutHelp('PDE5_VALICM',aHelpPor,aHelpEng,aHelpSpa,.F.)


aHelpPor :=	{"Base da substituicao tributaria da NF ", "do cliente"}
aHelpSpa :=	{"Base de la sustitución tributaría de la", " NF del cliente"}
aHelpEng :=	{"Tax replacement base of customer's TI"}
PutHelp('PDE5_BASIST',aHelpPor,aHelpEng,aHelpSpa,.F.)


aHelpPor :=	{"Valor da substituicao tributaria da", " NF do cliente"}
aHelpSpa :=	{"Valor de la substituicao tributaría de la NF del cliente"}
aHelpEng :=	{"Amount of tax substitution of NF Customer"}
PutHelp('PDE5_VALIST',aHelpPor,aHelpEng,aHelpSpa,.F.)


aHelpPor :=	{"Código do CFOP da NF do cliente"}
aHelpSpa :=	{"Código del CFOP de la NF del cliente"}
aHelpEng :=	{"CFOP code of customer's TI"}
PutHelp('PDE5_CFOPNF',aHelpPor,aHelpEng,aHelpSpa,.F.)


aPHelpPor := {"Numero da chave de acesso", " da Nfe."}
aPHelpEng := {"Numero de la clave de acceso", " de la Nfe"}
aPHelpSpa := {"Number of access key of Nfe"}
PutHelp("PF2_CHVNFE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
	

aPHelpPor := {"Numero da chave de acesso", " da Nfe."}
aPHelpEng := {"Numero de la clave de acceso", " de la Nfe"}
aPHelpSpa := {"Number of access key of Nfe"}
PutHelp("PF1_CHVNFE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)
		                           

aPHelpPor := {"Codigo de retorno da NF-e", " SEFAZ"}
aPHelpEng := {"Codigo de retorno de la NF-e (Factura ", "electronica) SEFAZ"}
aPHelpSpa := {"Return code of Electronic Invoice SEFAZ"}
PutHelp("PF3_CODRSEF",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	

aPHelpPor := {"Tipo do Documento Anterior"}
aPHelpEng := {"Type Previous Document"}
aPHelpSpa := {"Tipo do Documento Anterior"}
PutHelp("PDTC_TIPANT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Série do Documento Anterior"}
aPHelpEng := {"Previous Document Series"}
aPHelpSpa := {"Serie do Documento Anterior"}
PutHelp("PDTC_SERDPC",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Data de Emissão do Documento Anterior"}
aPHelpEng := {"Issued Document Previous"}
aPHelpSpa := {"Expedido un documento anterior"}
PutHelp("PDTC_DPCEMI",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


aPHelpPor := {"Chave do CT-e Documento Anterior"}
aPHelpEng := {"CT-e key document Previous"}
aPHelpSpa := {"CT-e clave el documento anterior"}
PutHelp("PDTC_CTEANT",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)


Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMS11R104Des³Autor  ³Adalberto SM         ³ Data ³ 31.Mar.09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a Descricao do Update                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMS11R104Des()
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
AAdd( aRet, 'TMS11R104')
AAdd( aRet, 'CT-e: Conhecimento Eletronico')
AAdd( aRet, AliasInDic('DT6') .And. DT6->(FieldPos('DT6_PROCTE')) > 0)
AAdd( aRet, 'SCWSPL/00000021843/2010')
AAdd( aRet, 'AAAAA/00000000' )

Return( aRet )
