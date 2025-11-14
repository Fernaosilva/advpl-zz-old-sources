#INCLUDE "TOTCR09.CH"
#INCLUDE "rwmake.ch"
#INCLUDE "topconn.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TOTCR09    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Emissao de relatorio com saldos de estoque por griffe    º±±
±±º           º para uso da otica nas contagens diarias de armacao       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TOTCR09()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1        := STR0001 //"Emissao de relatorio de saldos de estoque"
Local cDesc2        := STR0002 //"por Griffe"
Local cDesc3        := ""
Local cPict         := ""
Local titulo        := STR0004 //"Saldos por Griffe"
Local nLin          := 80
Local Cabec1        := STR0005 //"CODIGO GRIFFE    LINHA MODELO             COR      TAMANHO    QUANTIDADE"
Local Cabec2        := ""
Local imprime       := .T.
Local aOrd          := {}
Private lEnd        := .F.
Private lAbortPrint := .F.
Private CbTxt       := ""
Private limite      := 80
Private tamanho     := "P"
Private nomeprog    := "TOTCR09" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, STR0003, 2, 2, 1, "", 9} //"Saldos Griffe"
Private nLastKey    := 0
Private _cPerg      := "OTCR09"
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "TOTCR09"
Private _cSql
Private cStrSB1     := "SB1"
Private cStrSB2     := "SB2"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("OTC")

dbSelectArea("SB1")
dbSetOrder(1)

//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\
// Perguntas utilizadas:						  \\
// mv_par01 : Filial de							  //
// mv_par02 : Filial ate'						  \\
// mv_par03 : Griffe de  (Grupo)				  //
// mv_par04 : Griffe ate'(Grupo)				  \\
// mv_par05 : Linha de							  //
// mv_par06 : Linha ate'						  \\
// mv_par07 : Analitico/Sintetico				  //
// mv_par08 : Tipos de Produto  				  //
//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\

If pergunte(_cPerg,.T.)
	
	wnrel := SetPrint("SB2",NomeProg,_cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)
	
	If nLastKey == 27
		Return
	Endif
	
	SetDefault(aReturn,"SB2")
	
	If nLastKey == 27
		Return
	Endif
	
	// Se for sintetico, nao exibe cabecalho
	if mv_par07 == 2
		Cabec1      := ""
	endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Endif

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP5 IDE            º Data ³  08/02/02   º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºUso       ³ Programa principal                                         º±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
Local _cChvTRB    := ''
Local _cChvTRB1   := ''
Local _cChaveSB1  := ''
Local _cChaveSB2  := ''
Local _cIndexSB1  := ''
Local _cIndexSB2  := ''
Local _cFiltSB1   := ''
Local _aStru      := {}
Local cMv_par08   := mv_par08 //pega o valor do mv_par08 para acrecentar aspas simples

Private _Traco    := Replicate('_',80)
Private _cGriffe  := ''
Private _nTotGer  := 0
Private _nTotGrf  := 0
Private _cFilAnt  := ''
Private _cGrpAnt  := ''
Private _lSouma   := (mv_par01 <> mv_par02) .and. (mv_par03 == mv_par04)

