#include "rwmake.ch"    
#include "KEXR680.ch"    
/*/           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR680	³ Autor ³ Ronaldo               ³ Data ³ 17.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio estatistico de tipos e marcas de filmes          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXR680(void)								                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico KODAK							                  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR680()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := OemToAnsi(STR0012)		//"Imprime o relatorio estatistico de tipos e marcas "		
Local cDesc2      := OemToAnsi(STR0013)		//"de filmes."	
Local cDesc3      := "" 
Local aRegs       := {}  

Private li			:= 80
Private M_PAG     := 1
Private cTamanho  := "P"
Private cString   := "PA1"
Private cTitulo   := OemToAnsi(STR0014)			//"Relatorio Estatistico de tipos e marcas de filmes"	
Private cPerg     := "KEX680"
Private Wnrel     := "KEXR680"
Private nLastKey  := 0
Private aReturn   := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 1, 2, 1, "",1 }
Private dDataEnvel		//Data da ultima precificacao
Private aTotais	:=	{}

//Posicoes na Matriz
//Colunas:		1-Qtd por Marca/ 2-Qtd Produzida por Marca / 3-Qtd para total geral / 4-Qtd Prod. para total geral
AADD(aTotais,{0,0,0,0})	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Da Filial					³
//³ Ate a Filial				³
//³ Do Envelope				³
//³ Ate o Envelope			³
//³ Do Cliente					³
//³ Ate o Cliente				³
//³ Da Data						³
//³ Ate a Data					³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

           *   1    2            3                4     5   6  7 8  9  10   11        12    13 14    15    16 17 18 19 20 21 22 23 24 25  26
           *ÚÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÂÄÄÂÄÂÄÂÄÄÄÂÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÄÄÄ¿
           *³G    ³ O  ³ PERGUNT              ³V       ³T  ³T ³D³P³ G ³V ³V         ³ D    ³C ³V ³D       ³C ³V ³D ³C ³V ³D ³C ³V ³D ³C ³F    ³
           *³ R   ³ R  ³                      ³ A      ³ I ³A ³E³R³ S ³A ³ A        ³  E   ³N ³A ³ E      ³N ³A ³E ³N ³A ³E ³N ³A ³E ³N ³3    ³
           *³  U  ³ D  ³                      ³  R     ³  P³MA³C³E³ C ³ L³  R       ³   F  ³ T³ R³  F     ³ T³R ³F ³ T³R ³F ³ T³R ³F ³ T³     ³
           *³   P ³ E  ³                      ³   I    ³  O³NH³ ³S³   ³ I³   0      ³    0 ³ 0³ 0³   0    ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³     ³
           *³    O³ M  ³                      ³    AVL ³   ³ O³ ³E³   ³ D³    1     ³    1 ³ 1³ 2³    2   ³ 2³3 ³3 ³ 3³4 ³4 ³ 4³5 ³5 ³ 5³     ³

AADD(aRegs,{cPerg,"01",OemToAnsi(STR0015),OemToAnsi(STR0015),OemToAnsi(STR0015),"mv_ch1","C",02,0,0,"G","","mv_par01",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // Da Filial
AADD(aRegs,{cPerg,"02",OemToAnsi(STR0016),OemToAnsi(STR0016),OemToAnsi(STR0016),"mv_ch2","C",02,0,0,"G","","mv_par02",""         ,""         ,""      ,"ZZ"             ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // Ate a Filial
AADD(aRegs,{cPerg,"03",OemToAnsi(STR0008),OemToAnsi(STR0008),OemToAnsi(STR0008),"mv_ch3","C",10,0,0,"G","","mv_par03",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","K55",""}) // Do Envelope
AADD(aRegs,{cPerg,"04",OemToAnsi(STR0009),OemToAnsi(STR0009),OemToAnsi(STR0009),"mv_ch4","C",10,0,0,"G","","mv_par04",""         ,""         ,""      ,"ZZZZZZZZZZ"     ,"",""         ,"","","","","","","","","","","","","","","","","","","K55",""}) // Ate o Envelope
AADD(aRegs,{cPerg,"05",OemToAnsi(STR0017),OemToAnsi(STR0017),OemToAnsi(STR0017),"mv_ch5","C",06,0,0,"G","","mv_par05",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","CLI",""}) // Do Cliente
AADD(aRegs,{cPerg,"06",OemToAnsi(STR0018),OemToAnsi(STR0018),OemToAnsi(STR0018),"mv_ch6","C",06,0,0,"G","","mv_par06",""         ,""         ,""      ,"ZZZZZZ"         ,"",""         ,"","","","","","","","","","","","","","","","","","","CLI",""}) // Ate o Cliente
AADD(aRegs,{cPerg,"07",OemToAnsi(STR0010),OemToAnsi(STR0010),OemToAnsi(STR0010),"mv_ch7","D",08,0,0,"G","","mv_par07",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // Da Data
AADD(aRegs,{cPerg,"08",OemToAnsi(STR0011),OemToAnsi(STR0011),OemToAnsi(STR0011),"mv_ch8","D",08,0,0,"G","","mv_par08",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // Ate a Data

ValidPerg(aRegs,cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Wnrel := SetPrint(cString,Wnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,,,cTamanho,,)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| LJK680Proc()},OemToAnsi(STR0019)) 

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LjK680Proc³ Autor ³ Ronaldo               ³ Data ³ 17.10.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Arquivo Temporario com os Dados a Serem Impressos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK680Proc() 

Local nRegua:=	0
Local	nReg1	:=	0
Local	cChavPesq
Local dDatPrec
Local nRegAnt
Local _nX
Local lKit := .F.
Local cMarca, cTipo, nProduzido

Private aCampos :=	{}
Private aFilme := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera um arquivo temporario com os dados a Imprimir³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("PA1_FILIAL");	AADD(aCampos,{"TRB_FILIAL"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_DTAINC");	AADD(aCampos,{"TRB_DTAINC"	,"D",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_CODCLI");	AADD(aCampos,{"TRB_CODCLI"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_LOJA");		AADD(aCampos,{"TRB_LOJA"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_ENVELO");	AADD(aCampos,{"TRB_ENVELO"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_FLGSTA");	AADD(aCampos,{"TRB_FLGSTA"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_MARCA");	AADD(aCampos,{"TRB_MARCA"	,"C",15,aTam[2]})
aTam:=TamSX3("PA2_TIPO");	   AADD(aCampos,{"TRB_TIPO"	,"C",20,aTam[2]})
aTam:=TamSX3("PA2_QUANT");	AADD(aCampos,{"TRB_QUANT"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_VRUNIT");	AADD(aCampos,{"TRB_VRUNIT"	,"N",aTam[1],aTam[2]})

// Cria Arquivo
cNomeArq := CriaTrab(aCampos)
dbUseArea(.T.,,cNomeArq,"TRB",.F.,.F.) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Regua                                    ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nReg1	:=	PA1->(RecCount())
nRegua:=	nReg1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transfere os Dados para o Arquivo Temporario      ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("PA1")
dbSetOrder(1)	// FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
SetRegua(nRegua)
dbSeek(mv_par01,.T.) // Localiza Filial

While PA1->(!Eof()) .AND. PA1_FILIAL <= mv_par02
	
	IncRegua()
	
	// Imprime somente Envelopes	Precificados e Faturados, Produzidos e entregues
	If	(PA1->PA1_CODCLI 	< 	mv_par05 	.OR. 	PA1->PA1_CODCLI 	> 	mv_par06	.OR.;
		PA1->PA1_ENVELO 	< 	mv_par03 	.OR.	PA1->PA1_ENVELO 	> 	mv_par04	).OR.;
		!PA1->PA1_FLGSTA $("FPDTO")
		//
		// Ultimo .AND. trocado por .OR. para que a busca no PA5 somente seja feita para
		// envelopes PFDT. Sergio Morio, 26/09/01.
		//
		/*
		(PA1->PA1_FLGSTA 	<> "F" 		  .and. 	PA1->PA1_FLGSTA 	<> "P" 	.And. ;
		PA1->PA1_FLGSTA 	<> "D" .AND. PA1->PA1_FLGSTA 	<> "T")
		*/
		dbSkip()
		Loop
	Endif
	
	dDataEnvel := CTOD("  /  /  ")
	dDatPrec   := CTOD("  /  /  ")
	
	// Posiciona na data de precificacao que sera considerada com data de producao
	//
	DbSelectArea("PA5")
	DbSetOrder(1)
	If DbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		While !PA5->(Eof()) .And. PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
			PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .And. !BOF()
			If PA5->PA5_STATUS == "P"
				dDataEnvel := PA5->PA5_DATA
				dDatPrec   := PA5->PA5_DATA
				// Verifica se o orcamento foi cancelado, e utiliza a data da precificacao anterior
				nRegAnt := Recno()
				DbSkip(-1)
				If PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
					PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .and. ;
					(PA5->PA5_STATUS = "O"  .Or. PA5->PA5_STATUS = "F" .Or. PA5->PA5_STATUS = "N")
					DbSkip(-1)
					While PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
						PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .And. !EOF() .And. !BOF()
						If PA5->PA5_STATUS == "P"
							dDataEnvel := PA5->PA5_DATA
							dDatPrec   := PA5->PA5_DATA
						Endif
						DbSkip(-1)
						If PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
							PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .and. ;
							(PA5->PA5_STATUS = "O" .Or. PA5->PA5_STATUS = "F" .Or. PA5->PA5_STATUS = "N")
							DbSkip(-1)
							If PA5->PA5_STATUS == "P"
								dDataEnvel := PA5->PA5_DATA
								dDatPrec   := PA5->PA5_DATA
							Endif
						Else
							If PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
								PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .and. PA5->PA5_STATUS = "P"
								dDataEnvel := PA5->PA5_DATA
								dDatPrec   := PA5->PA5_DATA
							EndIf
							Exit
						Endif
						DbSkip(-1)
					End
				Endif
				DbGoTo(nRegAnt)
			EndIf
			DbSelectArea("PA5")
			PA5->(DbSkip())
		End
	EndIf
	
	DbSelectArea("PA1")
	
	//Filtra data de precificacao/producao
	//
	If Empty(dDataEnvel)
		DbSkip()
		LOOP
	ElseIf DTOS(dDataEnvel) < DTOS(mv_par07) .OR. DTOS(dDataEnvel) > DTOS(mv_par08)
		DbSkip()
		LOOP
	EndIf
	
	dbSelectArea("PA2")
	dbSetOrder(1)	// FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE+ITEM
	dbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
	
	nProduzido := 0
	
	While !PA2->(Eof()) .AND. PA2->PA2_FILIAL = PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO = PA1->PA1_ENVELO .AND.;
		PA2->PA2_CLIENT = PA1->PA1_CODCLI .AND. PA2->PA2_LOJA   = PA1->PA1_LOJA
		
		//Se o item for de reutilizacao desconsidera
		If Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL"
			DbSelectArea("PA2")
			dbSkip()
			LOOP
		EndIf
		
		dbSelectArea("SB1")
		dbSetOrder(1)
		cChavPesq	:=	KxRetFil("SB1","PA2->PA2_FILIAL")
		dbSeek(&(cChavPesq)+PA2->PA2_PRODUT)
		
		// Filtra por tipo de produto
		IF	!SB1->B1_PROD == "P"    //Nao entra B1_PROD == "P"
			
			lKit := .F.
			DbSelectArea("PB5")
			DbSetOrder(1)
			IF DbSeek(xFilial("PB5")+PA2->PA2_PRODUT)
				lKit := .T.
			EndIf
			
			//Verifica como adicionar o tipo e marca do filme no arquivo temporario
			If (SB1->B1_PROD <> "R" .Or. lKit) .And. (!Empty(PA2->PA2_MARCA) .Or. !Empty(PA2->PA2_TIPO))
				AADD(aFilme,{PA2->PA2_MARCA,PA2->PA2_TIPO,1,PA2->PA2_QUANT})
			ElseIf SB1->B1_PROD <> "R" .And. Empty(PA2->PA2_MARCA) .And. Empty(PA2->PA2_TIPO)
				If Len(aFilme) > 0
					aFilme[Len(aFilme),4] := PA2->PA2_QUANT
				Else
					nProduzido := PA2->PA2_QUANT
				EndIf
			ElseIf SB1->B1_PROD == "R" .And. (!Empty(PA2->PA2_MARCA) .Or. !Empty(PA2->PA2_TIPO))
				AADD(aFilme,{PA2->PA2_MARCA,PA2->PA2_TIPO,PA2->PA2_QUANT,nProduzido})
				nProduzido := 0
			Endif
			
		Endif

		dbSelectArea("PA2")
		dbSkip()
	End
	
	If Len(aFilme) > 0
		For _nX := 1 to Len(aFilme)
			
			DbSelectArea("PD5")
			DbSetOrder(1)
			If DbSeek(xFilial("PD5")+aFilme[_nX,2])
				cTipo  := PD5->PD5_DESCRI
			Else
				cTipo := STR0020		//"TIPO NAO INFORMADO"
			EndIf
			
			DbSelectArea("PD6")
			DbSetOrder(1)
			If DbSeek(xFilial("PD6")+aFilme[_nX,1])
				cMarca  := PD6->PD6_DESCRI
			Else
				cMarca := STR0021		//"MARCA NAO INFORMADA"
			EndIf
			
			// Grava o Arquivo
			Reclock("TRB",.T.)
			TRB->TRB_FILIAL 	:= PA1->PA1_FILIAL
			TRB->TRB_DTAINC 	:= dDataEnvel			//DATA DA ULTIMA PRECIFICACAO
			TRB->TRB_CODCLI 	:= PA1->PA1_CODCLI
			TRB->TRB_LOJA 		:= PA1->PA1_LOJA
			TRB->TRB_ENVELO 	:= PA1->PA1_ENVELO
			TRB->TRB_FLGSTA 	:= PA1->PA1_FLGSTA
			TRB->TRB_MARCA 	:= SubStr(cMarca,1,15)
			TRB->TRB_TIPO  	:= SubStr(cTipo,1,20)
