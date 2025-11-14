#INCLUDE "plsa981.ch"
#Include "PLSMGER.CH"
#Include "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA981 ³ Autor ³ Eduardo Motta        ³ Data ³ 06.07.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Browse da curva de Gauss                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PLS                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA981

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina     := MenuDef()
PRIVATE cCadastro 	:= STR0001 //"Curva de Gauss - Especialidades"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao de Browse...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BSS->(DbSetOrder(1))
BSS->(dbGoTop())
BSS->(mBrowse(06,01,22,75,"BSS"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA981 ³ Autor ³ Eduardo Motta        ³ Data ³ 06.07.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Browse detalhe da curva de Gauss                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ PLS                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA981Sel

Local cFil

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina      := { { STR0002    ,'AxPesqui'   , 0 ,K_Pesquisar  },; //"Pesquisar"
						   { STR0003   ,'PLSA981Mnt' , 0 ,K_Visualizar },; //"Visualizar"
						   { STR0004   ,'PLSA981Mnt' , 0 ,K_Excluir    }} //"Excluir"

PRIVATE cCadastro 	:= STR0005 //"Curva de Gauss - Cooperados"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao de Browse...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("BSR")
DbSetOrder(1)

cFil := "@BSR_FILIAL='" + xFilial("BSR") + "' AND BSR_CODOPE='" + BSS->BSS_CODOPE + "' AND BSR_CODESP='" + BSS->BSS_CODESP + "' AND BSR_MES='" + BSS->BSS_MES + "' AND BSR_ANO='" + BSS->BSS_ANO + "' AND D_E_L_E_T_ <> '*'"

Set Filter to &cFil

BSR->(DbSetOrder(1))
BSR->(dbGoTop())
BSR->(mBrowse(06,01,22,75,'BSR',,"BSR->BSR_STATUS='1'",,,,,,,,, .T. ))

DbSelectArea("BSR")
Set Filter to

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA981BSS³ Autor ³ Eduardo Motta         ³ Data ³ 06.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Visualiza valores da especialidade                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSA981BSS(cAlias,nReg,nOpc)                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Plsa981BSS(cAlias,nReg,nOpc)
Local I__f := 0

Local aCamposEnc := {}
Local nRegSX3    := SX3->(Recno())

Private nOpcA    := 0
Private nOpcx    := nOpc
Private aButtons := {}
Private aHeader  := {}
Private aCols    := {}
Private aVetTrab := {}
Private aGETS[0]
Private aTELA[0][0]
Private oEnc
Private oBrw
Private oDlg

nOpc := aRotina[nOpc,4]

Copy "BSR" TO MEMORY

Store Header "BSR" TO aHeader For .T.

BSR->(DbSetOrder(1))
If  BSR->(DbSeek(xFilial("BSR")+BSS->BSS_CODOPE+BSS->BSS_ANO+BSS->BSS_MES+BSS->BSS_CODESP+BSS->BSS_CODLOC))
	Store COLS "BSR" TO aCols FROM aHeader VETTRAB aVetTrab While xFilial("BSR")+BSS->BSS_ANO+BSS->BSS_MES+BSS->BSS_CODESP+BSS->BSS_CODLOC==BSR->BSR_FILIAL+BSR->BSR_ANO+BSR->BSR_MES+BSR->BSR_CODESP+BSR->BSR_CODLOC
Else
	Store COLS Blank "BSR" TO aCols FROM aHeader
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()

oEnc := MSMGET():New("BSS",BSR->(Recno()),nOpcx,,,,,{015,001,120,355},,,,,,oDlg,,,.F.)
oBrw := TPLSBrw():New(122,001,355,195,nil  ,oDlg,nil    , nil      ,nil    ,nil  , nil, .T.  ,nil   ,.T.   ,nil   ,aHeader   ,aCols ,.F.      ,"BSR" ,nOpc,"Itens",nil,nil,nil,aVetTrab)

ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,{|| oDlg:End() },{||oDlg:End()},.F.,aButtons) })

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA981Mnt³ Autor ³ Eduardo Motta         ³ Data ³ 06.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Manutencao dos valores da curva de Gauss                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSA981Mnt(cAlias,nReg,nOpc)                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Plsa981Mnt(cAlias,nReg,nOpc)
Local I__f := 0

Local aCamposEnc := {}
Local nRegSX3    := SX3->(Recno())

Private nOpcA    := 0
Private nOpcx    := nOpc
Private aButtons := {}
Private aHeader  := {}
Private aCols    := {}
Private aVetTrab := {}
Private aGETS[0]
Private aTELA[0][0]
Private oEnc
Private oBrw
Private oDlg

nOpc := aRotina[nOpc,4]

Copy "BSR" TO MEMORY

Store Header "BSU" TO aHeader For .T.

BSU->(DbSetOrder(1))
If  BSU->(DbSeek(xFilial("BSU")+BSR->BSR_CODOPE+BSR->BSR_ANO+BSR->BSR_MES+BSR->BSR_CODESP+BSR->BSR_CODLOC+BSR->BSR_CODRDA))
	Store COLS "BSU" TO aCols FROM aHeader VETTRAB aVetTrab While xFilial("BSU")+BSU->BSU_ANO+BSU->BSU_MES+BSU->BSU_CODESP+BSU->BSU_CODLOC+BSU->BSU_CODRDA==BSR->BSR_FILIAL+BSR->BSR_ANO+BSR->BSR_MES+BSR->BSR_CODESP+BSR->BSR_CODLOC+BSR->BSR_CODRDA
Else
	Store COLS Blank "BSU" TO aCols FROM aHeader
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()

oEnc := MSMGET():New("BSR",BSR->(Recno()),nOpcx,,,,,{015,001,120,355},,,,,,oDlg,,,.F.)
oBrw := TPLSBrw():New(122,001,355,195,nil  ,oDlg,nil    , nil      ,nil    ,nil  , nil, .T.  ,nil   ,.T.   ,nil   ,aHeader   ,aCols ,.F.      ,"BSU" ,nOpc,STR0006,nil,nil,nil,aVetTrab) //"Consultas/Exames"

ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,{|| oDlg:End() },{||oDlg:End()},.F.,aButtons) })

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA981Cla³ Autor ³ Eduardo Motta         ³ Data ³ 06.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula a curva de Gauss                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Plsa981Cla()
MsAguarde({|| Plsa981Cal() }, STR0007, "", .T.) //"Calculando Curva de Gauss"
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA981Cal³ Autor ³ Eduardo Motta         ³ Data ³ 06.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Calcula a curva de Gauss                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSA981Cal(cAlias,nReg,nOpc)                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function Plsa981Cal(cAlias,nReg,nOpc)

Local cOperad    := ""
Local cAno       := ""
Local cMes       := ""
Local cRdaIni    := ""
Local cRdaFim    := ""
Local cModali    := ""
Local cSql       := ""
Local cRdaCod    := ""
Local cCdPfSo    := ""
Local cCodBk6    := ""
Local cQryPad    := ""
Local cQryPro    := ""
Local cCodPla    := ""
Local cChave     := ""
Local nVlrCh     := 0
Local nVlrChA    := 0
Local nNotaCo    := 0
Local nCtCons    := 0
Local nIntern    := 0
Local nQtdCh     := 0
Local nCont1     := 0
Local nCont2     := 0
Local nValorBase := 0.00
Local nVariancia := 0.00
Local lGravou    := .F.                       
Local lLibera    := .T.
Local aRetQry    := {}
Local aRet       := {}
Local dData1     := CtoD("")
Local dData2     := CtoD("")
Local dData      := CtoD("")
Local nMeses     := GetNewPar("MV_PLSGAUS",3)
Local nNroCon    := GetNewPar("MV_PLSNRCO",0)
local aAnoMes    := {}
local cAux

aRetQry := PLSRQCon("BKE_CODTAB","BKE_CODPRO")

cQryPad := aRetQry[1]
cQryPro := aRetQry[2]

If ! VldPerg()
	Return
Endif

cOperad := mv_par01
cAno    := mv_par02
cMes    := mv_par03
cRdaIni := mv_par04
cRdaFim := mv_par05
cModali := mv_par06
nNotaCo := mv_par07
nIntern := mv_par08

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula intervalo de datas...											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
dData  := CtoD("01/"+cMes+"/"+cAno)
dData1 := TiraMes(dData,(nMeses+1))
dData2 := TiraMes(dData,1)-1

If ! MsgYesNo(STR0008+dtoc(dData1)+STR0009+dtoc(dData2)+STR0010) //"O periodo de calculo sera entre o dia "###" ao dia "###" Confirme o processamento ?"
   Return
