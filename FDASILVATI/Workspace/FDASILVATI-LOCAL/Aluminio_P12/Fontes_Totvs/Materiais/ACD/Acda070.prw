#INCLUDE "Acda070.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ACDA070  ³ Autor ³ Anderson Rodrigues    ³ Data ³ 21/08/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cadastro de Transacoes da Producao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAACD                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template function ACDA070(uPar1,uPar2,uPar3,uPar4,uPar5,uPar6,uPar7,uPar8,uPar9,uPar10)
Return ACDA070(uPar1,uPar2,uPar3,uPar4,uPar5,uPar6,uPar7,uPar8,uPar9,uPar10)

Function ACDA070

PRIVATE cCadastro := STR0001 //"Transacoes da Producao"
PRIVATE aRotina 	:= {;
{ STR0002  , "AxPesqui"    , 0 , 1},; //"Pesquisar"
{ STR0003 , "AxVisual"    , 0 , 2},; //"Visualizar"
{ STR0004    , "ACDA070A"  , 0 , 3},; //"Incluir"
{ STR0005    , "ACDA070A"  , 0 , 4},; //"Alterar"
{ STR0006    , "ACDA070A"  , 0 , 5}} //"Excluir"


CBChkTemplate()
mBrowse( 6, 1, 22, 75, "CBI")
Return


Function ACDA070A(cAlias,nReg,nOpc)
Local lRet
Local cChave
Local cDescri

If nopc == 3
	lRet:= AxInclui(cAlias,nReg,nOpc)
	cChave := CBI->CBI_CODIGO
	cDescri:= CBI->CBI_DESCRI
ElseIf nopc == 4
	lRet:= AxAltera(cAlias,nReg,nOpc)
	cChave := CBI->CBI_CODIGO
	cDescri:= CBI->CBI_DESCRI
ElseIf nopc == 5
	lRet:= AxDeleta(cAlias,nReg,nOpc)
	cChave := CBI->CBI_CODIGO
	cDescri:= CBI->CBI_DESCRI
EndIF

If lRet == 1 .and. nopc == 3 .or. lRet == 1 .and. nopc == 4 .or. lRet == 2 .and. nopc == 5
	SX5->(DbSetOrder(1))
	If SX5->(DbSeek(xFilial("SX5")+"44"+cChave))
		If nOpc == 5
			RecLock("SX5",.F.)
			SX5->(Dbdelete())
			SX5->(MsUnlock())
		Else
			RecLock("SX5",.F.)
			SX5->X5_DESCRI := cDescri
			SX5->X5_DESCSPA:= cDescri
		   SX5->X5_DESCENG:= cDescri
			SX5->(MsUnlock())
		Endif
	Else
		RecLock("SX5",.T.)
		SX5->X5_FILIAL := xFilial("SX5")
		SX5->X5_TABELA := "44"
		SX5->X5_CHAVE  := cChave
		SX5->X5_DESCRI := cDescri
		SX5->X5_DESCSPA:= cDescri
		SX5->X5_DESCENG:= cDescri
		SX5->(MsUnlock())
	Endif
Endif
Return lRet