//			TRB->TRB_QUANT  	:= IIF(cMarca==STR0021,0,aFilme[_nX,3])
			TRB->TRB_QUANT  	:= aFilme[_nX,3]
			TRB->TRB_VRUNIT 	:= aFilme[_nX,4]
			MsUnlock()
		Next _nX
		aFilme := {}
	Endif
	
	dbSelectArea("PA1")
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| LJK680Imp()},OemToAnsi(STR0002))

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK680IMP³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Auditoria de Envelopes           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK680Imp() 

//"     MARCA            TIPO                 QTDE.      PRODUZIDO    MEDIA"
//"XXXXXXXXXXXXXXX  XXXXXXXXXXXXXXXXXXXX   99,999,999   999,999,999   99,99"
//"0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//"          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         9         0         1
Local cCabec2     := OemToAnsi(STR0003)		//"     MARCA            TIPO                QTDE.   PRODUZIDO   MEDIA"	
Local cCabec1     := PADC("Periodo de : " + DTOC(MV_PAR07) + " ate " + DTOC(MV_PAR08),80)

Local cnomeprog   := "KEXR680"
Local cArqIndex, cIndex, I
Local lImp        := .F.
Local _lPrimeira  := .T.
Private cMarca, cTipo
Private nOrdem 	:= 0
Private aResumo   := {}
Private nTipQuan  := 0, nTipProd := 0


