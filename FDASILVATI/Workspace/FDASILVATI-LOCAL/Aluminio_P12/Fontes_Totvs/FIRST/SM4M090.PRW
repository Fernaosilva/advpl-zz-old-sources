#include "Protheus.ch" 
#include "sdic.ch"
#include "SM4M090.ch"

Static lIsInParc := .F.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     ³ SM4M090  ³ Autor ³ Daniel Matos          ³ Data ³ 25-06-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ Programa de faturamento múltiplo/parcial do pedido de venda  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ First                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM4M090(cCodPes,cTipNot)
Local cNomCli:=""
Local cSerie:=""
Local cNumero:=""
Local lRetGrv:=.T.
Local lValida := .F.
Local lArqBala := ALLTRIM(GETMV("MV_ARQBALA")) != ""
Local aList
Local aList2
Local bLinha := pedLine(lArqBala)
Private lValVol := .F.                                                             
Private aArqPed := {}    
Private aRelImp:=MaFisRelImp("MT100",{"SC5","SC6"})
Private aHeader090:={}
Private aCols090:={}
Private cDesTip:="",cTipo:=""
Private lChkBack := .T., lChkRest := .F.
Private oDlg, oGetDados
Private oChkBack, oChkRest
Private oOk := LoadBitMap(GetResources(), "LBTIK")
Private oNo := LoadBitMap(GetResources(), "LBNO")
Private aGrvSD2:={}
Private aGrvSF2:={}
Private aGrvSC9:={}
Private aGrvCalc:={}
Private cNomArq:="",cNomArq1:="",cNomArq2:="",cNomArqBck:=""
Private cCodCli:=cCodPes
Private cTipNfs:=cTipNot
Private aGrvSDE    := {}

PRIVATE bRefresh := {|| Nil }
PRIVATE nDel:=0

Pergunte("M4M010",.F.)

Do Case				   
	Case cTipNfs == "1"
		cTipo:="N"
	Case cTipNfs== "2"
		cTipo:="D"
	Case cTipNfs == "3"
		cTipo:="C"
	Case cTipNfs == "4"
		cTipo:="B"		
	Case cTipNfs == "6"
		cTipo:="I"
	Case cTipNfs == "7"
		cTipo:="P"
End

cNomCli:=Left(Posicione("SA1",1,cCodCli,"A1_NOME"),60)

If lArqBala // Caso o usuário utilize importação de balança, apresentar coluna com o ID do pedido.
	aList  := {"", STR0018, STR0008, STR0009, STR0010, STR0011}
	aList2 := {5,35,30,30,30}
Else
	aList  := {"", STR0008, STR0009, STR0010, STR0011}
	aList2 := {5,30,30,30}
EndIf

aArqPed:=FBusPed()

If Len(aArqPed) == 0
	Aviso(STR0001,STR0002,{STR0003})//"ATENÇÃO"###"Não existem Pedidos de Venda para o filtro informado!"###"&Ok"
	Return
EndIf

//Cria arquivo de trabalho
FCriaArq()
//Insere dados no arquivo de trabalho
FGravArq()

//Tela Principal
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
DEFINE FONT oFont NAME "Arial" SIZE 0, -12
DEFINE MSDIALOG oDlg FROM 0,0 TO 440,800 PIXEL TITLE STR0004 //"Pedidos a Faturar"

@ 00,005 TO 18,396 LABEL '' OF oDlg PIXEL //Borda
@ 05,010 SAY STR0005 of oDlg SIZE 150,30 PIXEL FONT oBold //"CLIENTE:"
@ 05,050 SAY cCodCli+" - "+cNomCli of oDlg SIZE 300,30 PIXEL FONT oFont
@ 20,005 TO 200,176 LABEL STR0006 OF oDlg PIXEL //"Marque os Pedidos de Venda a Faturar"
@ 20,180 TO 200,396 LABEL STR0007 OF oDlg PIXEL //"Delete os itens que não serão faturados ou altere suas respectivas quantidades"