Endif   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena arquivos...														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
BSS->(DbSetOrder(1)) // Curva de Gauss - Especialidade
BSR->(DbSetOrder(1)) // Curva de Gauss - Rda x Especialidade
BSU->(DbSetOrder(1)) // Curva de Gauss - Consultas e Examas
BST->(DbSetOrder(1)) // Curva de Gauss - Tabela de Desconto
BBF->(DbSetOrder(1)) // Rda x Especialidade
BT5->(DbSetOrder(1)) // Contrato
BI3->(DbSetOrder(1)) // Produto
BAX->(DbSetOrder(1)) // Rda x Local Atend. x Especialidade
BD6->(DbSetOrder(1)) // Eventos de Contas Medicas
BD7->(DbSetOrder(1)) // Eventos de Contas Medicas para Pagamento
BR8->(DbSetOrder(1)) // Tabela Padrao
BA1->(DbSetOrder(2)) // Usuario
BA3->(DbSetOrder(1)) // Familia
BD4->(DbSetOrder(1)) // TDE - Item
BB8->(DbSetOrder(1)) // Local Atend. x Rda

cChave := xFilial("BSR")+cOperad+cAno+cMes

If BSR->(DbSeek(cChave))

	cSQL := " SELECT COUNT(BD7_FILIAL) TOT FROM " + RetSqlName("BD7") 
	cSQL += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
	cSQL +=       " BD7_CODOPE = '" + cOperad + "' AND "
	cSQL +=       " BD7_SITUAC = '1' AND "
	cSQL += 	  " BD7_FASE >= '3' AND "
	cSQL += 	  " BD7_DATPRO >= '" + DtoS(dData1) + "' AND "
	cSQL += 	  " BD7_DATPRO <= '" + DtoS(dData2) + "' AND "
	cSQL += 	  " BD7_PDCGAU <> 0 AND "
	cSQL += " D_E_L_E_T_ <> '*' "

	PLSQuery(cSQL,"TRBBD7")
	
	If TRBBD7->TOT > 0
		lLibera := .F.
	Endif

	TRBBD7->(DbCloseArea())
	
	If lLibera
		If !MsgYesNo(STR0011) //" Mes/Ano ja calculado, deseja recalcular ?"
			Return
		EndIf
	Else
		MsgStop(STR0012) //"Mes ja processado nas contas medicas. Cancele o processamento antes de recalcular"
		Return
	Endif
	
EndIf
    
aadd(aAnoMes,{cAno,cMes})

cAux := PLSDIMAM(cAno,cMes,"0")
aadd(aAnoMes,{Subs(cAux,1,4),Subs(cAux,5,2)})

cAux := PLSDIMAM(Subs(cAux,1,4),Subs(cAux,5,2),"0")
aadd(aAnoMes,{Subs(cAux,1,4),Subs(cAux,5,2)})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta registros...														 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
For nCont1 := 1 To Len(aAnoMes)
    While BSR->(!Eof()) .and. xFilial("BSR")+cOperad+aAnoMes[nCont1,1]+aAnoMes[nCont1,2] == BSR->(BSR_FILIAL+BSR_CODOPE+BSR_ANO+BSR_MES)
   	      BSR->(RecLock("BSR"),.F.)
	      BSR->(DbDelete())
	      BSR->(MsUnlock())
	      BSR->(DbSkip())
    EndDo
Next    

For nCont1 := 1 To Len(aAnoMes)
    BSS->(DbSeek(xFilial("BSS")+cOperad+aAnoMes[nCont1,1]+aAnoMes[nCont1,2]))
    While BSS->(!Eof()) .and. xFilial("BSS")+cOperad+aAnoMes[nCont1,1]+aAnoMes[nCont1,2] == BSS->(BSS_FILIAL+BSS_CODOPE+BSS_ANO+BSS_MES)
   	      BSS->(RecLock("BSS"),.F.)
	      BSS->(DbDelete())
	      BSS->(MsUnlock())
	      BSS->(DbSkip())
    EndDo
Next    

For nCont1 := 1 To Len(aAnoMes)
    BSU->(DbSeek(xFilial("BSU")+cOperad+aAnoMes[nCont1,1]+aAnoMes[nCont1,2]))
    While BSU->(!Eof()) .and. xFilial("BSU")+cOperad+aAnoMes[nCont1,1]+aAnoMes[nCont1,2] == BSU->(BSU_FILIAL+BSU_CODOPE+BSU_ANO+BSU_MES)
	      BSU->(RecLock("BSU"),.F.)
	      BSU->(DbDelete())
	      BSU->(MsUnlock())
	      BSU->(DbSkip())
    EndDo
Next
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona todas RDA cooperadas...										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
cSQL := " SELECT BAU_CODIGO, BAU_CODBB0, BAU_CODBK6, BAU_GAUSS FROM " + RetSqlName("BAU")
cSQL += " WHERE BAU_FILIAL = '" + xFilial("BAU") + "' AND "
cSQL +=       " BAU_CODIGO >= '" + cRdaIni + "' AND "
cSQL +=       " BAU_CODIGO <= '" + cRdaFim + "' AND "
cSQL +=       " BAU_COPCRE = '1' AND "
cSQL += " D_E_L_E_T_ <> '*' "
cSQL += " ORDER BY BAU_CODIGO "

PLSQuery(cSQL,"TRBBAU")

