#include "rwmake.ch"
#include "KEXR770.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR770	³ Autor ³ Ronaldo               ³ Data ³ 04.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de controle diario de rolos.							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXR770(void)								                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico KODAK							                  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alteracao³ Fongaro 18/02/2003   					                  	  ³±±
±±³          ³ Foi retirada a sintaxe !PA1->PA1_FLGSTA $("FPDTO") do  	  ³±±
±±³          ³ filtro do relatorio, pois o envelope de 3os. qdo exporta-  ³±±
±±³          ³ do poderia ter outro status. Nao existia a necessidade     ³±±
±±³          ³ deste filtro.                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR770()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1      := OemToAnsi(STR0001)	//"Imprime o relatorio de controle diario de rolos"
Local cDesc2      := OemToAnsi(STR0002)	//"de papel"
Local cDesc3      := ""
Local aRegs       := {}

Private li			:= 80
Private M_PAG     := 1
Private cTamanho  := "M"
Private cString   := "PA1"
Private cTitulo   := OemToAnsi(STR0003)	//"CONTROLE DIARIO DE ROLOS DE PAPEL"
Private cPerg     := "KEX770"
Private Wnrel     := "KEXR770"
Private nLastKey  := 0
Private aReturn   := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 1, 2, 1, "",1 }	//"Zebrado" ### "Administracao"
Private dDataEnvel		//Data da ultima precificacao
Private aTotais	:=	{}

//Posicoes na Matriz
//Colunas:		Producao: 1-Qtd Parcial / 2-Qtd Total
//					Perdas  : 3-Qtd Parcial / 4-Qtd Total
//Linhas:		1-Servico /2-Data / 3-Rolo / 4-Filial / 5-Geral 
AADD(aTotais,{0,0,0,0})
AADD(aTotais,{0,0,0,0})
AADD(aTotais,{0,0,0,0})
AADD(aTotais,{0,0,0,0})
AADD(aTotais,{0,0,0,0})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Da Filial					³
//³ Ate a Filial				³
//³ Do Rolo						³
//³ Ate o Rolo					³
//³ Do Envelope				³
//³ Ate o Envelope			³
//³ Da Data						³
//³ Ate a Data					³
//³ Do Produto					³
//³ Ate o Produto				³
//³ Do Grupo					³
//³ Ate o Grupo				³
//³ Tipo do Relatorio		³
//³ Imprime				   	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

*   1    2            3                4     5   6  7 8  9  10   11        12    13 14    15    16 17 18 19 20 21 22 23 24 25  26
*ÚÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÂÄÄÂÄÂÄÂÄÄÄÂÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÄÄÄÄÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÂÄÄÄÄÄ¿
*³G    ³ O  ³ PERGUNT              ³V       ³T  ³T ³D³P³ G ³V ³V         ³ D    ³C ³V ³D       ³C ³V ³D ³C ³V ³D ³C ³V ³D ³C ³F    ³
*³ R   ³ R  ³                      ³ A      ³ I ³A ³E³R³ S ³A ³ A        ³  E   ³N ³A ³ E      ³N ³A ³E ³N ³A ³E ³N ³A ³E ³N ³3    ³
*³  U  ³ D  ³                      ³  R     ³  P³MA³C³E³ C ³ L³  R       ³   F  ³ T³ R³  F     ³ T³R ³F ³ T³R ³F ³ T³R ³F ³ T³     ³
*³   P ³ E  ³                      ³   I    ³  O³NH³ ³S³   ³ I³   0      ³    0 ³ 0³ 0³   0    ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³0 ³0 ³ 0³     ³
*³    O³ M  ³                      ³    AVL ³   ³ O³ ³E³   ³ D³    1     ³    1 ³ 1³ 2³    2   ³ 2³3 ³3 ³ 3³4 ³4 ³ 4³5 ³5 ³ 5³     ³

