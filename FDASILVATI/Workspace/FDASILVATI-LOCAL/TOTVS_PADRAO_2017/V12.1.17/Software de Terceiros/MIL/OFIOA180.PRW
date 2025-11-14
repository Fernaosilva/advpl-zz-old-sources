 ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 29     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#include "PROTHEUS.CH"
#include "OFIOA180.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ OFIOA180 ³ Autor ³ Emilton Miranda       ³ Data ³ 21/02/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Manutencao no Cadastro de Tecnicos             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OFIOA180()
Private aCampos := {}
Private aRotina := MenuDef()
Private cCadastro := OemToAnsi(STR0006) //Cadastro de Tecnicos
Private aButtons := {}

/////////////////////////////////////////////////////////////////////////////////////////////////////
// Valida se a empresa tem autorizacao para utilizar os modulos de Veiculos, Oficina ou Auto-Peças //
/////////////////////////////////////////////////////////////////////////////////////////////////////
If !AMIIn(11,14,41) .or. !FMX_AMIIn({"OFIOA180"})
	Return()
EndIf

FS_CRIAVAI("VAI") // Cria o VAI igual ao AA1 -> Temporario
DbSelectArea("VAI")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCores := {	{'Empty(VAI->VAI_DATDEM).or. VAI->VAI_DATDEM >= DDATABASE','BR_VERDE'},{'VAI->VAI_DATDEM < DDATABASE','BR_VERMELHO'}}
mBrowse( 6, 1,22,75,"VAI",,,,,,aCores)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ LEGOA180     ³ Autor ³ ANDRE             ³ Data ³ 08/03/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Legenda do browse                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LEGOA180()

Local aLegenda := {{'BR_VERDE'       ,STR0015},; //Tecnico Valido
{'BR_VERMELHO'    ,STR0016}}//Tecnico Demitido

BrwLegenda(cCadastro,STR0014 ,aLegenda) //Legenda

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FS_CRIAVAI ³ Autor ³ Emilton Miranda     ³ Data ³ 21/02/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CRIA TABELA VAI								              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_CRIAVAI(cTip)
Local lRec := .t.
DbSelectArea("VAI")
If cTip == "VAI"
	If VAI->(RecCount()) <= 0
		DbSelectArea("AA1")
		DbSetOrder(0)
		DbGoTop()
		While !Eof()
			DbSelectArea("VAI")
			RecLock("VAI",.t.)
			VAI->VAI_FILIAL := AA1->AA1_FILIAL
			VAI->VAI_CODTEC := AA1->AA1_CODTEC
			VAI->VAI_NOMTEC := AA1->AA1_NOMTEC
			VAI->VAI_FUNCAO := AA1->AA1_FUNCAO
			VAI->VAI_CC     := AA1->AA1_CC
			VAI->VAI_EMAIL  := AA1->AA1_EMAIL
			VAI->VAI_REGIAO := AA1->AA1_REGIAO
			VAI->VAI_EMINFI := AA1->AA1_EMINFI
			VAI->VAI_FUNPRO := AA1->AA1_FUNPRO
			VAI->VAI_LIBOSV := AA1->AA1_LIBOSV
			VAI->VAI_DULTES := AA1->AA1_DULTES
			VAI->VAI_CULTES := AA1->AA1_CULTES
			VAI->VAI_DATUES := AA1->AA1_DATUES
			VAI->VAI_CATUES := AA1->AA1_CATUES
			VAI->VAI_REQPEC := AA1->AA1_REQPEC
			VAI->VAI_DATADM := AA1->AA1_DATADM
			VAI->VAI_DATDEM := AA1->AA1_DATDEM
			VAI->VAI_CODVEN := AA1->AA1_CODVEN
			VAI->VAI_CODUSR := AA1->AA1_CODUSR
			VAI->VAI_NOMUSU := AA1->AA1_NOMUSU
			VAI->VAI_CONTRB := AA1->AA1_CONTRB
			VAI->VAI_TIPVEN := AA1->AA1_TIPVEN
			VAI->VAI_LIBVEI := "0" // Nao
			VAI->VAI_NEGPAG := "0" // Nao
			VAI->VAI_ALTAPO := "0" // Nao
			VAI->VAI_RESVEI := "0" // Nao
			VAI->VAI_BLOQVE := "0" // Sem Permissao
			MsUnlock()
			DbSelectArea("AA1")
			DbSkip()
		EndDo
		DbSelectArea("AA1")
		DbSetOrder(1)
	EndIf