nOrdem            := aReturn[8]
li                := 80

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Indice de acordo com Ordem Escolhida       ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndex:= "TRB_MARCA+TRB_TIPO"  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para TRB - Arquivo de Trabalho     ³          		 
//³ que contem os dados a serem Impressos             ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqIndex 	:= CriaTrab(nil,.f.)
DbSelectArea("TRB")
IndRegua("TRB",cArqIndex,cIndex,,,OemToAnsi(STR0001)) // "Aguarde... Gerando Arquivo para Impressao..."
SetRegua(RecCount())

dbGoTop()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMarca   := TRB->TRB_MARCA
cTipo		:= TRB->TRB_TIPO

While !Eof() 

	IncRegua()
   nLastKey := Inkey()
      
   IF lEnd
	   // CANCELADO PELO OPERADOR
	   @PROW()+1,001 PSAY OemToAnsi(STR0007)// "Operacao Cancelada pelo Operador"
	   Exit
	EndIf 
	  
   If li >= 58
	   cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	End

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Detalha Relatorio Analitico                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //Este relatorio ira acumular os totais por Tipo de Filme
	
	nTipQuan := nTipQuan + TRB->TRB_QUANT
	nTipProd := nTipProd + TRB->TRB_VRUNIT
   
   dbSkip()
   
	// Verifica Quebras
	If	cMarca <> TRB->TRB_MARCA .or. TRB->(Eof())
		SubTot("TIPO")			
		SubTot("MARCA")		
   ElseIf cTipo <> TRB->TRB_TIPO .Or. TRB->(EOF())
		SubTot("TIPO")
   Endif

   lImp := .T.
   
