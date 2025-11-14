#INCLUDE "RWMAKE.ch"
#INCLUDE "KEXR040.ch"
#INCLUDE "TOPCONN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ KEXR040  º Autor ³ Kelly Christine    º Data ³  16/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Diario de Vendas.                             º±±
±±º          ³ Refeito em 16/12/00, contemplando  novas  solicitacoes  da º±±
±±º          ³ Kodak.                                                     º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Kelly Christine Lopes - 08/02/01                           º±±
±±º          ³ Incluido Paramentro para Imprime: "Somente Vendas" ou      º±±
±±º          ³ "Todas as Saidas".                                         º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Marcelo Luis Hruschka - 12/07/01                           º±±
±±º          ³ Alteracao da busca de devolucoes, para o SD1, anteriormen- º±±
±±º          ³ te era pesquisado no SD2                                   º±±
±±ºAlteracao ³ Ronaldo Ricardo - 27/11/01                                 º±±
±±º          ³ Inclusao das quebras 'Filial/Grupo Produto' e 'Grupo Prod/ º±±
±±º          ³ Filial' , conforme solicitacao do Rafael da Foto Express   º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Vanderlei Piasse (Deco) - 02/03/04                         º±±
±±º          ³ Alteracao na query para processar o SD2 apenas quando      º±±
±±º          ³ o parametro (mv_par10) for diferente de 2 - Devolucoes.    º±±
±±º          ³ Alteracao na ordenacao do arquivo temporario e conversao   º±±
±±º          ³ do campo data de emissao apos a query.                     º±±
±±º          ³ Alteracao na impressao do campo data de emissao de formato º±±
±±º          ³ sistema para data normal.                                  º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Vanderlei Piasse (Deco) - 11/05/04                         º±±
±±º			 ³ Adaptado para Guatemala as mesmas condicoes de Venezuela	  º±±
±±º			 ³ pelo fato da NF ter o mesmo tamanho.                   	  º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Priscila Prado  - 09/11/04                                 º±±
±±º			 ³ Adaptado para Nicaragua pelo fato da NF ter 12 posicoes.	  º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Priscila Prado  - 02/12/04                                 º±±
±±º			 ³ Ajustes para tratar o imposto discriminado. Nicaragua.  	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR040()

Local aRegs          := {}
Local cDesc1         := OemToAnsi(STR0001) // "Este Programa emitira um relatorio Diario de Vendas"
Local cDesc2         := OemToAnsi(STR0002) // "de acordo com parametros dados pelo usuario."
Local cDesc3         := ""
Local cPict          := ""
Local titulo         := OemToAnsi(STR0003) // "Diario de Vendas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cString
Private lEnd         := .F.
Private lAbortPrint  := .F.
Private tamanho      := "G"
Private nomeprog     := "KEXR040"
Private nTipo        := 15
Private aOrdem       := {STR0030,STR0031,STR0032,STR0033,IIF(cPaisLoc=="SAL",STR0201,STR0034),STR0117,STR0132,STR0175,STR0176}
Private aReturn      := {STR0004, 1,STR0005, 1, 2, 1, "",1 }  //  {"Zebrado", 1, "Administracao", 1, 2, 1, "", 1}
Private nLastKey     := 0
Private cPerg        := "KEXR04"
Private wnrel        := "KEXR040"
Private cString 		:= "SD2"
Private m_pag        := 01
Private nLin         := 220

Private _cAlias		:=	 Alias()			//	Armazena o Alias Ativo
Private _nOrdIni		:=	 IndexOrd()
Private _nRecno		:=	 Recno()

Private aTotais		:=	{}	// Matriz utilizada para Calcular os Totais por Quebra

Private aNotaData		:=	{}	// Matrizes utilizadas para totalizar transacoes
Private aNotaFil		:=	{}
Private aNotaGer		:=	{}

Private aEnveloData	:=	{}	// Matrizes utilizadas para totalizar transacoes
Private aEnveloFil	:=	{}
Private aEnveloGer	:=	{}

Private cFilAtu, dDatAtu, cProdAtu, cGrupAtu	, cVendAtu, cCliAtu, cNotaAtu
Private cNomProd, cNomGrup, cNomVend, cNomCli, cArqTrb, cIndex

