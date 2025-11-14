#include "protheus.CH"
#include "COLORS.CH"
#INCLUDE "TOPCONN.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunao    ณ CSMFAA06 ณ Autor ณ Jose Choite Kita Jr.  ณ Data ณ 29/05/01 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriao ณ Operacoes                                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Factoring                                                  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿

01 LCA_ITEM
02 LCA_CODBAR
03 LCA_BANDOC
04 LCA_NUMDOC
05 LCA_PARDOC
06 LCA_CGCSAC
07 LCA_NOMSAC
08 LCA_FLOATI
09 LCA_VENCTO
10 LC8_VENCRE
11 LCA_VALDOC
12 LCA_CODBCO
13 LCA_PRAZO
14 LCA_FATPER
15 LCA_VALLIQ
16 LCA_SEQDOC
17 LCA_CODSAC
18 LCA_LOJA
19 LCA_PREFIX


*/

Template Function TFACA06()
Local aCores	:= { {"LC8_SITOPE=='1'" ,'BR_VERDE'} ,; 	// Aberta
					{"LC8_SITOPE=='0'" ,'BR_AMARELO'} ,; // Gravada (Sem Financeiro)
					{"LC8_SITOPE=='2'" ,'BR_VERMELHO'}} //  Paga

SetPrvt("PAG,cString,lAbortPrint,NLIN,NOMEPROG")
SetPrvt("WNREL,CDESC1,CDESC2,CDESC3,LHABILDICT,AORDEMINDEX")
SetPrvt("LHABILCOMPR,CTAMRELATO,ARETURN,NLASTKEY,CCABEC1,CCABEC2")
SetPrvt("NomeProg,nTipo,CTITULO")
SetPrvt("nTotBruto,nTotLiqui,cTipope")

Private aRotina := MenuDef()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define o cabecalho da tela de atualizacoes                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private cCadastro := OemToAnsi("Operacoes" )

ChkTemplate("FAC")


dbSelectArea("LC9") // Parametros
dbgotop()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ponto de entrada para ser utilizado antes do Browse          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ExistBlock("T100BROW")
	ExecBlock("T100BROW",.F.,.F.)
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Endereca a funcao de BROWSE                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cAlias := "LC8"
mBrowse(6, 1,22,75,"LC8",,,,,,aCores)
dbSelectArea("LC8")
RetIndex("LC8")
DbsetOrder(1)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TFACA061 บAutor  ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Monta Tela de operacao                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function TFACA061(nOpc)

Local nCntFor:=0
Local _ni:=0
Local bCampo   := { |nCPO| Field(nCPO) }
Local aret:={"naovazio(M->LC8_DATOPE)",.t.}
Local aButtonUsr :={}
Local aButtons := {}     
lOCAL nI :=1

Private aTELA[0][0],aGETS[0]
Private aCpoEnchoice  :={}
Private aCols := {} , aHeader := {}
Private cTitulo , cAliasEnchoice , cAliasGetD , cLinOk , cTudOk , cFieldOk , nLinhas := 0
Private cDelOk

DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("LC8")

While !Eof().And.(x3_arquivo=="LC8")

	If X3USO(x3_usado) .And. cNivel>=x3_nivel
		AADD(aCpoEnchoice,x3_campo)
	Endif
	
	&("M->"+x3_campo):= CriaVar(x3_campo)
	
	dbSkip()
End


Estorna := .F.
Visual  := .F.
Exclui  := .F.

If nOpc == 3 		// INCLUIR
	nOpcE := 3
	nOpcG := 3
Elseif nOpc == 4    // ALTERAR
	nOpcE := 4
	nOpcG := 4
Elseif nOpc == 2	// VISUALIZAR
	nOpcE := 2
	nOpcG := 2
	Visual  := .T.
Elseif nOpc == 6	// Estorna Financeiro
	nOpcE := 2
	nOpcG := 2
	Estorna := .T.
Else
	nOpcE := 5      // EXCLUIR
	nOpcG := 5
	Exclui  := .T.
Endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria aHeader e aCols da GetDados                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

dbSelectArea("SX3")
DbSetOrder(1)
dbSeek("LCA")

While !Eof().And.(x3_arquivo=="LCA")
	
	If X3USO(x3_usado) .And. cNivel>=x3_nivel .And. alltrim(x3_campo) $ "LCA_ITEM#LCA_CODBAR#LCA_BANDOC#LCA_NUMDOC#LCA_PARDOC#LCA_CGCSAC#LCA_NOMSAC#LCA_FLOATI#LCA_VENCTO#LCA_VENCRE#LCA_VALDOC#LCA_CODBCO#LCA_PRAZO#LCA_FATPER#LCA_VALLIQ#LCA_SEQDOC#LCA_CODSAC#LCA_LOJA#LCA_PREFIX#LCA_NATURE"
		Aadd(aHeader,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal,x3_valid,;
		x3_usado, x3_tipo, x3_arquivo, x3_context, x3_relacao, x3_reserv } )
	Endif
	&("M->"+x3_campo) := CriaVar(x3_campo)
	dbSkip()
End


If !Inclui
	DbSelectArea("LC8")
	For nCntFor:=1 TO FCount()
		M->&(EVAL(bCampo,nCntFor)) := FieldGet(nCntFor)
	Next
EndIf

// Carrega valores
IF Inclui
	nFaceInfo  := 0
	//M->LCA_ITEM := "001"
	//aCols[1,1]   := M->LCA_ITEM
	nTotVOpe     := 0  // Valor da operacao
	nTotlOpe     := 0  // Liquido da operacao
ELSE
	nFaceInfo := M->LC8_VALOPE
	//aColsAce := {}
	//aColsAce := aClone(aCols)
	nTotVOpe := M->LC8_VALOPE
	nTotlOpe := M->LC8_LIQOPE
ENDIF



