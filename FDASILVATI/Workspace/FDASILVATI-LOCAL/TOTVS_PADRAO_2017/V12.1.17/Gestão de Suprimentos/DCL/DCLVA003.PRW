#include "protheus.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} DCLVA003()
Manutencao do Cadastro de Motoristas
Adaptação da função TDCVA003
@author Antonio Cordeiro
@since 01/07/2002
@version 1.0
/*/
//-------------------------------------------------------------------
Function DCLVA003()
Local I:=0
Private _aCorCva03:= {}
Private aCor      := {}
Private cCadastro := "Manutencao Cadastro de Motoristas"
Private aRotina   := {	{ "Pesquisar"   ,"AxPesqui",0,1},;
							{ "Visualizar"  ,"AxVisual",0,2},;
							{ "Incluir"     ,"AxInclui",0,3},;
							{ "Alterar"     ,"AxAltera",0,4},;
							{ "Excluir"     ,"AxDeleta",0,5},;
							{ "Item Desacordo","DCLV03ItemDes()"   ,0,6},;
							{ "Legenda"     ,"DCLV03Legenda()"  ,0,7} }

IF GETMV("MV_VISTOMO",.F.,"N") == "S"
   aAdd(_aCorCva03,{"BR_CINZA","Vistoria Vencida","DHB->DHB_DTVIST < DDATABASE .AND. EMPTY(DHB->DHB_ITEMDE) " })
   aAdd(_aCorCva03,{"BR_VERMELHO","Vistoria Pendente","! EMPTY(DHB->DHB_ITEMDE)"})
ENDIF
IF GETMV("MV_BLMOPE",.F.,"N") == "S"
   aAdd(_aCorCva03,{"BR_AZUL","Curso Mope Vencido","DHB->DHB_VENCTO < DDATABASE "})
ENDIF
IF GETMV("MV_BLEXMED",.F.,"N") == "S"
   aAdd(_aCorCva03,{"BR_AMARELO","Ex.Medico Vencido","DHB->DHB_DTVALE < DDATABASE "})
ENDIF
aAdd(_aCorCva03,{"BR_VERDE","Liberado","!EMPTY(DHB_CPFMOT)"})


For I:=1 To LEN(_aCorCva03)
   aAdd(aCor,{ _aCorCva03[I,3],_aCorCva03[I,1] })
NEXT


dbselectarea("DHB")
mBrowse(,,,,"DHB",,,,,,aCor,,)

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
Function DCLV03Legenda()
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
Function DCLV03ItemDes()

Local _aArea  := GetArea()
Local cMarca  := GetMark()
_aRotina := aRotina
Private aRotina := {}

AADD(aRotina,{"Confirma" ,"DCLV03ItConf()" ,0,1})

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
dbSeek(xFilial("SX5")+_Tabela)
While !EOF() .and. SX5->X5_TABELA == _TABELA
	DBSELECTAREA("TRB")
	RECLOCK("TRB",.T.)
	Control :=  alltrim(SX5->X5_CHAVE) + "/"
	If Control $ DHB->DHB_ITEMDE  // Verifica se ja existiam itens marcados na memoria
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

RECLOCK("DHB",.F.)
DHB->DHB_ITEMDE:=_cCod
MSUNLOCK()
// Retornando o Ambiente
aRotina:=_aRotina
RestArea(_aArea)
Return()

//-------------------------------------------------------------------
/*/{Protheus.doc} DCLV03ItConf()
Fecha MarkBrowse
@author jose.eulalio
@since 24/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------
Function DCLV03ItConf()
CloseBrowse()
Return