End
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Geral                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lImp 
	li	:= li + 1
   If li >= 58
	   cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	End	
	Imptot()
Endif	

dbSelectArea("TRB")
dbCloseArea()
Ferase(cNomeArq + ".DBF" )
Ferase(cArqIndex+ OrdBagExt( ))

Set Device To Screen
Set Filter To

If aReturn[5] == 1
	Set Printer TO
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SubTotal ³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Sub-Total                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alterac  ³ Fabio - 17/04/2001                                         ³±±
±±³          ³ Mudanca no cabecalho para suportar Numero de Nota Fiscal   ³±±
±±³          ³ de 8 Caracteres (Chile)                                    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Subtot(cParam)

Local	cTipoQuebra	:=	cParam
Local _nV, nScan

IF	cTipoQuebra $ "TIPO"

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumula valores do Relatorio                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For _nV := 1 to Len(aTotais)
		aTotais[_nV,1] 	:=	aTotais[_nV,1]	 +	nTipQuan  //Qtde para quebra    
		aTotais[_nV,2] 	:=	aTotais[_nV,2] +	nTipProd	 //Produzido para quebra
		aTotais[_nV,3]	   :=	aTotais[_nV,3]	 +	nTipQuan	 //Qtde para Total Geral
		aTotais[_nV,4] 	:=	aTotais[_nV,4] +	nTipProd	 //Produzido para Total Geral
	Next _nV

	li++
	@ li,000 pSay cMarca
	@ li,017 pSay cTipo
	@ li,040 pSay	nTipQuan	PICTURE "@E 99,999,999"
	@ li,053 pSay nTipProd 	PICTURE "@E 999,999,999"
	@ li,067 pSay Round(nTipProd/nTipQuan,2)   PICTURE "@E 99.99"

   nScan := 0
	nScan := Ascan(aResumo, { |x| x[1] = cTipo } )
   If nScan > 0
		aResumo[nScan,2] := aResumo[nScan,2] + nTipQuan
		aResumo[nScan,3] := aResumo[nScan,3] + nTipProd
   Else 
   	AADD(aResumo,{cTipo,nTipQuan,nTipProd})
   EndIf

	cTipo    := TRB->TRB_TIPO
	nTipQuan := 0
	nTipProd := 0
	
