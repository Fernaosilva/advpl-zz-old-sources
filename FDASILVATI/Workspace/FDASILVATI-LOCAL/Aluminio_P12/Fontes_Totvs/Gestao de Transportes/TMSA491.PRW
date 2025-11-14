#INCLUDE "FileIO.CH"
#INCLUDE "TMSA491.ch"
#INCLUDE "Protheus.ch"

Static lTM491DT6 := ExistBlock('TM491DT6')	//--Ponto de entrada apos a gravacao do Docto. de Transp. (DT6), gerado a partir do Docto. de Apoio
Static lTM491NAT := ExistBlock('TM491NAT')	//--Ponto de entrada para retornar um array com as Naturezas da fatura  
Static lTM491QBR := ExistBlock('TM491QBR')	//--Ponto de entrada para realizar a quebra da Fatura
Static lTM491MNT := ExistBlock('TM491MNT')	//--Ponto de entrada para manipular os Doctos. da Fatura
Static lTMFATFIL := ExistBlock("TMFATFIL")	//--Ponto de entrada para acrescentar condicoes de filtro na query de selecao dos Doctos.
Static lTM491CPO := ExistBlock('TM491CPO')	//--
Static lTM491CLI := ExistBlock('TM491CLI')	//--Ponto de entrada para retornar um array com as Naturezas da fatura por Cliente
Static lTM491TRV := ExistBlock("TM491TRV") //-- Ponto de entrada para tratamento da trava da geracao de doctos.
Static lTM491TIP := ExistBlock("TM491TIP") //-- Ponto de entrada para troca do tipo de faturamento
Static lTM491RISS:= ExistBlock("TM491RISS") //-- Ponto de entrada para alterar a regra de recolhimento do ISS
Static lDUISEROUT	//-- TMS11R145 - Serie Outra UF

//--Define as posicoes do array de faturas por cliente (aFatCli).
#DEFINE CLSEQ      2 // Sequencia por Fatura.
#DEFINE CLCOD      3 // Codigo do Cliente.
#DEFINE CLLOJA     4 // Loja do Cliente.
#DEFINE CLNOME     5 // Nome do Cliente.
#DEFINE CLVLFAT    6 // Valor da Fatura.
#DEFINE CLQTDMAX   7 // Qtde Maxima de CTRC por Fatura
#DEFINE CLVALMAX   8 // Valor Maximo da Fatura
#DEFINE CLCOND     9 // Condicao de Pagto da Fatura
#DEFINE CLFILDEB  10 // Filial de Debito
#DEFINE CLGRUPO   11 // Grupo de Produto
#DEFINE CLEST     12 // Estado de Quebra
#DEFINE CLDOCTMS  13 // Documento de Transporte
#DEFINE CLTIPTRA  14 // Tipo de Transporte
#DEFINE CLTIPFRE  15 // Tipo de Frete
#DEFINE CLCTRCENT 16 // CTRC Entregue ?
#DEFINE CLDATEMI  17 // Data de Emissao da Fatura
#DEFINE CLDOCTOS  18 // Documentos da Fatura.
#DEFINE CLSERVIC  19 // Servico
#DEFINE CLDESSRV  20 // Descricao do Servico
#DEFINE CLDTATE   21 // Data "Ate" da faixa do tipo de faturamento
#DEFINE CLTPFRDV  22 // Tipo de Frete utilizado na Devolucao Parcial

//--Define as posicoes do array de documentos da Fatura (aDocs)
#DEFINE CLDMARCA    1
#DEFINE CLDCODCLI   2
#DEFINE CLDLOJCLI   3
#DEFINE CLDGRPPRD   4
#DEFINE CLDESTDES   5
#DEFINE CLDUFQBR    6
#DEFINE CLDTPTRA    7
#DEFINE CLDTPFRE    8
#DEFINE CLDFILDOC   9
#DEFINE CLDDOC     10
#DEFINE CLDSERIE   11
#DEFINE CLDVALFAT  12
#DEFINE CLDACRESC  13
#DEFINE CLDDECRES  14
#DEFINE CLDVALFRE  15
#DEFINE CLDDATEMI  16
#DEFINE CLDRECNO   17
#DEFINE CLDDOCTMS  18
#DEFINE CLDDOCFAT  19
#DEFINE CLDFILDEB  20
#DEFINE CLDDATENT  21
#DEFINE CLDCNDPAG  22
#DEFINE CLDQTDCTR  23
#DEFINE CLDVALMAX  24
#DEFINE CLDDTEMIS  25
#DEFINE CLDVALTOT  26
#DEFINE CLDCLIQBR  27
#DEFINE CLDLOJQBR  28
#DEFINE CLDSERVIC  29
#DEFINE CLDDTATE   30
#DEFINE CLDCLIDES  31
#DEFINE CLDLOJDES  32
#DEFINE CLDSEPFRE  33
#DEFINE CLDTPFRDV  34 // Tipo de Frete utilizado na Devolucao Parcial
#DEFINE FTCLIREM   35
#DEFINE FTLOJREM   36
#DEFINE FTCLIDES   37
#DEFINE FTLOJDES   38
#DEFINE FTCLIDEV   39
#DEFINE FTLOJDEV   40
#DEFINE FTCDRORI   41
#DEFINE FTCDRDES   42
#DEFINE FTCDRCAL   43
#DEFINE FTCLICON   44
#DEFINE FTLOJCON   45
#DEFINE FTCLIDPC   46
#DEFINE FTLOJDPC   47

//--Define as posicoes do array de documentos da Fatura (aDoctos)
#DEFINE LADOCTOS	1
#DEFINE LAFILDOC	2
#DEFINE LADOC		3
#DEFINE LASERIE		4
#DEFINE LAVALTOT	5
#DEFINE LAACRESC	6
#DEFINE LADECRES	7
#DEFINE LAVALFAT	8
#DEFINE LACLDDATEMI	9
#DEFINE LAESTDES	10
#DEFINE LARECNO		11
#DEFINE LACLIDES	12
#DEFINE LADLOJDES	13
#DEFINE LACLIREM	14
#DEFINE LALOJREM	15
#DEFINE LACLIDES	16
#DEFINE LALOJDES	17
#DEFINE LACLIDEV	18
#DEFINE LALOJDEV	19
#DEFINE LATPFRE		20
#DEFINE LACDRORI	21
#DEFINE LACDRDES	22
#DEFINE LACDRCAL	23
#DEFINE LACLICON	24
#DEFINE LALOJCON	25
#DEFINE LACLIDPC	26
#DEFINE LALOJDPC	27

//--Utilizado pela rotina de geracao do SD2/SF2 (MaNfs2Nfs())
#DEFINE _VLRTIT_   01
#DEFINE _VLRIRRF_  02
#DEFINE _VLRINSS_  03
#DEFINE _VLRISS_   04
#DEFINE _VLRPIS_   05
#DEFINE _VLRCSLL_  06
#DEFINE _VLRCOFI_  07
#DEFINE _VLRFET_   08
#DEFINE _VLRIPI_   09
#DEFINE _VLRSOL_   10
#DEFINE _VLRMOE_   11
#DEFINE _VLRREA_   12

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA491  ³ Autor ³Patricia A. Salomao    ³ Data ³17.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera fatura com base nos paramentros selecionados.         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSA491()
Local aArea        := GetArea()
Local aAreaSE1     := SE1->( GetArea() )
Local nCntFor      := 0

Private cCadastro  := STR0001 //"Faturas a Receber por Documentos de Transporte"
Private aRotina    := MenuDef()

//-- Variaveis utilizadas pelo TMSA850 .. Nao Retirar !!!
Private nValorF    := 0
Private nQtdCtrc   := 0
Private nMoedFat   := 1

Private aMsgSch := {}
Private nTotFat := 0  // total de faturas geradas

//--Ajusta Help's de campos e da rotina:
AjustaHelp()

// Ajusta o dicionario para execucao via schedule
AjustaSx6()
AjustaSXB()
AjustaSxd()

If ExecSchedule()
	ConOut(">> TMSA491 "+STR0050+" - Filial "+cFilAnt+" - "+Dtoc(Date())+" "+Time())  // "Faturamento Automatico via Schedule"

	BatchProcess(cCadastro, STR0050 , "TMA490" , { || TMSA491Mnt(.F.) } , { || .F. } )  // "Faturamento Automatico via Schedule"

	// se o parametro nao esta definido, envia as mensagens para o console
	If Empty(GetMv("MV_FATMAIL",, "")) .and. Len(aMsgSch) > 0
		For nCntFor := 1 to Len(aMsgSch)
			ConOut(aMsgSch[nCntFor])
		Next
	EndIf

	// processo de envio de email para processamento via schedule
	TM491Mail()

	ConOut("<< TMSA491 "+STR0050+" - Filial "+cFilAnt+" - "+Dtoc(Date())+" "+Time())  // "Faturamento Automatico via Schedule"
Else

	MBrowse( ,,,,"SE1",,,,,, TMSA850Leg() )

EndIf

RestArea( aArea )
RestArea( aAreaSE1 )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491Mnt³ Autor ³ Patricia Antar Salomao³ Data ³17.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Manutencao da Geracao de Fatura                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSA491Mnt(lHelp)
Local aSays     := {}
Local aButtons  := {}
Local nOpca     := 0
Local cNat      := '' //--Natureza da Fatura (Generico)
Local cNatRod   := '' //--Natureza da Fatura Transporte Rodoviario
Local cNatAer   := '' //--Natureza da Fatura Transporte Aereo
Local cNatFlu   := '' //--Natureza da Fatura Transporte Fluvial
Local lContinua := .T.
Local cPrfx     := ''
Local aArea     := GetArea()
Local aAreaSX5  := SX5->( GetArea() )
Local aAreaDT3  := DT3->( GetArea() )

Default lHelp   := .T.

Private cPrefix   := GetMv("MV_FATPREF",, "") // Prefixo da Fatura.
Private cTipo     := GetMv("MV_TIPFAT" ,, "") // Tipo da Fatura.
Private cMvSrvFat := GetMv("MV_SRVFAT" ,, "") // Servicos da Fatura

nTotFat := 0  // total de faturas geradas - criada na funcao TMSA491

If Empty(cPrefix)
	If ExecSchedule()
		AdicionaMsg(STR0051) // "Prefixo da fatura não informado no parâmetro MV_FATPREF"
	Else
		Help(" ", 1, "TMSA49003") //"Informe o prefixo da fatura MV_FATPREF"
	EndIf
	lContinua := .F.
EndIf

If ExistBlock("TM850PREF")
	cPrfx := ExecBlock("TM850PREF",.F.,.F.) //PE para manipular o prefixo da fatura
	If !Empty(cPrfx) .And. ValType(cPrfx) == "C"
		cPrefix := cPrfx
	EndIf
EndIf

SX5->(dbSetOrder(1))
If Empty(cTipo) .Or. !(SX5->(MsSeek(xFilial("SX5") + "05" + cTipo)))
	If ExecSchedule()
		AdicionaMsg(STR0062) // "Tipo da Fatura inválida no parâmetro MV_TIPFAT"
	Else
		Help(" ", 1, "TMSA49004") // "Tipo da Fatura invalida MV_TIPFAT"
	EndIf
	lContinua := .F.
EndIf

If DUO->(FieldPos("DUO_SEPSRV")) > 0 
	If Empty(GetMV("MV_CODCOMP",,""))
		If ExecSchedule()
			AdicionaMsg(STR0053) // "É necessário informar o código do componente de frete referente ao Veículo Dedicado"
		Else
			Help("", 1, "TMSA49104") //"E necessario informar o codigo do componente de frete referente ao Veiculo Dedicado"
		EndIf
		lContinua := .F.
	Else
		DT3->(DbSetOrder(1)) //--DT3_FILIAL+DT3_CODPAS
		If !DT3->(DbSeek(xFilial('DT3')+Left(GetMV("MV_CODCOMP",,""), Len(DT3->DT3_CODPAS))))
			If ExecSchedule()
				AdicionaMsg(STR0054) // "O componente informado no parâmetro 'MV_CODCOMP' não é um componente válido!"
			Else
				Help("", 1, "TMSA49105") //--"O componente informado no parâmetro 'MV_CODCOMP' não é um componente válido!"
			EndIf
			lContinua := .F.
		EndIf
	EndIf
	If lContinua .And. Empty(GetMV("MV_PROGEN",,"")) //--Produto Generico
		If ExecSchedule()
			AdicionaMsg(STR0055) // "E necessário indicar no parâmetro MV_PROGEN o código referente ao produto genérico"
		Else
			Help("", 1, "TMSA49103") //--E necessario indicar no parametro MV_PROGEN o codigo refereten ao produto generico
		EndIf
		lContinua := .F.
	EndIf
EndIf

//--Valida as Naturezas que serao utilizadas
If !TMSA491Nat(@cNat, @cNatRod, @cNatAer, @cNatFlu)
	AdicionaMsg(STR0068) // "Problemas nas naturezas. Verifique.") 
	lContinua := .F.
EndIf

If lContinua
	//--Se nao apresentou nenhuma
	//--inconsistencia, continua o
	//--processo...

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Variaveis utilizadas para parametros                            ³
	//³ MV_PAR01         // Tp. Faturamento De                          ³
	//³ MV_PAR02         // Tp. Faturamento Ate                         ³
	//³ MV_PAR03         // Cliente De                                  ³
	//³ MV_PAR04         // Loja De                                     ³
	//³ MV_PAR05         // Cliente De                                  ³
	//³ MV_PAR06         // Cliente Ate                                 ³
	//³ MV_PAR07         // Tipo de Frete = 1 = CIF 2 = FOB 3 = Ambos   ³
	//³ MV_PAR08         // Filial de Debito De                         ³
	//³ MV_PAR09         // Filial de Debito Ate                        ³
	//³ MV_PAR10         // Considera Titls Anteriores 1=Sim;2=Nao      ³
	//³ MV_PAR11         // Somente Titls Entregues 1=Sim;2=Nao         ³
	//³ MV_PAR12         // Tipo de Fatura                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	AjustaSx1("TMA490")

	Pergunte("TMA490", .F.)

	If ExecSchedule()
		nOpca := 1
	Else
		Pergunte("TMA490", .F.)
		Aadd( aSays, STR0010 )  //"Este programa ira gerar Faturas a Receber a partir dos Documentos de Transporte"
		Aadd( aButtons, { 5, .T., {|| Pergunte("TMA490", .T.)}}) //TMSA490Param()
		Aadd( aButtons, { 1, .T., {|o| nOpca := 1, o:oWnd:End()}})
		Aadd( aButtons, { 2, .T., {|o| o:oWnd:End()}})

		FormBatch( cCadastro, aSays, aButtons )
	EndIf

	If nOpca == 1
		If ExecSchedule()
			lEnd := .T.
			BatchProcess(cCadastro, STR0050 , "TMSA491THR" , { || TMSA491THR(.F.,cNat,cNatRod,cNatAer,cNatFlu) } , { || .F. } )  // "Faturamento Automatico via Schedule"
		Else
			TMSA491THR(.F.,cNat,cNatRod,cNatAer,cNatFlu)
		EndIf
	EndIf

EndIf

If Type("aMsgErr") <> "U"
	aMsgErr := {}
EndIf

RestArea( aArea )
RestArea( aAreaSX5 )
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491THR³ Autor ³SUSTENTACAO/N3-DL      ³ Data ³29.11.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Query para a geracao de Faturas                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSA491THR(lEnd,cNat,cNatRod,cNatAer,cNatFlu)
Local lTMSCTe   	:= SuperGetMv( "MV_TMSCTE", .F., .F. )		//-- Parametro do CT-e ativo.
Local lMV_TMSFMSG	:= SuperGetMv("MV_TMSFMSG", .F., .T. )
Local cAliasQRY		:= GetNextAlias()
Local cQuery		:= ''
Local nCntFor		:= 0
Local aMsgFat		:= {}

// variaveis da procedure com multiplas threads
Local nQtdThr		:= 0 // Quantidade de Threads previstas
Local nQtdMnt		:= 0 // Quantidade de Threads processadas pelo Monitoramento
Local nThreads		:= SuperGetMv("MV_TMSTHRE", , 0) // Numero de threads para processamento simultaneos
Local nCountThr		:= 0
Local aPrmQry		:= {} // Vetor com os parametros que serao utilizados para execucao da Query
Local aPrm491QRY	:= {} // Vetor contendo os parametros necessarios para a execucao da funcao TMSA491QRY
Local aJobThr		:= {} // Vetor contendo informacoes das Threads.
Local lThread		:= Iif( nThreads > 0, .T., .F.)
Local cJobFile		:= ""
Local cBarra		:= If(issrvunix(), "/", "\") 
Local cStartPath	:= cStartPath := GetSrvProfString("StartPath","") + If(Right(GetSrvProfString("StartPath",""),1) == cBarra,"",cBarra) // GetSrvProfString("Startpath","")
Local cJobThr		:= ""

If SubStr(cStartPath, Len(cStartPath), 1 ) != '\' .And. SubStr(cStartPath, Len(cStartPath), 1 ) != '/'
	cStartPath := cStartPath + '\'
EndIf

If lThread
	///////////////////////////////////////////////////
	// Definicao da quantidade de Threads /////////////
	///////////////////////////////////////////////////
	cQuery := "  SELECT DT6_FILDEB,DT6_CLIDEV,DT6_LOJDEV, COUNT(*) TOTREG "
	cQuery += "    FROM "+RetSqlName("DT6")+ " DT6 "
	cQuery += "    JOIN "+RetSqlName("DUY")+ " DUY "
	cQuery += "      ON DUY.DUY_FILIAL ='"+xFilial("DUY")+"'"
	cQuery += "     AND DUY.DUY_GRPVEN = DT6.DT6_CDRDES "
	cQuery += "     AND DUY.D_E_L_E_T_ = ' '"

	If lTMSCTe
		cQuery += "LEFT JOIN "+RetSqlName("DTP")+ " DTP "
		cQuery += " ON  DTP.DTP_FILORI=DT6.DT6_FILDOC "
		cQuery += " AND DTP.DTP_LOTNFC=DT6.DT6_LOTNFC "
		cQuery += " AND DTP.D_E_L_E_T_ = ' ' "
	EndIf

	cQuery += " LEFT JOIN "+RetSqlName("DUO")+ " DUO "
	cQuery += "   ON DUO.DUO_FILIAL ='"+xFilial("DUO")+"'"
	cQuery += "  AND DUO.DUO_CODCLI = DT6.DT6_CLIDEV"
	cQuery += "  AND DUO.DUO_LOJCLI = DT6.DT6_LOJDEV"
	cQuery += "  AND DUO.D_E_L_E_T_ = ' '"

	If ExistBlock("TMFATJOI")
		cRet :=	ExecBlock("TMFATJOI",.F.,.F., {cQuery, .F.})
		If Valtype(cRet)=="C"
			cQuery += cRet
		EndIf
	EndIf

	cQuery += "WHERE DT6.DT6_FILIAL ='"+xFilial("DT6")+"'"
	cQuery += "  AND DT6.DT6_CLIDEV BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR05+"'"
	cQuery += "  AND DT6.DT6_LOJDEV BETWEEN '"+MV_PAR04+"' AND '"+MV_PAR06+"'"
	cQuery += "  AND DT6.DT6_PREFIX ='"+Space(Len(DT6->DT6_PREFIX))+"'"
	cQuery += "  AND DT6.DT6_NUM    ='"+Space(Len(DT6->DT6_NUM))+"'"
	cQuery += "  AND DT6.DT6_TIPO   ='"+Space(Len(DT6->DT6_TIPO))+"'"
	cQuery += "  AND DT6.DT6_FILDEB BETWEEN '" + MV_PAR08 + "' AND '" + MV_PAR09 + "' "

	If lTMSCTe   // AUTORIZADO O USO DO CTE DT6_SITCTE = '2'
		cQuery += "	AND ((DT6.DT6_SITCTE = '2' AND DTP.DTP_TIPLOT = '3') OR "
		cQuery += "      (DT6.DT6_SITCTE = '1' AND DTP.DTP_TIPLOT = '3') OR "
		cQuery += "      (DT6.DT6_SITCTE = '4' AND DTP.DTP_TIPLOT = '3') OR "
		cQuery += "      (DTP.DTP_TIPLOT = '3' AND DT6.DT6_DOCTMS = '" + StrZero( 5, Len( DT6->DT6_DOCTMS ) ) + "') OR "    //--Nota Fiscal de Serv. de Transp.
		cQuery += "      (DTP.DTP_TIPLOT = '3' AND DT6.DT6_DOCTMS = '" + Replicate('D', Len( DT6->DT6_DOCTMS ) ) + "') OR " //--Nota Fiscal de Reentrega
		cQuery += "      (DTP.DTP_TIPLOT = '3' AND DT6.DT6_DOCTMS = '" + Replicate('F', Len( DT6->DT6_DOCTMS ) ) + "') OR " //--Nota Fiscal de Armazenagem
		cQuery += "      (DTP.DTP_TIPLOT = '3' AND DT6.DT6_DOCTMS = '" + Replicate('G', Len( DT6->DT6_DOCTMS ) ) + "') OR " //--Nota Fiscal de Complemento

		cQuery += "      (DT6.DT6_SITCTE = ' ' AND DTP.DTP_TIPLOT = '1') OR "
		cQuery += "      (DT6.DT6_SITCTE = '0' AND DTP.DTP_TIPLOT = '1') OR "

		cQuery += "      (DT6.DT6_SITCTE = '4' AND DTP.DTP_TIPLOT = '4') OR "
		cQuery += "      (DT6.DT6_SITCTE = '2' AND DTP.DTP_TIPLOT = '4'))"

	EndIf // ((AUTORIZADO O USO DO CTE e Lote Eletronico) ou (CTRC antigos e Lote Normal))

	//-- Verifica o tipo do frete
	If MV_PAR07 <> 3
		cQuery += "  AND DT6.DT6_TIPFRE = '"+Str(MV_PAR07,Len(DT6->DT6_TIPFRE))+"'"
	EndIf

	//-- Somente Titls Entregues
	If MV_PAR11 == 1
		cQuery += "  AND DT6.DT6_DATENT <> ' ' "
	EndIf

	If Empty(mv_par12) // nTipoDoc == 1 	//-- Documento normal
		cQuery += "  AND DT6.DT6_DOCTMS NOT IN ( '1', 'A', 'B', 'C', 'H', 'I', 'K', 'N', 'O' )"
	Else
		cQuery += "  AND DT6.DT6_DOCTMS = '"+Upper(Alltrim(mv_par12))+"'" //-- Documento de Apoio
		
		If MV_PAR12 $ "B|C|H|I|K|N|O"
			cQuery += "  AND DT6_FILDOC = '" + cFilAnt + "' "
		EndIf
		
	EndIf
	cQuery += "  AND DT6.DT6_MOEDA  = "+AllTrim(Str(nMoedFat,2,0))
	cQuery += "  AND DT6.DT6_SERIE <> 'PED'"

	//-- Nao permite FATURAR titulos que tenham solicitacoes de transferencias em aberto.
	cQuery += "  AND DT6.DT6_NUMSOL = ' '"
	cQuery += "  AND DT6.D_E_L_E_T_ = ' '"

	//-- Adiciona filtro do usuario
	If lTMFATFIL
		cRetPe := ExecBlock("TMFATFIL",.F.,.F., {cQuery, .F.})
		If Valtype(cRetPe) == "C"
			cQuery += cRetPe
		EndIf
	EndIf
	cQuery += " GROUP BY DT6_FILDEB, DT6_CLIDEV, DT6_LOJDEV "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQRY,.T.,.T.)

	nQtdThr := 0
	nCntFor := 0
	Do While (cAliasQRY)->(!Eof())
		nQtdThr += 1
		nCntFor += (cAliasQRY)->TOTREG
		aAdd(aPrmQry, {(cAliasQRY)->DT6_FILDEB, (cAliasQRY)->DT6_CLIDEV, (cAliasQRY)->DT6_LOJDEV, (cAliasQRY)->TOTREG, MV_PAR12})
		(cAliasQRY)->(DbSkip())
	EndDo

	(cAliasQRY)->(DbCloseArea())

	cAliasQRY := GetNextAlias()
	cQuery    := ''
	nCountThr := 0

	For nCntFor := 1 To nQtdThr

		// Informacoes do semaforo
		cJobFile := CriaTrab(Nil,.F.)
		cFilProc := FWGETCODFILIAL
		cJobThr  := "cThr" + aPrmQry[nCntFor, 1] + aPrmQry[nCntFor, 2] + aPrmQry[nCntFor, 3] + cJobFile
		cJobFile := cStartPath + cJobFile + ".job"

		// Inicializa variavel global de controle de thread
		PutGlbValue(cJobThr,"0")
		GlbUnLock()

		aAdd(aPrm491QRY,{ cEmpAnt, cFilAnt, lEnd, cNat, cNatRod, cNatAer, cNatFlu, cJobFile, lThread, dDataBase, cJobThr, aPrmQry[nCntFor] }) // Manter sempre o vetor " aPrmQry " na ultima posicao
		aAdd(aJobThr, {cJobThr, cJobFile, .T., .F., "", TIME(), TIME(), "", "", {}}) // Adiciona o nome do arquivo de Job no array aJobThr

		// Dispara thread para Stored Procedure
		StartJob("Tmsa491Qry",GetEnvServer(),.F./*MultiThread ou .T. Sequencial*/,aPrm491QRY, nCntFor)

		nCountThr -= nQtdMnt
		nCountThr += 1
		nQtdMnt   := 0
		Processa( {|| nQtdMnt  := TMSMONTTHR(@aJobThr, .F., nQtdThr, ,nThreads)}, STR0069, "", .F.) // "Monitoramento de Threads"
	Next nCntFor

	//-- Caso existam threads aguardando para serem instanciadas
	Processa( {|| nCountThr -= TMSMONTTHR(@aJobThr, .T., nQtdThr, ,nThreads)}, STR0069, "", .F.) // "Monitoramento de Threads"

	If lMV_TMSFMSG
		For nCntFor := 1 To Len(aJobThr)
			If Len(aJobThr[nCntFor, 10]) > 0
				aEval(aJobThr[nCntFor, 10],{|x| aAdd(aMsgFat, { x, "00", "" } )}) //-- Incluir Msgs retornadas do processamento das threads.
			EndIf
		Next nCntFor
		//-- Exibe mensagens finais
		If Len(aMsgFat) > 0
			TmsMsgErr( aMsgFat, STR0001 ) //"Faturas a Receber por Documentos de Transporte"
		EndIf
	EndIf