Private aCampos 	   := {}
Private cArqTrb      := CriaTrab(Kxr040Temp()) // Cria o arquivo temporario DBF/TOP
Private _lTop        := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as Perguntas Selecionadas                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"MV_CH1","D",08,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"MV_CH2","D",08,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"03",STR0008,STR0008,STR0008,"MV_CH3","C",02,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"04",STR0009,STR0009,STR0009,"MV_CH4","C",02,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"05",STR0010,STR0010,STR0010,"MV_CH5","C",06,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"06",STR0011,STR0011,STR0011,"MV_CH6","C",06,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SA3",""})
AADD(aRegs,{cPerg,"07",STR0012,STR0012,STR0012,"MV_CH7","C",04,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"08",STR0013,STR0013,STR0013,"MV_CH8","C",04,0,0,"G","(mv_par08>=mv_par07)","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SBM",""})
AADD(aRegs,{cPerg,"09",STR0035,STR0035,STR0035,"MV_CH9","N",01,0,0,"C","","mv_par09",STR0096,STR0096,STR0096,"","",STR0097,STR0097,STR0097,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"10",STR0036,STR0036,STR0036,"MV_CHA","N",01,0,0,"C","","mv_par10",STR0098,STR0098,STR0098,"","",STR0099,STR0099,STR0099,"","",STR0100,STR0100,STR0100,"","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"11",STR0037,STR0037,STR0037,"MV_CHB","C",06,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"12",STR0126,STR0126,STR0126,"MV_CHC","C",02,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"13",STR0038,STR0038,STR0038,"MV_CHD","C",06,0,0,"G","(mv_par13>=mv_par11)","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","SA1",""})
AADD(aRegs,{cPerg,"14",STR0127,STR0127,STR0127,"MV_CHE","C",02,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"15",STR0039,STR0039,STR0039,"MV_CHF","C",10,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","PA1",""})
AADD(aRegs,{cPerg,"16",STR0040,STR0040,STR0040,"MV_CHG","C",10,0,0,"G","(mv_par16>=mv_par15)","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","PA1",""})
AADD(aRegs,{cPerg,"17",STR0041,STR0041,STR0041,"MV_CHH","N",01,0,0,"C","","mv_par17",STR0096,STR0096,STR0096,"","",STR0097,STR0097,STR0097,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"18",STR0042,STR0042,STR0042,"MV_CHI","N",06,2,0,"G","","mv_par18","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"19",STR0043,STR0043,STR0043,"MV_CHJ","N",06,2,0,"G","(mv_par19>=mv_par18)","mv_par19","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"20",STR0044,STR0044,STR0044,"MV_CHK","N",01,0,0,"C","","mv_par20",STR0101,STR0101,STR0101,"","",STR0102,STR0102,STR0102,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"21",STR0120,STR0120,STR0120,"MV_CHL","C",15,0,0,"G","","mv_par21","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"22",STR0121,STR0121,STR0121,"MV_CHM","C",15,0,0,"G","(mv_par22>=mv_par21)","mv_par22","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AADD(aRegs,{cPerg,"23",STR0137,STR0137,STR0137,"MV_CHN","N",01,0,0,"C","","mv_par23",STR0096,STR0096,STR0096,"","",STR0097,STR0097,STR0097,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"24",STR0138,STR0138,STR0138,"MV_CHO","N",01,0,0,"C","","mv_par24",STR0139,STR0139,STR0139,"","",STR0140,STR0140,STR0140,"","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"25",STR0173,STR0173,STR0173,"MV_CHP","C",03,0,0,"G","","mv_par25","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"26",STR0174,STR0174,STR0174,"MV_CHQ","C",03,0,0,"G","(mv_par26>=mv_par25)","mv_par26","","","","ZZZ","","","","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"27",STR0197,STR0197,STR0197,"MV_CHR","C",03,0,0,"G","(mv_par28>=mv_par27)","mv_par27","","","","","","","","","","","","","","","","","","","","","","","","","PD2",""})
AADD(aRegs,{cPerg,"28",STR0198,STR0198,STR0198,"MV_CHS","C",03,0,0,"G","(mv_par28>=mv_par27)","mv_par28","","","","ZZZ","","","","","","","","","","","","","","","","","","","","","PD2",""})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³mv_par01        - Data     de        ?³
//³mv_par02        - Data     ate       ?³
//³mv_par03        - Filial   de        ?³
//³mv_par04        - Filial   ate       ?³
//³mv_par05        - Vendedor de        ?³
//³mv_par06        - Vendedor ate       ?³
//³mv_par07        - Grupo de Produto de?³
//³mv_par08        - Grp. de Produto ate?³
//³mv_par09        - Consid.Comiss.Lucro?³
//³mv_par10        - Tipo de Movimento  ?³
//³mv_par11        - Cliente  de        ?³
//³mv_par12        - Loja De            ?³
//³mv_par13        - Cliente  ate       ?³
//³mv_par14        - Loja Ate           ?³
//³mv_par15        - Envelope de        ?³
//³mv_par16        - Envelope ate       ?³
//³mv_par17        - Somente c/ Desconto?³
//³mv_par18        - % Desconto de      ?³
//³mv_par19        - % Desconto ate     ?³
//³mv_par20        - Tipo de Relatorio  ?³
//³mv_par21        - Produto De         ?³
//³mv_par22        - Produto Ate        ?³
//³mv_par23        - Consid. Env Itm/Trn?³
//³mv_par24        - Imprime:            ³
//³                  Somente Vendas      ³
//³                  Todas as Saidas     ³
//³mv_par25        - Serie   De         ?³
//³mv_par26        - Serie   Ate        ?³
//³mv_par27        - Rota De            ?³
//³mv_par28        - Rota Ate           ?³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

ValidPerg(aRegs,cPerg)

Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.T.,aOrdem,.T.,Tamanho,,.T.)

If nLastKey == 27
	dbSelectArea(_cAlias)
	dbSetOrder(_nOrdIni)
	dbGoto(_nRecno)
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	dbSelectArea(_cAlias)
	dbSetOrder(_nOrdIni)
	dbGoto(_nRecno)
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. CriaTRBK40 monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Processa({|| CriaTRBK40() },OemToAnsi(STR0125)) // "Criando Arquivo Temporario... Aguarde..."

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RunReport monta janela com a regua de processamento.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus({|| RunReport() },Titulo)

dbSelectArea(_cAlias)	// Retorna o Alias Ativo
dbSetOrder(_nOrdIni)
dbGoto(_nRecno)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³CriaTRBK40º Autor ³ Kelly Christine    º Data ³  16/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Cria Arquivo Temporario com os Dados a Serem Impressos.    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function CriaTRBK40()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis Locais                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCampo    := ""
Local i         := 0
Local aImpostos := {}
Local aTam      := {}

Local _cNFORI
Local _cSERIORI
Local _cITEMORI
Local _cVendSD2
Local _cEnveSD2
Local _aAreaD2 := {}

#IFDEF TOP
   _lTop := .T.
   LjMsgRun(STR0199,STR0200,{||QuerySql()})  //"Buscando informacoes no banco de dados, aguarde..."###"Diario de Vendas"	
#ELSE

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Abre o arquivo temporario criado na funcao Kexr040.                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbUseArea(.T.,,cArqTrb,"TRB", If(.F. .OR. .F., !.F., NIL),.F.)
	
	dbSelectArea("SD2")
	dbSetOrder(5) // FILIAL + EMISSAO
	ProcRegua(RecCount())
	dbGoTop()
	
	Set SoftSeek on
	DbSeek(mv_par03+DTOS(mv_par01))
	Set SoftSeek off
	
	While	!Eof() .and. SD2->D2_FILIAL <= mv_par04
		
		IncProc()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtra Parametros                                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SD2->D2_EMISSAO  < mv_par01 .OR. SD2->D2_EMISSAO   > mv_par02)	.OR.;
			(SD2->D2_GRUPO    < mv_par07 .OR. SD2->D2_GRUPO 	   > mv_par08)	.OR.;
			(SD2->D2_ENVELO 	 < mv_par15 .OR. SD2->D2_ENVELO	   > mv_par16)	.OR.;
			(SD2->D2_COD    	 < mv_par21 .OR. SD2->D2_COD    	> mv_par22)	.OR.;
			(SD2->D2_DESC  	 < mv_par18 .OR. SD2->D2_DESC		> mv_par19) .OR.;
			(SD2->D2_SERIE	    < mv_par25 .OR. SD2->D2_SERIE 	   > mv_par26)
			dbSkip()
			Loop
		Endif
		
		If	(SD2->D2_CLIENTE + SD2->D2_LOJA)	< (mv_par11 + mv_par12) 		.OR. ;
			(SD2->D2_CLIENTE + SD2->D2_LOJA)	> (mv_par13 + mv_par14)
			dbSkip()
			Loop
		Endif

		If	IIf(cPaisLoc $ "SAL|GUA|NIC",SD2->D2_BRINDE == "S",.F.)
			dbSkip()
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Imprime: Somente Vendas ou Todas as Saidas                          ³
		//³ Para imprimir "Somente Vendas", o TES deve obrigatoriamente "Gerar  ³
		//³ Duplicatas".                                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	mv_par24	==	1	//	Imprime Somente Vendas
			dbSelectArea("SF4")
			dbSetOrder(1)
			DbSeek(xFilial("SF4")+SD2->D2_TES)		
			If	SF4->F4_DUPLIC 	<> 	"S"	//	Nao gera Duplicata
				dbSelectArea("SD2")
				dbSkip()
				Loop
			Endif
			dbSelectArea("SD2")
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Somente com Desconto? - MV_PAR17                                    ³
		//³ 1 - SIM  /  2 - NAO                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	mv_par17 == 1 	.AND.	SD2->D2_DESC == 0
			dbSkip()
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Filtro por Vendedor                                                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		/*	Substituido porque os vendedores estao por item no SD2
		
		If	SF2->F2_VEND1 < mv_par05	.OR.	SF2->F2_VEND1	> mv_par06
		dbSelectArea("SD2")
		dbSkip()
		Loop
		Endif
		*/
		If SD2->D2_VEND1 < mv_par05 .Or. SD2->D2_VEND1 > mv_par06
			dbSelectArea("SD2")
			dbSkip()
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tipo de Movimento - MV_PAR10                                        ³
		//³ 1 - Saida / 2 - Devolucao / 3 - Ambos                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If MV_PAR10 == 2   // tira as saidas..., somente as devolucoes...
			DbSelectArea("SD2")
			dbSkip()
			Loop
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tira todo movimento de devolucao do SF2                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SF2")
		dbSetOrder(1)
		dbGoTop()
		DbSeek(SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
		If SD2->D2_TIPO == "D"
			DbSelectArea("SD2")
			dbSkip()
			Loop
		Endif
		
		/*
		If  (mv_par10 == 1 .AND. SF2->F2_TIPO == "D") .OR.;
		(mv_par10 == 2 .AND. SF2->F2_TIPO <> "D")
		dbSelectArea("SD2")
		dbSkip()
		Loop
		Endif
		*/
		
		dbSelectArea("SD2")
		
		If cPaisLoc != "BRA" .And. SD2->D2_TIPODOC != "01"  //Nf de Saida normal
			dbSkip()
			Loop
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona Arquivos                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SA1") // Clientes
		dbSetOrder(1)
		DbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA)
		
		// Filtra Rota do Cliente
		If SA1->A1_ROTA < mv_par27 .or. SA1->A1_ROTA > mv_par28
			dbSelectArea("SD2")
			dbSkip()
			Loop
		Endif
		
		dbSelectArea("SA3") // Vendedor
		dbSetOrder(1)
		DbSeek(xFilial("SA3")+SD2->D2_VEND1)		//	DbSeek(xFilial("SA3")+SF2->F2_VEND1)
		
		dbSelectArea("SB1") // Produtos
		dbSetOrder(1)
		DbSeek(xFilial("SB1")+SD2->D2_COD)
		
		dbSelectArea("SBM") // Grupo de Produtos
		dbSetOrder(1)
		DbSeek(xFilial("SBM")+SD2->D2_GRUPO)
		
		dbSelectArea("PA1") // Cabecalho Envelope
		dbSetOrder(1)
		DbSeek(SD2->D2_FILIAL+SD2->D2_ENVELO+SD2->D2_CLIENTE+SD2->D2_LOJA)
		
		If cPaisLoc != "BRA"
			
			aImpostos := {}
			dbSelectArea("SF4")
			dbSetOrder(1)
			DbSeek(xFilial("SF4")+SD2->D2_TES)  
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
			//³ item 															   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aImpostos := TesImpInf(SD2->D2_TES)
		EndIf
		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava Dados no Arquivo Temporario                                   ³
		//³ Os campos numericos estao utilizando o comando "Round" para forcar  ³
		//³ o arredondamento dos campos, levando em consideracao que as infor-  ³
		//³ macoes vindas de uma Base Betrieve podem possuir mais casas  deci-  ³
		//³ mais do que o padrao definido no SX3.                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If RecLock("TRB",.T.)
			TRB->TRB_FILIAL	:=	SD2->D2_FILIAL
			TRB->TRB_EMISSA	:=	SD2->D2_EMISSAO
			TRB->TRB_NOTA    	:=	SD2->D2_DOC
			TRB->TRB_SERIE		:=	SD2->D2_SERIE
			TRB->TRB_COD		:=	SD2->D2_COD
			aTam:=TamSX3("D2_QUANT")
			TRB->TRB_QUANT		:=	Round(SD2->D2_QUANT,aTam[2])
			TRB->TRB_UM			:=	SD2->D2_UM
			aTam:=TamSX3("D2_PRUNIT")
			TRB->TRB_PRUNIT	:=	Round(SD2->D2_PRUNIT,aTam[2])
			aTam:=TamSX3("D2_PRCVEN")
			TRB->TRB_PRCVEN	:=	Round(SD2->D2_PRCVEN,aTam[2])
			aTam:=TamSX3("D2_TOTAL")
			TRB->TRB_TOTAL		:=	Round(SD2->D2_TOTAL,aTam[2])
			TRB->TRB_GRUPO		:=	SD2->D2_GRUPO
			aTam:=TamSX3("D2_CUSTO1")
			TRB->TRB_CUSTO1	:=	Round(SD2->D2_CUSTO1,aTam[2])
			aTam:=TamSX3("D2_QTDEDEV")
			TRB->TRB_QTDEDE	:=	Round(SD2->D2_QTDEDEV,aTam[2])
			aTam:=TamSX3("D2_VALDEV")
			TRB->TRB_VALDEV	:=	Round(SD2->D2_VALDEV,aTam[2])
			aTam:=TamSX3("D2_COMIS1")
			TRB->TRB_COMISS	:=	Round(SD2->D2_COMIS1+SD2->D2_COMIS2+SD2->D2_COMIS3+SD2->D2_COMIS4+SD2->D2_COMIS5,aTam[2])
			TRB->TRB_CLIENT	:=	SD2->D2_CLIENTE
			TRB->TRB_LOJA		:=	SD2->D2_LOJA
			TRB->TRB_ENVELO	:=	SD2->D2_ENVELO
			aTam:=TamSX3("D2_DESC")
			TRB->TRB_PERDES	:=	Round(SD2->D2_DESC,aTam[2])
			aTam:=TamSX3("D2_DESCON")
			TRB->TRB_VLRDES	:=	Round(SD2->D2_DESCON,aTam[2])
			aTam:=TamSX3("D2_VALICM")
			TRB->TRB_VALICM	:=	Round(SD2->D2_VALICM,aTam[2])
			aTam:=TamSX3("D2_VALIPI")
			TRB->TRB_VALIPI	:=	Round(SD2->D2_VALIPI,aTam[2])
			TRB->TRB_VENDED	:=	SD2->D2_VEND1				//SF2->F2_VEND1
			TRB->TRB_TIPO		:=	SF2->F2_TIPO
			TRB->TRB_VENDCA	:=	PA1->PA1_VEND
			TRB->TRB_DESCLI	:=	SA1->A1_NREDUZ
			TRB->TRB_DESCPR	:=	SB1->B1_DESC
			TRB->TRB_DESCGR	:=	SBM->BM_DESC
			TRB->TRB_NOMVEN	:=	SA3->A3_NOME
			If cPaisLoc <> "BRA" .And. Len(aImpostos) > 0
				For i:=1 to Len(aImpostos)
					cCampo := aImpostos[i][2]  //Nome do campo onde grava os impostos
					aTam:=TamSX3(cCampo)
					cCampo := "SD2->"+cCampo
					If aImpostos[i][3]=="1"  //Verifica se o imposto soma no total da fatura
						TRB->TRB_VALIVD	+=	Round(&(cCampo),aTam[2])
					ElseIf aImpostos[i][3]=="3"
						TRB->TRB_VALIVI	+=	Round(&(cCampo),aTam[2])
					EndIf
				Next i
			EndIf
			MsUnlock()
		Endif
		
		dbSelectArea("SD2")
		dbSkip()
	End
#ENDIF

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
// Incluido tratamento da devolucao, buscando do sd1
////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

dbSelectArea("SD1")
dbSetOrder(3) // FILIAL + EMISSAO
ProcRegua(RecCount())
dbGoTop()

Set SoftSeek on
DbSeek(mv_par03+DTOS(mv_par01))
Set SoftSeek off

While	!Eof() .and. SD1->D1_FILIAL <= mv_par04
	
	IncProc()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtra Parametros                                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (SD1->D1_EMISSAO < mv_par01 .OR. SD1->D1_EMISSAO > mv_par02) .OR.;
		(SD1->D1_GRUPO   < mv_par07 .OR. SD1->D1_GRUPO   > mv_par08) .OR.;
		(SD1->D1_COD     < mv_par21 .OR. SD1->D1_COD     > mv_par22) .OR.;
		(SD1->D1_TIPO <> "D") .OR.;
		(SD1->D1_SERIE	    < mv_par25 .OR. SD1->D1_SERIE 	   > mv_par26)
		dbSkip()
		Loop
	Endif
	
	If MV_PAR10 == 1 // tira as devolucoes... somente saidas...
		DbSelectArea("SD1")
		dbSkip()
		Loop
	Endif
	
	
	If (SD1->D1_FORNECE + SD1->D1_LOJA)	< (mv_par11 + mv_par12) .OR. ;
		(SD1->D1_FORNECE + SD1->D1_LOJA)	> (mv_par13 + mv_par14)
		dbSkip()
		Loop
	Endif
	
	_cNFORI   := SD1->D1_NFORI
	_cSERIORI := SD1->D1_SERIORI
	_cITEMORI := SD1->D1_ITEMORI
	
	DbSelectArea("SD2")
	_aAreaD2 := GetArea()
//	DbSetOrder(12)
   DbOrderNickName("KEXSD24")
	If DbSeek(xFilial("SD2") + _cSeriOri + _cNfOri + _cItemOri)
		_cVendSD2 := SD2->D2_VEND1
		_cEnveSD2 := SD2->D2_ENVELO
		_nComiss  := SD2->D2_COMIS1+SD2->D2_COMIS2+SD2->D2_COMIS3+SD2->D2_COMIS4+SD2->D2_COMIS5
	Else
		_cVendSD2 := CriaVar("D2_VEND1")
		_cEnveSD2 := CriaVar("D2_ENVELO")
		_nComiss  := 0
	Endif
	RestArea(_aAreaD2)
	
	DbSelectArea("SD1")
	
	If _cVendSD2 < mv_par05 .Or. _cVendSD2 > mv_par06
		dbSelectArea("SD1")
		dbSkip()
		Loop
	EndIf
	
	If _cEnveSD2 < mv_par15 .Or. _cEnveSD2 > mv_par16
		dbSelectArea("SD1")
		dbSkip()
		Loop
	EndIf
	
	If cPaisLoc != "BRA" .And. SD1->D1_TIPODOC != "04"  //Nf de devolucao
	   dbSkip()
	   Loop
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Imprime: Somente Vendas ou Todas as Saidas                          ³
	//³ Para imprimir "Somente Vendas", o TES deve obrigatoriamente "Gerar  ³
	//³ Duplicatas".                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	/*	If	mv_par24	==	1	//	Imprime Somente Vendas
	dbSelectArea("SF4")
	dbSetOrder(1)
	DbSeek(xFilial("SF4")+SD2->D2_TES)		
	If	SF4->F4_DUPLIC 	<> 	"S"	//	Nao gera Duplicata
	dbSelectArea("SD2")
	dbSkip()
	Loop
	Endif
	dbSelectArea("SD2")
	Endif

	*/
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Somente com Desconto? - MV_PAR17                                    ³
	//³ 1 - SIM  /  2 - NAO                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	/* 	If	mv_par17 == 1 	.AND.	SD2->D2_DESC == 0
	dbSkip()
	Loop
	Endif
	*/
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tipo de Movimento - MV_PAR10                                        ³
	//³ 1 - Saida / 2 - Devolucao / 3 - Ambos                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea("SD1")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona Arquivos                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA1") // Clientes
	dbSetOrder(1)
	DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
	
	dbSelectArea("SA3") // Vendedor
	dbSetOrder(1)
	DbSeek(xFilial("SA3")+_cVendSD2)		//	DbSeek(xFilial("SA3")+SF2->F2_VEND1)
	
	dbSelectArea("SB1") // Produtos
	dbSetOrder(1)
	DbSeek(xFilial("SB1")+SD1->D1_COD)
	
	dbSelectArea("SBM") // Grupo de Produtos
	dbSetOrder(1)
	DbSeek(xFilial("SBM")+SD1->D1_GRUPO)
	
	dbSelectArea("PA1") // Cabecalho Envelope
	dbSetOrder(1)
	DbSeek(SD1->D1_FILIAL+_cEnveSD2+SD1->D1_FORNECE+SD1->D1_LOJA)
	
	If cPaisLoc != "BRA"	
		aImpostos := {}
		dbSelectArea("SF4")
		dbSetOrder(1)
		DbSeek(xFilial("SF4")+SD1->D1_TES)  
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Armazena no array aImpostos todos os impostos cadastrados na TES do ³
		//³ item 															   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aImpostos := TesImpInf(SD1->D1_TES)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava Dados no Arquivo Temporario                                   ³
	//³ Os campos numericos estao utilizando o comando "Round" para forcar  ³
	//³ o arredondamento dos campos, levando em consideracao que as infor-  ³
	//³ macoes vindas de uma Base Betrieve podem possuir mais casas  deci-  ³
	//³ mais do que o padrao definido no SX3.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If RecLock("TRB",.T.)
		TRB->TRB_FILIAL	    :=	SD1->D1_FILIAL
		TRB->TRB_EMISSA	    :=	SD1->D1_EMISSAO
		TRB->TRB_NOTA    	:=	SD1->D1_DOC
		TRB->TRB_SERIE		:=	SD1->D1_SERIE
		TRB->TRB_COD		:=	SD1->D1_COD
		aTam:=TamSX3("D1_QUANT")
		TRB->TRB_QUANT		:=	Round(SD1->D1_QUANT,aTam[2]) * (-1)
		TRB->TRB_UM			:=	SD1->D1_UM
		aTam:=TamSX3("D1_VUNIT")
		TRB->TRB_PRCVEN 	:= (Round(SD1->D1_VUNIT,aTam[2])-Round(SD1->D1_VALDESC/SD1->D1_QUANT,aTam[2])) * (-1)
		aTam:=TamSX3("D1_TOTAL")
		TRB->TRB_TOTAL		:= (Round(SD1->D1_TOTAL,aTam[2])-Round(SD1->D1_VALDESC,aTam[2])) * (-1)
		TRB->TRB_GRUPO		:=	SD1->D1_GRUPO
		aTam:=TamSX3("D1_CUSTO")
		TRB->TRB_CUSTO1	:=	Round(SD1->D1_CUSTO,aTam[2]) * (-1)
		TRB->TRB_COMISS	:=	_nComiss 	// gravado positivo, pois no relatorio, e multiplicado pelo total que esta negativo.
		TRB->TRB_CLIENT	:=	SD1->D1_FORNECE
		TRB->TRB_LOJA		:=	SD1->D1_LOJA
		TRB->TRB_ENVELO	:=	_cEnveSD2
		aTam:=TamSX3("D1_DESC")
		TRB->TRB_PERDES	:=	Round((SD1->D1_VALDESC*100)/SD1->D1_TOTAL,aTam[2]) * (-1)
		//	   aTam:=TamSX3("D1_DESCON")
		//	   TRB->TRB_VLRDES	:=	Round(SD1->D1_DESCON,aTam[2]) * (-1)
		aTam:=TamSX3("D1_VALICM")
		TRB->TRB_VALICM	:=	Round(SD1->D1_VALICM,aTam[2]) * (-1)
		aTam:=TamSX3("D1_VALIPI")
		TRB->TRB_VALIPI	:=	Round(SD1->D1_VALIPI,aTam[2]) * (-1)
		TRB->TRB_VENDED	:=	_cVendSD2
		TRB->TRB_TIPO		:=	SD1->D1_TIPO
		TRB->TRB_VENDCA	:=	PA1->PA1_VEND
		TRB->TRB_DESCLI	:=	SA1->A1_NREDUZ
		TRB->TRB_DESCPR	:=	SB1->B1_DESC
		TRB->TRB_DESCGR	:=	SBM->BM_DESC
		TRB->TRB_NOMVEN	:=	SA3->A3_NOME
		If cPaisLoc <> "BRA" 
		   If !_lTop
			  For i:=1 to Len(aImpostos)
				 cCampo := aImpostos[i][2]  //Nome do campo onde grava os impostos
				 aTam:=TamSX3(cCampo)
				 cCampo := "SD1->"+cCampo
				 If aImpostos[i][3]=="1"  //Verifica se o imposto soma no total da fatura
					TRB->TRB_VALIVD	+=	Round(&(cCampo),aTam[2]) * (-1)
				 ElseIf aImpostos[i][3]=="3"
					TRB->TRB_VALIVI	+=	Round(&(cCampo),aTam[2]) * (-1)
				 EndIf
			  Next i
		   Else
			  TRB->TRB_TES	  := SD1->D1_TES
		      TRB->TRB_VLIMP1 := SD1->D1_VALIMP1 * (-1)	
		      TRB->TRB_VLIMP2 := SD1->D1_VALIMP2 * (-1)			      
		      TRB->TRB_VLIMP3 := SD1->D1_VALIMP3 * (-1)			      	
		      TRB->TRB_VLIMP4 := SD1->D1_VALIMP4 * (-1)			      			      
		      TRB->TRB_VLIMP5 := SD1->D1_VALIMP5 * (-1)			      			      		      
		   EndIf	  
		EndIf

		MsUnlock()
	Endif
	
	dbSelectArea("SD1")
	dbSkip()
End

////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RunReport º Autor ³ Kelly Christine    º Data ³  16/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis Locais                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cCabec1 := ""
Local cCabec2 := ""
Local ctitulo := OemToAnsi(STR0003) // "Diario de Vendas"
Local	cOrdem
Local _aImps  := {0,0}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Cabecalhos, de Acordo com a Quebra Selecionada             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If mv_par20	== 1   //Analitico
	If aReturn[8]==1
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0014
			cCabec2     := STR0015
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0157
			cCabec2     := STR0158
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0141
			cCabec2    	:= STR0142
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0030 + " - " + STR0101
	ElseIf aReturn[8]==2
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0025
			cCabec2    	:= STR0026
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0159
			cCabec2     := STR0160
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1     := STR0143
			cCabec2    	:= STR0144
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0031 + " - " + STR0101
	ElseIf aReturn[8]==3
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0027
			cCabec2    	:= STR0028
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0161
			cCabec2     := STR0162
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0145
			cCabec2    	:= STR0146
		Endif
		cTitulo 		:=	 cTitulo + " - " + STR0032 + " - " + STR0101
	ElseIf aReturn[8]==4
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0046
			cCabec2    	:= STR0047
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0163
			cCabec2     := STR0164
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0147
			cCabec2    	:= STR0148
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0033 + " - " + STR0101
	ElseIf aReturn[8]==5
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0048
			cCabec2    	:= STR0049
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0165
			cCabec2     := STR0166
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0149
			cCabec2    	:= STR0150
		EndIf
		cTitulo 		:= cTitulo + " - " + IIF(cPaisLoc=="SAL",STR0201,STR0034) + " - " + STR0101
	ElseIf aReturn[8]==6
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0129
			cCabec2    	:= STR0130
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0167
			cCabec2     := STR0168
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0151
			cCabec2    	:= STR0152
		EndIf
		cTitulo		:= cTitulo + " - " + STR0117 + " - " + STR0101
	ElseIf aReturn[8]==7
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0133
			cCabec2    	:= STR0134
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0169
			cCabec2     := STR0170
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0153
			cCabec2    	:= STR0154
		EndIf
		cTitulo		:= cTitulo + " - " + STR0132 + " - " + STR0101
	ElseIf aReturn[8]==8
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0177
			cCabec2     := STR0178
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0179
			cCabec2     := STR0180
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0181
			cCabec2    	:= STR0182
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0175 + " - " + STR0101
	ElseIf aReturn[8]==9
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0183
			cCabec2     := STR0184
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0185
			cCabec2     := STR0186
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0187
			cCabec2    	:= STR0188
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0176 + " - " + STR0101
	EndIf
Else        //Sintetico
	If aReturn[8]==1
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0050
			cCabec2    	:= STR0051
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0171
			cCabec2     := STR0172
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0155
			cCabec2    	:= STR0156
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0030 + " - " + STR0102
	ElseIf aReturn[8]==2
		If cPaisLoc == "BRA"	.or. cPaisLoc == "MEX"
			cCabec1    	:= STR0052
			cCabec2    	:= STR0053
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0171
			cCabec2     := STR0172
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0155
			cCabec2    	:= STR0156
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0031 + " - " + STR0102
	ElseIf aReturn[8]==3
		If cPaisLoc == "BRA"  .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0054
			cCabec2    	:= STR0055
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0171
			cCabec2     := STR0172
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0155
			cCabec2    	:= STR0156
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0032 + " - " + STR0102
	ElseIf aReturn[8]==4
		If cPaisLoc == "BRA"	 .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0056
			cCabec2    	:= STR0057
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0171
			cCabec2     := STR0172
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cabec1    	:= STR0155
			cCabec2    	:= STR0156
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0033 + " - " + STR0102
	ElseIf aReturn[8]==5
		If cPaisLoc == "BRA"	.or. cPaisLoc == "MEX"
			cCabec1    	:= STR0058
			cCabec2    	:= STR0059
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0171
			cCabec2     := STR0172
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0155
			cCabec2    	:= STR0156
		EndIf
		cTitulo 		:= cTitulo + " - " + IIF(cPaisLoc=="SAL",STR0201,STR0034) + " - " + STR0102
	ElseIf aReturn[8]==6
		If cPaisLoc == "BRA"	.or. cPaisLoc == "MEX"
			cCabec1    	:= STR0118
			cCabec2    	:= STR0119
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0171
			cCabec2     := STR0172
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0155
			cCabec2    	:= STR0156
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0117 + " - " + STR0102
	ElseIf aReturn[8]==7
		If cPaisLoc == "BRA"	.or. cPaisLoc == "MEX"
			cCabec1    	:= STR0135
			cCabec2    	:= STR0136
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0171
			cCabec2     := STR0172
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0155
			cCabec2    	:= STR0156
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0132 + " - " + STR0102
	ElseIf aReturn[8]==8			//Nova ordem
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0189
			cCabec2    	:= STR0190
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0191
			cCabec2     := STR0192
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0155
			cCabec2    	:= STR0156
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0175 + " - " + STR0102
	ElseIf aReturn[8]==9			//Nova ordem
		If cPaisLoc == "BRA" .or. cPaisLoc == "MEX"
			cCabec1    	:= STR0193
			cCabec2    	:= STR0194
		ElseIf cPaisLoc $ "VEN|GUA"
			cCabec1     := STR0195
			cCabec2     := STR0196
		ElseIf cPaisLoc == "NIC"
			cCabec1     := STR0203 //"            Grp                                                                     TP                             %  de                      Valor          Comissao     Valor da       Lucro no      Lucro nos   Valor da   "
			cCabec2     := STR0204 //"Data     Fl Prod Produto     Vended Captad     Serie/NF         Cliente   Envelope  NF Preco de Venda      Quant.  Descto  Valor Total       Impostos        Vendedor    Custo Medio    Custo Medio    Impostos    Venda Liq. "
		Else
			cCabec1    	:= STR0155
			cCabec2    	:= STR0156
		EndIf
		cTitulo 		:= cTitulo + " - " + STR0176 + " - " + STR0102
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Ordem do Relatorio conforme a Selecao                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If 		aReturn[8]==1
	cOrdem	:= "DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_COD"			//"DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_COD+TRB_GRUPO"
ElseIf 	aReturn[8]==2
	cOrdem	:=	 "DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_GRUPO"		//"DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_GRUPO+TRB_COD"
ElseIf 	aReturn[8]==3
	cOrdem   := "TRB_VENDED+DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_COD"
ElseIf 	aReturn[8]==4
	cOrdem	:= "DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_CLIENT+TRB_LOJA+TRB_COD"
ElseIf 	aReturn[8]==5
	cOrdem	:= "DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_SERIE+TRB_NOTA"
ElseIf 	aReturn[8]==6
	cOrdem	:= "TRB_VENDED+DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_GRUPO"		//"TRB_VENDED+DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_GRUPO+TRB_COD"
ElseIf 	aReturn[8]==7
	cOrdem	:=	 "DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_VENDED+TRB_GRUPO"		//"DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_VENDED+TRB_GRUPO+TRB_COD"
ElseIf 	aReturn[8]==8
	cOrdem	:=	 "TRB_FILIAL+TRB_GRUPO+TRB_COD"		//Nova Ordem
ElseIf 	aReturn[8]==9
	cOrdem	:=	 "TRB_GRUPO+TRB_FILIAL"		//Nova Ordem
Else
	cOrdem	:= "DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_COD"			//"DTOS(TRB_EMISSA)+TRB_FILIAL+TRB_COD+TRB_GRUPO"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Indice, de Acordo com a Ordem Acima Escolhida                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIndex	:= CriaTrab(NIL,.F.)
IndRegua("TRB",cIndex,cOrdem,,,OemToAnsi(STR0016))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia Matriz para Acumular os Totais                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Posicoes na Matriz aTotais
// Coluna:	1-Qtd/2-Desc/3-Vlr Tot/4-Vlr Imp/5-Vlr Comis/6-Vlr CM/7-Lucro CM/8-Lucro Imp/
//				9-Vlr Liq/10-Transacoes/11-Envelopes/12-Qtdes Sem Envelopes/13-Vlr. Imp Incluido
// Linha:	1-Data/2-Filial/3-Produto/4-Grupo Produto/5-Vendedor/6-Cliente/7-Nota Fiscal/8-Total Geral
AADD(aTotais,{0,0,0,0,0,0,0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0,0,0,0,0,0,0})
AADD(aTotais,{0,0,0,0,0,0,0,0,0,0,0,0,0})

dbSelectArea("TRB")
SetRegua(TotalReg())
dbGoTop()

If	RecCount()	==	0
	MsgInfo(OemToAnsi(STR0131))	//	"Nao existem Dados para os Parametros Selecionados. Verifique."
	SET DEVICE TO SCREEN
	
	TRB->(DbCloseArea())	// Fecha Arquivo de Trabalho
	If !_lTop
	   Ferase(cIndex+OrdBagExt())
	   Ferase(cArqTRB)
	EndIf   
	
	dbSelectArea(_cAlias)
	dbSetOrder(_nOrdIni)
	dbGoto(_nRecno)
	
	Return
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia Processo de Impressao                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While !EOF()
	
	IncRegua()
	
	If lAbortPrint
		@nLin,00 PSAY OemToAnsi(STR0128)
		Exit
	Endif
	
	If nLin > 55
		Cabec(cTitulo,cCabec1,cCabec2,NomeProg,Tamanho,nTipo)
		nLin := pRow() + 2		//8
	Endif
	
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Relatorio Analitico                                                 ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If mv_par20 == 1 // Ordem: Data de Emissao / Filial / Produto

		If aReturn[8] == 1
			@ nlin,000 			PSAY DTOC(TRB->TRB_EMISSA)
			@ nlin,pCol()+1	PSAY TRB->TRB_FILIAL
			@ nlin,pCol()+1	PSAY Iif(!cPaisLoc $ "CHI|SAL",TRB->TRB_COD,LEFT(TRB->TRB_COD,8))
			@ nlin,pCol()+1	PSAY TRB->TRB_GRUPO
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDED
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDCA
			@ nlin,pCol()+1	PSAY TRB->TRB_SERIE+"/"+TRB->TRB_NOTA
			@ nlin,pCol()+1	PSAY TRB->TRB_CLIENT+Iif(!cPaisLoc $ "CHI|SAL","/","")+TRB->TRB_LOJA
		ElseIf aReturn[8] == 2
			@ nlin,000	PSAY DTOC(TRB->TRB_EMISSA)
			@ nlin,pCol()+1	PSAY TRB->TRB_FILIAL
			@ nlin,pCol()+1	PSAY TRB->TRB_GRUPO
			@ nlin,pCol()+1	PSAY Iif(!cPaisLoc $ "CHI|SAL",TRB->TRB_COD,LEFT(TRB->TRB_COD,8))
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDED
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDCA
			@ nlin,pCol()+1	PSAY TRB->TRB_SERIE+"/"+TRB->TRB_NOTA
			@ nlin,pCol()+1	PSAY TRB->TRB_CLIENT+Iif(!cPaisLoc $ "CHI|SAL","/","")+TRB->TRB_LOJA
		ElseIf aReturn[8] == 3
			@ nlin,000     	PSAY TRB->TRB_VENDED
			@ nlin,pCol()+1	PSAY DTOC(TRB->TRB_EMISSA)
			@ nlin,pCol()+1	PSAY TRB->TRB_FILIAL
			@ nlin,pCol()+1	PSAY Iif(!cPaisLoc $ "CHI|SAL",TRB->TRB_COD,LEFT(TRB->TRB_COD,8))
			@ nlin,pCol()+1	PSAY TRB->TRB_GRUPO
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDCA
			@ nlin,pCol()+1	PSAY TRB->TRB_SERIE+"/"+TRB->TRB_NOTA
			@ nlin,pCol()+1	PSAY TRB->TRB_CLIENT+Iif(!cPaisLoc $ "CHI|SAL","/","")+TRB->TRB_LOJA
		ElseIf aReturn[8] == 4
			@ nlin,000     	PSAY DTOC(TRB->TRB_EMISSA)
			@ nlin,pCol()+1	PSAY TRB->TRB_FILIAL
			@ nlin,pCol()+1	PSAY TRB->TRB_CLIENT+Iif(!cPaisLoc $ "CHI|SAL","/","")+TRB->TRB_LOJA
			@ nlin,pCol()+1	PSAY Iif(!cPaisLoc $ "CHI|SAL",TRB->TRB_COD,LEFT(TRB->TRB_COD,8))
			@ nlin,pCol()+1	PSAY TRB->TRB_GRUPO
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDED
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDCA
			@ nlin,pCol()+1	PSAY TRB->TRB_SERIE+"/"+TRB->TRB_NOTA
		ElseIf aReturn[8] == 5
			@ nlin,000			PSAY DTOC(TRB->TRB_EMISSA)
			@ nlin,pCol()+1	PSAY TRB->TRB_FILIAL
			@ nlin,pCol()+1	PSAY TRB->TRB_SERIE+"/"+TRB->TRB_NOTA
			@ nlin,pCol()+1	PSAY Iif(!cPaisLoc $ "CHI|SAL",TRB->TRB_COD,LEFT(TRB->TRB_COD,8))
			@ nlin,pCol()+1	PSAY TRB->TRB_GRUPO
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDED
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDCA
			@ nlin,pCol()+1	PSAY TRB->TRB_CLIENT+Iif(!cPaisLoc $ "CHI|SAL","/","")+TRB->TRB_LOJA
		ElseIf aReturn[8] == 6
			@ nlin,000     	PSAY TRB->TRB_VENDED
			@ nlin,pCol()+1	PSAY DTOC(TRB->TRB_EMISSA)
			@ nlin,pCol()+1	PSAY TRB->TRB_FILIAL
			@ nlin,pCol()+1	PSAY TRB->TRB_GRUPO
			@ nlin,pCol()+1	PSAY Iif(!cPaisLoc $ "CHI|SAL",TRB->TRB_COD,LEFT(TRB->TRB_COD,8))
			@ nlin,pCol()+1	PSAY TRB->TRB_SERIE+"/"+TRB->TRB_NOTA
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDCA
			@ nlin,pCol()+1	PSAY TRB->TRB_CLIENT+Iif(!cPaisLoc $ "CHI|SAL","/","")+TRB->TRB_LOJA
		ElseIf aReturn[8] == 7
			@ nlin,000			PSAY DTOC(TRB->TRB_EMISSA)
			@ nlin,pCol()+1	PSAY TRB->TRB_FILIAL
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDED
			@ nlin,pCol()+1	PSAY TRB->TRB_GRUPO
			@ nlin,pCol()+1	PSAY Iif(!cPaisLoc $ "CHI|SAL",TRB->TRB_COD,LEFT(TRB->TRB_COD,8))
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDCA
			@ nlin,pCol()+1	PSAY TRB->TRB_SERIE+"/"+TRB->TRB_NOTA
			@ nlin,pCol()+1	PSAY TRB->TRB_CLIENT+Iif(!cPaisLoc $ "CHI|SAL","/","")+TRB->TRB_LOJA
		ElseIf aReturn[8] == 8
			@ nlin,000 		PSAY TRB->TRB_FILIAL
			@ nlin,pCol()+1	PSAY TRB->TRB_GRUPO
			@ nlin,pCol()+1	PSAY DTOC(TRB->TRB_EMISSA)
			@ nlin,pCol()+1	PSAY Iif(!cPaisLoc $ "CHI|SAL",TRB->TRB_COD,LEFT(TRB->TRB_COD,8))
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDED
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDCA
			@ nlin,pCol()+1	PSAY TRB->TRB_SERIE+"/"+TRB->TRB_NOTA
			@ nlin,pCol()+1	PSAY TRB->TRB_CLIENT+Iif(!cPaisLoc $ "CHI|SAL","/","")+TRB->TRB_LOJA
		ElseIf aReturn[8] == 9
			@ nlin,000 		PSAY TRB->TRB_GRUPO
			@ nlin,pCol()+1	PSAY TRB->TRB_FILIAL
			@ nlin,pCol()+1	PSAY DTOC(TRB->TRB_EMISSA)
			@ nlin,pCol()+1	PSAY Iif(!cPaisLoc $ "CHI|SAL",TRB->TRB_COD,LEFT(TRB->TRB_COD,8))
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDED
			@ nlin,pCol()+1	PSAY TRB->TRB_VENDCA
			@ nlin,pCol()+1	PSAY TRB->TRB_SERIE+"/"+TRB->TRB_NOTA
			@ nlin,pCol()+1	PSAY TRB->TRB_CLIENT+Iif(!cPaisLoc $ "CHI|SAL","/","")+TRB->TRB_LOJA
		EndIf
		
		@ nlin,pCol()+1	PSAY	TRB->TRB_ENVELO
		@ nlin,pCol()+1	PSAY	TRB->TRB_TIPO
		@ nlin,pCol()+1	PSAY	TRB->TRB_PRCVEN	    Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_PRCVEN"),PesqPict("SD2","D2_PRCVEN",10))
		@ nlin,pCol()+1	PSAY	TRB->TRB_QUANT		Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_QUANT"),PesqPict("SD2","D2_QUANT",10))
		@ nlin,pCol() 	PSAY	TRB->TRB_PERDESC	Picture	"@E 999.99"		//PesqPict("SD2","D2_DESC")  -- CORRIGIDO POIS QUANDO E FEITA A DEVOLUCAO DE UMA
		//VENDA COM DESCONTO > 10% O VALOR NEGATIVO ESTA SAINDO COMO **,**
		@ nlin,pCol()+1	PSAY	TRB->TRB_TOTAL  	Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
		
		Do Case
			Case cPaisLoc == "BRA"
				@ nlin,pCol()+1	PSAY	(TRB->TRB_VALICM + TRB->TRB_VALIPI)		Picture	PesqPict("SD2","D2_TOTAL")
			Case cPaisLoc $ "CHI|SAL"
			   If !_lTop
				  @ nlin,pCol()+1	PSAY	TRB->TRB_VALIVD		Picture	PesqPict("SD2","D2_TOTAL",14)				
				  @ nlin,pCol()+1	PSAY	TRB->TRB_VALIVI		Picture	PesqPict("SD2","D2_TOTAL",14)
			   Else 
			      _aImps  := Kxr040Imps(TRB->TRB_TES)
				  @ nlin,pCol()+1	PSAY	_aImps[1]		Picture	PesqPict("SD2","D2_TOTAL",14)				
				  @ nlin,pCol()+1	PSAY	_aImps[2]		Picture	PesqPict("SD2","D2_TOTAL",14)			   
			   EndIf	  
			Case cPaisLoc == "NIC"
			   If !_lTop
				  @ nlin,pCol()+1	PSAY	TRB->TRB_VALIVD		Picture	PesqPict("SD2","D2_TOTAL",14)				
			   Else 
			      _aImps  := Kxr040Imps(TRB->TRB_TES)
				  @ nlin,pCol()+1	PSAY	_aImps[1]		Picture	PesqPict("SD2","D2_TOTAL",14)				
			   EndIf	  
			OtherWise
			   If !_lTop 
				  @ nlin,pCol()+1	PSAY	TRB->TRB_VALIVI     Picture	PesqPict("SD2","D2_TOTAL",14)
			   Else 
			      _aImps  := Kxr040Imps(TRB->TRB_TES)
			      @ nlin,pCol()+1	PSAY	_aImps[2]       Picture	PesqPict("SD2","D2_TOTAL",14)
			   EndIf	  
		EndCase
		
		@ nlin,pCol()+1	PSAY	(TRB->TRB_TOTAL*TRB->TRB_COMISS)/100		Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
		@ nlin,pCol()+1	PSAY	TRB->TRB_CUSTO1	Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
		
		If	mv_par09 == 1	// Considera Comissao no Lucro?
			@ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100) Picture Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
			
			Do Case
				Case cPaisLoc == "BRA"
					@ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALICM + TRB->TRB_VALIPI)  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100) Picture PesqPict("SD2","D2_TOTAL")
				Case cPaisLoc $ "CHI|SAL"
				   If !_lTop
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVD + TRB->TRB_VALIVI)  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100) Picture PesqPict("SD2","D2_TOTAL",14)
				   Else
				      @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[1] + _aImps[2])  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100) Picture PesqPict("SD2","D2_TOTAL",14)
				   EndIf	  
				Case cPaisLoc $ "VEN|GUA|NIC"
				   If !_lTop
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVI)  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100) Picture PesqPict("SD2","D2_TOTAL",11)
				   Else 
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[2])  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100) Picture PesqPict("SD2","D2_TOTAL",11)				   
				   EndIf	  
				OtherWise
				   If !_lTop				
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVI)  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100) Picture PesqPict("SD2","D2_TOTAL",14)					
				   Else 
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[2])  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100) Picture PesqPict("SD2","D2_TOTAL",14)									   
				   EndIf	  
			EndCase
			
		Else
			@ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) 	Picture Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
			
			Do Case
				Case cPaisLoc == "BRA"
					@ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALICM + TRB->TRB_VALIPI)  	 Picture PesqPict("SD2","D2_TOTAL")
				Case cPaisLoc $ "CHI|SAL"
				   If !_lTop								  
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVD + TRB->TRB_VALIVI)  	 Picture PesqPict("SD2","D2_TOTAL",14)
				   Else 
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[1] + _aImps[2])  	 Picture PesqPict("SD2","D2_TOTAL",14)				   
				   EndIf	  
				Case cPaisLoc $ "VEN|GUA"
				   If !_lTop								  				
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVI)       Picture PesqPict("SD2","D2_TOTAL",11)
				   Else 
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[2])       Picture PesqPict("SD2","D2_TOTAL",11)				   
				   EndIf	  
				OtherWise
				   If !_lTop								  								
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVI)  	 Picture PesqPict("SD2","D2_TOTAL",14)					
				   Else
					  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[2])  	 Picture PesqPict("SD2","D2_TOTAL",14)									   
				   EndIf	  					   
			EndCase
			
		Endif
		
		Do Case
			Case cPaisLoc == "BRA"
				@ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - (TRB->TRB_VALICM + TRB->TRB_VALIPI)) 	Picture PesqPict("SD2","D2_TOTAL")
			Case cPaisLoc $ "CHI|SAL"
			   If !_lTop								  											
				  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - (TRB->TRB_VALIVD + TRB->TRB_VALIVI)) 	Picture PesqPict("SD2","D2_TOTAL",14)
			   Else 
				  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - (_aImps[1] + _aImps[2])) 	Picture PesqPict("SD2","D2_TOTAL",14)			   
			   EndIf	  
			Case cPaisLoc $ "VEN|GUA"
			   If !_lTop								  														
				  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - (TRB->TRB_VALIVI))   Picture PesqPict("SD2","D2_TOTAL",14)
			   Else 
				  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - (_aImps[2]))   Picture PesqPict("SD2","D2_TOTAL",14)			   
			   EndIf	  
			OtherWise
			   If !_lTop								  																	
				  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - (TRB->TRB_VALIVI)) 	Picture PesqPict("SD2","D2_TOTAL",14)				
			   Else 
				  @ nlin,pCol()+1 PSAY (TRB->TRB_TOTAL - (_aImps[2])) 	Picture PesqPict("SD2","D2_TOTAL",14)							   
			   EndIf	  
		EndCase
		
		nLin := nLin + 1
	ElseIf cPaisLoc != "BRA" .And. _lTop
	   _aImps  := Kxr040Imps(TRB->TRB_TES)	
	Endif
	
	VerNotas()	//	Verifica a Qtde de Notas Fiscais, para calculo de transacoes
	
	If	mv_par23	==	1	// Consid. Env Itm/Trn? = Sim
		VerEnvelo()		//	Verifica a Qtde de Envelopes, para calculo da Qtde de Itens
	Endif
	
	Totaliza(_aImps)	// Calcula Totais para as Quebras
	
	cFilAtu	:=	TRB->TRB_FILIAL
	dDatAtu	:=	TRB->TRB_EMISSA
	cProdAtu	:=	TRB->TRB_COD
	cNomProd	:=	TRB->TRB_DESCPR
	cGrupAtu	:=	TRB->TRB_GRUPO
	cNomGrup	:=	TRB->TRB_DESCGR
	cVendAtu	:=	TRB->TRB_VENDED
	cNomVend	:=	TRB->TRB_NOMVEN
	cCliAtu	:=	TRB->TRB_CLIENT+TRB->TRB_LOJA
	cNomCli	:=	TRB->TRB_DESCLI
	cNotaAtu :=	TRB->TRB_SERIE+TRB->TRB_NOTA
	
	dbSkip()
	
	VerQuebra("")	// Verifica se deve ocorrer alguma Quebra de Relatorio
	