ElseIF	cTipoQuebra $ "MARCA"

	li++
	@ li,000 pSay  OemToAnsi(STR0006)		//"Total"
	@ li,pCol()+2 pSay  cMarca
	@ li,040 pSay aTotais[1,1]		PICTURE "@E 99,999,999"
	@ li,053 pSay aTotais[1,2] 		PICTURE "@E 999,999,999"
	@ li,067 pSay Round(aTotais[1,2]/aTotais[1,1],2)   PICTURE "@E 99.99"

	aTotais[1,1]	:=	0
	aTotais[1,2]	:=	0

	cMarca := TRB->TRB_MARCA
	
   li++
   
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ ImpTot   ³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Total Geral                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alterac  ³ Fabio - 17/04/2001                                         ³±±
±±³          ³ Mudanca no cabecalho para suportar Numero de Nota Fiscal   ³±±
±±³          ³ de 8 Caracteres (Chile)                                    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Imptot()

Local _nY

@ li,000 pSay OemToAnsi(STR0007)		//"Total Geral"
@ li,040 pSay aTotais[1,3]		PICTURE "@E 99,999,999"
@ li,053 pSay aTotais[1,4] 		PICTURE "@E 999,999,999"
@ li,067 pSay Round(aTotais[1,4]/aTotais[1,3],2)   PICTURE "@E 99.99"

li++
@ li,000 pSay Replicate("*", 80) 
li++
@ li,000 pSay PADC("Resumo Geral",80)
li++
@ li,000 pSay Replicate("*", 80) 
li++
For _nY := 1 to Len(aResumo)
   If li >= 58
	   cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	End	
	@ li,017 pSay aResumo[_nY,1] 
	@ li,040 pSay aResumo[_nY,2]  PICTURE "@E 99,999,999"
	@ li,053 pSay aResumo[_nY,3]  PICTURE "@E 999,999,999"
	@ li,067 pSay Round(aResumo[_nY,3]/aResumo[_nY,2],2)  PICTURE "@E 99.99"
	li++	
Next _nY
li++
If li >= 58
   cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
End	
@ li,017 pSay "Total" 
@ li,040 pSay aTotais[1,3]		PICTURE "@E 99,999,999"
@ li,053 pSay aTotais[1,4] 		PICTURE "@E 999,999,999"
@ li,067 pSay Round(aTotais[1,4]/aTotais[1,3],2)   PICTURE "@E 99.99"
li++
@ li,000 pSay Replicate("*", 80) 

Return