Else
	aAdd(aPrm491QRY,{ cEmpAnt, cFilAnt, lEnd, cNat, cNatRod, cNatAer, cNatFlu, "", lThread, , {} })
	TMSA491Qry(@aPrm491QRY, 1)
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491Qry³ Autor ³Patricia Antar Salomao ³ Data ³17.01.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Query para a geracao de Faturas                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Tmsa491Qry(aPrm491QRY, nPosPrm)
Local lTMTipFat    := ExistBlock("TMTIPFAT")
Local aAreaDT6     := {}
Local cAliasQRY    := ''
Local cQuery       := ''
Local cTipTra      := ''
Local cFlagEnt     := ''
Local cEstDest     := ''
Local cCodCli      := ''
Local cLojCli      := ''
Local cGrpProd     := ''
Local cCodServ     := ''
Local cCondPag     := ''
Local cChave       := ''
Local aChave       := {}
Local aTipFat      := {}
Local dDtaFilDe    := CToD('')
Local dDtaFilAte   := CToD('')
Local nMoedFat     := 1
Local lFatCli      := .T.
Local aCliErr      := {}
Local cCliDev      := ''
Local cLojDev      := ''
Local aCampos      := {}
//-- Variaveis do perfil do cliente
Local nQtdCTR      := 0
Local nValMax      := 0
Local cTipFat      := ''
Local cBasFat      := ''
Local cCpvEnt      := ''
Local cSepPro      := ''
Local cSepEst      := ''
Local cSepDoc      := ''
Local cSepTra      := ''
Local cSepFre      := ''
Local cSepRem      := ''
Local cSepEnt      := ''
Local lConsTitAnt  := .F.
Local dDtaEmissao  := Ctod('')
Local cCposUsr     := ''
Local cDocTms      := ''
Local cFilDeb      := ''
Local dBaseAux     := 0
Local cSepSrv      := ''
Local lSepServ     := .F.
Local aVFContr     := {}
Local aRetPe       := {}
Local nCntFor      := 0
Local lContinua    := .T.
Local lMostra      := (! ExecSchedule())  // controla a chamada pelo Schedule e nao mostra a tela de faturas neste caso
Local lTMSCTe      := .F. // SuperGetMv( "MV_TMSCTE", .F., .F. )		//-- Parametro do CT-e ativo. // VOLTAR
Local aPrmContr    := {} // Vetor com todos os parametros fornecidos a funcao TMSContrat
Local aPrmPerfil   := {} // Vetor com todos os parametros fornecidos a funcao TmsPerfil
Local cTipFatOld   := ''
Local aMsgFat      := {}
Local nHdThr       := 0
Local cEmp         := aPrm491QRY[nPosPrm,  1]
Local cFil         := aPrm491QRY[nPosPrm,  2]
Local lEnd         := aPrm491QRY[nPosPrm,  3]
Local cNat         := aPrm491QRY[nPosPrm,  4]
Local cNatRod      := aPrm491QRY[nPosPrm,  5]
Local cNatAer      := aPrm491QRY[nPosPrm,  6]
Local cNatFlu      := aPrm491QRY[nPosPrm,  7]
Local cJobFile     := aPrm491QRY[nPosPrm,  8]
Local cJobThr      := ""
Local cFilDB       := ""
Local cClDev       := ""
Local cLjDev       := ""
Local cTpDoc       := ""
Local lTM491FAT    := ExistBlock("TM491FAT")
Local lMayIUseDisk := .F.
Local lRet         := .F.
Local lFat         := .T.
Local cTipFatPE    := ""
Local aCliCalc     := {}
Local aContrato    := {}
Local lMostrouHelp := .F.
Local lCONTDOC	 := SuperGetMv("MV_CONTDOC",.F.,.F.) .And. FindFunction("TmsConTran") //--Parametro para controle de Transações da Viagem mod2,
					//-- o documento ficara locado até confirmar ou fechar a viagem impossibilitando o uso do documento por outras Estações.     


Default cNat       := ''
Default cNatRod    := ''
Default cNatAer    := ''
Default cNatFlu    := ''

Private cCliQbr		:= ''
Private cLojQbr		:= ''
Private lCliQbr		:= .F.
Private cTipFre		:= ''
Private cTipFreDv	:= ''
Private lSepNovo	:= .F.

Private cTipo      := '' // Tipo da Fatura.
Private cPrefix    := '' // Prefixo da Fatura.
Private aFatCli    := {} // Faturas por clientes.
Private aMsgErr    := {}
Private cDocFat    := ''
Private cDUYEST    := ''
Private cMarca     := '' //GetMark()
Private aDocs      := {}
Private lThread    := aPrm491QRY[nPosPrm, 9]

If lThread
	cJobThr := aPrm491QRY[nPosPrm, 11]
	cFilDB  := aPrm491QRY[nPosPrm, Len(aPrm491QRY[nPosPrm]), 1]
	cClDev  := aPrm491QRY[nPosPrm, Len(aPrm491QRY[nPosPrm]), 2]
	cLjDev  := aPrm491QRY[nPosPrm, Len(aPrm491QRY[nPosPrm]), 3]
	cTpDoc  := aPrm491QRY[nPosPrm, Len(aPrm491QRY[nPosPrm]), 5]
	// Verifica se o servidor de licensas esta ativado para usar o LockByName.
	// Lembrando que neste momento o ambiente ainda nao foi aberto nao selecionando a empresa corrente.
	// Nos demais pontos o 4o Parametro do LockByName nao eh passado para se ter o controle real de permissao de acesso a rotina.                                            ³
	lMayIUseDisk := ( LS_GETTOTAL(1)< 0 )
	If !LockByName(cJobThr,.F.,.F.,lMayIUseDisk )
		Return Nil
	EndIf

	// Apaga arquivo ja existente
	If File(cJobFile)
		fErase(cJobFile)
	EndIf

	// Criacao do arquivo de controle de jobs
	nHdThr := MSFCreate(cJobFile)

	// STATUS 1 - Iniciando execucao do Job
	PutGlbValue(cJobThr, "1")
	GlbUnLock()

	// Seta job para nao consumir licensas
	RpcSetType(3)

	// Seta job para empresa filial desejada
	RpcSetEnv( cEmp, cFil,,,'TMS')

	dDataBase:= aPrm491QRY[nPosPrm, 10]
EndIf

// VARIAVEIS //////////////////////////////////////////////////
Pergunte("TMA490", .F.)

cPrefix		:= SuperGetMv("MV_FATPREF",, "") // Prefixo da Fatura.

If ExistBlock("TM850PREF")
	cPrfx := ExecBlock("TM850PREF",.F.,.F.) //PE para manipular o prefixo da fatura
	If !Empty(cPrfx) .And. ValType(cPrfx) == "C"
		cPrefix := cPrfx
	EndIf
EndIf

cTipo		:= SuperGetMv("MV_TIPFAT" ,, "") // Tipo da Fatura.
aAreaDT6    := DT6->(GetArea())
cAliasQRY   := GetNextAlias()
lTMSCTe		:= SuperGetMv( "MV_TMSCTE", .F., .F. )		//-- Parametro do CT-e ativo.
lSepServ    := DUO->(FieldPos("DUO_SEPSRV") ) > 0
cMarca		:= GetMark()
lSepNovo    := Len ( RetSx3Box( Posicione("SX3", 2, "DUO_SEPREM", "X3CBox()" ),,, 1 ) ) > 3
dBaseAux    := dDataBase
lConsTitAnt := (MV_PAR10 == 1)
aCampos		:= {	{"DT6_FILDOC"	, PesqPict("DT6","DT6_FILDOC")},;
					{"DT6_DOC"		, PesqPict("DT6","DT6_DOC"   )},;
					{"DT6_SERIE"	, PesqPict("DT6","DT6_SERIE" )},;
					{"DT6_VALTOT"	, PesqPict("DT6","DT6_VALTOT")},;
					{"DT6_ACRESC"	, PesqPict("DT6","DT6_ACRESC")},;
					{"DT6_DECRES"	, PesqPict("DT6","DT6_DECRES")},;
					{"_SI_VALFAT"	, PesqPict("DT6","DT6_VALFRE")},;
					{"DT6_DATEMI"	, PesqPict("DT6","DT6_DATEMI")},;
					{"_SI_UFDEST"	, PesqPict("SA1","A1_EST"    )}}

DbSelectArea("DV0")
///////////////////////////////////////////////////////////////////

If lThread
	// STATUS 2 - Conexao efetuada com sucesso
	PutGlbValue(cJobThr, "2")
	GlbUnLock()
EndIf

//-- Apresenta campos do usuario
If lTM491CPO
	cCposUsr := ExecBlock('TM491CPO',.F.,.F., {1} )
	If ValType(cCposUsr) <> 'C'
		cCposUsr := ''
	EndIf
EndIf
cQuery := AllTrim(cCposUsr)

// Adiciona os campos que existirem no DT6 na matriz de campos a serem selecionados
aEval(aCampos,{|e| If(DT6->(FieldPos(e[1])) > 0 , cQuery += ","+AllTrim(e[1]), Nil)})

cQuery := "SELECT " + SubStr(cQuery,2) + ","
cQuery +=         "DT6_DOCTMS, DT6_TIPTRA, DT6_TIPFRE, DT6_VENCTO, DT6_DATEMI, DT6_DATENT, DT6_VALFRE, "
cQuery +=         "DT6_FILDEB, DT6_CLIDEV, DT6_LOJDEV, DT6_CLIREM, DT6_LOJREM, DT6_CLIDES, DT6_LOJDES, "
cQuery +=		  	 "DT6_CDRORI, DT6_CDRDES, DT6_CDRCAL, "
cQuery +=         "DT6_CLICON, DT6_LOJCON, DT6_CLICAL, DT6_LOJCAL, DT6_CLIDPC, DT6_LOJDPC, DT6_SERVIC, DT6.R_E_C_N_O_ NRECNO, "
cQuery +=         "DUY_EST UFQBR, DUO_CODCLI, DUO_LOJCLI, DUO_TIPFAT, DUO_QTDCTR, DUO_VALMAX, "
cQuery +=         "DUO_BASFAT, DUO_CPVENT, DUO_SEPPRO, DUO_SEPEST, DUO_SEPDOC, DUO_SEPTRA, DUO_SEPFRE, "
cQuery +=         "DT6_LOTCET, DT6_VALFAT, DUO_SEPREM, DUO_SEPENT, DT6_SERTMS, F2_TIPO "

If lSepServ
   cQuery += ", DUO_SEPSRV "
EndIf

cQuery += " FROM "+RetSqlName("DT6")+ " DT6 "

cQuery += " JOIN "+RetSqlName("DUY")+ " DUY "
cQuery += "   ON DUY.DUY_FILIAL ='"+xFilial("DUY")+"'"
cQuery += "  AND DUY.DUY_GRPVEN = DT6.DT6_CDRDES "
cQuery += "  AND DUY.D_E_L_E_T_ = ' '"

If lTMSCTe
	cQuery += " LEFT JOIN "+RetSqlName("DTP")+ " DTP "
	cQuery += "  ON  DTP.DTP_FILORI=DT6.DT6_FILDOC "
	cQuery += "  AND DTP.DTP_LOTNFC=DT6.DT6_LOTNFC "
	cQuery += "  AND DTP.D_E_L_E_T_ = ' ' "
EndIf

cQuery += " LEFT JOIN "+RetSqlName("DUO")+ " DUO "
cQuery += "   ON DUO.DUO_FILIAL ='"+xFilial("DUO")+"'"
cQuery += "  AND DUO.DUO_CODCLI = DT6.DT6_CLIDEV"
cQuery += "  AND DUO.DUO_LOJCLI = DT6.DT6_LOJDEV"
cQuery += "  AND DUO.D_E_L_E_T_ = ' '"

cQuery += " JOIN "+RetSqlName("SF2")+ " SF2 "
If !Empty(xFilial('SF2'))	//-- Arquivo SF2 criado em modo exclusivo
	cQuery += " ON  SF2.F2_FILIAL  = DT6.DT6_FILDOC"
Else
	cQuery += " ON  SF2.F2_FILIAL  = '"+xFilial("SF2")+"'"
EndIf
cQuery += "  AND SF2.F2_DOC = DT6.DT6_DOC"
cQuery += "  AND SF2.F2_SERIE = DT6.DT6_SERIE"
cQuery += "  AND SF2.D_E_L_E_T_ = ' '"

If ExistBlock("TMFATJOI")
	cRet := ExecBlock("TMFATJOI",.F.,.F., {cQuery, .F.})
	If Valtype(cRet)=="C"
		cQuery += cRet
	EndIf
EndIf

cQuery += "WHERE DT6.DT6_FILIAL ='"+xFilial("DT6")+"'"

If lThread
	cQuery += "  AND DT6.DT6_CLIDEV = '" + cClDev + "'"
	cQuery += "  AND DT6.DT6_LOJDEV = '" + cLjDev + "'"
	cQuery += "  AND DT6.DT6_PREFIX = '" + Space(Len(DT6->DT6_PREFIX)) + "'"
	cQuery += "  AND DT6.DT6_NUM    = '" + Space(Len(DT6->DT6_NUM)) + "'"
	cQuery += "  AND DT6.DT6_TIPO   = '" + Space(Len(DT6->DT6_TIPO)) + "'"
	cQuery += "  AND DT6.DT6_FILDEB = '" + cFilDB + "'"
	If Empty(cTpDoc) // nTipoDoc == 1 	//-- Documento normal
		cQuery += "  AND DT6.DT6_DOCTMS NOT IN ( '1', 'A', 'B', 'C', 'H', 'I', 'K', 'N', 'O' )"
	Else
		cQuery += "  AND DT6.DT6_DOCTMS = '"+Upper(Alltrim(cTpDoc))+"'" //-- Documento de Apoio 
		If cTpDoc $ "B|C|H|I|K|N|O"
			cQuery += "  AND DT6_FILDOC = '" + cFilAnt + "' "
		EndIf
	EndIf
Else
	cQuery += "  AND DT6.DT6_CLIDEV BETWEEN '" + MV_PAR03+"' AND '" + MV_PAR05+"'"
	cQuery += "  AND DT6.DT6_LOJDEV BETWEEN '" + MV_PAR04+"' AND '" + MV_PAR06+"'"
	cQuery += "  AND DT6.DT6_PREFIX ='" + Space(Len(DT6->DT6_PREFIX))+"'"
	cQuery += "  AND DT6.DT6_NUM    ='" + Space(Len(DT6->DT6_NUM))+"'"
	cQuery += "  AND DT6.DT6_TIPO   ='" + Space(Len(DT6->DT6_TIPO))+"'"
	cQuery += "  AND DT6.DT6_FILDEB BETWEEN '" + MV_PAR08 + "' AND '" + MV_PAR09 + "' "
	If Empty(mv_par12) // nTipoDoc == 1 	//-- Documento normal
		cQuery += "  AND DT6.DT6_DOCTMS NOT IN ( '1', 'A', 'B', 'C', 'H', 'I', 'K', 'N', 'O' )"
	Else
		cQuery += "  AND DT6.DT6_DOCTMS = '"+Upper(Alltrim(mv_par12))+"'" //-- Documento de Apoio 
		If mv_par12 $ "B|C|H|I|K|N|O"
			cQuery += "  AND DT6_FILDOC = '" + cFilAnt + "' "
		EndIf
	EndIf
EndIf

If lTMSCTe   // AUTORIZADO O USO DO CTE DT6_SITCTE = '2'
	cQuery += "	AND ((DT6.DT6_SITCTE = '2' AND DTP.DTP_TIPLOT = '3') OR (DT6.DT6_SITCTE = ' ' AND DTP.DTP_TIPLOT = '1')"
	cQuery += " OR   (DT6.DT6_SITCTE = '0' AND DTP.DTP_TIPLOT = '1') OR (DT6.DT6_SITCTE = '1' AND DTP.DTP_TIPLOT = '3')"
	cQuery += " OR   (DT6.DT6_SITCTE = '4' AND DTP.DTP_TIPLOT = '3') "
	cQuery += " OR   (DT6.DT6_SITCTE = '4' AND DTP.DTP_TIPLOT = '4') OR (DT6.DT6_SITCTE = '2' AND DTP.DTP_TIPLOT = '4'))"
EndIf // ((AUTORIZADO O USO DO CTE e Lote Eletronico) ou (CTRC antigos e Lote Normal))

//-- Verifica o tipo do frete
If MV_PAR07 <> 3
	cQuery += "  AND DT6.DT6_TIPFRE = '"+Str(MV_PAR07,Len(DT6->DT6_TIPFRE))+"'"
EndIf

//-- Somente Titls Entregues
If MV_PAR11 == 1
	cQuery += "  AND DT6.DT6_DATENT <> ' ' "
EndIf

cQuery += "  AND DT6.DT6_MOEDA  = "+AllTrim(Str(nMoedFat,2,0))
cQuery += "  AND DT6.DT6_SERIE <> 'PED'"
cQuery += " AND DT6.DT6_STATUS NOT IN ('9','C','B')"

//-- Nao permite FATURAR titulos que tenham solicitacoes de transferencias em aberto.
cQuery += "  AND DT6.DT6_NUMSOL = ' '"
cQuery += "  AND DT6.D_E_L_E_T_ = ' '"

//-- Adiciona filtro do usuario
If lTMFATFIL
	cRetPe := ExecBlock("TMFATFIL",.F.,.F., {cQuery, .F.})
	If Valtype(cRetPe) == "C"
		cQuery += cRetPe
	EndIf
EndIf

cQuery += " ORDER BY DT6_FILDEB,DT6_CLIDEV,DT6_LOJDEV,NRECNO"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQRY,.T.,.T.)

TCSetField(cAliasQRY,"DUO_QTDCTR","N",14,2)
TCSetField(cAliasQRY,"DUO_VALMAX","N",14,2)
TCSetField(cAliasQRY,"DT6_VALTOT","N",14,2)
TCSetField(cAliasQRY,"DT6_ACRESC","N",14,2)
TCSetField(cAliasQRY,"DT6_DECRES","N",14,2)
TCSetField(cAliasQRY,"DT6_VALFRE","N",14,2)
TCSetField(cAliasQRY,"DT6_DATEMI","D",08,0)
TCSetField(cAliasQRY,"DT6_DATENT","D",08,0)
TCSetField(cAliasQRY,"DT6_VENCTO","D",08,0)

