#include "rwmake.ch"    
#include "KEXR460.ch"    

/*/           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ KEXR460	³ Autor ³ ALMEIDA               ³ Data ³ 28.09.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Diario de Producao                           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ KEXR460(void)								              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Especifico KODAK							                  ³±±
±±³    		 ³             									              ³±±
±±³Alteracao ³ Kelly Christine Lopes - 03/10/2000			              ³±±
±±³    		 ³ Termino da Elaboracao do Relatorio.                        ³±±
±±³    		 ³             									              ³±±
±±³Alteracao ³ Kelly Christine Lopes - 04/12/2000	                      ³±±
±±³    		 ³ Somente serao impressos os Envelopes Precificados e Fatura-³±±
±±³    		 ³ dos.        									              ³±±
±±³    		 ³             									              ³±±
±±³Alteracao ³ Marcelo L. Hruschka - 23/08/2001  	                      ³±±
±±³    		 ³ Acerto para impressao da data correta da precificacao, pois³±±
±±³    		 ³ quando o orcamento e' cancelado, e gerado um novo historico³±±
±±³    		 ³ com data atual e com status precificacao.	              ³±±
±±³    		 ³                                                            ³±±
±±³Alteracao ³ Marcelo L. Hruschka - 25/03/2002  	                      ³±±
±±³    		 ³ Incluido nova ordem para impressao "Cliente + Envelope"    ³±±
±±³    		 ³                                                            ³±±
±±³Alteracao ³ Marcelo L. Hruschka - 25/03/2002  	                      ³±±
±±³    		 ³ Inclusao da impressao de todos envelopes, desde que tenham ³±±
±±³    		 ³ sido produzidos (precificados).                            ³±±
±±³    		 ³                                                            ³±±
±±³Alteracao ³Danilo Calil - 04/05/2006									  ³±±
±±³			 ³Incluido os parametros de pergunta MV_PAR17 e MV_PAR18, para³±±
±±³			 ³o usuario informar o intervalo de Minilabs desejado.		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR460()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 

Local cDesc1      := OemToAnsi(STR0012)		// "Imprime Diario de Producao considerando os parametros"
Local cDesc2      := OemToAnsi(STR0013)		// "solicitados."                                                   
Local cDesc3      := "" 					// Descricao
Local cQuery      := "" 					// Query
Local aRegs       := {}  					// Registros
Local aHelpPor	  := {}						// Help Portugues
Local aHelpIng    := {}						// Help Ingles
Local aHelpEsp    := {}						// Help Espanhol

Private aOrd,cNomCli
Private li			:= 80
Private M_PAG     := 1
Private cTamanho  := "G"
Private cString   := "PA1"
Private cTitulo   := OemToAnsi(STR0014)	// "Diario de Producao" 
Private cPerg     := "KEX460"
Private Wnrel     := "KEXR460"
Private nLastKey  := 0
Private aReturn   := {OemToAnsi(STR0004), 1,OemToAnsi(STR0005), 1, 2, 1, "",1 }
Private dDataEnvel,dDtEnv		//Data da ultima precificacao
Private aTotais	:=	{}
Private lEnd	 := .F.

// Inicializa Matriz
AADD(aTotais,{0,0,0,0,0,0,0,0})	
AADD(aTotais,{0,0,0,0,0,0,0,0})	
AADD(aTotais,{0,0,0,0,0,0,0,0})	
AADD(aTotais,{0,0,0,0,0,0,0,0})	

//Posicoes na Matriz
//Colunas:		Producao: 1-Qtd Parcial / 2-Qtd Total / 3-Valor Parcial / 4-Valor Total
//					Perdas  : 5-Qtd Parcial / 6-Qtd Total / 7-Valor Parcial / 8-Valor Total
//Linhas:		1-Data / 2-Filial / 3-Quebra(Ou Grupo, ou Produto, ou Cliente / 4-Total Geral

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
AADD(aRegs,{cPerg,"05",OemToAnsi(STR0041),OemToAnsi(STR0041),OemToAnsi(STR0041),"mv_ch5","C",04,0,0,"G","","mv_par05",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","SBM",""}) // Do Grupo Produto
AADD(aRegs,{cPerg,"06",OemToAnsi(STR0042),OemToAnsi(STR0042),OemToAnsi(STR0042),"mv_ch6","C",04,0,0,"G","","mv_par06",""         ,""         ,""      ,"ZZZZ"           ,"",""         ,"","","","","","","","","","","","","","","","","","","SBM",""}) // Ate Grupo Produto
AADD(aRegs,{cPerg,"07",OemToAnsi(STR0017),OemToAnsi(STR0017),OemToAnsi(STR0017),"mv_ch7","C",15,0,0,"G","","mv_par07",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","SB1",""}) // Do Produto
AADD(aRegs,{cPerg,"08",OemToAnsi(STR0018),OemToAnsi(STR0018),OemToAnsi(STR0018),"mv_ch8","C",15,0,0,"G","","mv_par08",""         ,""         ,""      ,"ZZZZZZZZZZZZZZ" ,"",""         ,"","","","","","","","","","","","","","","","","","","SB1",""}) // Ate o Produto
AADD(aRegs,{cPerg,"09",OemToAnsi(STR0019),OemToAnsi(STR0019),OemToAnsi(STR0019),"mv_ch9","C",06,0,0,"G","","mv_par09",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","CLI",""}) // Do Cliente
AADD(aRegs,{cPerg,"10",OemToAnsi(STR0020),OemToAnsi(STR0020),OemToAnsi(STR0020),"mv_chA","C",06,0,0,"G","","mv_par10",""         ,""         ,""      ,"ZZZZZZ"         ,"",""         ,"","","","","","","","","","","","","","","","","","","CLI",""}) // Ate o Cliente
AADD(aRegs,{cPerg,"11",OemToAnsi(STR0010),OemToAnsi(STR0010),OemToAnsi(STR0010),"mv_chB","D",08,0,0,"G","","mv_par11",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // Da Data
AADD(aRegs,{cPerg,"12",OemToAnsi(STR0011),OemToAnsi(STR0011),OemToAnsi(STR0011),"mv_chC","D",08,0,0,"G","","mv_par12",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // Ate a Data
AADD(aRegs,{cPerg,"13",OemToAnsi(STR0021),OemToAnsi(STR0021),OemToAnsi(STR0021),"mv_chD","N",01,0,0,"C","","mv_par13",OemtoAnsi(STR0023),OemtoAnsi(STR0023),OemtoAnsi(STR0023),""               ,"",OemtoAnsi(STR0022),OemtoAnsi(STR0022),OemtoAnsi(STR0022),"","","","","","","","","","","","","","","","","",""}) // Tipo
AADD(aRegs,{cPerg,"14",OemToAnsi(STR0043),OemToAnsi(STR0043),OemToAnsi(STR0043),"mv_chE","N",01,0,0,"C","","mv_par14",OemtoAnsi(STR0044),OemtoAnsi(STR0044),OemtoAnsi(STR0044),""               ,"",OemtoAnsi(STR0045),OemtoAnsi(STR0045),OemtoAnsi(STR0045),"","",OemtoAnsi(STR0046),OemtoAnsi(STR0046),OemtoAnsi(STR0046),"","","","","","","","","","","","",""}) // Imprime
AADD(aRegs,{cPerg,"15",OemToAnsi(STR0050),OemToAnsi(STR0050),OemToAnsi(STR0050),"mv_chF","D",08,0,0,"G","","mv_par15",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Producao de"
AADD(aRegs,{cPerg,"16",OemToAnsi(STR0051),OemToAnsi(STR0051),OemToAnsi(STR0051),"mv_chG","D",08,0,0,"G","","mv_par16",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Producao ate"

Aadd(aHelpPor,"Máquina inicial")
Aadd(aHelpEsp,"Maquina inicial")
Aadd(aHelpIng,"initial Machine")	

PutSx1(	cPerg,"17","De Máquina","De Maquina","From Machine","mv_chH","C",02,0,0,"G","","PB7","","","mv_par17",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp,"")

aHelpPor := {}						
aHelpIng := {}						
aHelpEsp := {}						

Aadd(aHelpPor,"Máquina final")
Aadd(aHelpEsp,"Maquina final")
Aadd(aHelpIng,"final Machine")	

PutSx1(	cPerg,"18","Até Máquina","A Maquina","To Machine","mv_chI","C",02,0,0,"G","","PB7","","","mv_par18",;
		"","","","","","","","","","","","","","","","",aHelpPor,aHelpIng,aHelpEsp,"")

ValidPerg(aRegs,cPerg)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
            
aOrd	:= {OemToAnsi(STR0024),OemToAnsi(STR0025),OemToAnsi(STR0026),OemToAnsi(STR0053)} // Grupo de Produtos / Produto / Cliente / Envelope
Wnrel := SetPrint(cString,Wnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,cTamanho,,)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

RptStatus({|lEnd| LJK460Proc()},OemToAnsi(STR0027)) 

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³LjK460Proc³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria Arquivo Temporario com os Dados a Serem Impressos     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            				  ³±±
±±³    		 ³          					            				  ³±±
±±³Alteracao ³ Kelly Christine Lopes - 03/10/2000						  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK460Proc() 

Local nRegua:=	0
Local	nReg1	:=	0
Local	nReg2	:=	0       
Local	cChavPesq
Local lProduz
Local dDatPrec
Local dDatProd
Local nRegAnt
Private aCampos:=	{}
Private cNomArq

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera um arquivo temporario com os dados a Imprimir³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("PA1_FILIAL");	AADD(aCampos,{"TRB_FILIAL"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_DTAINC");	AADD(aCampos,{"TRB_DTAINC"	,"D",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_CODCLI");	AADD(aCampos,{"TRB_CODCLI"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_LOJA");		AADD(aCampos,{"TRB_LOJA"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_NOMCLI");	AADD(aCampos,{"TRB_NOMCLI"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_ENVELO");	AADD(aCampos,{"TRB_ENVELO"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PC6_DESCRI");	AADD(aCampos,{"TRB_FLGSTA"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA1_SINAL");	    AADD(aCampos,{"TRB_SINAL"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_PRODUT");	AADD(aCampos,{"TRB_PRODUT"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_QUANT");	    AADD(aCampos,{"TRB_QUANT"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_VRUNIT");	AADD(aCampos,{"TRB_VRUNIT"	,"N",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_NOTA");		AADD(aCampos,{"TRB_NOTA"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("PA2_SERIE");	    AADD(aCampos,{"TRB_SERIE"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("B1_GRUPO");		AADD(aCampos,{"TRB_GRUPO"	,"C",aTam[1],aTam[2]})
aTam:=TamSX3("B1_DESC");		AADD(aCampos,{"TRB_DESC"	,"C",aTam[1],aTam[2]})
								AADD(aCampos,{"TRB_TIPO"	,"C",8,0})	// "P" = Perdas
aTam:=TamSX3("PA1_MAQUIN");	AADD(aCampos,{"TRB_MAQUIN" ,"C",aTam[1],aTam[2]})

// Cria Arquivo
cNomeArq := CriaTrab(aCampos)
dbUseArea(.T.,,cNomeArq,"TRB",.F.,.F.) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza Regua                                    ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nReg1	:=	PA1->(RecCount())
nReg2	:=	PA8->(RecCount())
nRegua:=	nReg1+nReg2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Transfere os Dados para o Arquivo Temporario      ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IF	mv_par14	<>	2	// Imprime Somente Perdas? = Nao
	
	dbSelectArea("PA1")
	dbSetOrder(1)	// FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE
	SetRegua(nRegua)
	dbSeek(mv_par01,.T.) // Localiza Filial
	
	While PA1->(!Eof()) .AND. PA1_FILIAL <= mv_par02
		
		IncRegua()
      // Marcelo L. Hruschka em 01/08/2002
      // Separados os if's para melhor compreensao, e colocado para impressao de todos envelopes
      // Desde que o mesmo tenha sido precificado
      
		If	PA1->PA1_CODCLI < mv_par09 .OR. PA1->PA1_CODCLI > mv_par10
		   PA1->(DbSkip())
		   Loop
		Endif   
		
		If PA1->PA1_DTAINC < mv_par11 .OR. PA1->PA1_DTAINC > mv_par12	
		   PA1->(DbSkip())
		   Loop
		Endif   
		
		If PA1->PA1_ENVELO < mv_par03 .OR. PA1->PA1_ENVELO > mv_par04	
		   PA1->(DbSkip())
		   Loop
		Endif   
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica por Minilab³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	PA1->PA1_MAQUIN < mv_par17 .OR. PA1->PA1_MAQUIN > mv_par18
		   	PA1->(DbSkip())
		   	Loop
		Endif   
		
		dDataEnvel := CTOD("  /  /  ")
		dDatPrec   := CTOD("  /  /  ")
		dDatProd   := CTOD("  /  /  ")
		lProduz    := .F.

		//Verifica data de precificacao		
		If !Empty(PA1->PA1_DTPREC)		
			dDataEnvel := PA1->PA1_DTPREC
			dDatPrec   := PA1->PA1_DTPREC
		EndIf
		//Verifica data de producao da reutilizacao		
		If !Empty(PA1->PA1_DTPROD) .And. !(PA1->PA1_DTPROD < mv_par15 .Or. PA1->PA1_DTPROD > mv_par16)		
			dDatProd   := PA1->PA1_DTPROD
			lProduz    := .T.
		Endif

		DbSelectArea("PA1")				
		//Filtra os registros pela data de precificacao / producao
		If Empty(dDatPrec) .And. Empty(dDatProd)
			DbSkip()
			LOOP
		ElseIf (DTOS(dDatPrec)   < DTOS(mv_par15) .OR. DTOS(dDatPrec)   > DTOS(mv_par16)) .And. ;
				 (DTOS(dDatProd)   < DTOS(mv_par15) .OR. DTOS(dDatProd)   > DTOS(mv_par16))		
			DbSkip()
			LOOP
		EndIf		

		dbSelectArea("PA2")
		dbSetOrder(1)	// FILIAL+ENVELOPE+COD.CLIENTE+LOJ.CLIENTE+ITEM
		dbSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
		
		While !PA2->(Eof()) .AND. PA2->PA2_FILIAL = PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO = PA1->PA1_ENVELO .AND.;
			PA2->PA2_CLIENT = PA1->PA1_CODCLI .AND. PA2->PA2_LOJA   = PA1->PA1_LOJA
			
			//Se nao for a mesma data de producao e o item for de reutilizacao desconsidera
			If !lProduz .And. Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL" .And. (dDatProd < mv_par15 .Or. dDatProd > mv_par16)
				DbSelectArea("PA2")
				dbSkip()
				LOOP
			EndIf
			
			//VALIDAR SE O ENVELOPE FOI PRODUZIDO PELA REUTILIZACAO E DEIXAR SOMENTE O ULTIMO ITEM	NO RELATORIO
			If lProduz .And. (dDatPrec < mv_par15 .Or. dDatPrec > mv_par16)
				//pesquiso ate o ultimo item
				While !PA2->(Eof()) .AND. PA2->PA2_FILIAL = PA1->PA1_FILIAL .AND. PA2->PA2_ENVELO = PA1->PA1_ENVELO .AND.;
					PA2->PA2_CLIENT = PA1->PA1_CODCLI .AND. PA2->PA2_LOJA   = PA1->PA1_LOJA
					DbSelectArea("PA2")
					DbSkip()
				End
				//volto a posicao para o ultimo item do Envelope
				DbSelectArea("PA2")
				DbSkip(-1)
			EndIf
			
			// Filtra por produto
			IF PA2->PA2_PRODUT >= mv_par07 .and. PA2->PA2_PRODUT <= mv_par08
				
				dbSelectArea("SB1")
				dbSetOrder(1)
				cChavPesq	:=	KxRetFil("SB1","PA2->PA2_FILIAL")
				dbSeek(&(cChavPesq)+PA2->PA2_PRODUT)
				
				// Filtra por Grupo
				IF	SB1->B1_GRUPO >= mv_par05 .AND. SB1->B1_GRUPO <= mv_par06 .AND.;
					SB1->B1_PROD <> "P" // Somente sao considerados os Servicos
					
					If lProduz .And. Upper(Alltrim(PA2->PA2_NOTA)) == "REUTIL"
						dDtEnv := dDatProd
					Else
						dDtEnv := dDatPrec
					EndIf
					
					// Grava o Arquivo
					Reclock("TRB",.T.)
					TRB->TRB_FILIAL 	:= PA1->PA1_FILIAL
					TRB->TRB_DTAINC 	:= dDtEnv		//dDataEnvel			//PA1->PA1_DTAINC - ALTERADO PARA GRAVAR A DATA DA ULTIMA PRECIFICACAO
					TRB->TRB_CODCLI 	:= PA1->PA1_CODCLI
					TRB->TRB_LOJA 		:= PA1->PA1_LOJA
					TRB->TRB_NOMCLI 	:= PA1->PA1_NOMCLI
					TRB->TRB_ENVELO 	:= PA1->PA1_ENVELO
					TRB->TRB_FLGSTA 	:= Status(PA1->PA1_FLGSTA)
					TRB->TRB_SINAL  	:= PA1->PA1_SINAL
					TRB->TRB_PRODUT 	:= PA2->PA2_PRODUT
					TRB->TRB_QUANT  	:= PA2->PA2_QUANT
					TRB->TRB_VRUNIT 	:= PA2->PA2_VRUNIT
					TRB->TRB_NOTA   	:= PA2->PA2_NOTA
					TRB->TRB_SERIE  	:= PA2->PA2_SERIE
					TRB->TRB_TIPO   	:= "PRODUCAO"
					TRB->TRB_GRUPO  	:= SB1->B1_GRUPO
					TRB->TRB_DESC	 	:= SB1->B1_DESC
					TRB->TRB_MAQUIN     := PA1->PA1_MAQUIN					
					MsUnlock()
				Endif
			Endif
			dbSelectArea("PA2")
			dbSkip()
		End
		dbSelectArea("PA1")
		dbSkip()
	End
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Houve Perdas nos Produtos             ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF	mv_par14	<>	1	// Imprime Somente Producao? = Nao
	dbSelectArea("PA8")
	dbSetOrder(1)	// FILIAL+DATA+PRODUTO
	SetRegua(nRegua)

	dbSeek(mv_par01,.T.) // Localiza Filial

	While PA8->(!Eof()) .AND. PA8_FILIAL <= mv_par02 
      
		IncRegua()
	
		//	Filtra Data, Produto, Envelope e Cliente
		If	PA8->PA8_DATA 		< 	mv_par15	.OR.	PA8->PA8_DATA 		> 	mv_par16		.OR.	;
			PA8->PA8_PRODUT 	< 	mv_par07	.OR.	PA8->PA8_PRODUT 	> 	mv_par08		.OR.	;
			PA8->PA8_ENVELO	<	mv_par03	.OR.	PA8->PA8_ENVELO	>	mv_par04		.OR.	;
			PA8->PA8_CODCLI	<	mv_par09	.OR.	PA8->PA8_CODCLI	>	mv_par10	
			dbSkip()
			Loop
		Endif
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica por Minilab no cadastro de perdas³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	PA8->PA8_NUMMAQ < mv_par17 .OR. PA8->PA8_NUMMAQ > mv_par18
		   	PA8->(DbSkip())
		   	Loop
		Endif   

	   dbSelectArea("SB1")
	   dbSetOrder(1)
	   cChavPesq	:=	KxRetFil("SB1","PA8->PA8_FILIAL")
		dbSeek(&(cChavPesq)+PA8->PA8_PRODUT)
		
	   // Filtra por Grupo 
	   IF	SB1->B1_GRUPO >= mv_par05 .AND. SB1->B1_GRUPO <= mv_par06

			// Fornece o Preco de Custo
		   dbSelectArea("SB2")
		   dbSetOrder(1)
   	   cChavPesq	:=	KxRetFil("SB2","PA8->PA8_FILIAL")
			dbSeek(&(cChavPesq)+PA8->PA8_PRODUT)

		   // Verifica nome do Cliente
		   dbSelectArea("SA1")
		   dbSetOrder(1)
   	   cChavPesq	:=	KxRetFil("SA1","PA8->PA8_FILIAL")
			dbSeek(&(cChavPesq)+PA8->PA8_CODCLI+PA8->PA8_LOJA)

			// Verifica Status do Envelope, caso o Envelope tenha sido informado nas Perdas
			If	!Empty(PA8->PA8_ENVELO)	
				dbSelectArea("PA1")
				dbSetOrder(1)
				dbSeek(PA8->PA8_FILIAL+PA8->PA8_ENVELO+PA8->PA8_CODCLI+PA8->PA8_LOJA)
			Endif   

		   // Grava o Arquivo
		   Reclock("TRB",.T.)
	      TRB->TRB_FILIAL 	:= PA8->PA8_FILIAL 
		  	TRB->TRB_DTAINC 	:= PA8->PA8_DATA 
		   TRB->TRB_CODCLI 	:= PA8->PA8_CODCLI
		   TRB->TRB_LOJA 		:= PA8->PA8_LOJA
		   TRB->TRB_NOMCLI 	:= SA1->A1_NOME
		   TRB->TRB_ENVELO 	:= PA8->PA8_ENVELO
		   TRB->TRB_FLGSTA 	:= IIf(!Empty(PA8->PA8_ENVELO),Status(PA1->PA1_FLGSTA)," ")
		   TRB->TRB_PRODUT 	:= PA8->PA8_PRODUT
		   TRB->TRB_QUANT  	:= PA8->PA8_QTD 
		   TRB->TRB_VRUNIT 	:= SB2->B2_CM1 // Preco de Custo do Produto
		   TRB->TRB_TIPO   	:= "PERDAS  "	
		   TRB->TRB_GRUPO  	:= SB1->B1_GRUPO
			TRB->TRB_DESC	 	:= SB1->B1_DESC	
		   MsUnlock()
   	Endif
	   dbSelectArea("PA8")
	   dbSkip()
	End
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|lEnd| LJK460Imp()},OemToAnsi(STR0028))

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK460IMP³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do Relatorio de Auditoria de Envelopes           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alterac  ³ Fabio - 17/04/2001                                         ³±±
±±³          ³ Mudanca no cabecalho para suportar Numero de Nota Fiscal   ³±±
±±³          ³ de 8 Caracteres (Chile)                                    ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK460Imp() 


//"           Data        Produto                                    Grupo  Cliente                                   Quantidade  Valor Unitario  Envelope   Sit  Fil  Nota     Serie     Valor Total"
//"                                                                                                                   Quantidade  Valor Unitario                                          Valor Total"
//"           xx/xx/xxxx  x2345678901234x x23456789012345678901234x  xxxx   xxxxxx xx  x23456789012345678901234x  123.123.123.12  123.123.123.12  1234567890 x    xx   xxxxxxxx xxx    123.123.123.12
//"
//"0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//"          1         2         3         4         5         6         7         8         9         0         1         2         3         4         5         6         7         9         0         1

Local cCabec1     := OemToAnsi(IIF(cPaisLoc=="SAL",STR0056,STR0029))
Local cCabec2     := Replicate(" ", 80) 
Local cCabec3     := OemToAnsi(STR0040)
Local cnomeprog   := "KEXR460"
Local cArqIndex, cIndex, I
Local _lImp := .F.

Private aCampos	:={}
Private cGrpAtu, cCliAtu, cProdAtu
Private nOrdem 	:= 0

nOrdem            := aReturn[8]
li                := 80

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Indice de acordo com Ordem Escolhida       ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR13 == 1
	IF nOrdem == 1
		cIndex:= "DTOS(TRB_DTAINC)+TRB_FILIAL+TRB_GRUPO+TRB_PRODUT"  
		ctitulo+= OemToAnsi(STR0030) + " - " + STR0023  // " - Por Grupo de Produtos"
	Elseif nOrdem == 2
		cIndex:= "DTOS(TRB_DTAINC)+TRB_FILIAL+TRB_PRODUT"  
		ctitulo+= OemToAnsi(STR0031) + " - " + STR0023     	// " - Por Produtos"
	Elseif nOrdem == 3
		cIndex:= "DTOS(TRB_DTAINC)+TRB_FILIAL+TRB_CODCLI+TRB_LOJA+TRB_PRODUT"  
		ctitulo+= OemToAnsi(STR0032) + " - " + STR0023    	// " - Por Clientes"
	ElseIf nOrdem == 4
		cIndex:= "DTOS(TRB_DTAINC)+TRB_FILIAL+TRB_CODCLI+TRB_LOJA+TRB_ENVELO+TRB_PRODUT"  
		ctitulo+= OemToAnsi(STR0052) + " - " + STR0023    	// " - Por Envelopes"
	Endif
Else
	IF nOrdem == 1
		cIndex:= "DTOS(TRB_DTAINC)+TRB_FILIAL+TRB_GRUPO+TRB_PRODUT"  
		ctitulo+= OemToAnsi(STR0030) + " - " + STR0022   	// " - Por Grupo de Produtos"
	Elseif nOrdem == 2
		cIndex:= "DTOS(TRB_DTAINC)+TRB_FILIAL+TRB_PRODUT"  
		ctitulo+= OemToAnsi(STR0031) + " - " + STR0022     	// " - Por Produtos"
	Elseif nOrdem == 3
		cIndex:= "DTOS(TRB_DTAINC)+TRB_FILIAL+TRB_CODCLI+TRB_LOJA+TRB_PRODUT"  
		ctitulo+= OemToAnsi(STR0032) + " - " + STR0022    	// " - Por Clientes"
	ElseIf nOrdem == 4
		cIndex:= "DTOS(TRB_DTAINC)+TRB_FILIAL+TRB_CODCLI+TRB_LOJA+TRB_ENVELO+TRB_PRODUT"  
		ctitulo+= OemToAnsi(STR0052) + " - " + STR0022    	// " - Por Envelopes"
	Endif
EndIf
                 
If nOrdem == 4
   cCabec1     := OemToAnsi(STR0054)
   cCabec2     := Replicate(" ", 80) 
   cCabec3     := OemToAnsi(STR0055)
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta IndRegua para TRB - Arquivo de Trabalho     ³          		 
//³ que contem os dados a serem Impressos             ³          		 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqIndex 	:= CriaTrab(nil,.f.)
DbSelectArea("TRB")
IndRegua("TRB",cArqIndex,cIndex,,,OemToAnsi(STR0033)) // "Aguarde... Gerando Arquivo para Impressao..."
SetRegua(RecCount())

dbGoTop()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a impressao do relatorio.				  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lFlag:=.f.

dDataAtu	:=	TRB->TRB_DTAINC
cFilAtu	:=	TRB->TRB_FILIAL
cGrpAtu	:=	TRB->TRB_GRUPO
cProdAtu	:=	TRB->TRB_PRODUT
cCliAtu	:=	TRB->TRB_CODCLI+TRB->TRB_LOJA
cNomCli	:=	TRB->TRB_NOMCLI
cEnvAtu := TRB->TRB_ENVELO

While !Eof() 

	IncRegua()
   nLastKey := Inkey()
      
   IF lEnd
	   // CANCELADO PELO OPERADOR
	   @PROW()+1,001 PSAY OemToAnsi(STR0007)// "Operacao Cancelada pelo Operador"
	   Exit
	EndIf 
	  
   If li >= 58
   	If	mv_par13 = 1 // Analitico
		   cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho)
		Else // Sintetico
		   cabec(cTitulo,cCabec3,cCabec2,cNomeprog,cTamanho)
		Endif
	End

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Detalha Relatorio Analitico                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If mv_par13 == 1      // 1-Analitico, 2-Sintetico                                             
      li := li + 1
  	   Detalha(li)      
   Endif

   _lImp := .T.
                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Acumula valores do Relatorio                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	IF TRB->TRB_TIPO $ "PRODUCAO"	
		For I:= 1 To 4 
			aTotais[I,1]	:=	aTotais[I,1]	+ 	TRB->TRB_QUANT        
			aTotais[I,2]	:=	aTotais[I,2]	+ 	TRB->TRB_QUANT        
			aTotais[I,3] 	:=	aTotais[I,3] 	+	(TRB->TRB_VRUNIT * TRB->TRB_QUANT)
			aTotais[I,4] 	:=	aTotais[I,4] 	+	(TRB->TRB_VRUNIT * TRB->TRB_QUANT)
		Next
   Else 	// Perdas
   	For I:= 1 To 4
	   	aTotais[I,5]	:=	aTotais[I,5]	+ 	TRB->TRB_QUANT        
			aTotais[I,6]	:=	aTotais[I,6]	+ 	TRB->TRB_QUANT        
			aTotais[I,7] 	:=	aTotais[I,7] 	+	(TRB->TRB_VRUNIT * TRB->TRB_QUANT)
			aTotais[I,8] 	:=	aTotais[I,8] 	+	(TRB->TRB_VRUNIT * TRB->TRB_QUANT)   
		Next
   Endif        

   dbSkip()

	// Verifica Quebras
	If nOrdem == 1 // Quebra por Grupo de Produto
		If	dDataAtu	<>	TRB->TRB_DTAINC	.or.	Eof()
			SubTot("GRUPO")		
			SubTot("FILIAL")			
			SubTot("DATA")
		ElseIf cFilAtu	<>	TRB->TRB_FILIAL
			SubTot("GRUPO")		
			SubTot("FILIAL")
		ElseIf cGrpAtu	<>	TRB->TRB_GRUPO
			SubTot("GRUPO")
		Endif
	ElseIf nOrdem == 2 	// Quebra por Produto
		If	dDataAtu	<>	TRB->TRB_DTAINC	.or.	Eof()
			SubTot("PRODUTO")		
			SubTot("FILIAL")
			SubTot("DATA")
		ElseIf cFilAtu	<>	TRB->TRB_FILIAL
			SubTot("PRODUTO")		
			SubTot("FILIAL")
		ElseIf cProdAtu	<>	TRB->TRB_PRODUT
			SubTot("PRODUTO")
		Endif
	ElseIf nOrdem == 3 	// Quebra por Cliente
		If	dDataAtu	<>	TRB->TRB_DTAINC	.or.	Eof()
			SubTot("CLIENTE")		
			SubTot("FILIAL")			
			SubTot("DATA")
		ElseIf cFilAtu	<>	TRB->TRB_FILIAL
			SubTot("CLIENTE")		
			SubTot("FILIAL")
		ElseIf cCliAtu <> TRB->TRB_CODCLI+TRB->TRB_LOJA
			SubTot("CLIENTE")
		Endif
	ElseIf nOrdem == 4 	// Quebra por Envelope
		If cCliAtu <> TRB->TRB_CODCLI+TRB->TRB_LOJA
			SubTot("CLIENTE")
		ElseIf cEnvAtu <> TRB->TRB_ENVELO
			SubTot("ENVELOPE")
		Endif
   Endif
End
              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Total Geral                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _lImp
	li	:= li + 1
	Imptot()
EndIf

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
±±³Fun‡…o	 ³ Detalha  ³ Autor ³ Almeida               ³ Data ³ 17.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio Analitico                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Sigaloja 					            							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Alterac  ³ Fabio - 17/04/2001                                         ³±±
±±³          ³ Mudanca no cabecalho para suportar Numero de Nota Fiscal   ³±±
±±³          ³ de 8 Caracteres (Chile)                                    ³±±
±±³          ³                                                            ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Detalha()   

If cPaisLoc <> "BRA"		//Chile , Mexico e Venezuela
	If TRB->TRB_TIPO $ "PRODUCAO"
		@ li,000 pSay STR0044		//Producao
	Else
		@ li,000 pSay STR0045		//Perdas
	EndIf	
Else		//Brasil
	@ li,000   pSay    TRB->TRB_TIPO
EndIf	
If nOrdem <> 4
   @ li,011	pSay	TRB->TRB_DTAINC  	
   @ li,023	pSay	TRB->TRB_PRODUT 	
   @ li,039	pSay	SUBST(TRB->TRB_DESC,1,25)
   @ li,066	pSay	TRB->TRB_GRUPO 	
   @ li,073	pSay	TRB->TRB_CODCLI	
   @ li,080	pSay	TRB->TRB_LOJA
   @ li,084	pSay	SUBST(TRB->TRB_NOMCLI,1,25)	
   @ li,111	pSay	TRB->TRB_QUANT   	PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT")
   @ li,127	pSay	TRB->TRB_VRUNIT 	PICTURE PesqPict("PA2","PA2_VRUNIT") 	
   @ li,143	pSay	TRB->TRB_ENVELO 	
   @ li,154	pSay	TRB->TRB_FLGSTA	
   @ li,176	pSay	TRB->TRB_FILIAL 	
   @ li,181	pSay	TRB->TRB_NOTA   	
   If cPaisLoc <> "BRA" // Venezuela
      @ li,192        pSay    TRB->TRB_SERIE
      @ li,199        pSay    (TRB->TRB_QUANT*TRB->TRB_VRUNIT)        PICTURE PesqPict("PA2","PA2_VRUNIT")  
   Else
      @ li,190        pSay    TRB->TRB_SERIE
     @ li,197        pSay    (TRB->TRB_QUANT*TRB->TRB_VRUNIT)        PICTURE PesqPict("PA2","PA2_VRUNIT")  
   Endif  
Else
   @ li,011	 pSay	TRB->TRB_DTAINC  	
   @ li,023	 pSay	TRB->TRB_CODCLI	
   @ li,030	 pSay	TRB->TRB_LOJA
   @ li,034	 pSay	SUBST(TRB->TRB_NOMCLI,1,25)	
   @ li,061	 pSay	TRB->TRB_ENVELO 	
   @ li,073	 pSay	TRB->TRB_PRODUT 	
   @ li,090	 pSay	SUBST(TRB->TRB_DESC,1,25)
   @ li,117	 pSay	TRB->TRB_GRUPO 	
   @ li,123	 pSay	TRB->TRB_QUANT   	PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT")
   @ li,137	 pSay	TRB->TRB_VRUNIT 	PICTURE PesqPict("PA2","PA2_VRUNIT") 	
   @ li,155	 pSay	TRB->TRB_FLGSTA	
   @ li,177	 pSay	TRB->TRB_MAQUIN	
   @ li,185	 pSay	TRB->TRB_FILIAL 	
   @ li,189  pSay	TRB->TRB_NOTA   	
   If cPaisLoc <> "BRA" // Venezuela
      @ li,199        pSay    TRB->TRB_SERIE
      @ li,204        pSay    (TRB->TRB_QUANT*TRB->TRB_VRUNIT)        PICTURE PesqPict("PA2","PA2_VRUNIT")  
   Else
      @ li,197        pSay    TRB->TRB_SERIE
      @ li,202        pSay    (TRB->TRB_QUANT*TRB->TRB_VRUNIT)        PICTURE PesqPict("PA2","PA2_VRUNIT")  
   Endif
Endif   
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

IF	cTipoQuebra $ "DATA"
	li++
	@ li,00 			pSay  OemToAnsi(STR0047)	//  "Total Data "
	@ li,pCol()		pSay  dDataAtu
	@ li,074		   pSay	OemToAnsi(STR0044)	//  "Producao"
	@ li,111   		pSay  aTotais[1,1] 		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
    If cPaisLoc <> "BRA"
       @ li,199                pSay  aTotais[1,3]              PICTURE PesqPict("PA2","PA2_VRUNIT")
    Else
       @ li,197                pSay  aTotais[1,3]              PICTURE PesqPict("PA2","PA2_VRUNIT")
    Endif
	li++
	@ li,074		   pSay	OemToAnsi(STR0045)	//  "Perdas"
	@ li,111   		pSay  aTotais[1,5]		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
    If cPaisLoc <> "BRA"
       @ li,199                pSay  aTotais[1,7]              PICTURE PesqPict("PA2","PA2_VRUNIT")
    Else
       @ li,197                pSay  aTotais[1,7]              PICTURE PesqPict("PA2","PA2_VRUNIT")
    Endif
	aTotais[1,1]	:=	0
	aTotais[1,3]	:=	0
	aTotais[1,5]	:=	0
	aTotais[1,7]	:=	0

	dDataAtu			:=	TRB->TRB_DTAINC
		
ElseIf cTipoQuebra $ "FILIAL"
	li++
	@ li,00 				pSay  OemToAnsi(STR0048)	//  "Total Filial "
	@ li,pCol()		pSay  cFilAtu
	@ li,074		   	pSay	OemToAnsi(STR0044)	//  "Producao"
	@ li,111   			pSay  aTotais[2,1] 		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
    If cPaisLoc <> "BRA"
       @ li,199                        pSay  aTotais[2,3]              PICTURE PesqPict("PA2","PA2_VRUNIT")
    Else
       @ li,197                        pSay  aTotais[2,3]              PICTURE PesqPict("PA2","PA2_VRUNIT")
    Endif
	li++
	@ li,074		   	pSay	OemToAnsi(STR0045)	//  "Perdas"
	@ li,111   			pSay  aTotais[2,5]		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
    If cPaisLoc <> "BRA"
       @ li,199                        pSay  aTotais[2,7]              PICTURE PesqPict("PA2","PA2_VRUNIT")
    Else
       @ li,197                        pSay  aTotais[2,7]              PICTURE PesqPict("PA2","PA2_VRUNIT")
    Endif
	
	aTotais[2,1]	:=	0
	aTotais[2,3]	:=	0
	aTotais[2,5]	:=	0
	aTotais[2,7]	:=	0

	cFilAtu 			:=	TRB->TRB_FILIAL
	
ElseIf cTipoQuebra $ "GRUPO"
	li++
	li++	
	@ li,00 				pSay  OemToAnsi(STR0035)	// "Total Grupo "
	@ li,pCol()		pSay  cGrpAtu
ElseIf cTipoQuebra $ "PRODUTO"
	li++
	li++	
	@ li,00 	pSay 	OemToAnsi(STR0036) 		// "Sub. Total Produto "    
	@ li,pCol()	pSay  cProdAtu     
ElseIf cTipoQuebra $ "CLIENTE"
	li++
	@ li,00 	pSay  OemToAnsi(STR0037)	// "Sub. Total Cliente "    
	@ li,pCol()	pSay  cNomCli
ElseIf cTipoQuebra $ "ENVELOPE"
//	@ li,00 	pSay  " "   
	cEnvAtu         := TRB->TRB_ENVELO	
Endif

If cTipoQuebra $ "GRUPO|PRODUTO|CLIENTE"		// Quebras Disponiveis
	If nOrdem <> 4
		@ li,074 pSay	OemToAnsi(STR0044)	//  "Producao"
		@ li,111 pSay  aTotais[3,1] 		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT")
		If cPaisLoc <> "BRA"
			@ li,199 pSay  aTotais[3,3]              PICTURE PesqPict("PA2","PA2_VRUNIT")
		Else
			@ li,197 pSay  aTotais[3,3]              PICTURE PesqPict("PA2","PA2_VRUNIT")
		Endif
		li++
		@ li,074 pSay	OemToAnsi(STR0045)	//  "Perdas"
		@ li,111 pSay  aTotais[3,5]		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT")
		If cPaisLoc <> "BRA"
			@ li,199 pSay  aTotais[3,7]              PICTURE PesqPict("PA2","PA2_VRUNIT")
		Else
			@ li,197 pSay  aTotais[3,7]              PICTURE PesqPict("PA2","PA2_VRUNIT")
		Endif
	Else
		@ li,073 pSay	OemToAnsi(STR0044)	//  "Producao"
		@ li,123 pSay  aTotais[3,1] 		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT")
		If cPaisLoc <> "BRA"
			@ li,204 pSay  aTotais[3,3]              PICTURE PesqPict("PA2","PA2_VRUNIT")
		Else
			@ li,202 pSay  aTotais[3,3]              PICTURE PesqPict("PA2","PA2_VRUNIT")
		Endif
		li++
		@ li,073 pSay	OemToAnsi(STR0045)	//  "Perdas"
		@ li,123 pSay  aTotais[3,5]		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT")
		If cPaisLoc <> "BRA"
			@ li,204 pSay  aTotais[3,7]              PICTURE PesqPict("PA2","PA2_VRUNIT")
		Else
			@ li,202 pSay  aTotais[3,7]              PICTURE PesqPict("PA2","PA2_VRUNIT")
		Endif
		li++
	Endif
	
	aTotais[3,1]	:=	0
	aTotais[3,3]	:=	0
	aTotais[3,5]	:=	0
	aTotais[3,7]	:=	0
	
	cGrpAtu			:=	TRB->TRB_GRUPO
	cProdAtu			:=	TRB->TRB_PRODUT
	cCliAtu			:=	TRB->TRB_CODCLI+TRB->TRB_LOJA
	cNomCli			:=	TRB->TRB_NOMCLI
	cEnvAtu         := TRB->TRB_ENVELO
	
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

If nOrdem <> 4
   @ li,00  		pSay  OemToAnsi(STR0038)	// "Total da Producao   "    
   @ li,111      	pSay  aTotais[1,2]				PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
   If cPaisLoc <> "BRA"
      @ li,199                pSay  aTotais[1,4]              PICTURE PesqPict("PA2","PA2_VRUNIT")
   Else
      @ li,197                pSay  aTotais[1,4]              PICTURE PesqPict("PA2","PA2_VRUNIT")
   Endif
   li++
   @ li,00    		pSay  OemToAnsi(STR0039)	// "Total de Perdas   "    
   @ li,111      	pSay  aTotais[1,6]				PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
   If cPaisLoc <> "BRA"
      @ li,199                pSay  aTotais[1,8]           PICTURE PesqPict("PA2","PA2_VRUNIT")
   Else
      @ li,197                pSay  aTotais[1,8]           PICTURE PesqPict("PA2","PA2_VRUNIT")
   Endif
   li++
   li++
   @ li,00    		pSay  OemToAnsi(STR0049)	//	"Total Geral "
   @ li,111      	pSay  aTotais[1,2]+aTotais[1,6]		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
   If cPaisLoc <> "BRA"
      @ li,199                pSay  aTotais[1,4]+aTotais[1,8]      PICTURE PesqPict("PA2","PA2_VRUNIT")
   Else
      @ li,197                pSay  aTotais[1,4]+aTotais[1,8]      PICTURE PesqPict("PA2","PA2_VRUNIT")
   Endif
Else
   @ li,00  		pSay  OemToAnsi(STR0038)	// "Total da Producao   "    
   @ li,123      	pSay  aTotais[1,2]				PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
   If cPaisLoc <> "BRA"
      @ li,204                pSay  aTotais[1,4]              PICTURE PesqPict("PA2","PA2_VRUNIT")
   Else
      @ li,202                pSay  aTotais[1,4]              PICTURE PesqPict("PA2","PA2_VRUNIT")
   Endif
   li++
   @ li,00    		pSay  OemToAnsi(STR0039)	// "Total de Perdas   "    
   @ li,123      	pSay  aTotais[1,6]				PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
   If cPaisLoc <> "BRA"
      @ li,204                pSay  aTotais[1,8]           PICTURE PesqPict("PA2","PA2_VRUNIT")
   Else
      @ li,202                pSay  aTotais[1,8]           PICTURE PesqPict("PA2","PA2_VRUNIT")
   Endif
   li++
   li++
   @ li,00    		pSay  OemToAnsi(STR0049)	//	"Total Geral "
   @ li,123      	pSay  aTotais[1,2]+aTotais[1,6]		PICTURE "@E 9,999,999.99"		//PesqPict("PA2","PA2_QUANT") 	
   If cPaisLoc <> "BRA"
      @ li,204                pSay  aTotais[1,4]+aTotais[1,8]      PICTURE PesqPict("PA2","PA2_VRUNIT")
   Else
      @ li,202                pSay  aTotais[1,4]+aTotais[1,8]      PICTURE PesqPict("PA2","PA2_VRUNIT")
   Endif
Endif
Return