While TRBBAU->(!Eof())

	MsProcTxt("Rda: " + TRBBAU->BAU_CODIGO)
    ProcessMessage()


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se Rda eh considerada para calculo da curva...					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	If TRBBAU->BAU_GAUSS == "0"
		TRBBAU->(DbSkip())
		Loop
	Endif

	cRdaCod := TRBBAU->BAU_CODIGO 
	cCdPfSo := TRBBAU->BAU_CODBB0
	cCodBk6 := TRBBAU->BAU_CODBK6
	nCont1  := 1
	nCont2  := 6

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Seleciona todas especialidades da Rda...								 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	cSQL := " SELECT BAX_CODESP FROM " + RetSqlName("BAX")
	cSQL += " WHERE BAX_FILIAL = '" + xFilial("BAX") + "' AND "
	cSQL +=       " BAX_CODIGO = '" + cRdaCod + "' AND "
	cSQL +=       " BAX_CODINT = '" + cOperad + "' AND "
	cSQL += " D_E_L_E_T_ <> '*' "
	cSQL += " GROUP BY BAX_CODESP "

	PLSQuery(cSQL,"TRBBAX")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Busca todas especialidades da Rda...			 						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	While TRBBAX->(!Eof())

		For nCont1 := 1 to nCont2

			lGravou := .F.
			nCtCons := 0
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca todas consultas desta Rda...										 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			cSQL := " SELECT BD6_CODOPE, BD6_OPEUSR, BD6_CODEMP, BD6_CONEMP, BD6_VERCON, BD6_CODPLA, BD6_QTDPRO, BD6_MATRIC, BD6_TIPREG, "
			cSQL +=        " BD6_DIGITO, BD6_NOMUSR, BD6_CODPAD, BD6_CODPRO, BD6_DATPRO, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, "
			cSQL +=        " BD6_SEQUEN "
			cSQL += " FROM " + RetSqlName("BD6") 
			cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
			cSQL += 	  " BD6_CODOPE = '" + cOperad + "' AND " 
			cSQL += 	  " BD6_OPERDA = '" + cOperad + "' AND " 
			cSQL +=       " BD6_CODRDA = '" + cRdaCod + "' AND "
			cSQL += 	  " BD6_CODESP = '" + TRBBAX->BAX_CODESP + "' AND " 
			cSQL += 	  " BD6_LOCREQ = '" + alltrim(str(nCont1)) + "' AND " 
			cSQL +=       " BD6_SITUAC = '1' AND "
			cSQL += 	  " BD6_FASE >= '3' AND "
			cSQL += 	  " BD6_DATPRO >= '" + DtoS(dData1) + "' AND "
			cSQL += 	  " BD6_DATPRO <= '" + DtoS(dData2) + "' AND "
			cSQL +=       " BD6_TIPNOT = '1' AND "
			If nNotaCo == 2
				cSQL +=   " BD6_GUIACO <> '1' AND "
			Endif
			If nIntern == 2
				cSQL +=   " BD6_ATEAMB = '1' AND "
			Endif
			cSQL += RetSqlName("BD6") + ".D_E_L_E_T_ <> '*' "
	
			PLSQuery(cSQL,"TRBBD6")
			
			While TRBBD6->(!Eof())

       	          MsProcTxt("Evento: " + TRBBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN))
                  ProcessMessage()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se procedimento deve ser considerado...					 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BR8->(DbSeek(xFilial("BR8")+TRBBD6->(BD6_CODPAD+BD6_CODPRO)))
					If BR8->BR8_GAUSS == "0"
						TRBBD6->(DbSkip())
						Loop
					Endif
				Else
					TRBBD6->(DbSkip())
					Loop
	            Endif

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica Modalidade de Cobranca...									 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BT5->(DbSeek(xFilial("BT5")+TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON)))
					
					If BT5->BT5_INTERC == "1"
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Intercambio...														 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If ! ("IN" $ cModali)
							TRBBD6->(DbSkip())
							Loop
						Endif
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pessoa Juridica...													 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If BI3->(DbSeek(xFilial("BI3")+TRBBD6->(BD6_OPEUSR+BD6_CODPLA)))
							
							If alltrim(BI3->BI3_MODPAG) == "1"
								If ! ("PP" $ cModali)
									TRBBD6->(DbSkip())
									Loop
								Endif
							Else
								If ! ("CO" $ cModali)
									TRBBD6->(DbSkip())
									Loop
								Endif
							Endif
							
						Else
							TRBBD6->(DbSkip())
							Loop
						Endif
					Endif
					
				Else
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pessoa Fisica...													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BI3->(DbSeek(xFilial("BI3")+TRBBD6->(BD6_OPEUSR+BD6_CODPLA)))
						
						If alltrim(BI3->BI3_MODPAG) == "1"
							If ! ("PP" $ cModali)
								TRBBD6->(DbSkip())
								Loop
							Endif
						Else
							If ! ("CO" $ cModali)
								TRBBD6->(DbSkip())
								Loop
							Endif
						Endif
						
					Else
						TRBBD6->(DbSkip())
						Loop
					Endif
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava Gauss - Rda x Especialidade x Local de Atendimento...			 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lGravou
					BSR->(RecLock("BSR",.T.))
					BSR->BSR_FILIAL := xFilial("BSR")
					BSR->BSR_CODOPE := cOperad
					BSR->BSR_CODRDA := cRdaCod
					BSR->BSR_CODESP := TRBBAX->BAX_CODESP
					BSR->BSR_CODLOC := alltrim(str(nCont1))
					BSR->BSR_DATA1  := dData1
					BSR->BSR_DATA2  := dData2
					BSR->BSR_ANO    := cAno
					BSR->BSR_MES    := cMes
					BSR->BSR_STATUS := "1"
					BSR->BSR_NUMCON := TRBBD6->BD6_QTDPRO
					BSR->(MsUnlock())
					lGravou := .T.
				Else
					BSR->(RecLock("BSR",.F.))
					BSR->BSR_NUMCON += TRBBD6->BD6_QTDPRO
					BSR->(MsUnlock())
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava Gauss - Consultas...											 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BSU->(RecLock("BSU",.T.))
				BSU->BSU_FILIAL := xFilial("BSU")
				BSU->BSU_CODOPE := BSR->BSR_CODOPE
				BSU->BSU_CODRDA := BSR->BSR_CODRDA
				BSU->BSU_CODESP := BSR->BSR_CODESP
				BSU->BSU_CODLOC := BSR->BSR_CODLOC
				BSU->BSU_ANO    := BSR->BSR_ANO
				BSU->BSU_MES    := BSR->BSR_MES
				BSU->BSU_TIPO   := "1" 
				BSU->BSU_USUARI := TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
				BSU->BSU_NOMUSR := TRBBD6->BD6_NOMUSR
				BSU->BSU_CODPAD := TRBBD6->BD6_CODPAD
				BSU->BSU_CODPRO := TRBBD6->BD6_CODPRO
				BSU->BSU_DATA   := TRBBD6->BD6_DATPRO
				BSU->BSU_CODGUI := TRBBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
				BSU->BSU_STATUS := "1"
				BSU->BSU_QTDPRO := TRBBD6->BD6_QTDPRO
				BSU->(MsUnlock())
				
				nCtCons += TRBBD6->BD6_QTDPRO
				
				TRBBD6->(DbSkip())
			EndDo  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fecha temporario...													 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TRBBD6->(DbCloseArea())
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca todas consultas desta Rda - Reembolso...							 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			cSQL := " SELECT BKD_CODINT, BKD_CODEMP, BKD_MATRIC, BKD_TIPREG, BKE_CODTAB, BKE_CODPRO, BKE_QTDPRO, BKD_DATA, BKD_CODRBS "
			cSQL += " FROM " + RetSqlName("BKD") + ", " + RetSqlName("BKE")
			cSQL += " WHERE BKD_FILIAL = '" + xFilial("BKD") + "' AND "
			cSQL += 	  " BKE_FILIAL = '" + xFilial("BKE") + "' AND "
			cSQL += 	  " BKD_CODINT = '" + cOperad + "' AND " 
			cSQL +=       " BKD_CODCRE = '" + cCodBk6 + "' AND "
			cSQL += 	  " BKD_LOCREQ = '" + alltrim(str(nCont1)) + "' AND " 
			cSQL += 	  " BKD_CODESP = '" + TRBBAX->BAX_CODESP + "' AND " 
			cSQL += 	  " BKD_DATA >= '" + DtoS(dData1) + "' AND "
			cSQL += 	  " BKD_DATA <= '" + DtoS(dData2) + "' AND "
			cSQL += 	  " BKD_CODRBS = BKE_CODRBS AND "
			cSQL += cQryPad + " AND "
			cSQL += cQryPro + " AND "              
			cSQL += RetSqlName("BKD") + ".D_E_L_E_T_ <> '*' AND "
			cSQL += RetSqlName("BKE") + ".D_E_L_E_T_ <> '*' "
	
			PLSQuery(cSQL,"TRBBKE")
			
			While TRBBKE->(!Eof())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se procedimento deve ser considerado...					 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BR8->(DbSeek(xFilial("BR8")+TRBBKE->(BKE_CODTAB+BKE_CODPRO)))
					If BR8->BR8_GAUSS == "0"
						TRBBKE->(DbSkip())
						Loop
					Endif
				Else
					TRBBKE->(DbSkip())
					Loop
	            Endif
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona Usuario...												 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ! BA1->(DbSeek(xFilial("BA1")+TRBBKE->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)))
					TRBBKE->(DbSkip())
					Loop
	            Endif
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica Modalidade do Usuario...									 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Intercambio...											  			 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BT5->BT5_INTERC == "1"
						If ! ("IN" $ cModali)
							TRBBKE->(DbSkip())
							Loop
						Endif
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pre-Pagamento...													 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If BT5->BT5_MODPAG == "1"
							If ! ("PP" $ cModali)
								TRBBKE->(DbSkip())
								Loop
							Endif
						Else
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Custo Operacional...												 ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If BT5->BT5_MODPAG == "2"
								If ! ("CO" $ cModali)
									TRBBKE->(DbSkip())
									Loop
								Endif
							Else
								TRBBKE->(DbSkip())
								Loop
							Endif
						Endif
					Endif
					
				Else
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pessoal Fisica...													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BA1->BA1_CODPLA == Space(4)
						
						If !BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
							TRBBKE->(DbSkip())
							Loop
					    Else 
					    	cCodPla := BA3->BA3_CODPLA
					    Endif
						
					Else 
						cCodPla := BA1->BA1_CODPLA
					Endif
					
					If BI3->(DbSeek(xFilial("BI3")+BA1->BA1_CODINT+cCodPla))
						
						If alltrim(BI3->BI3_MODPAG) == "1"
							If ! ("PP" $ cModali)
								TRBBKE->(DbSkip())
								Loop
							Endif
						Else
							If ! ("CO" $ cModali)
								TRBBKE->(DbSkip())
								Loop
							Endif
						Endif
						
					Else
						TRBBKE->(DbSkip())
						Loop
					Endif
					
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava Gauss - Rda x Especialidade x Local de Atendimento...			 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !lGravou
					BSR->(RecLock("BSR",.T.))
					BSR->BSR_FILIAL := xFilial("BSR")
					BSR->BSR_CODOPE := cOperad
					BSR->BSR_CODRDA := cRdaCod
					BSR->BSR_CODESP := TRBBAX->BAX_CODESP
					BSR->BSR_CODLOC := alltrim(str(nCont1))
					BSR->BSR_DATA1  := dData1
					BSR->BSR_DATA2  := dData2
					BSR->BSR_ANO    := cAno
					BSR->BSR_MES    := cMes
					BSR->BSR_STATUS := "1"
					BSR->BSR_NUMCON := TRBBKE->BKE_QTDPRO
					BSR->(MsUnlock())
					lGravou := .T.
				Else
					BSR->(RecLock("BSR",.F.))
					BSR->BSR_NUMCON += TRBBKE->BKE_QTDPRO
					BSR->(MsUnlock())
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava Gauss - Consultas...											 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BSU->(RecLock("BSU",.T.))
				BSU->BSU_FILIAL := xFilial("BSU")
				BSU->BSU_CODOPE := BSR->BSR_CODOPE
				BSU->BSU_CODRDA := BSR->BSR_CODRDA
				BSU->BSU_CODESP := BSR->BSR_CODESP
				BSU->BSU_CODLOC := BSR->BSR_CODLOC
				BSU->BSU_ANO    := BSR->BSR_ANO
				BSU->BSU_MES    := BSR->BSR_MES
				BSU->BSU_TIPO   := "1" 
				BSU->BSU_USUARI := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
				BSU->BSU_NOMUSR := BA1->BA1_NOMUSR
				BSU->BSU_CODPAD := TRBBKE->BKE_CODTAB
				BSU->BSU_CODPRO := TRBBKE->BKE_CODPRO
				BSU->BSU_DATA   := TRBBKE->BKD_DATA
				BSU->BSU_CODGUI := TRBBKE->(BKD_CODINT+BKD_CODRBS)
				BSU->BSU_STATUS := "1"
				BSU->BSU_QTDPRO := TRBBKE->BKE_QTDPRO
				BSU->(MsUnlock())

				nCtCons += TRBBKE->BKE_QTDPRO
				
				TRBBKE->(DbSkip())
			EndDo  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fecha temporario...													 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TRBBKE->(DbCloseArea())
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Caso nao tenha ultrapassado o limite de consultas, despresa...		 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If nCtCons <= nNroCon
	
				If BSR->(DbSeek(xFilial("BSR")+cOperad+cAno+cMes+TRBBAX->BAX_CODESP+alltrim(str(nCont1))+cRdaCod))
					While BSR->(!Eof()) .and. (xFilial("BSR")+cOperad+cAno+cMes+TRBBAX->BAX_CODESP+alltrim(str(nCont1))+cRdaCod) == BSR->(BSR_FILIAL+BSR_CODOPE+BSR_ANO+BSR_MES+BSR_CODESP+BSR_CODLOC+BSR_CODRDA)
						BSR->(RecLock("BSR"),.F.)
						BSR->(DbDelete())
						BSR->(MsUnlock())
						BSR->(DbSkip())
					EndDo
				Endif
						
				If BSU->(DbSeek(xFilial("BSU")+cOperad+cAno+cMes+TRBBAX->BAX_CODESP+alltrim(str(nCont1))+cRdaCod))
					While BSU->(!Eof()) .and. (xFilial("BSU")+cOperad+cAno+cMes+TRBBAX->BAX_CODESP+alltrim(str(nCont1))+cRdaCod) == BSU->(BSU_FILIAL+BSU_CODOPE+BSU_ANO+BSU_MES+BSU_CODESP+BSU_CODLOC+BSU_CODRDA)
						BSU->(RecLock("BSU"),.F.)
						BSU->(DbDelete())
						BSU->(MsUnlock())
						BSU->(DbSkip())
					EndDo
				Endif
				
				Loop
			Endif
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca todos exames desta Rda...										 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cSQL := " SELECT BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DIGITO, BD6_NOMUSR, BD6_CODPAD, BD6_CODPRO, "
			cSQL +=        " BD6_DATPRO, BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV, BD6_SEQUEN, BD6_QTDPRO, "
			cSQL +=        " BD6_CDPFSO, BD6_CODRDA, BD6_CONEMP, BD6_VERCON, BD6_CODPLA, BD6_CODESP, BD6_LOCAL,  BD6_GUIORI "
			cSQL += " FROM " + RetSqlName("BD6") 
			cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
			cSQL += 	  " BD6_CODOPE = '" + cOperad + "' AND " 
			cSQL += 	  " BD6_OPERDA = '" + cOperad + "' AND " 
			cSQL +=       " BD6_CDPFSO = '" + cCdPfSo + "' AND "
			cSQL += 	  " BD6_LOCREQ = '" + alltrim(str(nCont1)) + "' AND " 
			cSQL +=       " BD6_SITUAC = '1' AND "
			cSQL += 	  " BD6_FASE >= '3' AND "
			cSQL += 	  " BD6_DATPRO >= '" + DtoS(dData1) + "' AND "
			cSQL += 	  " BD6_DATPRO <= '" + DtoS(dData2) + "' AND "
			cSQL +=       " BD6_TIPNOT <> '1' AND "
			If nNotaCo == 2
				cSQL +=   " BD6_GUIACO <> '1' AND "
			Endif
			If nIntern == 2
				cSQL +=   " BD6_ATEAMB = '1' AND "
			Endif
			cSQL += " D_E_L_E_T_ <> '*'"
	
			PLSQuery(cSQL,"TRBBD6")
				
			While TRBBD6->(!Eof())
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se procedimento deve ser considerado...					 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BR8->(DbSeek(xFilial("BR8")+TRBBD6->(BD6_CODPAD+BD6_CODPRO)))
					If BR8->BR8_GAUSS == "0"
						TRBBD6->(DbSkip())
						Loop
					Endif
				Else
					TRBBD6->(DbSkip())
					Loop
	            Endif
	            
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica Modalidade do Usuario...									 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BT5->(DbSeek(xFilial("BT5")+TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_CONEMP+BD6_VERCON)))
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Intercambio...											  			 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BT5->BT5_INTERC == "1"
						If ! ("IN" $ cModali)
							TRBBD6->(DbSkip())
							Loop
						Endif
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pre-Pagamento...													 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If BT5->BT5_MODPAG == "1"
							If ! ("PP" $ cModali)
								TRBBD6->(DbSkip())
								Loop
							Endif
						Else
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Custo Operacional...												 ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If BT5->BT5_MODPAG == "2"
								If ! ("CO" $ cModali)
									TRBBD6->(DbSkip())
									Loop
								Endif
							Else
								TRBBD6->(DbSkip())
								Loop
							Endif
						Endif
					Endif
					
				Else
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pessoal Fisica...													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BI3->(DbSeek(xFilial("BI3")+TRBBD6->(BD6_OPEUSR+BD6_CODPLA)))
						
						If alltrim(BI3->BI3_MODPAG) == "1"
							If ! ("PP" $ cModali)
								TRBBD6->(DbSkip())
								Loop
							Endif
						Else
							If ! ("CO" $ cModali)
								TRBBD6->(DbSkip())
								Loop
							Endif
						Endif
						
					Else
						TRBBD6->(DbSkip())
						Loop
					Endif
					
				Endif
				
				nValorBase := 0.00
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Acumula Rda x Especialidade...										 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aRet := RetCh("TRBBD6",@nValorBase,TRBBD6->BD6_QTDPRO,cRdaCod)
				nVlrCh  := aRet[1]
				nVlrChA := aRet[2]
				
				If (nVlrCh+nVlrChA) > 0
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Acumula valores...													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lGravou
						BSR->(RecLock("BSR",.T.))
						BSR->BSR_FILIAL := xFilial("BSR")
						BSR->BSR_CODOPE := cOperad
						BSR->BSR_CODRDA := cRdaCod
						BSR->BSR_CODESP := TRBBAX->BAX_CODESP
						BSR->BSR_CODLOC := alltrim(str(nCont1))
						BSR->BSR_DATA1  := dData1
						BSR->BSR_DATA2  := dData2
						BSR->BSR_ANO    := cAno
						BSR->BSR_MES    := cMes
						BSR->BSR_STATUS := "1"
						BSR->BSR_NUMCON := 0
						BSR->BSR_QTDCH  := nVlrCh
						BSR->BSR_QTDCHA := nVlrChA
						BSR->BSR_VALBAS := nValorBase
						BSR->BSR_NUMEXA := TRBBD6->BD6_QTDPRO 
						BSR->(MsUnlock())  
						lGravou := .T.
					Else
						BSR->(RecLock("BSR",.F.))
						BSR->BSR_QTDCH  += nVlrCh
						BSR->BSR_QTDCHA += nVlrChA
						BSR->BSR_VALBAS += nValorBase
						BSR->BSR_NUMEXA += TRBBD6->BD6_QTDPRO 
						BSR->(MsUnlock())  
					EndIf
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava Gauss - Exames...												 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					BSU->(RecLock("BSU",.T.))
					BSU->BSU_FILIAL := xFilial("BSU")
					BSU->BSU_CODOPE := BSR->BSR_CODOPE
					BSU->BSU_CODRDA := BSR->BSR_CODRDA
					BSU->BSU_CODESP := BSR->BSR_CODESP
					BSU->BSU_CODLOC := BSR->BSR_CODLOC
					BSU->BSU_ANO    := BSR->BSR_ANO
					BSU->BSU_MES    := BSR->BSR_MES
					BSU->BSU_TIPO   := "2" 
					BSU->BSU_USUARI := TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG+BD6_DIGITO)
					BSU->BSU_NOMUSR := TRBBD6->BD6_NOMUSR
					BSU->BSU_CODPAD := TRBBD6->BD6_CODPAD
					BSU->BSU_CODPRO := TRBBD6->BD6_CODPRO
					BSU->BSU_DATA   := TRBBD6->BD6_DATPRO
					BSU->BSU_CODGUI := TRBBD6->(BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN)
					BSU->BSU_STATUS := "1"           
					BSU->BSU_QTDPRO := TRBBD6->BD6_QTDPRO 
					BSU->(MsUnlock())  
					
				Endif	
				
				TRBBD6->(DbSkip())
			EndDo
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fecha temporario...													 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TRBBD6->(DbCloseArea())
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Busca todos exames desta Rda - Reembolso...							 	 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			cSQL := " SELECT BKD_CODINT, BKD_CODEMP, BKD_MATRIC, BKD_TIPREG, BKD_TABREM, BKD_CODSOL, BKE_CODTAB, BKE_CODPRO, BKE_QTDPRO, BKD_DATA, BKD_CODRBS, BKE_VLRRBS "
			cSQL += " FROM " + RetSqlName("BKD") + ", " + RetSqlName("BKE")
			cSQL += " WHERE BKD_FILIAL = '" + xFilial("BKD") + "' AND "
			cSQL += 	  " BKE_FILIAL = '" + xFilial("BKE") + "' AND "
			cSQL += 	  " BKD_CODINT = '" + cOperad + "' AND " 
			cSQL +=       " BKD_CODCRE = '" + cCodBk6 + "' AND "
			cSQL += 	  " BKD_LOCREQ = '" + alltrim(str(nCont1)) + "' AND " 
			cSQL += 	  " BKD_CODESP = '" + TRBBAX->BAX_CODESP + "' AND " 
			cSQL += 	  " BKD_DATA >= '" + DtoS(dData1) + "' AND "
			cSQL += 	  " BKD_DATA <= '" + DtoS(dData2) + "' AND "
			cSQL += 	  " BKD_CODRBS = BKE_CODRBS AND "
			cSQL += " (NOT(" + cQryPad + " AND " + cQryPro + ")) AND "
			cSQL += RetSqlName("BKD") + ".D_E_L_E_T_ <> '*' AND "
			cSQL += RetSqlName("BKE") + ".D_E_L_E_T_ <> '*' "
	
			PLSQuery(cSQL,"TRBBKE")
			
			While TRBBKE->(!Eof())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se procedimento deve ser considerado...					 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BR8->(DbSeek(xFilial("BR8")+TRBBKE->(BKE_CODTAB+BKE_CODPRO)))
					If BR8->BR8_GAUSS == "0"
						TRBBKE->(DbSkip())
						Loop
					Endif
				Else
					TRBBKE->(DbSkip())
					Loop
	            Endif
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Posiciona Usuario...												 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ! BA1->(DbSeek(xFilial("BA1")+TRBBKE->(BKD_CODINT+BKD_CODEMP+BKD_MATRIC+BKD_TIPREG)))
					TRBBKE->(DbSkip())
					Loop
	            Endif
	            			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica Modalidade do Usuario...									 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If BT5->(DbSeek(xFilial("BT5")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Intercambio...											  			 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BT5->BT5_INTERC == "1"
						If ! ("IN" $ cModali)
							TRBBKE->(DbSkip())
							Loop
						Endif
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Pre-Pagamento...													 ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If BT5->BT5_MODPAG == "1"
							If ! ("PP" $ cModali)
								TRBBKE->(DbSkip())
								Loop
							Endif
						Else
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³ Custo Operacional...												 ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If BT5->BT5_MODPAG == "2"
								If ! ("CO" $ cModali)
									TRBBKE->(DbSkip())
									Loop
								Endif
							Else
								TRBBKE->(DbSkip())
								Loop
							Endif
						Endif
					Endif
					
				Else
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pessoa Fisica...													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If BA1->BA1_CODPLA == Space(4)
						
						If !BA3->(DbSeek(xFilial("BA3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)))
							TRBBKE->(DbSkip())
							Loop
					    Else 
					    	cCodPla := BA3->BA3_CODPLA
					    Endif
						
					Else 
						cCodPla := BA1->BA1_CODPLA
					Endif
					
					If BI3->(DbSeek(xFilial("BI3")+BA1->BA1_CODINT+cCodPla))
						
						If alltrim(BI3->BI3_MODPAG) == "1"
							If ! ("PP" $ cModali)
								TRBBKE->(DbSkip())
								Loop
							Endif
						Else
							If ! ("CO" $ cModali)
								TRBBKE->(DbSkip())
								Loop
							Endif
						Endif
						
					Else
						TRBBKE->(DbSkip())
						Loop
					Endif
					
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Grava Gauss - Rda x Especialidade x Local de Atendimento...			 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nQtdCh := VeVlrReemb(TRBBKE->BKD_CODINT, TRBBKE->BKD_TABREM, TRBBKE->BKE_CODTAB, TRBBKE->BKE_CODPRO)
				
				If nQtdCh > 0
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Acumula valores...													 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If !lGravou
						BSR->(RecLock("BSR",.T.))
						BSR->BSR_FILIAL := xFilial("BSR")
						BSR->BSR_CODOPE := TRBBKE->BKD_CODINT
						BSR->BSR_CODRDA := cRdaCod
						BSR->BSR_CODESP := TRBBAX->BAX_CODESP
						BSR->BSR_CODLOC := alltrim(str(nCont1))
						BSR->BSR_DATA1  := dData1
						BSR->BSR_DATA2  := dData2
						BSR->BSR_ANO    := cAno
						BSR->BSR_MES    := cMes
						BSR->BSR_STATUS := "1"
						BSR->BSR_NUMCON := 0
						BSR->BSR_VALBAS := TRBBKE->BKE_VLRRBS
						BSR->BSR_NUMEXA := TRBBKE->BKE_QTDPRO 
						If TRBBKE->BKD_CODSOL == cCodBk6
							BSR->BSR_QTDCH  := 0
							BSR->BSR_QTDCHA := nQtdCh
						Else
							BSR->BSR_QTDCH  := nQtdCh
							BSR->BSR_QTDCHA := 0
						Endif
						BSR->(MsUnlock())  
						lGravou := .T.
					Else
						BSR->(RecLock("BSR",.F.))
						BSR->BSR_VALBAS += TRBBKE->BKE_VLRRBS
						BSR->BSR_NUMEXA += TRBBKE->BKE_QTDPRO 
						If TRBBKE->BKD_CODSOL == cCodBk6
							BSR->BSR_QTDCHA += nQtdCh
						Else
							BSR->BSR_QTDCH  += nQtdCh
						Endif
						BSR->(MsUnlock())  
					EndIf
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Grava Gauss - Exames...											 	 ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					BSU->(RecLock("BSU",.T.))
					BSU->BSU_FILIAL := xFilial("BSU")
					BSU->BSU_CODOPE := BSR->BSR_CODOPE
					BSU->BSU_CODRDA := BSR->BSR_CODRDA
					BSU->BSU_CODESP := BSR->BSR_CODESP
					BSU->BSU_CODLOC := BSR->BSR_CODLOC
					BSU->BSU_ANO    := BSR->BSR_ANO
					BSU->BSU_MES    := BSR->BSR_MES
					BSU->BSU_TIPO   := "2" 
					BSU->BSU_USUARI := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
					BSU->BSU_NOMUSR := BA1->BA1_NOMUSR
					BSU->BSU_CODPAD := TRBBKE->BKE_CODTAB
					BSU->BSU_CODPRO := TRBBKE->BKE_CODPRO
					BSU->BSU_DATA   := TRBBKE->BKD_DATA
					BSU->BSU_CODGUI := TRBBKE->(BKD_CODINT+BKD_CODRBS)
					BSU->BSU_STATUS := "1"                
					BSU->BSU_QTDPRO := TRBBKE->BKE_QTDPRO 
					BSU->(MsUnlock())
	
				Endif
				
				TRBBKE->(DbSkip())
			EndDo  
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fecha temporario...													 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TRBBKE->(DbCloseArea())
	
			If lGravou 
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Totaliza Rda x Especialidade...										 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BSR->(RecLock("BSR",.F.))
				BSR->BSR_CHTOT  := BSR->BSR_QTDCH + BSR->BSR_QTDCHA
				BSR->BSR_COEFIC := BSR->BSR_CHTOT / BSR->BSR_NUMCON
				BSR->(MsUnlock())
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Totaliza Especialidade...											 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !BSS->(DbSeek(xFilial("BBS")+BSR->BSR_CODOPE+BSR->BSR_ANO+BSR->BSR_MES+BSR->BSR_CODESP+BSR->BSR_CODLOC))
					BSS->(RecLock("BSS",.T.))
					BSS->BSS_FILIAL := xFilial("BSS")
					BSS->BSS_CODOPE := BSR->BSR_CODOPE
					BSS->BSS_ANO    := BSR->BSR_ANO
					BSS->BSS_MES    := BSR->BSR_MES
					BSS->BSS_CODESP := BSR->BSR_CODESP
					BSS->BSS_CODLOC := BSR->BSR_CODLOC
					BSS->BSS_DATA1  := BSR->BSR_DATA1
					BSS->BSS_DATA2  := BSR->BSR_DATA2
					BSS->BSS_NMESES := nMeses
					BSS->BSS_STATUS := "1"
				Else
					BSS->(RecLock("BSS",.F.))
				EndIf 
				
				BSS->BSS_NUMPRE := BSS->BSS_NUMPRE + 1
				BSS->BSS_TOTCH  := BSS->BSS_TOTCH  + BSR->BSR_CHTOT
				BSS->BSS_NUMCON += BSR->BSR_NUMCON
				BSS->BSS_NUMEXA += BSR->BSR_NUMEXA 
				
				If BSR->BSR_COEFIC > BSS->BSS_MAICOE
					BSS->BSS_MAICOE := BSR->BSR_COEFIC
				EndIf 
				
				If BSR->BSR_COEFIC < BSS->BSS_MENCOE .or. Empty(BSS->BSS_MENCOE)
					BSS->BSS_MENCOE := BSR->BSR_COEFIC
				EndIf  
				
				BSS->(MsUnlock())
			EndIf
			
		Next

		TRBBAX->(DbSkip())

    	MsProcTxt(STR0013 + TRBBAX->BAX_CODESP+STR0014+cRdaCod) //"Especialidade: "###" Rda :"
        ProcessMessage()
	EndDo 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha temporario...													 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TRBBAX->(DbCloseArea())
	
	TRBBAU->(DbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha temporario...													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBBAU->(DbCloseArea())

BSS->(DbSetOrder(1))
BSS->(DbSeek(xFilial("BSS")+cOperad+cAno+cMes))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava valores finais Gauss...										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While BSS->(!Eof()) .and. BSS->BSS_FILIAL==xFilial("BSS") .and. BSS->BSS_CODOPE==cOperad .and. BSS->BSS_ANO+BSS->BSS_MES==cAno+cMes

	BSS->(RecLock("BSS",.F.))
	BSS->BSS_AMPLIT := BSS->BSS_MAICOE - BSS->BSS_MENCOE
	BSS->BSS_MEDIA  := BSS->BSS_TOTCH / BSS->BSS_NUMCON
    
	nVariancia := 0.00

	BSR->(DbSeek(xFilial("BSR")+cOperad+cAno+cMes+BSS->BSS_CODESP+BSS->BSS_CODLOC))
	While BSR->(!Eof()) .and. (xFilial("BSR")+cOperad+cAno+cMes+BSS->BSS_CODESP+BSS->BSS_CODLOC) == BSR->(BSR_FILIAL+BSR_CODOPE+BSR_ANO+BSR_MES+BSR_CODESP+BSR_CODLOC)
		nVariancia += (BSR->BSR_COEFIC-BSS->BSS_MEDIA)^2
		BSR->(DbSkip())
	EndDo

	BSS->BSS_VARIAN := nVariancia / (BSS->BSS_NUMPRE-1)
	BSS->BSS_DESPAD := Sqrt(BSS->BSS_VARIAN)
	BSS->(MsUnlock())

	BSR->(DbSeek(xFilial("BSR")+cOperad+cAno+cMes+BSS->BSS_CODESP+BSS->BSS_CODLOC))
	While BSR->(!Eof()) .and. (xFilial("BSR")+cOperad+cAno+cMes+BSS->BSS_CODESP+BSS->BSS_CODLOC) == BSR->(BSR_FILIAL+BSR_CODOPE+BSR_ANO+BSR_MES+BSR_CODESP+BSR_CODLOC)
		BSR->(RecLock("BSR",.F.))
		BSR->BSR_VARCUR := (BSR->BSR_COEFIC-BSS->BSS_MEDIA)/BSS->BSS_DESPAD
		BSR->BSR_DESCON := RetDesc(BSR->BSR_CODOPE,BSR->BSR_VARCUR,BSS->BSS_CODESP,BSS->BSS_CODLOC)
		BSR->(MsUnlock())
		BSR->(DbSkip())
	EndDo

	BSS->(DbSkip())
EndDo

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetDesc   ³ Autor ³ Eduardo Motta         ³ Data ³ 06.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna percentual de desconto                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RetDesc(nVaria,aDesconto)	                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetDesc(cOperad,nVaria,cCodEsp,cCodLoc)
Local nDesconto := 0
Local nI := 0

aDesconto := {}

BST->(DbSeek(xFilial("BST")+cOperad+cCodEsp+cCodLoc))

While !BST->(Eof()) .and. BST->BST_FILIAL == xFilial("BST") .and. BST->BST_CODOPE == cOperad .and. BST->BST_CODLOC == cCodLoc .and. BST->BST_CODESP == cCodEsp
	aadd(aDesconto,{BST->BST_ATE,BST->BST_DESCON})
	BST->(DbSkip())
EndDo

For nI := 1 to Len(aDesconto)
	If nVaria <= aDesconto[nI,1]
		nDesconto := aDesconto[nI,2]
		Exit
	EndIf
Next

Return nDesconto

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetCH     ³ Autor ³ Eduardo Motta         ³ Data ³ 06.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Retorna quantidade de CHs				                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RetCh(cAlias,nValor)										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RetCh(cAlias,nValor,nQtdPro,cRdaCod)

Local cChave  := ""  
Local lAutGer := .T.
Local aRet    := {}
Local nQtdCh  := 0.00
Local nQtdChA := 0.00
Local nOrdBAU  := BAU->(IndexOrd())
Local nRecBAU  := BAU->(Recno())
Local nOrdBB0  := BB0->(IndexOrd())
Local nRecBB0  := BB0->(Recno())
Local cParSX6 := AllTrim(GetNewPar("MV_PLSCCH","HM ,CH "))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona na guia original...										 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If alltrim(TRBBD6->BD6_GUIORI) <> ""
	If ! BD6->(DbSeek(xFilial("BD6")+alltrim(TRBBD6->BD6_GUIORI)))
		lAutGer := .F.
	Endif
Else
	lAutGer := .F.
Endif
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica Especialidade...									 		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAutGer
	If BD6->BD6_CODESP <> TRBBAX->BAX_CODESP
		lAutGer := .F.
	Endif
Endif

BB0->(DbSetOrder(4)) // Profissional da Saude
BAU->(DbSetOrder(5)) // Rda

If nValor == NIL
	nValor := 0.00
EndIf

DbSelectArea(cAlias)
cChave := xFilial("BD6")+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN

BD7->(DbSeek(cChave))
While ! BD7->(Eof()) .And. BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChave
	
	If BD7->BD7_BLOPAG <> "1" 
		If AllTrim(BD7->BD7_UNITDE) $ cParSX6
			If lAutGer
				If BB0->(DbSeek(xFilial("BB0")+BD7->(BD7_ESTPRE+BD7_REGPRE+BD7_SIGLA+BD7_CODOPE)))
					If BAU->(DbSeek(xFilial("BAU")+BB0->BB0_CODIGO))
						If BAU->BAU_CODIGO == cRdaCod
							nQtdChA += BD7->BD7_REFTDE*nQtdPro
						Else
							nQtdCh  += BD7->BD7_REFTDE*nQtdPro
						Endif	
					Else
						nQtdCh  += BD7->BD7_REFTDE*nQtdPro
					Endif	
				Else
					nQtdCh  += BD7->BD7_REFTDE*nQtdPro
				Endif
			Else
				nQtdCh  += BD7->BD7_REFTDE*nQtdPro
			Endif
			nValor += BD7->BD7_VLRPAG*nQtdPro
		Endif
	Endif

	BD7->(DbSkip())
EndDo

aadd(aRet,nQtdCh)
aadd(aRet,nQtdChA)

BAU->(DbGoTo(nRecBAU))
BAU->(DbSetOrder(nOrdBAU))
BB0->(DbGoTo(nRecBB0))
BB0->(DbSetOrder(nOrdBB0))

Return aRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA981Tab³ Autor ³ Eduardo Motta         ³ Data ³ 06.07.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Altera tabela de desconto                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PLSA981Tab(cAlias,nReg,nOpc)                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Plsa981Tab(cAlias,nReg,nOpc)
Static nCont := 0
Private cCodInt := ""
Private nOpcA := 0
Private nOpcx := nOpc
Private aButtons  := {}
Private aTELA[0][0]
Private aGETS[0]
Private oBrw
Private aHeader  := {}
Private aCols    := {}
Private aVetTrab := {}
Private oDlg
Private n := 1

If nCont == 1
	nCont := 0
	Return
EndIf
nCont++

nOpc := 4  // alterar

Store Header "BST" TO aHeader For .T.

BST->(DbSetOrder(1))
If  BST->(DbSeek(xFilial("BST")))
	Store COLS "BST" TO aCols FROM aHeader VETTRAB aVetTrab While xFilial("BST")==BST->BST_FILIAL
Else
	Store COLS Blank "BST" TO aCols FROM aHeader
Endif

DEFINE MSDIALOG oDlg TITLE cCadastro FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault()

oBrw := TPLSBrw():New(022,001,355,195,nil  ,oDlg,nil    , nil      ,nil    ,nil  , nil, .T.  ,nil   ,.T.   ,nil   ,aHeader   ,aCols ,.F.      ,"BST" ,nOpc,"Desconto",nil,nil,nil,aVetTrab)

oBrw:cVldLine := 'PLS981VLD(M->BST_CODOPE,M->BST_CODESP,M->BST_CODLOC,M->BST_ATE,oBrw:Linha())'

ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,{|| nOpca := 1,oDlg:End() },{||oDlg:End()},.F.,aButtons) })

If nOpca == 1
	oBrw:Grava({})
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AJUSTASX1 ºAutor  ³Eduardo Motta       º Data ³  06/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cria o pergunte padrao                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AJUSTASX1()

Local aRegs	:=	{}

aadd(aRegs,{"PLA981","01","Operadora"        ,"","","mv_ch1","C", 4,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","B39",""})
aadd(aRegs,{"PLA981","02","Ano"              ,"","","mv_ch2","C", 4,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLA981","03","Mes"              ,"","","mv_ch3","C", 2,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLA981","04","Rda Inicial"      ,"","","mv_ch4","C", 6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","BAU",""})
aadd(aRegs,{"PLA981","05","Rda Final"        ,"","","mv_ch5","C", 6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","BAU",""})
aadd(aRegs,{"PLA981","06","Modalidade"       ,"","","mv_ch6","C", 9,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","BYV",""})
aadd(aRegs,{"PLA981","07","Cons. Notas em CO","","","mv_ch7","N", 1,0,0,"C","","mv_par07","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})
aadd(aRegs,{"PLA981","08","Cons. Internacoes","","","mv_ch8","N", 1,0,0,"C","","mv_par08","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","",""})

PlsVldPerg( aRegs )

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TiraMes   ºAutor  ³Eduardo Motta       º Data ³  06/07/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que tira numero de meses solicitados                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function TiraMes(dData,nMeses)
Local dRet := dData
Local nDia := 0
Local nMes := 0
Local nAno := 0
Local nI
Local nDiaOri := Day(dData)
For nI := 1 to nMeses
	nDia := nDiaOri
	nMes := Month(dRet)
	nAno := Year(dRet)
	nMes--
	If nMes == 0
		nMes := 12
		nAno--
	EndIf
	dRet := CtoD(StrZero(nDia,2)+"/"+StrZero(nMes,2)+"/"+StrZero(nAno,4))
	While Empty(dRet)
		nDia--
		dRet := CtoD(StrZero(nDia,2)+"/"+StrZero(nMes,2)+"/"+StrZero(nAno,4))
	EndDo
Next
Return dRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSTIPCON  ³ Autor ³ Thiago Machado Correa³ Data ³ 02.09.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe as modalidades de contratos para uso em um F3         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ F3 BYV                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Padrao do mBrowse                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTIPCON(cDado)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL oDlg
LOCAL nOpca     := 0
LOCAL bOK       := { || nOpca := K_OK, oDlg:End() }
LOCAL bCancel   := { || oDlg:End() }
LOCAL oCritica
LOCAL cSQL
LOCAL aCritica  := {}
LOCAL nInd
Local lRet := .F.
cDado := AllTrim(cDado)

aadd(aCritica,{"CO", STR0015 ,If("CO" $ cDado,.T.,.F.)}) //"CUSTO OPERACIONAL"
aadd(aCritica,{"PP", STR0016 ,If("PP" $ cDado,.T.,.F.)}) //"PRE PAGAMENTO"
aadd(aCritica,{"IN", STR0017 ,If("IN" $ cDado,.T.,.F.)}) //"INTERCAMBIO"

DEFINE MSDIALOG oDlg TITLE STR0018 FROM ndLinIni,ndColIni TO ndLinFin,ndColFin OF GetWndDefault() //"Tipos de Modalidades"

@ 020,012 SAY oSay PROMPT STR0019 SIZE 050,010 OF oDlg PIXEL COLOR CLR_HBLUE //"Selecione o(s) tipo(s)"

oCritica := TcBrowse():New( 035, 012, 330, 150,,,, oDlg,,,,,,,,,,,, .F.,, .T.,, .F., )

oCritica:AddColumn(TcColumn():New(" ",{ || IF(aCritica[oCritica:nAt,3],LoadBitmap( GetResources(), "LBOK" ),LoadBitmap( GetResources(), "LBNO" )) },;
"@!",nil,nil,nil,015,.T.,.T.,nil,nil,nil,.T.,nil))

oCritica:AddColumn(TcColumn():New(STR0020,{ || OemToAnsi(aCritica[oCritica:nAt,1]) },; //"Codigo"
"@!",nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))

oCritica:AddColumn(TcColumn():New(STR0021,{ || OemToAnsi(aCritica[oCritica:nAt,2]) },; //"Descricao"
"@!",nil,nil,nil,200,.F.,.F.,nil,nil,nil,.F.,nil))

oCritica:SetArray(aCritica)
oCritica:bLDblClick := { || aCritica[oCritica:nAt,3] := IF(aCritica[oCritica:nAt,3],.F.,.T.) }

ACTIVATE MSDIALOG oDlg ON INIT EnChoiceBar(oDlg,bOK,bCancel,.F.,{})

If nOpca == K_OK
	
	cDado := ""
	For nInd := 1 To Len(aCritica)
		If aCritica[nInd,3]
			cDado += aCritica[nInd,1]+","
		Endif
	Next
	
Endif
lRet := ! empty(cDado)
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ VeVlrReemb ³ Autor ³ Thiago Machado Correa³ Data ³ 27.09.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna qtdade de CHs do reembolso						   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VeVlrReemb(cCodOpe, cTabRem, cCodTab, cCodPro)

Local nQtdCh  := 0
Local cParSX6 := AllTrim(GetNewPar("MV_PLSCCH","HM ,CH "))

BD4->(DbSeek(xFilial("BD4")+cCodOpe+cTabRem+cCodTab+cCodPro))

While BD4->(BD4_FILIAL+BD4_CODTAB+BD4_CDPADP+BD4_CODPRO) == (xFilial("BD4")+cCodOpe+cTabRem+cCodTab+cCodPro) .and. ! BD4->(Eof())
    
    If BD4->BD4_CODIGO $ cParSX6
    	nQtdCh += BD4->BD4_VALREF
    Endif
    
	BD4->(DbSkip())
Enddo

Return nQtdCh

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLS981VLD  ³ Autor ³ Thiago Machado Correa³ Data ³ 07.12.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se possui registro com chave duplicada			   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLS981VLD(cCodOpe,cCodEsp,cCodLoc,cAte,nLin)

Local nCt1    := 0
Local nCt2    := 0
Local nCt3    := 0
Local nCt4	  := 0
Local lRet 	  := .T.
Local aVetor  := {}

aVetor := aClone(oBrw:oBrowse:aCols)


If Len(aVetTrab) <> Len(aVetor)
	aVetor[Len(aVetor)][(oBrw:FieldPos("BST_ATE") )] := cAte
	aVetor[Len(aVetor)][(oBrw:FieldPos("BST_CODOPE") )] := cCodOpe
	aVetor[Len(aVetor)][(oBrw:FieldPos("BST_CODESP") )] := cCodEsp
	aVetor[Len(aVetor)][(oBrw:FieldPos("BST_CODLOC") )] := cCodLoc
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se tem linha com chave duplicada...						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nCt1 := 1
nCt3 := 1
nCt4 := len(aVetor)
nCt2 := Len(aVetor) - 1

For nCt1 := 1 to nCt2
	For nCt3 := nCt1+1 to nCt4
		If (aVetor[nCt1][1] == aVetor[nCt3][1]) .and. (aVetor[nCt1][2] == aVetor[nCt3][2]) .and. (aVetor[nCt1][4] == aVetor[nCt3][4]) .and. (aVetor[nCt1][6] == aVetor[nCt3][6])
			lRet := .F.
		Endif
	Next
Next

If ! lRet
	MsgAlert(STR0022) //"Chave duplicada! Verifique!!!"
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PLSA981Pre³ Autor ³ Thiago Machado Correa ³ Data ³ 07.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Prepara Base para Calculo da curva de Gauss                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Plsa981Pre()
MsAguarde({|| PrepBase() }, STR0023, "", .T.) //"Preparando Base para Calculo da Curva de Gauss"
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PrepBase ³ Autor ³ Thiago Machado Correa ³ Data ³ 07.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Prepara Base para Calculo da curva de Gauss                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PrepBase()

Local cOperad := ""
Local cAno    := ""
Local cMes    := ""
Local cRdaIni := ""
Local cRdaFim := ""
Local cModali := ""
Local cChave  := ""
Local cSQL    := ""
Local cQuery1 := ""
Local cQuery2 := ""
Local nNotaCo := 0
Local nIntern := 0
Local lLibera := .T.
Local aRetQry := {}
Local dData   := StoD("")
Local dData1  := StoD("")
Local dData2  := StoD("")
Local nMeses  := GetNewPar("MV_PLSGAUS",3)
LOCAL cGuiOri := ""
LOCAL lPLS981ORI := Existblock("PLS981ORI")

BSR->(DbSetOrder(1)) // Curva de Gauss - Rda x Especialidade

If ! VldPerg()                          
	Return
Endif
              
cOperad := mv_par01
cAno    := mv_par02
cMes    := mv_par03
cRdaIni := mv_par04
cRdaFim := mv_par05
cModali := mv_par06
nNotaCo := mv_par07
nIntern := mv_par08

aRetQry := PLSRQCon("BD6_CODPAD","BD6_CODPRO")

cQuery1 := aRetQry[1]
cQuery2 := aRetQry[2]

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Calcula intervalo de datas...											 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
dData  := CtoD("01/"+cMes+"/"+cAno)
dData1 := TiraMes(dData,(nMeses+1))
dData2 := TiraMes(dData,1)-1

cChave := xFilial("BSR")+cOperad+cAno+cMes

If BSR->(DbSeek(cChave))

	MsProcTxt(STR0024) //"Passo 1/3: Validando processamento"
	ProcessMessage()
	
	cSQL := " SELECT COUNT(BD7_FILIAL) TOT FROM " + RetSqlName("BD7") 
	cSQL += " WHERE BD7_FILIAL = '" + xFilial("BD7") + "' AND "
	cSQL +=       " BD7_CODOPE = '" + cOperad + "' AND "
	cSQL +=       " BD7_SITUAC = '1' AND "
	cSQL += 	  " BD7_FASE >= '3' AND "
	cSQL += 	  " BD7_DATPRO >= '" + DtoS(dData1) + "' AND "
	cSQL += 	  " BD7_DATPRO <= '" + DtoS(dData2) + "' AND "
	cSQL += 	  " BD7_PDCGAU <> 0 AND "
	cSQL += " D_E_L_E_T_ <> '*' "

	PLSQuery(cSQL,"TRBBD7")
	
	If TRBBD7->TOT > 0
		lLibera := .F.
	Endif

	TRBBD7->(DbCloseArea())
	
	If lLibera
		If !MsgYesNo(STR0011) //" Mes/Ano ja calculado, deseja recalcular ?"
			Return
		EndIf
	Else
		MsgStop(STR0012) //"Mes ja processado nas contas medicas. Cancele o processamento antes de recalcular"
		Return
	Endif
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava informacao de tipo da nota (BD6_TIPNOT)...						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
MsProcTxt(STR0025) //"Passo 2/3: Atualizando Contas Medicas"
ProcessMessage()

cSQL := " UPDATE "+RetSQLName("BD6")+" SET BD6_TIPNOT = ' ' "
cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
cSQL +=       " BD6_CODOPE = '" + cOperad + "' AND "
cSQL +=       " BD6_OPERDA = '" + cOperad + "' AND "
cSQL +=       " BD6_SITUAC = '1' AND "
cSQL += 	  " BD6_FASE >= '3' AND "
cSQL += 	  " BD6_DATPRO >= '" + DtoS(dData1) + "' AND "
cSQL += 	  " BD6_DATPRO <= '" + DtoS(dData2) + "' AND "
If nNotaCo == 2
	cSQL +=   " BD6_GUIACO <> '1' AND "
Endif
If nIntern == 2
	cSQL +=   " BD6_ATEAMB = '1' AND "
Endif
cSQL += " D_E_L_E_T_ <> '*' "
TCSQLExec(cSQL)

MsProcTxt(STR0026) //"Passo 3/3: Atualizando Guias de Consulta"
ProcessMessage()

cSQL := " UPDATE "+RetSQLName("BD6")+" SET BD6_TIPNOT = '1' "
cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
cSQL +=       " BD6_CODOPE = '" + cOperad + "' AND "
cSQL +=       " BD6_OPERDA = '" + cOperad + "' AND "
cSQL +=       " BD6_SITUAC = '1' AND "
cSQL += 	  " BD6_FASE >= '3' AND "
cSQL += 	  " BD6_DATPRO >= '" + DtoS(dData1) + "' AND "
cSQL += 	  " BD6_DATPRO <= '" + DtoS(dData2) + "' AND "
If nNotaCo == 2
	cSQL +=   " BD6_GUIACO <> '1' AND "
Endif
If nIntern == 2
	cSQL +=   " BD6_ATEAMB = '1' AND "
Endif
cSQL += cQuery1+" AND "
cSQL += cQuery2+" AND "              
cSQL += " D_E_L_E_T_ <> '*' "
TCSQLExec(cSQL)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Marca as guias originadas das consultas...								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
MsProcTxt(STR0027) //"Selecionando Contas Medicas para Ajuste..."
ProcessMessage()

cSQL := " SELECT BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_CDPFSO, BD6_LOCAL, BD6_CODESP, BD6_OPEUSR, BD6_CODEMP, BD6_MATRIC, BD6_TIPREG, BD6_DATPRO, R_E_C_N_O_ REG FROM " + RetSqlName("BD6") 
cSQL += " WHERE BD6_FILIAL = '" + xFilial("BD6") + "' AND "
cSQL +=       " BD6_CODOPE = '" + cOperad + "' AND "
cSQL +=       " BD6_OPERDA = '" + cOperad + "' AND "
cSQL +=       " BD6_SITUAC = '1' AND "
cSQL += 	  " BD6_FASE >= '3' AND "
cSQL += 	  " BD6_DATPRO >= '" + DtoS(dData1) + "' AND "
cSQL += 	  " BD6_DATPRO <= '" + DtoS(dData2) + "' AND "
If nNotaCo == 2
	cSQL +=   " BD6_GUIACO <> '1' AND "
Endif
If nIntern == 2
	cSQL +=   " BD6_ATEAMB = '1' AND "
Endif
cSQL += " BD6_TIPNOT <> '1' AND "
cSQL += " D_E_L_E_T_ <> '*' "
cSQL += " ORDER BY BD6_CODOPE, BD6_CODLDP, BD6_CODPEG, BD6_NUMERO, BD6_ORIMOV "

PLSQuery(cSQL,"TRBBD6")

While TRBBD6->(!Eof())

	MsProcTxt(STR0028 + TRBBD6->BD6_CODLDP+ "." +TRBBD6->BD6_CODPEG+ "." +TRBBD6->BD6_NUMERO) //"Verificando Guia Original: "
    ProcessMessage()
	If lPLS981ORI
		cGuiOri := Execblock("PLS981ORI",.F.,.F.,{TRBBD6->BD6_CDPFSO,TRBBD6->BD6_DATPRO,TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG)})
    Else
		cGuiOri := PLSGUIAORI(TRBBD6->BD6_CDPFSO,TRBBD6->BD6_DATPRO,TRBBD6->(BD6_OPEUSR+BD6_CODEMP+BD6_MATRIC+BD6_TIPREG),cQuery1,cQuery2)[1]
 	Endif
 	
	BD6->(DbGoTo(TRBBD6->REG))	

	If ! Empty(cGuiOri) .or. ! Empty(BD6->BD6_GUIORI)
		BD6->(RecLock("BD6",.F.))
		BD6->BD6_GUIORI := cGuiOri
		BD6->(MsUnlock())  
    Endif
    
	TRBBD6->(DbSkip())
EndDo	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha temporario...													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TRBBD6->(DbCloseArea())

MsgAlert(STR0029) //"Atualização da Base de Dados Concluída!"

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VldPerg  ³ Autor ³ Thiago Machado Correa ³ Data ³ 07.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Valida perguntas 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function VldPerg()

Local lReturn := .T.

AJUSTASX1()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza as variaveis do pergunte...                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Pergunte("PLA981")
	lReturn := .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida o pergunte...													 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
If Len(alltrim(mv_par01)) == 0
	MsgAlert(STR0030) //"Informe a Operadora!"
	lReturn := .F.
Endif

If Len(alltrim(mv_par02)) == 0
	MsgAlert(STR0031) //"Informe o Ano!"
	lReturn := .F.
Endif

If Len(alltrim(mv_par03)) == 0
	MsgAlert(STR0032) //"Informe o Mes!"
	lReturn := .F.
Endif

If Len(alltrim(mv_par04+mv_par05)) == 0
	MsgAlert(STR0033) //"Informe a Rda!"
	lReturn := .F.
Endif

If Len(alltrim(mv_par06)) == 0
	MsgAlert(STR0034) //"Informe a Modalidade!"
	lReturn := .F.
Endif

Return lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³08/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Private aRotina := {	{ STR0002   ,'AxPesqui' 	, 0, K_Pesquisar   , 0, .F.},; //"Pesquisar"
						{ STR0003   ,'PLSA981BSS' 	, 0, K_Visualizar  , 0, Nil},; //"Visualizar"
						{ STR0035   ,'PLSA981Sel' 	, 0, K_Incluir     , 0, Nil},; //"Selecionar"
						{ STR0036   ,'PLSA981Pre' 	, 0, K_Incluir     , 0, Nil},; //"Prep. Base"
						{ STR0037   ,'PLSA981Cla' 	, 0, K_Incluir     , 0, Nil},; //"Calcular"
						{ STR0038 	,'PLSA981Tab' 	, 0, K_Incluir     , 0, Nil} } //"Tabela Desc."
Return(aRotina)