Do While (cAliasQRY)->(!Eof())
	dDataBase:= dBaseAux
	cFilDeb  := (cAliasQRY)->DT6_FILDEB
	cCliDev  := (cAliasQRY)->DT6_CLIDEV
	cLojDev  := (cAliasQRY)->DT6_LOJDEV
	cTipFat  := Space(Len(DUO->DUO_TIPFAT))

	If Ascan(aCliErr,cCliDev+cLojDev) > 0
		(cAliasQRY)->(dbSkip())
		Loop
	EndIf

	SA1->( Dbsetorder(1))
	If SA1->( ! Dbseek(xFilial('SA1')+cCliDev+cLojDev))
		AAdd( aMsgErr, {STR0058 + "("+cCliDev+"/"+cLojDev+")", "04", "" } ) // "Problema de integridade: Codigo/Loja nao encontrado na tabela de clientes"	
		Aadd( aCliErr, cCliDev+cLojDev )
		(cAliasQRY)->(dbSkip())
		Loop
	EndIf

	If Len(aPrmPerfil) == 0
		aPerfil		:= TmsPerfil(cCliDev,cLojDev,,.F.,(cAliasQRY)->DT6_CLIREM,(cAliasQRY)->DT6_LOJREM,(cAliasQRY)->DT6_CLIDES,(cAliasQRY)->DT6_LOJDES)
	ElseIf (aPrmPerfil[1, 1] <> cCliDev) .Or. (aPrmPerfil[1, 2] <> cLojDev) .Or. (aPrmPerfil[1, 3] <> "") .Or. (aPrmPerfil[1, 4] <> .F.) .Or. (aPrmPerfil[1, 5] <> (cAliasQRY)->DT6_CLIREM) .Or. (aPrmPerfil[1, 6] <> (cAliasQRY)->DT6_LOJREM) .Or. (aPrmPerfil[1, 7] <> (cAliasQRY)->DT6_CLIDES) .Or. (aPrmPerfil[1, 8] <> (cAliasQRY)->DT6_LOJDES)
		aPrmPerfil	:= {}
		aPerfil		:= TmsPerfil(cCliDev,cLojDev,,.F.,(cAliasQRY)->DT6_CLIREM,(cAliasQRY)->DT6_LOJREM,(cAliasQRY)->DT6_CLIDES,(cAliasQRY)->DT6_LOJDES)
	EndIf

	If Len(aPrmPerfil) == 0
		// Armazenar os Parametros fornecidos a funcao TMSContrat
		aAdd(aPrmPerfil, {cCliDev, cLojDev, "", .F., (cAliasQRY)->DT6_CLIREM, (cAliasQRY)->DT6_LOJREM, (cAliasQRY)->DT6_CLIDES, (cAliasQRY)->DT6_LOJDES})
	EndIf

	If ( Len(aPerfil) > 0 .And. cCliDev+cLojDev == aPerfil[44]+aPerfil[45] ) .And. ;
		(cAliasQRY)->DUO_CODCLI != NIL .And. !Empty((cAliasQRY)->DUO_CODCLI) //-- Se tem perfil para o cliente devedor
		cTipFat := (cAliasQRY)->DUO_TIPFAT
		nQtdCTR := (cAliasQRY)->DUO_QTDCTR
		nValMax := (cAliasQRY)->DUO_VALMAX
		cBasFat := (cAliasQRY)->DUO_BASFAT
		cCpvEnt := (cAliasQRY)->DUO_CPVENT
		cSepPro := (cAliasQRY)->DUO_SEPPRO
		cSepEst := (cAliasQRY)->DUO_SEPEST
		cSepDoc := (cAliasQRY)->DUO_SEPDOC
		cSepTra := (cAliasQRY)->DUO_SEPTRA
		cSepFre := (cAliasQRY)->DUO_SEPFRE
		cSepRem := (cAliasQRY)->DUO_SEPREM
		cSepEnt := (cAliasQRY)->DUO_SEPENT
		If lSepServ
			cSepSrv := (cAliasQRY)->DUO_SEPSRV
		EndIf
	Else
		If Len(aPerfil) > 0
			cTipFat := aPerfil[07]
			nQtdCTR := aPerfil[11]
			nValMax := aPerfil[10]
			cBasFat := aPerfil[06]
			cCpvEnt := aPerfil[08]
			cSepPro := aPerfil[12]
			cSepEst := aPerfil[13]
			cSepDoc := aPerfil[17]
			cSepTra := aPerfil[14]
			cSepFre := aPerfil[15]
			cSepRem := aPerfil[21]
			cSepEnt := aPerfil[23]
			If lSepServ
				cSepSrv := (cAliasQRY)->DUO_SEPSRV
			EndIf
		Else
			AAdd( aMsgErr, {STR0012 + cCliDev + "/" + cLojDev, '04', "TMSA480" } ) //"Perfil do cliente não cadastrado! Cliente: "
			Aadd( aCliErr, cCliDev+cLojDev )
			(cAliasQRY)->(dbSkip())
			Loop
		EndIf
	EndIf

	If lTM491TIP
		cTipFatPE := ExecBlock("TM491TIP",.F.,.F.,{cCliDev,cLojDev,mv_par12})
		If !Empty(cTipFatPE) .And. ValType(cTipFatPE) == "C"
			cTipFat := cTipFatPE
		EndIf
	Endif
	
	If (cTipFat < MV_PAR01 .Or. cTipFat > MV_PAR02) .Or. !(cBasFat $ "2;3")
		Aadd( aCliErr, cCliDev+cLojDev )
		(cAliasQRY)->(dbSkip())
		Loop
	EndIf

	If lTMTipFat
		If Empty(cTipFat) // Tipo de Faturamento do perfil do Cliente
			aTipFat := ExecBlock("TMTIPFAT",.F.,.F.,{cCliDev,cLojDev,cFilDeb})
			If ValType(aTipFat) == "A" .And. ValType(aTipFat[1]) == "C" .And. ValType(aTipFat[2]) == "C"
				DUZ->(dbSetOrder(1))
				If !DUZ->(MsSeek(xFilial("DUZ")+aTipFat[1]))
					AAdd( aMsgErr, {STR0013 + AllTrim(aTipFat[1]) + STR0014 + cFilDeb + STR0015, "04", "" } ) //"O tipo de faturamento -"###"- para a filial de debito -"###"- informado pelo P.E. TMTIPFAT nao foi encontrado."
					Aadd( aCliErr, cCliDev+cLojDev )
					(cAliasQRY)->(dbSkip())
					Loop
				EndIf
				SE4->(dbSetOrder(1))
				If !SE4->(MsSeek(xFilial("SE4")+aTipFat[2]))
					AAdd( aMsgErr, {STR0016 + AllTrim(aTipFat[2]) + STR0014 + cFilDeb + STR0015, "04", "" } ) //"A condicao de pagamento -"### "- para a filial de debito -"###"- informado pelo P.E. TMTIPFAT nao foi encontrada."
					Aadd( aCliErr, cCliDev+cLojDev )
					(cAliasQRY)->(dbSkip())
					Loop
				EndIf
				cTipFat  := aTipFat[1]
				cCondPag := aTipFat[2]
			Else
				Help(" ", 1,"TMSA49007") //"Erro do retorno do P.E. TMTIPFAT"
				Return Nil
			EndIf
		Else
			cCondPag := Posicione('SA1',1,xFilial('SA1')+cCliDev+cLojDev,'A1_COND')
			If Empty(cCondPag)
				AAdd( aMsgErr, {STR0017 + cCliDev + "/" + cLojDev, '04', "" } ) //"Cadastrar condicao de pagamento para o cliente: "
				Aadd( aCliErr, cCliDev+cLojDev )
				(cAliasQRY)->(dbSkip())
				Loop
			EndIf
		EndIf
	Else
		If Empty(cTipFat)
			Aadd(aMsgErr,{STR0018 + cCliDev + "/" + cLojDev, '04', "" } ) //"Tipo de faturamento não cadastrado no perfil do cliente: "
			Aadd( aCliErr, cCliDev+cLojDev )
			(cAliasQRY)->(dbSkip())
			Loop
		EndIf
		cCondPag := Posicione('SA1',1,xFilial('SA1')+cCliDev+cLojDev,'A1_COND')
		If Empty(cCondPag)
			AAdd( aMsgErr, {STR0017 + cCliDev + "/" + cLojDev, '04', "" } ) //"Cadastrar condicao de pagamento para o cliente: "
			Aadd( aCliErr, cCliDev+cLojDev )
			(cAliasQRY)->(dbSkip())
			Loop
		EndIf
	EndIf

	TMSA491DtEmi(@dDtaFilDe, @dDtaFilAte, cTipFat, lConsTitAnt, @dDtaEmissao)
	dDataBase := dDtaEmissao

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se ja' existe algum usuario faturando este Cliente                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cChave := "FAT"+cFilDeb+cCliDev+cLojDev
	aAdd(aChave,"")
	lContinua := .T.
	//-- Ponto de entrada para definir regras de travamento de acesso exclusivo dos documentos / cliente / loja.
	If lTM491TRV
		aRetPe := ExecBlock("TM491TRV",.F.,.F., {cChave})
		If ValType(aRetPe) == "A"
			aChave := aClone(aRetPe)
		EndIf
	EndIf

	//-- tratamento da trava da geracao de doctos.
	//-- Parametros da Funcao LockByName() :
	//   1o - Nome da Trava
	//   2o - usa informacoes da Empresa na chave
	//   3o - usa informacoes da Filial na chave 
	For nCntFor := 1 To Len(aChave)
		If !LockByName(cChave+aChave[nCntFor],.T.,.F.)
			lContinua := .F.
			Exit
		EndIf
	Next nCntFor

	If !lContinua
		//-- Se Ja estiver reservado retorna .F. pois nao pode executar a Rotina
		AAdd(aMsgErr, {STR0019 + cCliDev + "/" + cLojDev + STR0020 , '04', "" } ) //"Nao foi gerada Fatura para o Cliente: "###", pois ja esta sendo gerada por outro usuario ..."
		Aadd( aCliErr, cCliDev+cLojDev )
		(cAliasQRY)->(dbSkip())
		Loop
	EndIf

	lFatCli := .F.
	Do While (cAliasQRY)->(!Eof()) .And. (cAliasQRY)->(DT6_FILDEB+DT6_CLIDEV+DT6_LOJDEV) == cFilDeb+cCliDev+cLojDev

		//-- Verifica se o lote foi entregue
		If cCpvEnt == StrZero(1,Len(DUO->DUO_CPVENT)) .And. Empty((cAliasQRY)->DT6_LOTCET)
			(cAliasQRY)->(dbSkip())
			Loop
		EndIf

		//-- Se a base de faturamento for por data de emissao, verifica se a mesma esta dentro do intervalo
		If cBasFat == StrZero(2,Len(DUO->DUO_BASFAT))
			If (cAliasQRY)->DT6_DATEMI < dDtaFilDe .Or. (cAliasQRY)->DT6_DATEMI > dDtaFilAte
				If lTM491FAT
					lRet :=  ExecBlock( "TM491FAT",.F.,.F., ;
						 {(cAliasQry)->DT6_FILDOC, (cAliasQry)->DT6_DOC, (cAliasQry)->DT6_SERIE, cBasFat} )
					If Valtype(lRet) <> "L"
						lRet :=  .F.
					EndIf
				EndIf
				If !lRet
					(cAliasQRY)->(dbSkip())
					Loop
				EndIf
			EndIf
		EndIf

		//-- Se a base de faturamento for por data de entrega, verifica se a mesma esta dentro do intervalo.
		If cBasFat == StrZero(3,Len(DUO->DUO_BASFAT))
			If (cAliasQRY)->DT6_DATENT < dDtaFilDe .Or. (cAliasQRY)->DT6_DATENT > dDtaFilAte
				If lTM491FAT
					lRet :=  ExecBlock( "TM491FAT",.F.,.F., ;
					{(cAliasQry)->DT6_FILDOC, (cAliasQry)->DT6_DOC, (cAliasQry)->DT6_SERIE, cBasFat} )
					If Valtype(lRet) <> "L"
						lRet :=  .F.
					EndIf
				EndIf
				If !lRet
					(cAliasQRY)->(dbSkip())
					Loop
				EndIf
			EndIf
		EndIf

		//-- Verifica se as faturas devem ser separadas por produto
		cGrpProd := ' '
		If cSepPro == StrZero(1,Len(DUO->DUO_SEPPRO))
			//-- Obtem o grupo do produto
			cGrpProd := Posicione("SB1",1,xFilial("SB1")+Posicione("DTC",3,xFilial("SB1")+;
			(cAliasQRY)->(DT6_FILDOC+DT6_DOC+DT6_SERIE),"DTC_CODPRO"),"B1_GRUPO")
		EndIf

		//-- Verifica se as faturas devem ser separadas por Servico
		cCodServ := ' '
		If lSepServ .And. cSepSrv == StrZero(1,Len(DUO->DUO_SEPSRV))
			//-- Obtem o servico
			cCodServ := (cAliasQRY)->DT6_SERVIC
		EndIf

		//-- Verifica se as faturas devem ser separadas por estado
		cEstDest := ' '
		If !Empty(cSepEst)
			//--  ("*") - Indica que deve ser gerada uma fatura por estado.
			cEstDest := Iif(((cAliasQRY)->UFQBR $ cSepEst) .Or. ("*" $ cSepEst),;
			(cAliasQRY)->UFQBR, ' ')
		EndIf

		cCodCli := (cAliasQRY)->DT6_CLIDEV
		cLojCli := (cAliasQRY)->DT6_LOJDEV

		cCliQbr := ''
		cLojQbr := ''
		lCliQbr := (cSepRem == StrZero(1,Len(DUO->DUO_SEPREM)))
		
		//-- Separa as faturas por: Tipo de frete FOB + Cliente remetente
		If lSepNovo
			If cSepRem == StrZero(1,Len(DUO->DUO_SEPREM)) .And. (cAliasQRY)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE))
				cCliQbr := (cAliasQRY)->DT6_CLIREM
				cLojQbr := (cAliasQRY)->DT6_LOJREM
			ElseIf cSepRem == StrZero(2,Len(DUO->DUO_SEPREM)) .And. (cAliasQRY)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE))
				cCliQbr := (cAliasQRY)->DT6_CLIDES
				cLojQbr := (cAliasQRY)->DT6_LOJDES
			ElseIf cSepRem == StrZero(3,Len(DUO->DUO_SEPREM)) .And. (cAliasQRY)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE))
				cCliQbr := (cAliasQRY)->DT6_CLICON
				cLojQbr := (cAliasQRY)->DT6_LOJCON
			ElseIf cSepRem == StrZero(4,Len(DUO->DUO_SEPREM)) .And. (cAliasQRY)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE))
				cCliQbr := (cAliasQRY)->DT6_CLICON
				cLojQbr := (cAliasQRY)->DT6_LOJCON
			ElseIf cSepRem == StrZero(5,Len(DUO->DUO_SEPREM)) .And. (cAliasQRY)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE))
				cCliQbr := (cAliasQRY)->DT6_CLIDPC
				cLojQbr := (cAliasQRY)->DT6_LOJDPC
			ElseIf cSepRem == StrZero(6,Len(DUO->DUO_SEPREM)) .And. (cAliasQRY)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE))
				cCliQbr := (cAliasQRY)->DT6_CLIDPC
				cLojQbr := (cAliasQRY)->DT6_LOJDPC
			EndIf
		Else
			If cSepRem == StrZero(1,Len(DUO->DUO_SEPREM)) .And. (cAliasQRY)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE))
				cCliQbr := (cAliasQRY)->DT6_CLIREM 
				cLojQbr := (cAliasQRY)->DT6_LOJREM
			EndIf
		EndIf
		If Empty(cCliQbr) .Or. Empty(cLojQbr)
			cCliQbr := (cAliasQRY)->DT6_CLIDEV
			cLojQbr := (cAliasQRY)->DT6_LOJDEV
		EndIf

		//-- Verifica se o tipo do documento esta contido nos tipos selecionados para separacao
		If ! Empty(mv_par12) // nTipoDoc <> 1 //-- Diferente de documento Normal
			cDocTms := (cAliasQRY)->DT6_DOCTMS
		Else
			cDocTms := If(AllTrim((cAliasQRY)->DT6_DOCTMS) $ cSepDoc .Or. "*" $ cSepDoc, (cAliasQRY)->DT6_DOCTMS, ' ')
		EndIf

		//-- Verifica se as faturas devem ser separadas por tipo de transporte
		cTipTra := ' '
		If cSepTra == StrZero(1,Len(DUO->DUO_SEPTRA)) .Or. ! Empty(mv_par12) // nTipoDoc <> 1 //-- Diferente de documento normal
			cTipTra := (cAliasQRY)->DT6_TIPTRA
		EndIf

		//-- Verifica se as faturas devem ser separadas por tipo de frete
		cTipFre := ' '
		If cSepFre == StrZero(1, Len(DUO->DUO_SEPFRE))
			cTipFre := (cAliasQRY)->DT6_TIPFRE
		EndIf

		//-- Verifica se as faturas devem ser separadas por CTRC Entregue / Nao Entregue
		cFlagEnt := ' '
		If cSepEnt == StrZero(1, Len(DUO->DUO_SEPENT)) 
			cFlagEnt := Iif(!Empty((cAliasQRY)->DT6_DATENT),STR0008,STR0009) //"Sim"###"Nao"
		EndIf

		cDocFat := ' '
		If ! Empty(mv_par12)  // nTipoDoc <> 1 //-- Diferente de documento normal
			cDocFat := Posicione("DUI",1,xFilial("DUI")+(cAliasQRY)->DT6_DOCTMS,"DUI_DOCFAT")
		EndIf						
		
		If !(cAliasQRY)->DT6_DOCTMS $ "2|3|5|6|7|8|9|E|J|L|P"
			// Checa se houve mudanca para algum parametro utilizado na chamada da funcao TMSContrat
			If Len(aPrmContr) == 0 
				aContrato	:= TMSContrat( cCliDev, cLojDev, (cAliasQRY)->DT6_DATEMI, (cAliasQRY)->DT6_SERVIC, .F., (cAliasQRY)->DT6_TIPFRE,,,,,,,,,,,.F.,(cAliasQRY)->DT6_CLICAL,(cAliasQRY)->DT6_LOJCAL, .T. )
			ElseIf (aPrmContr[1, 1] <> cCliDev) .Or. (aPrmContr[1, 2] <> cLojDev) .Or. (aPrmContr[1, 3] <>  (cAliasQRY)->DT6_DATEMI) .Or. (aPrmContr[1, 4] <> (cAliasQRY)->DT6_SERVIC) .Or. (aPrmContr[1, 5] <> .F.) .Or. (aPrmContr[1, 6] <> (cAliasQRY)->DT6_TIPFRE)
				aPrmContr	:= {}
				aContrato	:= TMSContrat( cCliDev, cLojDev, (cAliasQRY)->DT6_DATEMI, (cAliasQRY)->DT6_SERVIC, .F., (cAliasQRY)->DT6_TIPFRE,,,,,,,,,,,.F.,,,.T. )
			EndIf
			If Empty(aContrato)
				aCliCalc := TmsCliCalc( (cAliasQRY)->DT6_CLIREM, (cAliasQRY)->DT6_LOJREM, (cAliasQRY)->DT6_CLIDES, (cAliasQRY)->DT6_LOJDES, .F. )
				If !Empty(aCliCalc)
					aContrato	:= TMSContrat( aCliCalc[1], aCliCalc[2], (cAliasQRY)->DT6_DATEMI, (cAliasQRY)->DT6_SERVIC, .F., (cAliasQRY)->DT6_TIPFRE,,,,,,,,,,,.F.,,,.T. )
				EndIf
			EndIf
	
			If Len(aPrmContr) == 0
				// Armazenar os Parametros fornecidos a funcao TMSContrat
				aAdd(aPrmContr, {cCliDev, cLojDev, (cAliasQRY)->DT6_DATEMI, (cAliasQRY)->DT6_SERVIC, .F., (cAliasQRY)->DT6_TIPFRE})
			EndIf
	
			//-- Caso o tipo do servico for 'transporte' e uma Devolucao Parcial, procura o contrato invertido
			If Empty(aContrato)
				If (cAliasQRY)->DT6_SERTMS == StrZero(2,Len(DT6->DT6_SERTMS)) .And. (cAliasQRY)->DT6_DOCTMS ==StrZero(6,Len(DT6->DT6_DOCTMS))
					If (cAliasQRY)->DT6_TIPFRE == StrZero(2,Len(DT6->DT6_TIPFRE))   //FOB, Procura o contrato (CIF) para o destinatario
						cTipFreDv:= StrZero(1,Len(DT6->DT6_TIPFRE))
					EndIf
					If (cAliasQRY)->DT6_TIPFRE == StrZero(1,Len(DT6->DT6_TIPFRE))   //CIF, Procura o contrato (FOB) para o destinatario
						cTipFreDv:= StrZero(2,Len(DT6->DT6_TIPFRE))
					EndIf
	
					If Len(aPrmContr) == 0
						aContrato	:= TMSContrat( cCliDev, cLojDev, (cAliasQRY)->DT6_DATEMI, (cAliasQRY)->DT6_SERVIC, .F.,cTipFreDv,,,,,,,,,,,.F.,,,.T. )
					ElseIf (aPrmContr[1, 1] <> cCliDev) .Or. (aPrmContr[1, 2] <> cLojDev) .Or. (aPrmContr[1, 3] <>  (cAliasQRY)->DT6_DATEMI) .Or. (aPrmContr[1, 4] <> (cAliasQRY)->DT6_SERVIC) .Or. (aPrmContr[1, 5] <> .F.) .Or. (aPrmContr[1, 6] <> cTipFreDv)
						aPrmContr	:= {}
						aContrato	:= TMSContrat( cCliDev, cLojDev, (cAliasQRY)->DT6_DATEMI, (cAliasQRY)->DT6_SERVIC, .F.,cTipFreDv,,,,,,,,,,,.F.,,,.T. )
					EndIf
	
					If Len(aPrmContr) == 0
						// Armazenar os Parametros fornecidos a funcao TMSContrat
						aAdd(aPrmContr, {cCliDev, cLojDev, (cAliasQRY)->DT6_DATEMI, (cAliasQRY)->DT6_SERVIC, .F.,cTipFreDv})
					EndIf
				EndIf
			EndIf
		EndIf

		lFatCli := .T.
		lFat	 := .T.
		
		If Len(aContrato) > 0 .Or. (cAliasQRY)->DT6_DOCTMS $ "2|3|5|6|7|8|9|E|J|L|P"

			If Len(aContrato) > 0 .And. lSepServ .And. aContrato[1,29] == '1' .And. cSepSrv == StrZero(1,Len(DUO->DUO_SEPSRV))
				//--Verifica a configuracao do contrato
				//--em relacao ao valor fixo (Veiculo Dedicado):
				aVFContr := TMSA491VlrC( 	cCliDev, cLojDev, (cAliasQry)->DT6_TIPFRE , (cAliasQry)->DT6_SERVIC, dDtaFilAte, aContrato,''	)
			EndIf
			//-- Trava o registro que está sendo usado por outra estação
			If lCONTDOC 				
				If !TmsConTran((cAliasQry)->DT6_FILDOC + (cAliasQry)->DT6_DOC + (cAliasQry)->DT6_SERIE, .T.)				
					Help(' ', 1,'TMSA20054',, +" "+ STR0034 +":"+ (cAliasQry)->DT6_FILDOC +"-"+ (cAliasQry)->DT6_DOC  +"-"+ (cAliasQry)->DT6_SERIE,5,18)//-- Documento já está sendo usado por outra estação				
					lFat := .F.								
				EndIf								 					 
			EndIf		
			
			If lFat
				AADD( aDocs, {	cMarca,;								//1
								cCodCli,;								//2
								cLojCli,;								//3
								cGrpProd,;								//4
								(cAliasQRY)->UFQBR,;					//5
								cEstDest,;								//6
								cTipTra,;								//7
								(cAliasQry)->DT6_TIPFRE,;				//8
								(cAliasQry)->DT6_FILDOC,; 				//9
								(cAliasQry)->DT6_DOC,;	  				//10
								(cAliasQry)->DT6_SERIE,; 				//11
								If((cAliasQry)->DT6_VALFAT>0,(cAliasQry)->DT6_VALFAT,(cAliasQry)->DT6_VALTOT),;	//12
								(cAliasQry)->DT6_ACRESC,;				//13
								Iif(cSepSrv == StrZero(1,Len(DUO->DUO_SEPSRV)) .And. Len(aVFContr) > 0 .And. aVFContr[1] > 0,	(cAliasQry)->DT6_VALTOT,(cAliasQry)->DT6_DECRES),;	 //14
								(cAliasQry)->DT6_VALFRE,; 				//15
								(cAliasQry)->DT6_DATEMI,;				//16
								(cAliasQry)->NRECNO,;					//17
								cDocTMS,;			   					//18
								If(!Empty(cDocFat),cDocFat,cDocTMS),;	//19
								(cAliasQry)->DT6_FILDEB,;				//20
								cFlagEnt,;				  				//21
								cCondPag,;								//22
								nQtdCTR ,;								//23
								nValMax,;								//24
								dDtaEmissao,;							//25
								(cAliasQry)->DT6_VALTOT,;				//26
								cCliQbr,;								//27
								cLojQbr,;								//28
								cCodServ,;								//29
								dDtaFilAte,;							//30
								(cAliasQry)->DT6_CLIDES,;				//31
								(cAliasQry)->DT6_LOJDES,;				//32
								cTipFre,;								//33
								cTipFreDv,;								//34
								(cAliasQRY)->DT6_CLIREM,;				//35
								(cAliasQRY)->DT6_LOJREM,;				//36
								(cAliasQRY)->DT6_CLIDES,;				//37
								(cAliasQRY)->DT6_LOJDES,;				//38
								(cAliasQRY)->DT6_CLIDEV,;				//39
								(cAliasQRY)->DT6_LOJDEV,;				//40
								(cAliasQry)->DT6_CDRORI,;				//41
								(cAliasQry)->DT6_CDRDES,;				//42
								(cAliasQry)->DT6_CDRCAL,;				//43
								(cAliasQry)->DT6_CLICON,;				//44
								(cAliasQry)->DT6_LOJCON,;				//45
								(cAliasQry)->DT6_CLIDPC,;				//46
								(cAliasQry)->DT6_LOJDPC})				//47	
			EndIf											
		Else
			If AScan( aMsgErr, {|x| Right(x[1], Len(cCliDev+cLojDev)+1) $ cCliDev + '/' + cLojDev} ) == 0
				AAdd( aMsgErr, {STR0049 + ": " + cCliDev + '/' + cLojDev, '04', "" } ) //"Nao foi encontrado contrato para o cliente"
			EndIf
		EndIf

		dbSelectArea(cAliasQRY)
		dbSkip()
	EndDo

	If !lFatCli //-- Se Nao for faturar o Cliente
		For nCntFor := 1 To Len(aChave)
			UnLockByName(cChave+aChave[nCntFor],.T.,.F.) // Libera Lock
		Next nCntFor
	EndIf

EndDo
(cAliasQRY)->(dbCloseArea())

If ExecSchedule()
	// controle de mensagens de erro
	For nCntFor := 1 to Len(aMsgErr)
		AdicionaMsg(aMsgErr[nCntFor,1])
	Next
EndIf

If Empty(aDocs)
	AAdd( aMsgErr, {STR0021, '04', "" } ) //"Nao Existem dados para gerar a Fatura"
EndIf

If !Empty(aMsgErr) .And. ! ExecSchedule() .And. !lThread
	TmsMsgErr( aMsgErr )
EndIf

If ! Empty(aDocs)
	//-- Monta vetor de faturas (aFatCli)
	A491MntFat(aCampos, lMostra, cAliasQRY, cNat, cNatRod, cNatAer, cNatFlu, aChave, @aMsgFat)
EndIf

RestArea(aAreaDT6)

dDataBase := dBaseAux

If lThread
	// STATUS 3 - Processamento efetuado com sucesso
	PutGlbValue(cJobThr, "3")
	GlbUnLock()

	If Len(aMsgErr) > 0 .And. nHdThr > -1
		For nCntFor := 1 To Len(aMsgErr)
			fWrite(nHdThr, aMsgErr[nCntFor, 1] + CRLF)
		Next nCntFor
	EndIf

	fWrite(nHdThr, cClDev + " - " + cLjDev + " : " + SA1->A1_NOME + STR0065 + Str(Len(aMsgFat)) + CRLF)
	FClose(nHdThr)
	//-- Libera semaforo
	UnLockByName(cJobThr,.F.,.F.,lMayIUseDisk )
EndIf

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³a491MntFat³ Autor ³Patricia Antar Salomao ³ Data ³17.01.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Monta vetor contendo as faturas e seus documentos.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³a491MntFat()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - vetor contendo os campos que serao exibidos na tela ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA491                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function a491MntFat(aCampos, lMostra, cAliasTRB, cNat, cNatRod, cNatAer, cNatFlu, aChave, aMsgFat)

Local oDlg, oItem, oPanel, oVlrTot, cOpc
Local oOk       := LoadBitmap(GetResources(), "LBOK")
Local oNo       := LoadBitmap(GetResources(), "LBNO")
Local aButtons  := {}
Local cCodCli   := "" // Codigo do Cliente.
Local cLojCli   := "" // Loja do Cliente.
Local cChave    := ""
Local cNumSeq   := Replicate("0", 6) // Numero sequencial de fatura.
Local nQtdCTRC  := 0 // Quantidade de CTRC's por fatura.
Local nValMax   := 0 // Valor maximo da fatura
Local nCtrcFat  := 1 // Contador de CTRC's por fatura.
Local nOpcA     := 0
Local nValorFat := 0
Local nVlrTot   := 0
Local nX        := 0
Local nZ        := 0
Local nCntFor1  := 0
Local nCntFor2  := 0
Local aFatCli   := {}  // Faturas por clientes.
Local aLibCli   := {}
local aDocsUsr  := {}
Local lAAddDoc  := .F.
Local nLen      := Len(aDocs)
Local lRet      := .F.
Local lFat      := .F.
Local lSepServ  := DUO->(FieldPos("DUO_SEPSRV") ) > 0
Local cDescSrv  := ""
Local aRetPe    := {}
Local lProcessa := .F.
Local lMostrouHelp := .F.
Local lCONTDOC := SuperGetMv("MV_CONTDOC",.F.,.F.) .And. FindFunction("TmsConTran") //--Parametro para controle de Transações da Viagem mod2,
					//-- o documento ficara locado até confirmar ou fechar a viagem impossibilitando o uso do documento por outras Estações.

Default lMostra := .T.
Default cNat    := ''
Default cNatRod := ''
Default cNatAer := ''
Default cNatFlu := ''
Default aChave  := {}
Default aMsgFat := {}

Aadd(aButtons, {'PESQUISA',{|| Tmsa491Psq(@oItem,aFatCli) }, STR0047 })   	//'Pesquisa'
Aadd(aButtons, {"DESTINOS",{|| Tmsa491Det(aFatCli, oItem:nAt, aCampos, @nVlrTot, oVlrTot, cNat, cNatRod, cNatAer, cNatFlu) }, STR0022 , STR0022 }) //"Detalhar"
Aadd(aButtons, {'BMPUSER' ,{|| Tmsa491Cli(aFatCli, oItem:nAt) }, STR0023 , STR0024 }) //"Cadastro Cliente"

If lTM491MNT
	aDocsUsr := ExecBlock("TM491MNT",.F.,.F.,{aDocs})
	If ValType(aDocsUsr)=="A"
		aDocs := aClone(aDocsUsr)
		nLen  := Len(aDocs)
	EndIf
EndIf
If lSepServ
	aDocs := aSort( aDocs,,,{ |x,y|	x[CLDCODCLI]+x[CLDLOJCLI]+x[CLDCLIQBR]+x[CLDLOJQBR]+x[CLDFILDEB]+x[CLDGRPPRD]+x[CLDUFQBR]+x[CLDDOCTMS]+x[CLDTPTRA]+x[CLDSEPFRE]+x[CLDDATENT]+x[CLDSERVIC] < ;
										y[CLDCODCLI]+y[CLDLOJCLI]+y[CLDCLIQBR]+y[CLDLOJQBR]+y[CLDFILDEB]+y[CLDGRPPRD]+y[CLDUFQBR]+y[CLDDOCTMS]+y[CLDTPTRA]+y[CLDSEPFRE]+y[CLDDATENT]+y[CLDSERVIC]})	
Else
	aDocs := aSort( aDocs,,,{ |x,y|	x[CLDCODCLI]+x[CLDLOJCLI]+x[CLDCLIQBR]+x[CLDLOJQBR]+x[CLDFILDEB]+x[CLDGRPPRD]+x[CLDUFQBR]+x[CLDDOCTMS]+x[CLDTPTRA]+x[CLDSEPFRE]+x[CLDDATENT] < ;
										y[CLDCODCLI]+y[CLDLOJCLI]+y[CLDCLIQBR]+y[CLDLOJQBR]+y[CLDFILDEB]+y[CLDGRPPRD]+y[CLDUFQBR]+y[CLDDOCTMS]+y[CLDTPTRA]+y[CLDSEPFRE]+y[CLDDATENT]})	
EndIf

For nX := 1 To nLen
	
	cCodCli   := aDocs[nX][CLDCODCLI]
	cLojCli   := aDocs[nX][CLDLOJCLI]
	nCtrcFat  := 1
	cNumSeq   := Soma1( cNumSeq, 6)
	nValorFat := 0
	lAAddDoc  := .T.
	lFat      := .T.

	SA1->(dbSetOrder(1))
	SA1->(MsSeek(xFilial('SA1')+cCodCli+cLojCli))
	cNomCli   := SA1->A1_NOME

	//-- Obtem a quantidade Maxima de conhecimentos por fatura
	nQtdCTRC := Iif(aDocs[nX][CLDQTDCTR] > 0, aDocs[nX][CLDQTDCTR], Val(Replicate("9", TamSX3("DUO_QTDCTR")[1])))
	//-- Obtem o valor Maximo dos conhecimentos por fatura
	nValMax  := Iif(aDocs[nX][CLDVALMAX] > 0, aDocs[nX][CLDVALMAX], Val(Replicate("9", TamSX3("DUO_VALMAX")[1])))	

	If lSepServ .And. !Empty(aDocs[nX][CLDSERVIC])
		//-- Obtem a descricao do Servico.
		cDescSrv := SX5->( Posicione("SX5",1,xFilial("SX5")+"L4"+aDocs[nX,CLDSERVIC],"X5DESCRI()") )
		cChave   := aDocs[nX,CLDCODCLI]+aDocs[nX,CLDLOJCLI]+aDocs[nX,CLDCLIQBR]+aDocs[nX,CLDLOJQBR]+aDocs[nX,CLDFILDEB]+aDocs[nX,CLDGRPPRD]+aDocs[nX,CLDUFQBR]+aDocs[nX,CLDDOCTMS]+aDocs[nX,CLDTPTRA]+aDocs[nX,CLDSEPFRE]+aDocs[nX,CLDDATENT]+aDocs[nX,CLDSERVIC]
	Else
		cChave := aDocs[nX,CLDCODCLI]+aDocs[nX,CLDLOJCLI]+aDocs[nX,CLDCLIQBR]+aDocs[nX,CLDLOJQBR]+aDocs[nX,CLDFILDEB]+aDocs[nX,CLDGRPPRD]+aDocs[nX,CLDUFQBR]+aDocs[nX,CLDDOCTMS]+aDocs[nX,CLDTPTRA]+aDocs[nX,CLDSEPFRE]+aDocs[nX,CLDDATENT]
	EndIf
			//-- Trava o registro que está sendo usado por outra estação
	If lCONTDOC .And. !Empty(aDocs)				
		If !TmsConTran(aDocs[nX,CLDFILDOC]+ aDocs[nX,CLDDOC]+ aDocs[nX,CLDSERIE], .T.)				
			Help(' ', 1,'TMSA20054',, +" "+ STR0034 +":"+ aDocs[nX,CLDFILDOC] +"-"+ aDocs[nX,CLDDOC]  +"-"+ aDocs[nX,CLDSERIE],5,18)//-- Documento já está sendo usado por outra estação				
			lFat := .F.								
		EndIf								 					 
	EndIf	
	
	If lFat
		For nZ := nX to nLen
			IncProc()
			If lSepServ .And. !Empty(aDocs[nX][CLDSERVIC])
				If cChave <> aDocs[nZ,CLDCODCLI]+aDocs[nZ,CLDLOJCLI]+aDocs[nZ,CLDCLIQBR]+aDocs[nZ,CLDLOJQBR]+aDocs[nZ,CLDFILDEB]+aDocs[nZ,CLDGRPPRD]+aDocs[nZ,CLDUFQBR]+aDocs[nZ,CLDDOCTMS]+aDocs[nZ,CLDTPTRA]+aDocs[nZ,CLDSEPFRE]+aDocs[nZ,CLDDATENT]+aDocs[nZ,CLDSERVIC];
					 .Or. nCtrcFat > nQtdCTRC 
					Exit
				EndIf
			Else
				If cChave <> aDocs[nZ,CLDCODCLI]+aDocs[nZ,CLDLOJCLI]+aDocs[nZ,CLDCLIQBR]+aDocs[nZ,CLDLOJQBR]+aDocs[nZ,CLDFILDEB]+aDocs[nZ,CLDGRPPRD]+aDocs[nZ,CLDUFQBR]+aDocs[nZ,CLDDOCTMS]+aDocs[nZ,CLDTPTRA]+aDocs[nZ,CLDSEPFRE]+aDocs[nZ,CLDDATENT] ;
					.Or. nCtrcFat > nQtdCTRC
					Exit
				EndIf
			EndIf
			//-- Ponto de Entrada utilizado para quebra da fatura
			If lTM491QBR
				lRet := ExecBlock('TM491QBR',.F.,.F., {cAliasTRB})
				If ValType(lRet) == "L" .And. lRet
					Exit
				EndIf
			EndIf
	
			nPosFat := Ascan(aFatCli, {|x| x[CLSEQ] + x[CLCOD] + x[CLLOJA] == cNumSeq + cCodCli + cLojCli})
			If nPosFat == 0
				If lSepServ .And. !Empty(aDocs[nX][CLDSERVIC]) 
					Aadd(aFatCli, {	.T.,;					//--01
									cNumSeq,;				//--02
									cCodCli,;				//--03
									cLojCli,;				//--04
									cNomCli,;				//--05
									aDocs[nZ,CLDVALFAT] + (aDocs[nZ,CLDACRESC] - aDocs[nZ,CLDDECRES]),;	//--06
									nQtdCtrc,;				//--07
									nValMax,;				//--08
									aDocs[nZ,CLDCNDPAG],;	//--09
									aDocs[nZ,CLDFILDEB],;	//--10
									aDocs[nZ,CLDGRPPRD],;	//--11
									aDocs[nZ,CLDUFQBR],;	//--12
									aDocs[nZ,CLDDOCTMS],;	//--13
									aDocs[nZ,CLDTPTRA],;	//--14
									aDocs[nZ,CLDTPFRE],;	//--15
									aDocs[nZ,CLDDATENT],;	//--16
									aDocs[nZ,CLDDTEMIS],;	//--17
									{},;					//--18
									aDocs[nZ,CLDSERVIC],;	//--19
									cDescSrv,;				//--20
									aDocs[nZ,CLDDTATE],;  	//--21
									aDocs[nZ,CLDTPFRDV] })	//--22
				Else
					Aadd(aFatCli, {	.T.,;					//--01
									cNumSeq,;				//--02
									cCodCli,;				//--03
									cLojCli,;				//--04
									cNomCli,;				//--05
									aDocs[nZ,CLDVALFAT] + (aDocs[nZ,CLDACRESC] - aDocs[nZ,CLDDECRES]),;	//--06
									nQtdCtrc,;				//--07
									nValMax,;				//--08
									aDocs[nZ,CLDCNDPAG],;	//--09
									aDocs[nZ,CLDFILDEB],;	//--10
									aDocs[nZ,CLDGRPPRD],;	//--11
									aDocs[nZ,CLDUFQBR],;	//--12
									aDocs[nZ,CLDDOCTMS],;	//--13
									aDocs[nZ,CLDTPTRA],;	//--14
									aDocs[nZ,CLDTPFRE],;	//--15
									aDocs[nZ,CLDDATENT],;	//--16
									aDocs[nZ,CLDDTEMIS],;	//--17
									{},;					//--18
									'',;					//--19
									'',;					//--20
									aDocs[nZ,CLDDTATE],;  	//--21
									aDocs[nZ,CLDTPFRDV] })	//--22
	
				EndIf
			Else
				//-- Verifica se a soma do(s) titulo(s) anterior(es) com o titulo posicionado ultrapassa o valor limite(DUO_VALMAX)
				If nValMax >= nValorFat + aDocs[nZ,CLDVALFAT]+aDocs[nZ,CLDACRESC]-aDocs[nZ,CLDDECRES]
					aFatCli[nPosFat, CLVLFAT] +=  aDocs[nZ,CLDVALFAT]+aDocs[nZ,CLDACRESC]-aDocs[nZ,CLDDECRES]
				Else
					lAAddDoc := .F. //-- Se ultrapassar o limite, nao adiciona o documento na fatura
				EndIf
			EndIf
	
			//-- Adiciona o Documento na Fatura
			//-- Se Nao for adicionar o documento nesta fatura, sai do laco, para que este documento seja
			//-- adicionado na proxima
			If lAAddDoc
				Tmsa491AAdd(nZ,aFatCli)
			Else
				Exit
			EndIf
			
			nCtrcFat  += 1 // Soma os CTRC's por fatura.
			nVlrTot   += aDocs[nZ,CLDVALFAT]+aDocs[nZ,CLDACRESC]-aDocs[nZ,CLDDECRES] //-- Armazena o valor Total de todas as faturas.
			nValorFat += aDocs[nZ,CLDVALFAT]+aDocs[nZ,CLDACRESC]-aDocs[nZ,CLDDECRES] //-- Armazena o valor Total da Fatura	
		Next
	EndIf	
	nX := (nZ-1)		