ElseIf cTip $ "INC/ALT" // Inclui / Altera
	lRec := .t.
	DbSelectArea("AA1")
	DbSetOrder(1)
	If DbSeek(VAI->VAI_FILIAL+VAI->VAI_CODTEC)
		lRec := .f.
	EndIf
	RecLock("AA1",lRec)
	AA1->AA1_FILIAL := VAI->VAI_FILIAL
	AA1->AA1_CODTEC := VAI->VAI_CODTEC
	AA1->AA1_NOMTEC := VAI->VAI_NOMTEC
	AA1->AA1_FUNCAO := VAI->VAI_FUNCAO
	AA1->AA1_CC     := VAI->VAI_CC
	AA1->AA1_EMAIL  := VAI->VAI_EMAIL
	AA1->AA1_REGIAO := VAI->VAI_REGIAO
	AA1->AA1_EMINFI := VAI->VAI_EMINFI
	AA1->AA1_FUNPRO := VAI->VAI_FUNPRO
	AA1->AA1_LIBOSV := VAI->VAI_LIBOSV
	AA1->AA1_DULTES := VAI->VAI_DULTES
	AA1->AA1_CULTES := VAI->VAI_CULTES
	AA1->AA1_DATUES := VAI->VAI_DATUES
	AA1->AA1_CATUES := VAI->VAI_CATUES
	AA1->AA1_REQPEC := VAI->VAI_REQPEC
	AA1->AA1_DATADM := VAI->VAI_DATADM
	AA1->AA1_DATDEM := VAI->VAI_DATDEM
	AA1->AA1_CODVEN := VAI->VAI_CODVEN
	AA1->AA1_CODUSR := VAI->VAI_CODUSR
	AA1->AA1_NOMUSU := VAI->VAI_NOMUSU
	AA1->AA1_CONTRB := VAI->VAI_CONTRB
	AA1->AA1_TIPVEN := VAI->VAI_TIPVEN
	MsUnlock()
Else // cTip == CODIGO DO USUARIO
	DbSelectArea("AA1")
	DbSetOrder(1)
	If DbSeek(xFilial("AA1")+cTip)
		RecLock("AA1",.F.,.T.)
		dbdelete()
		MsUnlock()
		WriteSx2("AA1")
	EndIf
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OA180V    ºAutor  ³Fabio               º Data ³  08/30/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Visualiza                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OA180V(cAlias,nReg,nOpc)
If FindFunction("VX005F3RET")
	aButtons := { {"BAIXATIT",{|| M->VAI_NIVRET := VX005F3RET(nOpc,M->VAI_NIVRET) },STR0018} } //Nivel de Retorno
EndIf
CAMPOA180()
AxVisual(cAlias,nReg,nOpc,aCampos,,,,aButtons)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OA180I    ºAutor  ³Fabio               º Data ³  08/30/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OA180I(cAlias,nReg,nOpc)
If FindFunction("VX005F3RET")
	aButtons := { {"BAIXATIT",{|| M->VAI_NIVRET := VX005F3RET(nOpc,M->VAI_NIVRET) },STR0018} } //Nivel de Retorno
EndIf
CAMPOA180()
If AxInclui(cAlias,nReg,nOpc,aCampos,,,"FS_VALTEC('I')",,,aButtons) == 1
	FS_CRIAVAI("INC") // Cria o AA1 partindo do VAI -> Temporario
	FS_GRCONTPROD(VAI->VAI_CODTEC)
