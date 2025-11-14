#INCLUDE "TMSA250.CH"
#INCLUDE "PROTHEUS.CH"

//-- Inicio Redespacho
//-- Diretivas indicando as colunas dos documentos da viagem Do TMSA141
#define CTSTATUS		1
#define CTSTROTA		2
#define CTMARCA	   	3
#define CTSEQUEN		4
#define CTARMAZE		5
#define CTLOCALI		6
#define CTFILDOC		7
#define CTDOCTO			8
#define CTSERIE			9
#define CTREGDES		10
#define CTDATEMI		11
#define CTPRZENT		12
#define CTNOMREM		13
#define CTNOMDES		14
#define CTQTDVOL		15
#define CTVOLORI		16
#define CTPLIQUI		17
#define CTPESOM3		18
#define CTVALMER		19
#define CTVIAGEM		20
#define CTSEQDA7		21
#define CTSOLICI		22			//-- DUE_NOME
#define CTENDERE		23			//-- DUE_END
#define CTBAIRRO		24			//-- DUE_BAIRRO
#define CTMUNICI		25			//-- DUE_MUN
#define CTDATSOL		26			//-- DT5_DATSOL
#define CTHORSOL		27			//-- DT5_HORSOL
#define CTDATPRV		28			//-- DT5_DATPRV
#define CTHORPRV		29			//-- DT5_HORPRV
#define CTDOCROT		30			//-- Codigo que identifica a q rota pertence o documento
#define CTBLQDOC		31			//-- Tipos de bloqueio do documento
#define CTNUMAGE		32			//-- Numero do Agendamento( Carga Fechada ).
#define CTITEAGE		33			//-- Item do Agendamento( Carga Fechada ).
#define CTSERTMS		34			//-- Tipo do Servico.
#define CTDESSVT		35			//-- Descricao do Servico.
//-- Fim Redespacho

Static lTM250Par  := ExistBlock('TM250PAR')
Static lTMA250Grv := ExistBlock('TMA250Grv')
Static lTMA250Fil := ExistBlock('TMA250FIL')
Static lTM250COND := ExistBlock('TM250COND')
Static lTM250MNU  := ExistBlock('TM250MNU')
Static lTM250NfOp := ExistBlock('TM250NfOp')
Static lTM250Desp := ExistBlock('TM250Desp')
Static lTM250Prc  := ExistBlock('TM250Prc')
Static lTM250FIM  := ExistBlock('TM250FIM')
Static lTM250BUT  := ExistBlock('TM250BUT')	//-- Inclui Botao na Enchoice, somente de visualizacao.
Static lTM250SLD  := ExistBlock('TM250SLD')
Static lTM250XML  := ExistBlock('TM250XML')
Static lTM250CMP  := ExistBlock('TM250CMP')
Static lTM250PER  := ExistBlock("TM250PER")	//-- Ponto de entrada utilizado para trocar o conteudo dos perguntes, criado p/ o Redespacho.
Static lTM250IND  := ExistBlock("TM250IND")	//-- permite alterar filtro padrao na geracao de contrato carreteiro por periodo
Static cFilDeb    := ""
Static lExcSched250 := IsBlind()	//--> Variável que será utilizada para definir se a excução é vai Schedule.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ TMSA250  ³ Autor ³Patricia A. Salomao    ³ Data ³22.02.2002  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao do Contrato de Carreteiro                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA250()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ NIL                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaTMS - Gestao de Transporte                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA250()
Local lLibCTC     := SuperGetMV( 'MV_LIBCTC',, .F. )
Local aCores      := NIL
Local lTMSOPdg    := SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local lTabDFI     := AliasIndic("DFI")
Local lTabDYI     := AliasIndic("DYI")
Local lTabDTY     := DTY->(FieldPos("DTY_CODOBS")) > 0
Local lPainel     := .F.
Private cCadastro := STR0001 //"Contrato de Carreteiro"
Private aRotina	  := MenuDef(lLibCTC,lTMSOPdg,lTabDFI,lTabDTY,lTabDYI)

If Type("aPanAgeTMS") == "U"
	aPanAgeTMS := Array(6)
EndIf

lPainel := IsInCallStack("TMSAF76") .And. !Empty(aPanAgeTMS)

If lLibCTC .Or. lTMSOPdg
	aCores := Tmsa250Cor()
EndIf

//-- Ajusta os Helps do Programa
TMSA250Hlp()

//-- Ajusta as Perguntas (SX1)
TMSA250Sx1()

//--Chamada novamente neste ponto do programa, pois este SX3 pode ser utilizado
//--no contrato por periodo, por viagem e de complemento
AjustaSX3()

//-- Verifica a existencia do indice 5 no arquivo SDG (Mov. Custos de Transporte)
If nModulo == 43 .And. !TMA250IndSDG()
	Return .F.
EndIf
//--> Verifica se a rotina está sendo executada via SCHEDULE.
If !IsBlind()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lPainel
		If (at("(",aPanAgeTMS[6])>0)
			&(aPanAgeTMS[6])
		Else
			&(aPanAgeTMS[6] + "('" + aPanAgeTMS[1] + "'," + StrZero(aPanAgeTMS[2],10) + "," + StrZero(aPanAgeTMS[3],2) + ")")
		Endif
	Else
		MBrowse(6,1,22,75,'DTY',,,,,,aCores)
	EndIf
Else

	// Seta job para não consumir licensas
	RpcSetType(3)
	
	// Seta job para empresa filial desejada
	RpcSetEnv( cEmpAnt, cFilAnt,,,'TMS')

	//--> STR0190 = >> TMSA250 INICIADO GERAÇÃO DE CONTRATO CARRETEIRO - (POR PERIODO)
	//--> STR0214 = Empresa
	//--> STR0214 = Filial 
	ConOut(STR0190+" - " + STR0214 +": " +cFilAnt+" - " +STR0213 +": "+cEmpAnt+ " - "+Dtoc(Date())+" "+Time())     
	
	TMSA250Mnt("DTY",0, 4,Nil,Nil,Nil)
	//Limpa o ambiente, liberando a licença e fechando as conexões    
//	RpcClearEnv() 
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Mnt  ³ Autor ³ Patricia A. Salomao ³ Data ³22.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Manutencao Contrato de Carreteiro                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Alias do arquivo                                    ³±±
±±³          ³ExpN1 = Numero do registro                                  ³±±
±±³          ³ExpN2 = Opcao selecionada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³NIL                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMSA250Mnt(cAlias,nReg, nOpcx,lReserv,lConfirma,lVgeExpr)

Local oEnchoice
Local oDlg
Local aSays      := {}
Local aButtons   := {}
Local aPosEnch   := {}
Local aVisual    := {}
Local aRet       := {}
Local aMsgErr    := {}
Local nOpca      := 0
Local lRet       := .T.
Local cPrefixo   := ""
Local cCodForn   := ""
Local cLojForn   := ""
Local cFilOri    := ""
Local cViagem    := ""
Local aArea      := GetArea()
Local aAreaDTY   := DTY->(GetArea())
Local cVerbMot   := GetMV('MV_VERBMOT',,'') // Codigo da Verba do Motorista 
Local nIndex
Local cArqDTQ
Local cFilDTQ
Local cSeek 
Local aVisErr    := {}
Local aSetKey    := {}
Local lAglutina
Local lDigita
Local nCntFor
Local lTM250Est  := ExistBlock('TM250EST')
Local lTM250Peri := ExistBlock('T250PER')
Local lTM250TOk  := ExistBlock('TM250TOK')
Local cAliasDTY  := ''
Local cQuery     := ''
Local lValRb1    := DTR->(FieldPos("DTR_VALRB1")) > 0
Local lValRb2    := DTR->(FieldPos("DTR_VALRB2")) > 0
Local cFilOld    := ''
Local lLibCTC    := SuperGetMV( 'MV_LIBCTC',, .F. )
Local lTMSOPdg   := SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local lRepom     := SuperGetMV('MV_VSREPOM',,'1') == '2'
Local aMovtos    := {}
Local lTabDFI    := AliasIndic("DFI") .And. nModulo==39
Local cRetPE     := ""
Local cFiltro    := ""
Local cTabCTC    := ""
Local cFilCtc    := ""
Local cArqCtc    := ""
Local cTipUso    := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Local cSeekSDG   := ""
Local bWhileSDG  := {||.T.}
Local cSeekDVP   := ""
Local bWhileDVP  := {||.T.}
Local cFilSav    := cFilAnt // Salvando a Filial Original
Local cAliasDFV  :=''
Local cAliasDUD  :=''
Local aCabec     := {}

// Inicio Redespacho
Local lDelVRdp   := .F.
Local cPercur
Local cRota
Local aDocAux    := Array( 34 )
Local aAreaDTQ   := ""
Local aDocDfv    := {}
Local nA         := 0
Local lRedesp    := AliasInDic('DFV')
// Fim Redespacho

Local cTXTLG250   := ""
Local _nX		  := 0

Local cAliasQry   := ""
Local aAreaAux    := {}

Default lReserv   := .T.
Default lConfirma := .T.
Default lVgeExpr  := .F.
// Inicio Redespacho
Private aRota     := {}
Private aDocto    := {}
// Fim Redespacho

Private cPrefDeb   := ""
Private cUniao     := GetMV("MV_UNIAO")	// Cod. para Pagto. do Imposto de Renda
Private cNatuCTC   := ""					// Natureza Contrato de Carreteiro
Private cNatuPDG   := ""
Private cNatuDeb   := ""
Private cTipCTC    := Padr( GetMV("MV_TPTCTC"), Len( SE2->E2_TIPO ) )    // Tipo Contrato de Carreteiro
Private cTipPDG    := Padr( GetMV("MV_TPTPDG"), Len( SE2->E2_TIPO ) )    // Tipo Pedagio
Private cTipPre    := Padr( GetMV("MV_TPTPRE"), Len( SE2->E2_TIPO ) )    // Tipo Premio
Private cCodDesCTC := Padr( GetMV("MV_DESCTC"), Len( DT7->DT7_CODDES ) ) // Codigo de Despesa de contrato de carreteiro 
Private cCodDesPDG := Padr( GetMV("MV_DESPDG"), Len( DT7->DT7_CODDES ) ) // Codigo de Despesa de Pedagio
Private cCodDesPRE := Padr( GetMV("MV_DESPRE"), Len( DT7->DT7_CODDES ) ) // Codigo de Despesa de Premio
Private lExibeLanc := .F.
Private lOnline    := .F.
Private cContrat
Private aTela[0][0]
Private aGets[0]
Private nHdlPrv				// Endereco do arquivo de contra prova dos lanctos cont.
Private cLoteCTC			// Numero do lote para lancamentos do TMS
Private cArquivo			// Nome do arquivo contra prova
Private nTotal      := 0	// Total dos lancamentos contabeis
Private aRecSDGBai  := {}	// Contabiliza a partir da Baixa da Despesa
Private aRecSDGEmi  := {}	// Contabiliza a partir da Emissao da Despesa
Private lCriaHeader := .T.	// Para criar o header do arquivo Contra Prova
Private lMsErroAuto := .F.

Private aMsgErPa     := {} //--> Array com mensagem de LOG de Processamento.
Private nValBan		:= 0


If nModulo==39 .And. !AliasIndic("DFI")
	Aviso( STR0001 , STR0149 ,{'Ok'}) //--"Contrato Carreteiro"###"Para utilizar esta rotina, primeiramente é necessário a execução do update para criação de tabelas e campos - Frete Embarcador"
	Return( .F. )
EndIf

If lTM250Par
	cNatuPDG := ExecBlock('TM250PAR',.F.,.F.,{2})
	cNatuDeb := ExecBlock('TM250PAR',.F.,.F.,{3})
	If ValType(cNatuPDG) <> 'C'
		cNatuPDG := Padr( GetMV("MV_NATPDG"), Len( SE2->E2_NATUREZ ) ) // Natureza Pedagio
	EndIf
	If ValType(cNatuDeb) <> 'C'
		cNatuDeb := Padr( GetMV("MV_NATDEB"), Len( SE2->E2_NATUREZ ) ) // Natureza Utilizada nos Titulos Gerados para a Filial de Debito
	EndIf
Else
	cNatuPDG := Padr( GetMV("MV_NATPDG"), Len( SE2->E2_NATUREZ ) ) // Natureza Pedagio
	cNatuDeb := Padr( GetMV("MV_NATDEB"), Len( SE2->E2_NATUREZ ) ) // Natureza Utilizada nos Titulos Gerados para a Filial de Debito
EndIf

//-- Se o parametro MV_TPTCTC nao estiver preenchido
If Empty(cTipCTC)
	If Len(cFilAnt) > 2
		Final(STR0186,STR0187)//--'O parametro MV_TPTCTC deve ser preenchido quando a Gestão Corporativa','estiver ativa.'
	Else
		cTipCTC := Padr( "C"+cFilAnt, Len( SE2->E2_TIPO ) ) // Tipo Contrato de Carreteiro
	EndIf
EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona numero do Lote para Lancamentos do Estoque         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
If cTipUso == "1" //--TMS
	dbSeek(xFilial()+"09TMS")
	cLoteCTC:=IIF(Found(),Trim(X5_DESCRI),"TMS ")
ElseIf cTipUso == "2" //--OMS
	dbSeek(xFilial()+"09OMS")
	cLoteCTC:=IIF(Found(),Trim(X5_DESCRI),"OMS ")
EndIf

If lExcSched250
	GerLogPerg("TM250A")
EndIf

If !TMA250Param()
	TMS250LOG(aMsgErPa) //--> Grava Log de processamento.
	Return( .F. )
EndIf

If nOpcx == 3  // Gerar Contrato Por Viagem ou Carga
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as perguntas selecionadas                            ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ mv_par01 - Viagem De ? ou Carga de ?                         ³
	//³ mv_par02 - Viagem Ate ? ou Carga Ate ?                       ³
	//³ mv_par03 - Mostra lancamentos contabeis    ?                 ³
	//³ mv_par04 - Aglutina lancamentos contabeis  ?                 ³
	//³ mv_par05 - Tipo da Frota      ?                              ³
	//³ mv_par06 - Contabiliza on Line ?                             ³
	//³ mv_par07 - Gera Contratos para ?                             ³
	//³ mv_par08 - Filial Origem       ?                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If ValType(cFilAnt) == 'C'
		SX1->(DbSetOrder(1))
		If SX1->( MsSeek(Padr("TMA250",Len(SX1->X1_GRUPO))+"08"))
			Reclock("SX1",.F.)
			SX1->X1_CNT01 := cFilAnt
			SX1->( MsUnlock() )
		EndIf
	EndIf

	If cTipUso == "1" //--TMS
		Pergunte("TMA250",.F.,,,,,.F.)

		//-- Ponto de entrada utilizado para trocar o conteudo dos perguntes, criado p/ o Redespacho.
		If lTM250PER
			ExecBlock('TM250PER',.F.,.F.)
		EndIf

	ElseIf cTipUso == "2" //--OMS
		Pergunte("OMA250",.F.,,,,,.F.)
	EndIf
	lExibeLanc := Iif(mv_par03 == 2,.F.,.T.)
	lOnline    := Iif(mv_par06 == 2,.F.,.T.)

	If lConfirma //-- Verifica se devera confirmar tela
		Aadd( aSays, STR0006 ) //"Este programa tem como finalidade gerar os Contratos de Carreteiro"
		If cTipUso == "1" //--TMS
			Aadd( aSays, STR0010 ) //"levando-se em consideracao o Intervalo de Viagem Informado ..."
		ElseIf cTipUso == "2" //--OMS
			Aadd( aSays, "levando-se em consideracao o Intervalo de Carga Informado ..." ) //
		EndIf
		Aadd( aButtons, { 1, .T., {|o| nOpca := 1, o:oWnd:End() } } )
		Aadd( aButtons, { 2, .T., {|o| o:oWnd:End() } } )
		If cTipUso == "1" //--TMS
			Aadd( aButtons, { 5, .T., {|| Pergunte("TMA250",.T.) } } )
		ElseIf cTipUso == "2" //--OMS
			Aadd( aButtons, { 5, .T., {|| Pergunte("OMA250",.T.) } } )
		EndIf

		FormBatch( cCadastro, aSays, aButtons )
	Else
		nOpca := 1
	EndIf

	If nOpca == 1
		Processa({|lEnd| lRet := TMSA250Proc(cAlias, nOpcx, , , , , aVisErr, if(lTabDFI,1,mv_par07),,,,lVgeExpr)},STR0001,STR0007,.F.) //"Contrato de Carreteiro"###"Gerando os Contratos de Carreteiros ..."
	Else
		lRet := .F.
	EndIf

ElseIf nOpcx == 4 // Gerar Contrato Por Periodo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as perguntas selecionadas                            ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ mv_par01 - Servico de Transp. ? Coleta/Transp./Entrega/Todos ³
	//³ mv_par02 - Periodo De         ?                              ³
	//³ mv_par03 - Periodo Ate        ?                              ³
	//³ mv_par04 - Fornecedor De      ?                              ³
	//³ mv_par05 - Loja De            ?                              ³
	//³ mv_par06 - Fornecedor Ate     ?                              ³
	//³ mv_par07 - Loja Ate           ?                              ³
	//³ mv_par08 - Quebra por Veiculo ?                              ³
	//³ mv_par09 - Mostra lancamentos contabeis    ?                 ³
	//³ mv_par10 - Aglutina lancamentos contabeis  ?                 ³
	//³ mv_par11 - Gera Contrato      ?                              ³
	//³ mv_par12 - Tipo da Frota      ?                              ³
	//³ mv_par13 - Contabiliza on Line ?                             ³
	//³ mv_par14 - Gera Contratos para ?                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//--> Caso a execução seja via SCHEDULE, não seta a pergunta TM250A.
	If !lExcSched250
		Pergunte("TM250A",.F.)
	EndIf
	
	//--> Gera no LOG de processamento os parametros definidos na configuração do SCHEDULE TMSA250()
	If lExcSched250
		MV_PAR09 := 2 //--> Força o parametro MV_PAR09 (Mostra Lançamento Contábeis)  estar sempre como 2 = NÃO.
	EndIf

	//-- Ponto de entrada utilizado para trocar o conteudo dos perguntes, criado p/ o Redespacho.
	If lTM250PER
		ExecBlock('TM250PER',.F.,.F.)
	EndIf
	lExibeLanc := Iif(mv_par09 == 2,.F.,.T.)
	lOnline    := Iif(mv_par13 == 2,.F.,.T.)
	Aadd( aSays, STR0006 ) //"Este programa tem como finalidade gerar os Contratos de Carreteiro"

	lConfirma := IIf(lExcSched250,.F.,.T.)	//--> Caso a rotina seja SCHEDULE não será necessário confirmar tela.I
	If lConfirma //-- Verifica se devera confirmar tela
		If cTipUso == "1" //--TMS
			Aadd( aSays, STR0011 ) //"das Viagens Encerradas levando-se em consideracao o periodo"
		ElseIf cTipUso == "2" //--OMS
			Aadd( aSays, "das Cargas Encerradas levando-se em consideracao o periodo" ) //
		EndIf

		Aadd( aSays, STR0012 ) //"Informado."

		Aadd( aButtons, { 1, .T., {|o| nOpca := 1, o:oWnd:End() } } )
		Aadd( aButtons, { 2, .T., {|o| o:oWnd:End() } } )
		Aadd( aButtons, { 5, .T., {|| Pergunte("TM250A",.T.) } } )

		FormBatch( cCadastro, aSays, aButtons )
	Else
		nOpca := 1
	EndIf

	If nOpca == 1

		If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
			cTabCTC := "DFI"
			cFiltro := "DFI_FILIAL == '"+xFilial( "DFI" )+"' .And. DFI_STATUS == '"+'2'+ ;
				"' .And. DTOS(DFI_DATENC) >= '"+DTOS(mv_par02)+"' .And. DTOS(DFI_DATENC) <= '"+DTOS(mv_par03)+;
				"' .And. DFI_TIPUSO == '"+cTipUso
		ElseIf cTipUso == "1" //--Viagem
			cTabCTC := "DTQ"
			cFiltro := "DTQ_FILIAL == '"+xFilial( "DTQ" )+"' .And. DTQ_STATUS == '"+'3'+ "' .And. DTQ_FILORI == '" +cFilAnt+ ;
					"'.And. DTOS(DTQ_DATENC) >= '"+DTOS(mv_par02)+"' .And. DTOS(DTQ_DATENC) <= '"+DTOS(mv_par03)
		EndIf

		dbSelectArea(cTabCTC)
		If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
			DFI->(dbSetOrder(1))
		ElseIf cTipUso == "1" //--Viagem
			DTQ->(dbSetOrder(2)) //DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM+DTQ_ROTA
		EndIf
		cArqCTC := CriaTrab(Nil,.F.)

		If mv_par01 == 1  //-- Coleta
			cFiltro += "' .And. " +cTabCTC+ "_SERTMS=='1'"
		ElseIf mv_par01 == 2  //-- Transporte
			cFiltro += "' .And. " +cTabCTC+ "_SERTMS=='2'"
		ElseIf mv_par01 == 3  //-- Entrega
			cFiltro += "' .And. " +cTabCTC+ "_SERTMS=='3'"
		Else  //-- Todos
			cFiltro += "' .And. (" +cTabCTC+ "_SERTMS=='1' .Or. " +cTabCTC+ "_SERTMS=='2' .Or. " +cTabCTC+ "_SERTMS=='3')"
		EndIf

		//-- PE permite alterar filtro padrao na geracao de contrato carreteiro por periodo
		If lTM250IND
			cRetPE := ExecBlock("TM250IND",.F.,.F.,{cFiltro})
			If ValType(cRetPE) == "C"
				cFiltro := cRetPE
			EndIf
		EndIf

	//		IndRegua(cTabCTC,cArqCTC,IndexKey(),,cFiltro,STR0013) //"Selecionando Documentos ..."
		
		//--> Caso a rotina esteja sendo executada via SCHEDULE, não será apresentada a regua de processamento.
		IndRegua(cTabCTC,cArqCTC,IndexKey(),,cFiltro,STR0013,IIf(lExcSched250,.F.,.T.)) //"Selecionando Documentos ..."

		nIndex := RetIndex(cTabCTC)+1
		#IFNDEF TOP
			dbSetIndex(cArqCTC+OrdBagExt())
		#ENDIF
		dbSetOrder(nIndex+1)
		dbGoTop()
		If Eof()
			If lExcSched250
				cTXTLG250 		:= STR0191 //--> Nao existe registro relacionado a este codigo 
				AADMsgTMS250(cTXTLG250,"TMSA250")
			Else
				Help("",1,"REGNOIS") //"Nao existe registro relacionado a este codigo"
			EndIf
			TMS250LOG(aMsgErPa)
			Return ( .F. )
		EndIf

		If lExcSched250
		//--> VERIFICAR QUAIS SÃO OS PARAMETROS DO BATCHPROCESS
			BatchProcess(STR0001, STR0007 , "TMA490" , { || TMSA250Proc(cAlias, nOpcx, , , , , aVisErr, mv_par14, , , ,lVgeExpr) } )  //"Contrato de Carreteiro"###"Gerando os Contratos de Carreteiros ..."
		Else
			Processa({|lEnd| lRet := TMSA250Proc(cAlias, nOpcx, , , , , aVisErr, mv_par14, , , ,lVgeExpr)},STR0001,STR0007,.F.) //"Contrato de Carreteiro"###"Gerando os Contratos de Carreteiros ..."
		EndIf
		
		If lExcSched250	//--> Se execução não for via SCHEDULE apresenta tela de com erros, caso seja SCHEDULE gera log.
			If Len(aVisErr) > 0
				For _nX := 1 To Len(aVisErr) 
					AADD(aMsgErPa, {aVisErr[_nX,1],aVisErr[_nX,2],aVisErr[_nX,3]})
				Next
			EndIf
			TMS250LOG(aMsgErPa)
		Else
			If ! Empty( aVisErr )
				TmsMsgErr( aVisErr )
				lRet := .F.
			EndIf
		EndIf

		DbSelectArea( cTabCTC )
		RetIndex( cTabCTC )
		If File(cArqCTC+OrdBagExt())
			FErase(cArqCTC+OrdBagExt())
		EndIf
	Else
		lRet := .F.
	EndIf
	DbClearFilter()
ElseIf nOpcx == 5 // Deletar
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as perguntas selecionadas                            ³
	//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
	//³ mv_par01 - Mostra lancamentos contabeis    ?                 ³
	//³ mv_par02 - Aglutina lancamentos contabeis  ?                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte("TM250D",.F.)
	lExibeLanc := Iif(mv_par01 == 2,.F.,.T.)
	lOnline    := Iif(mv_par03 == 2,.F.,.T.)
	Aadd(aSetKey, { VK_F12 , { || Pergunte("TM250D",.T.), lF12 := .T. ,;
										lExibeLanc := Iif(mv_par01 == 2,.F.,.T.),;
										lOnline    := Iif(mv_par03 == 2,.F.,.T.) } } )
	//-- Inicializa Teclas de Atalhos
	TmsKeyOn(aSetKey)

	RestArea(aArea)

	cFilOri  := DTY->DTY_FILORI
	cContrat := DTY->DTY_NUMCTC
	
	//Validacao de existencia de contrato complementar relacionado ao contrato que esta sendo excluido.
	If DTY->DTY_TIPCTC != StrZero(5,Len(DTY->DTY_TIPCTC)) 
		cQuery := " SELECT DTY_NUMCTC "
		cQuery += " FROM " + RetSqlName("DTY") 
		cQuery += " WHERE  DTY_FILORI = '"+cFilOri+"'" 
		cQuery += " AND    DTY_VIAGEM = '"+DTY->DTY_VIAGEM+"'" 
		cQuery += " AND    DTY_TIPCTC = '"+StrZero(5,Len(DTY->DTY_TIPCTC))+"'" 
		cQuery += " AND    D_E_L_E_T_ = ' '"
	
		cQuery    := ChangeQuery(cQuery)			
		cAliasCom := GetNextAlias()
		aAreaAux  := GetArea()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasCom,.F.,.T.)
		If (cAliasCom)->(!Eof())

			(cAliasCom)->(DbCloseArea())
			RestArea(aAreaAux)
	
			MsgAlert("Contrato não pode ser excluído, pois possui contrato complementar relacionado a ele.")
			Return .F.
		EndIf	
	EndIf

	If cTipUso == "1" //--Viagem
		cViagem := DTY->DTY_VIAGEM
		If !TMSChkViag( cFilOri, cViagem, .F., .F., .F., , , , , .F., .T., , .F., .F., , , , ,)
			RestArea(aAreaDTY)
			Return .F.
		EndIf

		//-- Checa o Status do Contrato de Carreteiro
		If lLibCTC .Or. lTMSOPdg
			If DTY->DTY_STATUS == '5' .Or. (DTY->DTY_CODOPE == '02' .And. DTY->DTY_STATUS == '3') //-- Contrato Quitado ou Contrato Pamcard já liberado para pagamento.
				Help('',1,'TMSA25025') // 'Contrato nao podera ser excluido, pois ja foi Quitado'
				Return(.F.)
			EndIf
		EndIf
		
		//-- Se o Contrato fora gerado em um CIOT por Periodo, não poderá estorná-lo se houver outro em aberto.
		DTR->(DbSetOrder(1))
		If AliasInDic("DJL") .And. DTR->(MsSeek(xFilial('DTR')+DTY->(DTY_FILORI+DTY_VIAGEM))) .And. ;
		   DTR->(FieldPos("DTR_TPCIOT")) > 0 .And. DTR->DTR_TPCIOT == "2"
		    
			cQuery := " SELECT DJL_CIOT," 
			cQuery += "        DJL_CODVEI, "
			cQuery += "        DJL_DATINI, "
			cQuery += "        DJL_DATFIM, "
			cQuery += "        DJL_STATUS  "
			cQuery += " FROM " + RetSqlName("DJL") 
			cQuery += " WHERE  DJL_CODVEI = '"+DTY->DTY_CODVEI+"'" 
			cQuery += " AND    DJL_CIOT  <> '"+DTR->DTR_CIOT  +"'" 
			cQuery += " AND    DJL_STATUS = '"+StrZero(1,Len(DJL->DJL_STATUS))+"'" 
			cQuery += " AND    DJL_FILIAL = '" +xFilial("DJL") +"'"
			cQuery += " AND    D_E_L_E_T_ = ' '"
	
			cQuery := ChangeQuery(cQuery)
			
			cAliasQry := GetNextAlias()
			aAreaAux := GetArea()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
			If (cAliasQry)->(!Eof() .And. !Empty(DJL_CIOT))

				(cAliasQry)->(DbCloseArea())
				RestArea(aAreaAux)

				Help('',1,'TMSA25041') //-- "Não é possível estornar contrato gerado com CIOT por período. Existe um CIOT por período em aberto para o veiculo"
				Return(.F.)
			Else
				(cAliasQry)->(DbCloseArea())
				RestArea(aAreaAux)
			EndIf
		EndIf
		
	ElseIf cTipUso == "2" //--Carga
		If Empty(xFilial("DTY")) .And. DTY->DTY_FILORI <> cFilAnt
			Help('',1,'TMSA25028') // 'Contrato nao podera ser excluido, pois filial de origem do contrato diferente da filial selecionada'
			Return(.F.)
		EndIf
		// -- Valida a exclusao do Contrato Complementar, quando a Retorno de Carga esiver efetuado ( OMSA320)
		If DTY->DTY_TIPCTC == StrZero(5, Len(DTY->DTY_TIPCTC) ) .And. FunName()<>'OMSA320'
			DVW->(dBSetOrder(1))
			If DVW->(dBSeek(xFilial("DVW")+DTY->DTY_IDENT)) .And. !(Empty(DVW->DVW_NUMCTC))
				Help('',1,'TMSA25029')
				Return(.F.)
			EndIf
		EndIf
	EndIf

	If lTM250TOK
		lRet := ExecBlock('TM250TOK',.F.,.F.)
		If ValType(lRet) <> 'L'
			lRet := .T.
		EndIf
		If !lRet
			Return .F.
		EndIf
	EndIf

	If lConfirma
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta Tela                                                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nOpca := TMSA250Vis(cAlias, Recno(), 2)
	Else
		nOpca := 1
	EndIf

	If	nOpca == 1
		CursorWait()
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso o contrato possua integracao com Operadora de Frotas, verifica se pode continuar com a exclusao ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipUso == "1" .And. lTMSOPdg .And. DTY->DTY_CODOPE == '01' .And. DTY->DTY_TIPCTC <> '5'
			MsgRun( STR0100,; //-- "Realizando comunicacao com a Operadora...
					STR0083,; //-- "Aguarde..."
					{|| lRet := TMA250Oper(DTY->DTY_CODOPE, DTY->DTY_FILORI, DTY->DTY_VIAGEM,,,,,,nOpcx,@aMsgErr)})
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Elimina os Movimentos gerados a partir da integracao com a Operadora de Frotas ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRet
				TMSMovVal( DTY->DTY_CODOPE, DTY->DTY_FILORI, DTY->DTY_VIAGEM, {}, nOpcx )
			EndIf
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Trata a Exclusao de Contratos Complementares amarrados com Operadora de Frotas ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cTipUso == "1" .And. lRet .And. lTMSOPdg .And. DTY->DTY_TIPCTC == '5'
			DTR->(DbSetOrder(1))
			If DTR->(MsSeek(xFilial('DTR')+DTY->(DTY_FILORI+DTY_VIAGEM))) .And. DTR->DTR_CODOPE== '01'
				DEN->(DbSetOrder(1))
				If DEN->(MsSeek(xFilial('DEN')+DTY->(DTY_FILORI+DTY_VIAGEM)))
					While DEN->(DEN_FILIAL+DEN_FILORI+DEN_VIAGEM) == xFilial('DEN')+DTY->(DTY_FILORI+DTY_VIAGEM)
						If RTrim(DEN->DEN_IDREG) == DTY->(DTY_FILIAL+DTY_NUMCTC) .And. DEN->DEN_RECENV == 'E'
							AAdd(aMovtos, {	DTY->(DTY_FILIAL+DTY_NUMCTC),;
											DEN->DEN_CODMOV,;
											DEN->DEN_VALOR,;
											DEN->DEN_ACAO,;
											'1'} )
						EndIf
						DEN->(DbSkip())
					EndDo
					If !Empty(aMovtos)
						MsgRun( STR0109,; //-- "Gerando Movimentos para o Contrato...
								STR0100,; //-- "Realizando Comunicação com a Operadora..."
								{|| lRet := TMSIncMov( DTR->DTR_CODOPE, DTY->DTY_FILORI, DTY->DTY_VIAGEM, aMovtos)})
					EndIf
				EndIf
			EndIf
		EndIf

		If lRet
			Begin Transaction
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se o custo medio e' calculado On Line               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lOnline
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Se necessario cria o cabecalho do arquivo de prova           ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lCriaHeader
						lCriaHeader := .F.
						nHdlPrv := HeadProva(cLoteCTC,"TMSA250",cUserName,@cArquivo)
						If nHdlPrv < 0
							Help(" ",1,"SEM_LANC") //"Nao foi possivel abrir o arquivo de Contra Prova"
							Return .F. 
						EndIf
						lCriaHead  := .F.
					EndIf
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Deletar os Contratos de Carreteiros                                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				#IFDEF TOP
					cAliasDTY := GetNextAlias()
					If lTabDFI .And. cTipUso == "2" //--Carga
						cQuery := " SELECT DTY_FILORI, DTY_NUMCTC, DTY_CODFOR, DTY_LOJFOR, DTY_CODMOT, DTY_CODVEI, DTY_IDENT , DTY_TIPUSO, "
					ElseIf cTipUso == "1" //--Viagem
						cQuery := " SELECT DTY_FILORI, DTY_NUMCTC, DTY_VIAGEM, DTY_CODFOR, DTY_LOJFOR, DTY_CODMOT, DTY_CODVEI, "
					EndIf
					cQuery += "         DTY_CODFAV, DTY_LOJFAV, DTY_NUMPC, DTY_TIPCTC, DTY_VALPRE, DTY_DOCSDG, R_E_C_N_O_ RECNO_DTY, DTY_FILDEB "
					cQuery += "    FROM " + RetSqlName("DTY")
					cQuery += "    WHERE DTY_FILIAL = '" + xFilial("DTY")  + "' "
					cQuery += "      AND DTY_FILORI = '" + DTY->DTY_FILORI + "' "
					cQuery += "      AND DTY_NUMCTC = '" + DTY->DTY_NUMCTC + "' "
					cQuery += "      AND DTY_CODFOR = '" + DTY->DTY_CODFOR + "' "
					cQuery += "      AND DTY_LOJFOR = '" + DTY->DTY_LOJFOR + "' "
					cQuery += "      AND D_E_L_E_T_ = ' ' "
					cQuery := ChangeQuery(cQuery)
					dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDTY, .F., .T.)
				#ELSE
					cAliasDTY := 'DTY'
					cArqCTC := CriaTrab(Nil,.F.)
					cFiltro :=	"DTY_FILIAL == '"+xFilial( "DTY" )+"' .And. DTY_FILORI == '"+DTY->DTY_FILORI+"' " +;
								" .And. DTY_NUMCTC == '"+DTY->DTY_NUMCTC+"' .And. DTY_CODFOR == '"+DTY->DTY_CODFOR+"' " +;
								" .And. DTY_LOJFOR == '"+DTY->DTY_LOJFOR+"' "
					IndRegua(cAliasDTY,cArqCTC,IndexKey(),,cFiltro,STR0013) //"Selecionando Documentos ..."
					//-- Retorna quantidade de indices da tabela DTY
					nIndex := RetIndex("DTY")
					//-- Abre o indice temporario
					dbSetIndex(cArqCTC+OrdBagExt())
					//-- Seta proximo indice
					dbSetOrder(nIndex+1)
					dbGotop()
				#ENDIF
				If (cAliasDTY)->(!Eof())
					//-- Deletar Composicao do Frete

					If lTabDFI .And. cTipUso == "2" //--Oms e Frete Embarcador
						DVP->(dbSetOrder(2))
						cSeekDVP  := xFilial("DVP")+(cAliasDTY)->DTY_FILORI+(cAliasDTY)->DTY_NUMCTC+(cAliasDTY)->DTY_TIPUSO+(cAliasDTY)->DTY_IDENT
						bWhileDVP := {|| DVP->(!Eof()) .And. DVP->DVP_FILIAL+DVP->DVP_FILORI+DVP->DVP_NUMCTC+DVP->DVP_TIPUSO+DVP->DVP_IDENT == cSeekDVP }
					ElseIf cTipUso == "1" //--TMS
						DVP->(dbSetOrder(1))
						cSeekDVP  := xFilial("DVP")+(cAliasDTY)->DTY_FILORI+cContrat+(cAliasDTY)->DTY_VIAGEM
						bWhileDVP := {|| DVP->(!Eof()) .And. DVP->(DVP_FILIAL+DVP_FILORI+DVP_NUMCTC+DVP_VIAGEM) == cSeekDVP }
					EndIf

					DVP->(dbSeek(cSeekDVP))
					While Eval(bWhileDVP)
						RecLock("DVP",.F.)
						DVP->(dbDelete())
						DVP->(MsUnLock())
						DVP->(dbSkip())
					EndDo

					While (cAliasDTY)->(!Eof())
						//-- Se o Contrato de Carreteiro tem Pedido de Compra vinculado, verificar se o Ped. de compra
						//-- foi baixado; Se sim, nao permitir a exclusao do contrato de carreteiro
						If !Empty((cAliasDTY)->DTY_NUMPC)
							SC7->(dbSetOrder(1))
							If SC7->(MsSeek(xFilial('SC7')+ (cAliasDTY)->DTY_NUMPC)) .And. SC7->C7_QUJE > 0
								AAdd( aMsgErr, { STR0018 + (cAliasDTY)->DTY_NUMPC + STR0019 + cContrat + STR0020, '01', "MATA121()" } ) //"Pedido de Compra no. : " ### " ja foi baixado. O Contrato de Carreteiro no.: " ### ", nao sera excluido."
								Exit //-- So' exibir a mensagem 1 vez
							EndIf
						EndIf

						//-- Se for Contrato de Premio de Motorista Proprio, subtrair o valor do premio
						//-- do arquivo de Movimento Mensal da Folha de Pagamento (SRC) 
						If (cAliasDTY)->DTY_TIPCTC == StrZero(3, Len((cAliasDTY)->DTY_TIPCTC))
							DA4->(dbSetOrder(1))
							If DA4->(MsSeek(xFilial('DA4')+(cAliasDTY)->DTY_CODMOT)) .And. DA4->DA4_COMISS==StrZero(1, Len(DA4->DA4_COMISS))
								SRA->(dbSetOrder(1))
								SRA->(MsSeek(xFilial('SRA')+DA4->DA4_MAT))	
								If SRC->(MsSeek(xFilial('SRC')+DA4->DA4_MAT+cVerbMot+SRA->RA_CC))
									RecLock('SRC', .F.)
									SRC->RC_VALOR -= (cAliasDTY)->DTY_VALPRE
									SRC->(MsUnLock())
								EndIf
							EndIf
						EndIf

						SA2->(dbSetOrder(1))
						If SA2->(dbSeek(xFilial('SA2')+(cAliasDTY)->(DTY_CODFOR+DTY_LOJFOR)))
							//-- Se o fornecedor for Pessoa Juridica, excluir o Pedido de Compra Gerado
							If SA2->A2_TIPO $ 'J/F'
								SC7->(dbSetOrder(1))
								If SC7->(MsSeek(xFilial('SC7')+(cAliasDTY)->DTY_NUMPC))

									aCabec := {}
									aadd(aCabec,{"C7_NUM"     ,SC7->C7_NUM     })

									MATA120(1,aCabec,{},5)

									If lMsErroAuto
										DisarmTransaction()
										MostraErro()
									EndIf

								EndIf
							EndIf
						EndIf

						//-- Verifica o Prefixo do Titulo
						cPrefixo := TMA250GerPrf(cFilAnt)

						//-- Verifica se tem algum Titulo Baixado
						lRet := TMSA250VerBai(cPrefixo, (cAliasDTY)->DTY_NUMCTC, (cAliasDTY)->DTY_CODFOR, (cAliasDTY)->DTY_LOJFOR, cTipUso)

						If !lRet
							AAdd( aMsgErr, { STR0021 +cPrefixo+"/"+cContrat, '01', "FINA080()" } ) //"Titulo Baixado ... No. do  Titulo : "
						EndIf

						If cTipUso == '1' //-- Viagem
							Posicione("DTQ",2,xFilial("DTQ")+(cAliasDTY)->DTY_FILORI+(cAliasDTY)->DTY_VIAGEM,"DTQ_VIAGEM")
							DTR->(dbSetOrder(3))
							DTR->(MsSeek(xFilial('DTR')+(cAliasDTY)->DTY_FILORI+(cAliasDTY)->DTY_VIAGEM+(cAliasDTY)->DTY_CODVEI))
						EndIf
						If lRet
							//-- Se o Credor do Adiantamento nao for o proprietario do veiculo, deletar 
							//-- o titulo de Adiantamento gerado
							DA3->(dbSetOrder(1))
							DA3->(MsSeek(xFilial('DA3')+(cAliasDTY)->DTY_CODVEI)) 
							If cTipUso == "1" .And. DTR->(FieldPos('DTR_CODFOR')) > 0 .And. DTR->(FieldPos('DTR_LOJFOR')) > 0 .And.; 
								!Empty(DTR->DTR_CODFOR) .And. !Empty(DTR->DTR_LOJFOR)
								cCodForn := DTR->DTR_CODFOR
								cLojForn := DTR->DTR_LOJFOR
							Else
								cCodForn := DA3->DA3_CODFOR
								cLojForn := DA3->DA3_LOJFOR
							EndIf

							If cTipUso == "1" //Viagem
								If DTR->DTR_CREADI+DTR->DTR_LOJCRE <> cCodForn+cLojForn
									lRet := TMA250DelTit(cPrefixo, (cAliasDTY)->DTY_NUMCTC,, DTR->DTR_CREADI, DTR->DTR_LOJCRE, (cAliasDTY)->DTY_CODFAV, (cAliasDTY)->DTY_LOJFAV,'')
								EndIf
							EndIf

							lRet := TMA250DelTit(cPrefixo, (cAliasDTY)->DTY_NUMCTC,,(cAliasDTY)->DTY_CODFOR, (cAliasDTY)->DTY_LOJFOR, (cAliasDTY)->DTY_CODFAV, (cAliasDTY)->DTY_LOJFAV, '', 1)    
							If lRet .And. lRepom .And. cTipUso == '1' //-- Viagem
								A250DelSDG((cAliasDTY)->DTY_FILORI,(cAliasDTY)->DTY_VIAGEM,(cAliasDTY)->DTY_CODVEI,cPrefixo,(cAliasDTY)->DTY_CODFOR,(cAliasDTY)->DTY_LOJFOR,(cAliasDTY)->DTY_CODFAV, (cAliasDTY)->DTY_LOJFAV)
							EndIf
							If lRet
								//-- Verifica a Filial de Debito
								cFilDeb := TMSA250FilDeb((cAliasDTY)->DTY_CODFOR,(cAliasDTY)->DTY_LOJFOR,(cAliasDTY)->DTY_CODFAV,(cAliasDTY)->DTY_LOJFAV,(cAliasDTY)->DTY_TIPCTC<>StrZero(2,Len((cAliasDTY)->DTY_TIPCTC)),DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM,Iif((cAliasDTY)->DTY_FILDEB <> cFilAnt,.T.,.F.),(cAliasDTY)->DTY_CODVEI)
								//-- Deletar Contas a Pagar da Filial de Debito
								If cFilDeb <> cFilAnt
									cFilOld  := cFilAnt
									cPrefDeb := TMA250GerPrf(cFilDeb)
									cFilAnt  := cFilDeb
									lRet     := TMA250DelTit(cPrefDeb, (cAliasDTY)->DTY_NUMCTC, cFilDeb, (cAliasDTY)->DTY_CODFOR, (cAliasDTY)->DTY_LOJFOR, (cAliasDTY)->DTY_CODFAV, (cAliasDTY)->DTY_LOJFAV, '', 1)
									cFilAnt  := cFilOld
								EndIf
							EndIf
						EndIf

						If lRet
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Complemento de Viagem                                                   ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If cTipUso == "1" //--Viagem
								DTR->(dbSetOrder(1))
								DTR->(MsSeek(cSeek:=xFilial('DTR')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
								Do While !DTR->(Eof()) .And. DTR->DTR_FILIAL+DTR->DTR_FILORI+DTR->DTR_VIAGEM == cSeek
									RecLock('DTR', .F.)
									If lTMSOPdg .And. !Empty(DTR->DTR_CODOPE) .And. DTY->DTY_TIPCTC == '1'
										DTR->DTR_PRCTRA := CriaVar('DTR_PRCTRA', .F.)
									EndIf
									If (cAliasDTY)->DTY_CODVEI == DTR->DTR_CODVEI
										aAreaBkp := GetArea()
										dbSelectArea("DVW")
										DVW->(dBSetOrder(1))
										DVW->(dBSeek(xFilial("DVW")+DTR->DTR_FILORI+DTR->DTR_VIAGEM))
										RestArea (aAreaBkp)
										If DTR->DTR_FRECAL == '1' .Or. DVW->DVW_VIAGEM == DTR->DTR_VIAGEM
											//-- Frete Calculado pelo Contrato de Carreteiro (Por Periodo) ou tem algum valor informado
											DTR->DTR_VALFRE := 0  
											DTR->DTR_FRECAL := '2' //-- O Valor do Frete nao foi Calculado
											DTR->DTR_TABFRE := CriaVar('DTR_TABFRE', .F.)
											DTR->DTR_TIPTAB := CriaVar('DTR_TIPTAB', .F.)
											DTR->DTR_TABCAR := CriaVar('DTR_TABCAR', .F.)
										EndIf
									ElseIf lValRb1 .And. (cAliasDTY)->DTY_CODVEI == DTR->DTR_CODRB1
										If DTR->DTR_CALRB1 == '1' //-- Frete Calculado pelo Contrato de Carreteiro (Por Periodo)
											DTR->DTR_VALRB1 := 0  
											DTR->DTR_CALRB1 := '2' //-- O Valor do Frete nao foi Calculado
										EndIf
									ElseIf lValRb2 .And. (cAliasDTY)->DTY_CODVEI == DTR->DTR_CODRB2
										If DTR->DTR_CALRB2 == '1' //-- Frete Calculado pelo Contrato de Carreteiro (Por Periodo)
											DTR->DTR_VALRB2 := 0  
											DTR->DTR_CALRB2 := '2' //-- O Valor do Frete nao foi Calculado
										EndIf
									EndIf
									DTR->(MsUnLock())
									DTR->(dbSkip())
								EndDo

								//--Excluir a Observacao do Contrato
								If DTY->(FieldPos("DTY_CODOBS")) > 0 .And. !Empty(DTY->DTY_CODOBS)
									MSMM(DTY->DTY_CODOBS,,,,2,,,"DTY","DTY_CODOBS")
								EndIf
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Manifesto de Carga                                                      ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								DTX->(dbSetOrder(3))
								DTX->(MsSeek(cSeek:=xFilial('DTX')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
								Do While !DTX->(Eof()) .And. DTX->DTX_FILIAL+DTX->DTX_FILORI+DTX->DTX_VIAGEM == cSeek								
									RecLock("DTX",.F.)
									DTX->DTX_NUMCTC := CriaVar('DTX_NUMCTC',.F.)
									DTX->(MsUnLock())
									DTX->(dbSkip())
								EndDo
							EndIf
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Estorna o Movim. de Custo de Transporte                                 ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

							If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
								SDG->(dbSetOrder(8))
								cSeekSDG  := xFilial("SDG")+(cAliasDTY)->DTY_TIPUSO+(cAliasDTY)->DTY_IDENT
								bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_TIPUSO+DG_IDENT) == cSeekSDG }
							ElseIf cTipUso == "1" //--TMS
								SDG->(dbSetOrder(5))
								cSeekSDG  := xFilial("SDG")+(cAliasDTY)->DTY_FILORI+(cAliasDTY)->DTY_VIAGEM
								bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_FILORI+DG_VIAGEM) == cSeekSDG }
							EndIf
							SDG->(dbSeek(cSeekSDG))
							While Eval(bWhileSDG)
								If SDG->DG_DOC <> AllTrim((cAliasDTY)->DTY_DOCSDG)
									If SDG->DG_ORIGEM <> 'DTY' .And. SDG->DG_ORIGEM <> 'DTR'
										If SDG->(FieldPos('DG_NUMCTC'))>0
											If SDG->DG_NUMCTC == cContrat 
												Reclock("SDG",.F.)
												SDG->DG_NUMCTC := ""
												SDG->( MsUnlock() )
											EndIf
										EndIf
										//Estorna Baixa 
										TMSA070Bx("2",SDG->DG_NUMSEQ)								
									EndIf
									SDG->(dbSkip())
									Loop
								EndIf
								If SDG->DG_STATUS == StrZero(3, Len(SDG->DG_STATUS)) .And. !Empty(SDG->DG_DTLANC)
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Se for Contabilizacao On Line, considera todos os SDG's da Viagem       ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If lOnline
										nTotal += DetProva(nHdlPrv,"902","TMSA250",cLoteCTC)
										AAdd(aRecSDGBai, SDG->(Recno()) )
									EndIf
								EndIf
								If !Empty(SDG->DG_DTLAEMI)
									//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
									//³Se for Contabilizacao On Line, considera todos os SDG's da Viagem       ³
									//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
									If lOnline
										nTotal+=DetProva(nHdlPrv,"904","TMSA250",cLoteCTC)
										AAdd(aRecSDGEmi, SDG->(Recno()) )
									EndIf
								EndIf
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³Estorna somente os SDG's gerados no contrato de carreteiro              ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If SDG->DG_ORIGEM <> 'DTY'
									If SDG->(FieldPos('DG_NUMCTC'))>0
										If SDG->DG_NUMCTC == cContrat 
											Reclock("SDG",.F.)
											SDG->DG_NUMCTC := ""
											SDG->( MsUnlock() )
										EndIf
									EndIf
									SDG->(dbSkip())
									Loop
								EndIf
								RecLock('SDG',.F.)
								SDG->(dbDelete())
								SDG->(MsUnLock())
								SDG->(dbSkip())
							EndDo
							#IFDEF TOP
								If (cAliasDTY)->DTY_TIPCTC == StrZero(7, Len(DTY->DTY_TIPCTC)) .And. lRedesp

									cAliasDFV :=GetNextAlias()
									//-- Seleciona todos os Doc. da DUD, do mesmo CTT e que sao Redespacho.
									cQuery := " SELECT DFV.DFV_FILDOC, DFV.DFV_DOC, DFV.DFV_SERIE, DFV.DFV_NUMRED, "
									cQuery += "   		 DUD.DUD_FILORI, DUD.DUD_VIAGEM, DUD.R_E_C_N_O_ "
									cQuery += "   FROM "	+ RetSqlName("DFV") + " DFV, "
									cQuery += "		    "	+ RetSqlName("DUD") + " DUD "
									cQuery += "  WHERE	DFV.DFV_FILIAL	='" + xFilial('DFV') + "' "
									cQuery += "    AND	DFV.DFV_FILDOC	= DUD.DUD_FILDOC "
									cQuery += "    AND	DFV.DFV_DOC		= DUD.DUD_DOC "
									cQuery += "    AND	DFV.DFV_SERIE	= DUD.DUD_SERIE "
									cQuery += "    AND	DFV.DFV_NUMRED	= DUD.DUD_NUMRED "
									cQuery += "    AND	DFV.DFV_NUMCTC	='" + (cAliasDTY)->DTY_NUMCTC + "' "
									cQuery += "    AND	DFV.D_E_L_E_T_ <> '*' "
									cQuery += "    AND	DUD.D_E_L_E_T_ <> '*' "
	
									cQuery := ChangeQuery( cQuery )
									dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasDFV, .T., .F. )
	
									DTY->( dbSetOrder( 2 ) )
									If DTY->( MsSeek( xFilial("DTY") + (cAliasDTY)->DTY_FILORI + (cAliasDTY)->DTY_VIAGEM ) )
	
										//-- Adiciona a Rota
										//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
										//³ Formato do vetor aRota                                                ³
										//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
										//³ aRota[01] = Mark                                                      ³
										//³ aRota[02] = Codigo da Rota                                            ³
										//³ aRota[03] = Descricao da Rota                                         ³
										//| aRota[04] = Descricao do Tipo da Rota                                 ³
										//| aRota[05] = Status da viagem                                          ³
										//| aRota[06] = Peso total dos documentos em aberto desta rota            ³
										//| aRota[07] = Peso cubado total dos documentos em aberto desta rota     ³
										//| aRota[08] = Quantidade total de viagens                               ³
										//| aRota[09] = Permite ou nao desmarcar a rota da tela                   ³
										//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
										DA8->( DbSetOrder( 1 ) )
										DA9->( dbSetOrder( 1 ) )
	
										If !DA8->( MsSeek( xFilial("DA8") + PadR( GetMv('MV_ROTGENT'), Len( DA8->DA8_COD ) ) ) )
											Return Nil
										EndIf
										
										//-- Posiciona em Zonas por Rota para obter zona e setor
										If DA9->( MsSeek( xFilial("DA9") + DA8->DA8_COD ) )
											cPercur := DA9->DA9_PERCUR
											cRota   := DA9->DA9_ROTA
										EndIf
										
										Aadd( aRota, { .T.,DA8->DA8_COD,,,,,,,.F. } )
										
										//-- Monta o Array com os Doc. que seram excluidos.
										While (cAliasDFV)->( !Eof() )
	
											aDocAux := Array( 34 )
											
											Afill( aDocAux, NIL )
											
											aDocAux[CTSTATUS]	:= '4'
											aDocAux[CTSTROTA]	:= ''
											aDocAux[CTMARCA] 	:= .T.
											aDocAux[CTARMAZE]	:= ''
											aDocAux[CTLOCALI]	:= ''
											aDocAux[CTFILDOC]	:= (cAliasDFV)->DFV_FILDOC
											aDocAux[CTDOCTO ]	:= (cAliasDFV)->DFV_DOC
											aDocAux[CTSERIE ]	:= (cAliasDFV)->DFV_SERIE
											aDocAux[CTVIAGEM]	:= .T.
											aDocAux[CTDOCROT]	:= DA8->DA8_COD + cPercur + cRota
	
											Aadd( aDocto, AClone( aDocAux ) )
	
											Aadd( aDocDfv,{ (cAliasDFV)->DFV_FILDOC, (cAliasDFV)->DFV_DOC, (cAliasDFV)->DFV_SERIE,(cAliasDFV)->DFV_NUMRED,;
																  (cAliasDFV)->R_E_C_N_O_, (cAliasDFV)->DUD_FILORI, (cAliasDFV)->DUD_VIAGEM })
	
											(cAliasDFV)->( dbSkip() )
										EndDo

										aAreaDTQ  := DTQ->( GetArea() )

										//-- Exclui a Viagem e os Doc. relacionadas a ela.
										DTQ->( dbSetOrder( 2 ) )
										If DTQ->( MsSeek( xFilial("DTQ") + (cAliasDTY)->DTY_FILORI + (cAliasDTY)->DTY_VIAGEM ) )
											cFilOri	:=	DTQ->DTQ_FILORI
											cViagem	:= DTQ->DTQ_VIAGEM
											RegToMemory( 'DTQ', .F. )
											cSerTms       	:= StrZero( 3, Len( DUD->DUD_SERTMS ) )
											cTipTra       	:= StrZero( 1, Len( DUD->DUD_TIPTRA ) )
											nTipVia       	:= 1
											lTmsCFec      	:= TmsCFec()
											lColeta       	:= .F.
											M->DTQ_SERTMS	:= cSerTms
											M->DTQ_TIPTRA 	:= cTipTra
											MsgRun( "Excluíndo víagem relacionada ao contrato " , "Aguarde" , {|| CursorWait(), lDelVRdp := TmsA141Grv( 5 ), CursorArrow()})
										EndIf

										//-- Apaga o relacionamento da tabela de redespacho, numero do CTC.
										cQuery := " UPDATE " + RetSqlName("DFV") + " SET DFV_NUMCTC ='" + Space(Len(DFV->DFV_NUMCTC)) + "' "
										cQuery += " WHERE	DFV_NUMCTC ='" + (cAliasDTY)->DTY_NUMCTC + "' "
										cQuery += "   AND DFV_FILIAL ='" + xFilial('DFV') + "' "
										cQuery += "   AND D_E_L_E_T_ <> '*' "
										TCSqlExec( cQuery )

										//-- Se existir mais de um DUD p/ o documento, o mesmo foi gerado p/ viagem Redespacho, e sera apagado na 
										//-- exclusao do contrato, caso contrario sera apenas limpado a viagem.

										For nA :=1 To Len(aDocDfv)
											//-- Verifica qtos DUD existe p/ este Doc., pois em caso de redespacho pode haver mais de um DUD.
											cAliasDUD :=GetNextAlias()
											cQuery := " SELECT COUNT(*) DUD_TOTAL FROM " + RetSqlName('DUD')
											cQuery += " WHERE DUD_FILIAL ='" + xFilial('DUD')		+ "' "
											cQuery += "   AND DUD_FILDOC ='" + aDocDfv[nA , 1]		+ "' "
											cQuery += "   AND DUD_DOC    ='" + aDocDfv[nA , 2]		+ "' "
											cQuery += "   AND DUD_SERIE  ='" + aDocDfv[nA , 3]		+ "' "
											cQuery += "   AND DUD_SERTMS ='" + StrZero(3, Len(DUD->DUD_SERTMS)) + "' "
											cQuery += "   AND DUD_STATUS <>'" + StrZero(9, Len(DUD->DUD_STATUS)) + "'"
											cQuery += "   AND D_E_L_E_T_ <> '*' "
											
											cQuery := ChangeQuery( cQuery )
											dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasDUD, .T., .F. )
											
											//-- Em caso de mais de um DUD, deletar o DUD da viagem de redespacho OU apenas apagar o numero do Redespacho.
											If (cAliasDUD)->DUD_TOTAL > 1
												If (cAliasDTY)->( DTY_FILORI + DTY_VIAGEM ) == aDocDfv[nA , 6] + aDocDfv[nA , 7]
													cQuery := " UPDATE " + RetSqlName("DUD") + " SET D_E_L_E_T_ = '*' "
													cQuery += " WHERE	R_E_C_N_O_ =" + AllTrim(Str(aDocDfv[nA , 5]))
													TCSqlExec( cQuery )
												EndIf
											Else
												cQuery := " UPDATE " + RetSqlName("DUD") + " SET DUD_VIAGEM='" + Space(Len(DUD->DUD_VIAGEM)) + "' "
												cQuery += " WHERE	R_E_C_N_O_ =" + AllTrim(Str(aDocDfv[nA , 5]))
												TCSqlExec( cQuery )										
											EndIf

											(cAliasDUD)->( DbCloseArea() )
										Next nA
										RestArea( aAreaDTQ )
										(cAliasDFV)->( dbCloseArea() )
									EndIf
								EndIf

								//-- Apaga o contrato de carreteiro
								DTY->(dbGoTo((cAliasDTY)->RECNO_DTY))
								RecLock('DTY',.F.)
								DTY->(dbDelete())
								DTY->(MsUnLock())
							#ENDIF

							//-- Atualiza o Status do DFI, apos a exclusao do contrato
							If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
								DFI->(DbSetOrder(1))
								If DFI->(MsSeek(xFilial("DFI")+(cAliasDTY)->DTY_TIPUSO+(cAliasDTY)->DTY_IDENT))
									RecLock("DFI",.F.)
									DFI->DFI_STATUS := "2" //Liberado
									DFI->(MsUnlock())
								EndIf
							EndIf
						Else
							#IFDEF TOP
								DisarmTransaction()
							#ENDIF
							Exit
						EndIf
						If nOpcx == 5 .And. cTipUso == "1" .And. (cAliasDTY)->DTY_TIPCTC == "2"//--Verficação de tipo de contrato para constar a geracao por período.
							//-- Ponto de entrada dentro do loop em caso de geração por período, apos a exclusão do DTY.
							If lTM250Peri
								ExecBlock('T250PER',.F.,.F.,{(cAliasDTY)->(DTY_FILORI),(cAliasDTY)->(DTY_VIAGEM),(cAliasDTY)->(DTY_NUMCTC)})
							EndIf
						EndIf
						(cAliasDTY)->(dbSkip())
					EndDo
					#IFDEF TOP
						(cAliasDTY)->(DbCloseArea())
					#ENDIF
					RestArea(aArea)

					If lTM250Est
						ExecBlock('TM250EST',.F.,.F.,{cContrat, lRet})
					EndIf
				EndIf
				#IFNDEF TOP
					dbSelectArea("DTY")
					dbClearFilter()
					RetIndex("DTY")
					If File(cArqCTC+OrdBagExt())
						FErase(cArqCTC+OrdBagExt())
					EndIf
				#ENDIF
			End Transaction
		EndIf

		CursorArrow()
		//-- Carrega o Array com as mensagens de Erro
		AaddMsgErr( aMsgErr, aVisErr )
		If ! Empty( aVisErr )
			TmsMsgErr( aVisErr )
			lRet := .F.
		EndIf
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o custo medio e' calculado On Line               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lOnline .And. nTotal > 0
	If nOpcx == 3 //-- Gera contrato 'Por Viagem'
		lDigita   := Iif(mv_par03 == 1,.T.,.F.)  //-- Mostra Lanctos. Contabeis ?
		lAglutina := Iif(mv_par04 == 1,.T.,.F.)  //-- Aglutina Lanctos. Contabeis ?
	ElseIf nOpcx == 4  //-- Gera contrato 'Por Periodo'
		lDigita   := Iif(mv_par09 == 1,.T.,.F.)  //-- Mostra Lanctos. Contabeis ?
		lAglutina := Iif(mv_par10 == 1,.T.,.F.)  //-- Aglutina Lanctos. Contabeis ?
	ElseIf nOpcx == 5 //-- Exclui Contrato
		lDigita   := Iif(mv_par01 == 1,.T.,.F.)  //-- Mostra Lanctos. Contabeis ?
		lAglutina := Iif(mv_par02 == 1,.T.,.F.)  //-- Aglutina Lanctos. Contabeis ?
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se ele criou o arquivo de prova ele deve gravar o rodape'    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RodaProva(nHdlPrv,nTotal)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia para Lan‡amento Cont bil                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cA100Incl(cArquivo,nHdlPrv,3,cLoteCTC,lDigita,lAglutina)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a Data da Contabilizacao no SDG            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCntFor := 1 To Len(aRecSDGBai)
		SDG->(dbGoTo(aRecSDGBai[nCntFor]))
		RecLock('SDG',.F.)
		If nOpcx == 5
			SDG->DG_DTLANC := Ctod("")
		Else
			SDG->DG_DTLANC := dDataBase
		EndIf
		MsUnLock()
	Next

	For nCntFor := 1 To Len(aRecSDGEmi)
		SDG->(dbGoTo(aRecSDGEmi[nCntFor]))
		RecLock('SDG',.F.)
		If nOpcx == 5
			SDG->DG_DTLAEMI := Ctod("")
		EndIf
		MsUnLock()
	Next
EndIf

If !lRet .And. lTM250FIM // Se houver msg de erro por qq eventualidade
	ExecBlock('TM250FIM',.F.,.F.)
EndIf

//-- Finaliza Teclas de Atalhos
TmsKeyOff(aSetKey)
//Em Codebase esta dando erro estes RestAreas
#IFDEF TOP
	RestArea(aArea)
	RestArea(aAreaDTY)
#ENDIF
cFilAnt := cFilSav // Retornando a Filial Original

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Proc ³ Autor ³ Patricia A. Salomao ³ Data ³22.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera os Contratos de Carreteiro                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Alias do Arquivo                                    ³±±
±±³          ³ExpN1 - Opcao Selecionada (3-Por Viagem / 4-Por Periodo)    ³±±
±±³          ³ExpC3 - Filial de Origem                                    ³±±
±±³          ³ExpC4 - Viagem                                              ³±±
±±³          ³ExpL1 - Gera Contrato de Premio p/ Motorista. Esta variavel ³±±
±±³          ³        passada pelo programa de Pagto de Premio (TMSA740)  ³±±
±±³          ³ExpN2 - Valor do Premio do Motorista calculado pelo TMSA740 ³±±
±±³          ³ExpA1 - Array contendo as mensagens de erro                 ³±±
±±³          ³ExpN3 - Informa para qual(is) do(s) veículo(s) deve gerar   ³±±
±±³          ³        contrato.  1=Veiculo; 2=Reboque;  3=Ambos.          ³±±
±±³          ³        Isto para quando os fornecedores sejam diferentes.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³NIL                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250 / TMSA740                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function TMSA250Proc(cAlias, nOpcx, cFilOri, cViagem, lCtrPremio, nValPremio, aVisErr, nGerContr, cTipCont, cForn, cLoj, lVgeExpr)
Local nCnt         := 0
Local cVeiGen      := GetMv( 'MV_VEIGEN',, '' ) // Veiculo generico.
Local cMotGen      := GetMv( 'MV_MOTGEN',, '' ) // Motorista generico.
Local nTotRegs     := nValFrete  := nTotValAdi:= nBasImp := 0
Local nValIRRF     := nValINSS   := nValSEST  := nValISS := nValRetPIS := nValRetCOF  := nValRetCSL := 0
Local nQtdOco      := nPesOco    := nQtdDoc   := 0
Local nDiaSem      := nDiaFimSem := nQtdKm    := nSeek   := nSeekFor  :=0
Local nItem        := nTotAdiNDF := nSalFre   := 0
Local cCondPag     := cTabFre    := cTipTab   := cTabCar := ''
Local cPrefAnt     := cFilDeb    := ''
Local cPrefDeb     := cPerg      := cSeek     := ''
Local cCodForn     := cLojForn   := cTipVei   := ''
Local cCodFav      := cLojFav    := ''
Local cDocSDG      := cTipDeb    := ''
Local cCdrOri      := GetMv('MV_CDRORI',,'')
Local bWhile       := {||.T.}
Local dDatIni      := dDatFim    := CtoD(Space(08))
Local aAreaDTQ     := DTQ->( GetArea() )
Local aAreaDTY     := DTY->( GetArea() )
Local aAreaDAK     := {}
Local aArrayFor    := {}
Local aRet         := {}
Local aDadosCTC    := {}
Local aFrete       := {}
Local aMsgErr      := {}
Local aFornec      := {}
Local aRotOld      := AClone(aRotina)
Local lAberto      := .F.
Local lManifesto   := .F.
Local lTransito    := .F.
Local lVazia       := .F.
Local lBloqueio    := .T.
Local lChgParc     := .F.
Local lFechada     := .F.
Local lEncerrada   := .F.
Local lContrato    := .T.
Local lContinua    := .T.
Local lGerAdtPro   := GetMV('MV_ADTPRO' ,,.F.)			// Gera Adiantamento para Motorista Proprio ?
Local lGerCont     := GetMV('MV_GERCONT',,.F.)			// Gera Contrato de Carreteiro para Entregas e Coletas Nao Efetuadas ?
Local lEmptyTptCTC := Empty(GetMV('MV_TPTCTC' ,,''))	// Verifica se o parametro de Tipo do Contrato de Carreteiro esta vazio
Local lAglutina
Local lDigita
Local cGerTitPDG   := "1"
Local cGerTitCont  := "1"
Local cDedPDG      := "2"
Local aPropriet    := {}
Local cMay         := ""
Local nTent        := 0
Local cQuery       := ""
Local cAliasQry    := GetNextAlias()
Local lRet         := .T.
Local cCodVei      := ""
Local cFroVei      := ""
Local nValPedag    := 0
Local cTpVeiculo   := ""
Local cCodMot      := ""
Local nGrupVei     := 0
Local lValRb1      := DTR->(FieldPos("DTR_VALRB1")) > 0
Local lValRb2      := DTR->(FieldPos("DTR_VALRB2")) > 0
Local nRec         := 0
Local cGerPC       := ''
Local lLibCTC      := SuperGetMV( 'MV_LIBCTC' ,,.F.) //Habilita o controle de Liberação de Contratos de Carreteiro? (T = Habilita / F = Desabilita)
Local lTmsDiaV     := SuperGetMV( 'MV_TMSDIAV',,.F.) //Calcula a quantidade do compoenente Diaria (54 e 60) por Fornecedor e Veículo
Local lTMSOPdg     := SuperGetMV('MV_TMSOPDG' ,,'0') == '2'
Local aDadOperad   := {}
Local lTabDFI      := AliasIndic("DFI")
Local cTipUso      := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Local cIdIni       := ""
Local cIdFim       := ""
Local cSeekVei     := ""
Local bWhileVei    := {|| .T. }
Local cAliasVei    := ""
Local cAliasCTC    := ""
Local cSeekSDG     := ""
Local bWhileSDG    := {|| .T. }
Local lCpoInsR     := SE2->(FieldPos('E2_INSSRET')) > 0
Local nMoeda       := 1
Local lCpoMoeda    := DTY->(FieldPos("DTY_VLMOED")) > 0 .And. DTY->(FieldPos("DTY_MOEDA")) > 0
Local lQbrVei      := .T.
Local aDiaHist     := {}
Local aDiaRet      := {}
Local aVenctos     := {}
Local cRotMun      := ""       
Local cFilAtu      := cFilAnt   
Local cVsRepom     := SuperGetMV( 'MV_VSREPOM',, '0' ) 
Local cTMSOPdg     := SuperGetMV( 'MV_TMSOPDG',, '0' ) 
Local cCodOpe      := ''   
Local lPerAdi      := .F. // Campo de percentual de adiantamento existe e tem valor?  | Repom
Local lDTQ_SERADI  := DTQ->(FieldPos('DTQ_SERADI')) > 0	
Local aAreaSDG 	   := {}    
Local cSerOld	   := ''    
Local nCount	   := '' 
Local cFroCar    := ''
Local aVetAux	   := {}       
Local aFrePag	   := {}   
Local lTMA250VEI := ExistBlock("TMA250VEI")

//-- Variavéis que serão utilizadas quando a rotina TMSA250 for executada via SCHEDULE.
Local cTXTLG250   := ""
Local aCpoSX3     := {}
Local _nY         := 0

//-- Variaveis utilizadas pela funcao FA050NAT2 (Fina050)
Private lF050Auto := .T.
Private lAltera   := .F.
Private nOldValor := 0
Private nOldIrr   := 0
Private nOldIss   := 0
Private nOldInss  := 0
Private nOldSEST  := 0
Private nValDig   := 0
Private lGerTit   := GetMV('MV_GERTIT' ,,.T.) // Verifica se devera gerar ou nao contas a pagar (SE2). Esta variavel e' Private, pois pode ser manipulada em algum PE. NAO RETIRAR !!!

//--As variaveis cNumCTC, cFilVge, cNumVge, cCodCar e cSeqCar sao utilizadas em validacoes
//da rota municipal pela funcao FA050NAT2
//Quando a rota e municipal geramos titulos de ISS
Private cNumCTC   := ''
Private cFilVge   := ''
Private cNumVge   := ''
Private cCodCar   := ''
Private cSeqCar   := ''


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a rotina estiver sendo chamada pelo programa TMSA740 e o custo medio for     ³
//³ calculado On Line, criar as variaveis para contabilizacao.                      ³
//³ Isto porque, nao existe no TMSA740 a declaracao destas variaveis                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(lCtrPremio) == "L" .And. Type("lOnline") == "L" .And. lOnline
	Private nHdlPrv				// Endereco do arquivo de contra prova dos lanctos cont.
	Private lCriaHeader := .T.	// Para criar o header do arquivo Contra Prova
	Private cLoteCTC			// Numero do lote para lancamentos do TMS
	Private nTotal      := 0	// Total dos lancamentos contabeis
	Private cArquivo			// Nome do arquivo contra prova
	Private aRecSDGBai  := {}	// Contabiliza a partir da Baixa da Despesa
	Private aRecSDGEmi  := {}	// Contabiliza a partir da Emissao da Despesa
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona numero do Lote para Lancamentos do Estoque         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX5")
	If cTipUso == "1" //--Viagem
		dbSeek(xFilial()+"09TMS")
		cLoteCTC:=IIF(Found(),Trim(X5_DESCRI),"TMS ")
	ElseIf lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
		dbSeek(xFilial()+"09OMS")
		cLoteCTC:=IIF(Found(),Trim(X5_DESCRI),"OMS ")
	EndIf
EndIf

Default cTipCont   := ''
Default cFilOri    := ""
Default cViagem    := ""
Default lCtrPremio := .F.
Default nValPremio := 0
Default aVisErr    := {}
Default nGerContr  := 1 //Informa para quem deve ser gerado o contrato. 1= Veiculo;  2 = Reboque;  3= Ambos
Default cForn      := ''
Default cLoj       := ''
Default lVgeExpr   := .F.


If nOpcx == 3  // Gera Contrato por Viagem ou Carga

	//-- Se a Rotina NAO estiver sendo chamada pelo programa de Pagamento de Premio (TMSA740)
	If cTipUso == "1" .And. !Empty(mv_par08) .And. FunName() != "TMSA740" // Se nao Preencher a Filial o parametro volta a conter cFilAnt
		cFilAnt  := PadL(mv_par08,FWGETTAMFILIAL,"0") // Filial Origem ( Parametro )
	Else
		MV_PAR08 := cFilAnt // Somente para mostrar na Tela
	EndIf

	If !lCtrPremio

		If lTabDFI .And. cTipUso == "2" 
			//--OMS com Frete Embarcador
			cTipCont := '6' //--Por Carga
			cIdIni := Posicione("DAK",1,xFilial("DAK")+mv_par01,"DAK_IDENT")
			cIdFim := Posicione("DAK",1,xFilial("DAK")+mv_par02,"DAK_IDENT")
			If Empty(cIdIni)
				cIdIni := Space(Len(DAK->DAK_IDENT))
			EndIf
			If Empty(cIdFim)
				cIdFim := Replicate("z",Len(DAK->DAK_IDENT))
			EndIf
			cAliasCTC:= "DFI"
			bWhile   := {|| DFI->(!Eof()) .And. DFI->DFI_FILIAL == xFilial("DFI") .And. DFI->DFI_IDENT >= cIdIni .And. DFI->DFI_IDENT <= cIdFim .And. (DFI->DFI_STATUS == "1" .Or. DFI->DFI_STATUS == "2") }
			cPerg    := "OMA250"
			DFI->(dbSetOrder(1))
			DFI->(MsSeek(xFilial('DFI')+cTipUso+cIdIni,.T.))

		ElseIf cTipUso == "1" 
			//--TMS
			cTipCont := '1' //--Por Viagem
			cAliasCTC:= "DTQ"
			bWhile   := {|| DTQ->(!Eof()) .And. DTQ->DTQ_FILIAL == xFilial("DTQ") .And. DTQ->DTQ_FILORI == cFilAnt .And. DTQ->DTQ_VIAGEM <= MV_PAR02 }
			cPerg    := "TMA250"
			DTQ->(dbSetOrder(2))
			DTQ->(dbSeek(xFilial('DTQ')+cFilAnt+MV_PAR01,.T.))

			//Posiciona na tabela de Complemento da viagem.    
			DTR->(DbSetOrder(1))
			DTR->(MsSeek(xFilial('DTR')+cFilAnt+DTQ->DTQ_VIAGEM))  
	
			If !lVgeExpr
				If (nOpcx <> 5 .And. DTR->DTR_CODOPE == '02' .And. DTQ->DTQ_STATUS $ ('1|9'))  //nao permitir gerar contrato se administrado pela Pamcard e a viagem estiver com o status em aberto ou cancelada. - pamcard
					Aviso( STR0085 , STR0152 ,{'Ok'}) //--"Aviso"###"Contrato não poderá ser gerado porque a viagem está integrada junto a operadora Pamcard e está com o status em aberto ou cancelada."
					Return .F.
				EndIf
			EndIf	
		EndIf

		If MV_PAR05 == 1 //-- Tipo da Frota : Todas
			If lGerAdtPro //-- Se Gera Adiantamento para Motorista Proprio (MV_ADTPRO)
				cTipVei := '1;2;3'
			Else
				cTipVei := '2;3'
			EndIf

		ElseIf mv_par05 == 2 .And. lGerAdtPro //-- Se Tipo da Frota : Propria e Gerar Adiantamento para Motorista Proprio (MV_ADTPRO)
			cTipVei := '1'

		ElseIf mv_par05 == 3 //-- Tipo da Frota : Terceiro
			cTipVei := '2'

		ElseIf mv_par05 == 4 //-- Tipo da Frota : Agregado
			cTipVei := '3'

		EndIf

	Else
		cAliasCTC:= "DTQ"
		DTQ->(dbSetOrder(2))
		DTQ->(MsSeek(xFilial("DTQ")+cFilOri+cViagem))
		bWhile     := { || DTQ->(!Eof()) .And. DTQ->DTQ_FILIAL == xFilial("DTQ") .And. DTQ->DTQ_FILORI == cFilOri .And. DTQ->DTQ_VIAGEM == cViagem}
		cTipCont   := If(cTipCont=='7',cTipCont,'3') //-- Gera Contrato de Premio
		lContrato  := .F.
		lGerTit    := .T.
		If lGerAdtPro //-- Se Gera Adiantamento para Motorista Proprio (MV_ADTPRO)
			cTipVei := '1;2;3'
		Else
			cTipVei := '2;3'
		EndIf
	EndIf
	
Else // Gera Contrato Por Periodo
	If DTR->DTR_CODOPE == '01'   //nao permitir gerar contrato se administrado pela Repom Por periodo 
		If !lExcSched250
   			Aviso( STR0085 , STR0151 ,{STR0086}) //--"Aviso"###"Contrato não poderá ser gerado porque a viagem está integrada junto a operadora de Frota e está com o status em aberto ou cancelada."
		Else
			cTXTLG250 := STR0151
			AADMsgTMS250(cTXTLG250,"TMSA250")
		EndIf
		Return .F.
	EndIf    
	lQbrVei := (mv_par08 == 1)

	If mv_par11 == 1
		If cTipuso == "1"
			//--Antes de gerar os contratos, verifica a situacao das
			//--viagens envolvidas. Caso exista algum problema em relacao
			//--as viagens/proprietarios, o vetor "aPropriet" vira preenchido
			//--com o codigo do proprietario que apresenta a irregularidade.
			aPropriet := TMA250VerCal(nOpcx, cFilAtu)
			If Len( aPropriet ) > 0
				Return(.F.)
			EndIf
		EndIf
	EndIf
	
	If lCpoMoeda
		nMoeda := IIf(Empty(mv_par15),1,mv_par15)
	EndIf
	
	cTipCont   := '2'
	cPerg      := "TM250A"

	If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
		bWhile    := { || DFI->(!Eof()) }
		cAliasCTC := "DFI"
		DFI->(dbGotop())
	ElseIf cTipUso == "1" //--TMS
		bWhile    := { || (cAliasCTC)->(!Eof()) }
		cAliasCTC := GetNextAlias() //Filtro para limitar a quantidade de registros a processar.
		cQuery := "SELECT DTQ_FILIAL, DTQ_FILORI, DTQ_STATUS, DTQ_DATENC, DTQ.R_E_C_N_O_ DTQRec  "
		cQuery += " FROM " + RetSqlName("DTQ") + " DTQ "
		
		cQuery += "   JOIN " + RetSqlName("DTR") + " DTR "
		cQuery += "     ON  DTR.DTR_FILIAL = '" + xFilial("DTR") + "' "
		cQuery += "     AND DTR.DTR_FILORI = DTQ.DTQ_FILORI "
		cQuery += "     AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM "
		cQuery += "     AND DTR.DTR_CODFOR BETWEEN '" + mv_par04 + "' AND '" + mv_par06 + "' "
		cQuery += "     AND DTR.DTR_LOJFOR BETWEEN '" + mv_par05 + "' AND '" + mv_par07 + "' "		
		cQuery += " 	  AND DTR.D_E_L_E_T_ = '  '"
		
		cQuery += " WHERE DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
		cQuery += " AND DTQ.DTQ_FILORI = '" + cFilAnt + "' "  
		cQuery += " AND DTQ.DTQ_STATUS = '" + StrZero(3, Len(DTQ->DTQ_STATUS)) + "' "
		cQuery += " AND DTQ.DTQ_DATENC BETWEEN '"+DTOS(mv_par02)+"' AND '"+DTOS(mv_par03)+"' "
		If(StrZero( MV_PAR01, Len( DUD->DUD_TIPTRA ) )!="4")
			cQuery += " AND DTQ.DTQ_SERTMS = '" + StrZero( MV_PAR01, Len( DUD->DUD_TIPTRA ) ) + "' "
		EndIf
		cQuery += " AND DTQ.D_E_L_E_T_ = '  '"
		cQuery += " ORDER BY DTQ_FILIAL, DTQ_FILORI, DTQ_STATUS, DTQ_DATENC"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasCTC, .F., .T.)
		(cAliasCTC)->( DbGoTop() )
	EndIf
	
	If mv_par12 == 1 //-- Tipo da Frota : Todas
		If lGerAdtPro //-- Se Gera Adiantamento para Motorista Proprio (MV_ADTPRO)
			cTipVei := '1;2;3'
		Else
			cTipVei := '2;3'
		EndIf
	ElseIf mv_par12 == 2 .And. lGerAdtPro //-- Se Tipo da Frota : Propria e Gerar Adiantamento para Motorista Proprio (MV_ADTPRO)
		cTipVei := '1'
	ElseIf mv_par12 == 3 //-- Tipo da Frota : Terceiro
		cTipVei := '2'
	ElseIf mv_par12 == 4 //-- Tipo da Frota : Agregado
		cTipVei := '3'
	EndIf
EndIf

If ExistBlock('TMA250PAR')
	aParam := ExecBlock('TMA250PAR',.F.,.F.,{nOpcx})
	If ValType(aParam) == "A" .And. Len(aParam) == 8
		lAberto    := aParam[1]
		lManifesto := aParam[2]
		lTransito  := aParam[3]
		lVazia     := aParam[4]
		lBloqueio  := aParam[5]
		lChgParc   := aParam[6]
		lEncerrada := aParam[7]
		lFechada   := aParam[8]
	EndIf
EndIf

Begin Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o custo medio e' calculado On Line               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("lOnline") == "L" .And. lOnline
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se necessario cria o cabecalho do arquivo de prova           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lCriaHeader
		lCriaHeader := .F.
		nHdlPrv := HeadProva(cLoteCTC,"TMSA250",cUserName,@cArquivo)
		If nHdlPrv < 0
			If !lExcSched250
				Help(" ",1,"SEM_LANC") //"Nao foi possivel abrir o arquivo de Contra Prova"
				Return .F.
			Else
				cTXTLG250 :=  STR0192 //--> Nao foi possivel abrir o arquivo de Contra Prova. 
				AADMsgTMS250(cTXTLG250,"TMSA250" )
				Return .F.
			EndIf
			lCriaHead  := .F.
		EndIf
	EndIf
EndIf

While Eval(bWhile)
	//--FORCA POSICIONAMENTO NO DTQ CONFORME
	//--PROCESSAMENTO DA QUERY:
	If nOpcx == 4 .And. cTipUso == "1" //--TMS. Viagem por período.
		DTQ->( DbGoTo( (cAliasCTC)->DTQRec ) )
	EndIf
			
	If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
		cTipUso := DFI->DFI_TIPUSO
		Posicione('DAK',4,xFilial('DAK')+DFI->DFI_IDENT,"DAK_IDENT")
		Posicione('DAS',1,xFilial('DAS')+DAK->DAK_COD+DAK->DAK_SEQCAR,"DAS_VALPDG")
		If lTMA250Fil
			lContinua := ExecBlock('TMA250FIL',.F.,.F., {DAK->DAK_COD   , DAK->DAK_SEQCAR, nOpcx} )
			If	ValType(lContinua) <> 'L'
				lContinua := .T.
			EndIf
			If !lContinua
				DFI->(dbSkip())
				Loop
			EndIf
		EndIf
	ElseIf cTipUso == "1" //--TMS
		//-- A Finalidade deste Ponto de Entrada e' validar se devera' Gerar OU Nao Contrato de Carreteiro
		//-- para a viagem posicionada
		If lTMA250Fil
			lContinua := ExecBlock('TMA250FIL',.F.,.F., {DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, nOpcx} )
			If	ValType(lContinua) <> 'L'
				lContinua := .T.
			EndIf
			If !lContinua
				(cAliasCTC)->(dbSkip())
				Loop
			EndIf
		EndIf
	EndIf		
	
	lRet     := .T.
	aMsgErr  := {}

	If cTipUso == "1" //--TMS
		aAreaDTQ := DTQ->(GetArea())
	ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
		aAreaDAK := DAK->(GetArea())
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Parametros da TMSChkViag :                         ³
	//³                                                   ³
	//³01- Filial de Origem                               ³
	//³02- No. da Viagem                                  ³
	//³03- Verifica se a viagem esta em aberto            ³
	//³04- Verifica se ha manifesto                       ³
	//³05- Verifica se ha contrato de carreteiro          ³
	//³06- Emite help se houver restricoes                ³
	//³07- Travar o registro da viagem                    ³
	//³08- Verifica se ha complemento de viagem           ³
	//³09- Verifica se a viagem esta em transito          ³
	//³10- Verifica se viagem vazia                       ³
	//³11- Verifica se a viagem esta bloqueada            ³
	//³12- Vetor contendo as mensagens do Help            ³
	//³13- Chegada Parcial ?                              ³
	//³14- Verifica Viagem Encerrada                      ³
	//³15- Verifica Viagem Fechada                        ³
	//³16- Verifica se ha operacoes encerradas            ³
	//³17- Verifica se a viagem esta cancelada            ³
	//³18- Verifica se a viagem e planejada.              ³
	//³19- Filial Atual                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipUso == '1' //-- Viagem
		lRet := TMSChkViag( DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, lAberto, lManifesto, .F., .F., .F., .T., lTransito, lVazia, lBloqueio, @aMsgErr, lChgParc, lEncerrada, lFechada, , , , cFilAtu)
	EndIf
	If lRet
		nTotRegs := (cAliasCTC)->(RecCount())
		If !lExcSched250
			ProcRegua(nTotRegs,16,4)
		EndIf
		
		cCodFav := ""
		cLojFav := ""
		//-- Complemento de Viagem
		If cTipUso == '1' //-- Viagem
			DTR->(dbSetOrder(1))
			cSeekVei  := xFilial('DTR')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM
			bWhileVei := {|| DTR->(! Eof()) .And. DTR->DTR_FILIAL+DTR->DTR_FILORI+DTR->DTR_VIAGEM == cSeekVei }
			cAliasVei := 'DTR'
		
		ElseIf cTipUso == '2' .And. lTabDFI //--OMS com Frete Embarcador
			DAK->(dbSetOrder(1))
			cSeekVei  := xFilial('DAK')+DAK->DAK_COD+DAK->DAK_SEQCAR
			bWhileVei := {|| .T. }
			cAliasVei := 'DAK'
		
		EndIf
		
		
		If (cAliasVei)->(MsSeek(cSeekVei))
		
			While Eval(bWhileVei) .And. lRet
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Preenche Array com todos os Fornecedores dos veículos da viagem³
				//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
				//³Parametros da aFornec:                                         ³
				//³01- Codigo do Fornecedor                                       ³
				//³02- Loja do fornecedor                                         ³
				//³03- Codigo do Veiculo ou do Reboque                            ³
				//³04- Tipo da frota  1=Própria; 2=Terceiro; 3=Agregado           ³
				//³05- Tipo do Veiculo                                            ³
				//|06- Grupo de Veiculo  0=Veiculo  1=1o Reboque  2=2oReboque     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				aFornec	:= TMA250Forn(nGerContr, cTipCont)  
				If !lVgeExpr
					If nOpcx <> 5 .And. !Empty(DTR->DTR_CODOPE) .And. DTQ->DTQ_STATUS $ ('1|9')  //nao permitir gerar contrato se administrado pela Repom 
						If !lExcSched250								
							Aviso( STR0085 , STR0151 ,{STR0086}) //--"Aviso"###"Contrato não poderá ser gerado porque a viagem está integrada junto a operadora de Frota e está com o status em aberto ou cancelada."
						Else
							cTXTLG250 := STR0151
							AADMsgTMS250(cTXTLG250,"TMSA250")
						EndIf
						lRet := .F. 
						EXIT
					EndIf
				EndIf	
				For nCnt := 1 To Len(aFornec)
					cTabFre    := ''
					cTipTab    := '' 
					cTabCar    := ''
					nValFrete  := 0
					nBasImp    := 0
					nQtdOco    := 0
					nPesOco    := 0
					nQtdDoc    := 0
					nDiaSem    := 0
					nDiaFimSem := 0
					nQtdKm     := 0
					lRet       := .T.
					cGerTitPDG := "1"
					cDedPDG    := "2"
					
					If cTipCont =='7' //-- Tipo '7', Redespacho
						cCodForn   := cForn
						cLojForn   := cLoj
						cCodVei    := GetMv( 'MV_VEIREDE',, '' ) // Veiculo generico do Redespacho.
						cMotGen    := GetMv( 'MV_MOTREDE',, '' ) // Motorista generico do Redespacho.
						DA3->(dbSetOrder(1))
						If DA3->(MsSeek(xFilial('DA3')+cCodVei)) 
							cFrovei    := DA3->DA3_FROVEI
							cTpVeiculo := DA3->DA3_TIPVEI
							nGrupVei   := 0
						EndIf
					Else
						cCodForn   := aFornec[nCnt,1]
						cLojForn   := aFornec[nCnt,2]
						cCodVei    := aFornec[nCnt,3]
						cFrovei    := aFornec[nCnt,4]
						cTpVeiculo := aFornec[nCnt,5]
						nGrupVei   := aFornec[nCnt,6]
					EndIf
					nRec := 0
					If lContrato
						If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
							#IFNDEF TOP
								DTY->(DbSetOrder(5))
								If DTY->(MsSeek(cSeekDTY := xFilial("DTY")+cTipUso+DAK->DAK_IDENT))
									While DTY->(!Eof()) .And. DTY->(DTY_FILIAL+DTY_TIPUSO+DTY_IDENT) == cSeekDTY
										If DTY->(DTY_CODFOR+DTY_LOJFOR) == cCodForn+cLojForn
											nRec += 1
										EndIf
										DTY->(dbSkip())
									EndDo
								EndIf
							#ELSE
								cQuery := " SELECT Count(*) nCount "
								cQuery += "	  FROM " + RetSqlName("DTY")
								cQuery += "	  WHERE DTY_FILIAL = '" + xFilial("DTY") + "' "
								cQuery += "	    AND DTY_TIPUSO = '" + cTipUso + "' "
								cQuery += "	    AND DTY_IDENT  = '" + DFI->DFI_IDENT + "' "
								cQuery += "	    AND DTY_CODFOR = '" + cCodForn + "' "
								cQuery += "	    AND DTY_LOJFOR = '" + cLojForn + "' "
								cQuery += "	    AND DTY_TIPCTC <>'" + StrZero(5,Len(DTY->DTY_TIPCTC)) + "' "
								cQuery += "	    AND D_E_L_E_T_ = ' ' "
								cQuery := ChangeQuery(cQuery)
								dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
								nRec := (cAliasQry)->nCount
								(cAliasQry)->( DbCloseArea() )
							#ENDIF
						ElseIf cTipUso == "1" //--TMS
							cQuery := " SELECT Count(*) nCount "
							cQuery +=   " FROM " + RetSqlName("DTY")
							cQuery +=  " WHERE DTY_FILIAL = '" + xFilial("DTY") + "' "
							cQuery +=    " AND DTY_FILORI = '" + DTQ->DTQ_FILORI	+ "' "
							cQuery +=    " AND DTY_VIAGEM = '" + DTQ->DTQ_VIAGEM + "' "
							cQuery +=    " AND ((DTY_CODFOR = '" + cCodForn + "' AND DTY_LOJFOR = '" + cLojForn + "') "
							If (!Empty(DTR->DTR_CREADI) .And. !Empty(DTR->DTR_LOJCRE)) .And.;
							   (DTR->DTR_CREADI <> cCodForn .Or. DTR->DTR_LOJCRE <> cLojForn)
							   cQuery +=  " OR (DTY_CODFOR = '" + DTR->DTR_CREADI + "' AND DTY_LOJFOR = '" + DTR->DTR_LOJCRE + "') "
							EndIf  
							cQuery +=    ")"
							If lQbrVei .And. !Empty(cCodVei)
								cQuery += "	    AND DTY_CODVEI = '" + cCodVei + "' "
							EndIf
							cQuery += "	    AND D_E_L_E_T_ = ' ' "
							cQuery := ChangeQuery(cQuery)
							dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
							nRec := (cAliasQry)->nCount
							(cAliasQry)->( DbCloseArea() )	
						EndIf
					EndIf
					
					If nRec == 0
						If nOpcx == 4 .And. mv_par11 == 1 //-- Somente Viagens OK
							//-- Verifica se devera gerar contrato para o proprietario.
							If Ascan( aPropriet, { |x| x[1]+x[2] == cCodForn + cLojForn } ) > 0
								Exit
							EndIf
						EndIf

						If cCodVei == cVeiGen .And. cTipCont <> '7'
							If cTipUso == '1' //-- Viagem
								AAdd( aMsgErr, { STR0024 +  DTR->DTR_FILORI + '/' + DTR->DTR_VIAGEM + STR0025 + cCodVei + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+cLojForn,"A2_NREDUZ"))+ ' )' , '01', "TMSA240()" } ) //"Nao pode ser informado veiculo generico para a Viagem " ### "Veiculo " ### "Proprietario "
							ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
								AAdd( aMsgErr, { STR0144 +  DAK->DAK_COD + '/' + STR0025 + cCodVei + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+cLojForn,"A2_NREDUZ"))+ ' )' , '01', "TMSA240()" } ) //"Nao pode ser informado veiculo generico para a carga " ### "Veiculo " ### "Proprietario "
							EndIf
							lRet := .F.
							Exit
						EndIf

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Nao Gerar contrato, se foi informado Motorista generico para a viagem    ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If cTipUso == '1' //-- Viagem
							DUP->(dbSetOrder(2))
							If !Empty(cMotGen) .And. DUP->(MsSeek(xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM+cMotGen)) .And. cTipCont <>'7'
								AAdd( aMsgErr, { STR0027 + DTR->DTR_FILORI + '/' + DTR->DTR_VIAGEM + STR0025 + cCodVei + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+cLojForn,"A2_NREDUZ"))+ ' )' , '01', "TMSA240()" } ) //"Nao pode ser informado motorista generico para a Viagem " ### "Veiculo" ### "Proprietario "
								lRet := .F.
								Exit
							EndIf
						ElseIf cTipUso == '2' .And. lTabDFI //--OMS com Frete Embarcador
							If !Empty(cMotGen) .And. cMotGen == DAK->DAK_MOTORI
								AAdd( aMsgErr, { STR0144 + DAK->DAK_COD + '/' + STR0025 + cCodVei + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+cLojForn,"A2_NREDUZ"))+ ' )' , '01', "TMSA240()" } ) //"Nao pode ser informado motorista generico para a carga " ### "Veiculo" ### "Proprietario "
								lRet := .F.
								Exit
							EndIf
						EndIf
						//-- Motorista da Viagem
						If cTipUso == '1' //--Viagem
							DUP->(dbSetOrder(1))
							If DUP->(!dbSeek(xFilial("DUP")+DTR->DTR_FILORI+DTR->DTR_VIAGEM+DTR->DTR_ITEM)) .Or. Empty(DUP->DUP_CODMOT)
								DUT->(dbSetOrder(1))
								If DUT->(MsSeek(xFilial("DUT")+cTpVeiculo))
									If DUT->DUT_CATVEI <> '4' //Não checa se tem motorista para veiculos especiais.
										AAdd( aMsgErr, { STR0028 +  DTR->DTR_FILORI + '/' + DTR->DTR_VIAGEM + STR0025 + cCodVei + ' - ( ' + STR0026 + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+"/"+cLojForn,"A2_NREDUZ"))+ ' )' , '01', "TMSA240()" } ) //"Nao foi Informado motorista para a Viagem " ### "Veiculo" ### "
										lRet := .F.
										Exit
									EndIf
								EndIf
							EndIf

							cCodMot := Iif(Empty(DUP->DUP_CODMOT), cMotGen, DUP->DUP_CODMOT)
						ElseIf cTipUso == '2' .And. lTabDFI //--OMS com Frete Embarcador
							If Empty(DAK->DAK_MOTORI)
								DUT->(dbSetOrder(1))
								If DUT->(MsSeek(xFilial("DUT")+cTpVeiculo))
									If DUT->DUT_CATVEI <> '4' //Não checa se tem motorista para veiculos especiais.
										AAdd( aMsgErr, { STR0145 +  DAK->DAK_COD + STR0025 + cCodVei + ' - ( ' + STR0026 + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+"/"+cLojForn,"A2_NREDUZ"))+ ' )' , '01', "TMSA240()" } ) //"Nao foi informado motorista para a carga " ### "Veiculo" ### "
										lRet := .F.
										Exit
									EndIf
								EndIf
							EndIf
							cCodMot := Iif(Empty(DAK->DAK_MOTORI), cMotGen, DAK->DAK_MOTORI)
						EndIf
						
						If lTMA250Vei 
							cFroCar := 	ExecBlock('TMA250VEI',.F.,.F.,{cFroVei})
							If ValType(cFroCar) <> 'C'
								cFroCar := ""
							EndIf 
						EndIf
						
						If !Empty(cTipVei) .And. cFroVei $ cTipVei
							If cFroVei == "2" .Or. cFrovei == "3" .Or. cFroCar == "1"// Tipo da Frota : Terceiro ou Agregado

								If Empty(cCodForn) .Or. Empty(cLojForn)
									If cTipUso == "1" //Viagem
										AAdd( aMsgErr, { STR0031 +  DTQ->DTQ_FILORI+'/'+DTQ->DTQ_VIAGEM + ', ' + STR0032 + cCodVei , '02', "OMSA060()" } ) //"Para Calcular o Contrato da Viagem " ### "informe o Proprietario do Veiculo :"
									ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
										AAdd( aMsgErr, { STR0141 +  DAK->DAK_COD+'/'+DAK->DAK_SEQCAR    + ', ' + STR0032 + cCodVei , '02', "OMSA060()" } ) //"Para calcular o contrato da Carga"
									EndIf
									lRet := .F.
									Exit
								EndIf

								//-- Verifica a Filial de Debito (posiciona no arquivo SA2)
								If cTipUso == "1" //--Viagem
									cFilDeb := TMSA250FilDeb(cCodForn,cLojForn,@cCodFav,@cLojFav,nOpcx<>4,,,Iif(nOpcx == 3 .And. cFilAtu <> cFilAnt,.T.,.F.),cCodVei)
								ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
									cFilDeb := TMSA250FilDeb(cCodForn,cLojForn,@cCodFav,@cLojFav,.F.,,,.F.,cCodVei) //Nao checa a rota no OMS
								EndIf

								If lEmptyTptCTC
									cTipDeb := Padr( "C"+cFilDeb, Len( SE2->E2_TIPO ) )
								Else
									cTipDeb := cTipCTC //--Se esta preenchido utilizo o conteudo do MV_TPTCTC
								EndIf
								
								If SX5->(!dbSeek(xFilial('SX5')+"05"+cTipDeb))
									AAdd( aMsgErr, { STR0029 +  cFilDeb + '. ' + STR0030 + cFilDeb , '01', "" } ) //"Nao encontrou na Tabela "05", o tipo do Titulo que sera utilizado para a Filial de Debito : " ### "Tipo do Titulo a ser cadastrado : C"
									lRet := .F.
									Exit
								EndIf

								If !Empty(SA2->A2_NATUREZ)
									cNatuCTC := SA2->A2_NATUREZ
								Else
									If lTM250Par
										cNatuCTC := ExecBlock('TM250PAR',.F.,.F.,{1})
										If ValType(cNatuCTC) <> 'C'
											cNatuCTC := Padr( GetMV("MV_NATCTC"), Len( SE2->E2_NATUREZ ) ) //-- Natureza Contrato de Carreteiro
										EndIf
									Else
										cNatuCTC := Padr( GetMV("MV_NATCTC"), Len( SE2->E2_NATUREZ ) ) //-- Natureza Contrato de Carreteiro
									EndIf
								EndIf
								If Empty(cNatuCTC)
									AAdd( aMsgErr, { STR0014 + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+cLojForn,"A2_NREDUZ"))+ ' ) ' + Alltrim(RetTitle('DTY_VIAGEM')) + ': ' + DTQ->(DTQ_FILORI + '/' + DTQ_VIAGEM), '03', "FINA010()" } ) //"Natureza do Contrato de Carreteiro Nao encontrada" ### "Proprietario"
									lRet := .F.
									Exit
								Else
									SED->(dbSetOrder(1))
									If !SED->(MsSeek(xFilial('SED')+cNatuCTC) )
										AAdd( aMsgErr, { STR0014 + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+cLojForn,"A2_NREDUZ"))+ ' ) ' + Alltrim(RetTitle('DTY_VIAGEM')) + ': ' + DTQ->(DTQ_FILORI + '/' + DTQ_VIAGEM), '03', "FINA010()" } ) //"Natureza do Contrato de Carreteiro Nao encontrada" ### "Proprietario"
										lRet := .F.
										Exit
									EndIf
								EndIf

								//-- Ao gerar contrato de carreteiro de Viagem de Coleta/Entrega por periodo, gerar
								//-- o mesmo numero de contrato para todas as viagens (do mesmo fornecedor e mesmo tipo de Rota -
								//-- Municipal ou Nao Municipal)

								//-- Ao gerar contrato de carreteiro de Viagem de Transferencia, gerar um novo
								//-- numero de contrato para cada viagem.

								//-- Ao gerar contrato de Premio, gerar o mesmo numero de contrato
								//-- para todas as viagens (do mesmo fornecedor).

								If cTipUso == "1" //--TMS
									cRotMun:=''
									DA8->(DbSetOrder(1))
									If DA8->(MsSeek(xFilial("DA8")+DTQ->DTQ_ROTA)) .And. DA8->(FieldPos("DA8_ROTMUN")) > 0
										cRotMun:= DA8->DA8_ROTMUN
									EndIf
								EndIf

								If nOpcx == 4 .And. lQbrVei
									nSeek := Ascan(aArrayFor, {|x| x[1]+x[2]+x[4]+x[5] == cCodForn+cLojForn+cCodVei+cRotMun } )
								Else
									//Quebra por Fornecedor + Rota Municipal
									nSeek := Ascan(aArrayFor, {|x| x[1]+x[2]+x[5] == cCodForn+cLojForn+cRotMun } )
								EndIf

								If (nOpcx == 3 .And. !lCtrPremio) .Or. (nSeek == 0 .And. (lCtrPremio .Or. nOpcx == 4))
									aContrat := {}
									// Ajusta SXE e SXF caso estejam corrompidos.
									cContrat := CriaVar("DTY_NUMCTC")
									cMay     := AllTrim(xFilial('DTY'))+cFilAnt+cContrat
									FreeUsedCode()

									DTY->( DbSetOrder( 4 ) )
									While DTY->(MsSeek(xFilial('DTY') + cFilAnt + cContrat )) .Or. !LockByName(cMay)
										ConfirmSx8()
										cContrat := CriaVar("DTY_NUMCTC")
										FreeUsedCode()
										cMay     := AllTrim(xFilial('DTY'))+cFilAnt+cContrat
									EndDo

									RestArea( aAreaDTY )
									If __lSX8
										ConfirmSX8()
									EndIf
									cNumCTC := cContrat
								EndIf
								
								If cTipUso == '1' //-- Viagem
									//Variaveis alimentadas para a utilizacao na FA050NAT2()
									cFilVge := DTR->DTR_FILORI
									cNumVge := DTR->DTR_VIAGEM
								ElseIf cTipUso == '2' .And. lTabDFI //--OMS com Frete Embarcador
									//-- REVER FINA050
									cCodCar := DAK->DAK_COD
									cSeqCar := DAK->DAK_SEQCAR
								EndIf

								//-- Se Contrato por Periodo verifica quantidade de diarias geradas
								If nOpcx == 4
									nSeekFor := Ascan(aArrayFor, {|x| x[1]+x[2]+Iif(lTmsDiaV,X[4],"") == cCodForn+cLojForn+Iif(lTmsDiaV,cCodVei,"") } )
									If nSeekFor == 0
										aDiaRet := TM250ClDia(cCodForn,cLojForn,cCodVei)
										AEval(aDiaRet,{|x| AAdd(aDiaHist,x)})
									EndIf
								EndIf

								//-- Se Contrato Por Periodo ou Contrato de Premio
								If (nOpcx == 4 .Or. lCtrPremio)
									If nSeek == 0
										AADD(aArrayFor, {cCodForn, cLojForn, cContrat, cCodVei, cRotMun} )
									Else
										cContrat := aArrayFor[nSeek][3]
									EndIf
								EndIf

								//-- Condicao de Pagamento do Proprietario do Veiculo
								cCondPag := SA2->A2_COND
								If lTM250COND
									cCondPag := ExecBlock('TM250COND',.F.,.F.)
									If ValType(cCondPag) <> 'C'
										cCondPag:=Space(Len(SA2->A2_COND))
									EndIf
								EndIf
								If Empty(cCondPag)
									AAdd( aMsgErr, { STR0033 + SA2->A2_COD + "/" + SA2->A2_LOJA + ' - ' + AllTrim(SA2->A2_NREDUZ), '03', "MATA020()" } ) //"Cadastrar Condicao de Pagto. no Cadastro de Fornecedor "
									lRet := .F.
									Exit
								Else
									SE4->(DbSetOrder(1))
									If !SE4->(DbSeek(xFilial('SE4')+cCondPag))
										AAdd( aMsgErr, {STR0150, '03', "MATA360()"} ) //--"A condição de pagamento informada no cadastro do fornecedor não está cadastrada para esta filial. Cadastrar a condição de pagamento nesta filial."
										lRet := .F.
										Exit
									Else
										If !a250VlCdPg(SE4->E4_TIPO, SE4->E4_COND)
											lRet := .F.
											Exit
										EndIF										
									EndIf
								EndIf

								If cTipUso == '1' //-- Viagem
									If nGrupVei == 0 //Veiculo
										nValPedag := DTR->DTR_VALPDG 
										cCodOpe   := DTR->DTR_CODOPE
									Else //1o e 2o Reboque
										nValPedag := 0
									EndIf
								ElseIf cTipUso == '2' .And. lTabDFI //--OMS com Frete Embarcador
									If nGrupVei == 0 //Veiculo
										nValPedag := DAS->DAS_VALPDG
									Else
										nValPedag := 0
									EndIf
								EndIf
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Estrutura do Array aRet                               ³
								//³ [01] - Tabela de Frete a Pagar                        ³
								//³ [02] - Tipo da Tabela de Frete                        ³
								//³ [03] - Valor do Frete                                 ³
								//³ [04] - Qtd. de Volumes informada no Reg. de Ocorrencia³
								//³ [05] - Peso informado no Reg. de Ocorrencia           ³
								//³ [06] - Qtd. de Documentos                             ³
								//³ [07] - No. de Diarias (Semana)                        ³
								//³ [08] - Kms Percorridos                                ³
								//³ [09] - No. de Diarias (Fim de Semana)                 ³
								//³ [10] - Gera Titulo de Pedagio ?                       ³
								//³ [11] - Deduz valor do Pedagio do Valor do Frete ?     ³
								//³ [12] - Valor Base para calculo dos impostos           ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
									aRet := TMCalFrtPg( cTipUso, DFI->DFI_IDENT, cCodVei, aMsgErr, .T. , aFrete, nGrupVei )
								ElseIf cTipUso == "1" //--TMS   
							  		For nCount := 1 to 2 
							 	 		If nCount == 1   
											cSerOld := DTQ->DTQ_SERTMS
								 		ElseIf Iif(lDTQ_SERADI,DTQ->DTQ_SERADI == '1', .F.) .And. Len(aFrete) < 2
											cSerOld := DTQ->DTQ_SERADI  
									 	Else
									 		Exit
								  		EndIf	
										If cTipCont =='7'
							  				aRet := TMSCalFrePag( DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, cCodVei, aMsgErr, .T., aFrete, nGrupVei, cCodForn, cLojForn,, cSerOld)
							  			Else
							  				aRet := TMSCalFrePag( DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, DTR->DTR_CODVEI, aMsgErr, .T., aFrete, nGrupVei,,,@aDiaHist, cSerOld)
										EndIf
									Next
								EndIf
								
								
								If Len(aRet) > 0
									cTabFre     := aRet[1][1]  //-- Tabela de Frete a Pagar
									cTipTab     := aRet[1][2]  //-- Tipo da Tab. de Frete a Pagar
									nValFrete   := aRet[1][3]  //-- Valor do Frete a Pagar
									nQtdOco     := aRet[1][4]  //-- Qtd. de Volumes
									nPesOco     := aRet[1][5]  //-- Peso
									nQtdDoc     := aRet[1][6]  //-- Qtd. de Documentos
									nDiaSem     := aRet[1][7]  //-- No. de Diarias ( Semana )
									nQtdKm      := aRet[1][8]  //-- Quilometragem Percorrida na Viagem
									nDiaFimSem  := aRet[1][9]  //-- No. de Diarias ( Fim de Semana )
									cGerTitPDG  := aRet[1][10] //-- Gera Titulo de Pedagio ?
									cDedPDG     := aRet[1][11] //-- Deduz Valor do Pedagio do Valor do Frete ?
									nBasImp     := aRet[1][12] //-- Valor da Base para calculo dos impostos
									cTabCar     := aRet[1][13] //-- Tabela de Carreteiro
									cGerTitCont := aRet[1][15] //-- Gera Titulo do Contrato de Carreteiro ?

									If DUJ->(FieldPos('DUJ_GERAPC')) > 0
										cGerPC := aRet[1][14] //-- Gera Pedido de Compra ? (1=Sim/2=Nao/3=MV_TMSGRPC)
									EndIf

									If lTM250PRC
										If cTipUso == '1' //-- Viagem
											ExecBlock('TM250PRC',.F.,.F.,{cCodForn,cLojForn,cCodVei,nValFrete,DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM,cCodMot})
										ElseIf cTipUso == '2' .And. lTabDFI //--OMS com Frete Embarcador
											ExecBlock('TM250PRC',.F.,.F.,{cCodForn,cLojForn,cCodVei,nValFrete,DAK->DAK_COD   ,DAK->DAK_SEQCAR,cCodMot})
										EndIf
									EndIf
								EndIf

								//-- Somente Fornecedor do Tipo Juridico para Contrato configurado para gerar Pedido de Compra.
								If cGerPC == "1"
									SA2->(dbSetOrder(1))
									If SA2->(MsSeek(xFilial("SA2")+cCodForn+cLojForn).And. !(A2_TIPO $ "J/F"))
										If cTipUso == "1" //Viagem
											AAdd( aMsgErr, { STR0031 +  DTQ->DTQ_FILORI+'/'+DTQ->DTQ_VIAGEM + STR0142 + cCodVei + STR0143,, "TMSA800()" } ) //"Para Calcular o Contrato da Viagem " ### " configurado para gerar Pedido de Compra, o Proprietario do Veiculo :" ### " deve ser do Tipo Juridico."
										ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
											AAdd( aMsgErr, { STR0141 +  DAK->DAK_COD+'/'+DAK->DAK_SEQCAR    + STR0142 + cCodVei + STR0143,, "TMSA800()" } ) //"Para calcular o contrato da Carga"    ### " configurado para gerar Pedido de Compra, o Proprietario do Veiculo :" ### " deve ser do Tipo Juridico."
										EndIf
										lRet := .F.
										Exit
									EndIf
								EndIf
                                
								lPerAdi := .F.
								//-- Trata o Adto. de Frete
								If cTipUso == "1" //--Viagem
									If lTMSOPdg .And. DTR->DTR_CODOPE == '01' .And. nOpcx == 3  //-- Repom
										If DTR->(FieldPos('DTR_PERADI')) > 0 
											If DTR->DTR_PERADI > 0 
												lPerAdi := .T.    // Campo de percentual existe e tem valor   
											EndIf
										EndIf
										If lPerAdi 
									  		nTotValAdi := ((nValFrete * DTR->DTR_PERADI) / 100)
										Else 
											cQuery := ""
											cQuery += "SELECT DG_TOTAL "
											cQuery += " FROM " + RetSqlName("SDG") + " SDG, "
											cQuery += RetSqlName("DT7") + " DT7 "
											cQuery += " WHERE "
											cQuery += " SDG.DG_FILIAL = '" + xFilial("SDG")  + "' AND "
											cQuery += " SDG.DG_FILORI = '" + DTQ->DTQ_FILORI + "' AND "
											cQuery += " SDG.DG_VIAGEM = '" + DTQ->DTQ_VIAGEM + "' AND "
											cQuery += " SDG.DG_ORIGEM <> 'DTY' AND "
											cQuery += " SDG.D_E_L_E_T_ = ' ' AND "
											cQuery += " DT7.DT7_FILIAL = '" + xFilial("DT7") + "' AND "
											cQuery += " DT7.DT7_CODDES = SDG.DG_CODDES AND "
											cQuery += " DT7.DT7_MOVBCO = '1' AND"
											cQuery += " DT7.D_E_L_E_T_ = ' '  "
											cAliasQry := GetNextAlias()
											cQuery := ChangeQuery(cQuery)
											dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
											
											While (cAliasQry)->(!Eof())
												nTotValAdi += (cAliasQry)->DG_TOTAL     //-- Apenas valores que movimentem banco
												(cAliasQry)->(DbSkip())
											EndDo
											(cAliasQry)->( dbCloseArea() )
										EndIf
									Else
										nTotValAdi := DTR->DTR_ADIFRE
									EndIf
								ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
									If nOpcx == 3
										nTotValAdi := DAS->DAS_ADIFRE
									EndIf
								EndIf
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Veriica se existe Mov. Custo aberto antes do contrato   ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								
								aAreaSDG := getarea()
								dbSelectArea("SDG")
								SDG->(Dbsetorder(5))					
								If SDG->(MsSeek(xFilial("SDG")+DTR->DTR_FILORI+DTR->DTR_VIAGEM))
									TMSA070Bx("1"	,SDG->DG_SEQORI,SDG->DG_FILORI,SDG->DG_VIAGEM,SDG->DG_CODVEI,DATE(),"01",SDG->DG_TOTAL,,,,)					
								EndIf
								RestArea(aAreaSDG)
								
								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Geracao do Contrato na Operadora de Frotas/Vale-Pedagio ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lRet .And. lTMSOPdg .And. DTR->DTR_CODOPE == '01' .And. nOpcx == 3 .And. cTipUso == '1' //-- Viagem
									If DTQ->DTQ_STATUS <> StrZero(3, Len(DTQ->DTQ_STATUS))
										If !lExcSched250
											MsgRun( STR0084,STR0083,; //-- "Gerando Contrato X Operadora de Frotas"###"Aguarde..."
													{|| lRet := TMA250Oper(	DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, cCodForn, cLojForn,;
														                     nValFrete, nTotValAdi, @aDadOperad, nOpcx,@aMsgErr, cContrat, DTR->DTR_CODVEI)}) 
										Else
											lRet := TMA250Oper(	DTR->DTR_CODOPE, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, cCodForn, cLojForn,;
														           nValFrete, nTotValAdi, @aDadOperad, nOpcx,@aMsgErr, cContrat, DTR->DTR_CODVEI)
										EndIf	
									Else
										AAdd( aMsgErr, { STR0135 } ) //-- "A viagem esta encerrada. Esta viagem foi configurada para ser integrada junto a Operadora de Frotas."
										AAdd( aMsgErr, { STR0136 } ) //-- "Como a viagem esta encerrada, a geracao do contrato nao podera ser concluida, pois desta maneira a quitacao do contrato nao podera ser realizada."
										lRet := .F.
									EndIf

									If !lRet
										DisarmTransaction()
										Exit
									EndIf
								EndIf

								If !Empty(nValFrete)
									//-- Grava composicao do frete do contrato
									//-- Verificar se vamos deixar o campo viagem como Virtual
									If Len(aFrete) > 0 //So gravo o DVP para Tabela de Frete a Pagar
										If cTipUso == "1" //--TMS
											TmsGrvDVP( DTQ->DTQ_FILORI, cContrat, DTQ->DTQ_VIAGEM, aFrete )   
										ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
											TmsGrvDVP( cFilAnt, cContrat, "", aFrete, cTipUso, DFI->DFI_IDENT )
										EndIf
									EndIf
								Else
									If cTipUso == "1" //--Viagem
										AAdd( aMsgErr, { STR0034 + DTQ->DTQ_FILORI + '-' + DTQ->DTQ_VIAGEM + ' /' + STR0025 + ':' + cCodVei + ' , ' + STR0035 + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+cLojForn,"A2_NREDUZ"))+' )', '02', "TMSA240()" } ) //"O Valor do Frete da Viagem " ### "Veiculo :" ### "esta zerado" ### "Proprietario"
									ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
										AAdd( aMsgErr, { STR0146 + DAK->DAK_COD + '-' + DAK->DAK_SEQCAR + ' /' + STR0025 + ':' + cCodVei + ' , ' + STR0035 + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+cCodForn+cLojForn,"A2_NREDUZ"))+' )', '02', "TMSA240()" } ) //"O Valor do Frete da carga " ### "Veiculo :" ### "esta zerado" ### "Proprietario"
									EndIf
									lRet := .F.
									Exit
								EndIf

								//-- Verifica o Prefixo do Titulo
								cPrefAnt   := TMA250GerPrf(cFilAnt)

								If !(SA2->A2_TIPO $ 'J/F') .Or. cGerPC == '2'
									If lCtrPremio .And. !cTipCont =='7'
										//-- Se for Contrato de Premio, gera Titulo a Pagar
										lRet := TMA250SE2(cAlias,nOpcx,lCtrPremio,nValPremio,nValFrete,nValPedag,nTotValAdi,cFilDeb,cTipDeb,cPrefAnt,cCondPag,aMsgErr,;
										DTR->DTR_FILORI,DTR->DTR_VIAGEM,cContrat,DTR->DTR_CREADI,DTR->DTR_LOJCRE,cCodForn,cLojForn,cCodFav,cLojFav,;
										@nValIRRF,@nValINSS,@nValSEST,@nValISS,,lEmptyTptCtc,cNatuCTC,@nValRetPIS,@nValRetCOF,@nValRetCSL,cGerTitPDG,cDedPDG, nBasImp,,,,,cCodOpe)
										Pergunte("TMA740", .F.)	//--Recarrega as perguntas da rotina
									Else
										//-- Nao for Contrato de Premio, Calcula o ISS que sera gravado
										nValISS	  := 0
										
										//--> A função RegToMemory() não funciona via SCHEDULE. Sendo assim, o ARRAY /* aCpoSX3 */ 
										//    é preenchido pelo função SetMemSched(). E caso a rotina TMSA250 esteja em execução via SCHEDULE,
										//    é criado as variáveis de memória " M-> " da tabela SE2.    
										If lExcSched250
											aCpoSX3 := SetMemSched("SE2")
											For _nY:= 1 To Len(aCpoSX3)
												&(aCpoSX3[_nY])
											Next
										Else
											RegToMemory("SE2",.T.)
										EndIf
										SED->(dbSetOrder(1))
										SED->(MsSeek(xFilial('SED')+cNatuCTC))
										M->E2_NATUREZ := SED->ED_CODIGO
										M->E2_VALOR   := IIf(nBasImp > 0, nBasImp, nValFrete)

										If lCpoInsR
											If lTabDFI .And. cTipUso == "2" //--Carga
												M->E2_INSSRET := DAS->DAS_INSRET
											ElseIf cTipUso == "1" //--Viagem
												M->E2_INSSRET := DTR->DTR_INSRET
											EndIf
										EndIf
										
										TM250ClISS(cTipUso, cDedPDG, nValPedag)
										TM250ClINS()
										nValISS  := Max(0,M->E2_ISS)
										nValINSS := Max(0,M->E2_INSS)
										nValSEST := Max(0,M->E2_SEST)
										
									EndIf
								EndIf

								//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
								//³ Estrutura do Array aDadosCTC:                                        ³
								//³ aDadosCTC[n,01] - Codigo do Fornecedor                               ³
								//³ aDadosCTC[n,02] - Loja do Fornecedor                                 ³
								//³ aDadosCTC[n,03] - Tipo Fornec. (Pessoa Fisica, Juridica, ...)        ³
								//³ aDadosCTC[n,04] - Contato do Fornecedor                              ³
								//³ aDadosCTC[n,05] - Filial de Debito Fornecedor                        ³
								//³ aDadosCTC[n,06] - Condicao de Pagamento do Fornecedor                ³
								//³ aDadosCTC[n,07] - Filial de Origem                                   ³
								//³ aDadosCTC[n,08] - No. da Viagem                                      ³
								//³ aDadosCTC[n,09] - No. do Contrato                                    ³
								//³ aDadosCTC[n,10] - Valor do Frete informado na viagem / Calculado     ³
								//³ aDadosCTC[n,11] - Valor dos Adiantamentos                            ³
								//³ aDadosCTC[n,12] - Credor dos Adiantamentos                           ³
								//³ aDadosCTC[n,13] - Loja do Credor                                     ³
								//³ aDadosCTC[n,14] - Prefixo do Titulo                                  ³
								//³ aDadosCTC[n,15] - Codigo do Veiculo                                  ³
								//³ aDadosCTC[n,16] - Valor do Pedagio                                   ³
								//³ aDadosCTC[n,17] - Tipo do Titulo                                     ³
								//³ aDadosCTC[n,18] - Codigo do Favorecido                               ³
								//³ aDadosCTC[n,19] - Loja do Favorecido                                 ³
								//³ aDadosCTC[n,20] - Valor do ISS                                       ³
								//³ aDadosCTC[n,21] - Natureza do Titulo                                 ³
								//³ aDadosCTC[n,22] - Gera Titulo do Pedagio ? (1=Sim/2=Nao)             ³
								//³ aDadosCTC[n,23] - Deduz Pedagio do Valor do Frete? (1=Sim/2=Nao)     ³
								//³ aDadosCTC[n,24] - Valor Base para Calculo dos Impostos               ³
								//³ aDadosCTC[n,25] - Controla a Liberacao do Contrato de Carreteiro?    ³
								//³ aDadosCTC[n,26] - Contrato vinculado a Operadora de Frotas?          ³
								//³ aDadosCTC[n,27] - Valor do INSS Retido                               ³
								//³ aDadosCTC[n,28] - Tipo de Uso - 1=Viagem;2=Carga - Frete Embarcador  ³
								//³ aDadosCTC[n,29] - Indentificador de Viagem ou Carga - Frt.Embarcador ³
								//³ aDadosCTC[n,30] - Gera Titulo do Contrato ?(1=Sim/2=Nao)             ³
								//³ aDadosCTC[n,31] - Rota Municipal ?(1=Sim/2=Nao)                      ³
								//³ aDadosCTC[n,32] - Gera Pedido Venda ?(1=Sim/2=Nao)                   ³
								//³ aDadosCTC[n,33] - Array de Impostos pela Repom(IRRF, SEST, INSS)   	 ³
								//³ aDadosCTC[n,34] - Codigo da Operadora de Frete e Pedagio        	 ³
								//³ aDadosCTC[n,35] - Foi executada a liberacao do contrato?      	     ³
								//³ aDadosCTC[n,36] - CIOT (somente por periodo)                           ³
								//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
								If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
									AADD( aDadosCTC, {	cCodForn,cLojForn,SA2->A2_TIPO,SA2->A2_CONTATO,cFilDeb,;
														cCondPag,"","",cContrat,nValFrete,;
														nTotValAdi,"","",cPrefAnt,cCodVei,;
														nValPedag,cTipDeb,cCodFav,cLojFav,nValISS,cNatuCTC,cGerTitPDG,;
														cDedPDG, nBasImp, lLibCTC,;
														.F.,DAS->DAS_INSRET,;
														cTipUso,DFI->DFI_IDENT,cGerTitCont,cRotMun,cGerPc,,cCodOpe,.F.,"" })
								ElseIf cTipUso == "1" //--TMS
									AADD( aDadosCTC, {	cCodForn,cLojForn,SA2->A2_TIPO,SA2->A2_CONTATO,cFilDeb,;
														cCondPag,DTR->DTR_FILORI,DTR->DTR_VIAGEM,cContrat,nValFrete,;
														nTotValAdi,DTR->DTR_CREADI,DTR->DTR_LOJCRE,cPrefAnt,cCodVei,;
														nValPedag,cTipDeb,cCodFav,cLojFav,nValISS,cNatuCTC,cGerTitPDG,;
													  cDedPDG, nBasImp, lLibCTC,;
														lTMSOPdg .And. !Empty(DTR->DTR_CODOPE) .And. nOpcx == 3, DTR->DTR_INSRET,;
													  "","",cGerTitCont,cRotMun,cGerPc,,cCodOpe,.F., Iif(DTR->(FieldPos("DTR_CIOT")>0.And.FieldPos("DTR_TPCIOT") > 0 .And.DTR_TPCIOT == "2"), DTR->DTR_CIOT,"") })

								EndIf

								//-- Ponto de Entrada para trocar o codigo da despesa:
								If lTM250Desp
									cCodDesCTC := ExecBlock('TM250Desp',.F.,.F.,{nOpcx})
									DT7->(DbSetOrder(1))
									If !DT7->(MsSeek(xFilial('DT7') + cCodDesCTC))
										cCodDesCTC  := Padr( GetMV("MV_DESCTC"), Len( DT7->DT7_CODDES ) )
									EndIf
								EndIf

								If lRet
									cDocSDG := ''
									//-- Se nao for contrato de Premio
									If !lCtrPremio
										//-- Grava Mov. de Custo (SDG) do Saldo do Frete
										nItem   := 1
										If nValFrete > 0
											nSalFre := nValFrete - If( lTMSOPdg .And. !Empty(DTR->DTR_CODOPE) .And. nOpcx == 3, 0, nTotValAdi)
											If nSalFre > 0
												cDocSDG := NextNumero("SDG",1,"DG_DOC",.T.)
												If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
													TMA250GrvSDG(cAlias,,, cCodDesCTC, nSalFre, nItem, cCodVei, cDocSDG, cTipUso, DFI->DFI_IDENT )
												ElseIf cTipUso == "1" //--TMS
													TMA250GrvSDG(cAlias,DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, cCodDesCTC, nSalFre, nItem, cCodVei, cDocSDG )
												EndIf
												nItem++
											EndIf
										EndIf

										//-- Grava Mov. de Custo (SDG) do Valor do Pedagio  
										
										If nValPedag > 0 .And.  Empty(cCodOpe) //-- Repom calculado na geracao
											//-- O No. do Documento (SDG) gerado para o valor do Frete e pedagio,
											//-- devera ser o mesmo
											//If Empty(cDocSDG)
											//	cDocSDG := NextNumero("SDG",1,"DG_DOC",.T.)
										    //EndIf
										Endif

										aRotina := AClone(aRotOld)

										//-- Manifesto de Carga
										If cTipUso == '1' //-- Viagem
											DTX->(dbSetOrder(3))
											DTX->(MsSeek(cSeek:=xFilial('DTX')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM))
											Do While !DTX->(Eof()) .And. DTX->DTX_FILIAL+DTX->DTX_FILORI+DTX->DTX_VIAGEM==cSeek
												If Empty(DTX->DTX_NUMCTC)
													RecLock("DTX",.F.)
													DTX->DTX_NUMCTC := cContrat
													DTX->(MsUnLock())
												EndIf
												DTX->(dbSkip())
											EndDo

											//-- Se o Valor do Frete do Complemento de Viagem estiver zerado,
											//-- gravar o valor do frete calculado pela TMSCalFrePag()
											RecLock("DTR", .F.)
											If nGrupVei == 0 .And. Empty(DTR->DTR_VALFRE)
												DTR->DTR_FRECAL := '1'         //-- Frete Calculado
												DTR->DTR_TABFRE := cTabFre     //-- Tabela de Frete a Pagar utilizada para Calculo do Frete
												DTR->DTR_TIPTAB := cTipTab     //-- Tipo da Tabela de Frete
												DTR->DTR_VALFRE := nValFrete   //-- Valor do Frete Calculado
												DTR->DTR_TABCAR := cTabCar     //-- Tabela de Carreteiro
											ElseIf lValRb1 .And. (nGrupVei == 1 .And. Empty(DTR->DTR_VALRB1))
												DTR->DTR_CALRB1 := '1'         //-- Frete Calculado
												DTR->DTR_VALRB1 := nValFrete   //-- Valor do Frete Calculado 1º Reboque
											ElseIf lValRb2 .And. (nGrupVei == 2 .And. Empty(DTR->DTR_VALRB2))
												DTR->DTR_CALRB2 := '1'         //-- Frete Calculado
												DTR->DTR_VALRB2 := nValFrete   //-- Valor do Frete Calculado 2º Reboque
											EndIf
											//-- Grava o N.o do Contrato da Operadora
											If lTMSOPdg .And. nOpcx == 3 .And. DTR->DTR_CODOPE == '01' 
												DTR->DTR_PRCTRA := aDadOperad[3]
												If DTR->(FieldPos("DTR_CIOT")) > 0 .And. Len(aDadOperad) >= 8
													DTR->DTR_CIOT   := aDadOperad[8]
												EndIf	
											EndIf
											DTR->(MsUnLock())
										EndIf
									EndIf

									//-- Gerar Contrato de Carreteiro
									If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
										TMA250GerDTY(cContrat,cCodForn,cLojForn,nValPremio,nValIRRF,nValINSS,nValSEST,;
										cTipCont,nQtdOco,nPesOco,nQtdDoc,nDiaSem,nQtdKm,nValFrete,nTotValAdi,cDocSDG,;
										DFI->DFI_QTDPER,nValPedag,cCodMot,cFilAnt,"",;
										cCodFav,cLojFav,cFilDeb,nValISS,nDiaFimSem,nValRetPIS,nValRetCOF,nValRetCSL,;
										cDedPDG,nBasImp,cCodVei,cTabFre,cTipTab,cTabCar,cGerPC,aDadOperad,,cTipUso,DFI->DFI_IDENT,cCondPag)
									ElseIf cTipUso == "1" //--TMS
										TMA250GerDTY(cContrat,cCodForn,cLojForn,nValPremio,nValIRRF,nValINSS,nValSEST,;
										cTipCont,nQtdOco,nPesOco,nQtdDoc,nDiaSem,nQtdKm,nValFrete,nTotValAdi,cDocSDG,;
										DTQ->DTQ_QTDPER,nValPedag,cCodMot,DTQ->DTQ_FILORI,DTQ->DTQ_VIAGEM,;
										cCodFav,cLojFav,cFilDeb,nValISS,nDiaFimSem,nValRetPIS,nValRetCOF,nValRetCSL,;
										cDedPDG,nBasImp,cCodVei,cTabFre,cTipTab,cTabCar,cGerPC,aDadOperad,nMoeda,,,cCondPag)																				
										
										
										If lExcSched250
											cContr250 := cContrat
											If !Empty(cContr250)
												//--> STR0193 = Contrato:
												//--> STR0194 = Viagem:
												//--> STR0195 = gerado com sucesso
												AADMsgTMS250( STR0193+" "+cValToChar(cContr250)+" ( "+ STR0194 + DTQ->DTQ_VIAGEM + ") " +STR0195, "TMSA250" )
												cContr250 := ""
											EndIf
										EndIf																				
										
									 	If cTMSOPdg == '2' .And. cVsRepom == '2' .And. !Empty(nTotValAdi) .And. !Empty(nValFrete) .And. cCodOpe == '01'
									   		A250PerFre(DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, cCodVei,;
											cCodForn, cLojForn, nValFrete, nTotValAdi, cContrat)    
										Endif  
									EndIf
									
									//-- Se o Credor do Adiantamento NAO for o proprietario do Veiculo
									//--Nao existe esta funcionalidade para o OMS, atraves da Carga
									If !lCtrPremio .And. DTR->DTR_CREADI+DTR->DTR_LOJCRE <> cCodForn+cLojForn .And. DTR->DTR_ADIFRE <> 0
										//-- Sera' gerado na funcao TMA250Qbr(), contas a Pagar com o valor do Adiantamento de frete para o Credor
										//-- Gera Contrato de Carreteiro
										If cTipUso == '1' //-- Viagem	
											If DTR->DTR_CREADI+DTR->DTR_LOJCRE <> cCodForn+cLojForn .And. DTR->DTR_ADIFRE <> 0 //--Viagem
												TMA250GerDTY(cContrat, DTR->DTR_CREADI, DTR->DTR_LOJCRE, 0, 0, 0, 0,;
																	"4", nQtdOco , nPesOco, nQtdDoc, nDiaSem, nQtdKm, 0, DTR->DTR_ADIFRE,'',;
																	0, nValPedag, cCodMot, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM,;
																	cCodFav, cLojFav, cFilAnt, 0, 0, 0, 0, 0, cDedPDG, 0, cCodVei, cTabFre, cTipTab, cTabCar, cGerPC, ,nMoeda,,,cCondPag)
												If lExcSched250
													cContr250 := cContrat
													If !Empty(cContr250)
														//--> STR0193 = Contrato:
														//--> STR0194 = Viagem:
														//--> STR0195 = gerado com sucesso
														AADMsgTMS250( STR0193+" "+cValToChar(cContr250)+" ( "+ STR0194 + DTQ->DTQ_VIAGEM + ") " +STR0195, "TMSA250" )
														cContr250 := ""
													EndIf
												EndIf	
											EndIf
										EndIf
									EndIf
								EndIf
							Else //--Tipo da Frota : 'Propria'
								//-- Gerar Contrato de Carreteiro
								If cTipUso == '1' //-- Viagem
									If DTR->DTR_CREADI+DTR->DTR_LOJCRE <> cCodForn+cLojForn .And. DTR->DTR_ADIFRE <> 0
										cContrat := CriaVar("DTY_NUMCTC")
										If __lSX8
											ConfirmSX8()
										EndIf
										If lGerTit //-- Gera Contas a Pagar
											cCondPag := Posicione('SA2',1,xFilial('SA2')+DTR->DTR_CREADI+DTR->DTR_LOJCRE, 'A2_COND')
											If lTM250COND
												cCondPag := ExecBlock('TM250COND',.F.,.F.)
												If ValType(cCondPag) <> 'C'
													cCondPag:=Space(Len(SA2->A2_COND))
												EndIf
											EndIf
											If Empty(cCondPag)
												AAdd( aMsgErr, { STR0036 + SA2->A2_COD + "/" + SA2->A2_LOJA + ' - ' + AllTrim(SA2->A2_NREDUZ), '03', "MATA020()" } ) //"Cadastrar Condicao de Pagto. no Cadastro de Fornecedor "
												lRet := .F.
												Exit
											Else
												SE4->(DbSetOrder(1))
												If !SE4->(DbSeek(xFilial('SE4')+cCondPag))
													AAdd( aMsgErr, {STR0150, '03', "MATA360()"} ) //--"A condição de pagamento informada no cadastro do fornecedor não está cadastrada para esta filial. Cadastrar a condição de pagamento nesta filial."
													lRet := .F.
													Exit
												EndIf
											EndIf
											cPrefAnt := TMA250GerPrf(cFilAnt)

											//-- Se o Credor do Adiantamento NAO for o proprietario do Veiculo, gerar contas a Pagar
											//-- do Adiantamento para o Credor
											TMSA250Adto(nOpcx,DTR->DTR_FILORI,DTR->DTR_VIAGEM,cPrefAnt,,DTR->DTR_CREADI,DTR->DTR_LOJCRE,;
											cCodForn,cLojForn,cNatuDeb,cCondPag,@nTotAdiNDF,cCodVei,cContrat,,,cCodOpe)
											If lExcSched250
												If cPerg <> "TM250A"
													Pergunte(cPerg, .F.)		//-- Recarrega as perguntas da rotina
												EndIf
											Else
												Pergunte(cPerg, .F.)		//-- Recarrega as perguntas da rotina
											EndIf
										EndIf

										//-- Gera Contrato de Carreteiro
										TMA250GerDTY(cContrat, DTR->DTR_CREADI, DTR->DTR_LOJCRE, 0, nValIRRF, nValINSS, nValSEST,;
										"4", nQtdOco, nPesOco, nQtdDoc, nDiaSem, nQtdKm, 0, DTR->DTR_ADIFRE,'',;
										0, DTR->DTR_VALPDG, cCodMot, DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM,;
										cCodFav, cLojFav, cFilAnt, nValISS, nDiaFimSem, nValRetPIS, nValRetCOF,;
										nValRetCSL, cDedPDG, nBasImp, cCodVei, cTabFre, cTipTab, cTabCar,,,,,, cCondPag)
										
										If lExcSched250
											cContr250 := cContrat
											If !Empty(cContr250)
												//--> STR0193 = Contrato:
												//--> STR0194 = Viagem:
												//--> STR0195 = gerado com sucesso
												AADMsgTMS250( STR0193+" "+cValToChar(cContr250)+" ( "+ STR0194 + DTQ->DTQ_VIAGEM + ") " +STR0195, "TMSA250" )
												cContr250 := ""
											EndIf
										EndIf	
									EndIf
								EndIf
							EndIf

							//-- Executa Ponto de Entrada apos a gravacao do Contrato de Carreteiro
							If lTMA250Grv
								ExecBlock('TMA250Grv',.F.,.F.)
							EndIf

						EndIf
					EndIf
				Next nCnt
				If cTipUso == '1' //-- Verifica outros veiculos na viagem
					(cAliasVei)->(dbSetOrder(1))
					(cAliasVei)->(dbSkip())
				Else
					Exit //--So tem um veiculo no OMS com Frete Embarcador, por isso sai do While
				EndIf
			EndDo
		Else
			If cTipUso == '1' //--Viagem
				AAdd( aMsgErr, { STR0037 + DTQ->DTQ_FILORI + '/' + DTQ->DTQ_VIAGEM , '02', "TMSA240()" } ) //"Nao Existe Complemento de Viagem para a Viagem "
			ElseIf cTipUso == '2' .And. lTabDFI //--OMS com Frete Embarcador
				AAdd( aMsgErr, { STR0147 + DAK->DAK_COD + '/' + DAK->DAK_SEQCAR , '02', "OMSA200()" } ) //"Veiculo da carga nao informado"
			EndIf
			lRet := .F.
		EndIf
	EndIf
	//-- Carrega o Array com as mensagens de Erro
	AaddMsgErr( aMsgErr, aVisErr )

	If cTipUso == "1" //--TMS
		RestArea(aAreaDTQ)
	ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
		RestArea(aAreaDAK)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o custo medio e' calculado On Line               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Type("lOnline") == "L" .And. lOnline

		If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
			SDG->(dbSetOrder(8))
			cSeekSDG  := xFilial('SDG')+DFI->DFI_TIPUSO+DFI->DFI_IDENT
			bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_TIPUSO+DG_IDENT) == cSeekSDG }
		ElseIf cTipUso == "1" //--TMS
			SDG->(dbSetOrder(5))
			cSeekSDG  := xFilial('SDG')+DTQ->DTQ_FILORI+DTQ->DTQ_VIAGEM
			bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_FILORI+DG_VIAGEM) == cSeekSDG }
		EndIf
		SDG->(dbSeek(cSeekSDG))
		While Eval(bWhileSDG)
			If SDG->(FieldPos('DG_DTLANC')) > 0 .And. SDG->DG_STATUS == StrZero(3, Len(SDG->DG_STATUS)) .And. Empty(SDG->DG_DTLANC)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera o lancamento no arquivo de prova           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotal+=DetProva(nHdlPrv,"901","TMSA250",cLoteCTC)
				AAdd(aRecSDGBai, SDG->(Recno()) )
			EndIf
			SDG->(dbSkip())
		EndDo
	EndIf
	(cAliasCTC)->(dbSkip())
	If nOpcX <> 4
		Pergunte("TMA250", .F.)
	EndIf
EndDo

If nOpcx <> 3 .And. cTipUso == "1" //--TMS.
	(cAliasCTC)->(DbCloseArea())
EndIf
//-- Se o Contrato foi gerado por periodo
If (!lCtrPremio .And. !Empty(aDadosCTC)) .Or. (cTipCont =='7' .And. lCtrPremio)// Contrato de Redespacho.
	//-- Se Pessoa Juridica e o contrato estiver configurado para gerar Pedido Compras,
	//-- faz a Quebra no Vetor aDadosCTC (Por Tipo do Fornecedor + Fornecedor) , gerando Pedido de Compra
	lRet := TMSA250Qbr(nOpcx,aDadosCTC,aMsgErr,aVisErr,"J","1",cPerg,cDocSDG,nItem)

	If lRet
		//-- Se Pessoa Juridica e o contrato estiver configurado para gerar Pedido Compras,
		//-- faz a Quebra no Vetor aDadosCTC (Por Tipo do Fornecedor + Fornecedor) , gerando somente UM
		//-- Titulo a Pagar com valor acumulado de todas as viagens feitas no periodo pelo fornecedor
		lRet := TMSA250Qbr(nOpcx,aDadosCTC,aMsgErr,aVisErr,"J","2",cPerg,cDocSDG,nItem)
	EndIf

	If lRet
		//-- Se Pessoa Fisica, faz a Quebra no Vetor aDadosCTC (Por Tipo do Fornecedor + Fornecedor) , gerando
		//-- somente UM titulo a Pagar com valor acumulado de todas as viagens feitas no periodo pelo fornecedor
		lRet := TMSA250Qbr(nOpcx,aDadosCTC,aMsgErr,aVisErr,"F","1",cPerg,cDocSDG,nItem)
	EndIf
	
	If lRet
		//-- Se Pessoa Fisica
		lRet := TMSA250Qbr(nOpcx,aDadosCTC,aMsgErr,aVisErr,"F","2",cPerg,cDocSDG,nItem)
	EndIf
EndIf

If lRet
	aMsgErr  := {}
	cCodForn := ""
	cLojForn := ""
	ASort(aPropriet,,,{|x,y| x[1] + x[2] < y[1] + y[2] })
	For nCnt := 1 To Len(aPropriet)
		If cCodForn + cLojForn <> aPropriet[nCnt,1] + aPropriet[nCnt,2]
			cCodForn := aPropriet[nCnt,1]
			cLojForn := aPropriet[nCnt,2]
			AAdd( aMsgErr, { STR0038 + aPropriet[nCnt,1] + "/" + aPropriet[nCnt,2] + ' - ' + AllTrim(Posicione("SA2",1,xFilial("SA2")+aPropriet[nCnt,1]+aPropriet[nCnt,2],"A2_NREDUZ"))+ ' )' , '01', "" } ) //"Nao foram gerados contratos para o Proprietario: "
		EndIf
	Next nCnt
	AaddMsgErr( aMsgErr, aVisErr )
EndIf

//-- zera o total se ocorrer algum problema
If !lRet .And. Type("lOnline") == "L" .And. lOnline
	nTotal := 0
EndIf

If lTM250FIM
	ExecBlock('TM250FIM',.F.,.F.)
EndIf

End Transaction

If lTM250CMP .And. !Empty(aDadosCTC)
	ExecBlock('TM250CMP',.F.,.F.,{aDadosCTC})
EndIf 
If nOpcx == 3 .And. !lCtrPremio .And.  !Empty( aVisErr )
	TmsMsgErr( aVisErr )
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250GrvSDG³ Autor ³ Patricia A. Salomao ³ Data ³28.06.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Custo da Viagem                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Alias do Arquivo                                   ³±±
±±³          ³ ExpC2 - Filial Origem                                      ³±±
±±³          ³ ExpC3 - Viagem                                             ³±±
±±³          ³ ExpC4 - Codigo Despesa                                     ³±±
±±³          ³ ExpN1 - Valor                                              ³±±
±±³          ³ ExpN2 - Item                                               ³±±
±±³          ³ ExpC5 - Codigo do Veiculo                                  ³±±
±±³          ³ ExpC6 - No. do Documento                                   ³±±
±±³          ³ ExpC7 - Tipo Uso                                           ³±±
±±³          ³ ExpC8 - Ide Vge/Carga                                      ³±±
±±³          ³ ExpC9 - cIdCTMS                                            ³±±
±±³          ³ ExpD1 - Historico                                          ³±±
±±³          ³ ExpC10- Data Emissao                                       ³±±
±±³          ³ ExpC11- Numero Interno Movimento Caixinha (EU_NUM)         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ No. do Documento                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMA250GrvSDG(cAlias, cFilOri, cViagem, cCodDes, nValor, nItem, cCodVei, cDoc, cTipUso,;
					  cIdent, cIdCTMS, cHistor, dDatEmis, cIntMov, lMovVal, cBanco, cAgencia, cNumCon,lCusto )

Local aCotacao   := {1,RecMoeda(Date(),2),RecMoeda(Date(),3),RecMoeda(Date(),4),RecMoeda(Date(),5)}
Local cNumSeq    := ""
Local lTabDFI    := AliasIndic("DFI")
Local lLibCTC    := DTY->(FieldPos('DTY_STATUS')) > 0 .And. SuperGetMV( 'MV_LIBCTC',, .F. )

Default cFilOri  := ""
Default cViagem  := ""
Default cCodDes  := ""
Default cTipUso  := IIf(lTabDFI .AND. nModulo==39,"2","1")
Default cIdent   := ""
Default nValor   := 0
Default nItem    := 1
Default cCodVei  := CriaVar( "DG_CODVEI", .F. )
Default cDoc     := NextNumero("SDG",1,"DG_DOC",.T.)
Default cIdCTMS	 := ''
Default cHistor	 := ''
Default dDatEmis := dDataBase
Default cIntMov  := ''
Default lMovVal	 := .F. 
Default cBanco	 := ''
Default cAgencia := ''
Default cNumCon	 := ''
Default lCusto	 := .F.

DT7->(dbSetOrder(1))
DT7->(MsSeek(xFilial('DT7')+cCodDes))

RecLock("SDG",.T.)          
cNumSeq          := ProxNum()                               
SDG->DG_FILIAL   := xFilial("SDG")
SDG->DG_DOC      := cDoc        
SDG->DG_EMISSAO  := dDatEmis
SDG->DG_NUMSEQ   := cNumSeq
If cTipUso == "1" //--TMS
	SDG->DG_FILORI := cFilOri
	SDG->DG_VIAGEM := cViagem
ElseIf cTipUso == "2" .And. !Empty(cTipUso) //--OMS com Frete Embarcador
	SDG->DG_TIPUSO := cTipUso
	SDG->DG_IDENT  := cIdent
EndIf
SDG->DG_CODVEI  := cCodVei
SDG->DG_CODDES  := cCodDes
SDG->DG_TOTAL   := nValor
SDG->DG_ITEM    := StrZero( nItem, Len( SDG->DG_ITEM ) )
SDG->DG_TOTAL   := nValor
SDG->DG_CUSTO1  := nValor
SDG->DG_CUSTO2  := If(aCotacao[2]>0,nValor/aCotacao[2],0)
SDG->DG_CUSTO3  := If(aCotacao[3]>0,nValor/aCotacao[3],0)
SDG->DG_CUSTO4  := If(aCotacao[4]>0,nValor/aCotacao[4],0)
SDG->DG_CUSTO5  := If(aCotacao[5]>0,nValor/aCotacao[5],0)
SDG->DG_ORIGEM  := cAlias
SDG->DG_HISTOR  := cHistor
SDG->DG_DATBAI  := dDatEmis
SDG->DG_MOTBAI  := StrZero(1,Len(SDG->DG_MOTBAI)) //-- Normal
SDG->DG_VALCOB  := nValor
SDG->DG_DATVENC := dDatEmis
If lLibCTC .And. !lMovVal .And. !lCusto
	SDG->DG_STATUS  := StrZero(1,Len(SDG->DG_STATUS)) //-- Aberto
Else
	SDG->DG_STATUS  := StrZero(3,Len(SDG->DG_STATUS)) //-- Baixa Total 
		//-- preencher dados do banco na baixa automatica 
	SDG->DG_BANCO   := cBanco
	SDG->DG_AGENCIA := cAgencia
	SDG->DG_NUMCON  := cNumCon
EndIf
SDG->DG_SEQORI  := cNumSeq
SDG->DG_CLVL    := DT7->DT7_CLVL
SDG->DG_ITEMCTA := DT7->DT7_ITEMCT
SDG->DG_CONTA   := DT7->DT7_CONTA
SDG->DG_CC      := DT7->DT7_CC
If SDG->(FieldPos('DG_IDCTMS')) > 0
	SDG->DG_IDCTMS  := cIdCTMS
EndIf	                             
If SDG->(FieldPos('DG_INTMOV')) > 0  
	SDG->DG_INTMOV  := cIntMov
EndIf	
MsUnLock()

Return cDoc

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250BaiTit³ Autor ³ Patricia A. Salomao ³ Data ³07.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Baixa Automatica do Titulo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Prefixo do Titulo                                   ³±±
±±³          ³ExpC2 - Parcela do Titulo                                   ³±±
±±³          ³ExpC3 - Tipo do Titulo                                      ³±±
±±³          ³ExpC4 - No. do Titulo                                       ³±±
±±³          ³ExpC5 - Proprietario do Veiculo (Fornecedor)                ³±±
±±³          ³ExpC6 - Loja do Proprietario do Veiculo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Static Function TMA250BaiTit(cPrefixo,cParcela,cTipo,cNum,cCodForn,cLojForn,lExibeLanc,lOnline)

Local   aBaixa		:= {}
Local   lRet        := .T.
Private lMsHelpAuto := .T.
Private lMsErroAuto := .F.

DbSelectArea("SE2")

AADD(aBaixa,{"E2_PREFIXO" , cPrefixo	,Nil})
AADD(aBaixa,{"E2_NUM"     , cNum		,Nil})
AADD(aBaixa,{"E2_PARCELA" , cParcela	,Nil})
AADD(aBaixa,{"E2_TIPO"    , cTipo		,Nil})
AADD(aBaixa,{"E2_FORNECE" , cCodForn	,Nil})
AADD(aBaixa,{"E2_LOJA"    , cLojForn	,Nil})
AADD(aBaixa,{"AUTMOTBX"   , STR0039		,Nil})	//"DACAO"
AADD(aBaixa,{"AUTHIST"    , STR0040		,Nil})	//"Baixa Automatica"
AADD(aBaixa,{"AUTDESCONT" , 0			,Nil})
AADD(aBaixa,{"AUTMULTA"   , 0			,Nil})
AADD(aBaixa,{"AUTJUROS"   , 0			,Nil})
AADD(aBaixa,{"AUTVLRPG"   , 0			,Nil})
AADD(aBaixa,{"AUTVLRME"   , 0			,Nil})

MSExecAuto({| a,b,c,d,e,f | FINA080(a,b,c,d,e,f)} ,aBaixa,3,,,lExibeLanc,lOnline)//3 para baixar ou 5 para cancelar a baixa.

//-- Se houve problemas apresenta o motivo do erro.
If lMsErroAuto
	MostraErro()
	lRet := .F.
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250GerPrf³ Autor ³ Patricia A. Salomao ³ Data ³07.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Prefixo do Titulo de acordo com a filial.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Filial                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Prefixo do Titulo                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function TMA250GerPrf(cFil)

Local cPrefix := ""
Local cRet    := ""
Local cFilAux := cFilAnt        
Local cTXTLG250 := ""        

If !Empty(cFil)
	cFilAnt := cFil	
EndIf

//--Quando o conteudo do parametro esta preenchido retorna como macro o conteudo do parametro
cPrefix := SuperGetMv("MV_CTCPREF",.F.,'')
If !Empty(cPrefix)
	If (!(Padr(cPRefix,1) $ "'" .Or. Padl(cPRefix,Len(cPRefix)) $ "'")  .And.  !(Padr(cPRefix,1) $ '"'  .Or. Padl(cPRefix,Len(cPRefix)) $ '"'))
		cRet := cPRefix
	Else	
		cRet := &cPrefix
	EndIf	
Else
	//--Quando nao existe o parametro e necessario o tratamento pois o cliente pode estar com o DTY e o SE2 Compartilhado,
	//--senao a rotina nao encontraria o titulo no momento do pagamento do saldo em outras filiais
	//--cFil e a Filial de Debito do Titulo que e passada por parametro
	cRet := 'C' + cFilAnt
EndIf

If ValType(cRet) == 'C' .And. (Len(cRet) > TamSX3("E2_PREFIXO")[1])
	If !lExcSched250
		Final(STR0183,STR0184) //--"O tamanho do prefixo nao pode exceder o tamanho do campo:"//-- Prefixo na tabela SE2.
	Else
		cTXTLG250 := STR0183 + CHR (13) + CHR(10)
		cTXTLG250 += STR0184  
		AADMsgTMS250(cTXTLG250,"TMSA250")
	EndIf
ElseIf ValType(cRet) <> 'C'
	If !lExcSched250
		Final(STR0185) //--O parametro MV_CTCPREF nao pode ter o conteudo numerico.
	Else
		cTXTLG250 := STR0185
		AADMsgTMS250(cTXTLG250,"TMSA250")
	EndIf
EndIf

cFilAnt := cFilAux

Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250DelTit³ Autor ³ Patricia A. Salomao ³ Data ³07.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Deleta os Titulos a Pagar                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMA250DelTit()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Prefixo do Titulo                                   ³±±
±±³          ³ExpC2 - Numero do  Titulo                                   ³±±
±±³          ³ExpC3 - Filial de Debito                                    ³±±
±±³          ³ExpC4 - Codigo do Proprietario do Veiculo  (Fornecedor)     ³±±
±±³          ³ExpC5 - Loja do Proprietario                                ³±±
±±³          ³ExpC6 - Codigo do Favorecido                                ³±±
±±³          ³ExpC7 - Loja do Favorecido                                  ³±±
±±³          ³ExpC8 - Parcela do Titulo                                   ³±±
±±³          ³ExpN9 - Rotina de Origem 0=Default;1=Contrato de Carreteiro ³±±
±±³          ³	     - 2=Liberacao de Contrato Carreteiro                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA240 / TMSA250                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function TMA250DelTit(cPrefixo, cContrat, cFilDeb, cCodForn, cLojForn, cCodFav, cLojFav, cParcela, nAcao)

Local aArea      := GetArea()
Local aAreaTit   := SE2->(GetArea())
Local lRet       := .T.
Local cChave     := ""
Local cMunic     := GetMV("MV_MUNIC",,"")    // Codigo para Recolher o ISS
Local cUniao     := GetMV("MV_UNIAO",,"")    // Codigo para pagamento do Imposto de Renda
Local cForINSS   := GetMV("MV_FORINSS",,"")  // Fornecedor padrao para Titulos de INSS
Local cForSEST   := GetMV("MV_FORSEST",,"")  // Fornecedor padrao para Titulos de SEST
Local aDados     := {}
Local bWhile     := {|| .T. }
Local aAreaSE2   := SE2->(GetArea())
Local lExibeLanc := .F.
Local lOnline    := .F.
Local cTituloPA  := Padr("PA",Len( SE2->E2_TIPO ) ) //--Titulo do Tipo "PA"
Local lCond      := .T.
Local lTabDFI    := AliasIndic("DFI")
Local cTipUso    := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Local lMsBlQl    := .F. //-- Verifica se o titulo está bloqueado
Local cTipPdg    := Padr( "PDG", Len( SE2->E2_TIPO ) )
Local lTitElimin := .F.	// Verifica se o título já foi eliminado

Default cPrefixo := ""
Default cContrat := ""
Default cFilDeb  := ""
Default cCodForn := ""
Default cLojForn := ""
Default cCodFav  := ""
Default cLojFav  := ""
Default cParcela := ""
Default nAcao    := 0

Private lMsErroAuto := .F.

If !Empty(cFilDeb)
	cChave := If(!Empty(FwFilial("SE2")), cFilDeb, xFilial("SE2"))+cPrefixo+Padr(cContrat,Len(SE2->E2_NUM))+cParcela
Else
	cChave := xFilial('SE2')+cPrefixo+Padr(cContrat,Len(SE2->E2_NUM))+cParcela
EndIf

If Empty(cParcela)
	bWhile   := {|| SE2->(!Eof()) .And. SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM==cChave}
Else 
	bWhile   := {|| SE2->(!Eof()) .And. SE2->E2_FILIAL+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA==cChave}
EndIf

Pergunte("TM250D",.F.)
lExibeLanc := Iif(mv_par01 == 2,.F.,.T.)
lOnline    := Iif(mv_par03 == 2,.F.,.T.)

Pergunte("FIN080",.F.)

SE2->( dbSetOrder(1) )
If SE2->( DbSeek(cChave) )
	While Eval(bWhile)
		//-- Tem que posicionar no Titulo Principal (Gerador), pois ao deleta-lo, automaticamente
		//-- serao deletados todos os Titulos de impostos
		//--Se nAcao == 1, chamada pelo Contrato de Carreteiro, nao pode ser excluido o titulo do tipo 'PA', se existir
		//--Se nAcao == 2, chamada pela Liberacao do Contrato de Carreteiro não pode ser excluido o titulo do PDG, se existir.
		If	AllTrim(SE2->E2_FORNECE)$cUniao   .Or. AllTrim(SE2->E2_FORNECE)$cMunic   .Or. ;
			AllTrim(SE2->E2_FORNECE)$cForINSS .Or. AllTrim(SE2->E2_FORNECE)$cForSEST .Or. ;
			(nAcao == 1 .And. AllTrim(SE2->E2_TIPO) == AllTrim(cTituloPA)) .Or. (nAcao == 2 .And. AllTrim(SE2->E2_TIPO) == CTipPdg)
			
			aAreaTit   := SE2->(GetArea())
			SE2->(dbSkip())
			
			// Se o próximo continuar atendendo a condição da chave, retorna para o while
			// Se a condição deixar de atender, continua com a eliminação
			If Eval(bWhile) .OR. lTitElimin
				Loop
			Else
				RestArea(aAreaTit)
			EndIf
		EndIf
		aAreaSE2 := SE2->(GetArea())
		If cTipUso == "1" //--Viagem
			lCond :=	SE2->E2_FORNECE+SE2->E2_LOJA == cCodForn+cLojForn .Or. ;
						SE2->E2_FORNECE+SE2->E2_LOJA == cCodFav+cLojFav   .Or. ;
						SE2->E2_FORNECE+SE2->E2_LOJA == DTR->DTR_CREADI+DTR->DTR_LOJCRE
		ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
			lCond :=	SE2->E2_FORNECE+SE2->E2_LOJA == cCodForn+cLojForn .Or. ;
						SE2->E2_FORNECE+SE2->E2_LOJA == cCodFav+cLojFav
		EndIf

		If lCond
			lF050Auto := .T.
			//-- Cancela a Baixa
			If !Empty(SE2->E2_BAIXA)
				lF080Auto := .T.
				aDados := {}
				AADD(aDados,{"E2_FILIAL" ,  SE2->E2_FILIAL 	,Nil})
				AADD(aDados,{"E2_PREFIXO" , SE2->E2_PREFIXO	,Nil})
				AADD(aDados,{"E2_NUM"     , SE2->E2_NUM   	,Nil})
				AADD(aDados,{"E2_PARCELA" , SE2->E2_PARCELA	,Nil})
				AADD(aDados,{"E2_TIPO"    , SE2->E2_TIPO   	,Nil})
				AADD(aDados,{"E2_FORNECE" , SE2->E2_FORNECE	,Nil})
				AADD(aDados,{"E2_LOJA"    , SE2->E2_LOJA   	,Nil})

				lTitElimin := .T.
				MSExecAuto({| a,b,c,d,e,f | FINA080(a,b,c,d,e,f)} ,aDados,5,,,lExibeLanc,lOnline)//3 para baixar ou 5 para cancelar a baixa.
				If lMsErroAuto
					MostraErro()
					lRet := .F.
				Else
					lTitElimin := .T.
				EndIf
			EndIf
			If lRet
				//-- Apagar titulo
				aDados := {}
				AADD(aDados,{"E2_FILIAL" ,  SE2->E2_FILIAL 	,Nil})
				AADD(aDados,{"E2_PREFIXO" , SE2->E2_PREFIXO	,Nil})
				AADD(aDados,{"E2_NUM"     , SE2->E2_NUM    	,Nil})
				AADD(aDados,{"E2_PARCELA" , SE2->E2_PARCELA	,Nil})
				AADD(aDados,{"E2_TIPO"    , SE2->E2_TIPO   	,Nil})
				AADD(aDados,{"E2_FORNECE" , SE2->E2_FORNECE	,Nil})
				AADD(aDados,{"E2_LOJA"    , SE2->E2_LOJA   	,Nil})
				If SE2->(FieldPos('E2_CODOPE')) > 0
					lMsBlQl := (SE2->E2_CODOPE <> '02')
				EndIf
				MsExecAuto({| a,b,c,d,e,f,g,h,i,j| FINA050(a,b,c,d,e,f,g,h,i,j) },aDados,,5,,, lExibeLanc, lOnline,,,lMsBlQl) //Na exclusao nao mostra a tela de Lancamentos
				If lMsErroAuto
					MostraErro()
					lRet := .F.
				Else
					lTitElimin := .T.
				EndIf
			EndIf
		EndIf
		RestArea(aAreaSE2)
		If !lRet
			Exit
		EndIf
		SE2->(dbSkip())
	EndDo
EndIf

Pergunte("TM250D",.F.)

RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250FilDeb³ Autor ³ Patricia A. Salomao ³ Data ³30.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica a Filial de Debito                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codigo do Fornecedor                                ³±±
±±³          ³ExpC2 - Loja do Fornecedor                                  ³±±
±±³          ³ExpC3 - Codigo do Favorecido (@)                            ³±±
±±³          ³ExpC4 - Loja do Favorecido (@)                              ³±±
±±³          ³ExpL1 - Verifica Rota                                       ³±±
±±³          ³ExpC5 - Filial de Origem                                    ³±±
±±³          ³ExpC6 - Viagem                                              ³±±
±±³          ³ExpL2 - Verifica se utilizara a Filial de Destino           ³±±
±±³          ³ExpC7 - Codigo do Veiculo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Filial de Debito                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function TMSA250FilDeb(cCodForn,cLojForn,cCodFav,cLojFav,lVerRota,cFilOri,cViagem,lFilDest,cCodVei)

Local aRet       := {}        
Local lTabDFI    := AliasIndic("DFI")
Local aCodFav   


Default cCodForn := ""
Default cLojForn := ""
Default cCodFav  := ""
Default cLojFav  := ""
Default lVerRota := .T.
Default cFilOri  := IIf(!lTabDFI .Or. nModulo==43,DTQ->DTQ_FILORI,"")
Default cViagem  := IIf(!lTabDFI .Or. nModulo==43,DTQ->DTQ_VIAGEM,"")
Default lFilDest := .F.
Default cCodVei	 := ""

aCodFav := T250BscFav(cCodVei,cCodForn,cLojForn)	// retorna o codigo do Favorecido 
If !Empty(aCodFav)
	cCodFav := aCodFav[1][1]
	cLojFav := aCodFav[1][2]
	cFilDeb := aCodFav[1][3]
EndIf	
If Empty(cFilDeb)    
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna as Filiais / Regioes de Descarga da Rota                      ³
	//³ Elementos contidos por dimensao:                                      ³
	//³ 1. Regiao Origem da Rota                                              ³
	//³ 2. Regioes de Descarga da Rota                                        ³
	//³ 3. Filiais de Descarga da Rota                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				       
	//No Frete Embarcador nao deixo fazer esta checagem para o OMS
	If lVerRota
		DTQ->(DbSetOrder(2))
		If DTQ->(DbSeek(xFilial("DTQ")+cFilOri+cViagem))
			aRet := TMSRegDca(DTQ->DTQ_ROTA)
			cFilDeb := If(Len(aRet)>0,aRet[Len(aRet)][3],"") //O motorista recebera o debito restante na ultima filial de descarga 
		EndIf          
		
		//-- Chegada eventual de uma viagem de Entrega e o contrato é emitido na filial destino, configurando o parametro mv_par08 - Filial de Origem
		If DTQ->DTQ_SERTMS <> StrZero(2,Len(DTQ->DTQ_SERTMS)) .And. lFilDest
			cFilDeb := DTQ->DTQ_FILDES
		EndIf
		
	EndIf
	If Empty(cFilDeb)
		cFilDeb := cFilAnt
	EndIf
EndIf		 														                                                     

If ExistBlock('TM250DEB')
	ExecBlock('TM250DEB',.F.,.F.)
EndIf
                         
Return cFilDeb

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250VerBai³ Autor ³ Patricia A. Salomao ³ Data ³30.08.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se houve Baixa dos Titulos                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Prefixo do Titulo                                   ³±±
±±³          ³ExpC2 - Numero do  Titulo                                   ³±±
±±³          ³ExpC3 - Codigo do Fornecedor                                ³±±
±±³          ³ExpC4 - Loja do Fornecedor                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function TMSA250VerBai(cPrefixo, cContrat, cCodForn, cLojForn, cTipUso)

Local aArea      := GetArea()
Local lRet       := .T.
Local cChave     := ""       
Local cTipAdtoPA := Padr( "PA", Len( SE2->E2_TIPO ) )  // Titulo de Adiantamento do Tipo "PA"  
Local cTipPdg	 := Padr( "PDG", Len( SE2->E2_TIPO ) )
Local cTipNfc	 := Padr( "NCF", Len( SE2->E2_TIPO ) )
Local lRepom	 := SuperGetMV('MV_VSREPOM',,'1') == '2' .And. SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local lTabDFI    := AliasIndic("DFI")

Default cPrefixo := ""
Default cContrat := ""                 
Default cCodForn := ""
Default cLojForn := ""
Default cTipUso  := IIf(!lTabDFI .Or. nModulo==43,"1","2")

//-- Verifica a Filial de Debito
If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
	cFilDeb := TMSA250FilDeb(DTY->DTY_CODFOR, DTY->DTY_LOJFOR, DTY->DTY_CODFAV, DTY->DTY_LOJFAV,, /*DTY->DTY_FILORI*/, /*DTY->DTY_VIAGEM*/, /*F*/,DTY->DTY_CODVEI )
ElseIf cTipUso == "1" //--TMS
	cFilDeb := TMSA250FilDeb(DTY->DTY_CODFOR, DTY->DTY_LOJFOR, DTY->DTY_CODFAV, DTY->DTY_LOJFAV,, DTY->DTY_FILORI, DTY->DTY_VIAGEM, .F.,DTY->DTY_CODVEI)
EndIf
If cFilDeb <> cFilAnt					
	cPrefDeb := TMA250GerPrf(cFilDeb)
Else
	cPrefDeb := TMA250GerPrf(cFilAnt)
EndIf

cChave := xFilial('SE2')+cCodForn+cLojForn+cPrefixo+cContrat

dbSelectArea('SE2')
dbSetOrder(6)
If MsSeek(xFilial('SE2')+cCodForn+cLojForn+cPrefixo+cContrat)
	Do While !Eof() .And. SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM==cChave  
		If ( (SE2->(FieldPos('E2_CODOPE')) > 0 .And. !Empty(SE2->E2_CODOPE)) .Or. lRepom) .And. (SE2->E2_TIPO == cTipPdg .Or. SE2->E2_TIPO == cTipNfc)
	    	lRet := .T.
	    ElseIf !Empty(SE2->E2_BAIXA) .And. SE2->E2_TIPO <> cTipAdtoPA
			SE5->(dbSetOrder(7))
			If SE5->(MsSeek(xFilial('SE5')+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) )) .And. ;
				SE5->E5_MOTBX <> ('DAC') .And. SE5->E5_MOTBX <> ('CMP')
				lRet := .F.
			EndIf	
		EndIf	
		If !lRet
		   Exit
		Endif
		SE2->(dbSkip())         
	EndDo
EndIf   

//-- Verifica se o Titulo da Filial de Debito foi Baixada 
//-- Se estiver baixado e o titulo de Operadora de Frete devera ser estornada a baixa
If lRet         
	cChave :=  If(!Empty(FwFilial("SE2")), cFilDeb, xFilial("SE2"))+cCodForn+cLojForn+cPrefDeb+cContrat
	//-- Deletar Contas a Pagar da Filial de Debito											                                                     			  				
	If cFilDeb <> cFilAnt .And. MsSeek(cChave)
		Do While !Eof() .And. SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM==cChave
			If !Empty(SE2->E2_BAIXA) .And. SE2->E2_TIPO <> Padr( "PA", Len( SE2->E2_TIPO ) )
				SE5->(dbSetOrder(7))
				If SE5->(MsSeek(xFilial('SE5')+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) )) .And.;
					SE5->E5_MOTBX <> ('DAC') .And. SE5->E5_MOTBX <> ('CMP')
					If (SE2->(FieldPos('E2_CODOPE')) <= 0 .Or. Empty(SE2->E2_CODOPE))					
						lRet := .F.
					EndIf
				EndIf
			EndIf
			If !lRet
				Exit
			EndIf
			SE2->(dbSkip())
		EndDo
	EndIf
EndIf

RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250AtuFil³ Autor ³ Patricia A. Salomao ³ Data ³08.07.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza o Campo E2_FILIAL com o conteudo da Fil. de Debito ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Codigo do Fornecedor                                ³±±
±±³          ³ExpC2 - Loja do Fornecedor                                  ³±±
±±³          ³ExpC3 - Prefixo do Titulo                                   ³±± 
±±³          ³ExpC4 - No. do Titulo                                       ³±± 
±±³          ³ExpC5 - Filial de Debito                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Static Function TMA250AtuFil(cCodForn,cLojForn,cPrefixo,cContrat,cFilDeb)                                

Local aAreaSE2 := SE2->(GetArea())

If !Empty(FwFilial("SE2")) //-- Se nao for compartilhado
	aAreaSE2 := SE2->(GetArea())
	SE2->(dbSetOrder(6))
	SE2->(MsSeek(xFilial('SE2')+cCodForn+cLojForn+cPrefixo+cContrat))
	Do While SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == xFilial('SE2')+cCodForn+cLojForn+cPrefixo+cContrat
		If SE2->E2_FILDEB == cFilDeb 
			RecLock('SE2', .F.)
			SE2->E2_FILIAL := cFilDeb
			SE2->(MsUnLock())
		EndIf         															
		SE2->(dbSkip())
	EndDo
	RestArea(aAreaSE2)
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250Param ³ Autor ³ Patricia A. Salomao ³ Data ³04.03.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica o preenchimento de alguns parametros necessarios pa³±±
±±³          ³ra gerar o contrato de carreteiro                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 - .T. - a funcao esta sendo chamada pelo prog. TMSA740³±± 
±±³          ³        .F. - a funcao esta sendo chamada pelo prog. TMSA250³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250/TMSA740                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function TMA250Param(lCtrPremio)

Local ny
Local aEmptyCpo    := {}              
Local aCpSED	   := {}
Local aMsgJob      := {}
Local cTXTLG250    := ""

//--> Preenche array 'aMsgJob' com as mensagens que estarão no log de processamento.
TMSMSGPARAN(@aMsgJob)

Default lCtrPremio := .F.
    
If Empty(cNatuPDG)
    AADD(aEmptyCpo,"MV_NATPDG")
EndIf                          
If Empty(cNatuDEB)
    AADD(aEmptyCpo,"MV_NATDEB")
EndIf        
If Empty(cTipPDG)         
    AADD(aEmptyCpo,"MV_TPTPDG")
EndIf           
If lCtrPremio .And. Empty(cTipPRE)
    AADD(aEmptyCpo,"MV_TPTPRE")
EndIf        
If Empty(cUniao)
    AADD(aEmptyCpo,"MV_UNIAO")        
EndIf
If Empty(cCodDesCTC)                            
    AADD(aEmptyCpo,"MV_DESCTC")        
EndIf
If Empty(cCodDesPDG)
    AADD(aEmptyCpo,"MV_DESPDG")        
EndIf
If lCtrPremio .And.Empty(cCodDesPRE)
    AADD(aEmptyCpo,"MV_DESPRE")        
EndIf

For nY:=1 To Len(aEmptyCpo)
	If !lExcSched250
   		Help("",1,"TMSA25003",,aEmptyCpo[nY],5,5) // Este Parametro esta vazio ... E Obrigatorio preenche-lo para geracao do Contrato de Carreteiro
   	Else
   	   	cTXTLG250 := "O parametro "+aEmptyCpo[nY]+ aMsgJob[1]
   	   	AADMsgTMS250(cTXTLG250,"TMA250Param")
   	EndIf
Next

If Len(aEmptyCpo) > 0
	Return .F.
EndIf        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida o Conteudo de alguns Parametros                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !SED->(MsSeek(xFilial('SED')+cNatuPDG) )
	If !lExcSched250
		Help(" ",1,"TMSA25004",,"MV_NATPDG" + " : " + cNatuPDG,04,01) // Conteudo do parametro invalido MV_NATPDG 	
	Else
		cTXTLG250 := aMsgJob[2] + cNatuPDG
		AADMsgTMS250(cTXTLG250,"TMA250Param" )
	EndIf
	Return .F.	
EndIf         
If !SED->(MsSeek(xFilial('SED')+cNatuDeb) )
	If !lExcSched250
		Help(" ",1,"TMSA25004",,"MV_NATDEB" + " : " + cNatuDeb,04,01) // Conteudo do parametro invalido MV_NATDEB 	
	Else
		cTXTLG250 := aMsgJob[3] + cNatuDeb
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
	Return .F.	
Else                                                                                  
	//--A Natureza de Debito nao deve calcular impostos para nao gerar duplicidade nos titulos.
	AAdd(aCpSED,"ED_CALCIRF")
	AAdd(aCpSED,"ED_CALCISS")	
	AAdd(aCpSED,"ED_CALCINS")
	AAdd(aCpSED,"ED_CALCCSL")
	AAdd(aCpSED,"ED_CALCCOF")
	AAdd(aCpSED,"ED_CALCPIS")
	AAdd(aCpSED,"ED_CALCSES")	
	AAdd(aCpSED,"ED_IRRFCAR")
	AAdd(aCpSED,"ED_INSSCAR")
	
	For ny:=1 To Len(aCpSED)
	    If SED->(FieldGet(FieldPos(aCpSED[ny]))) == "S"
        	If !lExcSched250
        		Help(" ",1,"TMSA25027",,"MV_NATDEB" + " : " + cNatuDeb,05,01) // Conteudo do parametro invalido MV_NATDEB, a Natureza de Debito não deve calcular impostos para não gerar titulos indevidos. 
			Else
				cTXTLG250 := aMsgJob[4] + cNatuDeb
				AADMsgTMS250(cTXTLG250,"TMA250Param")
			EndIf
			Return .F.	
		EndIf
	Next	                       
EndIf
SX5->(dbSetOrder(1))
If !SX5->(MsSeek(xFilial('SX5')+"05"+cTipCTC))
	If !lExcSched250
		Help(" ",1,"TMSA25009",,STR0079 + " :" + cTipCTC,05,00) // 'Nao encontrou na Tabela "05", o tipo do Titulo que sera utilizado para esta Filial. Tipo do Titulo a ser cadastrado:' 
	Else
		cTXTLG250 := aMsgJob[5] + cTipCTC
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
	Return .F.	
EndIf
If !SX5->(MsSeek(xFilial('SX5')+"05"+cTipPDG))
	If !lExcSched250
		Help(" ",1,"TMSA25005",,"MV_TPTPDG" + " : " + cTipPDG,04,01) // Conteudo do parametro invalido MV_TPTPDG 	
	Else
		cTXTLG250 := aMsgJob[6] + cTipPDG
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
	Return .F.	
EndIf
If lCtrPremio .And. !SX5->(MsSeek(xFilial('SX5')+"05"+cTipPRE))
	If !lExcSched250
		Help(" ",1,"TMSA25005",,"MV_TPTPRE" + " : " + cTipPRE,04,01) // Conteudo do parametro invalido MV_TPTPRE 	
	Else
		cTXTLG250 := aMsgJob[7] + cTipPRE
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
	Return .F.	
EndIf
DT7->(dbSetOrder(1))
If !DT7->(MsSeek(xFilial('DT7')+cCodDesCTC))
	If !lExcSched250
		Help(" ",1,"TMSA25006",,"MV_DESCTC" + " : " + cCodDesCTC,04,01) // Conteudo do parametro invalido MV_DESCTC 	
	Else
		cTXTLG250 := aMsgJob[8] + cCodDesCTC
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
	Return .F.	
EndIf
If !DT7->(MsSeek(xFilial('DT7')+cCodDesPDG))
	If !lExcSched250
		Help(" ",1,"TMSA25006",,"MV_DESPDG" + " : " + cCodDesPDG,04,01) // Conteudo do parametro invalido MV_DESPDG 	
	Else
		cTXTLG250 := aMsgJob[9] + cCodDesPDG
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
	Return .F.	
EndIf
If lCtrPremio .And. !DT7->(MsSeek(xFilial('DT7')+cCodDesPRE))
	If !lExcSched250
		Help(" ",1,"TMSA25006",,"MV_DESPRE" + " : " + cCodDesPRE,04,01) // Conteudo do parametro invalido MV_DESPRE 	
	Else
		cTXTLG250 := aMsgJob[10] + cCodDesPRE
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
	Return .F.	
EndIf

If cTipCTC == cTipPDG
	If !lExcSched250
		Help("",1,"TMSA25008")   //O Tipo de Contrato de Carreteiro e o Tipo de Contrato de Pedagio estao iguais ...
	Else
		cTXTLG250 := aMsgJob[11]
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
	Return .F.
EndIf                

If cTipPre == cTipCTC 
	If !lExcSched250
		Help("",1,"TMSA25007")   // O Tipo de Contrato de Premio de Carreteiro esta' igual ao Tipo de Contrato de Carreteiro ...
	Else
		cTXTLG250 := aMsgJob[12]
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
	Return .F.
EndIf                

If Len(SE2->E2_PARCELA) == 1
	If !lExcSched250
		Help("",1,"TMSA25011") //Favor alterar no configurador, o tamanho do campo E2_PARCELA para 2
	Else
		cTXTLG250 := aMsgJob[13]
		AADMsgTMS250(cTXTLG250,"TMA250Param")
	EndIf
   Return .F.
EndIf
          
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Vis  ³ Autor ³ Patricia A. Salomao ³ Data ³10.07.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Visualiza Contrato de Carreteiro                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Alias                                               ³±±
±±³          ³ExpC1 - Recno                                               ³±±
±±³          ³ExpC1 - Opcao Selecionada (Visualizacao/Complemento)        ³±±
±±³          ³ExpA1 - Campos da Enchoice que poderao ser alterados        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Opcao selecionada                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function TMSA250Vis(cAlias, nRec, nOpc, aAltEnc)

Local oDlg, oFolder
Local cLbx, cDscComp, cSeek
Local aSize, aInfo, aPosObj
Local aObjects  := {}
Local aButtons  := {}
Local aButTmp   := {}
Local aPages    := {'HEADER'}
Local aTitles   := { STR0043 } //"Composicao do Frete"
Local nOpca     := 0
Local nCntFor   := 0
Local nValFrete := 0
Local lTabDFI   := AliasIndic("DFI")
Local cTipUso   := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Local lTM250VIS := ExistBlock("TM250VIS")
Local lRetPE    := .F.

Private aTela[0][0],aGets[0]
Private oLbx
Private oEnchoice
Private cTipCTC := Padr( GetMV("MV_TPTCTC"), Len( SE2->E2_TIPO ) )    // Tipo Contrato de Carreteiro
Private aFrete  := {}
Private aSetKey := {}

Default nOpc    := 2
Default aAltEnc := NIL

//-- Se o parametro MV_TPTCTC nao estiver preenchido
If Empty(cTipCTC)
	If Len(cFilAnt) > 2
		Final(STR0186,STR0187)//--'O parametro MV_TPTCTC deve ser preenchido quando a Gestão Corporativa','estiver ativa.'
	Else
		cTipCTC := Padr( "C"+cFilAnt, Len( SE2->E2_TIPO ) ) // Tipo Contrato de Carreteiro
	EndIf
EndIf

//-- Preenche o vetor aFrete com a composicao do frete
If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
	TmsA250Frt("2",DTY->DTY_FILORI,DTY->DTY_NUMCTC,"",,DTY->DTY_TIPUSO,DTY->DTY_IDENT)
ElseIf cTipUso == "1" //--TMS
	TmsA250Frt("2",DTY->DTY_FILORI,DTY->DTY_NUMCTC,DTY->DTY_VIAGEM)
EndIf

If nOpc == 4 //-- Contrato de Complemento
	Aadd(aSetKey, { VK_F6 , {|| TMSA250Imp()} } )
	Aadd(aButtons,{'PRECO', {|| TmsA250Imp()}, STR0131, STR0132 }) //"Calcula Imposto"###"Calc.Imp"
	M->DTY_TIPCTC := '5'
	M->DTY_FILORI := DTY->DTY_FILORI
	If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
		M->DTY_TIPUSO := DTY->DTY_TIPUSO
		M->DTY_IDENT  := DTY->DTY_IDENT
		M->DTY_CARGA  := Posicione('DAK',4,xFilial("DAK")+M->DTY_IDENT,"DAK_COD")
		M->DTY_SEQCAR := DAK->DAK_SEQCAR
	ElseIf cTipUso == "1" //--TMS
		M->DTY_VIAGEM := DTY->DTY_VIAGEM
	EndIf
	M->DTY_CODFOR := DTY->DTY_CODFOR
	M->DTY_LOJFOR := DTY->DTY_LOJFOR
	M->DTY_CODMOT := DTY->DTY_CODMOT
	M->DTY_DATCTC := dDataBase
	M->DTY_HORCTC := StrTran(Left(Time(),5),':','')
	M->DTY_CODFAV := DTY->DTY_CODFAV
	M->DTY_LOJFAV := DTY->DTY_LOJFAV
	M->DTY_CODVEI := DTY->DTY_CODVEI
	M->DTY_CODOPE := DTY->DTY_CODOPE
Else
	RegToMemory('DTY', .F.)
	If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
		M->DTY_CARGA  := Posicione('DAK',4,xFilial("DAK")+M->DTY_IDENT,"DAK_COD")
		M->DTY_SEQCAR := DAK->DAK_SEQCAR
	EndIf
	Aadd(aSetKey, { VK_F4  , {|| TMSA250Frt()} } )
	Aadd(aButtons,{'BUDGET', {|| TmsA250Frt()}, STR0044, STR0045 }) //"Composicao do Frete - <F4>"			
	Aadd(aSetKey, { VK_F5  , {|| TmsA250PC(DTY->DTY_NUMPC)} } )
	Aadd(aButtons,{'PEDIDO', {|| TmsA250PC(DTY->DTY_NUMPC)}, STR0046, STR0047 }) //"Pedido de Compra - <F5>"
	Aadd(aSetKey, { VK_F6  , {|| TmsA250Fin()} } )	
	Aadd(aButtons,{'PRECO' , {|| TmsA250Fin()} ,STR0133, STR0134 }) //"Visualiza Titulos - <F6>
EndIf

If DTY->(FieldPos("DTY_CODOBS")) > 0 .And. nOpc == 2 //--Visualizacao
	Aadd(aButtons,{'PARAMETROS', {|| TMSA250Obs(nOpc) } , STR0137, STR0138 }) //'Observacao'
EndIf

//Ponto de Entrada para adicionar botoes na Enchoice
If lTM250BUT
	aButTmp := ExecBlock('TM250BUT',.F.,.F.,{nOpc})
	If Len(aButTmp) > 0
		AEval(aButTmp,{|x,y| AAdd(aButtons,AClone(x)) })
	EndIf
EndIf

//-- Iniciliza as Teclas de Atalhos
TmsKeyOn(aSetKey)

//-- Calcula as dimensoes dos objetos.
aSize  := MsAdvSize( .T. )
AAdd( aObjects, { 100,100,.T.,.T. } )
aInfo   := { aSize[1],aSize[2],aSize[3],aSize[4], 5, 5 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )

DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL

	//-- Monta a Enchoice.
	oEnchoice := MsMGet():New("DTY", Recno(), nOpc,,,,,aPosObj[1],aAltEnc,3,,,,,,.T. )

If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| (nOpca:= 1, oDlg:End()) }, {|| oDlg:End() },, aButtons )
Else
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| Iif( Obrigatorio(aGets, aTela) ,(nOpca:= 1, oDlg:End()), nOpca:=0 ) }, {|| oDlg:End() },, aButtons,/*nReg*/,/*cAlias*/,/*lMashups*/.F.,/*lImpCad*/.F.,/*lPadrao*/.F.,/*lHasOk*/)
EndIf

If lTM250VIS
	If nOpca == 1
		lRetPE:= ExecBlock('TM250VIS',.F.,.F.,{nOpc})
		If ValType(lRetPE) == 'L'
			If !lRetPE
				nOpca:= 0
			EndIf
		EndIf
	EndIf
EndIf


//-- Finaliza as Teclas de Atalhos
TmsKeyOff(aSetKey)

Return nOpca

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250GerDTY³ Autor ³ Patricia A. Salomao ³ Data ³23.09.2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera Contrato de Carreteiro                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01 - No. do Contrato                                     ³±±
±±³          ³ExpC02 - Codigo do Fornecedor                                ³±±
±±³          ³ExpC03 - Loja do Fornecedor                                  ³±±
±±³          ³ExpN04 - Valor do Premio do Carreteiro                       ³±±
±±³          ³ExpN05 - Valor do IR do Carreteiro                           ³±±
±±³          ³ExpN06 - Valor do INSS do Carreteiro                         ³±±
±±³          ³ExpN07 - Valor do SEST                                       ³±±
±±³          ³ExpC08 - Tipo do Contrato(1-Viagem;2-Periodo;3-Premio;4-Adto)³±±
±±³          ³ExpN09 - Quantidade de Ocorrencias                           ³±±
±±³          ³ExpN10 - Peso                                                ³±±
±±³          ³ExpN11 - Quantidade de Documentos                            ³±±
±±³          ³ExpN12 - No. de Diarias (Semana)                             ³±±
±±³          ³ExpN13 - Kms Rodados                                         ³±±
±±³          ³ExpN14 - Valor do Frete                                      ³±±
±±³          ³ExpN15 - Valor Total dos Adiantamentos                       ³±±
±±³          ³ExpC16 - No. do Documento gerado para o Custo de Transporte  ³±±
±±³          ³ExpN17 - Qtde. de Pernoites do Carreteiro                    ³±±
±±³          ³ExpN18 - Valor do Pedagio                                    ³±±
±±³          ³ExpC19 - Motorista                                           ³±±
±±³          ³ExpC20 - Filial de Origem da Viagem                          ³±±
±±³          ³ExpC21 - Numero da Viagem                                    ³±±
±±³          ³ExpC22 - Codigo do Favorecido                                ³±±
±±³          ³ExpC23 - Loja do Favorecido                                  ³±±
±±³          ³ExpC24 - Filial de Debito                                    ³±±
±±³          ³ExpN25 - Valor do ISS                                        ³±±
±±³          ³ExpN26 - No. de Diarias (Fim de Semana)                      ³±±
±±³          ³ExpN27 - Valor Retido do PIS                                 ³±±
±±³          ³ExpN28 - Valor Retido do COFINS                              ³±±
±±³          ³ExpN29 - Valor Retido do CSLL                                ³±±
±±³          ³ExpC30 - Deduz Pedagio do Valor do Frete ? (1=Sim;2=Nao)     ³±±
±±³          ³ExpN31 - Valor Base para Calculo dos Impostos                ³±±
±±³          ³ExpN32 - Codigo do Veiculo                                   ³±±
±±³          ³ExpC33 - Tabela de Frete a pagar                             ³±±
±±³          ³ExpC34 - Tipo da Tabela de Frete a pagar                     ³±±
±±³          ³ExpC35 - Tabela de Carreteiro                                ³±±
±±³          ³ExpC36 - Gera Pedido de Compra? (1=SIM/2=NAO/3=MV_TMSGRPC)   ³±±
±±³          ³ExpC37 - Dados da Operadora                                  ³±±
±±³          ³ExpC38 - Tipo de Moeda (Contratos em Outra Moeda)            ³±±
±±³          ³ExpA38 - Tipo de Uso 1=Viagem;2=Carga                        ³±±
±±³          ³ExpA39 - Identificador de Viagem ou Carga                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250/TMSA740                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TMA250GerDTY(	cContrat,   cCodForn,   cLojForn,   nValPremio, nValIRRF, nValINSS,  nValSEST,   cTipCont,;
						nQtdOco,    nPesOco,    nQtdDoc,    nDiaSem,    nQtdKm,   nValFrete, nTotValAdi, cDoc,    nQtdPer,;
						nValPDG,    cCodMot,    cFilOri,    cViagem,    cCodFav,  cLojFav,   cFilDeb,    nValISS, nDiaFimSem,;
						nValRetPIS, nValRetCOF, nValRetCSL, cDedPDG,    nBasImp,  cCodVei,   cTabFre,    cTipTab,;
						cTabCar, cGerPC, aDadOperad,nMoeda, cTipUso, cIdent,  cCondPag )

Local aArea    	 := GetArea()
Local aAreaDTQ 	 := DTQ->(GetArea())
Local aAreaDTR 	 := DTR->(GetArea())
Local aAreaSA2 	 := SA2->(GetArea())
Local aAreaDFI 	 := {}
Local lLibCTC  	 := SuperGetMV( 'MV_LIBCTC',, .F. )
Local lTMSOPdg   := SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local lTabDFI    := AliasIndic("DFI")
Local cCarIR     := GetNextAlias()
Local nTotIR     := 0
Local nTotINSS   := 0
Local nValFre    := 0
Local cNATCTC    := Posicione("SA2",1,xFilial("SA2")+cCodForn+cLojForn,"A2_NATUREZ")
Local lIRRFCAR   := .F.
Local lGerTit    := GetMV('MV_GERTIT' ,,.T.) // Verifica se devera gerar ou nao contas a pagar (SE2)
Local lCpoInsR   := SE2->(FieldPos('E2_INSSRET')) > 0
Local cCodBan    := ""
Local nTxAdBan   := 0

//Local cPrefixo   := TMA250GerPrf(cFilAnt)

Default cCodFav    := ""
Default cLojFav    := ""
Default cFilDeb    := ""
Default nValISS    := 0
Default nValRetPIS := 0
Default nValRetCOF := 0
Default nValRetCSL := 0
Default cDedPDG    := "2"
Default nBasImp    := 0
Default cTipUso    := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Default cCodVei    := Iif(cTipUso=='1',DTR->DTR_CODVEI,DAK->DAK_CAMINH)
Default cTabFre    := ""
Default cTipTab    := ""
Default cTabCar    := ""
Default cGerPC     := IIF(GetMV('MV_TMSGRPC',,.F.), '1', '2')
Default aDadOperad := {}
Default nMoeda     := 1
Default cIdent     := ""
Default cCondPag   := ""

cNATCTC  := IIf( Empty(cNATCTC) , PadR(GetMV("MV_NATCTC"),TamSx3("A2_NATUREZ")[1]), cNATCTC )
lIRRFCAR := Posicione("SED",1,xFilial("SED")+cNATCTC,"ED_IRRFCAR") == "S"

//-- Gerar Contrato de Carreteiro
If !lGerTit
	If lIRRFCAR // (lGerTit = Falso) Nao gera titulo no financeiro
		cQuery := "SELECT SUM(DTY.DTY_IRRF)   nTotIR, SUM(DTY.DTY_INSS) nTotINSS, "	//Somo IR e INSS do periodo
		cQuery += "       SUM(DTR.DTR_VALFRE) nValFre "								// Somo o os valores de frete do periodo
		cQuery += "FROM " + RetSqlName("DTY") + " DTY "
		//-- SED - Naturezas
		cQuery += "JOIN " + RetSqlName("SED") +" SED "
		cQuery += "  ON SED.ED_FILIAL  = '" + xFilial("SED") + "' "
		cQuery += " AND SED.ED_CODIGO  = '" + cNATCTC + "' "
		cQuery += " AND SED.ED_CALCIRF = 'S' AND SED.ED_IRRFCAR = 'S' AND SED.D_E_L_E_T_ = ' ' "
		//-- DTR - Veiculos da viagem onde ha o valor do frete
		cQuery += " LEFT JOIN " + RetSqlName("DTR") + " DTR "
		cQuery += "   ON DTY.DTY_FILORI = DTR.DTR_FILORI "
		cQuery += "  AND DTY.DTY_VIAGEM = DTR.DTR_VIAGEM "
		cQuery += "  AND DTR.D_E_L_E_T_ = ' ' "
		//-- DTY - Contrato de carreteiro
		cQuery += "WHERE DTY_FILIAL = '" + xFilial("DTY") + "' "
		cQuery += "  AND DTY.DTY_CODFOR = '"+ cCodForn + "' AND DTY.DTY_LOJFOR = '" + cLojForn + "' "
		cQuery += "  AND DTY.DTY_DATCTC BETWEEN '" + Dtos(FirstDay(dDataBase)) + "' AND '" + Dtos(LastDay(dDataBase)) + "' "
		cQuery += "  AND DTY.D_E_L_E_T_ = ' ' AND "
		//-- SE2 - Contas a Pagar - se ainda nao gerou titulo no financeiro
		cQuery += "(SELECT COUNT(*) FROM " + RetSqlName("SE2") + " SE2 "
		cQuery += "WHERE E2_FILIAL  = '" + xFilial("SE2") + "' "
//		cQuery += "  AND E2_PREFIXO = '"+cPrefixo+"' " // Retirado -> carreto em dif. filiais
		cQuery += "  AND E2_NUM     = DTY_NUMCTC "
		cQuery += "  AND E2_TIPO    IN ('"+cTipCTC+"', 'RPA' ) " // Tipo especifico do cliente.
		cQuery += "  AND E2_FORNECE = DTY_CODFOR "
		cQuery += "  AND E2_LOJA    = DTY_LOJFOR "
		cQuery += "  AND E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dDataBase)) + "' AND '" + Dtos(LastDay(dDataBase))+ "' "
		cQuery += "  AND SE2.D_E_L_E_T_ = ' ') = 0 "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cCarIR, .F., .T.)
		TcSetField(cCarIR,"nTotIR",  "N", TamSX3("DTY_IRRF")[1],  TamSX3("DTY_IRRF")[2])
		TcSetField(cCarIR,"nTotINSS","N", TamSX3("DTY_INSS")[1],  TamSX3("DTY_INSS")[2])
		TcSetField(cCarIR,"nValFre", "N", TamSX3("DTR_VALFRE")[1],TamSX3("DTR_VALFRE")[2])
		nTotIR   := (cCarIR)->nTotIR	//Total de IR do periodo
		nTotINSS := (cCarIR)->nTotINSS	//Total de INSS do periodo
		nValFre  := (cCarIR)->nValFre	//Total de frete do periodo
		(cCarIR)->(DbCloseArea())

		//-- Nao for Contrato de Premio, Calcula os impostos que serao gravados no DTY
		If !lLibCTC
			lF050Auto := .T.
			lAltera   := .F.
			nOldValor := 0
			nOldIrr   := 0
			nOldIss   := 0
			nOldInss  := 0
			nOldSEST  := 0
			nValIRRF  := 0
			nValINSS  := 0

			RegToMemory("SE2",.T.)
			SED->(dbSetOrder(1))
			SED->(MsSeek(xFilial('SED')+cNatuCTC))
			M->E2_NATUREZ := SED->ED_CODIGO
			M->E2_VALOR   := IIf(nBasImp > 0, nBasImp, nValFrete) + nValFre
			M->E2_FORNECE := SA2->A2_COD
			M->E2_LOJA    := SA2->A2_LOJA

			If lCpoInsR
				If lTabDFI .And. cTipUso == "2" //--Carga
					M->E2_INSSRET := DAS->DAS_INSRET
				ElseIf cTipUso == "1" //--Viagem
					M->E2_INSSRET := DTR->DTR_INSRET
				EndIf
			EndIf

			//--Obtem o 1.o Vencimento do titulo para calculo do IRRF
			aVenctos := Condicao( nValFrete, cCondPag,, dDataBase )
			If Len(aVenctos) > 0
				M->E2_VENCREA := aVenctos[1,1]
			Else
				M->E2_VENCREA := dDataBase
			EndIf

			//-- Calcula os Impostos
			FA050NAT2()
			nValIRRF := Max(0,M->E2_IRRF)
			nValINSS := Max(0,M->E2_INSS)
			nValIRRF := nValIRRF - nTotIR
			nValINSS := nValINSS - nTotINSS
		EndIf
	Else
		nValIRRF := 0
		nValINSS := 0
	EndIf
EndIf

RecLock("DTY",.T.)
DTY->DTY_FILIAL := xFilial('DTY')
DTY->DTY_NUMCTC := cContrat
DTY->DTY_FILORI := cFilOri
If cTipUso == "2" //--OMS com Frete Embarcador
	DTY->DTY_TIPUSO := cTipUso
	DTY->DTY_IDENT  := cIdent
ElseIf cTipUso == "1" //--TMS
	DTY->DTY_VIAGEM := cViagem
EndIf
DTY->DTY_DATCTC := dDataBase
DTY->DTY_HORCTC := StrTran(Left(Time(),5),':','')
DTY->DTY_CODMOT := cCodMot
DTY->DTY_CODFOR := cCodForn
DTY->DTY_LOJFOR := cLojForn 
DTY->DTY_VALPRE := nValPremio
DTY->DTY_IRRF   := nValIRRF
DTY->DTY_INSS   := nValINSS
DTY->DTY_SEST   := nValSEST
DTY->DTY_TIPCTC := cTipCont
DTY->DTY_DOCSDG := cDoc
DTY->DTY_CODVEI := cCodVei
DTY->DTY_QTDPER := nQtdPer
DTY->DTY_QTDDOC := nQtdDoc
DTY->DTY_QTDDIA := nDiaSem
DTY->DTY_QTDKM  := nQtdKm
DTY->DTY_DIAFIM := nDiaFimSem

If !Empty(cCodFav+cLojFav)
	DTY->DTY_CODFAV := cCodFav
	DTY->DTY_LOJFAV := cLojFav
EndIf

//-- Se nao for contrato de Premio
If cTipCont <> '3'
	DTY->DTY_VALFRE := nValFrete
	DTY->DTY_VALPDG := nValPDG
	DTY->DTY_ADIFRE := nTotValAdi
	DTY->DTY_QTDVOL := nQtdOco
	DTY->DTY_PESO   := nPesOco
EndIf
//--Se a liberacao de contrato estiver ativa a filial de debito so sera preenchida na liberacao do contrato.
If lLibCTC
	DTY->DTY_FILDEB := ""
Else
	DTY->DTY_FILDEB := cFilDeb	
EndIf	
DTY->DTY_ISS    := nValISS
DTY->DTY_PIS    := nValRetPIS
DTY->DTY_COFINS := nValRetCOF
DTY->DTY_CSLL   := nValRetCSL

If cTipCont <> '3'
	If cDedPDG == '1' //-- Deduz valor do pedagio no calculo dos impostos
		DTY->DTY_BASIMP  := IIf(nBasImp > 0, nBasImp, nValFrete) - nValPDG //-- Base utilizada para calculo dos impostos
	Else
		DTY->DTY_BASIMP  := IIf(nBasImp > 0, nBasImp, nValFrete)
	EndIf
EndIf

If	DTY->(FieldPos("DTY_TABCAR")) > 0
	DTY->DTY_TABCAR := cTabCar //-- Tabela de Carreteiro
EndIf
If	DTY->(FieldPos("DTY_TABFRE")) > 0
	DTY->DTY_TABFRE := cTabFre //-- Tabela de Frete
EndIf
If	DTY->(FieldPos("DTY_TIPTAB")) > 0
	DTY->DTY_TIPTAB := cTipTab //-- Tipo da Tabela de Frete
EndIf

If (lLibCTC .Or. lTMSOPdg) .And. cTipUso == "1" //--Viagem
	//-- Posiciona na tabela de Complemento da viagem.    
	DTR->(DbSetOrder(3))
	DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem + cCodVei ))  
	
	If !lLibCTC .And. !Empty(DTR->DTR_CODOPE)
		DTY->DTY_STATUS := '1' //-- Em Aberto
	Else		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza o Status do Contrato de Carreteiro ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cGerPC == '1'
			DTY->DTY_STATUS := '4' //-- Contrato Quitado com Ped. Compra
		Else
			If cTipCont == '2' //-- Contrato por Periodo. A viagem jah esta Encerrada!
				DTY->DTY_STATUS := '2' //-- Aguardando Liberacao para Pagamento
			Else
				//-- Verifica se a Viagem jah foi encerrada.
				DTQ->(DbSetOrder(2)) //--DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM+DTQ_ROTA
				DTQ->(MsSeek(xFilial('DTQ') + cFilOri + cViagem))
				If	DTQ->DTQ_STATUS == '3' //-- Encerrada
					DTY->DTY_STATUS := '2' //-- Aguardando Liberacao para Pagamento
				Else
					If cTipCont =='7' //-- Redespacho       
						DTY->DTY_STATUS := '2' //-- Aguardando Liberacao para Pagamento
					Else
						DTY->DTY_STATUS := '1' //-- Em Aberto
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf

	If DUP->(FieldPos('DUP_QTDSAQ')>0)
		cCodBan	:= PamCodBan(DUP->DUP_CODMOT, AllTrim(DUP->DUP_IDOPE))
		nTxAdBan	:= PamTaxTot(cCodBan, DUP->DUP_QTDSAQ, DUP->DUP_QTDTRA)
	EndIf
	
	If DTR->DTR_CODOPE = '02'
		If DTY->(FieldPos('DTY_TAXBAN')>0)
			DTY->DTY_TAXBAN	:= nTxAdBan
		EndIf
		nValBan			:= nTxAdBan
	EndIf
	DTY->DTY_CODOPE := DTR->DTR_CODOPE
	DTY->(MsUnLock())

	If lTMSOPdg .And. !Empty(aDadOperad)
		//-- Grava as informacoes preliminares sobre a Quitacao:
		RecLock('DES',.T.)
		DES->DES_FILIAL := xFilial('DES')
		DES->DES_FILORI := cFilOri
		DES->DES_VIAGEM := cViagem
		DES->DES_RELABA := IF(ValType(aDadOperad[4]) <> 'N', Val(aDadOperad[4]), aDadOperad[4])
		DES->DES_RELQTC := IF(ValType(aDadOperad[5]) <> 'N', Val(aDadOperad[5]), aDadOperad[5])
		DES->DES_LOCQTC := aDadOperad[6][1]
		If aDadOperad[6][1] == '0'
			//-- Quitacao no Posto. Gravar o Codigo do Fornecedor/Loja onde ira ocorrer a Quitacao
			SA2->(DbSetOrder(3)) //-- A2_FILIAL+A2_CGC
			If SA2->(!MsSeek(xFilial('SA2')+aDadOperad[6][2]))
				aDadosForn := {	{'A2_NOME'	, aDadOperad[6][3]},;
								{'A2_NREDUZ', Left(aDadOperad[6][3],TamSX3("A2_NREDUZ")[1])},;
								{'A2_END'	, aDadOperad[6][4]},;
								{'A2_MUN'	, aDadOperad[6][5]},;
								{'A2_EST'	, aDadOperad[6][6]},;
								{'A2_CGC'	, aDadOperad[6][2]},;
								{'A2_TEL'	, aDadOperad[6][7]},;
								{'A2_TIPO'	, 'J'}}
				//-- Realiza a Inclusao do Fornecedor
				TMSA370Frn(,,,aDadosForn)
			EndIf
			DES->DES_FORQTC := SA2->A2_COD
			DES->DES_LOJQTC := SA2->A2_LOJA
		Else
			//-- Quitacao na Filial. Grava a Filial de Quitacao
			DES->DES_FILQTC := Right(aDadOperad[6][2],2)
		EndIf
		DES->DES_STATUS := '1' //-- Quitacao nao Realizada
		MsUnLock()
	EndIf
Else
	DTY->(MsUnLock())
EndIf

//Atualiza o Status do DFI, apos a geracao do contrato
If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
	aAreaDFI := DFI->(GetArea())
	DFI->(DbSetOrder(1))
	If DFI->(MsSeek(xFilial("DFI")+cTipUso+cIdent))
		RecLock("DFI",.F.)
		DFI->DFI_STATUS := "3" //Contrato Gerado
		DFI->(MsUnlock())
	EndIf
	RestArea(aAreaDFI)
EndIf


RestArea(aArea)
RestArea(aAreaDTQ)
RestArea(aAreaDTR)
RestArea(aAreaSA2)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsGrvDVP³ Autor ³ Eduardo de Souza       ³ Data ³ 23/02/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava a composicao do frete do contrato                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Filial de Origem                                   ³±±
±±³          ³ ExpC2 = Numrto do Contrato                                 ³±±
±±³          ³ ExpC3 = Viagem                                             ³±±
±±³          ³ ExpA4 = Composicao de Frete                                ³±±
±±³          ³ ExpC5 = Tipo de Uso 1=Viagem;2=Carga                       ³±±
±±³          ³ ExpC6 = Identificador de Viagem ou Carga                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsGrvDVP( cFilOri, cNumCtc, cViagem, aFrete, cTipUso, cIdent )

Local aAreaAnt := GetArea()
Local nCntFor  := 0
Local nValPas  := 0
Local nValImp  := 0
Local nValTot  := 0
Local n1Cnt    := 0
Local n2Cnt    := 0
Local bCampo   := {|x| FieldName(x) }
Local nCampos  := 0
Local lTabDFI  := AliasIndic("DFI") 
Local aCompTot := {} 
Local lGrava   := .T.  
Local lDVP_SERTMS := DVP->(FieldPos("DVP_SERTMS")) > 0

Default cFilOri := ""
Default cViagem := ""
Default cTipUso := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Default cIdent  := ""   

//-- Cria variaveis de memoria
nCampos := DVP->( FCount() )
RegToMemory('DVP',.T.)
                             
Aadd(aCompTot,{0,0,0})
If Len(aFrete) > 0
	For nCntFor := 1 To Len( aFrete )
		For n2Cnt := 1 To Len( aFrete[ nCntFor, 2 ] )
			//-- Somente componentes diferente de zero
			If	aFrete[ nCntFor, 2, n2Cnt, 2 ] > 0   
				lGrava := .T.
				M->DVP_FILIAL := xFilial("DVP")
				M->DVP_FILORI := cFilOri
				If cTipUso == "1" //--TMS
					M->DVP_VIAGEM := cViagem
				ElseIf cTipUso == "2" .And. lTabDFI .And. !Empty(cTipUso) //--OMS com Frete Embarcador
					M->DVP_TIPUSO := cTipUso
					M->DVP_IDENT  := cIdent
				EndIf
				If aFrete[ nCntFor, 2, n2Cnt, 3 ] != 'TF' .And. Len(aFrete[nCntFor]) >= 3 .And. !Empty(aFrete[nCntFor][3]) .And. lDVP_SERTMS
				   M->DVP_SERTMS := aFrete[nCntFor][3]     // Serviço de transporte
				EndIf
				M->DVP_NUMCTC := cNumCtc
				M->DVP_CODPAS := aFrete[ nCntFor, 2, n2Cnt, 03 ]
				M->DVP_VALPAS := aFrete[ nCntFor, 2, n2Cnt, 02 ]
				M->DVP_VALIMP := aFrete[ nCntFor, 2, n2Cnt, 05 ]
				M->DVP_VALTOT := aFrete[ nCntFor, 2, n2Cnt, 06 ]
				//-- Atualiza a linha totalizadora do frete  
				If aFrete[ nCntFor, 2, n2Cnt, 3 ] == 'TF' .And. Len(aFrete[nCntFor, 2]) >= 2  .And. Iif(lDVP_SERTMS,!Empty(M->DVP_SERTMS),.F.)
				    aCompTot[1][1] +=  nValPas
				    aCompTot[1][2] +=  nValImp
				    aCompTot[1][3] +=  nValTot 
				    M->DVP_VIAGEM := ''   
				    M->DVP_TIPUSO := ''  
				    M->DVP_IDENT  := '' 
				    If lDVP_SERTMS
				    	M->DVP_SERTMS := '' 
				    EndIf
				    nValPas := 0
				    nValImp := 0
					 nValTot := 0 
				    lGrava := .F. 
				//-- Preenche a Linha totalizadora com os valores de total acumulados    
				ElseIf aFrete[ nCntFor, 2, n2Cnt, 3 ] == 'TF' .And. Len(aFrete[nCntFor, 2]) < 2 
					M->DVP_VALPAS := aCompTot[1][1]
					M->DVP_VALIMP := aCompTot[1][2]
					M->DVP_VALTOT := aCompTot[1][3] 
					nValPas := 0
					nValImp := 0
					nValTot := 0 
					If lDVP_SERTMS
				   	M->DVP_SERTMS := ''
				 	EndIf
				ElseIf aFrete[ nCntFor, 2, n2Cnt, 3 ] == 'TF' .And. Len(aFrete[nCntFor]) < 2 
					nValPas := 0
					nValImp := 0
					nValTot := 0 
					If lDVP_SERTMS
				   	M->DVP_SERTMS := ''
				 	EndIf 
				Else
					nValPas += M->DVP_VALPAS
					nValImp += M->DVP_VALIMP
					nValTot += M->DVP_VALTOT
				EndIf 
				//-- Efetua a gravacao    
				If lGrava
					RecLock('DVP',.T.)
					For n1Cnt := 1 To nCampos
						FieldPut( n1Cnt, M->&( Eval( bCampo,n1Cnt ) ) )
					Next
				EndIf
				MsUnLock()
			EndIf
		Next
	Next 
EndIf

RestArea(aAreaAnt)

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TmsA250Frt³ Autor ³ Eduardo de Souza      ³ Data ³ 23/02/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Obtem a composicao de frete do contrato                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Determina como a funcao obtem a composicao de frete³±±
±±³          ³         1 = Atualiza o listbox que apresenta a composicao  ³±±
±±³          ³         2 = Obtem a composicao de frete do contrato        ³±±
±±³          ³ ExpC2 = Filial de Origem                                   ³±±
±±³          ³ ExpC3 = Numero do Contrato                                 ³±±
±±³          ³ ExpC4 = Viagem                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TmsA250Frt(cAcao,cFilOri,cNumCtc,cViagem,aCmpFrt,cTipUso,cIdent)

Local cDscComp	:= ''
Local cOrdem	:= '00'
Local cSeek		:= ''
Local lRet		:= .T.
Local bWhile	:= {||.F.}
Local aObjects	:= {}
Local aInfo		:= {}
Local aPosObj	:= {}
Local aSize		:= {}
Local oDlgEsp
Local cLbx		:= ''
Local oLbxComp
Local aCompos	:= {}
Local nCntFor	:= 0
Local n1Cnt		:= 0
Local lComp     := .F.
Local lTabDFI   := AliasIndic("DFI") 
Local lTabCar   := .T.
Local lDVP_SERTMS := DVP->(FieldPos("DVP_SERTMS")) > 0
Local lDVP_DESSVT := .F.

Default cAcao   := '1'
Default cTipUso := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Default cIdent  := ''       

If DTQ->(FieldPos('DTQ_SERADI')) > 0
	SX3->(DbSetOrder(2))
	If SX3->(MsSeek("DVP_DESSVT"))
		lDVP_DESSVT := .T.
	EndIf
EndIf

If ValType(aCmpFrt) == 'A'
	aFrete := AClone(aCmpFrt)
	If DTQ->(FieldPos('DTQ_SERADI')) > 0
		RegToMemory("DVP",.T.)
	EndIf
EndIf

//-- Atualiza o listbox que apresenta a composicao do frete
If	cAcao == '1' 
	If  !Empty(DTY->DTY_TABCAR) .And. Empty(DTY->DTY_TABFRE)
		lTabCar := .F.
	EndIf
	For nCntFor := 1 To Len(aFrete)
		If Len(aFrete[nCntFor]) >= 3 .And. lDVP_SERTMS          
		    M->DVP_SERTMS := aFrete[nCntFor][3]
		EndIf
		If ValType(aFrete[nCntFor,2]) == 'A'
			lComp := .T.  
			For n1Cnt := 1 To Len(aFrete[nCntFor,2])
				AAdd(aCompos,{aFrete[nCntFor,2,n1Cnt,1],;
				aFrete[nCntFor,2,n1Cnt,2],;
				aFrete[nCntFor,2,n1Cnt,4],;
				aFrete[nCntFor,2,n1Cnt,5]})
				If lDVP_SERTMS
					AAdd(aCompos[nCntFor], TmsValField("M->DVP_SERTMS",.F.))
				EndIf                           
			Next
		EndIf
	Next

	If lComp
		//-- Calcula as dimensoes dos objetos
		aSize  := MsAdvSize( .T. )                                                
	
		AAdd( aObjects, { 100, 60,.T.,.T. } )
	
		aInfo  := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
		aPosObj:= MsObjSize( aInfo, aObjects,.T. )
		DEFINE MSDIALOG oDlgEsp TITLE STR0043 FROM aSize[7],00 TO aSize[6],aSize[5] PIXEL //"Composicao do frete"   
			If !lDVP_DESSVT 
				@ aPosObj[1,1], aPosObj[1,2] LISTBOX oLbxComp VAR cLbx FIELDS HEADER STR0048 , STR0049 , STR0050 , STR0049 + ' + ' + STR0050 SIZE	aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1]-20 OF oDlgEsp ON DBLCLICK (.T.) PIXEL //'Composicao','Valor','Imposto','Valor + Imposto'
				oLbxComp:SetArray( aCompos )
		   		oLbxComp:bLine	:= { || {	aCompos[ oLbxComp:nAT, 1 ],;
											TransForm( aCompos[ oLbxComp:nAT, 2 ], PesqPict('DVP','DVP_VALPAS') ),;
											TransForm( aCompos[ oLbxComp:nAT, 3 ], PesqPict('DVP','DVP_VALIMP') ),;
											TransForm( aCompos[ oLbxComp:nAT, 4 ], PesqPict('DVP','DVP_VALTOT') ) } }                     
			ElseIf lTabCar	
				@ aPosObj[1,1], aPosObj[1,2] LISTBOX oLbxComp VAR cLbx FIELDS HEADER STR0048 , STR0049 , STR0050 , STR0049 + ' + ' + STR0050, STR0188 SIZE	aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1]-20 OF oDlgEsp ON DBLCLICK (.T.) PIXEL //'Composicao','Valor','Imposto','Valor + Imposto'
		    	oLbxComp:SetArray( aCompos )
				oLbxComp:bLine	:= { || {	aCompos[ oLbxComp:nAT, 1 ],;
												TransForm( aCompos[ oLbxComp:nAT, 2 ], PesqPict('DVP','DVP_VALPAS') ),;
												TransForm( aCompos[ oLbxComp:nAT, 3 ], PesqPict('DVP','DVP_VALIMP') ),;
												TransForm( aCompos[ oLbxComp:nAT, 4 ], PesqPict('DVP','DVP_VALTOT') ),;
												TransForm( aCompos[ oLbxComp:nAT, 5 ], PesqPict('DVP','DVP_DESSVT') ) } }     
		    Else 
		    	@ aPosObj[1,1], aPosObj[1,2] LISTBOX oLbxComp VAR cLbx FIELDS HEADER STR0048 , STR0049 , STR0188 SIZE	aPosObj[1,4]-aPosObj[1,2],aPosObj[1,3]-aPosObj[1,1]-20 OF oDlgEsp ON DBLCLICK (.T.) PIXEL //'Composicao','Valor','Imposto','Valor + Imposto'
		    	oLbxComp:SetArray( aCompos )
		   		oLbxComp:bLine	:= { || {	aCompos[ oLbxComp:nAT, 1 ],;
											TransForm( aCompos[ oLbxComp:nAT, 2 ], PesqPict('DVP','DVP_VALPAS') ),;
											TransForm( aCompos[ oLbxComp:nAT, 5 ], PesqPict('DVP','DVP_DESSVT') ) } }     
		    EndIf

	
		ACTIVATE MSDIALOG oDlgEsp ON INIT EnchoiceBar(oDlgEsp,{||oDlgEsp:End()},{||oDlgEsp:End()})
	EndIf
Else
	If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
		DVP->(DbSetOrder( 2 ))		
		DVP->(MsSeek(cSeek := xFilial('DVP') + cFilOri + cNumCtc + cTipUso + cIdent ))
		bWhile := {|| DVP->( ! Eof() .And. DVP->DVP_FILIAL + DVP->DVP_FILORI + DVP->DVP_NUMCTC + DVP->DVP_TIPUSO + DVP->DVP_IDENT == cSeek ) }
	ElseIf cTipUso == "1" //--TMS
		DVP->(DbSetOrder( 1 ))
		DVP->(MsSeek(cSeek := xFilial('DVP') + cFilOri + cNumCtc + cViagem ))
		bWhile := {|| DVP->( ! Eof() .And. DVP->DVP_FILIAL + DVP->DVP_FILORI + DVP->DVP_NUMCTC + DVP->DVP_VIAGEM == cSeek ) }
	EndIf
	While Eval( bWhile )
	
		If	DVP->DVP_CODPAS == 'TF'
			cDscComp := STR0051 //'Total do Frete'
			cOrdem	:= 'ZZ'
		Else
			cDscComp := Posicione('DT3', 1, xFilial('DT3') + DVP->DVP_CODPAS, 'DT3_DESCRI')
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Formato do vetor aFrete                                               ³
		//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
		//³ aFrete[01] = Descricao do componente                                  ³
		//³ aFrete[02] = Valor do componente                                      ³
		//³ aFrete[03] = Codigo do componente                                     ³
		//³ aFrete[04] = Valor do imposto do componente                           ³
		//³ aFrete[05] = Total do componente ( valor + imposto )                  ³
		//³ aFrete[06] = Ordem (Inicio '00' / Fim 'ZZ')                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
		If lDVP_SERTMS 
	   		AAdd( aFrete,{"",{{cDscComp,DVP->DVP_VALPAS,DVP->DVP_CODPAS,DVP->DVP_VALIMP,DVP->DVP_VALTOT,cOrdem}},DVP->DVP_SERTMS}) 
	 	Else
	 		AAdd( aFrete,{"",{{cDscComp,DVP->DVP_VALPAS,DVP->DVP_CODPAS,DVP->DVP_VALIMP,DVP->DVP_VALTOT,cOrdem}}})
	 	EndIf
		DVP->(DbSkip())
	EndDo
	
	If	Empty( aFrete )
		AAdd(aFrete,{Space(Len(DT3->DT3_DESCRI)),0,'','',0,0,'','','00'})
		ASort(aFrete,,,{|x,y| x[6] + x[3] < y[6] + y[3] })
	Else
		For nCntFor := 1 To Len(aFrete)
			ASort(aFrete[nCntFor,2],,,{|x,y| x[9] + x[3] < y[9] + y[3] })
		Next
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Qbr³ Autor ³ Patricia A. Salomao   ³ Data ³ 17/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Faz a Quebra do vetor aDadosCTC:                            ³±±
±±³          ³**Se o Tipo do Fornecedor for 'Pessoa Juridica': Aglutina o ³±±
±±³          ³  valor do frete de todas as Viagens realizadas por ele no  ³±±
±±³          ³  periodo e gera um Pedido de Compra com este Valor.        ³±±
±±³          ³**Se o Tipo do Fornecedor for 'Pessoa Fisica' : Aglutina o  ³±±
±±³          ³  valor do frete de todas as Viagens realizadas por ele no  ³±±
±±³          ³  periodo e gera um Titulo a Pagar com este Valor.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada (3-Por Viagem / 4-Por Periodo)    ³±±
±±³          ³ExpA1 - Vetor contendo os dados da Viagem/Fornecedor        ³±±
±±³          ³ExpA2 - Vetor para adicionar mensagem de erro               ³±±
±±³          ³ExpA3 - Vetor contendo todas as mensagens de erro           ³±±
±±³          ³ExpC1 - Tipo do fornec. a ser considerado (Fisica/Juridica) ³±±
±±³          ³ExpC2 - Acao : 1 -  Gera Pedido de Compras                  ³±±
±±³          ³               2 -  Gera Titulo a Pagar Aglutinado          ³±±
±±³          ³ExpC3 - Grupo de Perguntas do TMSA250                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA250Qbr(nOpcx,aDadosCTC,aMsgErr,aVisErr,cTipo,cAcao,cPerg,cDocSDG,nItem)

Local nSeek        := 0
Local nSeekNDF     := 0
Local nCntFor      := 0
Local nX           := 0
Local nValFrete    := 0
Local nValPedag    := 0
Local nTotValAdi   := 0
Local nValIRRF     := 0
Local nValINSS     := 0
Local nValSEST     := 0
Local nValISS      := 0
Local nTotAdiNDF   := 0
Local nBasImp      := 0
Local cFilOri      := ''
Local cViagem      := ''
Local cContrat     := ''
Local cCodForn     := ''
Local cLojForn     := ''
Local cCreAdi      := ''
Local cLojCre      := ''
Local cCodFav      := ''
Local cLojFav      := ''
Local cCodVei      := ''
Local cParc        := ''
Local cPrefAnt     := ''
Local cFilDeb      := ''
Local cTipDeb      := ''
Local cNatuCTC     := ''
Local cCondPag     := ''
Local cParcela     := StrZero(1, Len(SE2->E2_PARCELA))
Local cTipAdtoNDF  := Padr( "NDF", Len( SE2->E2_TIPO ) ) // Gera Titulo de Adiantamento do Tipo "NDF"
Local lEmptyTptCtc := Empty(GetMV('MV_TPTCTC' ,,''))  // Verifica se o parametro de Tipo do Contrato de Carreteiro esta vazio
Local lQbrVei      := .F.
Local lGerTitAdi   := .F.
Local cGerTitPDG   := "1"
Local cDedPDG      := "2"
Local aAdtoNDF     := {}
Local lRet         := .T.
Local lTMSOPdg     := SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local nRetInss     := 0
Local lTabDFI      := AliasIndic("DFI")
Local cTipUso      := Iif(lTabDFI .And. nModulo==39,"2","1")
Local cIdent       := ""
Local cSeekSDG     := ""
Local bWhileSDG    := {||.T.}
Local cGerTitCont  := "1"
Local cRotMun      := ""
Local aImposto     := {}
Local cCodOpe      := ""
Local aRecSe2	     := {}
Local cAliasTRB    := ''
Local aRecAdiNDF   := {}
Local cPrefOri     := ''
Local _nZ          := 0
Local cCIOTPer     := ""
Private nValBan    := Iif(Type('nValBan') <> 'N', 0, nValBan)

If Type('lGerTit') == 'U'
	lGerTit := GetMV('MV_GERTIT' ,,.T.) // Verifica se devera gerar ou nao contas a pagar (SE2)
EndIf

If !lGerTit .And. cAcao == '2' // Se o parametro MV_GERTIT estiver configurado para nao gerar contas a pagar
	Return(.T.)
EndIf

If lExcSched250
	If cPerg <> "TM250A"
		Pergunte(cPerg, .F.)		//-- Recarrega as perguntas da rotina
	EndIf
Else
	Pergunte(cPerg, .F.)		//-- Recarrega as perguntas da rotina
EndIf
If nOpcx == 4 .And. cPerg =="TM250A"
	lQbrVei := (mv_par08 == 1) //-- Gera Contrato Por Periodo ->Quebra por Veiculo
EndIf
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do Array aDadosCTC:                                        ³
//³ aDadosCTC[n,01] - Codigo do Fornecedor                               ³
//³ aDadosCTC[n,02] - Loja do Fornecedor                                 ³
//³ aDadosCTC[n,03] - Tipo Fornec. (Pessoa Fisica, Juridica, ...)        ³
//³ aDadosCTC[n,04] - Contato do Fornecedor                              ³
//³ aDadosCTC[n,05] - Filial de Debito Fornecedor                        ³
//³ aDadosCTC[n,06] - Condicao de Pagamento do Fornecedor                ³
//³ aDadosCTC[n,07] - Filial de Origem                                   ³
//³ aDadosCTC[n,08] - No. da Viagem                                      ³
//³ aDadosCTC[n,09] - No. do Contrato                                    ³
//³ aDadosCTC[n,10] - Valor do Frete informado na viagem / Calculado     ³
//³ aDadosCTC[n,11] - Valor dos Adiantamentos                            ³
//³ aDadosCTC[n,12] - Credor dos Adiantamentos                           ³
//³ aDadosCTC[n,13] - Loja do Credor                                     ³
//³ aDadosCTC[n,14] - Prefixo do Titulo                                  ³
//³ aDadosCTC[n,15] - Codigo do Veiculo                                  ³
//³ aDadosCTC[n,16] - Valor do Pedagio                                   ³
//³ aDadosCTC[n,17] - Tipo do Titulo                                     ³
//³ aDadosCTC[n,18] - Codigo do Favorecido                               ³
//³ aDadosCTC[n,19] - Loja do Favorecido                                 ³
//³ aDadosCTC[n,20] - Valor do ISS                                       ³
//³ aDadosCTC[n,21] - Natureza do Titulo                                 ³
//³ aDadosCTC[n,22] - Gera Titulo do Pedagio ? (1=Sim/2=Nao)             ³
//³ aDadosCTC[n,23] - Deduz Pedagio do Valor do Frete? (1=Sim/2=Nao)     ³
//³ aDadosCTC[n,24] - Valor Base para Calculo dos Impostos               ³
//³ aDadosCTC[n,25] - Controla a Liberacao do Contrato de Carreteiro?    ³
//³ aDadosCTC[n,26] - Contrato vinculado a Operadora de Frotas?          ³
//³ aDadosCTC[n,27] - Valor do INSS Retido                               ³
//³ aDadosCTC[n,28] - Tipo de Uso - 1=Viagem;2=Carga - Frete Embarcador  ³
//³ aDadosCTC[n,29] - Indentificador de Viagem ou Carga - Frt.Embarcador ³
//³ aDadosCTC[n,30] - Gera Titulo do Contrato ?(1=Sim/2=Nao)             ³
//³ aDadosCTC[n,31] - Rota Municipal ?(1=Sim/2=Nao)                      ³
//³ aDadosCTC[n,32] - Gera Pedido Compra ?(1=Sim/2=Nao)                  ³ 
//³ aDadosCTC[n,33] - Array de Impostos pela Repom(IRRF, SEST, INSS)     ³
//³ aDadosCTC[n,34] - Codigo da Operadora de Frete e Pedagio             ³
//³ aDadosCTC[n,35] - Foi executada a liberacao do contrato?             ³
//³ aDadosCTC[n,36] - CIOT (somente por período)                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Se existir a implementacao do Frete Embarcador recebo Identificador e Tipo de Uso,
//-- e nao preciso mais receber viagem
If lQbrVei
	//-- Ordena o Vetor por Tipo do Fornec. + Cod. do Fornec. + Loja do Fornec. + CIOT + Cod.Vei + Rota Municipal + Filial de Origem + Viagem 
	aSort( aDadosCTC,,,{ |x,y,z| x[3]+x[1]+x[2]+x[36]+x[15]+x[31]+x[7]+x[8] < y[3]+y[1]+y[2]+y[36]+y[15]+y[31]+y[7]+y[8] } )
Else
	//-- Ordena o Vetor por Tipo do Fornec. + Cod. do Fornec. + Loja do Fornec. + Rota Municipal + Filial de Origem + Viagem 
	aSort( aDadosCTC,,,{ |x,y,z| x[3]+x[1]+x[2]            +x[31]+x[7]+x[8] < y[3]+y[1]+y[2]            +y[31]+y[7]+y[8] } )
EndIf
//-- Procura no Vetor o Tipo do Fornecedor a ser considerado
nSeek := Ascan(aDadosCTC, {|x| x[3] == cTipo })

//lRet := a250CiotOK(aDadosCTC)

If lRet .And. nSeek > 0
	//-- Se o Fornecedor for Pessoa Juridica e o parametro MV_TMSGRPC estiver .T. ,
	//-- gera pedido de compra para o fornecedor, aglutinando o valor do frete das Viagens

	//-- Se o Fornecedor for Pessoa Fisica ou o parametro MV_TMSGRPC estiver .F., gerar UM unico titulo a pagar, 
	//-- aglutinando o valor do frete das Viagens

	For nCntFor := nSeek To Len(aDadosCTC)
		If aDadosCTC[nCntFor][3] <> cTipo
			Exit
		EndIf
        
		IIf( Len(aDadosCTC[nCntFor]) >= 33 ,aImposto := aDadosCTC[nCntFor][33], )
		
		If aDadosCTC[nCntFor][32] == cAcao
			aMsgErr    := {}
			cCodForn   := aDadosCTC[nCntFor][ 1]
			cLojForn   := aDadosCTC[nCntFor][ 2]
			cFilDeb    := aDadosCTC[nCntFor][ 5]
			cCondPag   := aDadosCTC[nCntFor][ 6]
			cRotMun    := aDadosCTC[nCntFor][31]
			If cTipUso == "1" //--TMS
				cFilOri := aDadosCTC[nCntFor][ 7]
				cViagem := aDadosCTC[nCntFor][ 8]
				cCreAdi := aDadosCTC[nCntFor][12]
				cLojCre := aDadosCTC[nCntFor][13]
			ElseIf lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
				cTipUso := aDadosCTC[nCntFor][28]
				cIdent  := aDadosCTC[nCntFor][29]				
			EndIf
			cGerTitCont:= aDadosCTC[nCntFor][30]
			cContrat   := aDadosCTC[nCntFor][9]
			cNumCtc    := cContrat //--Utilizada no FINA050
			cPrefAnt   := aDadosCTC[nCntFor][14]
			cCodVei    := aDadosCTC[nCntFor][15]
			cTipDeb    := aDadosCTC[nCntFor][17]
			cCodFav    := aDadosCTC[nCntFor][18]
			cLojFav    := aDadosCTC[nCntFor][19]
			cNatuCTC   := aDadosCTC[nCntFor][21]
			cGerTitPDG := aDadosCTC[nCntFor][22]
			cDedPDG    := aDadosCTC[nCntFor][23]
			nRetINSS   := aDadosCTC[nCntFor][27]
			cCodOpe    := aDadosCTC[nCntFor][34]
			cCIOTPer   := aDadosCTC[nCntFor][36]
	
			//-- Varre o SDG da Viagem para gerar Titulos das despesas tipo 'NDF' (que NAO movimentam Financeiro)
			//-- PS: Os Titulos das Despesas do Tipo 'PA' sao gerados no Complemento de Viagem
			nTotAdiNDF := 0
			If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
				SDG->(dbSetOrder(8))
				cSeekSDG  := xFilial("SDG")+cTipUso+cIdent+cCodVei
				bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_TIPUSO+DG_IDENT+DG_CODVEI) == cSeekSDG }
			ElseIf cTipUso == "1" //--TMS
				SDG->(dbSetOrder(5))
				cSeekSDG  := xFilial("SDG")+cFilOri+cViagem+cCodVei
				bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_FILORI+DG_VIAGEM+DG_CODVEI) == cSeekSDG }
			EndIf

			SDG->(dbSeek(cSeekSDG))
			While Eval(bWhileSDG)
				If Empty(SDG->DG_BANCO) .And. SDG->DG_ORIGEM <> 'DTY'
					If SDG->(FieldPos('DG_NUMCTC')>0 )
						If Empty(SDG->DG_NUMCTC)
							nTotAdiNDF += SDG->DG_VALCOB
						EndIf
					Else
						nTotAdiNDF += SDG->DG_VALCOB
					EndIf
				EndIf
				SDG->(dbSkip())
			EndDo

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Estrutura do Array aAdtoNDF:                                    ³
			//³ aAdtoNDF[n,01] - Codigo do Fornecedor                           ³
			//³ aAdtoNDF[n,02] - Loja do Fornecedor                             ³
			//³ aAdtoNDF[n,03] - Credor dos Adiantamentos                       ³
			//³ aAdtoNDF[n,04] - Loja do Credor                                 ³
			//³ aAdtoNDF[n,05] - Valor dos Adiantamentos tipo 'NDF'             ³
			//³ aAdtoNDF[n,06] - No. do Contrato                                ³
			//³ aAdtoNDF[n,07] - Prefixo do Titulo                              ³
			//³ aAdtoNDF[n,08] - Condicao de Pagamento                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nTotAdiNDF > 0 .And. ((!aDadosCTC[nCntFor][25] .Or. !aDadosCTC[nCntFor][26]) .Or. cAcao == '1')
				nSeekNDF:= Ascan(aAdtoNDF, { |x|  x[1]+x[2]+x[3]+x[4] == cCodForn+cLojForn+cCreAdi+cLojCre})
				If nSeekNDF ==0
					If !Empty(cCodFav) .And. !Empty(cLojFav) .And. cCodForn == cCreAdi .And. cLojForn == cLojCre
						AADD(aAdtoNDF, {cCodFav, cLojFav, cCodFav, cLojFav, nTotAdiNDF,cContrat,cPrefAnt,cCondPag})
					Else
						AADD(aAdtoNDF, {cCodForn, cLojForn, cCreAdi, cLojCre, nTotAdiNDF,cContrat,cPrefAnt,cCondPag})
					EndIf
				Else
					aAdtoNDF[nSeekNDF][5] += nTotAdiNDF
				EndIf
			EndIf
			nTotValAdi += nTotAdiNDF

			//-- Se o Fornecedor for Pessoa Juridica e deve-se gerar Pedido de Compra,
			//-- gera pedido de compra para o fornecedor, aglutinando o valor do frete das Viagens
			If cAcao == '1'
				//-- Acumula o Valor do Frete das viagens feitas pelo fornecedor
				nValFrete +=aDadosCTC[nCntFor][10]
				nValPedag += aDadosCTC[nCntFor][16]

				//--* Se o Contrato for gerado 'Por Periodo', gera 1 pedido de compra com valor 
				//--  TOTAL do frete (acumulado) de todas as viagens feitas pelo Fornecedor por Rota Municipal
				//--* Se o Contrato for gerado 'Por Viagem', gera 1 pedido de compra para cada viagem

				If  nCntFor == Len(aDadosCTC) .Or. (nCntFor <> Len(aDadosCTC) .And.;
					(IIf(nOpcx == 4, aDadosCTC[nCntFor+1][1]+aDadosCTC[nCntFor+1][2] <> cCodForn+cLojForn, .T. ) .Or.;
					IIf(lQbrVei, aDadosCTC[nCntFor+1][36] + aDadosCTC[nCntFor+1][15] <> cCIOTPer + cCodVei,.F.)))
					//-- Posiciona no SA2 e verifica a Filial de Debito do Fornecedor
					TMSA250SC7(cCodForn,cLojForn,aDadosCTC[nCntFor][4],aDadosCTC[nCntFor][5],aDadosCTC[nCntFor][6],aDadosCTC[nCntFor][9],aMsgErr,aVisErr,nValFrete)

					//-- Gera os Titulos de Adiantamento tipo 'NDF'; Os Titulos de Adiantamento tipo 'PA' serao gerados 
					//-- pelo Complemento de Viagem
					If lGerTit
						For nX := 1 To Len(aAdtoNDF)
							lRet := TMSA250SE2AD(3,	aAdtoNDF[nX][6],aAdtoNDF[nX][7],cParcela,aAdtoNDF[nX][3],aAdtoNDF[nX][4],;
													aAdtoNDF[nX][1],aAdtoNDF[nX][2],cNatuDeb,aAdtoNDF[nX][8],cTipAdtoNDF,aAdtoNDF[nX][5], cSeekSDG)
						Next
					EndIf

					If cTipUso == "1"  //--TMS
						If cGerTitCont == "1" //--Gera Titulo a Pagar
							lRet := TMA250SE2(	'DTY',nOpcx,.F.,0,nValFrete,nValPedag,nTotValAdi,cFilDeb,cTipDeb,cPrefAnt,;
													cCondPag,aMsgErr,cFilOri,cViagem,cContrat,cCreAdi,cLojCre,cCodForn,cLojForn,cCodFav,cLojFav,;
														0,0,0,nValISS,lGerTitAdi,lEmptyTptCtc,cNatuCTC,0,0,0,cGerTitPDG,cDedPDG, nBasImp,nRetINSS, , ,aImposto,cCodOpe)
							//--Grava Recno do Saldo do Contrato (Titulo Principal)
							If lRet .And. !Empty(cCodOpe)
								Aadd(aRecSe2,SE2->(Recno()))
							EndIf
						EndIf
					EndIf

					aAdtoNDF   := {}
					nTotValAdi := 0
					nValFrete  := 0

					//-- Carrega o Array com as mensagens de Erro
					AaddMsgErr( aMsgErr, aVisErr )

				EndIf
					
			//-- Se o Fornecedor for Pessoa Fisica ou nao se deve gerar Ped. Compra, gerar UM unico titulo a pagar, 
			//-- aglutinando o valor do frete das Viagens
			ElseIf cAcao == '2'
					//-- Acumula o Valor do Frete das viagens feitas pelo fornecedor
					nValFrete += aDadosCTC[nCntFor][10]
					nValPedag += aDadosCTC[nCntFor][16]
					nValISS   += aDadosCTC[nCntFor][20]
					If aDadosCTC[nCntFor][24] <> 0
						nBasImp += aDadosCTC[nCntFor][24]
					Else
						nBasImp += aDadosCTC[nCntFor][10]
					EndIf

				If nCntFor == Len(aDadosCTC) .Or. ;
				  (nCntFor <> Len(aDadosCTC) .And.;
				   IIf(nOpcx == 4, ;
				       (aDadosCTC[nCntFor+1][1]+aDadosCTC[nCntFor+1][2] <> cCodForn+cLojForn ;
				        .Or. aDadosCTC[nCntFor+1][31] <> cRotMun ;
				        .Or. IIf(lQbrVei, aDadosCTC[nCntFor+1][36] + aDadosCTC[nCntFor+1][15] <> cCIOTPer + cCodVei,.F.) ),;
				       .T. ))
					//--Se o controle de Liberacao estiver desabilitado ou a rotina a executar for a liberacao. Gera o Titulo a Pagar do Frete. 
					If !aDadosCTC[nCntFor][25]
						//-- Acumula o Valor do Frete das viagens feitas pelo fornecedor				                                         				   
						//-- Gera o Titulo a Pagar do Frete 
						//-- Se o Contrato for gerado 'Por Periodo', a funcao TMA250SE2() nao deve gerar titulo de Adiantamento,
						//-- pois os credores dos adiantamentos das viagens (DTR_CREADI) podem ser diferentes. Sendo assim, os Titulos de 
						//-- Adiantamento serao gerados atraves da 'varredura' do array aAdtoNDF, que chama a funcao TMSA250SE2AD().
						If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
							If cGerTitCont == "1" //--Gera Titulo a Pagar
								lRet := TMA250SE2(	'DTY',nOpcx,.F.,0,nValFrete,nValPedag,nTotValAdi,cFilDeb,cTipDeb,cPrefAnt,;
															cCondPag,aMsgErr,"","",cContrat,cCreAdi,cLojCre,cCodForn,cLojForn,cCodFav,cLojFav,;
															0,0,0,nValISS,lGerTitAdi,lEmptyTptCtc,cNatuCTC,0,0,0,cGerTitPDG,cDedPDG, nBasImp,nRetINSS,;
															cTipUso, cIdent, ,cCodOpe )
							EndIf
						ElseIf cTipUso == "1" //--TMS
							If cGerTitCont == "1" //--Gera Titulo a Pagar
								lRet := TMA250SE2(	'DTY',nOpcx,.F.,0,nValFrete,nValPedag,nTotValAdi,cFilDeb,cTipDeb,cPrefAnt,;
														cCondPag,aMsgErr,cFilOri,cViagem,cContrat,cCreAdi,cLojCre,cCodForn,cLojForn,cCodFav,cLojFav,;
															0,0,0,nValISS,lGerTitAdi,lEmptyTptCtc,cNatuCTC,0,0,0,cGerTitPDG,cDedPDG, nBasImp,nRetINSS, , ,aImposto,cCodOpe)
								//--Grava Recno do Saldo do Contrato (Titulo Principal)
								If lRet .And. !Empty(cCodOpe)
									Aadd(aRecSe2,SE2->(Recno()))
								EndIf
							EndIf
						EndIf

						//-- Recarrega as Perguntas da Rotina...
						If lExcSched250
							If cPerg <> "TM250A"
								Pergunte(cPerg, .F.)		//-- Recarrega as perguntas da rotina
							EndIf
						Else
							Pergunte(cPerg, .F.)		//-- Recarrega as perguntas da rotina
						EndIf
	
						If lRet
							//-- Gera os Titulos de Adiantamento tipo 'NDF'; Os Titulos de Adiantamento tipo 'PA' serao gerados
							//-- pelo Complemento de Viagem
							For nX := 1 To Len(aAdtoNDF)
								lRet := TMSA250SE2AD(	3,aAdtoNDF[nX][6],aAdtoNDF[nX][7],cParcela,aAdtoNDF[nX][3],aAdtoNDF[nX][4],;				
														aAdtoNDF[nX][1],aAdtoNDF[nX][2],cNatuDeb,aAdtoNDF[nX][8],cTipAdtoNDF, aAdtoNDF[nX][5],{},cCodOpe)
							Next
							//--Para Adiantamentos e NDF na Liberacao de Contratos, o titulo sera compensado com o saldo do contrato
							If lRet .And.aDadosCTC[nCntFor][35]                              
								If cFilOri <> cFilAnt
									cPrefOri  := TMA250GerPrf(cFilOri)
								EndIf                                                                                 
								//--CHAMA NOVA FUNCAO QUE TRARA TODOS OS PA'S E NDF'S
								DTY->(dbSetOrder(4))
								DTY->(dbSeek(xFilial("DTY")+cFilOri+cContrat))
								aRecAdiNDF := A250PsqAdi(cCodForn,cLojForn,cPrefAnt,cFilOri,cContrat,cViagem,cPrefOri,,,,DTY->DTY_TIPCTC)
								//--Efetua a compensacao do titulo de PA, exceto para contrato de complemento porque a compensação já foi realizada na geração do contrato.
								If DTY->DTY_TIPCTC <> '5' .And. !Empty(aRecAdiNDF) .And. !Empty(aRecSE2)
									MaIntBxCP(2,aRecSE2,,aRecAdiNDF,,{.T.,.F.,.F.,.F.,.F.,.F.},{ | nRecSE2, cRetorno | A250SeqBx(nRecSE2,cRetorno,DTY->DTY_FILORI,DTY->DTY_NUMCTC) })
								EndIf
							EndIf
						EndIf
                        
						nValFrete  := 0
						nTotValAdi := 0
						nValISS    := 0
						nBasImp    := 0

						aAdtoNDF   := {}
						aRecSE2    := {}
						aRecAdiNDF := {}

						//-- Carrega o Array com as mensagens de Erro
						AaddMsgErr( aMsgErr, aVisErr )
					EndIf					
					
					If cCodOpe = '02'
						If DTY->(FieldPos('DTY_TAXBAN')>0)
							If nValBan > 0
								A250TitTax(cFilOri, cViagem, cCodVei, cCodForn, cLojForn, nValBan, cContrat, nRetINSS, cCodOpe, nOpcX, lTabDFI ,cTipUso,cDocSDG,nItem)
							EndIf
						EndIf
					EndIf
					
				EndIf				
			EndIf
			//--Pedagio sera gerado na geracao do contrato independente se o MV_LIBCTC estiver ativo.
			If lRet .And. cGerTitPDG <> '2' .And. nValPedag > 0 .And. !("TMSA251" $ FunName())
				A250TitPdg(cFilOri, cViagem, cCodVei, cCodForn, cLojForn, nValPedag, cContrat, nRetINSS, cCodOpe, nOpcX, lTabDFI ,cTipUso,cDocSDG,nItem)
			EndIf
			nValPedag  := 0
			
			If !lRet
				aVisErr := {}
				Aadd( aVisErr, { STR0073, '', '' } ) // "Nenhum contrato foi gerado. "
				Aadd( aVisErr, { STR0074, '', '' } ) // "Foi localizado um problema na geração de contrato do carreteiro, favor corrigir o problema e executar a rotina novamente."
				Aadd( aVisErr, { STR0075, '', '' } ) // "Para os fornecedores que não apresentaram mensagens de erro, o contrato poderá ser gerado por viagem. "
				AaddMsgErr( aMsgErr, aVisErr )  //-- Carrega o Array com as mensagens de Erro
				If ! Empty( aVisErr )
					If lExcSched250	//--> Se execução não for via SCHEDULE apresenta tela de com erros, caso seja SCHEDULE gera log.
						For _nZ := 1 To Len(aVisErr) 
							AADD(aMsgErPa, {aVisErr[_nX,1],aVisErr[_nX,2],aVisErr[_nX,3]})
						Next
					Else
						TmsMsgErr( aVisErr )
						aVisErr := {}
					EndIf
				EndIf
				Exit
			EndIf
		EndIf
	Next
EndIf

If !lRet
	DisarmTransaction()
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250SE2 ³ Autor ³ Patricia A. Salomao     ³ Data ³ 17/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera SE2 (Contas a Pagar)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1  - Alias                                                ³±±
±±³          ³ExpN2  - Opcao Selecionada (3-Por Viagem / 4-Por Periodo)     ³±±
±±³          ³ExpL3  - Gera Contrato de Premio p/ Motorista. Esta variavel  ³±±
±±³          ³        e' passada pelo programa de Pagto de Premio (TMSA740) ³±±
±±³          ³ExpN4  - Valor do Premio do Motorista calculado pelo TMSA740  ³±±
±±³          ³ExpN5  - Valor do Frete do Carreteiro                         ³±±
±±³          ³ExpN6  - Valor do Pedagio                                     ³±±
±±³          ³ExpN7  - Total dos Adiantamentos                              ³±±
±±³          ³ExpC8  - Filial de Debito                                     ³±±
±±³          ³ExpC9  - Tipo do Titulo gerado para a Filial de Debito        ³±±
±±³          ³ExpC10 - Prefixo do Titulo                                    ³±±
±±³          ³ExpC11 - Condicao de Pagamento                                ³±±
±±³          ³ExpA12 - Array contendo as mensagens de erro                  ³±±
±±³          ³ExpC13 - Filial de Origem                                     ³±±
±±³          ³ExpC14 - No. da Viagem                                        ³±±
±±³          ³ExpC15 - No. do Contrato                                      ³±±
±±³          ³ExpC16 - Credor do Adiantamento                               ³±±
±±³          ³ExpC17 - Loja do Credor do Adiantamento                       ³±±
±±³          ³ExpC18 - Proprietario do Veiculo  (Fornecedor)                ³±±
±±³          ³ExpC19 - Loja do Proprietado do Veiculo                       ³±±
±±³          ³ExpC20 - Codigo do Favorecido                                 ³±±
±±³          ³ExpC21 - Loja do Favorecido                                   ³±±
±±³          ³ExpN22 - Valor do IRRF (@)                                    ³±±
±±³          ³ExpN23 - Valor do INSS (@)                                    ³±±
±±³          ³ExpN24 - Valor do SEST (@)                                    ³±±
±±³          ³ExpN25 - Valor do ISS  (@)                                    ³±±
±±³          ³ExpL26 - Gera Titulo de Adiantamento ?                        ³±±
±±³          ³ExpL27 - Valida se o parametro MV_TPTCTC esta vazio           ³±±
±±³          ³ExpC28 - Natureza do Titulo                                   ³±±
±±³          ³ExpN29 - Valor Retido de PIS                                  ³±±
±±³          ³ExpN30 - Valor Retido de COFINS                               ³±±
±±³          ³ExpN31 - Valor Retido de CSLL                          	    ³±±
±±³          ³ExpC32 - Gera Titulo do Pedagio ? (1=Sim/2=Nao)               ³±±
±±³          ³ExpC33 - Deduz Pedagio do Valor do Frete ? (1=Sim/2=Nao)      ³±±
±±³          ³ExpN34 - Valor Base para Calculo dos Impostos                 ³±±
±±³          ³ExpN35 - Valor do INSS Retido               					³±±
±±³          ³ExpC36 - Tipo de Uso 1=Viagem;2=Carga				  			³±±
±±³          ³ExpC37 - Identificador de Viagem ou Carga			  			³±±
±±³          ³ExpC38 - Gera Titulo do Contrato ? (1=Sim/2=Nao)              ³±±
±±³          ³ExpC39 - Operadora de Frete                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMA250SE2(	cAlias,nOpcx,lCtrPremio,nValPremio,nValFrete,nValPedag,nTotValAdi,;
  			        cFilDeb,cTipDeb,cPrefAnt,cCondPag,aMsgErr,cFilOri,cViagem,cContrat,;
			        cCreAdi,cLojCre,cCodForn,cLojForn,cCodFav,cLojFav,nValIRRF,nValINSS,;
			        nValSEST,nValISS,lGerTitAdto,lEmptyTptCtc,cNatuCTC,nValRetPIS,nValRetCOF,;
					nValRetCSL,cGerTitPDG,cDedPDG,nBasImp,nInssRet,cTipUso,cIdent,aImposto,cCodOpe)

Local lRet        := .T.
Local nItem       := 0
Local nSalFre     := 0
Local nSalDTY     := 0
Local nTotAdiNDF  := 0
Local nValor      := 0
Local nValINSSDTY := 0
Local nValIRRFDTY := 0
Local nValISSDTY  := 0
Local nValSESTDTY := 0
Local nDifINSS    := 0
Local nDifIRRF    := 0
Local nDifSEST    := 0
Local nDifISS     := 0
Local nDifPIS     := 0
Local nDifCOFI    := 0
Local nDifCSLL    := 0
Local lGerFavorec := .F.
Local cCodigo     := ''
Local cLoja       := ''
Local cTipTit     := ''
Local cFil        := ''
Local cSeek       := ''
Local cParcela    := StrZero(1, Len(SE2->E2_PARCELA))
Local cTipISS     := Alltrim(&(GetMv("MV_ISS",,'')))
Local cFornISS    := Padr( GetMV("MV_MUNIC",,''), Len(SE2->E2_FORNECE))
Local cLojISS     := PadR("00",Len(SE2->E2_LOJA))
Local cCodRet     := Alltrim(&(GetMv("MV_TMSCRET",,''))) //-- Codigo de Retencao da DIRF
Local cForINSS    := GetMV("MV_FORINSS",,"")  // Fornecedor padrao para Titulos de INSS
Local lGerAdf     := GetMV("MV_GERADF",,.F.)  // Gera Titulo de Adiantamento de Frete com valor superior ao Valor do Frete+Pedagio
Local aDados      := {}  //-- Array utilizado para informacoes de rotina automatica
Local aAreaSE2    := SE2->(GetArea())
Local lExibeLanc  := .F.
Local lOnline     := .F.
Local cLojUniao   := PadR("00",Len(SE2->E2_LOJA))
Local lTabDFI     := AliasIndic("DFI")
Local cPagamen	  := Nil
Local aAreaDTQ    := DTQ->(GetArea())
Local cTmsRIns    := GetMV("MV_TMSRINS",,"")
Local lCodIns     := SE2->(FieldPos("E2_CODINS")) > 0
Local cMv_par01   := ""
Local cMv_par02   := ""
Local cMv_par03   := ""
Local cMv_par04   := ""
Local cMv_par05   := ""
Local cMv_par06   := ""
Local cMv_par07   := ""
Local lTmsCdPg    := SuperGetMV( 'MV_TMSCDPG',, .F. ) //Considera a condição de pagamento para contrato gerado "por viagem"
Local cDirf       := ""
Local aAreaDTY    := {}
Local aAreaSED    := SED->(GetArea())
Local lFreteBase  := SuperGetMV('MV_TMSOPDG',,'1') != '2'
Local lMsBlQl	   := .F.
Local cHistory	   := NIL
Local lMostraErro := .F.
Local lRepom	 := SuperGetMV('MV_VSREPOM',,'1') == '2' .And. SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local cSeekSE2	 := ""

Private lMsHelpAuto := .T.		   
Private xCodOpe 	  := NIl

Default lGerTitAdto  := .T.
Default lEmptyTptCtc := .T. // Parametro MV_TPTCTC esta vazio
Default cNatuCTC     := ""
Default nValRetPIS   := 0
Default nValRetCOF   := 0
Default nValRetCSL   := 0
Default cGerTitPDG   := "1"
Default cDedPDG      := "2"
Default nBasImp      := 0
Default nInssRet     := 0
Default cTipUso      := IIf(lTabDFI .And. nModulo==39,"2","1")
Default cIdent       := ""
Default aImposto     := {}
Default cCodOpe      := ""
Default aMsgErr      := {}

If !Empty(cCodOpe)
	xCodOpe  := cCodOpe
	lMsBlQl  := .T.
	cHistory := TmsValField("xCodOpe",.F.,"DTR_NOMOPE")
EndIf	

If Empty(cNatuCTC) .And. lTM250Par
	cNatuCTC := ExecBlock('TM250PAR',.F.,.F.,{1})
	If ValType(cNatuCTC) <> 'C'
		cNatuCTC := Padr( GetMV("MV_NATCTC"), Len( SE2->E2_NATUREZ ) ) //-- Natureza Contrato de Carreteiro
	EndIf
ElseIf Empty(cNatuCTC)
	cNatuCTC := Padr( GetMV("MV_NATCTC"), Len( SE2->E2_NATUREZ ) ) //-- Natureza Contrato de Carreteiro
EndIf

//-- Se o contrato for gerado por Periodo:
//-- Gerar os titulos conforme a Condicao de Pagto. (Cadastro do Fornecedor)
//-- Nao fazer a Baixa por Dacao e os Controles de Filial de Debito

//-- Se o contrato for gerado por Viagem :
//-- Gerar os Titulos a Vista (Nao Verificar Condicao de Pagto do Fornecedor)


If lCtrPremio .And. nValPremio > 0
	//--Tratamento para determinar se o titulo deve
	//--compor a DIRF
	SED->(DbSetOrder(1)) //--ED_FILIAL+ED_CODIGO
	If SED->(DbSeek(xFilial("SED")+cNatuCTC))
		If (SED->(FieldPos("ED_IRRFCAR")) > 0 .And. SED->ED_IRRFCAR == "S") .Or. SED->ED_CALCIRF == "S"
			cDirf := '1' //--SIM
		EndIf
	EndIf
	
	lRet := A050ManSE2(NIL, cContrat, cPrefAnt, cTipPre, cParcela, nValPremio, 0, cCodForn, cLojForn,;
						cNatuCTC, 1, NIL, "SIGATMS", dDataBase, cHistory , dDataBase, NIL, cFilAnt, {}, NIL,;
						NIL, NIL, nInssRet, cDirf, cCodRet, , ,lMsBlQl, cCodOpe)
	If !lRet
		lMostraErro := .T.
	EndIf
	If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
		TMA250GrvSDG(cAlias,,, cCodDesCTC, nValPremio, nItem, , , cTipUso,cIdent )
	ElseIf cTipUso == "1" //--TMS
		TMA250GrvSDG(cAlias,DTQ->DTQ_FILORI, DTQ->DTQ_VIAGEM, cCodDesCTC, nValPremio, nItem)
	EndIf
	
Else
	If !lGerAdf .And. nValFrete+nValPedag < nTotValAdi
		If cTipUso == "1" //--TMS
			AAdd( aMsgErr, { STR0042 + cFilOri + '/' + cViagem, '06', "TMSA240()" } ) //"A somatoria do Valor do Frete+Valor do Pedagio e' menor que o Total dos Adiantamentos. No. da Viagem : "
		ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
			AAdd( aMsgErr, { "A somatoria do Valor do Frete+Valor do Pedagio e' menor que o Total dos Adiantamentos. Carga : " +  DAK->DAK_COD + '/' + DAK->DAK_SEQCAR, '06', "TMSA240()" } ) //"A somatoria do Valor do Frete+Valor do Pedagio e' menor que o Total dos Adiantamentos. No. da Viagem : "
		EndIf
		Return( .F. )
	Else
		If lFreteBase // Considera a base de imposto como valor do frete
			nValor := IIf(nBasImp > 0, nBasImp, nValFrete) 
		Else		
			nValor := nValFrete
		EndIf

		If cDedPDG == "1" //-- Deduz valor do Pedagio do valor da Base de Impostos (Somente para "CALCULO DOS IMPOSTOS")
			nValor :=  nValor - nValPedag
		EndIf
		If nOpcx == 3 //Por Viagem ou Carga
			//-- Tipo de contrato de Redespacho, troca os parametros do TMA250 para o TMA252
			If DTY->DTY_TIPCTC == StrZero(7, Len(DTY->DTY_TIPCTC))
				//-- Carrega o pergunte com o sexto parametro como .F., para nao carregar o profile ( perguntas do usurario),
				//-- pois a fabrica fez customizacoes onde e' gravado o conteudo de perguntes no SX1.
				Pergunte("TMA252",.F.,,,,.F.)
				cMv_par01 := mv_par01
				cMv_par02 := mv_par02
				cMv_par03 := mv_par03
				cMv_par04 := mv_par04
				cMv_par05 := mv_par05
				cMv_par06 := mv_par06
				cMv_par07 := mv_par07
				
				Pergunte("TMA250",.F.)
				Mv_par01 := DTY->DTY_VIAGEM
				Mv_par02 := DTY->DTY_VIAGEM
				Mv_par03 := cMv_par05
				Mv_par04 := cMv_par06
				Mv_par05 := 2
				Mv_par06 := cMv_par07
				Mv_par07 := 1
			EndIf
			lExibeLanc := Iif(mv_par03 == 2,.F.,.T.)
			lOnline    := Iif(mv_par06 == 2,.F.,.T.)
		ElseIf nOpcx == 4 //Por Periodo
			lExibeLanc := Iif(mv_par09 == 2,.F.,.T.)
			lOnline    := Iif(mv_par13 == 2,.F.,.T.)
		Endif
		
		//--Quando o contrato de carreteiro for por viagem, atualizo com o numero da viagem atual, pois
		//esta rotina e chamada n vezes de acordo com o numero de viagens, quando for por periodo
		//alimento com Nil pois nao pode verificar novamente a rota municipal, nao tenho mais uma viagem
		//estou fazendo apenas a ultima checagem para gerar os titulos de ISS
		If nOpcx == 3
			If cTipUso == "1" //--TMS
				cFilVge := cFilOri
				cNumVge := cViagem
			EndIf
		Else
			If cTipUso == "1" //--TMS
				cFilVge  := NIL
				cNumVge  := NIL
			EndIf
		EndIf
		
		//-- Se for OMS, obedece a condicao de pagamento do Cliente, TMS gera o contrato carreteiro a vista
		If lTmsCdPg .Or. cTipUso=="2"
			cPagamen := cCondPag
		Else
			cPagamen := IIf(nOpcx<>3, cCondPag, Nil)
		EndIf
		
		//--Tratamento para determinar se o titulo deve
		//--compor a DIRF
		SED->(DbSetOrder(1)) //--ED_FILIAL+ED_CODIGO
		If SED->(DbSeek(xFilial("SED")+cNatuCTC))
			If (SED->(FieldPos("ED_IRRFCAR")) > 0 .And. SED->ED_IRRFCAR == "S") .Or. SED->ED_CALCIRF == "S"
				cDirf := '1' //--SIM
			EndIf
		EndIf
		
		aAreaDTY := DTY->( GetArea() )
		lRet := A050ManSE2(NIL, cContrat, cPrefAnt, cTipCTC, cParcela, nValor, 0, cCodForn, cLojForn,;
								cNatuCTC, 1, cPagamen , "SIGATMS", dDataBase, cHistory , IIf(nOpcx<>3 .Or. lTmsCdPg, NIL, dDataBase),,; 
							cFilAnt, {}, lExibeLanc, lOnline, NIL, nInssRet, cDirf, cCodRet,aImposto, nBasImp,lMsBLQL,cCodOpe)
		If !lRet
			lMostraErro := .T.
		EndIf
		RestArea( aAreaDTY ) 
		
	EndIf
EndIf

//-- Se Nao for Contrato de Premio
If !lCtrPremio .And. lRet
	If !lRepom
		cSeekSE2 := xFilial('SE2')+cCodForn+cLojForn+cPrefAnt+cContrat
	Else
		cSeekSE2 := xFilial('SE2')+cCodForn+cLojForn+cPrefAnt+cContrat+cParcela+cTipCTC
	EndIf
	//-- Posiciona no Titulo Principal
	SE2->(dbSetOrder(6))
	If SE2->( DbSeeK( cSeekSE2 ) )
		aAreaSE2 := SE2->(GetArea())
		RecLock("SE2", .F.)
		If cDedPDG == "1" //-- Deduz valor do Pedagio do valor do frete Somente para "CALCULO DOS IMPOSTOS"
			SE2->E2_VALOR  += nValPedag
			SE2->E2_SALDO  += nValPedag
			SE2->E2_VLCRUZ += nValPedag
		EndIf
		SE2->( MsUnlock() )
		//-- Se o Financeiro calculou ISS e existir no Contrato gerado, somente Viagens com documentos diferentes
		//-- de 'NF de Servico', o ISS do Titulo Principal sera' zerado e o Titulo de ISS sera' deletado,
		//-- caracterizando assim, que o ISS somente sera'  cobrado em transportes municipais
		If nValISS == 0 .And. SE2->E2_ISS > 0
			//-- Zera o Valor do ISS do Titulo Principal
			RecLock('SE2',.F.)
			SE2->E2_VALOR  += SE2->E2_ISS
			SE2->E2_SALDO  += SE2->E2_ISS
			SE2->E2_VLCRUZ += SE2->E2_ISS
			SE2->E2_ISS    := 0
			MsUnLock()
		ElseIf nValIss > 0
			RecLock('SE2',.F.)
			nValor := SE2->E2_VALOR
			//-- Subtrai do Titulo Principal o Valor do ISS calculado pelo Contrato de Carreteiro e soma o Valor do ISS
			//-- calculado pelo financeiro; Isto porque, um unico contrato pode conter viagens que geraram ISS
			//-- e viagens que nao geraram ISS; Neste caso, o valor do ISS do Contrato, nao vai bater com o Valor do
			//-- ISS calculado pelo financeiro
			If SE2->E2_ISS > 0
				//-- Devolve ao Valor/Saldo do Titulo o valor do ISS calculado pelo financeiro, e subtrai o valor do ISS
				//-- calculado pelo Contrato
				SE2->E2_VALOR  := (nValor + SE2->E2_ISS) - nValISS
				SE2->E2_SALDO  := (nValor + SE2->E2_ISS) - nValISS
				SE2->E2_VLCRUZ := (nValor + SE2->E2_ISS) - nValISS
				SE2->E2_ISS    := nValIss
				SE2->(MsUnLock())
			EndIf
			//-- Atualiza o Valor do Titulo de ISS com o Valor do ISS do Contrato
			If SE2->(MsSeek(xFilial('SE2')+cFornISS+cLojISS+cPrefAnt+cContrat+cParcela+cTipISS))
				RecLock("SE2", .F.)
				SE2->E2_VALOR  := nValISS
				SE2->E2_SALDO  := nValISS
				SE2->E2_VLCRUZ := nValISS
				MsUnLock()
			EndIf
		EndIf
		// Atualiza o Valor do SEST, somente se o valor do titulo for igual ao valor do contrato no TMS, sem os demais impostos.
		nValSEST := M->E2_SEST				
		If nValSEST > 0 .AND. SE2->E2_VALOR = nValFrete - (SE2->E2_IRRF+SE2->E2_INSS+SE2->E2_ISS)
			RecLock("SE2", .F.)
			SE2->E2_VALOR  -= nValSEST
			SE2->E2_SALDO  -= nValSEST
			SE2->E2_VLCRUZ -= nValSEST
			MsUnLock()
		EndIf
		RestArea(aAreaSE2)
		nSalFre  := nValFrete - (SE2->E2_IRRF+SE2->E2_INSS+SE2->E2_SEST+SE2->E2_ISS)
		nValIRRF := SE2->E2_IRRF
		nValINSS := SE2->E2_INSS
		nValISS  := SE2->E2_ISS
		nValRetPIS := SE2->E2_VRETPIS
		nValRetCOF := SE2->E2_VRETCOF
		nValRetCSL := SE2->E2_VRETCSL
	EndIf
	
	//-- Verifica se houve diferenca de arredondamento entre os impostos gravados no SE2 e no DTY
	If nOpcx == 3
		//--Por viagem: Replica o valores dos impostos no DTY
		aAreaDTY := DTY->( GetArea() )
		DTY->( DbSetOrder(4) )
		If DTY->(DbSeek(cSeek:=xFilial('DTY')+cFilOri+cContrat))
			RecLock("DTY",.F.)
			DTY->DTY_IRRF := nValIRRF
			DTY->DTY_INSS := nValINSS
			DTY->DTY_SEST := nValSEST
			DTY->DTY_ISS  := nValISS
			DTY->( MsUnLock() )
		EndIf
		RestArea( aAreaDTY )
	ElseIf nOpcx == 4
		
		aAreaDTY := DTY->( GetArea() )
		
		DTY->(dbSetOrder(4))
		If DTY->(DbSeek(cSeek:=xFilial('DTY')+cFilOri+cContrat))
			//-- Por Periodo: Rateia o valor o IRRF em Todas as viagens
			Do While !DTY->(Eof()) .And. DTY->(DTY_FILIAL+DTY_FILORI+DTY_NUMCTC) == cSeek
				RecLock("DTY",.F.)
				If nValIRRF > 0
					DTY->DTY_IRRF := ((DTY->DTY_VALFRE * nValIRRF)/nValFrete)
				EndIf
				If nValINSS > 0
					DTY->DTY_INSS := ((DTY->DTY_VALFRE * nValINSS)/nValFrete)
				EndIf
				If nValSEST > 0
					DTY->DTY_SEST := ((DTY->DTY_VALFRE * nValSEST)/nValFrete)
				EndIf
				If nValISS > 0
					DTY->DTY_ISS := ((DTY->DTY_VALFRE * nValISS)/nValFrete)
				EndIf
				DTY->( MsUnlock() )
				
				nValINSSDTY += DTY->DTY_INSS
				nValIRRFDTY += DTY->DTY_IRRF
				nValSESTDTY += DTY->DTY_SEST
				nValISSDTY  += DTY->DTY_ISS
				DTY->(dbSkip())
			EndDo
		EndIf
		
		RestArea( aAreaDTY )
		
		//-- Diferenca do valor do INSS do SE2 com relacao ao DTY
		If nValINSS <> nValINSSDTY
			nDifINSS := nValINSS - nValINSSDTY
		EndIf
		
		//-- Diferenca do valor do IRRF do SE2 com relacao ao DTY
		If nValIRRF <> nValIRRFDTY
			nDifIRRF := nValIRRF - nValIRRFDTY
		EndIf
		
		//-- Diferenca do valor do SEST do SE2 com relacao ao DTY
		If nValSEST <> nValSESTDTY
			nDifSEST := nValSEST - nValSESTDTY
		EndIf
		
		//-- Diferenca do valor do ISS do SE2 com relacao ao DTY
		If nValISS <> nValISSDTY
			nDifISS := nValISS - nValISSDTY
		EndIf
		
		//-- Soma nos impostos do contrato de carreteiro a diferenca de arredondamento
		//-- no primeiro contrato que tenha o valor do imposto
		If ( nDifINSS <> 0 .Or. nDifIRRF <> 0 .Or. nDifSEST <> 0 .Or. nDifISS <> 0 ) .Or. ;
			( nValRetPIS + nValRetCof + nValRetCSL ) > 0
			
			DTY->(dbSetOrder(4))
			DTY->(MsSeek(cSeek:=xFilial('DTY')+cFilOri+cContrat))
			Do While !DTY->(Eof()) .And. DTY->(DTY_FILIAL+DTY_FILORI+DTY_NUMCTC) == cSeek
				RecLock('DTY',.F.)
				If nDifINSS <> 0 .And. DTY->DTY_INSS > 0
					DTY->DTY_INSS += nDifINSS
					nDifINSS := 0
				EndIf
				If nDifIRRF <> 0 .And. DTY->DTY_IRRF > 0
					DTY->DTY_IRRF += nDifIRRF
					nDifIRRF := 0
				EndIf
				If nDifSEST <> 0 .And. DTY->DTY_SEST > 0
					DTY->DTY_SEST += nDifSEST
					nDifSEST := 0
				EndIf
				If nDifISS <> 0 .And. DTY->DTY_ISS > 0
					DTY->DTY_ISS  += nDifISS
					nDifISS := 0
				EndIf
				
				nSalDTY := DTY->(DTY_VALFRE - DTY_IRRF - DTY_SEST - DTY_INSS - DTY_ISS)
				If nValRetPIS > 0 .And. nSalDTY > 0
					If nSalDTY > nValRetPIS
						DTY->DTY_PIS += nValRetPIS
						nValRetPIS   := 0
					Else
						DTY->DTY_PIS += nSalDTY
						nValRetPIS   -= nSalDTY
					EndIf
				EndIf
				
				nSalDTY := DTY->(DTY_VALFRE - DTY_IRRF - DTY_SEST - DTY_INSS - DTY_ISS - DTY_PIS)
				If nValRetCOF > 0 .And. nSalDTY > 0
					If nSalDTY > nValRetCOF
						DTY->DTY_COFINS += nValRetCOF
						nValRetCOF      := 0
					Else
						DTY->DTY_COFINS += nSalDTY
						nValRetCOF      -= nSalDTY
					EndIf
				EndIf
				
				nSalDTY := DTY->(DTY_VALFRE - DTY_IRRF - DTY_SEST - DTY_INSS - DTY_ISS - DTY_PIS - DTY_COFINS)
				If nValRetCSL > 0 .And. nSalDTY > 0
					If nSalDTY > nValRetCSL
						DTY->DTY_CSLL += nValRetCSL
						nValRetCSL    := 0
					Else
						DTY->DTY_CSLL += nSalDTY
						nValRetCSL    -= nSalDTY
					EndIf
				EndIf
				DTY->( MsUnLock() )
				
				If (nDifINSS+nDifIRRF+nDifSEST+nDifISS) <> 0 .Or. (nValRetPIS+nValRetCof+nValRetCSL) > 0
					DTY->(dbSkip())
				Else
					Exit
				EndIf
			EndDo
		EndIf
	EndIf

	
	If lRet
		//-- Gera Contas a Pagar dos Adiantamentos
		If lGerTitAdto
			If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
				TMSA250Adto(nOpcx,,,cPrefAnt,,cCreAdi,cLojCre,cCodForn,cLojForn,cNatuDeb,cCondPag,@nTotAdiNDF,DTY->DTY_CODVEI,cContrat,cTipUso,cIdent)
			ElseIf cTipUso == "1" //--TMS
				TMSA250Adto(nOpcx,cFilOri,cViagem,cPrefAnt,,cCreAdi,cLojCre,cCodForn,cLojForn,cNatuDeb,cCondPag,@nTotAdiNDF,DTR->DTR_CODVEI,cContrat,,,cCodOpe)
			EndIf
		EndIf
		
		//-- Localiza Titulos de Taxa (IR / PIS/ COFINS / ...)
		SE2->(dbSetOrder(6))
		If SE2->(MsSeek(cSeek:=xFilial('SE2')+Padr(cUniao,Len(SE2->E2_FORNECE))+cLojUniao+cPrefAnt+cContrat) )
			Do While !SE2->(Eof()) .And. SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == cSeek
				If SE2->E2_TIPO == Padr( "TX", Len( SE2->E2_TIPO ) )
					RecLock("SE2",.F.)
					SE2->E2_CODRET := cCodRet
					SE2->E2_DIRF := '1' // Altera o Valor do campo, para que a rotina de geracao de DIRF localize este titulo.
					SE2->(MsUnLock())
				EndIf
				SE2->(dbSkip())
			EndDo
		EndIf
		
		//-- Localiza Titulo de INSS
		If SE2->(MsSeek(cSeek:=xFilial('SE2')+Padr(cForINSS,Len(SE2->E2_FORNECE))+cLojUniao+cPrefAnt+cContrat) )
			Do While !SE2->(Eof()) .And. SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == cSeek
				If SE2->E2_TIPO == Padr( "INS", Len( SE2->E2_TIPO ) )
					RecLock("SE2",.F.)
					IF lCodIns .And. !Empty(cTmsRIns)
						SE2->E2_CODINS := cTmsRIns
					EndIf
					SE2->E2_CODRET	:= cCodRet
					SE2->E2_DIRF	:= '1' // Altera o Valor do campo, para que a rotina de geracao de DIRF localize este titulo.
					SE2->(MsUnLock())
				EndIf
				SE2->(dbSkip())
			EndDo
		EndIf
		
		RestArea(aAreaSE2)
		
		//-- Se o codigo do Favorecido for diferente do codigo do proprietario do veiculo,
		//-- Gerar o titulo do saldo para o Favorecido.
		If !Empty(cCodFav+cLojFav) .And. (cCodFav+cLojFav != cCodForn+cLojForn)
			lGerFavorec := .T.
			cCodigo     := cCodFav
			cLoja       := cLojFav
		Else
			cCodigo     := cCodForn
			cLoja       := cLojForn
		EndIf
		
		cTipTit := If(cFilDeb <> cFilAnt .And. lEmptyTptCTC, cTipDeb, cTipCTC)
		cFil    := If(cFilDeb <> cFilAnt,cFilDeb,cFilAnt)
		//-- Se o parametro MV_TPTCTC estiver preenchido e a filial corrente for diferente da filial de debito nao permitira a geracao do titulo e do contrato
		//-- para evitar que o titulo fique 'perdido' no finaceiro.
		//-- Se o parametro MV_TPTCTC estiver preenchido, o programa nao ira' gerar Titulo para a Filial de Debito.
		//-- Isto e' feito para evitar duplicidade de Titulos na Base ... Se o usuario quiser utilizar o conceito
		//-- de Filial de Debito, devera' deixar o sistema gerar o Tipo do Titulo, ou seja, o tipo do Titulo devera'
		//-- ser : 'C'+cFilAnt 
		If lRet .And. (( lEmptyTptCTC .And. cFilDeb <> cFilAnt ) .Or. lGerFavorec)
			SED->(dbSetOrder(1))
			If SED->(MsSeek(xFilial("SED")+cNatuDeb)) .And. SED->ED_CALCIRF == 'S'
				AAdd( aMsgErr, { STR0041 + cPrefAnt + '/' + cContrat + STR0017 + cNatuDeb, '07', "" } ) //"Nao foi gerado Titulo a Pagar para a Filial de Debito. A Natureza do Titulo " ### "esta configurada para gerar IRRF. Natureza"
			ElseIf nSalFre > 0
				If nOpcx == 3 //Por Viagem
					lExibeLanc := Iif(mv_par03 == 2,.F.,.T.)
					lOnline    := Iif(mv_par06 == 2,.F.,.T.)
				ElseIf nOpcx == 4 //Por Periodo
					lExibeLanc := Iif(mv_par09 == 2,.F.,.T.)
					lOnline    := Iif(mv_par13 == 2,.F.,.T.)
				Endif
				//-- Baixar o Titulo do Frete como Dacao
				If TMA250BaiTit(cPrefAnt, cParcela, cTipCTC, cContrat, cCodForn, cLojForn, lExibeLanc, lOnline)
					//-- Verifica o Prefixo do Titulo
					cPrefDeb := TMA250GerPrf(cFil)
					//-- Gerar o Titulo para a Filial de Debito com o Saldo do Frete
					If A050ManSE2(,cContrat,cPrefDeb,cTipTit,cParcela,nSalFre,0,cCodigo,cLoja,cNatuDeb,1,cPagamen,"SIGATMS",dDataBase, cHistory , dDataBase, , cFil , {},lExibeLanc,lOnline,,nInssRet,,,,,lMsBLQL,cCodOpe)
						//-- Atualiza o Campo E2_FILIAL com o conteudo da Filial de Debito
						TMA250AtuFil(cCodigo,cLoja,cPrefDeb,cContrat,cFil)
					Else
						lRet := .F.
						lMostraErro := .T.
					EndIf
				Else
					lRet := .F.
					lMostraErro := .T.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

If !lRet
	If lMostraErro
		MostraErro()
	EndIf
	DisarmTransaction()
EndIf
   
RestArea(aAreaDTQ)
RestArea(aAreaSED)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250PGR³ Autor ³ Guilherme R. Gaiofatto³ Data ³ 22/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se cliente paga pedagio, usando Operadora X Frota  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Filial Origem                                       ³±±
±±³          ³ExpC2 - Codigo da Viagem                                    ³±±
±±³          ³ExpC3 - Codigo do Veiculo                                   ³±±
±±³          ³ExpC2 - Codigo da Operadora                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/

Function TMSA250PGR(cFilOri,cViagem,cCodVei,cCodOper)  

Local aArea 	:= GetArea()
Local aAreaDUD	:= DUD->(GetArea()) 
Local aAreaDT6	:= DT6->(GetArea())  
Local aAreaDUO	:= DUO->(GetArea()) 
Local aAreaSDG	:= SDG->(GetArea())
Local nCont     := 0
Local lCalPdg 	:= .T.
Local aDocViag	:= {}
Local aCliDev	:= {}
Local cDesPdg	:= SuperGetMV('MV_DESPDG',,'')
Local lRepom 	:= SuperGetMV('MV_TMSOPDG',,'0') == '2' .And. SuperGetMV('MV_VSREPOM',,'1') == '2'

Default cFilOri	:= cFilAnt
Default cViagem	:= ''   
Default cCodVei	:= ''
Default cCodOper := ''

If lRepom .And. cCodOper == '01' // Verificação valida apenas para a versao 2 da Repom e se possui uma operadora.
	DUD->(DbSetOrder(2)) //-- Posiciona no Movimento de Viagem paradmina obter codigo dos Documentos da viagem
	If DUD->(DbSeek(cSeek:=xFilial("DUD")+cFilOri+cViagem))  
		Do While DUD->(!EoF()) .And. DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == cSeek  
	   	   If DUD->DUD_STATUS <> StrZero(9, Len(DUD->DUD_STATUS))
	   	   		Aadd(aDocViag,{DUD->DUD_FILDOC,DUD->DUD_DOC,DUD->DUD_SERIE})
	   	   	EndIf 
	   	   	DUD->(dbSkip())
	 	EndDo
	EndIf  
	
	DT6->(DbSetOrder(1)) //-- Posiciona no Doc. de Viagem para obter os Devedores
	If !Empty(aDocViag) 
	   For nCont := 1 to Len(aDocViag)
	   	   If DT6->(DbSeek(xFilial("DT6")+aDocViag[nCont][1]+aDocViag[nCont][2]+aDocViag[nCont][3])) 
	   	   		Aadd(aCliDev,{DT6->DT6_CLIDEV,DT6->DT6_LOJDEV}) 
	   	   EndIF
	   next
	EndIf 
	
	DUO->(DbSetOrder(1)) //-- Posiciona no Perfil do Cliente
	If !Empty(aCliDev) 
	   For nCont := 1 to Len(aCliDev)
	   	  	If DUO->(DbSeek(xFilial("DUO")+aCliDev[nCont][1]+aCliDev[nCont][2])) .And. DUO->(FieldPos("DUO_PGPEDG")) > 0
	   	    	If DUO->DUO_PGPEDG = '1' //-- Se algum cliente pagar pedagio
	   	    		lCalPdg := .F.      //-- ele nao sera pago pela Repom
	   	    	EndIF
	   	    EndIF	
	   Next
	EndIf  
	
	SDG->(DbSetOrder(5))  //-- se ja existe uma movimentacao de custo para ele, significa que ja foi gerado e baixado no SE2
	SDG->(DbSeek(xFilial("SDG")+cFilOri+cViagem+cCodVei))  
	While SDG->(!Eof()) .And. SDG->DG_FILIAL == xFilial('SDG') .And. SDG->DG_FILORI == cFilOri .And. SDG->DG_VIAGEM == cViagem .And.  SDG->DG_CODVEI == cCodVei
		If AllTrim(SDG->DG_CODDES) == AllTrim(cDesPdg) 
			lCalPdg := .F. 
			EXIT
	   	EndIF  
 		SDG->(dbSkip()) 	
   	Enddo 	

EndIf

RestArea( aArea )
RestArea( aAreaDUD )
RestArea( aAreaDT6 ) 
RestArea( aAreaDUO ) 
RestArea( aAreaSDG ) 

Return lCalPdg                   

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Adt³ Autor ³ Patricia A. Salomao   ³ Data ³ 20/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Varre todas despesas de adiantamento da Viagem gerando Titu ³±±
±±³          ³lo a Pagar para as despesas Tipo 'NDF' (que NAO movimentam  ³±±
±±³          ³financeiro)                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada (3-Por Viagem/4-Por Periodo)      ³±±
±±³          ³ExpC2 - Filial de Origem                                    ³±±
±±³          ³ExpC3 - Viagem                                              ³±±
±±³          ³ExpC4 - Prefixo do Titulo                                   ³±±
±±³          ³ExpC5 - Parcela do Titulo                                   ³±±
±±³          ³ExpC6 - Credor do Adiantamento                              ³±±
±±³          ³ExpC7 - Loja do Credo                                       ³±±
±±³          ³ExpC8 - Fornecedor                                          ³±±
±±³          ³ExpC9 - Loja do Fornecedor                                  ³±±
±±³          ³ExpC10- Natureza do Titulo                                  ³±±
±±³          ³ExpC11- Condicao de Pagamento                               ³±±
±±³          ³ExpN12 - Valor Total dos Adiantamentos tipo 'NDF' (@)       ³±±
±±³          ³ExpC13- Codigo do Veiculo                                   ³±±
±±³          ³ExpC14- Numero do Contrato                                  ³±±
±±³          ³ExpC15- Tipo de Uso - 1=Viagem;2=Carga                      ³±±
±±³          ³ExpC16- Identificador de Viagem                             ³±±
±±³          ³ExpC17- Codigo do Operador                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Function TMSA250Adto(nOpcx,cFilOri,cViagem,cPrefAnt,cParcela,cCreAdi,cLojCre,;
cCodForn,cLojForn,cNatuDeb,cCondPag,nTotAdiNDF,;
								 	 cCodVei,cContrat,cTipUso,cIdent,cCodOpe)

Local cTipAdtoNDF := Padr( "NDF", Len( SE2->E2_TIPO ) ) // Gera Titulo de Adiantamento do Tipo "NDF"
Local cSeekSDG    := ""
Local bWhileSDG   := {||.T.}
Local lTabDFI     := AliasIndic("DFI")

Default cParcela  := StrZero(1, Len(SE2->E2_PARCELA))
Default cCodVei   := ''
Default cFilOri   := ''
Default cViagem   := ''
Default cTipUso   := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Default cIdent    := ''
Default cCodOpe   := ''

//-- Varre o SDG da Viagem para gerar Titulos das despesas tipo 'NDF' (que NAO movimentam Financeiro)
//-- Os Titulos das Despesas do Tipo 'PA' sao gerados no Complemento de Viagem
nTotAdiNDF := 0
If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
	SDG->(dbSetOrder(8))
	cSeekSDG  := xFilial("SDG")+cTipUso+cIdent+cCodVei
	bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_TIPUSO+DG_IDENT+DG_CODVEI) == cSeekSDG }
ElseIf ctipUso == "1" //--TMS
	SDG->(dbSetOrder(5))
	cSeekSDG  := xFilial("SDG")+cFilOri+cViagem+cCodVei
	bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_FILORI+DG_VIAGEM+DG_CODVEI) == cSeekSDG }
EndIf

If SDG->(dbSeek(cSeekSDG))
	While Eval(bWhileSDG)
		If Empty(SDG->DG_BANCO) .And. SDG->DG_ORIGEM <> 'DTY'
			If SDG->(FieldPos('DG_NUMCTC')>0 )
				If Empty(SDG->DG_NUMCTC)
					nTotAdiNDF += SDG->DG_VALCOB
				EndIf
			Else
				nTotAdiNDF += SDG->DG_VALCOB
			EndIf
		EndIf
		SDG->(dbSkip())
	EndDo
EndIf

//-- Gera Titulos a Pagar de Adiantamento Tipo 'NDF'
If nTotAdiNDF > 0
	TMSA250SE2AD(nOpcx,cContrat,cPrefAnt,cParcela,;
	cCreAdi,cLojCre,cCodForn,cLojForn,cNatuDeb,cCondPag,;
					cTipAdtoNDF, nTotAdiNDF, cSeekSDG,cCodOpe)
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250SE2³ Autor ³ Patricia A. Salomao   ³ Data ³ 20/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera os Titulos de Adiantamento                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada (3-Por Viagem/4-Por Periodo)      ³±±
±±³          ³ExpC1 - No. Contrato                                        ³±±
±±³          ³ExpC2 - Prefixo do Titulo                                   ³±±
±±³          ³ExpC3 - Parcela do Titulo                                   ³±±
±±³          ³ExpC4 - Credor do Adiantamento                              ³±±
±±³          ³ExpC5 - Loja do Credor                                      ³±±
±±³          ³ExpC6 - Fornecedor                                          ³±±
±±³          ³ExpC7 - Loja do Fornecedor                                  ³±±
±±³          ³ExpC8 - Natureza do Titulo                                  ³±±
±±³          ³ExpC9 - Condicao de Pagamento                               ³±±
±±³          ³ExpC10- Tipo do Adiantamento (PA / NDF)                     ³±±
±±³          ³ExpN2 - Valor do Adiantamento                               ³±±
±±³          ³ExpC2 - Chave de pesquisa da tabela de Adiantamentos        ³±±
±±³          ³ExpC11- Codigo do Operador	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TMSA250SE2AD(nOpcx,cContrat,cPrefAnt,cParcela,;
cCreAdi,cLojCre,cCodForn,cLojForn,cNatuDeb,cCondPag,;
							cTipAdto,nTotValAdi,cSeekSDG,cCodOpe)
Local lExibeLanc := .F.
Local lOnline    := .F.
Local lRet       := .T.
Local lTabDFI    := AliasIndic("DFI")
Local cTipUso    := Iif(!lTabDFI .Or. nModulo==43,"1","2")
Local aAreaDTY   := DTY->(GetArea())
Local bWhileSDG  := {||.T.}
Local lTmsCdPg   := SuperGetMV( 'MV_TMSCDPG',, .F. ) //Considera a condição de pagamento para contrato gerado "por viagem"
Local cCodRet    := Alltrim(&(GetMv("MV_TMSCRET",,''))) //-- Codigo de Retencao da DIRF
Local cDirf      := ''
Local aAreaSED   := SED->(GetArea())
Local lMsBlQl	 := .F.
Local cHistory	 := ""

Default cSeekSDG := ""
Default cCodOpe	 := ""

If !Empty(cCodOpe)
	xCodOpe  := cCodOpe
	lMsBlQl  := .T.
	cHistory := TmsValField("xCodOpe",.F.,"DTR_NOMOPE")
EndIf	

If nOpcx == 3 //Por Viagem
	Pergunte("TMA250",.F.)
	lExibeLanc := Iif(mv_par03 == 2,.F.,.T.)
	lOnline    := Iif(mv_par06 == 2,.F.,.T.)
ElseIf nOpcx == 4 //Por Periodo
	If !lExcSched250
		Pergunte("TM250A",.F.)
	EndIf
	lExibeLanc := Iif(mv_par09 == 2,.F.,.T.)
	lOnline    := Iif(mv_par13 == 2,.F.,.T.)
Endif

//--Tratamento para determinar se o titulo deve
//--compor a DIRF
SED->(DbSetOrder(1)) //--ED_FILIAL+ED_CODIGO
If SED->(DbSeek(xFilial("SED")+cNatuCTC))
	If (SED->(FieldPos("ED_IRRFCAR")) > 0 .And. SED->ED_IRRFCAR == "S") .Or. SED->ED_CALCIRF == "S"
		cDirf := '1' //--SIM
	EndIf
EndIf

//-- Se o Credor do Adiantamento nao for o proprietario do veiculo
If cTipUso == "1" //--TMS
	If !Empty(cCreAdi+cLojCre) .And. cCreAdi+cLojCre <> cCodForn+cLojForn
		lRet := A050ManSE2(NIL, cContrat, cPrefAnt, cTipCTC, cParcela, nTotValAdi, 0, cCreAdi, cLojCre,;
							cNatuDeb, 1, IIf(nOpcx<>3 .Or. lTmsCdPg, cCondPag, Nil), "SIGATMS", dDataBase,;
							cHistory, IIf(nOpcx<>3 .Or. lTmsCdPg, Nil, dDataBase), NIL, cFilAnt, {}, lExibeLanc,;
							lOnline, NIL, NIL, cDirf, cCodRet,,,lMsBLQL,cCodOpe)																
	Else
		lRet := A050ManSE2(NIL, cContrat, cPrefAnt, cTipAdto, cParcela, nTotValAdi, 0, cCodForn, cLojForn,;
							cNatuDeb, 1, IIf(nOpcx<>3 .Or. lTmsCdPg, cCondPag, Nil), "SIGATMS", dDataBase,;
							cHistory, IIf(nOpcx<>3 .Or. lTmsCdPg, Nil, dDataBase), NIL, cFilAnt, {}, lExibeLanc,;
							lOnline, NIL, NIL, cDirf, cCodRet,,,lMsBLQL,cCodOpe)
	EndIf
	
ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
	lRet := A050ManSE2(NIL, cContrat, cPrefAnt, cTipAdto, cParcela, nTotValAdi, 0, cCodForn, cLojForn,;
						cNatuDeb, 1, IIf(nOpcx<>3 .Or. lTmsCdPg, cCondPag, Nil), "SIGATMS", dDataBase,;
						cHistory, IIf(nOpcx<>3 .Or. lTmsCdPg, Nil, dDataBase), NIL, cFilAnt, {}, lExibeLanc,;
						lOnline, NIL, NIL, cDirf, cCodRet)
EndIf

If lRet .And. nTotValAdi > 0
	
	DTY->(DbSetOrder(1))
	DTY->(MsSeek(xFilial("DTY")+cContrat))
	
	If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
		SDG->(dbSetOrder(8))
		cSeekSDG  := xFilial("SDG")+cTipUso+DTY->DTY_IDENT+DTY->DTY_CODVEI
		bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_TIPUSO+DG_IDENT+DG_CODVEI) == cSeekSDG }
	ElseIf cTipUso == "1" //--TMS
		SDG->(dbSetOrder(5))
		cSeekSDG  := xFilial("SDG")+DTY->DTY_FILORI+DTY->DTY_VIAGEM+DTY->DTY_CODVEI
		bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_FILORI+DG_VIAGEM+DG_CODVEI) == cSeekSDG }
	EndIf
	
	If SDG->(dbSeek(cSeekSDG))
		While Eval(bWhileSDG)
			If Empty(SDG->DG_BANCO) .And. (SDG->DG_ORIGEM <> 'DTY' .Or. Left(FunName(),7) == "TMSA251")
				If SDG->(FieldPos('DG_NUMCTC')) > 0
					If Empty(SDG->DG_NUMCTC)
						Reclock("SDG",.F.)
						SDG->DG_NUMCTC := cContrat
						SDG->( MsUnlock() )
					EndIf		      	   		   	
		   		EndIf			
				//Efetua baixa do movimento de transporte.
				TMSA070Bx("1",SDG->DG_NUMSEQ,SDG->DG_FILORI,SDG->DG_VIAGEM,SDG->DG_CODVEI,,,SDG->DG_VALCOB,,"")
			EndIf
			SDG->(dbSkip())
		EndDo
	EndIf
EndIf

RestArea(aAreaDTY)
Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250SC7³ Autor ³ Patricia A. Salomao   ³ Data ³ 17/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera Pedido de Compra                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1-Cod. do Fornecedor                                    ³±±
±±³          ³ExpC2-Loja do Fornecedor                                    ³±±
±±³          ³ExpC3-Contato do Fornecedor                                 ³±±
±±³          ³ExpC4-Filial de Debito do Fornecedor                        ³±±
±±³          ³ExpC5-Cond. de Pagamento do Fornecedor                      ³±±
±±³          ³ExpC6-Numero do Contrato                                    ³±±
±±³          ³ExpA1-Vetor para adicionar mensagens de erro                ³±±
±±³          ³ExpA2-Vetor contendo todas as mensagens de erro             ³±±
±±³          ³ExpC7-Valor Total do Frete de todas as viagens do Fornecedor³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TMSA250SC7(cCodForn,cLojForn,cContato,cFilDeb,cCondPag,cNumCTC,aMsgErr,aVisErr,nValFrete)

Local aCab    :={}
Local aItem   :={}
Local aArea   :=GetArea()
Local cCodPro := '' //--Pessoa Fisica(MV_PRDCTF),Juridica(MV_PRDCTC).
Local cSeek   := ''
Local cNumPC  := ''
Local nQuant  := 1
Local cTXTLG250 := ""

Private lMsErroAuto := .F.

SA2->(DbSetOrder(1))
If SA2->(MsSeek(xFilial('SA2')+cCodForn+cLojForn))
	If SA2->A2_TIPO == 'F' 
		cCodPro := GetMV('MV_PRDCTF',,'') //--Parametro (Produto utilizado para gerar pedido de compras e contrato de carreteiro pessoa fisica)
	Else 
		cCodPro := GetMV('MV_PRDCTC',,'') //--Parametro (Produto utilizado para gerar pedido de compras e contrato de carreteiro pessoa Juridica).
	EndIf
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
	If !lExcSched250	
		Help("",1,"TMSA25012",," SIGACUS.PRW",1,28) //"Atualizar patch do programa SIGACUS.PRW"
	Else
		cTXTLG250 	:= STR0196 //--> "Atualizar patch do programa SIGACUS.PRW"
		AADMsgTMS250(cTXTLG250,"TMSA250") 
	EndIf
	Return
EndIf
If !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20050512)
	If !lExcSched250
		Help("",1,"TMSA25012",," SIGACUSA.PRX",1,28) //"Atualizar patch do programa SIGACUSA.PRX"
	Else
		cTXTLG250 	:= STR0197 //-->  "Atualizar patch do programa SIGACUSA.PRX"
		AADMsgTMS250(cTXTLG250,"TMSA250") 
	EndIf
	Return
EndIf
If !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
	If !lExcSched250
		Help("",1,"TMSA25012",," SIGACUSB.PRX",1,28) //"Atualizar patch do programa SIGACUSB.PRX"
	Else
		cTXTLG250 	:= STR0198 //--> "Atualizar patch do programa SIGACUSB.PRX"
		AADMsgTMS250(cTXTLG250,"TMSA250") 		
	EndIf
	Return
EndIf
SB1->(DbSetOrder(1))
If SB1->(MsSeek(xFilial('SB1')+cCodPro)).And. !IsProdMod(SB1->B1_COD) .And.;
	(SB1->B1_TIPO != "BN" .Or. (SB1->B1_TIPO == "BN" .And. MatBuyBN())) //-- Nao gera para mao de obra e tipo = "BN" (Beneficiamento)
	
	cNumPC := Criavar("C7_NUM",.T.)
	aCab:={{"C7_NUM"   ,cNumPC			,NIL},;  // Numero do Pedido
	{"C7_EMISSAO",dDataBase		,NIL},;  // Data de Emissao
	{"C7_FORNECE",cCodForn		,NIL},;  // Fornecedor
	{"C7_LOJA"   ,cLojForn		,NIL},;  // Loja do Fornecedor
	{"C7_CONTATO",cContato		,NIL},;  // Contato
	{"C7_COND"   ,cCondPag		,NIL},;  // Condicao de Pagamento
	{"C7_TIPO"   ,1				,NIL},;  // Pedido de Compra
	{"C7_FILENT" ,cFilDeb		,NIL}}   // Filial de Entrega
	
	aItem:={{"C7_ITEM"  ,StrZero(1,Len(SC7->C7_ITEM))			,NIL},; // Item
	{"C7_PRODUTO",cCodPro								,NIL},; // Produto
	{"C7_QUANT"  ,nQuant								,NIL},; // Quantidade
	{"C7_UM"     ,SB1->B1_UM							,NIL},; // Unidade de Medida Produto
	{"C7_PRECO"  ,nValFrete								,NIL},; // Valor do Frete (Unitario)
	{"C7_TOTAL"  ,nValFrete								,NIL},; // Valor do Frete (Total)
	{"C7_DATPRF" ,dDataBase								,NIL},; // DataBase
	{"C7_LOCAL"  ,RetFldProd(SB1->B1_COD,"B1_LOCPAD")	,NIL},; // Almoxarifado
	{"C7_TPFRETE","C"									,NIL},; // Tipo do Frete
	{"C7_ORIGEM", "SIGATMS"								,Nil} } // Origem
	
	MSExecAuto({|v,x,y,z,w| MATA120(v,x,y,z,w)},1,aCab,{aItem},3,.F.)
	
	//-- Mostra Erro na geracao de Rotinas automaticas
	If lMsErroAuto
		MostraErro()
	Else
		//-- Grava no Contrato de Carreteiro, o numero do Pedido de Compra gerado
		DTY->(dbSetOrder(4))
		If DTY->(MsSeek(cSeek:=xFilial('DTY')+cFilAnt+cNumCTC))
			//-- Atualiza o no. do pedido de compra em todos os contratos de carreteiro com mesmo no.
			Do While !DTY->(Eof()) .And. DTY->(DTY_FILIAL+DTY_FILORI+DTY_NUMCTC) == cSeek
				RecLock('DTY',.F.)
				DTY->DTY_NUMPC := cNumPC
				MsUnLock()
				DTY->(dbSkip())
			EndDo
		EndIf
	EndIf
Else
	AAdd( aMsgErr, { STR0016 + cNumCTC + '. ' + STR0015 , '01', "" } ) //"Nao foi gerado Pedido de Compra para o Contrato No. : " ### "Informe um Produto no Parâmetro MV_PRDCTC / MV_PRDCTF " //-- Carrega o Array com as mensagens de Erro
	//-- Carrega o Array com as mensagens de Erro
	AaddMsgErr( aMsgErr, aVisErr )
EndIf

//-- Restaura area original
RestArea(aArea)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250PC ³ Autor ³ Patricia A. Salomao   ³ Data ³ 17/08/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Visualiza Pedido de Compra                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1- No. do Pedido de compra                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±*/
Static Function TMSA250PC(cNumPC)

Private l120Auto := .F. //-- Variavel utilizada pelo MATA120
Private nTipoPed := 1   //-- Variavel utilizada pelo MATA120

Default cNumPC := ''

SC7->(dbSetOrder(1))
If SC7->(MsSeek(xFilial('SC7')+cNumPC))
	A120Pedido('SC7',SC7->(Recno()),2)
Else
	Help("",1,"TMSA25013") //"Nao foi gerado Pedido de Compra para este Contrato"
EndIf

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250VerCal³ Autor ³ Eduardo de Souza    ³ Data ³ 09/11/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida a geracao do contrato por periodo                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array (Retorna os proprietarios com problema na geracao.)  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA250 - So TMS no primeiro momento                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMA250VerCal(nOpcx, cFilAtu)
Local cQuery     := ""
Local cAliasTRB  := GetNextAlias()
Local aPropriet  := {}
Local aMsgErr    := {}
Local aVisErr    := {}
Local lGerAdtPro := GetMV('MV_ADTPRO',,.F.)  // Gera Adiantamento para Motorista Proprio ?
Local cFilDeb    := ""
Local cTipDeb    := ""
Local cNatuCTC   := ""
Local cCodForn   := ""
Local cLojForn   := ""
Local nValFrete  := 0
Local aCampos    := {}
Local cArqTmp    := ""
Local aAreaDTY   := DTY->(GetArea())
Local aAreaDTQ   := DTQ->(GetArea())
Local lEmptyTptCTC := Empty(GetMV('MV_TPTCTC' ,,''))	// Verifica se o parametro de Tipo do Contrato de Carreteiro esta vazio
Local _nY        := 0

Default nOpcx   := 0
Default cFilAtu := cFilAnt
//
//-- Verifica se existem viagens sem complemento de viagem.
//
cQuery := " SELECT DTQ_FILORI, DTQ_VIAGEM "
cQuery += "   FROM " + RetSqlName("DTQ")
cQuery += "   WHERE DTQ_FILIAL = '" + xFilial("DTQ") + "' "
cQuery += "     AND DTQ_FILORI = '" + cFilAnt + "' "
If mv_par01 <> 4
	cQuery += "  AND DTQ_SERTMS = '" + StrZero(mv_par01,Len(DTQ->DTQ_SERTMS)) + "' "
EndIf
cQuery += "     AND DTQ_DATENC BETWEEN '" + DTOS(mv_par02) + "' AND '" + DTOS(mv_par03) + "' "
cQuery += "     AND DTQ_STATUS = '3' "
cQuery += "     AND D_E_L_E_T_ = ' ' "
cQuery += "     AND NOT EXISTS ( "
cQuery += "     	SELECT 1 "
cQuery += "     		FROM " + RetSqlName("DTR")
cQuery += "     		WHERE DTR_FILIAL = '" + xFilial("DTR") + "' "
cQuery += "     		  AND DTR_FILORI = DTQ_FILORI "
cQuery += "     		  AND DTR_VIAGEM = DTQ_VIAGEM "
cQuery += "     		  AND D_E_L_E_T_ = ' ' ) "
cQuery += " GROUP BY DTQ_FILORI, DTQ_VIAGEM "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)
While (cAliasTRB)->(!Eof())
	If lTMA250Fil
		lContinua := ExecBlock('TMA250FIL',.F.,.F., {(cAliasTRB)->DTQ_FILORI, (cAliasTRB)->DTQ_VIAGEM, nOpcx} )
		If	ValType(lContinua) <> 'L'
			lContinua := .T.
		EndIf
		If !lContinua
			(cAliasTRB)->(dbSkip())
			Loop
		EndIf
	EndIf
	AAdd( aMsgErr, { STR0037 + (cAliasTRB)->DTQ_FILORI+'/'+(cAliasTRB)->DTQ_VIAGEM , '02', "TMSA240()" } ) //"Nao Existe Complemento de Viagem para a Viagem "
	(cAliasTRB)->(DbSkip())
EndDo
AaddMsgErr( aMsgErr, aVisErr )
(cAliasTRB)->(DbCloseArea())

//
//-- Validacao das viagens com complemento de viagem.
//
cAliasTRB := GetNextAlias()
cQuery := " SELECT "
cQuery += "   DTQ_FILORI, DTQ_VIAGEM, DTQ_SERTMS, DA3_CODFOR, "
cQuery += "   DA3_LOJFOR, DA3_FROVEI, DTR_CODVEI, DTR_ITEM  , "
cQuery += "   A2_NREDUZ , A2_COND   , A2_NATUREZ            , "
cQuery += "   DTR_CODFOR, DTR_LOJFOR "
cQuery += "   FROM " + RetSqlName("DTQ") + " DTQ "
cQuery += "   JOIN " + RetSqlName("DTR") + " DTR "
cQuery += "     ON  DTR.DTR_FILIAL = '" + xFilial("DTR") + "' "
cQuery += "     AND DTR.DTR_FILORI = DTQ.DTQ_FILORI "
cQuery += "     AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "   LEFT JOIN " + RetSqlName("DA3") + " DA3 "
cQuery += "     ON  DA3.DA3_FILIAL = '" + xFilial("DA3") + "' "
cQuery += "     AND DA3.DA3_COD    = DTR.DTR_CODVEI "
cQuery += "     AND DTR.DTR_CODFOR BETWEEN '" + mv_par04 + "' AND '" + mv_par06 + "' "
cQuery += "     AND DTR.DTR_LOJFOR BETWEEN '" + mv_par05 + "' AND '" + mv_par07 + "' "
cQuery += "     AND DA3.D_E_L_E_T_ = ' ' "
cQuery += "   LEFT JOIN " + RetSqlName("SA2") + " SA2 "
cQuery += "     ON  SA2.A2_FILIAL  = '" + xFilial("SA2") + "' "
cQuery += "     AND SA2.A2_COD     = DTR.DTR_CODFOR "
cQuery += "     AND SA2.A2_LOJA    = DTR.DTR_LOJFOR "
cQuery += "     AND SA2.D_E_L_E_T_ = ' ' "
cQuery += "   WHERE DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
cQuery += "     AND DTQ.DTQ_FILORI = '" + cFilAnt + "' "
If mv_par01 <> 4
	cQuery += "  AND DTQ.DTQ_SERTMS = '" + StrZero(mv_par01,Len(DTQ->DTQ_SERTMS)) + "' "
EndIf
cQuery += "     AND DTQ.DTQ_DATENC BETWEEN '" + DTOS(mv_par02) + "' AND '" + DTOS(mv_par03) + "' "
cQuery += "     AND DTQ.DTQ_STATUS = '" + StrZero(3,Len(DTQ->DTQ_STATUS)) + "' "
cQuery += "     AND DTQ.D_E_L_E_T_ = ' ' "
cQuery += "     AND DTR.D_E_L_E_T_ = ' ' "
cQuery += "     AND NOT EXISTS ( "
cQuery += "     SELECT 1 FROM " + RetSqlName("DTY") + " DTY "
cQuery += "     	WHERE DTY.DTY_FILIAL = '" + xFilial("DTY") + "' "
cQuery += "     		AND DTY.DTY_FILORI = DTQ.DTQ_FILORI "
cQuery += "     		AND DTY.DTY_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "     		AND DTY.D_E_L_E_T_ = ' ' ) "
cQuery += " ORDER BY DTR_CODFOR, DTR_LOJFOR, DTQ_FILORI, DTQ_VIAGEM "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)

(cAliasTRB)->(DbGotop())
While (cAliasTRB)->(!Eof())
	If lTMA250Fil
		lContinua := ExecBlock('TMA250FIL',.F.,.F., {(cAliasTRB)->DTQ_FILORI, (cAliasTRB)->DTQ_VIAGEM, nOpcx} )
		If	ValType(lContinua) <> 'L'
			lContinua := .T.
		EndIf
		If !lContinua
			(cAliasTRB)->(dbSkip())
			Loop
		EndIf
	EndIf
	If !Empty((cAliasTRB)->DTR_CODFOR) .And. !Empty((cAliasTRB)->DTR_LOJFOR)
		cCodForn := (cAliasTRB)->DTR_CODFOR
		cLojForn := (cAliasTRB)->DTR_LOJFOR
	Else
		cCodForn := (cAliasTRB)->DA3_CODFOR
		cLojForn := (cAliasTRB)->DA3_CODFOR
	EndIf
	
	aMsgErr   := {}
	nValFrete := 0
	
	If (cAliasTRB)->DTQ_SERTMS == StrZero(2,Len(DTQ->DTQ_SERTMS)) //-- Transporte
		TMSChkViag( (cAliasTRB)->DTQ_FILORI, (cAliasTRB)->DTQ_VIAGEM, .F. , .T., .F. , .F. , .F., , , .F., .F., @aMsgErr, .F., .F., , , , , cFilAtu)
	EndIf
	
	//-- Valida se foi informado motorista para o complemento da viagem.
	If !DUP->(MsSeek(xFilial("DUP")+(cAliasTRB)->DTQ_FILORI+(cAliasTRB)->DTQ_VIAGEM+(cAliasTRB)->DTR_ITEM))
		If Ascan( aPropriet, { |x| x[1]+x[2]+x[3] == cCodForn+cLojForn+"1" }) == 0
			Aadd( aPropriet, { cCodForn,cLojForn, "1", "" })
			AAdd( aMsgErr, { STR0028 + (cAliasTRB)->DTQ_FILORI + '/' +(cAliasTRB)->DTQ_VIAGEM + STR0025 +(cAliasTRB)->DTR_CODVEI + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim((cAliasTRB)->A2_NREDUZ)+ ' )' , '01', "TMSA240()" } ) //"Nao foi Informado motorista para a Viagem " ### "Veiculo" ### "Proprietario"
		EndIf
	EndIf
	
	//-- Verifica o calculo do frete para Terceiro ou Agregado.
	If (cAliasTRB)->DA3_FROVEI == StrZero(2,Len(DA3->DA3_FROVEI)) .Or. (cAliasTRB)->DA3_FROVEI == StrZero(3,Len(DA3->DA3_FROVEI))
		
		//-- Verifica se o proprietario do veiculo esta preenchido.
		If Empty(cCodForn) .Or. Empty(cLojForn)
			AAdd( aMsgErr, { STR0031 +  (cAliasTRB)->DTQ_FILORI + '/' +(cAliasTRB)->DTQ_VIAGEM + ', ' + STR0032 + (cAliasTRB)->DTR_CODVEI , '02', "OMSA060()" } ) //"Não foi Informado motorista para a Viagem " ### "Não foi Informado motorista para a Viagem "
			AaddMsgErr( aMsgErr, aVisErr )
			(cAliasTRB)->(dbSkip())
			Loop
		EndIf
		
		//-- Condicao de Pagamento do Proprietario do Veiculo
		If Empty((cAliasTRB)->A2_COND)
			If Ascan( aPropriet, { |x| x[1]+x[2]+x[3] == cCodForn+cLojForn+"3" }) == 0
				Aadd( aPropriet, { cCodForn, cLojForn, "3", "" })
				AAdd( aMsgErr, { STR0033 + cCodForn + "/" + cLojForn + ' - ' + AllTrim((cAliasTRB)->A2_NREDUZ), '03', "MATA020()" } ) //"Cadastrar Condicao de Pagto. no Cadastro de Fornecedor "
			EndIf
		Else
			SE4->(DbSetOrder(1))
			If !SE4->(DbSeek(xFilial('SE4')+(cAliasTRB)->A2_COND))
				AAdd( aMsgErr, {STR0150, '03', "MATA360()"} ) //--"A condição de pagamento informada no cadastro do fornecedor não está cadastrada para esta filial. Cadastrar a condição de pagamento nesta filial."
				lRet := .F.
				Exit
			EndIf
		EndIf
		
		//-- Verifica a Filial de Debito (posiciona no arquivo SA2)
		If lEmptyTptCTC
			cFilDeb := TMSA250FilDeb(cCodForn,cLojForn)
			cTipDeb := Padr( "C"+cFilDeb, Len( SE2->E2_TIPO ) )
			If SX5->(!MsSeek(xFilial('SX5')+"05"+cTipDeb))
				If Ascan( aPropriet, { |x| x[1]+x[2]+x[3] == cCodForn+cLojForn+"4" }) == 0
					Aadd( aPropriet, { cCodForn, cLojForn, "4", "" })
					AAdd( aMsgErr, { STR0029 +  cFilDeb + '. ' + STR0030 + cFilDeb + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim((cAliasTRB)->A2_NREDUZ)+' )', '01', "" } ) //"Não encontrou na Tabela '05', o tipo do Título que será utilizado para a Filial de Debito : " ### "Tipo do Título a ser cadastrado : C" ### "Proprietario"
				EndIf
			EndIf
		Else
			cTipDeb := cTipCTC
		EndIf						
		
		//-- Natureza Contrato de Carreteiro
		If !Empty((cAliasTRB)->A2_NATUREZ)
			cNatuCTC := (cAliasTRB)->A2_NATUREZ
		Else
			If lTM250Par
				cNatuCTC := ExecBlock('TM250PAR',.F.,.F.,{1})
				If ValType(cNatuCTC) <> 'C'
					cNatuCTC := Padr( GetMV("MV_NATCTC"), Len( SE2->E2_NATUREZ ) ) //-- Natureza Contrato de Carreteiro
				EndIf
			Else
				cNatuCTC := Padr( GetMV("MV_NATCTC"), Len( SE2->E2_NATUREZ ) ) //-- Natureza Contrato de Carreteiro
			EndIf
		EndIf
		
		If Empty(cNatuCTC)
			If Ascan( aPropriet, { |x| x[1]+x[2]+x[3] == cCodForn+cLojForn+"5" }) == 0
				Aadd( aPropriet, { cCodForn, cLojForn, "5", "" })
				AAdd( aMsgErr, { STR0014 + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim((cAliasTRB)->A2_NREDUZ)+ ' )', '01', "" } ) //"Natureza do Contrato de Carreteiro Nao encontrada" ### "Proprietario"
			EndIf
		Else
			SED->(dbSetOrder(1))
			If !SED->(MsSeek(xFilial('SED')+cNatuCTC) )
				Aadd( aPropriet, { cCodForn, cLojForn, "5", "" })
				AAdd( aMsgErr, { STR0014 + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim((cAliasTRB)->A2_NREDUZ)+ ' )', '01', "" } ) //"Natureza do Contrato de Carreteiro Nao encontrada" ### "Proprietario"
			EndIf
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura do Array aRet                              ³
		//³ [1] - Tabela de Frete a Pagar                        ³
		//³ [2] - Tipo da Tabela de Frete                        ³
		//³ [3] - Valor do Frete                                 ³
		//³ [4] - Qtd. de Volumes informada no Reg. de Ocorrencia³
		//³ [5] - Peso informado no Reg. de Ocorrencia           ³
		//³ [6] - Qtd. de Documentos                             ³
		//³ [7] - No. de Diarias (Semana)                        ³
		//³ [8] - Kms Percorridos                                ³
		//³ [9] - No. de Diarias (Fim de Semana)                 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRet := TMSCalFrePag( (cAliasTRB)->DTQ_FILORI, (cAliasTRB)->DTQ_VIAGEM, (cAliasTRB)->DTR_CODVEI, aMsgErr, .T. )
		
		If Len(aRet) > 0
			nValFrete := aRet[1][3] //-- Valor do Frete a Pagar
		EndIf
		If Empty(nValFrete)
			If Ascan( aPropriet, { |x| x[1]+x[2]+x[3]+x[4] == cCodForn+cLojForn+"6"+(cAliasTRB)->DTR_CODVEI }) == 0
				Aadd( aPropriet, { cCodForn, cLojForn, "6", (cAliasTRB)->DTR_CODVEI })
				AAdd( aMsgErr, { STR0034 +(cAliasTRB)->DTQ_FILORI + '-' +(cAliasTRB)->DTQ_VIAGEM + ' /' + STR0025 + ':' + (cAliasTRB)->DTR_CODVEI + ' , ' + STR0035 + ' - ( ' + STR0026 + cCodForn + "/" + cLojForn + ' - ' + AllTrim((cAliasTRB)->A2_NREDUZ)+' )', '02', "TMSA240()" } ) //"O Valor do Frete da Viagem " ### "  Veiculo " ### "esta Zerado" ### "Proprietario"
			EndIf
		EndIf
	EndIf
	//-- Armazena as mensagens
	AaddMsgErr( aMsgErr, aVisErr )
	(cAliasTRB)->(DbSkip())
EndDo
(cAliasTRB)->(DbCloseArea())

//-- Apresentam as mensagens encontradas.
If !Empty(aVisErr)
	If lExcSched250	//--> Se execução não for via SCHEDULE apresenta tela de com erros, caso seja SCHEDULE gera log.
		For _nY := 1 To Len(aVisErr) 
			AADD(aMsgErPa, {aVisErr[_nY,1],aVisErr[_nY,2],aVisErr[_nY,3]})
		Next
	Else
		TmsMsgErr( aVisErr )
	EndIf
EndIf


RestArea( aAreaDTQ )
RestArea( aAreaDTY )
Return( aPropriet )

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMA250ISS  ³ Autor ³ Eduardo de Souza    ³ Data ³ 01/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Ajusta ISS do carreteiro                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMA250ISS()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Funcao utilizaa pela FA050NAT2, no FINA050                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMA250ISS()

Local cQuery    := ""
Local cAliasTRB := ""
Local nValISS   := 0
Local nValSEST  := 0
Local nValFre   := 0
Local aArea     := GetArea()

//Forcamos o commit neste ponto da rotina pois como estamos em uma transacao, em alguns
//casos este select nao lia todos as informacoes o que causava divergencia nos valores,
//como este comando apenas forca um Flush, nao grava informacoes no banco a nao ser
//quando a transacao e efetivada (End Transaction), nao tem nenhum problema utilizar este comando
//no meio de uma transacao, caso a transacao seja abortada os dados nao serao gravados.
DTY->(dbCommit())

cAliasTRB := GetNextAlias()
cQuery := " SELECT SUM(DTY_VALFRE) VALFRE, SUM(DTY_ISS) VALISS,SUM(DTY_SEST) SEST "
cQuery += "   FROM "
cQuery += RetSqlName("DTY")
cQuery += "   WHERE DTY_FILIAL = '" + xFilial("DTY") + "' "
cQuery += "     AND DTY_FILORI = '" + cFilAnt + "' "
cQuery += "     AND DTY_NUMCTC = '" + cNumCTC + "' "
cQuery += "     AND D_E_L_E_T_ = ' ' "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasTRB, .F., .T.)
If (cAliasTRB)->(!Eof())
	If !Empty((cAliasTRB)->VALFRE)
		nValFre := (cAliasTRB)->VALFRE
	EndIf
	If !Empty((cAliasTRB)->VALISS)
		nValISS := (cAliasTRB)->VALISS
	EndIf
	If !Empty((cAliasTRB)->SEST)
		nValSEST := (cAliasTRB)->SEST
		M->E2_SEST := nValSEST
	EndIf
EndIf
(cAliasTRB)->(DbCloseArea())

//-- Verifica se eh o titulo principal e ajusto o ISS.
If nValFre == M->E2_VALOR .And. nValIss <> M->E2_ISS
	M->E2_ISS := nValIss
EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Com  ³ Autor ³ Patricia A. Salomao ³ Data ³17.11.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera Contrato de Carreteiro Tipo "Complemento"              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Alias do arquivo                                    ³±±
±±³          ³ExpN1 = Numero do registro                                  ³±±
±±³          ³ExpN2 = Opcao selecionada                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³NIL                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function TMSA250Com(cAlias, nReg, nOpcx, aStruct)

Local lTM250COND  := ExistBlock('TM250COND')
Local aAltEnc     := {}
Local aMsgErr     := {}
Local aVisErr     := {}
Local aDadosCTC   := {}
Local cDocSDG     := ''
Local cFilDeb     := ''
Local cTipDeb     := ''
Local cCondPag    := ''
Local cTipo       := ''
Local cContato    := ''
Local cMay        := ''
Local cContrat    := ''
Local cGerTitPDG  := "1"
Local cGerTitCont := "1"
Local cDedPDG     := "2"
Local cPrefAnt    := TMA250GerPrf(cFilAnt)
Local nValISS     := 0
Local lOnline     := .F.
Local cCodDesCTC  := Padr( GetMV("MV_DESCTC"), Len( DT7->DT7_CODDES ) )	// Codigo de Despesa de contrato de carreteiro
Local nItem       := 1
Local nCntfor     := 0
Local nBasImp     := 0
Local cGerPC      := ''
Local lLibCTC     := SuperGetMV( 'MV_LIBCTC',, .F. )
Local lTMSOPdg    := SuperGetMV('MV_TMSOPDG',,'0') == '2'
Local lRet        := .T.
Local aDadOperad  := {}
Local aMovtos     := {}
Local lTabDFI     := AliasIndic("DFI")
Local cTipUso     := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Local cIdent      := ""
Local lTM250CNT   := ExistBlock('TM250CNT')
Local lTM250DTY   := ExistBlock('TM250DTY')
Local cRotMun     := ""
Local lEmptyTptCTC:= Empty(GetMV('MV_TPTCTC' ,,''))	// Verifica se o parametro de Tipo do Contrato de Carreteiro esta vazio

Private cTipCTC     := Padr( GetMV("MV_TPTCTC"), Len( SE2->E2_TIPO ) )    // Tipo Contrato de Carreteiro
Private cUniao      := GetMV("MV_UNIAO")									// Cod. para Pagto. do Imposto de Renda
Private cNatuCTC    := ''
Private cNatuDeb    := ''
Private lCriaHeader := .T.	// Para criar o header do arquivo Contra Prova
Private nTotal      := 0	// Total dos lancamentos contabeis
Private aRecSDGBai  := {}	// Contabiliza a partir da Baixa da Despesa
Private aRecSDGEmi  := {}	// Contabiliza a partir da Emissao da Despesa
Private nHdlPrv				// Endereco do arquivo de contra prova dos lanctos cont.
Private cLoteCTC			// Numero do lote para lancamentos do TMS
Private cArquivo			// Nome do arquivo contra prova
Private lGerTit   := GetMV('MV_GERTIT' ,,.T.) // Verifica se devera gerar ou nao contas a pagar (SE2). Esta variavel e' Private, pois pode ser manipulada em algum PE. NAO RETIRAR !!!   

If lTM250CNT
	lRet := ExecBlock('TM250CNT',.F.,.F.,{DTY->DTY_FILORI})
	If ValType(lRet) <> "L"
		lRet := .T.
	EndIf
	If !lRet
		Return( .F. )
	EndIf
EndIf

If lTM250Par
	cNatuDeb := ExecBlock('TM250PAR',.F.,.F.,{3})
	If ValType(cNatuDeb) <> 'C'
		cNatuDeb := Padr( GetMV("MV_NATDEB"), Len( SE2->E2_NATUREZ ) ) // Natureza Utilizada nos Titulos Gerados para a Filial de Debito
	EndIf
Else
	cNatuDeb := Padr( GetMV("MV_NATDEB"), Len( SE2->E2_NATUREZ ) ) // Natureza Utilizada nos Titulos Gerados para a Filial de Debito
EndIf

//-- Se o parametro MV_TPTCTC nao estiver preenchido
If Empty(cTipCTC)
	If Len(cFilAnt) > 2
		Final(STR0186,STR0187)//--'O parametro MV_TPTCTC deve ser preenchido quando a Gestão Corporativa','estiver ativa.'
	Else
		cTipCTC := Padr( "C"+cFilAnt, Len( SE2->E2_TIPO ) ) // Tipo Contrato de Carreteiro
	EndIf
EndIf

SA2->(dbSetOrder(1))
If SA2->(MsSeek(xFilial('SA2')+DTY->DTY_CODFOR+DTY->DTY_LOJFOR)) .And. !Empty(SA2->A2_NATUREZ)
	cNatuCTC := SA2->A2_NATUREZ
Else
	If lTM250Par
		cNatuCTC := ExecBlock('TM250PAR',.F.,.F.,{1})
		If ValType(cNatuCTC) <> 'C'
			cNatuCTC := Padr( GetMV("MV_NATCTC"), Len( SE2->E2_NATUREZ ) ) //-- Natureza Contrato de Carreteiro
		EndIf
	Else
		cNatuCTC := Padr( GetMV("MV_NATCTC"), Len( SE2->E2_NATUREZ ) ) //-- Natureza Contrato de Carreteiro
	EndIf
EndIf

If DTY->DTY_TIPCTC == '3' .Or.  DTY->DTY_TIPCTC == '5'  //-- Contrato de Premio OU Contrato de Complemento
	Return .T.
EndIf

//--Contrato de Complemento, gravo o ident do contrato original posicionado
If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
	cTipUso := DTY->DTY_TIPUSO
	cIdent  := DTY->DTY_IDENT
	cFilDeb := TMSA250FilDeb(DTY->DTY_CODFOR, DTY->DTY_LOJFOR,,,DTY->DTY_TIPCTC<>StrZero(2,Len(DTY->DTY_TIPCTC)),,,.F.,DTY->DTY_CODVEI)
ElseIf cTipUso == "1" //--TMS
	cFilDeb := TMSA250FilDeb(DTY->DTY_CODFOR, DTY->DTY_LOJFOR,,,DTY->DTY_TIPCTC<>StrZero(2,Len(DTY->DTY_TIPCTC)),DTY->DTY_FILORI,DTY->DTY_VIAGEM,.F.,DTY->DTY_CODVEI)
EndIf

//-- Verifica a Filial de Debito (posiciona no arquivo SA2)
If lEmptyTptCTC
	cTipDeb  := Padr( "C"+cFilDeb, Len( SE2->E2_TIPO ) )
Else
	cTipDeb  := cTipCTC
EndIf		
cCondPag := SA2->A2_COND
cTipo    := SA2->A2_TIPO
cContato := SA2->A2_CONTATO
If lTM250COND
	cCondPag := ExecBlock('TM250COND',.F.,.F.)
	If ValType(cCondPag) <> 'C'
		cCondPag:=Space(Len(SA2->A2_COND))
	EndIf
EndIf

AjustaSX3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona numero do Lote para Lancamentos do Estoque         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX5")
If cTipUso == '1' //--TMS
	dbSeek(xFilial()+"09TMS")
	cLoteCTC:=IIF(Found(),Trim(X5_DESCRI),"TMS ")
ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
	dbSeek(xFilial()+"09OMS")
	cLoteCTC:=IIF(Found(),Trim(X5_DESCRI),"OMS ")
EndIf

Pergunte("TM250D",.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega as perguntas selecionadas                            ³
//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
//³ mv_par01 - Mostra lancamentos contabeis    ?                 ³
//³ mv_par02 - Aglutina lancamentos contabeis  ?                 ³
//³ mv_par03 - Contabiliza on-line?                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

lDigita   := Iif(mv_par01 == 1,.T.,.F.)  //-- Mostra Lanctos. Contabeis ?
lAglutina := Iif(mv_par02 == 1,.T.,.F.)  //-- Aglutina Lanctos. Contabeis ?
lOnline   := Iif(mv_par03 == 2,.F.,.T.)
nOpcx     := 4

If cTipUso == '1'.And. lTMSOPdg .And. !Empty(DTY->DTY_CODOPE)
	aAltEnc  := { 'DTY_VALFRE', 'DTY_CODMOV' }
Else
	aAltEnc  := { 'DTY_VALFRE', 'DTY_TIPUSO' }
EndIf

RegToMemory('DTY', .T.)
// Ajusta SXE e SXF caso estejam corrompidos.
aAreaDTY := DTY->(GetArea())
cContrat := M->DTY_NUMCTC
cMay     := AllTrim(xFilial('DTY'))+cFilAnt+cContrat
FreeUsedCode()
DTY->( DbSetOrder( 4 ) )
While DTY->(MsSeek(xFilial('DTY') + cFilAnt + cContrat )) .Or. !LockByName(cMay)
	ConfirmSx8()
	cContrat := CriaVar("DTY_NUMCTC")
	FreeUsedCode()
	cMay     := AllTrim(xFilial('DTY'))+cFilAnt+cContrat
EndDo
RestArea( aAreaDTY )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta Tela                                                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nOpca := TMSA250Vis(cAlias, Recno(), nOpcx, aAltEnc)
M->DTY_NUMCTC := cContrat

If nOpca <> 1 .And. M->DTY_VALFRE <= 0
	If __lSX8
		RollBackSX8()
	EndIf
ElseIf nOpca == 1 .And. M->DTY_VALFRE > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera o Movimento na base da Operadora de Frotas Repom³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTipUso == '1' .And. lTMSOPdg .And. DTY->DTY_CODOPE == '01'
		If Empty(M->DTY_CODMOV)
			lRet := .F.
			Help('',1,'TMSA25022') //-- 'Codigo do Movimento de Envio nao Informado O Contrato de Carreteiro nao sera gerado'
		Else
			DTQ->(DbSetOrder(2)) //-- DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM+DTQ_ROTA
			If DTQ->(MsSeek(xFilial('DTQ') + M->DTY_FILORI + M->DTY_VIAGEM))
				DEM->(DbSetOrder(2)) //-- DEM_FILIAL+DEM_CODOPE+DEM_CODMOV+DEM_SERTMS+DEM_TIPTRA
				If !DEM->(MsSeek(xFilial('DEM') + DTY->DTY_CODOPE + M->DTY_CODMOV + DTQ->(DTQ_SERTMS + DTQ_TIPTRA)))
					Help('',1,'TMSA25024',,M->DTY_CODMOV+ ' / ' +DTQ->DTQ_SERTMS+ ' / ' +DTQ->DTQ_TIPTRA,05,01) //-- 'O Movimento informado nao existe para este Servico / Tipo de Transporte. Movto./Serv.Transp./Tp.Transp.'
					lRet := .F.
				Else
					AAdd(aMovtos, {	xFilial('DTY') + M->DTY_NUMCTC ,;
					M->DTY_CODMOV,;
					M->DTY_VALFRE,;
					DEM->DEM_ACAO,;
					'0'} )
					MsgRun( STR0109,; //-- "Gerando Movimentos para o Contrato...
					STR0100,; //-- "Realizando Comunicação com a Operadora..."
					{|| lRet := TMSIncMov( DTY->DTY_CODOPE, DTY->DTY_FILORI, DTY->DTY_VIAGEM, aMovtos)})
				EndIf
			Else
				lRet := .F.
			EndIf
		EndIf
	EndIf
	
	If !lRet
		Help('',1,'TMSA25023') //-- 'Ocorreu um problema na Inclusao do Movimento na base de dados da Operadora de Frotas.'
	Else
		If __lSX8
			ConfirmSX8()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Calcula os impostos do DTY                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TMSA250Imp()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o custo medio e' calculado On Line               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOnline
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se necessario cria o cabecalho do arquivo de prova           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lCriaHeader
				lCriaHeader := .F.
				nHdlPrv := HeadProva(cLoteCTC,"TMSA250",cUserName,@cArquivo)
				If nHdlPrv < 0
					Help(" ",1,"SEM_LANC") //"Nao foi possivel abrir o arquivo de Contra Prova"
					Return .F.
				EndIf
				lCriaHead  := .F.
			EndIf
		EndIf
		
		//-- Ponto de Entrada para trocar o codigo da despesa:
		If lTM250Desp
			cCodDesCTC := ExecBlock('TM250Desp',.F.,.F.,{5})
			DT7->(DbSetOrder(1))
			If !DT7->(MsSeek(xFilial('DT7') + cCodDesCTC))
				cCodDesCTC  := Padr( GetMV("MV_DESCTC"), Len( DT7->DT7_CODDES ) )
			EndIf
		EndIf
		
		//-- Gerar Custo de Transporte
		cDocSDG := NextNumero("SDG",1,"DG_DOC",.T.)
		If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
			TMA250GrvSDG(cAlias,,, cCodDesCTC, M->DTY_VALFRE, nItem, M->DTY_CODVEI, cDocSDG, cTipUso, cIdent )
		ElseIf cTipUso == "1" //--TMS
			TMA250GrvSDG(cAlias,M->DTY_FILORI, M->DTY_VIAGEM, cCodDesCTC, M->DTY_VALFRE, nItem, M->DTY_CODVEI, cDocSDG, , )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o custo medio e' calculado On Line               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lOnline
			If SDG->DG_STATUS == StrZero(3, Len(SDG->DG_STATUS)) .And. Empty(SDG->DG_DTLANC)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Gera o lancamento no arquivo de prova           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nTotal+=DetProva(nHdlPrv,"901","TMSA250",cLoteCTC)
				AAdd(aRecSDGBai, SDG->(Recno()) )
			EndIf
			If nTotal > 0
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Se ele criou o arquivo de prova ele deve gravar o rodape'    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RodaProva(nHdlPrv,nTotal)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Envia para Lan‡amento Cont bil                      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cA100Incl(cArquivo,nHdlPrv,3,cLoteCTC,lDigita,lAglutina)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza a Data da Contabilizacao no SDG      	     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nCntFor := 1 To Len(aRecSDGBai)
					SDG->(dbGoTo(aRecSDGBai[nCntFor]))
					RecLock('SDG',.F.)
					SDG->DG_DTLANC := dDataBase
					MsUnLock()
				Next
				
				For nCntFor := 1 To Len(aRecSDGEmi)
					SDG->(dbGoTo(aRecSDGEmi[nCntFor]))
					RecLock('SDG',.F.)
					SDG->DG_DTLAEMI := dDataBase
				Next
				
			EndIf
		EndIf
		
		nValISS := M->DTY_ISS
		If DTY->(FieldPos("DTY_BASIMP")) > 0
			nBasImp := M->DTY_BASIMP
		EndIf
		
		If cTipUso == "1" //--TMS
			cRotMun := ''
			DTQ->(DbSetOrder(2)) //-- DTQ_FILIAL+DTQ_FILORI+DTQ_VIAGEM+DTQ_ROTA
			If DTQ->(MsSeek(xFilial('DTQ') + M->DTY_FILORI + M->DTY_VIAGEM))
				DA8->(DbSetOrder(1))
				If DA8->(MsSeek(xFilial("DA8")+DTQ->DTQ_ROTA)) .And. DA8->(FieldPos("DA8_ROTMUN")) > 0
					cRotMun:= DA8->DA8_ROTMUN
				EndIf
			EndIf
		EndIf
		
		//-- Verifica os Dados do Contrato do Fornecedor
		If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
			aContrFor := TMSContrFor(M->DTY_CODFOR,M->DTY_LOJFOR,,"3","1",.F.,Posicione('DA3',1,xFilial('DA3') + M->DTY_CODVEI,'DA3_TIPVEI'))
		ElseIf cTipUso == "1" //--TMS
			aContrFor := TMSContrFor(M->DTY_CODFOR,M->DTY_LOJFOR,,DTQ->DTQ_SERTMS,DTQ->DTQ_TIPTRA,.F.,Posicione('DA3',1,xFilial('DA3') + M->DTY_CODVEI,'DA3_TIPVEI'))
		EndIf
		
		If Empty(aContrFor)
			//-- Pesquisa Contrato com o Tipo de Veiculo Vazio
			If cTipUso == "1" //--Viagem
				aContrFor := TMSContrFor(M->DTY_CODFOR, M->DTY_LOJFOR,,DTQ->DTQ_SERTMS,DTQ->DTQ_TIPTRA,.F.)
			ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
				aContrFor := TMSContrFor(M->DTY_CODFOR, M->DTY_LOJFOR,,"3","1",.F.)
			EndIf
		EndIf
		
		If !Empty(aContrFor)
			cGerPC := aContrFor[1][7] //-- Gera Pedido de Compra para o Fornecedor (1=Sim / 2=Nao)
		Else
			cGerPC     := IIF(GetMV('MV_TMSGRPC',,.F.), '1', '2')
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Estrutura do Array aDadosCTC:                             	 	³
		//³ aDadosCTC[n,01] - Codigo do Fornecedor                       	³
		//³ aDadosCTC[n,02] - Loja do Fornecedor                        	³
		//³ aDadosCTC[n,03] - Tipo Fornec. (Pessoa Fisica, Juridica, ...)	³
		//³ aDadosCTC[n,04] - Contato do Fornecedor                         ³
		//³ aDadosCTC[n,05] - Filial de Debito Fornecedor                   ³
		//³ aDadosCTC[n,06] - Condicao de Pagamento do Fornecedor           ³
		//³ aDadosCTC[n,07] - Filial de Origem                              ³
		//³ aDadosCTC[n,08] - No. da Viagem                                 ³
		//³ aDadosCTC[n,09] - No. do Contrato                               ³
		//³ aDadosCTC[n,10] - Valor do Frete informado na viagem / Calculado³
		//³ aDadosCTC[n,11] - Valor dos Adiantamentos                       ³
		//³ aDadosCTC[n,12] - Credor dos Adiantamentos                      ³
		//³ aDadosCTC[n,13] - Loja do Credor                                ³
		//³ aDadosCTC[n,14] - Prefixo do Titulo                             ³
		//³ aDadosCTC[n,15] - Codigo do Veiculo                             ³
		//³ aDadosCTC[n,16] - Valor do Pedagio                              ³
		//³ aDadosCTC[n,17] - Tipo do Titulo                                ³
		//³ aDadosCTC[n,18] - Codigo do Favorecido                       	³
		//³ aDadosCTC[n,19] - Loja do Favorecido                        	³
		//³ aDadosCTC[n,20] - Valor do ISS                              	³
		//³ aDadosCTC[n,21] - Natureza do Titulo                        	³
		//³ aDadosCTC[n,22] - Gera Titulo do Pedagio ?                  	³
		//³ aDadosCTC[n,23] - Deduz Valor do Pedagio do Valor do Frete ? 	³
		//³ aDadosCTC[n,24] - Valor Base para Calculo dos Impostos          ³
		//³ aDadosCTC[n,25] - Controla a Liberacao do Contrato de Carretiro?³
		//³ aDadosCTC[n,26] - Contrato vinculado a Operadora de Frotas?     ³
		//³ aDadosCTC[n,27] - Valor do INSS Retido                          ³
		//³ aDadosCTC[n,28] - Tipo de Uso - 1=Viagem;2=Carga                ³
		//³ aDadosCTC[n,29] - Identificador de Carga ou Viagem              ³
		//³ aDadosCTC[n,30] - Gera Titulo do Contrato ?(1=Sim/2=Nao)        ³
		//³ aDadosCTC[n,31] - Rota Municipal ?(1=Sim/2=Nao)                 ³
		//³ aDadosCTC[n,32] - Gera Pedido Venda ?(1=Sim/2=Nao)              ³
		//³ aDadosCTC[n,33] - Array de Impostos pela Repom(IRRF, SEST, INSS)³
		//³ aDadosCTC[n,34] - Codigo da Operadora de Frete e Pedagio        ³
		//³ aDadosCTC[n,35] - Foi executada a liberacao do contrato?        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
			AADD(aDadosCTC, {	M->DTY_CODFOR,M->DTY_LOJFOR,cTipo,cContato,cFilDeb,cCondPag,cFilant,,M->DTY_NUMCTC,;
			M->DTY_VALFRE,0,'','',cPrefAnt,M->DTY_CODVEI,0,cTipDeb,;
			'', '', nValISS, cNatuCTC, cGerTitPDG, cDedPDG, nBasImp,lLibCTC,;
								.F., 0, cTipUso, cIdent, cGerTitCont, cRotMun, cGerPC,,M->DTY_CODOPE,.F.,"" })
		ElseIf cTipUso == "1" //--TMS
			AADD(aDadosCTC, {	M->DTY_CODFOR,M->DTY_LOJFOR,cTipo,cContato,cFilDeb,cCondPag,M->DTY_FILORI,M->DTY_VIAGEM,M->DTY_NUMCTC,;
			M->DTY_VALFRE,0,'','',cPrefAnt,M->DTY_CODVEI,0,cTipDeb,;
			'', '', nValISS, cNatuCTC, cGerTitPDG, cDedPDG, nBasImp,lLibCTC,;
							lTMSOPdg .And. !Empty(M->DTY_CODOPE) .And. nOpcx == 3, 0, , , cGerTitCont, cRotMun, cGerPC,,M->DTY_CODOPE,.F.,""})
		EndIf
		
		//-- Gerar Contrato de Carreteiro
		If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
			TMA250GerDTY(	M->DTY_NUMCTC, M->DTY_CODFOR, M->DTY_LOJFOR, 0, M->DTY_IRRF, M->DTY_INSS, M->DTY_SEST,;
			'5', 0, 0, 0, 0, 0, M->DTY_VALFRE, 0, cDocSDG,;
			0, 0, M->DTY_CODMOT, M->DTY_FILORI,,;
			M->DTY_CODFAV, M->DTY_LOJFAV, cFilDeb, nValISS, 0, 0, 0, 0, cDedPDG, nBasImp,;
			M->DTY_CODVEI, M->DTY_TABFRE, M->DTY_TIPTAB, M->DTY_TABCAR, cGerPC, aDadOperad, , cTipUso, cIdent, cCondPag )
		ElseIf cTipUso == "1" //--TMS
			TMA250GerDTY(	M->DTY_NUMCTC, M->DTY_CODFOR, M->DTY_LOJFOR, 0, M->DTY_IRRF, M->DTY_INSS, M->DTY_SEST,;
			'5', 0, 0, 0, 0, 0, M->DTY_VALFRE, 0, cDocSDG,;
			0, 0, M->DTY_CODMOT, M->DTY_FILORI,M->DTY_VIAGEM,;
			M->DTY_CODFAV, M->DTY_LOJFAV, cFilDeb, nValISS, 0, 0, 0, 0, cDedPDG, nBasImp,;
			M->DTY_CODVEI, M->DTY_TABFRE, M->DTY_TIPTAB, M->DTY_TABCAR, cGerPC, aDadOperad, , , cCondPag )
		EndIf
		//-- Executa Ponto de Entrada apos a gravacao do Complemento do Contrato de Carreteiro
		If lTM250DTY
			ExecBlock('TM250DTY',.F.,.F.)
		EndIf
		
		If cGerPC == '1'
			//-- Se Pessoa Juridica e o Contrato estiver configurado para gerar Pedido de Compra,
			//-- faz a Quebra no Vetor aDadosCTC (Por Tipo do Fornecedor + Fornecedor) , gerando Pedido de Compra
			lRet := TMSA250Qbr(nOpcx,aDadosCTC,@aMsgErr,aVisErr,"J","1","TM250A")
		Else
			//-- Se Pessoa Juridica e o contrato nao estiver configurado para gerar Pedido de Compra
			//-- faz a Quebra no Vetor aDadosCTC (Por Tipo do Fornecedor + Fornecedor) , gerando somente UM
			//-- Titulo a Pagar com valor acumulado de todas as viagens feitas no periodo pelo fornecedor
			lRet := TMSA250Qbr(nOpcx,aDadosCTC,@aMsgErr,aVisErr,"J","2","TM250A")
		EndIf
		
		If lRet
			//-- Se Pessoa Fisica, faz a Quebra no Vetor aDadosCTC (Por Tipo do Fornecedor + Fornecedor) , gerando
			//-- somente UM titulo a Pagar com valor acumulado de todas as viagens feitas no periodo pelo fornecedor
			If lLibCTC
				lRet := TMSA250Qbr(nOpcx,aDadosCTC,@aMsgErr,aVisErr,	 "F",  "1","TM250A")
			Else
				lRet := TMSA250Qbr(nOpcx,aDadosCTC,@aMsgErr,aVisErr,	 "F",  "2","TM250A")
			EndIf
		EndIf
	EndIf
EndIf
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX3     ³ Autor ³ Patricia A. Salomao  ³ Data ³17.11.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta o X3_VALID                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSX3()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Static Function AjustaSX3()

Local aArea    := GetArea()
Local lRedesp  := AliasInDic('DFV')	//-- Tabela de Redespacho.
Local cUsado1  := ''
Local cReserv1 := ''

dbSelectArea('SX3')
dbSetOrder(2)

If MsSeek("DTY_VALFRE") .And. ('V'$Upper(SX3->X3_VISUAL))
	RecLock('SX3', .F.)
	Replace X3_VISUAL  With ' '
EndIf

If lRedesp
	If MsSeek("DTY_TIPCTC") .And. !('REDESPACHO'$Upper(SX3->X3_CBOX))
		RecLock('SX3', .F.)
		Replace X3_VALID   With 'Pertence("123456")'
		Replace X3_CBOX    With '1=Por Viagem;2=Por Periodo;3=Por Premio;4=Adiantamento;5=Complemento;6=Por Carga;7=Redespacho'
		Replace X3_CBOXSPA With '1=Por Viaje;2=Por Periodo;3=Por Premio;4=Antecipo;5=Complemento;6=Por Carga;7=Redespacho'
		Replace X3_CBOXENG With '1=By trip;2=By period;3=By premium;4=Advance;5=Complement;6=Por Carga;7=Redespacho'
		MsUnlock()
	EndIf
Else
	If MsSeek("DTY_TIPCTC") .And. !('POR CARGA'$Upper(SX3->X3_CBOX))
		RecLock('SX3', .F.)
		Replace X3_VALID   With 'Pertence("123456")'
		Replace X3_CBOX    With '1=Por Viagem;2=Por Periodo;3=Por Premio;4=Adiantamento;5=Complemento;6=Por Carga'
		Replace X3_CBOXSPA With '1=Por Viaje;2=Por Periodo;3=Por Premio;4=Antecipo;5=Complemento;6=Por Carga'
		Replace X3_CBOXENG With '1=By trip;2=By period;3=By premium;4=Advance;5=Complement;6=Por Carga'
		MsUnlock()
	EndIf
EndIf

If DbSeek("DTY_STATUS") .And. !("#a250CBox()" $ SX3->X3_CBOX)
	RecLock("SX3", .F.)
	Replace X3_CBOX    With "#a250CBox()"
	Replace X3_CBOXSPA With "#a250CBox()"
	Replace X3_CBOXENG With "#a250CBox()"
	MsUnlock()
EndIf

If dbSeek("DTC_QTDVOL")
	cUsado1 :=SX3->X3_USADO
	cReserv1 :=SX3->X3_RESERV
	If dbSeek("DTY_QTDVOL") .And. SX3->X3_RESERV != cReserv1
		Reclock("SX3",.F.)
		SX3->X3_USADO := cUsado1
		SX3->X3_RESERV := cReserv1
		MsUnlock()
	EndIf

	If dbSeek("DTY_TAXBAN") .And. SX3->X3_RESERV != cReserv1
		Reclock("SX3",.F.)
		SX3->X3_USADO  := cUsado1
		SX3->X3_RESERV := cReserv1
		MsUnlock()
	EndIf	
EndIf

RestArea(aArea)

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Imp    ³ Autor ³ Patricia A. Salomao  ³ Data ³17.11.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula os impostos e mostra os valores na tela de Complemento ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³TMSA250Imp()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³logico                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±/*/
Function TMSA250Imp()

Local lRet     := .T.
Local nValIRRF := 0
Local nValINSS := 0
Local nValSEST := 0
Local nValISS  := 0
Local lTabDFI  := AliasIndic("DFI")
Local cRota    := ""
Local cCarga   := ""
Local cTipUso  := IIf(!lTabDFI .Or. nModulo==43,"1","2")

//-- Variaveis utilizadas pela funcao FA050NAT2 (Fina050)
Private lF050Auto := .T.
Private lAltera   := .F.
Private nOldValor := 0
Private nOldIrr   := 0
Private nOldIss   := 0
Private nOldInss  := 0
Private nOldSEST  := 0
Private nValDig   := 0
Private aAutoCab  

RegToMemory("SE2",.T.)
SED->(dbSetOrder(1))
SED->(MsSeek(xFilial('SED')+cNatuCTC))
m->e2_naturez := SED->ED_CODIGO
m->e2_valor   := M->DTY_VALFRE
SA2->(dbSetOrder(1))
SA2->(MsSeek(xFilial('SA2')+M->DTY_CODFOR+M->DTY_LOJFOR))
M->E2_FORNECE := SA2->A2_COD
M->E2_LOJA    := SA2->A2_LOJA
FA050NAT2()
nValIRRF := m->e2_irrf
nValINSS := m->e2_inss
nValSEST := m->e2_sest
nValISS  := m->e2_iss

If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
	cCarga := Posicione("DAK",4,xFilial("DAK")+DTY->DTY_IDENT,"DAK_COD")
	cRota  := Posicione("DAI",1,xFilial('DAI')+cCarga,"DAI_ROTA")
ElseIf cTipUso == "1" //--TMS
	cRota := Posicione("DTQ",2,xFilial('DTQ')+M->DTY_FILORI+M->DTY_VIAGEM,"DTQ_ROTA")
EndIf
//-- O ISS so' devera' ser cobrado nas viagens que utilizam Rotas Municipais.
//-- Portanto, se a Rota da Viagem NAO for Municipal (DA8_ROTMUN == 2), zerar o ISS
//-- calculado pelo financeiro
DA8->(DbSetOrder(1))
If DA8->(MsSeek(xFilial("DA8")+cRota)) .And. DA8->(FieldPos("DA8_ROTMUN")) > 0
	If DA8->DA8_ROTMUN == StrZero(2,Len(DA8->DA8_ROTMUN))
		nValISS := 0
	EndIf
EndIf

M->DTY_IRRF := nValIRRF
M->DTY_INSS := nValINSS
M->DTY_SEST := nValSEST
M->DTY_ISS  := nValISS

If Type('oEnchoice') <> 'U'
	oEnchoice:Refresh()
EndIf

Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ TMSA250GCH ³ Autor ³ Gilson da Silva     ³ Data ³ 28/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera cheques de despesas vinculados ao Contrato            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMA250GCH()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA250GCH (cAlias, nReg, nOpcx)

Local lRet        := .T.
Local lOk         := .T.

Local aNoFields   := {}
Local aYesFields  := {}
Local aColsSDG    := {}

Local nCont       := 0
Local nCntFor     := 0
Local nPosValBai  := 0
Local nPosAdto    := 0
Local nPosCodDes  := 0
Local nPosDoc     := 0
Local nPosBanco   := 0
Local nPosAgencia := 0
Local nPosConta   := 0
Local nPosCheque  := 0
Local nPosItem    := 0
Local nPosTotal   := 0

Local aArea       := GetArea()

Local cBanco      := ' '
Local cAgencia    := ' '
Local cConta      := ' '
Local cCheque     := ' '
Local cPrefixo    := TMA250GerPrf(cFilAnt)
Local cParcela    := ''
Local cTipAdtoPA  := Padr( "PA", Len( SE2->E2_TIPO ) )    // Gera Titulo de Adiantamento do Tipo "PA"
Local cHistor     := ''
Local aAltCpo     := {'DG_BANCO','DG_AGENCIA','DG_NUMCON','DG_NUMCHEQ'} //Vetor usado na rotina TA240ADTO
Local lTabDFI     := AliasIndic("DFI")
Local cTipUso     := IIf(!lTabDFI .Or. nModulo==43,"1","2")
Local cSeek       := ""
Local cViagem     := ""
Local cCarga      := ""
Local cNum        := ""
Local cSeekCTC    := ""
Local bWhileCTC   := {||.T.}
Local cTabCTC     := ""
Local cSeekSDG    := ""
Local bWhileSDG   := {||.T.}
Local cViagemDTY  := ""

Private aHeader    := {} //Vetor usado na rotina TA240ADTO
Private aCols      := {} //Vetor usado na rotina TA240ADTO
Private aHeaderSDG := {} //Vetor usado na rotina TA240ADTO
Private aAdtoViag  := {} //Vetor usado na rotina TA240ADTO
Private aSetKey    := {} //Vetor usado na rotina TA240ADTO
Private n          := 1  //Variavel usada na rotina TA240ADTO

If DTY->(FieldPos("DTY_CODOPE")) > 0 .And. DTY->DTY_CODOPE == '01'
	Help('',1,'TMSA25032') // O Pagamento do saldo do contrato será realizado pela Operadora de Frota.
	Return .F.
EndIf		
//Carrega o vetor aAdtoViag, com todos os adiantamentos da viagem que nao tem cheque informado.
dbSelectArea("SX3")
dbSetOrder(1)
MsSeek("SDG")
While !EOF() .And. (x3_arquivo == "SDG")
	IF X3USO(x3_usado) .And. cNivel >= x3_nivel .And. ;
		AllTrim(x3_campo)$'DG_DOC.DG_CODDES.DG_DESCRI.DG_TOTAL.DG_VALCOB.DG_VALBAI.DG_SALDO.DG_DATVENC.DG_NUMSEQ.DG_TIPDES.DG_BANCO.DG_AGENCIA.DG_NUMCON.DG_NUMCHEQ.DG_ITEM'
		AAdd(aHeaderSDG,{ TRIM(x3titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo,x3_context } )
	EndIf
	dbSkip()
EndDo

//Posiciona os campos na GetDados
nPosDoc     := Ascan(aHeaderSDG, {|x| AllTrim(x[2]) == 'DG_DOC' })
nPosCodDes  := Ascan(aHeaderSDG, {|x| AllTrim(x[2]) == 'DG_CODDES' })
nPosValBai  := Ascan(aHeaderSDG, {|x| AllTrim(x[2]) == 'DG_VALBAI' })
nPosBanco   := Ascan(aHeaderSDG, {|x| AllTrim(x[2]) == 'DG_BANCO' })
nPosAgencia := Ascan(aHeaderSDG, {|x| AllTrim(x[2]) == 'DG_AGENCIA' })
nPosConta   := Ascan(aHeaderSDG, {|x| AllTrim(x[2]) == 'DG_NUMCON' })
nPosCheque  := Ascan(aHeaderSDG, {|x| AllTrim(x[2]) == 'DG_NUMCHEQ' })
nPosItem    := Ascan(aHeaderSDG, {|x| AllTrim(x[2]) == 'DG_ITEM' })
nPosTotal   := Ascan(aHeaderSDG, {|x| AllTrim(x[2]) == 'DG_TOTAL' })
aAdtoViag   := {}
aColsSDG    := {}

If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
	cCarga    := Posicione("DAK",4,xFilial("DAK")+DTY->DTY_IDENT,"DAK_COD")
	cNum      := cCarga //Na pesquisa que usa a variavel cNum e utilizado o numero da viagem
	cTabCTC   := "DAK"
	cSeekCTC  := xFilial("DAK")+cCarga+DAK->DAK_SEQCAR
	bWhileCTC := {|| DAK->(!Eof()) .And. DAK->(DAK_FILIAL+DAK_COD+DAK_SEQCAR) == cSeekCTC }
	SDG->(dbSetOrder(8))
	cSeekSDG  := xFilial("SDG")+DTY->(DTY_TIPUSO + DTY_IDENT + DTY_CODVEI)
	bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_TIPUSO+DG_IDENT+DG_CODVEI) == cSeekSDG }
ElseIf cTipUso == "1" //--TMS
	cTabCTC   := "DTR"
	cNum      := DTY->DTY_VIAGEM //Na pesquisa que usa a variavel cNum e utilizado o numero da viagem
	cSeekCTC  := xFilial("DTR")+DTY->(DTY_FILORI + DTY_VIAGEM)
	bWhileCTC := {|| DTR->(!Eof()) .And. DTR->(DTR_FILIAL+DTR_FILORI+DTR_VIAGEM) == cSeekCTC }
	SDG->(dbSetOrder(5))
	cSeekSDG  := xFilial("SDG")+DTY->(DTY_FILORI + DTY_VIAGEM + DTY_CODVEI)
	bWhileSDG := {|| SDG->(!Eof()) .And. SDG->(DG_FILIAL+DG_FILORI+DG_VIAGEM+DG_CODVEI) == cSeekSDG }
EndIf
//Verifica se existe complemento de Viagem para esse contrato
(cTabCTC)->(dbSetOrder(1)) //Todas as tabelas usam a mesma ordem -> DTR_FILIAL+DTR_FILORI+DTR_VIAGEM+DTR_ITEM
If (cTabCTC)->(dbSeek(cSeekCTC))
	While Eval(bWhileCTC)
		RegToMemory(cTabCTC)
		
		//Verifica se Existe  despesa para o complemento
		If SDG->(dbSeek(cSeekSDG))
			While Eval(bWhileSDG)
				//Pegar despesas originadas do complemento da viagem e tambem a do contrato de carreteiro
				If (SDG->DG_ORIGEM != "DTR") .AND. (SDG->DG_ORIGEM != "DTY")
					SDG->(dbSkip())
					Loop
				EndIf
				
				DT7->(dbSetOrder(1)) //DT7_FILIAL+DT7_CODDES
				If DT7->(MsSeek(xFilial("DT7")+SDG->DG_CODDES))
					If DT7->DT7_MOVBCO <> '1' .Or. !Empty(SDG->DG_NUMCHEQ)//Verifica se a despesa movimenta o financeiro
						SDG->(dbSkip()) //e se o cheque ja foi informado, nesses casos o registro nao sera mostrado.
						Loop
					EndIf
				EndIf
				
				AAdd(aColsSDG,Array(Len(aHeaderSDG)+1))
				For nCntFor := 1 To Len(aHeaderSDG)
					If	aHeaderSDG[nCntFor,10] != "V"
						aColsSDG[Len(aColsSDG),nCntFor]:=SDG->(FieldGet(FieldPos(aHeaderSDG[nCntFor,2])))
					Else
						aColsSDG[Len(aColsSDG),nCntFor]:=CriaVar(aHeaderSDG[nCntFor,2])
					EndIf
				Next
				aColsSDG[Len(AColsSDG),nPosValBai]       := SDG->DG_VALCOB - SDG->DG_SALDO  //-- Valor baixado
				aColsSDG[Len(aColsSDG),Len(aHeaderSDG)+1]:=.F.
				
				SDG->(dbSkip())
			EndDo
		EndIf
		
		If Len(aColsSDG) >= 1
			nPosAdto := Ascan(aAdtoViag, {|x|  x[1] == DTY->DTY_CODVEI })
			
			If nPosAdto > 0
				AAdd(aAdtoViag[nPosAdto][2], aClone(aColsSDG))
			Else
				AAdd(aAdtoViag,{ DTY->DTY_CODVEI, aClone(aColsSDG)})
			EndIf
		Else
			Help(' ', 1, 'TMSA24040') //"Nao existem despesas em aberto para serem selecionadas"
			lRet := .F.
		EndIf
		If cTipUso == "1" //--Viagem
			(cTabCTC)->(dbSkip())
		ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
			Exit
		EndIf
	EndDo
Else
	If cTipUso == "1" //Viagem
		Help( ' ', 1, 'TMSA24002') //-- Complemento de viagem nao encontrado (DTR).
	ElseIf cTipUso == "2" .And. lTabDFI //--OMS com Frete Embarcador
		MsgAlert("Veiculo nao encontrado")
	EndIf
	lRet := .F.
EndIf

If lRet
	//--REVER, preciso ver como ficara isso no OMS
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Parametros utilizados pela funcao TMSFillGetDados()                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aNoFields  := {"DTR_FILORI","DTR_VIAGEM","DTR_FILVGE","DTR_NUMVGE","DTR_OBS"} //Campos que Nao Deverao aparecer na Getdados
	
	Aadd( aNoFields, "DTR_DATINI" )
	Aadd( aNoFields, "DTR_HORINI" )
	Aadd( aNoFields, "DTR_DATFIM" )
	Aadd( aNoFields, "DTR_HORFIM" )
	Aadd( aNoFields, "DTR_TMPVGE" )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta aHeader e aCols Do Complemento da Viagem                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TMSFillGetDados( nOpcx, 'DTR', 1,xFilial( 'DTR' ) + DTY->DTY_FILORI + DTY->DTY_VIAGEM , { ||	DTR->DTR_FILIAL + DTR->DTR_FILORI + DTR->DTR_VIAGEM}, ;
	{ || .T. }, aNoFields,	aYesFields )
	
	TA240Adto( nOpcx,DTY->DTY_FILORI, DTY->DTY_VIAGEM, DTY->DTY_CODVEI, aAltCpo, Len(aCols))
	
	nPosAdto := Ascan(aAdtoViag, {|x|  x[1] == DTY->DTY_CODVEI })
	
	Begin Transaction
	If !Empty(aAdtoViag[nPosAdto,2,1,nPosCheque])
		For nCont := 1  To Len(aAdtoViag[nPosAdto][2])
			cBanco   :=  aAdtoViag[nPosAdto,2,nCont,nPosBanco]
			cAgencia :=  aAdtoViag[nPosAdto,2,nCont,nPosAgencia]
			cConta   :=  aAdtoViag[nPosAdto,2,nCont,nPosConta]
			cCheque  :=  aAdtoViag[nPosAdto,2,nCont,nPosCheque]
			
			SDG->(dbSetOrder(1)) //DG_FILIAL+DG_DOC+DG_CODDES+DG_ITEM
			If SDG->(MsSeek(cSeek:=xFilial("SDG")+aAdtoViag[nPosAdto,2,nCont,nPosDoc]+;
				aAdtoViag[nPosAdto,2,nCont,nPosCodDes]+aAdtoViag[nPosAdto,2,nCont,nPosItem]))
				cParcela := SDG->DG_PARC
				cParcela := Iif(cParcela == "00", "01", cParcela)
				cHistor  := "PARCELA TITULO = " + cParcela
				
				cViagemDTY := PadR(DTY->DTY_VIAGEM,Len(SE2->E2_NUM))
				SE2->(dbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
				If SE2->(dBSeek(xFilial("SE2")+cPrefixo+cViagemDTY+cParcela+cTipAdtoPA+DTY->DTY_CODFAV+DTY->DTY_LOJFAV))
					Reclock("SE2",.F.)
					SE2->E2_BCOPAG  := cBanco
					SE2->E2_NUMBCO  := cCheque
					SE2->E2_IMPCHEQ := "S"
					If Empty(SE2->E2_HIST)
						SE2->E2_HIST := cHistor
					EndIf
					MsUnlock()
				EndIf
				
				cViagemDTY := PadR(DTY->DTY_VIAGEM,Len(SE5->E5_NUMERO))
				SE5->(dbSetOrder(3)) //E5_FILIAL+E5_BANCO+E5_AGENCIA+E5_CONTA+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+DTOS(E5_DATA)
				If SE5->(dBSeek(xFilial("SE5")+cBanco+cAgencia+cConta+cPrefixo+cViagemDTY+cParcela+cTipAdtoPA))
					Reclock("SE5",.F.)
					SE5->E5_BANCO 	:= cBanco
					SE5->E5_AGENCIA	:= cAgencia
					SE5->E5_CONTA	:= cConta
					SE5->E5_NUMCHEQ	:= cCheque
					MsUnlock()
				EndIf

				cViagemDTY := PadR(DTY->DTY_VIAGEM,Len(SEF->EF_TITULO))
				SEF->(dbSetOrder(3)) //EF_FILIAL+EF_PREFIXO+EF_TITULO+EF_PARCELA+EF_TIPO+EF_NUM+EF_SEQUENC
				If !SEF->(dBSeek(xFilial("SEF")+cPrefixo+cViagemDTY+cParcela+cTipAdtoPA))
					Reclock("SEF",.T.)
					SEF->EF_FILIAL  := xFilial()
					SEF->EF_NUM     := cCheque
					SEF->EF_BANCO   := cBanco
					SEF->EF_AGENCIA := cAgencia
					SEF->EF_CONTA   := cConta
					SEF->EF_DATA    := dDataBase
					SEF->EF_VALOR   := SE2->E2_VALOR
					SEF->EF_BENEF   := SE2->E2_NOMFOR
					SEF->EF_PREFIXO := SE2->E2_PREFIXO
					SEF->EF_TITULO  := SE2->E2_NUM
					SEF->EF_PARCELA := SE2->E2_PARCELA
					SEF->EF_TIPO    := SE2->E2_TIPO
					SEF->EF_FORNECE := SE2->E2_FORNECE
					SEF->EF_LOJA    := SE2->E2_LOJA
					SEF->EF_HIST    := SE2->E2_HIST
					SEF->EF_LIBER   := "S"
					SEF->EF_ORIGEM  := "TMSA250"
					SEF->EF_SEQUENC := ""
					SEF->EF_TERCEIR := .F.
					MsUnlock()
				Else
					Reclock("SEF",.F.)
					SEF->EF_BANCO   := cBanco
					SEF->EF_AGENCIA := cAgencia
					SEF->EF_CONTA   := cConta
					SEF->EF_NUM     := cCheque
					MsUnlock()
				EndIf

				Reclock("SDG",.F.)
				SDG->DG_BANCO   := cBanco
				SDG->DG_AGENCIA := cAgencia
				SDG->DG_NUMCON  := cConta
				SDG->DG_NUMCHEQ := cCheque
				MsUnlock()
			EndIf
		Next
	Else
		Help('',1,'TMSA25057') //-- Informe o numero do cheque...
		lRet := .F.
	EndIf
	End Transaction
EndIf

RestArea(aArea)
Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TMSA250SLD³ Autor ³ Rodrigo Gomes         ³ Data ³04/10/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua o pagamento de saldo para o contrato de carreteiro  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista Resp.³  Data  ³ Bops ³ Manutencao Efetuada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³  /  /  ³      ³                                        ³±±
±±³              ³  /  /  ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA250SLD(cAlias, nReg, nOpc)

Local cAliasE    := "DTY"
Local aCpoEnch   := {"DTY_FILIAL","DTY_VIAGEM","DTY_NUMCTC","DTY_CODFOR","DTY_LOJFOR","DTY_NOMFOR",""}
Local aAlterEnch := {""}
Local aPos       := {C(015),C(002),C(066),C(228)}
Local nModelo    := 3	// Se for diferente de 1 desabilita execucao de gatilhos estrangeiros
Local lF3        := .F.	// Indica se a enchoice esta sendo criada em uma consulta F3 para utilizar variaveis de memoria
Local lMemoria   := .T.	// Indica se a enchoice utilizara variaveis de memoria ou os campos da tabela na edicao
Local lColumn    := .F.	// Indica se a apresentacao dos campos sera em forma de coluna
Local caTela     := ""	// Nome da variavel tipo "private" que a enchoice utilizara no lugar da propriedade aTela
Local lNoFolder  := .F.	// Indica se a enchoice nao ira utilizar as Pastas de Cadastro (SXA)
Local lProperty  := .T.	// Indica se a enchoice nao utilizara as variaveis aTela e aGets, somente suas propriedades com os mesmos nomes
Local aButtons   := {}
Local oDlg       := NIL
Local aArea      := GetArea()
Local nOpcA      := 0
Local INCLUI     := .F.
Local cPrefixo   := TMA250GerPrf(cFilAnt)
Local cParcela   := StrZero(1, Len(SE2->E2_PARCELA))
Local cTipCTC    := Padr( GetMV("MV_TPTCTC"), Len( SE2->E2_TIPO ) )    // Tipo Contrato de Carreteiro
Local cFilContr  := DTY->DTY_FILIAL
Local cNrContr   := DTY->DTY_NUMCTC
Local cNrViag    := DTY->DTY_VIAGEM
Local cFilOriDTY := DTY->DTY_FILORI
Local cCodOper   := DTY->DTY_CODOPE
Local cCtrComp   := DTY->DTY_TIPCTC
Local cFornec    := Iif(!Empty(DTY->DTY_CODFAV),DTY->DTY_CODFAV,DTY->DTY_CODFOR)
Local cLoja      := Iif(!Empty(DTY->DTY_LOJFAV),DTY->DTY_LOJFAV,DTY->DTY_LOJFOR)
Local nVlrSld    := CriaVar("E2_ISS",.F.)
Local nVlrAdiant := CriaVar("E2_ISS",.F.) //Valor que já foi pago mesmo o que ja foi compensado
Local nVlrCtr    := CriaVar("E2_ISS",.F.) //Valor do Frete a pagar (Contrato do Carreteiro)
Local nVlrAdia   := CriaVar("E2_ISS",.F.) //Valor demosntrado na tela (Valor do titulo - Saldo)
Local oVlrSld    := NIL
Local aRecNDF    := {} // Array contendo os Recnos dos titulos NDF/PA
Local aRecSE2    := {} // Array contendo os Recnos do titulo principal NFF
Local cSeek      := ""
Local cAliasQry  := GetNextAlias()
Local cFil       := ""
Local cFilDeb    := ""
Local cTipDeb    := ""
Local aAreaDTQ   := DTQ->(GetArea())
Local cViagem    := ""
Local lLibCTC    := SuperGetMV( 'MV_LIBCTC',, .F. )
Local lTabDFI    := AliasIndic("DFI")
Local cTipUso    := Iif(!lTabDFI .Or. nModulo==43,"1","2")
Local cCarga     := ""
Local bWhile     := {||.T.}
Local cFiltro    := ""
Local nIndex     := 0
Local cArqCTC    := ""
Local lTM250BCO  := ExistBlock('TM250BCO')
Local aParam     := {}
Local lDigita    := .T.
Local lDigVlr    := .T.
Local lRet		   := .T.
Local cPrefContr := TMA250GerPrf(cFilOriDTY) 
Local cVsRepom   := SuperGetMV('MV_VSREPOM',,'1')  
Local cTMSOPdg   := SuperGetMV('MV_TMSOPDG',,'0') 
Local aRetorno   := {{}}                          
Local lEmptyTptCTC := .F. // Verifica se o parametro de Tipo do Contrato de Carreteiro esta vazio
Local aAreaPam
Local lLibParcela	:= .T.
Local aConsCard	:= {}
Local cQuery		:= ""
Local cAliasQry	:= ""
Local cStatus		:= ""
Local nRetParc	:= ""
Local cParc
Local cIdOpe		:= ""
Local cIdOpePri	:= ""
Local aRetorn   	:= {}
Local nTaxBan		:= 0  

//--Variaveis Private da Funcao
Private nVlrPagto := CriaVar("E2_ISS",.F.)
Private cBanco    := CriaVar("DG_BANCO",.F.)
Private cAgencia  := CriaVar("DG_AGENCIA",.F.)
Private cConta    := CriaVar("DG_NUMCON",.F.)
Private cCheque   := CriaVar("DG_NUMCHEQ",.F.)
Private dDtEmis   := dDataBase
Private nSaldo    := 0
Private oVlrCtr
Private oVlrAdia
Private oVlrImp
Private oVlrPagto
Private oBanco
Private oAgenc
Private oConta
Private oCheque
Private oDtEmis
                                                                     
If DTY->(FieldPos("DTY_CODOPE")) > 0 .And. ((DTY->DTY_CODOPE == '01') .Or. (lLibCTC .And. DTY->DTY_CODOPE  == '02'))
	Help("",1,"TMSA25032")  // O Pagamento do saldo do contrato será realizado pela Operadora de Frota.
	Return .F.
ElseIf DTY->DTY_STATUS == '9'
	MsgAlert(STR0155 + ": " + DTY->DTY_NUMCTC + " " + STR0156) //--"O Contrato "..."esta bloqueado para pagamento!"
	Return .F.
ElseIf (DTY->DTY_STATUS == '5' .Or. DTY->DTY_STATUS == '4' ) .And. aRotina[nOpc,4] == 4
	MsgAlert(STR0155 + ": " + DTY->DTY_NUMCTC + " " + STR0178) //--"O Contrato "..."ja foi quitado!"	
	Return .F.           
ElseIf lLibCTC .And. DTY->DTY_STATUS == '2'
	Help("",1,"TMSA25034") //--"Pagamento de Saldo nao permitido para contratos com Status:'Aguard.Lib.Pagto.'")
	Return .F.
ElseIf ExistBlock('TM250VLD')
	If !ExecBlock("TM250VLD",.F.,.F.,{ DTY->DTY_FILORI, DTY->DTY_VIAGEM}) //--POnto de Entrada que verifica se o pagamento pode ser efetuado.
		Help("",1,"TMSA25038") //--Pagamento de Saldo nao permitido para contratos em que a viagem nao esteja encerrada.
		Return .F.
	EndIf	                  	
EndIf

SA2->(dbSetOrder(1))
If SA2->(MsSeek(xFilial('SA2')+cFornec+cLoja)) .And. !Empty(SA2->A2_FILDEB)
	If !Empty(DTY->DTY_FILDEB) .And. cFilAnt <> DTY->DTY_FILDEB
		Help("",1,"TMSA25031",,DTY->DTY_FILDEB,02,40) // Pagamento do saldo do contrato deve ser efetuado na Filial de Debito.
		RestArea(aAreaDTQ)
		RestArea(aArea)
		Return .F.
	EndIf
EndIf

If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
	aCpoEnch := {"DTY_FILIAL",""          ,"DTY_NUMCTC","DTY_CODFOR","DTY_LOJFOR","DTY_NOMFOR",""}
ElseIf cTipUso == "1" //--TMS
	aCpoEnch := {"DTY_FILIAL","DTY_VIAGEM","DTY_NUMCTC","DTY_CODFOR","DTY_LOJFOR","DTY_NOMFOR",""}
EndIf

//-- REVER PARA CODEBASE
If (lLibCTC .And. (IIf(aRotina[nOpc,4]==4,DTY->DTY_STATUS == '3',DTY->DTY_STATUS $ '3|4|5') .Or. (Empty(DTY->DTY_STATUS) .And. Empty(DTY->DTY_NUMPC)))) .Or. ;
	!lLibCTC
	
	nOpc := aRotina[nOpc,4]
	
	//-- Se o parametro MV_TPTCTC nao estiver preenchido
	If Empty(cTipCTC)
		If Len(cFilAnt) > 2
			Final(STR0186,STR0187)//--'O parametro MV_TPTCTC deve ser preenchido quando a Gestão Corporativa','estiver ativa.'
		Else
			cTipCTC := Padr( "C"+cFilAnt, Len( SE2->E2_TIPO ) ) // Tipo Contrato de Carreteiro
		EndIf
		lEmptyTptCTC:= .T.// Verifica se o parametro de Tipo do Contrato de Carreteiro esta vazio
	EndIf
	
	Aadd(aButtons,{"S4WB005N", {|| Fc050Con()}, STR0055})  //"Histórico de títulos a pagar"
	SE2->(DbSetOrder(1))
	
	// Retorna todas viagens do contrato
	#IFDEF TOP
		cAliasQry := GetNextAlias()
		If lTabDFI .And. cTipUso=="2"
			cQuery := " SELECT DTY_FILIAL, DTY_IDENT "
		Else
			cQuery := " SELECT DTY_FILIAL, DTY_VIAGEM "
		EndIf
		cQuery += "  FROM " + RetSqlName("DTY") + " DTY "
		cQuery += "  WHERE DTY_FILIAL = '" + cFilContr + "' "
		cQuery += "    AND DTY_FILORI = '" + cFilOriDTY + "' "
		cQuery += "    AND DTY_NUMCTC = '" + cNrContr + "' "
		cQuery += "    AND DTY.D_E_L_E_T_ = ' ' "
		If lTabDFI .And. cTipUso=="2"
			cQuery += "  GROUP BY DTY_FILIAL, DTY_IDENT "
		Else
			cQuery += "  GROUP BY DTY_FILIAL, DTY_VIAGEM "
		EndIf
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		bWhile := {|| (cAliasQry)->(!Eof()) }
	#ELSE
		cAliasQry := "DTY"
		DTY->(dbSetOrder(4))
		If DTY->(MsSeek(cSeek := xFilial("DTY")+cFilOriDTY+cNrContr))
			bWhile := {|| DTY->(!Eof()) .And. DTY->DTY_FILIAL+DTY->DTY_FILORI+DTY->DTY_NUMCTC == cSeek }
		EndIf
	#ENDIF
	
	While Eval(bWhile)
		If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
			cCarga += Posicione("DAK",4,xFilial("DAK")+(cAliasQry)->DTY_IDENT,"DAK_COD") + "|"
		ElseIf cTipUso == "1" //--TMS
			cViagem += (cAliasQry)->DTY_VIAGEM + "|"
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	
	If !Empty(cViagem) .Or. !Empty(cCarga)
		If !Empty(cViagem)
			cViagem := SubStr(cViagem,1,Len(cViagem)-1)
		EndIf
		If !Empty(cCarga)
			cCarga := SubStr(cCarga,1,Len(cCarga)-1)
		EndIf
	Else
		If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
			cCarga := Posicione("DAK",4,xFilial("DAK")+(cAliasQry)->DTY_IDENT,"DAK_COD")
		ElseIf cTipUso == "1" //--TMS
			cViagem := DTY->DTY_VIAGEM
		EndIf
	EndIf
	
	#IFDEF TOP
		(cAliasQry)->(DbCloseArea())
	#ENDIF
	
	// Valor Total do frete a pagar(Valor do Contrato).
	#IFDEF TOP
		cAliasQry := GetNextAlias()
		cQuery := " SELECT DTY_FILDEB, SUM(DTY_VALFRE) DTY_VALFRE, MAX(DTY_CODFAV) DTY_CODFAV,MAX(DTY_LOJFAV) DTY_LOJFAV "
		cQuery += "  FROM " + RetSqlName("DTY") + " DTY "
		cQuery += "  WHERE DTY_FILIAL = '" + cFilContr + "' "
		cQuery += "    AND DTY_FILORI = '" + cFilOriDTY + "' "
		cQuery += "    AND DTY_NUMCTC = '" + cNrContr + "' "
		cQuery += "    AND DTY.D_E_L_E_T_ = ' ' "
		cQuery += "  GROUP BY DTY_FILIAL, DTY_FILDEB "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
		bWhile := {|| (cAliasQry)->(!Eof()) }
	#ELSE
		cAliasQry := "DTY"
		DTY->(dbSetOrder(4))
		If DTY->(MsSeek(cSeek := xFilial("DTY")+cFilOriDTY+cNrContr))
			bWhile := {|| DTY->(!Eof()) .And. DTY->DTY_FILIAL+DTY->DTY_FILORI+DTY->DTY_NUMCTC == cSeek }
		EndIf
	#ENDIF
	
	While Eval(bWhile)
		//-- Verifica a Filial de Debito
		cFilDeb  := (cAliasQry)->DTY_FILDEB                 
		If lEmptyTptCTC
			cTipDeb := Padr( "C"+cFilDeb, Len( SE2->E2_TIPO ) )
			cTipCTC := If(cFilDeb <> cFilAnt, cTipDeb, cTipCTC)
		EndIf
		//-- Verifica se existe favorecido para o fornecedor
		If !Empty((cAliasQry)->DTY_CODFAV)
			cFornec := (cAliasQry)->DTY_CODFAV
			cLoja   := (cAliasQry)->DTY_LOJFAV
		EndIf
		If DTY->(FieldPos('DTY_TAXBAN')>0)
			nTaxBan := DTY->DTY_TAXBAN 
		EndIf
		cPrefixo := TMA250GerPrf(cFilDeb)
		nVlrCtr  += (cAliasQry)->DTY_VALFRE
		//Saldo a pagar do contrato
		// -- Posiciona no titulo principal para a enchoice
		// -- Adiciona no aRecSE2 o titulo principal para utilizacao na rotina de Compensacao automatica
		If !Empty(cFil:=FwFilial("SE2"))
			cFil := If(cFilDeb <> cFilAnt .And. lEmptyTptCTC, cFilDeb, cFilAnt)    
		Else
			cFil:=xFilial("SE2")
		EndIf
		If SE2->(MsSeek(cFil+cPrefixo+cNrContr+cParcela+cTipCTC+cFornec+cLoja))
			Aadd(aRecSE2,SE2->(RecNo()))
			nSaldo  += SE2->E2_SALDO
		Else
			//Help de erro					
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	#IFDEF TOP
		(cAliasQry)->(DbCloseArea())
	#ENDIF
	RestArea(aArea)
	
	cPrefContr := TMA250GerPrf(cFilOriDTY)
	
	// -- Procura pelos adiantamentos gerados no contrato de carreteiro (NDF/PA)
	aRecNDF    := A250PsqAdi(cFornec,cLoja,cPrefixo,cFilContr,cNrContr,cViagem,cCarga,@nVlrAdiant,,cPrefContr,cCtrComp)
	
	//Verifica se existe abatimento
	nVlrAdiant += SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",1,dDataBase,SE2->E2_FORNECE)
	
	//Adiantamento = Pagamentos antecipados+Abatimento+Impostos+Taxas+Pagamentos parciais
	If nSaldo > 0
		nSaldo := nSaldo - nVlrAdiant			
	EndIf
	nVlrSld  := nSaldo
	nVlrAdia := nVlrCtr - nSaldo
	
	If ExistBlock('TM250BCO')
		aParam := ExecBlock('TM250BCO',.F.,.F.)
		If ValType(aParam) == "A"
			cBanco   := aParam[1]
			cAgencia := aParam[2]
			cConta   := aParam[3]
			lDigita  := aParam[4]
			Iif(len(aParam) == 5 .and. Valtype(aParam[5]) == "C",cCheque := aParam[5],)
		EndIf
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE STR0056 + Iif(nOpc==5,' - '  + STR0179,'') FROM C(171),C(167) TO C(492),C(624) PIXEL //Estorno//Pagamento de Saldo
	
	// Cria as Groups do Sistema
	@ C(070),C(003) TO C(102),C(212) LABEL STR0057 PIXEL OF oDlg
	@ C(108),C(003) TO C(140),C(212) LABEL STR0058 PIXEL OF oDlg
	
	// Chamadas da Enchoice do Sistema
	// INCLUI = True  --> Traz Enchoice vazia pronta para Inclusao
	// INCLUI = False --> Traz Enchoice com o Registro definido pela variavel nReg
	RegToMemory(cAliasE, INCLUI, .F.)
	M->DTY_NOMFOR := Posicione("SA2",1,xFilial("SA2")+M->DTY_CODFOR+M->DTY_LOJFOR,"A2_NOME")
	Enchoice(	cAliasE,nReg,nOpc,,,,aCpoEnch,aPos, aAlterEnch,nModelo,,,,oDlg,lF3,;
	lMemoria,lColumn,caTela,lNoFolder,lProperty)                   		

	If cTMSOPdg == '2' .And. ((cVsRepom == '2' .And. cCodOper == '01') .Or. cCodOper == '02')
		lDigita:= .F.
		lDigVlr:= .F.
		nVlrPagto := nVlrSld
		DEG->(DbSetOrder(1))
		If DEG->(MsSeek(xFilial('DEG')+cCodOper))
			cBanco 	:= DEG->DEG_BANCO
			cAgencia := DEG->DEG_AGENCI
			cConta  	:= DEG->DEG_NUMCON
		EndIf
	ElseIf nOpc == 5	
		lDigita := .F.
		lDigVlr := .F.				
	EndIf	
	// Cria Componentes Padroes do Sistema
	@ C(078),C(006) Say STR0059 Size C(029),C(008) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(078),C(057) Say STR0060 Size C(034),C(008) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(078),C(107) Say STR0061 Size C(029),C(008) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(078),C(158) Say STR0062 Size C(015),C(008) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(087),C(006) MsGet oVlrCtr		Var nVlrCtr   PICTURE  PesqPict("SE2","E2_ISS") When .F. Size C(050),C(009) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(087),C(057) MsGet oVlrAdia	Var nVlrAdia  PICTURE  PesqPict("SE2","E2_ISS") When .F. Size C(050),C(009) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(087),C(107) MsGet oVlrPagto	Var nVlrPagto Valid TMSA250Cal(@nVlrSld,@oVlrSld,nVlrAdia,nVlrCtr) When lDigVlr PICTURE  PesqPict("SE2","E2_ISS") Size C(050),C(009) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(087),C(158) MsGet oVlrSld		Var nVlrSld   PICTURE  PesqPict("SE2","E2_ISS") When .F. Size C(050),C(009) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(116),C(007) Say STR0063 Size C(017),C(008) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(116),C(036) Say STR0064 Size C(021),C(008) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(116),C(067) Say STR0065 Size C(028),C(008) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(116),C(106) Say STR0066 Size C(027),C(008) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(116),C(161) Say STR0067 Size C(030),C(008) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(125),C(007) MsGet oBanco  Var cBanco	F3 "SA6"	Valid CarregaSa6(@cBanco,,,.T.)						When lDigita Size C(023),C(009) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(125),C(036) MsGet oAgenc  Var cAgencia			Valid CarregaSa6(@cBanco,@cAgencia,,.T.)				When lDigita Size C(023),C(009) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(125),C(067) MsGet oConta  Var cConta				Valid CarregaSa6(@cBanco,@cAgencia,@cConta,.T.,,.T.)	When lDigita Size C(037),C(009) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(125),C(106) MsGet oCheque Var cCheque				Valid fa080Cheq() When lDigita Size C(051),C(009) COLOR CLR_BLACK OF oDlg PIXEL
	@ C(125),C(161) MsGet oDtEmis Var dDtEmis Size C(032),C(009) COLOR CLR_BLACK OF oDlg PIXEL
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||nOpca:=1, oDlg:End()},{||oDlg:End()},, aButtons )
	// -- Se confirmou a operacao efetua gravacao
If nOpcA == 1
	Begin Transaction
		If nOpc == 4
		 If cCodOper == '02'	//--Pamcard
			DTR->(DbSetOrder(1))
			If DTR->(dbSeek(xFilial('DTR')+DTY->(DTY_FILORI)+DTY->(DTY_VIAGEM)))
               	cIdOpePri := ""
               	cIdOpe    := ""

				// Se cartao Cancelado --> Validar a parcela na Pamcardy: Parcela Efetivada --> Libera pagamento, sem liberar o pagto na Pamcardy.
				// Se Cartao <> Cancelado --> Libera processo normal inclusive liberar pagto na Pamcardy.
				If  (DUP->( FieldPos('DUP_IDOPE') ) > 0)					
		
                    cAliasQry   := GetNextAlias()
                    cQuery := ""
                    cQuery      += " SELECT DUP.DUP_IDOPE " + CRLF
                    cQuery      += " FROM " + RetSqlName ("DUP") + " DUP " + CRLF
                    cQuery      +=  " WHERE DUP.DUP_FILIAL = '" + xFilial ("DUP") + "' " + CRLF
                    cQuery      +=    " AND DUP.DUP_FILORI = '" + DTY->DTY_FILORI + "' " + CRLF
                    cQuery      +=    " AND DUP.DUP_VIAGEM = '" + DTY->DTY_VIAGEM + "' " + CRLF
                    cQuery      +=    " AND DUP.D_E_L_E_T_ = ' ' " + CRLF 
                    cQuery := ChangeQuery(cQuery)
                    dbUseArea( .T., "TOPCONN", TCGENQRY(, ,cQuery), cAliasQry, .F., .T.)
	
                    If (cAliasQry)->( !Eof() )
	                    While (cAliasQry)->( !Eof() )
	                    	
	                    	If (DUP->( FieldPos('DUP_CONDUT') ) > 0)
								IF DUP->DUP_CONDUT == '1' //--PRINCIPAL
									cIdOpePri:= Alltrim((cAliasQry)->DUP_IDOPE )
									Exit
								Else
									cIdOpe:= Alltrim((cAliasQry)->DUP_IDOPE )
								EndIf
							Else
								cIdOpe:= Alltrim((cAliasQry)->DUP_IDOPE )
	                    	EndIf

							(cAliasQry)->( DbSkip() )
						EndDo
					EndIf
                        
					(cAliasQry)->( DbCloseArea() )
				EndIF 

				//--Consulta para saber se o Status do cartão está bloqueado..
				aRetCNPJ   := PamCNPJEmp(DTR->DTR_CODOPE, DTR->DTR_FILORI) //Função para obter CNPJ da contrante e filial de origem
				
				//-- Montagem Array para Integração com PamCard
				AAdd(aConsCard,{'viagem.contratante.documento.numero',aRetCNPJ[1]})
				AAdd(aConsCard,{'viagem.unidade.documento.tipo'      ,aRetCNPJ[2]})
				AAdd(aConsCard,{'viagem.unidade.documento.numero'    ,aRetCNPJ[3]})
				AAdd(aConsCard,{'viagem.cartao.numero', Iif( !Empty(cIdOpePri), cIdOpePri, cIdOpe) })

				lRet := PamFindCar(aConsCard, .T., ,@cStatus)
			Endif
			
			//Pegar o status do cartao
			If cStatus == '3' //--Cancelado
				DTQ->(dbSetOrder(2))
				If DTQ->(dbSeek(xFilial('DTQ')+DTY->DTY_FILORI+DTY->DTY_VIAGEM))
					
					aRetorn := PamGetParc(DTY->DTY_FILORI, AllTrim(DTY->DTY_VIAGEM), aRetCNPJ,DTQ->DTQ_IDOPE )
					
					nPos := Ascan(aConsCard ,{ | e | e[1] == 'viagem.cartao.numero' })
					If nPos > 0
						ADel(aConsCard ,nPos)
						aAdd(aConsCard, {'viagem.cartao.numero', aRetorn[1][nPos]})
					EndIf
				EndIf
				If cIdOpe <> aConsCard[nPos]
					MsgAlert(STR0221 +" "+ cIdOpe )
				   lRet := .F.
				EndIf
			EndIf			
		 EndIf		
							
		  If lRet							
				If TMSA250Grv(cPrefixo,cNrContr,cParcela,cTipCTC,cFornec,cLoja,aRecNDF,aRecSE2,cFil,cCodOper, nOpc, ,nTaxBan)						
						If lTM250SLD
							ExecBlock("TM250SLD",.F.,.F.,{ DTY->DTY_FILIAL, DTY->DTY_VIAGEM, cNrContr })
						EndIf
						If lLibParcela
							If cTMSOPdg == '2' .And. ((cVsRepom == '2' .And. cCodOper == '01') .Or. cCodOper == '02')
								aRetCNPJ   := PamCNPJEmp(cCodOper, DTY->DTY_FILORI) //Função para obter CNPJ da contrante e filial de origem
								//--Gerar Contrato na PAMCARD com Status Liberado
								aAreaPam := GetArea()
								DTY->(DbSetOrder(1)) 
								If DTY->(MsSeek(xFilial('DTY')+DTY->DTY_NUMCTC))
									While DTY->(!Eof()) .And. DTY->DTY_NUMCTC = cNrContr
										lRet:= PamLibPaCt(DTY->DTY_FILORI, DTY->DTY_VIAGEM, aRetCNPJ, cNrContr,dDtEmis )
										If lRet
											DTY->(dbSkip())
										Else
											Exit
										EndIf
									EndDo
								EndIf
								RestArea(aAreaPam)
							EndIf
						EndIf
						If lRet
							Begin Transaction
								Processa({|lEnd| TMSA250PBx(cFilOriDTY,cNrContr)},STR0124,STR0129,.T.) //-- "Verificando baixas. Por favor, aguarde...."
							End Transaction
						Else
							DisarmTransaction()
						EndIf
				Else
					DisarmTransaction()								
				EndIf
			Else
				DisarmTransaction()	
			EndIf
	
		ElseIf nOpc == 5 //--Estorno Pagamento de Saldo
			If nVlrAdia > 0 //--Se Existir Adiantamento tenta estornar o DYI
				If AliasIndic('DYI')
					If DYI->(dbSeek(cSeekDYI:= xFilial('DYI')+DTY->(DTY_FILORI+DTY_NUMCTC)))
						While DYI->(!Eof()) .And.  DYI->(DYI_FILIAL+DYI_FILORI+DYI_NUMCTC) == cSeekDYI
							Aadd( aRetorno[1], DYI->DYI_SEQBX )
							DYI->(dbSkip())
						EndDo
					Else
						Help('',1,'TMSA25039') //-- "Contrato de Carreteiro não foi encontrado na Tabela de Acerto Financeiro de Contratos." //--Exclua a baixa no Financeiro e Estorne o Contrato de Carreteiro no SIGATMS
						lRet := .F.
					EndIf
				Else
					Help('',1,'TMSA25040') //-- "Para utilizar o Estorno do Pagamento de Saldo é necessário que exista a tabela DYI." //--Rode o Update ('TMS11R114')
				EndIf
			EndIf
			If lRet .And. TMSA250Grv(cPrefixo,cNrContr,cParcela,cTipCTC,cFornec,cLoja,aRecNDF,aRecSE2,cFil,cCodOper,nOpc,aRetorno, nTaxBan)
		
				If lTM250SLD
					ExecBlock("TM250SLD",.F.,.F.,{ DTY->DTY_FILIAL, DTY->DTY_VIAGEM, cNrContr })
				EndIf
   	
				If cTMSOPdg == '2' .And. ((cVsRepom == '2' .And. cCodOper == '01') .Or. cCodOper == '02')
					aRetCNPJ   := PamCNPJEmp(cCodOper, DTY->DTY_FILORI) //Função para obter CNPJ da contrante e filial de origem
							//--Gerar Contrato na PAMCARD com Status Liberado
					aAreaPam := GetArea()
					DTY->(DbSetOrder(1)) //
					If DTY->(MsSeek(xFilial('DTY')+DTY->DTY_NUMCTC))
						While DTY->(!Eof()) .And. DTY->DTY_NUMCTC = cNrContr
							lRet:= PamEstPaCt(DTY->DTY_FILORI, DTY->DTY_VIAGEM, aRetCNPJ, cNrContr,dDtEmis )
							If lRet
								DTY->(dbSkip())
							Else
								Exit
							EndIf
						EndDo
					EndIf
					RestArea(aAreaPam)
				EndIf
				If lRet
					Begin Transaction
						Processa({|lEnd| TMSA250PBx(cFilOriDTY,cNrContr)},STR0124,STR0129,.T.) //-- "Verificando baixas. Por favor, aguarde...."
					End Transaction
				Else
					DisarmTransaction()
				EndIf
			Else
				DisarmTransaction()
			EndIf
		EndIf
	End Transaction
EndIf
Else
	Help('',1,'TMSA25026') //-- 'Pagamento do saldo do contrato não autorizado.'
EndIf

RestArea(aAreaDTQ)
RestArea(aArea)

Return(lRet)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor
If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
	nTam *= 0.8
ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
	nTam *= 1
Else	// Resolucao 1024x768 e acima
	nTam *= 1.28
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para tema "Flat"³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If "MP8" $ oApp:cVersion
	If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
		nTam *= 0.90
	EndIf
EndIf
Return Int(nTam)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Cal  ³ Autor ³ Rodrigo Gomes       ³ Data ³04/10/05  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula saldo do contrato                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Valor do saldo                                     ³±±
±±³          ³ ExpO2 - Objeto do saldo                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250SLD                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Static Function TMSA250Cal(nVlrSld,oVlrSld,nVlrAdia,nVlrCtr)

Local   lRet    := .T.
Default nVlrSld := 0

lRet := Positivo()


// -- Valor do pagamento nao pode ser maior que o saldo
If lRet .And. nVlrPagto > nSaldo .And. !(nSaldo < 0 .And. nVlrPagto == nVlrCtr)
	lRet := .F.
	Help("",1,"TMSA25015") // -- O valor de pagamento não pode ser maior que o saldo
ElseIf lRet .And. nVlrPagto == 0
	lRet := .F.
	Help("",1,"TMSA25016") // -- O valor de pagamento deve ser maior que zero.
Else
	If nSaldo > 0
		nVlrSld := nSaldo
		nVlrSld -= nVlrPagto
		oVlrSld:Refresh()
	EndIf
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Grv  ³ Autor ³ Rodrigo Gomes       ³ Data ³ 04/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Efetua a gravacao de pagamento de saldo para o contrato     ³±±
±±³          ³de carreteiro                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Prefixo do titulo                                  ³±±
±±³          ³ ExpC2 - Numero do Contrato                                 ³±±
±±³          ³ ExpC3 - Parcela do titulo                                  ³±±
±±³          ³ ExpC4 - Tipo do titulo                                     ³±±
±±³          ³ ExpC5 - Fornecedor                                         ³±±
±±³          ³ ExpC6 - Loja                                               ³±±
±±³          ³ ExpA1 - Array com os Recnos dos titulos tipo "PA" e "NDF"  ³±±
±±³          ³ ExpA2 - Array com o Recno do Titulo principal "NFF".       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nil                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250His                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function TMSA250Grv(cPrefixo,cNContr,cParcela,cTipo,cFornece,cLoja,aRecNDF,aRecSE2,cFil,cCodOper,nOpc,aRetorno, nTaxBan)
 
Local cVsRepom 	:= SuperGetMV('MV_VSREPOM',,'1')  
Local cTMSOPdg  	:= SuperGetMV('MV_TMSOPDG',,'0') 
Local lRet      	:= .T.

Default aRecNDF	:= {}
Default aRecSE2	:= {}
Default cCodOper	:= ''
Default nOPc		:= 4
Default aRetorno	:= {}
Default nTaxBan	:= 0

If nOpc == 4
	If cVsRepom == '2' .And. cTMSOPdg == '2' .And. cCodOper == '01'
		TMA250BXCP(cPrefixo,cParcela,cTipo,cNContr,cFornece,cLoja,cFil,cCodOper)	
		Return .F.
	EndIf
	
	// -- Chama a Rotina de Compensacao automatica
	If	MaIntBxCP(2,aRecSE2,,aRecNDF   ,,{.T.,.F.,.F.,.F.,.F.,.F.},{ | nRecSE2, cRetorno | A250SeqBx(nRecSE2,cRetorno,DTY->DTY_FILORI,DTY->DTY_NUMCTC) })          
		// -- Apos a compensacao automatica chama a rotina de baixa automatica
		lRet := TMA250BXCP(cPrefixo,cParcela,cTipo,cNContr,cFornece,cLoja,cFil,cCodOper,,nTaxBan)
	EndIf
ElseIf nOpc == 5
	// -- Chama a rotina de compensacao automatica para efetuar o estorno.
	If MaIntBxCP(2,aRecSE2,{0,0,0},Nil,Nil,Nil,{ | nRecSE2, cRetorno | A250SeqBx(nRecSE2,cRetorno,DTY->DTY_FILORI,DTY->DTY_NUMCTC,2) }, aRetorno)
		// -- Apos a compensacao automatica chama para cancelar a baixa.
		lRet := TMA250BXCP(cPrefixo,cParcela,cTipo,cNContr,cFornece,cLoja,cFil,cCodOper,nOpc,nTaxBan)
	EndIf		
EndIf	

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250BXCP  ³ Autor ³ Rodrigo Gomes 		  ³ Data ³04/11/05³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Baixa Automatica do Titulo do Contas a Pagar	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Prefixo do Titulo                                   ³±±
±±³          ³ExpC2 - Parcela do Titulo                                   ³±±
±±³          ³ExpC3 - Tipo do Titulo                                      ³±±
±±³          ³ExpC4 - No. do Titulo                                       ³±±
±±³          ³ExpC5 - Proprietario do Veiculo (Fornecedor)                ³±±
±±³          ³ExpC6 - Loja do Proprietario do Veiculo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function TMA250BXCP(cPrefixo, cParcela, cTipo, cNum, cCodForn, cLojForn, cFil, cCodOper,nOpc,nTaxBan)

Local aBaixa	  		:= {}
Local lRet       		:= .T.  
Local cMot				:= "NORMAL"   
Local cHisto			:= 'Baixa Automatica'  
Local cVsRepom 		:= SuperGetMV('MV_VSREPOM',,'1')  
Local cTMSOPdg  		:= SuperGetMV('MV_TMSOPDG',,'0') 

Private lMsHelpAuto 	:= .T.
Private lMsErroAuto 	:= .F.  
Default cCodOper		:= ''
Default nOpc 			:= 3
Default nTaxBan		:= 0
                                            
If cTMSOPdg == '2' .And. ((cVsRepom == '2' .And. cCodOper == '01') .Or. cCodOper == '02')
	cMot		:= "DEB"   
	cHisto	:= "Pagto pela Operadora"      
EndIf

DbSelectArea("SE2")
AADD(aBaixa , {"E2_FILIAL"  , cFil               	,Nil})
AADD(aBaixa , {"E2_PREFIXO" , cPrefixo           	,Nil})
AADD(aBaixa , {"E2_NUM"     , cNum               	,Nil})
AADD(aBaixa , {"E2_PARCELA" , cParcela           	,Nil})
AADD(aBaixa , {"E2_TIPO"    , cTipo              	,Nil})
AADD(aBaixa , {"E2_FORNECE" , cCodForn           	,Nil})
AADD(aBaixa , {"E2_LOJA"    , cLojForn           	,Nil})
AADD(aBaixa , {"AUTBANCO"	, cBanco             	,Nil})
AADD(aBaixa , {"AUTAGENCIA" , cAgencia           	,Nil})
AADD(aBaixa , {"AUTCONTA"	, cConta             	,Nil})
AADD(aBaixa , {"AUTCHEQUE"	, cCheque            	,Nil})
AADD(aBaixa , {"AUTMOTBX"	, cMot      	     		,Nil})
AADD(aBaixa , {"AUTDTBAIXA" , dDtEmis             	,Nil})
AADD(aBaixa , {"AUTHIST"	 	, cHisto				 	,Nil})
AADD(aBaixa , {"AUTDESCONT" , 0                   	,Nil})
AADD(aBaixa , {"AUTMULTA"   , 0                   	,Nil})
AADD(aBaixa , {"AUTJUROS"   , 0                   	,Nil})
AADD(aBaixa , {"AUTVLRPG"   , nVlrPagto           	,Nil})
AADD(aBaixa , {"AUTVLRME"   , 0                   	,Nil})
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Executa a Baixa ou Estorno da Baixa do Titulo							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MSExecAuto({|x, y| FINA080(x, y)}, aBaixa, nOpc)

//-- Se houve problemas apresenta o motivo do erro.
If lMsErroAuto
	MostraErro()
	lRet := .F.
EndIf

//-- Se Houve TAXA da PamCard será realizado a baixa desde que não seja complemento de valores.
If (nTaxBan > 0 .And. DTY->DTY_TIPCTC <> '5')
	aBaixa	  		:= {}
	DbSelectArea("SE2")
	AADD(aBaixa , {"E2_FILIAL"  , cFil               	,Nil})
	AADD(aBaixa , {"E2_PREFIXO" , cPrefixo           	,Nil})
	AADD(aBaixa , {"E2_NUM"     , cNum               	,Nil})
	AADD(aBaixa , {"E2_PARCELA" , cParcela           	,Nil})
	AADD(aBaixa , {"E2_TIPO"    , 'TAX'              	,Nil})
	AADD(aBaixa , {"E2_FORNECE" , cCodForn           	,Nil})
	AADD(aBaixa , {"E2_LOJA"    , cLojForn           	,Nil})
	AADD(aBaixa , {"AUTBANCO"	, cBanco             	,Nil})
	AADD(aBaixa , {"AUTAGENCIA" , cAgencia           	,Nil})
	AADD(aBaixa , {"AUTCONTA"	, cConta             	,Nil})
	AADD(aBaixa , {"AUTCHEQUE"	, cCheque            	,Nil})
	AADD(aBaixa , {"AUTMOTBX"	, cMot 	     	     	,Nil})
	AADD(aBaixa , {"AUTDTBAIXA" , dDtEmis             	,Nil})
	AADD(aBaixa , {"AUTHIST"	 	, cHisto				 	,Nil})
	AADD(aBaixa , {"AUTDESCONT" , 0                   	,Nil})
	AADD(aBaixa , {"AUTMULTA"   , 0                   	,Nil})
	AADD(aBaixa , {"AUTJUROS"   , 0                   	,Nil})
	AADD(aBaixa , {"AUTVLRPG"   , nTaxBan 		          	,Nil})
	AADD(aBaixa , {"AUTVLRME"   , 0                   	,Nil})
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa a Baixa ou Estorno da Baixa do Titulo							³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MSExecAuto({|x, y| FINA080(x, y)}, aBaixa, nOpc)
	
	//-- Se houve problemas apresenta o motivo do erro.
	If lMsErroAuto
		MostraErro()
		lRet := .F.
	EndIf
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Fin³ Autor ³Patricia A. Salomao    ³ Data ³20.02.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Visualiza todos os Titulos a Receber gerados pelo Contrato  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA250Fin()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSA250Fin()
Local cTptCtc   := GetMV('MV_TPTCTC' ,,'')	//-- Verifica o parametro referente ao Tipo do Contrato de Carreteiro
Local cUniao    := PadR( GetMV("MV_UNIAO",,""), Len(SA2->A2_COD) )		//-- Codigo para pagamento do Imposto de Renda
Local cMunic    := PadR( GetMV("MV_MUNIC",,""), Len(SA2->A2_COD) )		//-- Codigo para Recolher o ISS
Local cForINSS  := PadR( GetMV("MV_FORINSS",,""), Len(SA2->A2_COD) )	//-- Fornecedor padrao para Titulos de INSS
Local cForSEST  := PadR( GetMV("MV_FORSEST",,""), Len(SA2->A2_COD) )	//-- Fornecedor padrao para Titulos de SEST
Local aFornImp  := { {cUniao,''}, {cMunic,''}, {cForINSS,''}, {cForSEST,''} }
Local nCount    := 0
Local aTitSE2   := {}
Local cSeekSE2  := ''
Local cFilCTC   := ''	//--Filial do Contr. Carreteiro
Local cFilDbt   := ''	//--Filial de Debito do Contrato
Local cPrefCTC  := ''	//--Prefixo do Contrato de carreteiro
Local oStatTit  := NIL
Local cCadOld   := cCadastro
Local oDlg      := NIL
Local oList     := NIL
Local aArea     := GetArea()
Local aAreaSE2  := SE2->( GetArea() )
Local aAreaSA2  := SA2->( GetArea() )
Local aAreaAnt  := GetArea()
Local aAreaSDG  := SDG->( GetArea() )
Local aAreaDT7  := DT7->( GetArea() )
Local aArraySE2 := {}
Local cSeek     := ''
Local cChave    := ''
Local cParcela  := StrZero(1, Len(SE2->E2_PARCELA))
Local cPrefixo  := ''
Local cFilDeb   := DTY->DTY_FILDEB          // Filial de Debito
Local nOpca     := 0
Local nCtn      := 0
Local lFreteEmb := AliasIndic("DFI")
Local cTipUso   := IIf(!lFreteEmb .Or. nModulo==43,"1","2")
Local nFilAD    := Iif(cFilAnt == cFilDeb, 1 , 2)
Local cPrefDeb  := ""

//-- Zera Teclas de Atalhos
TmsKeyOff(aSetKey)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³OBTEM OS DADOS DO TITULO PRINCIPAL E OS³
//³DADOS DOS TITULOS DE IMPOSTOS          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//--Verifica a filial do contrato de
//--carreteiro X filial do titulo SE2:
If Empty( FwFilial('SE2') )
	cFilCTC := xFilial('SE2')
Else
	cFilCTC := DTY->DTY_FILORI
EndIf

//--Prefixo dos titulos:
cPrefCTC := TMA250GerPrf( cFilAnt )

cSeekSE2 := cFilCTC + DTY->(DTY_CODFOR + DTY_LOJFOR) + cPrefCTC + DTY->DTY_NUMCTC
SE2->( DbSetOrder(6) ) //--E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
If SE2->( DbSeeK( cSeekSE2 ) )
	
	//--Obtem a referencia dos titulos de impostos
	//--gerados a partir do titulo principal
	aFornImp[1,2] := SE2->E2_PARCIR
	aFornImp[2,2] := SE2->E2_PARCISS
	aFornImp[3,2] := SE2->E2_PARCINS
	aFornImp[4,2] := SE2->E2_PARCSES
	
	While !SE2->( Eof() ) .And.;
		SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == cSeekSE2
		//--Obtem a legenda (Status do titulo)
		oStatTit := TMSA250StTit( SE2->(RecNo()) )
		
		//--Dados do titulo Principal
		AAdd(aTitSE2, {	oStatTit,;
		SE2->E2_FILIAL,;
		SE2->E2_PREFIXO,;
		SE2->E2_NUM,;
		SE2->E2_PARCELA,;
		SE2->E2_TIPO,;
		SE2->E2_FORNECE,;
		SE2->E2_LOJA,;
		DTOC(SE2->E2_EMISSAO),;
		TRANSFORM(SE2->E2_VALOR, PesqPict("SE2","E2_VALOR")),;
		DTOC(SE2->E2_VENCTO),;
		DTOC(SE2->E2_BAIXA) })
		
		SE2->( DbSkip() )
	End
	
	//--Titulos de Impostos (IR/ISS/INSS/SEST)
	//--Para localizar corretamente os titulos vinculados ao titulo
	//--principal, utilizamos os campos: E2_PARCIR, E2_PARCISS, E2_PARCINS
	//--E2_PARCSES.
	
	//--Exemplo:
	//--Quando utilizamos o SE2 compartilhado, ao gerar o contrato "000001" na filial
	//--"X", utilizando um fornecedor que gera os impostos (IR/INSS/ISS/SEST), os titulos
	//--de impostos ficarao -TODOS- com a parcela (E2_PARCELA) iguais a "01"
	//--Se gerarmos outro contrato, agora na filial "Y" com o mesmo numero ("000001")
	//--utilizando um fornecedor que tambem gera os impostos, os titulos ficarao com
	//--a parcela (E2_PARCELA) igual a "02".
	
	//--Isto porque a chave unica da tabela SE2 eh: E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
	
	For nCount := 1 To Len( aFornImp )
		SE2->( DbSetOrder(6) ) //--E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
		If SE2->( DbSeek( cFilCTC + aFornImp[nCount,1] + Padr('00',Len(SE2->E2_LOJA)) + cPrefCTC + DTY->DTY_NUMCTC + aFornImp[nCount,2] ) )
			If aScan(aTitSE2,{|x|x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8]==SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)}) == 0
				//--Obtem a legenda (Status do titulo)
				oStatTit := TMSA250StTit( SE2->(RecNo()) )
				
				AAdd(aTitSE2, {	oStatTit,;
					SE2->E2_FILIAL,;
					SE2->E2_PREFIXO,;
					SE2->E2_NUM,;
					SE2->E2_PARCELA,;
					SE2->E2_TIPO,;
					SE2->E2_FORNECE,;
					SE2->E2_LOJA,;
					DTOC(SE2->E2_EMISSAO),;
					TRANSFORM(SE2->E2_VALOR, PesqPict("SE2","E2_VALOR")),;
					DTOC(SE2->E2_VENCTO),;
					DTOC(SE2->E2_BAIXA) })
			EndIf
		EndIf
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³VERIFICA SE HOUVE A GERACAO DE TITULOS ³
	//³NA FILIAL DE DEBITO                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Empty( cTptCtc ) .And. DTY->DTY_FILDEB <> cFilAnt
		cPrefDeb := TMA250GerPrf( DTY->DTY_FILDEB )
		cSeekSE2 := DTY->DTY_FILDEB + DTY->(DTY_CODFOR + DTY_LOJFOR) + cPrefDeb + DTY->DTY_NUMCTC
		
		SE2->( DbSetOrder(6) ) //--E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
		If SE2->( DbSeeK( cSeekSE2 ) )
			If aScan(aTitSE2,{|x|x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8]==SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)}) == 0
				//--Obtem a legenda (Status do titulo)
				oStatTit := TMSA250StTit( SE2->(RecNo()) )
			
				//--Dados do titulo gerado contra o favorecido
				AAdd(aTitSE2, {	oStatTit,;
					SE2->E2_FILIAL,;
					SE2->E2_PREFIXO,;
					SE2->E2_NUM,;
					SE2->E2_PARCELA,;
					SE2->E2_TIPO,;
					SE2->E2_FORNECE,;
					SE2->E2_LOJA,;
					DTOC(SE2->E2_EMISSAO),;
					TRANSFORM(SE2->E2_VALOR, PesqPict("SE2","E2_VALOR")),;
					DTOC(SE2->E2_VENCTO),;
					DTOC(SE2->E2_BAIXA) })
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³OBTEM OS DADOS DO TITULO GERADO CONTRA ³
	//³O FAVORECIDO (SE HOUVER)               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty( DTY->DTY_CODFAV ) .And. !Empty( DTY->DTY_LOJFAV )
		cSeekSE2 := DTY->(cFilCTC + DTY_CODFAV + DTY_LOJFAV) + cPrefCTC + DTY->DTY_NUMCTC
		SE2->( DbSetOrder(6) ) //--E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
		If SE2->( DbSeek( cSeekSE2 ) )			
			While !SE2->( Eof() ) .And. SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == cSeekSE2
				If aScan(aTitSE2,{|x|x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8]==SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)}) == 0
					//--Obtem a legenda (Status do titulo)
					oStatTit := TMSA250StTit( SE2->(RecNo()) )
					
					//--Dados do titulo gerado contra o favorecido
					AAdd(aTitSE2, {	oStatTit,;
						SE2->E2_FILIAL,;
						SE2->E2_PREFIXO,;
						SE2->E2_NUM,;
						SE2->E2_PARCELA,;
						SE2->E2_TIPO,;
						DTY->DTY_CODFAV,;
						DTY->DTY_LOJFAV,;
						DTOC(SE2->E2_EMISSAO),;
						TRANSFORM(SE2->E2_VALOR, PesqPict("SE2","E2_VALOR")),;
						DTOC(SE2->E2_VENCTO),;
						DTOC(SE2->E2_BAIXA) })
				EndIf
				SE2->( DbSkip() )
			EndDo
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³OBTEM OS DADOS DOS TITULOS DE ADTO     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If DTY->DTY_ADIFRE > 0
		cSeekSE2 := xFilial('SE2') + Iif( !Empty( DTY->DTY_CODFAV ) .And. !Empty( DTY->DTY_LOJFAV ), DTY->(DTY_CODFAV+DTY_LOJFAV), DTY->(DTY_CODFOR+DTY_LOJFOR)) + cPrefCTC + DTY->DTY_VIAGEM
		SE2->( DbSetOrder(6) ) //--E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
		If SE2->( DbSeek( cSeekSE2 ) ) .And. SE2->E2_TIPO == Padr( "PA", Len( SE2->E2_TIPO ) )
			If aScan(aTitSE2,{|x|x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8]==SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)}) == 0
				//--Obtem a legenda (Status do titulo)
				oStatTit := TMSA250StTit( SE2->(RecNo()) )
				
				//--Dados do titulo gerado contra o favorecido
				AAdd(aTitSE2, {	oStatTit,;
					SE2->E2_FILIAL,;
					SE2->E2_PREFIXO,;
					SE2->E2_NUM,;
					SE2->E2_PARCELA,;
					SE2->E2_TIPO,;
					SE2->E2_FORNECE,;
					SE2->E2_LOJA,;
					DTOC(SE2->E2_EMISSAO),;
					TRANSFORM(SE2->E2_VALOR, PesqPict("SE2","E2_VALOR")),;
					DTOC(SE2->E2_VENCTO),;
					DTOC(SE2->E2_BAIXA) })
			EndIf
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³OBTEM OS DADOS DOS TITULOS NDF         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSeekSE2 := xFilial('SE2') + DTY->(DTY_CODFOR+DTY_LOJFOR) + cPrefCTC + DTY->DTY_VIAGEM
	SE2->( DbSetOrder(6) ) //--E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
	If SE2->( DbSeek( cSeekSE2 ) )
		While !SE2->( Eof() ) .And. SE2->(E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == cSeekSE2
			If SE2->E2_TIPO == Padr( "NDF", Len( SE2->E2_TIPO ) )
				If aScan(aTitSE2,{|x|x[2]+x[3]+x[4]+x[5]+x[6]+x[7]+x[8]==SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)}) == 0
					//--Obtem a legenda (Status do titulo)
					oStatTit := TMSA250StTit( SE2->(RecNo()) )
					
					//--Dados do titulo gerado contra o favorecido
					AAdd(aTitSE2, {	oStatTit,;
						SE2->E2_FILIAL,;
						SE2->E2_PREFIXO,;
						SE2->E2_NUM,;
						SE2->E2_PARCELA,;
						SE2->E2_TIPO,;
						SE2->E2_FORNECE,;
						SE2->E2_LOJA,;
						DTOC(SE2->E2_EMISSAO),;
						TRANSFORM(SE2->E2_VALOR, PesqPict("SE2","E2_VALOR")),;
						DTOC(SE2->E2_VENCTO),;
						DTOC(SE2->E2_BAIXA) })
				EndIf
			EndIf
			SE2->( DbSkip() )
		End
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MONTA DIALOG COM OS TITULOS VINCULADOS ³
	//³AO CONTRATO DO CARRETEIRO              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aTitSE2) > 0
		cCadastro := STR0124 //--"Status Financeiro"
		DEFINE MSDIALOG oDlg TITLE STR0055 From 11,0 To 35,085 OF oMainWnd  //-- "Historico dos Titulos a Pagar"
		@ 01, 01 Say STR0001 //--"Contrato de Carreteiro"
		@ 01, 09 MSGet DTY->DTY_NUMCTC When .F.
		
			@ 02, 01 LISTBOX oList ;
						Fields 	HEADER	"", AllTrim(RetTitle("E2_FILIAL")),STR0076, STR0077, STR0078, STR0079,; //"Prefixo"###"Numero"###"Parcela"###"Tipo"
										STR0023, STR0080, STR0067, STR0049,;//"Fornecedor/Favorecido"###"Loja"###"Dt.Emissao"###"Valor"
										STR0081,STR0082 ; //"Vencto."###"Baixa"
						SIZE 	275,152;
						ON 		DBLCLICK ( TMSA250Det(	aTitSE2[oList:nAT,2],; 
														aTitSE2[oList:nAT,3],; 
														aTitSE2[oList:nAT,4],; 
														aTitSE2[oList:nAT,5],; 
														aTitSE2[oList:nAT,6],; 
														aTitSE2[oList:nAT,7],; 
														aTitSE2[oList:nAT,8]) ) 
	
			oList:SetArray(aTitSE2)        
			oList:bLine := {|| aTitSE2[oList:nAT] }					
	
			DEFINE SBUTTON 	FROM 023, 295 ;
							TYPE 1 ;
							ACTION (oDlg:End()) ENABLE OF oDlg

			DEFINE SBUTTON 	FROM 038, 295 ; 
							TYPE 15 ACTION ( TMSA250Det(	aTitSE2[oList:nAT,2],; 
															aTitSE2[oList:nAT,3],; 
															aTitSE2[oList:nAT,4],; 
															aTitSE2[oList:nAT,5],; 
															aTitSE2[oList:nAT,6],; 
															aTitSE2[oList:nAT,7],; 
															aTitSE2[oList:nAT,8] ) ) ENABLE OF oDlg
															
			@ 053, 290 Button STR0088 Size 35, 10 Pixel Of oDlg Action( FA040Legenda('SE2',0) ) //--"Legenda"
		
		
		ACTIVATE MSDIALOG oDlg CENTERED
		
	Else
		Help('',1,'TMSA25019')
	EndIf
Else
	Help('',1,'TMSA25019')
EndIf

//-- Retorna Teclas de Atalhos
TMSKeyOn(aSetKey)
cCadastro := cCadOld

//--Restaura o ambiente
RestArea( aArea )
RestArea( aAreaSE2 )
RestArea( aAreaSA2 )
RestArea( aAreaSDG )
RestArea( aAreaDT7 )

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250StTit ³ Autor ³V. Raspa            ³ Data ³ 23-Jul-09³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica o status (Legenda) do titulo financeiro            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA250StTit( nRegSE2 )
Local oRet     := NIL
Local aLegenda := {}
Local nCount   := 0
Local aArea    := GetArea()
Local aAreaSE2 := SE2->( GetArea() )

SE2->( MsGoTo( nRegSE2 ) )
aLegenda := Fa040Legenda("SE2")
For nCount := 1 To Len( aLegenda )
	If SE2->( &(aLegenda[nCount,1]) )
		oRet := LoadBitmap( GetResources(),aLegenda[nCount,2] )
		Exit
	EndIf
Next

RestArea( aArea )
RestArea( aAreaSE2 )
Return( oRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Det³ Autor ³Patricia A. Salomao    ³ Data ³20.02.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exibe todos os Dados do Titulo Posicionado                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA250Det()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Filial                                             ³±±
±±³          ³ ExpC2 - Prefixo do Titulo                                  ³±±
±±³          ³ ExpC3 - Numero  do Titulo                                  ³±±
±±³          ³ ExpC4 - Parcela do Titulo                                  ³±±
±±³          ³ ExpC5 - Tipo do Titulo                                     ³±±
±±³          ³ ExpC6 - Codigo do Fornecedor                               ³±±
±±³          ³ ExpC7 - Loja do Fornecedor                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TmsA250Det(cFil,cPrefixo, cNum, cParcela, cTipo, cCodFor, cLojFor)

Local aArea      := GetArea()
Local	cFilOld  := cFilAnt

Default cFil     := ''
Default cPrefixo := ''
Default cParcela := ''
Default cTipo    := ''
Default cCodFor  := ''
Default cLojFor  := ''

If cFilAnt <> cFil
	cFilAnt  := cFil
EndIf

SE2->(dbSetOrder(1))
If SE2->(MsSeek(cFil+cPrefixo+cNum+cParcela+cTipo+cCodFor+cLojFor))
	FA050Visua("SE2",SE2->(Recno()),2)
EndIf

If cFilAnt <> cFilOld
	cFilAnt:= cFilOld
EndIf

RestArea(aArea)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250Forn³ Autor ³Gilson da Silva        ³ Data ³07.04.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verificar todos os fornecedores dos veículos da viagem.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA250Det(cFilOri, cViagem, nGerContr)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 - Indica para quem deve ser gerado contrato          ³±±
±±³          ³         1 = Veiculo;  2 = Reboque;  3 = Ambos              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T.                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Tma250Forn(nGerContr)

Local aArea    := GetArea()
Local aAreaDA3 := DA3->(GetArea())
Local aForn    := {}
Local nPos     := 0
Local cCodForn := 0
Local cLojForn := 0
Local cCodVei  := 0
Local lTabDFI  := AliasIndic("DFI")

If nGerContr == 1 .Or. nGerContr == 3  //Gera Contrato para o Veiculo.
	DA3->(dbSetOrder(1))
	If DA3->(MsSeek(xFilial('DA3')+IIf(!lTabDFI .Or. nModulo == 43,DTR->DTR_CODVEI,DAK->DAK_CAMINH)))
		If (!lTabDFI .Or. nModulo == 43) .And. !Empty(DTR->DTR_CODFOR) .And. !Empty(DTR->DTR_LOJFOR)
			cCodForn := DTR->DTR_CODFOR
			cLojForn := DTR->DTR_LOJFOR
		Else
			cCodForn := DA3->DA3_CODFOR
			cLojForn := DA3->DA3_LOJFOR
		EndIf
		If Ascan( aForn, { |x| x[1]+x[2] == cCodForn + cLojForn } ) == 0
			Aadd( aForn, { cCodForn, cLojForn, DA3->DA3_COD, DA3->DA3_FROVEI, DA3->DA3_TIPVEI, 0 })
		EndIf
	EndIf
EndIf

If (!lTabDFI .Or. nModulo == 43) .And. (nGerContr == 2 .Or. nGerContr == 3) //Gera Contrato para o Reboque.
	If !Empty(DTR->DTR_CODRB1)
		DA3->(dbSetOrder(1))
		If DA3->(MsSeek(xFilial('DA3')+DTR->DTR_CODRB1))
			cCodForn := DA3->DA3_CODFOR
			cLojForn := DA3->DA3_LOJFOR
			If Ascan( aForn, { |x| x[1]+x[2] == cCodForn + cLojForn } ) == 0
				Aadd( aForn, { cCodForn, cLojForn, DA3->DA3_COD, DA3->DA3_FROVEI, DA3->DA3_TIPVEI, 1 })
			EndIf
		EndIf
	EndIf
	
	If !Empty(DTR->DTR_CODRB2)
		DA3->(dbSetOrder(1))
		If DA3->(MsSeek(xFilial('DA3')+DTR->DTR_CODRB2))
			cCodForn := DA3->DA3_CODFOR
			cLojForn := DA3->DA3_LOJFOR
			If Ascan( aForn, { |x| x[1]+x[2] == cCodForn + cLojForn } ) == 0
				Aadd( aForn, { cCodForn, cLojForn, DA3->DA3_COD, DA3->DA3_FROVEI, DA3->DA3_TIPVEI, 2 })
			EndIf
		EndIf
	EndIf
EndIf

RestArea(aArea)
RestArea(aAreaDA3)
Return aForn


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250MTGE³ Autor ³Gilson da Silva             ³ Data ³10.04.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida se o parametro MV_MOTGEN está preenchido.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMA250MTGE(nOpcx)                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 - Informa o grupo de veículos que será gerado o contrato  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA250                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMA250MTGE(cGrupo)

Local aArea     := GetArea()
Local lRet      := .T.
Local cMotGen   := GetMv( 'MV_MOTGEN',, '' ) // Motorista generico.
Local lTabDFI   := AliasIndic("DFI") .And. nModulo==39
Local nPagaVei  := Iif(cGrupo == 'TMA250', if(lTabDFI,'1',mv_par07), mv_par14)  //Determina para qual(is) tipo(s) de Veiculo(s) sera(ão) gerado(s) contrato(s).
//1= Veiculo;  2= Reboque;  3=Ambos
If nPagaVei <> 1
	If Empty(cMotGen)
		Help("",1,"TMSA25003",,"MV_MOTGEN",5,5) // Este Parametro esta vazio ... E Obrigatorio preenche-lo para geracao do Contrato de Carreteiro
		lRet := .F.
	Endif
	
	If lRet
		DA4->(dbSetOrder(1))
		If !DA4->(MsSeek(xFilial('DA4')+cMotgen))
			Help("",1,"TMSA25020") // O motorista informado no parametro MV_MOTGEN, não está cadastrado na tabela de Motorista.
			lRet := .F.
		EndIf
	Endif
EndIf
RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250VBx³ Autor ³ Vitor Raspa           ³ Data ³ 27.Set.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualiza o Status dos Contratos baseado na baixa dos Titulos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA250VBx()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA250VBx()
Local aSays    := {}
Local aButtons := {}
Local lOk      := .F.

Aadd( aSays, STR0125 ) //-- "Esta opção irá checar todos os contratos com o status - Liberados para Pagamento e seus"
Aadd( aSays, STR0126 ) //-- "respectivos títulos financeiros. Caso o titulo esteja baixado em sua totalidade, o"
Aadd( aSays, STR0127 ) //-- "status do contrato de carreteiro será modificado para - Contrato Quitado/Pagamento"
Aadd( aSays, STR0128 ) //-- "realizado."
Aadd( aButtons, { 1, .T., {|o| lOk := .T., o:oWnd:End() } } )
Aadd( aButtons, { 2, .T., {|o| o:oWnd:End() } } )
FormBatch( STR0124, aSays, aButtons ) //-- "Status Financeiro"

If lOk
	Begin Transaction
	Processa({|lEnd| TMSA250PBx()},STR0124,STR0129,.T.) //-- "Verificando baixas. Por favor, aguarde...."
	End Transaction
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250PBx³ Autor ³ Vitor Raspa           ³ Data ³ 27.Set.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Processa a atualizacao dos Status dos Contratos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA250PBx()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA250PBx(cFilOriDTY,cNUmCTC)
Local aArea     	:= GetArea()
Local aAreaDTY  	:= DTY->(GetArea())
Local cQuery    	:= ''
Local cAliasQry 	:= GetNextAlias()
Local cPrefixo  	:= ""
Local cTipCTC   	:= Padr( GetMV("MV_TPTCTC"), Len( SE2->E2_TIPO ) )    // Tipo Contrato de Carreteiro
Local cParcela  	:= StrZero(1, Len(SE2->E2_PARCELA))
Local cChave		:= ""
Local cFilDeb   	:= ""
Local lTipCTC		:= .F.
Local nCtn       	:= 0
Local nSaldo		:= 0                        
Local lLibCTC     	:= SuperGetMV('MV_LIBCTC',, .F.)
Local lTMSOPdg      := SuperGetMV('MV_TMSOPDG' ,,'0') == '2'

Default cNumCTC 	:= ""    
Default cFilOriDTY:= ""

//-- Se o parametro MV_TPTCTC nao estiver preenchido
If Empty(cTipCTC)
	If Len(cFilAnt) > 2
		Final(STR0186,STR0187)//--'O parametro MV_TPTCTC deve ser preenchido quando a Gestão Corporativa','estiver ativa.'
	Else
		lTipCTC := .T.
	EndIf
EndIf

cQuery := "SELECT DTY_FILIAL, DTY_CODFOR, DTY_LOJFOR, DTY_STATUS, DTY_NUMCTC, DTY_CODFAV, DTY_LOJFAV, DTY_TIPCTC, DTY_FILORI, DTY_VIAGEM, DTY_CODVEI, R_E_C_N_O_ DTYRecNo "
cQuery += "FROM " + RetSQLName('DTY') + " DTY "
cQuery += "WHERE DTY.DTY_FILIAL = '" + xFilial('DTY') + "' AND "
If !Empty(cFilOriDTY) .And. !Empty(cNumCTC)            
	cQuery += "DTY.DTY_FILORI = '" + cFilOriDTY  + "' AND "
	cQuery += "DTY.DTY_NUMCTC = '" + cNumCTC  	+ "' AND "
EndIf	
If !lLibCTC .And. lTMSOPdg // Caso seja liberado pela PAMCARD considera contratos em aberto.
	cQuery += "(DTY.DTY_STATUS = '1' OR DTY.DTY_STATUS = '2' OR DTY.DTY_STATUS = '3' OR DTY.DTY_STATUS = ' ' OR DTY.DTY_STATUS = '6' OR DTY.DTY_STATUS = '5') AND "
Else	
	cQuery += "(DTY.DTY_STATUS = '3' OR DTY.DTY_STATUS = ' ' OR DTY.DTY_STATUS = '6' OR DTY.DTY_STATUS = '5') AND "
EndIf
cQuery += "DTY.D_E_L_E_T_ = ' '"
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
While !(cAliasQry)->(EoF())
	
	For nCtn := 1 To 2
		If nCtn == 2
			cFilDeb  := TMSA250FilDeb((cAliasQry)->DTY_CODFOR,(cAliasQry)->DTY_LOJFOR,(cAliasQry)->DTY_CODFAV,(cAliasQry)->DTY_LOJFAV,(cAliasQry)->DTY_TIPCTC<>StrZero(2,Len((cAliasQry)->DTY_TIPCTC)),(cAliasQry)->DTY_FILORI,(cAliasQry)->DTY_VIAGEM,.F.,(cAliasQry)->DTY_CODVEI)
		EndIf
		cPrefixo := TMA250GerPrf(Iif(nCtn==1,cFilAnt,cFilDeb))    // Prefixo do Titulo
		//-- Se o parametro MV_TPTCTC nao estiver preenchido
		If lTipCTC
			cTipCTC := Padr( "C"+Iif(nCtn==1,cFilAnt,cFilDeb), Len( SE2->E2_TIPO ) )
		EndIf
		
		If !Empty((cAliasQry)->DTY_CODFAV)
			cChave := If(!Empty(FwFilial("SE2")),Iif(nCtn==1,cFilAnt,cFilDeb), xFilial("SE2"))+(cAliasQry)->(DTY_CODFAV+DTY_LOJFAV+cPrefixo+DTY_NUMCTC+cParcela+cTipCTC)
		Else
			cChave := If(!Empty(FwFilial("SE2")),Iif(nCtn==1,cFilAnt,cFilDeb), xFilial("SE2"))+(cAliasQry)->(DTY_CODFOR+DTY_LOJFOR+cPrefixo+DTY_NUMCTC+cParcela+cTipCTC)
		EndIf
		
		SE2->(dbSetOrder(6)) //-- E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
		If SE2->(MsSeek(cChave))
			If AllTrim(SE2->E2_ORIGEM) == 'SIGATMS'
				If SE2->E2_SALDO <= 0 .And. Empty(SE2->E2_FATURA)
					DTY->(DbGoTo( (cAliasQry)->(DTYRecNo) ))
					RecLock('DTY',.F.)
					DTY->DTY_STATUS := '5'
					MsUnLock()
				ElseIf SE2->E2_SALDO > 0 .And. Empty(SE2->E2_FATURA)
					DTY->(DbGoTo( (cAliasQry)->(DTYRecNo) ))
					RecLock('DTY',.F.)
					DTY->DTY_STATUS := '3'
					MsUnLock()
				ElseIf !Empty(SE2->E2_FATURA) // Verifica se existe fatura gerada pelo financeiro
					If SE2->(DbSeek(cSeek := xFilial("SE2")+E2_FORNECE+E2_LOJA+E2_FATPREF+E2_FATURA))
						nSaldo := 0
						While SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM == cSeek
							nSaldo += SE2->E2_SALDO
							SE2->(DbSkip())
						EndDo
						If nSaldo <=0
							DTY->(DbGoTo( (cAliasQry)->(DTYRecNo) ))
							RecLock('DTY',.F.)
							DTY->DTY_STATUS := '5'
							MsUnLock()
						Else
							DTY->(DbGoTo( (cAliasQry)->(DTYRecNo) ))
							RecLock('DTY',.F.)
							DTY->DTY_STATUS := '6'
							MsUnLock()
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	Next
	
	(cAliasQry)->(DbSkip())
EndDo
(cAliasQry)->(DbCloseArea())

//-- Atualiza o status dos contratos cancelados baixa.

For nCtn := 1 To 2
	
	cFilSeek  := If(!Empty(FwFilial("SE2")),Iif(nCtn==1,cFilAnt,cFilDeb), xFilial("SE2"))
	cPrefixo  := TMA250GerPrf(Iif(nCtn==1,cFilAnt,cFilDeb))    // Prefixo do Titulo
	//-- Se o parametro MV_TPTCTC nao estiver preenchido
	If lTipCTC
		cTipCTC := Padr( "C"+Iif(nCtn==1,cFilAnt,cFilDeb), Len( SE2->E2_TIPO ) )
	EndIf
	
	cAliasQry := GetNextAlias()
	
	cQuery := "SELECT DTY.R_E_C_N_O_ DTYRECNO FROM " + RetSqlName("SE2") + " SE2, " + RetSqlName("DTY") + " DTY "
	cQuery += "WHERE E2_FILIAL = '" + cFilSeek + "' AND "
	cQuery += "( E2_FORNECE = DTY_CODFOR OR E2_FORNECE = DTY_CODFAV ) AND "
	cQuery += "( E2_LOJA = DTY_LOJFOR OR E2_LOJA = DTY_LOJFAV ) AND "
	cQuery += "E2_PREFIXO = '" + cPrefixo + "' AND "
	cQuery += "E2_NUM = DTY_NUMCTC AND "
	cQuery += "E2_PARCELA = '" + cParcela + "' AND "
	cQuery += "E2_TIPO = '" + cTipCTC + "' AND "
	cQuery += "E2_SALDO > 0 AND "
	cQuery += "E2_ORIGEM = 'SIGATMS' AND "
	cQuery += "DTY_STATUS = '5' AND "
	cQuery += "SE2.D_E_L_E_T_ = ' ' AND "
	cQuery += "DTY.D_E_L_E_T_ = ' '
	cQuery := ChangeQuery( cQuery )
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasQry)
	
	While !(cAliasQry)->(Eof())
		
		DTY->( DbGoTo( (cAliasQry)->(DTYRECNO) ) )
		RecLock('DTY',.F.)
		DTY->DTY_STATUS := '3'
		MsUnLock()
		
		(cAliasQry)->( dbSkip() )
	EndDo
	
	(cAliasQry)->(DbCloseArea())
	
Next nCtn

RestArea(aArea)
RestArea(aAreaDTY)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Hlp³ Autor ³ Vitor Raspa                ³ Data ³ 25.Set.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza os Helps do Programa                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA250Hlp()                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA250                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA250Hlp()
Local aHlpPor
Local aHlpEsp
Local aHlpIng

aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "Favor alterar no configurador, o ")
AAdd(aHlpPor, "tamanho do campo E2_PARCELA para 2")
AAdd(aHlpEsp, "Favor alterar en el configurador, el")
AAdd(aHlpEsp, "tamanho do campo E2_PARCELA para 2")
AAdd(aHlpIng, "Please, in the configurator change")
AAdd(aHlpIng, "the size of field E2_PARCELA to 2")
PutHelp("PTMSA25011",aHlpPor,aHlpIng,aHlpEsp,.F.)

//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, '"Atualizar patch do programa')
AAdd(aHlpEsp, 'Actualizar patch del programa')
AAdd(aHlpIng, 'Update program patch')
PutHelp("PTMSA25012",aHlpPor,aHlpIng,aHlpEsp,.F.)
//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "Não foi gerado Pedido de Compra para ")
AAdd(aHlpPor, "este Contrato")
AAdd(aHlpEsp, "No fue generado pedido de compra para")
AAdd(aHlpEsp, "este Contrato")
AAdd(aHlpIng, "No purchase order generated for ")
AAdd(aHlpIng, "this agreement")
PutHelp("PTMSA25013",aHlpPor,aHlpIng,aHlpEsp,.F.)
//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "Para utilizar esta opção, favor criar ")
AAdd(aHlpPor, "o índice DG_FILIAL+DG_FILORI+DG_VIAGEM")
AAdd(aHlpPor, "+DG_CODVEI, no arquivo SDG, como ")
AAdd(aHlpPor, "ordem 5.")
Aadd(aHlpEsp, "Para utilizar esta opcion, favor crear ")
Aadd(aHlpEsp, "el índice DG_FILIAL+DG_FILORI+DG_VIAJE")
Aadd(aHlpEsp, "+DG_CODVEI, en el archivo SDG, ¡ como ")
Aadd(aHlpEsp, "orden 5.")
AAdd(aHlpIng, "To use this option, please create ")
AAdd(aHlpIng, "the index DG_FILIAL+DG_FILORI+DG_VIAGEM")
AAdd(aHlpIng, "+DG_CODVEI in SDG file as  ")
AAdd(aHlpIng, "order 5.")
PutHelp("PTMSA25014",aHlpPor,aHlpIng,aHlpEsp,.F.)
//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "Contrato de Complemento Encontrado")
AAdd(aHlpEsp, "Contrato de Complemento Encontrado")
AAdd(aHlpIng, "Contract of Complement Found")
PutHelp("PTMSA25017",aHlpPor,aHlpIng,aHlpEsp,.F.)
//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "Informe o numero do cheque...")
AAdd(aHlpEsp, "Informe el numero de cheque...")
AAdd(aHlpIng, "Enter the check number...")
PutHelp("PTMSA25018",aHlpPor,aHlpIng,aHlpEsp,.F.)
//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "Nao foi Encontrado nenhum Titulo a Pagar gerado por este Contrato ...")
AAdd(aHlpEsp, "No se encontro ningun titulo por Pagar generado por este Contrato ...")
AAdd(aHlpIng, "No payable Bill generated by this Contract was found.")
PutHelp("PTMSA25019",aHlpPor,aHlpIng,aHlpEsp,.F.)
//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "O motorista informado no parâmetro ")
AAdd(aHlpPor, "MV_MOTGEN, não está cadastrado na ")
AAdd(aHlpPor, "tabela de Motorista.")
AAdd(aHlpEsp, "El conductor informado en el parametro ")
AAdd(aHlpEsp, "MV_MOTGEN no se registro en la tabla ")
AAdd(aHlpEsp, "Conductor.")
AAdd(aHlpIng, "The informed driver in MV_MOTGEN parameter ")
AAdd(aHlpIng, "is not registered in the Driver´s table.")
PutHelp("PTMSA25020",aHlpPor,aHlpIng,aHlpEsp,.F.)
//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, 'Pagamento do saldo do contrato não')
AAdd(aHlpPor, 'autorizado.')
AAdd(aHlpEsp, 'Pago del equilibrio del contrato no')
AAdd(aHlpEsp, 'autorizado.')
AAdd(aHlpIng, 'Payment of the balance of the not')
AAdd(aHlpIng, 'authorized contract.')
PutHelp("PTMSA25026",aHlpPor,aHlpIng,aHlpEsp,.F.)
//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, 'Somente os contratos com o status')
AAdd(aHlpPor, '"Liberado para Pagamento" estão')
AAdd(aHlpPor, 'liberados para pagamento do saldo.')
AAdd(aHlpEsp, 'Los contratos con el estado libre del')
AAdd(aHlpEsp, 'sistema “para el pago” solamente')
AAdd(aHlpEsp, 'se fijan libres para el pago del')
AAdd(aHlpEsp, 'equilibrio.')
AAdd(aHlpIng, 'The contracts with the Set free status')
AAdd(aHlpIng, '“for Payment” are only set free for')
AAdd(aHlpIng, 'payment of the balance.')
PutHelp("STMSA25026",aHlpPor,aHlpIng,aHlpEsp,.F.)
//
aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, 'Conteudo do parametro MV_NATDEB, a  ')
AAdd(aHlpPor, 'Natureza de Debito não deve calcular')
AAdd(aHlpPor, 'impostos.')
AAdd(aHlpEsp, 'Contenido del param.invalido MV_NATDEB')
AAdd(aHlpEsp, 'la modalidad de Debito no debe calcular')
AAdd(aHlpEsp, 'impuetos para no generar tit.indebidos.')
AAdd(aHlpIng, 'Invalid content of parameter MV_NATDEB,')
AAdd(aHlpIng, 'the Debit Class must not calculate the ')
AAdd(aHlpIng, 'taxes not to generate improper bills. ')
PutHelp("PTMSA25027",aHlpPor,aHlpIng,aHlpEsp,.F.)

aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, 'Contrato Complementar não podera ser ' )
AAdd(aHlpPor, 'excluído, pois o acerto de Contas ')
AAdd(aHlpPor, 'foi efetuado !.')
PutHelp('PTMSA25029',aHlpPor,aHlpIng,aHlpEsp,.F.)
PutHelp('STMSA25029',{,'Favor estonar o acerto de Contas ','desta Carga!.'},{},{},.F.)

aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "O Pagamento de Saldo do Contrato deve")
AAdd(aHlpPor, "ser efetuado na Filial de Debito: ")
AAdd(aHlpEsp, "Pago del sueldo del contrato se hará en ")
AAdd(aHlpEsp, "sucursal de debito: ")
AAdd(aHlpIng, "Contract balance payment must be done ")
AAdd(aHlpIng, "at Branch Debit: ")
PutHelp("PTMSA25031",aHlpPor,aHlpIng,aHlpEsp,.F.)

aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "O Pagamento do saldo do contrato será ")
AAdd(aHlpPor, "realizado pela Operadora de Frota.")
AAdd(aHlpEsp, "El pago del saldo del contrato se ")
AAdd(aHlpEsp, "llevará a cabo por la flota del operador")
AAdd(aHlpIng, "Payment of the balance of the contract ")
AAdd(aHlpIng, "will be performed by the Operator Fleet.")
PutHelp("PTMSA25032",aHlpPor,aHlpIng,aHlpEsp,.F.)   

aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "O Contrato só poderá ser complementado ")
AAdd(aHlpPor, "uma única vez, quando o mesmo for ")
AAdd(aHlpPor, "integrado com Operadora de Pedagio.")
AAdd(aHlpEsp, "El acuerdo puede ser suplementado sólo ")
AAdd(aHlpEsp, "una vez, cuando es  integrada con el ")
AAdd(aHlpEsp, "operador de peaje. ")
AAdd(aHlpIng, "The Agreement may be supplemented only ")
AAdd(aHlpIng, "once, when it is integrated with Toll")
AAdd(aHlpIng, "Operator. ")
PutHelp("PTMSA25033",aHlpPor,aHlpIng,aHlpEsp,.F.)


aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}

AAdd(aHlpPor, "Pagamento de Saldo nao permitido para  ")
AAdd(aHlpPor, "contratos com Status:'Aguard.Lib.Pagto.'")
AAdd(aHlpEsp, "Balanza de pagos no está permitido para ")
AAdd(aHlpEsp, "los contratos de Estado: Esperando para ")
AAdd(aHlpEsp, "las versiones de pago")
AAdd(aHlpIng, "Balance of payment is not allowed for  ")
AAdd(aHlpIng, "contracts Status: Waiting for Payment ")
AAdd(aHlpIng, "Releases ")
PutHelp("PTMSA25034",aHlpPor,aHlpIng,aHlpEsp,.F.)

aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}              
AAdd(aHlpPor, "Estorno do Pagto de Saldo nao permitido ")
AAdd(aHlpPor, "para contrato nao Quitados.   			 ")
AAdd(aHlpEsp, "Reversión de la balanza de nómina no se ")
AAdd(aHlpEsp, "permite que el contrato no se reembolsan")
AAdd(aHlpIng, "Reversal of Payroll Balance is not " 	  )
AAdd(aHlpIng, "allowed to contract that are not repaid.")
PutHelp("PTMSA25037",aHlpPor,aHlpIng,aHlpEsp,.T.)   

aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}              
AAdd(aHlpPor, "Pagamento de Saldo nao permitido para   ")
AAdd(aHlpPor, "contratos em que a viagem nao esteja    ")
AAdd(aHlpPor, "encerrada.                              ")
AAdd(aHlpEsp, "Balanza de pagos no está permitido para ")
AAdd(aHlpEsp, "los contratos en que el viaje no ha 	 ")
AAdd(aHlpEsp, "terminado										 ")
AAdd(aHlpIng, "Balance of payment is not allowed for   ")
AAdd(aHlpIng, "contracts where the journey is not      ")
AAdd(aHlpIng, "finished										    ")
PutHelp("PTMSA25038",aHlpPor,aHlpIng,aHlpEsp,.T.)   
                                                    


aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}              
AAdd(aHlpPor, "Contrato de Carreteiro não foi "			  )
AAdd(aHlpPor, "encontrado na Tabela de Acerto "			  )
AAdd(aHlpPor, "Financeiro de Contratos.  "				  )
AAdd(aHlpEsp, "El Wagoner contrato no se encontró en   ")
AAdd(aHlpEsp, "la tabla de ataque Contratos Financieros.")
AAdd(aHlpIng, "The contract Wagoner was not found in   ")
AAdd(aHlpIng, "Table Hit Financial Contracts.		    ")
PutHelp("PTMSA25039",aHlpPor,aHlpIng,aHlpEsp,.T.)   


aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}              
AAdd(aHlpPor, "Exclua a baixa no Financeiro e Estorne  ")
AAdd(aHlpPor, "o Contrato de Carreteiro no SIGATMS.    ")
AAdd(aHlpEsp, "Eliminar la parte inferior del Vacío y  ")
AAdd(aHlpEsp, "el Acuerdo Financiero en SIGATMS Wagoner.")
AAdd(aHlpIng, "Delete the lower the Void and the     ")
AAdd(aHlpIng, "Financial Agreement in Wagoner SIGATMS.   ")
PutHelp("STMSA25039",aHlpPor,aHlpIng,aHlpEsp,.T.)   



aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}              
AAdd(aHlpPor, "Para utilizar o Estorno do Pagamento de ") 
AAdd(aHlpPor, "Saldo é necessário que exista a tabela  ")
AAdd(aHlpPor, "DYI. 												 ")
AAdd(aHlpEsp, "Para utilizar la Reversión de Balanza de")
AAdd(aHlpEsp, "Pagos es necesario disponer de la tabla ")
AAdd(aHlpEsp, "DTY												 ")
AAdd(aHlpIng, "To use the Reversal of Payment Balance  ")
AAdd(aHlpIng, "is necessary to have the table DYI")
PutHelp("PTMSA25040",aHlpPor,aHlpIng,aHlpEsp,.T.)   


aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}              
AAdd(aHlpPor, "Execute o Compatibilizador(TMSP11R1),  ")
AAdd(aHlpPor, "programa (TMS11R114).						")
AAdd(aHlpEsp, "Ejecute el compatibilizante(tmsp11r1), ")
AAdd(aHlpEsp, "TMS11R114, programas							")
AAdd(aHlpIng, "Run the Make compatibilizer (TMSP11R1),		")
AAdd(aHlpIng, "(TMS11R114) program.							")
AAdd(aHlpIng, "Run Update ('TM11R114')						")
PutHelp("STMSA25040",aHlpPor,aHlpIng,aHlpEsp,.T.)   

aHlpPor := {}
aHlpEsp := {}
aHlpIng := {}
AAdd(aHlpPor, "Não é possível estornar contrato ")
AAdd(aHlpPor, "gerado com CIOT por período. ")
AAdd(aHlpPor, "Existe um CIOT por período em ")
AAdd(aHlpPor, "aberto para o veiculo ")

AAdd(aHlpEsp, "")
AAdd(aHlpIng, "")
PutHelp("PTMSA25041",aHlpPor,aHlpIng,aHlpEsp,.F.)

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³TMSA250SX1 ³ Autor ³Helio Novais        ³ Data ³ 21.Nov.07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA250SX1()
Local aHelpPor  := {}
Local aHelpSpa  := {}
Local aHelpEng  := {}
Local lTabDFI   := AliasIndic("DFI") .And. nModulo<>43
Local lCpoMoeda := DTY->(FieldPos("DTY_VLMOED")) > 0 .And. DTY->(FieldPos("DTY_MOEDA")) > 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Perguntas -> TMA250         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aHelpPor, "Informe se mostrará os lançamentos")
Aadd( aHelpPor, "contábeis para o processamento.")
Aadd( aHelpSpa, "Informe si mostrara los asiento contables")
Aadd( aHelpSpa, "para el procesamiento.")
Aadd( aHelpEng, "Enter if accounting entries will be")
Aadd( aHelpEng, "displayed for processing.")
PutSx1( "TMA250", "03", "Mostra Lanctos. Contabeis","Muestra asientos Contables","Show accounting entries ",;
"mv_ch3","N" ,1,0,0,"C","","","","","mv_par03","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe se aglutinará os lançamentos")
Aadd( aHelpPor, "contábeis para o processamento.")
Aadd( aHelpSpa, "Informe si se agruparan los asientos")
Aadd( aHelpSpa, "contables para el procesamiento.")
Aadd( aHelpEng, "Enter if accounting entries will be")
Aadd( aHelpEng, " grouped for processing.")
PutSx1( "TMA250", "04","Aglutina Lanctos. Contabeis","Aglutina asientos Contables","Group accounting entries ",;
"mv_ch4","N" ,1,0,0,"C","","","","","mv_par04","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe se o tipo da frota para o ")
Aadd( aHelpPor, "processamento será Todas, Própria,")
Aadd( aHelpPor, "Terceiro ou Agregado.")
Aadd( aHelpSpa, "Informe is el tipo de flota para el")
Aadd( aHelpSpa, "proceso sera Todos, Propios, Terceros")
Aadd( aHelpSpa, " o Agregados.")
Aadd( aHelpEng, "Enter if the fleet type for processing")
Aadd( aHelpEng, " will be all, own, third parties or added.")
PutSx1( "TMA250", "05","Tipo da Frota","Tipo de Flota","Freight type ","mv_ch5","N" ,1,0,0,"C","","","","",;
"mv_par05","Todas","Todas","All","","Propria","Própria","Own","Terceiro","Terceiro","Third","Agregado",;
"Agregado","Added",,,,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Selecione a opção Sim para que a")
Aadd( aHelpPor, "contabilização dos títulos seja")
Aadd( aHelpPor, "realizada on line, ou Não, onde os")
Aadd( aHelpPor, "lançamentos serão gravados em um arquivo")
Aadd( aHelpPor, "no diretório \CPROVA para que sejam")
Aadd( aHelpPor, "contabilizados posteriormente, quando")
Aadd( aHelpPor, "executada a rotina Miscelânea + Contábil")
Aadd( aHelpPor, " + Contábil Off Line.")
Aadd( aHelpSpa, "	Elija la opcion Si para que la")
Aadd( aHelpSpa, "contabilizacion de los titulos  sea")
Aadd( aHelpSpa, " realizada on line, o No, donde los")
Aadd( aHelpSpa, "asientos seran guardados en un archivo")
Aadd( aHelpSpa, "en el directorio \CPROVA para que sean")
Aadd( aHelpSpa, "contabilizados posteriormente, cuando")
Aadd( aHelpSpa, "sea ejecutada la rutina Miscelanea +")
Aadd( aHelpSpa, "Contable + Contable Off Line.")
Aadd( aHelpEng, "Select the option 'Yes' in order to the")
Aadd( aHelpEng, " bills payable settlements posting")
Aadd( aHelpEng, "to be executed online. Or select 'No',")
Aadd( aHelpEng, " in this case the entries will be")
Aadd( aHelpEng, "recorded on a file in the directory")
Aadd( aHelpEng, "'\CPROVA' to be posted later when the")
Aadd( aHelpEng, "routine 'Miscellaneous' + 'Accounting' +")
Aadd( aHelpEng, " 'Accounting Offline'is executed.")
PutSx1( "TMA250", "06","Contabiliza on Line ?","+Contabiliza OnLine ?","Online Posting ?","mv_ch6","N" ,1,0,0,;
"C","","","","","mv_par06","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informar para qual fornecedor deve ser  ")
Aadd( aHelpPor, "gerado o contrato; se para o fornecedor ")
Aadd( aHelpPor, "do veículo, se para o fornecedor do     ")
Aadd( aHelpPor, "reboque ou para ambos fornecedores.     ")
PutSx1( "TMA250", "07","Gera Contratos para ?","+Generar Contratos para ?","Generate Contracts for ?","mv_ch7",;
"N" ,1,0,0,"C","TMA250MTGE('TMA250')","","","","mv_par07","Veículo","Vehiculo","Vehicle","","Reboque",;
"Remolque","Tow","Ambos","Ambos","Both",,,,,,,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, 'Informe neste campo a Filial de Origem')
Aadd( aHelpPor, 'da Viagem.                            ')
Aadd( aHelpSpa, '')
Aadd( aHelpEng, '')
PutSx1(	"TMA250","08","Filial Origem ?","","","mv_ch8","C",FWGETTAMFILIAL,0,0,"G","Vazio() .Or. ExistCpo('SM0',cEmpAnt+mv_par08,1)","SM0","","",;
"mv_par08",,,,,,,,,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)

If lCpoMoeda
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	Aadd( aHelpPor, 'Informe a moeda do Contrato.')
	Aadd( aHelpSpa, '')
	Aadd( aHelpEng, '')
	PutSx1(	"TMA250","09","Moeda ?","","","MV_CH9","N",2,0,0,"C","","","","",;
	"mv_par09",,,,,,,,,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Perguntas -> TM250A         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aHelpPor, "Informe se mostrará os lançamentos ")
Aadd( aHelpPor, "contábeis para o processamento.    ")
Aadd( aHelpSpa, "Informe si mostrara los asiento contables ")
Aadd( aHelpSpa, "para el procesamiento.         ")
Aadd( aHelpEng, "Enter if accounting entries will be ")
Aadd( aHelpEng, "displayed for processing.	        ")
PutSx1( "TM250A", "09","Mostra Lanctos. Contabeis","Muestra asientos Contables","Show accounting entries ",;
"mv_ch9","N" ,1,0,0,"C","","","","","mv_par06","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe se aglutinará os lançamentos ")
Aadd( aHelpPor, "contábeis para o processamento.      ")
Aadd( aHelpSpa, "Informe si se agruparan los asientos ")
Aadd( aHelpSpa, "contables para el procesamiento.     ")
Aadd( aHelpEng, "Enter if accounting entries will be  ")
Aadd( aHelpEng, " grouped for processing.             ")
PutSx1( "TM250A", "10","Aglutina Lanctos. Contabeis","Aglutina asientos Contables","Group accounting entries ",;
"mv_chA","N" ,1,0,0,"C","","","","","mv_par10","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

aHelpPor := {}
aHelpEng := {}
aHelpSpa := {}
Aadd( aHelpPor, "Informe se gera contrato somente para")
Aadd( aHelpPor, " viagens OK ou para todas viagens no ")
Aadd( aHelpPor, "processamento.								")
Aadd( aHelpSpa, "Informe si son generados solamente   ")
Aadd( aHelpSpa, "para viajes OK o para todos los 		")
Aadd( aHelpSpa, "viajes en el procesamiento. 		   ")
Aadd( aHelpEng, "Inform if the contract will be 	   ")
Aadd( aHelpEng, "generated only for OK trips or for 	")
Aadd( aHelpEng, "all the  trips in processing.        ")
PutSx1( "TM250A", "11","Gera Contrato ?","¿ Genera Contrato ?","Generate agreement?","mv_chB","N" ,1,0,1,"C",;
"","","","","mv_par11","Viagens Ok","Viagens Ok","Trip Ok","","Todas","Todas","All",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe se o Tipo da Frota para o  	")
Aadd( aHelpPor, "processamento será Todas, Própria, 	")
Aadd( aHelpPor, "Terceiro ou Agregado.					")
Aadd( aHelpSpa, "Informe si el tipo de flota para el    ")
Aadd( aHelpSpa, "procesamiento, sera Todas, Propia, 	")
Aadd( aHelpSpa, "Tercero o Agregado.			 	    ")
Aadd( aHelpEng, "Inform if the Fleet Type for the 		")
Aadd( aHelpEng, "processing will be All, Own, Third 	")
Aadd( aHelpEng, "Party or Aggregate.  				    ")
PutSx1( "TM250A", "12","Tipo da Frota","Tipo de Flota","Freight type ","mv_chC","N" ,1,0,0,"C","","","","",;
"mv_par12","Todas","Todas","All","","Propria","Própria","Own","Terceiro","Terceiro","Third",;
"Agregado","Agregado","Added",,,,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Selecione a opção Sim para que a        ")
Aadd( aHelpPor, "contabilização dos títulos seja         ")
Aadd( aHelpPor, "realizada on line, ou Não, onde os      ")
Aadd( aHelpPor, "lançamentos serão gravados em um arquivo")
Aadd( aHelpPor, "no diretório \CPROVA para que sejam     ")
Aadd( aHelpPor, "contabilizados posteriormente, quando   ")
Aadd( aHelpPor, "executada a rotina Miscelânea + Contábil")
Aadd( aHelpPor, " + Contábil Off Line.                   ")
Aadd( aHelpSpa, "	Elija la opcion Si para que la       ")
Aadd( aHelpSpa, "contabilizacion de los titulos  sea     ")
Aadd( aHelpSpa, " realizada on line, o No, donde los     ")
Aadd( aHelpSpa, "asientos seran guardados en un archivo  ")
Aadd( aHelpSpa, "en el directorio \CPROVA para que sean  ")
Aadd( aHelpSpa, "contabilizados posteriormente, cuando   ")
Aadd( aHelpSpa, "sea ejecutada la rutina Miscelanea +    ")
Aadd( aHelpSpa, "Contable + Contable Off Line.           ")
Aadd( aHelpEng, "Select the option 'Yes' in order to the ")
Aadd( aHelpEng, " bills payable settlements posting      ")
Aadd( aHelpEng, "to be executed online. Or select 'No',  ")
Aadd( aHelpEng, " in this case the entries will be       ")
Aadd( aHelpEng, "recorded on a file in the directory     ")
Aadd( aHelpEng, "'\CPROVA' to be posted later when the   ")
Aadd( aHelpEng, "routine 'Miscellaneous' + 'Accounting' +")
Aadd( aHelpEng, " 'Accounting Offline'is executed.       ")
PutSx1(	"TM250A", "13","Contabiliza on Line ?","+Contabiliza OnLine ?","Online Posting ?","mv_chD","N" ,1,0,0,;
"C","","","","","mv_par13","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informar para qual fornecedor deve ser  ")
Aadd( aHelpPor, "gerado o contrato; se para o fornecedor ")
Aadd( aHelpPor, "do veículo, se para o fornecedor do     ")
Aadd( aHelpPor, "reboque ou para ambos fornecedores.     ")
Aadd( aHelpSpa, "Informar para qual fornecedor deve ser  ")
Aadd( aHelpSpa, "gerado o contrato; se para o fornecedor ")
Aadd( aHelpSpa, "do veículo, se para o fornecedor do     ")
Aadd( aHelpSpa, "reboque ou para ambos fornecedores.     ")
Aadd( aHelpEng, "Informar para qual fornecedor deve ser  ")
Aadd( aHelpEng, "gerado o contrato; se para o fornecedor ")
Aadd( aHelpEng, "do veículo, se para o fornecedor do     ")
Aadd( aHelpEng, "reboque ou para ambos fornecedores.     ")
PutSx1( "TM250A", "14","Gera Contratos para ?","+Generar Contratos para ?","Generate Contracts for ?","mv_chE",;
"N" ,1,0,0,"C","TMA250MTGE('TM250A')","","","","mv_par14","Veículo","Vehiculo","Vehicle","","Reboque",;
"Remolque","Tow","Ambos","Ambos","Both",,,,,,,aHelpPor,aHelpEng,aHelpSpa)


If lCpoMoeda
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	Aadd( aHelpPor, 'Informe a moeda do Contrato.')
	Aadd( aHelpSpa, '')
	Aadd( aHelpEng, '')
	PutSx1(	"TM250A","15","Moeda ?","","","MV_CHF","N",2,0,0,"C","","","","",;
	"mv_par15",,,,,,,,,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Perguntas -> TM250D         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd( aHelpPor, "Informe se mostrará os lançamentos ")
Aadd( aHelpPor, "contábeis para o processamento.    ")
Aadd( aHelpSpa, "Informe si mostrara los asiento contables ")
Aadd( aHelpSpa, "para el procesamiento.         ")
Aadd( aHelpEng, "Enter if accounting entries will be ")
Aadd( aHelpEng, "displayed for processing.	        ")
PutSx1( "TM250D", "01","Mostra Lanctos. Contabeis","Muestra asientos Contables","Show accounting entries ",;
"mv_ch1","N" ,1,0,0,"C","","","","","mv_par01","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Informe se aglutinará os lançamentos ")
Aadd( aHelpPor, "contábeis para o processamento.      ")
Aadd( aHelpSpa, "Informe si se agruparan los asientos ")
Aadd( aHelpSpa, "contables para el procesamiento.     ")
Aadd( aHelpEng, "Enter if accounting entries will be  ")
Aadd( aHelpEng, " grouped for processing.             ")
PutSx1( "TM250D", "02","Aglutina Lanctos. Contabeis","Aglutina asientos Contables","Group accounting entries ",;
"mv_ch2","N" ,1,0,0,"C","","","","","mv_par02","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
aHelpPor,aHelpEng,aHelpSpa)

aHelpPor	:= {}
aHelpEng	:= {}
aHelpSpa	:= {}
Aadd( aHelpPor, "Selecione a opção Sim para que a        ")
Aadd( aHelpPor, "contabilização dos títulos seja         ")
Aadd( aHelpPor, "realizada on line, ou Não, onde os      ")
Aadd( aHelpPor, "lançamentos serão gravados em um arquivo")
Aadd( aHelpPor, "no diretório \CPROVA para que sejam     ")
Aadd( aHelpPor, "contabilizados posteriormente, quando   ")
Aadd( aHelpPor, "executada a rotina Miscelânea + Contábil")
Aadd( aHelpPor, " + Contábil Off Line.                   ")
Aadd( aHelpSpa, "	Elija la opcion Si para que la         ")
Aadd( aHelpSpa, "contabilizacion de los titulos  sea     ")
Aadd( aHelpSpa, " realizada on line, o No, donde los     ")
Aadd( aHelpSpa, "asientos seran guardados en un archivo  ")
Aadd( aHelpSpa, "en el directorio \CPROVA para que sean  ")
Aadd( aHelpSpa, "contabilizados posteriormente, cuando   ")
Aadd( aHelpSpa, "sea ejecutada la rutina Miscelanea +    ")
Aadd( aHelpSpa, "Contable + Contable Off Line.           ")
Aadd( aHelpEng, "Select the option 'Yes' in order to the ")
Aadd( aHelpEng, " bills payable settlements posting      ")
Aadd( aHelpEng, "to be executed online. Or select 'No',  ")
Aadd( aHelpEng, " in this case the entries will be       ")
Aadd( aHelpEng, "recorded on a file in the directory     ")
Aadd( aHelpEng, "'\CPROVA' to be posted later when the   ")
Aadd( aHelpEng, "routine 'Miscellaneous' + 'Accounting' +")
Aadd( aHelpEng, " 'Accounting Offline'is executed.       ")
PutSx1( "TM250D", "03","Contabiliza on Line ?","+Contabiliza OnLine ?","Online Posting ?","mv_ch3","N" ,1,0,0,;
"C","","","","","mv_par03","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)

If lTabDFI
	//Novo Grupo de Perguntas para o Frete Embarcador
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	Aadd( aHelpPor, "Informe o No. Inicial da Carga para ")
	Aadd( aHelpPor, "o processamento.")
	Aadd( aHelpSpa, "Informe o No. Inicial da Carga para ")
	Aadd( aHelpSpa, "o processamento.")
	Aadd( aHelpEng, "Informe o No. Inicial da Carga para ")
	Aadd( aHelpEng, "o processamento.")
	
	PutSx1( "OMA250", "01", "Carga De ?","Carga De ?","Carga De ?",;
	"mv_ch1","C" ,6,0,0,"G","","DAK","","","mv_par01","","","","","","","",,,,,,,,,,;
	aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	Aadd( aHelpPor, "Informe o No. Final da Carga para ")
	Aadd( aHelpPor, "o processamento.")
	Aadd( aHelpSpa, "Informe o No. Final da Carga para ")
	Aadd( aHelpSpa, "o processamento.")
	Aadd( aHelpEng, "Informe o No. Final da Carga para ")
	Aadd( aHelpEng, "o processamento.")
	PutSx1( "OMA250", "02", "Carga Ate ?","Carga Ate ?","Carga Ate ?",;
	"mv_ch2","C" ,6,0,0,"G","","DAK","","","mv_par01","","","","","","","",,,,,,,,,,;
	aHelpPor,aHelpEng,aHelpSpa)
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	Aadd( aHelpPor, "Informe se mostrara os lançamentos ")
	Aadd( aHelpPor, "contabeis para o processamento.")
	Aadd( aHelpSpa, "Informe se mostrara os lançamentos ")
	Aadd( aHelpSpa, "contabeis para o processamento.")
	Aadd( aHelpEng, "Informe se mostrara os lançamentos ")
	Aadd( aHelpEng, "contabeis para o processamento.")
	PutSx1( "OMA250", "03", "Mostra Lanctos. Contabeis","Muestra asientos Contables","Show accounting entries ",;
	"mv_ch3","N" ,1,0,0,"C","","","","","mv_par03","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
	aHelpPor,aHelpEng,aHelpSpa)
	
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	Aadd( aHelpPor, "Informe se aglutinará os lançamentos")
	Aadd( aHelpPor, "contábeis para o processamento.")
	Aadd( aHelpSpa, "Informe si se agruparan los asientos")
	Aadd( aHelpSpa, "contables para el procesamiento.")
	Aadd( aHelpEng, "Enter if accounting entries will be")
	Aadd( aHelpEng, " grouped for processing.")
	PutSx1( "OMA250", "04","Aglutina Lanctos. Contabeis","Aglutina asientos Contables","Group accounting entries ",;
	"mv_ch4","N" ,1,0,0,"C","","","","","mv_par04","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,;
	aHelpPor,aHelpEng,aHelpSpa)
	
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	Aadd( aHelpPor, "Informe se o tipo da frota para o ")
	Aadd( aHelpPor, "processamento será Todas, Própria,")
	Aadd( aHelpPor, "Terceiro ou Agregado.")
	Aadd( aHelpSpa, "Informe is el tipo de flota para el")
	Aadd( aHelpSpa, "proceso sera Todos, Propios, Terceros")
	Aadd( aHelpSpa, " o Agregados.")
	Aadd( aHelpEng, "Enter if the fleet type for processing")
	Aadd( aHelpEng, " will be all, own, third parties or added.")
	PutSx1( "OMA250", "05","Tipo da Frota","Tipo de Flota","Freight type ","mv_ch5","N" ,1,0,0,"C","","","","",;
	"mv_par05","Todas","Todas","All","","Propria","Própria","Own","Terceiro","Terceiro","Third","Agregado",;
	"Agregado","Added",,,,aHelpPor,aHelpEng,aHelpSpa)
	
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	Aadd( aHelpPor, "Selecione a opção Sim para que a")
	Aadd( aHelpPor, "contabilização dos títulos seja")
	Aadd( aHelpPor, "realizada on line, ou Não, onde os")
	Aadd( aHelpPor, "lançamentos serão gravados em um arquivo")
	Aadd( aHelpPor, "no diretório \CPROVA para que sejam")
	Aadd( aHelpPor, "contabilizados posteriormente, quando")
	Aadd( aHelpPor, "executada a rotina Miscelânea + Contábil")
	Aadd( aHelpPor, " + Contábil Off Line.")
	Aadd( aHelpSpa, "	Elija la opcion Si para que la")
	Aadd( aHelpSpa, "contabilizacion de los titulos  sea")
	Aadd( aHelpSpa, " realizada on line, o No, donde los")
	Aadd( aHelpSpa, "asientos seran guardados en un archivo")
	Aadd( aHelpSpa, "en el directorio \CPROVA para que sean")
	Aadd( aHelpSpa, "contabilizados posteriormente, cuando")
	Aadd( aHelpSpa, "sea ejecutada la rutina Miscelanea +")
	Aadd( aHelpSpa, "Contable + Contable Off Line.")
	Aadd( aHelpEng, "Select the option 'Yes' in order to the")
	Aadd( aHelpEng, " bills payable settlements posting")
	Aadd( aHelpEng, "to be executed online. Or select 'No',")
	Aadd( aHelpEng, " in this case the entries will be")
	Aadd( aHelpEng, "recorded on a file in the directory")
	Aadd( aHelpEng, "'\CPROVA' to be posted later when the")
	Aadd( aHelpEng, "routine 'Miscellaneous' + 'Accounting' +")
	Aadd( aHelpEng, " 'Accounting Offline'is executed.")
	PutSx1( "OMA250", "06","Contabiliza on Line ?","+Contabiliza OnLine ?","Online Posting ?","mv_ch6","N" ,1,0,0,;
	"C","","","","","mv_par06","Sim","Si","Yes","","Nao","No","No",,,,,,,,,,aHelpPor,aHelpEng,aHelpSpa)
	
	//	aHelpPor	:= {}
	//	aHelpEng	:= {}
	//	aHelpSpa	:= {}
	//	Aadd( aHelpPor, "Informar para qual fornecedor deve ser  ")
	//	Aadd( aHelpPor, "gerado o contrato; se para o fornecedor ")
	//	Aadd( aHelpPor, "do veículo, se para o fornecedor do     ")
	//	Aadd( aHelpPor, "reboque ou para ambos fornecedores.     ")
	//	PutSx1( "OMA250", "07","Gera Contratos para ?","+Generar Contratos para ?","Generate Contracts for ?","mv_ch7",;
	//	        "N" ,1,0,0,"C","TMA250MTGE('TMA250')","","","","mv_par07","Veículo","Vehiculo","Vehicle","","Reboque",;
	//	        "Remolque","Tow","Ambos","Ambos","Both",,,,,,,aHelpPor,aHelpEng,aHelpSpa)
	
EndIf

Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Leg³ Autor ³ Vitor Raspa           ³ Data ³ 06.Jul.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe a legenda do status dos Contratos                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA250Leg()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA250Leg(cAliasLeg)
Local aCores
Local cCadOld     := cCadastro
Default cAliasLeg := 'DTY'

If !Empty(cAliasLeg)
	If cAliasLeg == 'DTY' //-- Contrato de Carreteiro
		aCores := {	{ 'BR_VERDE'	, STR0090	},;		// 'Em Aberto'
					{ 'BR_AMARELO'	, STR0091	},;		// 'Aguardando Lib. Pagamento'
					{ 'BR_LARANJA'	, STR0092	},;		// 'Liberado para Pagamento'
					{ 'BR_AZUL'		, STR0094	},;		// 'Contrato Quitado com Ped. Compra'
					{ 'BR_VERMELHO'	, STR0093   },;		// 'Contrato Quitado/Pag. Realizado'
					{ 'BR_CINZA'	, STR0148	},;		// 'Titulo em Fatura'  
						{ 'BR_BRANCO'	, STR0157 },;	// 'Aguardando Confrm. Webserver'
						{ 'BR_MARRON'	, STR0158 },;	// 'Aguardando Autoriz. Pagto'
						{ 'BR_PRETO'	, STR0159 } }	// 'Aguardando Autoriz. Pagto'

	ElseIf cAliasLeg == 'DEN' //-- Movimentacao de Valores
		aCores := {	{ 'BR_VERDE'	, STR0115	},;		// 'Movimento nao Executado'
					{ 'BR_VERMELHO'	, STR0116	}}		// 'Movimento Executado'
	
	ElseIf cAliasLeg == 'DEP' //-- Passagem em Postos
			aCores := {	{ 'BR_VERDE'	, STR0113	},;		// 'Passagem em Aberto'
						{ 'BR_VERMELHO'	, STR0114	}}		// 'Passagem Realizada'
	
	ElseIf cAliasLeg == 'DES' //-- Dados de Quitacao 
			aCores := {	{ 'BR_VERDE'	, STR0117	},;		// 'Quitacao nao Realizada'
						{ 'BR_VERMELHO'	, STR0118	}}		// 'Contrato Quitado'
		
	ElseIf cAliasLeg == 'SDG' //-- Movimento de Custo de Transporte
		cCadastro := STR0122 //-- "Movimento de Custo de Transporte"
		TMSA070Leg( STR0116 ) //-- "Movimento Executado"
		
	ElseIf cAliasLeg == 'DTW' //-- Operacoes de Transporte
		cCadastro :=  STR0123 //-- Operacoes de Transporte
		TMSA350Leg(cCadastro)
		
	ElseIf cAliasLeg == 'DTQ' //-- Viagens
		TMSA140Leg()
		
	EndIf
	
	If !Empty( aCores ) .And. cAliasLeg <> 'SDG'
		BrwLegenda( cCadastro, STR0088, aCores) //'Legenda'
	EndIf
	
EndIf

cCadastro := cCadOld
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250Oper³ Autor ³Vitor Raspa                 ³ Data ³04.Jul.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera Contrato de Carreteiro na base de dados da Operadora de     ³±±
±±³          ³Frotas                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMA250Oper(cExpC1,cExpC2,cExpC3,cExpC4,cExpC5,nExpN1,nEpxN2,;   ³±±
±±³          ³            @aExpA1,nExpN3,@aExpA2)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExpC1: Codigo da Operadora                                     ³±±
±±³          ³ cExpC2: Filial de Origem                                        ³±±
±±³          ³ cExpC3: Numero da Viagem                                        ³±±
±±³          ³ cExpC4: Codigo do Fornecedor                                    ³±±
±±³          ³ cExpC5: Loja do Fornecedor                                      ³±±
±±³          ³ nExpN1: Valor do Frete                                          ³±±
±±³          ³ nExpN2: Valor dos Adiantamentos                                 ³±±
±±³          ³ aExpA1: Array com os dados da Operadora (Por Referencia)        ³±±
±±³          ³ nExpN3: Opcao Selecionada                                       ³±±
±±³          ³ aExpA2: Array com as Mensagens de Erro (Por Referencia)         ³±±
±±³          ³ cExpc6: Numero do Contrato de Carreteiro que Iniciou o Processo ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Logico: .T. Contrato Gerado                                     ³±±
±±³          ³         .F. Falha na Geracao do Contrato                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ TMSA250                                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMA250Oper(	cCodOpe, cFilOri, cViagem, cCodForn, cLojForn, nValFrete,; 
							nTotValAdi, aDadOperad, nOpcx, aMsgErr, cContrat, cCodVei )
Local aArea     := GetArea()
Local aAreaSA2  := SA2->(GetArea())
Local aAreaSIX  := SIX->(GetArea())
Local lRet      := .T.
Local cError    := ''
Local cWarning  := ''
Local nPeso     := 0
Local nValMerc  := 0
Local cQuebra   := ''
Local cXML      := ''
Local cXmlNew   := ''
Local nAux      := 0
Local oObj
Local oXML
Local aNFs      := {}
Local lTMSXML   := GetMV( 'MV_TMSXML',, .F. )
Local nDocsOpe  := GetMV( 'MV_DOCSOPE',,999999) //-- Qtde. de Documentos que devem compor o XML de envio para a Operadora
Local nCntCTRCs := 0
Local nCntNFs   := 0
Local cFroVei   := ''
Local cRoteir   := ''
Local cPercur   := ''
Local lRepom	:= SuperGetMV( 'MV_VSREPOM',, '1' ) == '2' .And. SuperGetMV( 'MV_TMSOPDG',, '1' ) == '2'
Local lTipCrg   := DTR->(FieldPos("DTR_TIPCRG")) > 0
Local aDadosQuit := {}
Local aItensQuit := {}
Local aMovtos    := {}
Local aPassagens := {}
Local cAtivPsg   := GetMv( 'MV_ATIVPSG',, '' )
Local nQtdEixo   := 0 // Qtde de Eixos da Carreta.
Local cTipo      := ''
Local cPosIPI    := ''
Local cNatCarga  := ''
Local cLocQuit   := ''
Local cOperac    := ''
Local cTipVei    := ''
Local cNContr    := ''
Local cSERTMS    := ''
Local cTIPTRA    := ''
Local cPlaca     := ''
Local cRNTRC     := ''

//-- Configura o tamanho do nome das Variaveis
SetVarNameLen( 255 )

DEG->(DbSetOrder(1))
DEG->(MsSeek(xFilial('DEG')+cCodOpe))
If cCodOpe == '01' //-- REPOM Tecnologia
	If nOpcx <> 5
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³XML - EMISSAO DO CONTRATO ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cXML += '<processo_transporte>'
		cXML += 	'<dados_operacionais>'
		cXML += 		'<cliente_codigo>' + AllTrim(DEG->DEG_IDOPE) + '</cliente_codigo>'
		cXML += 		'<os_codigo></os_codigo>'
		cXML += 		'<os_trecho></os_trecho>'   
		
		DA3->(dbSetOrder(1))
		If DA3->(MsSeek(xFilial('DA3')+ cCodVei )) 
			cTipVei := DA3->DA3_TIPVEI 
		EndIf
        
        cOperac := TmsGetOp(cFilOri, cViagem, cCodVei)
        If !Empty(cOperac) 
	   		cXML += 		'<operacao_codigo>' + AllTrim(cOperac) + '</operacao_codigo>'
		Else 
			cXML += 		'<operacao_codigo></operacao_codigo>'
		EndIf

		//-- Verifica a amarracao Rota X Roteiro/Percurso
		cFroVei := Posicione('DA3',1,xFilial('DA3') + cCodVei,'DA3_FROVEI')
		SIX->(DbSetOrder(1))
		If SIX->( MsSeek( 'DEK' + '3' ) )
			DEK->(DbSetOrder(3))
			If DEK->(MsSeek(xFilial('DEK')+DTQ->DTQ_ROTA+cFroVei+cCodOpe))
				cRoteir := AllTrim(DEK->DEK_ROTEIR)
				cPercur := AllTrim(DEK->DEK_CODPER)
			ElseIf DEK->( MsSeek(xFilial('DEK')+DTQ->DTQ_ROTA+'0'+cCodOpe) )
				cRoteir := AllTrim(DEK->DEK_ROTEIR)
				cPercur := AllTrim(DEK->DEK_CODPER)
			ElseIf DEK->( MsSeek(xFilial('DEK')+DTQ->DTQ_ROTA+' '+cCodOpe) )
				cRoteir := AllTrim(DEK->DEK_ROTEIR)
				cPercur := AllTrim(DEK->DEK_CODPER)
			EndIf
		Else
			DEK->(DbSetOrder(2))
			If DEK->( MsSeek(xFilial('DEK') + DTQ->DTQ_ROTA + cCodOpe) )
				cRoteir := AllTrim(DEK->DEK_ROTEIR)
				cPercur := AllTrim(DEK->DEK_CODPER)
			EndIf
		EndIf                  
		
		cXML +=	'<roteiro_cliente_codigo></roteiro_cliente_codigo>'  //novo 
		
		If !Empty(cRoteir) .And. !Empty(cPercur)
			cXML += 		'<roteiro_codigo>' + Alltrim(cRoteir) + '</roteiro_codigo>'
			cXML += 		'<percurso_codigo>' + Alltrim(cPercur) + '</percurso_codigo>'
		Else
			cXML += 		'<roteiro_codigo/>'
			cXML += 		'<percurso_codigo/>'
		EndIf  
		
		If  lRepom .And. !TMSA250PGR(cFilOri, cViagem, cCodVei,cCodOpe)      // repom 2 e se nao pagar pedagio
			cXML += 		'<roteiro_passagem_pedagio>' + '2' + '</roteiro_passagem_pedagio>' // 0 = paga ida, padrao() / 2 = nao paga
		Endif

		cXML += 		'<filial_codigo></filial_codigo>'
		cXML += 		'<filial_codigo_cliente>' + DTR->DTR_FILORI + '</filial_codigo_cliente>'
		cXML += 		'<processo_cliente_codigo>' + AllTrim(cFilOri) + AllTrim(cViagem) + '</processo_cliente_codigo>'

		DUP->(DbSetOrder(1))
		If DUP->(MsSeek(xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM))

			If DUP->( FieldPos('DUP_CONDUT') ) > 0
				WHILE DUP->(!EOF()) .and. xFilial('DUP')+DTR->DTR_FILORI+DTR->DTR_VIAGEM ==;
			    	  DUP->DUP_FILIAL+DUP->DUP_FILORI+DUP->DUP_VIAGEM
						IF DUP->DUP_CONDUT == '1'
							Exit
						EndIF
					DUP->(DbSkip())
				EndDO		      
			EndIf
				
			cXML += 		'<cartao_codigo>' + AllTrim(DUP->DUP_IDOPE) + '</cartao_codigo>'
		Else
			cXML += 		'<cartao_codigo></cartao_codigo>'		
		EndIf
        	
		cXML += 		'<usuario></usuario>' 
		
		SA2->(DbSetOrder(1))
		If  SA2->(DbSeek(xFilial("SA2")+cCodForn+cLojForn))
		     cLocQuit := SA2->A2_LOCQUIT
		EndIf
		//-- Viagem Vazia, o local de quitacao sera sempre em Filial, por nao haver baixa antecipada
		If DTQ->DTQ_TIPVIA == StrZero( 2, Len( DTQ->DTQ_TIPVIA ) ) 
		     cLocQuit := StrZero( 0, Len( SA2->A2_LOCQUIT ) ) 	//Filial
		EndIf
		cXML += 	'<quitacao_liberada>' + Alltrim(cLocQuit) + '</quitacao_liberada>' //novo
		cXML += 	'</dados_operacionais>' 
		cXML += 	'<configuracoes_viagem>'
		cXML += 		'<data_saida>' + SubStr(DtoS(Date()),7,2) + '/' + SubStr(DtoS(Date()),5,2) + '/' + SubStr(DtoS(Date()),1,4) + '</data_saida>'
		cXML += 		'<hora_saida>' + Substr(Time(),1,2)+':'+Substr(Time(),4,2) + '</hora_saida>'
		cXML += 		'<coleta_tempo_previsto></coleta_tempo_previsto>'  //nao tem
		cXML += 		'<observacao></observacao>'                        //nao tem
		cXML += 	'</configuracoes_viagem>'

		cXML += 	'<documentos_integrados>'
		cXML += 		'<conhecimentos>'
		
		DUD->(DbSetOrder(2))
		If DUD->(DbSeek(xFilial('DUD')+DTR->DTR_FILORI+DTR->DTR_VIAGEM))
			While DUD->(DUD_FILIAL+DUD_FILORI+DUD_VIAGEM) == xFilial('DTR')+DTR->(DTR_FILORI+DTR_VIAGEM)
				If nCntCTRCs < nDocsOpe        
					If DUD->DUD_SERTMS == StrZero(1,Len(DTQ->DTQ_SERTMS))      
						cTipo:= '6'   //Ordem de Coleta
					Else    
						DTC->(DbSetOrder(7))
						If DTC->(DbSeek(xFilial('DTC')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)))
							cTipo:= Posicione('DC5',1,xFilial('DC5')+DTC->DTC_SERVIC,'DC5_DOCTMS')
							If cTipo $ ( '5', 'D', 'F', 'G')
								cTipo:= '3'  //Nota Fiscal
							Else	
								cTipo:= '0'  //CTRC
							EndIf
						EndIf
					EndIf
                                                                             
					cXML += 		'<conhecimento>'
					cXML += 			'<ctrc_codigo>' + AllTrim(DUD->DUD_DOC) + '</ctrc_codigo>'
					cXML += 			'<ctrc_serie>' + AllTrim(DUD->DUD_SERIE) + '</ctrc_serie>'
					cXML += 			'<ctrc_filial></ctrc_filial>'   //nao tem
					cXML += 			'<ctrc_filial_codigo_cliente>' + DUD->DUD_FILORI + '</ctrc_filial_codigo_cliente>'
					cXML += 			'<manifesto_codigo>' + AllTrim(DUD->DUD_MANIFE) + '</manifesto_codigo>'   //nao tem
					cXML += 			'<manifesto_filial>' + AllTrim(DUD->DUD_FILMAN) + '</manifesto_filial>'   //nao tem 					
					cXML += 			'<documento_tipo>' + Alltrim(cTipo) + '</documento_tipo>'   //novo
					cXML += 			'<nfs>'

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ponto de Entrada para determinar quais documentos irao³
					//³compor o XML de envio para a Operadora de Frotas      ³
					//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
					//³Formato do vetor aNFs:                                ³
					//³aNFs[1] - Numero do Documento                         ³
					//³aNFs[2] - Serie do Documento                          ³
					//³aNFs[3] - Codigo do Cliente Remetente                 ³
					//³aNFs[4] - Loja do Cliente Remetente                   ³
					//³aNFs[5] - Codigo do Cliente Destinatario              ³
					//³aNFs[6] - Loja do Cliente Destinatario                ³
					//³aNFs[7] - Peso                                        ³
					//³aNFs[8] - Valor da Mercadoria                         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If lTM250NfOp
						aNFs := ExecBlock('TM250NfOp',.F.,.F.,{DUD->DUD_FILDOC, DUD->DUD_DOC, DUD->DUD_SERIE})
						If ValType(aNFs) <> 'A'
							aNFs := {}
						EndIf
					EndIf
				        
						aNFs := {} //-- Limpa o array de documentos para nao repeti-los na emissao
						If DUD->DUD_SERTMS <> StrZero(1,Len(DTQ->DTQ_SERTMS))
							DTC->(DbSetOrder(7))
							DTC->(DbSeek(xFilial('DTC')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)))
							While DTC->(DTC_FILIAL+DTC_DOC+DTC_SERIE+DTC_FILDOC) == xFilial('DUD')+DUD->(DUD_DOC+DUD_SERIE+DUD_FILDOC)
								AAdd( aNFs, {	DTC->DTC_NUMNFC,;
												DTC->DTC_SERNFC,;
												DTC->DTC_CLIREM,;
												DTC->DTC_LOJREM,;
												DTC->DTC_CLIDES,;
												DTC->DTC_LOJDES,;
												DTC->DTC_PESO,;
												DTC->DTC_VALOR } ) 
												   
								//Guarda o primeiro registro que tiver o codigo B1_POSIPI informado, conforme REPOM													
								If Empty(cPosIPI)  
									cPosIpi:= Posicione('SB1',1,xFilial('SB1')+DTC->DTC_CODPRO,'B1_POSIPI')												
								EndIf	 

								DTC->(DbSkip())
	   						EndDo
						Else
							DUM->(DbSetOrder(1))
							DUM->(MsSeek(xFilial('DUM')+DUD->(DUD_FILORI+DUD_DOC)))
							While DUM->(DUM_FILIAL+DUM_FILORI+DUM_NUMSOL) == xFilial('DUM') + DUD->(DUD_FILORI+DUD_DOC)
								AAdd( aNFs, {,,,,,,DUM->DUM_PESO, DUM->DUM_VALMER} )   
								
								//Guarda o primeiro registro que tiver o codigo B1_POSIPI informado, conforme REPOM													
								If Empty(cPosIPI)  
									cPosIpi:= Posicione('SB1',1,xFilial('SB1')+DUM->DUM_CODPRO,'B1_POSIPI')												
								EndIf	
								
								DUM->(DbSkip())
							EndDo		
						EndIf

					If DUD->DUD_SERTMS <> StrZero(1,Len(DTQ->DTQ_SERTMS))
						ASort(aNFs,,,{|x,y| x[1] < y[1] })
						cQuebra := ''
						nCntNFs := If( nDocsOpe > Len(aNFs), Len(aNFs), nDocsOpe )
						For nAux := 1 To nCntNFs
							If cQuebra <> aNFs[nAux,1]
								cXML += 	'<nf>'
								cXML += 		'<nf_codigo>' + AllTrim( aNFs[nAux,1] ) + '</nf_codigo>'
								cXML += 		'<nf_serie>' + AllTrim( aNFs[nAux,2] ) + '</nf_serie>'
								//-- Remetente
								SA1->(DbSetOrder(1))
								SA1->(MsSeek(xFilial('SA1') + aNFs[nAux,3] + aNFs[nAux,4]))
								cXML +=			'<nf_remetente_cnpj>' + AllTrim(SA1->A1_CGC) + '</nf_remetente_cnpj>'
								cXML +=			'<nf_remetente_razao>' + AllTrim(SA1->A1_NOME) + '</nf_remetente_razao>'
								//-- Destinatario
								SA1->(DbSetOrder(1))
								SA1->(MsSeek(xFilial('SA1') + aNFs[nAux,5] + aNFs[nAux,6]))
								cXML += 		'<nf_destinatario_cnpj>' + AllTrim(SA1->A1_CGC) + '</nf_destinatario_cnpj>'
								cXML += 		'<nf_destinatario_razao>' + AllTrim(SA1->A1_NOME) + '</nf_destinatario_razao>'
								cXML += 	'</nf>'
					        EndIf
							cQuebra  := aNFs[nAux,1]
							nPeso    += aNFs[nAux,7]
							nValMerc += aNFs[nAux,8]
						Next
					Else
						For nAux := 1 To Len(aNFs)
							nPeso    += aNFs[nAux,7]
							nValMerc += aNFs[nAux,8]
						Next
					EndIf

					cXML += 			'</nfs>'
					cXML += 		'</conhecimento>'
				EndIf
				DUD->(DbSkip())
				nCntCTRCs++
			EndDo
		EndIf   
		cXML += 		'</conhecimentos>'
		cXML += 	'</documentos_integrados>'

		SA2->(DbSetOrder(1))
		SA2->(MsSeek(xFilial('SA2')+cCodForn+cLojForn))
		cXML += 	'<dados_contratado>'
		cXML += 		'<contratado_cnpj_cpf>' + AllTrim(SA2->A2_CGC) + '</contratado_cnpj_cpf>'

		DA4->(DbSetOrder(1))
		DA4->(MsSeek(xFilial('DA4')+DUP->DUP_CODMOT))
		cXML += 		'<motorista_cpf>' + AllTrim(DA4->DA4_CGC) + '</motorista_cpf>'

		DA3->(DbSetOrder(1))
		DA3->(MsSeek(xFilial('DA3')+DTR->DTR_CODVEI))
		cXML += 		'<cavalo_placa>' + AllTrim(DA3->DA3_PLACA) + '</cavalo_placa>'
		cXML += 		'<rastreador_codigo>' + Iif(DA3->(FieldPos("DA3_CODRAS")) > 0,AllTrim(DA3->DA3_CODRAS),'') + '</rastreador_codigo>'

		If !Empty(DTR->DTR_CODRB1)
			//-- Posiciona no Cadastro de Veiculos (Reboque 1)
			DA3->(DbSetOrder(1))
			If DA3->(MsSeek(xFilial('DA3')+DTR->DTR_CODRB1))
				nQtdEixo += DA3->DA3_QTDEIX
				cPlaca:= AllTrim(DA3->DA3_PLACA)
				cRNTRC:= AllTrim(SA2->A2_RNTRC)
			EndIf
				
			//-- Posiciona no Cadastro de Veiculos (Reboque 2), enviar a ultima placa e RNTRC da carreta
			If !Empty(DTR->DTR_CODRB2)
				DA3->(DbSetOrder(1))
				If DA3->(MsSeek(xFilial('DA3')+DTR->DTR_CODRB2))
					nQtdEixo += DA3->DA3_QTDEIX
					cPlaca:= AllTrim(DA3->DA3_PLACA)
					cRNTRC:= AllTrim(SA2->A2_RNTRC)
				EndIf
			EndIf

			cXML += 		'<carreta_placa>' + cPlaca	+ '</carreta_placa>'
			cXML += 		'<carreta_rntrc>' + cRNTRC + '</carreta_rntrc>' //novo
			cXML += 		'<carreta_numero_eixos>' + AllTrim(Str(nQtdEixo,2))	+ '</carreta_numero_eixos>'	
		Else
			cXML += 		'<carreta_placa></carreta_placa>'
			cXML += 		'<carreta_rntrc>' + AllTrim(SA2->A2_RNTRC) + '</carreta_rntrc>' //novo
			cXML += 		'<carreta_numero_eixos></carreta_numero_eixos>'				
		EndIf
		cXML += 	'<eixos_suspensos_ida></eixos_suspensos_ida>'  //novo
		cXML += 	'<eixos_suspensos_volta></eixos_suspensos_volta>'  //novo
		
		cXML += 	'</dados_contratado>'
		cXML += 	'<dados_carga>'                
		
		If lTipCrg .AND. lRepom
			If DTR->DTR_TIPCRG == '1'   
		   		cNatCarga := TmsTpCrg(cFilOri, cViagem)
	  	   		cXML += 	'<antt_ncm_codigo_classificacao_mercadoria>' + cNatCarga + '</antt_ncm_codigo_classificacao_mercadoria>'  
	  	    Else 
	  	    	cXML += 	'<antt_ncm_codigo_classificacao_mercadoria>0001</antt_ncm_codigo_classificacao_mercadoria>'  
	  	    EndIf
	  	Else
	   		cXML += 	'<antt_ncm_codigo_classificacao_mercadoria>0001</antt_ncm_codigo_classificacao_mercadoria>'  
	  	EndIf
	  	
		cXML += 		'<liberador_codigo></liberador_codigo>'
		cXML += 		'<liberacao_codigo></liberacao_codigo>'
		cXML += 		'<carga_tipo_codigo></carga_tipo_codigo>'
		cXML += 		'<carga_peso>' + AllTrim(Str(nPeso,11,2)) + '</carga_peso>'
		cXML += 		'<carga_valor>' + AllTrim(Str(nValMerc,14,2)) + '</carga_valor>'
		cXML += 		'<carga_volume></carga_volume>'
		cXML += 		'<carga_unidade_codigo></carga_unidade_codigo>'
		cXML += 	'</dados_carga>'
		cXML += 	'<dados_frete>'
		cXML += 		'<valor_frete>' + AllTrim(Str(nValFrete,14,2)) + '</valor_frete>'
		cXML += 		'<valor_adiantamento>' + AllTrim(Str(nTotValAdi,14,2)) + '</valor_adiantamento>'
		cXML += 		'<valor_vale_combustivel/>'
		cXML += 		'<relacao_quitacao>2</relacao_quitacao>'
		cXML += 		'<relacao_adiantamento>2</relacao_adiantamento>'
		SA2->(DbSetOrder(1))
		If  SA2->(DbSeek(xFilial("SA2")+cCodForn+cLojForn))
		     cLocQuit := SA2->A2_LOCQUIT
		EndIf
		//-- Viagem Vazia, o local de quitacao sera sempre em Filial, por nao haver baixa antecipada
		If DTQ->DTQ_TIPVIA == StrZero( 2, Len( DTQ->DTQ_TIPVIA ) ) 
		     cLocQuit := StrZero( 0, Len( SA2->A2_LOCQUIT ) ) 	//Filial
		EndIf
		cXML += 		'<local_quitacao_tipo>'+AllTrim(cLocQuit)+'</local_quitacao_tipo>'
		cXML += 		'<local_quitacao_codigo/>'
		cXML += 		'<local_quitacao_codigo_cliente/>'
		cXML += 	'</dados_frete>'
		cXML += 	'<movimentos>'   //novo
		cXML += 	'</movimentos>'
		cXML += '</processo_transporte>'

	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³XML - CANCELAMENTO DO CONTRATO³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DTR->(DbSetOrder(1))
		DTR->(MsSeek(xFilial('DTR') + cFilOri + cViagem))
		cXML := ''
		cXML += '<contrato>'
		cXML += 	'<cliente_codigo>'             + AllTrim(DEG->DEG_IDOPE) + '</cliente_codigo>'
		cXML += 	'<processo_transporte_codigo>' + AllTrim(DTR->DTR_PRCTRA) + '</processo_transporte_codigo>'
		cXML += 	'<processo_cliente_codigo>'    + cFilOri + cViagem + '</processo_cliente_codigo>'
		cXML += 	'<filial_codigo_cliente>'      + cFilAnt + '</filial_codigo_cliente>'
		cXML +=		'<login/>'
		cXML += '</contrato>'
    EndIf  
    
	If lTM250XML
		cXmlNew := Execblock("TM250XML",.F.,.F.,{cXML})
		If ValType( cXmlNew ) == 'C'
			cXML := cXmlNew
		EndIf
	EndIf

	//-- Remove Caracteres especiais no cXML
	cXML := TMSNoAcento( cXML )
	
	//-- Gera XML em Disco
	If lTMSXML
		If nOpcx <> 5
			TMSLogXML( cXML, 'EmiteContrato.XML' )
		Else
			TMSLogXML( cXML, 'CancelaContrato.XML' )
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ACIONA O WEBSERVICE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oObj := WSIntegracao():New()
	oObj:cStrCliente           := AllTrim(DEG->DEG_IDOPE)
	oObj:cStrAssinaturaDigital := AllTrim(DEG->DEG_CODACE)
	oObj:cStrXMLIn             := cXML
	oObj:_URL                  := DEG->DEG_URLWS //-- Seta a URL conforme cadastro da Operadora

	If nOpcx <> 5
		//-- Emissao do Contrato
		If oObj:EmiteContrato()
			If oObj:lEmiteContratoResult
			
				//-- Gera LOG de Atualizacao:
				TMSGerLog( cCodOpe, 'CC', 'E', xFilial('DTY')+cContrat, 'DTY', '0' )
			
				//-- Remove os acentos do XML de Retorno
				oObj:cStrXMLOut := TMSNoAcento( oObj:cStrXMLOut ) 

				//-- Grava XML em disco
				If lTMSXML
					TMSLogXML( oObj:cStrXMLOut, 'EmiteContratoResult.XML' )
				EndIf

				//-- Coverte em Objeto o XML de retorno enviado pela Operadora
				oXML := XMLParser( oObj:cStrXMLOut, '_', @cError, @cWarning )

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Dados para Quitacao                                   ³
				//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
				//³ [01]     - Dados para Quitacao                        ³
				//³ [01][01] - Local de Quitacao (0-Postol/1-Filial)      ³
				//³ [01][02] - CNPJ do Posto / Cod. da Filial             ³
				//³ [01][03] - Razao Social                               ³
				//³ [01][04] - Endereco                                   ³
				//³ [01][05] - Municipio                                  ³
				//³ [01][06] - Estado                                     ³
				//³ [01][07] - Telefone                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aDadosQuit := 	{	oXML:_Processo_Transporte:_Quitacao:_Quitacao_Local_Tipo:Text,;
									IF(oXML:_Processo_Transporte:_Quitacao:_Quitacao_Local_Tipo:Text = '0', oXML:_Processo_Transporte:_Quitacao:_CNPJ:Text,oXML:_Processo_Transporte:_Quitacao:_Quitacao_Local:Text),;
									oXML:_Processo_Transporte:_Quitacao:_Quitacao_Local_Descricao:Text,;
									oXML:_Processo_Transporte:_Quitacao:_Endereco:Text,;
									oXML:_Processo_Transporte:_Quitacao:_Cidade:Text,;
									oXML:_Processo_Transporte:_Quitacao:_Estado:Text,;
									oXML:_Processo_Transporte:_Quitacao:_Telefone:Text	}

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Itens para Quitacao                                   ³
				//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
				//³ [01]    - Itens para Quitacao                         ³
				//³ [01][01] - Descricao Itens para Quitacao              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If XMLChildCount( oXML:_Processo_Transporte:_Itens_Quitacao ) > 0
					If ValType( oXML:_Processo_Transporte:_Itens_Quitacao:_Item_Quitacao) == 'A'
						For nAux := 1 To Len(oXML:_Processo_Transporte:_Itens_Quitacao:_Item_Quitacao)
							AAdd( aItensQuit, oXML:_Processo_Transporte:_Itens_Quitacao:_Item_Quitacao[nAux]:_Item_Descricao:Text )
						Next
					Else
						AAdd( aItensQuit, oXML:_Processo_Transporte:_Itens_Quitacao:_Item_Quitacao:_Item_Descricao:Text )
					EndIf
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Array aDadOperad, recebido por Referencia              ³
				//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
				//³ [01] - Codigo da Operadora de Frotas                  ³
				//³ [02] - Numero do Contrato                             ³
				//³ [03] - Numero do Processo de Transporte (Operadora)   ³
				//³ [04] - Relacao de Abastecimento                       ³
				//³ [05] - Relacao de Quitacao                            ³
				//³ [06] - Array c/ Dados para Quitacao                   ³
				//³ [07] - Array c/ Itens para Quitacao                   ³
				//³ [08] - CIOT                                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aDadOperad := {	cCodOpe, oXML:_Processo_Transporte:_Processo_Cliente_Codigo:Text,;
								oXML:_Processo_Transporte:_Processo_Transporte_Codigo:Text,;
								oXML:_Processo_Transporte:_Dados_Viagem:_Relacao_Abastecimento:Text,;
								oXML:_Processo_Transporte:_Dados_Viagem:_Relacao_Quitacao:Text,;
								aDadosQuit,;
								aItensQuit,;
								oXML:_Processo_Transporte:_Dados_Viagem:_CIOT:Text}

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Estrutura do Array aPassagens                         ³
				//ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
				//³ [01] - N.o do Processo de Transporte                  ³
				//³ [02] - Dt. de Previsao da Passagem                    ³
				//³ [03] - Hr. de Previsao da Passagem                    ³
				//³ [04][01] - CNPJ do Posto                              ³
				//³ [04][02] - Razao Social do Posto                      ³
				//³ [04][03] - Endereco                                   ³
				//³ [04][04] - Cidade                                     ³
				//³ [04][05] - Estado                                     ³
				//³ [04][06] - Telefone                                   ³
				//³ [05] - Vlr. do Combustivel                            ³
				//³ [06] - Dt. Real da Passagem                           ³
				//³ [07] - Hr. Real da Passagem                           ³
				//³ [08] - Vlr. Referente ao Consumo                      ³
				//³ [09] - Vlr. Referente ao Saque                        ³
				//³ [10] - Dt. Previsao de Pagto. do Consumo              ³
				//³ [11] - Dt. Previsao de Pagto. do Saque                ³
				//³ [12] - N.o do Documento relacionado a Passagem        ³
				//³ [13] - Indice do Lancto. (Ordem da Passagem)          ³
				//³ [14] - Operacao: 0=Baixa da Passagem                  ³
				//³                  1=Estorno da Baixa                   ³
				//³                  2=Nova Passagem em Aberto            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If XMLChildCount( oXML:_Processo_Transporte:_Passagens ) > 0
					If ValType( oXML:_Processo_Transporte:_Passagens:_Passagem ) == 'A'
						For nAux := 1 To Len( oXML:_Processo_Transporte:_Passagens:_Passagem)
							AAdd( aPassagens, {	oXML:_Processo_Transporte:_Processo_Transporte_Codigo:Text,;
												Left(oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Data_Prevista:Text, 10),;
												Right(oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Data_Prevista:Text, 4),;
												{oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Posto_CNPJ:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Nome_Fantasia:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Endereco:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Cidade:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Estado:Text,;
												oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Telefone:Text},;
												oXML:_Processo_Transporte:_Passagens:_Passagem[nAux]:_Preco_Diesel:Text,;
												'',;
												'',;
												'',;
												'',;
												'',;
												'',;
												'',;
												Str(nAux),;
												'2'} )
						Next
					Else
						nAux := 1   //Somente uma passagem 
						AAdd( aPassagens, {	oXML:_Processo_Transporte:_Processo_Transporte_Codigo:Text,;
											Left(oXML:_Processo_Transporte:_Passagens:_Passagem:_Data_Prevista:Text, 10),;
											Right(oXML:_Processo_Transporte:_Passagens:_Passagem:_Data_Prevista:Text, 4),;
											{oXML:_Processo_Transporte:_Passagens:_Passagem:_Posto_CNPJ:Text,;
											oXML:_Processo_Transporte:_Passagens:_Passagem:_Nome_Fantasia:Text,;
											oXML:_Processo_Transporte:_Passagens:_Passagem:_Endereco:Text,;
											oXML:_Processo_Transporte:_Passagens:_Passagem:_Cidade:Text,;
											oXML:_Processo_Transporte:_Passagens:_Passagem:_Estado:Text,;
											oXML:_Processo_Transporte:_Passagens:_Passagem:_Telefone:Text},;
											oXML:_Processo_Transporte:_Passagens:_Passagem:_Preco_Diesel:Text,;
											'',;
											'',;
											'',;
											'',;
											'',;
											'',;
											'',;
											Str(nAux),;
											'2'} )
					EndIf
					//-- Atualiza os dados da Passagem no Posto
					TMSPassag( cCodOpe, cFilOri, cViagem, aPassagens)

                EndIf
	        Else
				aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
				lRet := .F.
	        EndIf
	    Else
			aMsgErr := TMSErrOper(cCodOpe,, '2')
			lRet := .F.
		EndIf
	Else
		//-- Cancelamento do Contrato
		If oObj:CancelaContrato()
			If oObj:lCancelaContratoResult

				//-- Atualiza o Log de Transacoes
				TMSGerLog( cCodOpe, 'CC', 'E', DTY->(DTY_FILIAL+DTY_NUMCTC), 'DTY', '1' )
				//-- Exclui as passagens referentes ao contrato...
				DEP->(DbSetOrder(1)) //-- DEP_FILIAL+DEP_FILORI+DEP_VIAGEM+DEP_ORDEM
				If DEP->(MsSeek(xFilial('DEP') + cFilOri + cViagem))
					While DEP->(MsSeek(xFilial('DEP') + cFilOri + cViagem))
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³EXCLUI A OPERACAO DE TRANSPORTE³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						DTW->(DbSetOrder(1))
						If DTW->(MsSeek(xFilial('DTW') + cFilOri + cViagem + DEP->DEP_SEQDTW ))
							RecLock('DTW',.F.)
							DTW->(DbDelete())
							MsUnLock()
						EndIf
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³EXCLUI A PASSAGEM³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						RecLock('DEP',.F.)
						DEP->(DbDelete())
						MsUnLock()
					EndDo
				EndIf				
				//-- Exclui os dados referente a Quitacao
				DES->(DbSetOrder(1))
				If DES->(MsSeek(xFilial('DES') + cFilOri + cViagem))
					RecLock('DES',.F.)
					DES->(DbDelete())
					MsUnLock()
				EndIf
			Else
				aMsgErr := TMSErrOper(cCodOpe, oObj:cStrXMLErr, '1')
				lRet := .F.
	        EndIf
	    Else
			aMsgErr := TMSErrOper(cCodOpe,, '2')
			lRet := .F.
		EndIf
	EndIf
EndIf
//-- Configura o tamanho do nome das Variaveis
SetVarNameLen( 10 )

RestArea(aAreaSA2)
RestArea(aArea)
RestArea(aAreaSIX)
Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250Rast³ Autor ³ Vitor Raspa           ³ Data ³ 06.Jul.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Faz o Rastreamento do Contrato de Carreteiro               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMA250Rast()                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMA250Rast()
Local oDlg
Local oMenu
Local oOpc
Local oFont
Local oPanel
Local oPanelLeg
Local oTree
Local nTop     := oMainWnd:nTop+23
Local nLeft    := oMainWnd:nLeft+5
Local nBottom  := oMainWnd:nBottom-100
Local nRight   := oMainWnd:nRight-10
Local aEnch[9]
Local aPos     := { 0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160}
Local aButtons := {}

Aadd(aButtons,{'NOCHECKED', {|| TMSA250Leg(SubStr(oTree:GetCargo(),1,3))}, STR0088 , STR0088 }) //"Legenda"

If Empty(DTY->DTY_CODOPE)
	Help('',1,'TMSA25021') //--Este contrato não possui integracao com Operadoras de Frota.
Else
	DEFINE FONT oFont NAME "Arial" SIZE 0, -10
	DEFINE MSDIALOG oDlg TITLE cCadastro OF oMainWnd PIXEL FROM nTop,nLeft TO nBottom,nRight
	
	oPanel := TPanel():New(15,160,'',oDlg, oDlg:oFont, .T., .T.,,,(nRight-nLeft)/2-160,((nBottom-nTop)/2)-20,.T.,.T. )
	
	oTree           := DbTree():New(15, 2,((nBottom-nTop)/2)-05,159,oDlg,,,.T.)
	oTree:LShowHint := .F.
	oTree:oFont     := oFont
	oTree:bChange   := {|| TMSA250View(aEnch,@oPanel,oTree, aPos) }
	
	//-- Contrato (Raiz do Tree)
	aEnch[1]:=MsMGet():New("DTY",DTY->(RecNo()),2,,,,,{0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160},,3,,,,oPanel,,.F.)
	
	//-- Movimentacao de Valores
	aEnch[2]:=MsMGet():New("DEN",DEN->(RecNo()),2,,,,,{0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160},,3,,,,oPanel,,.F.)
	aEnch[2]:Hide()
	
	//-- Passagens em Postos
	aEnch[3]:=MsMGet():New("DEP",DEP->(RecNo()),2,,,,,{0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160},,3,,,,oPanel,,.F.)
	aEnch[3]:Hide()
	
	//-- Ocorrencias
	aEnch[4]:=MsMGet():New("DUA",DUA->(RecNo()),2,,,,,{0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160},,3,,,,oPanel,,.F.)
	aEnch[4]:Hide()
	
	//-- Movto. de Custo de Transporte
	aEnch[5]:=MsMGet():New("SDG",SDG->(RecNo()),2,,,,,{0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160},,3,,,,oPanel,,.F.)
	aEnch[5]:Hide()
	
	//-- Movto. de Custo de Transporte
	aEnch[6]:=MsMGet():New("DTW",DTW->(RecNo()),2,,,,,{0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160},,3,,,,oPanel,,.F.)
	aEnch[6]:Hide()
	
	//-- Aviso de Pagamento de Postos
	aEnch[7]:=MsMGet():New("DEQ",DEQ->(RecNo()),2,,,,,{0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160},,3,,,,oPanel,,.F.)
	aEnch[7]:Hide()
	
	//-- Aviso de Pagamento de Carreteiros
	aEnch[8]:=MsMGet():New("DER",DER->(RecNo()),2,,,,,{0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160},,3,,,,oPanel,,.F.)
	aEnch[8]:Hide()
	
	//-- Aviso de Pagamento de Carreteiros
	aEnch[9]:=MsMGet():New("DES",DES->(RecNo()),2,,,,,{0,0,((nBottom-nTop)/2)-20,(nRight-nLeft)/2-160},,3,,,,oPanel,,.F.)
	aEnch[9]:Hide()
	
	//-- Chama a rotina de construcao do Tree
	Processa( { || TMSA250Tree(oTree) }, , STR0101 ) // "Aguarde... Realizando o Rastreamento..."
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| oDlg:End() }, {|| oDlg:End() },, aButtons) CENTERED
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Tree³ Autor ³ Vitor Raspa          ³ Data ³ 15.Jul.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta o tree                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 : Objeto Tree                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA250Tree( oTree )
Local aAreaDTY   := {}
Local aAreaDTQ   := DTQ->(GetArea())
Local cAliasQry  := ''
Local cQuery     := ''
Local cBMP       := ''
Local cBMPDTW    := ''
Local cQuebra    := ''
Local aPassagens := {}
Local nAux       := 0
Local cCodOpe    := DTY->DTY_CODOPE
Local nCnt       := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³RAIZ DO TREE³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTree:AddTree(STR0001 + ': ' + PadR(DTY->DTY_NUMCTC,50),; //-- Contrato de Carreteiro
.T.,;
,;
,;
"FOLDER5",;
"FOLDER6",;
"DTY"+StrZero(DTY->(RecNo()),12))
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³MOVIMENTACAO DE VALORES³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAreaDTY := DTY->(GetArea())

cQuery := "SELECT DEN.DEN_RECENV, DEN.DEN_CODOPE, DEN.DEN_FILORI, DEN.DEN_VIAGEM, DEN.DEN_IDREG, DEN_CODMOV, DEN.DEN_STATUS, DEN.DEN_ACAO, DEN.R_E_C_N_O_ DENREC  "
cQuery += "FROM " + RetSqlName("DEN") + " DEN WHERE "
cQuery += "DEN.DEN_FILIAL = '" + xFilial('DEN') + "' And "
cQuery += "DEN.DEN_FILORI = '" + DTY->DTY_FILORI + "' And "
cQuery += "DEN.DEN_VIAGEM = '" + DTY->DTY_VIAGEM + "' And "
cQuery += "DEN.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY DEN_FILIAL,DEN_RECENV,DEN_DTMOV,DEN_HRMOV,DEN_CODMOV"

cAliasQry := GetNextAlias()
cQuery    := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

oTree:AddTree(STR0102,.T.,,,"FOLDER5","FOLDER6",'DEN' + Space(12)) //-- 'Movimentacao de Valores'

If (cAliasQry)->(EoF())
	oTree:EndTree()
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MOVIMENTOS ENVIADOS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oTree:AddTree(STR0110,.T.,,,"PMSSETATOP","PMSSETATOP",'DEN' + Space(12)) //-- 'Movimentos Enviados'
	cQuebra := ''
	While (cAliasQry)->(DEN_RECENV) == 'E'
		If (cAliasQry)->DEN_STATUS == '1' //-- Movimento Executado
			cBMP := 'PMSTASK1'
		Else
			cBMP := 'PMSTASK4'
		EndIf
		
		If (cAliasQry)->DEN_STATUS == '1' //-- Movimento Executado!
			//--Posiciona na Viagem...
			DTQ->(DbSetOrder(2))
			DTQ->(MsSeek(xFilial('DTQ')+DTY->DTY_FILORI+DTY->DTY_VIAGEM))
			
			DEM->(DbSetOrder(2))
			DEM->(MsSeek(xFilial('DEM')+cCodOpe+(cAliasQry)->DEN_CODMOV+DTQ->DTQ_SERTMS+DTQ->DTQ_TIPTRA+(cAliasQry)->DEN_ACAO))
			If cQuebra <> (cAliasQry)->DEN_CODMOV
				oTree:AddTree( PadC(AllTrim((cAliasQry)->DEN_CODMOV),3) + ' - ' + DEM->DEM_DESMOV,;
				.T.,;
				,;
				,;
				cBMP,;
				cBMP,;
				'DEN'+StrZero((cAliasQry)->DENREC,12))
				
				cQuebra := (cAliasQry)->DEN_CODMOV
			EndIf
			
			If DEM->DEM_ACAO == '01' //-- Ocorrencia Informativa
				DUA->(DbSetOrder(1))
				DUA->(MsSeek((cAliasQry)->DEN_IDREG))
				oTree:AddTreeItem(	'Reg. Ocorrencia: ' + DUA->DUA_CODOCO +' - ' + Posicione('DT2',1,xFilial('DT2')+DUA->DUA_CODOCO,'DT2_DESCRI'),;
				'',;
				'',;
				'DUA'+StrZero(DUA->(RecNo()),12))
				
			ElseIf DEM->DEM_ACAO == '02' //-- Movimento de Custo de Transporte
				SDG->(DbSetOrder(1))
				SDG->(MsSeek((cAliasQry)->DEN_IDREG))
				oTree:AddTreeItem(	'Movto. Custo de Transp.: ' + SDG->DG_DOC + '/' + SDG->DG_ITEM ,;
				'',;
				'',;
				'SDG'+StrZero(SDG->(RecNo()),12) )
				
			ElseIf DEM->DEM_ACAO == '03' //-- Contrato de Carreteiro Complementar
				DTY->(DbSetOrder(1))
				DTY->(MsSeek((cAliasQry)->DEN_IDREG))
				oTree:AddTreeItem(	STR0001 + ': ' + DTY->DTY_NUMCTC,; //-- Contrato de Carreteiro
				'',;
				'',;
				'DTY'+StrZero(DTY->(RecNo()),12))
			ElseIf DEM->DEM_ACAO == '00' //-- Nenhuma acao a ser executada
				oTree:AddTreeItem(	'Nenhuma acao: ' + PadC(AllTrim((cAliasQry)->DEN_CODMOV),3),; //-- Contrato de Carreteiro
				'',;
				'',;
				'DEN'+StrZero((cAliasQry)->DENREC,12))
			EndIf
		Else
			oTree:AddTreeItem( STR0112 + ' - ' + PadC(AllTrim((cAliasQry)->DEN_CODMOV),3),; //-- 'Movimento nao Executado:'
			cBMP,;
			cBMP,;
			'DEN'+StrZero((cAliasQry)->DENREC,12))
		EndIf
		
		(cAliasQry)->(DbSkip())
		If cQuebra <> (cAliasQry)->DEN_CODMOV .And. !(cAliasQry)->(EoF())
			oTree:EndTree()
		EndIf
	EndDo
	oTree:EndTree()
	RestArea(aAreaDTY)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³MOVIMENTOS RECEBIDOS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuebra := ''
	While (cAliasQry)->(DEN_RECENV) == 'R'
		If nCnt <> 1
			oTree:AddTree(STR0111,.T.,,,"PMSSETABOT","PMSSETABOT",'DEN' + Space(12)) //-- 'Movimentos Recebidos'
		EndIf
		nCnt:=1
		
		If (cAliasQry)->DEN_STATUS == '1' //-- Movimento Executado
			cBMP := 'PMSTASK1'
		Else
			cBMP := 'PMSTASK4'
		EndIf
		
		If (cAliasQry)->DEN_STATUS == '1' //-- Movimento Executado!
			//--Posiciona na Viagem...
			DTQ->(DbSetOrder(2))
			DTQ->(MsSeek(xFilial('DTQ')+DTY->DTY_FILORI+DTY->DTY_VIAGEM))
			
			DEM->(DbSetOrder(2))
			DEM->(MsSeek(xFilial('DEM')+cCodOpe+(cAliasQry)->DEN_CODMOV+DTQ->DTQ_SERTMS+DTQ->DTQ_TIPTRA+(cAliasQry)->DEN_ACAO))
			If cQuebra <> (cAliasQry)->DEN_CODMOV
				If !Empty(cQuebra) .And. !(cAliasQry)->(EoF())
					oTree:EndTree()
				EndIf
				
				oTree:AddTree( PadC(AllTrim((cAliasQry)->DEN_CODMOV),3) + ' - ' + DEM->DEM_DESMOV ,;
				.T.,;
				,;
				,;
				cBMP,;
				cBMP,;
				'DEN'+StrZero((cAliasQry)->DENREC,12))
				
				cQuebra := (cAliasQry)->DEN_CODMOV
			EndIf
			
			If DEM->DEM_ACAO == '01' //-- Ocorrencia Informativa
				DUA->(DbSetOrder(1))
				DUA->(MsSeek((cAliasQry)->DEN_IDREG))
				oTree:AddTreeItem(	'Reg. Ocorrencia: ' + DUA->DUA_CODOCO +' - ' + Posicione('DT2',1,xFilial('DT2')+DUA->DUA_CODOCO,'DT2_DESCRI'),;
				'',;
				'',;
				'DUA'+StrZero(DUA->(RecNo()),12))
				
			ElseIf DEM->DEM_ACAO == '02' //-- Movimento de Custo de Transporte
				SDG->(DbSetOrder(1))
				SDG->(MsSeek((cAliasQry)->DEN_IDREG))
				oTree:AddTreeItem(	'Movto. Custo de Transp.: ' + SDG->DG_DOC + '/' + SDG->DG_ITEM ,;
				'',;
				'',;
				'SDG'+StrZero(SDG->(RecNo()),12) )
				
			ElseIf DEM->DEM_ACAO == '03' //-- Contrato de Carreteiro Complementar
				DTY->(DbSetOrder(1))
				DTY->(MsSeek((cAliasQry)->DEN_IDREG))
				oTree:AddTreeItem(	STR0001 + ': ' + DTY->DTY_NUMCTC,; //-- Contrato de Carreteiro
				'',;
				'',;
				'DTY'+StrZero(DTY->(RecNo()),12))
				
			ElseIf DEM->DEM_ACAO == '00' //-- Nenhuma acao a ser executada
				oTree:AddTreeItem(	'Nenhuma acao: ' + PadC(AllTrim((cAliasQry)->DEN_CODMOV),3),; //-- Contrato de Carreteiro
				'',;
				'',;
				'DEN'+StrZero((cAliasQry)->DENREC,12))
			EndIf
		Else
			If cQuebra <> (cAliasQry)->DEN_CODMOV .And. !(cAliasQry)->(EoF())
				oTree:EndTree()
			EndIf
			oTree:AddTree( PadC(AllTrim((cAliasQry)->DEN_CODMOV),3) + ' - ' + DEM->DEM_DESMOV ,;
			.T.,;
			,;
			,;
			cBMP,;
			cBMP,;
			'DEN'+StrZero((cAliasQry)->DENREC,12))
			
			cQuebra := (cAliasQry)->DEN_CODMOV
			nCnt:= 1
			
			oTree:AddTreeItem( STR0112 + ' - ' +  PadC(AllTrim((cAliasQry)->DEN_CODMOV),3),;
			cBMP,;
			cBMP,;
			'DEN'+StrZero((cAliasQry)->DENREC,12))
			cQuebra := (cAliasQry)->DEN_CODMOV
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	If nCnt == 1       //Nenhum registro no DEN
		oTree:EndTree()
	EndIf
EndIf
RestArea(aAreaDTY)
oTree:EndTree()
(cAliasQry)->(DbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Passagens em Postos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := "SELECT DEP.DEP_FILIAL, DEP.DEP_FILORI, DEP.DEP_VIAGEM, DEP.DEP_ORDEM, DEP_CODFOR, DEP_LOJFOR, DEP_STATUS, DEP.DEP_SEQDTW, DEP.R_E_C_N_O_ DEPREC "
cQuery += "FROM " + RetSqlName("DEP") + " DEP WHERE "
cQuery += "DEP.DEP_FILIAL = '" + xFilial('DEP') + "' AND "
cQuery += "DEP.DEP_FILORI = '" + DTY->DTY_FILORI + "' AND "
cQuery += "DEP.DEP_VIAGEM = '" + DTY->DTY_VIAGEM + "' AND "
cQuery += "DEP.D_E_L_E_T_ = ' ' "
cQuery += "ORDER BY DEP_FILIAL,DEP_FILORI,DEP_VIAGEM,DEP_ORDEM"

cAliasQry := GetNextAlias()
cQuery    := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
oTree:AddTree(STR0103,.T.,,,"FOLDER5","FOLDER6",'DEP' + Space(12))
While (cAliasQry)->(!Eof())
	AAdd(aPassagens, (cAliasQry)->DEPREC)
	
	If (cAliasQry)->DEP_STATUS == '1' //-- Passagem em Aberto
		cBMP := 'PMSTASK4'
	Else
		cBMP := 'PMSTASK1'
	EndIf
	
	If Empty((cAliasQry)->DEP_SEQDTW) //-- Operacao Lancada
		oTree:AddTreeItem(	Posicione('SA2',1,xFilial('SA2')+(cAliasQry)->(DEP_CODFOR+DEP_LOJFOR),'A2_NOME'),;
		'',;
		cBMP,;
		'DEP'+StrZero((cAliasQry)->DEPREC,12))
	Else
		oTree:AddTree(	Posicione('SA2',1,xFilial('SA2')+(cAliasQry)->(DEP_CODFOR+DEP_LOJFOR),'A2_NOME'),;
		.T.,;
		,;
		,;
		cBMP,;
		cBMP,;
		'DEP'+StrZero((cAliasQry)->DEPREC,12))
		
		DTW->(DbSetOrder(1))
		DTW->(MsSeek(xFilial('DTW') + (cAliasQry)->(DEP_FILORI + DEP_VIAGEM + DEP_SEQDTW)))
		
		If DTW->DTW_STATUS == '1'
			cBMPDTW := 'PMSTASK4'
		ElseIf DTW->DTW_STATUS == '2'
			cBMPDTW := 'PMSTASK1'
		ElseIf DTW->DTW_STATUS == '9'
			cBMPDTW := 'PMSTASK3'
		EndIf
		
		oTree:AddTreeItem(	AllTrim(RetTitle('DTW_FILORI')) + '/' + AllTrim(RetTitle('DTW_VIAGEM')) + '/' + AllTrim(RetTitle('DTW_SEQUEN')) + ': ' + DTW->DTW_FILORI + '/' + DTW->DTW_VIAGEM + '/' + DTW->DTW_SEQUEN,;
		'',;
		cBMPDTW,;
		'DTW'+StrZero(DTW->(RecNo()),12))
		
		oTree:EndTree()
	EndIf
	
	(cAliasQry)->(DbSkip())
EndDo
oTree:EndTree()
(cAliasQry)->(DbCloseArea())

//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³AVISO DE PAGAMENTO DE POSTOS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cBMP := 'PMSTASK1'
oTree:AddTree(STR0104,.T.,,,"FOLDER5","FOLDER6",'DEQ' + Space(12)) //-- "Aviso de Pagamento de Postos"
For nAux := 1 To Len( aPassagens )
	DEP->(DbGoTo( aPassagens[nAux] ))
	
	//-- Seleciona os Avisos de Pagamento referente a Passagem...
	cQuery := "SELECT R_E_C_N_O_ DEQREC "
	cQuery += "FROM " + RetSQLName('DEQ') + " DEQ "
	cQuery += "WHERE DEQ.DEQ_FILIAL = '" + xFilial('DEQ') + "' AND "
	cQuery += "DEQ.DEQ_DATPAG = '" + DtoS( DEP->DEP_PRVCON ) + "' AND "
	cQuery += "DEQ.DEQ_CODFOR = '" + DEP->DEP_CODFOR + "' AND "
	cQuery += "DEQ.DEQ_LOJFOR = '" + DEP->DEP_LOJFOR + "'"
	
	cAliasQry := GetNextAlias()
	cQuery    := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	While !(cAliasQry)->(EoF())
		oTree:AddTreeItem(	STR0104 + ': ' + DEP->(DEP_CODFOR + '/' + DEP_LOJFOR) + ' - ' + Posicione('SA2',1,xFilial('SA2') + DEP->(DEP_CODFOR+DEP_LOJFOR),'A2_NOME'),; //-- "Aviso de Pagamento de Postos"
		'',;
		cBMP,;
		'DEQ'+StrZero((cAliasQry)->DEQREC,12))
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(DbCloseArea())
Next
oTree:EndTree()

//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³AVISO DE PAGAMENTO DE CARRETEIROS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTree:AddTree(STR0106,.T.,,,"FOLDER5","FOLDER6",'DER' + Space(12)) //-- "Aviso de Pagamento de Carreteiros"
DER->(DbSetOrder(1))
If DER->(MsSeek(xFilial('DER') + DTY->(DTY_FILORI + DTY_VIAGEM)))
	cBMP := 'PMSTASK1'
	oTree:AddTreeItem(	STR0106,; //-- "Aviso de Pagamento de Carreteiros"
	'',;
	cBMP,;
	'DER'+StrZero(DER->(RecNo()),12))
EndIf
oTree:EndTree()
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³INFORMACAO SOBRE A QUITACAO DO CONTRATO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oTree:AddTree(STR0107,.T.,,,"FOLDER5","FOLDER6",Space(15)) //-- "Dados de Quitacao"

DES->(DbSetOrder(1))
If DES->(MsSeek(xFilial('DES') + DTY->(DTY_FILORI+DTY_VIAGEM)))
	If DES->DES_STATUS <> '1'
		cBMP := 'PMSTASK1'
	Else
		cBMP := 'PMSTASK4'
	EndIf
	
	oTree:AddTreeItem(	STR0108,; //-- "Informacoes sobre a Quitacao"
	'',;
	cBMP,;
	'DES'+StrZero(DES->(RecNo()),12))
EndIf
oTree:EndTree()

RestArea(aAreaDTQ)
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250View³ Autor ³ Vitor Raspa          ³ Data ³ 15.Jul.06³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Apresenta Tela                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA250    												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TMSA250View(aEnch,oPanel,oTree, aPos)
Local cAlias   := SubStr(oTree:GetCargo(),1,3)
Local nRecView := Val(SubStr(oTree:GetCargo(),4,12))
Local nEnch    := 0
Local nCnt     := 0

If Len(oTree:GetCargo()) > 3 .And. !Empty(cAlias)
	//-- Esconde as enchoices
	For nCnt := 1 To Len(aEnch)
		If ValType(aEnch[nCnt]) == "O"
			aEnch[nCnt]:Hide()
		EndIf
	Next nCnt
	
	If nRecView <> 0
		dbSelectArea(cAlias)
		MsGoto(nRecView)
		
		If cAlias == 'DTY'
			nEnch := 1
		ElseIf cAlias == 'DEN'
			nEnch := 2
		ElseIf cAlias == 'DEP'
			nEnch := 3
		ElseIf cAlias == 'DUA'
			nEnch := 4
		ElseIf cAlias == 'SDG'
			nEnch := 5
		ElseIf cAlias == 'DTW'
			nEnch := 6
		ElseIf cAlias == 'DEQ'
			nEnch := 7
		ElseIf cAlias == 'DER'
			nEnch := 8
		ElseIf cAlias == 'DES'
			nEnch := 9
		EndIf
		RegToMemory(cAlias,.T.)
		aEnch[nEnch]:Refresh(.T.)
		aEnch[nEnch]:Show()
	EndIf
EndIf

Return
/*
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
Static Function MenuDef(lLibCTC,lTMSOPdg,lTabDFI,lTabDTY,lTabDYI)
Local cFiltro     := ""
Local bFiltraBrw  := {||.T.}
Local cTipUso     := ""
Local aCheque     := {}
Local aGereCTC    := {}
Local aPgtSld     := {}

Private cCadastro := STR0001 //"Contrato de Carreteiro"
Private aRotina   := {}

Default lLibCTC   :=.F.
Default lTMSOPdg  :=.F.
Default lTabDFI   :=.F.
Default lTabDTY   :=.F.
Default lTabDYI   :=.F.

cTipUso:=IIf(!lTabDFI .Or. nModulo==43,"1","2")

AAdd(aRotina, {STR0002 , "AxPesqui" ,0,1})	//"Pesquisar"
AAdd(aRotina, {STR0003 ,"TMSA250Vis",0,2})	//"Visualizar"

If cTipUso == "1" //--TMS
	AAdd(aRotina, {STR0008 ,"TMSA250Mnt",0,3})	//"Por Viagem"
ElseIf cTipUso == "2" //--OMS
	If lTabDFI
		AAdd(aRotina, {"Por Carga","TMSA250Mnt",0,3})	//"Por Carga"
	EndIf
EndIf

AAdd(aRotina, {STR0009 ,"TMSA250Mnt",0,3})	//"Por Periodo"
AAdd(aRotina, {STR0005 ,"TMSA250Mnt",0,5})	//"Excluir"
AAdd(aRotina, {STR0068 ,"TMSA250Com",0,4})	//"Complemento"
If lTabDYI
	Aadd(aPgtSld,{STR0180,'TMSA250SLD' ,0,4,0,NIL})//-- "Confirmar"
	Aadd(aPgtSld,{STR0179,'TMSA250SLD' ,0,5,0,NIL})//-- "Estornar"
	AAdd(aRotina, {STR0069 ,aPgtSld,0,9})	//"Pagto Saldo"
Else
	AAdd(aRotina, {STR0069 ,"TMSA250SLD",0,4})	//"Pagto Saldo"	
EndIf
AAdd(aCheque, {STR0070 ,"TMSA250Sub(1)",0,2})	//"Informa Cheque"
AAdd(aCheque, {STR0071 ,"TMSA250Sub(2)",0,7})	//"Imprime Cheque"
AAdd(aRotina, {STR0139 ,aCheque,0,7})  //"Cheque"

If lLibCTC .Or. (lTMSOPdg .And. cTipUso == "1") //--Operadora de Frota por enquanto, so TMS
	Aadd(aRotina,{STR0088,'TMSA250Leg',0,6})	//-- "Legenda"

	If lTMSOPdg .And. cTipUso == "1"
		Aadd(aGereCTC,{STR0089,'TMA250Rast',0,3,0,NIL}) //-- "Rastrear"
	EndIf	
	Aadd(aGereCTC,{STR0124,'TMSA250VBx'		,0,1,0,NIL})				//-- "Status Financeiro"
	If AliasInDic('DYH') 
		Aadd(aGereCTC,{STR0160,'A250BlqPg' ,0,1,0,NIL})//-- "Bloqueio o Pagamento do Contrato"
		Aadd(aGereCTC,{STR0161,'A250LibPg' ,0,1,0,NIL})//-- "Libera Pagto."
		Aadd(aGereCTC,{STR0162,'A250HisBlq',0,1,0,NIL})//-- ""Histórico Blq."
	EndIf		
	AAdd(aRotina, {STR0140, aGereCTC,0,8}) //"Gerir CTC"	
EndIf

If ltabDTY
	Aadd(aRotina,{STR0137 ,'TMSA250Obs(3)',0,11,0,.F.}) //--"Observacao"
EndIf

If FindFunction("TMSA256") 
	Aadd(aRotina,{STR0237,'TMSA256()',0,12,0,.F.}) //-- "Encerra Ciot"
EndIf



If lTM250MNU
	ExecBlock("TM250MNU",.F.,.F.)
EndIf

Return(aRotina)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250When³ Autor ³ Vitor Raspa          ³ Data ³ 27.Mar.07³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializador padrao de Campos		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA250    												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA250When( cCampo )
Local xRet     := ''

If "DES_NOMQTC" $ Upper( cCampo )
	If DES->DES_LOCQTC == '0' //-- Local de Quitacao no Posto Conveniado
		xRet := Posicione('SA2', 1, xFilial('SA2') + DES->(DES_FORQTC+DES_LOJQTC), 'A2_NOME')
	ElseIf DES->DES_LOCQTC == '1' //-- Local de Quitacao na Filial
		xRet := Posicione('SM0',1,cEmpAnt + DES->DES_FILQTC,'M0_NOMECOM')
	EndIf
EndIf

Return(xRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TMSA250_V  ³ Autor ³ Telso Carneiro       ³ Data ³ 17/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao utilizada para verificar a ultima versao do fonte   ³±±
±±³			 ³ TMSA250.PRW aplicado no rpo do cliente, assim verificando  ³±±
±±³			 ³ a necessidade de uma atualizacao neste fonte.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ TMSA144Sub 	                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA250_V()
Local nRet := 20070717 // 17 de julho de 2007
Return nRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSA250Obs³ Autor ³ Rodolfo K Rosseto     ³ Data ³17.02.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Observacao do Contrato                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ TMSA250                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TMSA250Obs(nOpc)

Local oDlgObs
Local nOpcao   := 0
Local cObsMsg  := ""

Default nOpc := 2

If !Empty(DTY->DTY_CODOBS)
	cObsMsg := MSMM(DTY->DTY_CODOBS,80)
EndIf

DEFINE MSDIALOG oDlgObs TITLE STR0137 FROM 15,20 TO 25,62 //--"Observacao"

@ 0.5,0.7  GET oGet VAR cObsMsg OF oDlgObs MEMO size 150,40

If nOpc == 2 //--Visualizacao
	oGet :lReadOnly:= .T.
EndIf

DEFINE SBUTTON FROM 52,100 TYPE 1 OF oDlgObs ENABLE ACTION (nOpcao := 1,oDlgObs:End())
DEFINE SBUTTON FROM 52,128 TYPE 2 OF oDlgObs ENABLE ACTION (nOpcao := 0,oDlgObs:End())

ACTIVATE MSDIALOG oDlgObs CENTERED

If nOpcao == 1 .And. nOpc != 2 //So grava se nao for visualizacao
	MSMM(,,,cObsMsg,1,,,"DTY","DTY_CODOBS")
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMA250IndD³ Autor ³ Patricia A. Salomao   ³ Data ³24.08.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica a existencia do indice 5 do arquivo SDG (Custos de ³±±
±±³          ³Transporte)                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Logico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMA250IndSDG()

Local cSixChave := ""
Local aArea     := GetArea()
Local aAreaSIX  := SIX->(GetArea())
Local lRet      :=.F.

dbSelectArea("SIX")
dbSeek("SDG")
Do While (INDICE == "SDG") .and. !Eof()
   cSixChave := AllTrim(CHAVE)
   If SIX->ORDEM == "5" .And. cSixChave == "DG_FILIAL+DG_FILORI+DG_VIAGEM+DG_CODVEI"
      lRet:=.T.
      Exit
   EndIf                                                           
   dbSkip()
EndDo
RestArea(aAreaSIX)
If !lRet
	Help("",1,"TMSA25014") //"Para utilizar esta opcao, favor criar o indice DG_FILIAL+DG_FILORI+DG_VIAGEM+DG_CODVEI, no arquivo SDG, como ordem 5 !!!"
EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TMSA250SubºAutor  ³Raphael Z.          º Data ³  13/02/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chamada para o SubRotinas de Cheque                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TMSA250Sub(cMnuSub)

Do Case
	Case cMnuSub == 1	//-- Informa Cheque
		aRotina := {	{ "", "", 0, 1 },;
		{ "", "", 0, 2 },;
		{ "", "", 0, 3 },;
		{ "", "", 0, 4 },;
		{ "", "", 0, 5 } }
		
		TMSA250GCH()
	Case cMnuSub == 2	//-- Imprime Cheque
		TMSA144ICH()
EndCase

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TM250ClISS³Autor  ³Raphael Zampieri       ³ Data ³13/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³ Efetua calculo do ISS que sera gravado na tabela DTY.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Uso: 1- TMS / 2- OMS com Frete Embarcador           ³±±
±±³          ³ExpC2 - Deduz Valor do Pedagio do Valor do Frete            ³±±
±±³          ³ExpN3 - Valor do Pedagio                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³NIL                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TM250ClISS(cTipUso, cDedPDG, nValPDG)
Local aArea      := GetArea()
Local lRndVlIss  := SuperGetMv("MV_RNDISS",.F.,.F.)
Local cForMinISS := SuperGetMv("MV_FMINISS",.F.,"1")
Local lVerMinIss := .T.
Local nPercIss   := 0
Local nBasImp    := 0
Local nRetPE     := 0

Default cTipUso  := "1"
Default cDedPDG  := "2"
Default nValPDG  := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Natureza pede calculo do ISS (FORNECEDOR NAO RECOLHE) ³
//³ e se nao ‚ titulo Provisorio ou Adiantamento ou Abatimento        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If SA2->A2_RECISS == "S" .OR. ;
	M->E2_TIPO $ MVABATIM+"/"+MVPROVIS+"/"+MVTAXA+"/"+MVINSS+"/"+MVISS+"/"+MVTXA +"/"+"SES"+"/"+MV_CPNEG .or. ;
	(M->E2_TIPO $ MVPAGANT .And. SuperGetMv("MV_IMPADT", .F., "S") <> "S")
	
	If lRndVlIss
		M->E2_VALOR +=   Round(M->E2_ISS,2)
	Else
		M->E2_VALOR += NoRound(M->E2_ISS,2)
	Endif
	M->E2_ISS := 0
	
Else
	If SED->ED_CALCISS == "S" .And. SA2->A2_RECISS <> "S"
		nPercIss := SuperGetMv("MV_ALIQISS",.F., 5)
		//-- Ponto de entrada para informar aliquota de ISS
		If ExistBlock("F050PISS")
			nRetPE := ExecBlock("F050PISS",.F.,.F.)
			If ValType(nRetPE) == "N"
				nPercIss := nRetPE
			EndIf
		EndIf
		
		If cDedPDG == '1' //-- Deduz valor do pedagio no calculo dos impostos
			nBasImp := M->E2_VALOR - nValPDG //-- Base utilizada para calculo dos impostos
		Else
			nBasImp := M->E2_VALOR
		EndIf
		
		If lRndVlIss
			M->E2_ISS :=   Round(((nBasImp) * nPercIss / 100),2)
		Else
			M->E2_ISS := NoRound(((nBasImp) * nPercIss / 100),2)
		EndIf
		
		//-- Ajusta o ISS qdo a chamada for efetuada atraves do contrato de carreteiro.
		If Left(FunName(),7) == 'TMSA250'
			If Type("cNumCTC") <> "U"
				TMA250ISS()
			EndIf
			//-- Verifica se a rota e municipal, se nao for nao gera titulo de ISS, zerando o campo
			If cTipUso == "1" .And. Type("cFilVge") <> "U" .And. Type("cNumVge") <> "U"
				DTQ->(DbSetOrder(2))
				If DTQ->(MsSeek(xFilial("DTQ")+cFilVge+cNumVge))
					DA8->(DbSetOrder(1))
					If DA8->(MsSeek(xFilial("DA8")+DTQ->DTQ_ROTA)) .And. DA8->(FieldPos("DA8_ROTMUN")) > 0
						If DA8->DA8_ROTMUN == StrZero(2,Len(DA8->DA8_ROTMUN)) //Rota Municipal = Nao
							M->E2_ISS := 0
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

If !Empty( SE2->(FieldPos("E2_FRETISS"))) .And. M->E2_FRETISS == "2" // Nao verificar minimo do ISS
	lVerMinIss := .F.
Endif

If lVerMinIss .And. (;
	(cForMinISS == "1" .And. M->E2_ISS <= SuperGetMv("MV_VRETISS", .F., 0)) .Or. ;
	(cForMinISS == "2" .And. nBasImp   <= SuperGetMv("MV_VBASISS", .F., 0)) )
	M->E2_ISS := 0
EndIf

RestArea(aArea)
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³TM250ClINS³Autor  ³Raphael Zampieri       ³ Data ³13/11/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Desc.     ³ Efetua calculo do INSS que sera gravado na tabela DTY.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function TM250ClINS()
Local aArea     := GetArea()
Local nValInss  := 0
Local nCalcInss := 0
Local nValSEST  := 0
Local nValCIDE  := 0
Local nINSSTot  := 0
Local nRetPE    := 0

//-- Verifica se os campos utilizados para o imposto CIDE.
Local lCIDE     :=	SE2->(FieldPos('E2_CIDE'))    > 0 .And. SE2->(FieldPos('E2_PARCCID')) > 0 .And.;
SED->(FieldPos('ED_CALCCID')) > 0 .And. SED->(FieldPos('ED_BASECID')) > 0 .And.;
SED->(FieldPos('ED_PERCCID')) > 0 .And. SA2->(FieldPos('A2_RECCIDE')) > 0
//-- Verifica se os campos da cumulatividade de INSS existem na base
Local lTCpsINSS :=	SE2->(FieldPos("E2_VRETINS")) > 0 .And. SE2->(FieldPos("E2_PRETINS")) > 0 .And.;
SFQ->(FieldPos("FQ_TPIMP"))   > 0

If M->E2_TIPO $ MVPAGANT+"/"+MVPROVIS+"/"+MVTAXA+"/"+MVINSS+"/"+MVTAXA+"/"+MV_CPNEG+"/"+MVABATIM+"/"+"SES"
	If SED->(FieldPos("ED_DEDINSS")) > 0
		If SED->ED_DEDINSS $ "1 "
			M->E2_VALOR += NoRound(M->E2_INSS,2)
		EndIf
	Else
		M->E2_VALOR += NoRound(M->E2_INSS,2)
	EndIf
	M->E2_INSS  := 0
	M->E2_VALOR += Round(M->E2_SEST,2)
	M->E2_SEST  := 0
Else
	If SED->ED_CALCINS == "S" .And. SA2->A2_RECINSS == "S"
		If !Empty(SED->ED_BASEINS)
			nValInss := NoRound((M->E2_VALOR * (SED->ED_BASEINS/100)),2)
		Else
			nValInss := M->E2_VALOR
		EndIf
		
		//-- Para pessoa fisica verifico o limite de deducao no mes
		If SA2->A2_TIPO == "F"
			nValInss := FCalcInsPF(nValInss, @nCalcInss,@nINSSTot)
		Else
			nValInss := FCalcInsPJ(nValInss, @nCalcInss,@nINSSTot)
		Endif
		M->E2_INSS := Max(nINSSTot,nValInss)
		
		//-- Se os campos da cumulatividade de INSS tiverem sido criados
		If lTCpsINSS
			M->E2_VRETINS := nCalcInss
			M->E2_PRETINS := "1"
		EndIf
		
		//-- Valor do titulo nao pode ser menor que o valor do INSS
		If M->E2_VALOR < M->E2_INSS
			M->E2_INSS := M->E2_VALOR - 0.01
		EndIf
		
		//-- Ponto de entrada para calculo de INSS com base reduzida.
		If ExistBlock("F050INBR")
			nRetPE := ExecBlock("F050INBR",.f.,.f.,M->E2_VALOR)
			If ValType(nRetPE) == "N"
				M->E2_INSS := nRetPE
			EndIf
			
		EndIf
	EndIf
	
	If Left(FunName(),7) <> 'TMSA250'
		//-- Tratamento de Dispensa de Ret. de Inss. caso nao seja Pessoa Fisica
		If (M->E2_INSS < SuperGetMV("MV_VLRETIN",.F.,0)) .And. SA2->A2_TIPO <> "F"
			M->E2_INSS := 0
		EndIf
	EndIf
	
	//SEST
	If SED->ED_CALCSES == 'S' .And. SA2->A2_RECSEST == "1"
		If !Empty(SED->ED_BASESES)
			nValSEST := Round((M->E2_VALOR * (SED->ED_BASESES/100)),2)
		Else
			nValSEST := M->E2_VALOR
		EndIf
		M->E2_SEST := Round((nValSEST * (SED->ED_PERCSES/100)),2)
		nValSEST := M->E2_SEST
	EndIf
	
	//CIDE
	If lCIDE
		If SED->ED_CALCCID == 'S' .And. SA2->A2_RECCIDE == "1"
			If !Empty(SED->ED_BASECID)
				nValCIDE := Round((M->E2_VALOR * (SED->ED_BASECID/100)),2)
			Else
				nValCIDE := M->E2_VALOR
			EndIf
			M->E2_CIDE := Round((nValCIDE * (SED->ED_PERCCID/100)),2)
			nValCIDE := M->E2_CIDE
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TM250ClDiaºKatia                       º Data ³ 18/02/2011  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamento para Calcular a quantidade de diárias.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function TM250ClDia(cCodForn,cLojForn,cCodVei)

Local aArea      := GetArea()
Local dDatFec    := StoD('')
Local dDatEnc    := StoD('')
Local cAliasDTQ  := GetNextAlias()
Local aDiaHist   := {}
Local lTmsDiaV   := SuperGetMV( 'MV_TMSDIAV',, .F. ) //Calcula a quantidade do compoenente Diaria (54 e 60) por Fornecedor e Veículo

Default cCodForn := ""
Default cLojForn := ""
Default cCodVei  := ""


cQuery := "SELECT DTQ.DTQ_FILIAL, DTQ.DTQ_FILORI, DTQ.DTQ_STATUS, DTQ.DTQ_DATENC, DTQ.R_E_C_N_O_ DTQRec, DTQ.DTQ_DATFEC FROM "
cQuery += RetSqlName("DTQ") + " DTQ, "
If lTmsDiaV
	cQuery += RetSqlName("DTR") + " DTR, "
EndIf
cQuery += RetSqlName("DTY") + " DTY "
cQuery += " WHERE DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "' "
cQuery += " AND DTQ.DTQ_FILORI = '" + cFilAnt + "' "
cQuery += " AND DTQ.DTQ_STATUS = '" + StrZero(3, Len(DTQ->DTQ_STATUS)) + "' "
cQuery += " AND DTQ.DTQ_DATENC BETWEEN '"+DTOS(mv_par02)+"' AND '"+DTOS(mv_par03)+"' "
If(StrZero( MV_PAR01, Len( DUD->DUD_TIPTRA ) )!="4")
	cQuery += " AND DTQ.DTQ_SERTMS = '" + StrZero( MV_PAR01, Len( DUD->DUD_TIPTRA ) ) + "' "
EndIf
cQuery += " AND DTQ.D_E_L_E_T_ = '  '"
If lTmsDiaV
	//-- Complemento Viagem
	cQuery += " AND DTR.DTR_FILIAL = '" + xFilial("DTR") + "' "
	cQuery += " AND DTR.DTR_FILORI = DTQ.DTQ_FILORI "
	cQuery += " AND DTR.DTR_VIAGEM = DTQ.DTQ_VIAGEM "
	cQuery += " AND DTR.DTR_CODVEI = '" + cCodVei + "' "
	cQuery += " AND DTR.D_E_L_E_T_ = ' ' "
EndIf
//-- Contrato Carreteiro
cQuery += " AND DTY.DTY_FILIAL = '" + xFilial("DTY") + "' "
cQuery += " AND DTY.DTY_FILORI = DTQ.DTQ_FILORI "
cQuery += " AND DTY.DTY_VIAGEM = DTQ.DTQ_VIAGEM "
cQuery += "	AND DTY_CODFOR = '" + cCodForn + "' "
cQuery += "	AND DTY_LOJFOR = '" + cLojForn + "' "
cQuery += "	AND DTY_TIPCTC <> '5' "
cQuery += "	AND DTY_QTDDIA <> 0 "
cQuery += " AND DTY.D_E_L_E_T_ = ' ' "
cQuery += " ORDER BY DTQ.DTQ_FILIAL, DTQ.DTQ_FILORI, DTQ.DTQ_STATUS, DTQ.DTQ_DATENC"
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasDTQ, .F., .T.)
While (cAliasDTQ)->(!Eof())

	dDatFec    := StoD((cAliasDTQ)->DTQ_DATFEC)
	dDatEnc    := StoD((cAliasDTQ)->DTQ_DATENC)

	Do While dDatFec <= dDatEnc
		//-- Se for Sabado ou Domingo
		If Dow(dDatFec) == 7 .Or. Dow(dDatFec) == 1
			If Ascan( aDiaHist, { |x| x[1]+x[2]+x[3] == Dtos(dDatFec) + Iif(lTmsDiaV,cCodVei,"") + "F" } ) == 0    //F= Fim de Semana
				AAdd( aDiaHist,   {Dtos(dDatFec), Iif(lTmsDiaV,cCodVei,""), "F" } )
			EndIf
		Else
			If Ascan( aDiaHist, { |x| x[1]+x[2]+x[3] == Dtos(dDatFec) + Iif(lTmsDiaV,cCodVei,"") + "S" } ) == 0    //S= Semana
				AAdd( aDiaHist, {Dtos(dDatFec), Iif(lTmsDiaV,cCodVei,""), "S" } )
			EndIf
		EndIf
		dDatFec += 1
	EndDo
	dbSkip()
EndDo

(cAliasDTQ)->(DbCloseArea())

RestArea(aArea)

Return aDiaHist 

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A250TitPdg³ Autor ³Guilherme R. Gaiofatto ³ Data ³10.11.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Titulo de Pedágio baixado (Exclusivo Repom Vs 2)      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A250TitPdg(ExpA1,ExpC1,ExpC2,ExpC3,ExpN1)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada                                   ³±±
±±³          ³ExpC1 - Filial de Origem da Viagem                          ³±±
±±³          ³ExpC2 - No. da Viagem                                       ³±±
±±³          ³ExpC3 - Codigo do Veiculo                                   ³±±
±±³          ³ExpC6 - Proprietario do Veiculo                             ³±±
±±³          ³ExpC7 - Loja do Proprietario                                ³±±   
±±³          ³ExpN2 - Valor de pedagio informado no DTR                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A250TitPdg(cFilOri, cViagem, cCodVei, cCodForn, cLojForn, nValPDG, cContrat,nInssRet, cCodOpe, nOpcX,lTabDFI ,cTipUso,cDocSDG,nItem  )

Local aArea      := GetArea() 
Local aAreaDTR   := DTR->(GetArea())
Local aAreaDTA   := DTA->(GetArea())
Local aAreaDT6   := DT6->(GetArea())
Local aAreaDUO   := DUO->(GetArea())
Local aAreaSA2   := SA2->(GetArea())
Local aAreaSE2   := SE2->(GetArea())
Local cParcela   := StrZero(1, Len(SE2->E2_PARCELA))
Local cParc      := StrZero(1, Len(SE2->E2_PARCELA))
Local cTipoDoc   := Padr( "", Len( SE5->E5_TIPODOC ) )
Local cNatPdg    := SuperGetMV( 'MV_NATPDG',, '0' )  
Local cNatDeb    := Padr( GetMV("MV_NATDEB"), Len( SE2->E2_NATUREZ ) ) // Natureza Utilizada nos Titulos Gerados
Local cCodDesPDG := Padr( GetMV("MV_DESPDG"), Len( DT7->DT7_CODDES ) ) // Codigo de Despesa de Pedagio    
Local cPrefixo   := TMA250GerPrf(cFilAnt)
Local aDocViag   := {}		//-- Documentos por viagem
Local aCliDev    := {}      //-- Cliente devedor
Local aVeic	     := {}		//-- array aVeiculos
Local aDadosBco  := {}                     
Local aBaixaPdg	 := {}
Local nCont      := 0  
Local nSeek      := 0    
Local lCalcPdg   := .T.  
Local lRet 		 := .T.   
Local cCodRet    := Alltrim(&(GetMv("MV_TMSCRET",,''))) //-- Codigo de Retencao da DIRF
Local lMsBlQl	 := .F.
Local cDirf		 := ''


If !Empty(cCodOpe)
	lMsBlQl  := .T.
EndIf	

Private lMSErroAuto 	:= .F. // inicializa como falso, se voltar verdadeiro e' que deu erro
Private l050MSErroAuto  := .F.

Default nValPDG    :=  0 //-- valor pedagio DTR
Default nINSSRet:=  0 //-- valor do INSS Retido                                               
Default cCodOpe := "" //-- Codigo da Operadora de Frete                                                             
Default nOpcX	 :=  3

If cCodOpe == '01' //--Repom
	lRet:= TMSA250PGR(cFilAnt,cViagem,DTY->DTY_CODVEI,DTY->DTY_CODOPE)
EndIf
If lRet

	SE2->(dbSetOrder(1)) //-- E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
	Do While SE2->(dbSeek(xFilial('SE2')+cPrefixo+PadR(cContrat,Len(E2_NUM))+cParcela+PadR("PDG",Len(E2_TIPO))+cCodForn+cLojForn ))
		cParcela:=Soma1(cParcela)
	EndDo
	RestArea(aAreaSE2)

	DUD->(DbSetOrder(4)) //-- Posiciona no Movimento de Viagem para obter codigo dos Documentos da viagem
	If DUD->(DbSeek(cSeek:=xFilial("DUD")+cFilOri+'3'+cViagem))
		Do While DUD->(!EoF()) .And.	DUD->(DUD_FILIAL+DUD_FILORI+DUD_STATUS+DUD_VIAGEM) == cSeek
			Aadd(aDocViag,{DUD->DUD_FILDOC,DUD->DUD_DOC,DUD->DUD_SERIE})
			DUD->(dbSkip())
		EndDo
	EndIf
	
	DT6->(DbSetOrder(1)) //-- Posiciona no Doc. de Viagem para obter os Devedores
	If !Empty(aDocViag)
		For nCont := 1 to Len(aDocViag)
			If DT6->(DbSeek(xFilial("DT6")+aDocViag[nCont][1]+aDocViag[nCont][2]+aDocViag[nCont][3]))
				Aadd(aCliDev,{DT6->DT6_CLIDEV,DT6->DT6_LOJDEV})
			EndIf
		next
	EndIf
	
	DUO->(DbSetOrder(1)) //-- Posiciona no Perfil do Cliente
	If !Empty(aCliDev)
		For nCont := 1 to Len(aCliDev)
			If DUO->(DbSeek(xFilial("DUO")+aCliDev[nCont][1]+aCliDev[nCont][2]))
				If DUO->DUO_PGPEDG = '1' //-- Se algum cliente pagar pedagio
					lCalcPdg := .F.      //-- ele nao sera pago pela Repom
				EndIf
			EndIf
		Next
	EndIf
	
	//-- Recebe informacoes do banco do fornecedor
	DEG->(dbSetOrder(1))
	If DEG->(MsSeek(xFilial("DEG")+cCodOpe))
		If !Empty(DEG->DEG_BANCO) .And. !Empty(DEG->DEG_AGENCI) .And. !Empty(DEG->DEG_NUMCON)
			AAdd(aDadosBco, DEG->DEG_BANCO)     
			AAdd(aDadosBco, DEG->DEG_AGENCI)
			AAdd(aDadosBco, DEG->DEG_NUMCON ) 
			AAdd(aDadosBco, '')  // cheque
		EndIf
	EndIf
	 
	If nOpcx == 3 //Por Viagem
		lExibeLanc := Iif(mv_par03 == 2,.F.,.T.)
		lOnline    := Iif(mv_par06 == 2,.F.,.T.)
	ElseIf nOpcx == 4 //Por Periodo
		lExibeLanc := Iif(mv_par09 == 2,.F.,.T.)
		lOnline    := Iif(mv_par13 == 2,.F.,.T.)
	Endif
	
	//--Tratamento para determinar se o titulo deve
	//--compor a DIRF
	SED->(DbSetOrder(1)) //--ED_FILIAL+ED_CODIGO
	If SED->(DbSeek(xFilial("SED")+cNatuPDG))
		If (SED->(FieldPos("ED_IRRFCAR")) > 0 .And. SED->ED_IRRFCAR == "S") .Or. SED->ED_CALCIRF == "S"
			cDirf := '1' //--SIM
		EndIf
	EndIf
	
	If lCalcPdg
		
		aCodFav := T250BscFav(cCodVei,cCodForn,cLojForn)	// retorna o codigo do Favorecido 
		If !Empty(aCodFav)
			cCodForn := aCodFav[1][1]
			cLojForn := aCodFav[1][2]
		EndIf	
		

		//-- Grava SDG  -- 

          
	   If lTabDFI .And. cTipUso == "2" //--OMS com Frete Embarcador
		   TMA250GrvSDG(cAlias,,, cCodDesPDG, nValPedag, nItem, cCodVei, cDocSDG, cTipUso, DFI->DFI_IDENT )
  	   ElseIf cTipUso == "1" //--TMS
			TMA250GrvSDG("DTY",cFilOri, cViagem, cCodDesPDG, nValPDG,nItem,cCodVei,cDocSDG,,,,,,,.T.,,IIf(!Empty(aDadosBco),aDadosBco[1],),;
  	                     IIf(!Empty(aDadosBco),aDadosBco[2],),IIf(!Empty(aDadosBco),aDadosBco[3],))   // tms    
  	   Endif
					
		
		//-- Gera SE2
		lRet := A050ManSe2(3, cContrat, cPrefixo, 'PDG', cParcela, nValPDG,0, cCodForn,;
	   						cLojForn, cNatPdg, 1,,'SIGATMS',dDatabase, 'Pedagio',;
							dDatabase, , cFilOri, aDadosBco,lExibeLanc,lOnLine,,nInssRet,cDirf,cCodret,,,lMsBLQL,cCodOpe)
	
		If !lRet
			DisarmTransaction()
			Mostraerro()
		ElseIf  !Empty(aDadosBco)
			DbSelectArea("SE2")
			AADD(aBaixaPdg , {"E2_FILIAL"  , If(!Empty(FwFilial("SE2")),cFilOri,xFilial("SE2"))  ,Nil})
			AADD(aBaixaPdg , {"E2_PREFIXO" , cPrefixo           	,Nil})
			AADD(aBaixaPdg , {"E2_NUM"     , cContrat			 		,Nil})
			AADD(aBaixaPdg , {"E2_PARCELA" , cParcela           	,Nil})
			AADD(aBaixaPdg , {"E2_TIPO"    , "PDG"		           	,Nil})
			AADD(aBaixaPdg , {"E2_FORNECE" , cCodForn           	,Nil})
			AADD(aBaixaPdg , {"E2_LOJA"    , cLojForn           	,Nil})
			AADD(aBaixaPdg , {"AUTBANCO"   , aDadosBco[1]         ,Nil})
			AADD(aBaixaPdg , {"AUTAGENCIA" , aDadosBco[2]         ,Nil})
 			AADD(aBaixaPdg , {"AUTCONTA"	 , aDadosBco[3]          ,Nil})
			AADD(aBaixaPdg , {"AUTCHEQUE"  , aDadosBco[4]         ,Nil})
			AADD(aBaixaPdg , {"AUTMOTBX"   , "DEBITO"           	,Nil})
			AADD(aBaixaPdg , {"AUTDTBAIXA" , dDataBase            ,Nil})
			AADD(aBaixaPdg , {"AUTHIST"	   , 'Pedagio' 			,Nil})
			AADD(aBaixaPdg , {"AUTDESCONT" , 0                   	,Nil})
			AADD(aBaixaPdg , {"AUTMULTA"   , 0                   	,Nil})
			AADD(aBaixaPdg , {"AUTJUROS"   , 0                   	,Nil})
			AADD(aBaixaPdg , {"AUTVLRPG"   , nValPDG      	     	,Nil})
			AADD(aBaixaPdg , {"AUTVLRME"   , 0                   	,Nil})
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Executa a Baixa do Titulo                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MSExecAuto({|x, y| FINA080(x, y)}, aBaixaPdg, 3)
			If lMsErroAuto
				MostraErro()
				lRet := .F.
			EndIf
		EndIf
	EndIf
	
	//-- Apresenta as Mensagens de Erro ocorridas durante o processamento da Rotina Automatica
	If !lRet
		MostraErro()
	EndIf
EndIf	

RestArea( aArea )
RestArea( aAreaDTR )
RestArea( aAreaDTA )
RestArea( aAreaDT6 )
RestArea( aAreaDUO )
RestArea( aAreaSA2 )

Return lCalcPdg


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A250PerFre³ Autor ³Guilherme R. Gaiofatto ³ Data ³10.11.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Adiantamento de frete (Exclusivo Repom Vs 2)   		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A240PerFre(ExpA1,ExpC1,ExpC2,ExpC3,ExpN1)  		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada                                   ³±±
±±³          ³ExpC1 - Filial de Origem da Viagem                          ³±±
±±³          ³ExpC2 - No. da Viagem                                       ³±±
±±³          ³ExpC3 - Codigo do Veiculo                                   ³±±
±±³          ³ExpC6 - Proprietario do Veiculo                             ³±±
±±³          ³ExpC7 - Loja do Proprietario                                ³±±   
±±³          ³ExpN2 - Valor de pedagio informado no DTR                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A250PerFre(cFilOri, cViagem, cCodVei,cCodForn, cLojForn, nValFre, nValAdi, cContrat)

Local aArea      := GetArea()
Local aAreaDTR   := DTR->(GetArea())
Local aAreaDEG   := DUO->(GetArea())
Local aAreaSA2   := SA2->(GetArea())
Local cNatCTC    := SuperGetMV( 'MV_NATCTC',, '0' )
Local cTipoDoc   := Padr( "", Len( SE5->E5_TIPODOC ) )
Local cNatDeb    := Padr( GetMV("MV_NATDEB"), Len( SE2->E2_NATUREZ ) ) // Natureza Utilizada nos Titulos Gerados
Local cCodDesADF := Padr( GetMV("MV_DESADF"), Len( DT7->DT7_CODDES ) ) // Codigo de Despesa de Pedagio  
Local cPrefixo   := TMA250GerPrf(cFilAnt)
Local cParcela   := StrZero(1, Len(SE2->E2_PARCELA))
Local lRet       := .T.
Local cSeek		 := ""  
Local cCodOper   := ""	
Local aBaixaAdi	 := {} 
Local aDadosBco  := {}

Private lMSErroAuto 	:= .F. // inicializa como falso, se voltar verdadeiro ocorreu erro
Private l050MSErroAuto  := .F.

SE5->(dbSetOrder(2))
If SE5->(MsSeek(cSeek:=xFilial('SE5')+cTipoDoc+cPrefixo+cViagem))
	Do While !SE5->(Eof()) .And. SE5->(E5_FILIAL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO) == cSeek
		cParcela :=Soma1(SE5->E5_PARCELA)  //-- Busca a Proxima parcela
		SE5->(dbSkip())
	EndDo
EndIf

DTR->(DbSetOrder(3)) //-- Posiciona no Descricao de veiculos para obter codigo da operadora
If DTR->(DbSeek(xFilial("DTR")+cFilOri+cViagem+cCodVei))
	cCodOper := DTR->DTR_CODOPE
EndIF

DEG->(dbSetOrder(1))
If DEG->(MsSeek(xFilial("DEG")+cCodOper))   //-- Obter dados do banco da operadora
	If !Empty(DEG->DEG_BANCO) .And. !Empty(DEG->DEG_AGENCI) .And. !Empty(DEG->DEG_NUMCON)
		AAdd(aDadosBco, DEG->DEG_BANCO)     
		AAdd(aDadosBco, DEG->DEG_AGENCI)
		AAdd(aDadosBco, DEG->DEG_NUMCON ) 
		AAdd(aDadosBco, '')  // cheque -- Erro se essa posicao na for passada no vetor
	EndIf
EndIf 

If !Empty(aDadosBco[1]) .And. !Empty(aDadosBco[2]) .And. !Empty(aDadosBco[3]) //-- Verifica consistencia do array
	//-- Grava SDG
	TMA250GrvSDG("DTY",cFilOri, cViagem, cCodDesADF, nValAdi,, cCodVei,,,,,,,,, aDadosBco[1], aDadosBco[2], aDadosBco[3]  ) 
	
	//-- Verifica se ha favorecido

	aCodFav := T250BscFav(cCodVei,cCodForn,cLojForn)	// retorna o codigo do Favorecido 
	If !Empty(aCodFav)
		cCodForn := aCodFav[1][1]
		cLojForn := aCodFav[1][2]
	EndIf	
	
	//-- Gera SE2
	lRet := A050ManSe2(3, cContrat, cPrefixo, 'NCF', cParcela, nValAdi,0, cCodForn,; 
						cLojForn, cNatDeb, 1,,'SIGATMS',dDatabase, '',; 
						dDatabase, , cFilOri, aDadosBco)
	
	If !lRet
		DisarmTransaction()
		Mostraerro()
	Else  
		DbSelectArea("SE2")
		AADD(aBaixaAdi , {"E2_FILIAL"  , If(!Empty(FwFilial("SE2")),cFilOri,xFilial("SE2"))              	,Nil})
		AADD(aBaixaAdi , {"E2_PREFIXO" , cPrefixo           	,Nil})
		AADD(aBaixaAdi , {"E2_NUM"     , cContrat			 	,Nil})
		AADD(aBaixaAdi , {"E2_PARCELA" , cParcela           	,Nil})
		AADD(aBaixaAdi , {"E2_TIPO"    , "NCF"		          	,Nil})
		AADD(aBaixaAdi , {"E2_FORNECE" , cCodForn           	,Nil})
		AADD(aBaixaAdi , {"E2_LOJA"    , cLojForn           	,Nil})
		AADD(aBaixaAdi , {"AUTBANCO"   , aDadosBco[1]			,Nil})
		AADD(aBaixaAdi , {"AUTAGENCIA" , aDadosBco[2]			,Nil})
		AADD(aBaixaAdi , {"AUTCONTA"   , aDadosBco[3]			,Nil})
		AADD(aBaixaAdi , {"AUTCHEQUE"  , aDadosBco[4]        ,Nil})
		AADD(aBaixaAdi , {"AUTMOTBX"   , "DEBITO"           	,Nil})
		AADD(aBaixaAdi , {"AUTDTBAIXA" , dDataBase           ,Nil})
		AADD(aBaixaAdi , {"AUTHIST"	   , ''   					,Nil})
		AADD(aBaixaAdi , {"AUTDESCONT" , 0                   ,Nil})
		AADD(aBaixaAdi , {"AUTMULTA"   , 0                   ,Nil})
		AADD(aBaixaAdi , {"AUTJUROS"   , 0                   ,Nil})
		AADD(aBaixaAdi , {"AUTVLRPG"   , nValAdi    	       ,Nil})
		AADD(aBaixaAdi , {"AUTVLRME"   , 0                   ,Nil})
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa a Baixa do Titulo                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		MSExecAuto({|x, y| FINA080(x, y)}, aBaixaAdi, 3)
		If lMsErroAuto
			MostraErro() 
			DisarmTransaction()
			lRet := .F.
		EndIf
	EndIF  

EndIf

Pergunte("TMA250",.F.)
//-- Apresenta as Mensagens de Erro ocorridas durante o processamento da Rotina Automatica
If !lRet
	MostraErro()
EndIf

RestArea( aArea )
RestArea( aAreaDTR )
RestArea( aAreaDEG )    
RestArea( aAreaSA2 )

Return                     

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A250DelSDG³ Autor ³Guilherme R. Gaiofatto ³ Data ³19.12.2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Deleta SDG Gerada por DTY (Exclusivo Repom 2 - Adiantamento)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A250DELSDG(ExpA1,ExpC1,ExpC2,ExpC3,ExpN1)  		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 - Filial de Origem da Viagem                          ³±±
±±³          ³ExpC2 - Codigo da Viagem       			                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function A250DelSDG(cFilori, cViagem, cCodVei, cPrefixo, cCodFor, cLojFor, cCodFav, cLojFav)
       
Local aArea := GetArea()  
Local aAreaSDG := SDG->(GetArea())         
Local cSeek := ''
Local lRet := .T.     

SDG->(DbSetOrder(5))
If SDG->( DbSeek(cSeek := xFilial('SDG')+cFilori+cViagem+cCodVei) )  
	Do While SDG->(DG_FILIAL+DG_FILORI+DG_VIAGEM+DG_CODVEI) == cSeek  
		If SDG->DG_ORIGEM == 'DTY' .And. SDG->DG_BANCO != ''
			lRet := TMA250DelTit(cPrefixo, cContrat,,cCodFor, cLojFor, cCodFav, cLojFav, '', 1) 
		Else
			lRet := .F.
		EndIf
		If lRet
			RecLock('SDG',.F.)
			SDG->(dbDelete())
			MsUnLock()
		EndIf 
		SDG->(dbSkip())
	Enddo
EndIf
RestArea(aArea)
RestArea(aAreaSDG)
Return     

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A250BlqPg³ Autor ³Leandro Paulino        ³ Data ³04.10.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Bloqueia o pagamento do contrato de carreteiro              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A250DELSDG( )											 		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³												                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function A250BlqPg()

Local cAlias 	:= "DYH"   
Local nOpc	 	:= 1                                  
Local aCpos  	:= {}       
Local cCposLib	:= 'DYH_DATLIB,DYH_HORLIB,DYH_HORLIB,DYH_USRLIB,DYH_NOMLIB,DYH_MOTLIB'
Local aRetBox  := {}
Local cStatus  := ''
Local lRet		:= .T.

SX3->(DbSetOrder(1))
SX3->(MsSeek("DYH"))
While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "DYH"
	If (!SX3->X3_CAMPO $ cCposLib)
		Aadd(aCpos,SX3->X3_CAMPO)
	EndIf	                        
	SX3->(dbSkip())
EndDo
	
If AliasIndic("DYH")
	If !DTY->DTY_STATUS $ ('1|2')
		aRetBox := RetSx3Box( Posicione('SX3', 2, 'DTY_STATUS', 'X3CBox()' ),,, Len(DTY->DTY_STATUS))
		cStatus := AllTrim( aRetBox[ Ascan( aRetBox, { |x| x[ 2 ] == DTY->DTY_STATUS} ), 3 ])
		MsgAlert(STR0170+Chr(13)+Chr(10)+STR0171 + cStatus) //--"Bloqueio de pagamento inválido para este contrato."//--"Status do Contrato: "
		lRet := .F.
	Else
		AxInclui( cAlias, 0, nOpc,aCpos,"a250PreCpo()",,"a250BlqOk()")
	EndIf
EndIf	

Return lRet


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A250LibPg³ Autor ³Leandro Paulino        ³ Data ³04.10.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Libera   o pagamento do contrato de carreteiro              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A250LibPg( )											 		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³												                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function A250LibPg()

Local cAlias 	:= "DYH"   
Local nOpc	 	:= 1                                  
Local aCposAlt	:= {}       
Local aRetBox  := {}
Local cStatus  := ''  
Local cCposLib := ''
Local lRet		:= .T.
Local aCpos	   := {} 
Local nRecDYH  := 0
Local cSeekDYH := ""

DYH->(dbSetOrder(1))

If DTY->DTY_STATUS <> '9'                                                       
	aRetBox := RetSx3Box( Posicione('SX3', 2, 'DTY_STATUS', 'X3CBox()' ),,, Len(DTY->DTY_STATUS))
	cStatus := AllTrim( aRetBox[ Ascan( aRetBox, { |x| x[ 2 ] == DTY->DTY_STATUS} ), 3 ])
	MsgAlert(STR0163 +Chr(13)+Chr(10)+STR0164+ cStatus) //--"Liberacao de pagamento inválida para este contrato."... "Status do Contrato: " 
	lRet := .F.
Else
	DYH->(dbSeek(cSeekDYH := xFilial("DYH")+DTY->(DTY_FILORI+DTY_NUMCTC)))
	While DYH->(!Eof()) .And. DYH->(DYH_FILIAL+DYH_FILORI+DYH_NUMCTC) == cSeekDYH
		nRecDYH := DYH->(Recno())
		DYH->(dbSkip())
	EndDo		
	DYH->(dbGoTo(nRecDYH))
	AxAltera( cAlias, nRecDYH, nOpc,,{"DYH_MOTLIB"},,,"a250BlqOk()",,"a250PreCpo()")
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A250HisBlq³ Autor ³Leandro Paulino       ³ Data ³04.10.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Bloqueia o pagamento do contrato de carreteiro              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A250HisBlq( )											 		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³												                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A250HisBlq()

Local cSeekDYH   := ""
Local aItens     := {}
Local aTitulo    := {}
Local aNewButton := {}

Aadd(aTitulo,RetTitle('DYH_SEQBLQ'))
Aadd(aTitulo,RetTitle('DYH_DATBLQ'))
Aadd(aTitulo,RetTitle('DYH_HORBLQ'))
Aadd(aTitulo,RetTitle('DYH_DATLIB'))
Aadd(aTitulo,RetTitle('DYH_HORLIB'))

DYH->(dbSetOrder(1))
If DYH->(dbSeek(cSeekDYH := xFilial('DYH')+DTY->(DTY_FILORI+DTY_NUMCTC)))
	While DYH->(!Eof()) .And. DYH->(DYH_FILIAL+DYH_FILORI+DYH_NUMCTC) == cSeekDYH
		Aadd(aItens, { DYH->DYH_SEQBLQ, DYH->DYH_DATBLQ, Transform(DYH->DYH_HORBLQ,PesqPict('DYH','DYH_HORBLQ')), DYH->DYH_DATLIB, Transform(DYH->DYH_HORLIB,PesqPict('DYH','DYH_HORLIB'	)), DYH->(Recno()) } )
		DYH->(dbSkip())
	EndDo		
	AAdd(aNewButton, {15,{|nAt| A250VisBlq(aItens[nAt,Len(aTitulo)+1]) } } )
	TmsF3Array( aTitulo, aItens, STR0165,, aNewButton ) //--'Histórico de Bloqueios de Pagamento'
Else
	MsgAlert(STR0166) //--'Não existem bloqueios de pagamento para este contrato!'
EndIf

Return NIL	

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A250VisPg³ Autor ³Leandro Paulino        ³ Data ³04.10.2012 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Bloqueia o pagamento do contrato de carreteiro              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A250VisBlq( )											 		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³												                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A250VisBlq(nRecDYH)

Default nRecDYH := 0

If nRecDYH > 0
	DYH->(dbGoTo(nRecDYH))
	AxVisual('DYH',DYH->(Recno()),2)
EndIf

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³a250PreCpo³ Autor ³Leandro Paulino        ³ Data ³04.10.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preenche campos com os dados do contrato de carreteiro      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a250PreCpo( )											 		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³												                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function A250PreCpo()

Local cSeqBlq  := StrZero(0,Len(DYH->DYH_SEQBLQ))
Local cSeekDYH := ""

If Empty(M->DYH_NUMCTC) //--Bloqueio
	DYH->(dbSetOrder(1))
	DYH->(dbSeek(cSeekDYH := xFilial("DYH")+DTY->(DTY_FILORI+DTY_NUMCTC)))
	While DYH->(!Eof()) .And. DYH->(DYH_FILIAL+DYH_FILORI+DYH_NUMCTC) == cSeekDYH
	   cSeqBlq := DYH->DYH_SEQBLQ
		DYH->(dbSkip())            		
	EndDo	                        
	M->DYH_FILIAL := xFilial("DYH")
	M->DYH_FILORI := DTY->DTY_FILORI	
	M->DYH_NUMCTC := DTY->DTY_NUMCTC
	M->DYH_SEQBLQ := Soma1(cSeqBlq)
	M->DYH_DATBLQ := ddataBase
	M->DYH_HORBLQ := StrTran(Left(Time(),5),':','')
	M->DYH_NOMBLQ := UsrFullName(M->DYH_USRBLQ)
Else                                //--Liberacao
	M->DYH_DATLIB := ddataBase
	M->DYH_HORLIB := Time()                       
	M->DYH_NOMLIB := UsrFullName(M->DYH_USRLIB)	 
	M->DYH_DATLIB := ddataBase
	M->DYH_HORLIB := StrTran(Left(Time(),5),':','')
EndIf

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³a250BlqOk³ Autor ³Leandro Paulino       	  ³ Data ³04.10.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preenche campos com os dados do contrato de carreteiro      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³a250BlqOk( )												 		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³												                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function a250BlqOk()

Local lRet 		:= .T.
Local cFilOri  := DTY->DTY_FILORI
Local cNumCTC  := DTY->DTY_NUMCTC   
Local cSeekDTY := ''
Local cStaViag := ''
Local cAcao 	:= IIf(Empty(M->DYH_DATLIB),'1','2')
Local lLibCTC  := SuperGetMV( 'MV_LIBCTC',, .F. )

If (Iif(cAcao == '1', !Empty(M->DYH_MOTBLQ), !Empty(M->DYH_MOTLIB)))
		
	DTY->(dbSetOrder(4))
	If DTY->(dbSeek(cSeekDTY := xFilial('DTY')+cFilOri+cNumCTC ))                   
		cStaViag := Posicione('DTQ',2,xFilial('DTQ')+DTY->DTY_FILORI+DTY->DTY_VIAGEM,'DTQ_STATUS')						
		While DTY->(!Eof()) .And. DTY->(DTY_FILIAL+DTY_FILORI+DTY_NUMCTC) == cSeekDTY			
			RecLock("DTY",.F.)
			DTY->DTY_STATUS := IIf (cAcao =='1','9',IIf(lLibCtc .And. cStaViag == '3','2','1'))
			MsUnLock()
			DTY->(dbSkip())
		EndDo
	EndIf      	
Else          
	MsgAlert (STR0167 + IIf(cAcao=='1', STR0168,STR0169) ) //--"Informe o Motivo "..'do bloqueio'..'da liberacao'
	lRet := .F.	
EndIf
	
Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³a250PreCpo³ Autor ³Leandro Paulino        ³ Data ³04.10.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preenche campos com os dados do contrato de carreteiro      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³a250PreCpo( )											 		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³												                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function a250CBox()

Local cBox := STR0154 //--'1=Em Abert;2=Ag. Lib. Pg;3=Lib. Pg;4=Contr. Quit. c Ped. Comp.;5=Contr. Quit/Pg. Realiz;6=Tit. Fatura;7=Ag. WS;8=Ag. Autoriz. Pg; 9=Pagto. Blq.'

Return cBox

/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A250SeqBx³ Autor ³Leandro Paulino        ³ Data ³29.11.2012³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preenche a tabela de Acertos Financeiros de Contratos       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a250SeqBx( )											 		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³												                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A250SeqBx(nRecSE2,cRetIntBx,cFilOri,cNumCTC,nAcao)

Local cSeekDYI    := '' 

Default cRetIntBx := ''
Default nAcao     := 1

If AliasIndic('DYI')
	DYI->(DbSetOrder(1))
	If nAcao == 1
		If DYI->(!dbSeek(xFilial('DYI')+cFilOri+cNumCTC+cRetIntBx))
			RecLock ('DYI',.T.)
			DYI->DYI_FILIAL:= xFilial('DYI')
			DYI->DYI_FILORI:= DTY->DTY_FILORI
			DYI->DYI_NUMCTC:= DTY->DTY_NUMCTC
			DYI->DYI_SEQBX := cRetIntBx
			DYI->DYI_DATBX := ddatabase
			DYI->DYI_HORBX := StrTran(Left(Time(),5),':','')
			DYI->DYI_USRBX := RetCodUsr()
			MsUnLock()
		EndIf	
	ElseIf nAcao == 2
		If DYI->(dbSeek(cSeekDYI := xFilial('DYI')+cFilOri+cNumCTC))
			While DYI->(!Eof()) .And. DYI->(DYI_FILIAL+DYI_FILORI+DYI_NUMCTC) == cSeekDYI
				RecLock("DYI",.F.)
				DYI->(dbDelete())
				DYI->(MsUnLock())
				DYI->(dbSkip())						
			EndDo
		EndIf
	EndIf	
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A250PsqAdiºAutor  ³Leandro Paulino     º Data ³  19/12/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Pesquisa todos NDF e PA da viagem do contrato              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TMSA25/TMSA251                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A250PsqAdi(cFornec,cLoja,cPrefixo,cFilContr,cNrContr,cViagem,cCarga,nVlrAdiant,cTipUso,cPrefContr,cCtrComp)

Local   cSepNeg    := If("|"$MV_CPNEG,"|",",")
Local   cSepRec    := If("|"$MVPAGANT,"|",",")
Local   cAliasQry  := GetNextAlias()
Local   aRecNDF    := {}
Local   aArea      := GetArea()
Local   lTMSCTCA   := .F. 

Default cFornec    := ''
Default cLoja      := ''
Default cPrefixo   := ''
Default cPrefContr := ''
Default cFilContr  := ''
Default cNrContr   := ''
Default cViagem    := ''
Default cCarga     := ''
Default nVlrAdiant := 0
Default cTipUso    := '1'
Default cCtrComp   := ''

If cCtrComp == '5'   //Contrato Complementar
	lTMSCTCA:= SuperGetMV( 'MV_TMSCTCA',, .F. )  //Considera somente os valores de abatimentos especificos do contrato complementar.
EndIf

#IFDEF TOP
	cQuery := " SELECT E2_SALDO, R_E_C_N_O_ E2_RECNO "
	cQuery += "   FROM " + RetSqlName("SE2")
	If FWModeAccess('SE2') == 'E'
		cQuery += "      WHERE E2_FILIAL       IN ('" + cFilAnt + "','" +cFilContr + "') " 
	Else
		//--Se estiver compartilhada olha xFilial("SE2")
		cQuery += "      WHERE E2_FILIAL       = '" + xFilial("SE2") 	+ "' "
	EndIf
	cQuery += "     AND E2_FORNECE = '" + cFornec  + "' "
	cQuery += "     AND E2_LOJA    = '" + cLoja    + "' "
	cQuery += "     AND E2_PREFIXO = '" + cPrefixo + "' "
	cQuery += "     AND (( E2_NUM     = '" + cNrContr + "' "
	cQuery += "     AND E2_TIPO IN " + FormatIn(MV_CPNEG,cSepNeg) + ")"
	If lTMSCTCA
		cQuery += ") "              
	Else
		cQuery += "     OR (E2_NUM  IN " + FormatIn(IIf(cTipUso=="1",cViagem,cCarga),"|")
		cQuery += "     AND E2_TIPO IN " + FormatIn(MVPAGANT,cSepRec)  + " )) "              
	EndIf
	cQuery += "     AND E2_SALDO   > 0 "
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	If cPrefContr <> cPrefixo
		cQuery += "     UNION ALL "
		cQuery += " SELECT E2_SALDO, R_E_C_N_O_ E2_RECNO "
		cQuery += "   FROM " + RetSqlName("SE2")
		If FWModeAccess('SE2') == 'E'
			cQuery += "      WHERE E2_FILIAL       IN ('" + cFilAnt + "','" +cFilContr + "') " 
		Else
			//--Se estiver compartilhada olha xFilial("SE2")
			cQuery += "      WHERE E2_FILIAL       = '" + xFilial("SE2") + "' "
		EndIf	
		cQuery += "     AND E2_FORNECE = '" + cFornec  + "' "
		cQuery += "     AND E2_LOJA    = '" + cLoja    + "' "
		cQuery += "     AND E2_PREFIXO = '" + cPrefContr + "' "
		cQuery += "     AND (( E2_NUM     = '" + cNrContr + "' "
		cQuery += "     AND E2_TIPO IN " + FormatIn(MV_CPNEG,cSepNeg) + ")"
		If lTMSCTCA
			cQuery += ") "              
		Else
			cQuery += "     OR (E2_NUM  IN " + FormatIn(IIf(cTipUso=="1",cViagem,cCarga),"|")
			cQuery += "     AND E2_TIPO IN " + FormatIn(MVPAGANT,cSepRec)  + " )) "              
		EndIf
		cQuery += "     AND E2_SALDO   > 0 "
		cQuery += "     AND D_E_L_E_T_ = ' ' "
	EndIf
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
	bWhile := {|| (cAliasQry)->(!Eof()) }
#ELSE
	cAliasQry := "SE2"
	cFiltro := 	"(E2_FILIAL == '"+xFilial( "SE2" )+"' .And. E2_FORNECE == '"+cFornec+ ;
					"' .And. E2_LOJA == '"+cLoja+ "' .And. E2_PREFIXO == '"+cPrefixo+ ;
					"' .And. (E2_NUM == '"+cNrContr+"' .And. E2_TIPO IN  "+FormatIn(MV_CPNEG,cSepNeg)+ ;
					" .Or. (E2_NUM IN '"+cViagem+"' .And. E2_TIPO IN "+FormatIn(MVPAGANT,cSepRec)+ ;
					" .And. E2_SALDO > 0)  .Or. (E2_FILIAL == '"+cFilContr+"' .And. E2_FORNECE == '"+cFornec+ ;
					"' .And. E2_LOJA == '"+cLoja+ "' .And. E2_PREFIXO == '"+cPrefContr+ ;
					"' .And. (E2_NUM == '"+cNrContr+"' .And. E2_TIPO IN  "+FormatIn(MV_CPNEG,cSepNeg)+ ;
					" .Or. (E2_NUM IN '"+cViagem+"' .And. E2_TIPO IN "+FormatIn(MVPAGANT,cSepRec)+ ;
					" .And. E2_SALDO > 0)"
	bWhile := {|| (cAliasQry)->(!Eof()) }
	cArqCTC := CriaTrab(Nil,.F.)
	IndRegua("SE2",cArqCTC,IndexKey(),,cFiltro,STR0013) //"Selecionando Documentos ..."
	nIndex := RetIndex("SE2")
	dbSetIndex(cArqCTC+OrdBagExt())
	dbSetOrder(nIndex+1)
	dbGoTop()
#ENDIF
While (cAliasQry)->(!Eof())
	// -- Adiciona no aRecNDF o titulo  para utilizacao na rotina de Compensacao automatica
	Aadd(aRecNDF, (cAliasQry)->E2_RECNO )
	nVlrAdiant += (cAliasQry)->E2_SALDO
	(cAliasQry)->(DbSkip())
EndDo
#IFDEF TOP
	(cAliasQry)->(DbCloseArea())
#ELSE
	dbSelectArea("SE2")
	dbClearFilter()
	RetIndex("SE2")
	If File(cAliasQry+OrdBagExt())
		FErase(cAliasQry+OrdBagExt())
	EndIf
#ENDIF

RestArea(aArea)

Return aRecNDF
/*±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcão    ³ T250BSCFAV      ³ Autor ³FSW               ³ Data ³  26.03.2013   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o favorecido do fornecedor ou veiculo                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ T250BscFav(CodVeiculo,CodFornecedor+LojaFornecedor)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³									                                 ³±±
±±³			 ³Exp1 - Codigo do veiculo (DA3)	                                 ³±±
±±³			 ³Exp2 - Codigo do Fornecedor		                                 ³±±
±±³			 ³Exp3 - Loja do Fornecedor			                                 ³±±
±±³			 ³Exp4 -                                                             ³±±
±±³			 ³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array duas posições 1a. Codigo 2a loja                            ³±±
±±³Retorno   ³ Retorna o codigo ou loja do favorecido, caso nao exista retorna o ³±±
±±³Retorno   ³ proprio codigo do fornecedor e loja enviado na chamada da função  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function T250BscFav(cCodVei,cCodForn,cLojForn)

// necessita da criação dos campos DA3_CODFAV c 6 ,DA3_LOJFAV c 2 e DA3_NOMFAV c 40 e um gatilho para alimentar o DA3_NOMFAV
Local aArea	:= GetArea()
Local cCodFv:= ""
Local cLojFv:= ""
Local aRet	:= {}

Default cCodVei	:= ""
Default cCodForn	:= ""
Default cLojForn	:= ""   

dbSelectArea("DA3")
If FieldPos("DA3_CODFAV") > 0
	If !Empty(cCodVei)
		cCodFv := Posicione('DA3',1,xFilial("DA3")+cCodVei,"DA3_CODFAV")  
		cLojFv := DA3->DA3_LOJFAV
		cFilDeb:= Posicione('SA2',1,xFilial("SA2")+cCodFv+cLojFv,"A2_FILDEB")  
		If !Empty(cCodFv) .And. !Empty(cLojFv)
			Aadd(aRet,{cCodFv,cLojFv,cFilDeb})		// Array de retorno
		EndIf	
	EndIf
EndIf
// nao encontrou favorecido no veiculo, procura no cadastro do proprietario (fornecedor)
If Empty(aRet) .And. !Empty(cCodForn+cLojForn)
		cCodFv := Posicione('SA2',1,xFilial("SA2")+cCodForn+cLojForn,"A2_CODFAV")  
		cLojFv := SA2->A2_LOJFAV
		cFilDeb:= SA2->A2_FILDEB
		If !Empty(cCodFv) .And. !Empty(cLojFv)
			Aadd(aRet,{cCodFv,cLojFv, cFilDeb})		// Array de retorno
		EndIf	
EndIf

RestArea(aArea)

Return(aRet)
/*±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcão    ³ Tmsa250Cor      ³ Autor ³Leandro Paulino   ³ Data ³  28.10.2013   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna as cores disponiveis no Browser da rotina                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tmsa250Cor()													               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum						                                 		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array duas posições 1a. Condicao e 2a. LEGENDA		               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function Tmsa250Cor()

Local aCores := {}

	Aadd(aCores,{"DTY_STATUS=='1'",'BR_VERDE'    })		//-- "Em Aberto"
	Aadd(aCores,{"DTY_STATUS=='2'",'BR_AMARELO'  })		//-- "Aguardando Liberacao p/ Pagamento"
	Aadd(aCores,{"DTY_STATUS=='3' .Or. (Empty(DTY_STATUS) .And. Empty(DTY_NUMPC))",'BR_LARANJA'	})	//-- "Liberado para Pagamento"
	Aadd(aCores,{"DTY_STATUS=='4' .Or. (Empty(DTY_STATUS) .And. !Empty(DTY_NUMPC))",'BR_AZUL'	})	//-- "Contrato Quitado com Ped. Compra"
	Aadd(aCores,{"DTY_STATUS=='5'",'BR_VERMELHO' })	//-- "Contrato Quitado/Pagamento Realizado"
	Aadd(aCores,{"DTY_STATUS=='6'",'BR_CINZA' })	//-- "Titulo em fatura"
	Aadd(aCores,{"DTY_STATUS=='7'",'BR_BRANCO' })  //-- 'Aguardando Confirm. Webserver'
	Aadd(aCores,{"DTY_STATUS=='8'",'BR_MARRON' })  //-- 'Aguardando autoriz pagto'
	Aadd(aCores,{"DTY_STATUS=='9'",'BR_PRETO' })  //-- 'Pagamento Bloqueado '

Return aCores

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AdicionaMsg³ Autor ³ Clovis Nunes do Nascimento    ³21/10/14³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Adiciona Mensagem no vetor do schedule                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Scheddef()

Local aParam

aParam := { 	"P"			,;  	//Tipo R para relatorio P para processo   
				"TM250A"	,;		// Pergunte do relatorio, caso nao use passar ParamDef            
				"DTY"		,;  	// Alias            
							,;   	//Array de ordens   
				STR0199} //--> Schedule - Contrato Carreteiro ( Por Período)    

Return aParam

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMSMSGPARAN³ Autor ³ Clovis Nunes do Nascimento    ³21/10/14³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Cria cria vetor com mesagens que será utilizado na rotina   ³±±
±±³           TMA250Param, para geração do LOG de processamento    		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMSMSGPARAN(aMsgJob)

AADD(aMsgJob,STR0200) 			//--> esta vazio ... E Obrigatorio preenche-lo para geracao do Contrato de Carreteiro
AADD(aMsgJob,STR0201)		 	//--> Conteudo do parametro invalido MV_NATPDG:
AADD(aMsgJob,STR0202)			//--> Conteudo do parametro invalido MV_NATDEB:
AADD(aMsgJob,STR0203)			//--> A Natureza de Debito não deve calcular impostos para não gerar titulos indevidos, conteudo do parametro invalido MV_NATDEB:
AADD(aMsgJob,STR0204)			//--> Nao encontrou na Tabela '05', o tipo do Titulo que sera utilizado para esta Filial. Tipo do Titulo a ser cadastrado:
AADD(aMsgJob,STR0205) 			//-->Conteudo do parametro invalido MV_TPTPDG:
AADD(aMsgJob,STR0206) 			//--> Conteudo do parametro invalido MV_TPTPRE:
AADD(aMsgJob,STR0207) 			//--> Conteudo do parametro invalido MV_DESCTC:
AADD(aMsgJob,STR0208) 			//--> Conteudo do parametro invalido MV_DESPDG:
AADD(aMsgJob,STR0209) 			//--> Conteudo do parametro invalido MV_DESPRE:
AADD(aMsgJob,STR0210) 			//--> O Tipo de Contrato de Carreteiro e o Tipo de Contrato de Pedagio estao iguais ...
AADD(aMsgJob,STR0211) 			//--> O Tipo de Contrato de Premio de Carreteiro esta' igual ao Tipo de Contrato de Carreteiro ...
AADD(aMsgJob,STR0212) 			//--> Favor alterar no configurador, o tamanho do campo E2_PARCELA para 2

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMS250LOG³   Autor ³ Clovis Nunes do Nascimento    ³21/10/14³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Grava log de processamento em local pre definido pelo para- ³±±
±±³           metro MV_TMS250LG.                                     		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function TMS250LOG(a250Msg)

Local cBarra		:= If(issrvunix(), "/", "\") 
Local cStartPath	:= cStartPath := GetSrvProfString("StartPath","") + If(Right(GetSrvProfString("StartPath",""),1) == cBarra,"",cBarra) // GetSrvProfString("Startpath","")
Local cPastLog    := GetNewPar("MV_TMS250LG",cStartPath)	//--> Diretório onde será gravado o arquivo de processamento da rotina TMSA250 executada via SCHEDULE.
Local x 			:= 0
Local cTXTLog 	:= "" 
Local cNomArq 	:= "LOG_TMSA250_"+STR0213+" "+cEmpAnt+"_"+STR0214+" "+ cFilAnt +"_"+DtoS(Date())+"_"+SubStr(Time(),1,2)+SubStr(Time(),4,2)+".TXT" //--> STR0213 - EMPRESA | STR0214= FILIAL

If Len(a250Msg) == 0
	AADD(a250Msg,{"", "","TMSA250"})	
EndIf

//--> Caso o parametro esteja vazio, o log será gerado na pasta /SYSTEM/
If Empty(cPastLog)
	cPastLog := cStartPath 	
EndIf

cLocLog := cPastLog+cNomArq 

For x:= 1 to Len(a250Msg)
	cTXTLog += a250Msg[x,1] + " - " + a250Msg[x,3] + Chr(13) + Chr(10)  
Next 

If MemoWrite(cLocLog, cTXTLog)
	//--> STR0217 = LOG DE PROCESSAMENTO TMSA250() GERADO COM SUCESSO. ARQUIVO:
	//--> STR0218 = DIRETORIO: 
	Conout(STR0217+" "+cNomArq+STR0216+" "+cPastLog)	
Else
	//--> STR0218 = ERRO:
	//--> STR0219 = NAO FOI POSSIVEL GERAR O LOG DE PROCESSAMENTO TMSA250() NO DIRETORIO: 
	Conout(STR0219+" "+cPastLog+" "+STR0218+" "+Str(FError(),4) ) 
EndIf

Return
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TMS250LOG³   Autor ³ Clovis Nunes do Nascimento    ³21/10/14³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Adiciona mensagens que serão gerados no log de processame   ³±±
±±³            nto.                                                   		 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function AADMsgTMS250(cTMS250MSG,cTMS250FU)

AADD(aMsgErPa,{cTMS250MSG,'', cTMS250FU})

Return


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³SetMemSched³ Autor ³ Clovis Nunes do Nascimento    ³23/10/14³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Busca campos que serão utilizados para criação das variáveis³±±
±±³           memória ' M->'             										³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function SetMemSched(_cAlias)

Local aCpsM := {}
Local aAreaSX3 := GetArea()

	dbSelectArea("SX3")
	SX3->(dbSetOrder(1))
	SX3->(dbSeek(_cAlias))
	
	While SX3->(!Eof()) .And. SX3->X3_ARQUIVO == _cAlias
		If X3USO(SX3->X3_USADO)
	 		cStrCpos := "M->"+SX3->X3_CAMPO+" := CriaVar('"+SX3->X3_CAMPO+"',.F.)"
	 		AADD(aCpsM,cStrCpos) 		
 		EndIf
		SX3->(dbSkip())
	EndDo
	
RestArea(aAreaSX3)

Return aCpsM

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GerLogPerg³  Autor ³ Clovis Nunes do Nascimento    ³23/10/14³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Grava as perguntas definidas na configuração o do SCHEDULE  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GerLogPerg(cNomPerg)

Local cLogPerg  := ""
Local cMV_PAR01 := ""
Local cMV_PAR12 := ""
Local cMV_PAR14 := ""
Local aAreaSX1  := GetArea()
Local nOpcComb  := 0
Local nY        := 0
Local cX1Def	:= ""

dbSelectArea("SX1")
SX1->(dbSetOrder(1))
If  SX1->(dbSeek(cNomPerg))
	cLogPerg += "PARAMETROS DEFINIDO NO SCHEDULE TMSA250()" 														+ CHR(13) + CHR(10) 
	While SX1->(!Eof()) .And. cNomPerg == AllTrim(SX1->X1_GRUPO)
		If SX1->X1_GSC == "G" .And. SX1->X1_TIPO == "C"
			cLogPerg += SX1->X1_ORDEM + " - " + PadR(SX1->X1_PERGUNT,30) + " " + &(SX1->X1_VAR01)				+ CHR(13) + CHR(10) 	
	    ElseIf SX1->X1_GSC == "G" .And. SX1->X1_TIPO == "N"
	    	cLogPerg += SX1->X1_ORDEM + " - " + PadR(SX1->X1_PERGUNT,30) + " " + cValToChar(&(SX1->X1_VAR01))	+ CHR(13) + CHR(10)
		ElseIf SX1->X1_GSC == "C" .And. SX1->X1_TIPO == "N"
			cX1Def := "SX1->X1_DEF"+StrZero(&(SX1->X1_VAR01),2)
			cLogPerg += SX1->X1_ORDEM + " - " + PadR(SX1->X1_PERGUNT,30) + " " + &(cX1Def)						+ CHR(13) + CHR(10)	
		ElseIf SX1->X1_GSC == "G" .And. SX1->X1_TIPO == "D"
			cLogPerg += SX1->X1_ORDEM + " - " + PadR(SX1->X1_PERGUNT,30) + DtoC(&(SX1->X1_VAR01))				+ CHR(13) + CHR(10) 	
	    EndIf
	    SX1->(dbSkip())
	EndDo
	cLogPerg += Repl("-",100)
	AADMsgTMS250(cLogPerg,"")
EndIf

RestArea(aAreaSX1)

Return Nil


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A250TitTax³ Autor ³Fabio Marchiori Sampaio³ Data ³23.12.2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gerar Titulo de Taxas Bancarias (Exclusivo Pamcard )        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ A250TitTax(ExpA1,ExpC1,ExpC2,ExpC3,ExpN1)                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1 - Opcao Selecionada                                   ³±±
±±³          ³ExpC1 - Filial de Origem da Viagem                          ³±±
±±³          ³ExpC2 - No. da Viagem                                       ³±±
±±³          ³ExpC3 - Codigo do Veiculo                                   ³±±
±±³          ³ExpC6 - Proprietario do Veiculo                             ³±±
±±³          ³ExpC7 - Loja do Proprietario                                ³±±   
±±³          ³ExpN2 - Valor de pedagio informado no DTR                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function A250TitTax(cFilOri, cViagem, cCodVei, cCodForn, cLojForn, nValTax, cContrat,nInssRet, cCodOpe, nOpcX,lTabDFI ,cTipUso,cDocSDG,nItem  )

Local aArea      := GetArea() 
Local aAreaDTR   := DTR->(GetArea())
Local aAreaDTA   := DTA->(GetArea())
Local aAreaDT6   := DT6->(GetArea())
Local aAreaDUO   := DUO->(GetArea())
Local aAreaSA2   := SA2->(GetArea())
Local cParcela   := StrZero(1, Len(SE2->E2_PARCELA))
Local cParc      := StrZero(1, Len(SE2->E2_PARCELA))
Local cTipoDoc   := Padr( "", Len( SE5->E5_TIPODOC ) )
Local cNatTax    := SuperGetMV( 'MV_NATTXBA',, '0' )  
Local cNatDeb    := Padr( GetMV("MV_NATDEB"), Len( SE2->E2_NATUREZ ) ) // Natureza Utilizada nos Titulos Gerados
Local cCodDesTAX := Padr( GetMV("MV_DESTXBA"), Len( DT7->DT7_CODDES ) ) // Codigo de Despesa de Pedagio    
Local cPrefixo   := TMA250GerPrf(cFilAnt)
Local aDocViag   := {}		//-- Documentos por viagem
Local aCliDev    := {}      //-- Cliente devedor
Local aVeic	   := {}		//-- array aVeiculos
Local aDadosBco  := {}                     
Local aBaixaTax  := {}
Local nCont      := 0  
Local nSeek      := 0    
Local lRet       := .T.   
Local cCodRet    := Alltrim(&(GetMv("MV_TMSCRET",,''))) //-- Codigo de Retencao da DIRF
Local lMsBlQl	   := .F.
Local cDirf      := ''

If !Empty(cCodOpe)
	lMsBlQl  := .T.
EndIf	

Private lMSErroAuto 	:= .F. // inicializa como falso, se voltar verdadeiro e' que deu erro
Private l050MSErroAuto  := .F.

Default nINSSRet:=  0 //-- valor do INSS Retido                                               
Default cCodOpe := "" //-- Codigo da Operadora de Frete                                                             
Default nOpcX	 :=  3

If lRet
	SE5->(dbSetOrder(2))
	If SE5->(MsSeek(cSeek:=xFilial('SE5')+cTipoDoc+cPrefixo+cViagem))
		Do While !SE5->(Eof()) .And. SE5->(E5_FILIAL+E5_TIPODOC+E5_PREFIXO+E5_NUMERO) == cSeek
			cParcela:=Soma1(SE5->E5_PARCELA)
			SE5->(dbSkip())
		EndDo
	EndIf	
	DUD->(DbSetOrder(4)) //-- Posiciona no Movimento de Viagem para obter codigo dos Documentos da viagem
	If DUD->(DbSeek(cSeek:=xFilial("DUD")+cFilOri+'3'+cViagem))
		Do While DUD->(!EoF()) .And.	DUD->(DUD_FILIAL+DUD_FILORI+DUD_STATUS+DUD_VIAGEM) == cSeek
			Aadd(aDocViag,{DUD->DUD_FILDOC,DUD->DUD_DOC,DUD->DUD_SERIE})
			DUD->(dbSkip())
		EndDo
	EndIf
	
	DT6->(DbSetOrder(1)) //-- Posiciona no Doc. de Viagem para obter os Devedores
	If !Empty(aDocViag)
		For nCont := 1 to Len(aDocViag)
			If DT6->(DbSeek(xFilial("DT6")+aDocViag[nCont][1]+aDocViag[nCont][2]+aDocViag[nCont][3]))
				Aadd(aCliDev,{DT6->DT6_CLIDEV,DT6->DT6_LOJDEV})
			EndIf
		next
	EndIf

	//-- Recebe informacoes do banco do fornecedor
	DEG->(dbSetOrder(1))
	If DEG->(MsSeek(xFilial("DEG")+cCodOpe))
		If !Empty(DEG->DEG_BANCO) .And. !Empty(DEG->DEG_AGENCI) .And. !Empty(DEG->DEG_NUMCON)
			AAdd(aDadosBco, DEG->DEG_BANCO)     
			AAdd(aDadosBco, DEG->DEG_AGENCI)
			AAdd(aDadosBco, DEG->DEG_NUMCON ) 
			AAdd(aDadosBco, '')  // cheque
		EndIf
	EndIf
	 
	If nOpcx == 3 //Por Viagem
		lExibeLanc := Iif(mv_par03 == 2,.F.,.T.)
		lOnline    := Iif(mv_par06 == 2,.F.,.T.)
	ElseIf nOpcx == 4 //Por Periodo
		lExibeLanc := Iif(mv_par09 == 2,.F.,.T.)
		lOnline    := Iif(mv_par13 == 2,.F.,.T.)
	Endif
	
	//--Tratamento para determinar se o titulo deve
	//--compor a DIRF
	SED->(DbSetOrder(1)) //--ED_FILIAL+ED_CODIGO
	If SED->(DbSeek(xFilial("SED")+cNatuPDG))
		If (SED->(FieldPos("ED_IRRFCAR")) > 0 .And. SED->ED_IRRFCAR == "S") .Or. SED->ED_CALCIRF == "S"
			cDirf := '1' //--SIM
		EndIf
	EndIf
	
	aCodFav := T250BscFav(cCodVei,cCodForn,cLojForn)	// retorna o codigo do Favorecido 
	If !Empty(aCodFav)
		cCodForn := aCodFav[1][1]
		cLojForn := aCodFav[1][2]
	EndIf	
	
	//-- Grava SDG  -- 

   If cTipUso == "1" //--TMS
		TMA250GrvSDG("DTY",cFilOri, cViagem, cCodDesTAX, nValTax,nItem,cCodVei,cDocSDG,,,,,,,.T.,,IIf(!Empty(aDadosBco),aDadosBco[1],),;
                     IIf(!Empty(aDadosBco),aDadosBco[2],),IIf(!Empty(aDadosBco),aDadosBco[3],))   // tms    
   Endif
	
	//-- Gera SE2
	lRet := A050ManSe2(3, cContrat, cPrefixo, 'TAX', cParcela, nValTax,0, cCodForn,;
   						cLojForn, cNatTax, 1,,'SIGATMS',dDatabase, 'TX Saque Transf',;
						dDatabase, , cFilOri, aDadosBco,lExibeLanc,lOnLine,,nInssRet,cDirf,cCodret,,,lMsBLQL,cCodOpe)
						
	If !lRet
		DisarmTransaction()
		Mostraerro()
	EndIf
	
	//-- Apresenta as Mensagens de Erro ocorridas durante o processamento da Rotina Automatica
	If !lRet
		MostraErro()
	EndIf
EndIf	

RestArea( aArea )
RestArea( aAreaDTR )
RestArea( aAreaDTA )
RestArea( aAreaDT6 )
RestArea( aAreaDUO )
RestArea( aAreaSA2 )

Return .T.


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³a250CiotOK³ Autor ³ Daniel Carlos Leme    ³ Data ³18.09.2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se o CIOT por periodo esta OK para gerar o contrato³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a250CiotOK(ExpA1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 - aDadosCTC                                           ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. se o CIOT estiver OK para gerar o contrato              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function a250CiotOK(aDadosCTC)
Local lRet    := .T.
Local aCiotOK := {} 
Local nCnt, cQuery, cAliasQry

Default aDadosCTC := {}
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estrutura do Array aDadosCTC:                                        ³
//³ aDadosCTC[n,01] - Codigo do Fornecedor                               ³
//³ aDadosCTC[n,02] - Loja do Fornecedor                                 ³
//³ aDadosCTC[n,03] - Tipo Fornec. (Pessoa Fisica, Juridica, ...)        ³
//³ aDadosCTC[n,04] - Contato do Fornecedor                              ³
//³ aDadosCTC[n,05] - Filial de Debito Fornecedor                        ³
//³ aDadosCTC[n,06] - Condicao de Pagamento do Fornecedor                ³
//³ aDadosCTC[n,07] - Filial de Origem                                   ³
//³ aDadosCTC[n,08] - No. da Viagem                                      ³
//³ aDadosCTC[n,09] - No. do Contrato                                    ³
//³ aDadosCTC[n,10] - Valor do Frete informado na viagem / Calculado     ³
//³ aDadosCTC[n,11] - Valor dos Adiantamentos                            ³
//³ aDadosCTC[n,12] - Credor dos Adiantamentos                           ³
//³ aDadosCTC[n,13] - Loja do Credor                                     ³
//³ aDadosCTC[n,14] - Prefixo do Titulo                                  ³
//³ aDadosCTC[n,15] - Codigo do Veiculo                                  ³
//³ aDadosCTC[n,16] - Valor do Pedagio                                   ³
//³ aDadosCTC[n,17] - Tipo do Titulo                                     ³
//³ aDadosCTC[n,18] - Codigo do Favorecido                               ³
//³ aDadosCTC[n,19] - Loja do Favorecido                                 ³
//³ aDadosCTC[n,20] - Valor do ISS                                       ³
//³ aDadosCTC[n,21] - Natureza do Titulo                                 ³
//³ aDadosCTC[n,22] - Gera Titulo do Pedagio ? (1=Sim/2=Nao)             ³
//³ aDadosCTC[n,23] - Deduz Pedagio do Valor do Frete? (1=Sim/2=Nao)     ³
//³ aDadosCTC[n,24] - Valor Base para Calculo dos Impostos               ³
//³ aDadosCTC[n,25] - Controla a Liberacao do Contrato de Carreteiro?    ³
//³ aDadosCTC[n,26] - Contrato vinculado a Operadora de Frotas?          ³
//³ aDadosCTC[n,27] - Valor do INSS Retido                               ³
//³ aDadosCTC[n,28] - Tipo de Uso - 1=Viagem;2=Carga - Frete Embarcador  ³
//³ aDadosCTC[n,29] - Indentificador de Viagem ou Carga - Frt.Embarcador ³
//³ aDadosCTC[n,30] - Gera Titulo do Contrato ?(1=Sim/2=Nao)             ³
//³ aDadosCTC[n,31] - Rota Municipal ?(1=Sim/2=Nao)                      ³
//³ aDadosCTC[n,32] - Gera Pedido Venda ?(1=Sim/2=Nao)                   ³ 
//³ aDadosCTC[n,33] - Array de Impostos pela Repom(IRRF, SEST, INSS)     ³
//³ aDadosCTC[n,34] - Codigo da Operadora de Frete e Pedagio             ³
//³ aDadosCTC[n,35] - Foi executada a liberacao do contrato?             ³
//³ aDadosCTC[n,36] - CIOT (somente por período)                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Se existir a implementacao do Frete Embarcador recebo Identificador e Tipo de Uso,
//-- e nao preciso mais receber viagem

If DTR->(FieldPos("DTR_TPCIOT")) > 0
	For nCnt := 1 To Len(aDadosCTC)
		//-- Se tiver um CIOT por período entre as viagens do contrato, verifica se todas as viagens estão 
		If !Empty(aDadosCTC[nCnt][36]) .And. aScan(aCiotOK,{|x| x == aDadosCTC[nCnt][36] }) == 0
		
			aAdd(aCiotOK,aDadosCTC[nCnt][36])
			
			cAliasQry := GetNextAlias()
			cQuery := " SELECT DTR_FILORI, DTR_VIAGEM "
			cQuery += " FROM " + RetSqlName("DTR")
			cQuery += " WHERE DTR_FILIAL = '" + xFilial("DTR") + "'"
			cQuery += "   AND D_E_L_E_T_ = ' '"
			cQuery += "   AND DTR_CIOT   = '" + aDadosCTC[nCnt][36] + "'"
			cQuery += " GROUP BY DTR_FILORI, DTR_VIAGEM "
			cQuery := ChangeQuery(cQuery)

			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)
			Do While lRet .And. (cAliasQry)->(!Eof())
				If !(lRet := aScan(aDadosCtc,{|x| x[7]+x[8] == (cAliasQry)->(DTR_FILORI+DTR_VIAGEM) }) > 0)
					//--Todo:Atusx
					If lExcSched250
						cTXTLG250 		:= "A viagem "+(cAliasQry)->(DTR_FILORI+"/"+DTR_VIAGEM) + " está vinculada ao CIOT por período deste contrato ("+aDadosCTC[nCnt][36]+"), mas não atende aos filtros do contrato. Verifique a viagem e as opções de geração do contrato" 
						AADMsgTMS250(cTXTLG250,"TMSA250")
					Else
						Help("",1,"REGNOIS") //"A viagem "+(cAliasQry)->(DTR_FILORI+"/"+DTR_VIAGEM) + " está vinculada ao CIOT por período deste contrato ("+aDadosCTC[nCnt][36]+"), mas não atende aos filtros do contrato. Verifique a viagem e as opções de geração do contrato"
					EndIf
				EndIf
				(cAliasQry)->(DbSkip())
			EndDo
			(cAliasQry)->(dbCloseArea())
		EndIf
		If !lRet
			Exit
		EndIf
	Next nCnt
EndIf

Return lRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³a250VlCdPg³ Autor ³Aluizio F. Habizenreuter³ Data ³22.11.2016³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida se a condicao de pagamento e parcelada                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ a250VlCdPg(cTipo, cCond)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cTipo - SE4->E4_TIPO                                         ³±±
±±³          ³cCond - SE4->E4_COND                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T. se a condicao de pagamento nao for parcelada             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³TMSA250                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function a250VlCdPg(cTipo, cCond)
Local   lRet    := .T.
Local   cAux    := ''
Local   nAux    := 0
Local   lMsg    := ''
Default cTipo   := ''
Default cCond   := ''

Do Case                    //Existe parcelamento se...
   Case cTipo == '1'	      //... existir alguma virgula na Condicao.
        If At(',' , cCond) > 0
           lRet := .F.
           lMsg := "Condição de pagamento de tipo '" + Alltrim(cTipo) + "', relacionada ao Fornecedor, não pode ser parcelada."
        EndIf
   Case cTipo == '2'	.Or.; //... a segunda posicao do Codigo da condicao for diferente de 1.
        cTipo == '5'
        cAux := Substr(cCond , At(',' , cCond) + 1, length(cCond))
        cAux := Substr(cAux , 1 , At(',' , cAux)-1)
        nAux := GetDtoVal(cAux)
        If nAux <> 1
           lRet := .F.
           lMsg := "Condição de pagamento de tipo '" + Alltrim(cTipo) + "', relacionada ao Fornecedor, não pode ser parcelada."
        EndIf		
   Case cTipo == '3'	.Or. ;//... o primeiro parametro for diferente de 1.
        cTipo == '4' .Or. ;   
        cTipo == '6' .Or. ;
        cTipo == '7'      
        cAux := Substr(cCond , 1, At(',' , cCond) - 1)
        nAux := GetDtoVal(cAux)
        If nAux <> 1
           lRet := .F.
           lMsg := "Condição de pagamento de tipo '" + Alltrim(cTipo) + "', relacionada ao Fornecedor, não pode ser parcelada."
        EndIf		
	Case cTipo == '8'	//Esse tipo, so permite cadastro de condicoes de pagamento parceladas. 
		lRet := .F.
		lMsg := "Condições de pagamento de tipo '8' não podem ser usadas para geração de contrato de carreteiro, pois sempre gerarão pagamento parcelado."
	Case cTipo == '9'	//Esse tipo, segundo o manual do TMS Protheus, so esta relacionada a Pedidos de Venda.
		lRet := .F.
		lMsg := "Condições de pagamento de tipo '9' não podem ser usadas para geração de contrato de carreteiro, por serem especificas para Pedidos de Venda e Orçamentos de Venda."
	Case cTipo == 'B'	//Esse tipo, segundo o manual do TMS Protheus, so esta relacionada a Pedidos de Venda.
		lRet := .F.
		lMsg := "Condições de pagamento de tipo 'B' não podem ser usadas para geração de contrato de carreteiro."
EndCase

If !lRet
	MsgAlert(lMsg)
	Return lRet
EndIf

Return lRet