Next

DbSelectArea("SE1")


If lMostra .And. !lThread
	If Len(aFatCli) > 0

		If lSepServ
			TMSA491Aju( @aFatCli, @nVlrTot )
		EndIf

		DEFINE MSDIALOG oDlg TITLE STR0025 FROM 2, 0 TO 32, 110  OF oMainWnd //"Faturas por Clientes"
			
			If lSepServ .And. AScan(aFatCli, {|x| !Empty(x[CLSERVIC])}) > 0
				@ 18,05 LISTBOX oItem ;
						VAR cOpc ;
						Fields HEADER "",STR0026,STR0027,STR0028,STR0029,STR0048,STR0045,STR0030,STR0031,STR0032,STR0033,STR0034,STR0035,STR0036,STR0037 ;  //"Sequencia"###"Cliente"###"Loja"###"Nome"###"Vlr. Fatura"###"Fil.Debito"###"Grp.Prod."###"Estado"###"Doc.Transp."###"Tip.Transp"###"Tipo Frete"###"CTRC Entregue"
						SIZE 420,165 ;
						ON DBLCLICK(aFatCli:=a491MrkList(oItem:nAt, aFatCli, @nVlrTot, oVlrTot),oItem:Refresh()) NOSCROLL ;
						OF oDlg PIXEL

				oItem:SetArray(aFatCli)
				oItem:bLine := {|| {If(aFatCli[oItem:nAt,1],oOk,oNo),aFatCli[oItem:nAt,CLSEQ],aFatCli[oItem:nAt,CLCOD],aFatCli[oItem:nAt,CLLOJA],aFatCli[oItem:nAt,CLNOME],aFatCli[oItem:nAt,CLSERVIC],aFatCli[oItem:nAt,CLDESSRV],AllTrim(Transform(aFatCli[oItem:nAt,CLVLFAT], PesqPict("SE1", "E1_SALDO"))),;
										aFatCli[oItem:nAt,CLFILDEB],aFatCli[oItem:nAt,CLGRUPO],aFatCli[oItem:nAt,CLEST],aFatCli[oItem:nAt,CLDOCTMS],aFatCli[oItem:nAt,CLTIPTRA],aFatCli[oItem:nAt,CLTIPFRE],aFatCli[oItem:nAt,CLCTRCENT]}}
				oItem:bHeaderClick:= {|oObj,nCol| If(nCol==1,aFatCli:=a491MrkAll(oItem, aFatCli, @nVlrTot, oVlrTot),oItem:Refresh())}
			Else
				@ 18,05 LISTBOX oItem ;
						VAR cOpc ;
						Fields HEADER "",STR0026,STR0027,STR0028,STR0029,STR0030,STR0031,STR0032,STR0033,STR0034,STR0035,STR0036,STR0037 ;  //"Sequencia"###"Cliente"###"Loja"###"Nome"###"Vlr. Fatura"###"Fil.Debito"###"Grp.Prod."###"Estado"###"Doc.Transp."###"Tip.Transp"###"Tipo Frete"###"CTRC Entregue"
						SIZE 420,165 ;
						ON DBLCLICK(aFatCli:=a491MrkList(oItem:nAt, aFatCli, @nVlrTot, oVlrTot),oItem:Refresh()) NOSCROLL OF ;
						oDlg PIXEL

				oItem:SetArray(aFatCli)
				oItem:bLine := {|| {If(aFatCli[oItem:nAt,1],oOk,oNo),aFatCli[oItem:nAt,CLSEQ],aFatCli[oItem:nAt,CLCOD],aFatCli[oItem:nAt,CLLOJA],aFatCli[oItem:nAt,CLNOME],AllTrim(Transform(aFatCli[oItem:nAt,CLVLFAT], PesqPict("SE1", "E1_SALDO"))),;
										aFatCli[oItem:nAt,CLFILDEB],aFatCli[oItem:nAt,CLGRUPO],aFatCli[oItem:nAt,CLEST],aFatCli[oItem:nAt,CLDOCTMS],aFatCli[oItem:nAt,CLTIPTRA],aFatCli[oItem:nAt,CLTIPFRE],aFatCli[oItem:nAt,CLCTRCENT]}}
				oItem:bHeaderClick:= {|oObj,nCol| If(nCol==1,aFatCli:=a491MrkAll(oItem, aFatCli, @nVlrTot, oVlrTot),oItem:Refresh())}
			EndIf

			oPanel := tPanel():New(188,05,"",oDlg,,,,,CLR_WHITE,420, 20, .T.)

			@ 006, 008 SAY STR0038 SIZE 060,009 OF oPanel PIXEL COLOR CLR_BLUE //"Total da(s) Fatura(s) : "
			@ 193, 070 MSGET oVlrTot VAR nVlrTot PICTURE PesqPict("SE1", "E1_SALDO") SIZE 55, 010 OF oDlg PIXEL WHEN( .F. )

		ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpcA := 1, oDlg:End()},{||oDlg:End()},,aButtons )
	Else
		Help(" ", 1,"TMSA49008") //"Nenhum documento encontrado para geração da(s) fatura(s)"
	EndIf

ElseIf lThread
	nOpcA := 1 // Forcar o Processamento sem intervencao do Usuario
EndIf

If !lMostra .Or. nOpcA == 1

	//--Se existir pelo menos um
	//--registro selecionado para processamento...
	For nX := 1 To Len( aFatCli )
		If aFatCli[nX,1]
			lProcessa := .T.
			Exit
		EndIf
	Next

	If lProcessa
		Processa({|lEnd| Tmsa491GrvFat(aFatCli, cAliasTRB, cNat, cNatRod, cNatAer, cNatFlu, @aMsgFat)},STR0011) //"Gerando Faturas ..."
	Else
		If ! lMostra
			ConOut(STR0056) //  "Nenhum documento encontrado para geração da(s) fatura(s)"			
		Else
			Help(" ", 1,"TMSA49008") //"Nenhum documento encontrado para geração da(s) fatura(s)"
		EndIf
	EndIf	
	
	//-- Destrava o registro ao Confirmar a tela.
	If lCONTDOC .And. !Empty(aDocs)	
		For nX := 1 to Len(aDocs)
			If aDocs[nX,CLDMARCA] == .T.
				TmsConTran(aDocs[nX,CLDFILDOC]+ aDocs[nX,CLDDOC]+ aDocs[nX,CLDSERIE], .F.)
			EndIf
		Next nX								 					 
	EndIf	
EndIf

//-- Libera o Lock de todos os clientes da Fatura
If lProcessa .Or. nOpcA = 0 
	For nCntFor1 := 1 To Len(aFatCli)
		cChave := "FAT"+aFatCli[nCntFor1][CLFILDEB]+aFatCli[nCntFor1][CLCOD]+aFatCli[nCntFor1][CLLOJA]
		//-- Verifica se a trava do cliente ja foi liberada; Isto porque, o array aFatcli pode 
		//-- conter varias quebras para o mesmo cliente
		If Ascan(aLibCli,cChave) == 0
			Aadd(aLibCli,cChave)
			If	Len(aChave) == 0
				UnLockByName(cChave,.T.,.F.) //-- Libera Lock
			Else
				For nCntFor2 := 1 To Len(aChave)
					UnLockByName(cChave+aChave[nCntFor2],.T.,.F.) //-- Libera Lock
				Next nCntFor2
			EndIf
		EndIf
	Next

	// se foi chamado pelo schedule adiciona os dados das faturas geradas no vetor
	// para ser enviado por email
	If ExecSchedule()
		nTotFat := Len(aFatCli)
		If nTotFat > 0
			AdicionaMsg(STR0065+Strzero(Len(aFatCli),5)) // "Total de Faturas geradas :" 
		EndIf
	EndIf
	
	//-- Destrava o registro ao Fechar a tela.
	If lCONTDOC .And. !Empty(aDocs)	
		For nX := 1 to Len(aDocs)
			If !TmsConTran(aDocs[nX,CLDFILDOC]+ aDocs[nX,CLDDOC]+ aDocs[nX,CLDSERIE], .F.)
			EndIf
		Next nX								 					 
	EndIf	
EndIf

Return Nil

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491AAdd³ Autor ³Patricia Antar Salomao³ Data ³ 19/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Adiciona  os documentos no vetor da Fatura (aFatCli)        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA491AAdd()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Linha do Documento                                  ³±±
±±³          ³ExpA1 - Vetor contendo todas as Faturas                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA491                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA491AAdd(nZ,aFatCli)
Local aDoctos  := {/*[01]*/ .T. }
Local lMostrouHelp := .F.
Local lCONTDOC := SuperGetMv("MV_CONTDOC",.F.,.F.) .And. FindFunction("TmsConTran") //--Parametro para controle de Transações da Viagem mod2,
					//-- o documento ficara locado até confirmar ou fechar a viagem impossibilitando o uso do documento por outras Estações.

//--A estrura do aDoctos tem que ser a mesma do aCampos 
AADD(aDoctos, /*[02]*/aDocs[nZ,CLDFILDOC])
AADD(aDoctos, /*[03]*/aDocs[nZ,CLDDOC])
AADD(aDoctos, /*[04]*/aDocs[nZ,CLDSERIE])
AADD(aDoctos, /*[05]*/aDocs[nZ,CLDVALTOT])
AADD(aDoctos, /*[06]*/aDocs[nZ,CLDACRESC])
AADD(aDoctos, /*[07]*/aDocs[nZ,CLDDECRES])
AADD(aDoctos, /*[08]*/aDocs[nZ,CLDVALFAT]+aDocs[nZ,CLDACRESC]-aDocs[nZ,CLDDECRES])
AADD(aDoctos, /*[09]*/aDocs[nZ,CLDDATEMI])
AADD(aDoctos, /*[10]*/aDocs[nZ,CLDESTDES])
AADD(aDoctos, /*[11]*/aDocs[nZ,CLDRECNO])
AADD(aDoctos, /*[12]*/aDocs[nZ,CLDCLIDES])
AADD(aDoctos, /*[13]*/aDocs[nZ,CLDLOJDES])
AADD(aDoctos, /*[14]*/aDocs[nZ,FTCLIREM])
AADD(aDoctos, /*[15]*/aDocs[nZ,FTLOJREM])
AADD(aDoctos, /*[16]*/aDocs[nZ,FTCLIDES])
AADD(aDoctos, /*[17]*/aDocs[nZ,FTLOJDES])
AADD(aDoctos, /*[18]*/aDocs[nZ,FTCLIDEV])
AADD(aDoctos, /*[19]*/aDocs[nZ,FTLOJDEV])
AADD(aDoctos, /*[20]*/aDocs[nZ,CLDTPFRE]) 
AADD(aDoctos, /*[21]*/aDocs[nZ,FTCDRORI])
AADD(aDoctos, /*[22]*/aDocs[nZ,FTCDRDES])
AADD(aDoctos, /*[23]*/aDocs[nZ,FTCDRCAL])
AADD(aDoctos, /*[24]*/aDocs[nZ,FTCLICON]) 
AADD(aDoctos, /*[25]*/aDocs[nZ,FTLOJCON]) 
AADD(aDoctos, /*[26]*/aDocs[nZ,FTCLIDPC]) 
AADD(aDoctos, /*[27]*/aDocs[nZ,FTLOJDPC])  

//-- Trava o registro que está sendo usado por outra estação
If lCONTDOC .And. !Empty(aDoctos)
	If !TmsConTran(aDoctos[LAFILDOC] + aDoctos[LADOC] + aDoctos[LASERIE], .T.)				
		Help(' ', 1,'TMSA20054',, +" "+ STR0034 +":"+ aDoctos[LAFILDOC] +"-"+ aDoctos[LADOC] +"-"+ aDoctos[LASERIE],5,18)//-- Documento já está sendo usado por outra estação
		Return .F.				
	Else
		Aadd(aFatCli[Len(aFatCli),CLDOCTOS], AClone(aDoctos))
	EndIf		
Else
	Aadd(aFatCli[Len(aFatCli),CLDOCTOS], AClone(aDoctos))			
EndIf	

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³a491MrkAll³ Autor ³Vicco                  ³ Data ³27.12.12  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca/Desmarca todos itens do ListBox.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a491MrkAll(ExpN1, ExpA1, ExpN2, ExpO2).                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Objeto do ListBox.                                 ³±±
±±³          ³ ExpA1 = Array do ListBox(Faturas por Cliente).             ³±±
±±³          ³ ExpN1 = Valor total da Fatura.                             ³±±
±±³          ³ ExpO1 = Objeto do valor total da fatura.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function a491MrkAll(oIt, aFatCli, nVlrTot, oVlrTot)
Local nCntFor := 0
Local lMarca  := aFatCli[1,1]

For nCntFor := 1 To Len( aFatCli )
	If (!lMarca .And. !aFatCli[nCntFor,1]) .Or. (lMarca .And. aFatCli[nCntFor,1])
		oIt:nAt := nCntFor
		aFatCli := a491MrkList(nCntFor, aFatCli, @nVlrTot, oVlrTot)
	EndIf 
Next nCntFor
oIt:nAt := 1
oIt:Refresh(.T.)
Return (aFatCli)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A491MrkLis³ Autor ³Patricia Antar Salomao ³ Data ³20.01.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Marca/Desmarca o item do ListBox.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A491MrkList(ExpN1, ExpA1, ExpN2, ExpO2).                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Item do ListBox.                                   ³±±
±±³          ³ ExpA1 = Array do ListBox(Faturas por Cliente).             ³±±
±±³          ³ ExpN1 = Valor total da Fatura.                             ³±±
±±³          ³ ExpO1 = Objeto do valor total da fatura.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A491MrkList(nIt, aFatCli, nVlrTot, oVlrTot)

Local cMarkTrb := Nil
Local lMostrouHelp := .F.
Local lCONTDOC	:= SuperGetMv("MV_CONTDOC",.F.,.F.) .And. FindFunction("TmsConTran")//--Parametro para controle de Transações da Viagem mod2,
					//-- o documento ficara locado até confirmar ou fechar a viagem impossibilitando o uso do documento por outras Estações.

/* Inverte a marca do listbox. */
aFatCli[nIt,1] := !aFatCli[nIt,1]
cMarkTrb       := Iif(aFatCli[nIt, 1], cMarca, "  ")

If aFatCli[nIt, 1]
	nVlrTot += aFatCli[nIt, CLVLFAT]
Else
	nVlrTot -= aFatCli[nIt, CLVLFAT]
EndIf

//-- Trava o registro que está sendo usado por outra estação 			
If lCONTDOC .And. !Empty(cMarkTrb)
	DT6->(DbSetOrder(1))
	If DT6->(dbSeek(xFilial("DT6")+aFatCli[nIt][18][1][2]+aFatCli[nIt][18][1][3]+aFatCli[nIt][18][1][4]))
		If DT6->DT6_STATUS $ "B/C" 
			Help("  ",1,"TMSA14438",,+"-"+ STR0034 + DT6->DT6_FILDOC +"-"+ DT6->DT6_DOC +"-"+ DT6->DT6_SERIE,5,18)
			lMostrouHelp   := .T.	
			aFatCli[nIt,1] := .F.
			oVlrTot:Refresh()		
			Return(aFatCli)	
		ElseIf DT6->DT6_STATUS == "D" 
			Help("  ",1,"TMSA14437",, +"-"+ STR0034 + DT6->DT6_FILDOC +"-"+ DT6->DT6_DOC +"-"+ DT6->DT6_SERIE,5,18)
			lMostrouHelp   := .T.	
			aFatCli[nIt,1] := .F.
			oVlrTot:Refresh()		
			Return(aFatCli)	
		ElseIf !lMostrouHelp .And. !TmsConTran(DT6->DT6_FILDOC + DT6->DT6_DOC + DT6->DT6_SERIE, .T.)  
			Help(' ', 1,'TMSA20054',, +"-"+ STR0034 + DT6->DT6_FILDOC +"-"+ DT6->DT6_DOC +"-"+ DT6->DT6_SERIE,5,18)//-- Documento já está sendo usado por outra estação  		
			lMostrouHelp   := .T.			
			aFatCli[nIt,1] := .F.
			oVlrTot:Refresh()					
			Return(aFatCli)										
		EndIf			
	EndIf
EndIf 

oVlrTot:Refresh()

Return (aFatCli)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tmsa491Det ³ Autor ³Patricia Antar Salomao³ Data ³ 19/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exibe uma tela com todos os documentos da Fatura            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Tmsa491Det()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - Vetor contendo todas as Faturas                     ³±±
±±³          ³ExpN1 - Linha da Fatura                                     ³±±
±±³          ³ExpA2 - Vetor contendo os campos que serao visualizados     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSa491                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Tmsa491Det(	aFatCli, nLinha, aCampos, nVlrTot, oVlrTot,; 
							cNat, cNatRod, cNatAer, cNatFlu )

Local nMoedFat    := 1
Local aTitulos    := {}
Local aDoctos     := {}
Local nOpcA       := 0
Local nValor      := aFatCli[nLinha, CLVLFAT]  // Valor da Fatura (Sera atualizado na rotina de marcacao)
Local aMsgErro    := {}
Local lSepServ    := DUO->(FieldPos("DUO_SEPSRV")) > 0 .And. DUX->(FieldPos('DUX_FIXVAR')) > 0
Local aVFContr    := {}
Local aNatCli     := {}

Default cNat      := ''
Default cNatRod   := ''
Default cNatAer   := ''
Default cNatFlu   := ''

//-- Estas Variaveis sao utilizados pelo programa TMSA850 .. NAO RETIRAR !!!
Private nQtdCtrc  := 0  // Qtde. de Documentos de cada Fatura
Private nMinCtrc  := 0  // Valor Minimo de CTRC por Fatura
Private nMaxCtrc  := 0
Private nValorFat := aFatCli[nLinha, CLVALMAX] // Valor Total da Fatura
Private nValorF   := 0 // Deve ficar com 0 para permitir que o usuario realize ajustes nos ctrcs da fatura
Private aHeader   := {}
Private aCols     := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta array com campos a serem mostrados na marcacao de ctrc   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aTitulos," ")
aEval(aCampos, { |e|	If(e[1] = "_SI_VALFAT", Aadd(aTitulos,STR0039),; //"Valor a faturar"
						If(e[1] = "_SI_UFDEST", Aadd(aTitulos,STR0040),; //"Uf Destino"
						Aadd(aTitulos,Posicione('SX3', 2, AllTrim(If(e[1]="DT6_VALTOT","DT6_VALFRE",e[1])), 'X3Titulo()')))) } )

aDoctos := Aclone(aFatCli[nLinha,CLDOCTOS])

aSort( aDoctos,,,{ |x,y| x[2]+x[3]+x[4] < y[2]+y[3]+y[4]})

nQtdCtrc  := Len(aDoctos) // Contador (sera autilizado na rotina de marcacao)
nMaxCtrc  := Len(aDoctos) // Qtde Maxima de CTRC por Fatura (sera utilizado para comparacao com o contador)

If lTM491CLI
	aNatCli := ExecBlock('TM491CLI',.F.,.F.,{aFatCli[nLinha][CLCOD],aFatCli[nLinha][CLLOJA],cNat,cNatRod,cNatAer,cNatFlu,aDoctos}) 
	//aNatCli[1] := Natureza da Fatura (Generico)
	//aNatCli[2] := Natureza da Fatura Transporte Rodoviario
	//aNatCli[3] := Natureza da Fatura Transporte Aereo
	//aNatCli[4] := Natureza da Fatura Transporte Fluvial
	If ValType(aNatCli) <> 'A'
		aNatCli   := {}
	Else
		If !Empty(aNatCli)
			cNat        := aNatCli[1] // Natureza da Fatura (Generico)
			If Len(aNatCli) >= 2
				cNatRod  := aNatCli[2] // Natureza da Fatura Transporte Rodoviario
			EndIf
			If Len(aNatCli) >= 3
				cNatAer  := aNatCli[3] // Natureza da Fatura Transporte Aereo
			EndIf
			If Len(aNatCli) >= 4
				cNatFlu  := aNatCli[4] // Natureza da Fatura Transporte Fluvial	
			EndIf
		EndIf
	EndIf
EndIf

//-- Se a Fatura foi separada por Tipo de Transporte
If !Empty(cNatRod) .And. aFatCli[nLinha,CLTIPTRA] == '1'  // Transporte Rodoviario
	cNat := cNatRod //-- Natureza Transporte Rodoviario
ElseIf !Empty(cNatAer) .And. aFatCli[nLinha,CLTIPTRA] == '2'  // Transporte Aereo
	cNat := cNatAer //-- Natureza Transporte Aereo
ElseIf !Empty(cNatFlu) .And. aFatCli[nLinha,CLTIPTRA] == '3'  // Transporte Fluvial
	cNat := cNatFlu //-- Natureza Transporte Fluvial
EndIf

//-- Posiciona no SA1 para que a Tmsa850tela() exiba o nome do cliente da Fatura
SA1->(dbSetOrder(1))
SA1->(MsSeek(xFilial('SA1')+ aFatCli[nLinha][CLCOD]+ aFatCli[nLinha][CLLOJA]))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina responsavel por buscar o valor Fixo de Cobranca e o Imposto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nValCImp := 0

If ( Len(aFatCli[nLinha,18]) > 0 )

	If lSepServ .And. !Empty(aFatCli[nLinha][CLSERVIC])
		//--Verifica a configuracao do contrato
		//--em relacao ao valor fixo (Veiculo Dedicado):
		aVFContr := TMSA491VlrC( 	aFatCli[nLinha, CLCOD], aFatCli[nLinha, CLLOJA],; 
									aFatCli[nLinha, CLTIPFRE] , aFatCli[nLinha, CLSERVIC],;
									aFatCli[nLinha, CLDTATE],,aFatCli[nLinha][CLTPFRDV])

		If Len(aVFContr) > 0
			nValCImp := aVFContr[5]
		EndIf
	EndIf
EndIf

nOpcA := Tmsa850Tela( .F., cPrefix, "", cNat, nMoedFat, 3,;
						aCampos, aTitulos, aDoctos, @nValor, 0, .F.,;
						.F., 0, nValCImp, aFatCli, nLinha,,,,,,@aVFContr )

If nOpcA <> 2
	// Subtrai o valor da fatura atual, para recalcular possiveis ajustes efetuados pelo usuario
	nVlrTot -= aFatCli[nLinha,CLVLFAT] 
	// Armazena as alteracoes efetuadas nos doctos, pelo usuario
	aFatCli[nLinha,CLDOCTOS] := aClone(aDoctos)
	aFatCli[nLinha,CLVLFAT]  := nValor
	// Recalcula o novo valor total das faturas
	nVlrTot += aFatCli[nLinha,CLVLFAT]
EndIf

oVlrTot:Refresh()

Return nOpcA

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tmsa491Grv³ Autor ³Patricia Antar Salomao ³ Data ³19.01.05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Grava as faturas                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Tmsa491GrvFat()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - Vetor contendo as Faturas                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA491                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Tmsa491GrvFat(aFatCli, cAliasTRB, cNat, cNatRod, cNatAer, cNatFlu, aMsgFat)
Local nCntFor     := 1
Local n2Cnt       := 1
Local lMostraGet  := .F. //-- Nao exibir tela na funcao TMSA850Grv()
Local cCondicao   := ''
Local nMoedFat    := 1
Local aDoctos     := {}
Local cTipTra     := ''
Local cNumNFS     := ''
Local dDtaEmissao := Ctod('')
Local cPrefDT6    := ''
Local nValor      := 0
Local lGeraDT6    := !Empty(mv_par12) .And. !Empty(cDocFat) //-- Diferente de documento normal
Local aVFContr    := {}
Local nRecDT6     := 0
Local nValFat     := 0
Local aFtGeradas  := {}
Local lMV_TMSFMSG := SuperGetMv("MV_TMSFMSG",.F.,.T.)
Local lMV_TMSNFAT := SuperGetMv("MV_TMSNFAT",.F.,.T.)
Local lSepServ    := DUO->(FieldPos("DUO_SEPSRV")) > 0
Local aNatCli     := {}
Local cMv_Estado  := ''
Local lMostrouHelp := .F.

Default cNat     := ''
Default cNatRod  := ''
Default cNatAer  := ''
Default cNatFlu  := ''
Default aMsgFat  := {}

//-- Variaveis utilizadas pelo programa TMSA850 .. Nao Retirar !!!
Private aCols    := {}
Private aHeader  := {}
Private aDocAct  := {}
Private cCli     := ''
Private _cLoja   := ''
Private cFilDeb  := ''
Private cCliFat  := CriaVar('A1_COD' ,.F.)
Private cLojaFat := CriaVar('A1_LOJA',.F.)

//-- Variavel utilizada pelo programa TMSA491
Private nTipoDoc := Iif( !Empty(mv_par12) .And. mv_par12 == 'B', 2, 0 )  //Documento de Apoio 1

If Valtype(lDUISEROUT) == "U"
	lDUISEROUT := DUI->(FieldPos("DUI_SEROUT")) > 0 //TMS11R145 - Serie Outra UF
EndIf

If	cMv_Estado == ""
	cMv_Estado := SuperGetMV("MV_ESTADO",.F.,"")//O tratamento específico abaixo para o estado do Parana foi retirado de acordo com conformidade do art. 11, II e IV da LC nº 87/96.
EndIf

Pergunte("AFI280", .F.) // Carrega as Perguntas do programa Fina280 (executado na funcao TMSA850Grava())

If lGeraDT6	
	DUI->(DbSetOrder(1))		
	If DUI->(DbSeek(xFilial("DUI")+cDocFat))
		cPrefDT6 := DUI->DUI_SERIE		  
	EndIf