//LisBox que conterá os pedidos "canarinhos" status verde e amarelo (em aberto e parcialmente faturado)
oListBox := TWBrowse():New(030,010,160,165,,aList,aList2,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  //"Pedido"###"Emissão"###"Cond.Pag."###"Vendedor"

If Len(aArqPed) > 0

	oListBox:SetArray(aArqPed)
	oListBox:bLine := { || &bLinha}
	oListBox:bLDblClick := { || {aArqPed[oListBox:nAt,1] := !aArqPed[oListBox:nAt,1],FDelGetDados(),SM4M090Car(aArqPed[oListBox:nAt,2]),FPopAcols("SM4M090",aCols090),oGetDados:Refresh(),oListBox:Refresh()}}
	oListBox:bHeaderClick := { || { FRefrMark(),oListBox:Refresh() }}
	oListBox:bChange := { || { oDlg:Refresh(),SM4M090Car(aArqPed[oListBox:nAt,2]),FPopAcols("SM4M090",aCols090),oGetDados:Refresh()}}  
	oListBox:lAutoEdit := .T. 
	oListBox:Refresh()

	//GetDados com os itens referentes aos pedidos listados na ListBox
	M4DLGItens(aArqPed[oListBox:nAT][2])

EndIf

lIsInParc := .T.

DEFINE SBUTTON FROM 205,335 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg
DEFINE SBUTTON FROM 205,365 TYPE 1 ACTION (lRetGrv := ValInadi(cCodPes), Iif(lRetGrv,lRetGrv:=M4M090Grv(@lValida),),Iif(lRetGrv,FGerNf(@cSerie,@cNumero,lValida),),oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTER

lIsInParc := .F.

//Se houver arquivo de trabalho, apaga arquivo e índices referentes
If Select("TRB") > 0
	dbSelectArea("TRB")
	dbCloseArea()

	Ferase(cNomArq+GetDBExtension())
	Ferase(cNomArq1+OrdBagExt())
	Ferase(cNomArq2+OrdBagExt())
EndIf

//Se houver arquivo de trabalho, apaga arquivo
If Select("TRBP") > 0
	dbSelectArea("TRBP")
	dbCloseArea()

	Ferase(cNomArqBck+GetDBExtension())
EndIf

//Limpa arrays
aHeader090:={}
aCols090:={}

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FGerNf    ºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FGerNf(cSerie,cNumero, lValida)
Local lLock:=.F.
Local lRet:=.F.
//Local lContinua := .T.
Local aNotas     := {}
Private lRps := lValida
	
//M4030Dlg("SF2",0,3,aGrvSF2,aGrvSD2,aGrvSC9,"SM4M030",.T.,cSerie,cNumero,,lValida)
M4M010F(cSerie, cNumero, aGrvSF2, aGrvSD2, aGrvSC9,,, aGrvCalc,aGrvSDE, , ,	, , @aNotas)
lRet:=.T.
lLock:=.T.
NfeUtilEnv(aNotas,,,.T.)

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4DLGItensºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ GetDados com os itens referentes ao Pedidos listados na    º±±
±±º          ³ ListBox                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4DLGItens(cAlias,nReg,nOpc)
Local nOpca:=0
Local aCpoEdt:={"C6_QUANT"}

nDel:=0

SM4M090Hea()
DEFINE FONT oFnt NAME "Arial" Size 10,15
oGetDados := MsGetDados():New(30, 186, 195, 390,aHeader090,4,aCpoEdt,,"M4M090LOK()",,,,,,Len(aCols090),,,"M4M090Del()")
oGetDados:aCols:=aCols090
//Ao perder foco chama validação de linha para gravar no arquivo de trabalho
oGetDados:oBrowse:bLOSTFOCUS := {|| M4M090LOK() }
Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM4M090HeaºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria cabeçalho da GetDados                                 º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM4M090Hea()
Local aSaveArea:=GetArea()
Local cFora:="C6_FILIAL/C6_IPI/C6_PICM/C6_ALIQISS/C6_ALIQINS/C6_FRETE/C6_DESPESA/C6_BASIMP1/C6_BASIMP2/C6_BASIMP3/C6_BASIMP4/C6_BASIMP5/C6_BASIMP6/C6_BASIMP7/C6_BASIMP8/C6_BASIMP9/C6_VALIMP1/C6_VALIMP2/C6_VALIMP3/C6_VALIMP4/C6_VALIMP5/C6_VALIMP6/C6_VALIMP7/C6_VALIMP8/C6_VALIMP9/C6_ALQIMP1/C6_ALQIMP2/C6_ALQIMP3/C6_ALQIMP4/C6_ALQIMP5/C6_ALQIMP6/C6_ALQIMP7/C6_ALQIMP8/C6_ALQIMP9/C6_ENTREG/C6_CLASFIS/C6_VALPIS/C6_BASEPIS/C6_ALIQPIS/C6_VALCOF/C6_BASECOF/C6_ALIQCOF/C6_ALIQCSL/C6_BASIMPA/C6_VALIMPA/C6_ALQIMPA/C6_BASIMPB/C6_VALIMPB/C6_ALQIMPB/C6_BASIMPC/C6_VALIMPC/C6_ALQIMPC/C6_BASIMPD/C6_VALIMPD/C6_ALQIMPD/C6_BASIMPE/C6_VALIMPE/C6_ALQIMPE/C6_VALBRUT/C6_BASEDUP/C6_DESCALC/C6_PDESCAL/C6_OUTDESP"//C6_DESCONT/C6_VALDESC"//C6_NFORI/C6_SERIORI/C6_ITEMORI
Local cAlias:="SC6"
PRIVATE nUsado:= 0

dbselectarea("SC6")

aHeader090 := CriaAhead(cAlias,cFora)

RestArea(aSaveArea)
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FRefrMark ºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca e desmarca os itens da lista                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FRefrMark()
Local nxI
dbSelectArea("TRB")
dbSetOrder(1)

For nxI := 1 To Len(aArqPed)
	aArqPed[nxI,1] := !aArqPed[nxI,1]
	dbSeek(aArqPed[nxI,2])
	
	While !Eof() .And. TRB->TRB_NUMPED == aArqPed[nxI,2]
		RecLock("TRB",.F.)
		TRB->TRB_DEL := Iif(aArqPed[nxI,1]==.T.,"1","0")
		MsUnlock()
		dbSkip()
	EndDo
Next
Return(aArqPed)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FBusPed   ºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para buscar os pedidos "canarinhos", verde e        º±±
±±º          ³ amarelo (Em aberto e parcialmente faturados)               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FBusPed()
Local aAreAtu:=GetArea()
Local aAreSC5:={}
Local aRetPed:={}

dbSelectArea("SC5")
aAreSC5:=GetArea()
dbSetOrder(3)
dbSeek(xFilial("SC5")+cCodCli)

While !Eof() .And. SC5->C5_FILIAL == xFilial("SC5") .And. ;
				   SC5->C5_PESSOA == cCodCli
				   
	If SC5->C5_TIPO == cTipNfs .And. SC5->C5_STATUS $ ("1/6")
		AADD(aRetPed,{	.T.,;
						SC5->C5_NUM,;
						SC5->C5_EMISSAO,;
						SC5->C5_COND,;
						SC5->C5_VEND1,;
						SC5->C5_IDTXT})
	EndIf    

	dbSelectArea("SC5")
	dbSkip()
EndDo

RestArea(aAreAtu)
RestArea(aAreSC5)
Return(aRetPed)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM4M090CarºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para carregar arquivo de trabalho no aCols          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function SM4M090Car(cNumPed)
Local aAreAtu:=GetArea()
Local aAreTRB:={}
Local nxI    := 0

aCols090:={}
oGetDados:aCols:={}
oGetDados:Refresh()

dbSelectArea("TRB")
aAreTRB:=GetArea()

dbSetOrder(1)
dbSeek(cNumPed)

While !Eof() .And. TRB->TRB_NUMPED == cNumPed

	nxI++
				   					   
	AADD(aCols090,{	TRB->TRB_CODPROD,;				//[1]
					TRB->TRB_CODUM,;				//[2]					
					TRB->TRB_QUANT,;        		//[3]
					TRB->TRB_PRCUNI,;				//[4]
					TRB->TRB_TOTAL,;        		//[5]
					TRB->TRB_CODCAT,;				//[6]
					TRB->TRB_VALIPI,;				//[7]
					TRB->TRB_VALICM,;				//[8]
					TRB->TRB_TES,;					//[9]
					TRB->TRB_CFOP,;					//[10]
					TRB->TRB_LOCAL,;				//[11]
					TRB->TRB_VALDES,;				//[12]
					TRB->TRB_BASIPI,;				//[13]
					TRB->TRB_BASICM,;				//[14]
					TRB->TRB_ICMRET,;				//[15]
					TRB->TRB_BRICMS,;				//[16]
					TRB->TRB_BASISS,;				//[17]
					TRB->TRB_VALISS,;				//[18]
					TRB->TRB_VALCMP,;				//[19]
					TRB->TRB_NFORI,;				//[20]					
					TRB->TRB_ERIORI,;				//[21]										
					TRB->TRB_TEMORI,;				//[22]
					TRB->TRB_DENTB6,;				//[23]
					TRB->TRB_LOTE,;					//[24]
					TRB->TRB_DTLOTE,;				//[25]
					TRB->TRB_DESCRI,;				//[26]
					TRB->TRB_BASIRR,;				//[27]
					TRB->TRB_VALIRR,;				//[28]
					TRB->TRB_BASINS,;				//[29]
					TRB->TRB_VALINS,;				//[30]
					TRB->TRB_BASCSL,;				//[31]
					TRB->TRB_VALCSL,;				//[32]					
					TRB->TRB_DTFABR,;				//[33]										
					IIF(TRB->TRB_DEL=="0",.T.,.F.),;//[34]
					TRB->TRB_FRETE,;				//[35]
					TRB->TRB_DESPES,;				//[36]
					TRB->TRB_DESCON,;				//[37]
					TRB->TRB_PERDES,;				//[38]	  
					TRB->TRB_PERFUN,;				//[39]	
					TRB->TRB_CTSOC,;				//[40]
					TRB->TRB_COMPRD,;				//[41]
					TRB->TRB_COMCLI,;				//[42]
					TRB->TRB_DTSAID,;				//[43]	
					TRB->TRB_HRSAID,;				//[44]
					TRB->TRB_SEGUM,;				//[45]
					TRB->TRB_QSEGUM,;				//[46]
					TRB->TRB_RGCOMI,;				//[47]								
					_sald("QTD"),;	//[48]
					TRB->TRB_DESCZF,;			//[49]
					TRB->TRB_PEDCLI,;			//[50]
					TRB->TRB_ITPEDC,;			//[51]
					TRB->TRB_OUTDES,;			//[52]
					TRB->TRB_SEGURO;			//[53]
					})
	dbSelectArea("TRB")
	dbSkip()
EndDo
oGetDados:nMax:=len(aCols090)
RestArea(aAreAtu)
RestArea(aAreTRB)
Return

//Retorna o saldo do produto
Static Function _sald(cField)

Local uRet
	Local cProduto	:= TRB->TRB_CODPROD
	Local lUseLote	:= SmUseLote(cProduto) $ "L/F"

M->F2_TIPO  := cTipNfs
M->D2_LOTE := TRB->TRB_LOTE
M->D2_LOCAL := TRB->TRB_LOCAL
M->D2_DTVALID := TRB->TRB_DTLOTE
M->D2_DTFABRI := TRB->TRB_DTFABR

	If EMPTY(TRB->TRB_LOTE) .And. lUseLote
		uRet := SMTrigLote("SD2", cField, cProduto)
ElseIf cField == "LOCAL"
	uRet := M->D2_LOCAL 
ElseIf cField == "LOTE"
	uRet := M->D2_LOTE
ElseIf cField == "VALIDADE"
	uRet := M->D2_DTVALID
ElseIf cField == "FABRICA"					
	uRet := M->D2_DTFABRI
ElseIf cField == "QTD"
	uRet := M4M010Sald(TRB->TRB_CODPROD+TRB->TRB_LOCAL+TRB->TRB_LOTE)
EndIf

Return uRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FCriaArq  ºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para criar arquivo de trabalho                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FCriaArq()
	
Local aStru  := {}
	Local aTamTmp	:= {} //Variavel temporária para atribuição de tamanho e decimais aos campos da estrutura

Aadd( aStru,{ "TRB_NUMPED" ,"C",  6,0})
Aadd( aStru,{ "TRB_CONPAG" ,"C",  3,0})
Aadd( aStru,{ "TRB_TRANSP" ,"C",  6,0})
Aadd( aStru,{ "TRB_TABELA" ,"C",  3,0})
Aadd( aStru,{ "TRB_TPFRET" ,"C",  1,0})
Aadd( aStru,{ "TRB_VEND1"  ,"C",  6,0})
Aadd( aStru,{ "TRB_COMIS1" ,"N",  6,2})
Aadd( aStru,{ "TRB_QTDVOL" ,"N",  6,0})
Aadd( aStru,{ "TRB_PESBRU" ,"N", 12,4})
Aadd( aStru,{ "TRB_PESLIQ" ,"N", 12,4})
Aadd( aStru,{ "TRB_BASDUP" ,"N", 14,2})
Aadd( aStru,{ "TRB_ITEMPV" ,"C",  2,0})
Aadd( aStru,{ "TRB_ITEM"   ,"C",  3,0})
Aadd( aStru,{ "TRB_CODPRO" ,"C", 15,0})
Aadd( aStru,{ "TRB_DESCRI" ,"C",100,0})
Aadd( aStru,{ "TRB_CODUM"  ,"C",  2,0}) 
Aadd( aStru,{ "TRB_QUANT"  ,"N", 14,5})
Aadd( aStru,{ "TRB_PRCUNI" ,"N", 14,5})
Aadd( aStru,{ "TRB_TOTAL"  ,"N", 14,2})
Aadd( aStru,{ "TRB_CODCAT" ,"C", 10,0})
Aadd( aStru,{ "TRB_OPER"   ,"C",  2,0})
Aadd( aStru,{ "TRB_TES"    ,"C",  3,0})
Aadd( aStru,{ "TRB_CFOP"   ,"C",  5,0})
Aadd( aStru,{ "TRB_IPI"    ,"N",  5,2})
Aadd( aStru,{ "TRB_VALIPI" ,"N", 14,2})
Aadd( aStru,{ "TRB_PICM"   ,"N",  5,2})
Aadd( aStru,{ "TRB_LOCAL"  ,"C",  2,0})
Aadd( aStru,{ "TRB_VALICM" ,"N", 14,2})
Aadd( aStru,{ "TRB_VALDES" ,"N", 14,2})
Aadd( aStru,{ "TRB_BASIPI" ,"N", 14,2})
Aadd( aStru,{ "TRB_BASICM" ,"N", 14,2})
Aadd( aStru,{ "TRB_ICMRET" ,"N", 14,2})
Aadd( aStru,{ "TRB_BRICMS" ,"N", 14,2})
Aadd( aStru,{ "TRB_ISS"    ,"N",  5,2})
Aadd( aStru,{ "TRB_BASISS" ,"N", 14,2})
Aadd( aStru,{ "TRB_VALISS" ,"N", 14,2})
Aadd( aStru,{ "TRB_VALCMP" ,"N", 14,2})
Aadd( aStru,{ "TRB_BASIRR" ,"N", 14,2})
Aadd( aStru,{ "TRB_VALIRR" ,"N", 14,2})
Aadd( aStru,{ "TRB_BASCSL" ,"N", 14,2})
Aadd( aStru,{ "TRB_VALCSL" ,"N", 14,2})
Aadd( aStru,{ "TRB_BASINS" ,"N", 14,2})
Aadd( aStru,{ "TRB_VALINS" ,"N", 14,2})
Aadd( aStru,{ "TRB_CLAFIS" ,"C",  3,0})
Aadd( aStru,{ "TRB_DEL"    ,"C",  1,0})
Aadd( aStru,{ "TRB_EMISSA" ,"D",  8,0})
Aadd( aStru,{ "TRB_RATEIO" ,"L",  1,0})
Aadd( aStru,{ "TRB_ESPECI" ,"C",  5,0})
Aadd( aStru,{ "TRB_LANPAD" ,"C",  3,0})
Aadd( aStru,{ "TRB_MENOTA" ,"M",  Len(SC5->C5_MENNOTA),0} )
Aadd( aStru,{ "TRB_MENPD1" ,"C",  3,0})
Aadd( aStru,{ "TRB_MENPD2" ,"C",  3,0})
Aadd( aStru,{ "TRB_MENPD3" ,"C",  3,0})
Aadd( aStru,{ "TRB_MENPD4" ,"C",  3,0})
Aadd( aStru,{ "TRB_MENPD5" ,"C",  3,0})

Aadd( aStru,{ "TRB_TEMORI" ,"C",  2,0})
Aadd( aStru,{ "TRB_ERIORI" ,"C",  3,0})
Aadd( aStru,{ "TRB_NFORI"  ,"C",  Len(SC6->C6_NFORI),0} )
Aadd( aStru,{ "TRB_DENTB6" ,"C",  6,0})

Aadd( aStru,{ "TRB_LOTE"   ,"C", 20,0})
Aadd( aStru,{ "TRB_DTLOTE" ,"D",  8,0})

Aadd( aStru,{ "TRB_ANTT"   ,"C",  20,0})
Aadd( aStru,{ "TRB_PLACA"  ,"C",   8,0})
Aadd( aStru,{ "TRB_UFPLAC" ,"C",   2,0})

Aadd( aStru,{ "TRB_PEMIS1" ,"N",  6,2})
Aadd( aStru,{ "TRB_PBAIX1" ,"N",  6,2})
Aadd( aStru,{ "TRB_COMIS2" ,"N",  6,2})
Aadd( aStru,{ "TRB_VEND2"  ,"C",  6,0})
Aadd( aStru,{ "TRB_PEMIS2" ,"N",  6,2})
Aadd( aStru,{ "TRB_PBAIX2" ,"N",  6,2})
Aadd( aStru,{ "TRB_COMIS3" ,"N",  6,2})
Aadd( aStru,{ "TRB_VEND3"  ,"C",  6,0})
Aadd( aStru,{ "TRB_PEMIS3" ,"N",  6,2})
Aadd( aStru,{ "TRB_PBAIX3" ,"N",  6,2})
Aadd( aStru,{ "TRB_DTFABR" ,"D",  8,0})

Aadd( aStru,{ "TRB_FRETE"  ,"N",  12,2})
Aadd( aStru,{ "TRB_DESPES" ,"N",  12,2})
Aadd( aStru,{ "TRB_DESCON" ,"N",  12,2})
Aadd( aStru,{ "TRB_PERDES" ,"N",  5,2})

Aadd( aStru,{ "TRB_PERFUN" ,"N",  5,2})
Aadd( aStru,{ "TRB_CTSOC" ,"N",  6,2})
Aadd( aStru,{ "TRB_COMPRD" ,"N",  5,2})
Aadd( aStru,{ "TRB_RGCOMI" ,"N",  5,2})

Aadd( aStru,{ "TRB_COMCLI" ,"N",  5,2})

Aadd( aStru,{ "TRB_DTSAID" ,"D",  8,0})
Aadd( aStru,{ "TRB_HRSAID" ,"C",  5,0})
Aadd( aStru,{ "TRB_SEGUM"  ,"C",  2,0})                   
	
	aTamTmp := TamSX3("C6_UNSVEN")                 
	Aadd( aStru,{ "TRB_QSEGUM" ,"N",  aTamTmp[1],aTamTmp[2]})                   
	aTamTmp := {}

Aadd( aStru,{ "TRB_MUNPRE",	"C",  7,0})                   
Aadd( aStru,{ "TRB_DESCMU",	"C",  35,0})                   

Aadd( aStru,{ "TRB_MOEDA",	"C",  1,0})
Aadd( aStru,{ "TRB_VLICSN", "N",  14,2})
Aadd( aStru,{ "TRB_BSICSN", "N",  14,2})
Aadd( aStru,{ "TRB_CSOSN" , "C",  3,0})
Aadd( aStru,{ "TRB_UFEMB"   ,"C",  Len(SC5->C5_UFEMB)  ,0})
Aadd( aStru,{ "TRB_XLOCEM" ,"C",  Len(SC5->C5_XLOCEMB),0})
Aadd( aStru,{ "TRB_NUMVOL" ,"C",  Len(SC5->C5_NUMVOL),0})
Aadd( aStru,{ "TRB_ENDALT" ,"C",  Len(SC5->C5_ENDALT),0})

Aadd( aStru,{ "TRB_PEDCLI" ,"C",  15,0})
Aadd( aStru,{ "TRB_ITPEDC" ,"C",  6,0})

Aadd( aStru,{ "TRB_DESCAL" ,"C",  23,0})
Aadd( aStru,{ "TRB_PDESCA" ,"N",  6,2})
Aadd( aStru,{ "TRB_ESPVOL" ,"C",  20,0})
Aadd( aStru,{ "TRB_CHAVE" ,"C",  20,0})
Aadd( aStru,{ "TRB_DESCZF" ,"N", 14,2})
Aadd( aStru,{ "TRB_INDPRE" ,"C", 1,0})
Aadd( aStru,{ "TRB_RECISS" ,"C", 1,0})
Aadd( aStru,{ "TRB_DRAWEX" ,"C", Len(SC6->C6_DRAWEX),0})
Aadd( aStru,{ "TRB_OUTDES" ,"N",  12,2})
Aadd( aStru,{ "TRB_FORMA" ,"C",  3,0})
Aadd( aStru,{ "TRB_SEGURO" ,"N",  12,2})
Aadd( aStru,{ "TRB_RECOPI" ,"C", Len(SC5->C5_RECOPI),0})

cNomArq  := CriaTrab(aStru,.T.)
cNomArq1 := Subs(cNomArq,1,7)+"A"
cNomArq2 := Subs(cNomArq,1,7)+"B"

DbUseArea(.T.,,cNomArq,"TRB",.F.,.F.)
//Índice 1
IndRegua("TRB",cNomArq1,"TRB_NUMPED+TRB_ITEM",,,OemToAnsi("Indexando Arquivo...")) //"Indexando Arquivo..."
//Índice 2
IndRegua("TRB",cNomArq2,"TRB_CODPRO+TRB_CODCAT+TRB_TES+TRB_LOCAL+TRB_LOTE",,,OemToAnsi("Indexando Arquivo...")) //"Indexando Arquivo..."
dbClearIndex()
dbSetIndex(cNomArq1+OrdBagExt())
dbSetIndex(cNomArq2+OrdBagExt())

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FGravArq  ºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função para gravar arquivo de trabalho                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FGravArq()
Local aAreAtu    :=GetArea()
Local aAreSC5    :={}
Local aAreSC6    :={}
Local aAreaSB1   :={}
Local aAreaSEA   :={}
Local nItem      :=0
Local nXi        :=0

dbSelectArea("SC5")
aAreSC5:=GetArea()
dbSelectArea("SC6")
aAreSC6:=GetArea()
dbSelectArea("SB1")
aAreaSB1 :=GetArea()
dbSelectArea("SEA")
aAreaSEA :=GetArea()

For nXi:=1 To Len(aArqPed)

	dbSelectArea("SEA")
	dbSetOrder(1)
	dbSeek(xFilial("SEA")+aArqPed[nXi][2])

	dbSelectArea("SC5")
	dbSetOrder(1)
	dbSeek(xFilial("SC5")+aArqPed[nXi][2])
			
	dbSelectArea("SC6")
	dbSetOrder(1)
	dbSeek(xFilial("SC6")+aArqPed[nXi][2])
	
	nItem:=0
			
	While !Eof() .And. SC6->C6_FILIAL == xFilial("SC6") .And. ;
					   SC6->C6_NUM == aArqPed[nXi][2]
					   
		If SC6->C6_QUANT == SC6->C6_QTDFAT
			dbSelectArea("SC6")
			dbSkip()										    
			Loop
		EndIf
			
		nItem++	
		SB1->( MsSeek( xFilial("SB1") + SC6->C6_CODPROD ) )
		
		//tabela temporaria usada na montagem da tela de faturamento multiplo/parcial					   
		RecLock("TRB",.T.)
		TRB->TRB_NUMPED := SC6->C6_NUM
		TRB->TRB_FORMA	:= SC5->C5_FORMAPG
		TRB->TRB_CONPAG := SC5->C5_COND
		TRB->TRB_TRANSP := SC5->C5_TRANSP
		TRB->TRB_TABELA := SC5->C5_TABELA
		TRB->TRB_ESPECI := SC5->C5_ESPECIE
		TRB->TRB_TPFRET := SC5->C5_TPFRETE
		TRB->TRB_QTDVOL := SC5->C5_QTDVOL
		TRB->TRB_ESPVOL := SC5->C5_ESPVOL
		TRB->TRB_RECISS := SC5->C5_RECISS
		TRB->TRB_CHAVE  := SC5->C5_FILIAL+SC5->C5_NUM
		If Empty(SB1->B1_PESLIQ)
			TRB->TRB_PESLIQ := SC5->C5_PESLIQ 
		Else
	   		TRB->TRB_PESLIQ := (SC6->C6_QUANT-SC6->C6_QTDFAT)*SB1->B1_PESLIQ
		EndIf
		If Empty(SB1->B1_PESO)			
			TRB->TRB_PESBRU := SC5->C5_PESBRUT
		Else	
	  		TRB->TRB_PESBRU := (SC6->C6_QUANT-SC6->C6_QTDFAT)*SB1->B1_PESO
		EndIf		
		TRB->TRB_BASDUP := SC5->C5_BASEDUP
		TRB->TRB_VEND1  := SC5->C5_VEND1
		TRB->TRB_COMIS1 := SC5->C5_COMIS1
		TRB->TRB_LANPAD := SC5->C5_LANPAD
		TRB->TRB_ITEM   := STRZERO(nItem,3)
		TRB->TRB_ITEMPV := PadL(SC6->C6_ITEM,2,"0")
		TRB->TRB_CODPROD:= SC6->C6_CODPROD
		TRB->TRB_DESCRI := SB1->B1_DESCRI
		TRB->TRB_CODUM  := SC6->C6_CODUM
		TRB->TRB_QUANT  := SC6->C6_QUANT-SC6->C6_QTDFAT
		TRB->TRB_PRCUNI := SmMoedaPV("C6_PRCUNI", SC6->C6_PRCUNI)
		TRB->TRB_TOTAL  := SmMoedaPV("C6_PRCUNI", Round(Round((SC6->C6_QUANT-SC6->C6_QTDFAT),4)*SC6->C6_PRCUNI,2))
		TRB->TRB_TES    := SC6->C6_TES
		TRB->TRB_CODCAT := SC6->C6_CODCAT
		TRB->TRB_CFOP   := SC6->C6_CFOP
		TRB->TRB_IPI    := SC6->C6_IPI
		TRB->TRB_VALIPI := SmMoedaPV("C6_VALIPI", CalcFat090(SC6->C6_VALIPI))
		TRB->TRB_PICM   := SC6->C6_PICM
		TRB->TRB_LOCAL  := SC6->C6_LOCAL
		TRB->TRB_VALICM := SmMoedaPV("C6_VALICM", CalcFat090(SC6->C6_VALICM))
		TRB->TRB_DESCZF := SmMoedaPV("C6_DESCZF", CalcFat090(SC6->C6_DESCZF))
		If SC6->C6_QTDFAT == 0 //Se ja foi faturado parcialmente calcula o desconto de acordo com a quantidade ainda pendente
			TRB->TRB_VALDES := SmMoedaPv("C6_VALDESC", SC6->C6_VALDESC)
		ElseIf Empty(SC6->C6_DESCONT) .And. SC6->C6_VALDESC > 0 
			TRB->TRB_VALDES := SmMoedaPV("C6_VALDESC", Round(Round( ( SC6->C6_QUANT - SC6->C6_QTDFAT ) * SC6->C6_VALDESC,2) / SC6->C6_QUANT,2))
		Else
			TRB->TRB_VALDES := Round(SC6->C6_DESCONT/100*Round( ( SC6->C6_QUANT - SC6->C6_QTDFAT ) *SC6->C6_PRCUNI,2),2)
		EndIf
		TRB->TRB_BASIPI := SmMoedaPV("C6_BASEIPI", CalcFat090(SC6->C6_BASEIPI)) 
		TRB->TRB_BASICM := SmMoedaPV("C6_BASEICM", CalcFat090(SC6->C6_BASEICM))
		TRB->TRB_ICMRET := SmMoedaPV("C6_ICMSRET", CalcFat090(SC6->C6_ICMSRET))
		TRB->TRB_BRICMS := SmMoedaPV("C6_BRICMS", CalcFat090(SC6->C6_BRICMS))
		TRB->TRB_ISS    := SC6->C6_ALIQISS
		TRB->TRB_BASISS := SmMoedaPV("C6_BASEISS", CalcFat090(SC6->C6_BASEISS))
		TRB->TRB_VALISS := SmMoedaPV("C6_VALISS", CalcFat090(SC6->C6_VALISS))
		TRB->TRB_VALCMP := SmMoedaPV("C6_VALCMP", CalcFat090(SC6->C6_VALCMP))
		TRB->TRB_BASIRR := SmMoedaPV("C6_BASEIRR", CalcFat090(SC6->C6_BASEIRR))
		TRB->TRB_VALIRR := SmMoedaPV("C6_VALIRRF", CalcFat090(SC6->C6_VALIRRF))
		TRB->TRB_BASINS := SmMoedaPv("C6_BASEINS", CalcFat090(SC6->C6_BASEINS))
		TRB->TRB_VALINS := SmMoedaPV("C6_VALINS", CalcFat090(SC6->C6_VALINS))
		TRB->TRB_BASCSL := SmMoedaPV("C6_BASECSL", CalcFat090(SC6->C6_BASECSL))
		TRB->TRB_VALCSL := SmMoedaPV("C6_VALCSLL", CalcFat090(SC6->C6_VALCSLL))
		TRB->TRB_CLAFIS := SC6->C6_CLASFIS			                                   			  
		TRB->TRB_NFORI 	:= SC6->C6_NFORI
		TRB->TRB_ERIORI := SC6->C6_SERIORI 
		TRB->TRB_TEMORI := SC6->C6_ITEMORI
		TRB->TRB_DENTB6 := SC6->C6_IDENTB6 			  						
		TRB->TRB_DEL    := "1"
		TRB->TRB_EMISSA := SC5->C5_EMISSAO
		TRB->TRB_RATEIO := FVerRatIte(TRB->TRB_NUMPED,cCodCli,TRB->TRB_EMISSA,Padl(TRB->TRB_ITEMPV, 3, "0"))  //Verifica se possui Rateio
		TRB->TRB_LOTE	:= SC6->C6_LOTE
		TRB->TRB_DTLOTE := SC6->C6_DTVALID
		TRB->TRB_DESCRI := SC6->C6_DESCRI
		TRB->TRB_MENPD1 := SC5->C5_MENPAD1
		TRB->TRB_MENPD2 := SC5->C5_MENPAD2
		TRB->TRB_MENPD3 := SC5->C5_MENPAD3
		TRB->TRB_MENPD4 := SC5->C5_MENPAD4
		TRB->TRB_MENPD5 := SC5->C5_MENPAD5
		TRB->TRB_ANTT   := SC5->C5_CODANTT	
		TRB->TRB_PLACA  := SC5->C5_PLACA
		TRB->TRB_UFPLAC := SC5->C5_UFPLACA
		TRB->TRB_PEMIS1 := SC5->C5_PEMISS1			
		TRB->TRB_PBAIX1 := SC5->C5_PBAIXA1
		TRB->TRB_COMIS2 := SC5->C5_COMIS2			
		TRB->TRB_VEND2  := SC5->C5_VEND2
		TRB->TRB_PEMIS2 := SC5->C5_PEMISS2			
		TRB->TRB_PBAIX2 := SC5->C5_PBAIXA2
		TRB->TRB_COMIS3 := SC5->C5_COMIS3			
		TRB->TRB_VEND3  := SC5->C5_VEND3
		TRB->TRB_PEMIS3 := SC5->C5_PEMISS3			
		TRB->TRB_PBAIX3 := SC5->C5_PBAIXA3
		TRB->TRB_DTFABR := SC6->C6_DTFABRI
		TRB->TRB_FRETE 	:= SmMoedaPV("C6_FRETE", CalcFat090(SC6->C6_FRETE))
		TRB->TRB_DESPES := SmMoedaPV("C6_DESPESA", CalcFat090(SC6->C6_DESPESA))
		TRB->TRB_DESCON := SmMoedaPV("C6_DESCONT", Round(SC6->C6_DESCONT/100* Round( ( SC6->C6_QUANT - SC6->C6_QTDFAT ) *SC6->C6_PRCUNI,2),2))
		TRB->TRB_PERDES := SC6->C6_DESCONT			
		TRB->TRB_PERFUN := SC6->C6_PERFUN			
		TRB->TRB_CTSOC 	:= SmMoedaPV("C6_CONTSOC",(SC6->C6_PERFUN/100)*TRB->TRB_TOTAL)  //SC6->C6_CONTSOC			
		TRB->TRB_COMPRD := SC6->C6_COMISS // Percentual de comissão sobre o produto.
		TRB->TRB_RGCOMI := SC6->C6_RGCOMIS// Percentual de Regra de Comissão sobre o produto.
		TRB->TRB_COMCLI := SC5->C5_COMCLI // Percentual de comissão sobre o cliente.
		TRB->TRB_DTSAID := SC5->C5_DTSAIDA // Data de Saída
		TRB->TRB_HRSAID := SC5->C5_HRSAIDA // Data de Saída
 		TRB->TRB_SEGUM	:= SC6->C6_SEGUM	// Segunda unidade de medida.
		TRB->TRB_QSEGUM	:= SMConvUM(TRB->TRB_CODPROD,TRB->TRB_QUANT,"2") 	// Quandidade na segunda unidade de medida.
		TRB->TRB_MENOTA := SC5->C5_MENNOTA
		TRB->TRB_MUNPRE	:= SC5->C5_MUNPRES   
		TRB->TRB_DESCMU	:= SC5->C5_DESCMUN
		TRB->TRB_MOEDA	:= SEA->EA_MOEDA
		TRB->TRB_VLICSN := SmMoedaPV("C6_VALICSN", SC6->C6_VALICSN)
		TRB->TRB_BSICSN := SmMoedaPV("C6_BASICSN", SC6->C6_BASICSN)
		TRB->TRB_CSOSN  := SC6->C6_CSOSN
		TRB->TRB_UFEMB  := SC5->C5_UFEMB
		TRB->TRB_XLOCEM := SC5->C5_XLOCEMB
		TRB->TRB_NUMVOL := SC5->C5_NUMVOL
		TRB->TRB_ENDALT := SC5->C5_ENDALT
		TRB->TRB_PEDCLI := SC6->C6_PEDCLI  // Pedido de Compra do cliente
		TRB->TRB_ITPEDC := SC6->C6_ITPEDCL // Item do pedido de compra do cliente
		TRB->TRB_PDESCA := SC6->C6_PDESCAL
		TRB->TRB_DESCAL := SC6->C6_DESCALC
		TRB->TRB_OPER    := SC6->C6_OPER
		TRB->TRB_INDPRE := SC5->C5_INDPRES
		TRB->TRB_DRAWEX := SC6->C6_DRAWEX
		TRB->TRB_RECOPI := SC6->C6_RECOPI
		TRB->TRB_OUTDES := SmMoedaPV("C6_OUTDESP", CalcFat090(SC6->C6_OUTDESP)) //Despesas não incidentes
		//Atualizar dados do lote
		TRB->TRB_LOCAL	:= _sald("LOCAL")
		TRB->TRB_LOTE	:= _sald("LOTE")
		TRB->TRB_DTLOTE := _sald("VALIDADE")
		TRB->TRB_DTFABR := _sald("FABRICA")
		TRB->TRB_SEGURO := SmMoedaPV("C6_SEGURO", CalcFat090(SC6->C6_SEGURO)) //Valor do seguro
		MsUnlock()
		
		dbSelectArea("SC6")
		dbSkip()
	EndDo

Next nXi

cNomArqBck:=CriaTrab(,.F.)

//Faço uma cópia da TRB, para posterior consulta no arquivo original
dbSelectArea("TRB")
Copy To &cNomArqBck
dbUseArea(.T.,,cNomArqBck, "TRBP", .F., .F.)
IndRegua("TRBP",cNomArqBck,"TRB_NUMPED+TRB_ITEM",,,OemToAnsi("Indexando Arquivo...")) //"Indexando Arquivo..."

RestArea(aAreAtu)
RestArea(aAreaSB1)
RestArea(aAreSC5)
RestArea(aAreSC6)
RestArea(aAreaSEA)
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M4M090Del ºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função executada no DEL da GetaDados, para atualizar       º±±
±±º          ³ arquivo de trabalho                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M4M090Del()

Local nLinha	:= oGetDados:nAt
Local lDel		:= oGetDados:aCols[nLinha][Len(oGetDados:aHeader)+1]

dbSelectArea("TRB")
dbSetOrder(1)
If dbSeek(aArqPed[oListBox:nAt,2]+StrZero(oGetDados:nAt,3))
	RecLock("TRB",.F.)
		TRB->TRB_DEL := Iif(lDel,"0","1") //Iif(TRB->TRB_DEL=="1","0","1")
	MsUnlock()
	M4M090LOK()
EndIf

Return .T.


Function M4M090LOK()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função executada na validação da linha da GetaDados, para ³
//³ atualizar arquivo de trabalho                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAreaSB1 := SB1->( GetArea() )
Local lRet:=.T.
Local nQtdSC6:=0

Local nPosProd  :=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_CODPROD"})
Local nPosQtde  :=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_QUANT"})
Local nPosQtds  :=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_UNSVEN"})
Local nPosValTot:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_TOTAL"})
Local nPosValIpi:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_VALIPI"})
Local nPosValIcm:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_VALICM"})
Local nPosValDes:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_VALDESC"})
Local nPosBasIpi:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_BASEIPI"})
Local nPosBasIcm:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_BASEICM"})
Local nPosIcmRet:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_ICMSRET"})
Local nPosBriIcm:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_BRICMS"})
Local nPosBasIss:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_BASEISS"})
Local nPosValIss:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_VALISS"})
Local nPosValCmp:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_VALCMP"})
Local nPosBasIrr:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_BASEIRR"})
Local nPosValIrr:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_VALIRRF"})
Local nPosBasIns:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_BASEINS"})
Local nPosValIns:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_VALINS"})
Local nPosBasCsl:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_BASECSL"})
Local nPosValCsl:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_VALCSLL"})
Local nPosItemb6:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_IDENTB6"})
Local nPosNFOri :=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_NFORI"})
Local nPosSerOri:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_SERIORI"})
Local nPosIteOri:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_ITEMORI"})
Local nPosLote	:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_LOTE"})
Local nPosVldLot:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_DTVALID"})
Local nPosDescri:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_DESCRI"})
Local nPosDtFabri:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_DTFABRI"})
Local nPosVlFret:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_FRETE"})
Local nPosVlDesp:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_DESPESA"})
Local nPosVlIcsn:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_VALICSN"})
Local nPosBsIcsn:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_BASICSN"})
Local nPosCSOSN :=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_CSOSN"})
Local nPosPedCli:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_PEDCLI"})
Local nPosItPedC:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_ITPEDCL"})
Local nPosVlODes:=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_OUTDESP"})
Local nPosVlSeg :=Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == "C6_SEGURO"})

