#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณNOVO17    บ Autor ณ AP6 IDE            บ Data ณ  23/12/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function MT100GE2

Local aArray:={}

Local aTit :={}

Private lMsErroAuto := .F.

aTit := {{ " ", "TIT01 ", " " , "NF ", .f.}, { " ", "TIT02 ", " " , "NF ", .f.}}

aArray := { "FAT", "NF", "FAT001", "001", CtoD("28/05/2012"), CtoD("28/05/2012"), "0001 ", "01", "", "", "001", 01, aTit , , }

MsExecAuto( { |x,y| FINA290(x,y)},3,aArray,)

If lMsErroAuto

MostraErro()

Else

Alert("Fatura gerada com sucesso")

Endif

/*
- nPosArotina: Define as op็๕es a serem executadas pela rotina automแtica - 3-Selecionar, 4-Cancelar.

- aFAtPag: Array com as informa็๕es para a gera็ใo da fatura. Abaixo do detalhamento das posi็๕es.
[01]	Prefixo
[02]	Tipo
[03]	Numero da Fatura (se o numero estiver em branco obt๊m pelo FINA290)
[04]	Natureza
[05]	Data de
[06]	Data at้
[07]	Fornecedor
[08]	Loja
[09]	Fornecedor para gera็ใo
[10]	Loja do fornecedor para gera็ใo
[11]	Condi็ใo de pagto 
[12]	Moeda
[13]	array com os tํtulos da fatura
[13,1] 		Prefixo
[13,2]		N๚mero
[13,3]		Parcela
[13,4]		Tipo
[13,5]		Tํtulo localizado na gera็ใo de fatura (l๓gico). Iniciar com falso
[14]	Valor de decr้scimo
[15]	Valor de acr้scimo
*/
 

Return