EndIf
Return .t.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OA180A    ºAutor  ³Fabio               º Data ³  08/30/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OA180A(cAlias,nReg,nOpc)
If FindFunction("VX005F3RET")
	aButtons := { {"BAIXATIT",{|| M->VAI_NIVRET := VX005F3RET(nOpc,M->VAI_NIVRET) },STR0018} } //Nivel de Retorno
EndIf
CAMPOA180()
If AxAltera(cAlias,nReg,nOpc,aCampos,,,,"FS_VALTEC('A')",,,aButtons) == 1
	FS_CRIAVAI("ALT") // Altera o AA1 partindo do VAI -> Temporario
	FS_GRCONTPROD(VAI->VAI_CODTEC)
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_VALTEC ºAutor  ³Andre Luis Almeida  º Data ³  01/08/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica Chave Primaria                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FS_VALTEC(cTipo)
Local lRet := .t.
Local aSlv := GetArea()
Local nRecVAI := VAI->(RecNo())
Local nQtdVAI := 0 

If !Empty(M->VAI_CC)
	DbSelectArea("CTT")
	DbSetOrder(1)
	if DbSeek( xFilial("CTT") + M->VAI_CC )
		If CTT->CTT_BLOQ == "1"
			Help('   ',1,"CTA_BLOQ")
			Return(.f.)
		Endif
	Else
		Return(.f.)
	Endif
Endif

if ExistBlock("OA180VLD") // Ponto de Entrada retorna TRUE ou FALSE ao clicar em Confirmar.
	if !ExecBlock("OA180VLD",.f.,.f.)
		Return(.f.)
	Endif
Endif

If !Empty(M->VAI_CODTEC)
	If cTipo <> 'A' // Incluir (Diferente de 'A'lterar)
		DbSelectArea("VAI")
		DbSetOrder(1)
		if DbSeek(xFilial("VAI")+M->VAI_CODTEC)
			Aviso(STR0010,M->VAI_CODTEC+" "+STR0010,{STR0009}) //"Tecnico ja existe!!"###"OK"
			lRet := .f.
		Endif
	Else // Alterar
		DbSelectArea("VAI")
		DbSetOrder(1)
		DbSeek(xFilial("VAI")+M->VAI_CODTEC)
		Do While !Eof() .and. xFilial("VAI") == VAI->VAI_FILIAL .and. M->VAI_CODTEC == VAI->VAI_CODTEC
			If nRecVAI # VAI->(RecNo())
				nQtdVAI++
			EndIf
			DbSkip()
		EndDo
		If nQtdVAI > 0
			Aviso(STR0010,M->VAI_CODTEC+" "+STR0010,{STR0009}) //"Tecnico ja existe!!"###"OK"
			lRet := .f.
		EndIf
		DbGoTo(nRecVAI)
	EndIf
	RestArea(aSlv)
ElseIf !Empty(M->VAI_CODUSR)
	If cTipo <> 'A' // Incluir (Diferente de 'A'lterar)
		DbSelectArea("VAI")
		DbSetOrder(4)
		if DbSeek(xFilial("VAI")+M->VAI_CODUSR)
			Aviso(STR0007,STR0008,{STR0009}) //"Usuario ja existe!!"###"Usuario ja esta cadastrado como outro tecnico"###"OK"
			lRet := .f.
		Endif
		DbSelectArea("VAI")
		DbSetOrder(1)
	Else // Alterar
		DbSelectArea("VAI")
		DbSetOrder(4)
		DbSeek(xFilial("VAI")+M->VAI_CODUSR)
		Do While !Eof() .and. xFilial("VAI") == VAI->VAI_FILIAL .and. M->VAI_CODUSR == VAI->VAI_CODUSR
			If nRecVAI # VAI->(RecNo())
				nQtdVAI++
			EndIf
			DbSkip()
		EndDo
		If nQtdVAI > 0
			Aviso(STR0007,STR0008,{STR0009}) //"Usuario ja existe!!"###"Usuario ja esta cadastrado como outro tecnico"###"OK"
			lRet := .f.
		EndIf
		DbSelectArea("VAI")
		DbSetOrder(1)
		DbGoTo(nRecVAI)
	EndIf
	RestArea(aSlv)
