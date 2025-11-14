/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TDCVA003  ³ Autor ³Antonio Cordeiro       ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao do Cadastro de Motoristas                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Template Combustiveis Veiculos                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


#include "rwmake.ch"

Template Function TDCVA003()
Local I:=0
Private _aCorCva03:= {}
Private aCor      := {}
Private cCadastro := "Manutencao Cadastro de Motoristas"
Private aRotina   := {	{ "Pesquisar"   ,"AxPesqui",0,1},;
{ "Visualizar"  ,"AxVisual",0,2},;
{ "Incluir"     ,"AxInclui",0,3},;
{ "Alterar"     ,"AxAltera",0,4},;
{ "Excluir"     ,"AxDeleta",0,5},;
{ "Item Desacordo","U_DCVA03_ItemDes()"   ,0,6},;
{ "Legenda"     ,"U_DCVA03_Legenda()"  ,0,7} }
CHKTEMPLATE("DCLVEI")
/*/
IF GETMV("MV_T_MOPE")=="S"
   aAdd(_aCorCva03,{"BR_AZUL","Curso Mope Vencido","EMPTY(LBY->LBY_ITEMDE) .AND. LBY->LBY_DTVIST >= DDATABASE .AND.  LBY->LBY_VENCTO < DDATABASE "})
ENDIF
IF GETMV("MV_T_EXMED")=="S"
   aAdd(_aCorCva03,{"BR_AMARELO","Ex.Medico Vencido","EMPTY(LBY->LBY_ITEMDE) .AND. LBY->LBY_DTVIST >= DDATABASE .AND.  LBY->LBY_DTVALE < DDATABASE "})
ENDIF
IF GETMV("MV_T_VISTO")=="S"
   aAdd(_aCorCva03,{"BR_CINZA","Vistoria Vencida","EMPTY(LBY->LBY_ITEMDE) .AND. LBY->LBY_DTVIST < DDATABASE"})
   aAdd(_aCorCva03,{"BR_VERMELHO","Vistoria Pendente","! EMPTY(LBY->LBY_ITEMDE)"})
ENDIF
aAdd(_aCorCva03,{"BR_VERDE","Liberado","!EMPTY(LBY_CPF)"})
/*/
IF GETMV("MV_T_VISTO")=="S"
   aAdd(_aCorCva03,{"BR_CINZA","Vistoria Vencida","LBY->LBY_DTVIST < DDATABASE .AND. EMPTY(LBY->LBY_ITEMDE) " })
   aAdd(_aCorCva03,{"BR_VERMELHO","Vistoria Pendente","! EMPTY(LBY->LBY_ITEMDE)"})
ENDIF
IF GETMV("MV_T_MOPE")=="S"
   aAdd(_aCorCva03,{"BR_AZUL","Curso Mope Vencido","LBY->LBY_VENCTO < DDATABASE "})
ENDIF
IF GETMV("MV_T_EXMED")=="S"
   aAdd(_aCorCva03,{"BR_AMARELO","Ex.Medico Vencido","LBY->LBY_DTVALE < DDATABASE "})
ENDIF
aAdd(_aCorCva03,{"BR_VERDE","Liberado","!EMPTY(LBY_CPF)"})


For I:=1 To LEN(_aCorCva03)
   aAdd(aCor,{ _aCorCva03[I,3],_aCorCva03[I,1] })
NEXT


dbselectarea("LBY")
mBrowse(,,,,"LBY",,,,,,aCor,,)

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³DCVA03_Legenda³ Por: Antonio Cordeiro de Moura      ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DCVA03_Legenda()
Local _aLegenda := {}
Local I:=0
FOR I:=1 TO LEN(_aCorCva03)
   aAdd(_aLegenda,{ _aCorCva03[I,1],_aCorCva03[I,2] })
NEXT
BrwLegenda(cCadastro,'Legenda',_aLegenda)
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao³DCVA03_ItemDes³ Por: Antonio Cordeiro de Moura      ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function DCVA03_ItemDes()

Local _aArea  := GetArea()
Local cMarca  := GetMark()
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
_Tabela:="IE"
dbSelectArea("SX5")
dbSetorder(1)
dbSeek(xFilial()+_Tabela)
While !EOF() .and. SX5->X5_TABELA == _TABELA
	DBSELECTAREA("TRB")
	RECLOCK("TRB",.T.)
	Control :=  alltrim(SX5->X5_CHAVE) + "/"
	If Control $ LBY->LBY_ITEMDE  // Verifica se ja existiam itens marcados na memoria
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

RECLOCK("LBY",.F.)
LBY->LBY_ITEMDE:=_cCod
MSUNLOCK()
// Retornando o Ambiente
aRotina:=_aRotina
RestArea(_aArea)
Return()