End

VerQuebra("GERAL")	// Imprime o Total Geral do Relatorio

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

TRB->(DbCloseArea())	// Fecha Arquivo de Trabalho
If !_lTop
	Ferase(cIndex+OrdBagExt())
	Ferase(cArqTRB)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Totaliza º Autor ³ Kelly Christine    º Data ³  18/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Totaliza Totais para Quebra.                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Totaliza(_aImps)

Local	N

// Posicoes na Matriz aTotais
// Coluna:	1-Qtd/2-Desc/3-Vlr Tot/4-Vlr Imp/5-Vlr Comis/6-Vlr CM/7-Lucro CM/8-Lucro Imp/
//				9-Vlr Liq/10-Transacoes/11-Envelopes/12-Qtdes Sem Envelopes/13-Vlr. Imp Incluido
// Linha:	1-Data/2-Filial/3-Produto/4-Grupo Produto/5-Vendedor/6-Cliente/7-Nota Fiscal/8-Total Geral

For N:= 1 To	8
	aTotais[N,1]	:=	aTotais[N,1] + TRB->TRB_QUANT
	aTotais[N,2]	:=	aTotais[N,2] + TRB->TRB_PERDESC
	aTotais[N,3]	:=	aTotais[N,3] + TRB->TRB_TOTAL
	
	Do Case
		Case cPaisLoc == "BRA"
			aTotais[N,4]	:=	aTotais[N,4] + (TRB->TRB_VALICM + TRB->TRB_VALIPI)
		Case cPaisLoc $ "CHI|SAL|NIC"
		   If !_lTop
			  aTotais[N,4]	 :=	aTotais[N,4] + TRB->TRB_VALIVD
			  aTotais[N,13]  :=	aTotais[N,13] + TRB->TRB_VALIVI
		   Else 
			  aTotais[N,4]	 :=	aTotais[N,4] + _aImps[1]
			  aTotais[N,13]  :=	aTotais[N,13] + _aImps[2]
		   EndIf	  
		OtherWise
		   If !_lTop		
			  aTotais[N,13]:=	aTotais[N,13] + TRB->TRB_VALIVI
		   Else 
			  aTotais[N,13]:=	aTotais[N,13] + _aImps[2]		   
		   EndIf	  			   
	EndCase
	
	aTotais[N,5]	:=	aTotais[N,5] + (TRB->TRB_TOTAL*TRB->TRB_COMISS)/100
	aTotais[N,6]	:=	aTotais[N,6] + TRB->TRB_CUSTO1
	
	If	mv_par09 == 1	// Considera Comissao no Lucro?
		aTotais[N,7]	:=	aTotais[N,7] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100)
		
		Do Case
			Case cPaisLoc == "BRA"
				aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALICM + TRB->TRB_VALIPI)  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100)
			Case cPaisLoc $ "CHI|SAL"
			   If !_lTop   
				  aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVD + TRB->TRB_VALIVI)  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100)
			   Else 
				  aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[1] + _aImps[2])  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100)			   
			   EndIf	  
			OtherWise
			   If !_lTop   			
				  aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVI)  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100)
			   Else 
				  aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[2])  - ((TRB->TRB_TOTAL*TRB->TRB_COMISS)/100)			   
			   EndIf	  
		EndCase
		
	Else
		aTotais[N,7]	:=	aTotais[N,7] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1)
		
		Do Case
			Case cPaisLoc == "BRA"
				aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALICM + TRB->TRB_VALIPI)
			Case cPaisLoc $ "CHI|SAL"
			   If !_lTop
				  aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVD + TRB->TRB_VALIVI)
			   Else       
				  aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[1] + _aImps[2])			   
			   EndIf	  
			OtherWise
			   If !_lTop			
				  aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (TRB->TRB_VALIVI)
			   Else 
				  aTotais[N,8]	:=	aTotais[N,8] + (TRB->TRB_TOTAL - TRB->TRB_CUSTO1) - (_aImps[2])			   
			   EndIf	  
		EndCase
		
	Endif
	
	Do Case
		Case cPaisLoc == "BRA"
			aTotais[N,9]	:=	aTotais[N,9] + (TRB->TRB_TOTAL - (TRB->TRB_VALICM + TRB->TRB_VALIPI))
		Case cPaisLoc $ "CHI|SAL"
		   If !_lTop
			  aTotais[N,9]	:=	aTotais[N,9] + (TRB->TRB_TOTAL - (TRB->TRB_VALIVD + TRB->TRB_VALIVI))
		   Else 
			  aTotais[N,9]	:=	aTotais[N,9] + (TRB->TRB_TOTAL - (_aImps[1] + _aImps[2]))		   
		   EndIf	  
		OtherWise
		   If !_lTop		
			  aTotais[N,9]	:=	aTotais[N,9] + (TRB->TRB_TOTAL - (TRB->TRB_VALIVI))
		   Else
			  aTotais[N,9]	:=	aTotais[N,9] + (TRB->TRB_TOTAL - (_aImps[2]))		   
		   EndIf	  
	EndCase
	
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerQuebra º Autor ³ Kelly Christine    º Data ³  18/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica o Tipo de Quebra a Ser Realizada                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerQuebra(cParam)