SB1->( DbSetOrder(1) )
dbSelectArea("TRBP")
dbSetOrder(1)
If dbSeek(aArqPed[oListBox:nAt,2]+StrZero(oGetDados:nAt,3))
	nQtdSC6:=TRBP->TRB_QUANT
EndIf

dbSelectArea("TRB")
dbSetOrder(1)
dbSeek(aArqPed[oListBox:nAt,2]+StrZero(oGetDados:nAt,3))

If !Eof() .And. TRB->TRB_DEL == "1" .And. oGetDados:aCols[oGetDados:nAt][nPosQtde] < nQtdSC6
	RecLock("TRB",.F.)
		If TRB->TRB_DESCZF > 0
			TRB->TRB_DESCZF := (oGetDados:aCols[oGetDados:nAt][nPosValTot] * TRB->TRB_DESCZF) / TRB->TRB_TOTAL
		EndIf
		If TRB->TRB_VALDES > 0
			TRB->TRB_VALDES := (oGetDados:aCols[oGetDados:nAt][nPosValTot] * TRB->TRB_VALDES) / TRB->TRB_TOTAL 
		EndIf
		If TRB->TRB_FRETE > 0
			TRB->TRB_FRETE := (oGetDados:aCols[oGetDados:nAt][nPosValTot] * TRB->TRB_FRETE) / TRB->TRB_TOTAL
		EndIf
		
		If TRB->TRB_DESPES > 0
			TRB->TRB_DESPES := (oGetDados:aCols[oGetDados:nAt][nPosValTot] * TRB->TRB_DESPES) / TRB->TRB_TOTAL
		EndIf
		
		If TRB->TRB_OUTDES > 0
			TRB->TRB_OUTDES := (oGetDados:aCols[oGetDados:nAt][nPosValTot] * TRB->TRB_OUTDES) / TRB->TRB_TOTAL
		EndIf
		
		If TRB->TRB_SEGURO > 0
			TRB->TRB_SEGURO := (oGetDados:aCols[oGetDados:nAt][nPosValTot] * TRB->TRB_SEGURO) / TRB->TRB_TOTAL
		EndIf

		If SB1->( MsSeek(xFilial("SB1") + oGetDados:aCols[oGetDados:nAt][nPosProd] ) )

			TRB->TRB_PESBRU := oGetDados:aCols[oGetDados:nAt][nPosQtde] * SB1->B1_PESO
			TRB->TRB_PESLIQ := oGetDados:aCols[oGetDados:nAt][nPosQtde] * SB1->B1_PESLIQ

		EndIf 	
		TRB->TRB_QUANT  := oGetDados:aCols[oGetDados:nAt][nPosQtde]
		If TRBP->TRB_QUANT != TRB->TRB_QUANT //caso a quantidade tenha sido alterada para o faturamento parcial os valores de desconto e de ICMS sao recalculados
			oGetDados:aCols[oGetDados:nAt][nPosValDes] := CalcFat090(oGetDados:aCols[oGetDados:nAt][nPosValDes],TRBP->TRB_QUANT,TRB->TRB_QUANT)
			oGetDados:aCols[oGetDados:nAt][nPosBasIcm] := oGetDados:aCols[oGetDados:nAt][nPosBasIcm]
		EndIf
		TRB->TRB_QSEGUM := oGetDados:aCols[oGetDados:nAt][nPosQtds]
		TRB->TRB_TOTAL  := oGetDados:aCols[oGetDados:nAt][nPosValTot]
		TRB->TRB_VALIPI := oGetDados:aCols[oGetDados:nAt][nPosValIpi]
		TRB->TRB_VALICM := oGetDados:aCols[oGetDados:nAt][nPosValIcm]
		TRB->TRB_VALDES := oGetDados:aCols[oGetDados:nAt][nPosValDes]
		TRB->TRB_BASIPI := oGetDados:aCols[oGetDados:nAt][nPosBasIpi]
		TRB->TRB_BASICM := oGetDados:aCols[oGetDados:nAt][nPosBasIcm]
		TRB->TRB_ICMRET := oGetDados:aCols[oGetDados:nAt][nPosIcmRet]
		TRB->TRB_BRICMS := oGetDados:aCols[oGetDados:nAt][nPosBriIcm]
		TRB->TRB_BASISS := oGetDados:aCols[oGetDados:nAt][nPosBasIss]
		TRB->TRB_VALISS := oGetDados:aCols[oGetDados:nAt][nPosValIss]
		TRB->TRB_VALCMP := oGetDados:aCols[oGetDados:nAt][nPosValCmp]
		TRB->TRB_BASIRR := oGetDados:aCols[oGetDados:nAt][nPosBasIrr]		
		TRB->TRB_VALIRR := oGetDados:aCols[oGetDados:nAt][nPosValIrr]
		TRB->TRB_BASINS := oGetDados:aCols[oGetDados:nAt][nPosBasIns]
		TRB->TRB_VALINS := oGetDados:aCols[oGetDados:nAt][nPosValIns]
		TRB->TRB_BASCSL := oGetDados:aCols[oGetDados:nAt][nPosBasCsl]
		TRB->TRB_VALCSL := oGetDados:aCols[oGetDados:nAt][nPosValCsl]
		TRB->TRB_NFORI  := oGetDados:aCols[oGetDados:nAt][nPosNFOri]
		TRB->TRB_ERIORI := oGetDados:aCols[oGetDados:nAt][nPosSerOri]
		TRB->TRB_TEMORI := oGetDados:aCols[oGetDados:nAt][nPosIteOri]
		TRB->TRB_DENTB6 := oGetDados:aCols[oGetDados:nAt][nPosItemb6]
		TRB->TRB_LOTE	:= oGetDados:aCols[oGetDados:nAt][nPosLote]
		TRB->TRB_DTLOTE := oGetDados:aCols[oGetDados:nAt][nPosVldLot]
		TRB->TRB_DESCRI := oGetDados:aCols[oGetDados:nAt][nPosDescri]
		TRB->TRB_DTFABR := oGetDados:aCols[oGetDados:nAt][nPosDtFabri]  
		TRB->TRB_VLICSN := oGetDados:aCols[oGetDados:nAt][nPosVlIcsn]
		TRB->TRB_BSICSN := oGetDados:aCols[oGetDados:nAt][nPosBsIcsn]
		TRB->TRB_CSOSN  := oGetDados:aCols[oGetDados:nAt][nPosCsosn]
		TRB->TRB_PEDCLI := oGetDados:aCols[oGetDados:nAt][nPosPedCli]
		TRB->TRB_ITPEDC := oGetDados:aCols[oGetDados:nAt][nPosItPedC]

		MsUnlock()
