#INCLUDE "TOTCR02.CH"
#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍËÍÍÍÍÍÍÍÍÍÍ»±±
±±º Programa  º TOTCR02    º Autor º Microsiga         º Data º AGO/2005 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao º Impressao do carne de parcelas do financiamento proprio  º±±
±±º           º ao final da venda.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍÌÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       º Template de Oticas                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TOTCR02()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


Local 	cDesc1      := ""
Local 	cDesc2		:= ""
Local 	cDesc3		:= STR0001 //"IMPRESSAO DO CARNE"
Local 	cPict		:= ""
Local   titulo      := STR0001 //"IMPRESSAO DO CARNE"
Local   Cabec1      := STR0001 //"IMPRESSAO DO CARNE"
Local   Cabec2      := ""
Local   imprime     := .T.
Local 	aOrd := {}

Private nLinha      := 80
Private lEnd		:= .F.
Private lAbortPrint	:= .F.
Private limite      := 80
Private tamanho     := "P"
Private nomeprog    := "TOTCR02" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 18
Private aReturn     := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey    := 0
Private cPerg       := ""
Private cbtxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01

Private wnrel       := "TOTCR02" 
Private cString     := "SL1"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Validacao a Autorizacao de Uso de Template                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CHKTEMPLATE("OTC")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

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

Local nParcela := 0

SetRegua(RecCount())
//+--------------------------------------------------------------+
//¦ Contador de linha                                            ¦
//+--------------------------------------------------------------+
nLinha := 1
nDesloc := 59
//+--------------------------------------------------------------+
//¦ Configuracoes iniciais                                       ¦
//+--------------------------------------------------------------+
// Grava a area atual
aArea := GetArea()

// Utiliza caracter comprimido
nTipo  := GetMV("MV_NORM")

cNumOrc     := SL1->L1_NUM
cCodOS		:= ALLTRIM(SL1->L1_NROPCLI)
cFilPed     := SL1->L1_FILIAL
cSerie		:= SL1->L1_SERIE
cNumero		:= SL1->L1_DOC
nTotParcela := SL1->L1_PARCELA
nEntrada    := SL1->L1_ENTRADA
//+--------------------------------------------------------------+
//¦ Posiciona no cliente do orcamento atual                      ¦
//+--------------------------------------------------------------+
dbSelectArea("SA1")
dbSeek(xFilial("SA1")+SL1->L1_CLIENTE)
cCliente := SA1->A1_NOME
cCodigo  := SA1->A1_COD
//+--------------------------------------------------------------+
//¦ Posiciona no vendedor do orcamento atual                     ¦
//+--------------------------------------------------------------+
dbSelectArea("SA3")
dbSeek(xFilial("SA3")+SL1->L1_VEND)
cVend := SA3->A3_NREDUZ

//+--------------------------------------------------------------+
//¦ Posiciona na primeira parcela   							   ¦
//+--------------------------------------------------------------+
dbSelectArea("SL4")
dbSeek(xFilial("SL4")+cNumOrc)

//+--------------------------------------------------------------+
//¦ Imprime as parcelas de pagamento do carne                    ¦
//+--------------------------------------------------------------+
// Repete a impressao para cada parcela do orcamento atual
For nParcela := 1 to nTotParcela
	If AllTrim(SL4->L4_FORMA) == 'FI'
		@ nLinha  ,15 PSAY STR0002 //"Atendido por:"
		@ nLinha  ,nDesloc+15 PSAY STR0002 //"Atendido por:"
		
		@ nLinha+1,15 PSAY cVend
		@ nLinha+1,nDesloc+15 PSAY cVend
		
		@ nLinha+2,42 PSAY STR0003 + cCodOS+"-"+cFilPed //"OS: "
		@ nLinha+2,nDesloc+42 PSAY STR0003 + cCodOS+"-"+cFilPed //"OS: "
		
		@ nLinha+3,10 PSAY cCliente
		@ nLinha+3,nDesloc+10 PSAY cCliente
		
		
		@ nLinha+5,10 PSAY cCodigo
		@ nLinha+5,24 PSAY cFilPed
		@ nLinha+5,35 PSAY cNumero+cSerie
		@ nLinha+5,50 PSAY nParcela picture "@E 99"
		@ nLinha+5,52 PSAY "/"
		@ nLinha+5,53 PSAY nTotParcela picture "@E 99"
		@ nLinha+5,nDesloc+10 PSAY cCodigo
		@ nLinha+5,nDesloc+24 PSAY cFilPed
		@ nLinha+5,nDesloc+35 PSAY cNumero+cSerie
		@ nLinha+5,nDesloc+50 PSAY nParcela picture "@E 99"
		@ nLinha+5,nDesloc+52 PSAY "/"
		@ nLinha+5,nDesloc+53 PSAY nTotParcela picture "@E 99"
		
		@ nLinha+7,15 PSAY DTOC(SL4->L4_DATA)
		@ nLinha+7,40 PSAY "R$"
		@ nLinha+7,43 PSAY SL4->L4_VALOR picture "@E 9,999.99"
		@ nLinha+7,nDesloc+15 PSAY DTOC(SL4->L4_DATA)
		@ nLinha+7,nDesloc+40 PSAY "R$"
		@ nLinha+7,nDesloc+43 PSAY SL4->L4_VALOR picture "@E 9,999.99"
		nLinha := nLinha + 16
		resto = nParcela%2
		// Avanca mais uma linha para cada linha par
		// para compensar o formato do formulario que estah fora do padrao
		if resto == 0
			nLinha := nLinha + 1
		endif
	endif
	dbSkip()
Next

If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(wnrel)
Endif
Eject

// Restaura a area anterior
RestArea(aArea)

MS_FLUSH()

Return
