#INCLUDE "TPLPCL05.ch"
#INCLUDE "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TPLPCL05  º Autor ³ Pricila Premici    º Data ³  22/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatorio de Conferencia do Livro de Movimentacao de       º±±
±±º          ³ Combustivel - LMC.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TPL - Postos de Combustiveis e Lubrificantes.              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function TPLPCL05

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cDesc1        := STR0001 //"Este programa tem como objetivo imprimir relatorio de conferencia de LMC - Livro"
Local cDesc2        := STR0002 //"de Movimentacao de Combustíveis, de acordo com os parametros informados pelo    "
Local cDesc3        := STR0003 //"usuario."
Local cPict         := ""
Local titulo        := STR0004 //"Relatório de Conferencia de LMC"
Local nLin          := 80
Local Cabec1        := STR0005 //"DATA     TANQUE          BICO            PRODUTO              EST. ABERTURA        ENTRADAS           VENDAS AFERICAO  ACUMULADO MES (R$)    PERDAS    GANHOS     EST. FECHAMENTO"
Local Cabec2        := ""
Local imprime       := .T.
Local aOrd          := {}
Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 220
Private tamanho     := "G"
Private nomeprog    := "TPLPCL05" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 15
Private aReturn     := { STR0006, 1, STR0007, 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey    := 0
Private cPerg       := "LMC002"
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "TPLPCL05" // Coloque aqui o nome do arquivo usado para impressao em disco

Private cString := "LF1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("PCL")

dbSelectArea("LF1")
dbSetOrder(2)

pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  22/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)

Local nOrdem
Local _dDATA    := CTOD("  /  /  ")
Local _cTANQUE  := ""
Local _nABERT   := 0
Local _nVENDAS  := 0
Local _nESTFEC  := 0
Local _nACUMUL  := 0
Local nTam      := 0
Local aCALDIA   := {}
Local aACUMUL   := {}
Local nPos      := 0
Local x         := 0 , ni := 0

dbSelectArea("LF1")
dbSetOrder(2)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetRegua(RecCount())

dbGoTop()
While !EOF()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o cancelamento pelo usuario...                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If lAbortPrint
		@nLin,00 PSAY STR0008 //"*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Impressao do cabecalho do relatorio. . .                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
		nLin := 8
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Filtros de Impressao do Relatorio 		                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If DTOS(LF1->LF1_DATA) < DTOS(MV_PAR01) .OR. DTOS(LF1->LF1_DATA) > DTOS(MV_PAR02)
		dbSkip()
		Loop
	Endif
	
	If LF1->LF1_PRODUT < MV_PAR03 .OR. LF1->LF1_PRODUT > MV_PAR04
		dbSkip()
		Loop
	Endif
	
	If LF1->LF1_BICO < MV_PAR05 .OR. LF1->LF1_BICO > MV_PAR06
		dbSkip()
		Loop
	Endif
	
	
	//             1         2         3         4         5         6         7         8         9  ;      10        11        12        13        14        15        16        17        18        19        20        21
	//   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
	//   DATA     TANQUE                         BICO                           PRODUTO              EST. ABERTURA        ENTRADAS           VENDAS AFERICAO  ACUMULADO MES (R$)    PERDAS    GANHOS     EST. FECHAMENTO"
	//   99/99/99 999999999999999999999999999999 999999999999999999999999999999 99999999999999 999.999.999.999,999 999.999.999,999 999,999,999.9999  999,999 999.999.999.999,999 9.999,999 9.999,999 999.999.999.999,999 
	//                                                          PRODUTO         DESCRICAO            EST. ABERTURA        ENTRADAS           VENDAS           ACUMULADO MES (R$)                         EST. FECHAMENTO  
	//											                999999999999999 99999999999999 999,999,999,999.999 999.999.999,999 999,999,999.9999          999,999,999,999.999                     999.999.999.999,999
	
	@nLin,000 PSAY LF1->LF1_DATA
	@nLin,009 PSAY ALLTRIM(LF1->LF1_TANQUE) + Replicate(".",30 - LEN(ALLTRIM(LF1->LF1_TANQUE))) 
	@nLin,040 PSAY ALLTRIM(LF1->LF1_BICO) + Replicate(".",30 - LEN(ALLTRIM(LF1->LF1_BICO)))
	SB1->(DbSetorder(1))
	If SB1->(DbSeek(xFilial("SB1")+LF1->LF1_PRODUT))
		@nLin,071 PSAY SUBSTR(SB1->B1_DESC,1,15)
	Endif
	@nLin,086 PSAY LF1->LF1_ABERT  Picture "@E 999,999,999,999.999"
	@nLin,106 PSAY LF1->LF1_ENTRAD Picture "@E 999,999,999.999"
	@nLin,122 PSAY LF1->LF1_VENDAS Picture "@E 999,999,999.9999"
	@nLin,140 PSAY LF1->LF1_AFERIC Picture "@E 999.999"
	@nLin,148 PSAY LF1->LF1_ACUMUL Picture "@E 999,999,999,999.999"
	@nLin,168 PSAY LF1->LF1_PERDA  Picture "@E 9,999.999"
	@nLin,178 PSAY LF1->LF1_GANHOS Picture "@E 9,999.999"
	@nLin,188 PSAY LF1->LF1_ESTFEC Picture "@E 999,999,999,999.999"
	nLin := nLin + 1
	
	// Acumuladores
	_cPRODUT  := LF1->LF1_PRODUT // Produto
	_nABERT   := LF1->LF1_ABERT  // Estoque de Abertura
	_nENTRAD  := LF1->LF1_ENTRAD // Entradas
	_nVENDAS  := LF1->LF1_VENDAS // Vendas
	_nACUMUL  := LF1->LF1_ACUMUL // Acumulado Mes
	_nESTFEC  := LF1->LF1_ESTFEC // Estoque de Fechamento

	
	dbSkip()
	
	
	// Array - Acumulador Dia (1 - Produto, 2 - Abertura, 3- Entradas, 3 - Vendas, 4 - Acumulador Mes, 5 - Fechamento)
	Aadd(aCalDia,{_cPRODUT,_nABERT,_nENTRAD,_nVENDAS,_nACUMUL,_nESTFEC})
	
