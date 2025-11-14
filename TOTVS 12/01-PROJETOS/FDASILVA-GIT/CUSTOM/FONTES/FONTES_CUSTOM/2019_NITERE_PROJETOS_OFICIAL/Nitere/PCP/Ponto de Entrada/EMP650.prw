#INCLUDE "rwmake.ch"
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Programa : EMP650													   ±±
±± Autor	: Roberto - RPO Solucoe										   ±±
±± Data		: 30/05/16   												   ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Descricao: Ponto de entrada para alterar o armazem dos empenhos         ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±± Uso		: PCP - Nitere                                                 ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                       
User Function EMP650
Local aArea		:= GetArea()
local c_OP		:= sc2->(c2_num+c2_item)
local cSeq		:= sc2->c2_sequen
local cCC		:= ''

dbselectarea('SC2')
dbsetorder(1)  // filial + OP + item + sequencia
dbseek(xfilial('SC2')+c_OP+'001')
cCC		:= sc2->c2_cc

dbseek(xfilial('SC2')+c_OP+cSeq)
if empty(sc2->c2_cc)
	reclock('SC2',.f.)
		sc2->c2_cc	:= cCC
	msunlock()
endif

restarea(aArea)
Return