if nOpc <> 3 //se nao for inclusao
	
	dbSelectArea("LCA")
	dbSetOrder(1)
	dbgotop()
	dbseek(xFilial("LCA")+M->LC8_NUMOPE)
	
	While !eof() .And. LCA->LCA_FILIAL+LCA->LCA_NUMOPE == xFilial("LCA")+M->LC8_NUMOPE
		
		AADD(aCols,Array(Len(aHeader)+1))
		For _ni:=1 to Len(aHeader)
			aCols[Len(aCols),_ni]:=If(aHeader[_ni,10] # "V",FieldGet(FieldPos(aHeader[_ni,2])),CriaVar(aHeader[_ni,2]))
		Next
		aCols[Len(aCols),Len(aHeader)+1]:=.F.
		
		DbSelectArea("LCA")
		DbSkip()
		
	EndDo
	
EndIf


If Len(aCols) == 0
	aCols:={Array(Len(aHeader)+1)}
	aCols[1,Len(aHeader)+1]:=.F.
	
	For _ni:=1 to Len(aHeader)
		aCols[1,_ni]:=CriaVar(aHeader[_ni,2])
	Next
EndIf


IF nOpc == 4    // ALTERAR
	IF substr(M->LC8_SITOPE,1,1) == "1"
		MsgStop("Estorne o financeiro para alterar","Operacao nao pode ser alterada")
		return
	ENDIF
	
	IF substr(M->LC8_SITOPE,1,1) == "2"
		MsgStop("Operacao ja foi paga","Operacao paga nao pode ser alterada")
		return
	ENDIF
ENDIF


If nOpc == 6    // ESTORNO
	If substr(M->LC8_SITOPE,1,1) == "2"
		MsgStop("Operacao ja foi paga","Financeiro nao pode ser estornado")
		return
	ENDIF
	IF substr(M->LC8_SITOPE,1,1) == "0"
		MsgStop("Situacao Gravada nao possui financeiro","Financeiro nao pode ser estornado")
		return
	ENDIF
ENDIF



If Len(aHeader) > 0
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Executa a Modelo 3                                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cTitulo       :="Operacoes"
	cAliasEnchoice:="LC8"
	cAliasGetD    :="LCA"
	cLinOk        :="T_LOK_A06()"
	cTudOk        :="T_TOK_A06"
	cFieldOk      :="T_FOK_A06()"
	cDelOK        := "T_FDelOk()"
	nLinhas       := 99
	nOpca         := 2
	lPriVez := .t.
	
	
	aTipDoc    := {"0-Cheque","1-Duplicata"}
	nTipDoc    := ascan(aTipDoc,substr(M->LC8_TIPDOC,1,1))  // Para posicionar vetor na tela
	
	aSitOpe    := {"0-Gravada","1-Aberto","2-Paga"}
	nSitOpe    := ascan(aSitOpe,substr(M->LC8_SITOPE,1,1))  // Para posicionar vetor na tela
	
	aTipOpe    := {"0-Acerto","1-Normal"}
	nTipOpe    := ascan(aTipOpe,substr(M->LC8_TIPOPE,1,1))  // Para posicionar vetor na tela
	
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Define variaveis                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cNomCli    := Space(40)
	nVLimSac   := 0	// valor limite do sacado
	nVAbeSac   := 0 // valor em aberto do sacado
	nVLimCli   := 0 // valor limite do cliente
	nVAbeCli   := 0 // valor em aberto do cliente
	cTipoCli	  := 0
	
	cLCliExc := LC9->LC9_EXCLC   // Quando excede o limite do fornecedor de docs  1-Alerta 0-Bloqueia
	cLSacExc := LC9->LC9_EXCLS   // Quando excede o limite do cliente sacado   1-Alerta 0-Bloqueia
	cNegati  := LC9->LC9_NEGATI  // Procedimento se sacado estiver negativado  1-Alerta 0-Bloqueia
	cSocio   := LC9->LC9_SOCIO   // Procedimento se sacado for socio na empresa do cliente 1-Alerta 0-Bloqueia
	cParent  := LC9->LC9_PARENT  // Procedimento se sacado for parente do cliente 1-Alerta 0-Bloqueia
	cSacDup  := LC9->LC9_SACDUP  // Procedimento se sacado for digitado mais de uma vez na mesma operacao 1-Alerta 0-Bloqueia
	cExcDoc  := LC9->LC9_EXCDOC  // Quando excede o limite do cliente sacado   1-Alerta 0-Bloqueia
	nMaxDoc  := LC9->LC9_MAXDOC   // Valor maximo por documento   // Valor maximo por documento
	cVerVal  := LC9->LC9_VERVAL  // Confere valor digitado com apurado ? 1-Sim 0-Nao
	nDCPMF	 := LC9->LC9_DCPMF   // Dias minimos para cobranca de CPMF
	nAdvMin  := LC9->LC9_ADVMIN  // Percentual minimo de ad-valorem
	nAdvMax  := LC9->LC9_ADVMAX  // Percentual maximo de ad-valorem
	nSomadi	 := LC9->LC9_SOMADI  // Dias a somar para calculo do vencimento real
	nCobrCh := LC9->LC9_COBRCH   // Despesa com cheque
	nCobrDp := LC9->LC9_COBRDP   // Despesa com duplicata
	
	nQtdDoc := IF(Inclui,0,M->LC8_QTDDOC)  // Qtde de documentos informado
	
	
	if Empty(M->LC8_DATOPE) .and. nOpc == 3 // inclusao
		M->LC8_DATOPE := dDataBase
	Endif
	
	IF !Inclui
		ValidCli(.f.)
	ENDIF
	
	//Ponto de entrada para alterar o VALID e o WHEN do campo LC8_DATOPE
	If Existblock("TFVALDT")
		aRet:=Execblock("TFVALDT",.f.,.f.,{aRet})
	EndIf

	If ExistBlock("TFAC06BT",,.T.)
		aButtonUsr := ExecBlock("TFAC06BT",.F.,.F.)
		If ValType(aButtonUsr) == "A"
			For nI := 1 To Len(aButtonUsr)
				Aadd(aButtons,aClone(aButtonUsr[nI]))
			Next nI
		EndIf
	EndIf
	
	DEFINE MSDIALOG oDlg TITLE cTitulo From 3,10 to 40.8,103 of oMainWnd
	
	SetEnch("")  //Usada no inicio da Enchoice
	@ 013,004 SAY OemToAnsi("                 Numero") of oDlg PIXEL COLOR CLR_BLUE
	@ 013,054 MSGET oNumero VAR M->LC8_NUMOPE  PICTURE "@999999" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
	@ 013,144 SAY OemToAnsi("                   Data") of oDlg PIXEL COLOR CLR_BLUE
	@ 013,194 MSGET oDatOpe VAR M->LC8_DATOPE  PICTURE "@D" VALID aRet[1] SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK when aRet[2]
	@ 013,254 SAY OemToAnsi(" Tipo de Operacao") of oDlg PIXEL COLOR CLR_BLUE
	@ 013,304 MSCOMBOBOX oTipOpe VAR M->LC8_TIPOPE SIZE 40,50 COLOR CLR_BLACK ITEMS aTipOpe OF oDlg PIXEL when .F.
	@ 026,004 SAY OemToAnsi("Tipo de Documento") of oDlg PIXEL COLOR CLR_BLUE
	@ 026,054 MSCOMBOBOX oTipDoc VAR M->LC8_TIPDOC SIZE 70,50 COLOR CLR_BLACK ITEMS aTipDoc OF oDlg PIXEL when .T.
	@ 026,254 SAY OemToAnsi("               Situacao") of oDlg PIXEL COLOR CLR_BLUE
	@ 026,304 MSCOMBOBOX oSitOpe VAR M->LC8_SITOPE SIZE 40,50 COLOR CLR_BLACK ITEMS aSitOpe OF oDlg PIXEL when .F.
	@ 039,004 SAY OemToAnsi("             Fornecedor") of oDlg PIXEL COLOR CLR_BLUE
	@ 039,054 MSGET oCodCli VAR M->LC8_CODCLI  PICTURE "@E!" valid existcpo("SA2",M->LC8_CODCLI,1) F3 "L22" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK when .T.
	@ 039,094 MSGET oLoja   VAR M->LC8_LOJA    PICTURE "@E 99"  VALID existcpo("SA2",M->LC8_CODCLI+M->LC8_LOJA,1) .AND. ValidCli(.t.) SIZE 15,4 OF oDlg PIXEL COLOR CLR_BLACK //when .f.
	@ 039,114 MSGET oNomCli VAR cNomCli        PICTURE "@!" SIZE 120,4 OF oDlg PIXEL COLOR CLR_BLACK when .f.
	@ 039,254 SAY OemToAnsi("               Vendedor") of oDlg PIXEL COLOR CLR_BLUE
	@ 039,304 MSGET oCodOpe VAR M->LC8_VEND   PICTURE "@E 999999" VALID LeComis(.T.) .and. vazio(M->LC8_VEND) .or. existcpo("SA3",M->LC8_VEND,1) F3 "SA3" SIZE 40,4 OF oDlg PIXEL COLOR CLR_BLACK when .T.
	@ 052,001 FOLDER oFolder SIZE 367,99 OF oDlg PROMPTS "Valores Informados","Fatores","Percentuais" PIXEL
	
	// Posiciona combobox
	oTipOpe:Nat := nTipOpe
	oTipDoc:Nat := nTipDoc
	oSitOpe:Nat := nSitOpe
	&& Abas do Folder
	INIFOLDER("oFolder",3)
	
	//	FAba(1)valores informados
	@ 004,004 SAY OemToAnsi("     Qtd Documentos")  of oFolder:aDialogs[1] PIXEL COLOR CLR_BLUE
	@ 004,054 MSGET oQtdDocI VAR M->LC8_QTDDOC  PICTURE "9999999" valid CalcDesp() SIZE 50,4 OF oFolder:aDialogs[1] PIXEL COLOR CLR_BLACK when .T.
	@ 017,004 SAY OemToAnsi("      Valor de Face")  of oFolder:aDialogs[1] PIXEL COLOR CLR_BLUE
	@ 017,054 MSGET oFaceInfo VAR nFaceInfo  PICTURE "@E 99,999,999.99" Valid nFaceInfo>=0 .AND. VerLimi("C",nVLimCli,nVAbeCli,nFaceInfo) .And. ValidCli(.t.) SIZE 50,4 OF oFolder:aDialogs[1] PIXEL COLOR CLR_BLACK when .T.
	@ 030,004 SAY OemToAnsi("      Natureza")  of oFolder:aDialogs[1] PIXEL COLOR CLR_BLUE
	@ 030,054 MSGET oNature VAR M->LC8_NATURE  PICTURE "@!" valid existcpo("SED",M->LC8_NATURE,1) F3 "SED"  SIZE 50,4 OF oFolder:aDialogs[1] PIXEL COLOR CLR_BLACK when .T.
	@ 043,004 SAY OemToAnsi("      Carteira")  of oFolder:aDialogs[1] PIXEL COLOR CLR_BLUE
	@ 043,054 MSGET oCodBco VAR M->LC8_CODBCO  PICTURE "@!" valid vazio(M->LC8_CODBCO) .or. existcpo("SA6",M->LC8_CODBCO,1) F3 "SA6"  SIZE 50,4 OF oFolder:aDialogs[1] PIXEL COLOR CLR_BLACK when .T.
	
	@ 004,200 SAY OemToAnsi("     Rec Pendencias") of oFolder:aDialogs[1] PIXEL COLOR CLR_BLUE
	@ 004,260 MSGET oRecPen VAR M->LC8_RECPEN  PICTURE "@E 99,999,999.99" Valid CalcGer() SIZE 50,4 OF oFolder:aDialogs[1] PIXEL COLOR CLR_BLACK when .T.
	@ 017,200 SAY OemToAnsi("           Despesas")  of oFolder:aDialogs[1] PIXEL COLOR CLR_BLUE
	@ 017,260 MSGET oValDsp VAR M->LC8_VALDSP  PICTURE "@E 99,999,999.99" Valid CalcGer() SIZE 50,4 OF oFolder:aDialogs[1] PIXEL COLOR CLR_BLACK when .T.
	@ 030,200 SAY OemToAnsi("        Abatimentos")  of oFolder:aDialogs[1] PIXEL COLOR CLR_BLUE
	@ 030,260 MSGET oValAba VAR M->LC8_VALABA  PICTURE "@E 99,999,999.99" Valid CalcGer() SIZE 50,4 OF oFolder:aDialogs[1] PIXEL COLOR CLR_BLACK when .T.
	@ 043,200 SAY OemToAnsi("         Acrescimos")  of oFolder:aDialogs[1] PIXEL COLOR CLR_BLUE
	@ 043,260 MSGET oValAcr VAR M->LC8_VALACR PICTURE "@E 99,999,999.99" Valid CalcGer() SIZE 50,4 OF oFolder:aDialogs[1] PIXEL COLOR CLR_BLACK when .T.
	//@ 056,200 SAY OemToAnsi("Liquido da Operacao")  of oFolder:aDialogs[1] PIXEL COLOR CLR_BLUE
	//@ 056,260 MSGET oLiqOpe VAR M->LC8_LIQPAG PICTURE "@E 99,999,999.99" SIZE 40,4 OF oFolder:aDialogs[1] PIXEL COLOR CLR_BLACK when .F.
	
	
	//	FAba(2) fatores
	@ 014,004 SAY OemToAnsi("       Taxa Efetiva")  of oFolder:aDialogs[2] PIXEL COLOR CLR_BLUE
	@ 014,054 MSGET oTaxEfe VAR M->LC8_TAXEFE  PICTURE "@E 999.999999" SIZE 50,4 OF oFolder:aDialogs[2] PIXEL COLOR CLR_BLACK when .f.
	@ 027,004 SAY OemToAnsi("      Fator Nominal")  of oFolder:aDialogs[2]  PIXEL COLOR CLR_BLUE
	@ 027,054 MSGET oFatNeg VAR M->LC8_FATNEG  PICTURE "@E 999.999999" Valid CalcGer() SIZE 40,4 OF oFolder:aDialogs[2] PIXEL COLOR CLR_BLACK  when .T.
	@ 040,004 SAY OemToAnsi("   Fator do Periodo")  of oFolder:aDialogs[2] PIXEL COLOR CLR_BLUE
	@ 040,054 MSGET oFatPer VAR M->LC8_FATPER  PICTURE "@E 999.999999" SIZE 50,4 OF oFolder:aDialogs[2] PIXEL COLOR CLR_BLACK when .f.
	
	//	FAba(3) percentuais
	@ 004,004 SAY OemToAnsi("             CPMF")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 004,054 MSGET oPerCPM VAR M->LC8_PERCPM  PICTURE "@E 999.99" Valid CalcGer() SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .T.
	@ 004,200 SAY OemToAnsi("     Valor de CPMF")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 004,260 MSGET oValCPM VAR M->LC8_VALCPM  PICTURE "@E 99,999,999.99" SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .f.
	@ 017,004 SAY OemToAnsi("       Ad.Valorem")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 017,054 MSGET oPerADV VAR M->LC8_PERADV  PICTURE "@E 999.99" Valid ValidFai ("ADV") .and. CalcGer() SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .T.
	@ 017,200 SAY OemToAnsi(" Valor Ad.Valorem")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 017,260 MSGET oValADV VAR M->LC8_VALADV  PICTURE "@E 99,999,999.99" SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .f.
	@ 030,004 SAY OemToAnsi("              ISS")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 030,054 MSGET oPerISS VAR M->LC8_PERISS  PICTURE "@E 999.99" Valid CalcGer() SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .T.
	@ 030,200 SAY OemToAnsi("     Valor de ISS")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 030,260 MSGET oValISS VAR M->LC8_VALISS  PICTURE "@E 99,999,999.99" SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .f.
	@ 043,004 SAY OemToAnsi("              IOF")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 043,054 MSGET oPerIOF VAR M->LC8_PERIOF  PICTURE "@E 999.99" Valid CalcGer() SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .T.
	@ 043,200 SAY OemToAnsi("     Valor de IOF")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 043,260 MSGET oValIOF VAR M->LC8_VALIOF  PICTURE "@E 99,999,999.99" SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .f.

	@ 056,004 SAY OemToAnsi("      Adicional IOF")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 056,054 MSGET oPadIOF VAR M->LC8_PADIOF  PICTURE "@E 999.99" Valid CalcGer() SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .T.
	@ 056,200 SAY OemToAnsi("     Valor Ad. de IOF")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 056,260 MSGET oVadIOF VAR M->LC8_VADIOF  PICTURE "@E 99,999,999.99" SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .f.

	
	@ 069,004 SAY OemToAnsi("         Comissao")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 069,054 MSGET oPerCom VAR M->LC8_PERCOM  PICTURE "@E 999.99" Valid CalcGer() SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .T.
	@ 069,200 SAY OemToAnsi("Valor da Comissao")  of oFolder:aDialogs[3] PIXEL COLOR CLR_BLUE
	@ 069,260 MSGET oValCom VAR M->LC8_VALCOM  PICTURE "@E 99,999,999.99" SIZE 40,4 OF oFolder:aDialogs[3] PIXEL COLOR CLR_BLACK when .f.
	oGetDados:=MsGetDados():New(143,001,231,367,nOpcG,cLinOk,cTudOk,"",.T.,,,,nLinhas,cFieldOk,,,CDELOK,oDlg)
	oGetDados:oBrowse:bChange     := {|| T_SaltaCol() }
	oGetDados:nMax:=99
	
	@ 240,004 SAY OemToAnsi("Qtd Documentos") of oDlg PIXEL COLOR CLR_BLUE
	@ 240,054 MSGET oQtdDoc  VAR nQtdDoc  PICTURE "999999" SIZE 50,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
	@ 253,004 SAY OemToAnsi("   Prazo Medio") of oDlg PIXEL COLOR CLR_BLUE
	@ 253,054 MSGET oPrzMed  VAR M->LC8_PRZMED  PICTURE "@E 999.99" SIZE 50,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
	@ 266,004 SAY OemToAnsi(" Valor de Face") of oDlg PIXEL COLOR CLR_BLUE
	@ 266,054 MSGET oTotVOpe VAR nTotVOpe  PICTURE "@E 99,999,999.99" SIZE 50,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
	
	@ 240,200 SAY OemToAnsi("    Compra do Ativo") of oDlg PIXEL COLOR CLR_BLUE
	@ 240,260 MSGET oDspAtv  VAR M->LC8_DSPATV  PICTURE "@E 99,999,999.99" SIZE 50,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
	@ 253,200 SAY OemToAnsi("Liquido da Operacao") of oDlg PIXEL COLOR CLR_BLUE
	@ 253,260 MSGET oTotLOpe VAR nTotLOpe  PICTURE "@E 99,999,999.99" SIZE 50,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
	@ 266,200 SAY OemToAnsi("   Liquido Liberado") of oDlg PIXEL COLOR CLR_BLUE
	@ 266,260 MSGET oLiqPag  VAR M->LC8_LIQPAG  PICTURE "@E 99,999,999.99" SIZE 50,4 OF oDlg PIXEL COLOR CLR_BLACK  when .f.
	@ 240,310 BUTTON oAltSac PROMPT OemToAnsi("Alt.Sacado") OF oDlg SIZE 50,11 PIXEL  ACTION AltSac(aCols[n,6])
	
	ACTIVATE MSDIALOG oDlg ON INIT (EnChoiceBar(oDlg,{||nOpca := 1, if(TOK_A06("S"),oDlg:End(),.f.) }, {||nOpca := 2,oDlg:End()}, FAba(1), aButtons )) CENTER
EndIf


if nOpca == 2
	RollBackSx8()
Endif

Return





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SaltaCol บAutor  ณJose Choite Kita Jr.บ Data ณ   07/13/00  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Salta Colunas na getdados                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function SaltaCol()

if type("aCols[n,1]") # "U"
	If empty(aCols[n,1])
		IF substr(M->LC8_TIPDOC,1,1) == "0" // Cheque
			oGetDados:oBrowse:GoRight()
			oGetDados:oBrowse:GoRight()
		ELSE
			oGetDados:oBrowse:GoRight()
			oGetDados:oBrowse:GoRight()
			oGetDados:oBrowse:GoRight()
		ENDIF
		
	Endif
Endif
Return()






/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FGrava   บAutor  ณJose Choite Kita Jr.บ Data ณ  29/02/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava dados da operacao                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FGrava()
Local i:=0

If Exclui //!inclui .and. !Altera
	
	IF ExcluiFin()
		
		// Exclui Operacao
		RecLock("LC8",.F.)
		dbdelete()
		MsUnlock()
		WriteSx2("LC8") //Marca no SX2 um registro deletado
		
		// Exclui Itens da Operacao
		DbSelectArea("LCA")
		DbSetOrder(1)
		for i:=1 to len(Acols)
			if dbseek(xFilial("LCA")+M->LC8_NUMOPE+acols[i,1])
				RecLock("LCA",.F.)
				dbdelete()
				MsUnlock()
				WriteSx2("LCA") //Marca no SX2 um registro deletado
				MsUnlock()
			endif
		Next
		
	ENDIF
	
Elseif Inclui .or. Altera
	
	
	// Itens da operacao
	M->LC8_QTDDOC := 0
	DbSelectArea("LCA")
	For i:=1 to len(aCols)
		If !aCols[i,len(aCols[i])]
			M->LC8_QTDDOC++
			DbSelectArea("LCA")
			if dbseek(xFilial("LCA")+M->LC8_NUMOPE+acols[i,1])
				RecLock("LCA",.F.)
			else
				RecLock("LCA",.T.)
			endif
			
			LCA_FILIAL  := xFilial("LCA")
			LCA_NUMOPE  := M->LC8_NUMOPE
			LCA_ITEM    := aCols[i,1]  //ITEM
			LCA_BANDOC  := aCols[i,3]  // BANCO DO DOCUMENTO , QDO CHEQUE
			LCA_NUMDOC  := acols[i,4]  // NUMERO DO DOCUMENTO
			LCA_PARDOC  := acols[i,5]  // PARCELA
			LCA_CGCSAC  := acols[i,6]  // CGC_CPF DO CLEINTE SACADO
			LCA_FLOATI  := acols[i,8]  // FLOATING
			LCA_VENCTO  := acols[i,9]  // VENCIMENTO ORIGINAL
			LCA_VENCRE  := acols[i,10] // VENCIMENTO REAL
			LCA_VALDOC  := acols[i,11] // VALOR DO DOCUMENTO
			LCA_CODBCO  := acols[i,12] // CARTEIRA
			LCA_PRAZO   := acols[i,13] // PRAZO
			LCA_FATPER  := acols[i,14] // FATOR PERIODO
			LCA_VALLIQ  := acols[i,15] // VALOR LIQUIDO
			IF empty(LCA_SEQDOC)
				nSeqDoc := GETSX8NUM("LCA","LCA_SEQDOC")
				LCA_SEQDOC  := nSeqDoc
				ConfirmSx8("LCA")
			ENDIF
			LCA_CODSAC  := acols[i,17] //SA1->A1_COD
			LCA_LOJA    := acols[i,18] //SA1->A1_LOJA
			LCA_PREFIX := acols[i,19]
			LCA_NATURE := acols[i,20]
			MsUnlock()
		Else
			if dbseek(xFilial("LCA")+M->LC8_NUMOPE+acols[i,1])
				RecLock("LCA",.F.)
				dbdelete()
				MsUnlock()
				WriteSx2("LCA") //Marca no SX2 um registro deletado
			endif
		Endif
	Next
	
	
	// Cabecalho da operacao
	DbSelectArea("LC8")
	DbSetOrder(1)
	if dbseek(xFilial("LC8")+M->LC8_NUMOPE)
		RecLock("LC8",.F.)
	else
		RecLock("LC8",.T.)
	endif
	LC8_FILIAL := xFilial("LC8")
	LC8_NUMOPE := M->LC8_NUMOPE  // NUMERO DA OPERACAO
	LC8_DATOPE := M->LC8_DATOPE  // DATA DA OPERACAO
	LC8_TIPOPE := M->LC8_TIPOPE  // TIPO DA OPERACAO     1-Normal  0-Acerto
	LC8_TIPDOC := M->LC8_TIPDOC  // TIPO DO DOCUMENTO    0-Cheque  1-Duplicata
	LC8_SITOPE := M->LC8_SITOPE  // SITUACAO DA OPERACAO 0-Gerado  1-Aberto  2-Pago
	LC8_CODCLI := M->LC8_CODCLI  // CODIGO DO FORNECEDOR DE DOCUMENTOS
	LC8_LOJA   := M->LC8_LOJA    // LOJA DO FORNECEDOR DE DOCUMENTOS
	LC8_VEND   := M->LC8_VEND    // CODIGO DO VENDEDOR
	LC8_FATNEG := M->LC8_FATNEG  // FATOR NEGOCIADO
	LC8_TAXEFE := M->LC8_TAXEFE  // TAXA EFETIVA
	LC8_FATPER := M->LC8_FATPER  // FATOR PERIODO
	LC8_PERCPM := M->LC8_PERCPM  // PERCENTUAL DE CPMF
	LC8_VALCPM := M->LC8_VALCPM  // VALOR DE CPMF
	LC8_PERADV := M->LC8_PERADV  // PERCENTUAL DE AV-VALOREM
	LC8_VALADV := M->LC8_VALADV  // VALOR DE AV-VALOREM
	LC8_PERISS := M->LC8_PERISS  // PERCENTUAL DE ISS
	LC8_VALISS := M->LC8_VALISS  // VALOR DE ISS
	LC8_PERIOF := M->LC8_PERIOF  // PERCENTUAL DE IOF
	LC8_VALIOF := M->LC8_VALIOF  // VALOR DE IOF
	LC8_PADIOF  := M->LC8_PADIOF  // PERCENTUAL ADICIONAL DE IOF   
   LC8_VADIOF  := M->LC8_VADIOF  // VALOR ADICIONAL DE IOF   
	LC8_PERCOM := M->LC8_PERCOM  // PERCENTUAL DE COMISSAO
	LC8_VALCOM := M->LC8_VALCOM  // VALOR DE COMISSAO
	LC8_QTDDOC := M->LC8_QTDDOC  // QUANTIDADE DE DOCUMENTOS
	LC8_VALOPE := M->LC8_VALOPE  // VALOR DE FACE DA OPERACAO
	LC8_RECPEN := M->LC8_RECPEN  // VALOR DE PENDENCIAS
	LC8_VALDSP := M->LC8_VALDSP  // VALOR DE DESPESAS
	LC8_DSPATV := M->LC8_DSPATV  // DESPESA DE COMPRA DO ATIVO
	LC8_VALABA := M->LC8_VALABA  // ABATIMENTOS
	LC8_PRZMED := M->LC8_PRZMED  // PRAZO MEDIO
	LC8_VALACR := M->LC8_VALACR  // VALOR DE ACRESCIMO
	LC8_LIQOPE := M->LC8_LIQOPE  // LIQUIDO DA OPERACAO
	LC8_LIQPAG := M->LC8_LIQPAG  // LIQUIDO A PAGAR
	LC8_NATURE := M->LC8_NATURE  // NATUREZA
	IF Inclui
		ConfirmSx8("LC8")
	ENDIF
	MsUnlock()
	
endif

if inclui .OR. Altera
	
	If substr(M->LC8_SITOPE,1,1)  == "0" // Se situacao estiver aberta
		if T_MsgSimNao("Financeiro","Gera financeiro ?")
			Begin Transaction
			GravaFin()
			End Transaction
		Endif
	Endif
	
endif


IF Estorna
	if MsgYesNo("Estorna financeiro ?","")
		
		IF ExcluiFin()
			
			// Atualiza Situacao para Aberta
			DbSelectArea("LC8")
			RecLock("LC8",.F.)
			LC8->LC8_SITOPE := "0"
			MsUnlock()
			
		ENDIF
	endif
	
ENDIF

return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGravaFin  บAutor  ณJose Choite Kita Jr.บ Data ณ  29/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Grava dados do financeiro                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GravaFin()
LOCAL I
LOCAL cItem
LOCAL aAcolsAnt
Local lJurosCR 	:= ExistBlock("TFAJUROS")
Local nJuros:= 0

// Gravacao do titulo a pagar
aTitPag := {	{"E2_PREFIXO"		,'OPE',Nil},;
{"E2_NUM"		,M->LC8_NUMOPE,Nil},;
{"E2_PARCELA"	,' ',Nil},;
{"E2_TIPO"	,'NF ',Nil},;
{"E2_NATUREZ"	,M->LC8_NATURE,Nil},;
{"E2_FORNECE"	,M->LC8_CODCLI,Nil},;
{"E2_LOJA"	,M->LC8_LOJA,Nil},;
{"E2_EMISSAO"	,M->LC8_DATOPE,NIL},;
{"E2_VENCTO"	,M->LC8_DATOPE,NIL},;
{"E2_NUMOPE"	,M->LC8_NUMOPE,NIL},;
{"E2_HIST"	,"Operacao " + M->LC8_NUMOPE,NIL},;
{"E2_VALOR"	,M->LC8_LIQPAG,Nil}}

DbSelectArea("SA2")
DbSetOrder(1)

lMsErroAuto := .f.
MSExecAuto({|x,y,z| FINA050(x,y,z)},aTitPag,,3)
If lMsErroAuto
	mostraerro()
	DisarmTransaction()
	break
EndIf



//Atualiza movimentos do fornecedor de documentos
T_AtuMov("SA2",LC8->LC8_CODCLI+LC8->LC8_LOJA,nTotVOpe,"+")


// Gravacao dos titulos a receber
For i:=1 to len(aCols)
	If !aCols[i,len(aCols[i])]
		
		// Posiciona sacado
		dbselectArea("SA1")
		dbsetorder(3)
		dbseek(xFilial("SA1")+acols[i,6])
		dbsetorder(1)
		
		If  !aCols[i,len(aCols[i])]  // Verifica se esta marcado para delecao
			
			DbSelectArea("SE1")
			DbSetOrder(1) //E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
			//DbSetOrder(?) //E1_FILIAL+E1_NUM+E1_PARCELA+E1_TIPO
			cPrefixo := "001"  // prefixo padrao
			cTipDoc  := if(LC8->LC8_TIPDOC=="0","CH ","DP ")
			nPrefixo := 1
			
			DO WHILE .T.
				IF dbSeek(xFilial("SE1")+cPrefixo+acols[i,4]+acols[i,5]+cTipDoc)
					// JA EXISTE
					cPrefixo := strzero(val(cPrefixo)+1,3)
				ELSE
					EXIT
				ENDIF
			ENDDO
			
			If lJurosCR
				nJuros:=ExecBlock("TFAJUROS",.F.,.F.)
			EndIf

			cItem := acols[i,1] // criado para solucionar problema quando acessa posicao do acols apos a gravacao do receber
			aAcolsAnt := acols
			
			aTitRec := {{"E1_PREFIXO" 	,cPrefixo		 ,Nil},;
			{"E1_NUM"	    ,acols[i,4]		 ,Nil},;
			{"E1_PARCELA" 	,acols[i,5]    	 ,Nil},;
			{"E1_TIPO"	    ,cTipDoc		 ,Nil},;
			{"E1_NATUREZ"	,acols[i,20]	 ,Nil},;
			{"E1_CLIENTE" 	,SA1->A1_COD	 ,Nil},;
			{"E1_LOJA"	   	,SA1->A1_LOJA	 ,Nil},;
			{"E1_EMISSAO" 	,M->LC8_DATOPE	 ,Nil},;
			{"E1_VENCTO"	,acols[i,9]      ,Nil},;
			{"E1_VENCREA" 	,acols[i,10]	 ,Nil},;
			{"E1_VALOR"		,acols[i,11]    ,Nil },;
			{"E1_BCODOC"	,aCols[i,3]     ,Nil },;
			{"E1_HIST"		,"Operacao " + M->LC8_NUMOPE + "-" + aCols[i,1]    ,Nil },;
			{"E1_OPEITE"	,M->LC8_NUMOPE + aCols[i,1]    ,Nil },;
			{"E1_CLIFAC"	,M->LC8_CODCLI,Nil },;
			{"E1_PORCJUR"	,nJuros,Nil },;
			{"E1_LOJFAC"	,M->LC8_LOJA	,Nil }}
			
			lMsErroAuto := .f.
			MSExecAuto({|x,y| FINA040(x,y)},aTitRec,3)
			If lMsErroAuto
				mostraerro()
				DisarmTransaction()
				break
			EndIf
			
			//Grava prefixo do item da operacao quando nao for o default(001)
			DbSelectArea("LCA")
			aCols := aAcolsAnt
			//IF dbseek(xFilial("LCA")+M->LC8_NUMOPE+acols[i,1])
			IF dbseek(xFilial("LCA")+M->LC8_NUMOPE+cItem)
				RecLock("LCA",.F.)
				LCA->LCA_PREFIX := cPrefixo
			ENDIF
			
			// Atualiza movimentos do cliente sacado
			T_AtuMov("SA1",SE1->E1_CLIENTE+SE1->E1_LOJA,SE1->E1_VALOR,"+")
			
		Endif
	ENDIF
Next

DbSelectArea("LC8")
RecLock("LC8",.F.)
LC8->LC8_SITOPE := "1"  // Aberta
MsUnlock()

return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณExcluiFin บAutor  ณJose Choite Kita Jr.บ Data ณ 28/08/02    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Exclui Financeiro                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ExcluiFin()
Local i:=0

// Valida titulos a receber a serem excluidos
dbselectArea("SE1")
dbsetorder(1) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
cTipDoc  := if(LC8->LC8_TIPDOC=="0","CH ","DP ")
for i:=1 to len(acols)
	
	IF dbSeek(xFilial("SE1")+acols[i,19]+acols[i,4]+acols[i,5]+cTipDoc)
		IF !Empty(SE1->E1_BAIXA) .OR. SE1->E1_VALOR != SE1->E1_SALDO
			MsgStop("Cancele a baixa para efetuar operacao","O Titulo " + SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA + " foi baixado")
			return(.F.)
		ENDIF
		// Verifica de esta em carteira
		IF SE1->E1_SITUACA != "0"
			MsgStop("Transfira para carteira para efetuar operacao","O Titulo " + SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA + " nao esta em carteira")
			return(.F.)
		ENDIF
	ENDIF
next

// Valida titulos a pagar a serem excluidos
DbSelectArea("SE2")
DbSetOrder(6)  // E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
If dbseek(xFilial("SE2")+M->LC8_CODCLI+M->LC8_LOJA+"OPE"+M->LC8_NUMOPE)
	IF !Empty(SE2->E2_BAIXA) .OR. SE2->E2_VALOR != SE2->E2_SALDO
		MsgStop("Para excluir cancele a baixa","O Titulo " + SE2->E2_PREFIXO+"-"+SE2->E2_NUM+" foi baixado")
		return(.F.)
	ENDIF
ENDIF


Begin Transaction

// Exclusao do titulo a pagar
If dbseek(xFilial("SE2")+M->LC8_CODCLI+M->LC8_LOJA+"OPE"+M->LC8_NUMOPE)
	aTitPag := {	{"E2_PREFIXO"		,SE2->E2_PREFIXO,Nil},;
	{"E2_NUM"		,SE2->E2_NUM,Nil},;
	{"E2_PARCELA"	,SE2->E2_PARCELA,Nil},;
	{"E2_TIPO"	,SE2->E2_TIPO,Nil},;
	{"E2_NATUREZ"	,SE2->E2_NATUREZ,Nil},;
	{"E2_FORNECE"	,SE2->E2_FORNECE,Nil},;
	{"E2_LOJA"	,SE2->E2_LOJA,Nil},;
	{"E2_EMISSAO"	,SE2->E2_EMISSAO,NIL},;
	{"E2_VENCTO"	,SE2->E2_VENCTO,NIL},;
	{"E2_VALOR"	,SE2->E2_VALOR,Nil}}
	
	DbSelectArea("SA2")
	DbSetOrder(1)
	
	lMsErroAuto := .f.
	MSExecAuto({|x,y,z| FINA050(x,y,z)},aTitPag,,5)
	If lMsErroAuto
		mostraerro()
		DisarmTransaction()
		break
	EndIf
	
	//Atualiza movimentos do fornecedor de documentos
	T_AtuMov("SA2",LC8->LC8_CODCLI+LC8->LC8_LOJA,nTotVOpe,"-")
ENDIF


// Exclusao dos titulos a receber
for i:=1 to len(acols)
	
	DbSelectArea("SE1")
	DbSetOrder(1)
	IF dbSeek(xFilial("SE1")+acols[i,19]+acols[i,4]+acols[i,5]+cTipDoc)
		
		IF substr(SE1->E1_OPEITE,1,6) == M->LC8_NUMOPE
			
			aTitRec := {{"E1_PREFIXO" 	,SE1->E1_PREFIXO ,Nil},;
			{"E1_NUM"	    ,SE1->E1_NUM		 ,Nil},;
			{"E1_PARCELA" 	,SE1->E1_PARCELA   	 ,Nil},;
			{"E1_TIPO"	    ,SE1->E1_TIPO		 ,Nil},;
			{"E1_NATUREZ"	,SE1->E1_NATUREZ	 ,Nil},;
			{"E1_CLIENTE" 	,SE1->E1_CLIENTE	 ,Nil},;
			{"E1_LOJA"	   	,SE1->E1_LOJA		 ,Nil},;
			{"E1_EMISSAO" 	,SE1->E1_EMISSAO	 ,Nil},;
			{"E1_VENCTO"	,SE1->E1_VENCTO     ,Nil},;
			{"E1_VALOR"		,SE1->E1_VALOR      ,Nil }}
			
			DbSelectArea("SA1")
			DbSetOrder(1)
			
			lMsErroAuto := .f.
			MSExecAuto({|x,y| FINA040(x,y)},aTitRec,5)
			If lMsErroAuto
				mostraerro()
				DisarmTransaction()
				break
			EndIf
			
			
			//Grava prefixo default(001) no item da operacao
			DbSelectArea("LCA")
			DbSetOrder(1)
			IF dbseek(xFilial("LCA")+SE1->E1_OPEITE)
				RecLock("LCA",.F.)
				LCA->LCA_PREFIX := "001"
			ENDIF
			
			
			// Atualiza movimentos do cliente sacado
			T_AtuMov("SA1",SE1->E1_CLIENTE+SE1->E1_LOJA,SE1->E1_VALOR,"-")
			
		Endif
	endif
Next

End Transaction
return(.t.)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CalcGer  บAutor  ณJose Choite Kita Jr.บ Data ณ   28/08/02  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calculo de valores em geral                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CalcGer()
Local i:=0       
Local lRet:=  .T.


nTitXPrz 	  := 0
M->LC8_LIQOPE := 0  // Valor Liquido da operacao
M->LC8_VALOPE := 0  // Valor de Face da operacao

// Liquido e Face da operacao
for i:=1 to len(acols)
	
	If !aCols[i,len(aCols[i])]
		acols[i,14]  := M->LC8_FATNEG * (acols[i,13]/30)          // Fator Periodo
		acols[i,15]  := ( 1 - (acols[i,14]/100)) * acols[i,11] // Valor Liquido
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Ponto de Entrada para alterar o Valor liquido da Operacao    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		// 21/06/07
		If ExistBlock("TFAC06LQ")
			ExecBlock("TFAC06LQ",.F.,.F.,{i})
		Endif
		nTitXPrz := nTitXPrz + (acols[i,11] * acols[i,13])
		M->LC8_LIQOPE := M->LC8_LIQOPE + acols[i,15]
		M->LC8_VALOPE := M->LC8_VALOPE + acols[i,11]
	endif
next

// arredondamento
M->LC8_LIQOPE := round(M->LC8_LIQOPE,2)
M->LC8_VALOPE := round(M->LC8_VALOPE,2)

// Prazo Medio
M->LC8_PRZMED := nTitXPrz / M->LC8_VALOPE
M->LC8_PRZMED := round(M->LC8_PRZMED,2)

// Fator periodo
M->LC8_FATPER := M->LC8_FATNEG * (M->LC8_PRZMED/30)
M->LC8_FATPER := round(M->LC8_FATPER,2)

nImpostos := CalcImp()  // Calculo de Impostos e comissoes

// Liquido a pagar
M->LC8_LIQPAG := M->LC8_LIQOPE - (M->LC8_VALDSP+M->LC8_VALABA+M->LC8_RECPEN+nImpostos) + M->LC8_VALACR
M->LC8_LIQPAG := round(M->LC8_LIQPAG,2)

// Valor de CPMF
If  M->LC8_PRZMED # 0
	if M->LC8_PRZMED > nDCPMF
		M->LC8_PERCPM := 0
		M->LC8_VALCPM := 0
	Endif
Endif
if M->LC8_PERCPM > 0
	M->LC8_VALCPM := M->LC8_LIQPAG - (((100-M->LC8_PERCPM)/100) * M->LC8_LIQPAG)
	M->LC8_VALCPM := round(M->LC8_VALCPM,2)
ELSE
	M->LC8_VALCPM := 0
Endif

// Liquido a pagar com cpmf descontado
M->LC8_LIQPAG := M->LC8_LIQPAG - M->LC8_VALCPM

// Despesas com compra do ativo
M->LC8_DSPATV := M->LC8_VALOPE - M->LC8_LIQOPE

// Taxa efetiva
If M->LC8_VALOPE > 0 .and. M->LC8_LIQOPE > 0 .and. M->LC8_PRZMED > 0
	M->LC8_TAXEFE := ((( M->LC8_VALOPE / M->LC8_LIQOPE )**(30/M->LC8_PRZMED))- 1) * 100
	M->LC8_TAXEFE := round(M->LC8_TAXEFE,2)
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ponto de Entrada para alterar os  Valores das vairaveis M->  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
// 21/06/07
If ExistBlock("TFAC06CG")
	ExecBlock("TFAC06CG",.F.,.F.)
Endif     


If ExistBlock("TF06VLD")
	lRet:=ExecBlock("TF06VLD",.F.,.F.)
Endif     


nTotVOpe := M->LC8_VALOPE
nTotlOpe := M->LC8_LIQOPE

FRefresh()

return lRet





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CalcImp  บAutor  ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calculos de Impostos e Comissao                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CalcImp()
Local i:=0
Local nIofAd:=0

M->LC8_VALADV := 0   // Valor de ad-valorem
M->LC8_VALISS := 0   // Valor de ISS
M->LC8_VALIOF := 0   // Valor de IOF
M->LC8_VADIOF := 0   // Valor adicional de IOF
M->LC8_VALCOM := 0   // Valor de comissao

For i:=1 to Len(acols)
	
	If !aCols[i,len(aCols[i])]
		
		if M->LC8_PERADV > 0
			M->LC8_VALADV := M->LC8_VALADV + (((acols[i,11] - (((100-M->LC8_PERADV)/100) * acols[i,11])) / 30) * acols[i,13])
		Endif
		
		if M->LC8_PERIOF > 0
			nPerc1 := acols[i,13] * NOROUND(M->LC8_PERIOF/12/30,4)
			M->LC8_VALIOF := M->LC8_VALIOF + (nPerc1 * acols[i,15])/100
			nValIof      := (nPerc1 * acols[i,15])/100
			acols[i,15] := acols[i,15] - nValIof

			If M->LC8_PADIOF > 0  //adicional de IOF
				nIofAd := (M->LC8_PADIOF * acols[i,15])/100
				M->LC8_VADIOF := M->LC8_VADIOF + (M->LC8_PADIOF * acols[i,15])/100
			  	
			  	acols[i,15] :=acols[i,15]- nIofAd
			  //	nIofAd := nIofAd + M->LC8_VADIOF
			EndIf	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Ponto de Entrada para alterar o Valor liquido do Documento   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			// 21/06/07
			If ExistBlock("TFA06L2")
				ExecBlock("TFA06L2",.F.,.F.,{i})
			Endif			
		Endif
		
	Endif
	
Next
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Ponto de Entrada para alterar o Valores das variaveis antes de calcular o ISS e qa comissao        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
// 21/06/07
If ExistBlock("TFAC06C2")
	ExecBlock("TFAC06C2",.F.,.F.)
Endif

if M->LC8_PERISS > 0
	M->LC8_VALISS := (M->LC8_PERISS/100) * M->LC8_VALADV
Endif

if M->LC8_PERCOM > 0
	M->LC8_VALCOM := (((M->LC8_PERCOM/100) * M->LC8_VALOPE) / 30) * M->LC8_PRZMED
Endif

// Arredonda
M->LC8_VALADV := ROUND(M->LC8_VALADV,2)
M->LC8_VALIOF := ROUND(M->LC8_VALIOF,2)
M->LC8_VALISS := ROUND(M->LC8_VALISS,2)
M->LC8_VADIOF := ROUND(M->LC8_VADIOF,2)
nIofAd := ROUND(nIofAd,2)

// Total de Impostos
nTotImp := M->LC8_VALADV + M->LC8_VALISS + M->LC8_VALIOF + M->LC8_VADIOF

return(nTotImp)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValidCli บ Autor ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida cliente e carrega dados do cliente                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidCli(pRefr)
dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial("SA2")+M->LC8_CODCLI+M->LC8_LOJA)