EndIf
if VAI->(FieldPos("VAI_TIPTEC")) > 0
	if M->VAI_TIPTEC == "5" .and. M->VAI_FATBAL != "1"
		MsgInfo(STR0017,STR0011)//Usuarios Faturistas devem possuir permissao para faturar venda balcao. O campo sera atualizado automaticamente. # atencao
		M->VAI_FATBAL := "1"
	endif
endif
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OA180E    ºAutor  ³Fabio               º Data ³  08/30/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OA180E(cAlias,nReg,nOpc)
Local aVetValid := {}
Local cCODTEC := VAI->VAI_CODTEC
Aadd(aVetValid, {"VO3", "VO3_PROREQ" , VAI->VAI_CODTEC  , NIL } )
Aadd(aVetValid, {"VO4", 2 , VAI->VAI_CODTEC  , NIL } )
Aadd(aVetValid, {"VOC", 1 , VAI->VAI_CODTEC  , NIL } )
Aadd(aVetValid, {"VOE", 1 , VAI->VAI_CODTEC  , NIL } )
Aadd(aVetValid, {"VOW", 1 , VAI->VAI_CODTEC  , NIL } )
If FG_DELETA( aVetValid )
	If FindFunction("VX005F3RET")
		M->VAI_NIVRET := VAI->VAI_NIVRET
		aButtons := { {"BAIXATIT",{|| M->VAI_NIVRET := VX005F3RET(nOpc,M->VAI_NIVRET) },STR0018} } //Nivel de Retorno
	EndIf
	If AxDeleta(cAlias,nReg,nOpc,,,aButtons) == 2
		FS_CRIAVAI(cCODTEC) // Exclui o AA1 partindo do VAI -> Temporario
	EndIf
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CAMPOA180 ºAutor  ³Fabio               º Data ³  08/30/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta aCampos (campos do VAI)                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CAMPOA180()
dbSelectArea("SX3")
dbSetOrder(1)
dbseek("VAI02")
aCampos := {}
do While !eof() .and. x3_arquivo == "VAI"
	If X3USO(x3_usado).and.cNivel>=x3_nivel .And. !( Alltrim(x3_campo) $ [VAI_REGIAO])
		aadd(aCampos,x3_campo)
	EndIf
	DbSkip()
Enddo
DbSelectArea("VAI")
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FS_GRCONTPºAutor  ³Fabio               º Data ³  08/14/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³grava arquivo de controle                                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_GRCONTPROD(cCodPro)
DbSelectArea("VAI")
DbSetOrder(1)
If DbSeek( xFilial("VAI") + cCodPro )
	DbSelectArea("VOF")
	DbSetOrder(2)
	DbSeek( xFilial("VOF") + cCodPro )
	If VAI->VAI_FUNPRO == "1"
		If !Found()
			dbSelectArea("VOF")
			RecLock("VOF",.t.)
			VOF_FILIAL := xFilial("VOF")
			VOF_FUNPRO := cCodPro
			VOF_SITBOX := "D"
			dbSelectArea("VAI")
		EndIf
	Else
		DbSelectArea("VOF")
		Do While !Eof() .And. VOF->VOF_FILIAL == xFilial("VOF") .And. VOF->VOF_FUNPRO == cCodPro
			RecLock("VOF",.F.,.T.)
			dbdelete()
			MsUnlock()
			WriteSx2("VOF")
			DbSelectArea("VOF")
			DbSkip()
		EndDo
	EndIf