EndIf

For nCntFor := 1 To Len(aFatCli)
	Begin Transaction
		If aFatCli[nCntFor][1] .And. aFatCli[nCntFor][CLVLFAT] > 0  //-- Se a Fatura estiver Marcada e tiver documentos marcados
			cCli        := aFatCli[nCntFor][CLCOD]
			_cLoja      := aFatCli[nCntFor][CLLOJA]
			nValor      := aFatCli[nCntFor][CLVLFAT]
			cCondicao   := aFatCli[nCntFor][CLCOND]
			cFilDeb     := aFatCli[nCntFor][CLFILDEB]
			aDoctos     := aFatCli[nCntFor][CLDOCTOS]
			dDtaEmissao := aFatCli[nCntFor][CLDATEMI]
			aCols       := {}
			aHeader     := {}
			//-- Criando aDoctos para o ponto de entrada TM491CLI.
			aDoctos := Aclone(aFatCli[nCntFor,CLDOCTOS])
			aSort(aDoctos,,,{|x,y| x[2]+x[3]+x[4] < y[2]+y[3]+y[4]})
			//---Verifica a região de origem 	
			For n2Cnt := 1 To Len(aDoctos)
				If aDoctos[n2Cnt][LACDRORI] <> cFilant
				 	cDUYEST :=	aDoctos[n2Cnt][LACDRORI]
				EndIf 				
			Next 			
			If lGeraDT6	
				cDUYEST := Posicione("DUY",1,xFilial("DUY")+cDUYEST,"DUY_EST")				
				//-- Verifica se informou serie para origem em outra filial.
				If	lDUISEROUT .And. !Empty(DUI->DUI_SEROUT)
					If	cMv_Estado <> cDUYEST
						cPrefDT6 := DUI->DUI_SEROUT //--Serie Outra UF
					EndIf			
				EndIf
			EndIf
			If lTM491CLI
				aNatCli := ExecBlock('TM491CLI',.F.,.F.,{cCli,_cLoja,cNat,cNatRod,cNatAer,cNatFlu,aDoctos}) 
				//aNatCli[1] := Natureza da Fatura (Generico)
				//aNatCli[2] := Natureza da Fatura Transporte Rodoviario
				//aNatCli[3] := Natureza da Fatura Transporte Aereo
				//aNatCli[4] := Natureza da Fatura Transporte Fluvial
				If ValType(aNatCli) <> 'A'
					aNatCli := {}
				Else
					If !Empty(aNatCli)
						cNat := aNatCli[1] // Natureza da Fatura (Generico)
						If Len(aNatCli) >= 2
							cNatRod := aNatCli[2] // Natureza da Fatura Transporte Rodoviario
						EndIf
						If Len(aNatCli) >= 3
							cNatAer := aNatCli[3] // Natureza da Fatura Transporte Aereo
						EndIf
						If Len(aNatCli) >= 4
							cNatFlu := aNatCli[4] // Natureza da Fatura Transporte Fluvial	
						EndIf
					EndIf
				EndIf
			EndIf
			//-- Se a Fatura foi separada por Tipo de Transporte
			If		!Empty(cNatRod) .And. aFatCli[nCntFor,CLTIPTRA] == '1' // Transporte Rodoviario
				cNat := cNatRod //-- Natureza Transporte Rodoviario
			ElseIf  !Empty(cNatAer) .And. aFatCli[nCntFor,CLTIPTRA] == '2' // Transporte Aereo
				cNat := cNatAer //-- Natureza Transporte Aereo
			ElseIf  !Empty(cNatFlu) .And. aFatCli[nCntFor,CLTIPTRA] == '3' // Transporte Fluvial
				cNat := cNatFlu //-- Natureza Transporte Fluvial
			EndIf

			If lGeraDT6
				cTipTra  := aFatCli[nCntFor][CLTIPTRA]
				
				If lSepServ
					aVFContr := TMSA491VlrC( aFatCli[nCntFor, CLCOD], aFatCli[nCntFor, CLLOJA], aFatCli[nCntFor, CLTIPFRE] , aFatCli[nCntFor, CLSERVIC], aFatCli[nCntFor, CLDTATE],,aFatCli[nCntFor][CLTPFRDV])
					cNumNFs  := TMSGeraSD2( aDoctos, cCli, _cLoja, cPrefDT6, cTipTra, aVFContr, @nRecDT6, @nValFat )
				Else
					cNumNFs  := TMSGeraSD2( aDoctos, cCli, _cLoja, cPrefDT6, cTipTra, , @nRecDT6, @nValFat )
				EndIf
				nValor := nValFat
			EndIf
			
			If lMV_TMSNFAT .AND. lGeraDT6   //verifica se numeração deve olhar o MV_NUMFAT e documento diferente do tipo "normal" 
				cNumNFs := ""		//o número da fatura corresponderá ao conteúdo do parametro MV_NUMFAT
			EndIf
			
			//--Realiza a gravacao da Fatura (SE1)
			aFtGeradas := TMSA850Grv(	lMostraGet, cCondicao, nMoedFat, aDoctos, dDtaEmissao,,;
										cNumNFS, cAliasTRB, cPrefDT6, nValor, cNat, @nRecDT6, .F., ExecSchedule() )

			If Len( aFtGeradas ) > 0
				AaddMsgErr( aFtGeradas, @aMsgFat )
			EndIf

		EndIf
	End Transaction
Next 

If lMV_TMSFMSG .And. Len(aMsgFat) > 0
	// se foi chamado pelo schedule, adiciona os dados de faturas geradas no vetor
	// para envio por email de acordo com o parametro
	If ExecSchedule() .Or. lThread
		For nCntFor := 1 to Len(aMsgFat)
			AdicionaMsg( aMsgFat[nCntFor,1] ) //-- 'Fatura Gerada:'
		Next
	Else
		TmsMsgErr( aMsgFat, STR0001 ) //"Faturas a Receber por Documentos de Transporte"
	EndIf
EndIf

//--Restaura as Perguntas do programa
Pergunte('TMA490', .F.)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSA491DtEm³ Autor ³Patricia A. Salomao ³ Data ³ 19.01.2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Baseado no tipo de Faturamento do cliente, monta as datas   ³±±
±±³          ³para filtrar a emissao do titulo ou a entrega do documento. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA491DtEmi()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpD1 - Data de Emissao a ser considerada (De)              ³±±
±±³          ³ExpD2 - Data de Emissao a ser considerada (Ate)             ³±±
±±³          ³ExpC1 - Tipo de Faturamento do Cliente                      ³±±
±±³          ³ExpL1 - Considera Titulos Anteriores                        ³±±
±±³          ³ExpD3 - Data de Emissao da Fatura                           ³±±
±±³          ³ExpD4 - Data de Referencia para substituir dDataBase        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA491                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA491DtEmi(dDtaFilDe, dDtaFilAte, cTipFat, lConsTitAnt, dDtaEmissao, dDataRef )

Local nDiaBase  := 0
Local nMesBase  := 0
Local nAnoBase  := 0

Local nDiaDe    := 0
Local nDiaAte   := 0
Local nDiaEmis  := 0
Local nDif      := 0
Local aFaixas   := {}
Local aArea     := GetArea()
Local lTM491EMI := ExistBlock('TM491EMI')
Local aDatas    := {}
Local lPonto    := .F.
Local nCount    := 0
Local cQuery	:= ""
Local cAliasQry	:= ""
Local aAreaDV0	:= DV0->(GetArea())

Default cTipFat := ''
Default dDataRef:= dDataBase

nDiaBase  := Day(dDataRef)
nMesBase  := Month(dDataRef)
nAnoBase  := Year(dDataRef)

/* Posiciona o header dos Tipos de Faturamento. */
DUZ->(dbSetOrder(1))
DUZ->(MsSeek(xFilial("DUZ") + cTipFat))

/* Posiciona os itens dos Tipos de Faturamento. */
DV0->(dbSetOrder(1))

cAliasQry := GetNextAlias()
cQuery := "   SELECT DV0_VALDE, DV0_VALATE, DV0_DIAFAT "
cQuery += "     FROM " + RetSqlName("DV0") 
cQuery += "    WHERE DV0_FILIAL = '" + xFilial('DV0') + "' "
cQuery += "      AND DV0_TIPFAT = '" + DUZ->DUZ_TIPFAT + "' "
cQuery += "      AND D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY " + SqlOrder(DV0->(IndexKey()))
cQuery := ChangeQuery(cQuery)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)

If DUZ->DUZ_TIPDIA == StrZero(1, Len(DUZ->DUZ_TIPDIA)) // Tipo de Faturamento mensal.
	/* Obtem as faixas do tipode faturamento. */
	While (cAliasQry)->(!Eof())
		Aadd(aFaixas, {(cAliasQry)->DV0_VALDE, (cAliasQry)->DV0_VALATE, (cAliasQry)->DV0_DIAFAT})
		(cAliasQry)->(DbSkip())
	EndDo
	/* Verifica que faixa o dia(nDiaBase) pertence. */
	nPosFaixa := Ascan(aFaixas, {|x| x[2] >= nDiaBase})

	If nPosFaixa == 1
		nPosFaixa := Len(aFaixas)
		/* Caso a faixa seja a primeira obtem as datas De/Ate com base no mes anterior. */
		nMesBase := Iif(nMesBase ==  1, 12, (nMesBase - 1))       // Obtem o mes anterior.
		nAnoBase := Iif(nMesBase == 12, (nAnoBase - 1), nAnoBase) // Se o mes for dezembro tira um do ano.
		nDiaDe   := aFaixas[nPosFaixa,1]
		/* Obtem o ultimo dia do mesm base. */
		nDiaAte  := Day(LastDay(Ctod("01" + "/" + StrZero(nMesBase, 2) + "/" + StrZero(nAnoBase, 4))))
	Else
		/* Obtem as datas com base na faixa anterior. */
		nPosFaixa := (nPosFaixa - 1)
		nDiaDe    := aFaixas[nPosFaixa, 1]
		nDiaAte   := aFaixas[nPosFaixa, 2]
	EndIf
	dDtaFilDe  := Ctod(StrZero(nDiaDe, 2)  + "/" + StrZero(nMesBase, 2) + "/" + StrZero(nAnoBase, 4)) // Data de.
	dDtaFilAte := Ctod(StrZero(nDiaAte, 2) + "/" + StrZero(nMesBase, 2) + "/" + StrZero(nAnoBase, 4)) // Data Ate.
	nDiaEmis   := aFaixas[nPosFaixa, 3] // Dia da emissao da fatura.

	//-- Obtem a data de emissao da fatura
	dDtaEmissao := dDataRef
	
Else // Tipo de Faturamento semanal.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Com base nos dias informados nos campos DV0_VALDE/DV0_VALATE obtem o      ³
	//³intervalo de uma semana anterior a semana corrente.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nDif := Abs((cAliasQry)->DV0_VALDE - Dow(dDataRef))

	If (cAliasQry)->DV0_VALDE < Dow(dDataRef)
		nDif := (7-nDif)
	EndIf

	dDtaFilDe := (dDataRef - 7) + nDif
	nDif      := Abs((cAliasQry)->DV0_VALDE - (cAliasQry)->DV0_VALATE)

	If (cAliasQry)->DV0_VALDE >= (cAliasQry)->DV0_VALATE
		nDif := (7-nDif)
	EndIf

	dDtaFilAte := dDtaFilDe + nDif 

	//-- Se o periodo ultrapassar a database, considera a semana anterior
	If dDtaFilAte > dDataRef
		dDtaFilDe  -= 7
		dDtaFilAte -= 7
	EndIf

	//-- Obtem a data de emissao da fatura
	dDtaEmissao := dDataRef

EndIf

If lConsTitAnt
	dDtaFilDe := CtoD("01/01/" + Str(Set(5), 4))
EndIf

If lTM491EMI
	aDatas := ExecBlock('TM491EMI',.F.,.F., {dDtaFilDe,dDtaFilAte,dDtaEmissao,cTipFat,lConsTitAnt} )
	If ValType(aDatas) == 'A' .And. Len(aDatas) > 0
		lPonto := .T.
	EndIf
	For nCount := 1 To Len(aDatas)
		If ValType(aDatas[nCount]) == 'D' .And. lPonto
			lPonto := .T.
		Else
			lPonto := .F.
			Exit
		EndIf
	Next nCount
	If lPonto
		dDtaFilDe  := aDatas[1]
		dDtaFilAte := aDatas[2]
		dDtaEmissao:= aDatas[3]
	EndIf
EndIf

(cAliasQry)->(DbCloseArea())
RestArea(aAreaDV0)
RestArea(aArea)

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSGeraSD2³ Autor ³ Eduardo de Souza      ³ Data ³ 12/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Determina os parametros para geracao da fatura.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSGeraSD2(ExpA1,ExpC1,ExpC3)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 - Array contendo os documentos                       ³±±
±±³          ³ ExpC1 - Codigo do Cliente                                  ³±±
±±³          ³ ExpC2 - Loja do Cliente                                    ³±±
±±³          ³ ExpC3 - Serie da Nota Fiscal                               ³±±
±±³          ³ ExpC4 - Tipo Transporte                                    ³±±
±±³          ³ ExpC5 - Valor da Fatura (Veiculo Dedicado)                 ³±±
±±³          ³ ExpC6 - RecNo do DT6                                       ³±±
±±³          ³ ExpL1 - Cobra somente valor fixo do contrato (.T./.F.)     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMSGeraSD2( aDoctos, cCliente, cLoja, cSerNf,; 
							cTipTra, aVFContr, nRecDT6, nValFat )

Local nCountA    := 0
Local nCountB    := 0
Local nCount     := 0
Local lConsig    := .F.
Local nQtdVol    := 0	//--Volumes
Local nValMerc   := 0	//--Val. das Mercadorias
Local nPesoM3    := 0	//--Peso Cubado
Local nPesoCobr  := 0	//--Peso Cobrado
Local nPeso      := 0	//--Peso
Local nQtdUnit   := 0	//--Unitizadores
Local cDocTMS    := ''
Local cTES       := ''
Local cTipoNF    := ''
Local cSeqInscr  := ''
Local aRegra     := {}
Local aCabecNF   := {}
Local aItemNF    := {}
Local aItensNF   := {}
Local aCmpFrt    := {}
Local nPos       := 0
Local cDesComp   := ''
Local nPosComp   := 0
Local cCodComp   := PadR( GetMV("MV_CODCOMP",,""), Len(DT3->DT3_CODPAS) ) //Parametro para identificar o codigo do componente
Local nValImp    := 0
Local cProGen    := PadR( GetMV("MV_PROGEN",,""), Len(SB1->B1_COD) )
Local cRegOri    := ''
Local cRegDes    := ''
Local cEstCal    := ''
Local cCdrCal    := ''
Local cTipoCli   := ''
Local cCdrOri    := GetMv("MV_CDRORI",,"")
Local cDocApoio  := ''
Local cCondPag   := ''
Local cRecISS    := ''
Local cF4_ISS    := ''
Local cCodISS    := ''
Local cLocPad    := ''
Local nAliqISS   := 0
Local cTipoPro   := ''
Local nPrcVen    := 0
Local cIncISS    := Iif(SuperGetMv('MV_INCISS',,.F.),'S','N') //-- TES Incide ISS (S/N)
Local cA1_INCISS := ''
Local cItem      := StrZero(0,Len(SD2->D2_ITEM))
Local nItem      := 0
Local cCodPro    := ''
Local cUniMed    := ''
Local cSegUM     := ''
Local aSrv       := {}
Local cSrv       := ''
Local aStruSF2   := SF2->( DbStruct() )
Local aSF2       := {}
Local aDadosSF2  := {}
Local aStruSD2   := SD2->( DbStruct() )
Local aSD2       := {}
Local aDocOri    := {}
Local bFatSE1    := {|| .F. }
Local cNumNFS    := ''
Local nPosProd   := 0
Local nPosTes    := 0
Local nPosItem   := 0
Local nPosPrcVen := 0
Local nPosTotal  := 0
Local nPosPrUnit := 0
Local lD2Aglut   := GetMV("MV_TMSAGD2",,.F.)
Local lCAT83     := .F.
Local cEstOriTrb := ""

Local lMostraCtb  := .F.
Local lAglutCtb   := .F.
Local lCtbOnLine  := .F.
Local cTextoSF2   := "" 
Local cEstOri	    := ""
Local cEspecie 	:= A460Especie(cSerNF)

Local aArea      := GetArea()
Local aAreaDUI   := DUI->( GetArea() )
Local aAreaDTC   := DTC->( GetArea() )
Local aAreaDT3   := DT3->( GetArea() )
Local aAreaSA1   := SA1->( GetArea() )
Local aAreaDUY   := DUY->( GetArea() )
Local aAreaSB1   := SB1->( GetArea() )
Local aAreaSF4   := SF4->( GetArea() )
Local cQuery     := ""
Local cAliasQry  := ""
Local aAreaDT8   := DT8->(GetArea())
Local cCliGen    := Left(GetMv("MV_CLIGEN"),Len(SA1->A1_COD))
Local cLojGen    := Right(GetMv("MV_CLIGEN"),Len(SA1->A1_LOJA))
Local lD2CODISS  := SD2->(FieldPos('D2_CODISS')) > 0

Default aVFContr := {}

//--Carrega grupo de perguntas de contabilizacao
Pergunte('TMB200',.F.)
lAglutCtb	:= mv_par03 == 1
lCtbOnLine	:= mv_par04 == 1


//--Campos que serao aglutinados
//--para geracao do novo documento
cCposSF2 := 'F2_FRETE|F2_SEGURO|F2_ICMFRET|F2_VALBRUT|F2_VALICM|F2_BASEICM|F2_VALIPI|F2_BASEIPI|F2_VALMERC|'
cCposSF2 += 'F2_DESCONT|F2_VOLUME1|F2_VOLUME2|F2_VOLUME3|F2_VOLUME4|F2_ICMSRET|F2_PLIQUI|F2_PBRUTO|F2_FATORB0|'
cCposSF2 += 'F2_FATORB1|F2_VARIAC|F2_BASEISS|F2_VALISS|F2_VALFAT|F2_CONTSOC|F2_BRICMS|F2_FRETAUT|F2_ICMAUTO|'
cCposSF2 += 'F2_DESPESA|F2_BASIMP1|F2_BASIMP2|F2_BASIMP3|F2_BASIMP4|F2_BASIMP5|F2_BASIMP6|F2_VALIMP1|F2_VALIMP2|'
cCposSF2 += 'F2_VALIMP3|F2_VALIMP4|F2_VALIMP5|F2_VALIMP6|F2_VALINS|F2_VALCOFI|F2_VALPIS|F2_TXMOEDA|F2_VALIRRF|'
cCposSF2 += 'F2_BASEINS|F2_DESCCAB|'

//--PROCESSA OS DOCUMENTOS SELECIONADOS:
For nCountA := 1 To Len(aDoctos)
	If aDoctos[nCountA,1]
		DT6->( DbSetOrder(1) ) //--DT6_FILIAL+DT6_FILDOC+DT6_DOC+DT6_SERIE
		If DT6->( DbSeek(xFilial('DT6')+xFilial('SF2')+aDoctos[nCountA,3]+aDoctos[nCountA,4]) )
			nQtdVol   += DT6->DT6_QTDVOL
			nValMerc  += DT6->DT6_VALMER
			nPesoM3   += DT6->DT6_PESOM3
			nPesoCobr += DT6->DT6_PESCOB
			nPeso     += DT6->DT6_PESO
			nQtdUnit  += DT6->DT6_QTDUNI

			//--Regra de Tributacao (TES):
			If Empty( cTES )
				//--Verifica se o devedor do frete
				//--eh o consignatario (Para tratamento
				//--em relacao a regra de tributacao):
				lConsig   := DT6->DT6_DEVFRE == StrZero( 3, Len(DT6->DT6_DEVFRE) )
				cEstOriTrb := Posicione("DUY",1,xFilial("DUY")+DT6->DT6_CDRORI,"DUY_EST")

				cDocTMS   := Posicione( "DUI", 1, xFilial("DUI")+DT6->DT6_DOCTMS, "DUI_DOCFAT" )
				cDocApoio := DT6->DT6_DOCTMS
				cTES      := ""
				cTipoNF   := ""

				If !Empty(cDocTMS)
					cTipoNF   := Posicione( "DTC", 3, xFilial("DTC")+DT6->(DT6_FILDOC+DT6_DOC+DT6_SERIE), "DTC_TIPNFC" )
					cSeqInscr := TMSSeqIns( DT6->DT6_FILDOC, DT6->DT6_DOC, DT6->DT6_SERIE )
					aRegra    := TmsRegTrib( cDocTMS, DT6->DT6_TIPFRE,,DT6->DT6_CLIDEV, DT6->DT6_LOJDEV, DT6->DT6_CDRDES,,,,cEstOriTrb, lConsig, cTipoNF, cSeqInscr )
					If !Empty(aRegra)
						cTES    := aRegra[ 1 ]
						cF4_ISS := aRegra[ 3 ]
					EndIf
				EndIf
			EndIf

			If (DT6->DT6_DOCTMS $ "|B|C|H|I|N|O|") .And. Empty( cTES ) //-- Quando for fatura de documento de apoio, o doc gerado sera tipo CTRC
				DV1->(DbSetOrder(1))
				If DV1->(DbSeek(xFilial("DV1")+cCliGen+cLojGen+DT6->DT6_DOCTMS))
					DUF->(DbSetOrder(1))
					If DT6->DT6_TIPFRE == "1" .Or. DT6->DT6_TIPFRE == "2"
						If	DUF->(!MsSeek(xFilial("DUF")+DV1->DV1_REGTRI+DT6->DT6_TIPFRE))
							DUF->( MsSeek(xFilial("DUF")+DV1->DV1_REGTRI+"3"))
						EndIf
					ElseIf Empty(DT6->DT6_TIPFRE) .Or. DT6->DT6_TIPFRE == "3"
						DUF->(MsSeek(xFilial("DUF")+DV1->DV1_REGTRI+StrZero(3,Len(DUF->DUF_TIPFRE)) ))
					EndIf

					DUG->(DbSetOrder(1))
					If (DUG->(MsSeek(xFilial('DUG')+DUF->DUF_REGTRI+DUF->DUF_TIPFRE)))
						cTes := DUG->DUG_TES
					EndIf
				EndIf
			EndIf

			//--Aglutina os dados do cabecalho
			//--das notas fiscais dos Doctos. de Apoio
			//--*Somente aglutina os valores se o contrato
			//--nao estiver configurado c/ valor fixo ou
			//--se o contrato estiver configurado com valor
			//--fixo (variavel)
			If Len( aVFContr ) == 0 .Or. (Len(aVFContr) > 0 .And. (aVFContr[1] == 0 .Or. !aVFContr[2]))
				SF2->( DbSetOrder(1) ) //--F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA+F2_FORMUL
				If SF2->( DbSeek( xFilial('SF2')+DT6->(DT6_DOC+DT6_SERIE+DT6_CLIDEV+DT6_LOJDEV) ) )
					If Len(aDadosSF2) == 0
						For nCount := 1 To Len(aStruSF2)
							If AllTrim(aStruSF2[nCount,1]) $ cCposSF2
								AAdd( aDadosSF2, { aStruSF2[nCount,1],  SF2->(FieldGet(FieldPos(aStruSF2[nCount,1]))) } )
							EndIf
						Next
					Else
						For nCount := 1 To Len(aStruSF2)
							If AllTrim(aStruSF2[nCount,1]) $ cCposSF2
								nPos := AScan(aDadosSF2, {|x| AllTrim(x[1]) == AllTrim(aStruSF2[nCount,1])} )
								If nPos > 0
									aDadosSF2[nPos,2] += SF2->(FieldGet(FieldPos(aStruSF2[nCount,1])))
								EndIf
							EndIf
						Next
					EndIf
				EndIf
			EndIf

			//--Verifica a composicao do frete
			//--dos documentos selecionados para
			//--fatura e acumula os dados referente aos
			//--documentos
			If Len( aVFContr ) == 0 .Or. (Len(aVFContr) > 0 .And. (aVFContr[1] == 0 .Or. !aVFContr[2]))
				DT8->(DbSetOrder(2)) //--DT8_FILIAL+DT8_FILDOC+DT8_DOC+DT8_SERIE+DT8_CODPRO+DT8_CODPAS

				cAliasQry := GetNextAlias()
				cQuery := "   SELECT DT8_FILIAL, DT8_FILDOC, DT8_DOC, DT8_SERIE, DT8_CODPAS, DT8_VALPAS, DT8_VALIMP, DT8_VALTOT, DT8_CDRORI, DT8_CDRDES, "
				cQuery += "          DT8_DESC, DT8_ACRESC, DT8_CALMIN "
				cQuery += "     FROM " + RetSqlName("DT8") 
				cQuery += "    WHERE DT8_FILIAL = '" + xFilial('DT8') + "' "
				cQuery += "      AND DT8_FILDOC = '" + DT6->DT6_FILDOC + "' "
				cQuery += "      AND DT8_DOC = '" + DT6->DT6_DOC + "' "
				cQuery += "      AND DT8_SERIE = '" + DT6->DT6_SERIE + "' "
				cQuery += "      AND D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY " + SqlOrder(DT8->(IndexKey()))
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)

				While (cAliasQry)->(!Eof())
					//--Inicializa o vetor
					//--com a composicao do frete:
					If Empty(aCmpFrt)
						AAdd( aCmpFrt, { cProGen, {} } )
					EndIf
					If Alltrim((cAliasQry)->DT8_CODPAS) == 'TF'
						nPos     := Len( aCmpFrt )
						nPosComp := AScan( aCmpFrt[nPos,2], {|x| x[3] == (cAliasQry)->DT8_CODPAS} )
					Else
						nPos     := Len( aCmpFrt )
						nPosComp := 0
					EndIf
					If	nPosComp == 0
						cDesComp := Posicione('DT3', 1, xFilial('DT3') + (cAliasQry)->DT8_CODPAS, 'DT3_DESCRI')
						AAdd( aCmpFrt[nPos][2], {	cDesComp,;					//--[01]DESCRICAO DO COMPONENTE
													(cAliasQry)->DT8_VALPAS,;	//--[02]VALOR DO COMPONENTE (LIQUIDO)
													(cAliasQry)->DT8_CODPAS,;	//--[03]CODIGO DO COMPONENTE
													'',;						//--[04]ITEM x SD2
													(cAliasQry)->DT8_VALIMP,;	//--[05]VALOR DOS IMPOSTOS
													(cAliasQry)->DT8_VALTOT,;	//--[06]VALOR DO COMPONENTE (BRUTO)
													(cAliasQry)->DT8_CDRORI,;	//--[07]REGIAO DE ORIGEM
													(cAliasQry)->DT8_CDRDES,;	//--[08]REGIAO DESTINO
													'',;						//--[09]TABELA DE FRETE
													'',;						//--[10]TIPO DA TABELA DE FRETE
													'',;						//--[11]SEQUENC. DA TABELA DE FRETE
													'',;						//--[12]**NAO USADO**
													(cAliasQry)->DT8_DESC,;		//--[13]VALOR DE DESCONTO
													(cAliasQry)->DT8_ACRESC,;	//--[14]VALOR DE ACRESCIMO
													(cAliasQry)->DT8_CALMIN} )	//--[15]CALCULADO PELO MINIMO (1=SIM/2=NAO)

					Else
						aCmpFrt[nPos][2][nPosComp][02] += (cAliasQry)->DT8_VALPAS	//--[02]VALOR DO COMPONENTE (LIQUIDO)
						aCmpFrt[nPos][2][nPosComp][05] += (cAliasQry)->DT8_VALIMP	//--[05]VALOR DOS IMPOSTOS
						aCmpFrt[nPos][2][nPosComp][06] += (cAliasQry)->DT8_VALTOT	//--[06]VALOR DO COMPONENTE (BRUTO)
						aCmpFrt[nPos][2][nPosComp][13] += (cAliasQry)->DT8_DESC	//--[13]VALOR DE DESCONTO
						aCmpFrt[nPos][2][nPosComp][14] += (cAliasQry)->DT8_ACRESC	//--[14]VALOR DE ACRESCIMO
					EndIf
					(cAliasQry)->(DbSkip())
				EndDo
				(cAliasQry)->(DbCloseArea())
			EndIf
		EndIf
	EndIf
