#INCLUDE "CALX08.ch"
#INCLUDE "PROTHEUS.ch"  
#INCLUDE "TOPCONN.CH"  


/*
* CALX08.PRW
* ฿฿฿฿฿฿฿฿฿฿
* Pedido de Venda
* 21 de Outubro de 1995
*/

Template Function Calx08()

Local aCores := {	{"!Empty(LAB_BLOQ)"											 ,'BR_AZUL'   },;		//Pedido Bloqueado
					{"Empty(LAB_LIBOK).And.Empty(LAB_NOTA) .And. LAB_CANCEL<>'S'",'ENABLE'    },;		//Pedido em Aberto
					{"(!Empty(LAB_NOTA).Or.LAB_LIBOK=='E') .And. LAB_CANCEL<>'S'",'DISABLE'   },;		//Pedido Encerrado
					{"!Empty(LAB_CANCEL)"										 ,'BR_PRETO'  },;		//Pedido Cancelado
					{"!Empty(LAB_LIBOK).And.Empty(LAB_NOTA).And. LAB_CANCEL<>'S'",'BR_AMARELO'}}	//Pedido Liberado

CHKTEMPLATE("CAL")

Masc_Grade  := GetMv("MV_MASCGRD")
n1          := AT(",",Masc_Grade)
TamP        := Val( Left(Masc_Grade,n1-1) )        //.. Tamanho da Referencia
n2          := AT(",",Substr(Masc_Grade,n1+1) )
Taml        := Val( Substr(Masc_Grade,n1+1,n2-1) ) //.. Tamanho das Linhas
TamC        := Val( Substr(Masc_Grade,n1+n2+1) )   //.. Tamanho das Colunas
ZeroLin     := Replicate("0",TamL)
ZeroCol     := Replicate("0",TamC)
cEstado     := GetMv("MV_ESTADO")

cAliasEnchoice :="LAB"
cAliasGetD     :="LAC"
cLinOk         :="AllwaysTrue()"
cTudOk         :="AllwaysTrue()"
cFieldOk       :="AllwaysTrue()"
cTitulo        :=STR0001 //"P E D I D O   D E   V E N D A "

DbSelectARea("SA1")
DbSelectArea(1)

DbSelectARea("SC6")
DbSelectArea(1)

DbSelectARea("SC5")
DbSelectArea(1)

DbSelectARea("SF4")
DbSelectArea(1)

DbSelectARea("SA3")
DbSelectArea(1)

DbSelectARea("SB1")
DbSelectArea(1)

DbSelectARea("LAC")
DbSelectArea(1)

DbSelectARea("LAB")
DbSelectArea(1)


cQuery1 := "UPDATE " + RetSqlName("LAB")+" SET LAB_LIBOK=C5_LIBEROK,LAB_NOTA=C5_NOTA FROM "
cQuery1 := cQuery1 + RetSqlName("LAB")+" A,"+ RetSqlName("SC5")+" B "
cQuery1 := cQuery1 + "  WHERE LAB_FILIAL ='" +XFILIAL("LAB")+"' AND  "
cQuery1 := cQuery1 + "      C5_FILIAL    ='" +XFILIAL("SC5")+"' AND  "
cQuery1 := cQuery1 + "      LAB_NUM      = C5_NUM AND "
cQuery1 := cQuery1 + "      A.D_E_L_E_T_ <>'*'    AND "
cQuery1 := cQuery1 + "      B.D_E_L_E_T_ <>'*' "
TCSQLExec(cQuery1)


cCadastro := STR0001 //"P E D I D O   D E    V E N D A"
aRotina   := {	{STR0002 , "AXPESQUI"    , 0, 1}, ; //"Pesquisar "
				{STR0003 , 'T_CALX081(2)', 0, 2}, ; //"Visualizar"
				{STR0004 , 'T_CALX081(3)', 0, 3}, ; //"Incluir   "
				{STR0005  , 'T_CALX081(4)', 0, 4}, ; //"Alterar  "
				{STR0006   , 'T_CALX081(5)', 0, 5},; //"Excluir "
				{STR0007     , 'T_CALX081(6)', 0, 4},; //"Copiar"
				{STR0008   , 'T_CALX081(7)', 0, 6},; //"Cancelar"
				{STR0009   , 'T_CALX081(8)', 0, 6},; //"Bloquear"
				{STR0010   , 'T_Calxlegend()', 0, 6}} //"Legenda "

mBrowse(06,01,22,75,"LAB",,,,,,aCores)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCalxLegend  บAutor  ณMicrosiga           บ Data ณ  22/07/04 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template  Function CalxLegend()

BrwLegenda(STR0011,STR0010,{	{"ENABLE"    ,STR0012},; //"Atualizacao de Pedido de Venda"###"Pedido em aberto" //"LEGENDA"
														{"DISABLE"   ,STR0013},; //"Pedido encerrado"
														{"BR_AZUL"   ,STR0014},; //"Pedido Bloqueado"
														{"BR_PRETO"  ,STR0015},; //"Pedido cancelado"
														{"BR_AMARELO",STR0016}}) //"Pedido Liberado"

Return(.T.)