#include "rwmake.ch"

User Function CLP66005()

SetPrvt("NAREA,NINDEX,NRECNO,NCONTA,")

/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNCAO....: CLP66005 | AUTOR.: Felipe Geraldo               |DATA.: 06/12/05  ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRICAO.: Lancamento Padrao 660/005                                         ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ULTIMAS ALTERACOES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRICAO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||10/03/06||Felipe      || Posiciona a tabela SD1 antes de efetuar o seek no SB1 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sava areas abertas                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nArea  := Select()
nIndex := IndexOrd()
nRecno := Recno()
nConta := ""

IF SD1->D1_LOCAL="02"
	nConta := "1160805"
ELSE
	
	// *** Felipe em 10/03/06 *** 
	dbSelectArea("SD1")    
	dbSetOrder(1)
	dbSeek(xFilial("SD1")+SF1->F1_DOC + SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)

	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+SD1->D1_COD)

	nConta := SB1->B1_CONTA
	
ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura areas utilizadas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(Alias(nArea))
dbSetOrder(nIndex)
Go nRecno

Return(nConta)