// Verifica se o cliente esta ativo
IF SA2->A2_SIT == "0"
	MsgStop("Fornecedor Inativo","Operacao nao permitida")
	return(.F.)
ENDIF

cNomCli      := SA2->A2_NOME
nVLimCli     := SA2->A2_LCRE
nVAbeCli     := SA2->A2_SALDUP
cTipoCli		 := SA2->A2_TIPO	 
cOpSimples   := SA2->A2_SIMPNAC
nLimSimp		 := LC9->LC9_LIMIOF


dbSelectArea("LC9") // Parametros
dbgotop()
IF Inclui
	M->LC8_VEND   := SA2->A2_VEND
	M->LC8_NATURE := SA2->A2_NATUREZ
	M->LC8_CODBCO := SA2->A2_BANCO
	M->LC8_FATNEG := SA2->A2_FATOR		// fator negociado
	M->LC8_PERCPM := LC9->LC9_CPMF		// percentual de cpmf
	M->LC8_PERADV := LC9->LC9_ADVPAD   // percentual de ad-valorem
	M->LC8_PERISS := GETMV("MV_ALIQISS") // percentual de ISS
	M->LC8_PADIOF := LC9->LC9_ADIOF   // percentual adicional de IOF	
   If cTipoCli == "J"
   	If cOpSimples == "1" .And. nFaceInfo<=nLimSimp
			M->LC8_PERIOF := LC9_IOFSIM
   	Else	 
			M->LC8_PERIOF := LC9->LC9_IOF		// percentual de IOF pessoa juridica
		EndIf	
	ElseIf cTipoCli == "F"
		M->LC8_PERIOF := LC9->LC9_IOFF	// percentual de IOF pessoa fisica
   Else
		M->LC8_PERIOF := 0   
	EndIf	
	
	IF !empty(M->LC8_VEND)
		LeComis(.F.)  // Carrega comissao
	ENDIF
