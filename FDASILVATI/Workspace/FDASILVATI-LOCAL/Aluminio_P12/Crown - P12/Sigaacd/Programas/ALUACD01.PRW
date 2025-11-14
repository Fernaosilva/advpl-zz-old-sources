#include "apvt100.ch"

#DEFINE POSPRODUTO  1
#DEFINE POSQTD      2
#DEFINE POSNOTA     4
#DEFINE POSSERIE    5
#DEFINE POSFORNECE  6
#DEFINE POSLOJA     7
#DEFINE POSLOCALI   9
#DEFINE POSLOCAL   10
#DEFINE POSOP      11
#DEFINE POSNUMSEQ  12
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ALUACD01     ³ Autor ³ Alex Borges       ³ Data ³ 09/06/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Transfere pallet para almoxarifado Fracionado. Proj A003/15³±±
±±³          ³ Chamado 324218.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³01/10/15³Chamdado 327606.Informar ao usuario antes de  ³±±
±±³               ³        ³enviar para fracionado que ja existe etiqueta ³±±
±±³               ³        ³no almoxarifado de fracionados.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima   ³05/04/16³Chamdado 343702. Deixa parametrizavel a       ³±±
±±³               ³        ³quantidade de palets fracionado no armazem    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ALUACD01

Local cMenTop        := "PALLET FRACAO"
Local cEti           := space(10)
Local cAlmoxAnt      := ""
Local cLocalAnt      := ""
Local nH

PRIVATE cAlmoxFRA    := GetNewPar("CE_ALMOFRA","80")
PRIVATE cTmpLocal    := padr(GetNewPar("MV_LOCATMP","T01"),15)
PRIVATE cFraLocal    := padr(GetNewPar("CE_LOCAFRA","0080"),15)
PRIVATE aEtiqueta    := {}
Private lMsErroAuto  := .f.


While .t.
	cEti      := space(10)
	aEtiqueta := {}
	
	VTCLEAR
	@ 0,0 VTSAY cMenTop
	@ 2,0 VTSAY 'Etiqueta:'
	@ 3,0 VTGET cEti pict "@!" VALID ACD01VldEt(@cEti)
	VTREAD
	
	If VTLASTKEY()==27
		Exit
	EndIF
	If ! VTYesNo('Confirma o envio da etiqueta '+Alltrim(cEti)+' para Fracionados?','Atencao',.t.)
		Loop
	EndIf
	
	VTMSG("Aguarde...",1)
	
	Begin Transaction
	
	If ! VldApont()
		DisarmTransaction()
		Break
	EndIf
	
	aEtiqueta[POSNUMSEQ] := CB0->CB0_NUMSEQ
	
	cAlmoxAnt := aEtiqueta[POSLOCAL]
	cLocalAnt := aEtiqueta[POSLOCALI]
	
	// Distribuicao area temporaria
	If !U_CRCDistr(cAlmoxAnt,cTmpLocal,cEti)
		VTBEEP(2)
		VTALERT("Falha no processo de distribuicao temporaria","AVISO",.T.,4000)
		DisarmTransaction()
		Break
	EndIF
	// Transferencia para o Almoxarifado Fracionado
	If !U_CRCTra(aEtiqueta,cAlmoxAnt,cTmpLocal,cAlmoxFRA,cFraLocal,,cEti)
		VTBEEP(2)
		VTALERT("Falha no processo de transferencia.","AVISO",.T.,4000)
		DisarmTransaction()
		Break
	EndIf
	
	dbSelectArea("CB0")
	If cEti # CB0_CODETI
		DbSeek(xFilial("CB0")+cEti)
	EndIf
	
	RecLock('CB0',.F.)
	CB0_CCAREA := "F"
	MsUnLock()
	
	End Transaction
	
	dbCommitAll()
	
End

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ACD01VldEt  ³ Autor ³ Alex Borges         ³ Data ³09/06/2015³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Funcao para Efetuar Validacao da Etiqueta                  ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Crown Cork        	    								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ACD01VldEt(cEti)

Local _nQdtPlt := GetNewPar("CE_NQDTPLT","3") // Ricardo Lima - 05/04/16

If empty(cEti)
	Return .F.
EndIF

aEtiqueta := CBRetEti(cEti,"01")

If Empty(aEtiqueta)
	VTBEEP(2)
	VTALERT("Etiqueta invalida.","AVISO",.T.,4000)
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf

If !U_CRCArea('FRACIONADO',cEti)
	VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf 