Next

If Len( aVFContr ) > 0
	If !aVFContr[2] .And. aVFContr[1] > 0
		//--Tratamento: Veiculo Dedicado
		//--Caso contrato esteja configurado
		//--com valor fixo a ser cobrado (Variavel), 
		//--gera mais um item na nota fiscal referente
		//--ao componente "Veiculo Dedicado":

		//--Duplica o componente 'TF' (Totalizador),
		//--pois este deve ser o ultimo elemento
		//--do vetor:
		nPos := Len( aCmpFrt )
		nPosComp := AScan( aCmpFrt[nPos,2], {|x| x[3] == 'TF'} )
		AAdd( aCmpFrt[nPos][2], aClone( aCmpFrt[nPos][2][nPosComp] ) )

		//--Altera os dados do componente
		//--que era o 'TF' e mantem o ultimo
		//--componente como o totalizador:
		cDesComp  := Posicione( 'DT3', 1, xFilial('DT3') + cCodComp, 'DT3_DESCRI' )

		aCmpFrt[nPos][2][nPosComp][01] := cDesComp			//--[01]DESCRICAO DO COMPONENTE
		aCmpFrt[nPos][2][nPosComp][02] := aVFContr[3]		//--[02]VALOR DO COMPONENTE (LIQUIDO)
		aCmpFrt[nPos][2][nPosComp][03] := cCodComp			//--[03]CODIGO DO COMPONENTE
		aCmpFrt[nPos][2][nPosComp][04] := ''				//--[04]ITEM x SD2
		aCmpFrt[nPos][2][nPosComp][05] := aVFContr[4]		//--[05]VALOR DOS IMPOSTOS
		aCmpFrt[nPos][2][nPosComp][06] := aVFContr[5]		//--[06]VALOR DO COMPONENTE (BRUTO)
		aCmpFrt[nPos][2][nPosComp][07] := DT6->DT6_CDRORI	//--[07]REGIAO DE ORIGEM
		aCmpFrt[nPos][2][nPosComp][08] := DT6->DT6_CDRDES	//--[08]REGIAO DESTINO
		aCmpFrt[nPos][2][nPosComp][09] := ''				//--[09]TABELA DE FRETE
		aCmpFrt[nPos][2][nPosComp][10] := ''				//--[10]TIPO DA TABELA DE FRETE
		aCmpFrt[nPos][2][nPosComp][11] := ''				//--[11]SEQUENC. DA TABELA DE FRETE
		aCmpFrt[nPos][2][nPosComp][12] := ''				//--[12]**NAO USADO**
		aCmpFrt[nPos][2][nPosComp][13] := 0				//--[13]VALOR DE DESCONTO
		aCmpFrt[nPos][2][nPosComp][14] := 0				//--[14]VALOR DE ACRESCIMO
		aCmpFrt[nPos][2][nPosComp][15] := '2'				//--[15]CALCULADO PELO MINIMO (1=SIM/2=NAO)

		//--Ajusta a linha totalizadora:
		nPosComp := AScan( aCmpFrt[nPos,2], {|x| x[3] == 'TF'} )
		If nPosComp > 0
			aCmpFrt[nPos][2][nPosComp][02] += aVFContr[3]		//--[02]VALOR DO COMPONENTE (LIQUIDO)
			aCmpFrt[nPos][2][nPosComp][05] += aVFContr[4]		//--[02]VALOR DOS IMPOSTOS
			aCmpFrt[nPos][2][nPosComp][06] += aVFContr[5]		//--[06]VALOR DO COMPONENTE (BRUTO)
		EndIf

		//--Ajusta o vetor auxiliar
		//--para geracao da NF de saida:
		For nCount := 1 To Len(aStruSF2)
			If AllTrim(aStruSF2[nCount,1]) == 'F2_VALBRUT'
				nPos := AScan(aDadosSF2, {|x| AllTrim(x[1]) == AllTrim(aStruSF2[nCount,1])} )
				If nPos > 0
					aDadosSF2[nPos,2] += aVFContr[5]
				EndIf
			ElseIf AllTrim(aStruSF2[nCount,1]) == 'F2_VALICM'
				nPos := AScan(aDadosSF2, {|x| AllTrim(x[1]) == AllTrim(aStruSF2[nCount,1])} )
				If nPos > 0
					aDadosSF2[nPos,2] += aVFContr[4]
				EndIf
			ElseIf AllTrim(aStruSF2[nCount,1]) $ 'F2_BASEICM|F2_VALMERC'
				nPos := AScan(aDadosSF2, {|x| AllTrim(x[1]) == AllTrim(aStruSF2[nCount,1])} )
				If nPos > 0
					aDadosSF2[nPos,2] += aVFContr[3]
				EndIf
			EndIf
		Next

	ElseIf aVFContr[2] .And. aVFContr[1] > 0
		//--Caso o contrato esteja configurado
		//--para geracao do valor fixo, monta a
		//--composicao do frete apenas com um
		//--unico componente:

		//--Componente referente ao valor
		//--fixo do contrato:
		AAdd( aCmpFrt, { cProgen, {} } )
		nPos := Len(aCmpFrt )

		cDesComp  := Posicione( 'DT3', 1, xFilial('DT3') + cCodComp, 'DT3_DESCRI' )
		AAdd( aCmpFrt[nPos][2], {	cDesComp,;			//--[01]DESCRICAO DO COMPONENTE
									aVFContr[3],;		//--[02]VALOR DO COMPONENTE (LIQUIDO)
									cCodComp,;			//--[03]CODIGO DO COMPONENTE
									'',;				//--[04]ITEM x SD2
									aVFContr[4],;		//--[05]VALOR DOS IMPOSTOS
									aVFContr[5],;		//--[06]VALOR DO COMPONENTE (BRUTO)
									DT6->DT6_CDRORI,;	//--[07]REGIAO DE ORIGEM
									DT6->DT6_CDRDES,;	//--[08]REGIAO DESTINO
									'',;				//--[09]TABELA DE FRETE
									'',;				//--[10]TIPO DA TABELA DE FRETE
									'',;				//--[11]SEQUENC. DA TABELA DE FRETE
									'',;				//--[12]**NAO USADO**
									0,;					//--[13]VALOR DE DESCONTO
									0,;					//--[14]VALOR DE ACRESCIMO
									'2'} )				//--[15]CALCULADO PELO MINIMO (1=SIM/2=NAO)

		//--Cria a linha totalizadora
		AAdd( aCmpFrt[nPos][2], {	'Total do Frete',;	//--[01]DESCRICAO DO COMPONENTE
									aVFContr[3],;		//--[02]VALOR DO COMPONENTE (LIQUIDO)
									'TF',;				//--[03]CODIGO DO COMPONENTE
									'',;				//--[04]ITEM x SD2
									aVFContr[4],;		//--[05]VALOR DOS IMPOSTOS
									aVFContr[5],;		//--[06]VALOR DO COMPONENTE (BRUTO)
									DT6->DT6_CDRORI,;	//--[07]REGIAO DE ORIGEM
									DT6->DT6_CDRDES,;	//--[08]REGIAO DESTINO
									'',;				//--[09]TABELA DE FRETE
									'',;				//--[10]TIPO DA TABELA DE FRETE
									'',;				//--[11]SEQUENC. DA TABELA DE FRETE
									'',;				//--[12]**NAO USADO**
									0,;					//--[13]VALOR DE DESCONTO
									0,;					//--[14]VALOR DE ACRESCIMO
									'2'} )				//--[15]CALCULADO PELO MINIMO (1=SIM/2=NAO)
	EndIf
EndIf

//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PREPARA A GERACAO DA NOTA ³
//³FISCAL DE SAIDA           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
If Len( aCmpFrt ) > 0
	cCdrCal := DTC->DTC_CDRCAL
	//-- Armazena o estado de calculo do documento.
	cEstCal := Posicione("DUY",1,xFilial("DUY")+cCdrCal,"DUY_EST")
	cEstOri := Posicione("DUY",1,xFilial("DUY")+DTC->DTC_CDRORI,"DUY_EST")
	
	aCabecNF   := {}
	cTipoCli   := Posicione( 'SA1', 1, xFilial('SA1')+cCliente+cLoja, 'A1_TIPO' )
	cCondPag   := Posicione( 'SA1', 1, xFilial('SA1')+cCliente+cLoja, 'A1_COND' )
	cRecISS    := Posicione( 'SA1', 1, xFilial('SA1')+cCliente+cLoja, 'A1_RECISS' )
	cA1_INCISS := Posicione( 'SA1', 1, xFilial('SA1')+cCliente+cLoja, 'A1_INCISS' )
	
	If lTM491RISS
		cRetPE := ExecBlock('TM491RISS',.F.,.F.,{ cCliente, cLoja, cRecISS })
		If ValType(cRetPE) == 'C'
			cRecISS := cRetPE
		EndIf
	EndIf

	//--Tratamento: Aliquota de ISS
	DUY->(DbSetOrder(1))
	If DUY->(DbSeek(xFilial('DUY')+cCdrCal))
		//-- Verifica se foi informada a aliquota do ISS para regiao
		nAliqISS := DUY->DUY_ALQISS
		If	nAliqISS == 0
			nAliqISS := SuperGetMv('MV_ALIQISS',,0)
		EndIf
	EndIf

	//--Tratamento: Produto de Calculo (Dados do Produto)
	DUI->(DbSetOrder(1))
	If DUI->(DbSeek(xFilial('DUI') + cDocTMS))
		If !Empty(DUI->DUI_PRDCIF)
			cCodPro := DUI->DUI_PRDCIF
		Else
			cCodPro := DUI->DUI_CODPRO
		EndIf

		SB1->(DbSetOrder(1))
		If SB1->(MsSeek(xFilial("SB1")+cCodPro))
			cCodISS  := SB1->B1_CODISS
			cTipoPro := SB1->B1_TIPO
			cUniMed  := SB1->B1_UM
			cSegUM   := SB1->B1_SEGUM
			cLocPad  := SB1->B1_LOCPAD
		EndIf
	EndIf

	//--Tratamento: Servico de Faturamento:
	aSrv := TMSA491SrvFt()
	nPos := AScan( aSrv, {|x| x[1] == cDocApoio+cTipTra} )
	If nPos > 0
		cSrv := aSrv[nPos,2]
	EndIf

	//--Monta cabecalho da Nota Fiscal:
	Aadd( aCabecNF, { 'F2_FILIAL'	, xFilial("SF2")		, NIL } )
	Aadd( aCabecNF, { 'F2_CLIENTE'	, cCliente				, NIL } )
	Aadd( aCabecNF, { 'F2_LOJA'		, cLoja					, NIL } )
	Aadd( aCabecNF, { 'F2_TIPO'		, 'N'					, NIL } )
	Aadd( aCabecNF, { 'F2_TIPOCLI'	, cTipoCli				, NIL } )
	Aadd( aCabecNF, { 'F2_COND'		, cCondPag				, NIL } )
	Aadd( aCabecNF, { 'F2_VOLUME1'	, nQtdVol 				, NIL } )
	Aadd( aCabecNF, { 'F2_PLIQUI'	, nPeso					, NIL } )
	Aadd( aCabecNF, { 'F2_PBRUTO'	, nPeso					, NIL } )
	Aadd( aCabecNF, { 'F2_EMISSAO'	, dDataBase				, NIL } )
	Aadd( aCabecNF, { 'F2_HORA'		, SubStr(Time(),1,5)	, NIL } )
	Aadd( aCabecNF, { 'F2_REGIAO'	, cCdrOri				, NIL } )
	Aadd( aCabecNF, { 'F2_EST'		, cEstCal				, NIL } )
	Aadd( aCabecNF, { 'F2_RECISS'	, cRecIss				, NIL } )
	Aadd( aCabecNF, { 'F2_MOEDA'	, 1						, NIL } )

	//--Ajusta o cabecalho da NF
	//--conforme necessidade da funcao
	//--MaNfs2Nfs():
	For nCountA := 1 To Len(aStruSF2)
		If Len(aDadosSF2) > 0 .And. Alltrim(aStruSF2[nCountA,1]) $ cCposSF2
			nPos := AScan(aDadosSF2, {|x| AllTrim(x[1]) == AllTrim(aStruSF2[nCountA,1])} )
			If nPos > 0
				AAdd(aSF2,aDadosSF2[nPos,2])
			EndIf
		Else
			If (nPos := Ascan(aCabecNF, { |x| AllTrim(x[1]) == AllTrim(aStruSF2[nCountA][1]) })) > 0
				aadd(aSF2,aCabecNF[nPos,2])
			Else
				If aStruSF2[nCountA][2] $ "C/M"
					aadd(aSF2,"")
				ElseIf aStruSF2[nCountA][2] == "N"
					aadd(aSF2,0)
				ElseIf aStruSF2[nCountA][2] == "D"
					aadd(aSF2,CtoD("  /  /  "))
				ElseIf aStruSF2[nCountA][2] == "L"
					aadd(aSF2,.F.)
				EndIf
			EndIf
		EndIf
	Next nCountA

	// Eh necessário verificar uma unica vez
	lCAT83 := SuperGetMV("MV_CAT8309",,.T.) .And. SD2->(FieldPos("D2_CODLAN")) > 0 

	//--Monta itens da Nota Fiscal:
	For nCountA := 1 To Len( aCmpFrt )
		//--Percorre a composicao do frete
		//--e vincula aos itens da Nota Fiscal:
		For nCountB := 1 To Len( aCmpFrt[nCountA,2] )
			If aCmpFrt[nCountA,2,nCountB,3] <> 'TF'
				aItemNF := {}
				nPrcVen := A410Arred( aCmpFrt[nCountA,2,nCountB,2], "C6_PRCVEN" )

				//--Calculo do Preco com ISS
				If cF4_ISS == "S"
					If cIncISS == "N" .And. ( cA1_INCISS  == "N" .Or. Empty(cIncISS) )
						nPrcVen := a410Arred( nPrcVen / (1-(nAliqISS/100)), "D2_PRCVEN" )
					Else
						If aCmpFrt[nCountA,2,nCountB,6] > 0
							nPrcVen := A410Arred( aCmpFrt[nCountA,2,nCountB,6], "D2_PRCVEN" )
						Else
							nPrcVen := A410Arred( aCmpFrt[nCountA,2,nCountB,2], "D2_PRCVEN" )
						EndIf
					EndIf
				EndIf

				If lD2Aglut
					If !Empty(aItensNF)
						nPosProd := aScan( aItensNF[Len(aItensNF)] , {|x| x[1] = 'D2_COD' } )
						nPosTes  := aScan( aItensNF[Len(aItensNF)] , {|x| x[1] = 'D2_TES' } )

						nPosItem := AScan( aItensNF, {|x| x[nPosProd][2] = cCodPro .And. x[nPosTes][2] = cTES } )
					EndIf

					If nPosItem > 0
						nPosPrcVen := aScan( aItensNF[nPosItem] , {|x| x[1] = 'D2_PRCVEN'  } )
						nPosTotal  := aScan( aItensNF[nPosItem] , {|x| x[1] = 'D2_TOTAL'   } )
						nPosPrUnit := aScan( aItensNF[nPosItem] , {|x| x[1] = 'D2_PRUNIT'  } )
					EndIf
				EndIf

				If nPosItem == 0

					//--Controla a numeracao dos
					//--itens da Nota Fiscal
					cItem := Soma1(cItem)

					Aadd( aItemNF, { 'D2_FILIAL'	, xFilial("SD2")	, NIL } )
					Aadd( aItemNF, { 'D2_TIPO'		, 'N'				, NIL } )
					Aadd( aItemNF, { 'D2_CLIENTE'	, cCliente			, NIL } )
					Aadd( aItemNF, { 'D2_LOJA'		, cLoja				, NIL } )
					Aadd( aItemNF, { 'D2_ITEM'		, cItem				, NIL } )
					Aadd( aItemNF, { 'D2_COD'		, cCodPro			, NIL } )
					Aadd( aItemNF, { 'D2_TP'		    , cTipoPro			, NIL } )
					Aadd( aItemNF, { 'D2_UM'		   , cUniMed			, NIL } )
					Aadd( aItemNF, { 'D2_SEGUM'		, cSegUM			, NIL } )
					Aadd( aItemNF, { 'D2_LOCAL'		, cLocPad			, NIL } )
					Aadd( aItemNF, { 'D2_SERVIC'	, cSrv				, NIL } )
					Aadd( aItemNF, { 'D2_QUANT'		, 1					, NIL } )
					Aadd( aItemNF, { 'D2_PRCVEN'	, nPrcVen			, NIL } )
					Aadd( aItemNF, { 'D2_TOTAL'		, nPrcVen			, NIL } )
					Aadd( aItemNF, { 'D2_PRUNIT'	, nPrcVen			, NIL } )
					Aadd( aItemNF, { 'D2_EMISSAO'	, dDataBase			, NIL } )
					Aadd( aItemNF, { 'D2_EST'		, cEstCal			, NIL } )
					Aadd( aItemNF, { 'D2_TES'		, cTES				, NIL } )
					Aadd( aItemNF, { 'D2_ALIQISS'	, nAliqISS			, NIL } )

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Atualiza CAT/83                                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lCAT83
						Aadd(aItemNF,{'D2_CODLAN',IIF(cTES == SF4->F4_CODIGO,SF4->F4_CODLAN,Posicione("SF4",1,xFilial("SF4")+cTes,"F4_CODLAN"))	,Nil})		// Codigo do CAT/83
					EndIf

					If lD2CODISS
						Aadd( aItemNF, { 'D2_CODISS'	, cCodISS			, NIL } )
					EndIf

					AAdd( aItensNF, AClone(aItemNF) )
				Else
					aItensNF[nPosItem][nPosPrcVen][2] += nPrcVen
					aItensNF[nPosItem][nPosTotal][2]  += nPrcVen
					aItensNF[nPosItem][nPosPrUnit][2] += nPrcVen
				EndIf

				//--Vincula o item na Composicao
				//--do frete
				aCmpFrt[nCountA,2,nCountB,4] := cItem

			EndIf
		Next nCountB
	Next nCountA

	//--Ajusta os itens da NF
	//--conforme necessidade da funcao
	//--MaNfs2Nfs():
	For nCountA := 1 To Len(aItensNF)
		aadd( aDocOri, 0 )
		aadd( aSD2, {} )
		For nCountB := 1 To Len(aStruSD2)
			If (nPos := Ascan(aItensNF[nCountA], { |x| AllTrim(x[1]) == AllTrim(aStruSD2[nCountB][1]) })) > 0
				aadd(aSD2[nCountA],aItensNF[nCountA,nPos,2])
			Else
				If aStruSD2[nCountB][2] $ "C/M"
					aadd(aSD2[nCountA],"")
				ElseIf aStruSD2[nCountB][2] == "N"
					aadd(aSD2[nCountA],0)
				ElseIf aStruSD2[nCountB][2] == "D"
					aadd(aSD2[nCountA],CtoD("  /  /  "))
				ElseIf aStruSD2[nCountB][2] == "L"
					aadd(aSD2[nCountA],.F.)
				EndIf
			EndIf
		Next nCountB
	Next nCountA

	//--Realiza a geracao da 
	//--nota fiscal de saida:
	If Len( aVFContr ) == 0 .Or.(Len(aVFContr) > 0 .And. (aVFContr[1] == 0 .Or. !aVFContr[2]))
		//--Se o contrato nao estiver configurado c/
		//--valor fixo ou o contrato estiver configurado
		//--com valor fixo (variavel), gera a nota fiscal
		//--considerando os valores acumulados:

		cTextoSF2  := 'MaFisAlt( "NF_UFORIGEM", cEstOri, , , , , , .F./*lRecal*/ ),'
		cTextoSF2  += 'MaFisAlt( "NF_ESPECIE", cEspecie, , , , , , .F./*lRecal*/ )'
		bFiscalSF2 := &( '{||' + cTextoSF2 + '}' )
		cNumNFS := MaNfs2Nfs(,,cCliente,cLoja,cSerNf,lMostraCtb,lAglutCtb,lCtbOnLine,,,,,,,,,,,aDocOri,aSD2,aSF2,.T.,bFiscalSF2,,bFatSE1)		           

	ElseIf aVFContr[2] .And. aVFContr[1] > 0
		//--Se o contrato estiver configurado c/
		//--valor fixo, gera a nota fiscal recalculando
		//--os valores dos impostos
		
		cNumNFS := MaNfs2Nfs(,,cCliente,cLoja,cSerNf,lMostraCtb,lAglutCtb,lCtbOnLine,,,,,,,,,,,aDocOri,aSD2,aSF2,.F.,,,bFatSE1)

	EndIf

	cNumNFS := PadR( cNumNFS, Len(SF2->F2_DOC) )

	//--Gera Documento de Transporte:
	If !Empty(cNumNFS)

		TMSA491Doc(	cNumNFS, cCliente, cLoja, cDocTMS, aCmpFrt,; 
					nValMerc, nPesoM3, nPeso, nPesoCobr, nQtdUnit,; 
					nQtdVol, cTipTra, cSrv, @nRecDT6, @nValFat, aDoctos )

	EndIf
EndIf