ENDIF

dbSelectArea("SA2")
dbSetOrder(1)
dbSelectArea("SE2")
dbSetOrder(1)

if pRefr
	FRefresh()
endif


Return .t.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FOK_A06  บ Autor ณJose Choite Kita Jr.บ Data ณ   28/08/02  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida campos na getdados e enchoice                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function FOK_A06()
Local i:=0
Local k:=0


// Verifica se fornecedor foi informado
IF empty(M->LC8_CODCLI)
	alert("Fornecedor de documentos deve ser informado")
	return(.f.)
ENDIF

IF readvar() == "M->LCA_CGCSAC"
	
	// Nao permitir a digitacao duplicada de documentos
	For i:=1 to len(aCols)
		If !aCols[i,len(aCols[i])] .and. i # n
			IF M->LCA_CGCSAC + aCols[n,3] + aCols[n,4] + aCols[n,5] == aCols[i,6] + aCols[i,3] + aCols[i,4] + aCols[i,5] //CGC+BANCO+DOC+PARCELA
				Alert("Este documento ja exite na operacao")
				Return .f.
			ENDIF
		ENDIF
	NEXT
	
	
	// Se nao existe sacado, inclui
	IF !EXISTCPO("SA1",M->LCA_CGCSAC,3)
		cAlias := alias()
		
		dbSelectArea("SA1")
		dbSetOrder(1)
		nPos := recno()
		
		AxInclui("SA1",nPos,3,,"T_INICAMPO")
		dbSelectArea(cAlias)
		
		IF !EXISTCPO("SA1",M->LCA_CGCSAC,3)
			M->LCA_CGCSAC := space(14)
			return(.f.)
		ENDIF
		
	ELSE
		
		
		// Verifica se jแ existe documento para este sacado nesta operacao
		nQDocSac := 0
		For k:= 1 TO len(acols)
			If !aCols[k,len(aCols[k])]
				IF acols[k,6] == M->LCA_CGCSAC
					nQDocSac++
				ENDIF
			Endif
		Next
		
		IF nQDocSac > 0
			IF cSACDUP == "1" // Alerta
				MsgStop("Operacao possui " + alltrim(str(nQDocSac))+ " documento(s) do cliente sacado","Atencao")
			ELSEIF cSACDUP == "0" // Bloqueia
				MsgStop("O peracao possui " + alltrim(str(nQDocSac))+ " documento(s) do cliente sacado","Documento bloqueado")
				return(.f.)
			ENDIF
		ENDIF
		
		
		//Altera dados do cliente se for duplicata e nao foi incluido pelo AxInclui
		IF substr(M->LC8_TIPDOC,1,1) == "1" .AND. nQDocSac=0
			AltSac(M->LCA_CGCSAC)
		ENDIF
		
	ENDIF
	
	// Atualiza acols
	M->LCA_NOMSAC := SA1->A1_NOME
	aCols[n,7]	  := SA1->A1_NOME
	M->LCA_CODSAC := SA1->A1_COD
	acols[n,17]   := SA1->A1_COD
	M->LCA_LOJA   := SA1->A1_LOJA
	acols[n,18]   := SA1->A1_LOJA
	M->LCA_NATURE := SA1->A1_NATUREZ
	acols[n,20]   := SA1->A1_NATUREZ
	IF !empty(M->LC8_CODBCO)
		M->LCA_CODBCO := M->LC8_CODBCO
		acols[n,12]   := M->LC8_CODBCO
	ENDIF
	
	// Atualiza enchoice
	nVLimSac     := SA1->A1_LC
	nVAbeSac     := SA1->A1_SALDUP
	
	
	cAlias := alias()
	
	// Verifica se ้ parente/socio
	DbSelectArea("LC6") // S๓cios/P!arentes do cliente sacado
	DbSetOrder(1)       // CODFOR+LOJA+CGCCPF+TIPO
	
	IF DbSeek(xFilial("LC6")+M->LC8_CODCLI+M->LC8_LOJA+M->LCA_CGCSAC)
		DbSelectArea(cAlias)
		IF LC6->LC6_TIPO == "1" // Parente
			IF cPARENT == "1" // Alerta
				MsgStop("Cliente sacado eด parente do Fornecedor de Documentos","ATENCAO")
			ELSEIF cPARENT == "0" // Bloqueia
				MsgStop("Nao pode existir documentos de parentes do cliente","Documento bloqueado")
				return(.f.)
			ENDIF
		ELSEIF LC6->LC6_TIPO == "0" // Socio
			IF cSOCIO == "1" // Alerta
				MsgStop("Cliente sacado eด socio do Fornecedor de Documentos","ATENCAO")
			ELSEIF cSOCIO == "0" // Bloqueia
				MsgStop("Nao pode existir documentos de socios do cliente","Documento bloqueado")
				return(.f.)
			ENDIF
			
		ENDIF
	ENDIF
	DbSelectArea(cAlias)
	
	
	// Verifica se cliente sacado tem historico de negativados
	dbSelectArea("LC3")
	dbSetOrder(1)
	IF DbSeek(xFilial("LC3")+M->LCA_CGCSAC)
		aNeg := {}
		DO WHILE LC3->LC3_FILIAL == xFilial("LC3") .AND.;
			LC3->LC3_CGCCPF  == M->LCA_CGCSAC .AND. !eof()
			aadd(aNeg,{LC3->LC3_DATA,LC3->LC3_HIST})
			dbskip()
		ENDDO
		
		nOpca2      := 2

		DEFINE MSDIALOG oDlg2 TITLE OemToAnsi("Sacado Negativado") From 3,0 to 25,87 of oMainWnd
	  	@ 20,008 LISTBOX oLbox FIELDS HEADER;
	  	OemToAnsi("Data"),;
	 	OemToAnsi("Historico");
    	  SIZE 330,140 OF oDlg2 PIXEL 
			oLbox:SetArray(aNeg)
	  		oLBox:bLine := {|| {aNeg[oLBox:nAt][01] ,;
								  		aNeg[oLBox:nAt][02] }}
	
		ACTIVATE MSDIALOG oDlg2 ON INIT EnchoiceBar(oDlg2,{||nOpca2 := 1,oDlg2:End()},{||nOpca2 := 2,oDlg2:End() }) CENTER
		
		IF cNegati == "0" // Nao aceita
			MsgStop("Cliente sacado possui historico de negativados","Documento bloqueado")
			return(.f.)
		ENDIF
		
	ENDIF
	DbSelectArea(cAlias)
	
	