#IFDEF TOP
	
	// Variaveis declaradas apenas para efeito de compilacao em Top.
	_aStru      := {}
	_cChaveSB1  := ''
	_cChaveSB2  := ''
	_cChvTRB    := ''
	_cChvTRB1   := ''
	_cFiltSB1   := ''
	_cIndexSB1  := ''
	_cIndexSB2  := ''
	
	//Monta query para selecionar dados da(s) griffe(s) escolhida(s)
	_cSql	:= "SELECT B2_FILIAL, B2_QATU, BM_DESC, B1_COD, B1_LINHA, B1_MODELO, B1_COR, B1_TAM, B1_TIPO, B1_GRUPO "
	_cSql	+= "FROM "+RetSqlName("SB2")+" SB2,"+RetSqlName("SBM")+" SBM,"+RetSqlName("SB1")+" SB1 "
	_cSql   += "WHERE "
	_cSql   += "SB2.D_E_L_E_T_=' ' AND "
	_cSql   += "SBM.D_E_L_E_T_=' ' AND "
	_cSql   += "SB1.D_E_L_E_T_=' ' AND "
	_cSql   += "B1_COD=B2_COD      AND "
	_cSql	+= "BM_GRUPO=B1_GRUPO  AND "
	_cSql   += "B2_FILIAL BETWEEN '"+mv_par01+"' AND '"+mv_par02+"' AND "
	_cSql	+= "B1_GRUPO  BETWEEN '"+mv_par03+"' AND '"+mv_par04+"' AND "
	_cSql   += "B1_LINHA  BETWEEN '"+mv_par05+"' AND '"+mv_par06+"' AND "
      
	cMv_par08 := strTran(mv_par08,",","','",1,len(mv_par08)) 
	If !Empty(mv_par08)
		_cSql   += "B1_TIPO IN ('"+UPPER(AllTrim(cMv_par08))+"') AND "
	Endif
	
	_cSql   += "B2_QATU>0 "
	_cSql	+= "ORDER BY B2_FILIAL, B1_GRUPO, B1_LINHA, B1_COD, B1_MODELO, B1_COR, B1_TAM"
	
	TcQuery _cSql New Alias "QB2"
	
	dbSelectArea("QB2")
	dbGotop()
	
	_cFilAnt := QB2->B2_FILIAL
	
	ProcRegua(RecCount())
	
	// Percorre todos os registros selecionados na query,
	// de acordo com o preenchimento dos parametros
	While !QB2->(EOF())
		
		//Incrementa regua de processamento
		IncProc(QB2->B1_COD +' '+ QB2->BM_DESC+' - '+Str(QB2->B2_QATU,8,2))
		
		// Verifica o cancelamento pelo usuario
		If lAbortPrint
			@nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		// Salto de Página
		If nLin > 52
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 9
		Endif
		
		// Verifica se inicia outra griffe na mesma filial
		If ((QB2->B1_GRUPO<>_cGrpAnt) .or. (_lSouma .and. _cFilAnt<>QB2->B2_FILIAL)) .and. (_nTotGrf > 0)
			// Busca pelo nome da griffe
			@nLin,10 PSAY _cGriffe
			@nLin,71 PSAY _nTotGrf picture "@E 99,999.99"
			nLin+=iif(mv_par07==1,2,1) // Avanca a linha de impressao
			_nTotGer += _nTotGrf
			_nTotGrf := 0
		Endif
		
		_cGriffe := 'Griffe ' + Alltrim(QB2->BM_DESC)
		_cGriffe += Replicate(".",47-len(_cGriffe))
		
		// Verifica se imprime cabecalho de filial
		If (QB2->B2_FILIAL<>_cFilAnt)
			nLin++
			@nLin,00 PSAY _Traco
			nLin++
			@nLin,00 PSAY 'FILIAL  ' + QB2->B2_FILIAL
			nLin++
		Endif
		
		//Verifica mudanca de filial e grupo
		_cFilAnt := QB2->B2_FILIAL
		_cGrpAnt := QB2->B1_GRUPO
		
		// Se for analitico imprime linha com produto
		_nTotGrf += QB2->B2_QATU
		If mv_par07 == 1
			//0         1         2         3         4         5         6         7         8
			//012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//CODIGO GRIFFE    LINHA MODELO             COR              TAMANHO     QUANTIDADE
			//Impressao
			@nLin,00 PSAY alltrim(QB2->B1_COD)
			@nLin,08 PSAY QB2->B1_GRUPO
			@nLin,18 PSAY QB2->B1_LINHA
			@nLin,23 PSAY UPPER(QB2->B1_MODELO)
			@nLin,42 PSAY UPPER(QB2->B1_COR)
			@nLin,52 PSAY UPPER(QB2->B1_TAM)
			@nLin,65 PSAY QB2->B2_QATU  PICTURE PesqPict("SB2","B2_QATU")
			nLin++ // Avanca a linha de impressao
		Endif
		
		dbSelectArea("QB2")
		dbSkip()
	Enddo
	