Local	cTipo:=	cParam

If	cTipo $ "GERAL"
	Quebra("GERAL")
Else
	If aReturn[8] == 1
		If TRB->TRB_EMISSA <> dDatAtu
			//	Quebra("GRUPO")
			Quebra("PRODUTO")
			Quebra("FILIAL")
			Quebra("DATA")
		ElseIf TRB->TRB_FILIAL	<>	cFilAtu
			//	Quebra("GRUPO")
			Quebra("PRODUTO")
			Quebra("FILIAL")
		ElseIf TRB->TRB_COD		<>	cProdAtu
			//			Quebra("GRUPO")
			Quebra("PRODUTO")
			//		ElseIf TRB->TRB_GRUPO		<>	cGrupAtu
			//			Quebra("GRUPO")
		EndIf
	ElseIf aReturn[8] == 2
		If	TRB->TRB_EMISSA <> dDatAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			Quebra("FILIAL")
			Quebra("DATA")
		ElseIf TRB->TRB_FILIAL	<>	cFilAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			Quebra("FILIAL")
		ElseIf	TRB->TRB_GRUPO		<>	cGrupAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			//		ElseIf TRB->TRB_COD		<>	cProdAtu
			//			Quebra("PRODUTO")
		EndIf
	ElseIf aReturn[8] == 3
		If	TRB->TRB_VENDED <> cVendAtu
			Quebra("PRODUTO")
			Quebra("FILIAL")
			Quebra("DATA")
			Quebra("VENDEDOR")
		ElseIf TRB->TRB_EMISSA <> dDatAtu
			Quebra("PRODUTO")
			Quebra("FILIAL")
			Quebra("DATA")
		ElseIf TRB->TRB_FILIAL	<>	cFilAtu
			Quebra("PRODUTO")
			Quebra("FILIAL")
		ElseIf TRB->TRB_COD		<>	cProdAtu
			Quebra("PRODUTO")
		EndIf
	ElseIf aReturn[8] == 4
		If TRB->TRB_EMISSA <> dDatAtu
			Quebra("CLIENTE")
			Quebra("FILIAL")
			Quebra("DATA")
		ElseIf TRB->TRB_FILIAL	<>	cFilAtu
			Quebra("CLIENTE")
			Quebra("FILIAL")
		ElseIf TRB->TRB_CLIENT+TRB->TRB_LOJA	<>	cCliAtu
			Quebra("CLIENTE")
		EndIf
	ElseIf aReturn[8] == 5
		If TRB->TRB_EMISSA <> dDatAtu
			Quebra("NOTA")
			Quebra("FILIAL")
			Quebra("DATA")
		ElseIf TRB->TRB_FILIAL	<>	cFilAtu
			Quebra("NOTA")
			Quebra("FILIAL")
		ElseIf TRB->TRB_SERIE + TRB->TRB_NOTA 	<>	cNotaAtu
			Quebra("NOTA")
		EndIf
	ElseIf aReturn[8] == 6
		If TRB->TRB_VENDED <> cVendAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			Quebra("FILIAL")
			Quebra("DATA")
			Quebra("VENDEDOR")
		ElseIf TRB->TRB_EMISSA <> dDatAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			Quebra("FILIAL")
			Quebra("DATA")
		ElseIf TRB->TRB_FILIAL	<>	cFilAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			Quebra("FILIAL")
		ElseIf TRB->TRB_GRUPO		<>	cGrupAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			//		ElseIf TRB->TRB_COD		<>	cProdAtu
			//			Quebra("PRODUTO")
		EndIf
	ElseIf aReturn[8] == 7
		If TRB->TRB_EMISSA <> dDatAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			Quebra("VENDEDOR")
			Quebra("FILIAL")
			Quebra("DATA")
		ElseIf TRB->TRB_FILIAL	<>	cFilAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			Quebra("VENDEDOR")
			Quebra("FILIAL")
		ElseIf TRB->TRB_VENDED <> cVendAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			Quebra("VENDEDOR")
		ElseIf TRB->TRB_GRUPO		<>	cGrupAtu
			//			Quebra("PRODUTO")
			Quebra("GRUPO")
			//		ElseIf TRB->TRB_COD		<>	cProdAtu
			//			Quebra("PRODUTO")
		EndIf
	ElseIf aReturn[8] == 8
		If TRB->TRB_FILIAL <> cFilAtu
			Quebra("PRODUTO")
			Quebra("GRUPO")
			Quebra("FILIAL")
		ElseIf TRB->TRB_GRUPO	<>	cGrupAtu
			Quebra("PRODUTO")
			Quebra("GRUPO")
		ElseIf TRB->TRB_COD	<>	cProdAtu
			Quebra("PRODUTO")
		EndIf
	ElseIf aReturn[8] == 9
		If TRB->TRB_GRUPO <> cGrupAtu
			Quebra("FILIAL")
			Quebra("GRUPO")
		ElseIf TRB->TRB_FILIAL	<>	cFilAtu
			Quebra("FILIAL")
		EndIf
	Endif
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Quebra   º Autor ³ Kelly Christine    º Data ³  18/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Efetua as Quebras no Relatorio                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Quebra(cTipo)

