#INCLUDE "TOTCR07.ch"
#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TOTCR07    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Impressao do carne de parcelas do financiamento proprio  º±±
±±º           º pelo numero do titulo.                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TOTCR07()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


Local cDesc1		:= STR0001 //"REIMPRESSAO DO CARNET"
Local cDesc2    	:= STR0002 //"Este programa tem como objetivo reimprimir"
Local cDesc3		:= STR0003 //"o carnet de parcelas pelo numero do titulo"
Local cPict			:= ""
Local titulo    	:= STR0004 //"REIMPRESSAO DO CARNE"
Local Cabec1    	:= STR0005 //"IMPRESSAO DO CARNE"
Local Cabec2    	:= ""
Local imprime   	:= .T.
Local aOrd 			:= {}     

Private nLinha      	:= 80
Private lEnd		:= .F.
Private lAbortPrint	:= .F.
Private limite      := 80
Private tamanho     := "P"
Private nomeprog    := "TOTCR07" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cPerg       := "OTCR07" //"XCARNE"
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "TOTCR07" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString := "SE1"


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("OTC")

dbSelectArea("SE1")

pergunte(cPerg,.T.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

wnrel := SetPrint(cString,NomeProg,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)
SETPRC(0,0)

If nLastKey == 27
	Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport() })
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  26/09/05   º±±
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

Local nP := 0

dbSelectArea("SE1")
dbSetOrder(1)
dbGoTop()

If dbSeek(xFilial("SE1")+MV_PAR02+MV_PAR01,.T.)// FILIAL + PREFIXO + NUM
	
	SetRegua(RecCount())
	//+--------------------------------------------------------------+
	//¦ Contador de linha                                            ¦
	//+--------------------------------------------------------------+
	nLinha := 1
	nDesloc := 59
	//+--------------------------------------------------------------+
	//¦ Configuracoes iniciais                                       ¦
	//+--------------------------------------------------------------+
	// Utiliza caracter comprimido
	nTipo  := SuperGetMV("MV_NORM")
	
	cPrefixo	:= SE1->E1_PREFIXO
	cNumero	    := SE1->E1_NUM
	cNumCV		:= SE1->E1_LJPEDID
	cCliente	:= SE1->E1_CLIENTE
	cFilPed     := Substr(SE1->E1_LJPEDID,At("-",SE1->E1_LJPEDID)+1,FWSizeFilial())
	nRec		:= Recno()
	nTotParcelas	:= 0
	
	While !Eof() .and. cPrefixo+cNumero+cNumCV+cCliente == SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_LJPEDID+SE1->E1_CLIENTE
		nTotParcelas := nTotParcelas + 1
		dbSkip()
	EndDo
	
	GoTo(nRec)
	
	//+--------------------------------------------------------------+
	//¦ Posiciona no cliente do orcamento atual                      ¦
	//+--------------------------------------------------------------+
	dbSelectArea("SA1")
	dbSeek(xFilial("SA1")+SE1->E1_CLIENTE)
	cCliente := SA1->A1_NOME
	cCodigo  := SA1->A1_COD
	//+--------------------------------------------------------------+
	//¦ Posiciona no vendedor do orcamento atual                     ¦
	//+--------------------------------------------------------------+
	dbSelectArea("SA3")
	dbSeek(xFilial("SA3")+SE1->E1_VEND1)
	cVend := SA3->A3_NREDUZ
	
	//+--------------------------------------------------------------+
	//¦ Imprime as parcelas de pagamento do carne                    ¦
	//+--------------------------------------------------------------+
	// Repete a impressao para cada parcela do orcamento atual
	For nP := 1 to nTotParcelas
		If (AllTrim(SE1->E1_TIPO) == 'FI') .and. (SE1->E1_SALDO <> 0)
			
			@ nLinha  ,15 PSAY STR0006 //"Atendido por:"
			if (AllTrim(SE1->E1_NATUREZ) == 'RENEG')
				@ nLinha  ,42 PSAY STR0007 //"(RENEGOCIADO)"
			endif
			@ nLinha  ,nDesloc+15 PSAY STR0006 //"Atendido por:"
			if (AllTrim(SE1->E1_NATUREZ) == 'RENEG')
				@ nLinha  ,nDesloc+42 PSAY STR0007 //"(RENEGOCIADO)"
			endif
			
			@ nLinha+1,15 PSAY cVend
			@ nLinha+1,nDesloc+15 PSAY cVend
			
			@ nLinha+2,42 PSAY STR0008 + cNumCV //"CV: "
			@ nLinha+2,nDesloc+42 PSAY STR0008 + cNumCV //"CV: "
			
			@ nLinha+3,10 PSAY cCliente
			@ nLinha+3,nDesloc+10 PSAY cCliente
			
			@ nLinha+5,10 PSAY cCodigo
			@ nLinha+5,24 PSAY cFilPed
			@ nLinha+5,35 PSAY  cNumero+cPrefixo
			@ nLinha+5,50 PSAY nP picture "@E 99"
			@ nLinha+5,52 PSAY "/"
			@ nLinha+5,53 PSAY nTotParcela picture "@E 99"
			@ nLinha+5,nDesloc+10 PSAY cCodigo
			@ nLinha+5,nDesloc+24 PSAY cFilPed
			@ nLinha+5,nDesloc+35 PSAY  cNumero+cPrefixo
			@ nLinha+5,nDesloc+50 PSAY nP picture "@E 99"
			@ nLinha+5,nDesloc+52 PSAY "/"
			@ nLinha+5,nDesloc+53 PSAY nTotParcela picture "@E 99"
			
			@ nLinha+7,15 PSAY DTOC(SE1->E1_VENCTO)
			@ nLinha+7,40 PSAY "R$"
			@ nLinha+7,43 PSAY SE1->E1_VALOR picture "@E 9,999.99"
			@ nLinha+7,nDesloc+15 PSAY DTOC(SE1->E1_VENCTO)
			@ nLinha+7,nDesloc+40 PSAY "R$"
			@ nLinha+7,nDesloc+43 PSAY SE1->E1_VALOR picture "@E 9,999.99"
			
			nLinha := nLinha + 16
			resto = nP%2
			// Avanca mais uma linha para cada linha par
			// para compensar o formato do formulario que estah fora do padrao
			if resto == 0
				nLinha := nLinha + 1
			endif
		endif
		dbSelectArea("SE1")
		dbSkip()
	Next
EndIf

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif

DbSelectArea("SE1")
DbCloseArea()

Eject
MS_FLUSH()

Return
