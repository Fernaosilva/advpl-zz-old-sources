#include 'rwmake.ch'
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
± Programa = MT120FIL 													   ±±
±± Autor = Roberto Zaniboni                                                ±±
±± Data = 20/03/2015   													   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao = Rotina que efetua a inclusao de filtro do usuario           ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso = Microboard - COMPRAS                                              ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
User Function MT120FIL
// Altera rotina de impressao

//aRotina[7][2] := "u_RELPEDCOM(1)"
//aRotina[7][1] := "Imp. Portugues"

AADD(aRotina,{"Imp. Pedido","u_RELPEDI",0,2,0})
aAdd(aRotina,{'NFE Import.',"u_Gera_NFE", 0, 4, 0})

Return ""