Local	cTipoQuebra	:=	cTipo
Local	I,nPos,nCol,nCol2

// Posicoes na Matriz aTotais
// Coluna:	1-Qtd/2-Desc/3-Vlr Tot/4-Vlr Imp/5-Vlr Comis/6-Vlr CM/7-Lucro CM/8-Lucro Imp/
//				9-Vlr Liq/10-Transacoes/11-Envelopes/12-Qtdes Sem Envelopes
// Linha:	1-Data/2-Filial/3-Produto/4-Grupo Produto/5-Vendedor/6-Cliente/7-Nota Fiscal/8-Total Geral

If	cTipoQuebra	$	"DATA"
	nPos	:=	1
	@ nlin,000 		 PSAY	OemToAnsi(STR0021)	// "Total da Data :"
  	@ nlin,pCol()+1	PSAY	dDatAtu
	dDatAtu	:=	TRB->TRB_EMISSA
ElseIf	cTipoQuebra	$	"FILIAL"
	nPos	:=	2
	@ nlin,000 			PSAY	OemToAnsi(STR0020)	// "Total da Filial :"
	@ nlin,pCol()+1	PSAY	cFilAtu
	cFilAtu	:=	TRB->TRB_FILIAL
ElseIf	cTipoQuebra	$	"PRODUTO"
	nPos	:=	3
	@ nlin,000 			PSAY	OemToAnsi(STR0029) 	// "Total do Produto :"
	@ nlin,pCol()+1	PSAY	Alltrim(cProdAtu) + " - " + cNomProd
	cProdAtu	:=	TRB->TRB_COD
	cNomProd	:=	TRB->TRB_DESCPR
	If cPaisLoc $ "VEN|GUA"
		@ nLin,pCol()+23 PSAY " "
	EndIf
