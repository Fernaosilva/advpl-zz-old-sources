#include "rwmake.ch"
#include "Topconn.ch"

User Function CRWINVSP()

SetPrvt("CSTRING,WNREL,CDESC,TAMANHO,ARETURN,CPERG")
SetPrvt("NLASTKEY,NOMEPROG,M_PAG,NTIPO,LI,CABEC2")
SetPrvt("CABEC1,TITULO,nTotal")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CRWINVSP ³ Autor ³ Adriano Marion        ³ Data ³ 24/06/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
+±³Descri‡…o ³ Relatorio de Inventario                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Ambientais 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros			 ³
//³ mv_par01             // Prateleira de                        ³
//³ mv_par02             // Prateleira ate                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SB1"
wnrel    := "CRWINVSP"
cDesc    := "Este programa ira imprimir o Relatorio de Inventario."
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1,.T.}
cPerg    :="INVSP3"
nLastKey := 0
nomeprog := "CRWINVSP"
m_pag    := 1
nTipo    := 0
nTotal   := 0
Li       := 61
cabec2   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

pergunte("INVSP3",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

titulo := "Relatorio de Inventario"
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc,"","",.F.)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

nTipo  := Iif(aReturn[4]==1,15,18)

li     := 80
m_pag  := 1
 
RptStatus({|| _ImpRel() },"Imprimindo relatorio inventario...")

set device to screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

Return

Static Function _ImpRel

dbSelectArea("SB1")
DbOrderNickName("B1PRATEL")            
SetRegua(RecCount())
DbSeek(xFilial("SB1") + MV_PAR01,.t.)
Do While !Eof()
	 
	IncRegua("Imprimindo Relatorio...")
	
	If Li > 60
		titulo := "Relatorio de Inventario"
		cabec1   := "   Codigo                                                          Descricao                                        Pratel.  Local    Saldo Atual       Custo Unit.    Custo Total"
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif
	
	If SB1->B1_PRATEL >= MV_PAR01  .AND.  SB1->B1_PRATEL <= MV_PAR02
		DbSelectArea("SB2")
		DbSetOrder(1)
		DbSeek(xFilial("SB2") + SB1->B1_COD)
		Do While !Eof() .and. SB1->B1_COD == SB2->B2_COD
			@Li,001 PSAY SB1->B1_COD
			@Li,017 PSAY SUBSTR(SB1->B1_DESC,1,100)
			@Li,118 PSAY SB1->B1_PRATEL
			@Li,127 PSAY SB2->B2_LOCAL
			@Li,130 PSAY SB2->B2_QATU Picture "@E 999,999,999.999"
			@Li,146 PSAY SB2->B2_CM1 Picture "@E 999,999,999.9999"
			@Li,165 PSAY (SB2->B2_CM1 * SB2->B2_QATU) Picture "@E 999,999,999.9999"
			Li := Li + 1
			nTotal := nTotal + (SB2->B2_CM1 * SB2->B2_QATU)
			DbSelectArea("SB2")
			DbSkip()
		Enddo
	Endif
	DbSelectArea("SB1")
	DbSkip()
Enddo

Li := Li + 2
@Li,010 PSAY "Total ---------->"
@Li,165 PSAY nTotal Picture "@E 999,999,999.9999"

Return