ENDIF

IF readvar() == "M->LCA_BANDOC"
	
	// Nao permitir a digitacao duplicada de documentos
	For i:=1 to len(aCols)
		If !aCols[i,len(aCols[i])] .and. i # n
			IF aCols[n,6] + M->LCA_BANDOC + aCols[n,4] + aCols[n,5] == aCols[i,6] + aCols[i,3] + aCols[i,4] + aCols[i,5] //CGC+BANCO+DOC+PARCELA
				Alert("Documento ja digitado nesta operacao")
				Return .f.
			ENDIF
		ENDIF
	NEXT
ENDIF

IF readvar() == "M->LCA_NUMDOC"
	IF empty(acols[n,1])
		acols[n,1] := strzero(N,3)
	ENDIF
	
	// Nao permitir a digitacao duplicada de documentos
	For i:=1 to len(aCols)
		If !aCols[i,len(aCols[i])] .and. i # n
			IF aCols[n,6] + aCols[n,3] + M->LCA_NUMDOC + aCols[n,5] == aCols[i,6] + aCols[i,3] + aCols[i,4] + aCols[i,5] //CGC+BANCO+DOC+PARCELA
				Alert("Documento ja digitado nesta operacao")
				Return .f.
			ENDIF
		ENDIF
	NEXT
	
	nQtdDoc := 0
	for i:=1 to len(acols)
		If !aCols[i,len(aCols[i])]
			nQtdDoc++
		Endif
	next
	oQtdDoc:refresh()