ElseIf !Eof() .And. TRB->TRB_DEL == "1" .And. oGetDados:aCols[oGetDados:nAt][nPosQtde] == TRB->TRB_QUANT
	lRet:=.T.
ElseIf TRB->TRB_DEL == "1"
    lRet:=.F.
EndIf

If !lRet
	Aviso(STR0001,STR0012+AllTrim(Transform(nQtdSC6,"@E 999.99")) + " !",{STR0003})
EndIf


RestArea(aAreaSb1)
Return(lRet)



Static Function FDelGetDados()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Função executada no <enter> ou <duplo click> da ListBox,  ³
//³ para marcar ou desmarcar GetDados                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("TRB")
dbSetOrder(1)
dbSeek(aArqPed[oListBox:nAt,2])

While !Eof() .And. TRB->TRB_NUMPED == aArqPed[oListBox:nAt,2]
	RecLock("TRB",.F.)
		TRB->TRB_DEL := Iif(aArqPed[oListBox:nAt,1]==.T.,"1","0")
	MsUnlock()
	dbSelectArea("TRB")
	dbSkip()
EndDo

Return Nil



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM4M090   ºAutor  ³Microsiga           º Data ³  27/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Grava arrays para levar no Documento de Saída              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M090Grv(lValida)
Local cCodPed:=""
Local cCodPro:=""
Local cCatFin:=""
Local cCodTes:=""
Local cCodUnm:=""
Local nPrcUni:=0
Local cCodCfo:=""
Local nAliIpi:=0
Local nAliPic:=0
Local nAliIss:=0
Local cCodLoc:=""
Local cCodTra:=""
Local cCodTab:=""
Local cTipFre:=""
Local cClaFis:=""
Local cPedido:=""
Local cItemPed:=""
Local cCodEsp:=""
Local cCodLP:=""
Local cMenPad1:=""
Local cMenPad2:=""
Local cMenPad3:=""
Local cMenPad4:=""
Local cMenPad5:=""
Local cNFori:=""
Local cSeriO:=""
Local cItemO:=""
Local cItentB6:="" 
Local cLote := ""
Local cCodAntt:=""
Local cPlaca:=""
Local cUfPlaca:=""
Local nQtdVolNF:=0
Local nPesBruNF:=0
Local nPesLiqNF:=0
Local nValTotNF:=0
Local nTotFret:=0
Local nTotDesp:=0
Local nTotDesc:=0
Local nTotFunRur:=0
Local nVlDescont:=0
Local nPerDescon:=0
Local nPerfun   :=0
Local nContSoc  :=0
Local nPerComCli:=0
Local nValIpiNF:=0
Local nValIcmNF:=0
Local nValDesNF:=0
Local nBasIpiNF:=0
Local nBasIcmNF:=0
Local nIcmRetNF:=0
Local nBriIcmNF:=0
Local nBasIssNF:=0
Local nValIssNF:=0
Local nValCmpNF:=0
Local nBasIrrNF:=0	
Local nValIrrNF:=0
Local nBasInsNF:=0
Local nValInsNF:=0
Local nBasCslNF:=0
Local nValCslNF:=0
Local nBasDupNF:=0
Local nPosProd := 0
Local nPosLocal:= 0
Local nPosLote := 0
Local nPosCpo  := 0
Local nTotODes := 0
Local nTotSeg  := 0
Local cCatFin1:=""
Local cFormaPG1:=""
Local cCodPag1:=""
Local cCodTra1:=""
Local cCodTab1:=""
Local cTipFre1:=""
Local cCodVen1:=""
Local cCodCom1:=""
Local cCodEsp1:=""
Local cCodLP1 :=""
Local cMenPad1A :=""
Local cMenPad1B :=""
Local cMenPad1C :=""
Local cMenPad1D :=""
Local cMenPad1E :=""
Local cCodAntt1:=""
Local cPlaca1:=""
Local cUfPlaca1:=""
Local cPComEm1:=""
Local cPComBx1:=""
Local cCodVen2:=""
Local cCodCom2:=""
Local cPComEm2:=""
Local cPComBx2:=""
Local cCodVen3:=""
Local cCodCom3:=""
Local cPComEm3:=""
Local cPComBx3:=""  
Local cCodMun1:= ""
Local cDesMun1:= ""
Local cUFEmb  := ""
Local cxLocEmb:= ""
Local cNumVol := ""
Local cEndAlt := ""
Local cMoeda1 := ""
Local cReciss := ""
Local nItem:=0
Local nX   :=0
Local nY	:= 0
Local lDivTabC5:=.T.
Local lDivTrpC5:=.T.
Local lDivTpFC5:=.T.
Local lDivVenC5:=.T.
Local lDivComC5:=.T.
Local lDivPagC5:=.T.
Local lDivCatC6:=.T.
Local lDivEspC5:=.T.
Local lDivLapC5:=.T.
Local lDivMe1C5:=.T.
Local lDivMe2C5:=.T.
Local lDivMe3C5:=.T.
Local lDivMe4C5:=.T.
Local lDivMe5C5:=.T.
Local lDivAntC5:=.T.
Local lDivPlaC5:=.T.
Local lDivUplC5:=.T.
Local lDivCdMun:=.T.
Local lDivDeMun:=.T.
Local lDivMoeda:= .T.
Local lDivIndPr:=.T.
Local nPos := 0
Local lRet := .T.                    
Local lDivPEM1C5:=.T.
Local lDivPBX1C5:=.T.
Local lDivVen2C5:=.T.
Local lDivCom2C5:=.T.
Local lDivPEM2C5:=.T.
Local lDivPBX2C5:=.T.
Local lDivVen3C5:=.T.
Local lDivCom3C5:=.T.
Local lDivPEM3C5:=.T.
Local lDivPBX3C5:=.T.
Local dDtSaida  := CTOD("  /  /  ")
Local cHrSaida  := "  :  "
Local cMenNota  := ""
Local nQtdSC6	  := 0
Local nValDesc	  := 0
Local nValDesF	  := 0
Local nPerRgComi:= 0
Local cPedAnt    := ""
Local cEspVol    := ""
Local lRat       := .F.
Local nMoedaPv   := GetMv("MV_MOEDAPV")
Local cIndPres   := ""
Local lOrdItens  := GetMV("MV_ORDEMFT", .F., "N") == "S"
Local aMsgs      := {}
Local cRatObr   := Upper(GetMV("MV_RATOBR"))
Local lRatObr   := Substr(cRatObr,AT("DOCSAI=",cRatObr)+7,1) == "1"