ElseIf  cTipoQuebra $   "GRUPO"
	nPos	:=	4
	@ nlin,000 			PSAY	OemToAnsi(STR0018)	//	"Total do Grupo de Produto:"
	@ nlin,pCol()+1	PSAY	cGrupAtu	+ " - " + cNomGrup
	cGrupAtu	:=	TRB->TRB_GRUPO
	cNomGrup	:=	TRB->TRB_DESCGR
	If cPaisLoc $ "VEN|GUA"
		@ nLin,pCol()+27 PSAY " "
	EndIf
ElseIf  cTipoQuebra $   "VENDEDOR"
	nPos	:=	5
	@ nlin,000 			PSAY	OemToAnsi(STR0019)	// "Total do Vendedor :"
	@ nlin,pCol()+1	PSAY	cVendAtu + " - " + cNomVend
	cVendAtu	:=	TRB->TRB_VENDED
	cNomVend	:=	TRB->TRB_NOMVEN
	If cPaisLoc $ "VEN|GUA"
		@ nLin,pCol()+21 PSAY " "
	EndIf
ElseIf  cTipoQuebra $   "CLIENTE"
	nPos	:=	6
	@ nlin,000 			PSAY	OemToAnsi(STR0023)	// "Total Cliente :"
	@ nlin,pCol()+1	PSAY	SUBST(cCliAtu,1,6) + "/" + SUBST(cCliAtu,7,2) + " - " + cNomCli
	cCliAtu	:=	TRB->TRB_CLIENT+TRB->TRB_LOJA
	cNomCli	:=	TRB->TRB_DESCLI
	If cPaisLoc $ "VEN|GUA"
		@ nLin,pCol()+42 PSAY " "
	EndIf
ElseIf  cTipoQuebra $   "NOTA"
	nPos	:=	7
	@ nlin,000 			PSAY	OemToAnsi(IIF(cPaisLoc=="SAL",STR0202,STR0045))	// "Total da Nota Fiscal :"
	If cPaisLoc $ "VEN|GUA"
		@ nlin,pCol()+1 PSAY    SUBST(cNotaAtu,1,3) + "/" + SUBST(cNotaAtu,4,10)
	Else
		@ nlin,pCol()+1 PSAY    SUBST(cNotaAtu,1,3) + "/" + SUBST(cNotaAtu,4,8)
	EndIf
	cNotaAtu	:=	TRB->TRB_SERIE+TRB->TRB_NOTA
	If cPaisLoc $ "VEN|GUA"
		@ nLin,pCol()+55 PSAY " "
	EndIf
ElseIf  cTipoQuebra $   "GERAL"
	nPos	:=	8
	@ nlin,000 			PSAY	OemToAnsi(STR0022)	// "Total Geral:"
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica e Totaliza as Medias de Vendas por Valor Total³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	cTipoQuebra	$	"DATA|FILIAL|GERAL"
	If cPaisLoc $ "CHI|SAL"
		nLin := nLin + 1
	Endif
	@ nlin,Iif(!cPaisLoc $ "CHI|SAL",024,000)   	PSAY 	OemToAnsi(STR0122)	//	"Medias de Vendas: "
	@ nlin,pCol()+1	PSAY 	OemToAnsi(STR0123)	//	"Vlr/Trn"
	@ nlin,pCol()+1	PSAY 	aTotais[nPos,3]		Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
	@ nlin,pCol()+1	PSAY 	"/"
	@ nlin,pCol()+1	PSAY 	aTotais[nPos,10]		Picture 	PesqPict("SD2","D2_QUANT",10)
	@ nlin,pCol()+1	PSAY 	"="
	@ nlin,pCol()+1	PSAY 	(aTotais[nPos,3]/aTotais[nPos,10])	Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
Endif

If     cPaisLoc == "BRA"
	nCol := 96 - pCol()
ElseIf cPaisLoc == "MEX"
	nCol := 99 - pCol()
ElseIf cPaisLoc $ "CHI|SAL"
	nCol := 86 - pCol()
ElseIf cPaisLoc $ "VEN|GUA"
	If cTipoQuebra $   "NOTA"
		nCol := 10 // 90
	Else
		nCol := 12 // 90
	EndIf
Else
	nCol := 08 // 99
EndIf

@ nlin,pCol()+nCol		PSAY aTotais[nPos,1]		Picture Iif(cPaisLoc == "BRA",PesqPict("SD2","D2_QUANT"),PesqPict("SD2","D2_QUANT",10))


//@ nlin,pCol()+1		PSAY aTotais[nPos,2]		Picture	PesqPict("SD2","D2_DESC")		//Nao sera totalizado o desconto
If cPaisLoc <> "BRA"		//Para reposicionar os campos apos o desconto
	nCol2 := 8
Else
	nCol2 := 7
EndIf
@ nlin,pCol()+nCol2  PSAY aTotais[nPos,3]		Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))

If cPaisLoc == "BRA" .or. cPaisLoc $ "CHI|SAL" .or. cPaisLoc $ "VEN|GUA"
	If !cPaisLoc $ "VEN|GUA"
		@ nlin,pCol()+1     PSAY aTotais[nPos,4]        Picture Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
	Else
		@ nlin,pCol()+1     PSAY aTotais[nPos,4]        Picture Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",11))
	EndIf
Endif

If cPaisLoc $ "CHI|SAL" .or. cPaisLoc == "MEX"
	@ nlin,pCol()+1		PSAY aTotais[nPos,13]		Picture	PesqPict("SD2","D2_TOTAL",14)
Endif

@ nlin,pCol()+1		PSAY aTotais[nPos,5]		Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
@ nlin,pCol()+1		PSAY aTotais[nPos,6]		Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
@ nlin,pCol()+1		PSAY aTotais[nPos,7]		Picture Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
If cPaisLoc $ "VEN|GUA"
	@ nlin,pCol()+1     PSAY aTotais[nPos,8]        Picture PesqPict("SD2","D2_TOTAL",11)
Else
	@ nlin,pCol()+1     PSAY aTotais[nPos,8]        Picture Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
EndIf
@ nlin,pCol()+1     PSAY aTotais[nPos,9]        Picture Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica e Totaliza as Medias de Vendas por Quantidade.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If	cTipoQuebra	$	"DATA|FILIAL|GERAL" .and.	mv_par23	==	1	// Consid. Env Itm/Trn = Sim
	nLin := nLin + 1
	@ nlin,Iif(!cPaisLoc $ "CHI|SAL",024,000)     	PSAY 	OemToAnsi(STR0122)	//	"Medias de Vendas: "
	@ nlin,pCol()+1	PSAY 	OemToAnsi(STR0124)	//	"Itm/Trn"
	@ nlin,pCol()+1	PSAY 	(aTotais[nPos,11]+aTotais[nPos,12])		Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
	@ nlin,pCol()+1	PSAY 	"/"
	@ nlin,pCol()+1	PSAY 	aTotais[nPos,10]		Picture 	PesqPict("SD2","D2_QUANT",10)

	@ nlin,pCol()+1	PSAY 	"="
	@ nlin,pCol()+1	PSAY 	((aTotais[nPos,11]+aTotais[nPos,12])/aTotais[nPos,10])	Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
ElseIf	cTipoQuebra	$	"DATA|FILIAL|GERAL" .and.	mv_par23	==2	// Consid. Env Itm/Trn = Nao
	nLin := nLin + 1
	@ nlin,Iif(!cPaisLoc $ "CHI|SAL",024,000)     	PSAY 	OemToAnsi(STR0122)	//	"Medias de Vendas: "
	@ nlin,pCol()+1	PSAY 	OemToAnsi(STR0124)	//	"Itm/Trn"
	@ nlin,pCol()+1	PSAY 	aTotais[nPos,1]		Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
	@ nlin,pCol()+1	PSAY 	"/"
	@ nlin,pCol()+1	PSAY 	aTotais[nPos,10]		Picture 	PesqPict("SD2","D2_QUANT",10)

	@ nlin,pCol()+1	PSAY 	"="
	@ nlin,pCol()+1	PSAY 	(aTotais[nPos,1]/aTotais[nPos,10])	Picture	Iif(!cPaisLoc $ "CHI|SAL",PesqPict("SD2","D2_TOTAL"),PesqPict("SD2","D2_TOTAL",14))