ENDIF


IF readvar() == "M->LCA_PARDOC"
	// Nao permitir a digitacao duplicada de documentos
	For i:=1 to len(aCols)
		If !aCols[i,len(aCols[i])] .and. i # n
			IF aCols[n,6] + aCols[n,3] + aCols[n,4] + M->LCA_PARDOC == aCols[i,6] + aCols[i,3] + aCols[i,4] + aCols[i,5] //CGC+BANCO+DOC+PARCELA
				Alert("Documento ja digitado nesta operacao")
				Return .f.
			ENDIF
		ENDIF
	NEXT
ENDIF



if readvar() == "M->LCA_VENCTO" .or. (readvar()=="M->LCA_FLOATI" .AND. !EMPTY(aCols[n,9])) // 9-Dt vencimento
	
	// Para uso no calculo do vencimento real
	if readvar() == "M->LCA_VENCTO"
		IF M->LCA_VENCTO < DDATABASE
			Alert("Data do vencimento nao pode ser menor que a data base")
			RETURN(.f.)
		ENDIF
		// Valida limites de vencimento dos documento
		IF substr(M->LC8_TIPDOC,1,1) == "0" // CHEQUE
			IF M->LCA_VENCTO < (DDATABASE+LC9->LC9_PRCHMI)
				Alert("Data do vencimento abaixo do prazo minimo de " + alltrim(str(LC9->LC9_PRCHMI)))
				RETURN(.f.)
			ENDIF
			IF M->LCA_VENCTO > (DDATABASE+LC9->LC9_PRCHMA)
				Alert("Data do vencimento acima do prazo maximo de " + alltrim(str(LC9->LC9_PRCHMA)))
				RETURN(.f.)
			ENDIF
		ELSEIF substr(M->LC8_TIPDOC,1,1) == "1"  // duplicata
			IF M->LCA_VENCTO < (DDATABASE+LC9->LC9_PRDPMI)
				Alert("Data do vencimento abaixo do prazo minimo de " + alltrim(str(LC9->LC9_PRDPMI)))
				RETURN(.f.)
			ENDIF
			IF M->LCA_VENCTO > (DDATABASE+LC9->LC9_PRDPMA)
				Alert("Data do vencimento acima do prazo maximo de " + alltrim(str(LC9->LC9_PRDPMA)))
				RETURN(.f.)
			ENDIF
			
		ENDIF
		
		M->LCA_FLOATI := acols[n,8]
	elseif	readvar()=="M->LCA_FLOATI"
		
		M->LCA_VENCTO :=  acols[n,9]
	endif
	
	
	
	/*****************************************************************
	// Calculo da data de vencimento real
	*****************************************************************/
	// 1.Floating
	M->LC8_VENCRE := (M->LCA_VENCTO+M->LCA_FLOATI)
	// 2.Soma de dias (parametro)
	M->LC8_VENCRE := (M->LC8_VENCRE+nSomadi)
	// 3.Feriado
	
	DO WHILE .T.
		IF LC7->(DbSeek(xFilial("LC7")+DTOS(M->LC8_VENCRE)))
			M->LC8_VENCRE++
		ELSE
			EXIT
		ENDIF
	ENDDO
	
	// 4.Data valida (sabado ou domingo)
	M->LC8_VENCRE := DataValida(M->LC8_VENCRE)
	acols[n,10]   := M->LC8_VENCRE
	acols[n,13]   := acols[n,10] - M->LC8_DATOPE
	
	If ExistBlock("TFAC06DT")
		acols[n,10] := ExecBlock("TFAC06DT",.F.,.F.,{n})
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Ponto de Entrada para alterar o prazo do documento           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	// 21/06/07
	If ExistBlock("TFAC06PD")
		acols[n,13] := ExecBlock("TFAC06PD",.F.,.F.,{n})
	Endif
	CalcGer()