aGrvSD2 :={}
aGrvSF2 :={}
aGrvSC9 :={}
aGrvCalc:={}

dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()

While !Eof()

	If TRB->TRB_DEL == "0"
		Reclock("TRB",.F.)
			dbDelete()
		MsUnlock()
	EndIf
	
	dbSelectArea("TRB")
	dbSkip()			
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Cabeçalho                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
dbSetOrder(1)
dbGoTop()



If !Empty(TRB->TRB_CODPROD)
	While !Eof()
		If !Empty(TRB->TRB_MENOTA)
			If EMPTY(aMsgs) .OR. EMPTY(ASCAN(aMsgs, Alltrim(TRB->TRB_MENOTA)))
				AADD(aMsgs,Alltrim(TRB->TRB_MENOTA))
			EndIf
		EndIf
		dbSkip()
	EndDo
	If LEN(aMsgs) > 1
		For nY := 1 to Len(aMsgs)
			If nY != Len(aMsgs)
				cMenNota += aMsgs[nY] + CRLF
			Else
				cMenNota += aMsgs[nY]
			EndIf
		Next
	ElseIf LEN(aMsgs) = 1
		cMenNota := aMsgs[1]
	EndIf	
	dbGoTop()
	
	cCodPro   	:= TRB->TRB_CODPROD
	cCatFin   	:= TRB->TRB_CODCAT
	cCatFin1  	:= cCatFin
	cCodTes   	:= TRB->TRB_TES
	cCodUnm   	:= TRB->TRB_CODUM
	nPrcUni   	:= TRB->TRB_PRCUNI
	cCodCfo   	:= TRB->TRB_CFOP
	nAliIpi   	:= TRB->TRB_IPI
	nAliPic   	:= TRB->TRB_PICM
	nAliIss   	:= TRB->TRB_ISS
	cCodLoc   	:= TRB->TRB_LOCAL
	cCodPag   	:= TRB->TRB_CONPAG
	cCodPag1  	:= cCodPag
	If Empty(cFormaPG1)
		cFormaPG1	:= TRB->TRB_FORMA
	ElseIf cFormaPG1 != TRB->TRB_FORMA
		lDivPagC5:=.F.
	Endif
	cCodTra  	:= TRB->TRB_TRANSP
	cCodTra1  	:= cCodTra
	cCodTab   	:= TRB->TRB_TABELA
	cCodTab1  	:= cCodTab
	cTipFre   	:= TRB->TRB_TPFRET
	cTipFre1  	:= cTipFre
	cCodVen1  	:= TRB->TRB_VEND1
	cCodCom1  	:= TRB->TRB_COMIS1
	cClaFis   	:= TRB->TRB_CLAFIS
	cPedido   	:= TRB->TRB_NUMPED
	cItemPed  	:= TRB->TRB_ITEMPV
	cCodEsp   	:= TRB->TRB_ESPECI
	cCodEsp1  	:= cCodEsp
	cCodLP    	:= TRB->TRB_LANPAD	
	cCodLP1   	:= cCodLP
	cMenPad1  	:= TRB->TRB_MENPD1
	cMenPad1A 	:= cMenPad1
	cMenPad2  	:= TRB->TRB_MENPD2
	cMenPad2A 	:= cMenPad2
	cMenPad3  	:= TRB->TRB_MENPD3
	cMenPad3A 	:= cMenPad3
	cMenPad4  	:= TRB->TRB_MENPD4
	cMenPad4A 	:= cMenPad4
	cMenPad5  	:= TRB->TRB_MENPD5
	cMenPad5A 	:= cMenPad5
	cCodAntt  	:= TRB->TRB_ANTT
	cCodAntt1 	:= cCodAntt
	cPlaca    	:= TRB->TRB_PLACA
	cPlaca1   	:= cPlaca
	cUfPlaca  	:= TRB->TRB_UFPLAC
	cUfPlaca1 	:= cUfPlaca
	cPComEm1  	:= TRB->TRB_PEMIS1
	cPComBx1  	:= TRB->TRB_PBAIX1
	cCodVen2  	:= TRB->TRB_VEND2
	cCodCom2  	:= TRB->TRB_COMIS2 
	cPComEm2  	:= TRB->TRB_PEMIS2
	cPComBx2  	:= TRB->TRB_PBAIX2	
	cCodVen3  	:= TRB->TRB_VEND3
	cCodCom3  	:= TRB->TRB_COMIS3
	cPComEm3  	:= TRB->TRB_PEMIS3
	cPComBx3  	:= TRB->TRB_PBAIX3
	cNFori    	:= TRB->TRB_NFORI
	cSeriO    	:= TRB->TRB_ERIORI
	cItemO    	:= TRB->TRB_TEMORI
	cItentB6  	:= TRB->TRB_DENTB6
	cLote 	  	:= TRB->TRB_LOTE
	nPerDescon	:= TRB->TRB_PERDES
	nPerfun   	:= TRB->TRB_PERFUN
	nContSoc  	:= (TRB->TRB_PERFUN/100)*TRB->TRB_QUANT*TRB->TRB_PRCUNI//TRB->TRB_CTSOC
	nPerComCli 	:= TRB->TRB_COMCLI //Percentual de comissão sobre o cliente.
	nPerComPrd 	:= TRB->TRB_COMPRD //Percentual de comissão sobre o produto.	
	nPerRgComi  := TRB->TRB_RGCOMI	// Percentual de Regra de Comissão sobre o produto.
	dDtSaida   	:= TRB->TRB_DTSAID //Data Saída
	cHrSaida   	:= TRB->TRB_HRSAID //Hora Saída
	cSegUm		:= TRB->TRB_SEGUM //Segunda unidade de medida.
	nQSegUm		:= TRB->TRB_QSEGUM //Quantidade na segunda unidade de medida.
	cCodMun		:= TRB->TRB_MUNPRE
	cCodMun1	:= cCodMun
	cDesMun		:= TRB->TRB_DESCMU
	cDesMun1	:= cDesMun		
	cMoeda		:= TRB->TRB_MOEDA
	cMoeda1		:= cMoeda
	cUFEmb      := TRB->TRB_UFEMB
	cxLocEmb    := TRB->TRB_XLOCEM
	cNumVol		:= TRB->TRB_NUMVOL
	cEndAlt		:= TRB->TRB_ENDALT
	cIndPres	:= TRB->TRB_INDPRE
	cRecIss	:= TRB->TRB_RECISS
	If Empty(cRecIss)
		cRecIss := "1"
	EndIf
	
	While !Eof() .and. lRet
		If TRB->TRB_RECISS != cRecIss ;
			.And. (!Empty(TRB->TRB_RECISS) .Or. cRecIss != "1")
			//
			lRet := .F.
			Aviso(STR0001,STR0019,{STR0003})//"ATENÇÃO"###"Marque os Pedidos de Venda a Faturar"###"&Ok"
			Exit
		Endif

		//O parâmetro MV_AUTVOL determina que a quantidade de volumes é calculada automaticamente
		//Somando-se a quantidade de cada item
		If Alltrim(GetMv("MV_AUTVOL")) == "1"
	    	nQtdVolNF+=TRB->TRB_QUANT
	    //Se MV_AUTVOL = 0, a quantidade só é levada para a nota se for 1. Do contrário, em um faturamento
	    //parcial, não temos como saber se a quantidade real deve diminuir
	    ElseIf Empty(cPedAnt) .And. TRB->TRB_QTDVOL == 1
	    	nQtdVolNF := 1
	    //Caso o faturamento se ja múltiplo, isto é, envolva mais de um pedido, a Qtd, Volumes deve
	    //permanecer como zero, porque não há como determinar seu valor
	    ElseIf cPedAnt != TRB->TRB_CHAVE
	    	nQtdVolNF := 0
	    EndIf
	    //A espécie de volume se manterá se todos os pedidos tiverem a mesma espécie.
	    //Se a espécie variar, ela ficará zerada no documento de saída
	    If Empty(cPedAnt)
    		cEspVol := TRB->TRB_ESPVOL
    		cPedAnt := TRB->TRB_CHAVE
    	ElseIf cPedAnt != TRB->TRB_CHAVE .And. cEspVol != TRB->TRB_ESPVOL
	    	cEspVol := ""
    	EndIf
    	//Não é possível calcular peso bruto e líquido em faturamento múltiplo/parcial
	    nPesBruNF += TRB->TRB_QUANT*Posicione("SB1",1,TRB->TRB_CODPROD,"B1_PESO")
    	nPesLiqNF += TRB->TRB_QUANT*Posicione("SB1",1,TRB->TRB_CODPROD,"B1_PESLIQ")
		nValTotNF+=TRB->TRB_TOTAL
		nValIpiNF+=TRB->TRB_VALIPI
		nValIcmNF+=TRB->TRB_VALICM
		nValDesNF+=TRB->TRB_VALDES
		nBasIpiNF+=TRB->TRB_BASIPI
		nBasIcmNF+=TRB->TRB_BASICM
		nIcmRetNF+=TRB->TRB_ICMRET
		nBriIcmNF+=TRB->TRB_BRICMS
		nBasIssNF+=TRB->TRB_BASISS
		nValIssNF+=TRB->TRB_VALISS
		nValCmpNF+=TRB->TRB_VALCMP
		nBasIrrNF+=TRB->TRB_BASIRR		
		nValIrrNF+=TRB->TRB_VALIRR
		nBasInsNF+=TRB->TRB_BASINS
		nValInsNF+=TRB->TRB_VALINS
		nBasCslNF+=TRB->TRB_BASCSL
		nValCslNF+=TRB->TRB_VALCSL		
		nBasDupNF+=TRB->TRB_TOTAL	
		nTotFret += TRB->TRB_FRETE
		nTotDesp += TRB->TRB_DESPES
		nTotODes += TRB->TRB_OUTDES
		nTotSeg  += TRB->TRB_SEGURO
		If TRB->TRB_VALDES > 0
			TRBP->( dbSetOrder(1) )
			If TRBP->( dbSeek(TRB->TRB_NUMPED+TRB->TRB_ITEM) )
				nQtdSC6:=TRBP->TRB_QUANT
			EndIf
			If nQtdSC6 > TRB->TRB_QUANT
				nValDesc := TRBP->TRB_VALDES
				nValDesF := Round((TRB->TRB_QUANT * nValDesc) / nQtdSC6,2)
				RecLock("TRB", .F.)  
				TRB->TRB_VALDES := nValDesF
				MsUnlock()
			Else
				nValDesF := TRB->TRB_VALDES 
			EndIf
		Else
			nValDesF := 0
		EndIf  
		nTotDesc  += nValDesF
		nTotFunRur+= TRB->TRB_PERFUN*TRB->TRB_TOTAL/100 //TRB->TRB_CTSOC 		
		cCodPed   := TRB->TRB_NUMPED
		
		//Verifica campos divergentes para levar ou não para a NF
		If lDivTabC5 //Tabela de Preço
			If cCodTab1 <> TRB->TRB_TABELA
				lDivTabC5:=.F.	
			EndIf
		EndIf
		
		If lDivTrpC5 //Transportadora
			If cCodTra1 <> TRB->TRB_TRANSP
				lDivTrpC5:=.F.	
			EndIf
		EndIf

		If lDivTpFC5 //Tipo de Frete
			If cTipFre1 <> TRB->TRB_TPFRETE
				lDivTpFC5:=.F.	
			EndIf
		EndIf
	
		If lDivVenC5 //Vendedor
			If cCodVen1 <> TRB->TRB_VEND1
				lDivVenC5:=.F.	
			EndIf
		EndIf
		
		If lDivComC5 //Comissão
			If cCodCom1 <> TRB->TRB_COMIS1
				lDivComC5:=.F.	
			EndIf
		EndIf
	
		If lDivPagC5 //Condição de Pagamento
			If cCodPag1 <> TRB->TRB_CONPAG
				lDivPagC5:=.F.	
			EndIf
		EndIf

		If lDivCatC6 //Categoria Financeira
			If cCatFin1 <> TRB->TRB_CODCAT
				lDivCatC6:=.F.	
			EndIf
		EndIf

		If lDivEspC5 //Especie do documento
			If cCodEsp1 <> TRB->TRB_ESPECI
				lDivEspC5:=.F.	
			EndIf
		EndIf
		
		If lDivLapC5
			If cCodLP1 <> TRB->TRB_LANPAD
				lDivLapC5:=.F.	
			EndIf		
		EndIf
		
		If lDivMe1C5
			If cMenPad1A <> TRB->TRB_MENPD1
				lDivMe1C5:=.F.	
			EndIf				
		EndIf

		If lDivMe2C5
			If cMenPad2A <> TRB->TRB_MENPD2
				lDivMe2C5:=.F.	
			EndIf				
		EndIf
		
		If lDivMe3C5
			If cMenPad3A <> TRB->TRB_MENPD3
				lDivMe3C5:=.F.	
			EndIf				
		EndIf
		
		If lDivMe4C5
			If cMenPad4A <> TRB->TRB_MENPD4
				lDivMe4C5:=.F.	
			EndIf				
		EndIf
		
		If lDivMe5C5
			If cMenPad5A <> TRB->TRB_MENPD5
				lDivMe5C5:=.F.	
			EndIf				
		EndIf

		If lDivAntC5
			If cCodAntt1 <> TRB->TRB_ANTT
				lDivAntC5:=.F.	
			EndIf				
		EndIf

		If lDivPlaC5
			If cPlaca1 <> TRB->TRB_PLACA
				lDivPlaC5:=.F.	
			EndIf				
		EndIf

		If lDivUplC5
			If cUfPlaca1 <> TRB->TRB_UFPLAC
				lDivUplC5:=.F.	
			EndIf				
		EndIf

		If lDivPEM1C5 //% Comissão Vendedor Emissão 1
			If cPComEm1 <> TRB->TRB_PEMIS1
				lDivPEM1C5:=.F.	
			EndIf		
		EndIf
		     
		If lDivPBX1C5 //% Comissão Vendedor Baixa 1
			If cPComBx1 <> TRB->TRB_PBAIX1
				lDivPBX1C5:=.F.	
			EndIf		
		EndIf
				
		If lDivVen2C5 //Vendedor 2
			If cCodVen2 <> TRB->TRB_VEND2
				lDivVen2C5:=.F.	
			EndIf
		EndIf
		
		If lDivCom2C5 //Comissão 2
			If cCodCom2 <> TRB->TRB_COMIS2
				lDivCom2C5:=.F.	
			EndIf
		EndIf

		If lDivPEM2C5 //% Comissão Vendedor Emissão 2
			If cPComEm2 <> TRB->TRB_PEMIS2
				lDivPEM2C5:=.F.	
			EndIf		
		EndIf
		     
		If lDivPBX2C5 //% Comissão Vendedor Baixa 2
			If cPComBx2 <> TRB->TRB_PBAIX2
				lDivPBX2C5:=.F.	
			EndIf		
		EndIf
		
		If lDivVen3C5 //Vendedor 3
			If cCodVen3 <> TRB->TRB_VEND3
				lDivVen3C5:=.F.	
			EndIf
		EndIf
		
		If lDivCom3C5 //Comissão 3
			If cCodCom3 <> TRB->TRB_COMIS3
				lDivCom3C5:=.F.	
			EndIf
		EndIf

		If lDivPEM3C5 //% Comissão Vendedor Emissão 3
			If cPComEm3 <> TRB->TRB_PEMIS3
				lDivPEM3C5:=.F.	
			EndIf		
		EndIf
		     
		If lDivPBX3C5 //% Comissão Vendedor Baixa 3
			If cPComBx3 <> TRB->TRB_PBAIX3
				lDivPBX3C5:=.F.	
			EndIf		
		EndIf    
		
        If lDivCdMun	// Cod. Munic. Prest.
			If cCodMun1 <> TRB->TRB_MUNPRE
				lDivCdMun:=.F.	
			EndIf
		EndIf

        If lDivDeMun	// Descricao Munic. Prest.
			If cDesMun1 <> TRB->TRB_DESCMU
				lDivDeMun:=.F.	
			EndIf
		EndIf
		
		If lDivMoeda	// Codigo da Moeda
			If cMoeda1 <> TRB->TRB_MOEDA .And. !Empty(TRB->TRB_MOEDA) .And. !Empty(cMoeda1)
				lDivMoeda:=.F.	
			EndIf
		EndIf
		
		If lDivIndPr //Indicador de prsença do comprador
			If cIndPres <> TRB->TRB_INDPRE
				lDivIndPr := .F.	
			EndIf
		EndIf

		dbSelectArea("TRB")
		dbSkip()
	EndDo	

	If lRet
		AADD(aGrvSF2, {"F2_TIPO", 		cTipNfs})	//[1]
		AADD(aGrvSF2, {"F2_PESSOA", 	cCodCli})  	//[2]
		AADD(aGrvSF2, {"FIN_COND", 		Iif(lDivPagC5,cCodPag1,Space(3))})		//[3]
		AADD(aGrvSF2, {"F2_TRANSP", 	Iif(lDivTrpC5,cCodTra1,Space(6))})	//[4]
		AADD(aGrvSF2, {"FIN_CODCAT", 	ChkCatFin()})		//[5]
		AADD(aGrvSF2, {"F2_TPFRETE", 	Iif(lDivTpFC5,cTipFre1,Space(1))})	//[6]
		AADD(aGrvSF2, {"F2_QTDVOL", 	nQtdVolNF})	//[7]
		AADD(aGrvSF2, {"F2_PESBRUT", 	nPesBruNF})	//[8]
		AADD(aGrvSF2, {"F2_PESLIQ", 	nPesLiqNF})	//[9]
		AADD(aGrvSF2, {"F2_VEND1", 		Iif(lDivVenC5,cCodVen1,Space(6))})		//[13]
		AADD(aGrvSF2, {"F2_COMIS1", 	Iif(lDivComC5,cCodCom1,0)})	//[12]
		AADD(aGrvSF2, {"F2_TABELA", 	Iif(lDivTabC5,cCodTab1,Space(3))})	//[15]
		AADD(aGrvSF2, {"F2_MENNOTA", 	cMenNota})	//[16]
		AADD(aGrvSF2, {"F2_ESPVOL", 	cEspVol})	//[17]
		AADD(aGrvSF2, {"F2_MARCA", 		Space(20)})		//[18]
		AADD(aGrvSF2, {"F2_PEDCLI", 	Space(15)})	//[19]
		AADD(aGrvSF2, {"F2_ESPECIE", 	Iif(lDivEspC5,cCodEsp1,Space(5))})	//[23]
		AADD(aGrvSF2, {"F2_LANPAD", 	Iif(lDivLapC5,cCodLP1 ,Space(3))})	//[24]
		AADD(aGrvSF2, {"F2_MENPAD1", 	Iif(lDivMe1C5,cMenPad1A ,Space(3))})	//[25]
		AADD(aGrvSF2, {"F2_MENPAD2", 	Iif(lDivMe2C5,cMenPad2A ,Space(3))})	//[26]
		AADD(aGrvSF2, {"F2_MENPAD3", 	Iif(lDivMe3C5,cMenPad3A ,Space(3))})	//[27]
		AADD(aGrvSF2, {"F2_MENPAD4", 	Iif(lDivMe4C5,cMenPad4A ,Space(3))})	//[28]
		AADD(aGrvSF2, {"F2_MENPAD5",	Iif(lDivMe5C5,cMenPad5A ,Space(3))})	//[29]
		AADD(aGrvSF2, {"F2_CODANTT", 	Iif(lDivAntC5,cCodAntt1 ,Space(20))})	//[30]
		AADD(aGrvSF2, {"F2_PLACA", 		Iif(lDivPlaC5,cPlaca1   ,Space(7))})		//[31]
		AADD(aGrvSF2, {"F2_UFPLACA", 	Iif(lDivUplC5,cUFPlaca1 ,Space(2))})	//[32]
		AADD(aGrvSF2, {"F2_PEMISS1", 	Iif(lDivPEM1C5,cPComEm1,0)})	//[33]
		AADD(aGrvSF2, {"F2_PBAIXA1", 	Iif(lDivPBX1C5,cPComBx1,0)})	//[34]
		AADD(aGrvSF2, {"F2_COMIS2", 	Iif(lDivCom2C5,cCodCom2,0)})	//[35]
		AADD(aGrvSF2, {"F2_VEND2", 		Iif(lDivVen2C5,cCodVen2,Space(6))})		//[36]
		AADD(aGrvSF2, {"F2_PEMISS2", 	Iif(lDivPEM2C5,cPComEm2,0)})	//[37]
		AADD(aGrvSF2, {"F2_PBAIXA2", 	Iif(lDivPBX2C5,cPComBx2,0)})	//[38]
		AADD(aGrvSF2, {"F2_COMIS3", 	Iif(lDivCom3C5,cCodCom3,0)})	//[39]
		AADD(aGrvSF2, {"F2_VEND3", 		Iif(lDivVen3C5,cCodVen3,Space(6))})		//[40]
		AADD(aGrvSF2, {"F2_PEMISS3", 	Iif(lDivPEM3C5,cPComEm3,0)})	//[41]
		AADD(aGrvSF2, {"F2_PBAIXA3", 	Iif(lDivPBX3C5,cPComBx3,0)})	//[42]
		AADD(aGrvSF2, {"DES_FRETE", 	nTotFret})		//[43]
		AADD(aGrvSF2, {"DES_DESPES", 	nTotDesp})       //[44]
		AADD(aGrvSF2, {"DES_VALDES", 	nTotDesc})       //[45]
		AADD(aGrvSF2, {"F2_CONTSOC", 	nTotFunRur})   	//[46]  	                   			
		AADD(aGrvSF2, {"F2_COMCLI", 	nPerComCli})   	//[47] Percentual de comissão sobre o cliente.
		AADD(aGrvSF2, {"F2_DTSAIDA", 	dDtSaida})   	//[48] Data da saída 	                   		
		AADD(aGrvSF2, {"F2_HRSAIDA", 	cHrSaida})   	//[49] Hora da saída 	                   		
		AADD(aGrvSF2, {"F2_MUNPRES", 	Iif(lDivCdMun,cCodMun1,Space(07))})	//[50] Codigo do Municipio Prestacao
		AADD(aGrvSF2, {"F2_DESCMUN", 	Iif(lDivDeMun,cDesMun1,Space(35))})	//[51] Descricao do Municipio Prestacao
		AADD(aGrvSF2, {"FIN_MOEDA", 	cMoeda1})		//[52] Codigo da Moeda utilizada no pedido de venda
		AADD(aGrvSF2, {"F2_UFEMB", 	     cUFEmb})		//[53] Uf de embarque
		AADD(aGrvSF2, {"F2_XLOCEMB", 	cxLocEmb})		//[54] Local de embarque
		AADD(aGrvSF2, {"F2_DESCPES", 	POSICIONE("SA1",1,cCodCli, "A1_NOME")})	//[55] Nome da Pessoa
		AADD(aGrvSF2, {"F2_NUMVOL", 	cNumVol})		//[56] Numero do volume transportado.
		AADD(aGrvSF2, {"F2_ENDALT", 	cEndAlt})		//[57] Endereço alternativo
		AADD(aGrvSF2, {"F2_INDPRES", 	Iif(lDivIndPr, cIndPres, "0") })		//[58] Indicador de presença do comprador.
		AADD(aGrvSF2, {"F2_RECISS", 	cRecIss})		//[59] Indica se recolhe ISS.
		AADD(aGrvSF2, {"F2_OUTDESP",    nTotODes})   //[60] Despesas não incidentes
		AADD(aGrvSF2, {"FIN_FORMA",		Iif(lDivPagC5,cFormaPG1,Space(3))})		//[61] Forma de pagamento
		AADD(aGrvSF2, {"F2_SEGURO",     nTotSeg})   //[62] Despesas não incidentes

		lValida := !lDivCdMun // Deve obrigar o preenchimento do campo na SF2 ?
		lValVol := nQtdVolNF > 0	  			
		//Verifica Itens
		dbSelectArea("TRB")
		If !lOrdItens 
			dbSetOrder(2)
		Else
			dbSetOrder(1)
		EndIf		
		dbGoTop()
		
		cCodPro   	:= TRB->TRB_CODPROD
		cCatFin   	:= TRB->TRB_CODCAT
		cCatFin1  	:= cCatFin
		cCodTes   	:= TRB->TRB_TES
		cCodUnm   	:= TRB->TRB_CODUM
		nPrcUni   	:= TRB->TRB_PRCUNI
		cCodCfo   	:= TRB->TRB_CFOP
		nAliIpi   	:= TRB->TRB_IPI
		nAliPic   	:= TRB->TRB_PICM
		nAliIss   	:= TRB->TRB_ISS
		cCodLoc   	:= TRB->TRB_LOCAL
		cCodPag   	:= TRB->TRB_CONPAG
		If Empty(cFormaPG1)
			cFormaPG1	:= TRB->TRB_FORMA
		ElseIf cFormaPG1 != TRB->TRB_FORMA
			lDivPagC5:=.F.
		Endif
		cCodPag1  	:= cCodPag
		cCodTra   	:= TRB->TRB_TRANSP
		cCodTra1  	:= cCodTra
		cCodTab   	:= TRB->TRB_TABELA
		cCodTab1  	:= cCodTab
		cTipFre   	:= TRB->TRB_TPFRET
		cTipFre1  	:= cTipFre
		cCodVen1  	:= TRB->TRB_VEND1
		cCodCom1  	:= TRB->TRB_COMIS1
		cClaFis   	:= TRB->TRB_CLAFIS
		cPedido   	:= TRB->TRB_NUMPED
		cItemPed  	:= TRB->TRB_ITEMPV
		cCodEsp   	:= TRB->TRB_ESPECI
		cCodEsp1  	:= cCodEsp
		cCodLP    	:= TRB->TRB_LANPAD
		cCodLP1   	:= cCodLP
		cMenPad1  	:= TRB->TRB_MENPD1
		cMenPad1A 	:= cMenPad1
		cMenPad2  	:= TRB->TRB_MENPD2
		cMenPad2A 	:= cMenPad2
		cMenPad3  	:= TRB->TRB_MENPD3
		cMenPad3A 	:= cMenPad3
		cMenPad4  	:= TRB->TRB_MENPD4
		cMenPad4A 	:= cMenPad4
		cMenPad5  	:= TRB->TRB_MENPD5
		cMenPad5A 	:= cMenPad5
		cCodAntt  	:= TRB->TRB_ANTT
		cCodAntt1 	:= cCodAntt
		cPlaca    	:= TRB->TRB_PLACA
		cPlaca1   	:= cPlaca
		cUfPlaca  	:= TRB->TRB_UFPLAC
		cUfPlaca1 	:= cUfPlaca
		cPComEm1  	:= TRB->TRB_PEMIS1
		cPComBx1  	:= TRB->TRB_PBAIX1	
		cCodVen2  	:= TRB->TRB_VEND2
		cCodCom2  	:= TRB->TRB_COMIS2
		cPComEm2  	:= TRB->TRB_PEMIS2
		cPComBx2  	:= TRB->TRB_PBAIX2
		cCodVen3  	:= TRB->TRB_VEND3
		cCodCom3  	:= TRB->TRB_COMIS3
		cPComEm3  	:= TRB->TRB_PEMIS3
		cPComBx3  	:= TRB->TRB_PBAIX3
		cNFori    	:= TRB->TRB_NFORI
		cSeriO    	:= TRB->TRB_ERIORI
		cItemO    	:= TRB->TRB_TEMORI
		cItentB6  	:= TRB->TRB_DENTB6	
		cLote 	  	:= TRB->TRB_LOTE
		nPerDescon	:= TRB->TRB_PERDES	
		nPerfun   	:= TRB->TRB_PERFUN
		nContSoc  	:= TRB->TRB_CTSOC  
		nPerComPrd	:= TRB->TRB_COMPRD
		nPerRgComi  := TRB->TRB_RGCOMI
		cSegUm		:= TRB->TRB_SEGUM
		nQSegUm		:= TRB->TRB_QSEGUM
		dDtSaida   := TRB->TRB_DTSAID //Data Saída
		cHrSaida   := TRB->TRB_HRSAID //Hora Saída 	
		cCodMun		:= TRB_MUNPRE
		cCodMun1	:= cCodMun	
		cDesMun		:= TRB_DESCMU
		cDesMun1	:= cDesMun
		cMoeda		:= TRB_MOEDA
		cMoeda1		:= cMoeda
		
		cCodPro := ""
		cCatFin := ""
		cCodTes := ""
		cCodLoc := ""
		lRat := .F.
		
		While !Eof() .and. lRet 	
			// Verifica se aglutinar itens
			nPos := 0
			If Len(aGrvSD2) > 0
				For nX := 1 to Len(aGrvSD2)
					If !lRat .And. ;
						TRB->TRB_CODPROD	== GetPosDado(aGrvSD2[nX],"CODPROD").And.;  // Produto
						TRB->TRB_CODCAT	== GetPosDado(aGrvSD2[nX],"CODCAT")	.And.;	// Categoria financeira
						TRB->TRB_TES		== GetPosDado(aGrvSD2[nX],"TES")	.And.;  // TES
						TRB->TRB_PRCUNI	== GetPosDado(aGrvSD2[nX],"PRCUNI")	.And.;	// Preço unitário
						TRB->TRB_DENTB6	== GetPosDado(aGrvSD2[nX],"DENTB6")	.And.;  // Item SB6
						TRB->TRB_LOTE		== GetPosDado(aGrvSD2[nX],"LOTE")	.And.;  // Lote
						TRB->TRB_PERDES	== GetPosDado(aGrvSD2[nX],"PERDES").And.;  // Percentual de Desconto
						TRB->TRB_CFOP		== GetPosDado(aGrvSD2[nX],"CFOP")	.And.;  // CFOP
						TRB->TRB_LOCAL	== GetPosDado(aGrvSD2[nX],"LOCAL")	.And.;	// Local
						TRB->TRB_COMPRD	== GetPosDado(aGrvSD2[nX],"COMPRD")	.And.;  // Percentual de comissão de produto
						TRB->TRB_DTSAID	== aGrvSF2[42][2]		.And.;  // data de saída
						TRB->TRB_HRSAID	== aGrvSF2[43][2]		.And.;  // Hora de saída
						!TRB->TRB_RATEIO	   .And.;// Tem rateio
						TRB->TRB_PDESCA   == aGrvCalc[nX][3] .And.;//Desconto Calculado
						TRB->TRB_PEDCLI   == GetPosDado(aGrvSD2[nX],"PEDCLI") .And.;//pedido de compra do cliente
						TRB->TRB_ITPEDC   == GetPosDado(aGrvSD2[nX],"ITPEDC") //item pedido de compra do cliente
				   		//
				   		nPos := nX
				   		Exit
			    	EndIf
			  	Next nX
			EndIf
					  	
			If	Mv_Par01 == 1 .And.	nPos > 0 // Aglutinar itens
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_QUANT"} ))>0
			   		aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_QUANT
			 	EndIf
				
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_UNSVEN"} ))>0
			   		aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_QSEGUM
			 	EndIf
			 	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_TOTAL"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_TOTAL
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_VALIPI"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_VALIPI
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_VALICM"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_VALICM
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_VALDESC"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_VALDES
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_DESCZF"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_DESCZF
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_BASEIPI"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_BASIPI
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_BASEICM"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_BASICM
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_ICMSRET"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_ICMRET
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_BRICMS"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_BRICMS
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_BASEISS"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_BASISS
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_VALISS"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_VALISS
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_VALCMP"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_VALCMP
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_BASEIRR"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_BASIRR					
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_VALIRRF"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_VALIRR  
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_BASEINS"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_BASINS
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_VALINS"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_VALINS
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_BASECSL"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_BASCSL
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_VALCSLL"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_VALCSL
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_FRETE"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_FRETE
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_DESPESA"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_DESPES
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_PERFUN"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_PERFUN
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_CONTSOC"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_CTSOC
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_VLICSN"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_VLICSN
			 	EndIf
	
				If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_BSICSN"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_BSICSN
			 	EndIf
			 	
			 	If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_OUTDESP"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_OUTDES
			 	EndIf
			 	
			 	If (nPosCpo := aScan(aGrvSD2[1], {|x| x[1] == "D2_SEGURO"} ))>0
					aGrvSD2[nPos,nPosCpo, 2] +=TRB->TRB_SEGURO
			 	EndIf
			 	
		 		PutPosDado(aGrvSD2[nX],"NUMPED", Space(Len(SD2->D2_NUMPED)))
			 	PutPosDado(aGrvSD2[nX],"ITEMPV", Space(Len(SD2->D2_ITEMPV)))
			Else
		   		nItem++
				FGaGrvSD2(nItem)
			EndIf	
	
			
			cCodPro		:= TRB->TRB_CODPROD
			cCatFin		:= TRB->TRB_CODCAT	
			cCodTes		:= TRB->TRB_TES
			cCodLoc		:= TRB->TRB_LOCAL                     
			cItentB6	:= TRB->TRB_DENTB6	
			cLote		:= TRB->TRB_LOTE		
			nPrcUni     := TRB->TRB_PRCUNI
			nPerDescon 	:= TRB->TRB_PERDES
			nPerComPrd 	:= TRB->TRB_COMPRD
			nPerRgComi  := TRB->TRB_RGCOMI
			dDtSaida   	:= TRB->TRB_DTSAID //Data Saída
			cHrSaida   	:= TRB->TRB_HRSAID //Hora Saída
			cSegUm		:= TRB->TRB_SEGUM
			nQSegUm		:= TRB->TRB_QSEGUM
			
			AADD(aGrvSC9,{	TRB->TRB_NUMPED,;
							TRB->TRB_ITEMPV,;
							TRB->TRB_CODPROD,;			
							TRB->TRB_QUANT,;
							Iif(nMoedaPv==1,"", nMoedaPv),;
							Iif(nMoedaPv==1,"", SmVertaxa(dDatabase));
							})					
				
			dbSelectArea("TRB")
			lRat := lRat .Or. TRB->TRB_RATEIO 
			//Se for obrigatorio ter rateio e não encontrar rateio para o pedido especifico
			If lRatObr .And. !TRB->TRB_RATEIO
				Aviso(STR0001, STR0020+TRB->TRB_NUMPED+". "+STR0021, {STR0003})//"ATENÇÃO"###"O seguinte pedido não tem informações de rateio: "###"Altere o pedido antes de continuar com o faturamento"###"&Ok"
				lRet := .F.
				Exit
			EndIf
			
			dbSkip()
		EndDo
		
		If lRet .And. Len(aGrvSC9) > 0
			DbSelectArea("SC5")
			DbSetOrder(1)
			DbSeek(xFilial("SC5")+aGrvSC9[1][1])
		EndIf
	EndIf