EndDo

For x:= 1 to Len(aCalDia)
	If (nPos := aScan(aAcumul,{|y|y[1]== aCalDia[x][1]}))!=0
		aAcumul[npos][3] += aCalDia[x][3] // Entradas
		aAcumul[npos][4] += aCalDia[x][4] // Vendas
		aAcumul[npos][5] := aCalDia[x][5] // Acumulado Mes
		aAcumul[npos][6] := aCalDia[x][6] // Fechamento
	Else
		Aadd(aAcumul,aCalDia[x])
	Endif
Next x

//             1         2         3         4         5         6         7         8         9  ;      10        11        12        13        14        15        16        17        18        19        20        21
//   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789
//   DATA     TANQUE                         BICO                           PRODUTO              EST. ABERTURA        ENTRADAS           VENDAS AFERICAO  ACUMULADO MES (R$)    PERDAS    GANHOS     EST. FECHAMENTO"
//   99/99/99 999999999999999999999999999999 999999999999999999999999999999 99999999999999 999.999.999.999,999 999.999.999,999 999,999,999.9999  999,999 999.999.999.999,999 9.999,999 9.999,999 999.999.999.999,999 
//															Resumo por Produto......................................................................................................................................" 				
//                                                          PRODUTO         DESCRICAO            EST. ABERTURA        ENTRADAS           VENDAS           ACUMULADO MES (R$)                         EST. FECHAMENTO  
//											                999999999999999 99999999999999 999,999,999,999.999 999,999,999.999 999,999,999.9999          999,999,999,999.999                     999.999.999.999,999
	

@nLin,000 PSAY Replicate ("_",220)
nLin := nLin + 2
@nLin,055 PSAY STR0009 //"Resumo por Produto......................................................................................................................................" 				
nLin := nLin + 1  

@nLin,055 PSAY STR0010 //"PRODUTO         DESCRICAO            EST. ABERTURA        ENTRADAS           VENDAS           ACUMULADO MES (R$)                         EST. FECHAMENTO"
nLin := nLin + 1
For nI := 1 To Len(aAcumul)
	@nLin,055 PSAY aAcumul[nI,01]        // produto
	@nLin,071 PSAY SUBSTR(Posicione("SB1",1,xFilial("SB1")+ aAcumul[nI,01],"SB1->B1_DESC"),1,15) // descricao
	@nLin,086 PSAY aAcumul[nI,02] Picture "@E 999,999,999,999.999" // abertura
	@nLin,106 PSAY aAcumul[nI,03] Picture "@E 999,999,999.999"     // entradas
	@nLin,122 PSAY aAcumul[nI,04] Picture "@E 999,999,999.9999"    // vendas
	@nLin,148 PSAY aAcumul[nI,05] Picture "@E 999,999,999,999.999"// acumulado mes 
	@nLin,188 PSAY aAcumul[nI,06] Picture "@E 999,999,999,999.999"// fechamento
	nLin := nLin + 1
Next nI

RODA()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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

DbSelectArea("LF1")
DbSetOrder(1)

Return
