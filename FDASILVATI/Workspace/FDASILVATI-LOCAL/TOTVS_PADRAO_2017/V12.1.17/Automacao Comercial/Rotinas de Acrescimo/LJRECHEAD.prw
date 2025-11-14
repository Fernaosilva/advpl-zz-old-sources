#include "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJRECHEAD บAutor  ณAndrea Farias       บ Data ณ  02/15/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPermite ordenar os campos exibidos na tela de recebimentos  บฑฑ
ฑฑบ          ณde acordo com o modelo do cliente.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FRONT LOJA - RECEBIMENTOS                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function LJRECHEAD()

Local aRet		:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRetornar a descricao, posicao e picture dos campos no aheader.    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd(aRet,{" "					, 1,	"@!" })
AAdd(aRet,{"Contrato"			, 12,	"@!" })
AAdd(aRet,{"Tํtulo"	   			, 3, 	"@!" })
AAdd(aRet,{"Parcela"			, 4, 	"@!" })
AAdd(aRet,{"Tipo"				, 11, 	"@!" })
AAdd(aRet,{"Vencimento"			, 5, 	"@!" })
AAdd(aRet,{"Valor a Receber"	, 10, 	PesqPict("SE1", "E1_VALOR"	, 13)})
AAdd(aRet,{"Valor sem Acres"	, 6, 	PesqPict("SE1", "E1_VALOR"	, 13)})
AAdd(aRet,{"Multa"				, 7, 	PesqPict("SE1", "E1_MULTA"	, 13)})
AAdd(aRet,{"Juros"				, 8, 	PesqPict("SE1", "E1_JUROS"	, 13)})
AAdd(aRet,{"Desconto"  			, 9, 	PesqPict("SE1", "E1_DESCONT", 13)})
AAdd(aRet,{"Prefixo"			, 2,	"@!" })

Return(aRet)