Else
	lRet:=.F.
	Aviso(STR0001,STR0006,{STR0003})//"ATENÇÃO"###"Marque os Pedidos de Venda a Faturar"###"&Ok"
EndIf
				
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FGaGrvSD2 ºAutor  ³Fluvio              º Data ³  07/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava array aGrvSD2                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM4M090                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FGaGrvSD2(nItem)
Local aItem      := {}
Local cChaveSDE  := ""

aAdd(aItem,{"D2_ITEM",		STRZero(nItem,3)})						 								//[1]
aAdd(aItem,{"D2_CODPROD",	TRB->TRB_CODPROD})														//[2]
aAdd(aItem,{"D2_CODUM",		TRB->TRB_CODUM})															//[3]
aAdd(aItem,{"D2_QUANT",		TRB->TRB_QUANT})															//[4]
aAdd(aItem,{"D2_UNSVEN",		TRB->TRB_QSEGUM})															//[4]
aAdd(aItem,{"D2_PRCUNI",	TRB->TRB_PRCUNI})															//[5]
aAdd(aItem,{"D2_TOTAL",		TRB->TRB_TOTAL})															//[6]
aAdd(aItem,{"D2_CODCAT",	TRB->TRB_CODCAT})															//[7]
aAdd(aItem,{"D2_TES",		TRB->TRB_TES})															//[10]
aAdd(aItem,{"D2_VALICSN",	TRB->TRB_VLICSN})                         								//[42]
aAdd(aItem,{"D2_BSICSN",	TRB->TRB_BSICSN})                         								//[43]
aAdd(aItem,{"D2_VALIPI",	TRB->TRB_VALIPI})															//[8]
aAdd(aItem,{"D2_VALICM",	TRB->TRB_VALICM})															//[9]
aAdd(aItem,{"D2_CFOP",		TRB->TRB_CFOP}) 															//[11]
aAdd(aItem,{"D2_DESCONT",	TRB->TRB_PERDES})															//[12]
aAdd(aItem,{"D2_VALDESC",	TRB->TRB_VALDES})															//[13]
aAdd(aItem,{"D2_IPI",		TRB->TRB_IPI})															//[14]
aAdd(aItem,{"D2_PICM",		TRB->TRB_PICM})															//[15]
aAdd(aItem,{"D2_BASEIPI",	TRB->TRB_BASIPI})															//[16]
aAdd(aItem,{"D2_BASEICM",	TRB->TRB_BASICM})															//[17]
aAdd(aItem,{"D2_LOCAL",		TRB->TRB_LOCAL}) 															//[18] 
aAdd(aItem,{"D2_BRICMS",	TRB->TRB_BRICMS})															//[19]
aAdd(aItem,{"D2_ICMSRET",	TRB->TRB_ICMRET})															//[20]
aAdd(aItem,{"D2_BASEISS",	TRB->TRB_BASISS})															//[21]
aAdd(aItem,{"D2_ALIQISS",	TRB->TRB_ISS})															//[22]    
aAdd(aItem,{"D2_VALISS",	TRB->TRB_VALISS})															//[23]
aAdd(aItem,{"D2_VALCMP",	TRB->TRB_VALCMP})															//[24]						
aAdd(aItem,{"D2_NFORI",		TRB->TRB_NFORI})															//[25] doc origem
aAdd(aItem,{"D2_SERIORI",	TRB->TRB_ERIORI})															//[26] serie origem
aAdd(aItem,{"D2_ITEMORI",	TRB->TRB_TEMORI})															//[27] item origem	 
aAdd(aItem,{"D2_CLASFIS",	TRB->TRB_CLAFIS})															//[28]
aAdd(aItem,{"D2_IDENTB6",	TRB->TRB_DENTB6})															//[29] 
aAdd(aItem,{"D2_LOTE",		TRB->TRB_LOTE}) 															//[30] Lote
aAdd(aItem,{"D2_DTVALID",	TRB->TRB_DTLOTE})															//[31] Data Validade do lote.
aAdd(aItem,{"D2_DTFABRI",	TRB->TRB_DTFABR})															//[32]					
aAdd(aItem,{"D2_DESCRI",		TRB->TRB_DESCRI})															//[33] Descrição
aAdd(aItem,{"D2_BASEIRR",	TRB->TRB_BASIRR})//SC6->C6_BASEIRR)									//[34] Base do IRRF					
aAdd(aItem,{"D2_VALIRRF",	TRB->TRB_VALIRR})//SC6->C6_VALIRRF)									//[35] Valor do IRRF
aAdd(aItem,{"D2_BASEINS",	TRB->TRB_BASINS})															//[36] Base do INSS
aAdd(aItem,{"D2_VALINS",	TRB->TRB_VALINS})															//[37] Valor do INSS
aAdd(aItem,{"D2_BASECSL",	TRB->TRB_BASCSL})															//[38] Base do CSLL
aAdd(aItem,{"D2_VALCSL",	TRB->TRB_VALCSL})															//[39] Valor do CSLL
aAdd(aItem,{"D2_PERFUN",		TRB->TRB_PERFUN})															//[40]
aAdd(aItem,{"D2_CONTSOC",	TRB->TRB_CTSOC})                         									//[41]
aAdd(aItem,{"D2_CSOSN",		TRB->TRB_CSOSN})                         									//[44]
aAdd(aItem,{"D2_COMISS",		TRB->TRB_COMPRD})                         								//[45]Percentual de comissão de produto
aAdd(aItem,{"D2_RGCOMIS",	TRB->TRB_RGCOMI})                         								//[46]Percentual da Regra de Comissão no produto.
aAdd(aItem,{"D2_PEDCLI" ,	TRB->TRB_PEDCLI})                         								//[47]
aAdd(aItem,{"D2_ITPEDCL",	TRB->TRB_ITPEDC})                         								//[48]
aAdd(aItem,{"D2_OPER",		TRB->TRB_OPER})                         									//[49]
aAdd(aItem,{"D2_DESCZF",	TRB->TRB_DESCZF})															//[50]
aAdd(aItem,{"D2_NUMPED",		TRB->TRB_NUMPED})															//[51]
aAdd(aItem,{"D2_ITEMPV",		TRB->TRB_ITEMPV})															//[52]
aAdd(aItem,{"D2_DRAWEX",		TRB->TRB_DRAWEX})															//[53]
aAdd(aItem,{"D2_OUTDESP",   TRB->TRB_OUTDES})															//[56]
aAdd(aItem,{"D2_SEGURO",    TRB->TRB_SEGURO})															//[57]
aAdd(aItem,{"D2_RECOPI",		TRB->TRB_RECOPI})															//[53]