ENDIF

if readvar() == "M->LCA_VALDOC"
	// Verifica Valor Maximo do Documento
	if M->LCA_VALDOC >  nMaxDoc
		if !VerLimi("D",nMaxDoc,0,M->LCA_VALDOC)
			Return .f.
		Endif
	Endif
	
	// Verifica Limite do Sacado
	nTotDocS := 0 // Somatoria dos titulos do sacado na operacao
	cCodSac  := acols[n,6]
	For i:=1 to len(acols)
		If !aCols[i,len(aCols[i])]
			if acols[i,6] == cCodSac
				nTotDocS := nTotDocS + acols[i,11]
			Endif
		Endif
	Next
	
	nVLimSac     := POSICIONE("SA1",3,XFILIAL("SA1")+acols[n,6],"A1_LC")
	nVAbeSac     := POSICIONE("SA1",3,XFILIAL("SA1")+acols[n,6],"A1_SALDUP")
	
	if (nVAbeSac+nTotDocS+M->LCA_VALDOC) > nVLimSac
		if !VerLimi("S",nVLimSac,nVAbeSac,nTotDocS)
			Return .f.
		Endif
	Endif
	
	acols[n,11]  := M->LCA_VALDOC  // Carrega vetor para ser usado na funcao CalcGer
	CalcGer()
ENDIF


if readvar() == "M->LCA_CODBAR"
	M->LCA_BANDOC := substr(M->LCA_CODBAR,1,3)
	acols[n,3] 	  := substr(M->LCA_CODBAR,1,3)    // banco do documento
	M->LCA_NUMDOC := substr(M->LCA_CODBAR,12,6)
	acols[n,4]    := substr(M->LCA_CODBAR,12,6)   // numero do documento
Endif

// Controle de movimentos na getdados
IF readvar() == "M->LCA_CGCSAC"
	oGetDados:oBrowse:GoRight()
	oGetDados:oBrowse:GoRight()
ENDIF
IF readvar() == "M->LCA_VENCTO"
	oGetDados:oBrowse:GoRight()
ENDIF

