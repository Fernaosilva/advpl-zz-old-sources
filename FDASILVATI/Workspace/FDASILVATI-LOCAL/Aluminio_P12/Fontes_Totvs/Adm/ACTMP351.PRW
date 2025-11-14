#INCLUDE "PROTHEUS.CH"

#define NAME_PROC    "Correção de venctos. dos titulos PCC (retenção) - MP351"
#define LAST_UPDATED "15/03/2007"


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ ActMP351	³ Autor ³ Mauricio Pequim Jr.   ³ Data ³ 27.02.07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Normaliza a as datas de vencimento dos titulos de PCC       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function ACTMP351()
Local aSaveArea	:= GetArea()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

If Aviso(NAME_PROC+" Release " + LAST_UPDATED  ,"Este Processo visa normalizar os registros de impostos Pis, Cofins e Csll que tiveram suas datas de vencimento calculadas com a aplicação indevida das alterações da MP 351. Para maior segurança, é importante realizar um backup completo da base de dados do sistema antes da execução desta rotina. Esta rotina deverá será executada no modo exclusivo.",{"Continuar","Sair"})==1
	lEmpenho	:= .F.
	lAtuMnu		:= .F.

	DEFINE WINDOW oMainWnd FROM 0, 0 TO 1, 1 TITLE "Efetuando "+NAME_PROC

	ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (OpenSm0Excl(),lHistorico 	:= MsgYesNo("Sistema em modo exclusivo - Ok !"+CHR(13)+CHR(10)+"Deseja continuar com a "+NAME_PROC+" neste momento ? ", "Atenção"),If(lHistorico,(Processa({|lEnd| ACTPCC(@lEnd)},"Processando Atualizações "+NAME_PROC,"Aguarde, processando preparacao dos arquivos",.F.) , oMainWnd:End()),oMainWnd:End()))
EndIf																		

Return


Static Function ACTPCC()
Local cTexto   := ''
Local cFile    :=""
Local cMask    := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       :=0
Local nAtuReg  := 0

ProcRegua(2*SM0->(LastRec()))

dbSelectArea("SM0")
dbGotop()
While !Eof()
	IncProc("Verificando integridade dos dicionarios....")
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
While !Eof()
	IncProc("Atualizando tabela SE2....")
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	ActPCC2()
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "AE1" })
cTexto := "Foram atualizados registros de impostos Pis, Cofins, Csll na tabela SE2."
cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL
ACTIVATE MSDIALOG oDlg CENTER


Return(.T.)



Function ActPCC2()
Local cFiltro
Local cAlias
Local cFilAtu := cFilAnt
Local nRegSM0 := SM0->(Recno())
Local nTamNat := TamSx3("E2_NATUREZ")[1]
Local cNatPis := PADR(SuperGetMV("MV_PISNAT",.F.,""),nTamNat)
Local cNatCof := PADR(SuperGetMV("MV_COFINS",.F.,""),nTamNat)
Local cNatCsl := PADR(SuperGetMV("MV_CSLL",.F.,""),nTamNat)

#IFDEF TOP
	Local aStru
	Local cSepTax := If("|"$MVTAXA,"|",",")
#ENDIF

dbSelectArea("SM0")
SM0->(MsSeek(cEmpAnt))

While !Eof() .and. SM0->M0_CODIGO == cEmpAnt

	cFilAnt := SM0->M0_CODFIL

	DbSelectArea("SE2")
	#IFDEF TOP
		If	TcSrvType() != "AS/400"		
			aStru := SE2->(DbStruct())
			cFiltro := "SELECT R_E_C_N_O_ SE2RECNO "
			cFiltro += "  FROM "+	RetSqlName("SE2")
			cFiltro += " WHERE E2_FILIAL = '"+xFilial("SE2")+"' AND "
			cFiltro += " E2_NATUREZ IN ('" + cNatPis+"','"+cNatCof+"','"+cNatCsl+"') AND "
			cFiltro += " E2_TIPO IN " + FormatIn(MVTAXA,cSepTax)  + " AND "
			cFiltro += " E2_EMIS1 > '20070121' AND "
			cFiltro += " E2_ORIGEM <> 'MESQUITA' AND "
			cFiltro += " D_E_L_E_T_ <> '*' "
			cFiltro := ChangeQuery(cFiltro)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cFiltro), "TRBSE2", .F., .T.)
			aEval(aStru, {|e| If(e[2] != "C", TCSetField("TRBSE2", e[1], e[2],e[3],e[4]),Nil)})
			cAlias := "TRBSE2"
		Else
	#ENDIF
			cIndex	:= CriaTrab(nil,.f.)
			cFiltro  := "E2_FILIAL=='"+xFilial("SE2")+"'.And."	
			cFiltro  += "E2_TIPO $ '"+MVTAXA+"' .AND. "
			cFiltro	+= "E2_NATUREZ $ '" + cNatPis+"#"+cNatCof+"#"+cNatCsl+"'.And."
			cFiltro	+= "DTOS(E2_EMIS1) > '20070121' .And."
			cFiltro	+= " E2_ORIGEM != 'MESQUITA'"
			IndRegua("SE2",cIndex,IndexKey(1),,cFiltro,"Selecionando Registros...")
			nIndex	:= RetIndex("SE2")
			#IFNDEF TOP	
				dbSetIndex(cIndex+OrdBagExt())			
			#ENDIF
			dbSetOrder(nIndex+1)
			cAlias := "SE2"
	#IFDEF TOP	
		Endif
	#ENDIF
		
	dbSelectArea(cAlias)
	DbGoTop()
 
	While (cAlias)->(!Eof())
 
		#IFDEF TOP
			SE2->(DBGOTO((cAlias)->SE2RECNO))
		#ENDIF

		If Reclock("SE2",.F.)
   		If SE2->E2_SALDO > 0
				dVencRea := F050VIMP("PIS",SE2->E2_EMIS1,SE2->E2_EMIS1,SE2->E2_EMIS1) // Calcula o vencto do imposto
				SE2->E2_VENCTO		:= dVencRea
				SE2->E2_VENCREA	:= dVencRea
			Endif
			MSUNLOCK()
		Endif
		DbSelectArea(cAlias)
		DbSkip()
	EndDo 
	#IFDEF TOP
		If TcSrvType() != "AS/400"
			DbSelectArea(cAlias)
			dbCloseArea()
			dbSelectArea("SE2")
			dbSetOrder(1)
		Else
	#ENDIF	
			dbSelectArea("SE2")
			dbClearFil()
			RetIndex("SE2")
			If !Empty(cIndex)
				FErase (cIndex+OrdBagExt())
			Endif
			dbSetOrder(1)
	#IFDEF TOP	
		EndIf
	#ENDIF	
	//Se for SE2 compartilhado, nao preciso executar novamente
	If Empty(xFilial("SE2"))
		Exit
	Endif
	SM0->(dbSkip())
Enddo
cFilAnt := cFilAtu
SM0->(dbGoto(nRegSM0))	

Return .T.