cChaveSDE := xFilial("SDE")+TRB->TRB_NUMPED+Space(6)+cCodCli+"1"+DToS(TRB->TRB_EMISSA)+TRB->TRB_ITEMPV+"SM4M010   "+Iif(Len(Alltrim(xFilial("SC5"))) == 4,xFilial("SC5"),"")
SDE->(DbSetOrder(3))
If SDE->(DBSeek(cChaveSDE))
	Aadd(aGrvSDE,{STRZero(nItem,2),CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,3)})		
EndIf
		
AADD(aGrvSD2,	aItem)

AADD(aGrvCalc,{IIF(!Empty(TRB->TRB_DESCALC),.T.,.F.),;
				 TRB->TRB_DESCALC,;
				 TRB->TRB_PDESCA})
		

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |CalcFat090ºAutor  ³Guilherme Spadaccia º Data ³  16/09/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para recalcular os valores de acordo com a quantidadeº±±
±±º          ³ja faturada.                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    
Function CalcFat090(nValor, nPriQnt, nSegQnt)  
Local nRet 		:= 0

Default nPriQnt := SC6->C6_QUANT
Default nSegQnt := SC6->C6_QTDFAT

If SC6->C6_QTDFAT > 0 .Or. nSegQnt != 0
	nRet := Round( (nPriQnt - nSegQnt) * nValor / nPriQnt,2)
