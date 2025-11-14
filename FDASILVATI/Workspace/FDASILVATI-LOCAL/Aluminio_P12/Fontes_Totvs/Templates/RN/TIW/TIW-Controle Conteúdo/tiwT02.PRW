#Include "RwMake.Ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ TiwT02   º Autor ³Carlos A. Gomes Jr. º Data ³  17/10/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Tela principal de busca de Aceleradores de Implantacao     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ TIW - Templates de Implantacao Wizard                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function Tiwt02

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private	nOpcoes		:= 1			,;
		cVar		:= Space(80)	,;
		aOpcoes		:= {}

Private	aCodCat		:= {}

aOpcoes	:= TiwVCateg("      ","categorias cadastradas")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Criacao da Interface                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 084,051 To 487,743 Dialog oPrincipal Title OemToAnsi("AISIGA - Aceleradores de Implantação Microsiga")
@ 002,005 To 161,190 Title OemToAnsi(" Aceleradores ")
@ 162,005 To 199,190 Title OemToAnsi(" Busca Inteligente ")
@ 002,193 To 200,336 Title OemToAnsi(" Pacote a ser baixado ")
@ 029,196 To 168,331
@ 078,010 To 155,185
@ 011,009 Radio aOpcoes Var nOpcoes
@ 059,146 BmpButton Type 19 Action TiwPrCat(nOpcoes)
@ 059,012 BmpButton Type 20 Action TiwAnCat(nOpcoes)
@ 172,013 Say OemToAnsi("Digite o que voce procura:") Size 68,8
@ 183,013 Get cVar Size 127,10
@ 174,147 BmpButton Type 15 Action TiwBusca()
@ 010,280 Button OemToAnsi("_Adicionar")	Size 36,16 Action TiwMais()
@ 010,212 Button OemToAnsi("_Remover")		Size 36,16 Action TiwMenos()
@ 175,200 Button OemToAnsi("Gerar _TPL")	Size 36,16 Action TiwTpl()
@ 175,245 Button OemToAnsi("Gerar _Zip")	Size 36,16 Action TiwZip()
@ 175,290 BmpButton Type 2 Action Close(oPrincipal)
Activate Dialog oPrincipal
Return

Static Function TiwBusca
Undercontr()
Return

Static Function TiwPrCat(nOpc)
TiwVCateg(aCodCat[nOpc,1],"próxima categoria")
oPrincipal:Refresh()
Return

Static Function TiwAnCat(nOpc)
TiwVCateg(aCodCat[nOpc,2],"categoria superior")
oPrincipal:Refresh()
Return

Static Function TiwMais
Undercontr()
Return

Static Function TiwMenos
Undercontr()
Return

Static Function TiwTpl
Undercontr()
Return

Static Function TiwZip
Undercontr()
Return

Static Function TiwVCateg(cProxCat,cErro)

Local	aVetorCat

LDJ->(DbSetOrder(2))
If LDJ->(DbSeek(xFilial("LDJ")+cProxCat))
	aVetorCat	:= {}
	aCodCat		:= {}
	Do While !LDJ->(Eof()) .And. cProxCat == LDJ->LDJ_CODSUP
		aAdd(aVetorCat,LDJ->LDJ_DESCR)
		aAdd(aCodCat,{LDJ->LDJ_CODCAT,LDJ->LDJ_CODCAT})
		LDJ->(DbSkip())
	EndDo
Else 
	MsgAlert("Não há categoria "+cErro)
EndIf

Return aVetorCat

Static Function Undercontr
Aviso("Aviso","Esta função está em construção. Breve teremos novidades...",{"Ok"})
Return