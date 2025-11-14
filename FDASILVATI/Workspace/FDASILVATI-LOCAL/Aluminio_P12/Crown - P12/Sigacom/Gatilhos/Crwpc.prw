#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³CRWPC     ³AUTOR: ³Marion                 ³DATA: ³ 11/03/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina para validar Pedido de Compra na Entrada de NF      ³±±
±±³          ³ Disparado por gatilho d1_total                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ SigaEst e SigaCom                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion         ³01/03/06³Tratamento de NF de devolucao somente para    ³±±
±±³               ³        ³Filial Cabreuva                               ³±±
±±³Katia (JMJ)    ³25/10/06³Retirado o bloqueio para recebimento da nota  ³±±
±±³               ³        ³qdo o mesmo ultrapassava 10% chamado 33682    ³±±
±±³Marion         ³17/07/07³Projeto CEMA                                  ³±±
±±³Alberto        ³11/10/07³Nao permitir o campo especie em branco        ³±±
±±³Katia (JMJ)    ³01/02/08³Tratamento para almox. Sucata.                ³±±
±±³Marion         ³27/10/08³Projeto Aruma                                 ³±±
±±³	Luiz Cesar    ³23/02/10³ Projeto CEMA SUL                             ³±±
±±³	Luiz Cesar    ³26/02/10³ Correcao ctipo                               ³±±  
±±³Cristiane      ³14/10/11³ Devolucao de uso e consumo no local 01       ³±±  
±±³Alex Borges    ³21/05/15³ Chamado 322612. Permitir CFOP de Devolução   ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function CRWPC()

// Luiz Cesar - 23/02/2010 - Parametro para individualizar filiais que produzem latas
Local _cFilLata := GetMv("CE_FILLATA")

SetPrvt("cRet,nCRWCont,nCRWPedido,cPedido,nCRWCfop,ncfop, nCRWItemPC,cItemPC,nCRWQuant,nQuantNF,cStatus")

aAreaAnt := {}
aAreaAnt := GetArea()
cRet := ""
cStatus := .t.

For nCRWCont := 1 to Len(aHeader)
    If AllTrim(aHeader[nCRWCont][2]) == "D1_PEDIDO"
       nCRWPedido := nCRWCont
    Endif 
    If AllTrim(aHeader[nCRWCont][2]) == "D1_CF"
       nCRWCfop := nCRWCont
    Endif 
    If AllTrim(aHeader[nCRWCont][2]) == "D1_ITEMPC"
       nCRWItemPC := nCRWCont
    Endif 
    If AllTrim(aHeader[nCRWCont][2]) == "D1_QUANT"
       nCRWQuant := nCRWCont
    Endif
    If AllTrim(aHeader[nCRWCont][2]) == "D1_LOCAL"
       _nLocal := nCRWCont
    Endif
Next

cPedido  := aCols[n,nCRWPedido] 
ncfop    := aCols[n,nCRWCfop] 
cItemPC  := aCols[n,nCRWItemPC] 
nQuantNF := aCols[n,nCRWQuant]
_cLocal  := aCols[n,_nLocal]

dbSelectArea("SF4")
dbSetOrder(1)

IF SF4->F4_CRWEND == "N" .and. Empty(cPedido) .and. FunName() == "MATA103"
   Alert("Este TES exige Pedido de Compra. Favor informar-lo.")
   cStatus := .f.	
Endif

// Luiz Cesar - 26/02/2010 - Projeto CEMA SUL criado parametro para individualizar filiais que produzem latas 
// Cristiane - 14/10/2011 - Permitir o local 01 para mat.uso e consumo(cf 1202). 
If SM0->M0_CODIGO+SM0->M0_CODFIL $ _cFilLata  .and. cTipo == "D" .and. SF4->F4_ESTOQUE == "S" .and. _cLocal <> '40' .AND. SUBSTR(ncfop,2,3)<>"202"
  
//--------------------------------
	//Alex Borges - 21/05/15 -  Chamado 322612
    //Ajuste solicitado pela Eniluce.
	If SUBSTR(ncfop,2,3) <> "949"
		Alert("Nota de DEVOLUCAO nao deve atualizar estoque. Favor verificar.")
	    cStatus := .f.
	EndIf		
Endif   

*-------------------------------------------*
* Alberto em 11/07/07 -                          *
*-------------------------------------------*
IF empty(cEspecie)
   Alert("Informe a especie da nf.")
   cStatus := .f.	
Endif
*-------------------------------------------*


If cStatus
   cRet := "X"
Else   
   cRet := ""
Endif

RestArea(aAreaAnt)

Return(cRet)