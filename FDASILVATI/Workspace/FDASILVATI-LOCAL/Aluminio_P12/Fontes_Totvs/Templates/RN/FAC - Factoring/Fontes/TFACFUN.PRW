#include "protheus.CH"

Template Function TFACFUN()
ChkTemplate("FAC")
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³  FA_SEEKRET   ³ Autor ³ Manoel Filho     ³ Data ³28/08/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³  Executa Busca; Retorna conteudo de campos;                ³±±
±±³          ³  Mostra mensagem na tela                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³  Uso Geral                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*** Parametros ***

cAliasS = arquivo alvo
cChv_    = chave de pesquisa
Ord_     = numero do indice associado a ExpC1  (Opcional)
Se nao informado assume 1
Sss_     = se .t. softseek ON                  (Opcional)
Se nao informado assume .f.
cCpoDest = Campo Destino (que recebera conteudo)
cCpoOrig = Campo Origem do conteudo
cMens    = Mensagem a Ser apresentada na Tela
lMosMens = se .t. Mostra EXPC5 quando Found(), caso contrario quando !Found()
Se .t. nao usa campos do aCols para fazer o SEEK, caso contrario usa
lNaoaCols=

Retorna:   .t. se o reg. existir, deixando posicionado no mesmo
.f. se o reg. nao existir, deixando posic. no final do Arquivo
*/
Template Function FA_SeekRet(pcAliasS,pChv_,pOrd_,pSss_,pcCpoDest,pcCpoOrig,pcMens,plMosMens,plNaoaCo)

Local i  :=0
cAliasS  := pcAliasS
Chv_	 := pChv_
Ord_	 := pOrd_
Sss_	 := pSss_
cCpoDest := pcCpoDest
cCpoOrig :=pcCpoOrig
cMens	 :=pcMens
lMosMens :=plMosMens
lNaoaCols:=plNaoaCo



Atu_:=SELECT()
Ind_ := 0
Sem_dbf:=ALIAS()
Achou_ := .T.

Ord_:=IF(Ord_=NIL,1,Ord_)
Sss_:=IF(Sss_=NIL,.f.,Sss_)
cCom:=IF(cCpoOrig=NIL," ",cAliasS+"->"+cCpoOrig)


Select(cAliasS)
Ind_:=IndexOrd()
DbSetOrder(Ord_)
Set SoftSeek (Sss_)

if Type("aCols") == "A" .and. !lNaoAcols    && Modelo 3
	
	cChave := ""
	
	if type(readvar()) == "U"
		cUlCpo := ""
	Else
		cUlCpo := &(readvar())
	Endif
	
	k := at("M->",chv_)
	if k > 0 .and. ( Subs(chv_,k-1,1) == "+" .or. (k-1 == 0) .or. !SX2->(dbSeek(Subs(chv_,k-2,3))) )
		bCampo := {|x| aHeader[x,2]}
		w1 := READVAR()
		For i=1 to Len(aHeader)
			wVar := "M->"+(EVAL(bCampo,i))
			If wVar != w1
				Private &wVar := aCols[n,i]
			Endif
		Next
	Endif
	
	While .t.
		
		k := at("+",chv_)
		if k > 0
			cCPO := substr(chv_,1,k-1)
			chv_ := substr(chv_,k+1)
			if at("->",cCpo) == 0 .and. type(cCpo) == "U"
				cChave := cChave + FieldGet(FieldPos(cCPO))
			else
				cChave := cChave + &cCpo
			endif
		Else
			if !Chv_ == readvar()
				cUlCpo := &Chv_
			endif
			Exit
		Endif
		
	Enddo
	
	cChv_ := cChave+cUlCpo
	
Else
	
	cChv_ := (&Chv_)
	
Endif

DbGotop()
DbSeek(xFilial(cAliasS)+Alltrim(cChv_))
Achou_:=FOUND()

DbSetOrder(ind_)
IF Empty(sem_dbf)
	Sele 0
ELSE
	Sele (Atu_)
ENDIF

Set SoftSeek (.f.)

if cCom != " " .and. cCpoDest # ""
	M->&cCpoDest := &cCom
endif

if Type("aCols") == "A"    && Modelo 3
	nPos := aScan(aHeader,{|x| x[2] == cCpoDest})
	If Type("aCols[n,nPos]") # "U"
		aCols[n,nPos] := &cCom
	Endif
Endif

If Type("cMens") # "U"
	If Type("lMosMens") # "U"
		if lMosMens
			If aChou_
				MsgStop(cMens)
			Endif
		Else
			If !aChou_
				MsgStop(cMens)
			Endif
		Endif
	Endif
Endif

RETURN Achou_




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MsgSimNaoº Autor ³Jose Choite Kita Jr.º Data ³  28/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Tela de Confirmacao/cancelamento                            ±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Template Function MsgSimNao(pTitulo,pTexto)
LOCAL nOpca := 2

DEFINE MSDIALOG oDlg3 TITLE OemToAnsi(pTitulo) From 9,10 to 15,45 of oMainWnd
@ 010,007 SAY OemToAnsi(pTexto) of oDlg3 PIXEL COLOR CLR_BLUE
DEFINE SBUTTON FROM 30,100 TYPE 2 ACTION (nOpca := 2,oDlg3:End()) ENABLE OF oDlg3
DEFINE SBUTTON FROM 30,070 TYPE 1 ACTION (nOpca := 1,oDlg3:End()) ENABLE OF oDlg3
ACTIVATE MSDIALOG oDlg3 CENTER
if nOpca == 1
	Return .t.
Else
	Return .f.
Endif
return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ AtuMov   º Autor ³Jose Choite Kita Jr.º Data ³  28/08/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza valor movimentado do sacado ou cliente            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
cAlias   	Alias do arquivo
cCode   	Codigo+loja (do sacado ou cliente)
cValPar 	Valor a atualizar
cOper   	+(soma) -(subtrai)
/*/

Template Function AtuMov(cAliasPar,cCode,nValPar,cOper)
LOCAL cAlias := alias()

dbSelectArea(cAliasPar)
dbSetOrder(1)
IF DbSeek(xFilial(cAliasPar)+cCode)
	RecLock(cAliasPar,.F.)
	IF cAliasPar == "SA2" // Fornecedor de documentos
		IF cOper == "+"
			SA2->A2_VALMOV += nValPar
		ELSE
			SA2->A2_VALMOV -= nValPar
		ENDIF
	ELSEIF cAliasPar == "SA1" // Cliente sacado
		IF cOper == "+"
			SA1->A1_VALMOV += nValPar
		ELSE
			SA1->A1_VALMOV -= nValPar
		ENDIF
	ENDIF
	MsUnlock()
ENDIF

dbSelectArea(cAlias)
return