#ELSE
	// Criacao de Arquivo de Trabalho
	aAdd(_aStru,{STR0006,"C",2,0}) //"FILIAL"
	aAdd(_aStru,{STR0007,"N",14,2}) //"QATU"
	aAdd(_aStru,{STR0008,"C",15,0}) //"COD"
	aAdd(_aStru,{STR0009,"C",3,0}) //"LINHA"
	aAdd(_aStru,{STR0010,"C",15,0}) //"MODEL"
	aAdd(_aStru,{STR0011,"C",15,0}) //"COR"
	aAdd(_aStru,{STR0012,"C",4,0}) //"TAM"
	aAdd(_aStru,{STR0013,"C",2,0}) //"TIPO"
	aAdd(_aStru,{STR0014,"C",4,0}) //"GRUPO"
	
	cArqTRB := Criatrab(_aStru,.t.)
	dbUseArea( .T.,, cArqTRB, "TRB", if(.F. .OR. .F., !.F., NIL), .F. )
	
	_cChvTRB := "FILIAL+GRUPO+LINHA+COD" // Ordem de Impressao do relatorio = Ordem 2
	cArqTRB := Criatrab(,.f.)
	IndRegua("TRB",cArqTRB,_cChvTRB,,,STR0015) //" Criando Indice ...    "
	
	// Criacao de Novo Indice TRB
	
	_cChvTRB1 := STR0008 //"COD"
	cArqTRB1 := Criatrab(,.f.)
	// ORDEM 1
	IndRegua("TRB",cArqTRB1,_cChvTRB1,,,STR0015) //" Criando Indice ...    "
	// ORDEM 2
	dBSetIndex(CARQTRB+OrdBagExt())
	
	// Criando os Filtros do arquivo SB1
	
	dbSelectArea(cStrSB1)
	_cIndexSB1 := CriaTrab(nil,.f.)
	
	_cChaveSB1 := "B1_GRUPO+B1_LINHA+B1_COD"
	_cFiltSB1  := 'B1_GRUPO>="'+MV_PAR03+'".and.B1_GRUPO<="'+MV_PAR04+'".And.'
	If !Empty(mv_par08)
		_cFiltSB1  += 'B1_TIPO $"'+UPPER(MV_PAR08)+'".and.'
	Endif
	_cFiltSB1  += 'B1_LINHA>="'+MV_PAR05+'".and.B1_LINHA<="'+MV_PAR06+'"
	
	
	IndRegua("SB1",_cIndexSB1,_cChaveSB1,,_cFiltSB1,STR0016) //"  Criando Indices...  "
	nIndexSB1 := RetIndex("SB1")
	dbSetIndex(_cIndexSB1)
	dbSetOrder(nIndexSB1+1)
	dbGoTop()
	
	// Criando os Filtros do arquivo SB2
	
	dbSelectArea(cStrSB2)
	_cIndexSB2 := CriaTrab(nil,.f.)
	
	_cChaveSB2 := "B2_COD"
	
	IndRegua("SB2",_cIndexSB2,_cChaveSB2,,,,STR0016) //"  Criando Indices...  "
	nIndexSB2 := RetIndex("SB2")
	dbSetIndex(_cIndexSB2)
	dbSetOrder(nIndexSB2+1)
	dbGoTop()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravando arquivo de trabalho com arquivo SB1  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea("TRB")
	DbSetOrder(1)
	
	While !SB1->(EOF())
		
		DbSelectArea("TRB")
		RecLock("TRB",.t.)
		TRB->COD   := SB1->B1_COD
		TRB->LINHA := SB1->B1_LINHA
		TRB->MODEL := SB1->B1_MODELO
		TRB->COR   := SB1->B1_COR
		TRB->TAM   := SB1->B1_TAM
		TRB->TIPO  := SB1->B1_TIPO
		TRB->GRUPO := SB1->B1_GRUPO
		MsUnlock()
		DbSelectArea("SB1")
		dbSkip() // Avanca o ponteiro do registro no arquivo
	enddo
	
	While !SB2->(EOF())
		
		DbSelectArea("TRB")
		If DbSeek(SB2->B2_COD)
			RecLock("TRB",.f.)
			TRB->FILIAL:= SB2->B2_FILIAL
			TRB->QATU  := SB2->B2_QATU
			MsUnlock()
		Endif
		DbSelectArea("SB2")
		dbSkip() // Avanca o ponteiro do registro no arquivo
	enddo
	
	DbSelectArea("TRB")
	DbSetOrder(2)
	DbGotop()
	
	While !EOF()
		
		If TRB->FILIAL < MV_PAR01 .OR. TRB->FILIAL > MV_PAR02 .OR. TRB->QATU = 0
			DbSelectArea("TRB")
			DbSkip()
			Loop
		Endif
		
		ProcRegua(RecCount())
		
		// Percorre todos os registros selecionados na query,
		// de acordo com o preenchimento dos parametros
		//		While !TRB->(EOF())
		
		DbSelectArea("SBM")
		DbSetOrder(1)
		Dbseek(xFilial("SBM")+TRB->GRUPO)
		_cDESC := SBM->BM_DESC
		
		//Incrementa regua de processamento
		IncProc(TRB->COD +' '+ _cDESC+' - '+Str(TRB->QATU,8,2))
		
		// Verifica o cancelamento pelo usuario
		If lAbortPrint
			@nLin,00 PSAY STR0017 //"*** CANCELADO PELO OPERADOR ***"
			Exit
		Endif
		
		// Salto de Página
		If nLin > 52
			Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
			nLin := 7
		Endif
		
		// Verifica se inicia outra griffe na mesma filial
		If ((TRB->GRUPO<>_cGrpAnt) .or. (_lSouma .and. _cFilAnt<>TRB->FILIAL)) .and. (_nTotGrf > 0)
			// Busca pelo nome da griffe
			@nLin,10 PSAY _cGriffe
			@nLin,71 PSAY _nTotGrf picture PesqPict("SB2","B2_QATU")
			nLin+=iif(mv_par07==1,2,1) // Avanca a linha de impressao
			_nTotGer += _nTotGrf
			_nTotGrf := 0
		Endif
		
		_cGriffe := 'Griffe ' + Alltrim(SBM->BM_DESC)
		_cGriffe += Replicate(".",60-len(_cGriffe))
		
		// Verifica se imprime cabecalho de filial
		If (TRB->FILIAL<>_cFilAnt)
			nLin++
			@nLin,00 PSAY 'FILIAL  ' + TRB->FILIAL
			nLin++
		Endif
		
		//Verifica mudanca de filial e grupo
		_cFilAnt := TRB->FILIAL
		_cGrpAnt := TRB->GRUPO
		
		// Se for analitico imprime linha com produto
		_nTotGrf += TRB->QATU
		If mv_par07 == 1
			//0         1         2         3         4         5         6         7         8
			//012345678901234567890123456789012345678901234567890123456789012345678901234567890
			//CODIGO GRIFFE    LINHA MODELO             COR              TAMANHO     QUANTIDADE
			//Impressao
			@nLin,00 PSAY alltrim(TRB->COD)
			@nLin,08 PSAY TRB->GRUPO
			@nLin,18 PSAY TRB->LINHA
			@nLin,23 PSAY UPPER(TRB->MODEL)
			@nLin,42 PSAY UPPER(TRB->COR)
			@nLin,59 PSAY UPPER(TRB->TAM)
			@nLin,71 PSAY TRB->QATU picture "@E 99,999,999,999.99"
			nLin++ // Avanca a linha de impressao
		Endif
		
		dbSelectArea("TRB")
		dbSkip()
	Enddo
#ENDIF

// Totaliza a ultima griffe, quando houver
If _nTotGrf > 0
	// Busca pelo nome da griffe
	@nLin,10 PSAY _cGriffe
	@nLin,59 PSAY _nTotGrf PICTURE "@E 999,999,999,999,999.99"
	_nTotGer += _nTotGrf
Endif

// Totaliza todas as lojas se for apenas uma griffe
if _lSoUma
	nLin++
	nLin++
	@nLin,00 PSAY _Traco
	nLin++
	@nLin,10 PSAY 'TOTAL OTICA - ' + Substr(_cGriffe,1,40)
	@nLin,71 PSAY _nTotGer picture PesqPict("SB2","B2_QATU")
endif

#IFDEF TOP
	dbSelectArea("QB2")
	dbCloseArea()
#ELSE
	DbSelectArea("TRB")
	DbCloseArea()
#ENDIF

DbSelectArea("SB1")
RetIndex("SB1")
DbSetOrder(1)

DbSelectArea("SB2")
RetIndex("SB2")
DbSetOrder(1)

DbSelectArea("SBM")
RetIndex("SBM")
DbSetOrder(1)

Eject
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return
