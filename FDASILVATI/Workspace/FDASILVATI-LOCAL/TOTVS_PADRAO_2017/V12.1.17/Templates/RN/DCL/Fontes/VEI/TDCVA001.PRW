/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TDCVA001  ³ Autor ³Antonio Cordeiro       ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao do Cadastro de Vistorias                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template Combustiveis Veiculos                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


#include "rwmake.ch"

Template Function TDCVA001()

Private cCadastro := "Manutencao Cadastro de Vistorias"
Private aRotina   := {	{ "Pesquisar"   ,"AxPesqui",0,1},;
{ "Visualizar"  ,"AxVisual",0,2},;
{ "Incluir"     ,"AxInclui",0,3},;
{ "Alterar"     ,"AxAltera",0,4},;
{ "Excluir"     ,"AxDeleta",0,5},;
{ "Item Desacordo","U_DCVA01_ItemDes()" 	,0,6},;
{ "Legenda"     ,"U_DCVA01_Legenda()" 	,0,7} }

Private aCor:= {{"EMPTY(LBW->LBW_ITEMDE) .AND. LBW->LBW_PRXVIS >= DDATABASE .AND.  LBW->LBW_VLAFER >= DDATABASE ","BR_VERDE"},;
{"EMPTY(LBW->LBW_ITEMDE) .AND. LBW->LBW_PRXVIS >= DDATABASE .AND. LBW->LBW_VLAFER < DDATABASE ","BR_AZUL"},;
{"EMPTY(LBW->LBW_ITEMDE) .AND. LBW->LBW_PRXVIS < DDATABASE","BR_AMARELO"},;
{"! EMPTY(LBW->LBW_ITEMDE)","BR_VERMELHO"}}

CHKTEMPLATE("DCLVEI")

dbselectarea("LBW")
mBrowse(,,,,"LBW",,,,,,aCor,,)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³DCVA01_Legenda³ Por: Antonio Cordeiro de Moura      ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DCVA01_Legenda()
Local _aLegenda := {}
aAdd(_aLegenda,{ 'BR_VERDE'   ,"Liberado" })
aAdd(_aLegenda,{ 'BR_AZUL'    ,"Afericao Vencida" })
aAdd(_aLegenda,{ 'BR_AMARELO' ,"Vistoria Vencida" })
aAdd(_aLegenda,{ 'BR_VERMELHO',"Vistoria Pendente" })
BrwLegenda(cCadastro,'Legenda',_aLegenda)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³FISA02_ItemDes³ Por: Antonio Cordeiro de Moura      ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DCVA01_ItemDes()

Local _aArea 		:= GetArea()
Local cMarca  := GetMark()
Local _Tabela := IIF(LBW->LBW_TFRETE=="F","IC","ID")
_aRotina := aRotina
Private aRotina := {}

AADD(aRotina,{"" ,"" ,0,1})

_astru:={}
AADD(_astru,{"RB_OK       ","C",02,0})
AADD(_astru,{"RB_CODIGO   ","C",06,0})
AADD(_astru,{"RB_DESCR    ","C",55,0})
_carq:=Criatrab(_astru,.T.)
Dbusearea(.T.,,_carq,"TRB")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se e Inclusao ou Alteracao                                                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SX5")
dbSetorder(1)
dbSeek(xFilial()+_Tabela)
While !EOF() .and. SX5->X5_TABELA == _TABELA
	DBSELECTAREA("TRB")
	RECLOCK("TRB",.T.)
	Control :=  alltrim(SX5->X5_CHAVE) + "/"
	If Control $ LBW->LBW_ITEMDE  // Verifica se ja existiam itens marcados na memoria
		TRB->RB_OK        := cMarca
	Endif
	TRB->RB_CODIGO    := SX5->X5_CHAVE
	TRB->RB_DESCR     := SX5->X5_DESCRI
	MSUNLOCK()
	dbSelectArea("SX5")
	DBSKIP()
	loop
EndDo

dbSelectArea("TRB")
dbGoTop()
_afields :={}
AADD(_afields,{"RB_OK","","  "})
AADD(_afields,{"RB_CODIGO","","Codigo"})
AADD(_afields,{"RB_DESCR ","","Descricao"})

MarkBrowse("TRB","RB_OK",,_afields,,cMarca)

dbSelectArea("TRB")
dbGoTop()
_cCod:=""
While !Eof()
	If Empty(TRB->RB_OK)
		dbSkip()
		Loop
	Else
		_cCod := _cCod + alltrim(TRB->RB_CODIGO) + "/"
		dbSkip()
		Loop
	Endif
EndDo

DBSELECTAREA("TRB")
DBCLOSEAREA()
FERASE(_CARQ)

RECLOCK("LBW",.F.)
LBW->LBW_ITEMDE:=_cCod
MSUNLOCK()
// Retornando o Ambiente
aRotina:=_aRotina
RestArea(_aArea)
Return()




