#INCLUDE "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCROA030   บAutor  ณCarlos A. Gomes Jr. บ Data ณ  06/23/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela de liberacao de cotacoes bloqueadas.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณProjeto FS_44783 - PLT 07                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function CROA030

Local cQuery  := ""
Local cFilSC8 := ""
Local cAprovs := U_LisAprSC(__USERID)

*--------------------------------------------------------------* 
* Alterado por Valdir Faria - Inntecnet - 30/11/2007 *
* Adequar a funcao u_lisparsc
*--------------------------------------------------------------*

Private cCadastro := "Cota็๕es bloqueadas do usuแrio."
Private aRotina   := {	{"Pesquisar","AxPesqui",0,1} ,;
						{"Aprova"   ,"U_AprovCot",0,2} }
Private cString   := "SC8"

If Empty(cAprovs)
	MsgAlert('Usuแrio sem autoriza็ใo para aprovar cota็๕es.')
	Return
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta query para filtro do Browse.                      ณ
//ณO retorno ้ o RecNo dos registros do SC8 que deverao serณ
//ณtratados.                                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cAprovs := "'"+StrTran(cAprovs,"/","','")+"'"

cQuery := "SELECT SC8.R_E_C_N_O_ SC8RECNO "
cQuery += "FROM "+RetSqlName("SC8")+" SC8 "
cQuery += "INNER JOIN "+RetSqlName("SC1")+" SC1 ON "
cQuery += "SC1.C1_NUM  = SC8.C8_NUMSC AND "
cQuery += "SC1.C1_ITEM = SC8.C8_ITEMSC "
cQuery += "INNER JOIN "+RetSqlName("CTT")+" CTT ON "
cQuery += "CTT.CTT_CUSTO = SC1.C1_CC "
cQuery += "Where "
cQuery += "SC8.C8_APROV  <> 'L' AND "
cQuery += "SC8.C8_NUMPED  = ' ' AND "
cQuery += "CTT.CTT_USUAPR IN ("+cAprovs+") AND "
cQuery += "SC8.C8_FILIAL  = '"+xFilial("SC8")+"' AND "
cQuery += "SC8.D_E_L_E_T_ = ' ' AND "
cQuery += "SC1.C1_FILIAL  = '"+xFilial("SC1")+"' AND "
cQuery += "SC1.D_E_L_E_T_ = ' ' AND "
cQuery += "CTT.CTT_FILIAL  = '"+xFilial("CTT")+"' AND "
cQuery += "CTT.D_E_L_E_T_ = ' '"

cQuery := ChangeQuery(cQuery)

cFilSC8   := "R_E_C_N_O_ IN (" + cQuery + ")"

dbSelectArea(cString)
dbSetOrder(1)

mBrowse( 6,1,22,75,cString,,,,,,,,,,,,,,cFilSC8)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAprovCot  บAutor  ณCarlos A. Gomes Jr. บ Data ณ  06/26/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณExibe a cota็ใo e em caso de confirmado (botao OK) grava    บฑฑ
ฑฑบ          ณcomo liberada.                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function AprovCot(cAlias,nRecno,nOpc)
Local cNum := SC8->C8_NUM
                                              


nOpc := Aviso( "Aprova็ใo da Cota็ใo", "Confirma aprova็ใo?", { "Todos","Item","Cancelar" }, 3 ) 	

If nOpc == 1
	While !EOF() .And. C8_FILIAL == xFilial("SC8") .And. C8_NUM == cNum
		RecLock("SC8",.F.)
		SC8->C8_APROV := "L"
		MsUnLock()
		dbSkip()
	End
	MsgAlert("Todos os itens da cota็ใo foram aprovados!")
ElseIf nOpc == 2
	RecLock("SC8",.F.)
	SC8->C8_APROV := "L"
	MsUnLock()
	MsgAlert("Item da cota็ใo aprovado!")
EndIf		


Return