Else
	nRet := nValor
EndIf

Return nRet

/*/{Protheus.doc} GetPosDado
Retornar a informação de um determinado campo da TRB
@param aDados, array, Informação do produto
@param cCampo, character, Nome do Campo
@return character, retorna a informação de um determinado campo
@author Bruno Akyo Kubagawa
/*/
Static Function GetPosDado(aDados,cCampo)
Local nPos := 0
Local uRet

If (nPos := GetPos(aDados, cCampo) )> 0
	uRet := aDados[nPos][2]
EndIf

Return uRet

/*/{Protheus.doc} PutPosDado
Atualiza o campo informado na matriz adADOS
@param aDados, array, Informação do produto
@param cCampo, character, Nome do Campo
@PARAM uValor, undefined, valor a atribuir

@return character, retorna a informação de um determinado campo
@author Bruno Akyo Kubagawa
/*/
Static Function PutPosDado(aDados,cCampo, uValor)
Local nPos := 0

If (nPos := GetPos(aDados, cCampo) )> 0
	aDados[nPos][2] := uValor 
EndIf

Return (nPos > 0)

/*/{Protheus.doc} GetPos
Retornar a posição de um determinado campo da TRB
@param aDados, array, Informação do produto
@param cCampo, character, Nome do Campo
@return integer, a posição do campo em aDados
@author Bruno Akyo Kubagawa
/*/
Static Function GetPos(aDados, cCampo)

If cCampo == "PERDES" 
	cCampo := "DESCONT"
ElseIf cCampo == "DENTB6"
	cCampo := "IDENTB6"
ElseIf cCampo == "COMPRD"
	cCampo := "COMISS"
ElseIf cCampo == "ITPEDC"
	cCampo := "ITPEDCL"
EndIf

Return aScan(aDados,{ |X| AllTrim(X[1]) == "D2_"+AllTrim(cCampo)})

/*/{Protheus.doc} ChkCatFin
Retornar a categoria financeira caso seja de todos os pedidos iguais, senão será retornado em branco. 

@return character, Código da categoria financeira
@author Bruno Akyo Kubagawa
/*/
Static Function ChkCatFin()
Local cRet       := Space(TamSX3("EA_CODCAT")[1])
Local cCatFin    := ""
Local nRecTRB    := 0
Local nRecSEA    := 0
Local nOrdSEA    := 0
Local i          := 0
Local lDivCap    := .F.
Local aCat       := {}

nRecSEA := SEA->(Recno())
nOrdSEA := SEA->(IndexOrd())
SEA->(dbSetOrder(1))

nRecTRB := TRB->(Recno())
TRB->(DbGoTop())

While TRB->(!Eof())
	If aScan(aCat,{ |X| X[1] == TRB->TRB_NUMPED }) == 0 .And. ;
		SEA->(dbSeek(xFilial("SEA")+TRB->TRB_NUMPED))
		If aScan(aCat,{ |X| X[2] == SEA->EA_CODCAT } ) == 0
			aAdd(aCat,{TRB->TRB_NUMPED,SEA->EA_CODCAT})
		EndIf
	EndIf
	TRB->(DbSkip())
EndDo

For i := 1 To Len(aCat)
	If i == 1
		cCatFin := aCat[i][2]
	EndIf
	If AllTrim(Upper(cCatFin)) <> AllTrim(Upper(aCat[i][2]))
		lDivCap:=.T.
		Exit	
	EndIf
Next

If !lDivCap .And. !Empty(cCatFin)
	cRet := cCatFin
EndIf

TRB->(DbGoTo(nRecTRB))
SEA->(DbGoTo(nRecSEA))
TRB->(DbSetOrder(nOrdSEA))

Return cRet

/*/{Protheus.doc} ValInadi
Retornar retorna se o cliente esta inadimplente e bloqueia os pedidos selecionados.
@param cCodPes, character, Código da Pessoa

@return boolean, esta inadimplente
@author Wilson Jorge Tedokon
/*/
Static Function ValInadi(cCodPes)
Local lRet       := .T.
Local lInadi     := IsInadi(cCodPes,,,)
Local nI         := 0
Local aArea      := GetArea()

If lInadi
	DbSelectArea("SC5")
	DbSetOrder(1)
	
	For nI := 1 to Len(aArqPed)
		If aArqPed[nI][1]
			If DbSeek(xFilial("SC5")+aArqPed[nI][2]) .And. Empty(SC5->C5_USULCRE)
				Reclock("SC5",.F.)
				C5_STATUS := "9"
				MsUnlock()
				lRet      := .F.     
			EndIf		
		EndIf
	Next nI
EndIf
	
RestArea(aArea)

Return lRet

/*/{Protheus.doc} pedLine
Verifica se o usuário utiliza importação de balança. Caso utilize, retornará o array
contendo a posição do ID do pedido para montar o grid do faturamento múltiplo/parcial.

@param lArqBala, boolean, .T. caso o usuário utilize importação de balança.
@return character, informações que devem constar nas linhas dos pedidos
@author Paulo Vinicius Barbosa
@since 08/09/2014
/*/

Static Function pedLine(lArqBala)
Local cRet

If lArqBala
	cRet := "{If(aArqPed[oListBox:nAt,1], oOk ,oNo), aArqPed[oListBox:nAT][6], aArqPed[oListBox:nAT][2], aArqPed[oListBox:nAT][3], aArqPed[oListBox:nAT][4], aArqPed[oListBox:nAT][5]}"
Else
	cRet := "{If(aArqPed[oListBox:nAt,1], oOk, oNo), aArqPed[oListBox:nAT][2], aArqPed[oListBox:nAT][3], aArqPed[oListBox:nAT][4], aArqPed[oListBox:nAT][5]}"
EndIf

Return cRet

Function SmIsFatParc()

Return lIsInParc