EndIf
DbSelectArea("VAI")
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef	ºAutor  ³Fabio               º Data ³  08/14/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Menu						                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MenuDef()
Local aRotina := { { STR0001 ,"AxPesqui", 0 , 1} ,;     // Pesquisar
{ STR0002 ,"OA180V"  , 0 , 2}       ,;  // Visualizar
{ STR0003 ,"OA180I"  , 0 , 3}       ,;  // Incluir
{ STR0004 ,"OA180A"  , 0 , 4}       ,;  // Alterar
{ STR0020 ,"OA180D"  , 0 , 4}       ,;  // Duplicar Registro de Técnico
{ STR0014 ,"LEGOA180", 0, 2 ,0,.f.} ,;  //LEGENDA
{ STR0005 ,"OA180E"  , 0 , 5        }}  // Excluir

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OA180_CPF º Autor ³ RAFAEL GONCALVES   º Data ³  18/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a exixtencia do mesmo CPF no cadastro do VAI        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OA180_CPF()
Local cFilVAI := VAI->VAI_FILIAL
Local nRegVAI := VAI->(Recno())
Local lRet    := .t.
Local nCPF    := 1
M->VAI_CPF := left(M->VAI_CPF+space(11),len(VAI->VAI_CPF))
nCPF := len(M->VAI_CPF)
If ( M->VAI_CPF $ repl("1",nCPF)+"/"+repl("2",nCPF)+"/"+repl("3",nCPF)+"/"+repl("4",nCPF)+"/"+repl("5",nCPF)+"/"+repl("6",nCPF)+"/"+repl("7",nCPF)+"/"+repl("8",nCPF)+"/"+repl("9",nCPF)+"/"+repl("0",nCPF) )
	MsgStop(STR0013,STR0011)
	lRet := .f.
EndIf
If lRet
	DbSelectArea("VAI")
	DbGoTop()
	While !Eof()
		IF (nRegVAI <> VAI->(recno()).or.(Inclui))
			IF ((VAI->VAI_FILIAL == cFilVAI).and.(VAI->VAI_CPF == M->VAI_CPF))
				if !(MsgYesNo(STR0012+chr(13)+chr(10)+chr(13)+chr(10)+VAI->VAI_CODTEC+" - "+VAI->VAI_NOMTEC,STR0011))
					lRet := .F.      
					exit
				Endif
				//MsgStop(STR0012+chr(13)+chr(10)+chr(13)+chr(10)+VAI->VAI_CODTEC+" - "+VAI->VAI_NOMTEC,STR0011)
			endif
		endif
		DbSkip()
	enddo
	DbSelectArea("VAI")
	DbGoTo(nRegVAI)
EndIf
If lRet
	lRet := CGC(M->VAI_CPF)
EndIf
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OA180_USR º Autor ³ RAFAEL GONCALVES   º Data ³  18/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Valida a exixtencia do mesmo codigo usuario no VAI.        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OA180_USR()
Local nQtdeVAI := 0
Local lRet     := .t.
nQtdeVAI := FM_SQL("SELECT COUNT(*) FROM " + RetSQLName("VAI") + " WHERE VAI_FILIAL='"+xFilial("VAI")+"' AND VAI_CODUSR='"+M->VAI_CODUSR+"' AND VAI_CODTEC<>'"+M->VAI_CODTEC+"' AND D_E_L_E_T_ = ' '")

If nQtdeVAI > 0
	lRet := .F.
	MsgAlert(STR0019) // Codigo do Usuario já utilizado
ElseIf PswSeek(M->VAI_CODUSR)
	M->VAI_NOMUSU := PswRet(1)[1][2]
EndIf

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OA180_VLD º Autor ³ Andre Luis Almeida º Data ³  03/12/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacao dos campos ( ReadVar )                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OA180_VLD()
Local lRet := .t.
If ReadVar() == "M->VAI_VTLIAT"
	If !(M->VAI_VTLIAT $ "12")
		M->VAI_VABAON := "0"
	EndIf
EndIf
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³OA180CCTO º Autor ³ Thiago				  º Data ³  23/02/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacao centro de custo.				                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function OA180CCTO()
Local lRetorno := .t.