Endif
nLin := nLin + 2

// Zera Totais para iniciar uma Nova Quebra
FOR I:=	1	To	13		// 12 Colunas
	aTotais[nPos,I]	:=	0
Next

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VerNotas º Autor ³ Kelly Christine    º Data ³  27/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica a Qtde de Notas para calculo de Transacoes.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerNotas()

Local	N

// Posicoes na Matriz aTotais
// Coluna:	1-Qtd/2-Desc/3-Vlr Tot/4-Vlr Imp/5-Vlr Comis/6-Vlr CM/7-Lucro CM/8-Lucro Imp/
//				9-Vlr Liq/10-Transacoes/11-Envelopes/12-Qtdes Sem Envelopes
// Linha:	1-Data/2-Filial/3-Produto/4-Grupo Produto/5-Vendedor/6-Cliente/7-Nota Fiscal/8-Total Geral

If	aTotais[1,10]	==	0	// Transacao por Data
	aNotaData :=	{}
Endif
If	aTotais[2,10]	==	0	// Transacao por Filial
	aNotaFil	 :=	{}
Endif
If	aTotais[8,10]	==	0	// Transacao para totalizador geral
	aNotaGer	 :=	{}
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cada Nota Fiscal corresponde a uma transacao!³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ASCAN(aNotaData,TRB->TRB_SERIE+TRB->TRB_NOTA) == 0  	//	Utilizado na Quebra por Data
	AADD(aNotaData,TRB->TRB_SERIE+TRB->TRB_NOTA)
EndIf
If ASCAN(aNotaFil,TRB->TRB_SERIE+TRB->TRB_NOTA) == 0		//	Utilizado na Quebra por Filial
	AADD(aNotaFil,TRB->TRB_SERIE+TRB->TRB_NOTA)
EndIf
If ASCAN(aNotaGer,TRB->TRB_SERIE+TRB->TRB_NOTA) == 0		//	Utilizado na Totalizacao Geral
	AADD(aNotaGer,TRB->TRB_SERIE+TRB->TRB_NOTA)
EndIf

aTotais[1,10]	:=	Len(aNotaData)   	// Transacao por Data
aTotais[2,10]	:=	Len(aNotaFil)  	// Transacao por Filial
aTotais[8,10]	:=	Len(aNotaGer) 		// Transacao para totalizador geral

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ VerEnveloº Autor ³ Kelly Christine    º Data ³  27/12/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica a Qtde de Notas para calculo de Transacoes.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VerEnvelo()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Para calculo das Medias de Vendas sao considerados os seguintes itens:                  ³
//³- Transacoes: Sao consideradas transacoes as Notas Fiscais de Saida. Portanto, cada NF  ³
//³  corresponde a uma transacao.                                                          ³
//³- Quantidades: Neste caso, considera-se o parametro MV_PAR23.                           ³
//³  - Se for = "Sim", cada envelope e' considerada somente como 1 (uma) quantidade, inde- ³
//³pendente do produto que estiver dentro deste envelope. Os demais produtos sao considera-³
//³dos as quantidades normais, D2_QUANT. Portanto, Qtde Envelopes + Qtde Outros Produtos.  ³
//³  - Se for = "Nao", sao consideradas as quantidades normais (D2_QUANT).                 ³
//³Solicitacao: Neiva - Kodak.                                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local	N

// Posicoes na Matriz aTotais
// Coluna:	1-Qtd/2-Desc/3-Vlr Tot/4-Vlr Imp/5-Vlr Comis/6-Vlr CM/7-Lucro CM/8-Lucro Imp/
//				9-Vlr Liq/10-Transacoes/11-Envelopes/12-Qtdes Sem Envelopes
// Linha:	1-Data/2-Filial/3-Produto/4-Grupo Produto/5-Vendedor/6-Cliente/7-Nota Fiscal/8-Total Geral

If	aTotais[1,11]	==	0	// Envelopes por Data
	aEnveloData	:=	{}
Endif
If	aTotais[2,11]	==	0	// Envelopes por Filial
	aEnveloFil 	:=	{}
Endif
If	aTotais[8,11]	==	0	// Envelopes para totalizador geral
	aEnveloGer 	:=	{}
Endif

If	!Empty(TRB->TRB_ENVELO)
	If ASCAN(aEnveloData,TRB->TRB_ENVELO) == 0  	//	Utilizado na Quebra por Data
		AADD(aEnveloData,TRB->TRB_ENVELO)
	EndIf
	If ASCAN(aEnveloFil,TRB->TRB_ENVELO) == 0  	//	Utilizado na Quebra por Filial
		AADD(aEnveloFil,TRB->TRB_ENVELO)
	EndIf
	If ASCAN(aEnveloGer,TRB->TRB_ENVELO) == 0  	//	Utilizado na Totalizacao Geral
		AADD(aEnveloGer,TRB->TRB_ENVELO)
	EndIf
	
	aTotais[1,11]	:=	Len(aEnveloData) 	// Envelopes por Data
	aTotais[2,11]	:=	Len(aEnveloFil)  	// Envelopes por Filial
	aTotais[8,11]	:=	Len(aEnveloGer) 	// Envelopes para totalizador geral
Else
	aTotais[1,12]	:=	aTotais[1,12] + TRB->TRB_QUANT
	aTotais[2,12]	:=	aTotais[2,12] + TRB->TRB_QUANT
	aTotais[8,12]	:=	aTotais[8,12] + TRB->TRB_QUANT
Endif

Return

Static Function NaoSelec(_cPar)
Local _lRet := .F.
If Empty(_cPar) .Or. Upper(Substr(_cPar,1,Max(3,Len(_cPar)))) == "ZZZ"
	_lRet := .T.
EndIf
Return(_lRet)

Static Function TotalReg()
Local _nRet := RecCount()
Local _nReg := 0

If _lTop
	dbGoTop()
	While !Eof()
		_nReg++
		dbSkip()
	End
	dbGoTop()
Endif
Return(Max(_nRet,_nReg))


Static Function QuerySql()