dbSelectArea("CB0")
If DbSeek(xFilial("CB0")+cEti)
	// Busca a quantidade de latas do produto e do pallet
	nQtdProd := Posicione("SB5",1,xFilial("SB5")+CB0->CB0_CODPRO,"B5_QPA")
	nQtdPall := CB0->CB0_QTDE
	//Verifica se a etiqueta é fracionada
	If nQtdProd = nQtdPall
		VTALERT("Esta etiqueta nao possui quantidade fracionada!" )
		Return .F.					
	EndIf
	
	//Verifica se o produto possui saldo em estoque
	Dbselectarea("SB2")
	Dbsetorder(1)
	If Dbseek(xfilial("SB2")+CB0->CB0_CODPRO+cAlmoxFRA) 
		//Verifica se o Saldo do produto + a etiqueta possui quantidade para formar um Pallet.
		If SB2->B2_QATU+nQtdPall >= nQtdProd * _nQdtPlt  // Ricardo Lima - 05/04/16
			VTALERT("O Saldo Estoque + esta Etiqueta, é possivel formar um pallet completo." )
			Return .F.	
		Else //Alex Borges - 01/10/15 - Chamado 327606
			If SB2-> B2_QATU > 0
				If ! VTYesNo('Ja existe saldo deste produto no Almox. Fracionados, deseja continuar?','Atencao',.t.)
					Return .F.
				EndIf
			EndIf	
		EndIf
	EndIf	
Else
	VTALERT("Etiqueta Inexistente na tabela CB0!")
	Return .F.
EndIf

Return .t.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ VldApont ³ Autor ³ Alex Borges           ³ Data ³ 09/06/2015  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida apontamento / transferencia                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³Chamado³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³       ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldApont()

Local aMATA250 := {}
Local cDoc
Local aArea:= GetArea('SD3')
Local nH

Private lMSErroAuto := .F.

If ! Empty(CB0->CB0_NUMSEQ)
	Return .t.
EndIf

SD3->(DbOrderNickName("D3ETIQ"))
If SD3->(DbSeek(xFilial('SD3')+CB0->CB0_CODETI))
	RecLock("CB0",.f.)
	CB0->CB0_NUMSEQ := SD3->D3_NUMSEQ
	MsUnlock()
	RestArea(aArea)
	Return .t.
EndIf

If SC2->(DbSeek(xFilial('SC2')+CB0->CB0_OP))
	_cUM := SC2->C2_UM
Endif

If ! Empty(SC2->C2_DATRF) .AND. Empty(CB0->CB0_LOCALI)
    VTALERT("OP Encerrada.","AVISO",.T.,4000)
	Return .F.
EndIf

nH := u_SemD3Lock()
cDoc := u_ProxDoc()

aMata250      :={{"D3_TM"     ,CB0->CB0_TM		, NIL},;
				{"D3_COD"    ,CB0->CB0_CODPRO	, NIL},;
				{"D3_UM"     ,_cUM     		    , NIL},;
				{"D3_OP"     ,CB0->CB0_OP		, NIL},;
				{"D3_LOCAL"  ,CB0->CB0_LOCAL	, NIL},;
				{"D3_CLINHA" ,CB0->CB0_CLINHA	, NIL},;
				{"D3_CTURNO" ,CB0->CB0_CTURNO	, NIL},;
				{"D3_EMISSAO",CB0->CB0_DTNASC	, NIL},;
				{"D3_DOC"    ,cDoc 		     	, NIL},;
				{"D3_QUANT"  ,CB0->CB0_QTDE  	, NIL},;
				{"D3_ETIQ"   ,CB0->CB0_CODETI	, NIL},;
				{"D3_HORA"   ,CB0->CB0_CRWHOR	, NIL},; 
				{"D3_CRWSEQ" ,CB0->CB0_CRWSEQ	, NIL}}

MSExecAuto({|x|MATA250(x)},aMata250)

If lMsErroAuto
	u_SemD3UnLock(nH)
	conout(replicate("-",80))
	conout("E R R O - ALUACD01")
	conout("Falha no apontamento da producao de pallet fracionado. Etiqueta "+Alltrim(CB0->CB0_CODETI))
	conout("Data: "+dtoc(ddataBase))
	conout("Hora: "+Time())
	conout("Verifique o arquivo AUTOERRO.LOG")
	conout(replicate("-",80))
	VTDispFile(NomeAutoLog(),.t.)	
	Return .F.
Else
	dbSelectArea("SC2")
	If SC2->(DbSeek(xFilial('SC2')+CB0->CB0_OP))  
		If RecLock("SC2",.F.)
			SC2->C2_APNA := SC2->C2_APNA - CB0->CB0_QTDE
			msUnLock()
		EndIf
    Endif
	
	DbSelectArea("SD3")
	DbSetOrder(2)
	DbSeek(xFilial("SD3") + cDoc)
	
	While SD3->(! Eof() .and. xFilial('SD3')+cDoc == D3_FILIAL+D3_DOC)
		If SD3->D3_CF=='PR0'
			RecLock("CB0",.f.)
			CB0->CB0_NUMSEQ := SD3->D3_NUMSEQ
			MsUnlock()
		EndIf
		SD3->(DbSkip())
	Enddo
	
	u_SemD3UnLock(nH)
EndIf

Return .t.