DbSelectArea("CTT")
DbSetOrder(1)
if DbSeek( xFilial("CTT") + M->VAI_CC )

	If CTT->CTT_BLOQ == "1"
		Help('   ',1,"CTA_BLOQ")
		lRetorno:=.F.
	Endif

Else
	lRetorno:=.F.
Endif

Return(lRetorno)

/*/{Protheus.doc} OA180D
Duplica Cadasdro do Técnico
@author Manoel Filho
@since 23/11/2017
@version undefined
@param
@type function
/*/
Function OA180D(cAlias,nReg,nOpc)

Local oIHelp    := DMS_InterfaceHelper():New()
Local aObjects  := {}
Local nOpcEnc   := 0
Local lOk        := .f.
Local oStrHlp   := DMS_StringHelper():New()
Local oArrHlp   := DMS_ArrayHelper():New()
Local cCampos   := "VAI_CODTEC/VAI_NOMTEC/VAI_CODUSR/VAI_NOMUSU/VAI_EMAIL /VAI_CPF   /VAI_CODVEN/"
Local cCamposAdi:= GetNewPar("MV_MIL0112","")
Local aCamposAdi:= oStrHlp:StrtoKarr2(cCamposAdi, '/')
//
aCamposAdi := oArrHlp:Map(aCamposAdi, {|cCampo| padr(cCampo,10)  })
cCamposAdi := oArrHlp:Join(aCamposAdi, '/')
cCampos    := cCampos+cCamposADI
//
Private oArHelper    := Dms_ArrayHelper():New()
Private oSqlHelper   := Dms_SqlHelper():New()
//
//
DbSelectArea("VAI")
// CABEC será dividido conforme
aDivTela := { ;
	{ "SUPERIOR" ,  80, 120 , .T. , .F. } ,; // Enchoice
	{ "INFERIOR"  , 20, 30 , .T. , .T. } ; // GetDados
}
oOA180DefSize := oIHelp:CreateDefSize(.t., aDivTela)
oOA180DefSize:Process()

oIHelp:SetDefSize(oOA180DefSize)

oOA180Dialog  := oIHelp:CreateDialog(STR0020)
oIHelp:SetDialog(oOA180Dialog) // ACTIVATE
oIHelp:SetOwnerPvt("OA180D")

oIHelp:nOpc := 2
oIHelp:cAlias := cAlias
oIHelp:SetDefSize(oOA180DefSize, "SUPERIOR")
oIHelp:AddMGetTAB("VAI", { {"NAOMOSTRA" , cCampos } } )
RegToMemory("VAI")
oEnchParam1 := oIHelp:CreateMSMGet(.t., { {"VISUALIZA" , .T. } } )

oIHelp:Clean()
oIHelp:nOpc := 3
oIHelp:cAlias := cAlias
oIHelp:SetDefSize(oOA180DefSize, "INFERIOR")
oIHelp:AddHeaderTAB("VAI", { {"MOSTRA" , cCampos } , { "WALKTHRU" , .T. } } )
oGetPecas := oIHelp:CreateNewGetDados("oGetPecas" , { ;
  { "OPERACAO" , GD_INSERT + GD_UPDATE + GD_DELETE       } })
//
ACTIVATE MSDIALOG oOA180Dialog CENTER ON INIT EnchoiceBar(oOA180Dialog,{|| lOk := OA180GrvDup(), oOA180Dialog:End()  },{||lOk := .f. , oOA180Dialog:End()} )
//
Return lOk

Static Function OA180GrvDup()
Local nCntFor := 0

Begin Transaction

DbSelectArea("VAI")

For nCntFor := 1 to Len(oGetPecas:aCols)

	RecLock("VAI",.t.)
	FG_GRAVAR("VAI")
	FG_GRAVAR("VAI",oGetPecas:aCols,oGetPecas:aHeader,nCntFor)
	MsUnlock()
	ConfirmSX8()
	
Next

End Transaction

Return .t.