Return(.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LOK_A06  บAutor  ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida mudanca de linha na getdados                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FieldOk                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LOK_A06()

IF !aCols[n,len(aCols[n])] // se nao estiver marcado para delecao
	if Empty(acols[n,4])
		Alert("Numero do Documento deve ser informado")
		Return .f.
	Endif
	if Empty(acols[n,6])
		Alert("CGC deve ser informado")
		Return .f.
	Endif
	if empty(acols[n,9])
		Alert("Data de Vencimento deve ser informada")
		Return .f.
	Endif
	if acols[n,11] == 0
		Alert("Valor do Documento deve ser informado")
		Return .f.
	Endif
	if Empty(acols[n,12])
		Alert("Carteira deve ser informada")
		Return .f.
	Endif
ENDIF
Return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ TOK_A06  บAutor  ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a confirmacao da operacao                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function TOK_A06(pGrava)
Local i:=0


if empty(M->LC8_CODCLI) .or. empty(M->LC8_LOJA)
	alert("Codigo/Loga do fornecedor de documentos deve ser informado")
	Return .f.
endif
if  empty(M->LC8_QTDDOC)
	alert("Quantidade de documentos deve ser informada")
	Return .f.
endif

// Valida getdados
For i:=1 to len(acols)
	IF !aCols[i,len(aCols[i])]
		
		if Empty(acols[i,4])
			Alert("Numero do Documento deve ser informado")
			Return .f.
		Endif
		if Empty(acols[i,6])
			Alert("CGC deve ser informado")
			Return .f.
		Endif
		if empty(acols[i,9])
			Alert("Data de Vencimento deve ser informada")
			Return .f.
		Endif
		if acols[i,11] == 0
			Alert("Valor do Documento deve ser informado")
			Return .f.
		Endif
		if Empty(acols[i,12])
			Alert("Carteira deve ser informada")
			Return .f.
		Endif
	ENDIF
Next

IF cVerVal == "1"
	// Confere valor de face informado com o apurado
	nTotDocC := 0 // Somatoria dos valores dos documentos da operacao
	for i:=1 to len(acols)
		If !aCols[i,len(aCols[i])]
			nTotDocC := nTotDocC + acols[i,11]
		Endif
	next
	IF noround(nTotDocC,2) # nFaceInfo
		alert("O valor de face informado = " + alltrim(transform(nFaceInfo,"@E 999,999,999.99")) + " diferente do apurado = " + alltrim(transform(nTotDocC,"@E 999,999,999.99")))
		Return .f.
	ENDIF
	
	// Confere qtde de documentos informado com o apurado
	nQtdDigi := 0
	For i:=1 to len(aCols)
		If !aCols[i,len(aCols[i])]
			nQtdDigi++
		endif
	NEXT
	
	IF M->LC8_QTDDOC#nQtdDigi
		alert("Quantidade de documentos informado = " + alltrim(transform(M->LC8_QTDDOC,"99999")) + " diferente do apurado = " + alltrim(transform(nQtdDigi,"99999")))
		Return .f.
	ENDIF
ENDIF


IF pGrava == "S"
	FGrava()
ENDIF

Return .t.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FDelOk   บ Autor ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Validaco de delecao de documentos da operacao              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function FDelOk
Local i:=0

CalcGer()

nQtdDoc := 0
for i:=1 to len(acols)
	If !aCols[i,len(aCols[i])]
		nQtdDoc++
	Endif
	
next
oQtdDoc:refresh()
RETURN(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VerLimi  บ Autor ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica limites de creditos e valores                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function VerLimi(cTipLib, nLimite, nAberto, nValorRef)
LOCAL cRet := .T.

if cTipLib == "D" // Maximo por documento
	IF nValorRef>nLimite
		cTitB := " - Documento"
		cString1 := " Maximo"
		cString1B:= transform(nLimite,"@E 99,999,999.99")
		cString2 := " Valor documento"
		cString2B:= transform(nValorRef,"@E 99,999,999.99")
		cString3 := ""
		cString3B:= ""
		cString4 := ""
		cString4B := ""
		MsgStop(cString1+cString1B,"Excedeu maximo por documento")
		IF cExcDoc == "0"
			cRet := .F.
		ENDIF
	ENDIF
Elseif cTipLib == "C" // Limite de cliente
	IF (nAberto+nValorRef)>	nLimite
		cTitB := " - Cliente"
		cString1 := " Limite"
		cString1B:= transform(nLimite,"@E 99,999,999.99")
		cString2 := " Em Aberto (-)"
		cString2B:= transform(nAberto,"@E 99,999,999.99")
		cString3 := " Operacao  (-)"
		cString3B:= transform(nValorRef,"@E 99,999,999.99")
		cString4 := " Saldo"
		cString4B:= transform(nLimite-nAberto-nValorRef,"@E 99,999,999.99")
		MsgStop(cString1+cString1B,"Excedeu limite do fornecedor de documentos")
		IF cLCLIEXC == "0"
			cRet := .F.
		ENDIF
	ENDIF
Elseif cTipLib == "S" //  Limite do sacado
	IF (nAberto+nValorRef)>nLimite
		cTitB := " - Sacado"
		cString1 := " Limite"
		cString1B:= transform(nLimite,"@E 99,999,999.99")
		cString2 := " Em Aberto (-)"
		cString2B:= transform(nAberto,"@E 99,999,999.99")
		cString3 := " Operacao  (-)"
		cString3B:= transform(nValorRef,"@E 99,999,999.99")
		cString4 := " Saldo"
		cString4B:= transform(nLimite-nAberto-nValorRef,"@E 99,999,999.99")
		MsgStop(cString1+cString1B,"Excedeu limite do cliente sacado")
		IF cLSACEXC == "0"
			cRet := .F.
		ENDIF
	ENDIF
Endif

IF !cRet
	nOpca1 := 0
	DEFINE MSDIALOG oDlg3 TITLE "Bloqueio de Operacao"+cTitB  From 9,10 to 19,42 of oMainWnd
	@ 017,004 SAY OemToAnsi(cString1) of oDlg3 PIXEL COLOR CLR_BLUE
	@ 017,054 MSGET ocString1B VAR cString1B SIZE 40,4 OF oDlg3 PIXEL COLOR CLR_BLACK  when .f.
	@ 026,004 SAY OemToAnsi(cString2) of oDlg3 PIXEL COLOR CLR_BLUE
	@ 026,054 MSGET ocString2B VAR cString2B SIZE 40,4 OF oDlg3 PIXEL COLOR CLR_BLACK  when .f.
	@ 035,004 SAY OemToAnsi(cString3) of oDlg3 PIXEL COLOR CLR_BLUE
	@ 035,054 MSGET ocString3B VAR cString3B SIZE 40,4 OF oDlg3 PIXEL COLOR CLR_BLACK  when .f.
	@ 044,004 SAY OemToAnsi(cString4) of oDlg3 PIXEL COLOR CLR_BLUE
	@ 044,054 MSGET ocString4B VAR cString4B SIZE 40,4 OF oDlg3 PIXEL COLOR CLR_BLACK  when .f.
	@ 058,054 BUTTON oTemp PROMPT OemToAnsi("") OF oDlg3 SIZE 0,0 PIXEL ACTION (nOpca1 := 1,oDlg3:End())
	
	ACTIVATE MSDIALOG oDlg3 ON INIT EnChoiceBar(oDlg3,{||nOpca1 := 1, oDlg3:End()} , {|| nOpca1 := 2, oDlg3:End()})  CENTER
ENDIF

/*
if nOpca1 == 1
Return .t.
Else
Return .f.
Endif
*/
return(cRet)





/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AltSac   บ Autor ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Altera dados de um sacado dentro da operacao               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC Function AltSac(pCGCSac)
LOCAL cAlias := alias()

dbSelectArea("SA1")
dbSetOrder(3)
DbSeek(xFilial("SA1")+pCGCSac)
nPos := recno()

AxAltera("SA1",nPos,4)
dbSelectArea(cAlias)
return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ValidFai บAutor  ณJose Choite Kita Jr.บ Data ณ  07/13/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validacao de faixas                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function ValidFai(cPar)
if cPar == "ADV"
	if (M->LC8_PERADV < nAdvMin .OR. M->LC8_PERADV > nAdvMax) .AND. M->LC8_PERADV # 0
		Alert("% de Ad.Valorem deve ficar entre " + str(nAdvMin) + " e " + str(nAdvMax))
		Return .f.
	Endif
Endif
Return .t.



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ INICAMPO บ Autor ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Carrega conteudo de alguns campos utilizados no AxInclui   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function INICAMPO()
M->A1_CGC  := M->LCA_CGCSAC
M->A1_LOJA := "01"
M->A1_TIPO := "R"
RETURN


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LeComis  บ Autor ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Le comissao do vendedor                                     ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
STATIC FUNCTION LeComis(pFocus)
IF !empty(M->LC8_VEND)
	M->LC8_PERCOM := POSICIONE("SA3",1,XFILIAL("SA3")+M->LC8_VEND,"A3_COMIS")
ENDIF
//IF pFocus
//   oQtdDoci:SETFOCUS()  VERIFICAR, QDO MUDA NAO ATUALIZA DESPESAS
//ENDIF
RETURN(.t.)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ CalcDesp บAutor  ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Calcula despesas de cheques ou duplicatas                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CalcDesp()
IF Inclui
	M->LC8_VALDSP := IF(substr(M->LC8_TIPDOC,1,1) == "0",nCobrCh,nCobrDp) * M->LC8_QTDDOC
ELSE
	if MsgYesNo("Atualiza Despesa ?","")
		M->LC8_VALDSP := IF(substr(M->LC8_TIPDOC,1,1) == "0",nCobrCh,nCobrDp) * M->LC8_QTDDOC
	ENDIF
ENDIF
oVALDSP:refresh()
CalcGer()
return .t.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ FRefresh บAutor  ณJose Choite Kita Jr.บ Data ณ   28/08/02  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Efetua refresh na dialog                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
STatic Function FRefresh()

oPrzMed:Refresh()
oFatPer:Refresh()
//oLiqOpe:Refresh()
oFaceInfo:Refresh()
oValCpm:Refresh()
oValAdv:Refresh()
oValISS:Refresh()
oValIOF:Refresh()
oVadIOF:Refresh()
oValCom:Refresh()
oTaXEfe:Refresh()

oQtdDoc:Refresh()
oDspAtv:Refresh()
oLiqPag:Refresh()
oTotLope:Refresh()
oTotVope:Refresh()

oGetDados:oBrowse:Refresh()
oFolder:refresh()
return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ INIFOLD  บAutor  ณJose Choite Kita Jr.บ Data ณ  29/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSoluciona erro da tecnologia Microsiga na chamada do Folder บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP5                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function INIFOLDER(oObj)
LOCAL i:=0
LOCAL nOpcA := Len(&(oObj):aDialogs)

For i:=1 to nOpcA
	DEFINE SBUTTON  FROM 1000,1000 TYPE 13 ACTION .t.  ENABLE OF &(oObj):aDialogs[i]
Next
Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFunฦo    ณ FAba     ณ Autor ณ Jose Choite Kita Jr.  ณ Data ณ 29/08/02 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescriฦo ณ Controla as Abas                                           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Template Factoring                                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FAba(nAba)

If nAba == 1
	
	If Type("oGetDados") # "U"
		oGetDados:oBrowse:Enable()
		n := oGetDados:oBrowse:nAt
		oGetDados:oBrowse:Refresh()
	EndIf
	
Endif


Return




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LegA06   บ Autor ณJose Choite Kita Jr.บ Data ณ  28/08/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Legenda                                                     ฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function LegA06()
BrwLegenda("Operacoes","Status",{	{"BR_VERDE",OemToAnsi("Aberta (Com Financeiro)")},;
{"BR_AMARELO",OemToAnsi("Gravada (Sem Financeiro)")},;
{"BR_VERMELHO",OemToAnsi("Paga")}} )
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณPrograma  ณMenuDef   ณ Autor ณ Ana Paula N. Silva     ณ Data ณ08/12/06 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Utilizacao de menu Funcional                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณArray com opcoes da rotina.                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณParametros do array a Rotina:                               ณฑฑ
ฑฑณ          ณ1. Nome a aparecer no cabecalho                             ณฑฑ
ฑฑณ          ณ2. Nome da Rotina associada                                 ณฑฑ
ฑฑณ          ณ3. Reservado                                                ณฑฑ
ฑฑณ          ณ4. Tipo de Transao a ser efetuada:                        ณฑฑ
ฑฑณ          ณ		1 - Pesquisa e Posiciona em um Banco de Dados     ณฑฑ
ฑฑณ          ณ    2 - Simplesmente Mostra os Campos                       ณฑฑ
ฑฑณ          ณ    3 - Inclui registros no Bancos de Dados                 ณฑฑ
ฑฑณ          ณ    4 - Altera o registro corrente                          ณฑฑ
ฑฑณ          ณ    5 - Remove o registro corrente do Banco de Dados        ณฑฑ
ฑฑณ          ณ5. Nivel de acesso                                          ณฑฑ
ฑฑณ          ณ6. Habilita Menu Funcional                                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ   DATA   ณ Programador   ณManutencao efetuada                         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ          ณ               ณ                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function MenuDef()
Local aRotina := {{ OemToAnsi("Pesquisar")    ,"axPesqui"     , 0 , 1} ,;      && Pesquisar
			{ OemToAnsi("Visualizar")   ,'T_TFACA061(2)', 0 , 2} ,;      && Visualizar
			{ OemToAnsi("Incluir") 	    ,'T_TFACA061(3)', 0 , 3} ,;      && Incluir
			{ OemToAnsi("Alterar")      ,'T_TFACA061(4)', 0 , 4, 2} ,;   && Alterar
			{ OemToAnsi("Excluir")      ,'T_TFACA061(5)', 0 , 5, 2} ,;   && Excluir
			{ OemToAnsi("Estorno Fin.") ,'T_TFACA061(6)', 0 , 5, 1} ,;  && Estorno
			{ OemToAnsi("Legenda")      ,'T_LegA06'     , 0 , 5, 2, ,.F.} }
Return(aRotina)