Local _cQuery  := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Altera o flag para codbase (dbf) caso seja devolucao.             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (mv_par10 == 2,_lTop := .F.,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa apenas quando o parametro for diferente de 2-Devolucoes. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (mv_par10 <> 2)

	_cQuery := "SELECT SD2.D2_FILIAL AS TRB_FILIAL, SD2.D2_EMISSAO AS TRB_EMISSA, SD2.D2_DOC AS TRB_NOTA,"
	_cQuery += "       SD2.D2_SERIE AS TRB_SERIE, SD2.D2_COD AS TRB_COD, SD2.D2_QUANT AS TRB_QUANT,"
	_cQuery += "       SD2.D2_UM AS TRB_UM, SD2.D2_PRUNIT AS TRB_PRUNIT, SD2.D2_PRCVEN AS TRB_PRCVEN,"
	_cQuery += "       SD2.D2_TOTAL AS TRB_TOTAL, SD2.D2_GRUPO AS TRB_GRUPO, SD2.D2_CUSTO1 AS TRB_CUSTO1,"
	_cQuery += "       SD2.D2_QTDEDEV AS TRB_QTDEDE, SD2.D2_VALDEV AS TRB_VALDEV, SD2.D2_COMIS1 AS TRB_COMISS,"
	_cQuery += "       SD2.D2_CLIENTE AS TRB_CLIENT, SD2.D2_LOJA AS TRB_LOJA, SD2.D2_ENVELO AS TRB_ENVELO,"
	_cQuery += "       SD2.D2_DESC AS TRB_PERDES, SD2.D2_DESCON AS TRB_VLRDES, SD2.D2_VALICM AS TRB_VALICM,"
	_cQuery += "       SD2.D2_VALIPI AS TRB_VALIPI, SF2.F2_VEND1 AS TRB_VENDED, SF2.F2_VEND2 AS TRB_VENDCA,"
	_cQuery += "       SF2.F2_TIPO AS TRB_TIPO, SA1.A1_NREDUZ AS TRB_DESCLI, SB1.B1_DESC AS TRB_DESCPR,"
	_cQuery += "       SBM.BM_DESC AS TRB_DESCGR, SA3.A3_NOME AS TRB_NOMVEN"
	If cPaisLoc != "BRA"
	   _cQuery += "       ,SD2.D2_TES AS TRB_TES, SD2.D2_VALIMP1 AS TRB_VLIMP1, SD2.D2_VALIMP2 AS TRB_VLIMP2, "
	   _cQuery += "       SD2.D2_VALIMP3 AS TRB_VLIMP3, SD2.D2_VALIMP4 AS TRB_VLIMP4, SD2.D2_VALIMP5 AS TRB_VLIMP5, "
	   _cQuery += "       SD2.D2_TIPODOC "    
	EndIf
	_cQuery += "   FROM"
	_cQuery += "       " + RetSqlName("SD2") + " SD2, " + RetSqlName("SF2") + " SF2, "
	_cQuery += "       " + RetSqlName("SB1") + " SB1, " + RetSqlName("SA1") + " SA1, "
	_cQuery += "       " + RetSqlName("SA3") + " SA3, " + RetSqlName("SBM") + " SBM, "
	_cQuery += "       " + RetSqlName("SF4") + " SF4"
	_cQuery += "   WHERE"
	_cQuery += "       (SD2.D2_FILIAL  = SF2.F2_FILIAL  AND SD2.D2_DOC = SF2.F2_DOC AND SD2.D2_SERIE = SF2.F2_SERIE AND SF2.D_E_L_E_T_ = ' ') AND"
	_cQuery += "       (SD2.D2_COD     = SB1.B1_COD     AND SB1.D_E_L_E_T_ = ' ' AND"
	If Empty(xFilial("SB1"))	//Verifica amarracao da filial
		_cQuery += " SB1.B1_FILIAL = '" + xFilial("SB1") + "' ) AND "
	Else
		_cQuery += " SB1.B1_FILIAL = SD2.D2_FILIAL ) AND "
	EndIf

	_cQuery += "       (SD2.D2_CLIENTE = SA1.A1_COD     AND SD2.D2_LOJA = SA1.A1_LOJA AND SA1.D_E_L_E_T_ = ' ' AND"
	If Empty(xFilial("SA1"))	//Verifica amarracao da filial
		_cQuery += " SA1.A1_FILIAL = '" + xFilial("SA1") + "' ) AND "
	Else
		_cQuery += " SA1.A1_FILIAL = SD2.D2_FILIAL ) AND "
	EndIf

	_cQuery += "       (SD2.D2_TES     = SF4.F4_CODIGO  AND SF4.D_E_L_E_T_ = ' ' AND"
	_cQuery += "        SF4.F4_FILIAL = '" + xFilial("SF4") + "' ) AND "
	_cQuery += "       (SBM.BM_GRUPO   = SB1.B1_GRUPO   AND SBM.D_E_L_E_T_ = ' ' AND"
	If Empty(xFilial("SBM"))	//Verifica amarracao da filial
		_cQuery += " SBM.BM_FILIAL = '" + xFilial("SBM") + "' ) AND "
	Else
		_cQuery += " SBM.BM_FILIAL = SD2.D2_FILIAL ) AND "
	EndIf

	_cQuery += "       (SF2.F2_VEND1   = SA3.A3_COD     AND SA3.D_E_L_E_T_ = ' ' AND"
	If Empty(xFilial("SA3"))	//Verifica amarracao da filial
		_cQuery += " SA3.A3_FILIAL = '" + xFilial("SA3") + "') AND "
	Else
		_cQuery += " SA3.A3_FILIAL = SD2.D2_FILIAL ) AND "
	EndIf

	If !NaoSelec(MV_PAR03) .And. !NaoSelec(MV_PAR04)
		_cQuery += "    SD2.D2_FILIAL  BETWEEN '" + MV_PAR03 + "' AND '" + MV_PAR04 + "' AND"
	EndIf
	_cQuery += "       SD2.D2_EMISSAO BETWEEN '" + DToS(MV_PAR01) + "' AND '" + DToS(MV_PAR02) + "' AND"
	If !NaoSelec(MV_PAR07) .And. !NaoSelec(MV_PAR08)
		_cQuery += "    SD2.D2_GRUPO   BETWEEN '" + MV_PAR07 + "' AND '" + MV_PAR08 + "' AND"
	EndIf
	If !NaoSelec(MV_PAR15) .And. !NaoSelec(MV_PAR16)
		_cQuery += "    SD2.D2_ENVELO  BETWEEN '" + MV_PAR15 + "' AND '" + MV_PAR16 + "' AND"
	EndIf
	If !NaoSelec(MV_PAR21) .And. !NaoSelec(MV_PAR22)
		_cQuery += "    SD2.D2_COD     BETWEEN '" + MV_PAR21 + "' AND '" + MV_PAR22 + "' AND"
	EndIf
	_cQuery += "       SD2.D2_DESC    BETWEEN "  + Str(MV_PAR18,12,4) + " AND " + Str(MV_PAR19,12,4) + " AND"
	If !NaoSelec(MV_PAR25) .And. !NaoSelec(MV_PAR26)
		_cQuery += "    SD2.D2_SERIE   BETWEEN '" + MV_PAR25 + "' AND '" + MV_PAR26 + "' AND"
	EndIf
	If !NaoSelec(MV_PAR05) .And. !NaoSelec(MV_PAR06)
		_cQuery += "    SD2.D2_VEND1   BETWEEN '" + MV_PAR05 + "' AND '" + MV_PAR06 + "' AND"
	EndIf
	If !NaoSelec(MV_PAR11) .And. !NaoSelec(MV_PAR12) .And. !NaoSelec(MV_PAR13) .And. !NaoSelec(MV_PAR14)
		_cQuery += "    SD2.D2_CLIENTE BETWEEN '" + MV_PAR11 + "' AND '" + MV_PAR13 + "' AND"
		_cQuery += "    SD2.D2_LOJA    BETWEEN '" + MV_PAR12 + "' AND '" + MV_PAR14 + "' AND"
	EndIf
	If !NaoSelec(MV_PAR27) .And. !NaoSelec(MV_PAR28)
		_cQuery += "    SA1.A1_ROTA    BETWEEN '" + MV_PAR27 + "' AND '" + MV_PAR28 + "' AND"
	EndIf

	If	MV_PAR24 == 1   // Imprime Somente Vendas
		_cQuery += "       SF4.F4_DUPLIC = 'S' AND"
	EndIf

	If	MV_PAR17 == 1
		_cQuery += "       SD2.D2_DESC > 0 AND"   //-- TRATAR MVPAR10 (1=SAIDA,2=DEV,3=AMBAS)
	EndIf

	If cPaisLoc != "BRA"
	   _cQuery += " SD2.D2_TIPODOC = '01' AND "    
	   If cPaisLoc $ "SAL|GUA|NIC"
	      _cQuery += " SD2.D2_BRINDE <> 'S' AND "    
	   EndIf
	EndIf
	_cQuery += "       SD2.D_E_L_E_T_ = ' ' ORDER BY "

	If aReturn[8]==1
		_cQuery += "TRB_EMISSA, TRB_FILIAL, TRB_COD"
	ElseIf 	aReturn[8]==2
		_cQuery += "TRB_EMISSA, TRB_FILIAL, TRB_GRUPO"
	ElseIf 	aReturn[8]==3
		_cQuery += "TRB_VENDED, TRB_EMISSA, TRB_FILIAL, TRB_COD"
	ElseIf 	aReturn[8]==4
		_cQuery += "TRB_EMISSA, TRB_FILIAL, TRB_CLIENT, TRB_LOJA, TRB_COD"
	ElseIf 	aReturn[8]==5
		_cQuery += "TRB_EMISSA, TRB_FILIAL, TRB_SERIE, TRB_NOTA"
	ElseIf 	aReturn[8]==6
		_cQuery += "TRB_VENDED, TRB_EMISSA, TRB_FILIAL, TRB_GRUPO"
	ElseIf 	aReturn[8]==7
		_cQuery += "TRB_EMISSA, TRB_FILIAL, TRB_VENDED, TRB_GRUPO"
	ElseIf 	aReturn[8]==8
		_cQuery += "TRB_FILIAL, TRB_GRUPO, TRB_COD"
	ElseIf 	aReturn[8]==9
		_cQuery += "TRB_GRUPO, TRB_FILIAL"
	Else
		_cQuery += "TRB_EMISSA, TRB_FILIAL, TRB_COD"
	EndIf

   _cQuery := ChangeQuery(_cQuery)

   // Executa query
   	TCQuery _cQuery New Alias "TRX"

   // Convercao
   TCSetField("TRX"		,"TRB_EMISSA"	,"D",8,0) 
   TCSetField("TRX"		,"TRB_TOTAL" 	,"N",14,2) 
   TCSetField("TRX"		,"TRB_QUANT"	,"N",11,2) 
   TCSetField("TRX"		,"TRB_PRUNIT"  	,"N",14,2) 
   TCSetField("TRX"		,"TRB_PRCVEN"  	,"N",14,2) 
   TCSetField("TRX"		,"TRB_CUSTO1"  	,"N",14,2) 
   TCSetField("TRX"		,"TRB_QTDEDEV" 	,"N",11,2) 
   TCSetField("TRX"		,"TRB_VALDEV"  	,"N",14,2) 
   TCSetField("TRX"		,"TRB_COMIS1"  	,"N",5,2) 
   TCSetField("TRX"		,"TRB_DESC"    	,"N",5,2) 
   TCSetField("TRX"		,"TRB_DESCON"  	,"N",12,2) 
   TCSetField("TRX"		,"TRB_VALICM"  	,"N",14,2) 
   TCSetField("TRX"		,"TRB_VALIPI"  	,"N",14,2) 
   TCSetField("TRX"		,"TRB_VALIMP1" 	,"N",14,2) 
   TCSetField("TRX"		,"TRB_VALIMP2" 	,"N",14,2) 
   TCSetField("TRX"		,"TRB_VALIMP3" 	,"N",14,2) 
   TCSetField("TRX"		,"TRB_VALIMP4" 	,"N",14,2) 
   TCSetField("TRX"		,"TRB_VALIMP5" 	,"N",14,2) 

   // Copia para arquivo DBF 
   Copy to &cArqTrb
   // Fecha Query
   TRX->(DbCloseArea())

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo temporario criado na funcao Kexr040.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbUseArea(.T.,"DBFCDX",cArqTrb+".DBF","TRB",.T.,.F.)

// Retorna
dbSelectArea("TRB")
TRB->(DbGoTop())

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Kxr040Impsº Autor ³ Fernando Machima   º Data ³  07/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Calcula os impostos variaveis para Top                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Kxr040Imps(_cTes)

Local aRet  := {0,0}  //Posicao 1 - Imposto discriminado  Posicao 2 - Imposto incluido
Local _aTesImpInf  := TesImpInf(_cTes)
Local nX

For nX := 1 to Len(_aTesImpInf)
   cCampo := Substr(_aTesImpInf[nX][2],10)  //Nome do campo onde grava os impostos
   cCampo := "TRB->TRB_VLIMP"+cCampo
   If _aTesImpInf[nX][3] == "1"
      aRet[1] += &(cCampo)
   ElseIf _aTesImpInf[nX][3] == "3"
      aRet[2] += &(cCampo)   
   EndIf
Next nX

Return (aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Kxr040Tempº Autor ³ Vanderlei Piasse   º Data ³  02/04/2004 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria arquivo temporario.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Kodak                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Kxr040Temp()

Local aTam := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Arquivo Temporario                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("D2_FILIAL");		AADD(aCampos,{"TRB_FILIAL"	  ,"C",aTam[1],aTam[2]}) // Filial
aTam:=TamSX3("D2_EMISSAO");	AADD(aCampos,{"TRB_EMISSA"   ,"D",aTam[1],aTam[2]}) // Data Emissao
aTam:=TamSX3("D2_DOC");			AADD(aCampos,{"TRB_NOTA"     ,"C",aTam[1],aTam[2]}) // Nota Fiscal
aTam:=TamSX3("D2_SERIE");		AADD(aCampos,{"TRB_SERIE"    ,"C",aTam[1],aTam[2]}) // Serie
aTam:=TamSX3("D2_COD");			AADD(aCampos,{"TRB_COD"		  ,"C",aTam[1],aTam[2]}) // Produto
aTam:=TamSX3("D2_QUANT");		AADD(aCampos,{"TRB_QUANT"    ,"N",aTam[1],aTam[2]}) // Quantidade
aTam:=TamSX3("D2_UM");			AADD(aCampos,{"TRB_UM"       ,"C",aTam[1],aTam[2]}) // Unidade
aTam:=TamSX3("D2_PRUNIT");		AADD(aCampos,{"TRB_PRUNIT"   ,"N",aTam[1],aTam[2]}) // Preco de Tabela
aTam:=TamSX3("D2_PRCVEN");		AADD(aCampos,{"TRB_PRCVEN"   ,"N",aTam[1],aTam[2]}) // Valor Unitario
aTam:=TamSX3("D2_TOTAL");		AADD(aCampos,{"TRB_TOTAL"    ,"N",aTam[1],aTam[2]}) // Total
aTam:=TamSX3("D2_GRUPO");		AADD(aCampos,{"TRB_GRUPO"    ,"C",aTam[1],aTam[2]}) // Grupo Produto
aTam:=TamSX3("D2_CUSTO1");		AADD(aCampos,{"TRB_CUSTO1"   ,"N",aTam[1],aTam[2]}) // Preco Custo
aTam:=TamSX3("D2_QTDEDEV");	AADD(aCampos,{"TRB_QTDEDE "  ,"N",aTam[1],aTam[2]}) // Quantidade Devolvida
aTam:=TamSX3("D2_VALDEV");		AADD(aCampos,{"TRB_VALDEV"   ,"N",aTam[1],aTam[2]}) // Valor Devolucao
aTam:=TamSX3("D2_COMIS1");		AADD(aCampos,{"TRB_COMISS"   ,"N",aTam[1]+1,aTam[2]}) // Comissao Vendedor
aTam:=TamSX3("D2_CLIENTE");	AADD(aCampos,{"TRB_CLIENT"   ,"C",aTam[1],aTam[2]}) // Codigo Cliente
aTam:=TamSX3("D2_LOJA");		AADD(aCampos,{"TRB_LOJA"  	  ,"C",aTam[1],aTam[2]}) // Loja do Cliente
aTam:=TamSX3("D2_ENVELO");		AADD(aCampos,{"TRB_ENVELO"   ,"C",aTam[1],aTam[2]}) // Envelope
aTam:=TamSX3("D2_DESC");		AADD(aCampos,{"TRB_PERDES"   ,"N",6,2}) // % Desconto
aTam:=TamSX3("D2_DESCON");		AADD(aCampos,{"TRB_VLRDES"   ,"N",aTam[1],aTam[2]}) // Vlr Desconto
aTam:=TamSX3("D2_VALICM");		AADD(aCampos,{"TRB_VALICM"   ,"N",aTam[1],aTam[2]}) // Vlr Icms
aTam:=TamSX3("D2_VALIPI");		AADD(aCampos,{"TRB_VALIPI"   ,"N",aTam[1],aTam[2]}) // Vlr Ipi
aTam:=TamSX3("F2_VEND1");		AADD(aCampos,{"TRB_VENDED"   ,"C",aTam[1],aTam[2]}) // Cod. Vendedor
aTam:=TamSX3("F2_VEND1");		AADD(aCampos,{"TRB_VENDCA"   ,"C",aTam[1],aTam[2]}) // Cod. Vendedor
aTam:=TamSX3("F2_TIPO");		AADD(aCampos,{"TRB_TIPO"     ,"C",aTam[1],aTam[2]}) // Tipo NF
aTam:=TamSX3("A1_NREDUZ");		AADD(aCampos,{"TRB_DESCLI"   ,"C",aTam[1],aTam[2]}) // Nome Fantasia Cliente
aTam:=TamSX3("B1_DESC");		AADD(aCampos,{"TRB_DESCPR"   ,"C",aTam[1],aTam[2]}) // Descricao Produto
aTam:=TamSX3("BM_DESC");		AADD(aCampos,{"TRB_DESCGR"   ,"C",aTam[1],aTam[2]}) // Descricao Grupo
aTam:=TamSX3("A3_NOME");		AADD(aCampos,{"TRB_NOMVEN"	  ,"C",aTam[1],aTam[2]}) // Nome do Vendedor
If cPaisLoc <> "BRA"
	aTam:=TamSX3("D2_VALIMP1"); AADD(aCampos,{"TRB_VALIVD"  ,"N",aTam[1],aTam[2]}) // Valor Impostos Discriminados
	aTam:=TamSX3("D2_VALIMP1"); AADD(aCampos,{"TRB_VALIVI"  ,"N",aTam[1],aTam[2]}) // Valor Impostos Incluidos
	aTam:=TamSX3("D2_TES");		 AADD(aCampos,{"TRB_TES"     ,"N",aTam[1],aTam[2]}) // TES
EndIf

Return(aCampos)