AADD(aRegs,{cPerg,"01",OemToAnsi(STR0006),OemToAnsi(STR0006),OemToAnsi(STR0006),"mv_ch1","C",02,0,0,"G","","mv_par01",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""})	//"Da Filial          ?"
AADD(aRegs,{cPerg,"02",OemToAnsi(STR0007),OemToAnsi(STR0007),OemToAnsi(STR0007),"mv_ch2","C",02,0,0,"G","(mv_par02>=mv_par01)","mv_par02",""         ,""         ,""      ,"ZZ"             ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""})	//"Ate a Filial       ?"
AADD(aRegs,{cPerg,"03",OemToAnsi(STR0008),OemToAnsi(STR0008),OemToAnsi(STR0008),"mv_ch3","C",10,0,0,"G","","mv_par03",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","K19",""})	//"Do Rolo            ?"
AADD(aRegs,{cPerg,"04",OemToAnsi(STR0009),OemToAnsi(STR0009),OemToAnsi(STR0009),"mv_ch4","C",10,0,0,"G","(mv_par04>=mv_par03)","mv_par04",""         ,""         ,""      ,"ZZZZZZZZZZ"     ,"",""         ,"","","","","","","","","","","","","","","","","","","K19",""})	//"Ate o Rolo         ?"
AADD(aRegs,{cPerg,"05",OemToAnsi(STR0010),OemToAnsi(STR0010),OemToAnsi(STR0010),"mv_ch5","C",10,0,0,"G","","mv_par05",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","K55",""})	//"Do Envelope        ?"
AADD(aRegs,{cPerg,"06",OemToAnsi(STR0011),OemToAnsi(STR0011),OemToAnsi(STR0011),"mv_ch6","C",10,0,0,"G","(mv_par06>=mv_par05)","mv_par06",""         ,""         ,""      ,"ZZZZZZZZZZ"     ,"",""         ,"","","","","","","","","","","","","","","","","","","K55",""})	//"Ate o Envelope     ?"
AADD(aRegs,{cPerg,"07",OemToAnsi(STR0012),OemToAnsi(STR0012),OemToAnsi(STR0012),"mv_ch7","D",08,0,0,"G","","mv_par07",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""})	//"Da Data "
AADD(aRegs,{cPerg,"08",OemToAnsi(STR0013),OemToAnsi(STR0013),OemToAnsi(STR0013),"mv_ch8","D",08,0,0,"G","(mv_par08>=mv_par07)","mv_par08",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""})	//"Ate a Data         ?"
AADD(aRegs,{cPerg,"09",OemToAnsi(STR0014),OemToAnsi(STR0014),OemToAnsi(STR0014),"mv_ch9","C",15,0,0,"G","","mv_par09",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","SB1",""})	//"Do Produto         ?"
AADD(aRegs,{cPerg,"10",OemToAnsi(STR0015),OemToAnsi(STR0015),OemToAnsi(STR0015),"mv_chA","C",15,0,0,"G","(mv_par10>=mv_par09)","mv_par10",""         ,""         ,""      ,"ZZZZZZZZZZ"     ,"",""         ,"","","","","","","","","","","","","","","","","","","SB1",""})	//"Ate o Produto      ?"
AADD(aRegs,{cPerg,"11",OemToAnsi(STR0016),OemToAnsi(STR0016),OemToAnsi(STR0016),"mv_chB","C",04,0,0,"G","","mv_par11",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","SBM",""})	//"Do Grupo           ?"
AADD(aRegs,{cPerg,"12",OemToAnsi(STR0017),OemToAnsi(STR0017),OemToAnsi(STR0017),"mv_chC","C",04,0,0,"G","(mv_par12>=mv_par11)","mv_par12",""         ,""         ,""      ,"ZZZZZZZZZZ"     ,"",""         ,"","","","","","","","","","","","","","","","","","","SBM",""})	//"Ate o Grupo        ?"
AADD(aRegs,{cPerg,"13",OemToAnsi(STR0018),OemToAnsi(STR0018),OemToAnsi(STR0018),"mv_chD","N",01,0,0,"C","","mv_par13",STR0031,STR0031,STR0031,"","",STR0032,STR0032,STR0032,"","","","","","","","","","","","","","","","","",""})	//"Tipo do Relatorio  ?"
AADD(aRegs,{cPerg,"14",OemToAnsi(STR0019),OemToAnsi(STR0019),OemToAnsi(STR0019),"mv_chE","N",01,0,0,"C","","mv_par14",STR0033,STR0033,STR0033,"","",STR0034,STR0034,STR0034,"","",STR0035,STR0035,STR0035,"","","","","","","","","","","","",""})	//"Imprime            ?"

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

RptStatus({|lEnd| LJK770Proc()},OemToAnsi(STR0020))		//"Selecionando registros....Aguarde"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LjK770Proc³ Autor ³ Ronaldo               ³ Data ³ 04.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Arquivo Temporario com os Dados a Serem Impressos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK770Proc()

Local nRegua:=	0
Local	nReg1	:=	0

Private aCampos :=	{}
Private cRespon := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera um arquivo temporario com os dados a Imprimir³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("PA1_FILIAL");	AADD(aCampos,{"TRB_FILIAL"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PD7_NUMERO");	AADD(aCampos,{"TRB_NUMERO"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_ENVELO");	AADD(aCampos,{"TRB_ENVELO"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_DTAINC");	AADD(aCampos,{"TRB_DATA"	,"D",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_PRODUT");	AADD(aCampos,{"TRB_PRODUT"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_QUANT");	AADD(aCampos,{"TRB_QUANT"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("B1_DESC");	   AADD(aCampos,{"TRB_DESC"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_MAQUIN");  AADD(aCampos,{"TRB_MAQUIN","C",aTam[1],aTam[2]})
aTam:=TamSX3("PA5_RESPON");  AADD(aCampos,{"TRB_RESPON","C",15,aTam[2]})
AADD(aCampos,{"TRB_TIPO"	,"C",1,0})	// "P" == Producao , "S" = Perdas

// Cria Arquivo
cNomeArq := CriaTrab(aCampos)
dbUseArea(.T.,,cNomeArq,"TRB",.F.,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Regua                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nReg1	:=	PA2->(RecCount())
nRegua:=	nReg1

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transfere os Dados para o Arquivo Temporario      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par14 <> 2	//se nao for somente perdas
	
	dbSelectArea("PA2")
	dbSetOrder(5)	// FILIAL+ROLO+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	SetRegua(nRegua)
	dbSeek(mv_par01,.T.) // Localiza Filial
	
	While PA2->(!Eof()) .AND. PA2->PA2_FILIAL <= mv_par02
		
		DbSelectArea("PA1")
		DbSetOrder(1)
		DbSeek(PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA)
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+PA2->PA2_PRODUT)
		
		IncRegua()
		
		// Executa filtro
		If	(PA2->PA2_ROLO   <	mv_par03 .OR. PA2->PA2_ROLO  	> 	mv_par04	.OR.;
			PA2->PA2_ENVELO  < 	mv_par05 .OR. PA2->PA2_ENVELO 	> 	mv_par06	.OR.;
			PA2->PA2_PRODUT  <  mv_par09 .OR. PA2->PA2_PRODUT   >  mv_par10 .OR.;
			SB1->B1_GRUPO    <  mv_par11 .OR. SB1->B1_GRUPO     >  mv_par12) .OR.;
			EMPTY(PA2->PA2_ROLO)

         // Esta linha foi comentada porque o envelope pode estar com diversos status e ser utilizado por um rolo.
         // by FONGARO 18/02/03
			//!PA1->PA1_FLGSTA $("FPDTO") .Or. Empty(PA2->PA2_ROLO)
			//                                                      
			
			
			// Ultimo .AND. trocado por .OR. para que a busca no PA5 somente seja feita para
			// envelopes PFDT. Sergio Morio, 26/09/01.
			//
			/*
			(PA1->PA1_FLGSTA 	<> "F" 		  .and. 	PA1->PA1_FLGSTA 	<> "P" 	.And. ;
			PA1->PA1_FLGSTA 	<> "D" .AND. PA1->PA1_FLGSTA 	<> "T")
			*/
			DbSelectArea("PA2")
			dbSkip()
			Loop
		Endif

		//	RETIRADA PORQUE A DATA DE PRECIFICACAO E DA PRODUCAO DA REUTILIZACAO ESTA
		// NO PA1 (PA1_DTPREC E PA1_DTPROD)	
		//	BuscaData(IIF(Alltrim(PA2->PA2_NOTA)=="REUTIL","U","P"))


		// A data de precificacao/producao e indicada pelos campos :
		// PA1_DTPREC e PA1_DTPROD		
		dDataEnvel := CTOD("  /  /  ")
		
		If PA2->PA2_NOTA == "REUTIL"
			dDataEnvel := PA1->PA1_DTPROD		
		Else
			dDataEnvel := PA1->PA1_DTPREC
		EndIf

		DbSelectArea("PA2")
		
		//Filtra data de precificacao/producao
		//
		If Empty(dDataEnvel)
			DbSkip()
			LOOP
		ElseIf DTOS(dDataEnvel) < DTOS(mv_par07) .OR. DTOS(dDataEnvel) > DTOS(mv_par08)
			DbSkip()
			LOOP
		EndIf
		
		// Busca responsavel da precificacao/reutilizacao pelo PA5
		cRespon	  := ""		
		DbSelectArea("PA5")
		DbSetOrder(1)
		DbSeek(PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA+DTOS(dDataEnvel))
		While !PA5->(Eof()) .And. PA5->PA5_FILIAL+PA5->PA5_ENVELO+PA5->PA5_CLIENT+PA5->PA5_LOJA == ;
				PA2->PA2_FILIAL+PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA .And. ;
				PA5->PA5_DATA == dDataEnvel
            
				If PA2->PA2_NOTA == "REUTIL"
					If PA5->PA5_STATUS == "D"
						cRespon := PA5->PA5_RESPON
					EndIf
				ELse
					If PA5->PA5_STATUS == "P"
						cRespon := PA5->PA5_RESPON
					EndIf					
				EndIf
								
				DbSelectArea("PA5")
				DbSkip()
		End

		DbSelectArea("PA2")				
		
		RecLock("TRB",.T.)
		TRB->TRB_FILIAL	:= PA2->PA2_FILIAL
		TRB->TRB_NUMERO	:= PA2->PA2_ROLO
		TRB->TRB_ENVELO	:= PA2->PA2_ENVELO
		TRB->TRB_DATA		:= dDataEnvel
		TRB->TRB_PRODUT	:= PA2->PA2_PRODUT
		TRB->TRB_DESC		:= SB1->B1_DESC
		TRB->TRB_QUANT		:= PA2->PA2_QUANT
		TRB->TRB_MAQUIN	:= PA1->PA1_MAQUIN
		TRB->TRB_RESPON	:= SubStr(cRespon,1,15)
		TRB->TRB_TIPO		:= "P"
		MsUnlock()
		
		dbSelectArea("PA2")
		dbSkip()
	End
	
EndIf

If mv_par14 <> 1		//Se nao for somente producao

	dbSelectArea("PA8")
	dbSetOrder(3)	// FILIAL+ROLO
	SetRegua(nRegua)
	dbSeek(mv_par01,.T.) // Localiza Filial
  
	While PA8->(!Eof()) .AND. PA8->PA8_FILIAL <= mv_par02

		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+PA8->PA8_PRODUT)
		
		IncRegua()
		
		// Executa filtro
		If (PA8->PA8_ROLO   <	mv_par03 .OR. PA8->PA8_ROLO  	> 	mv_par04	.OR.;
			PA8->PA8_ENVELO  < 	mv_par05 .OR. PA8->PA8_ENVELO 	> 	mv_par06	.OR.;
			PA8->PA8_PRODUT  <  mv_par09 .OR. PA8->PA8_PRODUT   >  mv_par10 .OR.;
			SB1->B1_GRUPO    <  mv_par11 .OR. SB1->B1_GRUPO     >  mv_par12 .OR.;
			PA8->PA8_DATA    <  mv_par07 .OR. PA8->PA8_DATA     >  mv_par08).OR.;
			Empty(PA8->PA8_ROLO)

			DbSelectArea("PA8")
			dbSkip()
			Loop
		Endif

		RecLock("TRB",.T.)
		TRB->TRB_FILIAL	:= PA8->PA8_FILIAL
		TRB->TRB_NUMERO	:= PA8->PA8_ROLO
		TRB->TRB_ENVELO	:= PA8->PA8_ENVELO
		TRB->TRB_DATA		:= PA8->PA8_DATA
		TRB->TRB_PRODUT	:= PA8->PA8_PRODUT
		TRB->TRB_DESC		:= SB1->B1_DESC
		TRB->TRB_QUANT		:= PA8->PA8_QTD
		TRB->TRB_MAQUIN	:= PA8->PA8_NUMMAQ
		TRB->TRB_RESPON	:= SubStr(PA8->PA8_OBS,1,15)
		TRB->TRB_TIPO		:= "S"
		MsUnlock()  

		dbSelectArea("PA8")
		dbSkip()
		
	End

EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| LJK770Imp()},OemToAnsi(STR0003))	//"CONTROLE DIARIO DE ROLOS DE PAPEL"

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK770IMP³ Autor ³ Almeida               ³ Data ³ 04.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Auditoria de Envelopes           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK770Imp()

//"FL  No. ROLO   ENVELOPE   MAQ.    RESPONSAVEL     DATA              SERVICO                 QUANTIDADE    TIPO"
//"XX XXXXXXXXXX XXXXXXXXXX XXXXXX XXXXXXXXXXXXXXX 99/99/99  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX    99,999,999"
//"0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//"          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         9         0         1
Local cArqIndex, cIndex, I
Local cChave
Local _nI

Private cnomeprog   := "KEXR770"
Private cCabec1		:= OemToAnsi(STR0021)	//"FL  No. ROLO   ENVELOPE   MAQ.    RESPONSAVEL     DATA              SERVICO                 QUANTIDADE    TIPO"
Private cCabec2     := ""
Private _cFilial,cNumero,dData,cProdut,cDesc
Private nOrdem 	:= 0
Private aResumo   := {}
Private cCodigo,cDescRolo
	
nOrdem            := aReturn[8]
li                := 80

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Indice de acordo com Ordem Escolhida       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndex:= "TRB_FILIAL+TRB_NUMERO+DTOS(TRB_DATA)+TRB_PRODUT+TRB_TIPO"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para TRB - Arquivo de Trabalho     ³
//³ que contem os dados a serem Impressos             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqIndex 	:= CriaTrab(nil,.f.)
DbSelectArea("TRB")
IndRegua("TRB",cArqIndex,cIndex,,,OemToAnsi(STR0022))	//"Aguarde... Gerando Arquivo para Impressao..."

dbSelectArea("TRB")
SetRegua(RecCount())
dbGoTop()

If	RecCount()	==	0
	MsgInfo(OemToAnsi(STR0023))	//	"Nao existem Dados para os Parametros Selecionados. Verifique."
	SET DEVICE TO SCREEN
	
	TRB->(DbCloseArea())	// Fecha Arquivo de Trabalho
	Ferase(cArqIndex+OrdBagExt())
	Ferase(cNomeArq+ ".DBF" )
	
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cFilial	:= TRB->TRB_FILIAL
cNumero	:= TRB->TRB_NUMERO
dData		:= TRB->TRB_DATA
cProdut	:= TRB->TRB_PRODUT
cDesc		:= TRB->TRB_DESC

While !Eof()
	
	IncRegua()
	nLastKey := Inkey()

	cChave := KxRetFil("PD7","TRB->TRB_FILIAL") + "+TRB->TRB_NUMERO"
	
	DbSelectArea("PD7")
	DbSetOrder(1)
	DbSeek(&cChave)
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1")+PD7->PD7_CODIGO)

	cCodigo := SB1->B1_COD
	cDescRolo := SB1->B1_DESC	
	
	DbSelectArea("TRB")
		
	IF lEnd
		// CANCELADO PELO OPERADOR
		@PROW()+1,001 PSAY OemToAnsi(STR0024)		//"Operacao Cancelada pelo Operador"
		Exit
	EndIf
	
	If li >= 58
		If 	M_pag <> 1
			Roda(0,"",cTamanho)
		Endif
		cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Detalha Relatorio Analitico                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//"FL  No. ROLO   ENVELOPE   MAQ.    RESPONSAVEL     DATA              SERVICO                 QUANTIDADE    TIPO"
	//"XX XXXXXXXXXX XXXXXXXXXX XXXXXX XXXXXXXXXXXXXXX 99/99/99  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXX    99,999,999  PRODUCAO"
	//"0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
	//"          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         9         0         1

	If mv_par13 == 1 		//Analitico
		
		@ li,000 pSay TRB->TRB_FILIAL
		@ li,003 pSay PadL(Alltrim(TRB->TRB_NUMERO),10) 
		@ li,014 pSay TRB->TRB_ENVELO
		@ li,025 pSay TRB->TRB_MAQUIN
		@ li,032 pSay TRB->TRB_RESPON
		@ li,048 pSay TRB->TRB_DATA
		@ li,058 pSay TRB->TRB_DESC
		@ li,092 pSay TRB->TRB_QUANT PICTURE "@E 99,999,999"
		@ li,104 pSay IIF(TRB->TRB_TIPO=="P",STR0036,STR0037)		//"PRODUCAO" ### "PERDAS"
		li++
	
	EndIf
	
	//Totaliza variaveis
	//Posicoes na Matriz
	//Colunas:		Producao: 1-Qtd Parcial / 2-Qtd Total
	//					Perdas  : 3-Qtd Parcial / 4-Qtd Total
	//Linhas:		1-Servico /2-Data / 3-Rolo / 4-Filial / 5-Geral 
	If TRB->TRB_TIPO == "P"
		For _nI := 1 to 5
			aTotais[_nI,1]	:=	aTotais[_nI,1]	+ 	TRB->TRB_QUANT        
			aTotais[_nI,2]	:=	aTotais[_nI,2]	+ 	TRB->TRB_QUANT        
		Next _nI
	Else
		For _nI := 1 to 5
			aTotais[_nI,3]	:=	aTotais[_nI,3]	+ 	TRB->TRB_QUANT        
			aTotais[_nI,4]	:=	aTotais[_nI,4]	+ 	TRB->TRB_QUANT        
		Next _nI
	EndIf
	
	dbSkip()
	
	// Verifica Quebras
	If _cFilial <> TRB->TRB_FILIAL .Or. TRB->(EOF())
		SubTot("PRODUT")
		SubTot("DATA")
		SubTot("NUMERO")
		SubTot("FILIAL")
	ElseIf cNumero <> TRB->TRB_NUMERO
		SubTot("PRODUT")
		SubTot("DATA")
		SubTot("NUMERO")
	ElseIf dData <> TRB->TRB_DATA
		SubTot("PRODUT")
		SubTot("DATA")
	ElseIf cProdut <> TRB->TRB_PRODUT
		SubTot("PRODUT")
	EndIf
	
End

If li >= 58
	Roda(0,"",cTamanho)
	cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Geral                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SubTot("GERAL")

Roda(0,"",cTamanho)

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
±±³Fun‡…o	 ³ SubTotal ³ Autor ³ Almeida               ³ Data ³ 04.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Sub-Total                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Subtot(cParam)

Local _nV

If cParam == "GERAL"
	
	li++
	@ li,000 pSay STR0030	//"Total geral "
	
	If mv_par14 <> 2
		@ li,092 pSay aTotais[5,2] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0036		//"PRODUCAO"
		li++
		If li >= 58
			If 	M_pag <> 1
				Roda(0,"",cTamanho)
			Endif
			cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
		End
	EndIf
	
	If mv_par14 <> 1
		@ li,092 pSay aTotais[5,4] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0037		//"PERDAS"
		li++
		If li >= 58
			If 	M_pag <> 1
				Roda(0,"",cTamanho)
			Endif
			cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
		End
		
	EndIf
	
	@ li,092 pSay aTotais[5,1]+aTotais[5,3] PICTURE "@E 99,999,999"
	@ li,104 pSay STR0038		//"TOTAL"
	
ElseIf	cParam $ "FILIAL"
	
	@ li,000 pSay STR0025+_cFilial		//"Total da filial "
	
	If mv_par14 <> 2
		@ li,092 pSay aTotais[4,1] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0036		//"PRODUCAO"
		li++
		If li >= 58
			If 	M_pag <> 1
				Roda(0,"",cTamanho)
			Endif
			cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
		End
	EndIf
	
	If mv_par14 <> 1
		@ li,092 pSay aTotais[4,3] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0037		//"PERDAS"
		li++
	EndIf
	
	@ li,092 pSay aTotais[4,1]+aTotais[4,3] PICTURE "@E 99,999,999"
	@ li,104 pSay STR0038	//"TOTAL"
	
	li++
	li++
	
	If li >= 58
		If 	M_pag <> 1
			Roda(0,"",cTamanho)
		Endif
		cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	End
	
	_cFilial  := TRB->TRB_FILIAL
	
	aTotais[4,1] := 0
	aTotais[4,3] := 0
	
ElseIF	cParam $ "NUMERO"
	
	@ li,000 pSay STR0026+cNumero+STR0027+Alltrim(cCodigo)+" - "+cDescRolo	//"Total do rolo No. " ### " Cod.: "
	
	If mv_par14 <> 2
		@ li,092 pSay aTotais[3,1] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0036		//"PRODUCAO"
		li++
		If li >= 58
			If 	M_pag <> 1
				Roda(0,"",cTamanho)
			Endif
			cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
		End
	EndIf
	
	If mv_par14 <> 1
		@ li,092 pSay aTotais[3,3] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0037		//"PERDAS"
		li++
	EndIf
	
	@ li,092 pSay aTotais[3,1]+aTotais[3,3] PICTURE "@E 99,999,999"
	@ li,104 pSay STR0038	//"TOTAL"
	
	li++
	li++
	
	If li >= 58
		If 	M_pag <> 1
			Roda(0,"",cTamanho)
		Endif
		cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	End
	
	cNumero := TRB->TRB_NUMERO
	
	aTotais[3,1] := 0
	aTotais[3,3] := 0
	
ElseIf cParam == "DATA"
	
	@ li,000 pSay STR0028+DTOC(dData)		//"Total do dia "
	
	If mv_par14 <> 2
		@ li,092 pSay aTotais[2,1] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0036		//"PRODUCAO"
		li++
		If li >= 58
			If 	M_pag <> 1
				Roda(0,"",cTamanho)
			Endif
			cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
		End
	EndIf
	
	If mv_par14 <> 1
		@ li,092 pSay aTotais[2,3] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0037		//"PERDAS"
		li++
	EndIf
	
	@ li,092 pSay aTotais[2,1]+aTotais[2,3] PICTURE "@E 99,999,999"
	@ li,104 pSay STR0038 		//"TOTAL"
	
	li++
	li++
	
	If li >= 58
		If 	M_pag <> 1
			Roda(0,"",cTamanho)
		Endif
		cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	End
	
	dData := TRB->TRB_DATA
	
	aTotais[2,1] := 0
	aTotais[2,3] := 0
	
ElseIf cParam == "PRODUT"
	
	li++
	@ li,000 pSay STR0029+cDesc	//"Total do servico "
	
	If mv_par14 <> 2
		@ li,092 pSay aTotais[1,1] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0036		//"PRODUCAO"
		li++
		If li >= 58
			If 	M_pag <> 1
				Roda(0,"",cTamanho)
			Endif
			cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
		End
	EndIf
	
	If mv_par14 <> 1
		@ li,092 pSay aTotais[1,3] PICTURE "@E 99,999,999"
		@ li,104 pSay STR0037		//"PERDAS"
		li++
	EndIf
	
	@ li,092 pSay aTotais[1,1]+aTotais[1,3] PICTURE "@E 99,999,999"
	@ li,104 pSay STR0038		//"TOTAL"
	
	li++
	li++
	
	If li >= 58
		If 	M_pag <> 1
			Roda(0,"",cTamanho)
		Endif
		cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
	End
	
	cProdut := TRB->TRB_PRODUT
	cDesc   := TRB->TRB_DESC
	
	aTotais[1,1] := 0
	aTotais[1,3] := 0
	
Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³BuscaData ³ Autor ³ Ronaldo               ³ Data ³ 05.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para buscar a data de precificacao/producao.	     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BuscaData(cTipo)
/*
Local nRegAnt

dDataEnvel := CTOD("  /  /  ")
cRespon	  := ""

// Posiciona na data de precificacao que sera considerada com data de producao
//
If cTipo == "P"

	DbSelectArea("PA5")
	DbSetOrder(1)
	If DbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		While !PA5->(Eof()) .And. PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
			PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .And. !BOF()
			If PA5->PA5_STATUS == "P"
				dDataEnvel := PA5->PA5_DATA
				cRespon    := PA5->PA5_RESPON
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
							cRespon    := PA5->PA5_RESPON
						Endif
						DbSkip(-1)
						If PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
							PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .and. ;
							(PA5->PA5_STATUS = "O" .Or. PA5->PA5_STATUS = "F" .Or. PA5->PA5_STATUS = "N")
							DbSkip(-1)
							If PA5->PA5_STATUS == "P"
								dDataEnvel := PA5->PA5_DATA
								cRespon    := PA5->PA5_RESPON
							Endif
						Else
							If PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
								PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .and. PA5->PA5_STATUS = "P"
								dDataEnvel := PA5->PA5_DATA
								cRespon    := PA5->PA5_RESPON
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
	
Else

	DbSelectArea("PA5")
	DbSetOrder(1)
	If DbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		While !PA5->(Eof()) .And. PA5->PA5_FILIAL == PA1->PA1_FILIAL .And. PA5->PA5_ENVELO == PA1->PA1_ENVELO .And. ;
			PA5->PA5_CLIENT == PA1->PA1_CODCLI .And. PA5->PA5_LOJA == PA1->PA1_LOJA .And. !BOF()
			If PA5->PA5_STATUS == "D"
				dDataEnvel := PA5->PA5_DATA
				cRespon    := PA5->PA5_RESPON
			EndIf	
			DbSelectArea("PA5")
			PA5->(DbSkip())
		End
	EndIf
		
EndIf
*/
Return