RestArea( aAreaSB1 )
RestArea( aAreaSF4 )
RestArea( aAreaDUY )
RestArea( aAreaSA1 )
RestArea( aAreaDT3 )
RestArea( aAreaDTC )
RestArea( aAreaDUI )
RestArea( aArea )
Return( cNumNFS )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA491Doc ³ Autor ³ Eduardo de Souza     ³ Data ³ 19/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Geracao do documento de Transporte (DTP/DT6/DT8)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TmsA491Doc(ExpA1,ExpC1,ExpC2,ExpA2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Numero da Nota fiscal gerado p/ funcao TMSGeraSD2  ³±±
±±³          ³ ExpA1 - Vetor com a Composicao do Frete (DT8)              ³±±
±±³          ³ ExpN1 - Val. Total das Mercadorias                         ³±±
±±³          ³ ExpN2 - Peso Cubado Total                                  ³±±
±±³          ³ ExpN3 - Peso Cobrado Total                                 ³±±
±±³          ³ ExpN4 - Qtde. Total de Unitizadores                        ³±±
±±³          ³ ExpN5 - Recno do DT6 gerado para referencia                ³±±
±±³          ³ ExpL1 - Cobra somente o valor Fixo do contrato (.T./.F.)   ³±±
±±³          ³ ExpN6 - Valor Fixo do Contrato                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMSA491Doc( cNumNFS, cCliente, cLoja, cDocTMS, aCmpFrt,; 
							nValMerc, nPesoM3, nPeso, nPesoCobr, nQtdUnit,;
							nQtdVol, cTipTra, cSrv, nRecDT6, nValFat, aDoctos )

Local cNumLot    := ''
Local cSerNF     := ''
Local cCodPro    := ''
Local cCliDes    := ''
Local cLojDes    := ''
Local lCliDev    := .F.

Local cIncISS    := If(SuperGetMv('MV_INCISS',,.F.),'S','N') //-- TES Incide ISS (S/N)

Local cA1_INCISS := ''
Local cRecISS    := ''

Local nCountA    := 0
Local nCountB    := 0
Local nCpoImpost := 0

Local nValFre		:= 0	//--Valor do Frete (Liquido)
Local nValImp		:= 0	//--Valor dos Impostos
Local nValTot		:= 0	//--Valor do Frete (Bruto) 
Local nValPISCOF	:= 0	//--Valor do PIS/COFINS
Local nImpSe2		:= 0	//--Valor do ICMS
Local nAcresc 	:= 0	//--Valor do Acrescimo
Local nDecresc	:= 0	//--Valor do decrescimo

Local aArea      := GetArea()
Local aAreaSA1   := SA1->( GetArea() )
Local aAreaSD2   := SD2->( GetArea() )
Local aAreaDUI   := DUI->( GetArea() )
Local aAreaSF4   := SF4->( GetArea() ) 
Local aRegra2    :={}
Local lTMSCTe    := SuperGetMv( "MV_TMSCTE",  .F., .F. ) //-- Parametro do CT-e ativo.
Local nPosSel		:= 0
Local nIni			:= 0
Local cChave		:= "" 
Local aCpoImpost	:= {}
Local cMv_Estado  := ''

If Valtype(lDUISEROUT) == "U"
	lDUISEROUT := DUI->(FieldPos("DUI_SEROUT")) > 0 //TMS11R145 - Serie Outra UF
EndIf

If	cMv_Estado == ""
	cMv_Estado := SuperGetMV("MV_ESTADO",.F.,"")//O tratamento específico abaixo para o estado do Parana foi retirado de acordo com conformidade do art. 11, II e IV da LC nº 87/96.
EndIf

cMarca		:= GetMark()

//--> Verificacao dos documentos, se estes sao iguais ou nao

nIni	:= ASCAN(aDoctos,{|e| e[CLDMARCA] == .T.})
cChave	:= aDoctos[nIni][LACLIREM] + aDoctos[nIni][LALOJREM] + aDoctos[nIni][LACLIDES] + aDoctos[nIni][LALOJDES];
		   + aDoctos[nIni][LACLIDEV] + aDoctos[nIni][LALOJDEV] + aDoctos[nIni][LACLICON] + aDoctos[nIni][LALOJCON];
		   + aDoctos[nIni][LACLIDPC] + aDoctos[nIni][LALOJDPC]
nPosSel	:= aScanX(aDoctos,{|e,i| ( cChave <> e[LACLIREM] + e[LALOJREM] + e[LACLIDES] + e[LALOJDES] + e[LACLIDEV] + e[LALOJDEV] + e[LACLICON] + e[LALOJCON] + e[LACLIDPC] + e[LALOJDPC])})


//--Tratamento: Produto de Calculo (Dados do Produto)
DUI->(DbSetOrder(1))
If DUI->(DbSeek(xFilial("DUI")+cDocTMS))
	cSerNF := DUI->DUI_SERIE
	//-- Verifica se informou serie para origem em outra filial.
	If	lDUISEROUT .And. !Empty(DUI->DUI_SEROUT)
		If	cMv_Estado <> cDUYEST
			cSerNF := DUI->DUI_SEROUT //--Serie Outra UF
		EndIf
	EndIf
	If !Empty(DUI->DUI_PRDCIF)
		cCodPro := DUI->DUI_PRDCIF
	Else
		cCodPro := DUI->DUI_CODPRO
	EndIf
EndIf

cRecISS    := Posicione( 'SA1', 1, xFilial('SA1')+cCliente+cLoja, 'A1_RECISS' )
cA1_INCISS := Posicione( 'SA1', 1, xFilial('SA1')+cCliente+cLoja, 'A1_INCISS' )

If lTM491RISS
	cRetPE := ExecBlock('TM491RISS',.F.,.F.,{ cCliente, cLoja, cRecISS })
	If ValType(cRetPE) == 'C'
		cRecISS := cRetPE
	EndIf
EndIf

//--Verifica os Valores de Impostos
//--calculados a partir da geracao
//-- Nota Fiscal de Saida
For nCountA := 1 To Len( aCmpFrt )
	SD2->( DbSetOrder(3) ) //--D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	//--Cruza os dados: 
	//--Composicao do Frete X Itens da Nota Fiscal:
	For nCountB := 1 To Len( aCmpFrt[nCountA,2] )
		If aCmpFrt[nCountA,2,nCountB,3] <> 'TF'
			If SD2->( DbSeek(xFilial('SD2')+cNumNFS+cSerNF+cCliente+cLoja+cCodPro+aCmpFrt[nCountA,2,nCountB,4]) )				
				
				DbSelectArea("SF4")
				SF4->(DbSetOrder(1))   //FILIAL+CÓDIGO
				SF4->(DbSeek(xFilial('SF4')+SD2->D2_TES))			
				
				If	SF4->F4_AGRPIS == "P" .Or. SF4->F4_AGRCOF == "C"
					aCpoImpost := TMSA200PC("TMSA491",{"SD2"})
					nValPISCOF := 0
					For nCpoImpost := 1 To Len(aCpoImpost)
						nValPISCOF += SD2->(&(aCpoImpost[nCpoImpost]))	//Soma valor do PIS/COFINS
					Next nCpoImpost												
				EndIf						
				
				If cIncISS == "N" .And. cA1_INCISS  == "N" .And.  AllTrim(Posicione( "SF4", 1, xFilial("SF4")+SD2->D2_TES, "F4_ISS") ) == "S"					
					aCmpFrt[nCountA,2,nCountB,5] := ( (SD2->D2_VALICM + nValPISCOF) * a410Arred( aCmpFrt[nCountA,2,nCountB,2] / (1-(SD2->D2_PICM/100))))/SD2->D2_PRCVEN 					
				Else
					aCmpFrt[nCountA,2,nCountB,5] := ( (SD2->D2_VALICM + nValPISCOF) * aCmpFrt[nCountA,2,nCountB,2])/SD2->D2_PRCVEN
				EndIf
				If TMSSomaImp( SD2->D2_TES, If( cIncISS=="N" .And. cA1_INCISS =="N", "N", "S") )
					aCmpFrt[nCountA,2,nCountB,6] := aCmpFrt[nCountA,2,nCountB,2] + aCmpFrt[nCountA,2,nCountB,5]
				Else
					aCmpFrt[nCountA,2,nCountB,6] := aCmpFrt[nCountA,2,nCountB,2]
				EndIf
				nValFre   += aCmpFrt[nCountA,2,nCountB,2]
				nValImp   += aCmpFrt[nCountA,2,nCountB,5]
				nValTot   += aCmpFrt[nCountA,2,nCountB,6]
			EndIf
		EndIf
	Next nCountB
Next nCountA

//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO DO LOTE DE NOTAS FISCAIS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
cNumLot := CriaVar("DTP_LOTNFC")
If __lSX8
	ConfirmSX8()
EndIf

RecLock('DTP',.T.)
	DTP->DTP_FILIAL := xFilial('DTP')
	DTP->DTP_FILORI := cFilAnt
	DTP->DTP_LOTNFC := cNumLot
	DTP->DTP_DATLOT := dDataBase
	DTP->DTP_HORLOT := StrTran(Left(Time(),5),":","")
	DTP->DTP_QTDLOT := 1
	DTP->DTP_QTDDIG := 1
	DTP->DTP_STATUS := StrZero(3,Len(DTP->DTP_STATUS)) //-- 3=Calculado
	If lTMSCTe
		DTP->DTP_TIPLOT := StrZero(3,Len(DTP->DTP_TIPLOT)) //-- 3=Eletronico
	Else
		DTP->DTP_TIPLOT := StrZero(1,Len(DTP->DTP_TIPLOT)) //-- 1=Normal
	EndIf
DTP->( MsUnlock() )

//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO DO DOCUMENTO DE TRANSPORTE (DT6)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//

aRegra2 :=  TmsRegTrib(DC5->DC5_DOCTMS, DT6->DT6_TIPFRE, DT8->DT8_CODPAS, cCliente, cLoja, DT8->DT8_CDRDES, ,cCodPro, ,DUY->DUY_EST, ,DTC->DTC_TIPNFC, DTC->DTC_SQIDES)

RecLock('DT6',.T.)
	DT6->DT6_FILIAL := xFilial('DT6')
	DT6->DT6_FILDOC := cFilAnt
	DT6->DT6_DOC    := cNumNFS
	DT6->DT6_SERIE  := cSerNF
	DT6->DT6_FILDES := cFilAnt
	DT6->DT6_FILNEG := cFilAnt
	DT6->DT6_FILDEB := cFilAnt
	DT6->DT6_DATEMI := dDataBase
	DT6->DT6_HOREMI := StrTran(Left(Time(),5),":","")
	DT6->DT6_PRZENT := dDataBase
	DT6->DT6_FILORI := cFilAnt
	DT6->DT6_DOCTMS := cDocTMS
	DT6->DT6_STATUS := StrZero(7, Len(DT6->DT6_STATUS))	//-- 7=Entregue
	DT6->DT6_BLQDOC := StrZero(2, Len(DT6->DT6_BLQDOC))	//-- 2=Nao
	DT6->DT6_PRIPER := StrZero(2, Len(DT6->DT6_PRIPER))	//-- 2=Nao
	DT6->DT6_FIMP   := StrZero(0, Len(DT6->DT6_FIMP  ))	//-- 0=Nao Impresso
	DT6->DT6_TIPFRE := Iif(aDoctos[nIni][LATPFRE] == "2" .And. nPosSel == 0 ,StrZero(2, Len(DT6->DT6_TIPFRE)),StrZero(1, Len(DT6->DT6_TIPFRE)))	//-- 1-CIF/2-FOB
	DT6->DT6_DEVFRE := Iif(aDoctos[nIni][LATPFRE] == "2" .And. nPosSel == 0 ,StrZero(2, Len(DT6->DT6_DEVFRE)),StrZero(1, Len(DT6->DT6_DEVFRE)))	//-- Remetente
	DT6->DT6_SERTMS := StrZero(3, Len(DT6->DT6_SERTMS))	//-- Entrega
	DT6->DT6_LOTNFC := DTP->DTP_LOTNFC
	DT6->DT6_VALMER := nValMerc
	DT6->DT6_PESOM3 := nPesoM3
	DT6->DT6_PESCOB := nPesoCobr
	DT6->DT6_QTDUNI := nQtdUnit
	DT6->DT6_QTDVOL := nQtdVol
	DT6->DT6_VOLORI := nQtdVol
	DT6->DT6_PESO   := nPeso
	DT6->DT6_CLIREM := cCliente
	DT6->DT6_LOJREM := cLoja
	If Len(	aRegra2) > 0
		DT6->DT6_CODMSG:= aRegra2[2]
	EndIf

	If nPosSel >= 1
		If lCliQbr .And. cTipFre == "2"
			DT6->DT6_CLIREM := cCliQbr
			DT6->DT6_LOJREM := cLojQbr
		Else
			DT6->DT6_CLIREM := cCliente
			DT6->DT6_LOJREM := cLoja
		EndIf
		//-- Regiao Origem / Regiao Destino / Filial de Debito
		SA1->(DbSetOrder(1))
		If SA1->(DbSeek(xFilial("SA1")+cCliente+cLoja))
			//--Regioes
			DT6->DT6_CDRORI := aDoctos[nIni][LACDRORI]
			DT6->DT6_CDRDES := aDoctos[nIni][LACDRDES]
			DT6->DT6_CDRCAL := aDoctos[nIni][LACDRCAL]
	
			//--Filial Debito
			If DT6->(FieldPos('DT6_FILDEB')) > 0
				cFilDeb := If( Empty( SA1->A1_FILDEB ), cFilAnt, SA1->A1_FILDEB )
			EndIf
		EndIf

		DT6->DT6_CLIDES := cCliente
		DT6->DT6_LOJDES := cLoja
		DT6->DT6_CLIDEV := cCliente
		DT6->DT6_LOJDEV := cLoja
	Else
		DT6->DT6_CLIREM := aDoctos[nIni][LACLIREM]
		DT6->DT6_LOJREM := aDoctos[nIni][LALOJREM]
		DT6->DT6_CLIDES := aDoctos[nIni][LACLIDES]
		DT6->DT6_LOJDES := aDoctos[nIni][LALOJDES]
		DT6->DT6_CLIDEV := aDoctos[nIni][LACLIDEV]
		DT6->DT6_LOJDEV := aDoctos[nIni][LALOJDEV]
		DT6->DT6_CDRORI := aDoctos[nIni][LACDRORI]
		DT6->DT6_CDRDES := aDoctos[nIni][LACDRDES]
		DT6->DT6_CDRCAL := aDoctos[nIni][LACDRCAL]
		DT6->DT6_CLICON := aDoctos[nIni][LACLICON]
		DT6->DT6_LOJCON := aDoctos[nIni][LALOJCON]
		DT6->DT6_CLIDPC := aDoctos[nIni][LACLIDPC]
		DT6->DT6_LOJDPC := aDoctos[nIni][LALOJDPC]
	EndIf

	//--Usuario responsavel
	If DT6->(FieldPos('DT6_USRGER')) > 0
		DT6->DT6_USRGER := RetCodUsr()
	EndIf

	If DT6->(FieldPos('DT6_MOEDA')) > 0
		DT6->DT6_MOEDA  := 1
	EndIf

	//**Esta alteracao foi realizada devido a inconsistencias apresentadas na geracao da NFe**

	//--Consiste a gravacao do cliente DESTINATARIO, considerando:
	//--A) Se os documentos selecionados possuirem o mesmo destinatario, considera este para geracao
	//     do Docto. de Transporte
	//--B) Se os documentos selecionados possuirem destinatarios destintos, considera o cliente DEVEDOR 
	//     do frete como destinatario.

	cCliDes := ''
	cLojDes := ''
	lCliDev := .F. //--Utiliza o cliente devedor como destinatario? (.T./.F.)

	//--Ordena o vetor aDoctos por DESTINATARIO+LOJA
	ASort(aDoctos,,, {|x,y| x[12]+x[13] < y[12]+y[13]})

	For nCountA := 1 To Len(aDoctos)
		If aDoctos[nCountA][1]
			If Empty(cCliDes) .And. Empty(cLojDes)
				cCliDes := aDoctos[nCountA,12]
				cLojDes := aDoctos[nCountA,13]
			Else
				If cCliDes+cLojDes <> aDoctos[nCountA,12]+aDoctos[nCountA,13]
					lCliDev := .T.
				EndIf
			EndIf
		EndIf
	Next nCountA

	DT6->DT6_TIPTRA := cTipTra
	DT6->DT6_SERVIC := cSrv
	DT6->DT6_CLICAL := cCliente
	DT6->DT6_LOJCAL := cLoja

	//--Valores:
	aEval(aDoctos,{|x| nAcresc+=x[LAACRESC]})
	aEval(aDoctos,{|x| nDecresc+=x[LADECRES]})
	
	DT6->DT6_VALFRE := nValFre
	DT6->DT6_VALIMP := nValImp
	DT6->DT6_VALTOT := nValTot
	DT6->DT6_VALFAT := nValTot
	DT6->DT6_ACRESC := nAcresc
	DT6->DT6_DECRES := nDecresc

	//-- Verifica se foi rodado o segundo Update do CTE.
	If lTMSCTe .And. DT6->(FieldPos("DT6_AMBIEN")) > 0
		DT6->DT6_SITCTE := '0'
		DT6->DT6_RETCTE := STR0070 //"003 - O CT-e ainda nao foi transmitido - aguarde a transmissao"
	EndIf

DT6->( MsUnLock() )

//--Guarda o RecNo do DT6 gerado:
nRecDT6 := DT6->( RecNo() )

//--Ponto de entrada apos a gravacao 
//--do documento no DT6
If lTM491DT6
	ExecBlock('TM491DT6',.F.,.F.,{DT6->DT6_FILDOC, DT6->DT6_DOC, DT6->DT6_SERIE})
EndIf

//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³GRAVACAO DA COMPOSICAO DO FRETE (DT8)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//
//--Grava a Composicao do Frete
TmsGrvDT8( 'TMSA491', DT6->DT6_FILDOC, DT6->DT6_DOC, DT6->DT6_SERIE, '', .F., aCmpFrt)

//--Retorna o valor total
//--para geracao da fatura:
nValFat := nValTot+nAcresc-nDecresc

RestArea( aArea )
RestArea( aAreaSA1 )
RestArea( aAreaSD2 )
RestArea( aAreaDUI )
RestArea( aAreaSF4 )
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491CDoc³ Autor ³ Eduardo de Souza     ³ Data ³ 19/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cancelamento de documento de Transporte                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA491CDoc()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FINA281                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA491CDoc(cFilDoc, cDoc, cSerie)

Local lTMSNFAT := SuperGetMv("MV_TMSNFAT",.F.,.T.)
Local cPrfx    := ""

Private cPrefix   := GetMv("MV_FATPREF",, "") // Prefixo da Fatura.
Private cTipo     := GetMv("MV_TIPFAT" ,, "") // Tipo da Fatura.
Private cMvSrvFat := GetMv("MV_SRVFAT",, "") // Servicos da Fatura

Default cSerie    := IIf(!Empty(SE1->E1_SERIE),SE1->E1_SERIE,SE1->E1_PREFIXO)

If ExistBlock("TM850PREF")
	cPrfx := ExecBlock("TM850PREF",.F.,.F.) //PE para manipular o prefixo da fatura
	If !Empty(cPrfx) .And. ValType(cPrfx) == "C"
		cPrefix := cPrfx
	EndIf
EndIf

//-- Estorna documentos
If lTMSNFAT
	If	TMSDelNFS( cDoc, cSerie )

		//-- Exclui documento de transporte
		DT6->(DbSetOrder(1))
		If DT6->(MsSeek(xFilial("DT6")+SE1->E1_FILORIG+cDoc+cSerie))

			//-- Exclui lote
			DTP->(DbSetOrder())
			If DTP->(MsSeek(xFilial("DTP")+DT6->DT6_LOTNFC))
				RecLock("DTP",.F.)
					DTP->(DbDelete())
				DTP->(MsUnlock())
			EndIf

			//-- Exclui composicao do documento de transporte
			DT8->(DbSetOrder(2))
			If DT8->(MsSeek(xFilial("DT8")+DT6->DT6_FILDOC+DT6->DT6_DOC+DT6->DT6_SERIE))
				While DT8->(!Eof()) .And. DT8->DT8_FILIAL + DT8->DT8_FILDOC + DT8->DT8_DOC + DT8->DT8_SERIE == xFilial("DT8") + DT6->DT6_FILDOC + DT6->DT6_DOC + DT6->DT6_SERIE
					RecLock("DT8",.F.)
					DT8->(DbDelete())
						DT8->(MsUnlock())
					DT8->(DbSkip())
				EndDo
			EndIf

			//--Exclui o Documento de Transporte
			RecLock("DT6",.F.)
				DT6->(DbDelete())
			DT6->(MsUnlock())
		EndIf
	EndIf
Else
	If	TMSDelNFS( SE1->E1_NUM, cSerie )
		//-- Exclui documento de transporte
		DT6->(DbSetOrder(1))
		If DT6->(MsSeek(xFilial("DT6")+SE1->E1_FILORIG+SE1->E1_NUM+cSerie))

			//-- Exclui lote
			DTP->(DbSetOrder())
			If DTP->(MsSeek(xFilial("DTP")+DT6->DT6_LOTNFC))
				RecLock("DTP",.F.)
					DTP->(DbDelete())
				DTP->(MsUnlock())
			EndIf

			//-- Exclui composicao do documento de transporte
			DT8->(DbSetOrder(2))
			If DT8->(MsSeek(xFilial("DT8")+DT6->DT6_FILDOC+DT6->DT6_DOC+DT6->DT6_SERIE))
				While DT8->(!Eof()) .And. DT8->DT8_FILIAL + DT8->DT8_FILDOC + DT8->DT8_DOC + DT8->DT8_SERIE == xFilial("DT8") + DT6->DT6_FILDOC + DT6->DT6_DOC + DT6->DT6_SERIE
					RecLock("DT8",.F.)
						DT8->(DbDelete())
					DT8->(MsUnlock())
					DT8->(DbSkip())
				EndDo
			EndIf

			//--Exclui o Documento de Transporte
			RecLock("DT6",.F.)
				DT6->(DbDelete())
			DT6->(MsUnlock())
		EndIf
	EndIf
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491Nat ³ Autor ³ Eduardo de Souza     ³ Data ³ 19/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazena as naturezas de Transporte                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA491Nat()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Natureza da Fatura Transporte Rodoviario           ³±±
±±³          ³ ExpC2 - Natureza da Fatura Transporte Rodoviario           ³±±
±±³          ³ ExpC3 - Natureza da Fatura Transporte Aereo                ³±±
±±³          ³ ExpC4 - Natureza da Fatura Transporte Fluvial              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA491Nat(cNat, cNatRod, cNatAer, cNatFlu)

Local cNatTipTra   := GetMv("MV_NATFTRA",, "") // 'Servicos da Fatura  
Local nTamIni      := 0
Local nPosIni      := 0
Local aNatCli      := {}
Local lRet         := .T.

Default cNatRod    := ''
Default cNatAer    := ''
Default cNatFlu    := ''

cNat := GetMv("MV_NATFAT" ,, "") // Natureza da Fatura (Generico)

If lTM491NAT
	aNatCli := ExecBlock('TM491NAT',.F.,.F.)  // -- Retorno do ponto de entrada.
	//aNatCli[1] := Natureza da Fatura (Generico)
	//aNatCli[2] := Natureza da Fatura Transporte Rodoviario
	//aNatCli[3] := Natureza da Fatura Transporte Aereo
	//aNatCli[4] := Natureza da Fatura Transporte Fluvial
	If ValType(aNatCli) <> 'A'
		aNatCli   := {}
		lTM491NAT := .F.
	EndIf
EndIf

//-- Alimenta as naturezas de transporte
If lTM491NAT
	cNat     := aNatCli[1] // Natureza da Fatura (Generico)
	If Len(aNatCli) >= 2
		cNatRod  := aNatCli[2] // Natureza da Fatura Transporte Rodoviario
	EndIf
	If Len(aNatCli) >= 3
		cNatAer  := aNatCli[3] // Natureza da Fatura Transporte Aereo
	EndIf
	If Len(aNatCli) >= 4
		cNatFlu  := aNatCli[4] // Natureza da Fatura Transporte Fluvial	
	EndIf
Else
	If !Empty(cNatTipTra)
		//-- Procura a Natureza do Transporte Rodoviario informada no parametro MV_NATFTRA
		If (nPosIni := At('1=',cNatTipTra)) > 0
			nPosIni +=2
			nTamIni := At(";",Substr(cNatTipTra,nPosIni)) - 1
			If nTamIni > 0
				cNatRod := Substr(cNatTipTra,nPosIni, nTamIni)
			Else
				cNatRod := ALLtrim(Substr(cNatTipTra,nPosIni, Len(SED->ED_CODIGO)))
			EndIf
		EndIf

		//-- Procura a Natureza do Transporte Aereo informada no parametro MV_NATFTRA
		If (nPosIni := At('2=',cNatTipTra)) > 0
			nPosIni +=2
			nTamIni := At(";",Substr(cNatTipTra,nPosIni)) - 1
			If nTamIni > 0
				cNatAer := Substr(cNatTipTra,nPosIni, nTamIni)
			Else
				cNatAer := ALLtrim(Substr(cNatTipTra,nPosIni, Len(SED->ED_CODIGO)))
			EndIf
		EndIf

		//-- Procura a Natureza do Transporte Fluvial informada no parametro MV_NATFTRA
		If (nPosIni := At('3=',cNatTipTra)) > 0
			nPosIni +=2
			nTamIni := At(";",Substr(cNatTipTra,nPosIni)) - 1
			If nTamIni > 0
				cNatFlu := Substr(cNatTipTra,nPosIni, nTamIni)
			Else
				cNatFlu := AllTrim(Substr(cNatTipTra,nPosIni, Len(SED->ED_CODIGO)))
			EndIf
		EndIf
	EndIf
EndIf
If !Empty(cNatRod) .And. !(SED->(MsSeek(xFilial("SED") + cNatRod)))
	Help(" ", 1,"TMSA49009",,AllTrim(cNatRod) + STR0046 + CRLF + STR0007,1,12) //"A Natureza"###" informada no parametro MV_NATFTRA, nao foi cadastrada"
	lRet := .F.
EndIf
If lRet .And. !Empty(cNatAer) .And. !(SED->(MsSeek(xFilial("SED") + cNatAer)))
	Help(" ", 1,"TMSA49009",,AllTrim(cNatAer) + STR0046 + CRLF + STR0007,1,12) //"A Natureza"###" informada no parametro MV_NATFTRA, nao foi cadastrada"
	lRet := .F.
EndIf
If lRet .And. !Empty(cNatFlu) .And. !(SED->(MsSeek(xFilial("SED") + cNatFlu)))
	Help(" ", 1,"TMSA49009",,AllTrim(cNatFlu) + STR0046 + CRLF + STR0007,1,12) //"A Natureza"###" informada no parametro MV_NATFTRA, nao foi cadastrada"
	lRet := .F.
EndIf
If lRet .And. Empty(cNat) .Or. !(SED->(MsSeek(xFilial("SED") + cNat)))
	Help(" ", 1, "TMSA49005") // "Natureza da Fatura invalida MV_NATFAT"
	lRet := .F.
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tmsa491Cli ³ Autor ³ Eduardo de Souza     ³ Data ³ 23/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualiza o cliente da fatura.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tmsa491Cli(ExpA1,ExpN1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - Vetor contendo todas as Faturas                     ³±±
±±³          ³ExpN1 - Linha da Fatura                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Tmsa491Cli(aFatCli,nLinha)

//-- Posiciona no cliente da Fatura
SA1->(dbSetOrder(1))
If SA1->(MsSeek(xFilial('SA1')+ aFatCli[nLinha][CLCOD]+ aFatCli[nLinha][CLLOJA]))
	A030Visual('SA1',SA1->(Recno()),2)
EndIf

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491Psq³ Autor ³ Eduardo de Souza      ³ Data ³ 03/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Pesquisa cliente                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA491Psq(ExpO1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 - List Box                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Tmsa491Psq(oLbx,aFatCli)

Local aCbx     := {}
Local cCampo   := ''
Local cOrd
Local cData    := ''
Local lSeek    := .F.
Local nOrdem   := 1
Local nSeek    := 0
Local oCbx
Local oDlg
Local oPsqGet

//-- (01) Cod.Cliente + Loja Cliente
cCampo := STR0027+"+"+STR0028
Aadd( aCbx, cCampo )
//-- (02) Nome Cliente
cCampo := STR0029
Aadd( aCbx, cCampo )
//-- (03) Valor
cCampo := STR0030
Aadd( aCbx, cCampo )


cCampo := Space( 40 )

DEFINE MSDIALOG oDlg FROM 00,00 TO 100,490 PIXEL TITLE STR0047 //"Pesquisa"

@ 05,05 COMBOBOX oCbx VAR cOrd ITEMS aCbx SIZE 206,36 PIXEL OF oDlg ON CHANGE nOrdem := oCbx:nAt

@ 22,05 MSGET oPsqGet VAR cCampo SIZE 206,10 PIXEL

DEFINE SBUTTON FROM 05,215 TYPE 1 OF oDlg ENABLE ACTION (lSeek := .T.,oDlg:End())
DEFINE SBUTTON FROM 20,215 TYPE 2 OF oDlg ENABLE ACTION oDlg:End()

ACTIVATE MSDIALOG oDlg CENTERED

If	lSeek
	cCampo := AllTrim( cCampo )
	If nOrdem == 1
		ASort( aFatCli,,,{|x,y| x[CLCOD] + x[CLLOJA] < y[CLCOD] + y[CLLOJA] })
		nSeek := Ascan( aFatCli,{ | x | PadR( x[CLCOD] + x[CLLOJA] + AllTrim(Str(x[CLVLFAT])), Len( cCampo ) ) == cCampo } )
	ElseIf nOrdem == 2
		ASort( aFatCli,,,{|x,y| x[CLNOME] < y[CLNOME] })
		nSeek := Ascan( aFatCli,{ | x | PadR( x[CLNOME] + AllTrim(Str(x[CLVLFAT])), Len( cCampo ) ) == cCampo } )
	Else
		ASort( aFatCli,,,{|x,y| x[CLVLFAT] < y[CLVLFAT] })
		nSeek := Ascan( aFatCli,{ | x | PadR( AllTrim(Str(x[CLVLFAT])), Len( cCampo ) ) == cCampo } )
	EndIf
EndIf

If	nSeek > 0
	oLbx:nAT := nSeek
	oLbx:Refresh()
EndIf

oLbx:SetFocus()

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491ChD ³ Autor ³ Telso Carneiro       ³ Data ³ 11/09/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica Tipo de documento 1=Normal;2=Documento de Apoio 1 ³±±
±±³          ³ 3=Documento de Apoio 2, para o Faturamento                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA491ChD                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA491ChD(cTMSMFat,cTipoDoc)
Local lRet := .T.

If cTMSMFat <> '2'
	//-- Verifica se o campo Documento da Fatura existe.
	lRet := .F.
	If !Empty(Posicione("DUI",1,xFilial("DUI")+cTipoDoc,"DUI_DOCFAT"))
		lRet := .T.
	Endif
Endif

If ! lRet
	Help("",1,"TMSA49101") //-- O Parametro MV_TMSMFAT esta configurado para faturar a partir do SE1
Endif

Return( lRet )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

Private aRotina	:= {	{ STR0002 ,"AxPesqui"   , 0, 1,0,.F. },;	//"Pesquisar"
						{ STR0003 ,"Tmsa850Vis" , 0, 2,0,NIL },;	//"Visualizar"
						{ STR0004 ,"Tmsa491Mnt" , 0, 3,0,NIL },;	//"Gerar"
						{ STR0005 ,"Tmsa850Exc" , 0, 6,0,NIL },;	//"Cancelar"
						{ STR0006 ,"Tmsa850Leg" , 0, 6,0,.F. } }	//"Legenda"

If ExistBlock("TM491MNU")
	ExecBlock("TM491MNU",.F.,.F.)
EndIf

Return(aRotina)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491Aju ³ Autor ³ Robson Alves         ³ Data ³ 30/07/08 ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³  Atualiza o valor fixo de contrato na fatura.              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMSA491Aju( aFatCli, nVlrTot )
Local nA       := 0
Local nB       := 0
Local nValDiff := 0
Local nValProp := 0
Local lSepServ := DUO->(FieldPos("DUO_SEPSRV") ) > 0
Local aVFContr := {}

//--Atualiza os valores dos
//--documentos:
For nA := 1 To Len( aFatCli)

	If lSepServ .And. !Empty(aFatCli[nA,CLSERVIC])

		//--Verifica se o contrato do cliente esta 
		//--configurado para cobranca de valor fixo
		aVFContr := TMSA491VlrC( aFatCli[nA,CLCOD], aFatCli[nA,CLLOJA], aFatCli[nA,CLTIPFRE], aFatCli[nA,CLSERVIC], aFatCli[nA,CLDTATE],,aFatCli[nA][CLTPFRDV] ) 

		If Len(aVFContr) > 0 .And. aVFContr[1] > 0

			//--Proporcionaliza o valor fixo
			//--do contrato de acordo com a 
			//--quantidade de documentos da 
			//--fatura:
			nValProp := Round( aVFContr[5] / Len(aFatCli[nA,CLDOCTOS]), TamSX3("DT6_VALFRE")[2] )

			For nB := 1 To Len( aFatCli[nA,CLDOCTOS] )
				aFatCli[nA, CLDOCTOS, nB, 6] := nValProp	//--Valor do Acrescimo: Acrescenta o valor fixo do contrato + Impostos
				aFatCli[nA, CLDOCTOS, nB, 8] += nValProp	//--Valor a Faturar: Considera o valor a faturar (Com o Desconto) + valor fixo do contrato + Impostos
			Next nB

			aFatCli[nA, CLVLFAT] += aVFContr[5]		//--Total da Fatura: Acrescenta o valor fixo do contrato + Impostos

			//--Retorna o Valor Total da
			//--Fatura atualizado
			nVlrTot += aVFContr[5]

			//--Verifica se existe diferenca de
			//--arredondamento:
			nValDiff := aVFContr[5] - Round( nValProp * Len(aFatCli[nA,CLDOCTOS]), TamSX3("DT6_VALFRE")[2] )
			If nValDiff <> 0
				//--Realiza o ajuste da 
				//--diferenca encontrada no
				//--primeiro docto. da Fatura:
				If nValDiff > 0
					aFatCli[nA, CLDOCTOS, 1, 6] += nValDiff
					aFatCli[nA, CLDOCTOS, 1, 8] += nValDiff
				Else
					aFatCli[nA, CLDOCTOS, 1, 6] -= (nValDiff * -1)
					aFatCli[nA, CLDOCTOS, 1, 8] -= (nValDiff * -1)
				EndIf
			EndIf
		EndIf
	EndIf
Next nA

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491VlrC³ Autor ³ Robson Alves         ³ Data ³ 30/07/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o contrato contempla um valor fixo de cobranca.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA491VlrC(  ExpC1, ExpC2, ExpC3 , ExpC4, ExpD5)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Codigo do Cliente.                                 ³±±
±±³          ³ ExpC2 - Loja do Cliente.                                   ³±±
±±³          ³ ExpC3 - Tipo de Frete                                      ³±±
±±³          ³ ExpC4 - Servico                                            ³±±
±±³          ³ ExpC5 - Data "Ate" da faixa do tipo de faturamento         ³±±
±±³          ³ ExpL5 - Contrato cobra somente valor fixo (.T./.F.)        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSA491VlrC( cCliDev, cLojDev, cTipFre , cServic, dDtAte, aContrato,cTipFreDv )
Local aRet      := {}
Local aFrtAux   := {}
Local cCdrOri   := GetMv("MV_CDRORI",,"")
Local cCdrDes   := cCdrOri
Local cDocTMS   := ''
Local cDocFAT   := ''
Local cTpCli    := ''
Local cIncISS   := Iif(SuperGetMv('MV_INCISS',,.F.),'S','N') //-- TES Incide ISS (S/N)
Local cCliGen   := Left(GetMv("MV_CLIGEN"),Len(SA1->A1_COD))
Local cLojGen   := Right(GetMv("MV_CLIGEN"),Len(SA1->A1_LOJA))
Local cCodComp  := PadR( GetMV("MV_CODCOMP",,""), Len(DT3->DT3_CODPAS) ) //Parametro para identificar o codigo do componente
Local cDesComp  := ''
Local cCodPro   := ''
Local cSerTms   := ''

Local aArea     := GetArea()
Local aAreaDC5  := DC5->( GetArea() )
Local aAreaDUI  := DUI->( GetArea() )
Local aAreaSA1  := SA1->( GetArea() )
Local aAreaDT3  := DT3->( GetArea() )
Local aAreaDUX  := DUX->( GetArea() )

If Type("aMsgErr") == "U"
	Private aMsgErr := {}
EndIf

Default aContrato  := ""
Default cTipFreDv  := ""

//--FORMATO DO VETOR "aRET"
//--[01]VALOR FIXO DO CONTRATO
//--[02]COBRA SOMENTE O VALOR FIXO DO CONTRATO (.T./.F.)
//--[03]VALOR LIQUIDO REFERENTE AO VALOR FIXO
//--[04]VALOR DOS IMPOSTOS 
//--[05]VALOR BRUTO REFERENTE AO VALOR FIXO

//--Obtem o contrato do cliente...
If Empty(aContrato)
	aContrato := TMSContrat( cCliDev, cLojDev, dDtAte, cServic, .F., cTipFre )

	//-- Caso o tipo do servico for 'transporte' e uma Devolucao Parcial, procura o contrato invertido 
	If Empty(aContrato)
		cSerTms := Posicione('DC5', 1, xFilial('DC5') + cServic, 'DC5_SERTMS')
		If cSerTms == StrZero(2,Len(DT6->DT6_SERTMS)) .And. !Empty(cTipFreDv) .And. cTipFre <> cTipFreDv   //Identifica que ha inversao de Tipo de Frete
			If cTipFre == StrZero(2,Len(DT6->DT6_TIPFRE))   //FOB, Procura o contrato (CIF) para o destinatario
				cTipFreDv:= StrZero(1,Len(DT6->DT6_TIPFRE))
			EndIf
			If cTipFre == StrZero(1,Len(DT6->DT6_TIPFRE))   //CIF, Procura o contrato (FOB) para o destinatario
				cTipFreDv:= StrZero(2,Len(DT6->DT6_TIPFRE))
			EndIf
			aContrato := TMSContrat( cCliDev, cLojDev, dDtAte, cServic, .F.,cTipFreDv )			
		EndIf
	EndIf
EndIf

If !Empty( aContrato )
	cContrato := aContrato[1,1]
	//--Verifica se o contrato contempla um valor 
	//--fixo de cobranca de faturamento.
	DUX->( DbSetOrder(2) ) //--DUX_FILIAL+DUX_NCONTR+DUX_SERVIC
	If DUX->( MsSeek( xFilial("DUX") + cContrato + cServic ) )
		If DUX->(FieldPos('DUX_VALFIX')) > 0 .And. DUX->DUX_VALFIX > 0 .And. DUX->DUX_FIXVAR <> StrZero(0, Len(DUX->DUX_FIXVAR) )
			AAdd( aRet, DUX->DUX_VALFIX )
		Else
			AAdd( aRet, 0 )
		EndIf
		If DUX->(FieldPos('DUX_FIXVAR')) > 0
			AAdd( aRet, DUX->DUX_FIXVAR == StrZero(1, Len(DUX->DUX_FIXVAR)) )
		Else
			AAdd( aRet, .F. )
		EndIf

		If aRet[1] > 0
			cDocTMS    := Posicione('DC5', 1, xFilial('DC5') + cServic, 'DC5_DOCTMS')

			//--Tratamento: Produto de Calculo
			DUI->( DbSetOrder(1) )
			If DUI->( DbSeek( xFilial('DUI') + cDocTMS ) )
				cDocFAT := DUI->DUI_DOCFAT
				If !Empty(DUI->DUI_PRDCIF)
					cCodPro := DUI->DUI_PRDCIF
				Else
					cCodPro := DUI->DUI_CODPRO
				EndIf
			EndIf

			//--Dados do Cliente
			cTpCli     := Posicione('SA1', 1, xFilial('SA1')+cCliDev+cLojDev, 'A1_TIPO') 
			cA1_INCISS := Posicione('SA1', 1, xFilial('SA1')+cCliDev+cLojDev, 'A1_INCISS')

			cDesComp  := Posicione( 'DT3', 1, xFilial('DT3') + cCodComp, 'DT3_DESCRI' )

			//--Calcula o valor dos Impostos
			//--em cima do valor fixo do contrato
			AAdd( aFrtAux, {'', {}} )
			AAdd( aFrtAux[Len(aFrtAux)][2], {	cDesComp,;	//--[01]DESCRICAO DO COMPONENTE
												aRet[1],;	//--[02]VALOR DO COMPONENTE (LIQUIDO)
												cCodComp,;	//--[03]CODIGO DO COMPONENTE
												'',;		//--[04]ITEM x SD2
												0,;			//--[05]VALOR DOS IMPOSTOS
												aRet[1],;	//--[06]VALOR DO COMPONENTE (BRUTO)
												cCdrOri,;	//--[07]REGIAO DE ORIGEM
												cCdrDes,;	//--[08]REGIAO DESTINO
												'',;		//--[09]TABELA DE FRETE
												'',;		//--[10]TIPO DA TABELA DE FRETE
												'',;		//--[11]SEQUENC. DA TABELA DE FRETE
												'',;		//--[12]**NAO USADO**
												0,;			//--[13]VALOR DE DESCONTO
												0,;			//--[14]VALOR DE ACRESCIMO
												'2' } )		//--[15]CALCULADO PELO MINIMO (1=SIM/2=NAO)

			//--Calcula os Impostos.
			//--Os valores serao atualizados no 
			//--vetor "aFrtAux":
			TmsA040Imp( aFrtAux[Len(aFrtAux)][2],;	//--Composicao do Frete
						cCliDev, cLojDev,;			//--Devedor do Frete 
						cDocFAT,; 					//--Documento de Transporte
						cTipFre,;					//--Tipo do Frete (1=CIF|2=FOB)
						cCdrDes,; 					//--Codigo da Regiao Destino
						.T.,;						//--Considera a UF de destino (.T./.F.)
						,; 							//--Aliquota do ICMS
						cFilAnt,;					//--Filial de Destino
						cTpCli,;					//--Tipo do Cliente (F=Cons.Final|L=Produtor Rural|R=Revendedor|S=Solidario|X=Exportacao)
						.F.,;						//--Calculo referente a complemento de imposto? (.T./.F.)
						cCdrOri,;					//--Codigo da regiao de origem
						cFilAnt,;					//--Filial de Origem
						cIncISS,;					//--ISS embutido no preco
						cCliDev, cLojDev,;			//--Cliente Remetente
						cCliGen, cLojGen,;			//--Cliente Destinatario
						'N',; 						//--Tipo do Documento (N=Docto. Normal|I=Complemento de Imposto)
						.F.,;						//--Exibe Help (.T./.F.)
						'0',; 						//--Tipo da Nota Fiscal (0=Normal|1=Devoluncao|2=SubContratacao)
						cCodPro ) 					//--Codigo do Produto de Calculo

			//--Retorna os Valores (Liquido/Impostos/Bruto)
			AAdd( aRet, aFrtAux[Len(aFrtAux)][2][1][2] )	//--Valor Liquido
			AAdd( aRet, aFrtAux[Len(aFrtAux)][2][1][5] )	//--Impostos
			AAdd( aRet, aFrtAux[Len(aFrtAux)][2][1][6] )	//--Valor Bruto
		Else
			//--Retorna o vetor zerado
			AAdd( aRet, 0 )	//--Valor Liquido
			AAdd( aRet, 0 )	//--Impostos
			AAdd( aRet, 0 )	//--Valor Bruto
		EndIf
	EndIf
EndIf

RestArea( aAreaDUX )
RestArea( aAreaDT3 )
RestArea( aAreaSA1 )
RestArea( aAreaDUI )
RestArea( aAreaDC5 )
RestArea( aArea )
Return( aRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA491SrvFt ³ Autor ³ TOTVS S/A          ³ Data ³ 05-Out-09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna os Servicos de Faturamento Vs. Doctos. de Apoio    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function TMSA491SrvFt()
Local nCnt     := 0
Local nPosIni  := 0
Local nTam     := 0
Local aTpSrvFt := {}
Local cSrvFat  := GetMv("MV_SRVFAT",, "") // Servicos da Fatura
Local aRet     := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³DOCTOS. APOIO x SERVICOS FAT.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aTpSrvFt, "B1=" )
Aadd( aTpSrvFt, "B2=" )
Aadd( aTpSrvFt, "C1=" )
Aadd( aTpSrvFt, "C2=" )
Aadd( aTpSrvFt, "H1=" )
Aadd( aTpSrvFt, "H2=" )
Aadd( aTpSrvFt, "I1=" )
Aadd( aTpSrvFt, "I2=" )

For nCnt := 1 To Len(aTpSrvFt)
	nPosIni := At( aTpSrvFt[nCnt], cSrvFat )
	If nPosIni <> 0
		nPosIni += 3
		nTam := At( ";", Substr(cSrvFat,nPosIni) ) - 1
		If nTam <= 0
			nTam := Len(Alltrim(Substr(cSrvFat,nPosIni))) + 1
		EndIf
		AAdd( aRet, { SubStr(aTpSrvFt[nCnt],1,2), Substr(cSrvFat,nPosIni,nTam) })
	EndIf
Next

Return( aRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaHelpºAutor  ³Raphael Zampieri    º Data ³  18/02/2009 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao para ajustar Help.                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AjustaHelp()

PutHelp("PTMSA49103",;
		{"É necessário indicar no parâmetro ","MV_PROGEN o código referente ao produto "," genérico."},;
		{""},;
		{""},;
		.F.)

PutHelp("PTMSA49104",;
		{"é necessário informar o código do ","componente de frete referente ao Veículo"," Dedicado"},;
		{""},;
		{""},;
		.F.)

PutHelp("STMSA49104",;
		{"Verifique o preenchimento do parâmetro"," MV_CODCOMP."},;
		{""},;
		{""},;
		.F.)

PutHelp("PTMSA49105",;
		{"O componente informado no parâmetro ", "'MV_CODCOMP' não é um componente válido!"},;
		{""},;
		{""},;
		.F.)

PutHelp("STMSA49105",;
		{"Informe um código de componente que ", "esteja cadastrado na tabela de ", "Componentes de Frete."},;
		{""},;
		{""},;
		.F.)

PutHelp("PTMSA85018",;
		{"Esta opção não está disponível quando o", "contrato do cliente está configurado ", "para cobrança do valor fixo (Veículo", "Dedicado)."},;
		{""},;
		{""},;
		.F.)

PutHelp("PTMSA85020",;
		{"Este faturamento utilizou uma condição ","de pagamento que gerou desdobramento ","das duplicatas. Não será permitida a ","marcação/desmarcação de documentos para ","realização de cancelamento parcial"},;
		{""},;
		{""},;
		.F.)

PutHelp("PTMSA49006",;
		{"Configurar o parâmetro MV_SRVFAT."},;
		{"Configurar el parametro  MV_SRVFAT."},;
		{"Configure the parameter MV_SRVFAT."},; 
		.F.)

PutHelp("STMSA49006",;
		{"Acessar módulo configurador e configurar","o parâmetro MV_SRVFAT conforme opções ","lá descritas."},;
		{""},;
		{""},;
		.F.)

PutHelp("PTMSA85024",;
		{"Esta fatura foi gerada por outra rotina!",       "Visualização não permitida!"  },;
		{"This invoice was generated by another routine.", "View is not allowed!"         },;
		{"Esta factura se genero por", "otra rutina. ",    "¡Visualizacion no permitida!" },;
		.T.)

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX1 ³ Autor ³ Aldo Barbosa dos Santos        ³19/11/10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza perguntas e parametros                             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)
Local aHelpPor12 := {'Tipo de Documento: Selecao do tipo de ',  'documento que será utilizado para ',      'a geracao da fatura'}
Local aHelpEsp12 := {'Tipo de Documento: Selecao do tipo de ',  'documento que será utilizado para ',      'a geracao da fatura'}
Local aHelpEng12 := {'Tipo de Documento: Selecao do tipo de ',  'documento que será utilizado para ',      'a geracao da fatura'}

//PutSx1(cGrupo    ,cOrdem,cPergunt   ,cPerSpa    ,cPerEng      			,cVar    ,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,	cF3, cGrpSxg,cPyme,
//	cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,;
//	cDef02,cDefSpa2,cDefEng2,;
//	cDef03,cDefSpa3,cDefEng3,;
//	cDef04,cDefSpa4,cDefEng4,;
//	cDef05,cDefSpa5,cDefEng5,;
//	aHelpPor,aHelpEng,aHelpSpa,cHelp)
cPerg := PADR(cPerg,Len(SX1->X1_GRUPO))
PutSx1(cPerg, '12', STR0066+'?', STR0066+'?', STR0066+'?', 'mv_chc', 'C', 01, 0, 0, 'G',"TM491VLD('12',mv_par12)",'TIPDOC','','', 'mv_par12',''               ,''               ,''               ,''       ,''               ,''               ,''               ,''               ,''               ,''               ,''           ,''            ,''            ,'','','', aHelpPor12, aHelpEsp12, aHelpEng12)

//-- Incluir Help
PutSX1Help("P."+AllTrim(cPerg)+"12.",aHelpPor12,aHelpEng12,aHelpEsp12)

//-- Verifica se a pergunta 08 esta atualizada
If	SX1->(MsSeek(cPerg+'12', .F.) .And. X1_F3 <> 'TIPDOC')
	Reclock('SX1', .F.)
	SX1->X1_F3 := 'TIPDOC'
	MsUnlock()
EndIf

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX6 ºAutor  ³Helio Novais        º Data ³  08.jan.08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajusta o SX6 devido a implementacao do Wizard               º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX6()
Local aAreaSX6 := SX6->(GetArea())
Local aSX6     := {}
Local aEstrut  := {	"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG",;
					"X6_DESC1","X6_DSCSPA1","X6_DSCENG1","X6_DESC2","X6_DSCSPA2",;
					"X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}
Local i        := 0
Local j        := 0

AAdd( aSX6,	{"  ",;														//--X6_FIL
				"MV_FATMAIL",;											//--X6_VAR
				"C",;													//--X6_TIPO
				"Destinatarios para envio de email de resumo de faturamento via Schedule",;	//--X6_DESCRIC
				"Destinatarios para envio de email de resumo de faturamento via Schedule",;													//--X6_DSCSPA
				"Destinatarios para envio de email de resumo de faturamento via Schedule",;													//--X6_DSCENG
				"",;													//--X6_DESC1
				"",;													//--X6_DSCSPA1
				"",;													//--X6_DSCENG1
				"",;													//--X6_DESC2
				"",;													//--X6_DSCSPA2
				"",;													//--X6_DSCENG2
				""	,;													//--X6_CONTEUD
				""	,;													//--X6_CONTSPA
				""	,;													//--X6_CONTENG
				"S"} )													//--X6_PROPRI

SX6->( dbSetOrder(1))
For i:= 1 To Len(aSX6)
	If SX6->( ! dbSeek(aSX6[i,1]+aSX6[i,2]))
		RecLock("SX6",.T.)
		For j:=1 To Len(aSX6[i])
			SX6->( FieldPut(FieldPos(aEstrut[j]),aSX6[i,j]))
		Next j
		SX6->( MsUnLock())
	EndIf
Next

RestArea(aAreaSX6)

Return Nil


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSXD ³ Autor ³ Aldo Barbosa dos Santos        ³06/01/11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza os dados do SXD                                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSXD()
// atualiza o SXD Rotinas do Schedule
SXD->( Dbsetorder(1))
if SXD->( ! Dbseek("TMSA491"))
	RecLock("SXD",.T.)
	SXD->XD_TIPO	:= "R"
	SXD->XD_FUNCAO	:= "TMSA491"
	SXD->XD_PERGUNT	:= "TMA490"
	SXD->XD_ORDBRZ	:= ""
	SXD->XD_ORDENG	:= ""
	SXD->XD_ORDSPA	:= ""
	SXD->XD_PROPRI	:= "S"
	SXD->XD_TITBRZ	:= "Faturamento Automatico via Schedule"
	SXD->XD_TITSPA	:= "Faturamento Automatico via Schedule"
	SXD->XD_TITENG	:= "Faturamento Automatico via Schedule"
	SXD->XD_DESCBRZ	:= "Este programa permite o faturamento Automatico via Schedule"
	SXD->XD_DESCSPA	:= "Este programa permite o faturamento Automatico via Schedule"
	SXD->XD_DESCENG	:= "Este programa permite o faturamento Automatico via Schedule"
	SXD->XD_DEVICE	:= "M"
	SXD->( MsUnLock())
Endif

Return( Nil )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSXB ³ Autor ³ Aldo Barbosa dos Santos        ³06/01/11³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza os dados do SXB                                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSXB()

Local aSXB      := {}
Local aEstrut   := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
Local i         := 0
Local j         := 0
Local aArea     := GetArea()
Local cAliasSXB := PadR("TIPDOC",Len(SXB->XB_ALIAS))

SXB->( dbSetOrder(1))

AAdd(aSXB,{	cAliasSXB,;					//Alias
				'1',;					// Tipo
				"01",;					// Sequencia
				"RE",;					// Coluna
				"Tipo de Documento",;	// Descricao	
				"Tipo",;				// Descricao - Espanhol
				"Type",;				// Descricao - Ingles
				"SA1" } )				// Conteudo

AAdd(aSXB,{	cAliasSXB,;					//Alias
				'2',;					// Tipo
				"01",;					// Sequencia
				"01",;					// Coluna
				"Tipo de Documento",;	// Descricao
				"Tipo",;				// Descricao - Espanhol
				"Type",;				// Descricao - Ingles
				"TM491Doc()"} )			// Conteudo

AAdd(aSXB,{	cAliasSXB,;					//Alias
				'5',;					// Tipo
				"01",;					// Sequencia
				"",;					// Coluna
				"",;					// Descricao
				"",;					// Descricao - Espanhol
				"",;					// Descricao - Ingles
				"VAR_IXB" } )			// Conteudo

For i:= 1 To Len(aSXB)
	If SXB->( !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4]))
		RecLock("SXB",.T.)

		For j := 1 To Len(aSXB[i])
			SXB->( FieldPut(FieldPos(aEstrut[j]),aSXB[i,j]))
		Next j
		SXB->( MsUnLock())
	EndIf
Next i

RestArea( aArea )

Return Nil 


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TM491DOC ³ Autor ³Aldo Barbosa dos Santos³ Data ³23.11.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Consulta F3 para visualizar tipo de documento              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TM491DOC(cCampo)
Local lTodos := .F.
Local xRet
Default cCampo  := ReadVar()

xRet := Tm491Perg(cCampo,,,.T.,,lTodos)

Return( xRet )



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TM491Perg ³ Autor ³Aldo Barbosa dos Santos³ Data ³23.11.2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exibe a tela do F3 do pergunte                              ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Nome do Campo                                      ³±±
±±³          ³ ExpL2 - Seleciona opcao via consulta F3                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Retorno  ³ Logico                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function Tm491Perg(cCampo)
Local nTmsItem  := 0
Local nPosIni   := 0
Local nTamIni   := 0
Local aRet      := {}
Local aTipoDoc  := {}
Local cTitulo   := STR0041  //"Selecao do Tipo de Documento"
Local lRet      := .T.
Local nA, nCnt

aTpSrvFat := {}
aRetSvc   := {}

// carrega o vetor com os tipos de documento
cDOCTMS  := &(cCampo)  // variavel necessaria para o TMSValField
aTipoDoc := TMSValField('cDOCTMS',.F.,'',.F.,.T.,.F.,.T.)

// acrescenta o tipo Normal

Aadd( aTipoDoc, {' ',  ' '})
AIns ( aTipoDoc, 1 )
aTipoDoc[1] := {' ',  STR0042}  //'Normal'

// valida a digitacao do pergunte
lRet := Tm491Vld( '12', &(cCampo) )

//-- Apresenta a tela para selecao do item.
If	lRet
	nTmsItem := TmsF3Array( {STR0062,STR0063}, aTipoDoc, cTitulo, Nil, Nil, Nil )  // 	"Código"#"Descrição"

	If	nTmsItem > 0
		//-- VAR_IXB eh utilizada como retorno da consulta F3 TIPDOC.
		VAR_IXB := aTipoDoc[ nTmsItem, 1 ]
	EndIf
EndIf

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tm491Vld  ³ Autor ³ Aldo Barbosa dos Santos        ³23/11/10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Validacao do pergunte do programa TMSA491                   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA491                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Tm491Vld(cPerg, cDado)
Local cTMSMFat  := GetMV("MV_TMSMFAT",,"") //-- Modo de Faturamento:1-Faturamento a partir do SE1;2=Faturamento a partir do DT6
Local lRetorno := .T.
Local aTipoDoc := {}

// validacao dos perguntes do programa TMSA491
If cPerg == '12'  // Valid da pergunta 12 "Tipo de Documento"
	cDocTms := cDado // variavel necessaria para o TMSValField
	aTipoDoc := TMSValField('cDOCTMS',.F.,'',.F.,.T.,.F.,.T.)

	// acrescenta o tipo Normal
	Aadd( aTipoDoc, {' ',  ' '})
	AIns ( aTipoDoc, 1 )
	aTipoDoc[1] := {' ',  STR0042}  //'Normal'

	lRetorno := ( Ascan( aTipoDoc, { |x| x[1] ==  cDado }) > 0 )
	If ! lRetorno
		Aviso(STR0060, STR0066+" "+STR0067+" !", {STR0061} ) //"AVISO"#"Tipo de Documento"#"inválido"#"OK"
	Else
		lRetorno := TMSA491ChD(cTMSMFat,cDocTms)
	EndIf

EndIf

Return( lRetorno )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Tm491Mail ³ Autor ³ Aldo Barbosa dos Santos        ³25/11/10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Prepara os dados para envio de email                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TM491Mail()
Local aArea       := GetArea()
Local lSendMail   := .F.
Local nAux        := 0
Local cSubject    := ""
Local cBody       := ""
Local cMsgErr     := ""
Local aDestE      := {}
Local cDestE      := GetMv("MV_FATMAIL",, "") // destinatarios do email de faturamento via schedule
Local lTM491MAIL  := ExistBlock('TM491MAIL')  // ponto de entrada que permite ajustar envio de email
Local aTM491MAIL  := {}

// se o parametro de destinatarios de envio de email estiver vazio ignora o envio
If ValType(cDestE) <> "C" .or. ! Empty(cDestE)
	Return Nil
EndIf

aDestE := StrTokArr(cDestE,";")
If Len(aDestE) == 0
	Return Nil
EndIf

cSubject	:= ''+STR0059+' - ' + Dtoc(dDataBase) + ' - ' + Time()

// corpo principal do email com o resumo do emvio
cBody	:= '<HTML>'
cBody	+= ' <HEAD>'
cBody	+= '  <TITLE>'+STR0059+' '+STR0057+' - Filial '+cFilAnt+'</TITLE>' // "Faturamento Automático"#"via Schedule"
cBody	+= ' </HEAD>'
cBody	+= ' <BODY>'
cBody	+= '  <H1>'
cBody	+= '   <FONT SIZE="4" COLOR="#000099">'
cBody	+= '    <B>'+STR0059+' - Filial '+cFilAnt+'</B>'  // "Faturamento Automático"
cBody	+= '   </FONT>'
cBody	+= '  </H1>'
cBody	+= '  <H1><HR></H1>'

// adiciona as mensagens contidas no vetor 
If Len(aMsgSch) > 0
	cBody	+= '  <H1>'
	cBody	+= '   <FONT SIZE="4" COLOR="#000000">'
	cBody	+= '    '+STR0064+' : ' // "Mensagens do processamento"
	cBody	+= '   </FONT>'
	cBody	+= '  </H1>'

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MONTAGEM DO E-MAIL³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nAux := 1 To Len(aMsgSch)
		cBody += '<BR>&nbsp;&nbsp;-&nbsp;' + aMsgSch[nAux]
	Next
	cBody	+= '  <H1><HR></H1>'
EndIf

cBody	+= '  <H1>'
cBody	+= '   <FONT SIZE="2" COLOR="#FF0000">'
cBody	+= '    '+STR0059+'&nbsp;'+Dtoc(Date())+' as '+Time()
cBody	+= '   </FONT>'
cBody	+= '  </H1>'
cBody	+= ' </BODY>'
cBody	+= '</HTML>'

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³PONTO DE ENTRADA PARA MANIPULAR A MENSAGEM         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTM491MAIL := ExecBlock('TM491MAIL',.F.,.F.,{cSubject,cBody,aDestE,aMsgSch})
If ValType(aTM491MAIL ) == 'A'
	If ValType(aTM491MAIL[1]) == 'C'
		cSubject := aTM491MAIL[1]			// assunto
	EndIf
	If ValType(aTM491MAIL[2]) == 'C'
		cBody := aTM491MAIL[2]				// corpo do email
	EndIf
	If ValType(aTM491MAIL[3]) == 'A'
		aDestE := aClone(aTM491MAIL[3])		// destinatarios
	EndIf
	If ValType(aTM491MAIL[4]) == 'A'
		aMsgSch := aClone(aTM491MAIL[4])	// mensagens de erro
	EndIf
EndIf

// se nao tem assunto, ou corpo, ou destinatario - nao envia email para nao dar erro
If ! Empty(cSubject) .and. !Empty(cBody) .and. !Empty(aDestE)
	lSendMail := TMSMAIL( aDestE, Nil, cSubject, cBody, .F., '3', @cMsgErr, lTM491MAIL )

	If !lSendMail .And. !Empty(cMsgErr)
		ConOut(cMsgErr)  //-- Ocorreu um problema no envio do e-mail:
	EndIf
EndIf

RestArea(aArea)
Return Nil



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ExecSchedule³ Autor ³ Aldo Barbosa dos Santos      ³21/12/10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna se o programa esta sendo executado via schedule     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ExecSchedule()
Local lRetorno := .T.

lRetorno := IsBlind()

Return( lRetorno )


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AdicionaMsg³ Autor ³ Aldo Barbosa dos Santos       ³22/12/10³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Adiciona Mensagem no vetor do schedule                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AdicionaMsg(cMsg)
Local cDestE   := SuperGetMv("MV_FATMAIL",, "")    // destinatarios do email de faturamento via schedule
Local nThreads := SuperGetMv("MV_TMSTHRE", , 0)

If ! Empty(cDestE) .And. nThreads=0
	Aadd(aMsgSch, cMsg) // adiciona mensagem ao vetor para envio por email
Else
	Conout(" > TMSA491 - "+cMsg)
EndIf

Return Nil
