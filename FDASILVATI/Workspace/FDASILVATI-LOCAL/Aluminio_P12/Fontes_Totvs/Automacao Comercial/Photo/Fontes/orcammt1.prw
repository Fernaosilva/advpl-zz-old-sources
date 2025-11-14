#include "PROTHEUS.CH"
#include "FILEIO.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ORCAMMT1  ºAutor  ³ Marcelo Hruschka   º Data ³  07/05/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao do orcamento no microterminal, de acordo com a   º±±
±±º          ³ solicitacao do cliente: 10326 - Foto Legal                 º±±
±±º          ³ A tabela SL1 devera estar posicionada no orcamento         º±±
±±º          ³ Para definir a quantidade de colunas: MV_MICTORQ Padrao 40 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

Modelo a ser impresso:

0123456789012345678901234567890123456789

            CONTROLE INTERNO
        *** SEM VALOR FISCAL ***
        
           Orcamento:  XXXXXX
            
Emissao  : XX/XX/XX, XX:XXh
Vendedor : 999999 XXXXXXXXXXXXXXXXXXXXXX
Cliente  : 999999/99 XXXXXXXXXXXXXXXXXXX

   Valor do Orcamento:   $ 999.999,99
   Quantida de Itens :         999,99
   
               *  *  *  *

0123456789012345678901234567890123456789

*/

Function OrcamMT1()

Local _cImpInicial := Alltrim(GetNewPar("MV_MICTINI",""))	//Comando inicial para habilitar autenticacao
Local _cImpFinal 	 := Alltrim(GetNewPar("MV_MICTFIM",""))	//Comando final para desabilitar autenticacao
Local _nColunas 	 := GetNewPar("MV_MICTORQ",40)
Local _aImprime    := {} 
Local _nI

// Envia comando de impressao
If GetNewPar("MV_MICTPIM","PARALELA") $ "PARALELA"
	TerPBegin(,"P",10)
Else
	TerPBegin(,"S",10)
Endif      

DbSelectArea("SA3")
DbSetOrder(1)
DbSeek(_xSA3+SL1->L1_VEND)

DbSelectArea("SA1")
DbSetOrder(1)
DbSeek(_xSA1+SL1->L1_CLIENTE+SL1->L1_LOJA)

_nValor := 0
_nQtdIt := 0

DbSelectArea("SL2")
DbSetOrder(1)
DbSeek(_xSL2+SL1->L1_NUM)
While !SL2->(Eof()) .And. SL2->L2_FILIAL == _xSL2 .And. SL2->L2_NUM == SL1->L1_NUM
   _nQtdIt++
   _nValor+=SL2->L2_VLRITEM
   SL2->(DbSkip())
End

// Define linha de impressao
AADD(_aImprime,"")
AADD(_aImprime,PADC("CONTROLE INTERNO",_nColunas))
AADD(_aImprime,PADC("*** SEM VALOR FISCAL ***",_nColunas))
AADD(_aImprime,"")
AADD(_aImprime,PADC("Orcamento:  " + SL1->L1_NUM,_nColunas))
AADD(_aImprime,"")
AADD(_aImprime,"Emissao  : " + DTOC(SL1->L1_EMISSAO) + ", " + Substr(Time(),1,5) + "h")
AADD(_aImprime,"Vendedor : " + SL1->L1_VEND + " " + SA3->A3_NREDUZ)
AADD(_aImprime,Substr("Cliente  : " + SL1->L1_CLIENTE + "/" + SL1->L1_LOJA + " " + SA1->A1_NREDUZ,1,_nColunas))
AADD(_aImprime,"")
AADD(_aImprime,PADC("Valor do Orcamento :   $ " + TransForm(_nValor,"@E 999,999.99"),_nColunas))
AADD(_aImprime,PADC("Quantidade Itens   :            " + TransForm(_nQtdIt,"@E 999"),_nColunas))
AADD(_aImprime,"")   
AADD(_aImprime,PADC("*  *  *  *",_nColunas))
AADD(_aImprime,"")   
AADD(_aImprime,"")   
AADD(_aImprime,"")   
AADD(_aImprime,"")   
AADD(_aImprime,"")   
AADD(_aImprime,"")   
AADD(_aImprime,"")   
AADD(_aImprime,"")   

For _nI := 1 To Len(_aImprime)
    _cString := _aImprime[_nI]
    TerPrint(IIF(EMPTY(_cImpInicial),"",&(_cImpInicial))+_cString+IIF(EMPTY(_cImpFinal),"",&(_cImpFinal)))
Next

// Finaliza impressao
TerPEnd()

Return
