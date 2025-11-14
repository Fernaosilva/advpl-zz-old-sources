#INCLUDE "PCOXFUN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#INCLUDE "AP5MAIL.CH"

#Define BMP_ON     "LBOK"
#Define BMP_OFF    "LBNO"
#Define BMP_CHK    "NOTE_PQ"
#Define BMP_INCL   "PCOBRANCO"
#Define BMP_BRANCO "PCOBCOBD"
#Define BMP_UNCHK  "WFUNCHK"
#Define BMP_COPY   "S4WB005N_PQ"
#Define BMP_COLA   "S4WB007N_PQ"

#Define COL_MARK aScan(aAuxHeader,{|x| AllTrim(x[2])=="AK2_MARK"})
#Define COL_COPY aScan(aAuxHeader,{|x| AllTrim(x[2])=="AK2_COPIA"})
#Define COL_COLA aScan(aAuxHeader,{|x| AllTrim(x[2])=="AK2_COLA"})
#Define COL_EDIT aScan(aAuxHeader,{|x| AllTrim(x[2])=="AK2_ALTER"})

#Define PCO_PROC    1
#Define PCO_LDETLAN 2
#Define PCO_REGBLOQ 3
#Define PCO_REGLANC 4
#Define PCO_LOTE    5
#Define PCO_SAVESX8 6
#Define PCO_IDLAN   7

#DEFINE MAX_COL_AK2 Min(9999,37**TamSX3("AK2_ID")[1])

STATIC oPCO_CO
STATIC oPMSUSER
STATIC cEofF3AK3  	:= ''
STATIC cBofF3AK3  	:= ''
STATIC lDetLanc		:= .F.
STATIC aRecBlq		:= {}
STATIC aRecLanc		:= {}
STATIC cPcoLote		:= ''
STATIC nSaveSX8		:= 0
STATIC cIDLAn	  	:= ''
STATIC aColsCopy 	:= {}
STATIC aFormCopy 	:= {}
Static aSX2List 	:= {}
Static aSX2Control 	:= {}
Static cRetSX2
Static aSXBList 	:= {}
Static aSXBControl 	:= {}
Static cRetSXb
Static cSXBAnt
Static aCposUsr
Static aCpoUsrAMJ
Static aCpoUsrAKC
Static aCpoUsrAKI
Static aPcoProc 	:= {}
Static nUltVldLan 	:= 0
Static cLastAK3Read
Static aClassesSt 	:= {}
Static aQueryCache 	:= {}
Static aMudouAcols 	:= {}
Static aLocksAK2	:=	{}
Static aLineNew		:=	{}
Static __lBlind		:= IsBlind()
Static lCtgOk		:= .F.
// Funcoes declaradas e usadas em procedures, que necessitam 
// ser prefixadas no AS400 com o nome do banco ( schema ) 
// ( array usado na aplicacao de stored procedures ) 
Static a400Funcs := { "MSDATEDIFF" , "MSDATEADD" }
Static lDetTransa	:= .F. // Utilizada para verrificar se a PcoDetLan esta em transacao
Static lVer11 := FindFunction("GetVersao") .and. GetVersao(.F.)=="11"
Static nQtdEntid
Static aClassOrc    

// Definicoes e variaveis para a rotina automatica
#define GETD_OBRIGAT 1
#define GETD_VISUAL 2
#define GETD_TITULO 3

Static lAutoMode := .F.
Static lAutoVldUser

Static aGetDCache := {}
Static aGetDInfo := {}
Static aEnchCache := {}
Static aEnchInfo := {}

Static nLenX3VALID
Static nLenX3VLDUSER
Static nLenX3TRIGGER
Static nLenX3TITULO
Static nLenX3RELACAO
Static nLenX3ARQUIVO

Static _lProcCCUs := NIL
Static _cNomProc1 := NIL				

Static _lProcICUs := NIL
Static _cNomProc2 := NIL

// TRADUCAO DE CH'S PARA PORTUGAL
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoLoad   ³ Autor ³ Protheus Controladoria³ Data ³ 01-01-2000 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacoes e consistencias de abertura do ambiente           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoLoad()
Local cSinc := SuperGetMV("MV_PCOSINC",.T.,"1")

If FindFunction("PCODefLoad")
	PCODefLoad() // Funcao do fonte PCOXLOAD.PRW
Else
	dbSelectArea("SX3")
	dbSetOrder(2)
	If !dbSeek("AL3_CONFIG") .Or. ; // Verifica o campo AL3_CONFIG PCO.PRW v.07/07/2005
		(dbSeek("AKA_CHAVE").And.SX3->X3_TAMANHO!=150)
		Aviso(STR0306,STR0307,{STR0308},2)	 //"Atenção!"###"Foram detectadas atualizações importantes na estrutura do SIGAPCO - Protheus 8 Release 2. Para utilização correta do módulo, contate o administrador do sistema para execução da rotina de atualização U_UPDPCO que deve ser chamado a partir do remote."###"Finalizar"
		Final(STR0309) //"Atualização U_UPDPCO do SIGAPCO não executada."
	Else
		PcoChkAK8()
		A160Popula()
		PcoAjstBlq()
		
		If cSinc =="2"
			PcoSincCO("CT1",4)
		ElseIf cSinc =="3"
			PcoSincCO("CTT",4)
		EndIf
		
		PcoChkBlq()
		PcoAjstEntd()
		PcoChkCubo()
	EndIf	
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAK1PLAN³ Autor ³ Edson Maricate        ³ Data ³ 28-11-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de montagem da tela de planilha orcamentaria        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOAK1PLAN(cTitle,aCampos,cArquivo,lConfirma,aMenu,oDlg,bChange,lUser,lVisual, cFiltro, cCOInic,lDetalheCO)

Local nx
Local nNivelMax
Local nTop      := oMainWnd:nTop+35
Local nLeft     := oMainWnd:nLeft+10
Local nBottom   := oMainWnd:nBottom-12
Local nRight    := oMainWnd:nRight-10

Local aAKKLoad		:= {}
Local aExpand		:= {}
Local aFolder		:= {"Itens"}
Local aSVAlias		:= {}
Local aEnch[3]
Local nOldEnch	:= 1

Local oBrowse
Local oAll		:= 	LoadBitmap( GetResources(), "PMSEXPALL" )
Local oCmp		:= 	LoadBitmap( GetResources(), "PMSEXPCMP" )
Local oMenos	:= 	LoadBitmap( GetResources(), "PMSMENOS" )
Local oMais		:=	LoadBitmap( GetResources(), "PMSMAIS" )
Local ny
Local aRecNoVisible := {}
Local lEdit := .F.

Local oForm_Get  //get para edicao da formula
Local cFormula, cFormAnt, cCpoForm, cFormValid, cFormWhen, cFormPict
Local cBlkGet, cBlkWhen
Local oFont, oFontBt, cCpo
Local aPeriodos
Local aButtons	:= {}
//Proteção campo AK1_FASE
Local cAK1Fase	:= IIF( AK1->(FieldPos('AK1_FASE')) > 0 , AK1->AK1_FASE , "" )
Local cValid	:= ""
//Proteção da tabela AMX
Local lAMX		:= AliasInDic("AMX")
Local lRet		:= .T.,aAreaAKK // usado no Ponto de Entrada PCOAKKLST
Local lPCOInfTree := ExistBlock("PCOInfTree")
Local lValid:= .T.

Local cFiller := Space( 1 )    // TGXEBL
Local cRet

DEFAULT bChange := {|| Nil }
DEFAULT lUser	:= .F.
DEFAULT lVisual	:= .F.
DEFAULT lDetalheCO	:=	.T.

DEFAULT aCampos	:= {{"AK3_DESCRI","AK3_DESCRI",55,,,.F.,"",Iif(lDetalheCO,300,600),Max(TamSx3("AK3_DESCRI")[1]+Iif(lDetalheCO,25,100),255)},{"AK3_CO","AK3_CO",55,,,.F.,"",50,TamSx3("AK3_CO")[1]}}

PRIVATE oBrowse
PRIVATE oFormula

PRIVATE nColGd := 0
PRIVATE aFormula := {}
PRIVATE oFormZe, oFormZe1

PRIVATE bRefresh	:= {|cFiltro| (PCOAtuPlan(cRevisa,cArquivo,If(lUser,12000,If(AK1->AK1_NMAX>0,AK1->AK1_NMAX,1)),aExpand,,lUser,cFiltro,cCOInic),oBrowse:Refresh(),PcoDlgView(cArquivo,@aSVAlias,@aEnch,{0,0,((oDLg:nBottom-oDLg:nTop)/2)-39,(nRight-nLeft)/2-152},@nOldEnch,@oPanel3,.T.)),Eval(bBrwChange) }
PRIVATE bRefreshAll	:= {|cFiltro| (PCOAtuPlan(cRevisa,cArquivo,If(lUser,12000,If(AK1->AK1_NMAX>0,AK1->AK1_NMAX,1)),,,lUser,cFiltro,cCOInic),oBrowse:Refresh(),PcoDlgView(cArquivo,@aSVAlias,@aEnch,{0,0,((oDLg:nBottom-oDLg:nTop)/2)-39,(nRight-nLeft)/2-152},@nOldEnch,@oPanel3,.T.)) }
PRIVATE bBrwChange	:= {|| Eval(oBrowse:bChange) }
PRIVATE aStru		:= {}
PRIVATE aAuxCps		:= aClone(aCampos)
PRIVATE aHeaderAK2	:= {}
PRIVATE aColsAK2	:= {}
PRIVATE oGD[1]
PRIVATE oFolder
PRIVATE oCopia, oCola, oEdit, oWrite, oCancel
PRIVATE cArquivx := cArquivo
PRIVATE nRecEdic := 0 
PRIVATE nRecPos	:= 0

PRIVATE aColsAux := {}

//jogar em variaveis de memoria tab itens (ak2) para utilizacao nas formulas
For nX := 1 TO AK2->(FCOUNT())
	cCpo := ("AK2->"+Trim(AK2->(FieldName(nX))))
	_SetOwnerPrvt(Trim(AK2->(FieldName(nX))), &cCpo)
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader do AK2                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("AK2")
While !EOF() .And. (x3_arquivo == "AK2")
	IF X3USO(x3_usado) .AND. cNivel >= x3_nivel .And. ;
		! ( AllTrim(X3_CAMPO) $ "AK2_MARK|AK2_ALTER|AK2_COPIA|AK2_COLA|AK2_FANTS|AK2_DESCCO|AK2_DESCIT|AK2_DESCCL") ;
		.And. AllTrim(X3_TIPO) != "M"
	If AllTrim(X3_CAMPO) = "AK2_CHAVE" 
		AADD(aHeaderAK2,{ 	TRIM(x3titulo()),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							0,;
							SX3->X3_DECIMAL,;
							SX3->X3_VALID,;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_F3,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							SX3->X3_WHEN})
	Else
		AADD(aHeaderAK2,{ 	TRIM(x3titulo()),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							"PCOChk_Acesso(cArquivx, oGD[1], oGD[1]:nAt)"+If(!Empty(SX3->X3_VALID),".And.("+SX3->X3_VALID+")",""),;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_F3,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							"PCOChk_Acesso(cArquivx, oGD[1], oGD[1]:nAt)"+If(!Empty(SX3->X3_WHEN),".And.("+SX3->X3_WHEN+")","")})
		
		//AK2_CLASSE com inicializador padrão
		If AllTrim(X3_CAMPO) == "AK2_CLASSE"
			If ! Empty(SX3->X3_RELACAO)
				cValid := Upper(Alltrim(SX3->X3_VALID))
				
				//retira existcpo
				If 'EXISTCPO("AK6")' $ cValid
					cValid := StrTran(cValid,'EXISTCPO("AK6")','')
				EndIf			
			
				//retira .and.  e acrescenta a execução dos gatilhos do campo AK2_CLASSE
				If !Empty(cValid) .And. (nX := Ascan(aHeaderAK2,{|a|Alltrim(a[2]) == 'AK2_CC'}))>0 			
					If Left(cValid,5)=='.AND.'
						cValid := SubStr(cValid,6) +' .And. IIf(ExistTrigger("AK2_CLASSE"),Eval({|| RunTrigger( 2, oGD[1]:nAt,, "AK2_CLASSE" ),.T.}),.T.)'
					EndIf
					//remove espaços duplicados
					While AT('  ',aHeaderAK2[nX,6]) > 0
						aHeaderAK2[nX,6] := StrTran(aHeaderAK2[nX,6],'  ',' ')
					Enddo
					aHeaderAK2[nX,6]:=Alltrim(aHeaderAK2[nX,6])+" .And. "+cValid
				EndIf
				
			EndIf  					
		EndIf
	EndIf
	Endif
	dbSkip()
End

If ExistBlock("PCOAK2HED")
	//P_EÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//P_E³ Ponto de entrada utilizado para alterar o aHeader da planilha de       ³
	//P_E³ orcamento.                                                             ³
	//P_E³ Parametros : aHeader (Padrão)                                          ³
	//P_E³ Retorno    : aHeader (Alterado)                                        ³
	//P_EÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeaderAK2 := ExecBlock("PCOAK2HED",.F.,.F.,aHeaderAK2)
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("AK2_VAL")
aPeriodos	:=	PcoRetPer()
For nX :=1 To Len(aPeriodos)

	If !Empty(cAK1Fase)
		cValid := "PCOBlqRMes(oGD[1],'"+cRevisa+"') .And. PCOChk_Acesso(cArquivx, oGD[1], oGD[1]:nAt).And. PcoVldFase('AMR',AK1->AK1_FASE,'0014',.T.)"+If(!Empty(SX3->X3_WHEN),".And.("+SX3->X3_WHEN+")","")
	Else
		cValid := "PCOBlqRMes(oGD[1],'"+cRevisa+"') .And. PCOChk_Acesso(cArquivx, oGD[1], oGD[1]:nAt) "+If(!Empty(SX3->X3_WHEN),".And.("+SX3->X3_WHEN+")","")		
	EndIF

	AADD(aHeaderAK2,{ aPeriodos[nX],;
						SX3->X3_CAMPO,;
						cFiller,;  // SX3->X3_PICTURE,; - TGXEBL
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						"PCOChk_Acesso(cArquivx, oGD[1], oGD[1]:nAt)"+If(!Empty(SX3->X3_VALID),".And.("+SX3->X3_VALID+")",""),;
						SX3->X3_USADO,;
						SX3->X3_TIPO,;
						SX3->X3_F3,;
						SX3->X3_CONTEXT,;
						SX3->X3_CBOX,;
						SX3->X3_RELACAO,;
						cValid })
Next

aadd(aColsAK2,Array(Len(aHeaderAK2)+1))
For ny := 1 to Len(aHeaderAK2)
	If AllTrim(aHeaderAK2[ny][2])=="AK2_ID"
		aColsAK2[1][ny] := Padr("*", Len(AK2->AK2_ID))//StrZero(1,LEN(AK2->AK2_ID))
	ElseIf AllTrim(aHeaderAK2[ny][2])=="AK2_VAL"
		//inicializa todos os periodos orcamentarios com CriaVar()
		aColsAK2[1][nY] := PcoPlanCel(CriaVar(aHeaderAK2[ny][2]))
	Else
		aColsAK2[1][ny] := CriaVar(aHeaderAK2[ny][2])
	EndIf
Next ny
aColsAK2[1][Len(aHeaderAK2)+1] := .F.

For nx := 1 to Len(aCampos)
	dbSelectArea("SX3")
	dbSetOrder(2)
	If MsSeek(aCampos[nx][1])
		If Len(aCampos[nX]) >= 9 //Tamanho definido
			aAdd(aStru,{"X"+Substr(X3_CAMPO,2,Len(X3_CAMPO)),X3_TIPO,aCampos[nX,9],X3_DECIMAL})
		Else
			aAdd(aStru,{"X"+Substr(X3_CAMPO,2,Len(X3_CAMPO)),X3_TIPO,X3_TAMANHO,X3_DECIMAL})
		Endif
		If aCampos[nx][6]
			aAdd(aAlter,"X"+Substr(X3_CAMPO,2,Len(X3_CAMPO)))
		EndIf		
	ElseIf Substr(aCampos[nx][1],1,1) == "$"
		aAdd(aStru,aClone(&(Substr(aCampos[nx][1],2,Len(aCampos[nx][1])-1)+"(1)")))
	ElseIf Substr(aCampos[nx][1],1,1) == "%"
		aAdd(aStru,{"FORM"+StrZero(nx,2,0),Substr(aCampos[nx][1],15,1),Val(Substr(aCampos[nx][1],17,2)),Val(Substr(aCampos[nx][1],20,2))})
	EndIf
Next
aAdd(aStru,{"CTRLNIV","C",1,0})
aAdd(aStru,{"L_I_XO","C",1,0})
aAdd(aStru,{"ALIAS","C",3,0})
aAdd(aStru,{"RECNO","N",14,0})
aAdd(aStru,{"FLAG","L",1,0})

dbCreate(cArquivo,aStru)
dbUseArea(.T.,,cArquivo,cArquivo,.F.,.F.)

nNivelMax := PCOAtuPlan(cRevisa,cArquivo,If(lUser,12000,If(AK1->AK1_NMAX>0,AK1->AK1_NMAX,1)),aExpand,,lUser,cFiltro,cCOInic)

If lPCOInfTree
	ExecBlock("PCOInfTree",.F.,.F., cArquivo)
Endif
DEFINE FONT oFontBt NAME "Arial" SIZE 0, -8 BOLD
DEFINE FONT oFont NAME "Arial" SIZE 0, -11 BOLD
DEFINE MSDIALOG oDlg TITLE cTitle OF oMainWnd PIXEL FROM nTop,nLeft TO nBottom,nRight 
oDlg:lMaximized := .T.

If !lVer11

	DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg

EndIf

For nx := 1 to Len(aMenu)
	If !lVer11
		oBtn := TBtnBmp():NewBar( aMenu[nx][3],aMenu[nx][3],,,aMenu[nx][1], aMenu[nx][2],.T.,oBar,,,aMenu[nx][1])
		oBtn:cTitle := aMenu[nx][4]
	Else
		aAdd( aButtons , aMenu[nX] )
	EndIf
Next

If lConfirma<>Nil
	If !lVer11
		oBtn := TBtnBmp():NewBar( "OK","OK",,,"Ok < Ctrl-O >", {||(lConfirma:=.T.,oDlg:End())},.T.,oBar,,,"Ok < Ctrl-O >")
		oBtn:cTitle := "Ok"
	EndIf
EndIf

If !lVer11
	oBtn := TBtnBmp():NewBar( "CANCEL","CANCEL",,,STR0167, {|| If(lUser,  oDlg:End(), If(PcoAbandEdt(oGd, .T./*lFullPlan*/, lVisual,cRevisa),(AK3->(MsUnlockAll()), oDlg:End()), NIL)) },.T.,oBar,,,STR0167) //"Fechar < Ctrl-X >"###"Fechar < Ctrl-X >"
	oBtn:cTitle := STR0168 //"Fechar"	
EndIf

oPanel3 := TPanel():New(14,182,'',oDlg, oDlg:oFont, .T., .T.,, ,(nRight-nLeft)/2-212,((oDLg:nBottom-oDLg:nTop)/2)-120,.T.,.T. )
oPanel3:Align := CONTROL_ALIGN_ALLCLIENT
lOneColumn := If((nRight-nLeft)/2-178>312,.F.,.T.)

aAdd(aSVAlias,"AK3")
aEnch[1]:= MsMGet():New("AK3",AK3->(RecNo()),2,,,,,{0,0,((oDLg:nBottom-oDLg:nTop)/2)-39,(nRight-nLeft)/2-152},,3,,,,oPanel3,,,lOneColumn)
aEnch[1]:oBox:Align := CONTROL_ALIGN_ALLCLIENT

aAdd(aSVAlias,"AK1")
aEnch[2]:= MsMGet():New("AK1",AK1->(RecNo()),2,,,,,{0,0,((oDLg:nBottom-oDLg:nTop)/2)-39,(nRight-nLeft)/2-152},,3,,,,oPanel3,,,lOneColumn)
aEnch[2]:oBox:Align := CONTROL_ALIGN_ALLCLIENT

dbSelectArea(cArquivo)
dbGotop()
nAlias	:= Select()
oBrowse := TcBrowse():New( 23, 1,200, 120, , , , oDlg,,,,,{|| If(!Empty((cArquivo)->CTRLNIV),(PcoPlnExp(cArquivo,aExpand,@nNivelMax),PCOAtuPlan(cRevisa,cArquivo,@nNivelMax,aExpand,,lUser,cFiltro,cCOInic),oBrowse:Refresh()),NIL)},,oFont,,,,, .F.,cArquivo, .T.,, .F., , ,.f. )

oBrowse:bChange := {|| If(lUser,Nil,;
							If(PcoVer_Grava(cArquivo, oGD[1], oBrowse),;
								(aLineNew := {},AK3->(MsUnlockAll()), PcoChgFld(oFolder:nOption,oFolder:nOption,oFolder,aAKKLoad,cArquivo), Processa({ || aRecNoVisible:={}, PcoPlanIt(cArquivo,cRevisa,oGD[1],aRecNoVisible,.T.)},,STR0423), oGD[1]:lInsert := .F., oGD[1]:lUpdate := .F., oGD[1]:lDelete := .F., oWrite:bWhen := {|| .F. }, Eval(bChange), If(lUser,NIL,AnalPerm_Usuar(cArquivo,oGD[1],"ITENS")), oGD[1]:oBrowse:SetFocus(), oBrowse:SetFocus());//"Carregando itens..."
							,NIL);
						), PcoDlgView(cArquivo,@aSVAlias,@aEnch,{0,0,((oDLg:nBottom-oDLg:nTop)/2)-39,(nRight-nLeft)/2-152},@nOldEnch,@oPanel3) }					
oBrowse:bLostFocus := {||If(lUser,NIL,(oCopia:bWhen := {||.F.}, oCola:bWhen := {||.F.}, oEdit:bWhen := {||.F.},If(!Eval(oWrite:bWhen),AnalPerm_Usuar(cArquivo,oGD[1],"ITENS"),NIL)))}
If lDetalheCO
	oBrowse:Align := CONTROL_ALIGN_LEFT
Else
	oPanel3:Hide()
	oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
Endif
oBrowse:AddColumn( TCColumn():New( "",{ || If((cArquivo)->CTRLNIV=="-",oMenos,If((cArquivo)->CTRLNIV=="+",oMais,If((cArquivo)->CTRLNIV=="*",oAll,If((cArquivo)->CTRLNIV=="!",oCmp,Nil) )))},,,,"LEFT" , 15, .T., .F.,,,, .F., ))
oBrowse:AddColumn( TCColumn():New( "",{ || PcoRetRes((cArquivo)->ALIAS ) },,,, "LEFT", 15, .T., .F.,,,, .T., ))

For nx := 1 to Len(aCampos)
	If Substr(aCampos[nx][1],1,1)=="$"
		aAuxRet := &(Substr(aCampos[nx][1],2,Len(aCampos[nx][1])-1)+"(2)")
		oBrowse:AddColumn( TCColumn():New( aAuxRet[1], FieldWBlock( aAuxRet[2] , nAlias ),AllTrim(aAuxRet[3]),,, if(aAuxRet[5]=="N","RIGHT","LEFT"), If(aCampos[nx][8]!=Nil,aCampos[nx][8],If(aAuxRet[4]>Len(aAuxRet[1]),(aAuxRet[4]*3),(LEN(aAuxRet[1])*3))), .F., .F.,,,, .F., ) )
	ElseIf Substr(aCampos[nx][1],1,1)=="%"
		oBrowse:AddColumn( TCColumn():New( Trim(Substr(aCampos[nx][1],2,12)), FieldWBlock( "FORM"+StrZero(nx,2,0) , nAlias ) ,Substr(aCampos[nx][1],22,35),,, if(Substr(aCampos[nx][1],15,1)=="N","RIGHT","LEFT"), If(Val(Substr(aCampos[nx][1],17,2))>Len(AllTrim(Substr(aCampos[nx][1],2,12))),(Val(Substr(aCampos[nx][1],17,2))*3),(Len(AllTrim(Substr(aCampos[nx][1],2,12)))*3)), .F., .F.,,,, .F., ) )
	Else
		dbSelectArea("SX3")
		dbSetOrder(2)
		If MsSeek(aCampos[nx][1])
			oBrowse:AddColumn( TCColumn():New( Trim(x3titulo()), FieldWBlock( "X"+Substr(X3_CAMPO,2,Len(X3_CAMPO)), nAlias ),AllTrim(X3_PICTURE),,, if(X3_TIPO=="N","RIGHT","LEFT"), If(aCampos[nx][8]!=Nil,aCampos[nx][8],If(X3_TAMANHO>Len(X3_TITULO),(X3_TAMANHO*3),(LEN(X3_TITULO)*3))), .F., .F.,,,, .F., ) )
		EndIf
	EndIf
Next
oBrowse:AddColumn( TCColumn():New( "",{|| " " },,,, "LEFT", 5, .T., .F.,,,, .T., ))
dbSelectArea(cArquivo)
oBrowse:Refresh()

If !lUser
	If !lRevisao
		dbSelecTArea("AKK")
		dbSeek(xFilial())
		While !Eof() .And. AKK_FILIAL==xFilial("AKK")

			If ExistBlock("PCOAKKLST")
				//P_EÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//P_E³ Ponto de entrada utilizado para valir se o totalizador deve ser        ³
				//P_E³ apresentado.                                                           ³
				//P_E³ Parametros : nil                                                       ³
				//P_E³ Retorno    : lRet (.T. = Apresentado, .F. = Não será apresentado)      ³
				//P_EÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAreaAKK := AKK->(GetArea())
				lRet := ExecBlock("PCOAKKLST",.F.,.F.)
				RestArea(aAreaAKK)
			EndIf
			If ValType(lRet)<>"L" .or. lRet
				aAdd(aFolder,AllTrim(AKK_DESCRI))
				aAdd(aAKKLoad,AKK->(RecNo()))
			Endif
			dbSkip()
		EndDo
		
	EndIf
	oFolder := TFolder():New(121,2,aFolder,{},oDlg,,,, .T., .T.,390,110)
	oFolder:bSetOption := {|nDst| PcoChgFld(nDst,oFolder:nOption,oFolder,aAKKLoad,cArquivo)}
	oFolder:Align := CONTROL_ALIGN_BOTTOM
	oFolder:bLostFocus := {||If(oFolder:nOption>1, (oObj	:= oFolder:aDialogs[oFolder:nOption],MsFreeObj(oFolder:aDialogs[oFolder:nOption],.T.)),NIL)}
	
	oFolder:aDialogs[1]:oFont := oDlg:oFont
	oPanel := TPanel():New(1,1,'',oFolder:aDialogs[1],oDlg:oFont, .T., .T.,, ,20,20,.T.,.T. )
	oPanel:Align := CONTROL_ALIGN_TOP

	@ 6,005 BUTTON oCopia Prompt STR0169 SIZE 35 ,9  FONT oDlg:oFont ACTION {|| (lEdit := PcoVldFase("AMR",cAK1Fase,"0008",.T.)) , If(lEdit,PcoCopy_aCols(oGd[1], aColsCopy, aClone(aFormula)),NIL) } OF oPanel PIXEL WHEN .F. //"Copiar"
	@ 6,045 BUTTON oCola  Prompt STR0170 SIZE 35 ,9  FONT oDlg:oFont ACTION {|| (lEdit := It_Orc_Lock(cArquivo,cRevisa,oGD[1],aRecNoVisible)) , (lEdit := PcoVldFase("AMR",cAK1Fase,"0008",.T.)) , If(lEdit,(oWrite:bWhen := {|| .T. },nRecEdic := (cArquivo)->(Recno()),If(PcoColar_aCols(oGd[1], aColsCopy, aFormCopy),(oCopia:bWhen := {||.F.},oCola:bWhen := {||.F.},oEdit:bWhen := {||.F.},oWrite:bWhen := {||.T.}),NIL),oGD[1]:oBrowse:SetFocus()),NIL) } OF oPanel PIXEL WHEN .F. //"Colar"
	@ 6,085 BUTTON oEdit  Prompt STR0171 SIZE 35 ,9  FONT oDlg:oFont ACTION {|| (lEdit := PcoVldFase("AMR",cAK1Fase,"0008",.T.)) , If(lEdit, (oGD[1]:lInsert := .T.,oGD[1]:lUpdate := .T.,oGD[1]:lDelete := .T.,oGD[1]:oBrowse:SetFocus(),oWrite:bWhen := {|| .T. },nRecEdic := (cArquivo)->(Recno())), .F. )}OF oPanel PIXEL WHEN .F. //"Editar"
	@ 6,125 BUTTON oWrite Prompt STR0172 SIZE 35 ,9  FONT oDlg:oFont ACTION {|| If(oGD[1]:TudoOk() .AND. Iif(lAMX,PcoVldLim(oGD[1],AK3->AK3_CO,AK1->AK1_CODIGO),.T.),(PcoIniLan("000252"),Processa({||PcoWriteIt(cArquivo,cRevisa,oGD[1],aRecNoVisible)},,STR0452),PcoFinLan("000252"),oGD[1]:lInsert := .F.,oGD[1]:lUpdate := .F.,oGD[1]:lDelete := .F.,oWrite:bWhen := {|| .F. }, Eval(oBrowse:bChange)),Nil) }  OF oPanel PIXEL When .F. //"Gravar" ### "Atualizando itens do orçamento..."
	
	If lVisual
		oPanel:Hide()	
	EndIf

	oGrpForm := TGroup():New(1, 170, 20, 390, STR0173, oPanel,,, .T.) //"Formula"

	@ 6,175 BUTTON oFormula Prompt If(lVisual, STR0174, STR0171) SIZE 35 ,9  FONT oDlg:oFont ACTION {|| Digit_Form(oGd[1], oForm_Get, lVisual, nColGd) }  OF oPanel PIXEL WHEN If(lVisual, .T., Eval(oWrite:bWhen)) //"Visualizar"###"Editar"
	oFormula:bGotFocus := {||nColGd := oGd[1]:oBrowse:nColPos,;
								cFormAnt:=cFormula:=PadR(Ret_Formula(oGd[1], oGd[1]:oBrowse:nColPos), Len(AK2->AK2_FORMUL)),		If(lVisual, NIL, (oFormAband:Show(),oFormAply:Show())) }
	cFormula := Space(LEN(AK2->AK2_FORMUL))
	cCpoForm := "cFormula"
	cBlkGet := "{ | u | If( PCount() == 0, "+cCpoForm+","+cCpoForm+":= u ) }"
	cFormValid := "Form_Valid(cFormula,lVisual, oGd[1], nColGd)"
	cFormWhen := ".T."
	cBlKVld := "{|| "+cFormValid+"}"
	cBlKWhen := "{|| "+cFormWhen+"}"
	cFormPict := "@!"
	
	oForm_Get := TGet():New( 6, 215,&cBlKGet,oPanel,150,10,cFormPict, &(cBlkVld),,,, .F.,, .T.,, .F., &(cBlkWhen), .F., .F.,, .F., .F. ,/*cF3*/,(cCpoForm))
	oForm_Get:Hide()
	
	If !lVisual
		@ 5,365 BUTTON oFormAply Prompt STR0175 SIZE 20, 5  FONT oFontBt ACTION {|| If(lEdit,Form_Aplicar(cFormula,lVisual, oGd[1], nColGd),NIL) }  OF oPanel PIXEL  //"Aplicar"
		@ 12,365 BUTTON oFormAband Prompt STR0176 SIZE 20, 5  FONT oFontBt ACTION {|| If(lEdit,Form_RetAnt(cFormAnt, lVisual, oGd[1], nColGd),NIL) }  OF oPanel PIXEL //"Abandonar"
    EndIf

    //os botoes abaixo sao para desvio de foco
	@ 6,3575 BUTTON oFormZe Prompt "" SIZE 35 ,9  FONT oDlg:oFont ACTION {|| .T. }  OF oPanel PIXEL 
	@ 6,3575 BUTTON oFormZe1 Prompt "" SIZE 35 ,9  FONT oDlg:oFont ACTION {|| .T. }  OF oPanel3 PIXEL 
	
	oGD[1]	:= MsNewGetDados():New(2,2,2,2,,"PcoxGD1LinOK","PcoxGD1TudOK",/*"+AK2_ID"*/,/*aalter*/,2,MAX_COL_AK2,/*fieldok*/,/*superdel*/,"PcoDelGdOK"/*delok*/,oFolder:aDialogs[1],aHeaderAK2,aColsAK2)
	oGD[1]:AddAction("AK2_VAL",{||PcoPlanEdt()})
	oGD[1]:AddAction("AK2_IDENT",{||PcoIdentF3()})
	oGD[1]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
	oGD[1]:oBrowse:bGotFocus := {||oForm_Get:Hide(),If(lVisual, (oCopia:bWhen:={||.F.},oCola:bWhen:={||.F.},oEdit:bWhen:={||.F.},oWrite:bWhen:={||.F.}), (oFormAband:Hide(),oFormAply:Hide()))}
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³bAdd usado para fase 0007 - inclusao de item na planilha     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oGD[1]:oBrowse:bAdd:={|| PCOVldFLin()}
	
	dbSelectArea("AKE")
	dbSetOrder(1)
	If dbSeek(xFilial("AKE")+AK1->AK1_CODIGO+cRevisa) .And. ;
		AKE->AKE_TIPO=="2"   //simulacao
		TSay():New( 1, (oPanel3:nWidth/2)-35, MontaBlock("{||'"+STR0177+cRevisa+"'}"), oPanel3 , ,,,,,.T.,CLR_HRED,,,,,,,,)//"Simulacao - "
    EndIf
	oBrowse:SetFocus()

EndIf

If ExistBlock("PcoValid")
	lValid:=ExecBlock("PcoValid",.F.,.F.,cArquivo)
EndIf

If lValid
	If !lVer11
		ACTIVATE MSDIALOG oDlg ON INIT (oBrowse:Refresh())
	Else
		ACTIVATE MSDIALOG oDlg ON INIT (oBrowse:Refresh(), EnchoiceBar(oDlg,{||If(!lUser .And. PcoAbandEdt(oGd,.T./*lFullPlan*/, lVisual,cRevisa),(lConfirma:=.T.,oDlg:End()),)},;
		{|| If(lUser, oDlg:End(), If(PcoAbandEdt(oGd,.T./*lFullPlan*/, lVisual,cRevisa),(AK3->(MsUnlockAll()), oDlg:End()), NIL)) },, aButtons,,,,.F. ))
	EndIf
Endif	

dbSelectArea(cArquivo)
dbCloseArea()

If _cNomProc1 != NIL .And. TCSPExist( _cNomProc1+"_"+cEmpAnt )
	cRet := TcSqlExec("Drop procedure "+_cNomProc1+"_"+cEmpAnt)
	If cRet <> 0
		MsgAlert("Error in drop procedure: "+_cNomProc1 +". Manually delete from the database.")
	Endif
EndIf			

If _cNomProc2 != NIL .And. TCSPExist( _cNomProc2+"_"+cEmpAnt )
	cRet := TcSqlExec("Drop procedure "+_cNomProc2+"_"+cEmpAnt)
	If cRet <> 0
		MsgAlert("Error in drop procedure: "+_cNomProc2 +". Manually delete from the database.")
	Endif
EndIf

_lProcCCUs := NIL
_cNomProc1 := NIL				
_lProcICUs := NIL
_cNomProc2 := NIL

Return lConfirma
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoPlnExp³ Autor ³ Edson Maricate         ³ Data ³ 05-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de Expansao/Compressao da planilha orcamentaria        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoPlnExp(cArquivo,aExpand,nNivelMax)
Local nPos

If !Empty(aExpand).And. (nPos:=aScan(aExpand,{|x|x[1]==(cArquivo)->ALIAS+(cArquivo)->XK3_CO})) >0
	If (cArquivo)->CTRLNIV == "-"
		aExpand[nPos][2] := .F.
	ElseIf (cArquivo)->CTRLNIV == "+"
		aExpand[nPos][2] := .T.
	ElseIf (cArquivo)->CTRLNIV == "*"
		nNivelMax := 2000
		aExpand := {}
		dbSelectArea(cArquivo)
		dbGotop()
		Zap
		Pack
	ElseIf (cArquivo)->CTRLNIV == "!"
		nNivelMax := 1
		aExpand := {}
		dbSelectArea(cArquivo)
		dbGotop()
		Zap
		Pack
	EndIf
Else
	If (cArquivo)->CTRLNIV == "-"
		aAdd(aExpand,{(cArquivo)->ALIAS+(cArquivo)->XK3_CO,.F.})
	ElseIf (cArquivo)->CTRLNIV == "+"
		aAdd(aExpand,{(cArquivo)->ALIAS+(cArquivo)->XK3_CO,.T.})	
	ElseIf (cArquivo)->CTRLNIV == "*"
		nNivelMax := 2000
		aExpand := {}		
		dbSelectArea(cArquivo)
		dbGotop()
		Zap
		Pack
	ElseIf (cArquivo)->CTRLNIV == "!"
		nNivelMax := 1
		aExpand := {}
		dbSelectArea(cArquivo)
		dbGotop()
		Zap
		Pack
	EndIf
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoRetRes³ Autor ³ Edson Maricate         ³ Data ³ 05-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de retorno do bitmap da planilha orcamentaria          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoRetRes(cAlias,lString)
Local oRet

DEFAULT lString := .F.

// corrige o erro quando
// a linha do projeto esta
// selecionada e foi selecionada
// a impressao
//
// correcao temporaria, necessario
// descobrir a origem do problema
If AllTrim(cAlias)==""
	Return
EndIf

If oPCO_CO==Nil
	oPCO_CO := LoadBitmap( GetResources(), "MDIVISIO_PQ" )
	oPMSUSER := LoadBitmap( GetResources(), "BMPUSER_PQ" )
EndIf

If lString
	Do Case
		Case cAlias $ "AK3/AK1"
			oRet := "PCO_CO"
		Case cAlias == "AKG"
			oRet := "BMPUSER_PQ"
	EndCase
Else
	Do Case
		Case cAlias $ "AK3/AK1"
			oRet := oPCO_CO
		Case cAlias == "AKG"
			oRet := oPMSUSER
	EndCase
EndIf

Return oRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoAtuPlan³ Autor ³ Edson Maricate        ³ Data ³ 05-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a atualizacao do arquivo de trabalho.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAtuPlan(cRevisa,cArquivo,nNivelMax,aExpand,lZap,lUser,cFiltro,cCOInic)

Local nNivelAtu := 1
Local aArea		:= GetArea()
Local aAreaTmp
Local aProcForm
Local nCount
Local nx
Local ny

DEFAULT cRevisa		:= AK1->AK1_VERSAO
DEFAULT nNivelMax	:= 10000
DEFAULT lZap		:= .T.

                      
dbSelectArea(cArquivo)
aAreaTmp	:= GetArea()
If LastRec() > 0 
	nNivelMax := 10000
EndIf
dbGotop()
If lZap
	Zap
	Pack
EndIf

RecLock(cArquivo,.T.)
(cArquivo)->XK3_CO := AK1->AK1_CODIGO
(cArquivo)->XK3_DESCRI := AK1->AK1_DESCRI
(cArquivo)->RECNO := AK1->(RecNo())
(cArquivo)->ALIAS := "AK1"
AK3->(dbSetOrder(3))
If AK3->(MsSeek(xFilial()+AK1->AK1_CODIGO+cRevisa+"001"))
	aProcForm	:= {}
	For nx := 1 to Len(aAuxCps)
		If aAuxCps[nx][1]=="AK3_DESCRI"
			FieldPut(FieldPos("X"+Substr(aAuxCps[nx][1],2,Len(aAuxCps[nx][1])-1)),SPACE((VAL(AK3->AK3_NIVEL)-1)*5)+AK3->(FieldGet(FieldPos(aAuxCps[nx][2]))))
		ElseIf Substr(aAuxCps[nx][1],1,1)=="%"
			aAdd(aProcForm,nx)
		Else
			If Substr(aAuxCps[nx][1],1,1)=="$"
				FieldPut(FieldPos(Substr(aAuxCps[nx][1],2,Len(aAuxCps[nx][1])-1)),&(Substr(aAuxCps[nx][1],2,Len(aAuxCps[nx][1])-1)+"(3,'AK3',AK3->(RecNo()))"))
			Else
				If Substr(aAuxCps[nx][1],1,1)!="|"
					If AK3->(FieldPos(aAuxCps[nx][2])) > 0
						FieldPut(FieldPos("X"+Substr(aAuxCps[nx][1],2,Len(aAuxCps[nx][1])-1)),AK3->(FieldGet(FieldPos(aAuxCps[nx][2]))))
					Endif
				EndIf
			Endif
		EndIf
	Next

	For nx := 1 to Len(aProcForm)
		nCntLet := 0
		nCount := 0
			
		For ny := 1 to Len(aAuxCps)
			If Substr(aAuxCps[ny][1], 1, 1) # "|"
				nCntLet++
				If nCntLet > 26
					nCntLet	:= 1
					nCount++
				EndIf
				If nCount > 0
					If Upper(AllTrim((cArquivo)->(FieldName(1))))=="CTRLNIV"
						&(Chr(64+nCntLet)+Chr(48+nCount)) := (cArquivo)->(FieldGet(ny+1))
					Else
						&(Chr(64+nCntLet)+Chr(48+nCount)) := (cArquivo)->(FieldGet(ny))
					EndIf
				Else
					If Upper(AllTrim((cArquivo)->(FieldName(1))))=="CTRLNIV"
						&(Chr(64+nCntLet)) := (cArquivo)->(FieldGet(ny+1))
					Else
						&(Chr(64+nCntLet)) := (cArquivo)->(FieldGet(ny))
					EndIf
				EndIf
			EndIf
		Next
		
		If RepVar(@cBlock, Substr(aAuxCps[aProcForm[nx]][1],58,60))==-1
			HELP("  ",1,"PCOERROCPO",,Substr(aAuxCps[aProcForm[nx]][1],2,12)+"="+cBlock)
			MsUnlock()
			Return			
		EndIf

		Begin Sequence
			FieldPut(FieldPos("FORM"+StrZero(aProcForm[nx],2,0)), &(cBlock))

			// recalcula as formulas anteriores (somente as formulas)
			// este recalculo e necessario para formulas que utilizam
			// formulas ainda nao calculadas

			// o recalculo deve ser feito apos o calculo da formula atual
			cBlock := ""
			nCntLet := 0
			nCount := 0
	
			For ny := 1 to Len(aAuxCps)
				If Substr(aAuxCps[ny][1], 1, 1) # "|"
					nCntLet++
					If nCntLet > 26
						nCntLet	:= 1
						nCount++
					EndIf
          
					If Substr(aAuxCps[ny][1],1,1)=="%"
						If RepVar(@cBlock, Substr(aAuxCps[ny][1],58,60))==-1
							HELP("  ",1,"PCOERROCPO",,Substr(aAuxCps[ny][1],2,12)+"="+cBlock)
							MsUnlock()
							Return			
						EndIf
					Else
						Loop
					EndIf								

					If nCount > 0
						&(Chr(64+nCntLet)+Chr(48+nCount)) := &(cBlock)
					Else
						&(Chr(64+nCntLet)) := &(cBlock)
					EndIf
						
					FieldPut(FieldPos("FORM"+StrZero(ny,2,0)), &(cBlock))
				EndIf
			Next		
		Recover
			MsUnlock()
			ErrorBlock(bBlock)
			Return
		End Sequence
	Next
EndIf
If nNivelMax <> 2000
	(cArquivo)->CTRLNIV	:= "*"
Else
	(cArquivo)->CTRLNIV	:= "!"
EndIf
MsUnlock()

If aExpand != Nil
	aAdd(aExpand,{(cArquivo)->ALIAS+(cArquivo)->XK3_CO,.T.})	
EndIf

If cCOInic != NIL

	dbSelectArea("AK3")
	dbSetOrder(1)
	MsSeek(xFilial()+AK1->AK1_CODIGO+cRevisa+cCOInic)
	PcoAddPlan(AK3_ORCAME,AK3_VERSAO,AK3_CO,cArquivo,@nNivelAtu,@nNivelMax,@aExpand,lUser,cFiltro)

Else
	
	dbSelectArea("AK3")
	dbSetOrder(3)
	MsSeek(xFilial()+AK1->AK1_CODIGO+cRevisa+"001")
	While !Eof() .And. 	AK3_FILIAL+AK3_ORCAME+AK3_VERSAO+AK3_NIVEL==;
						xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+"001"
		PcoAddPlan(AK3_ORCAME,AK3_VERSAO,AK3_CO,cArquivo,@nNivelAtu,@nNivelMax,@aExpand,lUser,cFiltro)
		dbSelectArea("AK3")
		dbSkip()
	End
	
EndIf

RestArea(aAreaTmp)
RestArea(aArea)

Return nNivelAtu

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoAtuPlan³ Autor ³ Edson Maricate        ³ Data ³ 05-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a atualizacao do arquivo de trabalho.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAddPlan(cOrcame,cVersao,cCO,cArquivo,nNivelAtu,nNivelMax,aExpand,lUser,cFiltro,cAK3RCV,lFiltroAK3)

Local aArea		:= GetArea()
Local aAreaAK3	:= AK3->(GetArea())
Local bBlock	:= ErrorBlock()
Local aProcForm	:= {}, cBlock := ""
Local nx
Local ny
Local lFilho	:= .F.
Local lHaveStr	:= .F.
Local aRecPai	

#IFDEF TOP 

	Local aStruAK3      := {} 

	Local cAliasAK3     := "" 
	Local cCALLAK3      := ""  
	Local cQuery        := "" 
	
	Local lFiltroCall   := .F.  
	
	Local nLoop         := 0 

#ENDIF 	

DEFAULT lFiltroAK3 := .T. 

DEFAULT cAK3RCV := "AK3" 

If nNivelMax >= Val((cAK3RCV)->AK3_NIVEL) .And. (cAK3RCV)->(&(cFiltro))
	If PcoChkUser(cOrcame,cCO,(cAK3RCV)->AK3_PAI,1,"ESTRUT",(cAK3RCV)->AK3_VERSAO)
		If Val((cAK3RCV)->AK3_NIVEL)+1 > nNivelAtu
			nNivelAtu := Val((cAK3RCV)->AK3_NIVEL)+1
		EndIf
		RecLock(cArquivo,.T.)
		aProcForm	:= {}	
		For nx := 1 to Len(aAuxCps)
			If aAuxCps[nx][1]=="AK3_DESCRI"
				If (cAK3RCV)->(FieldPos(aAuxCps[nx][2])) > 0
					FieldPut(FieldPos("X"+Substr(aAuxCps[nx][1],2,Len(aAuxCps[nx][1])-1)),SPACE((VAL((cAK3RCV)->AK3_NIVEL)-1)*5)+(cAK3RCV)->(FieldGet(FieldPos(aAuxCps[nx][2]))))
				Endif
			ElseIf Substr(aAuxCps[nx][1],1,1)=="%"
				aAdd(aProcForm,nx)
			Else
				If Substr(aAuxCps[nx][1],1,1)=="$"
					FieldPut(FieldPos(Substr(aAuxCps[nx][1],2,Len(aAuxCps[nx][1])-1)),&(Substr(aAuxCps[nx][1],2,Len(aAuxCps[nx][1])-1)+"(3,'AK3',AK3->(RecNo()))"))
				Else
					If Substr(aAuxCps[nx][1],1,1)!="|"
						If (cAK3RCV)->(FieldPos(aAuxCps[nx][2])) > 0
							FieldPut(FieldPos("X"+Substr(aAuxCps[nx][1],2,Len(aAuxCps[nx][1])-1)),(cAK3RCV)->(FieldGet(FieldPos(aAuxCps[nx][2]))))
						Endif
					Endif
				EndIf
			EndIf
		Next
	
		bErro := ErrorBlock({|e| ChecErro(e)})
		For nx := 1 to Len(aProcForm)
			nCntLet := 0
			nCount := 0				
				
			For ny := 1 to Len(aAuxCps)
				If Substr(aAuxCps[ny][1], 1, 1) # "|"
					nCntLet++
					If nCntLet > 26
						nCntLet	:= 1
						nCount++
					EndIf
					If nCount > 0
						If Upper(AllTrim((cArquivo)->(FieldName(1))))=="CTRLNIV"
							&(Chr(64+nCntLet)+Chr(48+nCount)) := (cArquivo)->(FieldGet(ny+1))
						Else
							&(Chr(64+nCntLet)+Chr(48+nCount)) := (cArquivo)->(FieldGet(ny))
						EndIf
					Else
						If Upper(AllTrim((cArquivo)->(FieldName(1))))=="CTRLNIV"
							&(Chr(64+nCntLet)) := (cArquivo)->(FieldGet(ny+1))
						Else
							&(Chr(64+nCntLet)) := (cArquivo)->(FieldGet(ny))
						EndIf								
					EndIf                                                 
								
				EndIf
			Next
	
			If RepVar(@cBlock, Substr(aAuxCps[aProcForm[nx]][1],58,60))==-1
				HELP("  ",1,"PCOERROCPO",,Substr(aAuxCps[aProcForm[nx]][1],2,12)+"="+cBlock)
			EndIf
	
			Begin Sequence
				FieldPut(FieldPos("FORM"+StrZero(aProcForm[nx],2,0)), &(cBlock))
							
				// recalcula as formulas anteriores (somente as formulas)
				// este recalculo e necessario para formulas que utilizam
				// formulas ainda nao calculadas
				// o recalculo deve ser feito apos o calculo da formula atual
				cBlock := ""
				nCntLet := 0
				nCount := 0
					
				For ny := 1 to Len(aAuxCps)
					If Substr(aAuxCps[ny][1], 1, 1) # "|"
						nCntLet++
						If nCntLet > 26
							nCntLet	:= 1
							nCount++
						EndIf
	          
						If Substr(aAuxCps[ny][1],1,1)=="%"
							If RepVar(@cBlock, Substr(aAuxCps[ny][1],58,60))==-1
								HELP("  ",1,"PCOERROCPO",,Substr(aAuxCps[ny][1],2,12)+"="+cBlock)
								MsUnlock()
								Return			
							EndIf
						Else
							Loop
						EndIf								
						If nCount > 0
							&(Chr(64+nCntLet)+Chr(48+nCount)) := &(cBlock)
						Else
							&(Chr(64+nCntLet)) := &(cBlock)
						EndIf
							
						FieldPut(FieldPos("FORM"+StrZero(ny,2,0)), &(cBlock))
					EndIf
				Next		
				Recover
				MsUnlock()
				ErrorBlock(bBlock)
				Return
			End Sequence
						//FieldPut(FieldPos("FORM"+StrZero(aProcForm[nx],2,0)),&(cBlock))
		Next
		ErrorBlock(bBlock)
		                                                 
		#IFDEF TOP 
			If lFiltroAK3 
				(cArquivo)->RECNO := AK3->(RecNo())
			Else 	
				(cArquivo)->RECNO := ( cAK3RCV )->AK3RECNO 
			EndIf
		#ELSE 
			(cArquivo)->RECNO := AK3->(RecNo())	
		#ENDIF 		
				
		(cArquivo)->ALIAS := "AK3"
		MsUnlock()	
		aRecPai := (cArquivo)->(GetArea())	
		If lUser
			dbSelectArea("AKG")
			dbSetOrder(1)
			MsSeek(xFilial()+cOrcame+cCO)
			While !Eof() .And. AKG->AKG_FILIAL+AKG->AKG_ORCAME+AKG->AKG_CO==xFilial("AKG")+cOrcame+cCO
				RecLock(cArquivo,.T.)
				(cArquivo)->RECNO := AKG->(RecNo())
				(cArquivo)->ALIAS := "AKG"
				For nx := 1 to Len(aAuxCps)
					If aAuxCps[nx][1]=="AK3_DESCRI"
						FieldPut(FieldPos("X"+Substr(aAuxCps[nx][1],2,Len(aAuxCps[nx][1])-1)),SPACE((VAL((cAK3RCV)->AK3_NIVEL)-1)*5)+UsrRetName(AKG->AKG_USER))
					EndIf
				Next
				MsUnlock()
				dbSelectArea("AKG")
				dbSkip()
			End	
		EndIf
		RestArea(aRecPai)
	EndIf
EndIf

aRecPai := (cArquivo)->(GetArea())	
dbSelectArea("AK3")
dbSetOrder(2)
             
#IFDEF TOP
                                
	aStruAK3 := AK3->( dbStruct()) 

	cAliasAK3 := GetNextAlias() 
	   
	cQuery := "SELECT AK3.*,AK3.R_E_C_N_O_ AK3RECNO FROM " + RetSqlName( "AK3" ) + " AK3 " 
	cQuery += "WHERE "
	cQuery += "AK3.AK3_FILIAL='" + xFilial( "AK3" ) + "' AND " 
	cQuery += "AK3.AK3_ORCAME='" + cOrcame          + "' AND "
	cQuery += "AK3.AK3_VERSAO='" + cVersao          + "' AND "
	cQuery += "AK3.AK3_PAI='"    + cCO              + "' AND " 
	cQuery += "AK3.D_E_L_E_T_=' ' " 
	cQuery += "ORDER BY " + SqlOrder( AK3->( indexkey() ) ) 

	cQuery := ChangeQuery( cQuery )       
	
	dbUseArea( .t., "TOPCONN", Tcgenqry( , , cQuery ), cAliasAK3, .F., .T. )
	
	TcSetField( cAliasAK3, "AK3RECNO", "N", 12, 0 )
	
	// Ajusta os demais campos da estrutura    
	
	AEval( aStruAK3, { |x| If( x[2] <> "C" .And. x[2] <> "M", TcSetField(cAliasAK3,x[1],x[2],x[3],x[4]), ) } ) 
		
	// Verifica se na proxima chamada existe filtro ativo 
	
	lFiltroCall := ( AllTrim( Upper( cFiltro ) ) <> ".T." )
	
	// Se existe filtro, o alias da proxima chamada sera o AK3 real 
	         
	If lFiltroCall 
		cCallAK3 := "AK3" 	
	Else
		cCallAK3 := cAliasAK3 
	EndIf 	

	While !( cAliasAK3 )->( Eof() ) 
		                     
		// Se existe filtro, deve posicionar no AK3 real
		                          
		If lFiltroCall
			AK3->( dbGoto( ( cAliasAK3 )->AK3RECNO ) ) 
			dbSelectArea( "AK3" ) 
		EndIf 	
	
		lHaveStr := .T.
		If nNivelMax >= Val( (cAliasAK3)->AK3_NIVEL)
			If aExpand == Nil .Or.Empty(aExpand).Or.(nPosS:=aScan(aExpand,{|x| x[1]==(cArquivo)->ALIAS+cCO} )>0 .And. aExpand[aScan(aExpand,{|x| x[1]==(cArquivo)->ALIAS+cCO} )][2]).Or.(nPosS:=aScan(aExpand,{|x| x[1]==(cArquivo)->ALIAS+cCO} )<=0).Or.nNivelMax<10000
				lFilho := .T.
				PcoAddPlan((cAliasAK3)->AK3_ORCAME,(cAliasAK3)->AK3_VERSAO,(cAliasAK3)->AK3_CO,cArquivo,@nNivelAtu,@nNivelMax,aExpand,lUser,cFiltro,cCallAK3, lFiltroCall )
			EndIf
		Else
			Exit
		EndIf
		
		( cAliasAK3 )->( dbSkip())
	EndDo                                               
	
	// Exclui a area de trabalho da query 
	
	( cAliasAK3 )->( dbCloseArea() ) 
	dbSelectArea( "AK3" ) 


#ELSE
dbSelectArea("AK3")
dbSetOrder(2)
MsSeek(xFilial()+cOrcame+cVersao+cCO)

While !Eof() .And. AK3->AK3_FILIAL+AK3->AK3_ORCAME+AK3->AK3_VERSAO+AK3->AK3_PAI==xFilial("AK3")+cOrcame+cVersao+cCO

	lHaveStr := .T.
	If nNivelMax >= Val(AK3->AK3_NIVEL)
		If aExpand == Nil .Or.Empty(aExpand).Or.(nPosS:=aScan(aExpand,{|x| x[1]==(cArquivo)->ALIAS+cCO} )>0 .And. aExpand[aScan(aExpand,{|x| x[1]==(cArquivo)->ALIAS+cCO} )][2]).Or.(nPosS:=aScan(aExpand,{|x| x[1]==(cArquivo)->ALIAS+cCO} )<=0).Or.nNivelMax<10000
			lFilho := .T.
			PcoAddPlan(AK3->AK3_ORCAME,AK3->AK3_VERSAO,AK3->AK3_CO,cArquivo,@nNivelAtu,@nNivelMax,aExpand,lUser,cFiltro)
		EndIf
	Else
		Exit
	EndIf

	dbSelectArea("AK3")
	dbSkip()
End
	
#ENDIF 
If lHaveStr 
	RestArea(aRecPai)
	If (cArquivo)->ALIAS <>"AK1"
		RecLock(cArquivo,.F.)
		(cArquivo)->CTRLNIV	:= "+"
		MsUnlock()
	EndIf
EndIf
If lFilho
	RestArea(aRecPai)
	If (cArquivo)->ALIAS <>"AK1"
		RecLock(cArquivo,.F.)
		(cArquivo)->CTRLNIV	:= "-"
		MsUnlock()
	EndIf
	If aExpand != Nil
		aAdd(aExpand,{(cArquivo)->ALIAS+(cArquivo)->XK3_CO,.T.})
	EndIf
EndIf

RestArea(aAreaAK3)
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoPlanCl³ Autor ³ Edson Maricate         ³ Data ³ 10-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de montagem das celulas da planilha Orcamentaria       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoPlanCl(cAlias)
Local ny
Default cAlias := "AK2"
For ny := 1 to Len(aHeader)
	If AllTrim(aHeader[ny][2])== cAlias + "_VAL"
		aCols[n][ny] := PcoPlanCel(0,&("M->" + cAlias + "_CLASSE") )
	EndIf
Next ny

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoPlanCel³ Autor ³ Edson Maricate        ³ Data ³ 23-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o conteudo caracter de acordo com as configuracoes    ³±±
±±³          ³de exibicao da classe.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoPlanCel(nVal,cClasse,nTamanho,cPicture)
Local cTexto		:= ""
Local aArea
Local aAreaAK6
Local nX 			:= 0
Local nPosClasse 	:= 0

DEFAULT nVal    := 0
DEFAULT cClasse := "|"
DEFAULT nTamanho:= TamSx3("AKD_VALOR1")[1]
DEFAULT cPicture:= ""

//procura no cache (aClassOrc) das pictures da classe orcamentaria
If aClassOrc != NIL .And. ValType(aClassOrc) == "A"
	nPosClasse := aScan( aClassOrc,{|x| x[1] == cEmpAnt+xFilial("AK6")+cClasse } )
	If nPosClasse == 0
		aClassOrc := NIL
	Else
		cPicture := aClassOrc[nPosClasse, 2]
	EndIf
EndIf

If aClassOrc == NIL  //se nao inicializado array monta cache das pictures varrendo todo AK6
	aArea		:= GetArea()
	aAreaAK6	:= AK6->(GetArea())

	dbSelectArea("AK6")
	dbSetOrder(1)
	If MsSeek(xFilial())
		aClassOrc := {}
	EndIf
	
	If cClasse == "|"   //se nao passado classe e atribuido o default
		If aClassOrc == NIL
			aClassOrc := {}
		EndIf
		
		nX := tamSx3("AKD_VALOR1")[1]
		//********************************
		// Monta Picture de acordo com o *
		// campo AKD_VALOR1.			 *
		//********************************
		While nX>0
			If nX>=4
				@cPicture := "999" + cPicture
				nX -= 3
				If nX > 1
					@cPicture := "," + cPicture
					nX -= 1
				Else
					nX := 0
				EndIf
			Else
				@cPicture := Replicate("9",nX) + cPicture
				nX := 0
			EndIf
		EndDo
		@cPicture := "@E " + cPicture
	    
		aAdd( aClassOrc, { cEmpAnt+xFilial("AK6")+cClasse, cPicture, ""/*AK6->AK6_FORMAT*/, ""/*AK6->AK6_SYMBOL*/} )
		
	EndIf
	
	While AK6->( !Eof() .And. AK6_FILIAL == xFilial("AK6") ) 
		If Empty(AK6->AK6_CUSTOM)
			If AK6->AK6_FORMAT $ "1/3"
				nX := tamSx3("AKD_VALOR1")[1]
				If AK6->AK6_DECIMA > 0
					nX -= (AK6->AK6_DECIMA + 1 )
				EndIf
				If AK6->AK6_FORMAT $ "3/4" .And. nVal < 0
					nX -= 1
				Endif
				If !Empty(AK6->AK6_SYMBOL)
					nX -= Len(Alltrim(AK6->AK6_SYMBOL)) + 1
				EndIf
				cPicture := "@E " + Replicate("9",nX )
				If AK6->AK6_DECIMA > 0
					cPicture += "."+Replicate("9",AK6->AK6_DECIMA)
				EndIf
			Else
				nX := tamSx3("AKD_VALOR1")[1]
				If AK6->AK6_DECIMA > 0
					@cPicture := "."+Replicate("9",AK6->AK6_DECIMA)
					nX -= (AK6->AK6_DECIMA + 1 )
				EndIf
				If AK6->AK6_FORMAT $ "3/4" .And. nVal < 0
					nX -= 1
				Endif
				If !Empty(AK6->AK6_SYMBOL)
					nX -= Len(Alltrim(AK6->AK6_SYMBOL)) + 1
				EndIf
				//********************************
				// Monta Picture de acordo com o *
				// campo AKD_VALOR1.			 *
				//********************************
				While nX>0
					If nX>=4
						@cPicture := "999" + cPicture
						nX -= 3
						If nX > 1
							@cPicture := "," + cPicture
							nX -= 1
						Else
							nX := 0
						EndIf
					Else
						@cPicture := Replicate("9",nX) + cPicture
						nX := 0
					EndIf
				EndDo
				@cPicture := "@E " + cPicture
			EndIf
		Else
			@cPicture := AK6->AK6_CUSTOM
		EndIf
	
		aAdd( aClassOrc, { cEmpAnt+xFilial("AK6")+AK6->AK6_CODIGO, cPicture, AK6->AK6_FORMAT, AK6->AK6_SYMBOL } )
		
		AK6->( dbSkip() )
		
	EndDo
	
	RestArea(aAreaAK6)
	RestArea(aArea)

	If aClassOrc != NIL
	    //seta variavel nPosClasse com posicao da classe em questao
		nPosClasse := aScan( aClassOrc,{|x| x[1] == cEmpAnt+xFilial("AK6")+cClasse } )

		If nPosClasse > 0
			cPicture := aClassOrc[nPosClasse, 2]
		EndIf
		
	EndIf

EndIf

cTexto	:= Transform(nVal,cPicture)

If nPosClasse > 0
	If aClassOrc[nPosClasse,3] $ "3/4" .And. nVal < 0
		cTexto := "("+AllTrim(StrTran(cTexto,"-",""))+")"
	EndIf
	If !Empty(aClassOrc[nPosClasse,4])
		cTexto := Alltrim(aClassOrc[nPosClasse,4]) + " " + cTexto	
	EndIf
EndIf

Return PadL(cTexto,nTamanho)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoPlanVal³ Autor ³ Edson Maricate        ³ Data ³ 23-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o conteudo numerico da string do campo                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoPlanVal(cTexto,cClasse)
Local nRet		:= 0
Local aArea		:= GetArea()
Local aAreaAK6	:= AK6->(GetArea())
Local cPicture	:= ""
Local nX

Local cSepMilhar
Local cSepDecimal
Local cMileUm

//------------------------------------------------------------------------------------
//este trecho de codigo eh somente para descobrir qual o separador decimal e de Milhar 
cMileUm := Alltrim(Transform(1000.01, "@E 999,999.99"))
cSepDecimal := PadR(Right(cMileUm,3),1)
cSepMilhar  := PadR(Right(cMileUm,7),1)
//------------------------------------------------------------------------------------
dbSelectARea("AK6")
dbSetOrder(1)
dbSeek(xFilial()+cClasse)
If !Empty(AK6->AK6_SYMBOL)
	cTexto := StrTran(cTexto,Alltrim(AK6->AK6_SYMBOL),"")
EndIf

If AK6->AK6_FORMAT $ "1/3"

	If AK6->AK6_DECIMA > 0
		@cPicture := "@E " + Replicate("9",TamSx3("AKD_VALOR1")[1] - (AK6->AK6_DECIMA + 1) )
		@cPicture += "."+Replicate("9",AK6->AK6_DECIMA)
	Else
		@cPicture := "@E " + Replicate("9",TamSx3("AKD_VALOR1")[1] )
	EndIf

Else

	nX := tamSx3("AKD_VALOR1")[1]
	If AK6->AK6_DECIMA > 0
		@cPicture := "."+Replicate("9",AK6->AK6_DECIMA)
		nX -= (AK6->AK6_DECIMA + 1 )
	EndIf
	//********************************
	// Monta Picture de acordo com o *
	// campo AKD_VALOR1.			 *
	//********************************
	While nX>0
		If nX>=4
			@cPicture := "999" + cPicture
			nX -= 3
			If nX > 1
				@cPicture := "," + cPicture
				nX -= 1
			Else
				nX := 0
			EndIf
		Else
			@cPicture := Replicate("9",nX) + cPicture
			nX := 0
		EndIf
	EndDo
	@cPicture := "@E " + cPicture

EndIf

If "@E" $ cPicture
    //primeiro transforma os "." em ""   --> Separador de Milhar
	cTexto := StrTran(cTexto, cSepMilhar, "")
	//depois transforma as "," em "."    ---> Separador Decimal (somente um)
	cTexto := StrTran(cTexto, cSepDecimal, ".")
EndIf

If "("$cTexto
	cTexto := StrTran(cTexto,"(","")                      
	cTexto := StrTran(cTexto,")","")
	nRet := -Val(cTexto)
Else
	nRet := Val(cTexto)
EndIf

RestArea(aAreaAK6)
RestArea(aArea)
Return nRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PcoPlanEdt³ Autor ³ Edson Maricate        ³ Data ³23.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria um Get para edicao da celula da planilha de itens      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PcoPlanEdt()

Local oDlg
Local oRect
Local oGet1
Local oBtn
Local cMacro := ''
Local cPict	:= ''
Local nRow   := oGD[1]:oBrowse:nAt
Local oOwner := oGD[1]:oBrowse:oWnd
//Local cValid := IIf(cValidCpo==Nil,'.T.',cValidCpo)+'.And.Eval(bChange)'
Local cValid := 'Eval(bChange)'
Local cClasse, nValor
Local cVlrFinal := ""
Local nPosClasse := aScan(oGD[1]:aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})
Local cFormula	:= Ret_Formula(oGd[1],  oGD[1]:oBrowse:nColPos, n)
Local lContinua	:= .T.
Local nPosForm, nX, nPosHead, aCelAlt
Local nVlrFinal := 0

//variaveis para carregar os valores armazenados na planilha excel
Private nValueExcel := 0
Private cFormAK2    := cFormula
Private aFormExcel  := {}

If !Empty(cFormula) .And. "PCOSETLINK"$AllTrim(Upper(cFormula))
	If Aviso(STR0316,STR0179+; //'Integracao Excel - Planilha Orçamentária'###"Este periodo esta vinculado a uma planilha em formato Excel ( XLS ). Voce deseja abrir aplanilha em modo edição ou alterar o conteudo manualmente ? ( Alterar o valor manualmente não garante a atualização da planilha Excel )"
									CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0180,{"Excel",STR0181},3,STR0182,,"MDIEXCEL")==1 //"Obs.: O modo edição requer o Microsoft Excel instalado."###"Manual"###"Planilhas Excel (XLS) "
		nPosIni := AT("PCOSETLINK(",cFormula)+12
		nPosFim := AT(",",Substr(cFormula,nPosIni))-2
		cObjeto := Substr(cFormula,nPosIni,nPosFim)
		
        //arquivo para controle da planilha e versao
        dbSelectArea("AKE")
		dbSetOrder(1)
		dbSeek(xFilial()+AK1->AK1_CODIGO+cRevisa)

		dbSelectArea("ACB")
		dbSetOrder(2)
		If At("][", cObjeto) == 0 .And. dbSeek(xFilial()+"["+Alltrim(AK1->AK1_CODIGO)+"]["+cRevisa+"]"+cObjeto)
           cObjeto := Alltrim(ACB->ACB_OBJETO)
			PcoXlsOpen(,,cObjeto,.T.)
		ElseIf dbSeek(xFilial()+cObjeto)
			PcoXlsOpen(,,cObjeto,.T.)
		Else
			Aviso(STR0316,STR0183,{STR0168},2,STR0184,,"MDIEXCEL")  //'Integracao Excel - Planilha Orçamentária'###"O nome da planilha especificado na formula está invalido ou inexistente. Verifique a formula digitada para este periodo."###"Fechar"###"Formula invalida"
			lContinua := .F.	
		EndIf

        If lContinua
			//atualizar as colunas afetadas pela mudanca da planilha
			//array aFormExcel contem as celulas alteradas
			// este array e atualizado ao sincronizar a base AK2 com o Excel
			// funcao PcoExcFin()
			// 1 - Celula
			// 2 - Formula
			// 3 - Inicio do Periodo (data - q gravou em AK2_PERIOD)
			// 4 - Classe 
			// 5 - Valor ja alterado ( q gravou em AK2_VALOR
			
			//carrega as alteracoes
			//o array a aCelAlt tera os seguintes elementos
			//1 - Linha do Acols
			//2 - cabecalho do periodo 
			//3 - classe orcamentaria
			//4 - valor atualizado no excel
			aCelAlt := {}
			For nX := 1 TO Len(aFormExcel)
                nPosForm := ASCAN(aFormula, {|aVal| Upper(Alltrim(aVal[3])) == Upper(Alltrim(aFormExcel[nX][2]))})
                If nPosForm > 0
			       aAdd(aCelAlt, {aFormula[nPosForm][1], aFormula[nPosForm][2], aFormExcel[nX][4], aFormExcel[nX][5]})
			    EndIf
			Next
			
			//atualiza a grade (acols)
			For nX := 1 TO Len(aCelAlt)
				nPosHead := aScan(oGD[1]:aHeader,{|x| AllTrim(x[1]) == aCelAlt[nX][2]})
				If nPosHead > 0
					oGd[1]:Acols[aCelAlt[nX][1]][nPosHead] := PcoPlanCel(aCelAlt[nX][4],aCelAlt[nX][3])
				EndIf	
			Next
			
			//atualizar celula atual em edicao
			If nMvPar != 4 .Or. nPosClasse > 0
				cClasse	:= oGD[1]:aCols[n][nPosClasse]
			Else
				cClasse := M->AK2_CLASSE
			EndIf

            If !Empty(cClasse)
				cVlrFinal := PcoPlanCel(nValueExcel,cClasse)
				oGD[1]:aCols[n][oGD[1]:oBrowse:nColPos]	:= cVlrFinal
				oGD[1]:oBrowse:nAt := nRow
	
				SetFocus(oGD[1]:oBrowse:hWnd)
				oGD[1]:oBrowse:Refresh()
			EndIf	
		EndIf	
		lContinua	:= .F.
	Else
		lContinua	:= .T.		
	EndIf
EndIf

If lContinua
	If nMvPar != 4 .Or. nPosClasse > 0
		cClasse	:= oGD[1]:aCols[n][nPosClasse]
	Else
		cClasse := M->AK2_CLASSE
	EndIf
		
	If Empty(cClasse)
	   Return(cVlrFinal)
	EndIf   
	      
	nValor	:= PcoPlanVal(oGD[1]:aCols[n][oGD[1]:oBrowse:nColPos], cClasse)
	
	bChange := { ||  nValor := &cMacro }
	oRect := tRect():New(0,0,0,0)            // obtem as coordenadas da celula (lugar onde
	oGD[1]:oBrowse:GetCellRect(oGD[1]:oBrowse:nColPos,,oRect)   // a janela de edicao deve ficar)
	aDim  := {oRect:nTop,oRect:nLeft,oRect:nBottom,oRect:nRight}
	
	DEFINE MSDIALOG oDlg OF oOwner  FROM 0, 0 TO 0, 0 STYLE nOR( WS_VISIBLE, WS_POPUP ) PIXEL
	
	PcoPlanCel(0,cClasse,,@cPict)
	cMacro := "M->CELL"
	&cMacro:= nValor
	
	@ 0,0 MSGET oGet1 VAR &(cMacro) SIZE 0,0 OF oDlg FONT oOwner:oFont PICTURE cPict PIXEL HASBUTTON VALID &cValid
	oGet1:Move(-2,-2, (aDim[ 4 ] - aDim[ 2 ]) + 4, aDim[ 3 ] - aDim[ 1 ] + 4 )
	
	@ 0,0 BUTTON oBtn PROMPT "" SIZE 0,0 OF oDlg
	oBtn:bGotFocus := {|| oDlg:nLastKey := VK_RETURN, oDlg:End(0)}
	
	oGet1:cReadVar  := cMacro
	
	ACTIVATE MSDIALOG oDlg ON INIT oDlg:Move(aDim[1],aDim[2],aDim[4]-aDim[2], aDim[3]-aDim[1])
	
	cVlrFinal := PcoPlanCel(nValor,cClasse)
	
	//Não se deve incluir valores negativos na planilha orçamentária
	nVlrFinal := Val(cVlrFinal)
	
	If !Positivo(nVlrFinal)
		nVlrFinal := Abs(nVlrFinal)
		cVlrFinal := PcoPlanCel(nVlrFinal,cClasse)
		cVlrFinal := Str(nVlrFinal)
	EndIf
	
	oGD[1]:aCols[n][oGD[1]:oBrowse:nColPos]	:= cVlrFinal
	oGD[1]:oBrowse:nAt := nRow
	
	SetFocus(oGD[1]:oBrowse:hWnd)
	oGD[1]:oBrowse:Refresh()
EndIf
	
Return(cVlrFinal)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoPlanIt³ Autor ³ Edson Maricate         ³ Data ³ 10-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de montagem dos itens da planilha orcamentaria         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoPlanIt(cArquivo,cVersao,oGD,aRecNoVisible,lProcessa)
Local ny            := 0
Local nZ            := 0
Local aAuxArea		:= {}
Local aArea			:= GetArea()
Local nHeadItem		:= aScan(oGD:aHeader,{|x| AllTrim(x[2])=="AK2_ID"})
Local nPos			:= 0
Local aAreaAK3 		:= AK3->(GetArea())
Local lContinua		:=	.T.                                        
Local cQuery		:=	''
Local lQuery		:=	.F.   
Local aCCNO			:=	{}
Local aITNO			:=	{}
Local aCLNO	  		:=	{}          
Local cIdAnt		:=	""                                    
Local nPosClasse	:=	aScan( oGD:aHeader, {|x|AllTrim(x[2])=="AK2_CLASSE"})	// Posicao da Classe Orcamentaria no aCols
Local cAliasAK2	:=	"AK2"
Local aPeriodos	:=	PcoRetPer()
Local lEntidades	:=	.T.
Local nConta		:=	0
Local lQueryAK2		:=	.F.
Local aContas, cContaIn, nX
Local cCenCus, nPosCC := aScan(oGD:aHeader,{|x| AllTrim(x[2])=="AK2_CC"})

DEFAULT lProcessa	:=	.F.

dbSelectArea("AK3")
dbGoto((cArquivo)->RECNO)
If AK3->( FieldPos("AK3_LOGLCK")) > 0 
	cLastAK3Read	:=	AK3->AK3_LOGLCK  
Endif
	
oGD:aCols	:= {}
aFormula := {}
If  ! PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,2,"ITENS",cVersao)
	lContinua	:=	.F.	
Endif                 
If  lRevisao .And. ! PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,2,"REVISA",cVersao)
	lContinua	:=	.F.	
EndIf
If AK3->AK3_TIPO <> "2" 
	lContinua	:=	.F.
Endif
If lContinua
	#IFDEF TOP
	If TcSrvType()<> "AS/400" .and. TCGetDB()!="SYBASE"
		
		lQuery	:=	.T.                                                      
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificar se existem restricoes por CC, se nao existir, nao consulta as restricoes CC a CC³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//procurar todas as contas superiores
   		aContas := {}
	   	cContaIn := ""
   		Pco_Sup_Cta( (cArquivo)->XK3_CO, aContas, cVersao)
   		For nX := 1 TO Len(aContas)
	   		cContaIn +=  "'"+aContas[nX]+If(nX!=Len(aContas), "',", "'")
	   	Next
	   			
        If Empty(cContaIn)  //isto somente vai ocorrer quando usuario excluir a
        					//conta orcamentaria em outra sessao
        	RestArea(aAreaAK3)
        	Aviso(STR0302, STR0616, {"Ok"})  //STR0302##"Conta Orcamentaria nao encontrada. Verifique!!"
        	lContinua := .F.
        EndIf					

		If lContinua	    
	   		cQuery	:=	" SELECT COUNT(*) CONTA FROM "+RetSqlName('AKG')+" AKG "
	   		cQuery	+=	" WHERE AKG_FILIAL='"+xFilial('AKG')+"' AND AKG_ORCAME='"+AK1->AK1_CODIGO+"' "  
	   		cQuery	+=	" AND AKG_CO IN("+cContaIn+") "
	   		cQuery	+=	"AND AKG_CCUSTO = '1' " //tem restricao por centro de custo
	   		cQuery	+=	" AND D_E_L_E_T_= ' ' "
	   		cQuery	:=	ChangeQuery(cQuery)
  			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
			nConta	:=	QRYTRB->CONTA
			DbCloseArea()   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Agrupa os CCs e verifica as restricoes so uma vez por cada CC³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  nConta > 0
		   		cQuery	:=	" SELECT AK2_CC FROM "+RetSqlName('AK2')+" AK2 "
		   		cQuery	+=	" WHERE AK2_FILIAL='"+xFilial('AK2')+"' AND AK2_ORCAME='"+AK1->AK1_CODIGO+"' "  
	   			cQuery	+=	" AND AK2_VERSAO='"+ cVersao +"' AND AK2_CO='"+ (cArquivo)->XK3_CO +"' AND AK2_CC <> '' "
		   		cQuery	+=	" AND D_E_L_E_T_= ' ' GROUP BY AK2_CC "
		   		cQuery	:=	ChangeQuery(cQuery)
	  			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
	    	     While !Eof() 
					If ! PcoCC_User(AK1->AK1_CODIGO,(cArquivo)->XK3_CO,AK3->AK3_PAI,2,"CCUSTO",cVersao,QRYTRB->AK2_CC) 
						AAdd(aCCNO,QRYTRB->AK2_CC)
					Endif
					DbSkip()			
	         	Enddo
	         	DbCloseArea()   
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificar se existem restricoes por Item contabil , se nao existir, nao consulta as       ³
			//³ restricoes Item a Item                                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		cQuery	:=	" SELECT COUNT(*) CONTA FROM "+RetSqlName('AKG')+" AKG "
   			cQuery	+=	" WHERE AKG_FILIAL='"+xFilial('AKG')+"' AND AKG_ORCAME='"+AK1->AK1_CODIGO+"' "  
	   		cQuery	+=	" AND AKG_CO IN("+cContaIn+") "
   			cQuery	+=	" AND AKG_ITMCTB = '1' "
	   		cQuery	+=	" AND D_E_L_E_T_= ' ' "
   			cQuery	:=	ChangeQuery(cQuery)
  			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
			nConta	:=	QRYTRB->CONTA
        	DbCloseArea()   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Agrupa os Itens e verifica as restricoes so uma vez por cada Item³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  nConta > 0
		   		cQuery	:=	" SELECT AK2_ITCTB FROM "+RetSqlName('AK2')+" AK2 "
		   		cQuery	+=	" WHERE AK2_FILIAL='"+xFilial('AK2')+"' AND AK2_ORCAME='"+AK1->AK1_CODIGO+"' "  
	   			cQuery	+=	" AND AK2_VERSAO='"+ cVersao +"' AND AK2_CO='"+ (cArquivo)->XK3_CO +"' AND AK2_ITCTB<>''"
	   			cQuery	+=	" AND D_E_L_E_T_= ' ' GROUP BY AK2_ITCTB "
		   		cQuery	:=	ChangeQuery(cQuery)
	  			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
    	        While !Eof() 
					If !PcoIC_User(AK1->AK1_CODIGO,(cArquivo)->XK3_CO,AK3->AK3_PAI,2,"ITMCTB",cVersao,QRYTRB->AK2_ITCTB) 
						AAdd(aITNO,QRYTRB->AK2_ITCTB)
					Endif
					DbSkip()			
   	      		Enddo
     			DbCloseArea()
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificar se existem restricoes por Classe de valor, se nao existir, nao consulta as      ³
			//³ restricoes Classe a Classe                                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		cQuery	:=	" SELECT COUNT(*) CONTA FROM "+RetSqlName('AKG')+" AKG "
   			cQuery	+=	" WHERE AKG_FILIAL='"+xFilial('AKG')+"' AND AKG_ORCAME='"+AK1->AK1_CODIGO+"' "  
	   		cQuery	+=	" AND AKG_CO IN("+cContaIn+") "
   			cQuery	+=	" AND AKG_CLAVLR = '1' "
	   		cQuery	+=	" AND D_E_L_E_T_= ' ' "
   			cQuery	:=	ChangeQuery(cQuery)
  			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
			nConta	:=	QRYTRB->CONTA
			DbCloseArea()   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Agrupa as Classes e verifica as restricoes so uma vez por cada Classe³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  nConta > 0
		   		cQuery	:=	" SELECT AK2_CLVLR FROM "+RetSqlName('AK2')+" AK2 "
		   		cQuery	+=	" WHERE AK2_FILIAL='"+xFilial('AK2')+"' AND AK2_ORCAME='"+AK1->AK1_CODIGO+"' "  
	   			cQuery	+=	" AND AK2_VERSAO='"+ cVersao +"' AND AK2_CO='"+ (cArquivo)->XK3_CO +"' AND AK2_CLVLR <> '' "
	   			cQuery	+=	" AND D_E_L_E_T_= ' ' GROUP BY AK2_CLVLR "
		   		cQuery	:=	ChangeQuery(cQuery)
	  			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
		        While !Eof() 
				  	If ! PcoCV_User(AK1->AK1_CODIGO,(cArquivo)->XK3_CO,AK3->AK3_PAI,2,"CLAVLR",cVersao,QRYTRB->AK2_CLVLR)
						AAdd(aCLNO,QRYTRB->AK2_CLVLR)
					Endif
					DbSkip()			
	        	 Enddo
		         DbCloseArea()
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verificar se existem restricoes por Entidades, se nao existir, seta a variavel lEntidades ³
			//³ com FALSO para que nao seja verificado o acesso entidade por entidade                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   		cQuery	:=	" SELECT COUNT(*) CONTA FROM "+RetSqlName('AKG')+" AKG "
   			cQuery	+=	" WHERE AKG_FILIAL='"+xFilial('AKG')+"' AND AKG_ORCAME='"+AK1->AK1_CODIGO+"' "  
	 		cQuery	+=	" AND AKG_CO IN("+cContaIn+") "
	   		cQuery	+=	" AND AKG_ENTIDA = '1' "
   			cQuery	+=	" AND D_E_L_E_T_= ' ' "
   			cQuery	:=	ChangeQuery(cQuery)
  			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
			lEntidades	:=	( QRYTRB->CONTA > 0)
	         DbCloseArea()   
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta a query do AK2, agrupando todos os itens, e trazendo encolumnados os valores dos    ³
			//³periodos, a estrutura do resultado eh a seguinte :                                        ³
			//³ID    CLASSE VALOR  ITEM  CC  (ETC)  (ETC)  PER001 PER002 PER003 .... PERNNN              ³
			//³0001  xxxxxxxxxx    xxxx  xx  xxxx   xxxx   valor1 valor2 valor3 .... valorN              ³
			//³0002  xxxxxxxxxx    xxxx  xx  xxxx   xxxx   valor1 valor2 valor3 .... valorN              ³
			//³A estrutura anterior era :                                                                ³
			//³ID    CLASSE VALOR  ITEM  CC  (ETC)  (ETC)  PERIODO       VALOR                           ³
			//³0001  xxxxxxxxxx    xxxx  xx  xxxx   xxxx   01/01/2006    valor1                          ³
			//³0001  xxxxxxxxxx    xxxx  xx  xxxx   xxxx   01/02/2006    valor2                          ³
			//³................................................................                          ³
			//³0001  xxxxxxxxxx    xxxx  xx  xxxx   xxxx   01/12/2006    valor12                         ³
			//³0002  xxxxxxxxxx    xxxx  xx  xxxx   xxxx   01/01/2006    valor1                          ³
			//³0002  xxxxxxxxxx    xxxx  xx  xxxx   xxxx   01/02/2006    valor2                          ³
			//³................................................................                          ³
			//³0002  xxxxxxxxxx    xxxx  xx  xxxx   xxxx   01/12/2006    valor12                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Alltrim(Upper(TcGetDB())) == "INFORMIX"
				cQuery	:=	""
			Else	   							
				cQuery	:=	MontaQryAK2(cVersao,(cArquivo)->XK3_CO )
			EndIf	
			If !Empty(cQuery)
	  	        lQueryAK2	:=	.T.
	  			cAliasAK2	:=	"QRYAK2"                                                  
  				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYAK2", .F., .F. )
   	
  				cAliasAK2	:=	"QRYAK2"        
  				aStrAK2	:=	AK2->(DbStruct())
				For ny := 1 to Len(aStrAK2)
					If aStrAK2[nY,2] <> "C"
						TcSetField("QRYAK2",aStrAK2[nY,1],aStrAK2[nY,2] ,aStrAK2[nY,3] ,aStrAK2[nY,4] )
					Endif      
				Next                    
			Else
				cAliasAK2	:=	"AK2"	
			Endif
		Endif	
	  EndIf
	#ENDIF     
               	
	If lContinua               	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Definir a regua    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lProcessa
		dbSelectArea("AK2")
		dbSetOrder(5)
		dbSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO+'zzzz',.T. )
		DbSkip(-1) 
		If AK2->AK2_FILIAL + AK2->AK2_ORCAME + AK2->AK2_VERSAO + AK2->AK2_CO  == ;
				xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO
	    	ProcRegua(Val(AK2->AK2_ID))
		Endif	
	Endif
	dbSelectArea(cAliasAK2)
	If !lQueryAK2	
		dbSetOrder(5)
		MsSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO ) 
	Endif			
	While !Eof() .And. (lQueryAK2 .Or. (cAliasAK2)->AK2_FILIAL + (cAliasAK2)->AK2_ORCAME + (cAliasAK2)->AK2_VERSAO + (cAliasAK2)->AK2_CO  == ;
							xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO )
			
		If lProcessa .And. (cAliasAK2)->AK2_ID <> cIDAnt
			IncProc()
	    	cIDAnt	:=	(cAliasAK2)->AK2_ID
		Endif
		
		If lEntidades	.And. !Pco_ChkEntd(AK1->AK1_CODIGO,cVersao,(cArquivo)->XK3_CO,AK3->AK3_PAI,2,(cArquivo)->RECNO,If(!lQueryAK2,"AK2",cAliasAK2))
			If !lQueryAK2
				aAdd(aRecNoVisible, AK2->(RECNO()))
			Else
				AK2->(DbSetOrder(5))
				AK2->(MsSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO + (cAliasAK2)->AK2_ID) )
				While !AK2->(Eof()) .And. (cAliasAK2)->AK2_FILIAL + (cAliasAK2)->AK2_ORCAME + (cAliasAK2)->AK2_VERSAO + (cAliasAK2)->AK2_CO +(cAliasAK2)->AK2_ID == ;
						AK2->AK2_FILIAL + AK2->AK2_ORCAME + AK2->AK2_VERSAO + AK2->AK2_CO +AK2->AK2_ID 
					aAdd(aRecNoVisible, AK2->(RECNO()))
					AK2->(DbSkip())
					Loop
				Enddo		
			Endif
			If lQueryAK2	
				(cAliasAK2)->(dbSkip())
				Loop
			EndIf	
		Endif	                                
		If lQuery 
			If (Ascan(aCCNO,	(cAliasAK2)->AK2_CC) > 0 .Or. Ascan(aITNO,	(cAliasAK2)->AK2_ITCTB) > 0 .Or. Ascan(aCLNO,	(cAliasAK2)->AK2_CLVLR) > 0 )
				If !lQueryAK2
					aAdd(aRecNoVisible, AK2->(RECNO()))
				Else
					AK2->(DbSetOrder(5))
					AK2->(MsSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO + (cAliasAK2)->AK2_ID) )
					While !AK2->(Eof()) .And. (cAliasAK2)->AK2_FILIAL + (cAliasAK2)->AK2_ORCAME + (cAliasAK2)->AK2_VERSAO + (cAliasAK2)->AK2_CO +(cAliasAK2)->AK2_ID == ;
							AK2->AK2_FILIAL + AK2->AK2_ORCAME + AK2->AK2_VERSAO + AK2->AK2_CO +AK2->AK2_ID 
						aAdd(aRecNoVisible, AK2->(RECNO()))
						AK2->(DbSkip())
						Loop
					Enddo		
				Endif
				(cAliasAK2)->(dbSkip())
				Loop
			Endif	                                
		Else
			If ! PcoCC_User(AK1->AK1_CODIGO,(cArquivo)->XK3_CO,AK3->AK3_PAI,2,"CCUSTO",cVersao,	(cAliasAK2)->AK2_CC) .OR. ;
				! PcoIC_User(AK1->AK1_CODIGO,(cArquivo)->XK3_CO,AK3->AK3_PAI,2,"ITMCTB",cVersao,	(cAliasAK2)->AK2_ITCTB) .OR. ;
			  	! PcoCV_User(AK1->AK1_CODIGO,(cArquivo)->XK3_CO,AK3->AK3_PAI,2,"CLAVLR",cVersao,	(cAliasAK2)->AK2_CLVLR) 
			   aAdd(aRecNoVisible, AK2->(Recno()))
			   AK2->(dbSkip())
			   Loop
			EndIf   
		Endif
		nPosIt	:= aScan(oGD:aCols,{|x| x[nHeadItem] == (cAliasAK2)->AK2_ID})
		//Isto so acontecera em ambiente sem Query, por isso nao é neessaria a validacao
		If nPosIt > 0
			nPosHead := aScan(oGD:aHeader,{|x| CTOD(Substr(x[1],1,10))==(cAliasAK2)->AK2_PERIOD})
			If nPosHead > 0
				oGD:aCols[nPosIt,nPosHead] := PcoPlanCel((cAliasAK2)->AK2_VALOR,(cAliasAK2)->AK2_CLASSE)
				If (nPos := Ascan(aFormula, {|aVal|aVal[1]==nPosIt .And. ;
									aVal[2]==Alltrim(oGD:aHeader[nPosHead,1])})) == 0
			   		aAdd(aFormula, {nPosIt, Alltrim(oGd:aHeader[nPosHead,1]), (cAliasAK2)->AK2_FORMUL})
			    EndIf
			EndIf
		Else                 
			aADD(oGD:aCols,Array(Len(oGD:aHeader)+1))
			oGD:aCols[Len(oGD:aCols),Len(oGD:aHeader)+1] := .F.
			For ny := 1 to Len(oGD:aHeader)
				Do Case
					Case AllTrim(oGD:aHeader[ny,2])=="AK2_VAL"
						If lQueryAK2
							nPosHead := aScan(oGD:aHeader,{|x| CTOD(Substr(x[1],1,10))==(cAliasAK2)->AK2_PERIOD})
							For nZ	:=	1	To Len(aPeriodos)
								nPosHead := aScan(oGD:aHeader,{|x| x[1]==aPeriodos[nZ]})
								If nPosHead > 0
									oGD:aCols[Len(oGD:aCols),nPosHead] := PcoPlanCel(&("P"+StrZero(nZ,2)),	(cAliasAK2)->AK2_CLASSE)
								EndIf
							Next              
						Else
							nPosHead := aScan(oGD:aHeader,{|x| CTOD(Substr(x[1],1,10))==	(cAliasAK2)->AK2_PERIOD})
							If nPosHead > 0
								oGD:aCols[Len(oGD:aCols),nPosHead] := PcoPlanCel(	(cAliasAK2)->AK2_VALOR,	(cAliasAK2)->AK2_CLASSE)
								If (nPos := Ascan(aFormula, {|aVal|aVal[1]==Len(oGD:aCols) .And. ;
																	aVal[2]==Alltrim(oGD:aHeader[nPosHead,1])})) == 0
									aAdd(aFormula, {Len(oGD:aCols), Alltrim(oGd:aHeader[nPosHead,1]), 	(cAliasAK2)->AK2_FORMUL})
							    EndIf
							EndIf
						Endif
						//inicializa todos os periodos orcamentarios com CriaVar()
						//caso esteja preenchida, passa classe como parametro para montar o formato dos valores
						If oGD:aCols[Len(oGD:aCols),nY] == Nil
							If Empty( oGD:aCols[Len(oGD:aCols),nPosClasse] )
								oGD:aCols[Len(oGD:aCols),nY] := PcoPlanCel(CriaVar(oGD:aHeader[ny,2]))
							Else
								oGD:aCols[Len(oGD:aCols),nY] := PcoPlanCel(CriaVar(oGD:aHeader[ny,2]),oGD:aCols[Len(oGD:aCols),nPosClasse])
							EndIf
						Endif
					Case AllTrim(oGD:aHeader[ny,2])=="AK2_IDENT" 
						If !Empty(	(cAliasAK2)->AK2_CHAVE )
							aAuxArea := GetArea()                
							PcoPosAK6((cAliasAK2)->AK2_CLASSE)
							If !Empty(AK6->AK6_VISUAL)
								dbSelectArea(Substr(	(cAliasAK2)->AK2_CHAVE,1,3))
								dbSetOrder(If(!Empty(Substr(	(cAliasAK2)->AK2_CHAVE,4,2)), Val(Substr(	(cAliasAK2)->AK2_CHAVE,4,2)), 1))
								dbSeek(Substr(	(cAliasAK2)->AK2_CHAVE,6,Len(	(cAliasAK2)->AK2_CHAVE)))
								oGD:aCols[Len(oGD:aCols),ny] := &(AK6->AK6_VISUAL)
							EndIf
							RestArea(aAuxArea)
						EndIf
					Case AllTrim(oGD:aHeader[ny,2])=="AK2_DESCLA" 
						aAuxArea := GetArea()
						If PcoPosAK6((cAliasAK2)->AK2_CLASSE )
							oGD:aCols[Len(oGD:aCols),ny] := AK6->AK6_DESCRI
						EndIf	
						RestArea(aAuxArea)
						Case AllTrim(oGD:aHeader[ny,2])=="AK2_DESCCC" 
							aAuxArea := GetArea()
							cCenCus := oGD:aCols[Len(oGD:aCols),nPosCC]							
							Posicione("CTT", 1, xFilial("CTT")+cCenCus, "CTT_DESC01")							
							oGD:aCols[Len(oGD:aCols),ny] := CTT->CTT_DESC01
							RestArea(aAuxArea)
					Case AllTrim(oGD:aHeader[ny,2])=="AK2_UM"
						aAuxArea := GetArea()
						PcoPosAK6((cAliasAK2)->AK2_CLASSE)
						If !Empty(AK6->AK6_UM)
							If !Empty(	(cAliasAK2)->AK2_CHAVE)
								dbSelectArea(Substr(	(cAliasAK2)->AK2_CHAVE,1,3))
								dbSetOrder(Val(Substr(	(cAliasAK2)->AK2_CHAVE,4,2)))
								MsSeek(Substr(	(cAliasAK2)->AK2_CHAVE,6,Len(	(cAliasAK2)->AK2_CHAVE)))
							EndIf
							oGD:aCols[Len(oGD:aCols),ny] := &(AK6->AK6_UM)
						EndIf
						RestArea(aAuxArea)						
					OtherWise
						If ( oGD:aHeader[ny,10] != "V") 
							oGD:aCols[Len(oGD:aCols),ny] := FieldGet(FieldPos(oGD:aHeader[ny,2]))
						EndIf   						
				EndCase
			Next
			//Carregar as formulas
			If lQueryAK2
		   		cQuery	:=	" SELECT AK2_FORMUL, AK2_PERIOD FROM "+RetSqlName('AK2')+" AK2 "
		   		cQuery	+=	" WHERE AK2_FILIAL='"+xFilial('AK2')+"' AND AK2_ORCAME='"+(cAliasAK2)->AK2_ORCAME+"' "  
		   		cQuery	+=	" AND AK2_VERSAO='"+ (cAliasAK2)->AK2_VERSAO +"' AND AK2_CO='"+ (cAliasAK2)->AK2_CO +"' AND AK2_ID = '"+(cAliasAK2)->AK2_ID+"' "
		   		cQuery	+=	" AND AK2_FORMUL <> '"+Space(Len(AK2->AK2_FORMUL))+"'  "
		   		cQuery	+=	" AND D_E_L_E_T_= ' ' "
   				cQuery	:=	ChangeQuery(cQuery)
  				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
				While !EOF()
					nPosHead := aScan(oGD:aHeader,{|x| Dtos(CTOD(Substr(x[1],1,10)))==QRYTRB->AK2_PERIOD})
					If nPosHead	>	0
						If (nPos := Ascan(aFormula, {|aVal| aVal[1] == Len(oGD:aCols) .And. ;
																aVal[2]==Alltrim(oGD:aHeader[nPosHead,1])})) == 0
							aAdd(aFormula, {Len(oGD:aCols), Alltrim(oGd:aHeader[nPosHead,1]), 	QRYTRB->AK2_FORMUL})
						Endif
					EndIf
					DbSkip()
				Enddo      
				DbCloseArea()
			Endif
		EndIf
		DbSelectArea(cAliasAK2)
		dbSkip()
	End
  Endif	
Endif

If Empty(oGD:aCols)
	aadd(oGD:aCols,Array(Len(oGD:aHeader)+1))
	For ny := 1 to Len(oGD:aHeader)
		If AllTrim(oGD:aHeader[ny,2])=="AK2_ID"
			oGD:aCols[1,ny] := Padr("*", Len(AK2->AK2_ID))//StrZero(1,LEN(AK2->AK2_ID))
		ElseIf AllTrim(oGD:aHeader[ny,2])=="AK2_VAL"
			//inicializa todos os periodos orcamentarios com CriaVar()
			oGD:aCols[1,nY] := PcoPlanCel(CriaVar(oGD:aHeader[ny,2]))
		Else
			oGD:aCols[1,ny] := CriaVar(oGD:aHeader[ny,2])
		EndIf
	Next ny
	oGD:aCols[1,Len(oGD:aHeader)+1] := .F.
EndIf
If lQueryAK2	
	dbSelectArea(cAliasAK2)
	DbCloseArea()
Endif	

//***********************************************
// Ordenacao dos itens da planilha orçamentaria *
//  FNC:00000018910/2009                        *
//***********************************************
If TYPE("nOrdAK2")!="U" .And. VALTYPE(nOrdAK2)=="N"
	Pco100Ord( nOrdAK2, @oGD)
EndIf
aColsAux := aClone(oGD:aCols)
oGD:oBrowse:Refresh()
RestArea(aAreaAK3)	
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoPlanTot³ Autor ³ Edson Maricate        ³ Data ³ 02-09-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de montagem dos totais por clase do CO                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoPlanTot(cArquivo,cVersao,oGD)

Local ny
Local aAuxArea	:= {}
Local aArea		:= GetArea()
Local nHeadItem	:= aScan(oGD:aHeader,{|x| AllTrim(x[2])=="AK2_CLASSE"})

oGD:aCols	:= {}

dbSelectArea("AK2")
dbSetOrder(1)
If dbSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO ) 
	While !Eof() .And. AK2->AK2_FILIAL + AK2->AK2_ORCAME + AK2->AK2_VERSAO + AK2->AK2_CO  == ;
						xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO
		nPosIt	:= aScan(oGD:aCols,{|x| x[nHeadItem] == AK2->AK2_CLASSE})
		If nPosIt > 0
			nPosHead := aScan(oGD:aHeader,{|x| CTOD(Substr(x[1],1,10))==AK2->AK2_PERIOD})
			If nPosHead > 0
				If oGD:aCols[nPosIt][nPosHead]<> Nil
					oGD:aCols[nPosIt][nPosHead] := PcoPlanCel(AK2->AK2_VALOR+Val(oGD:aCols[nPosIt][nPosHead]),AK2->AK2_CLASSE)
				Else
					oGD:aCols[nPosIt][nPosHead] := PcoPlanCel(AK2->AK2_VALOR,AK2->AK2_CLASSE)
				EndIf
			EndIf
		Else
			aADD(oGD:aCols,Array(Len(oGD:aHeader)+1))
			oGD:aCols[Len(oGD:aCols)][Len(oGD:aHeader)+1] := .F.		
			For ny := 1 to Len(oGD:aHeader)
				Do Case
					Case AllTrim(oGD:aHeader[ny][2])=="AK2_VAL"
						nPosHead := aScan(oGD:aHeader,{|x| CTOD(Substr(x[1],1,10))==AK2->AK2_PERIOD})
						If nPosHead > 0
							oGD:aCols[Len(oGD:aCols)][nPosHead] := PcoPlanCel(AK2->AK2_VALOR,AK2->AK2_CLASSE)
						EndIf
					OtherWise
						If ( oGD:aHeader[ny][10] != "V") 
							oGD:aCols[Len(oGD:aCols)][ny] := FieldGet(FieldPos(oGD:aHeader[ny][2]))
						EndIf   						
				EndCase
			Next
		EndIf
		dbSkip()
	End
Else
	aadd(oGD:aCols,Array(Len(oGD:aHeader)+1))
	For ny := 1 to Len(oGD:aHeader)
		If AllTrim(oGD:aHeader[ny][2])=="AK2_ID"
			oGD:aCols[1][ny] := Padr("*", Len(AK2->AK2_ID))//StrZero(1,LEN(AK2->AK2_ID))
		ElseIf AllTrim(oGD:aHeader[ny][2])=="AK2_VAL"
			//inicializa todos os periodos orcamentarios com CriaVar()
			oGD:aCols[1][nY] := PcoPlanCel(CriaVar(oGD:aHeader[ny][2]))
		Else
			oGD:aCols[1][ny] := CriaVar(oGD:aHeader[ny][2])
		EndIf
	Next ny
	oGD:aCols[1][Len(oGD:aHeader)+1] := .F.
EndIf
oGD:oBrowse:Refresh()
	
RestArea(aArea)
Return


/*/
_F_U_N_C_ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³PcoAvalAK1³ AUTOR ³ Edson Maricate        ³ DATA ³ 05-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Funcao de gravacao das tabelas auxiliares da planilha orcame-³±±
±±³          ³ taria.                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ SIGAPCO                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³_DOCUMEN_ ³ PCOAVALAK1                                                   ³±±
±±³_DESCRI_  ³ Funcao de gravacao das tabelas auxiliares da planilha orcamen³±±
±±³_DESCRI_  ³ taria.                                                       ³±±
±±³_FUNC_    ³ Esta funcao devera ser utilizada apos a gravacao da tabela   ³±±
±±³          ³ AK1 com a opcao selecionada de acordo com o evento :         ³±±
±±³          ³ [1] :  Inclusao de uma planilha                              ³±±
±±³          ³ [2] :  Estorno  de uma planilha                              ³±±
±±³          ³ [3] :  Exclusao de uma planilha                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³_PARAMETR_³ ExpC1 : Alias da tabela de planilhas orcamentarias           ³±±
±±³_PARAMETR_³ ExpN2 : Codigo do evento                                     ³±±
±±³_PARAMETR_³ ExpN2 : Codigo do evento                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAvalAK1(cAlias,nEvento,lCriaAK3)
Local aArea 	:= GetArea()
Local aAreaAK1  := AK1->(GetArea())

DEFAULT lCriaAK3 := .T.

Do Case
	Case nEvento == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava o arquivo de revisoes com o historico inicial.    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RecLock("AKE",.T.)
		AKE->AKE_FILIAL := xFilial("AKE")
		AKE->AKE_ORCAME	:= AK1->AK1_CODIGO
		AKE->AKE_REVISA := AK1->AK1_VERSAO
		AKE->AKE_DATAI	:= MsDate()
		AKE->AKE_HORAI  := Time()
		AKE->AKE_DATAF  := MsDate()
		AKE->AKE_HORAF	:= Time()
		AKE->AKE_USERI  := __cUserId
		AKE->AKE_USERF  := __cUserId
		AKE->AKE_MEMO	:= STR0185 //"Evento : Inclusao da planilha orcamentaria"
		MsUnlock()
		If lCriaAK3
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava o arquivo de Estrutura CO  com o nivel 001        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("AK3",.T.)
			AK3->AK3_FILIAL	:= xFilial("AK3")
			AK3->AK3_ORCAME	:= AK1->AK1_CODIGO
			AK3->AK3_DESCRI	:= AK1->AK1_DESCRI
			AK3->AK3_VERSAO	:= AK1->AK1_VERSAO
			AK3->AK3_CO		:= AK1->AK1_CODIGO
			AK3->AK3_NIVEL	:= "001"
			MsUnlock()
		EndIf
EndCase
RestArea(aAreaAK1)
RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoAK3BOF³ Autor ³ Edson Maricate         ³ Data ³ 10-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao utilizada na consulta F3 do arquivo AK3.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO, SXB                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAK3BOF(lFilial)

DEFAULT lFilial := .T.

Return If(lFilial,xFilial("AK3")+cBofF3AK3,cBofF3AK3)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoAK3EOF³ Autor ³ Edson Maricate         ³ Data ³ 10-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao utilizada na consulta F3 do arquivo AK3.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO, SXB                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAK3EOF(lFilial)

DEFAULT lFilial := .T.

Return If(lFilial,xFilial("AK3")+cEofF3AK3,cEofF3AK3)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoSetF3³ Autor ³ Edson Maricate          ³ Data ³ 09-02-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Configura os parametros de Filtro das consultas F3 para a     ³±±
±±³          ³rotina utilizada.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 : Codigo da Consulta                                    ³±±
±±³          ³ExpN2 : Opcao                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPMS, SXB                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoSetF3(cSXB,nOpcao)
Local lRet		:= .T.

Do Case
	Case cSXB == "AK3" .And. nOpcao == 1
		cEofF3AK3 := M->AK3_ORCAME+M->AK3_VERSAO
		cBofF3AK3 := cEofF3AK3
EndCase

Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoWriteIt³ Autor ³ Edson Maricate        ³ Data ³ 10-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de gravacao dos itens da planilha orcamentaria         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoWriteIt(cArquivo, cVersao, oGD, aRecNoVisible)

Local aArea				:= GetArea()
Local nHeadItem			:= aScan(oGD:aHeader,{|x| AllTrim(x[2])=="AK2_ID"})
Local aRecAK2			:= {}
Local nCntFor3			:= 0
Local nCntFor2			:= 0
Local nCntFor			:= 0    
Local aItensOrcNoVisible:= {}, nX, aItensNew := {}, nPosAK2 := 0
Local cAK2Id   			:= Space(Len(AK2->AK2_ID))
Local cItemAK2 			:= Space(Len(AK2->AK2_ID))
Local nPos 				:= 0
Local nValDig           := 0    //Valor do acols
Local aRecProc			:=	{}
Local nLenCols			:= Len(oGD:aCols)
Local nLenHeader		:= Len(oGD:aHeader)
Local nPosClasse		:= aScan(oGD:aHeader,{|x|AllTrim(x[2])=="AK2_CLASSE"})
Local lChanged			:=	.F.
Local lMudou			:=	.F.
Local lNewRec			:=	.F.
Local cContaIn 			:= ""
Local nLastNoVisID		:= ""
Local nLastAColsID		:= ""
Local nLastID			:= ""
Local aContas 			:= {}
Local aItensCols		:= {}
Local nN_			    := 0
Local aStruct 			:= {}
Local lRetPe            := .F.
Local lPCOGRVITPL 		:= ExistBlock("PCOGRVITPL")
Local lPCODelItm 		:= ExistBlock("PCODelItm")
Local lPCOAK2GRV		:= ExistBlock("PCOAK2GRV")

#IFDEF TOP
	Local lQryAK2 := ( TcGetDb() # "AS/400" .and. TCGetDB()!="SYBASE" )
#ELSE
	Local lQryAK2 := .F.	
#ENDIF                     

//posiciona em AK3
AK3->(DbSetorder(1))
AK3->(DbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cVersao+(cArquivo)->XK3_CO))

//bloqueia a conta orcamentaria 
Do While !LockByName(xFilial("AK3")+AK1->AK1_CODIGO+cVersao+(cArquivo)->XK3_CO,.T.,.T.,.T.)
	AvisoTimer(STR0291,	STR0625 +;	// "Aguardando o término da gravação dos itens da conta "
						RTrim((cArquivo)->XK3_CO) + STR0626,{"Ok"},,;	// " por outro usuário."
						STR0627,,"PCOLOCK",5000)	//"Conta Orçamentária em uso"
EndDo

cContaIn := ""
Pco_Sup_Cta( (cArquivo)->XK3_CO, aContas, cVersao)
For nX := 1 TO Len(aContas)
	cContaIn +=  "'"+aContas[nX]+If(nX!=Len(aContas), "',", "'")
Next	

If Empty(cContaIn)  //isto somente vai ocorrer quando usuario excluir a
        					//conta orcamentaria em outra sessao
   	Aviso(STR0302, STR0617, {"Ok"})  //"Atencao"##"Conta Orcamentaria nao encontrada, portanto as alteracoes nao foram gravadas. Verifique!!"
   	Return  // lContinua := .F.
EndIf					

If Len(aRecNoVisible) > 998 //Tratamento p/ evitar erro abaixo, No Oracle o maximo de elementos para IN é 1000. 
                            //: Error : 1795 - ORA-01795: maximum number of expressions in a list is 1000
	If TCCanOpen("AK2TMP") 	
		TCDelFile("AK2TMP")
	EndIf 

	AAdd(aStruct, {"RECNO_","N",10,0})
	
		DbCreate("AK2TMP",aStruct,"TOPCONN")
		DbUseArea(.T., "TOPCONN", "AK2TMP", "AK2TMP", .T.,.F.)
		DbSelectArea("AK2TMP")


	For nN_ := 1 TO Len(aRecNoVisible)
		Reclock("AK2TMP",.T.)
		RECNO_ := aRecNoVisible[nN_]
		MsUnlock("AK2TMP")		
	Next                 
	
	AK2TMP->(DbGoTop())
	
EndIf

dbSelectArea("AK2")
For nX := 1 TO Len(aRecNoVisible)
    MsGoto(aRecNoVisible[nX])
    If Ascan(aItensOrcNoVisible, AK2->AK2_ID)==0
    	aAdd(aItensOrcNoVisible, AK2->AK2_ID)
    EndIf
Next

If lQryAK2
	cQuery	:=	" SELECT R_E_C_N_O_ RECNO,Max(AK2_ID) AK2_ID FROM "+RetSqlName('AK2')+" AK2 "
	cQuery	+=	" WHERE AK2_FILIAL='"+xFilial('AK2')+"' AND AK2_ORCAME='"+AK1->AK1_CODIGO+"' "  
	cQuery	+=	" AND AK2_VERSAO='"+ cVersao +"' AND AK2_CO='"+ (cArquivo)->XK3_CO +"' "
	If Len(aRecNoVisible) > 998
		cQuery	+=	" AND R_E_C_N_O_ NOT IN (SELECT RECNO_ FROM AK2TMP)"
 	ElseIf Len(aRecNoVisible) > 0
		cQuery	+=	" AND R_E_C_N_O_ NOT IN ("
		For nX := 1 TO Len(aRecNoVisible)
			cQuery	+=	Alltrim(STR(aRecNoVisible[nX]))+","
		Next nX                                            
		cQuery	:=	Substr(cQuery,1,Len(cQuery)-1)+")"
	Endif	
	cQuery	+=	" AND D_E_L_E_T_= ' ' GROUP BY R_E_C_N_O_"
	cQuery	+=	" ORDER BY AK2_ID"
	cQuery	:=	ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
	cAK2Id := QRYTRB->AK2_ID
	While !Eof() 
		aAdd(aRecAK2,QRYTRB->RECNO)
		cAK2Id := QRYTRB->AK2_ID
		DbSkip()			
	Enddo
	DbCloseArea()
    If Len(aRecNoVisible) > 998
    	AK2TMP->(DbClosearea())
		If TCCanOpen("AK2TMP") 	
			TCDelFile("AK2TMP")
		EndIf     	
    EndIf
Else
	dbSelectArea("AK2")
	dbSetOrder(5)
	dbSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO )
	While !Eof() .And. AK2->AK2_FILIAL + AK2->AK2_ORCAME + AK2->AK2_VERSAO + AK2->AK2_CO  == ;
						xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO
		If Ascan(aRecNoVisible, AK2->(RecNo()))==0				
			aAdd(aRecAK2,AK2->(RecNo()))
		EndIf
		cAK2Id := AK2->AK2_ID
		dbSkip()
	End
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava arquivo AK2 (Itens)                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AK2")

//ACHAR AS COLUNAS DE VALOR
aHeadVal	:=	{}
For nX := 1 To Len(oGD:aHeader)
	If AllTrim(oGD:aHeader[nX,2]) == "AK2_VAL" 
		AADD(aHeadVal,{nX,		DTOS(CTOD(Substr(oGD:aHeader[nX][1],1,10)))})
	Endif	
Next	
nLenHeadVal	:=	Len(aHeadVal)
ProcRegua((nLenCols*nLenHeadVal)+Len(aRecAK2))

Begin Transaction
nTimeVer := 0
nSeek2	:=	0
aRecProc	:=	{}

For nCntFor := 1 to nLenCols 

	If !oGD:aCols[nCntFor][Len(oGD:aCols[nCntFor])]
	    
		cItemAK2 := Padr(oGD:aCols[nCntFor][nHeadItem],Len(AK2->AK2_ID))

		//tem que estar posicionado em AK3 (cChvIt)- se o item do orcamento nao for inclusao e 
		//nao estiver lockado logicamente com lockbyname
		//avancar para o proximo item
		cChvIt := AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+oGD:aCols[nCntFor, nHeadItem]
		If cItemAK2 != PadR("*", Len(AK2->AK2_ID)) .And. ;
			Ascan(aLocksAK2,{|x| x ==cChvIt }) == 0
			dbSelectArea("AK2")
			dbSetOrder(5)
			For nCntFor2 := 1 to nLenHeadVal
				If MsSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO +cItemAK2+aHeadVal[nCntFor2,2])
					Aadd(aRecProc, AK2->(Recno()))
				EndIf
			Next	
			Loop
		EndIf 
   		
		// Bloco para renumerar AK2_ID se existir em registros nao visiveis
		If cItemAK2 != PadR("*", Len(AK2->AK2_ID)) .And. ;
			Ascan(aItensOrcNoVisible, cItemAK2) > 0
			If (nPosAK2 := Ascan(aItensNew, {|aVal|aVal[1]==cItemAK2})) == 0
				cAk2Id := StrZero(Val(cAk2Id)+1, Len(AK2->AK2_ID))
			 	aAdd(aItensNew, {cItemAK2, cAk2Id})
			   cItemAK2 := cAk2Id
			Else
			   cItemAK2 := aItensNew[nPosAK2][2]
			EndIf
			oGD:aCols[nCntFor][nHeadItem] := cItemAK2
		Else
			If cItemAK2 == PadR("*", Len(AK2->AK2_ID)) .And. ;
				(nPosAK2 := Ascan(aItensNew, {|aVal|aVal[2]==cItemAK2})) == 0
				If Len(aRecNoVisible) > 0
					aItensCols := {}                
					For nPos := 1 To nLenCols
						AAdd(aItensCols, oGD:aCols[nPos,1])
					Next nPos           
		   
					// Encontra ID maximo entre itens nao visiveis em outro usuario com restricao de 
					// acesso e itens jah carregados no aCols
					nLastNoVisID := Val(aSort( aItensOrcNoVisible,,, {|x,y| x > y } )[1])
					nLastAColsID := Val(aSort( aItensCols,,, {|x,y| x > y } )[1])
					nLastID	:= Max( Max( nLastNoVisID, nLastAColsID ), Val(cAk2Id ) )
					// Incrementa cAk2ID a partir do maximo ID encontrado
					cAk2Id := StrZero(nLastID+1, Len(AK2->AK2_ID)) 
				Else
					cAk2Id := StrZero(Val(cAk2Id)+1, Len(AK2->AK2_ID))
				EndIf	
			   aAdd(aItensNew, {cItemAK2, cAk2Id})
			   cItemAK2 := cAk2Id
		    EndIf
		    oGD:aCols[nCntFor][nHeadItem] := cItemAK2
		EndIf
		
		// Fim do bloco para renumerar 


		AK2->(DbSetOrder(1))
		dbSelectArea("AK2")
		dbSetOrder(5)

		For nCntFor2 := 1 to nLenHeadVal
			IncProc()
			lChanged	:=	.F.
			nPosVal	:=	aHeadVal[nCntFor2,1]  
			
			AK2->(DbSetOrder(1))
			dbSelectArea("AK2")
			dbSetOrder(5)
			If MsSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO +cItemAK2+aHeadVal[nCntFor2,2])
				Aadd(aRecProc, AK2->(Recno()))
				//Verificar se mudou o valor antes de  continuar.
				If PcoPlanVal(oGD:aCols[nCntFor,nPosVal],AK2->AK2_CLASSE) <> AK2->AK2_VALOR
					lChanged := .T.
				Endif	
				//Verificar se mudou algum campo antes de continuar.
				//Se nao mudou nao sera refeito o lancamento
				If !lChanged
					For nCntFor3 := 1 To nLenHeader
						If ( oGD:aHeader[nCntFor3,10] != "V" ) .And. AllTrim(oGD:aHeader[nCntFor3,2]) != "AK2_VAL"
							If AK2->(FieldGet(FieldPos(oGD:aHeader[nCntFor3,2]) )) <> oGD:aCols[nCntFor,nCntFor3]
								lChanged	:=	.T.
								Exit
							Endif	
						ElseIf AllTrim(oGD:aHeader[nCntFor3,2]) == "AK2_VAL"
							If (nPos := Ascan(aFormula, {|aVal|aVal[1]==nCntFor .And. ;
								aVal[2]==Alltrim(oGD:aHeader[nCntFor3][1])})) >  0 .And. Alltrim(AK2->AK2_FORMUL) <> Alltrim(aFormula[nPos][3])
								lChanged	:=	.T.
								Exit
							Endif					  
						EndIf
					Next nCntFor3
				Endif 
				
				If ExistBlock("PCOGRVITPL")
					lRetPe := ExecBlock("PCOGRVITPL",.F.,.F.)
				EndIf
				
	
				If !lChanged .and. !lRetPe  
				 	Loop
				Endif
				
				RecLock("AK2",.F.)
				lNewRec	:=	.F.
			Else     
				//So criar um registro novo se o valor e diferente de zero  ou se tiver formula para a coluna
				If PcoPlanVal(oGD:aCols[nCntFor][nPosVal],oGD:aCols[nCntFor,nPosClasse]) <> 0 .Or.;
					! MsSeek( xFilial("AK2") + AK1->AK1_CODIGO + cVersao + (cArquivo)->XK3_CO +cItemAK2 ) .Or. ;
					 (nPos := Ascan(aFormula, {|aVal|aVal[1]==nCntFor .And. ;
						aVal[2]==Alltrim(oGD:aHeader[nPosVal][1])})) >  0 .And. !Empty(Alltrim(aFormula[nPos][3]))					
					RecLock("AK2",.T.) 
					lNewRec	:=	.T.
				Else
					Loop
				Endif
			EndIf
			
			
			lMudou	:=	.F.
			
			For nCntFor3 := 1 To nLenHeader
				If ( oGD:aHeader[nCntFor3][10] != "V" ) .And. AllTrim(oGD:aHeader[nCntFor3][2]) != "AK2_VAL"
					If !lNewRec .And. !lMudou .And. AK2->(FieldGet(FieldPos(oGD:aHeader[nCntFor3][2])) <> oGD:aCols[nCntFor][nCntFor3])
						lMudou	:=	.T.
					Endif					
					AK2->(FieldPut(FieldPos(oGD:aHeader[nCntFor3][2]),oGD:aCols[nCntFor][nCntFor3]))
				EndIf
			Next nCntFor3
			
			If !lNewRec .And. !lMudou .And. AK2->AK2_VALOR		<> PcoPlanVal(oGD:aCols[nCntFor][nPosVal],AK2->AK2_CLASSE)
				lMudou	:=	.T.
			Endif	
			
			AK2->AK2_FILIAL	:= xFilial("AK2")
			AK2->AK2_ORCAME	:= AK1->AK1_CODIGO
			AK2->AK2_VERSAO	:= cVersao
			AK2->AK2_CO			:= (cArquivo)->XK3_CO
			AK2->AK2_VALOR		:= PcoPlanVal(oGD:aCols[nCntFor][nPosVal],AK2->AK2_CLASSE)
			AK2->AK2_PERIOD	:= CTOD(Substr(oGD:aHeader[nPosVal][1],1,10))
			AK2->AK2_DATAI		:= CTOD(Substr(oGD:aHeader[nPosVal][1],1,10))
			AK2->AK2_DATAF		:= CTOD(Substr(oGD:aHeader[nPosVal][1],14,16))
			If (nPos := Ascan(aFormula, {|aVal|aVal[1]==nCntFor .And. ;
								aVal[2]==Alltrim(oGD:aHeader[nPosVal][1])})) >  0
				AK2->AK2_FORMUL := aFormula[nPos][3]
			EndIf
			MsUnlock()
			
			If ExistBlock("PCOAK2GRV")
		   		ExecBlock("PCOAK2GRV",.F.,.F.)
   			EndIf
   				
			AK3->(DbSetorder(1))
			AK3->(DbSeek(xFilial()+AK2->(AK2_ORCAME+AK2_VERSAO+AK2_CO)))

			PcoUnLockAK2(AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+AK2->AK2_ID )
			
			//Condicoes para fazer lancamento:
				//-Lancar quando algum campo mudou (com execao da formula) e nao um registro novo
			   //-Se e um novo registro, que o valor seja <> de 0
			If (lMudou .And. !lNewRec) .Or. (lNewRec .And. AK2->AK2_VALOR <> 0 )
				If lSimulac
					PcoDetLan("000252","03","PCOA100")
				ElseIf lRevisao
					PcoDetLan("000252","02","PCOA100")
				Else
					PcoDetLan("000252","01","PCOA100")
				EndIf
			Endif
		Next nCntFor2
	EndIf
Next  nCntFor

If Len(aRecProc) < Len(aRecAK2)
	For nCntFor := 1 to Len(aRecAK2)
		IncProc()

		If Ascan(aRecProc,aRecAK2[nCntFor]) == 0 
			// Se eh um item jah gravado e incluso por outro usuario (nao estah na aCols), entao nao deve excluir.
			AK2->( dbGoto(aRecAK2[nCntFor] ) )
			nPos := aScan( oGD:aCols, { |x| x[nHeadItem] == AK2->AK2_ID } )

			If (nPos <> 0)
				If lSimulac
					PcoDetLan("000252","03","PCOA100",.T.)
				ElseIf lRevisao
					PcoDetLan("000252","02","PCOA100",.T.)
				Else
					PcoDetLan("000252","01","PCOA100",.T.)
				EndIf
				
				If ExistBlock("PCODelItm")
					 ExecBlock("PCODelItm",.F.,.F.)
   				EndIf
   			
				RecLock("AK2",.F.,.T.)
				dbDelete()
				MsUnlock() 
   			 
			EndIf
		Endif
				
	Next
EndIf

End Transaction

// Libera conta orcamentaria
UnLockByName(xFilial("AK3")+AK1->AK1_CODIGO+cVersao+(cArquivo)->XK3_CO,.T.,.T.,.T.)

AK3->(MsUnlockAll())  //libera registro travado com softlock para garantir integridade

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoxGD1LinOK³ Autor ³ Edson Maricate      ³ Data ³ 17-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da LinOK da Getdados                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³PCOXFUN                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoxGD1LinOK()
Local lRet			:= .T.
Local nPosOper		:= aScan(oGD[1]:aHeader,{|x|AllTrim(x[2])=="AK2_OPER"})
Local nPosClasse	:= aScan(oGD[1]:aHeader,{|x|AllTrim(x[2])=="AK2_CLASSE"})
Local nPosChave	:= aScan(oGD[1]:aHeader,{|x|AllTrim(x[2])=="AK2_CHAVE"})
Local cClasse
Local cOper

If nMvPar != 4 .Or. nPosClasse > 0
	cClasse := oGD[1]:aCols[n][nPosClasse]
Else
	cClasse := M->AK2_CLASSE
EndIf

If nMvPar != 4 .Or. nPosOper > 0
	cOper := oGD[1]:aCols[n][nPosOper]
Else
	cOper := M->AK2_OPER
EndIf

dbSelectArea("AK6")
dbSetOrder(1)
PcoPosAK6(cClasse)
//dbSeek(xFilial()+cClasse)

If AK6->AK6_OBRIGA=="1" .And. Empty(oGD[1]:aCols[n][nPosChave])
	HELP("  ",1,"PCONOCHAVE")
	lRet	:= .F.
EndIf

If lRet .And. AK6->AK6_OPER=="1" .And. Empty(cOper)
	HELP("  ",1,"PCONOOPER")
	lRet	:= .F.
EndIf

If lRet
	If nMvPar != 4
		If ! Pco_ChkUsu(oGD[1], oGD[1]:nAt,(cArquivx)->RECNO)
			Aviso(STR0302,STR0411,{"Ok"})//"Atencao"###"Usuario sem acesso as entidades com restricao."
			lRet	:= .F.
		EndIf
	Else
		If ! Pco_ChkUsu(oGD[1], oGD[1]:nAt,AK3->(Recno()), aClone(aFixos))
			Aviso(STR0302,STR0411,{"Ok"})//"Atencao"###"Usuario sem acesso as entidades com restricao."
			lRet	:= .F.
		EndIf
	EndIf		
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica os campos obrigatorios do SX3.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	lRet := MaCheckCols(oGD[1]:aHeader,oGD[1]:aCols,oGD[1]:oBrowse:nAT) 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para validacoes adicionais na linha da planilha editada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If ExistBlock("PCOAK2LOK")
		//P_EÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//P_E³ Ponto de entrada utilizado para validacao da linha de digitacao do     ³
		//P_E³ orcamento                                                              ³
		//P_E³ Parametros : Nenhum                                                    ³
		//P_E³ Retorno    : .F. - Deve bloquear a linha de digitacao                  ³
		//P_E³              .T. - Liberar a linha digitada                            ³
		//P_EÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRet := ExecBlock("PCOAK2LOK",.F.,.F.)
	EndIf
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoxGD1TudoK³ Autor ³ Edson Maricate      ³ Data ³ 17-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao TudOk da GetDados                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PCOXFUN                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoxGD1TudoK()

Local nx
Local lRet			:= .T.
Local nPosClasse	:= aScan(oGD[1]:aHeader,{|x|AllTrim(x[2])=="AK2_CLASSE"})
Local nSavN			:= n
Local cClasse

For nx := 1 to Len(oGD[1]:aCols)
	n	:= nx
	If nMvPar != 4 .Or. nPosClasse > 0
		cClasse := oGD[1]:aCols[n][nPosClasse]
	Else
		cClasse := M->AK2_CLASSE
	EndIf                  
Next nx

n	:= nSavN

Return lRet

/*/
_F_U_N_C_ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUNCAO    ³PcoRevisa³ AUTOR ³ Edson Maricate         ³ DATA ³ 17-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRICAO ³ Funcao de geracao da nova versao da Planilha Orcamentaria    ³±±
±±³          ³ utilizada na Revisao da Planilha.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ SIGAPCO                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³_DOCUMEN_ ³ PcoRevisa                                                    ³±±
±±³_DESCRI_  ³ Funcao de geracao da nova versao da Planilha Orcamentaria    ³±±
±±³_DESCRI_  ³ utilizada na Revisao da Planilha.                            ³±±
±±³_FUNC_    ³ Esta funcao podera ser utilizada para criacao das tabelas    ³±±
±±³          ³ referentes a planilha orcamentaria na revisao da mesma.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³_PARAMETR_³ ExpN1 : RecNo do AK1 da Planilha                             ³±±
±±³_PARAMETR_³ ExpN2 : Codigo do evento                                     ³±±
±±³_PARAMETR_³         [1] Revisao                                          ³±±
±±³_PARAMETR_³         [2] Simulacao                                        ³±±
±±³_PARAMETR_³         [3] Exclusao                                         ³±±
±±³_PARAMETR_³ ExpC3 : Codigo da versao origem (Opcional)                   ³±±
±±³_PARAMETR_³ ExpC4 : Codigo da versao destino (Opcional)                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoRevisa(nRecAK1,nEvento,cVerAtu,cNextVer,lIncrNext,lRevisao,lSimulac,lGravaAKE)

Processa({||AuxRevisa(nRecAK1,nEvento,cVerAtu,@cNextVer,lIncrNext,lRevisao,lSimulac,lGravaAKE)})

Return cNextVer
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AuxRevisa³ Autor ³ Edson Maricate         ³ Data ³ 17-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma no revisao na Planilha Orcamentaria                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO, PCOXFUN --> PCOREVISA()                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AuxRevisa(nRecAK1,nEvento,cVerAtu,cNextVer,lIncrNext,lRevisao,lSimulac,lGravaAKE)
Local aArea			:= GetArea()
Local aAreaAK1		:= AK1->(GetArea())
Local aAreaAK2		:= AK2->(GetArea())
Local aAuxCpy		:= {}
Local aAliasCpy		:= {"AK2","AK3"}
Local aCpyRlz	:= {}
Local aAuxArea	
Local aEntidades	:= Bco_Entidades(aClone({"AKE","AK3"}))
Local aRecAK3		:= {}
Local aRecNew		:= {}
Local aDocs			:= {}
Local aChavDoc		:= {}
Local aRecACB		:= {}
Local aRecAC9		:= {}
Local nx			:= 0
Local ny			:= 0
Local nRecNew		:= 0
Local bCampo		:= {|n| FieldName(n) }
Local cVerRlz		:= ""
Local cCodEnt		:= ""
Local cChaveAKE		:= ""
Local cQuery		:= ""
Local cAliasTmp		:= ""
Local cMemoAK3		:= ""
Local cCpo			:= ""
Local lPCOCOP		:= ExistBlock("PCOCOP")
Local lPCOENTREV 	:= ExistBlock("PCOENTREV")
Local aNewEntid 	:={}
Local nThread       := SuperGetMv("MV_PCOTHRD",.T.,10)
Local nMultThread   := SuperGetMv("MV_PCOMTHR",.T.,0)   // Default 0 - sem multithread, 1 - com multthread
Local lProc         := If( (Alltrim(Upper(TcGetDb())) $ "MSSQL7|ORACLE|DB2"),.T., .F.) .and. nMultThread == 1

dbSelectArea("AK1")
MsGoto(nRecAK1)
cVerRlz				:= AK1->AK1_VERSAO
DEFAULT nEvento		:= 1
DEFAULT cVerAtu		:= AK1->AK1_VERSAO
DEFAULT cNextVer	:= Soma1(AK1->AK1_VERSAO)
DEFAULT lIncrNext	:= .T.
DEFAULT lGravaAKE   := .F.
//Caso o nro de threads seja maior q 2 fazer com

If ExistBlock("PCOENTREV")
	aNewEntid := ExecBlock("PCOENTREV",.F.,.F.)
	If ValType(aNewEntid) == "A"  .And. Len(aNewEntid)>0
   		For nx	:= 1 To Len(aNewEntid)
			aAdd(aAliasCpy,aNewEntid[nx])	
		Next nx
	EndIf            
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a versao nao existe e pega a proxima                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AKE")
dbSetOrder(1)

If nEvento == 1 .And. lIncrNext
	While dbSeek(xFilial()+AK1->AK1_CODIGO+cNextVer)
		cNextVer := Soma1(cNextVer)
	End
EndIf

Do Case 
	Case nEvento == 1 .Or. nEvento == 2
		ProcRegua(((Len(aAliasCpy)+Len(aCpyRlz))*2))	
		begin transaction
		//atualizar AK1-Planilha orcamentaria
		If nEvento == 1
			RecLock("AK1",.F.)
			AK1->AK1_VERREV	:= cNextVer
			AK1->AK1_STATUS := "2"
			MsUnlock()
		EndIf
		//cria registro no AKE-Controle de Revisoes
		If nEvento == 1 .And. lGravaAKE
			RecLock("AKE",.T.)
			For nx := 1 TO FCount()
				FieldPut(nx,M->&(EVAL(bCampo,nx)))
			Next nx
			AKE->AKE_FILIAL := xFilial("AKE")
			AKE->AKE_REVISA := AK1->AK1_VERREV
			MsUnlock()
        EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica e deleta os registros da proxima versao                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For ny := 1 to Len(aAliasCpy)
			IncProc()
			aAuxCpy	:= {}
			dbSelectArea(aAliasCpy[ny])
			dbSetOrder(1)
			MsSeek(xFilial()+AK1->AK1_CODIGO+cNextVer)
			While !Eof() .And. FieldGet(FieldPos(aAliasCpy[ny]+"_FILIAL"))+;
								FieldGet(FieldPos(aAliasCpy[ny]+"_ORCAME"))+;
								FieldGet(FieldPos(aAliasCpy[ny]+"_VERSAO"))==;
								xFilial(aAliasCpy[ny])+;
								AK1->AK1_CODIGO+;
								cNextVer
				If aAliasCpy[ny]=="AK2"
					If lSimulac
						PcoDetLan("000252","03","PCOA100",.T.)
					ElseIf lRevisao
						PcoDetLan("000252","02","PCOA100",.T.)
					EndIf
				EndIf
				RecLock(aAliasCpy[ny],.F.,.T.)
				dbDelete()
				MsUnlock()
				dbSkip()
			End
		Next ny	
		For ny := 1 to Len(aCpyRlz)
			IncProc()
			aAuxCpy	:= {}
			dbSelectArea(aCpyRlz[ny])
			dbSetOrder(1)
			MsSeek(xFilial()+AK1->AK1_CODIGO+cNextVer)
			While !Eof() .And. FieldGet(FieldPos(aCpyRlz[ny]+"_FILIAL"))+;
								FieldGet(FieldPos(aCpyRlz[ny]+"_ORCAME"))+;
								FieldGet(FieldPos(aCpyRlz[ny]+"_VERSAO"))==;
								xFilial(aCpyRlz[ny])+;
								AK1->AK1_CODIGO+;
								cNextVer
				RecLock(aAlias[ny],.F.,.T.)
				dbDelete()
				MsUnlock()
				dbSkip()
			End
		Next ny	
		end transaction	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria os registros da nova versao                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lProc
			// Faz a inserção no AK2 e AK3 por procedures se estas foram criadas 
			//(cCodigoAK1, cVerAtu, cNextVer, cArq, aProc, cArqTemp  )
			ConoutR("Vai chamar a Procedure  " + time())
			lProc := PcoProcRev(AK1->AK1_CODIGO, cVerAtu, cNextVer, aAliasCpy, @aRecAK3, @aRecNew, lSimulac, lRevisao, lPCOCOP )    // pto de entrada
			If lProc 
				ConoutR("Terminou a Procedure  " + time())
			Else
				ConoutR("vai fazer pelo padrao "+time())				
			EndIf
		Endif
		///sem procedure
		If !lProc
			PcoIniLan("000252")		
			For nY := 1 to Len(aAliasCpy) //Laco na AK2(Itens do orcamento) e AK3(Estrutura do orcamento)
			         
				IncProc() //Incrementa valor na regua de progressao
			
				cAliasTmp := GetNextAlias() //Obtem o alias para a tabela temporaria
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Executa query para obter todos os registros da tabela AK2 ou AK3³
				//³para geracao da nova revisao                                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cQuery := " SELECT * FROM " + RetSqlName( aAliasCpy[ny] )
				cQuery += " WHERE "
				cQuery += aAliasCpy[ny]+"_FILIAL='" + xFilial( aAliasCpy[ny] ) + "' AND " 
				cQuery += aAliasCpy[ny]+"_ORCAME='" + AK1->AK1_CODIGO          + "' AND "
				cQuery += aAliasCpy[ny]+"_VERSAO='" + cVerAtu                  + "' AND "
				cQuery += " D_E_L_E_T_= ' ' " 
				cQuery += " ORDER BY "
				cQuery += SqlOrder( (aAliasCpy[ny])->( indexkey() ) )
	
				cQuery := ChangeQuery( cQuery )       
	
				dbUseArea( .T., "TOPCONN", Tcgenqry( , , cQuery ), cAliasTmp, .F., .T. )			
	
				While (cAliasTmp)->(!Eof())
	
					nRecNew := 0
	            
					If lPCOCOP
						nRecNew := ExecBlock("PCOCOP",.F.,.F., {aAliasCpy[ny]})
					Else
	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Processo para obter o valor do campo AK3_MEMO³
						//³pois a query não retorna este campo          ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						If aAliasCpy[ny] == "AK3"
							AK3->( DbGoTo( (cAliasTmp)->R_E_C_N_O_ ) )
							cMemoAK3 := AK3->AK3_MEMO
						EndIf
	
						RecLock(aAliasCpy[ny],.T.)
	
						For nX := 1 To FCount()
	
							cCpo := FieldName(nx)
	
							If cCpo == (aAliasCpy[ny]+"_VERSAO") //Tratamento para preencher o campo AK2_VERSAO ou AK3_VERSAO com a nova versao
								FieldPut(FieldPos(aAliasCpy[ny]+"_VERSAO"),cNextVer)	
							ElseIf cCpo == (aAliasCpy[ny]+"_MEMO") //Tratamento para preencher o campo AK3_MEMO
								FieldPut(FieldPos(aAliasCpy[ny]+"_MEMO"),cMemoAK3)	
							Else
								FieldPut(nx,(cAliasTmp)->&(cCpo)) //Copia o restante dos dados da versao atual para a nova versao
							EndIf
	
						Next nX
						(aAliasCpy[ny])->(MsUnlock())
						FkCommit()
						nRecNew := (aAliasCpy[ny])->(Recno()) //Obtem o recno do novo registro
	
					EndIf
	
					If aAliasCpy[ny]=="AK3"
						aAdd(aRecAK3, (cAliasTmp)->(Recno()))	//Armazena o recno da versao atual
						aAdd(aRecNew, nRecNew)					//Armazena o recno da nova versao
					EndIf
					If aAliasCpy[ny]=="AK2"
						AK2->(dbGoto(nRecNew))
						If lSimulac
							PcoDetLan("000252","03","PCOA100")
						ElseIf lRevisao
							PcoDetLan("000252","02","PCOA100")
						EndIf
					EndIf
					
				(cAliasTmp)->(dbSkip())
				EndDo
			
			(cAliasTmp)->(dbCloseArea())
			Next nY	
			PcoFinLan("000252")
		EndIf
		//replicar banco de conhecimento
		DbSelectArea("AK1")
		MsGoto(nRecAk1)
		//posicionar em AKE para buscar os documentos da planilha
		dbSelectArea("AKE")
		dbSetOrder(1)
		cChaveAKE := AK1->AK1_CODIGO+cVerAtu
		dbSeek(xFilial("AKE")+cChaveAKE)
		
		aRecACB := {}
		aRecAC9 := {}
		cEntidade:="AKE"
		aChavDoc := aClone(aEntidades[1][2])
		cCodEnt  := MaBuildKey( cEntidade, aChavDoc ) 
		cCodEnt  := PadR( cCodEnt, Len( AC9->AC9_CODENT ) )
		MsDocArray( cEntidade, cCodEnt, , , aRecAC9 , 1, aRecACB)		
		aAdd(aDocs, {cEntidade, nRecAK1, 0, aClone(aRecACB), aClone(aRecAC9)})
		
		dbSelectArea("AK3")
		For nY := 1 TO Len(aRecAK3)
			dbGoto(aRecAK3[nY])
			aRecACB := {}
			aRecAC9 := {}
			cEntidade:="AK3"
			aChavDoc := aClone(aEntidades[2][2])
			cCodEnt  := MaBuildKey( cEntidade, aChavDoc ) 
			cCodEnt  := PadR( cCodEnt, Len( AC9->AC9_CODENT ) )
			MsDocArray( cEntidade, cCodEnt, , , aRecAC9 , 1, aRecACB)		
			aAdd(aDocs, {cEntidade, aRecAK3[nY], aRecNew[nY], aClone(aRecACB), aClone(aRecAC9)})
		Next //nY
		//copia os documentos para nova revisao
		PcoCopyDocs(aDocs, aEntidades, cVerAtu, cNextVer, lRevisao, lSimulac)
		
	Case nEvento == 3
		ProcRegua(Len(aAliasCpy)+Len(aCpyRlz))
		For ny := 1 to Len(aAliasCpy)
			IncProc()
			aAuxCpy	:= {}
			dbSelectArea(aAliasCpy[ny])
			dbSetOrder(1)
			MsSeek(xFilial()+AK1->AK1_CODIGO+cVerAtu)
			While !Eof() .And. FieldGet(FieldPos(aAliasCpy[ny]+"_FILIAL"))+;
								FieldGet(FieldPos(aAliasCpy[ny]+"_ORCAME"))+;
								FieldGet(FieldPos(aAliasCpy[ny]+"_VERSAO"))==;
								xFilial(aAliasCpy[ny])+;
								AK1->AK1_CODIGO+;
								cVerAtu
				If aAliasCpy[ny]=="AK2"
					If lSimulac
						PcoDetLan("000252","03","PCOA120",.T.)
					ElseIf lRevisao
						PcoDetLan("000252","02","PCOA120",.T.)
					EndIf
				EndIf
				RecLock(aAliasCpy[ny],.F.,.T.)
				dbDelete()
				MsUnlock()
				dbSkip()
			End
		Next ny	
		For ny := 1 to Len(aCpyRlz)
			IncProc()
			aAuxCpy	:= {}
			dbSelectArea(aCpyRlz[ny])
			dbSetOrder(1)
			MsSeek(xFilial()+AK1->AK1_CODIGO+cVerAtu)
			While !Eof() .And. FieldGet(FieldPos(aCpyRlz[ny]+"_FILIAL"))+;
								FieldGet(FieldPos(aCpyRlz[ny]+"_ORCAME"))+;
								FieldGet(FieldPos(aCpyRlz[ny]+"_VERSAO"))==;
								xFilial(aCpyRlz[ny])+;
								AK1->AK1_CODIGO+;
								cVerAtu
				RecLock(aAlias[ny],.F.,.T.)
				dbDelete()
				MsUnlock()
				dbSkip()
			End
		Next ny	
EndCase

RestArea(aAreaAK2)
RestArea(aAreaAK1)
RestArea(aArea)

Return cNextVer

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoIdentF3³ Autor ³ Edson Maricate        ³ Data ³ 10-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de exibicao da consulta padrao referente ao Alias      ³±±
±±³          ³selecionado da classe orcamentaria.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoIdentF3(cAlias, nMvPar)

Local aArea	:= GetArea()
Local aAreaAK6	:= AK6->(GetArea())

Local nPosClasse
Local nPosIdent
Local nPosChave
Local nPosUnMed
Local nTamIdent, nTamChave
Local cClasse := Space(Len(AK2->AK2_CLASSE))
Local cConPad := ""

Default cAlias := "AK2"
Default nMvPar := 1

nPosClasse  := aScan(aHeader,{|x|AllTrim(x[2])== cAlias + "_CLASSE"})
nPosIdent   := aScan(aHeader,{|x|AllTrim(x[2])== cAlias + "_IDENT"})
If cAlias == "AKD" .Or. cAlias == "ALB"
	nPosChave   := aScan(aHeader,{|x|AllTrim(x[2])== cAlias + "_IDREF"})
	nTamIdent 	:= aHeader[nPosIdent][4]
	nTamChave   := aHeader[nPosChave][4]
	nPosUnMed   := aScan(aHeader,{|x|AllTrim(x[2])== cAlias + "_UM"})
Else
	nPosChave   := aScan(aHeader,{|x|AllTrim(x[2])== cAlias + "_CHAVE"})
	nTamIdent 	:= aHeader[nPosIdent][4]
	nTamChave   := aHeader[nPosChave][4]
	nPosUnMed   := aScan(aHeader,{|x|AllTrim(x[2])== cAlias + "_UM"})
EndIf

If nMvPar != 4 .Or. nPosClasse > 0
	cClasse := aCols[n][nPosClasse]
Else
	cClasse := M->AK2_CLASSE
EndIf	

If !Empty(cClasse)//aCols[n][nPosClasse])
	AK6->(dbSetOrder(1))

	If AK6->(dbSeek(xFilial()+cClasse)) .And. !Empty(AK6->AK6_ENTIDA)
		cConPad := AK6->AK6_ENTIDA
        //esta posicionado em AK6
		If ExistBlock( "PCOIDENTF3" )
			cConPad := ExecBlock( "PCOIDENTF3", .F., .F., { cConPad } )
		EndIf	
        //invoca a consulta padrao
		If ConPad1( , , , cConPad , , , .F. )
			aCols[n][nPosIdent] := &(AK6->AK6_VISUAL)
            dbSelectArea(AK6->AK6_ENTIDA)
            If !Empty(AK6->AK6_INDICE)
				dbSetOrder(AK6->AK6_INDICE)
			Else
				dbSetOrder(1)
			EndIf	
			aCols[n][nPosChave] := AK6->AK6_ENTIDA+If(!Empty(AK6->AK6_INDICE), Str(AK6->AK6_INDICE,2,0), Str(IndexOrd(),2,0))+&(IndexKey())
			aCols[n][nPosUnMed] := &(AK6->AK6_UM)
		Else
			aCols[n][nPosIdent] := SPACE(nTamIdent)
			aCols[n][nPosChave] := SPACE(nTamChave)
		EndIf
	EndIf
Else
	aCols[n][nPosIdent] := SPACE(nTamIdent)
	aCols[n][nPosChave] := SPACE(nTamChave)
EndIf

RestArea(aAreaAK6)
RestArea(aArea)
Return(SPACE(nTamIdent))// .F.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GetaHeaderºAutor  ³Guilherme C. Leal   º Data ³  01/28/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que retorna o aHeader de um arquivo especificado    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function GetaHeader(cAlias,aCpos,aCposNo,aEnchAuto,aCposVisual,lWalk_Thru)
Local	aCampo	 := {}
Local	aHeader	 := {}
Local	aAreaSX3 := SX3->(GetArea())
Local	cPode
Local	cObgt
Local	lObrigat

Default aCpos     := {}
Default aCposVisual:= {}
Default aCposNo   := {}
Default aEnchAuto := {}
Default lWalk_Thru := .F.

SX3->(DbSetOrder(1))
SX3->(DbSeek(cAlias))

Do While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == cAlias
	If !x3uso(SX3->X3_USADO) 
		SX3->(DbSkip())
		Loop
	EndIf

	cPode := X3Reserv(SX3->x3_reserv)
	cObgt := Bin2Str(SX3->x3_Obrigat)
	lObrigat := Iif(Substr(cPode,7,1)=="x" .or. Substr(cObgt,1,1)== "x",.T.,.F.)
	lVisual := If(aScan(aCposVisual,Alltrim(SX3->X3_CAMPO))>0,.T.,.F.) 
	
		
	
	aCampo := {Trim(X3Titulo()),SX3->X3_CAMPO,SX3->X3_PICTURE,			;
		SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_VALID,SX3->X3_USADO,SX3->X3_TIPO,	;
		SX3->X3_F3,SX3->X3_CONTEXT,If(__LANGUAGE=="SPANISH",SX3->X3_CBOXSPA, ;
		If(__LANGUAGE== "ENGLISH",SX3->X3_CBOXENG, SX3->X3_CBOX)),SX3->X3_RELACAO,SX3->X3_WHEN,		;
		If(lVisual,"V",SX3->X3_VISUAL),	SX3->X3_VLDUSER, SX3->X3_PICTVAR,lObrigat}
		
	If Len(aCposNo) > 0 .And. ( AScan(aCposNo,{|x| Upper(AllTrim(SX3->X3_CAMPO)) == Upper(AllTrim(x)) }) > 0	)
		Aadd(aEnchAuto,aClone(aCampo))
		SX3->(DbSkip())
		Loop
	EndIf
	
	If Len(aCpos) = 0 .Or. ( Len(aCpos) > 0 .And. AScan(aCpos,{|x| Upper(AllTrim(SX3->X3_CAMPO)) == Upper(AllTrim(x)) }) > 0 )
		Aadd(aHeader,aClone(aCampo))
	EndIf

	SX3->(DbSkip())
	
EndDo

If lWalk_Thru
	PcoHeaderWT(cAlias, aHeader)
EndIf

SX3->(RestArea(aAreaSX3))
Return aHeader

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³PCOA020TXT³ Autor ³ Edson Maricate        ³ Data ³ 22.12.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se a formula do texto digitado esta OK.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOA020TXT()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .T./.F.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³PCOA020 --> SX3                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PCOVldForm()

Local xResult
Local cForm:=&(ReadVar()) 
Local lRet:=.T. 
Local aRetSyntax := {}
Local cLine := "" 
Local lExec := .T.
Local nPos
Local lTxt
Local bBlock

aRetSyntax := ParAnalise(cForm)	// An lise estrutural de sintaxe

IF !empty(aRetSyntax[1])
	Help(" ",1,"ERR_FORM",,OemToAnsi( STR0186 + aRetSyntax[1]),3,0)  //"Estrutura Inconsistente : "
	Return .F.
Endif

If Alltrim(ReadVar()) $ "M->AKC_KEYREF|M->AKI_KEYREF"
	lRet := PcoVld_Key_Ref()
EndIf

For nPos:=1 to len(aRetSyntax[2])
	cLine	:= upper(aRetSyntax[2][nPos])
	If "M->" $ cLine .or. "U_" $ cLine
		lExec := .F.		
	Endif
	If "EXECBLOCK" $ cLine .or. lTxt
		lExec :=.F.
	EndIf
	If "GDFIELDGET" $ cLine
		lExec :=.F.
	EndIf
Next nX
If lExec
	bBlock := ErrorBlock( { |e| ChecErro(e) } )
	BEGIN SEQUENCE
		xResult := &cForm
	RECOVER
		lRet := .F.
	END SEQUENCE
	ErrorBlock(bBlock)
Endif
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ChecErro ³ Autor ³ Edson Maricate        ³ Data ³22.12.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina verificadora do erro                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ChecErro()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ .F./Nenhum                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PCOA020 --> PCOA020TXT()                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC FUNCTION ChecErro(e)

Help(" ",1,"ERR_FORM",,e:Description,3,1)
BREAK

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ParAnalise³ Autor ³ J£lio Wittwer         ³ Data ³ 17.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Realiza an lise estrutural de parƒmetros / delimitadores   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ParAnalise(cExpressao)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Vetor [1] cStack -> Se preenchido, indica qual caracter na ³±±
±±³          ³ estrutura n„o est  coerente com a mesma.                   ³±±
±±³          ³ Vetor [2] aParam -> Array com os textos correspondentes    ³±±
±±³          ³ dentro das estruturas.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBA080                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ expC1 = Texto a ser analisado.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ParAnalise(cTexto)
Local cStack:=""  , cAspas:=""
Local aSepFunc:={"()","[]","{}"}, aParam:={}
Local nPosAt:=1 , uLastPar:=1 , cPosAtual
Local uAbre , uFecha , cSeparador:=","
// Arranca os caracteres da esquerda se forem 'espa‡o' ou 'TAB'
While left(cTexto,1)==" " .or. left(cTexto,1)==chr(9)
   cTexto:=right(cTexto,len(cTexto)-1)
EndDo
While nPosAt<=len(cTexto)
   cPosAtual:=substr(cTexto,nPosAt,1)
   If cPosAtual==chr(34) .or. cPosAtual==chr(39)	// Achou "ASPAS"
		cAspas:=If(empty(cAspas),cPosAtual,If(cAspas == cPosAtual,"",cAspas))
   Endif
   If empty(cAspas)			// Apenas analiza a estrutura caso nao esteja entre aspas
      uAbre :=ascan(aSepFunc,{|_v|  left(_v,1) == cPosAtual})
      uFecha:=ascan(aSepFunc,{|_v| right(_v,1) == cPosAtual})
      If uAbre+uFecha>0		// Abriu ou Fechou uma estrutura
         If uAbre>0	// Abriu uma estrutura ! Acrescenta no STACK
            If !empty(substr(cTexto,uLastPar,nPosAt-uLastPar))
               aadd(aParam,substr(cTexto,uLastPar,nPosAt-uLastPar))
            Endif
	         uLastPar:=nPosAt+1	 ; cStack:=cStack+cPosAtual
         Else			// Fechou uma estrutura : Checa o STACK
            If right(cStack,1)==Left(aSepFunc[uFecha],1)	// Se fechou certo, tira do Stack
               cStack:=left(cStack,len(cStack)-1)
				Else	// Estrutura fechada incorretamente
					cStack:=right(aSepFunc[uFecha],1)
					EXIT
            Endif
            If !empty(substr(cTexto,uLastPar,nPosAt-uLastPar))
               aadd(aParam,substr(cTexto,uLastPar,nPosAt-uLastPar))
            Endif
	         uLastPar:=nPosAt+1
         Endif
      Else	// Verifica separador
			If cPosAtual==cSeparador
            aadd(aParam,substr(cTexto,uLastPar,nPosAt-uLastPar))
            uLastPar:=nPosAt+1
         Endif
      Endif
   Endif
	nPosAt++
EndDo
IF !empty(cTexto) .and. len(aParam) == 0
	aadd(aParam,alltrim(cTexto))
Endif
cStack+=if(empty(cAspas),"",cAspas)
Return {cStack,aParam}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoDlgView³ Autor ³ Edson Maricate        ³ Data ³ 23-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de visualizacao da enchoice da estrutura selecionada.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³PCOXFUN                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoDlgView(cArquivo,aSVAlias,aEnch,aPos,nOldEnch,oPanel,lFiltro)

Local aArea		:= GetArea()
Local cAlias	:= (cArquivo)->ALIAS
Local nRecView	:= (cArquivo)->RECNO
Local nPosAlias	:= aScan(aSVAlias,cAlias)
Local lOneColumn:= If(aPos[4]-aPos[2]>312,.F.,.T.)
Local nOldIndex
Default lFiltro	:= .F.

If nRecView <> 0
	aEnch[nOldEnch]:Hide()
	dbSelectArea(cAlias)
	MsGoto(nRecView)
	RegToMemory(cAlias,.F.)

	If nPosAlias > 0
		Do Case
			Case cAlias == "AK3"
				aEnch[1]:EnchRefreshAll()
				aEnch[1]:Show()
				nOldEnch:=1
			Case cAlias == "AK1"
				aEnch[2]:EnchRefreshAll()
				aEnch[2]:Show()
				nOldEnch:=2
			Case cAlias == "AKG"
				aEnch[3]:EnchRefreshAll()
				aEnch[3]:Show()
				nOldEnch:=3
		EndCase
	Else
		Do Case
			Case cAlias == "AKG"
				//sempre posicionar tambem AK3 correspondente a conta orcamentaria atual
				dbSelectArea("AK3")
				nOldIndex := AK3->(IndexOrd())
				dbSetOrder(1)
				dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+M->AKG_CO)
				dbSetOrder(nOldIndex)
				//volta para alias AKG
				dbSelectArea(cAlias)
				aAdd(aSVAlias,"AKG")
				oPanel:Hide()
				aEnch[3]:= MsMGet():New("AKG",AKG->(RecNo()),2,,,,,aPos,,3,,,,oPanel,,,lOneColumn)
				aEnch[3]:oBox:Align := CONTROL_ALIGN_ALLCLIENT
				oPanel:Show()
				aEnch[3]:EnchRefreshAll()
				nOldEnch:=3
		EndCase
	EndIf
EndIf
			
If !lFiltro .And. aArea[1] != cAlias
	RestArea(aArea)
Endif

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoAK1Fil³ Autor ³ Edson Maricate         ³ Data ³ 05-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de montagem do filtro da estrutura do AK1.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³PCOXFUN                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAK1Fil(cFiltro)

cFiltro := BuildExpr("AK3")

If Empty(cFiltro)
	cFiltro := ".T."
EndIf	

Return 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoAK1Pesq³ Autor ³ Edson Maricate        ³ Data ³ 05-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de pesquisa na estrutura do orcamento                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³PCOXFUN                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAK1Pesq(cArquivo)

Local aAuxArea	:= (cArquivo)->(GetArea())
Local aParam	:= {}
Local cBkpCad	:= cCadastro

cCadastro := PadR(cCadastro,21)

If ParamBox( { { 1 ,STR0187 ,SPACE(30),"@" 	 ,""  ,""    ,"" ,30 ,.F. },;  //"Pesquisar"### // SPACE(200)
				{5,STR0188,.F.,90,,.F.},; //"Utilizar Pesquisa Exata" // 90
				{5,STR0189,.F.,90,,.F.} }, STR0187 ,aParam ) //"Pesquisar Proxima Ocorrencia"###"Pesquisar" // 90
	dbSelectArea(cArquivo)
	If aParam[2]
		If aParam[3]
			dbSkip()
			LOCATE REST FOR ( AllTrim(aParam[1])==Alltrim(XK3_DESCRI)) .Or. (AllTrim(aParam[1])==Alltrim(XK3_CO))
		Else
			LOCATE FOR ( AllTrim(aParam[1])==Alltrim(XK3_DESCRI)) .Or. (AllTrim(aParam[1])==Alltrim(XK3_CO))
		EndIf
	Else
		If aParam[3]
			dbSkip()
			LOCATE REST FOR ( AllTrim(aParam[1])$XK3_DESCRI) .Or. (AllTrim(aParam[1])$XK3_CO) 
		Else
			LOCATE FOR ( AllTrim(aParam[1])$XK3_DESCRI) .Or. (AllTrim(aParam[1])$XK3_CO) 
		EndIf
	EndIf
EndIf

If !Found()
	Aviso(STR0302, STR0451, {"Ok"} )	// Atencao ### O item pesquisado não foi encontrado. Expandir a planilha e pesquisar novamente.
	RestArea(aAuxArea)
EndIf

cCadastro := cBkpCad

Return	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoChkUser³ Autor ³ Edson Maricate        ³ Data ³ 26-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que verifica os direitos do Usuario.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoChkUser(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,nDirUsr)
Local lRet	:= .F.
Local aArea	:= GetArea()
Local aAreaAK3	:= AK3->(GetArea())
Local aAreaAK1	:= AK1->(GetArea())

DEFAULT cRevisa	:= ""
DEFAULT nDirUsr := 0

AK1->(dbSetOrder(1))
AK1->(MsSeek(xFilial()+cOrcame))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o controle de usuarios esta habilitado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AK1->AK1_CTRUSR == "2"  //se nao tem retorna sempre .t.
	RestArea(aAreaAK1)
	RestArea(aAreaAK3)
	RestArea(aArea)
	nDirUsr := 9
	Return(.T.)
EndIf

If __cUserID=="000000"
	lRet := .T.
	nDirUsr := 9
Else
	dbSelectArea("AKG")
	dbSetOrder(1)

	If MsSeek(xFilial()+cOrcame+cCO+__cUserID) 
		//**************************************************
		// Caso encontre nivel não localiza nivel superior *
		//**************************************************
		If Val(AKG->(FieldGet(FieldPos("AKG_"+cCampo)))) >=nCheck
			nDirUsr := Val(AKG->(FieldGet(FieldPos("AKG_"+cCampo))))
			lRet := .T.
		Else
			nDirUsr := Val(AKG->(FieldGet(FieldPos("AKG_"+cCampo))))
			lRet := .F.			
		EndIf
	Else
		AK3->(dbSetOrder(1))
		If AK3->(MsSeek(xFilial()+cOrcame+If(Empty(cRevisa),AK1->AK1_VERSAO,cRevisa)+cCOPai))
			lRet := PcoChkUser(cOrcame,AK3->AK3_CO,AK3->AK3_PAI,nCheck,cCampo,cRevisa, @nDirUsr)
		EndIf
	EndIf
EndIf

RestArea(aAreaAK1)
RestArea(aAreaAK3)
RestArea(aArea)
Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOChkAKJ³ Autor ³ Edson Maricate         ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para popular a tabela de processos AKJ.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoChkAKJ()
Local nx
Local aItens	:= {}

aAdd(aItens,{"001","CO+CLASSE+OPERACAO+IDENTIFIC.","",;	
													1,;
													"",;
													"",;
													'"AKD_FILIAL+AKD_CO+AKD_CLASSE+AKD_OPER+AKD_IDREF=='+"'"+'"+xFilial("AKD")+AKD->AKD_CO+AKD->AKD_CLASSE+AKD->AKD_OPER+AKD->AKD_IDREF+"'+"'"+'"',;
													6,;
													'xFilial("AKD")+AKD->AKD_CO+AKD->AKD_CLASSE+AKD->AKD_OPER+AKD->AKD_IDREF',;
													'AKD->AKD_VALOR1'})


For nx := 1 to Len(aItens)
	dbSelectArea("AKJ")
	dbSetOrder(1)
	If !dbSeek(xFilial()+aItens[nx][1])
		RecLock("AKJ",.T.)
		AKJ->AKJ_FILIAL := xFilial("AKJ")
		AKJ->AKJ_COD	:= aItens[nx][1]
		AKJ->AKJ_DESCRI	:= aItens[nx][2]
		AKJ->AKJ_CONAK2	:= aItens[nx][3]
		AKJ->AKJ_INDAK2	:= aItens[nx][4]
		AKJ->AKJ_SKAK2	:= aItens[nx][5]
		AKJ->AKJ_CPOAK2	:= aItens[nx][6]
		AKJ->AKJ_CONAKD	:= aItens[nx][7]
		AKJ->AKJ_INDAKD	:= aItens[nx][8]
		AKJ->AKJ_SKAKD	:= aItens[nx][9]
		AKJ->AKJ_CPOAKD	:= aItens[nx][10]
		MsUnlock()
	EndIf
Next
	



Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOChkAK8³ Autor ³ Edson Maricate         ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para popular a tabela de processos AK8.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoChkAK8()

Local nx
Local aProcess	:= {}
Local aItens	:= {}
Local aBlq		:= {}
Local aRecAK8	:= {}
Local aRecAKA	:= {}
Local aRecAKB	:= {}     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array contendo os processos                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd(aProcess,	{"000001",STR0001,"FINA040"}) // OK //"CONTAS A RECEBER"
aAdd(aItens,	{"000001","01",STR0002,"SE1",1}) // "Inclusao de titulos a receber"
aAdd(aItens,	{"000001","02",STR0004,"SE1",1}) // "Inclusao de titulos a receber - titulos Tipo RA"
aAdd(aItens,	{"000001","03",STR0007,"SE1",1}) // "Geracao do titulo por desdobramento "
aAdd(aItens,	{"000001","04",STR0009,"SEV",2}) // "Rateio multi naturezas "
aAdd(aItens,	{"000001","05",STR0019,"SEZ",4}) // "Rateio C.Custo multi naturezas "
aAdd(aItens,	{"000001","06",STR0436,"SE1",1}) // "Retencao de IRRF"
aAdd(aItens,	{"000001","07",STR0437,"SE1",1}) // "Retencao de INSS"
aAdd(aItens,	{"000001","08",STR0438,"SE1",1}) // "Retencao de ISS"
aAdd(aItens,	{"000001","09",STR0439,"SE1",1}) // "Retencao de COFINS"
aAdd(aItens,	{"000001","10",STR0440,"SE1",1}) // "Retencao de PIS"
aAdd(aItens,	{"000001","11",STR0441,"SE1",1}) // "Retencao de CSLL"
aAdd(aItens,	{"000001","12",STR0442,"SE2",1}) // "Pagamento de IRRF"
aAdd(aItens,	{"000001","13",STR0443,"SE2",1}) // "Pagamento de ISS"

aAdd(aBlq,	{"000001","01",STR0002,"xFilial('SE1')+M->E1_PREFIXO+M->E1_NUM+M->E1_PARCELA+M->E1_TIPO","SE1"}) // "Inclusao de titulos a receber"
aAdd(aBlq,	{"000001","02",STR0004,"xFilial('SE1')+M->E1_PREFIXO+M->E1_NUM+M->E1_PARCELA+M->E1_TIPO","SE1"}) // "Inclusao de titulos a receber - titulos Tipo RA"

aAdd(aProcess,	{"000002",STR0011,"FINA050"}) // OK //"CONTAS A PAGAR"
aAdd(aItens,	{"000002","01",STR0012,"SE2",1}) // "Inclusao de titulos a pagar"
aAdd(aItens,	{"000002","02",STR0014,"SE2",1}) // "Inclusao de titulos a pagar - titulos Tipo PA"
aAdd(aItens,	{"000002","03",STR0007,"SE2",1}) // "Geracao do titulo por desdobramento "
aAdd(aItens,	{"000002","04",STR0009,"SEV",2}) // "Rateio multi naturezas "
aAdd(aItens,	{"000002","05",STR0019,"SEZ",4}) // "Rateio C.Custo multi naturezas "
aAdd(aItens,	{"000002","06",STR0442,"SE2",1}) // "Pagamento de IRRF"
aAdd(aItens,	{"000002","07",STR0444,"SE2",1}) // "Pagamento de INSS"
aAdd(aItens,	{"000002","08",STR0445,"SE2",1}) // "Pagamento de SEST/SENAT"
aAdd(aItens,	{"000002","09",STR0443,"SE2",1}) // "Pagamento de ISS"
aAdd(aItens,	{"000002","10",STR0446,"SE2",1}) // "Pagamento de PIS"
aAdd(aItens,	{"000002","11",STR0447,"SE2",1}) // "Pagamento de COFINS"
aAdd(aItens,	{"000002","12",STR0448,"SE2",1}) // "Pagamento de CSLL"
                                                                            
aAdd(aBlq,	{"000002","01",STR0012,"xFilial('SE2')+M->E2_PREFIXO+M->E2_NUM+M->E2_PARCELA+M->E2_TIPO+M->E2_FORNECE+M->E2_LOJA","SE2"}) //"Inclusao de titulos a pagar"
aAdd(aBlq,	{"000002","02",STR0014,"xFilial('SE2')+M->E2_PREFIXO+M->E2_NUM+M->E2_PARCELA+M->E2_TIPO+M->E2_FORNECE+M->E2_LOJA","SE2"}) //"Inclusao de titulos a pagar (PA)"
aAdd(aBlq,	{"000002","03",STR0007,"xFilial('SE2')+M->E2_PREFIXO+M->E2_NUM+M->E2_PARCELA+M->E2_TIPO+M->E2_FORNECE+M->E2_LOJA","SE2"}) //"Geração de Título por Desdobramento"

aAdd(aProcess,	{"000003",STR0022,"FINA060"}) //"TRANSFERENCIAS - FINANCEIRO"
aAdd(aItens,	{"000003","01",STR0023,"SE1",1}) //"Transferencia para carteira"
aAdd(aItens,	{"000003","02",STR0024,"SE1",1}) //"Transferencia para contas a receber simples"
aAdd(aItens,	{"000003","03",STR0025,"SE1",1}) //"Transferencia para contas a receber descontada"
aAdd(aItens,	{"000003","04",STR0026,"SE1",1}) //"Transferencia para contas a receber caucionada"
aAdd(aItens,	{"000003","05",STR0027,"SE1",1}) //"Transferencia para contas a receber vinculada"
aAdd(aItens,	{"000003","06",STR0028,"SE1",1}) //"Transferencia para contas a receber advogado"
aAdd(aItens,	{"000003","07",STR0029,"SE1",1}) //"Transferencia para contas a receber judicial"
aAdd(aItens,	{"000003","08",STR0030,"SE1",1}) //"Bordero carteira"
aAdd(aItens,	{"000003","09",STR0031,"SE1",1}) //"Bordero contas a receber simples"
aAdd(aItens,	{"000003","10",STR0032,"SE1",1}) //"Bordero contas a receber descontada"
aAdd(aItens,	{"000003","11",STR0033,"SE1",1}) //"Bordero contas a receber caucionada"
aAdd(aItens,	{"000003","12",STR0034,"SE1",1}) //"Bordero contas a receber vinculada"
aAdd(aItens,	{"000003","13",STR0035,"SE1",1}) //"Bordero contas a receber advogado"
aAdd(aItens,	{"000003","14",STR0036,"SE1",1}) //"Bordero contas a receber judicial"
aAdd(aItens,	{"000003","15",STR0037,"SE1",1}) //"Cancelamento de bordero"
aAdd(aItens,	{"000003","16",STR0038,"SE1",1}) //"Transferencia para contas a receber caucionada descontada"
aAdd(aItens,	{"000003","17",STR0039,"SE1",1}) //"Bordero para contas a receber caucionada descontada"

aAdd(aProcess,{"000004",STR0040,STR0041}) //"BAIXAS A RECEBER"###"FINA070"
aAdd(aItens,	{"000004","01",STR0042,"SE5",2}) //"Baixas a receber - carteira"
aAdd(aItens,	{"000004","02",STR0043,"SE5",2}) //"Baixas a receber - contas a receber simples"
aAdd(aItens,	{"000004","03",STR0044,"SE5",2}) //"Baixas a receber - contas a receber descontada"
aAdd(aItens,	{"000004","04",STR0045,"SE5",2}) //"Baixas a receber - contas a receber vinculada"
aAdd(aItens,	{"000004","05",STR0046,"SE5",2}) //"Baixas a receber - contas a receber advogado"
aAdd(aItens,	{"000004","06",STR0047,"SE5",2}) //"Baixas a receber - contas a receber judicial"
aAdd(aItens,	{"000004","07",STR0048,"SE5",2}) //"Cancelamento de baixas a receber"
aAdd(aItens,	{"000004","08",STR0049,"SE5",2}) //"Baixa do tiulo contas a areceber caucionada descontada"
aAdd(aItens,	{"000004","09",STR0649,"SEV",2}) //"Baixas a Receber com Rateio multi naturezas"
aAdd(aItens,	{"000004","10",STR0650,"SEZ",4}) //"Baixas a Receber com Rateio C.Custo multi naturezas"

aAdd(aBlq,	{"000004","01",STR0043,"''","SE5"}) //"Baixas a receber - contas a receber simples"
aAdd(aProcess,{"000005",STR0050,STR0051}) //"BAIXAS A PAGAR"###"FINA080"
aAdd(aItens,	{"000005","01",STR0050,"SE5",2,.T.,,"1"}) //"Baixas a pagar"
aAdd(aItens,	{"000005","02",STR0052,"SE5",2}) //"Calncelamento de baixas a pagar"
aAdd(aItens,	{"000005","03",STR0651,"SEV",2}) //"Baixas a Pagar com Rateio multi naturezas"
aAdd(aItens,	{"000005","04",STR0652,"SEZ",4}) //"Baixas a Pagar com Rateio C.Custo multi naturezas"

aAdd(aBlq,	{"000005","01",STR0050,"''","SE5"}) //"Baixas a pagar"

aAdd(aProcess,{"000006",STR0055,"FINA090"}) //"BAIXAS A PAGAR AUTOMATICA"
aAdd(aItens,	{"000006","01",STR0056,"SE5",2}) //"Baixas por bordero de pagamento"
aAdd(aItens,	{"000006","02",STR0651,"SEV",2}) //"Baixas a Pagar com Rateio multi naturezas"
aAdd(aItens,	{"000006","03",STR0652,"SEZ",4}) //"Baixas a Pagar com Rateio C.Custo multi naturezas"

aAdd(aBlq,	{"000006","01",STR0056,"xFilial('SE2')+M->E2_PREFIXO+M->E2_NUM+M->E2_PARCELA+M->E2_TIPO+M->E2_FORNECE+M->E2_LOJA","SE2"}) //"Baixas por bordero de pagamento"

aAdd(aProcess,{"000007",STR0057,"FINA100"}) //"MOVIMENTACAO BANCARIA"
aAdd(aItens,	{"000007","01",STR0058,"SE5",1}) //"Transferencia bancaria - Origem"
aAdd(aItens,	{"000007","02",STR0059,"SE5",1}) //"Transferencia bancaria - Destino"
aAdd(aItens,	{"000007","03",STR0060,"SE5",1})//"Movimento bancario a pagar"
aAdd(aItens,	{"000007","04",STR0062,"SE5",1}) //"Movimento bancario a receber"
aAdd(aItens,	{"000007","05",STR0064,"CV4",1}) //"Rateio de movimento bancario a pagar"
aAdd(aItens,	{"000007","06",STR0066,"CV4",1}) //"Rateio de movimento bancario a receber"
aAdd(aItens,	{"000007","07",STR0061,"SE5",1}) //"Cancelamento de movimento bancario a pagar"
aAdd(aItens,	{"000007","08",STR0063,"SE5",1}) //"Cancelamento de movimento bancario a receber"
aAdd(aItens,	{"000007","09",STR0065,"CV4",1}) //"Cancelamento de rateio de movimento bancario a pagar"
aAdd(aItens,	{"000007","10",STR0067,"CV4",1}) //"Cancelamento de rateio de movimento bancario a receber"
aAdd(aItens,	{"000007","11",STR0683,"SE5",1}) //"Despesas de movimentacao bancaria"

aAdd(aBlq,	{"000007","03",STR0060,"''","SE5"}) //"Movimento bancario a pagar"
aAdd(aBlq,	{"000007","05",STR0064,"xFilial('CV4')+DTOS(dDataBase)+cSeqCv4+StrZero(n, Len(CV4->CV4_ITSEQ))","CV4"}) //"Movimento bancario a pagar rateado"

aAdd(aProcess,	{"000008",STR0068+"/"+STR0495,"FINA171"}) //"APLICACOES FINANCEIRAS"###"EMPRESTIMOS"
aAdd(aItens,	{"000008","01",STR0190,"SEH",1})  //"Atualização de aplicação financeira"
aAdd(aBlq,	{"000008","01",STR0069,"xFilial('SEH')+M->EH_NUMERO","SEH"}) //"Inclusao de aplicacao financeira"

aAdd(aProcess,{"000009",STR0071+"/"+STR0495,"FINA181"}) //"RESGATE DE APLICACOES"###"EMPRESTIMOS"
//aplicacoes
aAdd(aItens,	{"000009","01",STR0072		,"SEH",1}) //"Restage de aplicacao financeira"
aAdd(aItens,	{"000009","02",STR0496		,"SEI",1}) //"Baixa Valor do Principal (inclusao)"
aAdd(aItens,	{"000009","03",STR0497		,"SEI",1}) //"Valor dos Juros (inclusao)"
aAdd(aItens,	{"000009","04",STR0498		,"SEI",1}) //"Baixa do Valor do Resgate (inclusao)"
aAdd(aItens,	{"000009","05",STR0499		,"SEI",1}) //"Valor do IRF (inclusao)"
aAdd(aItens,	{"000009","06",STR0500		,"SEI",1}) //"Valor do IOF (inclusao)"
aAdd(aItens,	{"000009","07",STR0501		,"SEI",1}) //"Valor do SWAP (inclusao)"
aAdd(aItens,	{"000009","08",STR0502		,"SEI",1}) //"Valor do IRF s/ SWAP (inclusao)"
aAdd(aItens,	{"000009","09",STR0503		,"SEI",1}) //"Valor de despesas (inclusao)"
aAdd(aItens,	{"000009","10",STR0504		,"SEI",1}) //"Valor do Credito (inclusao)"
aAdd(aItens,	{"000009","11",STR0505		,"SEI",1}) //"Apropriacao do IRF (inclusao)"
aAdd(aItens,	{"000009","12",STR0506		,"SEI",1}) //"Apropriacao do IOF (inclusao)"
aAdd(aItens,	{"000009","13",STR0507		,"SEI",1}) //"Apropriacao do IRF s/ SWAP(inclusao)"
aAdd(aItens,	{"000009","14",STR0508		,"SEI",1}) //"Apropriacao de despesas (inclusao)"
aAdd(aItens,	{"000009","15",STR0509		,"SEI",1}) //"Apropriacao dos Juros (inclusao)"
aAdd(aItens,	{"000009","16",STR0510		,"SEI",1}) //"Baixa Valor do Principal (estorno)"
aAdd(aItens,	{"000009","17",STR0511		,"SEI",1}) //"Valor dos Juros (estorno)"
aAdd(aItens,	{"000009","18",STR0512		,"SEI",1}) //"Baixa do Valor do Resgate (estorno)"
aAdd(aItens,	{"000009","19",STR0513		,"SEI",1}) //"Valor do IRF (estorno)"
aAdd(aItens,	{"000009","20",STR0514		,"SEI",1}) //"Valor do IOF (estorno)"
aAdd(aItens,	{"000009","21",STR0515		,"SEI",1}) //"Valor do SWAP (estorno)"	
aAdd(aItens,	{"000009","22",STR0516		,"SEI",1}) //"Valor do IRF s/ SWAP (estorno)"
aAdd(aItens,	{"000009","23",STR0517		,"SEI",1}) //"Valor de despesas (estorno)"
aAdd(aItens,	{"000009","24",STR0518		,"SEI",1}) //"Valor do Credito (estorno)"
aAdd(aItens,	{"000009","25",STR0519		,"SEI",1})  //"Apropriacao do IRF (estorno)"
aAdd(aItens,	{"000009","26",STR0520		,"SEI",1}) //"Apropriacao do IOF (estorno)"
aAdd(aItens,	{"000009","27",STR0521		,"SEI",1}) //"Apropriacao do IRF s/ SWAP(estorno)"
aAdd(aItens,	{"000009","28",STR0522		,"SEI",1}) //"Apropriacao de despesas (estorno)"
aAdd(aItens,	{"000009","29",STR0523		,"SEI",1}) //"Apropriacao dos Juros (estorno)"
//emprestimos
aAdd(aItens,	{"000009","30",STR0524		,"SEH",1}) //"Resgate de Emprestimos  (alteracao)"
aAdd(aItens,	{"000009","31",STR0525		,"SEI",1}) //"Valor  dos Juros (inclusao)"
aAdd(aItens,	{"000009","32",STR0526		,"SEI",1}) //"Variacao Cambial a Longo Prazo (inclusao)"
aAdd(aItens,	{"000009","33",STR0527		,"SEI",1}) //"Variacao Cambial a Curto Prazo (inclusao)"
aAdd(aItens,	{"000009","34",STR0528		,"SEI",1}) //"Variacao Cambial dos Juros (inclusao)"
aAdd(aItens,	{"000009","35",STR0529		,"SEI",1}) //"Baixa do Longo Prazo (inclusao)"
aAdd(aItens,	{"000009","36",STR0530		,"SEI",1}) //"Baixa do Curto Prazo (inclusao)"
aAdd(aItens,	{"000009","37",STR0531		,"SEI",1}) //"Baixa do Juro (inclusao)"
aAdd(aItens,	{"000009","38",STR0532		,"SEI",1}) //"Pagto do Valor do IRF (inclusao)"
aAdd(aItens,	{"000009","39",STR0533		,"SEI",1}) //"Pagto das Despesas (inclusao)"
aAdd(aItens,	{"000009","40",STR0534		,"SEI",1}) //"Pagto do GAP (inclusao)"	
aAdd(aItens,	{"000009","41",STR0535		,"SEI",1}) //"Valor do Debito (inclusao)"
aAdd(aItens,	{"000009","42",STR0536		,"SEI",1}) //"Apropriacao dos Juros (inclusao)"
aAdd(aItens,	{"000009","43",STR0537		,"SEI",1}) //"Apropriacao Var.Cambial a Longo Prazo (inclusao)"
aAdd(aItens,	{"000009","44",STR0538		,"SEI",1}) //"Apropriacao Var.Cambial a Curto Prazo (inclusao)"
aAdd(aItens,	{"000009","45",STR0539		,"SEI",1}) //"Apropriacao Var.Cambial dos Juros (inclusao)"
aAdd(aItens,	{"000009","46",STR0540		,"SEI",1}) //"Valor  dos Juros (estorno)"
aAdd(aItens,	{"000009","47",STR0541		,"SEI",1}) //"Variacao Cambial a Longo Prazo (estorno)"
aAdd(aItens,	{"000009","48",STR0542		,"SEI",1}) //"Variacao Cambial a Curto Prazo (estorno)"
aAdd(aItens,	{"000009","49",STR0543		,"SEI",1}) //"Variacao Cambial dos Juros (estorno)"
aAdd(aItens,	{"000009","50",STR0544		,"SEI",1}) //"Baixa do Longo Prazo (estorno)"
aAdd(aItens,	{"000009","51",STR0545		,"SEI",1}) //"Baixa do Curto Prazo (estorno)"
aAdd(aItens,	{"000009","52",STR0546		,"SEI",1}) //"Baixa do Juro (estorno)"
aAdd(aItens,	{"000009","53",STR0547		,"SEI",1}) //"Pagto do Valor do IRF (estorno)"
aAdd(aItens,	{"000009","54",STR0548		,"SEI",1})  //"Pagto das Despesas (estorno)"
aAdd(aItens,	{"000009","55",STR0549		,"SEI",1}) //"Pagto do GAP (estorno)"
aAdd(aItens,	{"000009","56",STR0550 		,"SEI",1}) //"Valor do Debito (estorno)"
aAdd(aItens,	{"000009","57",STR0551		,"SEI",1}) //"Apropriacao dos Juros (estorno)"
aAdd(aItens,	{"000009","58",STR0552		,"SEI",1}) //"Apropriacao Var.Cambial a Longo Prazo (estorno)"
aAdd(aItens,	{"000009","59",STR0553		,"SEI",1}) //"Apropriacao Var.Cambial a Curto Prazo (estorno)"
aAdd(aItens,	{"000009","60",STR0554		,"SEI",1}) //"Apropriacao Var.Cambial dos Juros (estorno)"

aAdd(aProcess,{"000010",STR0574,"FINA182"})  //"APROPRIACAO DE APLICACOES/EMPRESTIMO"
//EMPRESTIMO
aAdd(aItens,	{"000010","01",STR0074,"SEH",1}) //"Apropriacao de emprestimo"
aAdd(aItens,	{"000010","02",STR0559+" ("+STR0464+")","SEI",1}) //"Emprest.-Apropriacao do IRF"##(inclusao)
aAdd(aItens,	{"000010","03",STR0560+" ("+STR0464+")","SEI",1}) //"Emprest.-Apropriacao do IOF"##(inclusao)
aAdd(aItens,	{"000010","04",STR0561+" ("+STR0464+")","SEI",1}) //"Emprest.-Apropriacao de taxas"##(inclusao)
aAdd(aItens,	{"000010","05",STR0562+" ("+STR0464+")","SEI",1}) //"Emprest.-Apropriacao dos Juros "##(inclusao)
aAdd(aItens,	{"000010","06",STR0563+" ("+STR0464+")","SEI",1}) //"Emprest.-Apropriacao Var.Cambial a Longo Prazo"##(inclusao)	
aAdd(aItens,	{"000010","07",STR0564+" ("+STR0464+")","SEI",1}) //"Emprest.-Apropriacao Var.Cambial a Curto Prazo"##(inclusao)	
aAdd(aItens,	{"000010","08",STR0565+" ("+STR0464+")","SEI",1}) //"Emprest.-Apropriacao Var.Cambial dos Juros"##(inclusao)
aAdd(aItens,	{"000010","09",STR0559+" ("+STR0575+")","SEI",1}) //"Emprest.-Apropriacao do IRF"##(estorno)
aAdd(aItens,	{"000010","10",STR0560+" ("+STR0575+")","SEI",1}) //"Emprest.-Apropriacao do IOF"
aAdd(aItens,	{"000010","11",STR0561+" ("+STR0575+")","SEI",1}) //"Emprest.-Apropriacao de taxas"
aAdd(aItens,	{"000010","12",STR0562+" ("+STR0575+")","SEI",1}) //"Emprest.-Apropriacao dos Juros "
aAdd(aItens,	{"000010","13",STR0563+" ("+STR0575+")","SEI",1}) //"Emprest.-Apropriacao Var.Cambial a Longo Prazo"	
aAdd(aItens,	{"000010","14",STR0564+" ("+STR0575+")","SEI",1}) //"Emprest.-Apropriacao Var.Cambial a Curto Prazo"	
aAdd(aItens,	{"000010","15",STR0565+" ("+STR0575+")","SEI",1}) //"Emprest.-Apropriacao Var.Cambial dos Juros"
//APLICACAO
aAdd(aItens,	{"000010","16",STR0566,"SEH",1}) //"Apropriacao de aplicacao"
aAdd(aItens,	{"000010","17",STR0567+" ("+STR0464+")","SEI",1}) //"Aplic.-Apropriacao do IRF"##(inclusao)
aAdd(aItens,	{"000010","18",STR0568+" ("+STR0464+")","SEI",1}) //"Aplic.-Apropriacao do IOF"##(inclusao)
aAdd(aItens,	{"000010","19",STR0569+" ("+STR0464+")","SEI",1}) //"Aplic.-Apropriacao de Taxas"##(inclusao)
aAdd(aItens,	{"000010","20",STR0570+" ("+STR0464+")","SEI",1}) //"Aplic.-Apropriacao dos Juros "##(inclusao)
aAdd(aItens,	{"000010","21",STR0571+" ("+STR0464+")","SEI",1}) //"Aplic.-Apropriacao Var.Cambial a Longo Prazo"	##(inclusao)
aAdd(aItens,	{"000010","22",STR0572+" ("+STR0464+")","SEI",1}) //"Aplic.-Apropriacao Var.Cambial a Curto Prazo"##(inclusao)
aAdd(aItens,	{"000010","23",STR0573+" ("+STR0464+")","SEI",1}) //"Aplic.-Apropriacao Var.Cambial dos Juros"##(inclusao)
aAdd(aItens,	{"000010","24",STR0567+" ("+STR0575+")","SEI",1}) //"Aplic.-Apropriacao do IRF"##(estorno)
aAdd(aItens,	{"000010","25",STR0568+" ("+STR0575+")","SEI",1}) //"Aplic.-Apropriacao do IOF"##(estorno)
aAdd(aItens,	{"000010","26",STR0569+" ("+STR0575+")","SEI",1}) //"Aplic.-Apropriacao de Taxas"##(estorno)
aAdd(aItens,	{"000010","27",STR0570+" ("+STR0575+")","SEI",1}) //"Aplic.-Apropriacao dos Juros "##(estorno)
aAdd(aItens,	{"000010","28",STR0571+" ("+STR0575+")","SEI",1}) //"Aplic.-Apropriacao Var.Cambial a Longo Prazo"	##(estorno)
aAdd(aItens,	{"000010","29",STR0572+" ("+STR0575+")","SEI",1}) //"Aplic.-Apropriacao Var.Cambial a Curto Prazo"##(estorno)
aAdd(aItens,	{"000010","30",STR0573+" ("+STR0575+")","SEI",1}) //"Aplic.-Apropriacao Var.Cambial dos Juros"##(estorno)


aAdd(aProcess,{"000011",STR0075,"FINA183"}) //"APROPRIACAO DE APLICACAO POR COTAS"
aAdd(aItens,	{"000011","01",STR0076		,"SEH",1}) //"Apropriacao de aplicacao por cotas"
aAdd(aItens,	{"000011","02",STR0555		,"SEI",1}) //"Valor do IR (inclusao)"
aAdd(aItens,	{"000011","03",STR0556		,"SEI",1}) //"Valor do Rendimento na Retencao IR (inclusao) "
aAdd(aItens,	{"000011","04",STR0557		,"SEI",1}) //"Valor do IR (estorno)"
aAdd(aItens,	{"000011","05",STR0558		,"SEI",1}) //"Valor do Rendimento na Retencao IR (estorno)"

aAdd(aProcess,{"000012",STR0484,"FINA110"}) //"BAIXAS A RECEBER AUTOMATICA"
aAdd(aItens,	{"000012","01",STR0485,"SE5",2}) //"Baixas por bordero de recebimento"

aAdd(aProcess,{"000014",STR0077,"FINA280"}) //"FATURAS A RECEBER"
aAdd(aItens,	{"000014","01",STR0078,"SE1",1}) //"Geracao de faturas a receber"
aAdd(aItens,	{"000014","02",STR0079,"SE1",1}) //"Baixa Titulo a Receber ref. Fatura"

aAdd(aProcess,{"000015",STR0080,"FINA290"}) //"FATURAS A PAGAR"
aAdd(aItens,	{"000015","01",STR0081,"SE2",1}) //"Geracao de faturas a pagar"
aAdd(aItens,	{"000015","02",STR0082,"SE2",1}) //"Baixa Titulo a Pagar ref. Fatura"

aAdd(aProcess,{"000016",STR0083,"FINA330"}) //"COMPENSACAO CR"
aAdd(aItens,	{"000016","01",STR0576,"SE1",1})  //"Titulo Principal"
aAdd(aItens,	{"000016","02",STR0577,"SE1",1})  //"Titulo Compensado"
aAdd(aItens,	{"000016","03",STR0578,"SE5",2})  //"Baixa Titulo Principal"
aAdd(aItens,	{"000016","04",STR0579,"SE5",2})  //"Baixa Titulo Compensado"
aAdd(aItens,	{"000016","05",STR0580,"SE5",2})  //"Canc.Baixa Titulo Principal"
aAdd(aItens,	{"000016","06",STR0581,"SE5",2})  //"Canc.Baixa Titulo Compensado"

aAdd(aProcess,{"000017",STR0086,"FINA340"}) //"COMPENSACAO CP"
aAdd(aItens,	{"000017","01",STR0576,"SE2",6})  //"Titulo Principal"
aAdd(aItens,	{"000017","02",STR0577,"SE2",6})  //"Titulo Compensado"
aAdd(aItens,	{"000017","03",STR0578,"SE5",2})  //"Baixa Titulo Principal"
aAdd(aItens,	{"000017","04",STR0579,"SE5",2})  //"Baixa Titulo Compensado"
aAdd(aItens,	{"000017","05",STR0580,"SE5",2})  //"Canc.Baixa Titulo Principal"
aAdd(aItens,	{"000017","06",STR0581,"SE5",2})  //"Canc.Baixa Titulo Compensado"

aAdd(aProcess,{"000018",STR0089,"FINA450"}) //"COMPENSACAO ENTRE CARTEIRAS"
aAdd(aItens,	{"000018","01",STR0768,"SE2",1}) //"Compensacao de carteiras - PAGAR"
aAdd(aItens,	{"000018","02",STR0769,"SE1",1}) //"Compensacao de carteiras - RECEBER"

aAdd(aProcess,{"000019",STR0092,"FINA350"}) //"VARIACAO MONETARIA"
aAdd(aItens,	{"000019","01",STR0093,"SE2",1}) //"Compensacao monetaria de contas a pagar"
aAdd(aItens,	{"000019","02",STR0094,"SE1",1}) //"Compensacao monetaria de contas a receber"

aAdd(aProcess,{"000020",STR0095,"FINA430"}) //"RETORNO DE COMUNICACAO BANCARIA A PAGAR"
aAdd(aItens,	{"000020","01",STR0095,"SE2",1}) //"Retorno de comunicacao bancaria a pagar"

If CV4->(FieldPos("CV4_ITSEQ")) > 0
	aAdd(aProcess,{"000021",STR0011+"-"+Upper(STR0412),"FINA050"}) //"CONTAS A PAGAR - RATEIO"//"Rateio"
	aAdd(aItens,	{"000021","01",STR0012+"-"+STR0412,"CV4",1}) //"Inclusao de titulos a pagar"//"Rateio"

	aAdd(aBlq,	{"000021","01",STR0012+"-"+STR0412,"xFilial('CV4')+DTOS(dDataBase)+cSeqCv4+StrZero(n, Len(CV4->CV4_ITSEQ))","CV4"}) //"Inclusao de titulos a pagar"//"Rateio"
EndIf	

aAdd(aProcess,{"000022",STR0486,"FINA300"})  //"RETORNO DE COMUNICACAO BANCARIA (SISPAG)"
aAdd(aItens,	{"000022","01",STR0487,"SE5",2})  //"Baixas/comunicacao bancaria(SISPAG)"
aAdd(aItens,	{"000022","02",STR0487,"SE2",1})  //"Baixas/comunicacao bancaria(SISPAG)"

aAdd(aProcess,{"000023",STR0488,"FINA241"})  //"BORDERO DE PAGAMENTOS"
aAdd(aItens,	{"000023","01",STR0489,"SE2",1})  //"Bordero de Pagamentos-Titulo Original"
aAdd(aItens,	{"000023","02",STR0490,"SE5",2})  //"Bordero de Pagamentos-Baixa Ref.Impostos"
aAdd(aItens,	{"000023","03",STR0491,"SE2",1})  //"Bordero de Pagamentos-Inclusao Ref. PIS"
aAdd(aItens,	{"000023","04",STR0492,"SE2",1})  //"Bordero de Pagamentos-Inclusao Ref. COFINS"
aAdd(aItens,	{"000023","05",STR0493,"SE2",1})  //"Bordero de Pagamentos-Inclusao Ref. CSLL"
aAdd(aItens,	{"000023","06",STR0494,"SE2",1})   //"Bordero de Pagamentos-Inclusao Ref. IRRF"

aAdd(aProcess,{"000024",STR0767,"FINA091"}) //"BAIXAS A PAGAR AUTOMATICA MULTI FILIAIS"
aAdd(aItens,	{"000024","01",STR0056,"SE5",2}) //"Baixas por bordero de pagamento"

aAdd(aProcess,{"000050",STR0096,"MATA125"})  //OK //"CONTRATO DE PARCERIA"
aAdd(aItens,	{"000050","01",STR0097,"SC3",1}) //"Inclusao de contrato"
aAdd(aBlq,	{"000050","01",STR0097,"xFilial('SC3')+cA125Num+GDFieldGet('C3_ITEM')",'SC3', "1", "1"})

aAdd(aProcess,{"000051",STR0099,"MATA110"}) //OK //"SOLICITACAO DE COMPRAS"
aAdd(aItens,	{"000051","01",STR0100,"SC1",1}) //"Inclusao de solicitacao de compras"
aAdd(aItens,	{"000051","02",STR0101,"SC1",1}) //"Aprovacao de solicitacao de compras"
aAdd(aItens,	{"000051","03",STR0765,"SCX",1}) //"Rateio por CC na cotacao"

aAdd(aBlq,	{"000051","01",STR0100,"xFilial('SC1')+cA110Num+GDFieldGet('C1_ITEM')",'SC1', "1", "1"})
aAdd(aBlq,	{"000051","02",STR0101,"xFilial('SC1')+SC1->C1_NUM + SC1->C1_ITEM",'SC1', "1", "1"})
aAdd(aBlq,	{"000051","03",STR0765,"xFilial('SCX')+SC8->(C8_NUM+C8_FORNECE+C8_LOJA+C8_ITEM+C8_NUMPRO)+SCX->CX_ITEM",'SCX', "1", "1"})

aAdd(aProcess,{"000052",STR0102,"MATA121"}) //OK //"PEDIDO DE COMPRAS"
aAdd(aItens,	{"000052","01",STR0103,"SC7",1}) //"Inclusao de pedido de compras - ITENS"
aAdd(aItens,	{"000052","02",STR0453,"SC8",1}) //"Inclusao de pedido de compras por cotacao"
//aAdd(aItens,	{"000052","02",STR0104,"SC7",1}) //"Exclusao de pedido de compras - ITENS"
aAdd(aItens,	{"000052","03",STR0105,"SC7",3}) //"Inclusao de pedido de compras - TOTAL"
//aAdd(aItens,	{"000052","04",STR0106,"SC7",3}) //"Exclusao de pedido de compras - TOTAL"
aAdd(aItens,	{"000052","05",STR0191,"SC1",1})  //"Baixa da Solicitação de Compras - ITENS"
aAdd(aItens,	{"000052","06",STR0192,"SC1",1})  //"Estorno da baixa da Solicitação de Compras- ITENS"
aAdd(aItens,	{"000052","07",STR0710,"SC7",1})  //"Pedido de Compras por Edital"

aAdd(aItens,	{"000052","08",STR0762,"SCH",1})  //"Pedido de Compras - Rateio por CC"

aAdd(aBlq,	{"000052","01",STR0103,STR0107,"SC7", "1", "1"}) //"Inclusao de pedido de compras - ITENS"###"xFilial('SC7')+cA120Num+GDFieldGet('C7_ITEM')"
aAdd(aBlq,	{"000052","02",STR0453,"SC8->(C8_FILIAL+C8_NUM+C8_FORNECE+C8_LOJA+C8_ITEM+C8_NUMPRO)","SC8", "1", "1"}) //"Inclusao de pedido de compras por cotacao"
aAdd(aBlq,	{"000052","03",STR0105,STR0108,"SC7", "1", "1"}) //"Inclusao de pedido de compras - TOTAL"###"xFilial('SC7')+cA120Forn+cA120Loj+cA120Num"
aAdd(aBlq,	{"000052","07",STR0710,"xFilial('SC7')+cA120Num+GDFieldGet('C7_ITEM')","SC7", "1", "1"}) //"Pedido de Compras por Edital"   

aAdd(aBlq,	{"000052","08",STR0762,"xFilial('SCH')+cA120Num+cA120Forn+cA120Loj+GdFieldGet('C7_ITEM',nOrigN,NIL,aOrigHeader,aOrigAcols)+GdFieldGet('CH_ITEM',_nLinhaR)","SCH", "1", "1"}) //"Pedido de Compras - Rateio por CC"


aAdd(aProcess,{"000053",STR0109,"MATA122"}) //OK //"AUTORIZACAO DE ENTREGA"

aAdd(aItens,	{"000053","01",STR0110,"SC7",1}) //"Inclusao de autorizacao de entrega - ITENS"
aAdd(aItens,	{"000053","02",STR0454,"SC8",1}) //"Inclusao de autorizacao de entrega por cotacao "
//aAdd(aItens,	{"000053","02",STR0111,"SC7",1}) //"Exclusao de autorizacao de entrega - ITENS"
aAdd(aItens,	{"000053","03",STR0112,"SC7",3}) //"Inclusao de autorizacao de entrega - TOTAL"
//aAdd(aItens,	{"000053","04",STR0113,"SC7",3}) //"Exclusao de autorizacao de entrega - TOTAL"
aAdd(aItens,	{"000053","04",STR0763,"SCH",1})  //"Autorizacao de Entrega - Rateio por CC"

aAdd(aBlq,	{"000053","01",STR0110,STR0107,"SC7"}) //"Inclusao de autorizacao de entrega - ITENS"###"xFilial('SC7')+cA120Num+GDFieldGet('C7_ITEM')"
aAdd(aBlq,	{"000053","03",STR0112,STR0108,"SC7"}) //"Inclusao de autorizacao de entrega - TOTAL"###"xFilial('SC7')+cA120Forn+cA120Loj+cA120Num"
aAdd(aBlq,	{"000053","04",STR0763,"xFilial('SCH')+cA120Num+cA120Forn+cA120Loj+GdFieldGet('C7_ITEM',nOrigN,NIL,aOrigHeader,aOrigAcols)+GdFieldGet('CH_ITEM',_nLinhaR)","SCH", "1", "1"}) //"Autorizacao de Entrega - Rateio por CC"


aAdd(aProcess,{"000054",STR0114,"MATA103"})  //OK //"DOCUMENTO DE ENTRADA"
aAdd(aItens,	{"000054","01",STR0115,"SD1",1}) //"Inclusao de Documento de Entrada - ITENS"
//aAdd(aItens,	{"000054","02",STR0116,"SD1",1}) //"Exclusao de Documento de Entrada - ITENS"
aAdd(aItens,	{"000054","03",STR0117,"SF1",1}) //"Inclusao de Documento de Entrada - TOTAL"
//aAdd(aItens,	{"000054","04",STR0118,"SF1",1}) //"Exclusao de Documento de Entrada - TOTAL"
aAdd(aItens,	{"000054","05",STR0119,"SD1",1}) //"Inclusao de devolucao de vendas - ITENS"
//aAdd(aItens,	{"000054","06",STR0120,"SD1",1}) //"Exclusao de devolucao de vendas - ITENS"
aAdd(aItens,	{"000054","07",STR0121,"SD1",1}) //"Inclusao de beneficiamento - ITENS"
//aAdd(aItens,	{"000054","08",STR0122,"SD1",1}) //"Exclusao de beneficiamento - ITENS"
aAdd(aItens,	{"000054","09",STR0123,"SDE",1}) //"Inclusao de Documento de Entrada - Rateio por CC"
aAdd(aItens,	{"000054","10",STR0124,"SDE",1}) //"Inclusao de devolucao de vendas - Rateio por CC"
aAdd(aItens,	{"000054","11",STR0125,"SDE",1}) //"Inclusao de beneficiamento  - Rateio por CC"
//aAdd(aItens,	{"000054","12",STR0126,"SDE",1}) //"Exclusao de Documento de Entrada - Rateio por CC"
//aAdd(aItens,	{"000054","13",STR0127,"SDE",1}) //"Exclusao de devolucao de vendas - Rateio por CC"
//aAdd(aItens,	{"000054","14",STR0128,"SDE",1}) //"Exclusao de beneficiamento  - Rateio por CC"
aAdd(aItens,	{"000054","15",STR0193,"SC7",1})  //"Baixa do Pedido de Compras - ITENS"
aAdd(aItens,	{"000054","16",STR0194,"SC7",1}) //"Estorno da Baixa do Pedido de Compras - ITENS"
aAdd(aItens,	{"000054","17",STR0195,"SC7",3})  //"Baixa do Pedido de Compras - TOTAL"
aAdd(aItens,	{"000054","18",STR0196,"SC7",3}) //"Estorno da Baixa do Pedido de Compras - TOTAL"
aAdd(aItens,	{"000054","19",STR0432,"SF1",1}) //'Inclusao de devolucao de vendas - TOTAL'
aAdd(aItens,	{"000054","20",STR0433,"SF1",1}) //'Inclusao de beneficiamento - TOTAL'

aAdd(aBlq,	{"000054","01",STR0115,"xFilial('SD1')+cNFiscal+cSerie+cA100For+cLoja+GdFieldGet('D1_COD')+GdFieldGet('D1_ITEM')","SD1", "1", "1"}) //"Inclusao de Documento de Entrada - ITENS"
aAdd(aBlq,	{"000054","03",STR0117,"xFilial('SF1')+cNFiscal+cSerie+cA100For+cLoja+cTipo","SF1", "1", "1"}) //"Inclusao de Documento de Entrada - TOTAL"
aAdd(aBlq,	{"000054","05",STR0119,"xFilial('SD1')+cNFiscal+cSerie+cA100For+cLoja+GdFieldGet('D1_COD')+GdFieldGet('D1_ITEM')"  ,"SD1", "1", "1"}) //"Inclusao de devolucao de vendas - ITENS"
aAdd(aBlq,	{"000054","07",STR0121,"xFilial('SD1')+cNFiscal+cSerie+cA100For+cLoja+GdFieldGet('D1_COD')+GdFieldGet('D1_ITEM')"  ,"SD1", "1", "1"}) //"Inclusao de beneficiemnto - ITENS"
aAdd(aBlq,	{"000054","09",STR0123,"xFilial('SDE')+cNFiscal+cSerie+cA100For+cLoja+cItNfEntr+GdFieldGet('DE_ITEM')","SDE", "1", "1"}) //"Inclusao de Documento de Entrada - Rateio por CC"
aAdd(aBlq,	{"000054","10",STR0124,"xFilial('SDE')+cNFiscal+cSerie+cA100For+cLoja+cItNfEntr+GdFieldGet('DE_ITEM')","SDE", "1", "1"}) //"Inclusao de devolucao de vendas - Rateio por CC"
aAdd(aBlq,	{"000054","11",STR0125,"xFilial('SDE')+cNFiscal+cSerie+cA100For+cLoja+cItNfEntr+GdFieldGet('DE_ITEM')","SDE", "1", "1"}) //"Inclusao de beneficiamento  - Rateio por CC"
aAdd(aBlq,	{"000054","19",STR0432,"xFilial('SF1')+cNFiscal+cSerie+cA100For+cLoja+cTipo","SF1", "1", "1"}) //'Inclusao de devolucao de vendas - TOTAL'
aAdd(aBlq,	{"000054","20",STR0433,"xFilial('SF1')+cNFiscal+cSerie+cA100For+cLoja+cTipo","SF1", "1", "1"}) //'Inclusao de beneficiamento - TOTAL'

aAdd(aProcess,{"000055",STR0129,"MATA097"}) //OK //"LIBERACAO DE PEDIDO DE COMPRAS"
aAdd(aItens,	{"000055","01",STR0633,"SC7",1}) //"ITENS"
aAdd(aItens,	{"000055","02",STR0634,"SC7",3}) //"TOTAL"

aAdd(aBlq,	{"000055","01",STR0633,"xFilial('SC7')+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_NUM+SC7->C7_ITEM","SC7"}) //"Itens"###"xFilial('SC7')+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_NUM"
aAdd(aBlq,	{"000055","02",STR0634,STR0132,"SC7"}) //"Total"###"xFilial('SC7')+SC7->C7_FORNECE+SC7->C7_LOJA+SC7->C7_NUM"

aAdd(aProcess	,{"000056",STR0467,"MATA235"}) //'Eliminacao de residuos'
aAdd(aItens		,{"000056","01",STR0099,"SC1",1})  //'Solicitacao de compras'
aAdd(aItens		,{"000056","02",STR0102,"SC7",1}) //'Pedido de compras'
aAdd(aItens		,{"000056","03",STR0109,"SC7",1})  //'Autorizacao de entrega'
aAdd(aItens		,{"000056","04",STR0762,"SCH",1})  //"Pedido de Compras - Rateio por CC"

aAdd(aProcess	,{"000057",STR0659,"MATA185"}) //"Encerramento de Pré-Requisição"
aAdd(aItens		,{"000057","01",STR0659,"SCQ",1})  //"Encerramento de Pré-Requisição"

aAdd(aProcess,	{"000080",STR0197,"RSPA100"}) //OK //"LIBERACAO DE PEDIDO DE COMPRAS" //"Cadastro de vagas para contratacao"
aAdd(aItens,	{"000080","01",STR0198,"SQS",1})  //"Inclusao de vaga"

aAdd(aBlq,	{"000080","01",STR0200,"xFilial('SQS')+M->QS_VAGA","SQS"})  //"Inclusao de vagas"
//Deshabilitado - Utilizar fechamento da folha 000085
//aAdd(aProcess,	{"000081",STR0419,"GPEM110"})	//"Contabilizacao da Folha de Pagamento"
//aAdd(aItens,	{"000081","01",STR0420,"SRZ",1})  //"Itens - Contabilizacao da Folha de Pagamento"

aAdd(aProcess,	{"000082",STR0421,"CTBA105"})//"Contabilizacao"
aAdd(aItens,	{"000082","01",STR0422,"CT2",1})//"Itens - Contabilizacao"
aAdd(aItens,	{"000082","02",STR0631,"CT2",1})//"Efetivação de Pré-Lançamento"

aAdd(aProcess,	{"000083",STR0424,"CSAA090"})  //"Quadro de Funcionarios"
aAdd(aItens,	{"000083","01",STR0425,"RBD",1}) //"Quadro de Funcionarios - Inclusao por Funcao"
aAdd(aItens,	{"000083","02",STR0426,"RB8",1}) //"Quadro de Funcionarios - Inclusao por CC"

aAdd(aBlq,	{"000083","01",STR0425,"xFilial('RBD')+SI3->I3_CUSTO+cAnoMes+GDFieldGet('RBD_FUNCAO')","RBD"})  //"Quadro de Funcionarios - Inclusao por Funcao"
aAdd(aBlq,	{"000083","02",STR0426,"xFilial('RB8')+SI3->I3_CUSTO+cAnoMes","RB8"}) //"Quadro de Funcionarios - Inclusao por CC"

aAdd(aProcess,	{"000084",STR0427,"GPEA010"})  //"Cadastro de Funcionarios"
aAdd(aItens,	{"000084","01",STR0428,"SRA",1})  //"Cadastro de Funcionarios - Inclusao Folha (GPE)"
aAdd(aItens,	{"000084","02",STR0429,"SRA",1})  //"Cadastro de Funcionarios - Inclusao por Admissao (RSP)"
aAdd(aItens,	{"000084","03",STR0458,"SRA",1})  //"Alteracao (GPE)"
aAdd(aItens,	{"000084","04",STR0459,"SR3",1})  //"Alteracao Salarial (GPE)"

aAdd(aBlq,	{"000084","01",STR0428,"xFilial('SRA')+M->RA_MAT","SRA"})  //"Cadastro de Funcionarios - Inclusao Folha (GPE)"
aAdd(aBlq,	{"000084","02",STR0429,"xFilial('SRA')+M->RA_MAT","SRA"})  //"Cadastro de Funcionarios - Inclusao por Admissao (RSP)"
aAdd(aBlq,	{"000084","03",STR0458,"xFilial('SRA')+M->RA_MAT","SRA"})  //"Alteracao (GPE)"
aAdd(aBlq,	{"000084","04",STR0459,"xFilial('SRA')+M->RA_MAT+Dtos(M->RA_DATAALT)+M->RA_TIPOALT+'000'","SR3"})  //"Alteracao Salarial (GPE)"


aAdd(aProcess,	{"000085",STR0434,"GPEM120"})	//"Fechamento mensal da folha"
aAdd(aItens,	{"000085","01",STR0435,"SRD",1,.F.})  //"Verba ???"

aAdd(aProcess,	{"000086",STR0460,"GPEA180"}) // 'Transferencia de funcionarios'
aAdd(aItens,	{"000086","01",STR0461		,"SRA",2})  //'Saida'
aAdd(aItens,	{"000086","02",STR0462	,"SRA",2}) // 'Entrada'

aAdd(aBlq,	{"000086","01",STR0461,"xFilial('SRA')+SRA->RA_CC+SRA->RA_MAT","SRA"}) //"Saida "
aAdd(aBlq,	{"000086","02",STR0462,"xFilial('SRA')+SRA->RA_CC+SRA->RA_MAT","SRA"})// 'Entrada'

aAdd(aProcess,	{"000087",STR0463,"GPER200"})  //'Reajuste Salarial'
aAdd(aItens,	{"000087","01",STR0464		,"SR3",1})  //'Inclusao'

aAdd(aProcess,	{"000088",STR0465,"GPCR001"})   //'Dissidio retroativo'
aAdd(aItens,	{"000088","01",STR0466	,"SR3",1})  //'Inclusao de alteracao salarial'	

aAdd(aProcess,	{"000089",STR0582,"GPEM030"})   //"Calculo de Ferias"
aAdd(aItens,	{"000089","01",STR0583,"SRR",1})  //"Inclusao de calculo de ferias"

aAdd(aProcess,	{"000090",STR0584,"GPEM040"})   //"Calculo de Rescisao"
aAdd(aItens,	{"000090","01",STR0585,"SRR",1})  //"Inclusao de calculo de rescisao"

aAdd(aProcess,	{"000091",STR0591,"GPEA070"})    //"Provisao de Ferias/13.Salario"
aAdd(aItens,	{"000091","01",STR0592,"SRT",1})  //"Inclusao de Provisao de Ferias/13.Salario"

aAdd(aProcess,	{"000092",STR0595,"GPEM660"})  //"Movimentacao de Titulos (RC1)"
aAdd(aItens,	{"000092","01",STR0596,"RC1",1})  //"Inclusao de Movimentacao de Titulos (RC1)"

aAdd(aProcess,{"000100",STR0133,"MATA410"})//OK //"PEDIDO DE VENDAS"
aAdd(aItens,	{"000100","01",STR0134,"SC6",1}) //"Inclusao de pedido de vendas - ITENS"
aAdd(aItens,	{"000100","02",STR0135,"SC6",1}) //"Exclusao de pedido de vendas - ITENS"
aAdd(aItens,	{"000100","03",STR0136,"SC5",1}) //"Inclusao de pedido de vendas - TOTAL"
aAdd(aItens,	{"000100","04",STR0137,"SC5",1}) //"Exclusao de pedido de vendas - TOTAL"

aAdd(aBlq	,	{"000100","01",STR0134,'xFilial("SC6")+SC6->C6_NUM+SC6->C6_ITEM+SC6->C6_PRODUTO',"SC6"}) 
aAdd(aBlq	,	{"000100","03",STR0136,'xFilial("SC5")+SC5->C5_NUM',"SC5"}) 

aAdd(aProcess,{"000101",STR0138,"MATA461"}) //OK //"NOTA FISCAL DE SAIDA"
aAdd(aItens,	{"000101","01",STR0139,"SD2",1}) //"Inclusao de Documento de Saida - ITENS"
aAdd(aItens,	{"000101","02",STR0140,"SF2",1}) //"Inclusao de Documento de Saida - TOTAL"
aAdd(aItens,	{"000101","03",STR0766,"AGH",1}) //"Inclusao de Rateios de Documento de Saida - ITENS"

aAdd(aBlq	,	{"000101","01",STR0139,'xFilial("SD2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_ITEM',"SD2"}) 
aAdd(aBlq	,	{"000101","02",STR0140,'xFilial("SF2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA',"SF2"}) 
// Ponto de Lançamento substituido pelo processo "000101" com lDelete = .T.
//aAdd(aProcess,{"000102",STR0141,"MATA520"}) //OK //"EXCLUSAO DE NOTA FISCAL DE SAIDA"
//aAdd(aItens,	{"000102","01",STR0142,"SD2",1}) //"Exclusao de Documento de Saida - ITENS"
//aAdd(aItens,	{"000102","02",STR0143,"SF2",1}) //"Exclusao de Documento de Saida - TOTAL"

aAdd(aProcess,{"000103",STR0632,"MATA440"}) //OK //"LIBERACAO DE PEDIDO DE VENDAS"
aAdd(aItens,	{"000103","01",STR0633,"SC6",1}) //"ITENS"
aAdd(aItens,	{"000103","02",STR0634,"SC5",1}) //"TOTAL"

aAdd(aBlq	,	{"000103","01",STR0633,'xFilial("SC6")+SC6->C6_NUM+SC6->C6_ITEM+SC6->C6_PRODUTO',"SC6"}) 
aAdd(aBlq	,	{"000103","02",STR0634,'xFilial("SC5")+SC5->C5_NUM',"SC5"}) 

aAdd(aProcess,{"000104",STR0675,"MATA530"}) //OK //"PAGAMENTO DA COMISSAO DE VENDEDORES"
aAdd(aItens,	{"000104","01",STR0676,"SE3",3}) //"PAGAMENTO DE COMISSAO"

aAdd(aProcess,{"000150",STR0430,"MATA105"})  //OK //"Solicitacao ao armazem"
aAdd(aItens,	{"000150","01",STR0430,"SCP",1}) //"Solicitacao ao armazem"

aAdd(aBlq	,	{"000150","01",STR0430,'xFilial("SCP")+ca105Num+GDFieldGet("CP_ITEM")+dTOS(dA105Data)',"SCP"}) //"Solicitacao ao armazem"

aAdd(aProcess,{"000151",STR0144,"MATA240"})  //OK //"MOVIMENTOS INTERNOS"
aAdd(aItens, 	{"000151","01",STR0145,"SD3",3}) //"Entrada no estoque - movimentos internos"
aAdd(aItens, 	{"000151","02",STR0146,"SD3",3}) //"Saida do estoque - movimentos internos"

aAdd(aBlq, 		{"000151","01",STR0145,'xFilial("SD3")+If(l240,M->D3_DOC+M->D3_TM+M->D3_COD+"01",cDocumento+cTM+GDFieldGet("D3_COD")+StrZero(n,2))',"SD3"}) //"Entrada no estoque - movimentos internos"
aAdd(aBlq, 		{"000151","02",STR0146,'xFilial("SD3")+If(l240,M->D3_DOC+M->D3_TM+M->D3_COD+"01",cDocumento+cTM+GDFieldGet("D3_COD")+StrZero(n,2))',"SD3"}) //"Saida do estoque - movimentos internos"

aAdd(aProcess,{"000152",STR0147,"MATA250"}) //OK //"PRODUCAO"
aAdd(aItens,	{"000152","01",STR0148,"SD3",3}) //"Entrada no estoque - producao"
aAdd(aItens,	{"000152","02",STR0149,"SD3",3}) //"Saida do estoque - producao"

aAdd(aProcess,{"000153",STR0150,"MATA340"}) //OK //"ACERTO DO INVENTARIO"
aAdd(aItens,	{"000153","01",STR0151,"SD3",3}) //"Entrada - Acerto de inventario "
aAdd(aItens,	{"000153","02",STR0152,"SD3",3}) //"Saida - Acerto de inventario"

aAdd(aProcess,{"000154",STR0479,"ATFA010"})  //"INCLUSAO ATIVO FIXO"
aAdd(aItens,	{"000154","01",STR0480,"SN1",1})   //"Cadastro de Ativo Imobilizado"
aAdd(aItens,	{"000154","02",STR0481,"SN3",1})   //"Saldos e Valores do Ativo"
aAdd(aItens,	{"000154","03",STR0482,"SN4",1})   //"Movimentacoes do Ativo Fixo"

aAdd(aBlq,	{"000154","01",STR0480	,"xFilial('SN1')+M->N1_CBASE+M->N1_ITEM","SN1", "1", "1"})  //"Cadastro de Ativo Imobilizado"
aAdd(aBlq,	{"000154","02",STR0481	,"xFilial('SN3')+M->N1_CBASE+M->N1_ITEM+GDFieldGet('N3_TIPO')+StrZero(n, 10)","SN3", "1", "1"})  //"Saldos e Valores do Ativo"

aAdd(aProcess,{"000155",STR0483,"FATA050"})  //"Metas de Vendas - Faturamento"
aAdd(aItens,	{"000155","01",STR0483,"SCT",1}) //"Metas de Vendas - Faturamento"

aAdd(aProcess,{"000250",STR0153,"MATA953"}) //"APURACAO DE ICMS"
aAdd(aItens,	{"000250","01",STR0153+"-"+STR0163,"SE2",1}) //"Apuracao de ICMS "##"Normal"
aAdd(aItens,	{"000250","02",STR0153+"-"+STR0164,"SE2",1}) //"Apuracao de ICMS "##"Substituicao tributaria proprio estado"
aAdd(aItens,	{"000250","03",STR0153+"-"+STR0165,"SE2",1}) //"Apuracao de ICMS "##"Substituicao tributaria outros estados"
aAdd(aItens,	{"000250","04",STR0153+"-"+STR0166,"SE2",1}) //"Apuracao de ICMS "##"Incentivo Fiscal"

aAdd(aProcess,{"000251",STR0154,"MATA955"}) //"APURACAO DE IPI"
aAdd(aItens,	{"000251","01",STR0154,"SE2",1}) //"Apuracao de IPI"

aAdd(aProcess,{"000252",STR0155,"PCOA100"}) //"PLANILHA ORCAMENTARIA"
aAdd(aItens,	{"000252","01",STR0201,"AK2",1})  //"Itens - Atualização da Planilha "
aAdd(aItens,	{"000252","02",STR0202,"AK2",1})  //"Itens - Revisão da Planilha "
aAdd(aItens,	{"000252","03",STR0203,"AK2",1})  //"Itens - Simulação da Planilha"
aAdd(aItens,	{"000252","04",STR0418,"AK2",1})  //"Itens - Finalizacao Revisão da Planilha"

aAdd(aProcess,{"000255",STR0455,"PCOA330"})  //"Importacao CTB"
aAdd(aItens,	{"000255","01",STR0456,"CT3",1})   //"Saldo Contas Contabeis por CC"
aAdd(aItens,	{"000255","02",STR0457,"CT7",1})  //"Saldo Contas Contabeis"
aAdd(aItens,	{"000255","03",STR0593,"CT4",1})   //"Saldo Contas Contabeis por It.Contabil"
aAdd(aItens,	{"000255","04",STR0594,"CTI",1})   //"Saldo Contas Contabeis por Cl.Valor"     

aAdd(aItens,	{"000255","05",STR0736,"CVY",1})   //"Saldo Contas Contabeis por Outras entidades"

aAdd(aProcess,{"000300", STR0204,"MATA467N"}) //"NOTA DE SAIDA MANUAL E DE BENDEFICIAMENTO A CLIENTE"
aAdd(aItens,	{"000300","01",STR0205, "SD2", 1})  //"Inclusao de Nota de Saida Manual - ITENS"
//aAdd(aItens,	{"000300","02",STR0206,"SD2",1}) //"Exclusao de Nota de Saida Manual - ITENS"
aAdd(aItens,	{"000300","03",STR0207,"SF2",1}) //"Inclusao de Nota de Saida Manual - TOTAL"
//aAdd(aItens,	{"000300","04",STR0208,"SF2",1}) //"Exclusao de Nota de Saida Manual - TOTAL"
aAdd(aItens,	{"000300","05",STR0209, "SD2", 1})  //"Inclusao de Nota de Benefic. a Cliente - ITENS"
//aAdd(aItens,	{"000300","06",STR0210,"SD2",1}) //"Exclusao de Nota de Benefic. a Cliente - ITENS"
aAdd(aItens,	{"000300","07",STR0211,"SF2",1}) //"Inclusao de Nota de Benefic. a Cliente - TOTAL"
//aAdd(aItens,	{"000300","08",STR0212,"SF2",1}) //"Exclusao de Nota de Benefic. a Cliente - TOTAL"

aAdd(aProcess,{"000301", STR0213,"MATA462N"}) //"REMITO DE SAIDA MANUAL E DE BENDEFICIAMENTO A CLIENTE"
aAdd(aItens,	{"000301","01",STR0214,"SD2",1})  //"Inclusao de Remito de Saida Manual - ITENS"
aAdd(aItens,	{"000301","02",STR0215,"SD2",1}) //"Exclusao de Remito de Saida Manual - ITENS"
aAdd(aItens,	{"000301","03",STR0216,"SF2",1}) //"Inclusao de Remito de Saida Manual - TOTAL"
aAdd(aItens,	{"000301","04",STR0217,"SF2",1}) //"Exclusao de Remito de Saida Manual - TOTAL"
aAdd(aItens,	{"000301","05",STR0218,"SD2",1})  //"Inclusao de Remito de Benefic. a Cliente - ITENS"
aAdd(aItens,	{"000301","06",STR0219,"SD2",1}) //"Exclusao de Remito de Benefic. a Cliente - ITENS"
aAdd(aItens,	{"000301","07",STR0220,"SF2",1}) //"Inclusao de Remito de Benefic. a Cliente - TOTAL"
aAdd(aItens,	{"000301","08",STR0221,"SF2",1}) //"Exclusao de Remito de Benefic. a Cliente - TOTAL"

aAdd(aProcess,{"000302", STR0222,"MATA462DN"}) //"REMITO DE DEVOLUCAO (FATURAMENTO)"
aAdd(aItens,	{"000302","01",STR0223,"SD1",1})  //"Inclusao de Remito de devolucao (Faturamento) - ITENS"
aAdd(aItens,	{"000302","02",STR0224,"SD1",1}) //"Exclusao de Remito de devolucao (Faturamento) - ITENS"
aAdd(aItens,	{"000302","03",STR0225,"SF1",1}) //"Inclusao de Remito de devolucao (Faturamento) - TOTAL"
aAdd(aItens,	{"000302","04",STR0226,"SF1",1}) //"Exclusao de Remito de devolucao (Faturamento) - TOTAL"

aAdd(aProcess,{"000303", STR0413,"MATA462R"})//"REMITO DE RETORNO SIMBOLICO (FATURAMENTO)"
aAdd(aItens,	{"000303","01",STR0227,"SD1",1})  //"Inclusao de Remito de Retorno Simbolico (Faturamento) - ITENS"
aAdd(aItens,	{"000303","02",STR0228,"SD1",1}) //"Exclusao de Remito de Retorno Simbolico (Faturamento) - ITENS"
aAdd(aItens,	{"000303","03",STR0229,"SF1",1}) //"Inclusao de Remito de Retorno Simbolico (Faturamento) - TOTAL"
aAdd(aItens,	{"000303","04",STR0230,"SF1",1}) //"Exclusao de Remito de Retorno Simbolico (Faturamento) - TOTAL"

aAdd(aProcess,{"000304", STR0231,"MATA462TN"}) //"REMITO DE TRANSFERENCIA"
aAdd(aItens,	{"000304","01",STR0232,"SD1",1})  //"Inclusao de Remito de Transferencia (Entrada) - ITENS"
aAdd(aItens,	{"000304","02",STR0233,"SD1",1}) //"Exclusao de Remito de Transferencia (Entrada) - ITENS"
aAdd(aItens,	{"000304","03",STR0234,"SF1",1}) //"Inclusao de Remito de Transferencia (Entrada) - TOTAL"
aAdd(aItens,	{"000304","04",STR0235,"SF1",1}) //"Exclusao de Remito de Transferencia (Entrada) - TOTAL"
aAdd(aItens,	{"000304","05",STR0236,"SD2",1})  //"Inclusao de Remito de Transferencia (Saida) - ITENS"
aAdd(aItens,	{"000304","06",STR0237,"SD2",1}) //"Exclusao de Remito de Transferencia (Saida) - ITENS"
aAdd(aItens,	{"000304","07",STR0238,"SF2",1}) //"Inclusao de Remito de Transferencia (Saida) - TOTAL"
aAdd(aItens,	{"000304","08",STR0239,"SF2",1}) //"Exclusao de Remito de Transferencia (Saida) - TOTAL"

aAdd(aProcess,{"000305", STR0240,"MATA102DN"}) //"REMITO DE DEVOLUCAO (COMPRAS)"
aAdd(aItens,	{"000305","01",STR0241,"SD2",1})  //"Inclusao de Remito de Devolucao (Compras) - ITENS"
aAdd(aItens,	{"000305","02",STR0242,"SD2",1}) //"Exclusao de Remito de Devolucao (Compras) - ITENS"
aAdd(aItens,	{"000305","03",STR0243,"SF2",1}) //"Inclusao de Remito de Devolucao (Compras) - TOTAL"
aAdd(aItens,	{"000305","04",STR0244,"SF2",1}) //"Exclusao de Remito de Devolucao (Compras) - TOTAL"

aAdd(aProcess,{"000306", STR0414,"MATA101N"})//"NOTA DE ENTRADA MANUAL"
aAdd(aItens,	{"000306","01",STR0245,"SD1",1})  //"Inclusao de Nota Entrada Normal (Compras) - ITENS"
aAdd(aItens,	{"000306","03",STR0247,"SF1",1}) //"Inclusao de Nota Entrada Normal (Compras) - TOTAL"
aAdd(aItens,	{"000306","05",STR0249,"SD1",1})  //"Inclusao de Nota Entrada Beneficiamento (Compras) - ITENS"
aAdd(aItens,	{"000306","06",STR0250,"SD1",1}) //"Exclusao de Nota Entrada Beneficiamento (Compras) - ITENS"
aAdd(aItens,	{"000306","07",STR0251,"SF1",1}) //"Inclusao de Nota Entrada Beneficiamento (Compras) - TOTAL"
aAdd(aItens,	{"000306","08",STR0252,"SF1",1}) //"Exclusao de Nota Entrada Beneficiamento (Compras) - TOTAL"
aAdd(aItens,	{"000306","09",STR0253,"SD1",1})  //"Inclusao de Nota Entrada Desp.Importacao (Compras) - ITENS"
aAdd(aItens,	{"000306","10",STR0254,"SD1",1}) //"Exclusao de Nota Entrada Desp.Importacao (Compras) - ITENS"
aAdd(aItens,	{"000306","11",STR0255,"SF1",1}) //"Inclusao de Nota Entrada Desp.Importacao (Compras) - TOTAL"
aAdd(aItens,	{"000306","12",STR0256,"SF1",1}) //"Exclusao de Nota Entrada Desp.Importacao (Compras) - TOTAL"
aAdd(aItens,	{"000306","13",STR0257,"SD1",1})  //"Inclusao de Nota Entrada Conhecimento Frete (Compras) - ITENS"
aAdd(aItens,	{"000306","14",STR0258,"SD1",1}) //"Exclusao de Nota Entrada Conhecimento Frete (Compras) - ITENS"
aAdd(aItens,	{"000306","15",STR0259,"SF1",1}) //"Inclusao de Nota Entrada Conhecimento Frete (Compras) - TOTAL"
aAdd(aItens,	{"000306","16",STR0260,"SF1",1}) //"Exclusao de Nota Entrada Conhecimento Frete (Compras) - TOTAL"

aAdd(aProcess,{"000307", STR0261,"MATA102N"}) //"REMITO DE ENTRADA MANUAL E DE BENEFICIAMENTO A CLIENTE"
aAdd(aItens,	{"000307","01",STR0262,"SD1",1})  //"Inclusao de Remito de Entrada Manual - ITENS"
aAdd(aItens,	{"000307","02",STR0263,"SD1",1}) //"Exclusao de Remito de Entrada Manual - ITENS"
aAdd(aItens,	{"000307","03",STR0264,"SF1",1}) //"Inclusao de Remito de Entrada Manual - TOTAL"
aAdd(aItens,	{"000307","04",STR0265,"SF1",1}) //"Exclusao de Remito de Entrada Manual - TOTAL"
aAdd(aItens,	{"000307","05",STR0218,"SD1",1})  //"Inclusao de Remito de Benefic. a Cliente - ITENS"
aAdd(aItens,	{"000307","06",STR0219,"SD1",1}) //"Exclusao de Remito de Benefic. a Cliente - ITENS"
aAdd(aItens,	{"000307","07",STR0220,"SF1",1}) //"Inclusao de Remito de Benefic. a Cliente - TOTAL"
aAdd(aItens,	{"000307","08",STR0221,"SF1",1}) //"Exclusao de Remito de Benefic. a Cliente - TOTAL"

aAdd(aProcess,{"000308", STR0266,"MATA465N"}) //"NOTA DE DEBITO A CLIENTE"
aAdd(aItens,	{"000308","01",STR0267,"SD2",1})  //"Inclusao de Nota de Debito a Cliente - ITENS"
//aAdd(aItens,	{"000308","02",STR0268,"SD2",1}) //"Exclusao de Nota de Debito a Cliente - ITENS"
aAdd(aItens,	{"000308","03",STR0269,"SF2",1}) //"Inclusao de Nota de Debito a Cliente - TOTAL"
//aAdd(aItens,	{"000308","04",STR0270,"SF2",1}) //"Exclusao de Nota de Debito a Cliente - TOTAL"

aAdd(aProcess,{"000309", STR0271,"MATA465N"}) //"NOTA DE CREDITO A CLIENTE"
aAdd(aItens,	{"000309","01",STR0272,"SD1",1})  //"Inclusao de Nota de Credito a Cliente - ITENS"
//aAdd(aItens,	{"000309","02",STR0273,"SD1",1}) //"Exclusao de Nota de Credito a Cliente - ITENS"
aAdd(aItens,	{"000309","03",STR0274,"SF1",1}) //"Inclusao de Nota de Credito a Cliente - TOTAL"
//aAdd(aItens,	{"000309","04",STR0275,"SF1",1}) //"Exclusao de Nota de Credito a Cliente - TOTAL"

aAdd(aProcess,{"000310", STR0276,"MATA466N"}) //"NOTA DE DEBITO A FORNECEDOR"
aAdd(aItens,	{"000310","01",STR0277,"SD1",1})  //"Inclusao de Nota de Debito a Fornecedor - ITENS"
//aAdd(aItens,	{"000310","02",STR0278,"SD1",1}) //"Exclusao de Nota de Debito a Fornecedor - ITENS"
aAdd(aItens,	{"000310","03",STR0279,"SF1",1}) //"Inclusao de Nota de Debito a Fornecedor - TOTAL"
//aAdd(aItens,	{"000310","04",STR0280,"SF1",1}) //"Exclusao de Nota de Debito a Fornecedor - TOTAL"

aAdd(aProcess,{"000311", STR0281,"MATA466N"}) //"NOTA DE CREDITO A FORNECEDOR"
aAdd(aItens,	{"000311","01",STR0282,"SD1",1})  //"Inclusao de Nota Propria - ITENS"
aAdd(aItens,	{"000311","02",STR0284,"SF1",1}) //"Inclusao de Nota Propria - TOTAL"
aAdd(aItens,	{"000311","03",STR0677,"SD2",1})  //"Inclusao de Nota emitida pelo Fornecedor - ITENS"
aAdd(aItens,	{"000311","04",STR0679,"SF2",1}) //"Inclusao de Nota emitida pelo Fornecedor - TOTAL"


aAdd(aProcess,{"000312", STR0286,"MATA466N"}) //"RECIBO DE SERVICOS (COMPRAS)"
aAdd(aItens,	{"000312","01",STR0287,"SD1",1})  //"Inclusao de Recibo de Servicos (Compras) - ITENS"
aAdd(aItens,	{"000312","02",STR0288,"SD1",1}) //"Exclusao de Recibo de Servicos (Compras) - ITENS"
aAdd(aItens,	{"000312","03",STR0289,"SF1",1}) //"Inclusao de Recibo de Servicos (Compras) - TOTAL"
aAdd(aItens,	{"000312","04",STR0290,"SF1",1}) //"Exclusao de Recibo de Servicos (Compras) - TOTAL"

aAdd(aProcess,{"000313", STR0653,"FINA085A"}) //"ORDENS DE PAGAMENTO"
aAdd(aItens,	{"000313","01",STR0654,"SEK",1}) //"Ordens de Pagamento - Baixa de Titulo"
aAdd(aItens,	{"000313","02",STR0655,"SEK",1}) //"Ordens de Pagamento - Pagamento Antecipado"
aAdd(aItens,	{"000313","03",STR0656,"SEK",1}) //"Ordens de Pagamento - Cheque de Terceiros"
aAdd(aItens,	{"000313","04",STR0657,"SEK",1}) //"Ordens de Pagamento - Cheque Proprio"
aAdd(aItens,	{"000313","05",STR0658,"SEK",1}) //"Ordens de Pagamento - Geracao de Retencao"

aAdd(aProcess,{"000314", "RECALCULO DO CUSTO MEDIO","MATA330"}) //"RECALCULO DO CUSTO MEDIO"
aAdd(aItens,	{"000314","01","CUSTO DE ENTRADAS","SD1",1}) //cPadrao = 641/682/681
aAdd(aItens,	{"000314","02","CUSTO DE MOVIMENTOS INTERNOS","SD3",1}) //cPadrao = 666/670/672/668/679/680
aAdd(aItens,	{"000314","03","CUSTO DE SAIDAS","SD2",1}) //cPadrao = 678/
// Lançamento do CTB 667 e 669 nao estao sendo tratados

aAdd(aProcess,{"000350", STR0400,"PMSA110"})  //"Geracao de projeto"
aAdd(aItens,	{"000350","01",STR0401,"AF9",1}) //"Geracao de tarefas"
aAdd(aItens,	{"000350","02","Historico da revisão de Tarefas","AF9",1}) //"Historico da revisão de Tarefas","AF9"

aAdd(aProcess,{"000351", STR0586	,"PMSA200"})  //"Mudanca de fase do projeto"
aAdd(aItens,	{"000351","01",STR0587	,"AFC",1}) //"EDT Principal"
aAdd(aItens,	{"000351","02",STR0588	,"AF9",1}) //"Tarefas      "
aAdd(aItens,	{"000351","03",STR0589	,"AFA",1}) //"Produtos e recursos"
aAdd(aItens,	{"000351","04",STR0590	,"AFB",1}) //"Despesas"

aAdd(aBlq,	{"000351","01",STR0587,"AFC->(AFC_FILIAL+AFC_PROJET+AFC_REVISA+AFC_EDT+AFC_ORDEM)","AFC"}) //"EDT Principal"			
aAdd(aBlq,	{"000351","02",STR0588,"AF9->(AF9_FILIAL+AF9_PROJET+AF9_REVISA+AF9_TAREFA+AF9_ORDEM)","AF9"}) //"Tarefas"
aAdd(aBlq,	{"000351","03",STR0589,"AFA->(AFA_FILIAL+AFA_PROJET+AFA_REVISA+AFA_TAREFA+AFA_ITEM+AFA_PRODUT+AFA_RECURS)","AFA"}) //"Produtos e recursos"
aAdd(aBlq,	{"000351","04",STR0590,"AFB->(AFB_FILIAL+AFB_PROJET+AFB_REVISA+AFB_TAREFA+AFB_ITEM)","AFB"}) //"Despesas"			

/*
aAdd(aProcess, {"000352", "Inicio revisao de projeto"	,"PMSA210"})  
aAdd(aItens,	{"000352","01","EDT Principal (rev. inicial)"			,"AFC",1}) 
aAdd(aItens,	{"000352","02","Tarefas (rev. inicial)"					,"AF9",1}) 
aAdd(aItens,	{"000352","03","Produtos e recursos (rev. inicial)"	,"AFA",1}) 
aAdd(aItens,	{"000352","04","Despesas (rev. inicial)"					,"AFB",1}) 

aAdd(aItens,	{"000352","11","EDT Principal (rev. nova)"			,"AFC",1}) 
aAdd(aItens,	{"000352","12","Tarefas (rev. nova )"					,"AF9",1}) 
aAdd(aItens,	{"000352","13","Produtos e recursos (rev. nova)"	,"AFA",1}) 
aAdd(aItens,	{"000352","14","Despesas (rev. nova)"					,"AFB",1}) 
aAdd(aProcess, {"000353", "Final revisao de projeto"	,"PMSA210"})  
aAdd(aItens,	{"000353","01","EDT Principal"			,"AFC",1}) 
aAdd(aItens,	{"000353","02","Tarefas      "			,"AF9",1}) 
aAdd(aItens,	{"000353","03","Produtos e recursos"	,"AFA",1}) 
aAdd(aItens,	{"000353","04","Despesas      "			,"AFB",1}) 
*/

aAdd(aProcess,{"000354",STR0606,"CNTA200"})//"PLANILHA DE CONTATO"
aAdd(aItens,{"000354","01",STR0607,"CNA",1})//"Inclusão de Planilha - Total"
aAdd(aItens,{"000354","02",STR0608,"CNB",1})//"Inclusão de Planilha - Items"
aAdd(aItens,{"000354","03",STR0609,"CNA",1})//"Revisão de Planilha - Total"
aAdd(aItens,{"000354","04",STR0610,"CNB",1})//"Revisão de Planilha - Items"

aAdd(aBlq,{"000354","01",STR0607,"xFilial('CNA')+M->CNA_CONTRA+M->CNA_REVISA+M->CNA_NUMERO","CNA", "1", "1"})//"Inclusão de Planilha - Total"
aAdd(aBlq,{"000354","02",STR0608,"xFilial('CNB')+M->CNA_CONTRA+M->CNA_REVISA+M->CNA_NUMERO+GDFieldGet('CNB_ITEM')","CNB", "1", "1"})//"Inclusão de Planilha - Items"

aAdd(aProcess,{"000355",STR0611,"CNTA120"})//"MEDIÇÃO DE CONTATO"
aAdd(aItens,	{"000355","01",STR0612,"CND",1})													//"Medição de Contrato - Total"
aAdd(aItens,	{"000355","02",STR0613,"CNE",1})													//"Medição de Contrato - Items" 	
aAdd(aItens,	{"000355","03",STR0711,"CND",1})//"Encerramento da Medição"
aAdd(aItens,	{"000355","04",STR0712,"CNE",1})//"Encer. Medição: Itens Contrato" 

If AliasInDic("CNZ")
	aAdd(aItens,	{"000355","05",STR0713,"CNZ",2})//"Encer. Medição: Rateio Itens Contrato s/ Planilha"
	aAdd(aItens,	{"000355","06",STR0714,"CNZ",2})//"Encer. Medição: Rateio Itens Contrato c/ Planilha"
Endif

aAdd(aBlq,{"000355","01",STR0612,"xFilial('CND')+M->CND_CONTRA+M->CND_REVISA+M->CND_NUMERO+M->CND_NUMMED","CND", "1", "1"})//"Medição de Contrato - Total"
aAdd(aBlq,{"000355","02",STR0613,"xFilial('CNE')+M->CND_CONTRA+M->CND_REVISA+M->CND_NUMERO+M->CND_NUMMED+GDFieldGet('CNE_ITEM')","CNE", "1", "1"})//"Medição de Contrato - Items"

aAdd(aProcess,{"000356",STR0628,"PCOA530"}) //"Liberacao de Solicitacao de Contingencia"
aAdd(aItens,{"000356","01",STR0629 + STR0628,"ALJ",1}) //"Lancamento de Contingencia"
aAdd(aItens,{"000356","02","Empenho de Contingencia" + STR0628,"ALJ",1}) //"Empenho de Contingencia"

aAdd(aProcess,{"000357",STR0636,"CNTA110"})//"Cronograma do Contrato"
aAdd(aItens,{"000357","01",STR0637,"CNF",2})//"Cronograma Financeiro"
//ordem 2: CNS_FILIAL+CNS_CONTRA+CNS_REVISA+CNS_CRONOG+CNS_PARCEL+CNS_PLANI+CNS_ITEM
aAdd(aItens,{"000357","02",STR0715,"CNS",1}) // "Cronograma Fisico - Proporcionalidade do item de contrato"

aAdd(aBlq,{"000357","01",STR0637,"xFilial('CNF')+M->CNF_CONTRA+M->CNF_REVISA+M->CNF_NUMERO+GDFieldGet('CNF_COMPET',nParc)","CNF", "1", "1"})//Cronograma Financeiro

aAdd(aProcess,{"000358",STR0638,"PCOXPNJ"})//"Planejamento orcamentario"
aAdd(aItens,{"000358","01",STR0639,"ALY",1})//


aAdd(aProcess,{"000359",STR0640,"FINA550"})  //"Caixinha"
aAdd(aItens,{"000359","01",STR0641,"SET",1})  //"Inclusao Caixinha"
aAdd(aItens,{"000359","02",STR0642,"SEU",1}) //"Inclusao Movimento Caixinha"
aAdd(aItens,{"000359","03",STR0674,"SEU",1}) //"Reposição Caixinha"

aAdd(aBlq,{"000359","01",STR0641,"xFilial('SET')+M->ET_CODIGO","SET", "1", "2", "3"})//"Inclusao Caixinha"
aAdd(aBlq,{"000359","02",STR0642,"xFilial('SEU')+M->EU_NUM","SEU", "1", "2", "3"})  //"Inclusao Movimento Caixinha"
aAdd(aBlq,{"000359","03",STR0674,"xFilial('SEU')+M->EU_NUM","SEU", "1", "2", "3"})  //"Reposição Caixinha"

If cPaisLoc $ "ARG|CHI|PAR|URU|BOL"
	aAdd(aProcess,{"000360",STR0666,"FINA089"}) //"Baixas de Cheques e Transferencias"
	aAdd(aItens,	{"000360","01",STR0661,"SE5",1}) //"Baixa dos títulos recebidos do Banco"
	aAdd(aItens,	{"000360","02",STR0662,"SE5",1}) //"Rejeitar cheque"
	aAdd(aItens,	{"000360","03",STR0663,"SE5",1}) //"Cancelar rejeição de cheque"
	aAdd(aItens,	{"000360","04",STR0664,"SE5",1}) //"Cancelar entrada de cheque"
	aAdd(aItens,	{"000360","05",STR0665,"SE5",1}) //"Credenciar cheques automaticamente"	
EndIf

If cPaisLoc == "ARG"
	aAdd(aProcess, {"000361",STR0667,"FINA087A"}) //'Recibos de Cobranza'
	aAdd(aItens,	{"000361","01" ,STR0668,"SEL",1}) // Recibos de Cobranza - Cheque
	aAdd(aItens,	{"000361","02" ,STR0669,"SEL",1}) // Recibos de Cobranza - Recebimento Antecipado
	aAdd(aItens,	{"000361","03" ,STR0670,"SEL",1}) // Recibos de Cobranza - Geracao de Retencao
	aAdd(aItens,	{"000361","04" ,STR0671,"SEL",1}) // Recibos de Cobranza - En Efectivo
	aAdd(aItens,	{"000361","05" ,STR0672,"SEL",1}) // Recibos de Cobranza - Deposito
	aAdd(aItens,	{"000361","06" ,STR0673,"SEL",1}) // Recibos de Cobranza - Transferencia Bancaria (TB)
	aAdd(aItens,	{"000361","07" ,STR0725,"SEL",1}) // Recibos de Cobranza - Estorno de Cheque
	aAdd(aItens,	{"000361","08" ,STR0726,"SEL",1}) // Recibos de Cobranza - Estorno de Recebimento Antecipado
	aAdd(aItens,	{"000361","09" ,STR0727,"SEL",1}) // Recibos de Cobranza - Estorno de Geracao de Retencao
	aAdd(aItens,	{"000361","10" ,STR0728,"SEL",1}) // Recibos de Cobranza - Estorno de En Efectivo
	aAdd(aItens,	{"000361","11" ,STR0729,"SEL",1}) // Recibos de Cobranza - Estorno de Deposito
EndIf

aAdd(aProcess,{"000362",STR0680,"MATA468N"}) //"Geração de Notas (Faturamento)"
aAdd(aItens,	{"000362","01",STR0681,"SD2",1}) //"Geração de Notas (Faturamento) - ITENS"
aAdd(aItens,	{"000362","02",STR0682,"SF2",1}) //"Geração de Notas (Faturamento) - TOTAL"

aAdd(aProcess,{"000374",STR0697,"ATFA350"}) 	 //"Simulação de Depreciação"
aAdd(aItens,	{"000374","01",STR0698,"SNS",1}) //"Movimentos de Simulação: Bens"
aAdd(aItens,	{"000374","02",STR0699,"SNS",1}) //"Movimentos de Simulação: Modificadores de Aquisição"
aAdd(aItens,	{"000374","03",STR0700,"SNS",1}) //"Movimentos de Simulação: Modificadores de Baixa"

//23/07/2010
//Depreciação de Ativo
aAdd(aProcess,	{"000363",STR0686,"ATFA050"}) 		// "Cálculo da Depreciação"
aAdd(aItens,	{"000363","01",STR0723,"SN4",4}) 	//"Conta do Bem"

aAdd(aProcess,	{"000364",STR0687,"ATFA070"}) 		// "Descalculo de Depreciação"
aAdd(aItens,	{"000364","01",STR0723,"SN4",4}) 	//"Conta do Bem"

aAdd(aProcess,	{"000365",STR0688,"ATFA171"}) 		// "Depreciação Acelerada"
aAdd(aItens,	{"000365","01",STR0723,"SN4",4}) 	//"Conta do Bem"
                      
//Transferencia de Ativos
aAdd(aProcess,	{"000366",STR0690,"ATFA250"}) 		// "Aquisição de Transferencia"
aAdd(aItens,	{"000366","01",STR0723,"SN4",4}) 	//"Conta do Bem"
                      
aAdd(aProcess,	{"000368",STR0689,"ATFA060"}) 		// "Transferencia de Ativos"
aAdd(aItens,	{"000368","01",STR0720,"SN3",4}) 	//"Transferencia Contábil"	
aAdd(aItens,	{"000368","02",STR0721,"SN3",4}) 	//"Transferencia Filial - Origem"	
aAdd(aItens,	{"000368","03",STR0722,"SN3",4}) 	//"Transferencia Filial - Destino"

//Ampliação
aAdd(aProcess,	{"000369",STR0692,"ATFA150"}) 		// "Ampliação"
aAdd(aItens,	{"000369","01",STR0723,"SN4",4}) 	//"Conta do Bem"	

//Baixa
aAdd(aProcess,	{"000370",STR0703,"ATFA030"}) 		// "Baixa com Cálculo de Depreciação"	
aAdd(aItens,	{"000370","01",STR0723,"SN4",4}) 	//"Conta do Bem"	

aAdd(aProcess,	{"000371",STR0694,"ATFA035"}) 		// "Baixa sem Calculo de depreciação"	
aAdd(aItens,	{"000371","01",STR0723,"SN4",4}) 	//"Conta do Bem"

aAdd(aProcess,	{"000372",STR0695,"ATFA040"}) 		// "Baixa de Adiantamento com Calculo de depreciação"
aAdd(aItens,	{"000372","01",STR0723,"SN4",4}) 	//"Conta do Bem"

aAdd(aProcess,	{"000373",STR0705,"ATFA045"}) 		// ""Baixa de Adiantamento sem Calculo de depreciação" 
aAdd(aItens,	{"000373","01",STR0723,"SN4",4}) 	//"Conta do Bem"

aAdd(aProcess,{"000375",STR0701,"PCOA009"}) 	 //"Importação de arquivos"
aAdd(aItens,	{"000375","01",STR0702,"AMJ",1}) //"Importação de arquivos XML"
aAdd(aProcess,	{"000376",STR0716,"MATA120"})//"Rateio PC"

If AliasInDic("SCH")
	aAdd(aItens,	{"000376","01",STR0717,"SCH",1})//"Rateio Pedido de Compra"
	aAdd(aBlq,		{"000376","01",STR0717,"xFilial('SCH')+cA120Num+cA120Forn+cA120Loj+GdFieldGet('C7_ITEM',nOrigN,NIL,aOrigHeader,aOrigAcols)+GdFieldGet('CH_ITEM',_nLinhaR)","SCH"})//"Rateio Pedido de Compra"
EndIf

If RA2->(FieldPos("RA2_CC")) > 0 .And. GetRpoRelease() >= "R7"

	aAdd(aProcess,	{"000377",STR0730,"TRMA050"})//"Registro de Treinamento"
	aAdd(aItens,	{"000377","01",STR0731,"RA2",1,,,"1"}) //"Inclusão de Treinamento"
	
	aAdd(aBlq,		{"000377","01",STR0731,"xFilial('RA2')+cCod+GdFieldGet('RA2_CURSO')+GdFieldGet('RA2_TURMA')+GdFieldGet('RA2_CC')","RA2", "1", "2"})//"Inclusão de Treinamento"
	aAdd(aBlq,		{"000377","02",STR0734,"xFilial('RA8')+cCod+GdFieldGet('RA8_SEQ')","RA8", "1", "2"})//"Inclusão de Planejamento Treinamento"

Endif

For nx := 1 to Len(aProcess)
	dbSelectArea("AK8")
	dbSetOrder(1)
	If !dbSeek(xFilial()+aProcess[nx][1])
		RecLock("AK8",.T.)
		AK8->AK8_VISUAL	:= "2"
	Else
		RecLock("AK8",.F.)
	EndIf		
	AK8->AK8_FILIAL	:= xFilial("AK8")
	AK8->AK8_CODIGO := aProcess[nx][1]
	AK8->AK8_DESCRI	:= aProcess[nx][2]
	AK8->AK8_FUNCAO := aProcess[nx][3]	
	MsUnlock()
	aAdd(aRecAK8,AK8->(RecNo()))
Next nx

For nx := 1 to Len(aItens)
	dbSelectArea("AK8")
	dbSetOrder(1)
	MsSeek(xFilial()+aItens[nx,1])

	dbSelectArea("AKB")
	dbSetOrder(1)
	If !dbSeek(xFilial()+aItens[nx,1]+aItens[nx,2])
		RecLock("AKB",.T.)
		AKB->AKB_CFGON			:= "2"
	Else
		If Len(aItens[nX]) < 6 .Or. aItens[nX,6]
			RecLock("AKB",.F.)
		Else
			aAdd(aRecAKB,AKB->(RecNo()))
			Loop
		Endif
	EndIf		
	AKB->AKB_FILIAL		:= xFilial("AKB")
	AKB->AKB_PROCES		:= aItens[nx,1]
	AKB->AKB_ITEM			:= aItens[nx,2]
	AKB->AKB_DESCRI		:= AllTrim(AK8->AK8_DESCRI)+" - "+aItens[nx,3]
	AKB->AKB_ENTIDA		:= aItens[nx,4]
	AKB->AKB_INDICE		:= aItens[nx,5]  
	If (AKB->(FieldPos("AKB_ESTORN")) # 0 ) .And. Len(aItens[nx])== 8
		AKB->AKB_ESTORN := aItens[nx,8]
	EndIf	
	MsUnlock()
	aAdd(aRecAKB,AKB->(RecNo()))
Next nx


For nx := 1 to Len(aBlq)
	dbSelectArea("AK8")
	dbSetOrder(1)
	MsSeek(xFilial()+aBlq[nx,1])

	dbSelectArea("AKA")
	dbSetOrder(1)
	If !dbSeek(xFilial()+aBlq[nx,1]+aBlq[nx,2])
		RecLock("AKA",.T.)
		AKA->AKA_CFGON			:= "2"		
	Else
		RecLock("AKA",.F.)
	EndIf
	AKA->AKA_FILIAL		:= xFilial("AKA")
	AKA->AKA_PROCES		:= aBlq[nx][1]
	AKA->AKA_ITEM		:= aBlq[nx][2]
	AKA->AKA_DESCRI		:= AllTrim(AK8->AK8_DESCRI)+" - "+aBlq[nx][3]
	AKA->AKA_CHAVE		:= aBlq[nx][4]
	AKA->AKA_ENTIDA	:= aBlq[nx][5]
	If Len(aBlq[nx]) > 5
		If 	(AKA->(FieldPos("AKA_GRADE")) > 0 ) .And. ;
			(AKA->(FieldPos("AKA_VLDBLQ")) > 0 )
			AKA->AKA_GRADE	:= aBlq[nx][6]
			If Empty(AKA->AKA_VLDBLQ)
				AKA->AKA_VLDBLQ	:= aBlq[nx][7]
			EndIf	
        EndIf
	EndIf
	MsUnlock()
	aAdd(aRecAKA,AKA->(RecNo()))
Next nx

If !File("CHKLCT.PCO")
	dbSelectArea("AK8")
	dbSetOrder(1) 
	dbSeek(xFilial())
	While !Eof() .And. xFilial() == AK8->AK8_FILIAL
		If AK8->AK8_CODIGO <= "900000" .And. aScan(aRecAK8,AK8->(RecNo())) <= 0 
			RecLock("AK8",.F.,.T.)
			dbDelete()
			MsUnlock()
		EndIf
		dbSkip()
	End
	dbSelectArea("AKB")
	dbSetOrder(1)
	dbSeek(xFilial())
	While !Eof() .And. xFilial() == AKB->AKB_FILIAL
		If AKB->AKB_PROCES <= "900000" .And. aScan(aRecAKB,AKB->(RecNo())) <= 0 
			RecLock("AKB",.F.,.T.)
			dbDelete()
			MsUnlock()
		EndIf
		dbSkip()
	End
	dbSelectArea("AKA")
	dbSetOrder(1) 
	dbSeek(xFilial())
	While !Eof() .And. xFilial() == AKA->AKA_FILIAL
		If AKA->AKA_PROCES <= "900000" .And. aScan(aRecAKA,AKA->(RecNo())) <= 0 
			RecLock("AKA",.F.,.T.)
			dbDelete()
			MsUnlock()
		EndIf
		dbSkip()
	End
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoIniLan³ Autor ³ Edson Maricate         ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao inicializacao da gravacao dos lancamentos do SIGAPCO   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoIniLan(cProcesso,lDelBlq)
Local nUltProc
Local nX, aProcDep
Local lSolicCT  := .F. //Verifica se Ativa solicitação de saldo de contingencia

Default lDelBlq := .T.

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"

	lSolicCT  := (SuperGetMV("MV_PCOSDCT",.F.,.F.)) //Verifica se Ativa solicitação de saldo de contingencia
	
	//*********************************************************
	// Prepara variavel de controle do estorno da contigencia *
	//*********************************************************
	If  lSolicCT .and. cProcesso<>"000356"
		lCtgOk	:= .F. // retorna o valor padrão 
		PcoCtngRes(.t.) // Zera o vetor com o Backup dos dados da Contigencia
	EndIf

	If lDelBlq
		PcoChkBlq()
	EndIf

	cIDLan		:= StrZero(1,Len(AKD->AKD_ID))
	lDetLanc		:= .F.
	aRecBlq		:= {}
	aRecLanc	:= {}

	If aScan( aMudouAcols , {|x| x[1]==cProcesso})==0
		aAdd( aMudouAcols , {cProcesso,.F.} )
	EndIf

	If Empty(cPcoLote)
		nSaveSX8	:= GetSX8Len()
	EndIf
    
    //adiciona no array aPcoProc (Static )e insere um array com 
    // 1 - Codigo do Processo
    // 2 - Logico .F.  (lDetLan - qdo grava um lcto em pcodetlan muda para .T.)
    // 3 - array contendo os recnos AKD referente ao bloqueio
    // 4 - array contendo os recnos dos lancamentos (AKD)
    // 5 - NUMERO DO LOTE (VERIFICAR O Q COLOCA)
    // 6 - NUMERO SX8 (OS Q JA ESTAO RESERVADOS)
    // 7 - ID DO LANCAMENTO
    
	aAdd(aPcoProc, aClone(Array(7)) )
	nUltProc := Len(aPcoProc)
	aPcoProc[nUltProc, PCO_PROC 	] 	:= cProcesso
	aPcoProc[nUltProc, PCO_LDETLAN 	] 	:= .F.
	aPcoProc[nUltProc, PCO_REGBLOQ 	] 	:= aClone({})
	aPcoProc[nUltProc, PCO_REGLANC 	] 	:= aClone({})
	aPcoProc[nUltProc, PCO_LOTE 	] 	:= ""
	aPcoProc[nUltProc, PCO_SAVESX8 	] 	:= GetSX8Len()
	aPcoProc[nUltProc, PCO_IDLAN 	] 	:= StrZero(1,Len(AKD->AKD_ID))

	//abre arquivos 
	If nUltProc == 1

		PcoAbreArq(cProcesso)

		aProcDep := PcoProcRelac(cProcesso)
		For nX := 1 TO Len(aProcDep)
			PcoAbreArq(aProcDep[nX])			
		Next // nX

	EndIf	
EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoDetLan³ Autor ³ Edson Maricate         ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de geracao dos lancamentos nas contas orcamentarias    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoDetLan( cProcesso, cItem, cPrograma, lDeleta, cProcDel, cAKDStatus, lAtuSld )
Local aArea		:= GetArea()
Local aAreaAKC		
Local aAreaAKB		
Local aAreaAKD		
Local aAreaSX3
Local aRecAKD		:= {}
Local cChave		:= ""
Local lAtivo		:= .F.
Local nx
Local nZ, cNomCpo := "", aCposNew := {}
Local lFoundAKC
Local nLinhas := 1, aCposForm := {}, aCpos_Form := {}
Local nY, nTam, nElemChk, nPosCpo, cContCpo, aCposArray := {}
Local nRec_AKD	:= 0
Local lNotBlind	:= .F.
Local nUltProc	:= Len(aPcoProc)
Local lGrvComp := .f.

Local cQryAKD	:= ""
Local cAliasAKD	:= ""
Local lSolicCT	:= .F. //Verifica se Ativa solicitação de saldo de contingencia
Local lSeek 	:= .T.
Local lAKDChv	:= .F.

#IFDEF TOP
	Local cQuery := "" 
	Local cAliasQry := ""
#ENDIF       
DEFAULT lDeleta 	:= .F.
DEFAULT cProcDel 	:= ""
DEFAULT cAKDStatus 	:= "2"
DEFAULT lAtuSld 	:= ( cPrograma <> "PCOA310" )

//--------------------------------------------------
//Correção da atualização de saldos para criar as 
// tabelas AKS e AKT em ambientes em que estas 
// tabelas ainda não existem. A não existência 
// da tabela impacta no bloqueio dos lançamentos 
// de integração
//--------------------------------------------------
dbSelectArea("AKT")
dbSelectArea("AKS")

If SuperGetMV("MV_PCOINTE",.T.,"2")=="1"

	aAreaSX3 := SX3->(GetArea())
	lNotBlind	:= !IsBlind()
	lSolicCT	:= (SuperGetMV("MV_PCOSDCT",.F.,.F.)) //Verifica se Ativa solicitação de saldo de contingencia
	lAKDChv	:= ExistBlock("PCOAKDCHV")
	lGrvComp := ExistBlock("PCOGRVCOM")
	cAliasQry := GetNextAlias()

	//***************************************************************
	//      Data: 12/08/09 - Acacio Egas                            *
	// Verrifica se a PcoDetLan foi chamada dentro de uma Transacao.*
	// Neste caso nao se pode manipular as Tabelas AKS e AKT dentro *
	// da transacao. A atualização sera feita na PcoFinLan.         *
	//***************************************************************
	If Intransact()
		lDetTransa := .T.
	EndIf
	
	//*************************************************
	// Utilizada para controlar se gerou DetLan,      *
	//  se nao passar executa RollBack da Contigencia *
	//*************************************************
	If  lSolicCT .and. cProcesso<>"000356"
		lCtgOk := .T.
	EndIf


	//colocado este retorno para quando as rotinas que chamar pcodetlan()
	//nao for chamado entre as funcoes PcoIniLan() e PcoFinLan()
	If Empty(aPcoProc)
		RestArea(aArea)
		Return
	EndIf	

	aAreaAKC := AKC->(GetArea())
	aAreaAKB := AKB->(GetArea())
	aAreaAKD := AKD->(GetArea())

	lFoundAKC := PcoExistLc(cProcesso,cItem,"1")

	dbSelectArea("AKB")
	dbSetOrder(1)
	If MsSeek(xFilial()+cProcesso+cItem) .And. (lFoundAKC .OR.AKB->AKB_CFGON == "1")

		aCposForm := PcoCposForm(3)
		/*
		Descricao do vetor aCposForm:
		
		aCposForm[1] : Nome do campo na tabela de configuracao de lancamentos (AKC)
		aCposForm[2] : Nome do campo na tabela de lancamentos (AKD)
		aCposForm[3] : .T. - Utiliza funcao PcoPlancel()
				   .F. - Formula em expressao ADVPL        
		aCposForm[4] : Nome do campo na grade de configuracao de lancamentos (AKC)p/ tratar erro
		aCposForm[5] : Resultado apos macro execucao
		*/
	
		aCposNew := PcoCposNew(3)
	
		/*
		Descricao do vetor aCpos_Form:    - sera utilizado para gravar resultado 
	                                      - aCposNew  - identico ao array aCposForm
		aCpos_Form[1] : Nome do campo na tabela de configuracao de lancamentos (AKC)
		aCpos_Form[2] : Nome do campo na tabela de lancamentos (AKD)
		aCpos_Form[3] : .T. - Utiliza funcao PcoPlancel()
					   .F. - Formula em expressao ADVPL        
		aCpos_Form[4] : Nome do campo na grade de configuracao de lancamentos (AKC)p/ tratar erro
		aCpos_Form[5] : Resultado apos macro execucao
		*/
		For nZ := 1 TO Len(aCposNew)  
				
			cNomCpo := aCposNew[nZ]
				
			If AKC->(FieldPos(StrTran(cNomCpo,"AKD_","AKC_"))) > 0
				aAdd(aCpos_Form, { StrTran(cNomCpo,"AKD_","AKC_"), ;
									cNomCpo, ;
									.F., ;
									StrTran(cNomCpo,"AKD_","AKC_"), ;
									NIL })
			EndIf
				
		Next  //nZ
	
		dbSelectArea(AKB->AKB_ENTIDA)
		dbSetOrder(AKB->AKB_INDICE)

		If cProcesso $ "000005" .And. ( cItem $ "04" )
			// Complemento da Chave para item Contabil e Classe de Valor
			cChave := Padr(AKB->AKB_ENTIDA+&(IndexKey())+SEZ->EZ_ITEMCTA+SEZ->EZ_CLVL,Len(AKD->AKD_CHAVE))
		ElseIf cProcesso $ "000006" .And. ( cItem $ "03" )
			// Complemento da Chave para item Contabil e Classe de Valor
			cChave := Padr(AKB->AKB_ENTIDA+&(IndexKey())+SEZ->EZ_ITEMCTA+SEZ->EZ_CLVL,Len(AKD->AKD_CHAVE))
		ElseIf cProcesso $ "000007"//|000102"
			cChave := ""
		ElseIf cProcesso == "000009" .And. ! ( cItem $ "01|30" )
			cChave := ""
		ElseIf cProcesso == "000010" .And. ! ( cItem $ "01|16" )
			cChave := ""
		ElseIf cProcesso == "000011" .And. ! ( cItem $ "01" )
			cChave := ""
		ElseIf cProcesso == "000016" .And. ! ( cItem $ "01|02" )
			cChave := ""
		ElseIf cProcesso == "000017" .And. ! ( cItem $ "01|02" )
			cChave := ""
		ElseIf cProcesso == "000056"  //Eliminacao de residuo sempre gera lcto
			cChave := ""              //em lote novo e nao fica vinculado pela chave
		ElseIf cProcesso == "000100" .And. cItem $ "02|04"
			cChave := ""		
		ElseIf cProcesso == "000356"  //Solicitação de Contignecia
			cChave := Padr("ALJ"+&(IndexKey())+ cItem,Len(AKD->AKD_CHAVE)) 
		ElseIf cProcesso == "000021"
			cChave := Padr(AKB->AKB_ENTIDA+&(IndexKey()+"+CV4_ITSEQ"),Len(AKD->AKD_CHAVE))		
		Else
			cChave := Padr(AKB->AKB_ENTIDA+&(IndexKey()),Len(AKD->AKD_CHAVE))
		EndIf
	
		//**************************************************
		// Ponto de entrada para alterar o campo AKD_CHAVE *
		//**************************************************
		If lAKDChv
			cChave := ExecBlock("PCOAKDCHV" ,.f.,.f., {cProcesso , cItem , .F. ,cChave} )
		EndIf
	
		If !lDeleta  .And. lNotBlind .And. AKB->AKB_CFGON == "1"
			PcoCfgLanc()
		EndIf
					
		If !Empty(cChave) 
		
			#IFDEF TOP 
			               
				cAliasAKD := GetNextAlias() 
			
				cQuery := ""
				
				cQuery += "SELECT AKD.AKD_LOTE,AKD.R_E_C_N_O_ AKDRECNO FROM " + RetSqlName( "AKD" ) + " AKD " 
				cQuery += "WHERE "
				cQuery += "AKD.AKD_FILIAL ='" + xFilial("AKD") + "' AND " 
				cQuery += "AKD.AKD_CHAVE  ='"  + cChave        + "' AND " 
				cQuery += "AKD.AKD_PROCES ='"  + cProcesso	  + "' AND "
				cQuery += "AKD.D_E_L_E_T_ =' '"                        
				
				cQuery := ChangeQuery( cQuery ) 
				
				dbUseArea( .T. ,"TOPCONN", TcGenQry( ,, cQuery ), cAliasAKD, .f., .t. ) 
				
				TcSetField( cAliasAKD, "AKDRECNO", "N", 12, 0 ) 
				
				While !( cAliasAKD )->( Eof() ) 
				
					aPcoProc[nUltProc, PCO_LOTE] := ( cAliasAKD )->AKD_LOTE
					aAdd(aRecAKD, ( cAliasAKD )->AKDRECNO )

					( cAliasAKD )->( dbSkip() ) 
										
				EndDo 
			    
				( cAliasAKD )->( dbCloseArea()) 
			    
				dbSelectArea( "AKD" ) 
			
			
			#ELSE 
		
			dbSelectArea("AKD")
			dbSetOrder(10)
			MsSeek(xFilial()+cChave)
			While !Eof() .And. xFilial()+cChave==AKD_FILIAL+AKD_CHAVE
				If AKD->AKD_PROCES == cProcesso
					aPcoProc[nUltProc, PCO_LOTE] := AKD->AKD_LOTE
					aAdd(aRecAKD,AKD->(RecNo()))
				Endif
				dbSkip()
			EndDo
			#ENDIF 
		EndIf
			
		If Empty(aRecAKD).And. Empty(aPcoProc[nUltProc, PCO_LOTE]/*cPcoLote*/)

			aPcoProc[nUltProc, PCO_LOTE] := CriaVar("AKD_LOTE",.T.)

			cAliasQry := GetNextAlias()
			
			cQryAKD := "SELECT MAX(AKD_LOTE) LOTE "
			cQryAKD += "  FROM " + RetSqlName( 'AKD' ) + " AKD "
			cQryAKD += " WHERE AKD.AKD_FILIAL = '" + xFilial( 'AKD' ) + "'"
			cQryAKD += "   AND D_E_L_E_T_ = ' '"
			
			cQryAKD := ChangeQuery(cQryAKD)
			
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryAKD),cAliasQry,.T.,.F.)
			
			cUltLote := Soma1((cAliasQry)->LOTE)

			(cAliasQry)->(dbCloseArea())
			
			aPcoProc[nUltProc, PCO_LOTE] := cUltLote
			
			While !Empty(aPcoProc[nUltProc, PCO_LOTE]) .And. !MayIUseCode("AKD"+xFilial('AKD')+aPcoProc[nUltProc, PCO_LOTE]) 

				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryAKD),cAliasQry,.T.,.F.)
			
				aPcoProc[nUltProc, PCO_LOTE] := Soma1((cAliasQry)->LOTE)   
				
				(cAliasQry)->(dbCloseArea())       
			EndDo 

		EndIf
		
		dbSelectArea("AKC")
		dbSetOrder(1)
		If MsSeek(xFilial("AKC")+cProcesso+cItem)
			While !Eof() .And. xFilial("AKC")+cProcesso+cItem==AKC->AKC_FILIAL+AKC->AKC_PROCES+AKC->AKC_ITEM
				If AKC_ATIVO == BMP_ON 
					lAtivo 	:= .T.
					If !lDeleta
						//Verifica se existe uma funcao de usuario para ser executada antes 
						//de comecar o lancamento 
						If FieldPos('AKC_EXEPRE') > 0 .And. !Empty(AKC_EXEPRE)
							&(Alltrim(AKC_EXEPRE)+IIf("("$Alltrim(AKC_EXEPRE),"","(.F.)"))				      
						Endif
						//faz macro execucao em todas os campos da tabela AKC
						//e armazena na posicao 5 do array aCposForm / aCposNew
				
						nTam := Len(aCposForm)
						aCposArray := {}   
					
						For nZ := 1 to nTam
						
							nPosCpo := AKC->(FieldPos(aCposForm[nZ,1]))
							If nPosCpo > 0
								cContCpo := AKC->(FieldGet(nPosCpo))
								If !Empty(cContCpo)
									uValor := Eval( &( "{|| " + cContCpo+" }")) 
							        aCposForm[nZ, 5] := uValor
							    EndIf    
					        EndIf
					        
						Next //nZ
					
					
						nTam := Len(aCpos_Form)  
					
						For nZ := 1 to nTam
						
							nPosCpo := AKC->(FieldPos(aCpos_Form[nZ,1]))
							If nPosCpo > 0
								cContCpo := AKC->(FieldGet(nPosCpo))
								If !Empty(cContCpo)
									uValor := Eval( &( "{|| " + cContCpo+" }")) 
							        aCpos_Form[nZ, 5] := uValor
							    EndIf    
					        EndIf
					        
						Next // nZ
						
						/*guarda no aCposArray todos os resultados Tipo = Array
						  e para outros tipos valida tipo do campo
						Estrutura do Array aCposArray
							aCposArray[nL,1] : Nome do campo na tabela de lancamentos (AKD)
							aCposArray[nL,2] : Tamanho do Array de resultado da macro execucao
							aCposArray[nL,3] : 1=aCposForm - 2=aCpos_Form (em q array vai buscar resultado)
							aCposArray[nL,4] : Elemento do Array para busca do resultado da macro execucao
						*/
						For nZ := 1 TO Len(aCposForm)
							If ValType(aCposForm[nZ, 5])=="A"  //Array
								aAdd(aCposArray, {aCposForm[nZ, 2], Len(aCposForm[nZ, 5]), 1, nZ } )
							Else
								//para outros ---> valida tipo do campo 
								If lNotBlind .And. aCposForm[nZ, 5] != NIL .And. ValType(aCposForm[nZ, 5]) # TamSX3(aCposForm[nZ,2])[3]
									Alert( STR0416 + AllTrim(aCposForm[nZ,1])) // Tipo de dado inválido informado na coluna: 
								EndIf
							EndIf	
						Next //nZ
						
						For nZ := 1 TO Len(aCpos_Form)
							If ValType(aCpos_Form[nZ, 5])=="A"  //Array
								aAdd(aCposArray, {aCpos_Form[nZ, 2], Len(aCpos_Form[nZ, 5]), 2, nZ } )
							Else
								//para outros ---> valida tipo do campo 
								If lNotBlind .And. aCpos_Form[nZ, 5] != NIL .And. ValType(aCpos_Form[nZ, 5]) # TamSX3(aCpos_Form[nZ,2])[3]
									Alert( STR0416 + AllTrim(aCpos_Form[nZ,1])) // Tipo de dado inválido informado na coluna: 
								EndIf
							EndIf	
						Next //nZ
						
						//testa se todos estao do mesmo tamanho e do mesmo tipo 
						//for comeca do segundo elemento -- Retornos tipo Array
						For nZ := 2 TO Len(aCposArray)
							//verifica elemento anterior com atual
							If lNotBlind .And. aCposArray[nZ-1, 2] != aCposArray[nZ, 2]
								Alert( STR0449+;//"Os vetores com resultados estao com tamanho diferente."
										STR0450+ aCposArray[nZ-1, 1] + "/" +;//"Verifique a expressao dos campos "
										aCposArray[nZ, 1])
							EndIf
						Next //nZ
						
						//verifica se tipo esta de acordo com dicionario
						//para os campos que retornaram array
						For nZ := 1 TO Len(aCposArray)
							cTypeCpo := TamSX3(aCposArray[nZ,1])[3]
							
							//verifica se tipo esta de acordo com dicionario
							nElemChk := aCposArray[nZ,4]
							If aCposArray[nZ,3] == 1
								For nY := 1 TO Len(aCposForm[nElemChk, 5])
									If lNotBlind .And. ValType(aCposForm[nElemChk, 5, nY]) # cTypeCpo
										Alert( STR0416 + AllTrim(aCposForm[nElemChk,1])) // Tipo de dado inválido informado na coluna: 
									EndIf
								Next //nY
							Else
								For nY := 1 TO Len(aCpos_Form[nElemChk, 5])
									If lNotBlind .And. ValType(aCpos_Form[nElemChk, 5, nY]) # cTypeCpo
										Alert( STR0416 + AllTrim(aCpos_Form[nElemChk,1])) // Tipo de dado inválido informado na coluna: 
									EndIf
								Next //nY
							EndIf	
							
						Next //nZ
						
						//se nao falhou nenhuma validacao acrescenta registro tabela AKD
						//----> inicia gravacao na tabela AKD
						
						If Len(aCposArray) > 0
							nLinhas := aCposArray[1, 2]
						Else
							nLinhas := 1
						EndIf
						
						If nLinhas == 1  //uma unica linha
							If (			Eval( &( "{|| " + If(!Empty(AKC->AKC_VALOR1), AKC->AKC_VALOR1, "0")+" }"))	> 0 .OR. ;
											Eval( &( "{|| " + If(!Empty(AKC->AKC_VALOR2), AKC->AKC_VALOR2, "0")+" }"))	> 0 .OR. ;
											Eval( &( "{|| " + If(!Empty(AKC->AKC_VALOR3), AKC->AKC_VALOR3, "0")+" }"))	> 0 .OR. ;
											Eval( &( "{|| " + If(!Empty(AKC->AKC_VALOR4), AKC->AKC_VALOR4, "0")+" }"))	> 0 .OR. ;
											Eval( &( "{|| " + If(!Empty(AKC->AKC_VALOR5), AKC->AKC_VALOR5, "0")+" }"))	> 0 )
								
								aPcoProc[nUltProc, PCO_LDETLAN 	] 	:= .T. //lDetLanc		:= .T.

								AKD->( dbSetOrder(10))
								lSeek := .T.
								If ! Empty(cChave) .And. Len(aRecAKD)>0
									For nx:= 1 to len(aRecAKD)   
										If aRecAKD[nx] > 0
											AKD->(dbGoto(aRecAKD[nx]))
											If AKC->AKC_SEQ == AKD->AKD_SEQ
												RecLock("AKD",.F.)
												If lAtuSld .And. AKD->AKD_STATUS == "1"
													PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{-AKD->AKD_VALOR1,-AKD->AKD_VALOR2,-AKD->AKD_VALOR3,-AKD->AKD_VALOR4,-AKD->AKD_VALOR5},AKD->AKD_DATA)
												EndIf
												lSeek := .F.
												aRecAKD[aScan(aRecAKD,AKD->(RecNo()))] := -1
												EXIT
											Endif
										Endif
									Next nx
								
								Endif
								
								If lSeek

									#IFDEF TOP

										cAliasAKD := GetNextAlias()

										cQuery := ""

										cQuery += "SELECT MAX( AKD.AKD_ID ) AKDMAXID FROM " + RetSqlName( "AKD" ) + " AKD "
										cQuery += "WHERE "
										cQuery += "AKD.AKD_FILIAL='" + xFilial("AKD")               + "' AND "
										cQuery += "AKD.AKD_LOTE='"   + aPcoProc[nUltProc, PCO_LOTE] + "' AND "
										cQuery += "AKD.AKD_ID>='"    + aPcoProc[nUltProc, PCO_IDLAN] + "' AND "
										cQuery += "AKD.D_E_L_E_T_=' '"

										cQuery := ChangeQuery( cQuery )

										dbUseArea( .T. ,"TOPCONN", TcGenQry( ,, cQuery ), cAliasAKD, .f., .t. )

										If !Empty( ( cAliasAKD )->AKDMAXID )
											aPcoProc[nUltProc, PCO_IDLAN] := SomaIt( ( cAliasAKD )->AKDMAXID)
										EndIf

									    ( cAliasAKD )->( dbCloseArea())

									    dbSelectArea( "AKD" )


									#ELSE

									AKD->( dbSetOrder(1) )
									Do While AKD->( dbSeek( xFilial("AKD")+;
															aPcoProc[nUltProc, PCO_LOTE]+;
															aPcoProc[nUltProc, PCO_IDLAN] ) )
										aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
									EndDo
									#ENDIF
									RecLock("AKD",.T.)
									AKD->AKD_FILIAL := 	xFilial("AKD")
									AKD->AKD_LOTE	:=	aPcoProc[nUltProc, PCO_LOTE] //cPcoLote
									AKD->AKD_ID		:= 	aPcoProc[nUltProc, PCO_IDLAN]//cIDLan
									//cIDLan			:= 	SomaIt(cIDLan)
									aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
								EndIf

								//gravacao dos campos armazenados nos arrays
								//aCposForm e aCpos_Form
								nTam := Len(aCposForm)
					
								For nZ := 1 to nTam
						
									nPosCpo := AKD->(FieldPos(aCposForm[nZ,2]))
									If nPosCpo > 0
										uValor := aCposForm[nZ, 5]
										If uValor != NIl .And. !Empty(uValor)
											AKD->(FieldPut(nPosCpo, uValor))
										EndIf
							        EndIf
					        
								Next //nZ

								nTam := Len(aCpos_Form)
					
								For nZ := 1 to nTam
						
									nPosCpo := AKD->(FieldPos(aCpos_Form[nZ,2]))
									If nPosCpo > 0
										uValor := aCpos_Form[nZ, 5]
										If uValor != NIl .And. !Empty(uValor)
											AKD->(FieldPut(nPosCpo, uValor))
										EndIf
							        EndIf
					        
								Next //nZ
								
								AKD->AKD_PROCES	:= AKC->AKC_PROCES
								AKD->AKD_ITEM	:= AKC->AKC_ITEM
								AKD->AKD_SEQ	:= AKC->AKC_SEQ
								AKD->AKD_CHAVE	:= cChave
								AKD->AKD_USER	:= __cUserId
								AKD->AKD_IDREF	:= &(AKC->AKC_KEYREF)
								If AKD->(FieldPos("AKD_LCTBLQ")) > 0								
									AKD->AKD_LCTBLQ	:= " "
								EndIf	
								AKD->AKD_STATUS	:= cAKDStatus // "2"
								If AKD->(FieldPos("AKD_FILORI")) > 0
									AKD->AKD_FILORI	:= xFilial(AKB->AKB_ENTIDA)
								EndIf
								AKD->( MsUnlock() )
														
								dbSelectArea("AK5")
								dbSetOrder(1)
								If !Empty(AKD->AKD_CO) .And. dbSeek(xFilial()+AKD->AKD_CO)
									RecLock("AKD",.F.)
									AKD->AKD_COSUP := AK5->AK5_COSUP
									AKD->( MsUnlock() )
								EndIf
								aAdd(aRecLanc,AKD->(RecNo()))
								aAdd(aPcoProc[nUltProc, PCO_REGLANC],AKD->(RecNo()))
							EndIf
							
						Else
							//gravacao varias linhas quando retorno da macro for array
							For nY := 1 TO nLinhas
								lSeek := .T.
								If PcoAcumValue("AKC", aCposForm, aCpos_Form) > 0
									aPcoProc[nUltProc, PCO_LDETLAN 	] 	:= .T. //lDetLanc		:= .T.
									nRec_AKD++
									If nRec_AKD <= Len(aRecAKD) //nY e a linha a ser gravada
										For nx:= 1 to len(aRecAKD)
											If aRecAKD[nx] > 0
												AKD->(dbGoto(aRecAKD[nRec_AKD]))
												If AKC->AKC_SEQ == AKD->AKD_SEQ
													RecLock("AKD",.F.)
													If lAtuSld .And. AKD->AKD_STATUS == "1"
														PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{-AKD->AKD_VALOR1,-AKD->AKD_VALOR2,-AKD->AKD_VALOR3,-AKD->AKD_VALOR4,-AKD->AKD_VALOR5},AKD->AKD_DATA)
													EndIf
													lSeek := .F.
													aRecAKD[nRec_AKD/*aScan(aRecAKD,AKD->(RecNo()))*/] := -1
													EXIT
												Endif
											Endif
										Next nx
									Endif
									
									If lSeek
										AKD->( dbSetOrder(1) )
										Do While AKD->( dbSeek( xFilial("AKD")+;
															aPcoProc[nUltProc, PCO_LOTE]+;
															aPcoProc[nUltProc, PCO_IDLAN] ) )
											aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
										EndDo
										RecLock("AKD",.T.)
										AKD->AKD_FILIAL := 	xFilial("AKD")
										AKD->AKD_LOTE	:=	aPcoProc[nUltProc, PCO_LOTE] //cPcoLote
										AKD->AKD_ID		:= 	aPcoProc[nUltProc, PCO_IDLAN]//cIDLan
										aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
									EndIf
									
									//gravacao dos campos armazenados nos arrays
									//aCposForm e aCpos_Form
									nTam := Len(aCposForm)
						
									For nZ := 1 to nTam
							
										nPosCpo := AKD->(FieldPos(aCposForm[nZ,2]))
										If nPosCpo > 0 .And. aCposForm[nZ,5] != NIL .And. !Empty(aCposForm[nZ,5])
										    If ValType(aCposForm[nZ,5]) == "A"
												uValor := aCposForm[nZ,5,nY]
										    Else
												uValor := aCposForm[nZ,5]
											EndIf	
											AKD->(FieldPut(nPosCpo, uValor))
								        EndIf
						        
									Next //nZ
	
									nTam := Len(aCpos_Form)
						
									For nZ := 1 to nTam
							
										nPosCpo := AKD->(FieldPos(aCpos_Form[nZ,2]))
										If nPosCpo > 0 .And. aCpos_Form[nZ,5] != NIL .And. !Empty(aCpos_Form[nZ,5])
										    If ValType(aCpos_Form[nZ,5]) == "A"
												uValor := aCpos_Form[nZ,5,nY]
										    Else
												uValor := aCpos_Form[nZ,5]
											EndIf	
											AKD->(FieldPut(nPosCpo, uValor))
								        EndIf
						        
									Next //nZ
	
									AKD->AKD_PROCES	:= AKC->AKC_PROCES
									AKD->AKD_ITEM	:= AKC->AKC_ITEM
									AKD->AKD_SEQ	:= AKC->AKC_SEQ
									AKD->AKD_CHAVE	:= cChave
									AKD->AKD_USER	:= __cUserId
									AKD->AKD_IDREF	:= &(AKC->AKC_KEYREF)
									If AKD->(FieldPos("AKD_LCTBLQ")) > 0								
										AKD->AKD_LCTBLQ	:= " "
									EndIf	
									AKD->AKD_STATUS	:= cAKDStatus // "2"
									If AKD->(FieldPos("AKD_FILORI")) > 0
										AKD->AKD_FILORI	:= xFilial(AKB->AKB_ENTIDA)
									EndIf									
									AKD->( MsUnlock() )
									dbSelectArea("AK5")
									dbSetOrder(1)
									If !Empty(AKD->AKD_CO) .And. dbSeek(xFilial()+AKD->AKD_CO)
										RecLock("AKD",.F.)
										AKD->AKD_COSUP := AK5->AK5_COSUP
										AKD->( MsUnlock() )
									EndIf
									aAdd(aRecLanc,AKD->(RecNo()))
									aAdd(aPcoProc[nUltProc, PCO_REGLANC],AKD->(RecNo()))
								EndIf
							Next //nZ
						EndIf

					Else

						If !Empty(cProcDel)
					
							//quando deve considerar o processo-item para 
							//exclusao do lancamento
							For nx := 1 to Len(aRecAKD)
								dbSelectArea("AKD")
								dbGoto(aRecAKD[nx])
		                        If Alltrim(AKD->AKD_PROCES+AKD->AKD_ITEM)$cProcDel
        		               		aRecAKD[nx] := -1
								EndIf	
							Next
						EndIf
						
						Exit
							
					EndIf
					//limpar resultados da macro execucao posicao 5 dos arrays
					//aCposForm / aCpos_Form
					AEval(aCposForm,{|x| x[5] := NIL })
					AEval(aCpos_Form,{|x| x[5] := NIL })
				EndIf
				dbSelectArea("AKC")
				dbSkip()
			End
		EndIf
		If lAtivo
			For nx := 1 to Len(aRecAKD)
				If aRecAKD[nx] > 0
					dbSelectArea("AKD")
					dbGoto(aRecAKD[nx])
					If lAtuSld .And. AKD->AKD_STATUS == "1"
						PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{-AKD->AKD_VALOR1,-AKD->AKD_VALOR2,-AKD->AKD_VALOR3,-AKD->AKD_VALOR4,-AKD->AKD_VALOR5},AKD->AKD_DATA)	
					EndIf
					RecLock("AKD",.F.,.T.)
					If (AKB->(FieldPos("AKB_ESTORN")) # 0 ) .And. AKB->AKB_ESTORN == "1"  // 1=Sim;2=Nao
						AKD->AKD_STATUS := "3"
					Else
						dbDelete()
					EndIf	
					MsUnlock()                                         
				EndIf
			Next
		EndIf
	EndIf
	RestArea(aAreaAKD)
	RestArea(aAreaAKB)
	RestArea(aAreaAKC)
	RestArea(aAreaSX3)
	IF lGrvComp
		Execblock ("PCOGRVCOM",.T.,.T.)
	EndIF	

EndIf

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAcumValue ºAutor  ³Paulo Carnelossi º Data ³  01/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna acumulador dos valores absolutos dos campos configu-º±±
±±º          ³rados cujo nome do campo == alias "_VALOR1"                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAcumValue(cAlias ,aCposForm, aCpos_Form)
Local nY, nZ, nI, cCampo,nAcumul := 0

For nY := 1 To 5
	cCampo := cAlias+"_VALOR"+Str(nY,1)
    For nZ := 1 TO Len(aCposForm)
    	If aCposForm[nZ,1] == cCampo
           If ValType(aCposForm[nZ,5]) == "A" //Array
	          For nI := 1 TO Len(aCposForm[nZ,5])
	          	nAcumul += Abs(aCposForm[nZ,5,nI])
	          Next //nI
	       Else
	          If aCposForm[nZ,5] != NIL
		       	  nAcumul += Abs(aCposForm[nZ,5])
		      EndIf 	  
	       EndIf
	    EndIf
	Next //nZ
	
	For nZ := 1 TO Len(aCpos_Form)
    	If aCpos_Form[nZ,1] == cCampo
           If ValType(aCpos_Form[nZ,5]) == "A" //Array
	          For nI := 1 TO Len(aCpos_Form[nZ,5])
	          	nAcumul += Abs(aCpos_Form[nZ,5,nI])
	          Next //nI
	       Else
	          If aCpos_Form[nZ,5] != NIL
		       	  nAcumul += Abs(aCpos_Form[nZ,5])
		      EndIf 	  
	       EndIf   
	    EndIf
	Next //nZ
	
Next //nY

Return(nAcumul)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoFinLan³ Autor ³ Edson Maricate         ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de finalizacao dos lancamentos das contas orcamentarias³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoFinLan(cProcesso,lForceVis,lProc,lDelBlq,lAtuSld)
Local aCposVisual	:= {} 
Local aArea			:= GetArea()
Local nX,  aLoteProc:= {}
Local nPosLote             
Local lNotBlind		:= !IsBlind()
Local nUltProc 		:= Len(aPcoProc)
Local nQtReserv
DEFAULT lForceVis	:= .F.                    
DEFAULT lProc       := .F.
Default lDelBlq		:= .T.
Default lAtuSld		:= .T.

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"
	
	//******************************************
	//      Data: 12/08/09 - Acacio Egas       *
	// Atualiza a pilha de saldo criada devido *
	// a transacao aberta durante a PcoDetLan  *
	//******************************************
	If FindFunction('PcoFinTran')
		lDetTransa := .F.
		PcoFinTran()
	EndIf
	
	AK8->(dbSetOrder(1))
	AK8->(MsSeek(xFilial()+cProcesso))
	FreeUsedCodes(.T.)
	If !Empty(aPcoProc[nUltProc, PCO_REGLANC]) 
		For nX := 1 TO Len(aPcoProc[nUltProc, PCO_REGLANC]) 
			AKD->(dbGoto(aPcoProc[nUltProc, PCO_REGLANC, nX]))
			If AKD->AKD_STATUS != "3"
				If (nPosLote	:=	ASCAN(aLoteProc, {|x| x[1] == AKD->AKD_LOTE}))==0
					aAdd(aLoteProc, {AKD->AKD_LOTE,{aPcoProc[nUltProc, PCO_REGLANC, nX]}})
				Else
					AAdd(aLoteProc[nPosLote][2],aPcoProc[nUltProc, PCO_REGLANC, nX])
				EndIf		
			EndIf				
		Next
		DbSelectArea('AKD')
		While ( GetSX8Len() > aPcoProc[nUltProc, PCO_SAVESX8] )
			ConFirmSX8()
		EndDo
		
		For nX := 1 To Len(aLoteProc)
			AKD->(dbGoto(aLoteProc[nX][2][1]))
			If !PCOA050(4,.T.,aCposVisual,aLoteProc[nX][2],lProc,,lAtuSld)
				dbSelectArea("SX3")
				dbSetOrder(1)
				dbSeek("AKD")
				While !Eof() .and. SX3->X3_ARQUIVO == "AKD"
					If X3USO(x3_usado) .AND. cNivel >= x3_nivel
						nPos := AT(Alltrim(SX3->X3_CAMPO)+";",AK8->AK8_PROPLC)
						If nPos > 0
							If Substr(AK8->AK8_PROPLC,Len(Alltrim(SX3->X3_CAMPO))+nPos+1,1) == "1"
								aAdd(aCposVisual,Alltrim(SX3->X3_CAMPO))
							EndIf
						EndIf
					EndIf
					dbSkip()
				End
				//AKD->(dbGoto(aPcoProc[nUltProc, PCO_REGLANC, nX]))
				If lNotBlind
					PCOA050(4,,aCposVisual,aLoteProc[nX][2],,,lAtuSld)
				EndIf
			Else
				If lNotBlind .And. ( lForceVis .Or. AK8->AK8_VISUAL == "1" )
					dbSelectArea("SX3")
					dbSetOrder(1)
					dbSeek("AKD")
					While !Eof() .and. SX3->X3_ARQUIVO == "AKD"
						If X3USO(x3_usado) .AND. cNivel >= x3_nivel
							nPos := AT(Alltrim(SX3->X3_CAMPO)+";",AK8->AK8_PROPLC)
							If nPos > 0
								If Substr(AK8->AK8_PROPLC,Len(Alltrim(SX3->X3_CAMPO))+nPos+1,1) == "1"
									aAdd(aCposVisual,Alltrim(SX3->X3_CAMPO))
								EndIf
							EndIf
						EndIf
						dbSkip()
					End
					PCOA050(4,,aCposVisual,aLoteProc[nX][2],,,lAtuSld)
				EndIf
			EndIf
		Next	
	Else
		DbSelectArea('AKD')
		nQtReserv := GetSX8Len()
		While ( GetSX8Len() > aPcoProc[nUltProc, PCO_SAVESX8] )
			RollBackSX8()
			If nQtReserv == GetSX8Len()  //contingencia para nao entrar em loop infinito
				Exit                     //se depois do RollBackSX8() nao decrementou 
			EndIf
		EndDo
		
	EndIf
    If nUltProc > 0
    	aRecLanc := aPcoProc[nUltProc, PCO_REGLANC 	]
    	aRecBlq  := aPcoProc[nUltProc, PCO_REGBLOQ 	]
    	nSaveSX8 := aPcoProc[nUltProc, PCO_SAVESX8  ]
    	If lDelBlq
	    	PcoFreeBlq(cProcesso)
    	EndIf
    	aSize(aPcoProc, nUltProc-1)
    EndIf

EndIf

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoFreeBlq ³ Autor ³ Edson Maricate       ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de finalizacao dos bloqueios de lancamentos das contas ³±±
±±³          ³orcamentarias                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPC1 - Numero do processo de lancamento/bloqueio             ³±±
±±³          ³EXPC2 - Indica se deve inicializar o ID do lancamento para    ³±±
±±³          ³        um mesmo lote. Utilizado nos casos de bloqueio de     ³±±
±±³          ³        lancamentos que podem reaproveitar o mesmo no. de lote³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoFreeBlq(cProcesso, lUsaLote, nRecAKD, lRestaura, aPcoBkpBlq, lCancela)
Local	aArea     := GetArea()
Local 	nx		  := 0
Local   nUltProc  := Len(aPcoProc)
Local 	lSolicCT  := (SuperGetMV("MV_PCOSDCT",.F.,.F.)) //Verifica se Ativa solicitação de saldo de contingencia
Local   aCntgs
Local   nQtReserv
Local lAtualiza := .F.

Default	lUsaLote  := .F.
Default nRecAKD   := 0
Default lRestaura := .F.
Default aPcoBkpBlq := {}
Default lCancela := .F.

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"
	If nRecAKD > 0
		PcoDelBlq(nRecAKD)
		If nUltProc > 0
			If (nPosBlq	:=	aScan(aPcoProc[nUltProc, PCO_REGBLOQ],nRecAKD)) > 0
				aDel(aPcoProc[nUltProc, PCO_REGBLOQ],nPosBlq)
				aSize(aPcoProc[nUltProc, PCO_REGBLOQ],Len(aPcoProc[nUltProc, PCO_REGBLOQ])-1)			
	      Endif
		Endif
		If lRestaura
			PcoRestoreAKD(aPcoBkpBlq, nRecAKD)		
		EndIf
	Else
		If nUltProc > 0 
			For nX := 1 to Len(aPcoProc[nUltProc, PCO_REGBLOQ])
				If aScan(aRecLanc,aPcoProc[nUltProc, PCO_REGBLOQ,nX])<=0
					PcoDelBlq(aPcoProc[nUltProc, PCO_REGBLOQ,nX])
					lAtualiza := .T.
				EndIf
			Next
			If lRestaura .And. lAtualiza
				PcoRestoreAKD(aPcoBkpBlq, 0)		
			EndIf
		Endif	
		aRecBlq	  := {}
		aRecLanc  := {}
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se reaproveita o numero de lote, inicializa o ID ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nUltProc > 0 .And. nUltProc == nUltVldLan .And. lUsaLote
			//cIDLan   := StrZero(1,Len(AKD->AKD_ID))
			aPcoProc[nUltVldLan, PCO_IDLAN] := StrZero(1,Len(AKD->AKD_ID))
		Else
			nQtReserv := GetSX8Len()
			While ( GetSX8Len() > nSaveSX8 )
				RollBackSX8()
				If nQtReserv == GetSX8Len()  //contingencia para nao entrar em loop infinito
					Exit                     //se depois do RollBackSX8() nao decrementou 
				EndIf
			EndDo
			If nUltProc > 0 // se array aPcoProc estiver vazio eh pq ja fez freeblq
				//nSaveSX8  := 0     //nao precisa inicializar pois sempre qdo pega o lote atualiza a variavel
				//cPcoLote := ""
				aPcoProc[nUltProc, PCO_SAVESX8] := 0
				aPcoProc[nUltProc, PCO_LOTE] := ""
			EndIf	
		EndIf
	EndIf

	If  lSolicCT

		If !lCtgOk  .and. nRecAKD==0

			//PcoReproc(cProcesso)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Restaura lançamentos de contingencia para estorno         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aCntgs := PcoCtngRes()
			PcoRestoreAKD( aCntgs )
			PcoCtngRes(.t.)

		ElseIf lCancela
			PcoCtngRes(.t.)		
		EndIf
		
		If lCancela
		
			PcoReproc(cProcesso)
		
		EndIf
		
    ElseIf lCancela             
		//se tiver bloqueio e foi cancelado em uma alteracao da getdados deve reprocessar para 
		//acertar os lancamentos na tabela AKD (esta chamada sempre sera depois do finlan() normal)
    	PcoReproc(cProcesso)

	EndIf

EndIf
        
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoVldLan³ Autor ³ Edson Maricate         ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao dos pontos de bloqueio do SIGAPCO         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³EXPC1 - Codigo do processo de lancamento do PCO               ³±±
±±³          ³EXPC2 - Item do processo de lancamento                        ³±±
±±³          ³EXPC3 - Programa de origem do lancamento                      ³±±
±±³          ³EXPC4 - Indica se deve inicializar o ID do lancamento para    ³±±
±±³          ³        um mesmo lote. Utilizado nos casos de bloqueio de     ³±±
±±³          ³        lancamentos que podem reaproveitar o mesmo no. de lote³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoVldLan(cProcesso,cItem,cPrograma,lUsaLote,lDeleta, lVldLinGrade, lDelBlq)
Local aArea			:= GetArea()
Local aAreaSX3      := SX3->(GetArea())
Local aAreaAKI      := AKI->(GetArea())
Local aAreaAKA		:= AKA->(GetArea())
Local aRecAKD		:= {}
Local cChave		:= ""
Local lRet 			:= .T.
Local lAtivo 		:= .F.
Local nx
//Local cIDLan		
Local aRecLct
Local dDataLanc
Local dDataIni
Local dDataFim
Local cChaveRD
Local nProc
Local aCposVisual	:= {}
Local cCodCuboPrv, cCodCuboReal, aProcPrv, aProcReal
Local nZ, cNomCpo := "", aCposNew := {}
Local aCfgAux := {}
Local aAuxFil := {}
Local lValorAux
Local lFoundAKI
Local cChvAux 
Local aCposForm
Local aCpos_Form := {}
Local nY, nTam, nElemChk, nPosCpo, cContCpo, aCposArray := {}
Local nRec_AKD := 0
Local lAvalBlq	:=	.F.
Local lFoundAKA := .F.
Local lVldBloq  := .T.
Local nUltProc 	:= Len(aPcoProc)
Local nTimeOut  := SuperGetMV("MV_PCOOUTB",.F.,0) * 1000
Local lSolicCT  := (SuperGetMV("MV_PCOSDCT",.F.,.F.)) //Verifica se Ativa solicitação de saldo de contingencia
Local nOpcTime  := 1
Local aPcoBkpBlq := {}
Local lGravaAKD	:= .F.
Local lVerSald	:= .F. // Variavel utilizada para verrificar bloqueio na AKH caso AKI gere movimento na AKD
Local n_origAcols 
Local lAKDChv	:= ExistBlock("PCOAKDCHV")
Local lPcoFecBl	:= ExistBlock("PCOFECBL")
Local lMrgBloq		:= .F.
Local cFilALC		:= ""
Local cAssunto		:= ""
Local cMsgEmail	:= ""
Local aDestinat	:= {}

Private nMoedaCfg, cChaveR
Private aDataIniFim := {,}
Private __aDadosBlq	:=	{}
Private lSldAcum  := .T.

Default lUsaLote	:= 	.F.
Default lDeleta		:=	.F.
Default lVldLinGrade:= 	.F.
Default lDelBlq := .T.

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"

	If Type("n")#"U"
	    n_origAcols := n
    EndIf
	SaveInter()
	If Type("n")#"U"
		n := n_origAcols
    EndIf
    
	//verifica se cubo esta sendo utilizado no reprocessamento
	If	Pco_CubeProc(cProcesso)
		RestInter()
		RestArea(aAreaAKA)
		RestArea(aAreaAKI)
		RestArea(aAreaSX3)
		RestArea(aArea)
		Return(.F.)
	EndIf

	/*
	Descricao do vetor aCposForm:
	
	aCposForm[1] : Nome do campo na tabela de configuracao de lancamentos (AKC)
	aCposForm[2] : Nome do campo na tabela de lancamentos (AKD)
	aCposForm[3] : .T. - Utiliza funcao PcoPlancel()
				   .F. - Formula em expressao ADVPL        
	aCposForm[4] : Nome do campo na grade de configuracao de lancamentos (AKC)p/ tratar erro
	aCposForm[5] : Resultado apos macro execucao
	*/
	aCposForm	:= PcoCposForm(4)
	aCposNew	:= PcoCposNew(3)
	
	/*
	Descricao do vetor aCpos_Form:    - sera utilizado para gravar resultado 
	                                      - aCposNew  - identico ao array aCposForm
	aCpos_Form[1] : Nome do campo na tabela de configuracao de lancamentos (AKC)
	aCpos_Form[2] : Nome do campo na tabela de lancamentos (AKD)
	aCpos_Form[3] : .T. - Utiliza funcao PcoPlancel()
				   .F. - Formula em expressao ADVPL        
	aCpos_Form[4] : Nome do campo na grade de configuracao de lancamentos (AKC)p/ tratar erro
	aCpos_Form[5] : Resultado apos macro execucao
	*/
	For nZ := 1 TO Len(aCposNew)  
			
		cNomCpo := StrTran(aCposNew[nZ], "AKD_", "AKI_")
			
		If AKI->(FieldPos(cNomCpo)) > 0
			aAdd(aCpos_Form, { 	cNomCpo, ;
								StrTran(cNomCpo,"AKI_","AKD_"), ;
								.F., ;
								cNomCpo, ;
								NIL })
		EndIf
			
	Next  //nZ

	// Abre arquivos
	PcoAbreArq(cProcesso)
	
	dbSelectArea("AKI")
	dbSetOrder(1)
	lFoundAKI := MsSeek(xFilial()+cProcesso+cItem)

	AK8->(dbSetOrder(1))
	AK8->(MsSeek(xFilial()+cProcesso))

    If nUltProc == 0 .OR. cProcesso <> aPcoProc[nUltProc, 1]//Empty(cIdLan)
		//cIDLan		:= StrZero(1,Len(AKD->AKD_ID))
		PcoIniLan(cProcesso,lDelBlq) // se nao tinha passado por PcoIniLan forca a passagem
		nUltProc 	:= Len(aPcoProc)
	Endif

	aRecLct		:= {}
	
	dbSelectArea("AKA")
	dbSetOrder(1)
	lFoundAKA := MsSeek(xFilial()+cProcesso+cItem)
	If lFoundAKA
	    lVldBloq  := Verif_Bloqueio(lVldLinGrade)
	EndIf    
	If (!lFoundAKA) .OR. (!lFoundAKI .And.AKA->AKA_CFGON <> "1"); //se nao encontrar retorna 
		.OR. (!lVldBloq)
		RestInter()   	
		RestArea(aAreaAKA)
		RestArea(aAreaAKI)
		RestArea(aAreaSX3)
		RestArea(aArea)
		Return(lRet)
	EndIf

	//**************************************************
	// Ponto de entrada para alterar o campo AKD_CHAVE *
	//**************************************************
	If lAKDChv
		cChvAux := ExecBlock("PCOAKDCHV" ,.f.,.f., {cProcesso , cItem , .T. ,cChave} )
		If 	Empty(cChvAux)
			cChvAux := &(AKA->AKA_CHAVE)
		Else	
			cChvAux := &(cChvAux)
		EndIf
	Else	
		cChvAux := &(AKA->AKA_CHAVE)
	EndIf
	cChave := Padr(AKA->AKA_ENTIDA+cChvAux,Len(AKD->AKD_CHAVE))

	If AKA->AKA_CFGON == "1"
		PcoCfgBlq()
	EndIf
	
	If !Empty(cChvAux)
		dbSelectArea("AKD")
		dbSetOrder(10)
		MsSeek(xFilial()+cChave)
		While !Eof() .And. xFilial("AKD")+AllTrim(cChave)==AKD_FILIAL+AllTrim(AKD_CHAVE)
			//cPcoLote:= AKD->AKD_LOTE
			If AKD->AKD_PROCES == cProcesso
				aPcoProc[nUltProc, PCO_LOTE] := AKD->AKD_LOTE
				cChave 	:= AKD_CHAVE
	
				// Utilizado para gravar o valor atual do registo para calculo do empenho
				If lSolicCT
				
					 PcoCtngVld()
	
				EndIf

				aAdd(aRecAKD,AKD->(RecNo()))
			Endif
			dbSkip()
		End
	EndIf
	
	If Empty(aRecAKD) .And. Empty(aPcoProc[nUltProc, PCO_LOTE]) //Empty(cPcoLote)
		dbSelectArea("AKD")
		dbSetOrder(1)
		nSaveSX8	:= GetSX8Len()
		aPcoProc[nUltProc, PCO_SAVESX8] := GetSX8Len()
		//cPcoLote	:= CriaVar("AKD_LOTE",.T.)
		aPcoProc[nUltProc, PCO_LOTE] := CriaVar("AKD_LOTE",.T.)
		/*
		While !Empty(cPcoLote) .And. ( AKD->(dbSeek(xFilial('AKD')+cPcoLote)) .Or. !MayIUseCode("AKD"+xFilial('AKD')+cPcoLote)  ) 
			cPcoLote	:= Soma1(cPcoLote,Len(AKD->AKD_LOTE))
		End
		*/
		While !Empty(aPcoProc[nUltProc, PCO_LOTE]) .And. ;
				( AKD->(dbSeek(xFilial('AKD')+aPcoProc[nUltProc, PCO_LOTE])) .Or. ;
				!MayIUseCode("AKD"+xFilial('AKD')+aPcoProc[nUltProc, PCO_LOTE])  ) 
			aPcoProc[nUltProc, PCO_LOTE] := Soma1(aPcoProc[nUltProc, PCO_LOTE],Len(AKD->AKD_LOTE))
		End
	EndIf

	dbSelectArea("AKI")
	dbSetOrder(1)
	MsSeek(xFilial()+cProcesso+cItem)
	While !Eof() .And. xFilial()+cProcesso+cItem==AKI_FILIAL+AKI_PROCES+AKI_ITEM
		//verifica se valor nao esta zerado
		If AKI_ATIVO == BMP_ON
			
			If !lDeleta
				//Verifica se existe uma funcao de usuario para ser executada antes
				//de comecar o lancamento
				If FieldPos('AKI_EXEPRE') > 0 .And. !Empty(AKI_EXEPRE)
					&(Alltrim(AKI_EXEPRE)+IIf("("$Alltrim(AKI_EXEPRE),"","(.T.)"))
				Endif
				
				//faz macro execucao em todas os campos da tabela AKI
				//e armazena na posicao 5 do array aCposForm / aCposNew
				nTam := Len(aCposForm)
				aCposArray := {}
				For nZ := 1 to nTam
					
					nPosCpo := AKI->(FieldPos(aCposForm[nZ,1]))
					If nPosCpo > 0
						cContCpo := AKI->(FieldGet(nPosCpo))
						If !Empty(cContCpo)
							uValor := Eval( &( "{|| " + cContCpo+" }"))
							aCposForm[nZ, 5] := uValor
						EndIf
					EndIf
					
				Next //nZ
				
				
				nTam := Len(aCpos_Form)
				
				For nZ := 1 to nTam
					
					nPosCpo := AKI->(FieldPos(aCpos_Form[nZ,1]))
					If nPosCpo > 0
						cContCpo := AKI->(FieldGet(nPosCpo))
						If !Empty(cContCpo)
							uValor := Eval( &( "{|| " + cContCpo+" }"))
							aCpos_Form[nZ, 5] := uValor
						EndIf
					EndIf
					
				Next // nZ
				
				/*guarda no aCposArray todos os resultados Tipo = Array
				e para outros tipos valida tipo do campo
				Estrutura do Array aCposArray
				aCposArray[nL,1] : Nome do campo na tabela de lancamentos (AKD)
				aCposArray[nL,2] : Tamanho do Array de resultado da macro execucao
				aCposArray[nL,3] : 1=aCposForm - 2=aCpos_Form (em q array vai buscar resultado)
				aCposArray[nL,4] : Elemento do Array para busca do resultado da macro execucao
				*/
				For nZ := 1 TO Len(aCposForm)
					If ValType(aCposForm[nZ, 5])=="A"  //Array
						aAdd(aCposArray, {aCposForm[nZ, 2], Len(aCposForm[nZ, 5]), 1, nZ } )
					Else
						//para outros ---> valida tipo do campo
						If aCposForm[nZ, 5] != NIL .And. ValType(aCposForm[nZ, 5]) # TamSX3(aCposForm[nZ,2])[3]
							Alert( STR0416 + AllTrim(aCposForm[nZ,1])) // Tipo de dado inválido informado na coluna:
							//Break
						EndIf
					EndIf
				Next //nZ
				
				For nZ := 1 TO Len(aCpos_Form)
					If ValType(aCpos_Form[nZ, 5])=="A"  //Array
						aAdd(aCposArray, {aCpos_Form[nZ, 2], Len(aCpos_Form[nZ, 5]), 2, nZ } )
					Else
						//para outros ---> valida tipo do campo
						If aCpos_Form[nZ, 5] != NIL .And. ValType(aCpos_Form[nZ, 5]) # TamSX3(aCpos_Form[nZ,2])[3]
							Alert( STR0416 + AllTrim(aCpos_Form[nZ,1])) // Tipo de dado inválido informado na coluna:
							//Break
						EndIf
					EndIf
				Next //nZ
				
				//testa se todos estao do mesmo tamanho e do mesmo tipo
				//for comeca do segundo elemento -- Retornos tipo Array
				For nZ := 2 TO Len(aCposArray)
					//verifica elemento anterior com atual
					If aCposArray[nZ-1, 2] != aCposArray[nZ, 2]
						Alert( STR0449+;  //"Os vetores com resultados estao com tamanho diferente."
						STR0450 + aCposArray[nZ-1, 1] + "/" +; //"Verifique a expressao dos campos "
						aCposArray[nZ, 1])
						//Break
					EndIf
				Next //nZ
				
				//verifica se tipo esta de acordo com dicionario
				//para os campos que retornaram array
				For nZ := 1 TO Len(aCposArray)
					cTypeCpo := TamSX3(aCposArray[nZ,1])[3]
					
					//verifica se tipo esta de acordo com dicionario
					nElemChk := aCposArray[nZ,4]
					If aCposArray[nZ,3] == 1
						For nY := 1 TO Len(aCposForm[nElemChk, 5])
							If ValType(aCposForm[nElemChk, 5, nY]) # cTypeCpo
								Alert( STR0416 + AllTrim(aCposForm[nElemChk,1])) // Tipo de dado inválido informado na coluna:
								//Break
							EndIf
						Next //nY
					Else
						For nY := 1 TO Len(aCpos_Form[nElemChk, 5])
							If ValType(aCpos_Form[nElemChk, 5, nY]) # cTypeCpo
								Alert( STR0416 + AllTrim(aCpos_Form[nElemChk,1])) // Tipo de dado inválido informado na coluna:
								//Break
							EndIf
						Next //nY
					EndIf
					
				Next //nZ
				
				//se nao falhou nenhuma validacao acrescenta registro tabela AKD
				//----> inicia gravacao na tabela AKD
				
				If Len(aCposArray) > 0
					nLinhas := aCposArray[1, 2]
				Else
					nLinhas := 1
				EndIf
				
				If nLinhas == 1
					lValorAux :=  Eval( &( "{|| " + If(!Empty(AKI->AKI_VALOR1), AKI->AKI_VALOR1, "0")+" }"))	> 0 .OR. ;
					Eval( &( "{|| " + If(!Empty(AKI->AKI_VALOR2), AKI->AKI_VALOR2, "0")+" }"))> 0 .OR. ;
					Eval( &( "{|| " + If(!Empty(AKI->AKI_VALOR3), AKI->AKI_VALOR3, "0")+" }"))> 0 .OR. ;
					Eval( &( "{|| " + If(!Empty(AKI->AKI_VALOR4), AKI->AKI_VALOR4, "0")+" }"))> 0 .OR. ;
					Eval( &( "{|| " + If(!Empty(AKI->AKI_VALOR5), AKI->AKI_VALOR5, "0")+" }"))> 0
					lGravaAKD	:=	.F.
					If AKD->(MsSeek(xFilial()+cChave+AKI->AKI_SEQ)) .And. lValorAux
						lGravaAKD	:=	.T.
						lAtivo := .T.
						RecLock("AKD",.F.)
                        //faz copia do registro no array aPcoBkpBlq para posterior 
                        //restauracao caso processo seja bloqueado 
						PcoBackupAKD(aPcoBkpBlq)
						If AKD->AKD_STATUS == '1'
							PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{-AKD->AKD_VALOR1,-AKD->AKD_VALOR2,-AKD->AKD_VALOR3,-AKD->AKD_VALOR4,-AKD->AKD_VALOR5},AKD->AKD_DATA)
						EndIf
						aRecAKD[aScan(aRecAKD,AKD->(RecNo()))] := -(AKD->(RecNo()))
						
					ElseIf lValorAux  //somente faz lancto se valor for > 0
						lGravaAKD	:=	.T.
						lAtivo := .T.
						AKD->( dbSetOrder(1) )
						/*
						Do While AKD->( dbSeek( xFilial("AKD")+cPcoLote+cIDLan ) )
							cIDLan := SomaIt(cIDLan)
						EndDo
						*/
						Do While AKD->( dbSeek( xFilial("AKD")+;
											aPcoProc[nUltProc, PCO_LOTE]+;
											aPcoProc[nUltProc, PCO_IDLAN] ) )
							aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
						EndDo
						
						RecLock("AKD",.T.)
						AKD->AKD_FILIAL := 	xFilial("AKD")
						AKD->AKD_LOTE	:=	aPcoProc[nUltProc, PCO_LOTE] //cPcoLote
						AKD->AKD_ID		:= aPcoProc[nUltProc, PCO_IDLAN] //cIDLan
						//cIDLan			:= SomaIt(cIDLan)
						aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
					EndIf
					If lGravaAKD
						//gravacao dos campos armazenados nos arrays
						//aCposForm e aCpos_Form
						If aScan( aMudouAcols , {|x| x[1]==cProcesso})>0
							aMudouAcols[aScan( aMudouAcols , {|x| x[1]==cProcesso}),2] := .T.
						EndIf

						nTam := Len(aCposForm)
						
						For nZ := 1 to nTam
							
							nPosCpo := AKD->(FieldPos(aCposForm[nZ,2]))
							If nPosCpo > 0
								uValor := aCposForm[nZ, 5]
								If uValor != NIl .And. !Empty(uValor)
									AKD->(FieldPut(nPosCpo, uValor))
								EndIf
							EndIf
							
						Next //nZ
						
						nTam := Len(aCpos_Form)
						
						For nZ := 1 to nTam
							
							nPosCpo := AKD->(FieldPos(aCpos_Form[nZ,2]))
							If nPosCpo > 0
								uValor := aCpos_Form[nZ, 5]
								If uValor != NIl .And. !Empty(uValor)
									AKD->(FieldPut(nPosCpo, uValor))
								EndIf
							EndIf
							
						Next //nZ
						
						AKD->AKD_PROCES	:= AKI->AKI_PROCES
						AKD->AKD_ITEM	:= AKI->AKI_ITEM
						AKD->AKD_SEQ	:= AKI->AKI_SEQ
						AKD->AKD_CHAVE	:= cChave
						AKD->AKD_USER	:= __cUserId
						AKD->AKD_IDREF	:= &(AKI->AKI_KEYREF)
						If AKD->(FieldPos("AKD_LCTBLQ")) > 0
							AKD->AKD_LCTBLQ	:= "1"
						EndIf	
						AKD->AKD_STATUS	:= "2"
						If AKD->(FieldPos("AKD_FILORI")) > 0
							AKD->AKD_FILORI	:= xFilial(AKA->AKA_ENTIDA)
						EndIf
						AKD->( MsUnlock() )
						aAdd(aRecLct,AKD->(RecNo()))
						/*
						If aScan(aRecBlq,AKD->(RecNo())) <= 0
							aAdd(aRecBlq,AKD->(RecNo()))
						EndIf
						*/
						If aScan(aPcoProc[nUltProc, PCO_REGBLOQ],AKD->(RecNo())) <= 0
							aAdd(aPcoProc[nUltProc, PCO_REGBLOQ],AKD->(RecNo()))
						EndIf
						nUltVldLan 	:= nUltProc
						lVerSald	:= .T. // Atualizou AKD tem que comparar Saldo
					EndIf
					
				Else
					//varias linhas
					For nY := 1 TO nLinhas
						lValorAux :=  (PcoAcumValue("AKI", aCposForm, aCpos_Form) > 0)
						
						lGravaAKD	:=	.F.
						lAtivo := .T.
						nRec_AKD++
						
						If nRec_AKD <= Len(aRecAKD)//AKD->(MsSeek(xFilial()+cChave+AKI->AKI_SEQ))
							lGravaAKD	:=	.T.
							AKD->(dbGoto(aRecAkd[nRec_AKD]))
							RecLock("AKD",.F.)
		                    //faz copia do registro no array aPcoBkpBlq para posterior 
	                        //restauracao caso processo seja bloqueado 
							PcoBackupAKD(aPcoBkpBlq)
							If AKD->AKD_STATUS == '1'
								PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{-AKD->AKD_VALOR1,-AKD->AKD_VALOR2,-AKD->AKD_VALOR3,-AKD->AKD_VALOR4,-AKD->AKD_VALOR5},AKD->AKD_DATA)
							EndIf
							aRecAKD[nRec_AKD/*aScan(aRecAKD,AKD->(RecNo()))*/] := -(AKD->(RecNo()))
						ElseIf lValorAux  //somente faz lancto se valor for > 0
							AKD->( dbSetOrder(1) )
							/*
							Do While AKD->( dbSeek( xFilial("AKD")+cPcoLote+cIDLan ) )
								cIDLan := SomaIt(cIDLan)
							EndDo
							*/
							Do While AKD->( dbSeek( xFilial("AKD")+;
											aPcoProc[nUltProc, PCO_LOTE]+;
											aPcoProc[nUltProc, PCO_IDLAN] ) )
								aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
							EndDo
							lGravaAKD	:=	.T.
							RecLock("AKD",.T.)
							AKD->AKD_FILIAL:=	xFilial("AKD")
							AKD->AKD_LOTE	:=	aPcoProc[nUltProc, PCO_LOTE] //cPcoLote
							AKD->AKD_ID		:=  aPcoProc[nUltProc, PCO_IDLAN] //cIDLan
							//cIDLan			:= SomaIt(cIDLan)
							aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
						EndIf
						If lGravaAKD
							//gravacao dos campos armazenados nos arrays
							//aCposForm e aCpos_Form
							If aScan( aMudouAcols , {|x| x[1]==cProcesso})>0
								aMudouAcols[aScan( aMudouAcols , {|x| x[1]==cProcesso}),2] := .T.
							EndIf
						
							nTam := Len(aCposForm)
							
							For nZ := 1 to nTam
								
								nPosCpo := AKD->(FieldPos(aCposForm[nZ,2]))
								If nPosCpo > 0 .And. aCposForm[nZ,5] != NIL .And. !Empty(aCposForm[nZ,5])
									If ValType(aCposForm[nZ,5]) == "A"
										uValor := aCposForm[nZ,5,nY]
									Else
										uValor := aCposForm[nZ,5]
									EndIf
									AKD->(FieldPut(nPosCpo, uValor))
								EndIf
								
							Next //nZ
							
							nTam := Len(aCpos_Form)
							
							For nZ := 1 to nTam
								
								nPosCpo := AKD->(FieldPos(aCpos_Form[nZ,2]))
								If nPosCpo > 0 .And. aCpos_Form[nZ,5] != NIL .And. !Empty(aCpos_Form[nZ,5])
									If ValType(aCpos_Form[nZ,5]) == "A"
										uValor := aCpos_Form[nZ,5,nY]
									Else
										uValor := aCpos_Form[nZ,5]
									EndIf
									AKD->(FieldPut(nPosCpo, uValor))
								EndIf
								
							Next //nZ
							
							
							AKD->AKD_PROCES	:= AKI->AKI_PROCES
							AKD->AKD_ITEM	:= AKI->AKI_ITEM
							AKD->AKD_SEQ	:= AKI->AKI_SEQ
							AKD->AKD_CHAVE	:= cChave
							AKD->AKD_USER	:= __cUserId
							AKD->AKD_IDREF	:= &(AKI->AKI_KEYREF)
							If AKD->(FieldPos("AKD_LCTBLQ")) > 0
								AKD->AKD_LCTBLQ	:= "1"
							EndIf	
							AKD->AKD_STATUS	:= "2"
							If AKD->(FieldPos("AKD_FILORI")) > 0
								AKD->AKD_FILORI	:= xFilial(AKA->AKA_ENTIDA)
							EndIf
							AKD->( MsUnlock() )
							aAdd(aRecLct,AKD->(RecNo()))
							/*
							If aScan(aRecBlq,AKD->(RecNo())) <= 0
								aAdd(aRecBlq,AKD->(RecNo()))
							EndIf
							*/
							If aScan(aPcoProc[nUltProc, PCO_REGBLOQ],AKD->(RecNo())) <= 0
								aAdd(aPcoProc[nUltProc, PCO_REGBLOQ],AKD->(RecNo()))
							EndIf
							nUltVldLan 	:= nUltProc
							lVerSald	:= .T. // Atualizou AKD tem que comparar Saldo
						EndIf
					Next //nY == Varias Linhas
				EndIf
			Else
				For nx := 1 to Len(aRecAKD)
					If aRecAKD[nx] > 0
						dbSelectArea("AKD")
						dbGoto(aRecAKD[nx])
                        //faz copia do registro no array aPcoBkpBlq para posterior 
                        //restauracao caso processo seja bloqueado 
						PcoBackupAKD(aPcoBkpBlq)
						If AKD->AKD_STATUS == '1'
							PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{-AKD->AKD_VALOR1,-AKD->AKD_VALOR2,-AKD->AKD_VALOR3,-AKD->AKD_VALOR4,-AKD->AKD_VALOR5},AKD->AKD_DATA)
						EndIf
						RecLock("AKD",.F.,.T.)
						dbDelete()
						MsUnlock()
					EndIf
				Next
			Endif
			//limpar resultados da macro execucao posicao 5 dos arrays
			//aCposForm / aCpos_Form
			AEval(aCposForm,{|x| x[5] := NIL })
			AEval(aCpos_Form,{|x| x[5] := NIL })
		EndIf
		dbSelectArea("AKI")
		dbSkip()
	EndDo
	
	If lAtivo
		For nx := 1 to Len(aRecAKD)
			If aRecAKD[nx] > 0
				dbSelectArea("AKD")
				dbGoto(aRecAKD[nx]) 
                //faz copia do registro no array aPcoBkpBlq para posterior 
                //restauracao caso processo seja bloqueado
                PcoBackupAKD(aPcoBkpBlq)
				If AKD->AKD_STATUS == '1'
					PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{-AKD->AKD_VALOR1,-AKD->AKD_VALOR2,-AKD->AKD_VALOR3,-AKD->AKD_VALOR4,-AKD->AKD_VALOR5},AKD->AKD_DATA)						
				EndIf
				RecLock("AKD",.F.,.T.)
				dbDelete()
				MsUnlock()
			EndIf
		Next
	EndIf

	If !Empty(aRecLct)
		AKD->(dbGoto(aRecLct[1]))
		AK8->(dbSetOrder(1))
		AK8->(MsSeek(xFilial()+cProcesso))
		MBRCHGLOOP(.F.)
		If !PCOA050(4,.T.,aCposVisual,,, .T./*lLockBlq*/)
			dbSelectArea("SX3")
			dbSetOrder(1)
			dbSeek("AKD")
			While !Eof() .and. SX3->X3_ARQUIVO == "AKD"
				If X3USO(x3_usado) .AND. cNivel >= x3_nivel
					nPos := AT(Alltrim(SX3->X3_CAMPO)+";",AK8->AK8_PROPLC)
					If nPos > 0
						If Substr(AK8->AK8_PROPLC,Len(Alltrim(SX3->X3_CAMPO))+nPos+1,1) == "1"
							aAdd(aCposVisual,Alltrim(SX3->X3_CAMPO))
						EndIf
					EndIf
				EndIf
				dbSkip()
			End
			AKD->(dbGoto(aRecLct[1]))
			lRet := PCOA050(4,,aCposVisual,,, .T./*lLockBlq*/)
		Else
			If AK8->AK8_VISUAL == "1"
				dbSelectArea("SX3")
				dbSetOrder(1)
				dbSeek("AKD")
				While !Eof() .and. SX3->X3_ARQUIVO == "AKD"
					If X3USO(x3_usado) .AND. cNivel >= x3_nivel
						nPos := AT(Alltrim(SX3->X3_CAMPO)+";",AK8->AK8_PROPLC)
						If nPos > 0
							If Substr(AK8->AK8_PROPLC,Len(Alltrim(SX3->X3_CAMPO))+nPos+1,1) == "1"
								aAdd(aCposVisual,Alltrim(SX3->X3_CAMPO))
							EndIf
						EndIf
					EndIf
					dbSkip()
				End
				lRet := PCOA050(4,,aCposVisual,,, .T./*lLockBlq*/)	
			EndIf
		EndIf
		MBRCHGLOOP(.T.)
	EndIf
	If lRet .And. lVerSald
		aRecAKD	:= {}
		dbSelectArea("AKD")
		dbSetOrder(10)
		MsSeek(xFilial()+cChave)
		While !Eof() .And. xFilial()+cChave==AKD_FILIAL+AKD_CHAVE
			aAdd(aRecAKD,AKD->(RecNo()))
			dbSkip()
		End
		If !Empty(aRecAKD)
			AKD->(dbGoto(aRecAKD[1]))
			For nx := 1 to Len(aRecAKD)	
				dbSelectArea("AKD")
				dbGoto(aRecAKD[nx])
				dDataLanc	:= AKD->AKD_DATA
				dbSelectArea("AKH")
				dbSetOrder(1)
				If MsSeek(xFilial()+cProcesso+cItem)
					While !Eof() .And. xFilial("AKH")+cProcesso+cItem==AKH_FILIAL+AKH_PROCES+AKH_ITEM
						If AKH_ATIVO == BMP_ON
							AKJ->(dbSetOrder(1))
							AKJ->(MsSeek(xFilial()+AKH->AKH_CODBLQ))
							If (AKJ->(FieldPos('AKJ_SLDPER'))==0 .Or. AKJ->AKJ_SLDPER <> '1')
								lSldAcum := .T.
							Else
								lSldAcum := .F.
							EndIf
							If (AKJ->(FieldPos('AKJ_CALCVL'))==0 .Or. AKJ->AKJ_CALCVL <> '1') .And. !Empty(AKJ->AKJ_BLOCK)
								If PCOExecForm(AKJ->AKJ_BLOCK)
									lRet := .T.
								Else
									PcoIncr_QtBlq()
									lRet := .F.
									Exit
								EndIf
							Else
								Do Case 
									Case AKJ->AKJ_TPSLD == "1"
										dDataIni := dDataLanc
										If DOW(dDataLanc)<>1
											dDataIni -= DOW(dDataLanc)-1
										EndIf
										dDataFim := dDataIni+6
									Case AKJ->AKJ_TPSLD == "2"
										If DAY(dDataLanc) <= 15
											dDataIni := FirstDay(dDataLanc)
											dDataFim := CTOD("15/"+Str(Month(dDataLanc),2,0)+"/"+Str(Year(dDataLanc),2,0))
										Else
											dDataIni := CTOD("16/"+Str(Month(dDataLanc),2,0)+"/"+Str(Year(dDataLanc),4,0))
											dDataFim :=  LastDay(dDataLanc)
										EndIf
									Case AKJ->AKJ_TPSLD == "3"
										dDataIni := FirstDay(dDataLanc)
										dDataFim :=  LastDay(dDataLanc)
									Case AKJ->AKJ_TPSLD == "4"
										dDataIni := CTOD("01/"+Str((Round(MONTH(dDataLanc)/2,0)*2)-1,2,0)+"/"+Str(Year(dDataLanc),4,0))
										dDataFim := LastDay(CTOD("01/"+Str((Round(MONTH(dDataLanc)/2,0)*2),2,0)+"/"+Str(Year(dDataLanc),4,0)))
									Case AKJ->AKJ_TPSLD == "5"
										If MONTH(dDataLanc)<7  //1o. semestre
											dDataIni := CTOD("01/01/"+Str(Year(dDataLanc),4,0))
											dDataFim := LastDay(CTOD("01/06/"+Str(Year(dDataLanc),4,0)))
									    Else //2o. semestre
											dDataIni := CTOD("01/07/"+Str(Year(dDataLanc),4,0))
											dDataFim := LastDay(CTOD("01/12/"+Str(Year(dDataLanc),4,0)))
										EndIf	
									Case AKJ->AKJ_TPSLD == "6"
										dDataIni := CTOD("01/01/"+Str(Year(dDataLanc),4,0))
										dDataFim := LastDay(CTOD("31/12/"+Str(Year(dDataLanc),4,0)))
									Case AKJ->AKJ_TPSLD == "7"
										dDataIni := CTOD("01/"+Str((Round(((MONTH(dDataLanc)+1)/(12/4)),0))*(12/4)-2,2,0)+"/"+Str(Year(dDataLanc),4,0))
										dDataFim := LastDay(CTOD("01/"+Str((Round(((MONTH(dDataLanc)+1)/(12/4)),0))*(12/4),2,0)+"/"+Str(Year(dDataLanc),4,0)))
								EndCase
								aDataIniFim[1] := dDataIni
								aDataIniFim[2] := dDataFim
								aFiltro		:= {}
								cCodCuboPrv  := Posicione("AL4", 1, xFilial("AL4")+AKJ->AKJ_PRVCFG, "AL4_CONFIG")
								dbSelectArea("AKW")
								dbSetOrder(1)
								MsSeek(xFilial()+cCodCuboPrv)
								cChav	:=	""
								cChavOri	:=	""
								aItCfgBlq	:=	{}
								nTamChav	:=	0
								While !Eof() .And. xFilial()+cCodCuboPrv == AKW->AKW_FILIAL+AKW->AKW_COD .And. AKW->AKW_NIVEL <= AKJ->AKJ_NIVPR
									nTamChav	+=	AKW->AKW_TAMANH
									aAdd(aFiltro,&(AKW->AKW_CHAVER))
									cChaveAtu	:=	&(AKW->AKW_CHAVER)
									cChaveRel  	:= If(!Empty(AKW->AKW_CODREL),&(AKW->AKW_CODREL),cChaveAtu)
									If Empty(cChaveRel)
										cChaveRel := &(AKW->AKW_CHAVER)
									EndIf
									cChav	+=	If(!Empty(cChaveRel),cChaveRel,PadR(cChaveAtu,AKW->AKW_TAMANH))
									cChavOri := Padr(cChavOri+cChaveAtu,nTamChav)
									If AKJ->AKJ_NIVPR==AKW->AKW_NIVEL
										cChaveR := &(AKW->AKW_CONCCH)
									  	aAdd(aItCfgBlq, {cChav, ;
					  									{Nil}, ;
								  					AKW->AKW_CONCDE, ;
					  								AKW->AKW_ALIAS, ;
								  					AKW->AKW_ALIAS, ;
								  					&(AKW->AKW_DESCRE),;
								  					0,;
								  					Val(AKW->AKW_NIVEL),;
								  					cChavOri,;
								  					.F.,;
								  					0 ,;
								  					.F.,;
								  					"",;
													If(!Empty(cChaveRel),cChaveRel,PadR(cChaveAtu,AKW->AKW_TAMANH))})

									EndIf
									dbSkip()
								EndDo
								
								nMoedaCfg := AKJ->AKJ_MOEDPR

								aProcPrv  := PcoRunCube(cCodCuboPrv, 1, "PcoVerBloq", AKJ->AKJ_PRVCFG, 0,,.F.,aFiltro,aFiltro,.T.,aCfgAux,/*lProcessa*/,/*lVerAcesso*/,/*lForceNoSint*/,aItCfgBlq,/*aFiltCfg*/,/*cArqAKT*/,/*lLimpArqAKT*/,/*lVisao*/,.T./*lBloqueio*/)
								aAdd(aAuxFil, aClone(aCfgAux))
								nValPrv	:= 0
								nProc := ASCAN(aProcPrv, {|aVal| AllTrim(aVal[9]) == AllTrim(cChaveR).And.aVal[2][1] <> Nil})
								If nProc > 0
									nValPrv := aProcPrv[nProc][2][1]
								EndIf	
		
								aFiltro		:= {}
								aCfgAux     := {}
								cCodCuboReal := Posicione("AL4", 1, xFilial("AL4")+AKJ->AKJ_REACFG, "AL4_CONFIG")
								dbSelectArea("AKW")
								dbSetOrder(1)
								MsSeek(xFilial()+cCodCuboReal)
								aItCfgBlq	:=	{}
								cChav		:=	""
								cChavOri	:=	"" 
								nTamChav	:=	0
								While !Eof() .And. xFilial()+cCodCuboReal == AKW->AKW_FILIAL+AKW->AKW_COD .And. AKW->AKW_NIVEL <= AKJ->AKJ_NIVPR
									nTamChav	+=	AKW->AKW_TAMANH	
									aAdd(aFiltro,&(AKW->AKW_CHAVER))
									cChaveAtu	:=	&(AKW->AKW_CHAVER)
									cChaveRel  	:= If(!Empty(AKW->AKW_CODREL),&(AKW->AKW_CODREL),cChaveAtu)
									If Empty(cChaveRel)
										cChaveRel := &(AKW->AKW_CHAVER)
									EndIf
									cChav	+=	If(!Empty(cChaveRel),cChaveRel,PadR(cChaveAtu,AKW->AKW_TAMANH))
									cChavOri := Padr(cChavOri+cChaveAtu,nTamChav)
									If AKJ->AKJ_NIVPR==AKW->AKW_NIVEL
										cChaveR := &(AKW->AKW_CONCCH)                         
										cChaveRD := AKW->AKW_CONCDE

										cChaveR := &(AKW->AKW_CONCCH)
									  	aAdd(aItCfgBlq, {cChav, ;
				  									{Nil}, ;
							  					AKW->AKW_CONCDE, ;
				  								AKW->AKW_ALIAS, ;
							  					AKW->AKW_ALIAS, ;
							  					&(AKW->AKW_DESCRE),;
							  					0,;
							  					Val(AKW->AKW_NIVEL),;
							  					cChavOri,;
							  					.F.,;
							  					0 ,;
							  					.F.,;
							  					"",;
												If(!Empty(cChaveRel),cChaveRel,PadR(cChaveAtu,AKW->AKW_TAMANH))	 })
							
									EndIf
									dbSkip()
								EndDo
																	
								nMoedaCfg := AKJ->AKJ_MOEDRZ
								aProcReal := PcoRunCube(cCodCuboReal, 1, "PcoVerBloq", AKJ->AKJ_REACFG, 0,,.F.,aFiltro,aFiltro,.T.,aCfgAux,/*lProcessa*/,/*lVerAcesso*/,/*lForceNoSint*/,aItCfgBlq,/*aFiltCfg*/,/*cArqAKT*/,/*lLimpArqAKT*/,/*lVisao*/,.T./*lBloqueio*/)
								aAdd(aAuxFil, aClone(aCfgAux))

								nValReal	:= 0
								nProc := ASCAN(aProcReal, {|aVal| AllTrim(aVal[9]) == AllTrim(cChaveR) .And.aVal[2][1] <> Nil})
								If nProc > 0
									nValReal := aProcReal[nProc][2][1]
								EndIf	
		                        
								If (AKJ->(FieldPos('AKJ_CALCVL'))> 0 .And. AKJ->AKJ_CALCVL== '1') .And. !Empty(AKJ->AKJ_BLOCK)
									__aDadosBlq	:=	{nMoedaCfg,nValReal,nValPrv,cChaveR,cProcesso,cItem,cPrograma,cChaveRD,aDataIniFim,aAuxFil}
									If PCOExecForm(AKJ->AKJ_BLOCK)
										lRet := .T.
									Else
										PcoIncr_QtBlq()
										lRet := .F.
										PcoFreeBlq(cProcesso,lUsaLote, AKD->(Recno()), .T./*lRestaura*/, aPcoBkpBlq)
										Exit
									EndIf
								Else
									//Verifica se Ativa Solicitação de Saldo de Contingencia
									If lSolicCT
										lRet := PCOA530({nMoedaCfg,nValReal,nValPrv,cChaveR,cProcesso,cItem,cPrograma,cChaveRD,aDataIniFim,aAuxFil})

										If ! lRet
											PcoIncr_QtBlq()
											PcoFreeBlq(cProcesso,lUsaLote,  AKD->(Recno()), .T./*lRestaura*/, aPcoBkpBlq)
											Exit
										EndIf
																
			                  //Compara os resultados dos 2 cubos
									ElseIf ExistBlock("PCOVLBLQ")
										If !ExecBlock("PCOVLBLQ",.f.,.f.,{nMoedaCfg,nValReal,nValPrv,cChaveR,cProcesso,cItem,cPrograma,cChaveRD,aDataIniFim,aAuxFil,lUsaLote,aPcoBkpBlq})
											PcoIncr_QtBlq()
											lRet := .F.
											PcoFreeBlq(cProcesso,lUsaLote,  AKD->(Recno()), .T./*lRestaura*/, aPcoBkpBlq)
											Exit
										Else
											lRet := .T.
										EndIf
									Else
										lMrgBloq := AKJ->(FieldPos("AKJ_TIPMSG")) > 0 .AND. AKJ->(FieldPos("AKJ_PRCMRG")) > 0 .AND. AKJ->(FieldPos("AKJ_GRPUSR")) > 0
										If nValPrv  <= 0 .Or. Abs(nValReal) > Abs(nValPrv)
											cMensagem	:=	STR0292+DTOC(dDataIni)+" - "+DTOC(dDataFim)+"."+CHR(13)+CHR(10)+; //"Planejamento e Controle Orçamentário"###"Os saldos atuais do Planejamento e Controle Orçamentário são insuficientes para completar esta operação no periodo de "
																							STR0293+AllTrim(AKJ->AKJ_DESCRI)+CHR(13)+CHR(10)+; //"Tipo de Bloqueio : "
																							STR0294+AllTrim(cChaveRD)+CHR(13)+CHR(10)+; //"Cubo : "
																							STR0295+AllTrim(cChaveR)+CHR(13)+CHR(10)+; //"Chave  : "
																							STR0296+Str(nValPrv,14,2)+STR0297+Str(nValReal,14,2)+CHR(13)+CHR(10)
											While .T.
												If nTimeOut > 0
													nDet := AvisoTimer(STR0291,cMensagem,{STR0298, STR0299},3,STR0300,,"CADEADO",nTimeOut,nOpcTime) //"Saldo Previsto : "###"  x Saldo Realizado : "###"&Fechar"###"Detalhes"###"Saldo Insuficiente"
												Else
													nDet := Aviso(STR0291,cMensagem,{STR0298, STR0299},3,STR0300,,"CADEADO") //"Saldo Previsto : "###"  x Saldo Realizado : "###"&Fechar"###"Detalhes"###"Saldo Insuficiente"
												EndIf	
												If nDet <= 1
											 		// Ponto de entrada que permite realizar customizacoes na acao do botao fechar
													If lPcoFecBl
												 		ExecBlock( "PCOFECBL", .F., .F. )
												 	EndIf
													Exit
												Else
													PcoDetBlq(cCodCuboPrv, cCodCuboReal, dDataIni, dDataFim, cChaveR, nValPrv, nValReal, aAuxFil)
												EndIf														
											End
											PcoIncr_QtBlq()
											lRet := .F.
											PcoFreeBlq(cProcesso,lUsaLote,  /*AKD->(Recno())*/, .T./*lRestaura*/, aPcoBkpBlq)
											Exit
										ElseIf lMrgBloq .AND. AKJ->AKJ_PRCMRG > 0.00 .AND. nValReal >= (nValPrv - (nValPrv * (AKJ->AKJ_PRCMRG/100)))	
											cAssunto	:= STR0744											
											cMsgEmail	:=	STR0745 + "<br><br>" + CHR(13) + CHR(10) + CHR(13) + CHR(10) +;
															STR0746 + "<b>" + TRANSFORM((nValReal/nValPrv)*100,"@E 999,999.99") + "%</b> " + STR0747 + " <b>" +;
															DTOC(dDataIni) + "</b> " + STR0748 + " <b>" + DTOC(dDataFim) + "</b>" + STR0749 +;
															STR0750 + "<br><br>" +;
															STR0751 + "<br><br>" + ;
															"<b>" + STR0293 + "</b>" +AllTrim(AKJ->AKJ_DESCRI)+ "<br>" +; //"Tipo de Bloqueio : "
															"<b>" + STR0294 + "</b>" +AllTrim(cChaveRD)+ "<br>" +; //"Cubo : "
															"<b>" + STR0295 + "</b>" +AllTrim(cChaveR)+ "<br> " +; //"Chave  : "
															"<b>" + STR0296 + "</b>" +TRANSFORM(nValPrv,PesqPict("AK2","AK2_VALOR"))+ "<br>" +;
															"<b>" + STR0752 + "</b>"+TRANSFORM(nValReal,PesqPict("AK2","AK2_VALOR"))+ "<br>" +;
															"<b>" + STR0753 + "</b>"+TRANSFORM((nValPrv-nValReal),PesqPict("AK2","AK2_VALOR"))+ "<br><br>" + STR0757
											/*
											 * Busca de destinatários do e-mail de aviso pré-bloqueio orçamentário
											 */
											If AliasInDic("ALB") .AND. AliasInDic("ALC")
												DbSelectArea("ALB") // Cadastro de Grupos de Usuários do PCO
												ALB->(DbSetOrder(1)) // Filial + Código do Grupo de Usuários
												If ALB->(DbSeek(XFILIAL("ALB") + AKJ->AKJ_GRPUSR ))
													cFilALC := XFILIAL("ALC")
													DbSelectArea("ALC") // Itens dos usuários do grupo de usuários do PCO
													ALC->(DbSetOrder(1)) // Filial + Código do Grupo de Usuários + Código do Usuário
													If ALC->(DbSeek(cFilALC + ALB->ALB_CODIGO ))
														While !ALC->(Eof()) .AND. cFilALC + ALB->ALB_CODIGO == ALC->(ALC_FILIAL + ALC_GRUPO)
															If ALC->ALC_BLKUSR == '2' .AND. ALC->ALC_ALERTA == '1' // Se o usuário não estiver bloqueado e se recebe e-mail, entra nos destinatários do e-mail de aviso
																aAdd(aDestinat,UsrRetMail(ALC->ALC_USUARI))
															EndIf
															ALC->(DbSkip())														
														EndDo
													EndIf
												EndIf
											EndIf
											
											If AKJ->AKJ_TIPMSG == '1' /// Aviso ao operador do sistema e e-mail para os administradores do grupo de usuários do PCO
												cMensagem	:=	STR0754 + STR0291 + ;
															STR0755 + CVALTOCHAR(AKJ->AKJ_PRCMRG) + STR0756 +;
															DTOC(dDataIni) + " a " + DTOC(dDataFim) + "." + CHR(13)+CHR(10)+;
															STR0293+AllTrim(AKJ->AKJ_DESCRI)+CHR(13)+CHR(10)+; //"Tipo de Bloqueio : "
															STR0294+AllTrim(cChaveRD)+CHR(13)+CHR(10)+; //"Cubo : "
															STR0295+AllTrim(cChaveR)+CHR(13)+CHR(10)+; //"Chave  : "
															STR0296+TRANSFORM(nValPrv,PesqPict("AK2","AK2_VALOR"))+STR0297+TRANSFORM(nValReal,PesqPict("AK2","AK2_VALOR"))+CHR(13)+CHR(10)
															
												Aviso(STR0291,cMensagem,{STR0298, STR0299},3,cAssunto,,"PMSINFO")
												PcoMail(aDestinat,cAssunto,cMsgEmail) 
											ElseIf AKJ->AKJ_TIPMSG == '2' // Somente envio de e-mail para os administradores do grupo de usuários do PCO
												PcoMail(aDestinat,cAssunto,cMsgEmail) 	
											EndIf
											lRet := .T.
										EndIf
									EndIf
								Endif									
							EndIf
						EndIf
						dbSelectArea("AKH")
						dbSKip()
					End
		   		Else   
			     	//Nao tem bloqueio cadastrado entao sai com TRUE
			     	lRet	:=	.T. 
					Exit
				Endif
		      	//O ultimo bloquieo cadastrado bloqueo o movimento, portanto nao precisa avaliar os proximos
				If !lRet
					Exit
				Endif	
			Next
		Else         
			//Nao gravou nenhum AKD, portanto nao avaliou bloque
			lRet := .T.
		EndIf
	EndIf
	
	RestInter()
	RestArea(aAreaAKA)
	RestArea(aAreaAKI)
	RestArea(aAreaSX3)
	RestArea(aArea)
EndIf

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOTstFor³ Autor ³ Guilherme C. Leal      ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao das formulas de bloqueio do SIGAPCO       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOTstForm(cForm)
Local bRet
Local lRet := .F.
Local bErrBlock := ErrorBlock()

ErrorBlock( {|e| PCOFormErro(e) } )
                                                                   
BEGIN SEQUENCE

bRet := __CompStr(cForm)
If ValType(bRet) != "U"
	lRet := .T.
Else
	PCOFormErro()
	lRet := .F.
EndIf

RECOVER 

lRet := .F.
 
END SEQUENCE

ErrorBlock( bErrBlock )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOExecFo³ Autor ³ Guilherme C. Leal      ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que executa as formulas de bloqueio do SIGAPCO         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOExecForm(cForm)
Local bRet
Local lRet := .F.

Local bErrBlock := ErrorBlock()




ErrorBlock( {|e| PCOFormErro(e) } )
                                                                 
BEGIN SEQUENCE

bRet := __CompStr(cForm)
If ValType(bRet) != "U"
	lRet := __RunCB(bRet)
Else
	PCOFormErro()
	Return NIL
EndIf

RECOVER 

lRet := NIL

END SEQUENCE

ErrorBlock( bErrBlock )


Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoVldLan³ Autor ³ Edson Maricate         ³ Data ³ 12-01-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao dos pontos de bloqueio do SIGAPCO         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOFormErro(oError,lError,cError,cMsg,lExibe)
                                               
Default cMsg 	:= ""
Default lExibe	:= .T.

If Valtype(oError) == "O"
	Alert(iif(Empty(cMsg),STR0301,cMsg)+iif(lExibe,CHR(13)+CHR(10)+AllTrim(oError:Description),"")) //"Existe um erro na fórmula digitada"
/*
	lError := .T.
	cError := CHR(13)+CHR(10)+AllTrim(oError:Description)
	//O HELP nao eh chamado dentro do bloco de erro (ERRORBLOCK())
	//Sao setadas as variaveis e chamado manualmente depois da chamada do erroblock
	HELP("  ",1,"PCOERRFORM",,CHR(13)+CHR(10)+AllTrim(oError:Description))
*/	
EndIf

BREAK

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoRetCO³ Autor ³ Edson Maricate          ³ Data ³ 01-09-2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o codigo do CO aplicando-se a configuração de mascara ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoRetCO(cCO,cCodMasc)
Local aArea		:= GetArea()
Local aAreaAK5	:= AK5->(GetArea())
Local cCodRet	:= cCO
Local cSeparador:= ""
Local cMascara	:= ""


If Empty(cCodMasc)
	cCodMasc := SuperGetMV("MV_PCOMASC",.F.,"")
	If cCo == AK5->AK5_CODIGO
		cCodMasc := AK5->AK5_MASC
	Else
		dbSelectArea("AK5")
		If IndexOrd() > 0
			dbSetOrder(1)
			If(dbSeek(xFilial("AK5")+cCo) .And. !Empty(AK5->AK5_MASC))
				cCodMasc := AK5->AK5_MASC
			EndIf
		EndIf	
	EndIf	
EndIf

If !Empty(cCodMasc)
	cMascara:= RetMasCtb(cCodMasc,@cSeparador)
	If !Empty(cMascara)
		cCodRet	:= MascaraCTB(cCO,cMascara,,cSeparador)
	EndIf	
EndIf
	
RestArea(aAreaAK5)
RestArea(aArea)
Return cCodRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoChgFld(nFldDst,nFldAtu,oFolder,aAKKLoad,cArquivo)
Local oSay, cTextSay
Local aArea	:= GetArea()
Local aAreaAK3	:= AK3->(GetArea())
Private oObj
Private aRet
Private nCols	:= 2
Private aCols	:= {}
Private nStyle	:= 1
Private cDescri	:= ""
Private cClrLegend
Private cClrData

If nFldDst > 1
	dbSelectArea("AK3")
	dbGoto((cArquivo)->RECNO)
	AKK->(dbGoto(aAKKLoad[nFldDst-1]))
	If !Empty(AKK->AKK_BLOCK)
		Processa( { || PCOExecForm(AKK->AKK_BLOCK) }, STR0407, STR0431 + AllTrim( AKK->AKK_DESCRI ) )	// Aguarde... ### Calculando
		If Len(aRet) > 100 //nao passa folder para criar nova dialog em virtude de limitacao 
							// de componentes tsay por janela
		    cTextSay := "{||' Painel exibido em outra janela.  '}"
			oSay := TSay():New( 2,10, MontaBlock(cTextSay) , oFolder:aDialogs[nFldDst], ,oFolder:aDialogs[nFldDst]:oFont,,,,.T.,/*cColorSay*/,,200,15,,,,)
			PcoDispBox(aRet,nCols,"",aCols,,nStyle,cClrLegend,cClrData,,1,1,.T.,cDescri)
		Else
			PcoDispBox(aRet,nCols,"",aCols,,nStyle,cClrLegend,cClrData,oFolder:aDialogs[nFldDst],1,1,.T.,cDescri)
		EndIf	
	EndIf
EndIf

RestArea(aAreaAK3)
RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoRetFilhos(corcame,cVersao,cCO,aRet)
Local aArea	:= GetArea()
Local aAreaAK3	:= AK3->(GetArea())
DEFAULT aRet := {}

If aRet == Nil .And. !Empty(aRet)
	aRet := {}	
	dbSelectArea("AK3")
	dbSetOrder(1)
	MsSeek(xFilial()+cOrcame+cVersao+cCO)
	aAdd(aRet,AK3->(RecNo()))
EndIf

dbSelectArea("AK3")
dbSetOrder(2)
MsSeek(xFilial()+cOrcame+cVersao+cCO)
While !Eof() .And. AK3->AK3_FILIAL+AK3->AK3_ORCAME+AK3->AK3_VERSAO+AK3->AK3_PAI==xFilial("AK3")+cOrcame+cVersao+cCO
	aAdd(aRet,AK3->(RecNo()))
	PcoRetFilhos(AK3->AK3_ORCAME,AK3->AK3_VERSAO,AK3->AK3_CO,aRet)	
	dbSelectArea("AK3")
	dbSkip()
End

RestArea(aAreaAK3)
RestArea(aArea)
Return aRet
   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoRetPer ºAutor  ³Microsiga           º Data ³  11/30/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que retorna array contendo os periodos a serem or-  º±±
±±º          ³ çados na planilha orçamentaria, baseado no campo AK1_TPPERIº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCOA100                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoRetPer(dIniPer, dFimPer, cTipoPer, lAcumul, aPerAux)
Local aRetPer   := {}
Local dIni
Local dx
Local nx
Local bWhile

Default cTipoPer	:= AK1->AK1_TPPERI
Default dIniPer 	:= AK1->AK1_INIPER
Default dFimPer 	:= AK1->AK1_FIMPER
Default lAcumul 	:= .F.
Default aPerAux     := {}

If ! ( cTipoPer $ "1|2|3|4|5|6|7|8" )
	Alert("Error: Period Type invalid, Please check.")
	Return(aRetPer)
EndIf

If cTipoPer == "7"
	bWhile := {|| dx <= dFimPer }
Else
	bWhile := {|| dx < dFimPer }
EndIf

Do Case
	Case cTipoPer == "1"  //SEMANAL
		dIni := dIniPer
		If DOW(dIniPer)<>1
			dIni -= DOW(dIniPer)-1
		EndIf
	Case cTipoPer == "2"  //QUIZENAL
		If DAY(dIniPer) <= 15
			dIni := FirstDay(dIniPer)
		Else
			dIni := CTOD("16/"+Str(Month(dIniPer),2,0)+"/"+Str(Year(dIniPer),4,0))
		EndIf
	Case cTipoPer == "4"		//BIMESTRAL
		dIni := CTOD("01/"+Str((Round(MONTH(dIniPer)/2,0)*2)-1,2,0)+"/"+Str(Year(dIniPer),4,0))
	Case cTipoPer == "5"   //SEMESTRAL
		dIni := CTOD("01/"+IIf(MONTH(dIniPer)<=6,'01','07')+"/"+Str(Year(dIniPer),4,0))
	Case cTipoPer == "6"   //ANUAL
		dIni := CTOD("01/01/"+Str(Year(dIniPer),4,0))
	Case cTipoPer == "7"   //PERIODO (DT INICIAL A DT FINAL)
		dIni := dIniPer		
	Case cTipoPer == "8"   //TRIMESTRAL
		dIni := CTOD("01/"+StrZero(MONTH(dIniPer),2,0)+"/"+StrZero(YEAR(dIniPer),4,0))
	OtherWise
		dIni := CTOD("01/"+StrZero(MONTH(dIniPer),2,0)+"/"+StrZero(YEAR(dIniPer),4,0))
EndCase

dx := dIni

While Eval(bWhile)
	aAdd(aRetPer,Padr(DTOC(dx),10))
	aAdd(aPerAux,{ DTOS(dx), NIL })
	Do Case
		Case cTipoPer == "1"
			dx += 7
		Case cTipoPer == "2"
			If DAY(dx) == 01
				dx        := CTOD("16/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))
			Else
				dx += 35
				dx        := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))
			EndIf
		Case cTipoPer == "3"
			dx += 35
			dx        := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))
		Case cTipoPer == "4"
			dx += 62
			dx        := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))
		Case cTipoPer == "5"
			dx += 185
			dx        := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))
		Case cTipoPer == "6"
			dx += 370
			dx        := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))
		Case cTipoPer == "7"
			dx += 1
		Case cTipoPer == "8"
			dx += 93
			dx        := CTOD("01/"+StrZero(MONTH(dx),2,0)+"/"+StrZero(YEAR(dx),4,0))
	EndCase
	aRetPer[Len(aRetPer)] += " - "+Padr(DTOC(dx-1),10)
	aPerAux[Len(aRetPer), 2] := DTOS(dx-1)
End

If lAcumul
	dIniPer := Subs(aRetPer[1], 1, 8)
	For nx := 1 to Len(aRetPer)
		aRetPer[nx] := dIniPer + Subs(aRetPer[nx], 9)
		aPerAux[nx] := { aPerAux[1, 1], aPerAux[nx, 2]}
	Next
EndIf

Return aRetPer

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoRetRGB(R,G,B)

Return RGB(R,G,B)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AnalPerm_UsuarºAutor ³Paulo Carnelossi  º Data ³ 25/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Analisa permissao do usuario qto ao item orcamentario e faz º±±
±±º          ³o controle dos botoes de edicao                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AnalPerm_Usuar(cArquivo, oGetDados, cCampo)
LOCAL aArea := GetArea()
Local cAlias := Alias()
Local aAreaAK3
Local lRet := .F.
    
If (cArquivo)->ALIAS == "AK3" 
	aAreaAK3  := AK3->(GetArea())
	dbSelectArea((cArquivo)->ALIAS)
	dbGoto((cArquivo)->RECNO)
	If cCampo == "ITENS"
	    If Alltrim(AK3_ORCAME) == AllTrim(AK3_CO) .Or. (AK3_TIPO == "1")
	       lRet := .F.
	    Else
			lRet := PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,3,cCampo,AK3->AK3_VERSAO) 
			If lRet .And. lRevisao
				lRet := PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,2,"REVISA",AK3->AK3_VERSAO)
			EndIf
		EndIf	
	EndIf	
	RestArea(aAreaAK3)
EndIf

If lRet
	oCopia:bWhen:= {|| .T. }
	oCola:bWhen	:= {|| .T. }    
	oEdit:bWhen := {|| .T. }
Else
	oCopia:bWhen:= {|| .F. }    
	oCola:bWhen	:= {|| .F. }    
	oEdit:bWhen := {|| .F. }
EndIf

oCopia:refresh()
oCola:refresh()
oEdit:refresh()

RestArea(aArea)
dbSelectArea(cAlias)
Return(lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoCC_User³ Autor ³ Paulo Carnelossi      ³ Data ³ 22/10/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que verifica os direitos do Usuario x Centro Custo.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoCC_User(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,cCentroCusto,nDireito)
Local lRet	:= .F.
Local aArea
Local aAreaAK1
Local aAreaAKG
Local aAreaAKX
Local aAreaAK3
Local cQuery
Local aResult

DEFAULT nDireito := 1

If __cUserID=="000000"
	lRet := .T.
ElseIf Empty(cCentroCusto)
	lRet := .T.
Else

	aArea	:= GetArea()
	aAreaAK1	:= AK1->(GetArea())

	AK1->(dbSetOrder(1))
	If AK1->(MsSeek(xFilial()+cOrcame))
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe o controle de usuarios esta habilitado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AK1->AK1_CTRUSR == "2"  //se nao tem controle por usuario retorna sempre .t.
		
			lRet := .T.
		
		Else
		
			If _lProcCCUs  == NIL
				_lProcCCUs := Alltrim( TcGetDb() ) $ "MSSQL/MSSQL7/ORACLE/DB2/INFORMIX"
			EndIf
	
			If _lProcCCUs
			
				//cria a procedure
				//parametros de entrada da procedure
				//Filial AKG
				//Filial AKX
				//Codigo do orcamento
				//Conta Orcamentaria
                //Centro de Custo
				//Id Usuario
				//nDireito 
				//saida da Procedure
				//OUT_RESULT = 1 SE EXECUTOU PROCEDURE
				//OUT_RESULT1 = 1 SE ENCONTROU REGISTROS AKG / AKX   0 SE NAO ENCONTROU

				If _cNomProc1  == NIL
					//atribui nome da procedure com criatrab
					_cNomProc1 := CriaTrab( , .F. )
										
					//script da procedure
					cQuery := " Create Procedure  "+_cNomProc1+"_"+cEmpAnt + " ( "
					cQuery+="   @IN_FILAKG  Char("+Alltrim(Str(Len(AKG->AKG_FILIAL)))+" ), "+CRLF
					cQuery+="   @IN_FILAKX  Char("+Alltrim(Str(Len(AKX->AKX_FILIAL)))+" ), "+CRLF
					cQuery+="   @IN_CODORC  Char("+Alltrim(Str(Len(AK1->AK1_CODIGO)))+" ), "+CRLF
					cQuery+="   @IN_CTAORC  Char("+Alltrim(Str(Len(AK3->AK3_CO)))+" ), "+CRLF
					cQuery+="   @IN_CCUSTO  Char("+Alltrim(Str(Len(AK2->AK2_CC)))+" ), "+CRLF
					cQuery+="   @IN_IDUSER  Char( 06 ), "+CRLF
					cQuery+="   @IN_DIREITO integer, "+CRLF
	
					cQuery+="   @OUT_RESULT Char( 01 ) OutPut,"+CRLF
					cQuery+="   @OUT_RESULT1 Char( 01 ) OutPut"+CRLF
					cQuery+=")"+CRLF
	
					cQuery+="as"+CRLF
					cQuery+="declare @iRecno     integer"+CRLF
					cQuery+="declare @IND_CCUSTO Char( "+Alltrim(Str(Len(AK3->AK3_CO)))+" ) "+CRLF
					
					cQuery+="begin"+CRLF
					cQuery+="   Select @OUT_RESULT = '0'"+CRLF
					cQuery+="   Select @OUT_RESULT1 = '0'"+CRLF
					cQuery+="   Select @iRecno  = 0"+CRLF
					
					cQuery += " SELECT @iRecno = ISNULL(R_E_C_N_O_,0), @IND_CCUSTO = AKG_CCUSTO " +CRLF
					cQuery += "  FROM " + RetSqlName("AKG") + " AKG " +CRLF
					cQuery += " WHERE "
					cQuery += "       AKG_FILIAL = @IN_FILAKG " +CRLF
					cQuery += "   AND AKG_ORCAME = @IN_CODORC " +CRLF
					cQuery += "   AND AKG_CO     = @IN_CTAORC " +CRLF
					cQuery += "   AND AKG_USER   = @IN_IDUSER " +CRLF
					cQuery += "   AND D_E_L_E_T_ = ' ' " +CRLF
					
					cQuery += " If @iRecno > 0 begin " + CRLF
					cQuery += "    select @OUT_RESULT = '1' "+CRLF
					cQuery += "    If @IND_CCUSTO > '1' begin " + CRLF
					cQuery += "    		select @OUT_RESULT1 = '1' "+CRLF
					cQuery += "    end else begin "+CRLF
	
					cQuery+="         Select @iRecno  = 0"+CRLF
					cQuery += "       SELECT @iRecno = ISNULL(R_E_C_N_O_,0) " +CRLF
					cQuery += "       FROM " + RetSqlName("AKX") + " AKX " +CRLF
					cQuery += "       WHERE "
					cQuery += "             AKX_FILIAL = @IN_FILAKX " +CRLF
					cQuery += "         AND AKX_USER   = @IN_IDUSER " +CRLF
					cQuery += "         AND AKX_DIREIT >= @IN_DIREITO " +CRLF
					cQuery += "         AND AKX_CC_INI >= @IN_CCUSTO " +CRLF  
					cQuery += "         AND AKX_CC_FIN <= @IN_CCUSTO " +CRLF
					cQuery += "         AND D_E_L_E_T_ = ' ' " +CRLF
					cQuery += "       If @iRecno > 0 begin " + CRLF
					cQuery += "         select @OUT_RESULT = '1' "+CRLF
					cQuery += "    	    select @OUT_RESULT1 = '1' "+CRLF
					cQuery += "      end else begin "+CRLF 
					cQuery += "         select @OUT_RESULT = '1' "+CRLF
					cQuery += "         select @OUT_RESULT1 = '0' "+CRLF 
					cQuery += "      end "+CRLF 
					cQuery += "   end "+CRLF 

					cQuery += " end else begin "+CRLF 
					cQuery += "    select @OUT_RESULT = '1' "+CRLF
					cQuery += "    select @OUT_RESULT1 = '0' "+CRLF 
					cQuery += " end "+CRLF 
					
					cQuery += "End " + CRLF
					
					cQuery := MsParse(cQuery, If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
					cQuery := CtbAjustaP(.F., cQuery, 0)
					
					If Empty( cQuery )
						MsgAlert(MsParseError(),"Error in Parse : " + _cNomProc1 )
						_lProcCCUs := .F.
					Else
						If !TCSPExist( _cNomProc1+"_"+cEmpAnt )
							nRet := TcSqlExec(cQuery)
							If nRet <> 0
								If !IsBlind()
									MsgAlert(TcSqlError(), "Error in Create Procedure "+_cNomProc1)
									_lProcCCUs := .F.
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf

				//executa a procedure
				aResult	:= TCSPEXEC( 	xProcedures( _cNomProc1 ),;
								xFilial("AKG"),;				//xFilial AKG
								xFilial("AKX"),;				//xFilial AKG
								cOrcame,;						//cOrcame 
	 							cCO,;					        //Conta Orcamentaria
	 							cCentroCusto,;					//Centro de Custo
	 							__cUserID,;						//Id User
	 							nDireito )					    //direito

				If Empty( aResult )
	
					If !__lBlind
						MsgAlert( "Error in exec stored procedure " + " " + _cNomProc1 + ": " + TCSqlError() ) // "Erro executando a Stored Procedure"
					EndIf
					_lProcCCUs := .F.
				
				Else

					If aResult[1] == '1'  //1o. elemento de aReturn informa se executou a procedure sem erros
					
						If aResult[2] == '1' 
							lRet := .T.
						Else        
				
							aAreaAK3	:= AK3->(GetArea())
							//Analisa as permisoes a CC da conta PAI
							AK3->(dbSetOrder(1))
					
							If AK3->(MsSeek(xFilial()+cOrcame+If(Empty(cRevisa),AK1->AK1_VERSAO,cRevisa)+cCOPai))
							  	lRet	:=	PcoCC_User(cOrcame, AK3->AK3_CO,AK3->AK3_PAI  ,nCheck,cCampo,cRevisa,cCentroCusto,nDireito)
							EndIf
				
							RestArea(aAreaAK3)
					
						EndIf
					
					EndIf
					
				EndIf
								
			EndIf		

			If !_lProcCCUs
			
				aAreaAKG	:= AKG->(GetArea())
				dbSelectArea("AKG")
				dbSetOrder(1)
				If MsSeek(xFilial()+cOrcame+cCO+__cUserID) 
					//Se tem acesso total por CC, libera
					If Val(AKG->AKG_CCUSTO) > 1
						lRet := .T.
					Else
		
						//Avalia o acesso a CC
						aAreaAKX	:= AKX->(GetArea())
			        	AKX->(dbSetOrder(1))
						If AKX->(MsSeek(xFilial()+__cUserID))
							While AKX->(!Eof() .And. AKX_FILIAL == xFilial("AKX") .And. AKX_USER == __cUserID)
								If PadL(Alltrim(cCentroCusto),Len(AKX->AKX_CC_INI)) >= PadL(AllTrim(AKX->AKX_CC_INI),Len(AKX->AKX_CC_INI)) .And. ;
									PadL(Alltrim(cCentroCusto),Len(AKX->AKX_CC_INI)) <= PadL(AllTrim(AKX->AKX_CC_FIN),Len(AKX->AKX_CC_INI)) .And. ;
									Val(AKX->(FieldGet(FieldPos("AKX_DIREIT")))) >= nDireito
									lRet := .T.
									EXIT
								EndIf
								AKX->(dbSkip())
							EndDO
						EndIf
						RestArea(aAreaAKX)
						
					Endif
				Else        
		
					aAreaAK3	:= AK3->(GetArea())
					//Analisa as permisoes a CC da conta PAI
					AK3->(dbSetOrder(1))
			
					If AK3->(MsSeek(xFilial()+cOrcame+If(Empty(cRevisa),AK1->AK1_VERSAO,cRevisa)+cCOPai))
					  	lRet	:=	PcoCC_User(cOrcame, AK3->AK3_CO,AK3->AK3_PAI  ,nCheck,cCampo,cRevisa,cCentroCusto,nDireito)
					EndIf
		
					RestArea(aAreaAK3)
			
				EndIf
			
				RestArea(aAreaAKG)
				
			EndIf

		EndIf

	EndIf
	
	RestArea(aAreaAK1)
	RestArea(aArea)

EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoDirCC_User³ Autor ³ Paulo Carnelossi   ³ Data ³ 22/10/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna o direito do Usuario no Centro Custo.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoDirCC_User(cCentroCusto, cUser)
Local nDireito := 0
Local cAlias := Alias()
Local aArea := GetArea()
Local aAreaAKX := AKX->(GetArea())

DEFAULT cUser := __cUserID

AKX->(dbSetOrder(1))
If Empty(cCentroCusto) .OR. cUser=="000000"
   nDireito := 3
ElseIf AKX->(MsSeek(xFilial("AKX")+cUser))
	While AKX->(!Eof() .And. AKX_FILIAL == xFilial("AKX") .And. AKX_USER == cUser)
		If PadL(Alltrim(cCentroCusto),Len(AKX->AKX_CC_INI)) >= PadL(AllTrim(AKX->AKX_CC_INI),Len(AKX->AKX_CC_INI)) .And. ;
			PadL(Alltrim(cCentroCusto),Len(AKX->AKX_CC_INI)) <= PadL(AllTrim(AKX->AKX_CC_FIN),Len(AKX->AKX_CC_INI)) 
			nDireito := Val(AKX->AKX_DIREIT)
			EXIT
		EndIf
		AKX->(dbSkip())
	End
EndIf

RestArea(aAreaAKX)
RestArea(aArea)
dbSelectArea(cAlias)

Return(nDireito)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOChk_CC ºAutor  ³Paulo Carnelossi    º Data ³  25/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para validacao se usuario tem direito ao centro de   º±±
±±º          ³custo informado e vericacao dos direitos                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOChk_CC(cArquivo, oGetDados, nLin)
Local nDireito, cCentroCusto, cOrcame, cCO, cCOPai, cRevisa
Local nCheck := 2
Local cCampo := "CCUSTO"
Local lRet := .F.
Local aAreaAK3 := AK3->(GetArea())
Local nCpoCC := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "AK2_CC"})

If nCpoCC > 0  // Se campo AK2_CC ESTIVER EM USO VALIDA DIR USUARIO
	cOrcame := AK1->AK1_CODIGO
	
	dbSelectArea("AK3")
	dbGoto((cArquivo)->RECNO)
	cCO :=  (cArquivo)->XK3_CO
	cCOPai := AK3->AK3_PAI
	cRevisa := AK3->AK3_VERSAO
	
	If ReadVar() == "M->AK2_CC"
		cCentroCusto := M->AK2_CC
	Else
		cCentroCusto := oGetDados:aCols[nLin][nCpoCC]
	EndIf
	
	lRet := PcoCC_User(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,cCentroCusto,2/*nDireito*/)
	
	If !lRet 
		HELP("  ",1,"PCONOITEM")
	EndIf
Else
	lRet := .T. //se campo AK2_CC == NAO USADO
EndIf

RestArea(aAreaAK3)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoIC_User³ Autor ³ Paulo Carnelossi      ³ Data ³ 26/10/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que verifica os direitos do Usuario x Item Contabil.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoIC_User(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,cItemCtb,nDireito)
Local lRet	:= .F.
Local aArea
Local aAreaAK1
Local aAreaAKG
Local aAreaAKY
Local aAreaAK3
Local cQuery
Local aResult

DEFAULT nDireito := 1

If __cUserID=="000000"
	lRet := .T.

ElseIf Empty(cItemCtb)
	lRet := .T.

Else

	aArea	:= GetArea()
	aAreaAK1	:= AK1->(GetArea())

	AK1->(dbSetOrder(1))
	If AK1->(MsSeek(xFilial()+cOrcame))
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se existe o controle de usuarios esta habilitado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If AK1->AK1_CTRUSR == "2"  //se nao tem controle por usuario retorna sempre .t.
		
			lRet := .T.
		
		Else

			If _lProcICUs  == NIL
				_lProcICUs := Alltrim( TcGetDb() ) $ "MSSQL/MSSQL7/ORACLE/DB2/INFORMIX"
			EndIf
	
			If _lProcICUs
			
				//cria a procedure
				//parametros de entrada da procedure
				//Filial AKG
				//Filial AKY
				//Codigo do orcamento
				//Conta Orcamentaria
                //Item Contabil
				//Id Usuario
				//nDireito 
				//saida da Procedure
				//OUT_RESULT = 1 SE EXECUTOU PROCEDURE
				//OUT_RESULT1 = 1 SE ENCONTROU REGISTROS AKG / AKY   0 SE NAO ENCONTROU

				If _cNomProc2  == NIL
					//atribui nome da procedure com criatrab
					_cNomProc2 := CriaTrab( , .F. )
										
					//script da procedure
					cQuery := " Create Procedure  "+_cNomProc2+"_"+cEmpAnt+ " ( "
					cQuery+="   @IN_FILAKG  Char("+Alltrim(Str(Len(AKG->AKG_FILIAL)))+" ), "+CRLF
					cQuery+="   @IN_FILAKY  Char("+Alltrim(Str(Len(AKY->AKY_FILIAL)))+" ), "+CRLF
					cQuery+="   @IN_CODORC  Char("+Alltrim(Str(Len(AK1->AK1_CODIGO)))+" ), "+CRLF
					cQuery+="   @IN_CTAORC  Char("+Alltrim(Str(Len(AK3->AK3_CO)))+" ), "+CRLF
					cQuery+="   @IN_ITMCTB  Char("+Alltrim(Str(Len(AK2->AK2_ITCTB)))+" ), "+CRLF
					cQuery+="   @IN_IDUSER  Char( 06 ), "+CRLF
					cQuery+="   @IN_DIREITO integer, "+CRLF
	
					cQuery+="   @OUT_RESULT Char( 01 ) OutPut,"+CRLF
					cQuery+="   @OUT_RESULT1 Char( 01 ) OutPut"+CRLF
					cQuery+=")"+CRLF
	
					cQuery+="as"+CRLF
					cQuery+="declare @iRecno     integer"+CRLF
					cQuery+="declare @IND_ITMCTB Char( "+Alltrim(Str(Len(AK2->AK2_ITCTB)))+" ) "+CRLF
					
					cQuery+="begin"+CRLF
					cQuery+="   Select @OUT_RESULT = '0'"+CRLF
					cQuery+="   Select @OUT_RESULT1 = '0'"+CRLF
					cQuery+="   Select @iRecno  = 0"+CRLF
					
					cQuery += " SELECT @iRecno = ISNULL(R_E_C_N_O_,0), @IND_ITMCTB = AKG_ITMCTB " +CRLF
					cQuery += "  FROM " + RetSqlName("AKG") + " AKG " +CRLF
					cQuery += " WHERE "
					cQuery += "       AKG_FILIAL = @IN_FILAKG " +CRLF
					cQuery += "   AND AKG_ORCAME = @IN_CODORC " +CRLF
					cQuery += "   AND AKG_CO     = @IN_CTAORC " +CRLF
					cQuery += "   AND AKG_USER   = @IN_IDUSER " +CRLF
					cQuery += "   AND D_E_L_E_T_ = ' ' " +CRLF
					
					cQuery += " If @iRecno > 0 begin " + CRLF
					cQuery += "    select @OUT_RESULT = '1' "+CRLF
					cQuery += "    If @IND_ITMCTB > '1' begin " + CRLF
					cQuery += "    		select @OUT_RESULT1 = '1' "+CRLF
					cQuery += "    end else begin "+CRLF
	
					cQuery+="         Select @iRecno  = 0"+CRLF
					cQuery += "       SELECT @iRecno = ISNULL(R_E_C_N_O_,0) " +CRLF
					cQuery += "       FROM " + RetSqlName("AKY") + " AKY " +CRLF
					cQuery += "       WHERE "
					cQuery += "             AKY_FILIAL = @IN_FILAKY " +CRLF
					cQuery += "         AND AKY_USER   = @IN_IDUSER " +CRLF
					cQuery += "         AND AKY_DIREIT >= @IN_DIREITO " +CRLF
					cQuery += "         AND AKY_IC_INI >= @IN_ITMCTB " +CRLF  
					cQuery += "         AND AKY_IC_FIN <= @IN_ITMCTB " +CRLF
					cQuery += "         AND D_E_L_E_T_ = ' ' " +CRLF
					cQuery += "       If @iRecno > 0 begin " + CRLF
					cQuery += "         select @OUT_RESULT = '1' "+CRLF
					cQuery += "    	    select @OUT_RESULT1 = '1' "+CRLF
					cQuery += "      end else begin "+CRLF 
					cQuery += "         select @OUT_RESULT = '1' "+CRLF
					cQuery += "         select @OUT_RESULT1 = '0' "+CRLF 
					cQuery += "      end "+CRLF 
					cQuery += "   end "+CRLF 
									
					cQuery += " end else begin "+CRLF 
					cQuery += "    select @OUT_RESULT = '1' "+CRLF
					cQuery += "    select @OUT_RESULT1 = '0' "+CRLF 
					cQuery += " end "+CRLF 
					
					cQuery += "End " + CRLF
					
					cQuery := MsParse(cQuery, If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
					cQuery := CtbAjustaP(.F., cQuery, 0)
					
					If Empty( cQuery )
						MsgAlert(MsParseError(),"Error in Parse : " + _cNomProc2 )
						_lProcICUs := .F.
					Else
						If !TCSPExist( _cNomProc2+"_"+cEmpAnt )
							nRet := TcSqlExec(cQuery)
							If nRet <> 0
								If !IsBlind()
									MsgAlert(TcSqlError(), "Error in Create Procedure "+_cNomProc2)
									_lProcICUs := .F.
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf

				//executa a procedure
				aResult	:= TCSPEXEC( 	xProcedures( _cNomProc2 ),;
								xFilial("AKG"),;				//xFilial AKG
								xFilial("AKY"),;				//xFilial AKG
								cOrcame,;						//cOrcame 
	 							cCO,;					        //Conta Orcamentaria
	 							cItemCtb,;					    //Item Contabil
	 							__cUserID,;						//Id User
	 							nDireito )					    //direito

				If Empty( aResult )
	
					If !__lBlind
						MsgAlert( "Error in exec stored procedure " + " " + _cNomProc2 + ": " + TCSqlError() ) // "Erro executando a Stored Procedure"
					EndIf
					_lProcICUs := .F.
				
				Else

					If aResult[1] == '1'  //1o. elemento de aReturn informa se executou a procedure sem erros
					
						If aResult[2] == '1' 
							lRet := .T.
						Else        
				
							aAreaAK3	:= AK3->(GetArea())
							//Analisa as permisoes a CC da conta PAI
							AK3->(dbSetOrder(1))
							
							If AK3->(MsSeek(xFilial()+cOrcame+If(Empty(cRevisa),AK1->AK1_VERSAO,cRevisa)+cCOPai))
								lRet 	:=	PcoIC_User(cOrcame,AK3->AK3_CO,AK3->AK3_PAI,nCheck,cCampo,cRevisa,cItemCtb,nDireito)
							EndIf
							RestArea(aAreaAK3)
					
						EndIf
					
					EndIf
					
				EndIf
								
			EndIf		

			If ! _lProcICUs
				aAreaAKG	:= AKG->(GetArea())
			
				dbSelectArea("AKG")
				dbSetOrder(1)
				If MsSeek(xFilial()+cOrcame+cCO+__cUserID) 
					//Se tem acesso total retorna TRUE
					If Val(AKG->AKG_ITMCTB) > 1
						lRet := .T.
					Else                              
						//Avalia o acesso por ITEM CONTABIL
						aAreaAKY	:= AKY->(GetArea())
						
			        	AKY->(dbSetOrder(1))
						If AKY->(MsSeek(xFilial()+__cUserID))
							While AKY->(!Eof() .And. AKY_FILIAL == xFilial("AKY") .And. AKY_USER == __cUserID)
								If PadL(Alltrim(cItemCtb),Len(AKY->AKY_IC_INI)) >= PadL(AllTrim(AKY->AKY_IC_INI),Len(AKY->AKY_IC_INI)) .And. ;
										PadL(Alltrim(cItemCtb),Len(AKY->AKY_IC_INI)) <= PadL(AllTrim(AKY->AKY_IC_FIN),Len(AKY->AKY_IC_INI)) .And. ;
									Val(AKY->(FieldGet(FieldPos("AKY_DIREIT")))) >= nDireito
									lRet := .T.
									EXIT
								EndIf
								AKY->(dbSkip())
							End
						EndIf
						
						RestArea(aAreaAKY)
						
					Endif
				Else             
					//Avalia para a conta PAI
					aAreaAK3	:= AK3->(GetArea())
					
					AK3->(dbSetOrder(1))
					If AK3->(MsSeek(xFilial()+cOrcame+If(Empty(cRevisa),AK1->AK1_VERSAO,cRevisa)+cCOPai))
						lRet 	:=	PcoIC_User(cOrcame,AK3->AK3_CO,AK3->AK3_PAI,nCheck,cCampo,cRevisa,cItemCtb,nDireito)
					EndIf

					RestArea(aAreaAK3)					
					
				EndIf
				
				RestArea(aAreaAKG)
				
			EndIf
		EndIf
	EndIf
	
	RestArea(aAreaAK1)
	RestArea(aArea)

EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoDirIC_User³ Autor ³ Paulo Carnelossi   ³ Data ³ 26/10/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna o direito do Usuario no Item Contabil.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoDirIC_User(cItemCtb, cUser)
Local nDireito := 0
Local cAlias := Alias()
Local aArea := GetArea()
Local aAreaAKY := AKY->(GetArea())

DEFAULT cUser := __cUserID

AKY->(dbSetOrder(1))
If Empty(cItemCtb) .OR. cUser=="000000"
   nDireito := 3
ElseIf AKY->(MsSeek(xFilial("AKY")+cUser))
	While AKY->(!Eof() .And. AKY_FILIAL == xFilial("AKY") .And. AKY_USER == cUser)
		If PadL(Alltrim(cItemCtb),Len(AKY->AKY_IC_INI)) >= PadL(AllTrim(AKY->AKY_IC_INI),Len(AKY->AKY_IC_INI)) .And. ;
			PadL(Alltrim(cItemCtb),Len(AKY->AKY_IC_INI)) <= PadL(AllTrim(AKY->AKY_IC_FIN),Len(AKY->AKY_IC_INI)) 
			nDireito := Val(AKY->AKY_DIREIT)
			EXIT
		EndIf
		AKY->(dbSkip())
	End
EndIf

RestArea(aAreaAKY)
RestArea(aArea)
dbSelectArea(cAlias)

Return(nDireito)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOChk_IC ºAutor  ³Paulo Carnelossi    º Data ³  26/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para validacao se usuario tem direito ao Item Conta- º±±
±±º          ³bil informado e vericacao dos direitos                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOChk_IC(cArquivo, oGetDados, nLin)
Local nDireito, cItemCtb, cOrcame, cCO, cCOPai, cRevisa
Local nCheck := 2
Local cCampo := "ITMCTB"
Local lRet := .F.
Local aAreaAK3 := AK3->(GetArea())
Local nCpoIC   := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "AK2_ITCTB"})


If nCpoIC > 0 // se campo AK2_ITCTB ESTIVER EM USO VALIDA DIREITO USUARIO
	cOrcame := AK1->AK1_CODIGO
	
	dbSelectArea("AK3")
	dbGoto((cArquivo)->RECNO)
	cCO :=  (cArquivo)->XK3_CO
	cCOPai := AK3->AK3_PAI
	cRevisa := AK3->AK3_VERSAO
	
	If ReadVar() == "M->AK2_ITCTB"
		cItemCtb := M->AK2_ITCTB
	Else
		cItemCtb := oGetDados:aCols[nLin][nCpoIC]
	EndIf
	
	lRet := PcoIC_User(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,cItemCtb,2/*nDireito*/)
	
	If !lRet
		HELP("  ",1,"PCONOITEM")
	EndIf
Else
	lRet := .T. // Se campo AK2_ITCTB == NAO USADO
EndIf

RestArea(aAreaAK3)

Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoCV_User³ Autor ³ Paulo Carnelossi      ³ Data ³ 26/10/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que verifica os direitos do Usuario x Classe Valor.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoCV_User(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,cClasseValor,nDireito)
Local lRet	:= .F.
Local aArea	:= GetArea()
Local aAreaAK2	:= AK2->(GetArea())
Local aAreaAK1	:= AK1->(GetArea())
Local aAreaAKG	:= AKG->(GetArea())
Local aAreaAKV	:= AKV->(GetArea())
Local aAreaAK3	:= AK3->(GetArea())

DEFAULT nDireito := 1

AK1->(dbSetOrder(1))
AK1->(MsSeek(xFilial()+cOrcame))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o controle de usuarios esta habilitado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cClasseValor) .OR. AK1->AK1_CTRUSR == "2"  //se nao tem retorna sempre .t.
	RestArea(aAreaAK1)
	RestArea(aAreaAK2)
	RestArea(aArea)
	Return(.T.)
EndIf

If __cUserID=="000000"
	lRet := .T.
Else
	dbSelectArea("AKG")
	dbSetOrder(1)
	If MsSeek(xFilial()+cOrcame+cCO+__cUserID) 
		//Se tem acesso total retorna TRUE
		If Val(AKG->AKG_CLAVLR) > 1
			lRet := .T.
		Else                              
		//Avalia o controle por CV	
			AKV->(dbSetOrder(1))
			If AKV->(MsSeek(xFilial()+__cUserID))
				While AKV->(!Eof() .And. AKV_FILIAL == xFilial("AKV") .And. AKV_USER == __cUserID)
					If PadL(Alltrim(cClasseValor),Len(AKV->AKV_CV_INI)) >= PadL(AllTrim(AKV->AKV_CV_INI),Len(AKV->AKV_CV_INI)) .And. ;
							PadL(Alltrim(cClasseValor),Len(AKV->AKV_CV_INI)) <= PadL(AllTrim(AKV->AKV_CV_FIN),Len(AKV->AKV_CV_INI)) .And. ;
						Val(AKV->(FieldGet(FieldPos("AKV_DIREIT")))) >= nDireito
						lRet := .T.
						EXIT
					EndIf
					AKV->(dbSkip())
				Enddo
			EndIf
		Endif
	Else
		AK3->(dbSetOrder(1))
		If AK3->(MsSeek(xFilial()+cOrcame+If(Empty(cRevisa),AK1->AK1_VERSAO,cRevisa)+cCOPai))
			lRet	:=	PcoCV_User(cOrcame,AK3->AK3_CO,AK3->AK3_PAI,nCheck,cCampo,cRevisa,cClasseValor,nDireito)
		EndIf
	EndIf
EndIf

RestArea(aAreaAK1)
RestArea(aAreaAK2)
RestArea(aAreaAKG)
RestArea(aAreaAKV)
RestArea(aAreaAK3)
RestArea(aArea)
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoDirCV_User³ Autor ³ Paulo Carnelossi   ³ Data ³ 26/10/2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna o direito do Usuario na Classe de Valor.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoDirCV_User(cClasseValor, cUser)
Local nDireito := 0
Local cAlias := Alias()
Local aArea := GetArea()
Local aAreaAKV := AKV->(GetArea())

DEFAULT cUser := __cUserID

AKV->(dbSetOrder(1))
If Empty(cClasseValor) .OR. cUser=="000000"
   nDireito := 3
ElseIf AKV->(MsSeek(xFilial("AKV")+cUser))
	While AKV->(!Eof() .And. AKV_FILIAL == xFilial("AKV") .And. AKV_USER == cUser)
		If PadL(Alltrim(cClasseValor),Len(AKV->AKV_CV_INI)) >= PadL(AllTrim(AKV->AKV_CV_INI),Len(AKV->AKV_CV_INI)) .And. ;
			PadL(Alltrim(cClasseValor),Len(AKV->AKV_CV_INI)) <= PadL(AllTrim(AKV->AKV_CV_FIN),Len(AKV->AKV_CV_INI))
			nDireito := Val(AKV->AKV_DIREIT)
			EXIT
		EndIf
		AKV->(dbSkip())
	End
EndIf

RestArea(aAreaAKV)
RestArea(aArea)
dbSelectArea(cAlias)

Return(nDireito)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOChk_CV ºAutor  ³Paulo Carnelossi    º Data ³  26/10/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para validacao se usuario tem direito a classe de    º±±
±±º          ³valor informado e vericacao dos direitos                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOChk_CV(cArquivo, oGetDados, nLin)
Local nDireito, cClasseValor, cOrcame, cCO, cCOPai, cRevisa
Local nCheck := 2
Local cCampo := "CLAVLR"
Local lRet := .F.
Local aAreaAK3 := AK3->(GetArea())
Local nCpoCV := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == "AK2_CLVLR"})


If nCpoCV > 0 // se campo AK2_CLVLR ESTIVER EM USO VALIDA DIREITO DO USUARIO

	cOrcame := AK1->AK1_CODIGO
	
	dbSelectArea("AK3")
	dbGoto((cArquivo)->RECNO)
	cCO :=  (cArquivo)->XK3_CO
	cCOPai := AK3->AK3_PAI
	cRevisa := AK3->AK3_VERSAO
	
	If ReadVar() == "M->AK2_CLVLR"
		cClasseValor := M->AK2_CLVLR
	Else
		cClasseValor := oGetDados:aCols[nLin][nCpoCV]
	EndIf
	
	lRet := PcoCV_User(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,cClasseValor,2/*nDireito*/)
	
	If !lRet
		HELP("  ",1,"PCONOITEM")
	EndIf
Else
	lRet := .T.  // se campo AK2_CLVLR == NAO USADO
EndIf

RestArea(aAreaAK3)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOChk_AcessoºAutor ³Paulo Carnelossi    º Data ³ 26/10/04  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para validacao se usuario tem direito ao centro de   º±±
±±º          ³custo/item contabil/classe de valor informado e vericacao   º±±
±±º          ³dos direitos do usuario nas contas superior                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOChk_Acesso(cArquivo, oGetDados, nLin)
Local lRet := .T.
Local nPosId	:=	aScan( oGetDados:aHeader, {|x|AllTrim(x[2])=="AK2_ID"})	// Posicao da Classe Orcamentaria no aCols
Local lIncluiLin := .F.
Local lViewModify := .F.
Local lModify := .F.
Local cChvLck := ""
Local aColAlt := {}
/*                                                   
Implementar para entidade e para CO
*/
dbSelectArea("AK3")
dbGoto((cArquivo)->RECNO)

If oGetDados:lNewLine
	aAdd(aLineNew, AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+oGetDados:aCols[nLin][nPosID] )
EndIf

If Ascan( aLineNew, AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+oGetDados:aCols[nLin][nPosID] ) > 0
	lIncluiLin := .T.
EndIf

If lIncluiLin .Or. oGetDados:aCols[nLin][nPosID] == PadR("*", Len(AK2->AK2_ID))
	lRet    := .T.
Else	
    //somente entra quando em alteracao da linha
	cChvLck := AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+oGetDados:aCols[nLin][nPosID]	
	lRet	:=	PcoLockAK2(cChvLck,,@lViewModify)
EndIf

If lRet
	lRet := PCOChk_CC(cArquivo, oGetDados, nLin)
Endif

If lRet 
	lRet := PCOChk_IC(cArquivo, oGetDados, nLin)
EndIf
	
If lRet 
	lRet := PCOChk_CV(cArquivo, oGetDados, nLin)
EndIf

If lIncluiLin .And. lRet
	oGetDados:Acols[nLin, nPosId] := PadR("*", Len(AK2->AK2_ID))
EndIf

If lRet .And. lViewModify
   lModify := PcoModifyAK2(cChvLck,oGetDados,nPosId,aColAlt)
   If lModify
		Aviso(STR0302, STR0618, {"Ok"})  //"Atencao"###"Foram alterados alguns valores deste item orcamentario apos a leitura. Dados serao atualizados."
			//se nao, destrava registro lockado e voltapara tela de digitacao
		Pco_Alt_Lin_GetDados(oGetDados,nPosId,aColAlt)
	EndIf	
EndIf
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function It_Orc_Lock(cArquivo,cRevisa,oGD,aRecNoVisible)
Local lRet := .F.

If SoftLock("AK3")         
	If AK3->( FieldPos("AK3_LOGLCK"))  == 0  
		aRecNoVisible := {}
		Processa({ || PcoPlanIt(cArquivo,cRevisa,oGD,aRecNoVisible,.T.)},,STR0423)
	Else
		//Forcar releitura do banco
		AK3->(DbSkip())
		AK3->(DbSkip(-1))
	 	If AK3->AK3_LOGLCK > cLastAK3Read
			aRecNoVisible := {}
			Processa({ || PcoPlanIt(cArquivo,cRevisa,oGD,aRecNoVisible,.T.)},,STR0423)
		Endif
	//	RecLock('AK3',.F.)	
		AK3->AK3_LOGLCK	:=	Dtos(MSDate())+Alltrim(Str(Seconds()))
	//	MsUnLock()
	Endif                    
	oCopia:bWhen:= {|| .F. }    
	oCola:bWhen	:= {|| .F. }    
	oEdit:bWhen := {|| .F. }
	oFormZe1:SetFocus()
	lRet := .T.
EndIf

Return(lRet)
                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoVerAtu(cPlanilha)
Local cAlias := ALIAS()
Local aArea  := GetArea()
Local aAreaAK1 := AK1->(GetArea())
Local cVerAtu := ""
Local nRecAK1

dbSelectArea("AK1")
dbSetOrder(1)

If MSSeek(xFilial("AK1")+PadR(cPlanilha,Len(AK1->AK1_CODIGO)))
	While AK1->(! Eof() .And. AK1_FILIAL+AK1_CODIGO == xFilial("AK1")+cPlanilha)
		cVerAtu	:= AK1->AK1_VERSAO
		nRecAK1 := AK1->(Recno())
		AK1->(dbSkip())
	End
	AK1->(dbGoto(nRecAK1))
EndIf
   
RestArea(aAreaAK1)
RestArea(aArea)
dbSelectArea(cAlias)

Return(cVerAtu)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoVer_Grava(cArquivo, oGetDados, oBrowse)
Local lRet		:= .T.
Local nX
Local nPosId	:=	aScan( oGetDados:aHeader, {|x|AllTrim(x[2])=="AK2_ID"})	// Posicao da Classe Orcamentaria no aCols

If !Eval(oWrite:bWhen)
	nRecPos := (cArquivo)->(RECNO)
Endif
If Eval(oWrite:bWhen)
	If nRecPos > 0 .And. Aviso(STR0302, STR0303, {STR0304,STR0305}, 2) == 2 //"Atencao"###"Nao foi gravado as alteracoes apos edicao. Abandona sem gravar ? "###"Sim"###"Nao"
		(cArquivo)->(dbGoto(DBLocate(nRecPos)))
		AKO->( DBGOTO( nRecEdic ) )

		oBrowse:Refresh()
		oGetDados:oBrowse:SetFocus()

		lRet := .F.
	Else
		nRecEdic := 0
		oEdit:bWhen		:= {||.T.}
		oWrite:bWhen	:= {||.F.}
		If ( Type('oCancel') <> "U" ) .and. ( ValType(oCancel) == "O" ) .and. ( ValType(oCancel:bWhen) == "B" )
			oCancel:bWhen := {||.F.}
		EndIf
		oGetDados:oBrowse:SetFocus()
		oBrowse:Refresh()

		AK3->(dbGoto((cArquivo)->RECNO))
		For nX:=1 To Len(aLocksAK2)
			UnLockbyName(aLocksAK2[nX])
		Next      
		aLocksAK2	:=	{}
	EndIf	
EndIf

If !(ValType(oBrowse) == "U")
	oBrowse:Refresh()	
EndIf
If !(ValType(oGetDados) == "U")
	oGetDados:oBrowse:SetFocus()
EndIf
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoCopy_aCols(oGd, aColsCopy, aForm, lVisao)
Local lContinua 	:= .T.
Local nPosClasse 	:= aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})    
Local nX
DEFAULT lVisao 		:= .F.


If !Empty(aColsCopy)
	If Aviso(STR0302,STR0310,{STR0304, STR0305},2) == 2 //"Atencao"###"Os valores da grade o item orcamentario ja foi copiado! Sobrepor os valores ?"###"Sim"###"Nao"
		lContinua := .F.
	EndIf	
EndIf

If lContinua
	aFormCopy := aClone(aForm)
	aColsCopy := { {} , aClone(oGd:aHeader) , oGd:nAt }
	// Monta copia somente de linhas com Classe Orçamentaria
	For nX := 1 To Len(oGd:aCols)
		If lVisao .Or. !Empty(oGd:aCols[nX,nPosClasse])
			aAdd(aColsCopy[1], oGd:aCols[nX] )
		EndIf
	Next
EndIf

// Limpa o aColsCopy caso não tenha itens a serem copiados.
If Len(aColsCopy[1])=0
	aColsCopy := {}
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoColar_aCols(oGd, aColsCopy, aForm)
Local lContinua := .T., lColaLinha := .T., lRet := .T.
Local lLinhaVazia, nItem, nValor, nPosItem, nPosValor, nPosClasse, nX
Local MyaCols, MyaHeader, nLinAt, nPosIt, nY, nOpca
Local nW

nPosClasse := aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})    

If Empty(aColsCopy) .OR. ;
    Empty(aColsCopy[1][1][nPosClasse])  //verifica se 1a. linha do acols nao esta vazio
	Aviso(STR0302,STR0311,{STR0168},2) //"Atencao"###"Nao sera possivel colar pois  os valores da grade do item orcamentario nao foram copiados!"###"Fechar"
	lContinua := .F.
	lRet := .F.
Else
	MyaCols := aClone(aColsCopy[1])
	MyaHeader := aClone(aColsCopy[2])
	nLinAt := aColsCopy[3]

	If (nOpca := Aviso(STR0312,STR0313,{STR0314, STR0315, STR0176},1)) == 3 //"Linha ou Grade"###"Voce deseja colar ?"###"Linha"###"Grade"###"Abandonar"
		lContinua := .F.
		lRet := .F.
	ElseIf nOpca == 2
		lColaLinha := .F.
	EndIf	
EndIf

If lContinua   
	lLinhaVazia := .F.
	nItem := 0
	nValor := 0
	nPosItem := aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_ID"})
	nPosValor := aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_VAL"})

    If nPosItem == 0 .OR. nPosValor == 0 .OR. nPosClasse == 0
    	lContinua := .F.
    EndIf
    
    If lContinua
    	//verifica se a ultima linha esta vazia
    	nItem := Val(oGd:aCols[Len(oGd:aCols)][nPosItem])
    	For nX := nPosValor TO Len(oGd:aCols[Len(oGd:aCols)])-1
        	If !Empty(oGD:aCols[oGD:nAt,nPosClasse])
				nValor += PcoPlanVal(oGd:Acols[Len(oGd:aCols)][nX], oGd:Acols[Len(oGd:aCols)][nPosClasse])
			EndIf
        Next
        
        If nValor == 0
            lLinhaVazia := .T.
        	nItem--
        EndIf
        
        If nItem <= 0
        	nItem := 1
        Else
            nItem++
        EndIf

        //renumera os itens orcamentarios e cola 
        If nOpca == 2  //grade
	        	For nX := 1 TO Len(MyaCols)

	        	   //primeiro copiar as formulas se existir
					For nW := 1 TO Len(aForm)
						If aForm[nW][1] == nX /*nX eh a linha do acols*/
							aAdd(aFormula, { nItem, aForm[nW][2], aForm[nW][3]})
						EndIf
					Next
					
	            
	            	MyaCols[nX][nPosItem] := PadR("*", Len(AK2->AK2_ID)) //StrZero(nItem, MyaHeader[nPosItem][4])
		        	nItem++
	    	    Next
	    	    
	    	    //acrescenta ao acols existente
	        	For nX := 1 TO Len(MyaCols)
		        	
		        	If !Empty(oGD:aCols[oGD:nAt,nPosClasse])
		            	//acrescentar a linha
		         	aADD(oGD:aCols,Array(Len(oGD:aHeader)+1))
						oGD:aCols[Len(oGD:aCols)][Len(oGD:aHeader)+1] := .F.
		         	EndIf
		            
		            For nY := 1 TO Len(MyaCols[nX])
		            	oGd:aCols[Len(oGd:aCols)][nY] := MyaCols[nX][nY]
		            Next
	        	Next
	
        Else  //linha
        
            MyaCols[nLinAt][nPosItem] := PadR("*", Len(AK2->AK2_ID)) // StrZero(nItem, MyaHeader[nPosItem][4])

            If ! lLinhaVazia
            	aADD(oGD:aCols,Array(Len(oGD:aHeader)+1))
					oGD:aCols[Len(oGD:aCols)][Len(oGD:aHeader)+1] := .F.
				EndIf	
            
	        	//primeiro copiar as formulas se existir
	        	For nW := 1 TO Len(aForm)
	        	  	If aForm[nW][1] == nLinAt /*nLinAt eh a linha do acols*/
	        			aAdd(aFormula, { Len(oGd:aCols), aForm[nW][2], aForm[nW][3]})
	        		EndIf	
	         Next

            For nY := 1 TO Len(MyaCols[nLinAt])
            	oGd:aCols[Len(oGd:aCols)][nY] := MyaCols[nLinAt][nY]
            Next
            
        EndIf
        
    EndIf    

EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoMyVal  ºAutor  ³Paulo Carnelossi    º Data ³  31/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Recebe um string contendo valores e transforma em numerico  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoMyVal(cNum, cPicture)
Local cSepMilhar
Local cSepDecimal
Local cMileUm

//------------------------------------------------------------------------------------
//este trecho de codigo eh somente para descobrir qual o separador decimal e de Milhar 
cMileUm := Alltrim(Transform(1000.01, "@E 999,999.99"))
cSepDecimal := PadR(Right(cMileUm,3),1)
cSepMilhar  := PadR(Right(cMileUm,7),1)
//------------------------------------------------------------------------------------

If cPicture == NIL .OR. Empty(cPicture)
    If (At(cSepDecimal, cNum) > 0 .And. At(cSepMilhar, cNum) > 0) .OR. At(cSepDecimal, cNum) > 0
		cPicture := "@E 999,999,999,999.99"
	Else
		If At(cSepMilhar, cNum) > 0
			cPicture := "999999999999.99"
		Else
			cPicture := "999999999999"
		EndIf	
	EndIf
EndIf

If "@E" $ cPicture
	//primeiro transforma os "." em ""  //separador de milhar
	cNum := StrTran(cNum, cSepMilhar, "")
	//depois transforma as "," em "."  //separador decimal
	cNum := StrTran(cNum, cSepDecimal, ".")
EndIf

If "("$cNum
	cNum := StrTran(cNum,"(","")
	cNum := StrTran(cNum,")","")
	nNum := -Val(cNum)
Else
	nNum := Val(cNum)
EndIf

Return(nNum)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Digit_Form(oGd, oForm_Get, lVisual, nColGd)
Local nLin := oGd:nAt
Local nPosClasse
Local cClasse
Local cAK1Fase 	:= IIF(AK1->(FieldPos('AK1_FASE')) > 0 , AK1->AK1_FASE , "")

nPosClasse := aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})    

If nMvPar != 4 .Or. nPosClasse > 0
	cClasse := oGd:aCols[oGd:nAt][nPosClasse]
Else
	cClasse := M->AK2_CLASSE
EndIf

If Alltrim(oGD:aHeader[nColGd][2]) != "AK2_VAL" .Or. Empty(cClasse)
	Return(.F.)
EndIf   

lVisual := !PcoVldFase("AMR",cAK1Fase,"0015",.T.)

oForm_Get:Show()
oFormAply:Show()
oFormAband:Show()

If lVisual
	oFormZe:SetFocus()
	oForm_Get:bWhen := {||.F.}
	oFormAply:bWhen := {||.F.}
	oFormAband:bWhen:= {||.F.}
Else
	oForm_Get:SetFocus()
	oForm_Get:bWhen := {||.T.}
	oFormAply:bWhen := {||.T.}
	oFormAband:bWhen:= {||.T.}
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Form_Valid(cFormula, lVisual, oGd, nColGd)
Local nLin := oGd:nAt
Local cClasse, nValor := 0
Local nPosClasse

nPosClasse := aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})

If nMvPar != 4 .Or. nPosClasse > 0
	cClasse	:= oGD:aCols[nLin][nPosClasse]
Else
	cClasse  := M->AK2_CLASSE
EndIf		

If lVisual .Or. Empty(cClasse)
   Return(.F.)
EndIf   

cFormula := Alltrim(cFormula)
If !Empty(cFormula) .And. !lVisual .And. nColGd > 0
	If PcoTstForm('M->AK2_VALOR := '+cFormula)
        If (nPos := aScan(aFormula,{|x| AllTrim(x[2]) == Alltrim(oGD:aHeader[nColGd][1]) .And. ;
        									x[1] == nLin }))==0
           aAdd(aFormula, {nLin, Alltrim(oGD:aHeader[nColGd][1]), cFormula})
        Else
          	aFormula[nPos][3] := cFormula
        EndIf
    EndIf
EndIf    

Return(.t.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Form_Aplicar(cFormula, lVisual, oGd, nColGd)
Local nLin := oGd:nAt
Local lRet	:= .T.
Local cClasse, nValor := 0, nZ
Local nPosClasse
Local lContinua := .T.
Local nPosForm, nX, nPosHead, aCelAlt
Local nLinAt := oGD:oBrowse:nAt
Local cChvLck
Local nOpcAviso
Local nPosId	:=	aScan( oGD:aHeader, {|x|AllTrim(x[2])=="AK2_ID"})
Private dIniPer
Private dFimPer
//variaveis para carregar os valores armazenados na planilha excel
Private nValueExcel := 0
Private cFormAK2    := cFormula
Private aFormExcel  := {}

If nColGd > 0

	While .T.
	
		cChvLck := AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+oGD:aCols[nLin][nPosID]	
	
		If PCOLockAK2(cChvLck,.F.)
			Exit
		Else
			nOpcAviso	:=	1
			nOpcAviso	:=	Aviso(STR0302,STR0643+oGD:aCols[nLin][nPosID]+STR0644+AK3->AK3_CO+STR0645,{STR0646, STR0389}) //"Atencao"##"O item "##" da conta "##" esta em uso e nao pode ser alterado."##"Repetir"##"Cancelar"
			If nOpcAviso == 1
				Loop
			Else
				Return
			EndIf
		EndIf
				
    EndDo
    
	nPosClasse := aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})
	
	dIniPer	:=	Ctod(SubStr(oGd:aHeader[nColGd][1],01,10))
	dFimPer	:=	Ctod(SubStr(oGd:aHeader[nColGd][1],14,10))
	
	If nMvPar != 4 .OR. nPosClasse > 0
		cClasse	:= oGD:aCols[nLin][nPosClasse]
	Else
		cClasse  := M->AK2_CLASSE
	EndIf
		
	If lVisual .Or. Empty(cClasse)
	   Return
	EndIf   
	
	cFormula := Alltrim(cFormula)
	If !Empty(cFormula) .And. !lVisual .And. nColGd > 0
		If PcoTstForm('M->AK2_VALOR := '+cFormula)
			 //jogar todas as coluna em variaveis de memoria M-> para uso em formulas
		    For nZ := 1 TO Len(oGd:aHeader)
	    		If Alltrim(oGD:aHeader[nZ][2]) != "AK2_VAL"
					_SetOwnerPrvt(Trim(oGd:aHeader[nZ][2]), oGd:Acols[nLin][nZ])
		    	EndIf
	    	Next
	    	//jogar para variavel de memoria para uso em formula
	    	_SetOwnerPrvt("AK2_VALOR", PcoPlanVal(oGd:Acols[nLin][nColGd], cClasse))
		    nValor := &(cFormula)
	    	_SetOwnerPrvt("AK2_FORMUL", cFormula)
	    	_SetOwnerPrvt("AK2_PERIOD", CTOD(Subs(oGd:aHeader[nColGd][1],1,10)))
			oGd:aCols[nLin][nColGd] := PcoPlanCel(nValor, cClasse)
			If nMvPar == 4 .And. ;
				!Empty(oGd:aCols[nLin][COL_EDIT]) .And. ;
				oGd:aCols[nLin][COL_EDIT] == BMP_BRANCO
				oGd:aCols[nLin][COL_EDIT] := BMP_CHK
			EndIf
			oGD:oBrowse:Refresh()
			oGD:oBrowse:SetFocus()
	    EndIf
		If "PCOSETLINK"$AllTrim(Upper(cFormula))
			If Aviso(STR0316,STR0179+; //'Integracao Excel - Planilha Orçamentária'###"Este periodo esta vinculado a uma planilha em formato Excel ( XLS ). Voce deseja abrir aplanilha em modo edição ou alterar o conteudo manualmente ? ( Alterar o valor manualmente não garante a atualização da planilha Excel )"
											CHR(13)+CHR(10)+CHR(13)+CHR(10)+STR0180,{"Excel",STR0181},3,STR0182,,"MDIEXCEL")==1 //"Obs.: O modo edição requer o Microsoft Excel instalado."###"Manual"###"Planilhas Excel (XLS) "
				nPosIni := AT("PCOSETLINK(",cFormula)+12
				nPosFim := AT(",",Substr(cFormula,nPosIni))-2
				cObjeto := Substr(cFormula,nPosIni,nPosFim)
				dbSelectArea("AKE")
				dbSetOrder(1)
				dbSeek(xFilial()+AK1->AK1_CODIGO+cRevisa)
				dbSelectArea("ACB")
				dbSetOrder(2)
				If At("][", cObjeto) == 0 .And. dbSeek(xFilial()+"["+Alltrim(AK1->AK1_CODIGO)+"]["+cRevisa+"]"+cObjeto)
	    	       cObjeto := Alltrim(ACB->ACB_OBJETO)
	   				If Aviso(STR0302, STR0647,{STR0648, "> "+DTOC(M->AK2_PERIOD)+" < "})==1  //"Todos"##"As alteracoes efetuadas na planilha deverão ser aplicadas a todos os periodos ou apenas ao posicionado ?"##"Atencao"
						PcoXlsOpen(,,cObjeto,.T.,.T.)
					Else
						PcoXlsOpen(,,cObjeto,.T.,.F.)
					EndIf	
				ElseIf dbSeek(xFilial()+cObjeto)
	   				If Aviso(STR0302, STR0647,{STR0648, "> "+DTOC(M->AK2_PERIOD)+" <"})==1  //"Todos"##"As alteracoes efetuadas na planilha deverão ser aplicadas a todos os periodos ou apenas ao posicionado ?"##"Atencao"
						PcoXlsOpen(,,cObjeto,.T.,.T.)
					Else
						PcoXlsOpen(,,cObjeto,.T.,.F.)
					EndIf	
				Else
					Aviso(STR0316,STR0183,{STR0168},2,STR0184,,"MDIEXCEL")  //'Integracao Excel - Planilha Orçamentária'###"O nome da planilha especificado na formula está invalido ou inexistente. Verifique a formula digitada para este periodo."###"Fechar"###"Formula invalida"
					lContinua := .F.
				EndIf
				If lContinua
					//atualizar as colunas afetadas pela mudanca da planilha
					//array aFormExcel contem as celulas alteradas
					// este array e atualizado ao sincronizar a base AK2 com o Excel
					// funcao PcoExcFin()
					// 1 - Celula
					// 2 - Formula
					// 3 - Inicio do Periodo (data - q gravou em AK2_PERIOD)
					// 4 - Classe 
					// 5 - Valor ja alterado ( q gravou em AK2_VALOR
					
					//carrega as alteracoes
					//o array a aCelAlt tera os seguintes elementos
					//1 - Linha do Acols
					//2 - cabecalho do periodo 
					//3 - classe orcamentaria
					//4 - valor atualizado no excel
					aCelAlt := {}
					For nX := 1 TO Len(aFormExcel)
		                nPosForm := ASCAN(aFormula, {|aVal| Upper(Alltrim(aVal[3])) == Upper(Alltrim(aFormExcel[nX][2]))})
		                If nPosForm > 0
					       aAdd(aCelAlt, {aFormula[nPosForm][1], aFormula[nPosForm][2], aFormExcel[nX][4], aFormExcel[nX][5]})
					    EndIf
					Next
					
					//atualiza a grade (acols)
					For nX := 1 TO Len(aCelAlt)
						nPosHead := aScan(oGD:aHeader,{|x| AllTrim(x[1]) == aCelAlt[nX][2]})
						If nPosHead > 0
							oGd:Acols[aCelAlt[nX][1]][nPosHead] := PcoPlanCel(aCelAlt[nX][4],aCelAlt[nX][3])
						EndIf	
					Next
					
					//atualizar celula atual em edicao
		            If !Empty(cClasse)
						cVlrFinal := PcoPlanCel(nValueExcel,cClasse)
						oGD:aCols[nLinAt][oGD:oBrowse:nColPos]	:= cVlrFinal
						oGD:oBrowse:nAt := nLinAt
			
						SetFocus(oGD:oBrowse:hWnd)
						oGD:oBrowse:Refresh()
					EndIf	
		
				EndIf
			EndIf
		EndIf
	
	EndIf
EndIf


Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Form_RetAnt(cFormAnt, lVisual, oGd, nColGd)
Local nLin := oGd:nAt
Local cClasse, nValor := 0
Local nPosClasse

nPosClasse := aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})

If nMvPar != 4 .OR. nPosClasse > 0
	cClasse	:= oGD:aCols[nLin][nPosClasse]
Else
	cClasse  := M->AK2_CLASSE
EndIf
	
If lVisual .Or. Empty(cClasse)
	Return
EndIf   

cFormAnt := Alltrim(cFormAnt)
If !Empty(cFormAnt) .And. !lVisual .And. nColGd > 0
	If PcoTstForm('M->AK2_VALOR := '+cFormAnt)
        If (nPos := aScan(aFormula,{|x| AllTrim(x[2]) == Alltrim(oGD:aHeader[nColGd][1]) .And. ;
        									x[1] == nLin })) > 0
          	aFormula[nPos][3] := cFormAnt
          	oGD:oBrowse:SetFocus()
        EndIf
    EndIf
EndIf    

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function Ret_Formula(oGd, nColGd, nLin)
Local cExpr_Form := ""
Local nPos := 0

DEFAULT nLin := oGd:nAt

If Alltrim(oGD:aHeader[nColGd][2]) != "AK2_VAL"
	MsgStop(STR0317) //"Formula inexistente - Posicione no periodo correspondente."
Else
	If (nPos := aScan(aFormula,{|x| AllTrim(x[2]) == Alltrim(oGD:aHeader[nColGd][1]) .And. ;
										x[1] = nLin }))>0
		cExpr_Form := aFormula[nPos][3]
	EndIf
EndIf   

Return(cExpr_Form)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Ver_CtaSupºAutor  ³Paulo Carnelossi    º Data ³  04/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida Conta digitada para compatiblizar com plano de Ctas º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Ver_CtaSup(cNivel, cContaOrc, cContaSup)
Local cAliasAnt := Alias()
Local aArea := GetArea()
Local aAreaAK5 := AK5->(GetArea())
Local lRet := .F.
Local nNivel
Local bValNivel
Local lTreeConta := .F.

nNivel := Val(cNivel)

If nNivel == 2
	bValNivel := {||Empty(AK5->AK5_COSUP) }
ElseIf nNivel > 2
	bValNivel := {||!Empty(AK5->AK5_COSUP) .And. AK5->AK5_COSUP == cContaSup}
EndIf


//somente valida quando cNivel for maior que o primeiro nivel
//pois o primeiro e a propria cabeca da planilha
//o segundo nivel recebe sempre como conta superior a propria cabeca da pln

If nNivel > 1
	dbSelectArea("AK5")
	dbSetOrder(1)
	If dbSeek(xFilial("AK5")+cContaOrc)
		If Eval(bValNivel)
			lRet := .T.
		Else
			If Aviso(STR0302, STR0318 + STR0614, {STR0304, STR0305} ) == 1  //"Conta Superior Invalida."###"Atencao"###"Exibe Arvore para cadastrar o conjunto de contas ?"##"Sim"##"Nao"
				lTreeConta := .T.
			EndIf
			lRet := .F.
		EndIf
	EndIf
EndIf

If lTreeConta
	If PcoAssistCtaOrc(cContaOrc, .T.)
		Aviso(STR0302, STR0615, {"Ok"})  //"Atencao"###"Conta Orcamentaria incluida na planilha. "##
	EndIf	
EndIf

RestArea(aArea)
RestArea(aAreaAK5)
dbSelectArea(cAliasAnt)

Return lRet	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoX2ConPad ºAutor  ³Paulo Carnelossi   º Data ³ 18/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta Padrao do SX2 - Tabela de Arquivos (dicionario)    º±±
±±º          ³Especifica para utilizacao no PCO                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoX2ConPad(cChaveAnt)
Local cAlias := ALIAS()
Local aArea := GetArea()
Local cChave
Local nOrd := 1, cOrd:="1",lOk := .F.
Local nPosList := 0
Local oListBox, oConf, oCanc, oVisu

Local oDlg
Local oCbx, aOrd := {STR0319} //"Chave"
Local oBigGet, cCampo := Space(Len(SX2->X2_CHAVE))

DEFAULT cChaveAnt := &(ReadVar())

If Empty(aSX2List)
	dbSelectArea("SX2")
	dbSetOrder(1)
	dbGoTop()

	While ! Eof()
		aAdd(aSx2List,{SX2->X2_CHAVE,SX2->(X2NOME())})
		aAdd(aSx2Control, { SX2->(Recno())} ) 
		If !Empty(cChaveAnt) .And. cChaveAnt == SX2->X2_CHAVE
			nPosList := Len(aSX2List)
		EndIf
    	dbSkip()
	End
Else
	nPosList := ASCAN(aSX2List, {|aVal| aVal[1] == Upper(cChaveAnt)})
EndIf	

DEFINE MSDIALOG oDlg FROM 00,00 TO 400,490 PIXEL TITLE OemToAnsi(STR0320) //"Pesquisa"

@05,05 COMBOBOX oCBX VAR cOrd ITEMS aOrd SIZE 206,36 PIXEL OF oDlg FONT oDlg:oFont

@ 22,05 MSGET oBigGet VAR cCampo SIZE 206,10 PIXEL
@ 05,215 	BUTTON oConf Prompt STR0321 		SIZE 30,10   FONT oDlg:oFont ACTION (oListBox:nAT := VerTabSX2(aSX2List, aSX2Control, cCampo, oListBox),; //'Pesquisar'
																													oListBox:bLine:={||{aSX2List[oListBox:nAT][1],aSX2List[oListBox:nAT][2]}},;
																													oConf:SetFocus());
							OF oDlg PIXEL

oCbx:bChange := {|| nOrd := oCbx:nAt}

@ 0,0 BITMAP oBmp RESNAME "PROJETOAP" Of oDlg SIZE 100,300 NOBORDER When .F. PIXEL
oListBox := TWBrowse():New( 40,05,204,140,,{STR0319,STR0322},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  //"Chave"###"Descricao"
oListBox:SetArray(aSX2List)
oListBox:bLine := { ||{aSX2List[oListBox:nAT][1],aSX2List[oListBox:nAT][2]}}
oListBox:bLDblClick := { ||Eval(oConf:bAction), oDlg:End()}
	
@ 185,05 	BUTTON oConf Prompt STR0323 		SIZE 45 ,10   FONT oDlg:oFont ACTION (lOk:=.T.,cChave:=aSX2List[oListBox:nAT][1],oDlg:End())  OF oDlg PIXEL //'Confirma'
@ 185,55 	BUTTON oCanc Prompt STR0324  		SIZE 45 ,10   FONT oDlg:oFont ACTION (lOk:=.F.,oDlg:End())  OF oDlg PIXEL //'Cancela'
@ 185,105 	BUTTON oVisu Prompt STR0325  	SIZE 45 ,10   FONT oDlg:oFont ACTION SX2->(dbGoto(aSX2Control[oListBox:nAT][1]), PcoViewSX2(oListBox)) OF oDlg PIXEL //'Visualiza'

If nPosList > 0
	oListBox:nAT := nPosList	
	oListBox:bLine := { ||{aSX2List[oListBox:nAT][1],aSX2List[oListBox:nAT][2]}}
	oConf:SetFocus()
EndIf

ACTIVATE MSDIALOG oDlg CENTERED

If !lOk
	cChave := cChaveAnt
EndIf

//variavel utilizada no retorno sxb
cRetSx2 := cChave

RestArea(aArea)
dbSelectArea(cAlias)

Return lOk
     
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoSx2ConsºAutor  ³Paulo Carnelossi    º Data ³  18/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorno para consulta padrao especifica (sx2) acima         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoSx2Cons()
//somente para retorno do sxb
Return(cRetSx2)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoXbConPad ºAutor  ³Felipe Cunha   	  º Data ³ 30/06/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consulta Padrao do SXB - Consulta Padrão (dicionario)       º±±
±±º          ³Especifica para utilizacao no PCO                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoXBConPad(cChaveAnt)
Local cAlias := ALIAS()
Local aArea := GetArea()
Local cChave
Local nOrd := 1, cOrd:="1",lOk := .F.
Local nPosList := 0
Local oListBox, oConf, oCanc, oVisu

Local oDlg
Local oCbx, aOrd := {STR0319} //"Chave"
Local oBigGet, cCampo := Space(Len(SXB->XB_ALIAS))
Local nTamSXB := Len(SXB->XB_ALIAS)

DEFAULT cChaveAnt := &(ReadVar())
DEFAULT cSXBAnt := &(ReadVar())

If Empty(aSXBList)
	dbSelectArea("SXB")
	dbSetOrder(1) // XB_ALIAS + XB_TIPO + XB_SEQ + XB_COLUNA
	dbGoTop()
		
	While !Eof()

		If SXB->XB_ALIAS != cSXBAnt
			aAdd(aSxBList,{SXB->XB_ALIAS,SXB->XB_DESCRI})
			aAdd(aSxBControl, { SXB->(Recno())} )
			cSXBAnt := SXB->XB_ALIAS
		EndIf  
		
		If !Empty(cChaveAnt) .And. cChaveAnt == SXB->XB_ALIAS
			nPosList := Len(aSXBList)
		EndIf
    	
    	dbSkip()
	End
	
Else
	nPosList := ASCAN(aSXBList, {|aVal| aVal[1] == Upper(cChaveAnt)})
EndIf	

DEFINE MSDIALOG oDlg FROM 00,00 TO 400,490 PIXEL TITLE OemToAnsi(STR0320) //"Pesquisa"

@05,05 COMBOBOX oCBX VAR cOrd ITEMS aOrd SIZE 206,36 PIXEL OF oDlg FONT oDlg:oFont

@ 22,05 MSGET oBigGet VAR cCampo SIZE 206,10 PIXEL
@ 05,215 	BUTTON oConf Prompt STR0321 		SIZE 30,10   FONT oDlg:oFont ACTION (oListBox:nAT := VerTabSXB(aSXBList, aSXBControl, cCampo, oListBox),; //'Pesquisar'
																													oListBox:bLine:={||{aSXBList[oListBox:nAT][1],aSXBList[oListBox:nAT][2]}},;
																													oConf:SetFocus());
							OF oDlg PIXEL

oCbx:bChange := {|| nOrd := oCbx:nAt}

@ 0,0 BITMAP oBmp RESNAME "PROJETOAP" Of oDlg SIZE 100,300 NOBORDER When .F. PIXEL
oListBox := TWBrowse():New( 40,05,204,140,,{STR0319,STR0322},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  //"Chave"###"Descricao"
oListBox:SetArray(aSXBList)
oListBox:bLine := { ||{aSXBList[oListBox:nAT][1],aSXBList[oListBox:nAT][2]}}
oListBox:bLDblClick := { ||Eval(oConf:bAction), oDlg:End()}
	
@ 185,05 	BUTTON oConf Prompt STR0323 		SIZE 45 ,10   FONT oDlg:oFont ACTION (lOk:=.T.,cChave:=aSXBList[oListBox:nAT][1],oDlg:End())  OF oDlg PIXEL //'Confirma'
@ 185,55 	BUTTON oCanc Prompt STR0324  		SIZE 45 ,10   FONT oDlg:oFont ACTION (lOk:=.F.,oDlg:End())  OF oDlg PIXEL //'Cancela'
//@ 185,105 	BUTTON oVisu Prompt STR0325  	SIZE 45 ,10   FONT oDlg:oFont ACTION SXB->(dbGoto(aSXBControl[oListBox:nAT][1]), PcoViewSX2(oListBox)) OF oDlg PIXEL //'Visualiza'

If nPosList > 0
	oListBox:nAT := nPosList	
	oListBox:bLine := { ||{aSXBList[oListBox:nAT][1],aSXBList[oListBox:nAT][2]}}
	oConf:SetFocus()
EndIf

ACTIVATE MSDIALOG oDlg CENTERED

If !lOk
	cChave := cChaveAnt
EndIf

//variavel utilizada no retorno sxb
cRetSxB := cChave

RestArea(aArea)
dbSelectArea(cAlias)

Return lOk




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoSxbConsºAutor  ³Felipe Cunha       º Data ³  30/06/14    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorno para consulta padrao especifica (sxb) acima         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoSxbCons()
//somente para retorno do sxb
Return(cRetSxb)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerTabSXB ºAutor  ³Felipe Cunha        º Data ³  30/06/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para localizar no array a chave da pesquisa e se nao º±±
±±º          ³encontrar procurar no proprio SXB com softseek  para quando º±±
±±º          ³retornar ao list box posicionar no mais proximo             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PcoXBConPad()                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerTabSXB(aSXBList, aSXBControl, cCampo, oListBox)	
Local nPos
Local aArea := GetArea()
Local cAlias := ALIAS()

nPos := ASCAN(aSXBList, {|aVal| aVal[1] == Upper(cCampo)})

If nPos == 0
	dbSelectArea("SXB")
	dbSetOrder(1)
	dbSeek(Alltrim(upper(cCampo)),.T.)
	
	nPos := ASCAN(aSXBControl, {|aVal| aVal[1] == Recno()})
	
	If nPos == 0
		nPos := oListBox:nAt
	EndIf
EndIf

RestArea(aArea)
dbSelectArea(cAlias)

Return nPos



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerTabSX2 ºAutor  ³Paulo Carnelossi    º Data ³  18/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para localizar no array a chave da pesquisa e se nao º±±
±±º          ³encontrar procurar no proprio SX2 com softseek  para quando º±±
±±º          ³retornar ao list box posicionar no mais proximo             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PcoX2ConPad()                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerTabSX2(aSX2List, aSX2Control, cCampo, oListBox)	
Local nPos
Local aArea := GetArea()
Local cAlias := ALIAS()

nPos := ASCAN(aSX2List, {|aVal| aVal[1] == Upper(cCampo)})

If nPos == 0
	dbSelectArea("SX2")
	dbSetOrder(1)
	dbSeek(Alltrim(upper(cCampo)),.T.)
	
	nPos := ASCAN(aSX2Control, {|aVal| aVal[1] == Recno()})
	
	If nPos == 0
		nPos := oListBox:nAt
	EndIf
EndIf

RestArea(aArea)
dbSelectArea(cAlias)

Return nPos

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoViewSX2ºAutor  ³Paulo Carnelossi    º Data ³  18/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para uso na funcao PcoX2conPad ao acionar o botao de º±±
±±º          ³visualizacao pois nao pode ser utilizado enchoice pois      º±±
±±º          ³tabelas do dicionario nao tem SX3                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PcoX2ConPad()                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoViewSX2(oListBox)
Local aEstrSX2 := {	{STR0319,				{||SX2->X2_CHAVE}, "X2_CHAVE"},; //"Chave"
							{STR0326,					{||SX2->X2_PATH}, "X2_PATH"},; //"Path"
							{STR0327,				{||SX2->X2_ARQUIVO}, "X2_ARQUIVO"},; //"Tabela"
							{STR0328,	{||SX2->X2_NOME}, "X2_NOME"},; //"Descr.Portugues"
							{STR0329,	{||SX2->X2_NOMESPA}, "X2_NOMESPA"},; //"Descr.Espanhol"
							{STR0330,		{||SX2->X2_NOMEENG}, "X2_NOMEENG"}} //"Descr.Ingles"

Local oDlg, oPanel, nX
Local cCampo, cCpo, cBlkSay, oSay, nLargSay, cBlkGet, cBlkVld, cBlkWhen, oGet
Local aObjects := {}
Local aPosObj  := {}
Local aSize    := MsAdvSize(.T.)

DEFINE MSDIALOG oDlg TITLE STR0331 OF oMainWnd PIXEL FROM aSize[7],0 TO aSize[6],aSize[5]  //"Visualização - Tabelas do Sistema"

oPanel := TScrollBox():new(oDlg,20,02, 90,200,.T.,.T.,.T.)
oPanel:Align := CONTROL_ALIGN_ALLCLIENT

For nX := 1 TO Len(aEstrSX2)

	cCampo := aEstrSX2[nX][3]
	cCpo := Eval(aEstrSX2[nX][2])
	_SetOwnerPrvt(cCampo, cCpo)
	
	cBlKSay := "{|| OemToAnsi('"+aEstrSX2[nX][1]+"')}"
	oSay := TSay():New( nX*14, 10, &cBlkSay,oPanel,,, .F., .F., .F., .T.,,,,, .F., .F., .F., .F., .F. )
	nLargSay := GetTextWidth(0,aEstrSX2[nX][1]) / 1.8  // estava 2.2
	
	cBlkGet := "{ | u | If( PCount() == 0, "+cCampo+","+cCampo+":= u ) }"
	cBlKVld := "{|| .F. }"
	cBlKWhen := "{|| .F.}"
	
	oGet := TGet():New( nX*14, 060/*+nLargSay*/,&cBlKGet,oPanel,,,/*cPict*/, &(cBlkVld),,,, .F.,, .T.,, .F., &(cBlkWhen), .F., .F.,, .F., .F. ,/*cF3*/,(cCampo))

Next

ACTIVATE MSDIALOG oDlg On Init EnchoiceBar(oDlg,{|| oDlg:End()},{|| oDlg:End()},,)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoVerBloq³ Autor ³ Paulo Carnelossi      ³ Data ³21/03/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para retorno do saldo do cubo gerencial (bloqueio)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PcoVerBloq                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PcoVerBloq(cConfig,cChave)
Local nMoeda := If(nMoedaCfg==1, AKJ->AKJ_MOEDPR, AKJ->AKJ_MOEDRZ)
Local aRetIni,aRetFim
Local nCrdIni := 0
Local nDebIni := 0
Local nCrdFim := 0
Local nDebFim := 0
Local nSldIni := 0
Local nSldFim := 0

If ! lSldAcum  //se nao for acumulado nao precisa calcular saldo inicial
	aRetIni := PcoRetSld(cConfig,cChave,aDataIniFim[1]-1)
	nCrdIni := aRetIni[1, nMoeda]
	nDebIni := aRetIni[2, nMoeda]
	nSldIni := nCrdIni-nDebIni
EndIf	
                                            	
aRetFim := PcoRetSld(cConfig,cChave,aDataIniFim[2])
nCrdFim := aRetFim[1, nMoeda]
nDebFim := aRetFim[2, nMoeda]

nSldFim := nCrdFim-nDebFim

Return {If(lSldAcum, nSldFim, nSldFim-nSldIni)}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoCfgLanc  ºAutor  ³Edson Maricate    º Data ³  05/06/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Configurador de Lancamento                                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoCfgLanc()

Local aArea			:= GetArea()
Local aAreaAKC		:= AKC->(GetArea())
Local aAreaAKB		:= AKB->(GetArea())
Local aAreaAKD		:= AKD->(GetArea())
Local oDlg
Local oTree
Local oTree2
Local aHeadAKC		:= {}
Local aColsAKC		:= {}
Local aRecAKC		:= {}
Local nLenAKC 		:= 0
Local nLinAKC 		:= 0
Local aHeadAKD		:= {}
Local aColsAKD		:= {}
Local aCposEnch	:= {"AKD_LOTE","AKD_STATUS"}
Local nLenAKD 		:= 0
Local nLinAKD		:= 0  
Local lOk			:= .F.
Local nPosAtivo
Local cX			:= "" 
Local cVar		:= SPACE(100)
Local oBold
Local oPanel, oFolder, oPanel3, oPanel4, oPanel5, oPanel6, oPanel21, oPanel22
		
PRIVATE cTable		:= AKB->AKB_ENTIDA
Private oGdAKD
Private oGdAKC

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader do AKC                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeadAKC := GetaHeader("AKC")
nLenAKC  := Len(aHeadAKC) + 1
nPosAtivo:= AScan(aHeadAKC,{|x| Upper(AllTrim(x[2])) == "AKC_ATIVO" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aCols do AKC                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsAKC := {}
DbSelectArea("AKC")
DbSetOrder(1)
DbSeek(xFilial()+AKB->AKB_PROCES+AKB->AKB_ITEM)

While  !Eof() .And. AKC->AKC_FILIAL + AKC->AKC_PROCES + AKC->AKC_ITEM == xFilial() + AKB->AKB_PROCES + AKB->AKB_ITEM
	AAdd(aColsAKC,Array( nLenAKC ))
	nLinAKC++
	// Varre o aHeader para preencher o acols
	AEval(aHeadAKC, {|x,y| aColsAKC[nLinAKC][y] := IIf(x[10] == "V", CriaVar(AllTrim(x[2])), FieldGet(FieldPos(x[2])) ) })

	// Deleted
	aColsAKC[nLinAKC][nLenAKC] := .F.
	
	// Adiciona o Recno no aRec
	AAdd( aRecAKC, AKC->( Recno() ) )
	
	AKC->(DbSkip())
EndDo

// Verifica se não foi criada nenhuma linha para o aCols
If Len(aColsAKC) = 0
	AAdd(aColsAKC,Array( nLenAKC ))
	nLinAKC++

	// Varre o aHeader para preencher o acols
	AEval(aHeadAKC, {|x,y| aColsAKC[nLinAKC][y] := IIf(Upper(AllTrim(x[2])) == "AKC_SEQ", StrZero(1,Len(AKC->AKC_SEQ)),CriaVar(AllTrim(x[2])) ) })
	
	// Deleted
	aColsAKC[nLinAKC][nLenAKC] := .F.
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader do AKD                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AKD")

aHeadAKD := GetaHeader("AKD",,aCposEnch,{})
nLenAKD  := Len(aHeadAKD) + 1


nPosVal   := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL1"})
nPosVal2  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL2"})
nPosVal3  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL3"})
nPosVal4  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL4"})
nPosVal5  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL5"})
nPosIDRef := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_IDREF"})
nPosIdent := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_IDENT"})
nPosUMed  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_UM"})
If nPosIDRef > 0
//	aHeadAKD[nPosIDRef][1] := ""
	aHeadAKD[nPosIDRef][4] := 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aCols do AKD                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aColsAKD := {}
AAdd(aColsAKD,Array( nLenAKD ))
nLinAKD++
// Varre o aHeader para preencher o acols
AEval(aHeadAKD, {|x,y| aColsAKD[nLinAKD][y] := IIf(x[10] == "V", CriaVar(AllTrim(x[2])), FieldGet(FieldPos(x[2])) ) })

If nPosVal > 0
	aColsAKD[nLinAKD][nPosVal] := PCOPlanCel(AKD->AKD_VALOR1,AKD->AKD_CLASSE)
EndIf

If nPosVal2 > 0
	aColsAKD[nLinAKD][nPosVal2] := PCOPlanCel(AKD->AKD_VALOR2,AKD->AKD_CLASSE)
EndIf

If nPosVal3 > 0
	aColsAKD[nLinAKD][nPosVal3] := PCOPlanCel(AKD->AKD_VALOR3,AKD->AKD_CLASSE)
EndIf

If nPosVal4 > 0
	aColsAKD[nLinAKD][nPosVal4] := PCOPlanCel(AKD->AKD_VALOR4,AKD->AKD_CLASSE)
EndIf

If nPosVal5 > 0
	aColsAKD[nLinAKD][nPosVal5] := PCOPlanCel(AKD->AKD_VALOR5,AKD->AKD_CLASSE)
EndIf

If nPosIdent > 0 .And. !Empty(AKD->AKD_IDREF)
	aAuxArea := GetArea()
	AK6->(dbSetOrder(1))
	AK6->(dbSeek(xFilial()+AKD->AKD_CLASSE))
	If !Empty(AK6->AK6_VISUAL)
		dbSelectArea(Substr(AKD->AKD_IDREF,1,3))
		dbSetOrder(Val(Substr(AKD->AKD_IDREF,4,2)))
		dbSeek(Substr(AKD->AKD_IDREF,6,Len(AKD->AKD_IDREF)))
		aColsAKD[nLinAKD][nPosIdent] := &(AK6->AK6_VISUAL)
	EndIf
	If nPosUMed > 0
		AK6->(dbSetOrder(1))
		AK6->(dbSeek(xFilial()+AKD->AKD_CLASSE))
		aAuxArea := GetArea()
		If !Empty(AK6->AK6_UM)
			If !Empty(AKD->AKD_IDREF)
				dbSelectArea(Substr(AKD->AKD_IDREF,1,3))
				dbSetOrder(Val(Substr(AKD->AKD_IDREF,4,2)))
				dbSeek(Substr(AKD->AKD_IDREF,6,Len(AKD->AKD_IDREF)))
			EndIf
			aColsAKD[nLinAKD][nPosUMed] := &(AK6->AK6_UM)
		EndIf
	EndIf
	RestArea(aAuxArea)
EndIf

// Deleted
aColsAKD[nLinAKD][nLenAKD] := .F.

// Verifica se não foi criada nenhuma linha para o aCols
If Len(aColsAKD) = 0
	AAdd(aColsAKD,Array( nLenAKD ))
	nLinAKD++
	// Varre o aHeader para preencher o acols
	AEval(aHeadAKD, {|x,y| aColsAKD[nLinAKD][y] := IIf(Upper(AllTrim(x[2])) == "AKD_ID", StrZero(1,Len(AKD->AKD_ID)),CriaVar(AllTrim(x[2])) ) })
	
	// Deleted
	aColsAKD[nLinAKD][nLenAKD] := .F.
EndIf

DbSelectArea("AKC")

DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD
DEFINE MSDIALOG oDlg TITLE STR0332+AllTrim(AKB->AKB_DESCRI) FROM 0,0 TO 480,850 PIXEL  //"Configuração On-Line de Lancamentos - "

	oPanel := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,110,110,.T.,.T. )
	oPanel:Align := CONTROL_ALIGN_LEFT

	oFolder := TFolder():New(121,2,{STR0333,STR0334},{},oPanel,,,, .T., .T.,390,110) //"Campos"###"Variaveis"
	oFolder:Align := CONTROL_ALIGN_ALLCLIENT

	oPanel3 := TPanel():New(0,0,'',oFolder:aDialogs[1], , .T., .T.,, ,30,30,.T.,.T. )
	oPanel3:Align := CONTROL_ALIGN_TOP

	oPanel4 := TPanel():New(0,0,'',oFolder:aDialogs[1], , .T., .T.,, ,30,30,.T.,.T. )
	oPanel4:Align := CONTROL_ALIGN_ALLCLIENT

	@ 1110,1110 MSGET oX VAR cX SIZE 1,1 


	TSay():New( 3, 3, MontaBlock("{|| '"+STR0335+"' }"), oPanel3 , ,oBold,,,,.T.)//"Tabela"

	@ 10,3 MSGET oTable VAR cTable SIZE 30,10 PIXEL Of oPanel3 F3 "SX21" PICTURE '@!' VALID ExistCpo("SX2") .And. Processa({|| CfgLoadTree(cTable,oTree,.T.)},STR0407,STR0417) HASBUTTON	// Aguarde...  ### Carregando dados.

	@ 10,40 BUTTON oIns Prompt ">>" SIZE 10 ,7  FONT oDlg:oFont ACTION {|| PCOCliqLan(1,oTree,aHeadAKC)} OF oPanel3 PIXEL When Substr(oTree:GetCargo(),1,3)=="FLD"
	TSay():New( 10, 52, MontaBlock("{|| '"+STR0336+"' }"), oPanel3 , ,oBold,,,,.T.,,,50,20) //"Clique aqui para inserir o campo"

	oTree := DbTree():New(1,1,10,10, oPanel4,,,.T.)
	oTree:Align := CONTROL_ALIGN_ALLCLIENT	
	
	CfgLoadTree(cTable,oTree)
	
	oPanel5 := TPanel():New(0,0,'',oFolder:aDialogs[2], , .T., .T.,, ,30,30,.T.,.T. )
	oPanel5:Align := CONTROL_ALIGN_TOP

	oPanel6 := TPanel():New(0,0,'',oFolder:aDialogs[2], , .T., .T.,, ,30,30,.T.,.T. )
	oPanel6:Align := CONTROL_ALIGN_ALLCLIENT


	TSay():New( 3, 3, MontaBlock("{|| '"+STR0178+"' }"), oPanel5 , ,oBold,,,,.T.) //Variavel
	@ 10,3 MSGET oVar VAR cVar SIZE 60,10 PIXEL Of oPanel5 VALID CfgLoadVar(cVar,oTree2) 

	oTree2 := DbTree():New(1,1,10,10, oPanel6,,,.T.)
	oTree2:Align := CONTROL_ALIGN_ALLCLIENT	

	oTree2:AddItem( Padr(STR0334,100),Padr("0",80),,,,,0)	 //"Variaveis"


	oPanel2 := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,90,90,.T.,.T. )
	oPanel2:Align := CONTROL_ALIGN_ALLCLIENT

	oPanel21 := TPanel():New(0,0,'',oPanel2, oDlg:oFont, .T., .T.,, ,15,15,.T.,.T. )
	oPanel21:Align := CONTROL_ALIGN_TOP

	TSay():New( 3, 4, MontaBlock("{|| '"+STR0398+"' }"), oPanel21 , ,oBold,,,,.T.) // "Configuração dos Lancamentos"

	oGdAKC:= MsNewGetDados():New(0,0,70,70,GD_INSERT+GD_UPDATE+GD_DELETE,,,"+AKC_SEQ",,,9999,,,,oPanel2,aHeadAKC,aColsAKC)
	oGdAKC:oBrowse:Align := CONTROL_ALIGN_TOP
	oGdAKC:CARGO := AClone(aRecAKC)
	oGdAKC:oBrowse:blDblClick:={|| If(  oGdAKC:oBrowse:nColPos == nPosAtivo , A040BMP(@oGdAKC,nPosAtivo), oGdAKC:EditCell() ) }

	oPanel22 := TPanel():New(0,0,'',oPanel2, oDlg:oFont, .T., .T.,, ,15,15,.T.,.T. )
	oPanel22:Align := CONTROL_ALIGN_TOP

	TSay():New( 3, 4, MontaBlock("{|| '"+STR0399+"' }"), oPanel22 , ,oBold,,,,.T.) // "Visualização dos Lancamentos"
	@1,180 BTNBMP oBmp1 RESOURCE "RELOAD"   SIZE 25,25 ACTION PcoAtuLancto(@oGDAKC,@oGdAKD, 1) Of oPanel22

	oGdAKD:= MsNewGetDados():New(0,0,100,100,0,"AKDLinOK",,"+AKD_ID",,,9999,,,,oPanel2,aHeadAKD,aColsAKD)
	oGdAKD:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	PcoAtuLancto(oGDAKC,oGDAKD, 1)

If SetMDIChild()
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(PcoAtuLancto(oGDAKC,oGdAKD, 1).And.Aviso(STR0306,STR0337,{STR0304,STR0305},2)==1.And.PcoLanctoOk(oGdAKC,AKB->AKB_PROCES,AKB->AKB_ITEM),oDlg:End(),Nil) },{|| oDlg:End() }) //"Atenção!"###"Confirma gravaçao da configuração do ponto de lançamento de acordo com as modificações efetuadas ?"###"Sim"###"Nao"
Else
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| If(PcoAtuLancto(oGDAKC,oGdAKD, 1).And.Aviso(STR0306,STR0337,{STR0304,STR0305},2)==1.And.PcoLanctoOk(oGdAKC,AKB->AKB_PROCES,AKB->AKB_ITEM),oDlg:End(),Nil) },{|| oDlg:End() }) //"Atenção!"###"Confirma gravaçao da configuração do ponto de lançamento de acordo com as modificações efetuadas ?"###"Sim"###"Nao"
EndIf

RestArea(aAreaAKC)
RestArea(aAreaAKB)
RestArea(aAreaAKD)
RestArea(aArea)      

Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CfgLoadTree(cTable,oTree,lProc)
Local nx		:= 0
Local nItens	:= If(!Empty(cTable),(cTable)->(FCount()),0)
Local cCampo    := ""
Local aAreaSX3  := SX3->( GetArea() )

Default lProc	:=	.F.

If !Empty(cTable)
	oTree:Reset()
	oTree:AddItem( Padr(cTable,100),Padr("TAB"+cTable,80),,,,,0)
	oTree:Hide()
	
	If lProc
		Procregua( nItens )
	Endif
	
	SX3->( dbSetOrder( 2 ) )
	
	dbSelectArea(cTable)
	
	For nx := 1 to nItens
		If lProc
			IncProc()
		Endif
		cCampo := FieldName(nx)
		SX3->(dbSeek((cTable)->(Alltrim(cCampo))))
		oTree:TreeSeek( Padr("TAB"+cTable,80) )
		oTree:AddItem( Padr(cCampo,100),Padr("FLD"+cCampo,80),,,,,)
		oTree:TreeSeek( Padr("FLD"+cCampo,80) )
		oTree:AddItem( Padr(STR0338+AllTrim(X3DESCRIC()),100),Padr("DESCR"+cCampo,80),,,,,) //"Descrição : "
		oTree:AddItem( Padr(STR0339+AllTrim(SX3->X3_TIPO),100),Padr("TIP"+cCampo,80),,,,,) //"Tipo : "
		oTree:AddItem( Padr(STR0340+AllTrim(Str(SX3->X3_TAMANHO,3)),100),Padr("TAM"+cCampo,80),,,,,) //"Tamanho : "
		oTree:AddItem( Padr(STR0341+AllTrim(Str(SX3->X3_DECIMAL,3)),100),Padr("DECI"+cCampo,80),,,,,) //"Decimal : "
		If SX3->X3_TIPO == "C"
			oTree:AddItem( Padr(STR0342+AllTrim(FieldGet(nx)),100),Padr("CONT"+cCampo,80),,,,,) //"Conteudo : "
		ElseIf SX3->X3_TIPO == "D"
			oTree:AddItem( Padr(STR0342+AllTrim(DTOC(FieldGet(nx))),100),Padr("CONT"+cCampo,80),,,,,)	 //"Conteudo : "
		ElseIf SX3->X3_TIPO == "N"
			oTree:AddItem( Padr(STR0342+AllTrim(TransForm(FieldGet(nx),SX3->X3_PICTURE)),100),Padr("CONT"+cCampo,80),,,,,)	 //"Conteudo : "
		EndIf
	Next
	
	oTree:Show()
	oTree:Refresh()
Endif
RestArea( aAreaSX3 )

Return   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function CfgLoadVar(cVar,oTree)
Local nx

oTree:TreeSeek( Padr("0",80) )	
If Type(cVar) <> "U"
	If ValType(&cVar)=="C"
		oTree:AddItem( Padr(cVar,100),Padr("VAR"+cVar,80),,,,,0)	
		oTree:TreeSeek( Padr("VAR"+cVar,80) )	
		oTree:AddItem( Padr(STR0343,100),Padr("TIP"+cVar,80),,,,,) //"Tipo : Caracter"
		oTree:AddItem( Padr(STR0342+AllTrim(&cVar),100),Padr("CONT"+cVar,80),,,,,)		 //"Conteudo : "
	ElseIf ValType(&cVar)=="N"
		oTree:AddItem( Padr(cVar,100),Padr("VAR"+cVar,80),,,,,0)	
		oTree:TreeSeek( Padr("VAR"+cVar,80) )	
		oTree:AddItem( Padr(STR0344,100),Padr("TIP"+cVar,80),,,,,) //"Tipo : Numerica"
		oTree:AddItem( Padr(STR0342+AllTrim(Str(&cVar)),100),Padr("CONT"+cVar,80),,,,,)		 //"Conteudo : "
	ElseIf ValType(&cVar)=="L"
		oTree:AddItem( Padr(cVar,100),Padr("VAR"+cVar,80),,,,,0)	
		oTree:TreeSeek( Padr("VAR"+cVar,80) )	
		oTree:AddItem( Padr(STR0345,100),Padr("TIP"+cVar,80),,,,,) //"Tipo : Logica"
		oTree:AddItem( Padr(STR0342+If(&cVar,STR0346,STR0347),100),Padr("CONT"+cVar,80),,,,,)		 //"Conteudo : "###"Verdadeiro"###"Falso"
	ElseIf ValType(&cVar)=="A"
		oTree:AddItem( Padr(cVar,100),Padr("VAR"+cVar,80),,,,,0)	
		oTree:TreeSeek( Padr("VAR"+cVar,80) )	
		oTree:AddItem( Padr(STR0348,100),Padr("TIP"+cVar,80),,,,,) //"Tipo : Array"
		oTree:AddItem( Padr(STR0349,100),Padr("CX"+cVar,80),,,,,) //"Conteudo"
		oTree:TreeSeek( Padr("CX"+cVar,80) )	
		aArray := aClone(&cVar)
		LoadArray(cVar,aArray,oTree,1)
	EndIf
Else
	Aviso(STR0350,STR0351,{STR0168},2) //"Variavel indefinida."###"Variavel indefinida no momento. Verifique a variavel informada."###"Fechar"
EndIf

oTree:Refresh()
Return   


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function LoadArray(cVar,aArray,oTree,nNivel)
Local nx
Local cSavCargo	:= oTree:GetCargo()

For nx := 1 to Len(aArray)
	oTree:TreeSeek( PadR(cSavCargo,80) )
	If ValType(aArray[nx])=="C"
		oTree:AddItem( Padr("["+AllTrim(Str(nNivel,3,0))+"]["+AllTrim(Str(nx,3,0))+STR0352+aArray[nx],100),Padr("CONT"+cVar+"["+Str(nNivel,3,0)+"]["+Str(nx)+"]",80),,,,,) //"] - Caracter : "
	ElseIf ValType(aArray[nx])=="N"
		oTree:AddItem( Padr("["+AllTrim(Str(nNivel,3,0))+"]["+AllTrim(Str(nx,3,0))+STR0353+Str(aArray[nx]),100),Padr("CONT"+cVar+"["+Str(nNivel,3,0)+"]["+Str(nx)+"]",80),,,,,)	 //"] - Numerico : "
	ElseIf ValType(aArray[nx])=="L"
		oTree:AddItem( Padr("["+AllTrim(Str(nNivel,3,0))+"]["+AllTrim(Str(nx,3,0))+STR0354+If(aArray[nx],STR0346,STR0347),100),Padr("CONT"+cVar+"["+Str(nNivel,3,0)+"]["+Str(nx)+"]",80),,,,,)		 //"] - Logico : "###"Verdadeiro"###"Falso"
	ElseIf ValType(aArray[nx])=="A"
		LoadArray(cVar,aArray[nNivel],oTree,nNivel++)
	EndIf
Next

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoAtuLancto(oGDAKC,oGDAKD, nOpcCfg)
Return(PcoAtuGrid(oGDAKC,oGDAKD, nOpcCfg))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoAtuGrid(oGDCfg,oGDAKD, nOpcCfg)
Local uValor
Local cIDLan		:= StrZero(1,Len(AKD->AKD_ID))
Local nx, nTam		:= 0
Local nLinAKD		:= 0
Local nY, nZ, cNomCpo 	:= "", aCposNew := {}
Local bBlock		:= ErrorBlock()
Local lFormOk		:= .T.
Local aColsOri 		:= aClone(oGDAKD:aCols)
Local aCposErro 	:= {}

/*
Descricao do vetor aCposForm:

aCposForm[1] : Nome do campo na tabela de configuracao de lancamentos (AKC)
aCposForm[2] : Nome do campo na tabela de lancamentos (AKD)
aCposForm[3] : .T. - Utiliza funcao PcoPlancel()
			   .F. - Formula em expressao ADVPL        
aCposForm[4] : Nome do campo na grade de configuracao de lancamentos (AKC)p/ tratar erro
aCposForm[5] : Resultado apos macro execucao
*/
Local aCposForm
Local aCpos_Form := {}
Local aCposArray := {}
Local aCposForm2 := {}
Local aBkpError  := {}
Local cTypeCpo, nLinhas, nElemChk
Local cExePre	:=	''
Local cSeq		:=	''
Local cNomeVal	:= ""
Local uValorLc	:= 0
Local lValorLc	:= .F.

aCposForm := PcoCposForm(nOpcCfg)

//carrega array aCposForm2 para tratamento de erro na digitacao
For nZ := 1 TO Len(aCposForm)
	aAdd(aCposForm2, aCposForm[nZ, 4])
Next	

aCposNew := PcoCposNew(nOpcCfg)

ErrorBlock( {|e| PCOFormErro(e,,,STR0415 + AllTrim(oGDCfg:aHeader[aScan(oGDCfg:aHeader,{|x| AllTrim(x[2])==Alltrim(aCposErro[nZ])}),1]),.F.)})	// Existe um erro na expressao digitada:


Begin Sequence

oGDAKD:aCols := {}

For nx := 1 to Len(oGDCfg:aCols)
	aCposErro 	:= aCposForm2
	aCposArray	:= {}

	If  !oGDCfg:aCols[nx][Len(oGDCfg:aCols[nx])].And.;
		GdFieldGet(If(nOpcCfg==1,"AKC_", "AKI_")+"ATIVO",nx,,oGDCfg:aHeader,oGDCfg:aCols) == BMP_ON

		//Verifica se existe uma funcao de usuario para ser executada antes 
		//de comecar o lancamento                                     
		cExePRE	:=	GdFieldGet(If(nOpcCfg==1,"AKC_", "AKI_")+'EXEPRE'	,nx,,oGDCfg:aHeader,oGDCfg:aCols)
		If GdFieldPos(If(nOpcCfg==1,"AKC_", "AKI_")+'EXEPRE',oGDCfg:aHeader) > 0 .And. !Empty(cEXEPRE)
			AAdd(aCposErro,If(nOpcCfg==1,"AKC_", "AKI_")+'EXEPRE')
			&(Alltrim(cExePRE)+IIf("("$Alltrim(cExePRE),"",IIf(nOpcCfg<>1,"(.F.)","(.T.)")))				      
	    Endif
		nTam := Len(aCposForm)
	
		For nZ := 1 to nTam
		
			If !Empty( GdFieldGet(aCposForm[nZ,1],nx,,oGDCfg:aHeader,oGDCfg:aCols ) )
				uValor := Eval( &( "{|| " + GdFieldGet(aCposForm[nZ,1],nx,,oGDCfg:aHeader,oGDCfg:aCols)+" }"))
		        aCposForm[nZ, 5] := uValor
	        EndIf
	        
		Next nZ
		aBkpError := AClone(aCposErro)
	
		/*
		Descricao do vetor aCpos_Form:    - sera utilizado para gravar resultado 
	                                      - aCposNew  - identico ao array aCposForm
		aCpos_Form[1] : Nome do campo na tabela de configuracao de lancamentos (AKC)
		aCpos_Form[2] : Nome do campo na tabela de lancamentos (AKD)
		aCpos_Form[3] : .T. - Utiliza funcao PcoPlancel()
				   .F. - Formula em expressao ADVPL        
		aCpos_Form[4] : Nome do campo na grade de configuracao de lancamentos (AKC)p/ tratar erro
		aCpos_Form[5] : Resultado apos macro execucao
		*/
	
		nTam := Len(aCposNew)  
		//Para ser utilizado no bloco de erro
		aCposErro 	:= aCposNew
	
		For nZ := 1 TO nTam
				
			cNomCpo := aCposNew[nZ]
				
			If If(nOpcCfg==1, AKC->(FieldPos(cNomCpo)), AKI->(FieldPos(cNomCpo))) > 0 .And. !Empty(GdFieldGet(cNomCpo,nx,,oGDCfg:aHeader,oGDCfg:aCols))
				aAdd(aCpos_Form, { cNomCpo, ;
									StrTran(cNomCpo,If(nOpcCfg==1,"AKC_","AKI_"),"AKD_"), ;
									.F., ;
									cNomCpo, ;
									NIL })
				uValor := Eval( &( "{|| " +GdFieldGet(cNomCpo,nx,,oGDCfg:aHeader,oGDCfg:aCols)+" }"))
		      	aCpos_Form[Len(aCpos_Form), 5] := uValor
			EndIf
				
		Next  //nZ
		
		/*guarda no aCposArray todos os resultados Tipo = Array
		  e para outros tipos valida tipo do campo
		Estrutura do Array aCposArray
			aCposArray[nL,1] : Nome do campo na tabela de lancamentos (AKD)
			aCposArray[nL,2] : Tamanho do Array de resultado da macro execucao
			aCposArray[nL,3] : 1=aCposForm - 2=aCpos_Form (em q array vai buscar resultado)
			aCposArray[nL,4] : Elemento do Array para busca do resultado da macro execucao
		*/
		aCposErro	:=	{}
		AEval(aCposForm,{|x| aAdd(aCposErro, x[1]) })
		For nZ := 1 TO Len(aCposForm)
			If ValType(aCposForm[nZ, 5])=="A"  //Array
				aAdd(aCposArray, {aCposForm[nZ, 2], Len(aCposForm[nZ, 5]), 1, nZ } )
			Else
				//para outros ---> valida tipo do campo 
				If aCposForm[nZ, 5] != NIL .And. ValType(aCposForm[nZ, 5]) # TamSX3(aCposForm[nZ,2])[3]
					Alert( STR0416 + AllTrim(oGDCfg:aHeader[aScan(oGDCfg:aHeader,{|x| AllTrim(x[2])==aCposForm[nZ,1]})][1])) // Tipo de dado inválido informado na coluna: 
					Break
				EndIf
			EndIf	
		Next //nZ
		aCposErro	:=	{}		
		AEval(aCpos_Form,{|x| aAdd(aCposErro, x[1]) })
		For nZ := 1 TO Len(aCpos_Form)
			If ValType(aCpos_Form[nZ, 5])=="A"  //Array
				aAdd(aCposArray, {aCpos_Form[nZ, 2], Len(aCpos_Form[nZ, 5]), 2, nZ } )
			Else
				//para outros ---> valida tipo do campo 
				If aCpos_Form[nZ, 5] != NIL .And. ValType(aCpos_Form[nZ, 5]) # TamSX3(aCpos_Form[nZ,2])[3]
					Alert( STR0416 + AllTrim(oGDCfg:aHeader[aScan(oGDCfg:aHeader,{|x| AllTrim(x[2])==aCpos_Form[nZ,1]})][1])) // Tipo de dado inválido informado na coluna: 
					Break
				EndIf
			EndIf	
		Next //nZ
		
		//testa se todos estao do mesmo tamanho e do mesmo tipo 
		//for comeca do segundo elemento -- Retornos tipo Array
		For nZ := 2 TO Len(aCposArray)
			//verifica elemento anterior com atual
			If aCposArray[nZ-1, 2] != aCposArray[nZ, 2]
				Alert( STR0449+;  //"Os vetores com resultados estao com tamanho diferente."
						STR0450+ aCposArray[nZ-1, 1] + "/" +;  //"Verifique a expressao dos campos " 
						aCposArray[nZ, 1])
				Break
			EndIf
		Next //nZ
		
		//verifica se tipo esta de acordo com dicionario
		//para os campos que retornaram array
		For nZ := 1 TO Len(aCposArray)
			cTypeCpo := TamSX3(aCposArray[nZ,1])[3]
			
			//verifica se tipo esta de acordo com dicionario
			nElemChk := aCposArray[nZ,4]
			If aCposArray[nZ,3] == 1
				For nY := 1 TO Len(aCposForm[nElemChk, 5])
					If ValType(aCposForm[nElemChk, 5, nY]) # cTypeCpo
						Alert( STR0416 + AllTrim(oGDCfg:aHeader[aScan(oGDCfg:aHeader,{|x| AllTrim(x[2])==aCposForm[nElemChk,1]})][1])) // Tipo de dado inválido informado na coluna: 
						Break
					EndIf
				Next //nY
			Else
				For nY := 1 TO Len(aCpos_Form[nElemChk, 5])
					If ValType(aCpos_Form[nElemChk, 5, nY]) # cTypeCpo
						Alert( STR0416 + AllTrim(oGDCfg:aHeader[aScan(oGDCfg:aHeader,{|x| AllTrim(x[2])==aCpos_Form[nElemChk,1]})][1])) // Tipo de dado inválido informado na coluna: 
						Break
					EndIf
				Next //nY
			EndIf	
			
		Next //nZ
		
		aCposErro := AClone(aBkpError)
		//se nao falhou nenhuma validacao acrescenta linhas no acols
		If Len(aCposArray) > 0    //varias linhas
		
			nLinhas := aCposArray[1, 2]  // numero de linhas a adicionar no acols
			
			For nY := 1 TO nLinhas
			
				If PcoAcumValue(If(nOpcCfg==1,"AKC", "AKI"), aCposForm, aCpos_Form) > 0
			
					AAdd(oGDAKD:aCols,Array( Len(oGDAKD:aHeader)+1 ))
					nLinAKD++
					// Varre o aHeader para preencher o acols
					AEval(oGDAKD:aHeader, {|x,y| oGDAKD:aCols[nLinAKD][y] := IIf(Upper(AllTrim(x[2])) == "AKD_ID", StrZero(1,Len(AKD->AKD_ID)),CriaVar(AllTrim(x[2])) ) })
		
					// Deleted
					oGDAKD:aCols[nLinAKD][Len(oGDAKD:aHeader)+1 ] := .F.
				
					nTam := Len(aCposForm)

					For nZ := 1 to nTam
				
						If aCposForm[nZ,5] != NIL .And. !Empty(aCposForm[nZ,5])
						    If ValType(aCposForm[nZ,5]) == "A"
								uValor := aCposForm[nZ,5,nY]
						    Else
								uValor := aCposForm[nZ,5]
							EndIf	
							If aCposForm[nZ,3]
								oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])==aCposForm[nZ,2]}) ] := PCOPlanCel(uValor,oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])=="AKD_CLASSE"})])
							Else
								oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])==aCposForm[nZ,2]}) ] := uValor
							EndIf	
						EndIf
			                
					Next nZ
			
					nTam := Len(aCpos_Form)//Len(aCposNew)  
					//Para ser utilizado no bloco de erro
					aCposErro 	:= {}
					AEval(aCpos_Form,{|x| aAdd(aCposErro, x[1]) })
			
					For nZ := 1 TO nTam
						
						cNomCpo := aCpos_Form[nZ,1]//aCposNew[nZ]
						
						If If(nOpcCfg==1, AKC->(FieldPos(cNomCpo)), AKI->(FieldPos(cNomCpo)) ) > 0 .And. ;
							aCpos_Form[nZ,5] != NIL .And. !Empty(aCpos_Form[nZ,5])
							If ValType(aCpos_Form[nZ,5]) == "A"
								uValor := aCpos_Form[nZ,5,nY]
							Else
								uValor := aCpos_Form[nZ,5]
							EndIf	
							oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])==StrTran(cNomCpo,If(nOpcCfg==1, "AKC_", "AKI_" ),"AKD_")}) ]	:= uValor
						EndIf
						
					Next  //nZ	
			
					oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])=="AKD_ID"}) ]	:= cIDLan
					cIDLan	:= SomaIt(cIDLan)		
			    EndIf
			    
			Next //nY
		
		Else  //uma unica linha
		            
			// Percorre os cinco campos de valor da configuracao checando se estao preenchidos
			nY		 := 1
			lValorLc := .F.
			cTabCfg	 := If( nOpcCfg==1, "AKC_", "AKI_" )
		         
			Do While !lValorLc .And. nY <= 5
				// Atualiza nZ que eh utilizada para identificar o campo no tratamento de erro (ErrorBlock)
				// Executa expressao do campo e verifica se estah preenchido
				cNomeVal := cTabCfg + "VALOR" + AllTrim( Str(nY) )
				nZ		 := AScan( aCposErro, cNomeVal )
				uValorLc := GdFieldGet( cNomeVal, nX,, oGDCfg:aHeader, oGDCfg:aCols )
				lValorLc := ( Eval( &( "{|| " + IIf( !Empty( uValorLc ), uValorLc, "0") + " }" ) ) > 0 )
				nY ++
			EndDo

			// Soh continua se existir algum campo de valor preenchido
			If	lValorLc
					
				AAdd(oGDAKD:aCols,Array( Len(oGDAKD:aHeader)+1 ))
				nLinAKD++
				// Varre o aHeader para preencher o acols
				AEval(oGDAKD:aHeader, {|x,y| oGDAKD:aCols[nLinAKD][y] := IIf(Upper(AllTrim(x[2])) == "AKD_ID", StrZero(1,Len(AKD->AKD_ID)),CriaVar(AllTrim(x[2])) ) })
		
				// Deleted
				oGDAKD:aCols[nLinAKD][Len(oGDAKD:aHeader)+1 ] := .F.

				nTam := Len(aCposForm)

				For nZ := 1 to nTam
			
					If aCposForm[nZ,5] != NIL .And. !Empty(aCposForm[nZ,5])
						uValor := aCposForm[nZ,5]
						If aCposForm[nZ,3]
							oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])==aCposForm[nZ,2]}) ] := PCOPlanCel(uValor,oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])=="AKD_CLASSE"})])
						Else
							oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])==aCposForm[nZ,2]}) ] := uValor
						EndIf	
					EndIf
		                
				Next nZ
		
				nTam := Len(aCpos_Form)//Len(aCposNew)  
				//Para ser utilizado no bloco de erro
				aCposErro 	:= {}
				AEval(aCpos_Form,{|x| aAdd(aCposErro, x[1]) })
		
				For nZ := 1 TO nTam
					
					cNomCpo := aCpos_Form[nZ, 1]
					
					If If(nOpcCfg==1,AKC->(FieldPos(cNomCpo)), AKI->(FieldPos(cNomCpo))) > 0 .And. ;
						aCpos_Form[nZ,5] != NIL .And. !Empty(aCpos_Form[nZ,5])
						uValor := aCpos_Form[nZ,5]
						oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])==StrTran(cNomCpo,If(nOpcCfg==1,"AKC_", "AKI_"),"AKD_")}) ]	:= uValor
					EndIf
					
				Next	
		
				oGDAKD:aCols[nLinAKD][aScan(oGdAKD:aHeader,{|x| Alltrim(x[2])=="AKD_ID"}) ]	:= cIDLan
				cIDLan	:= SomaIt(cIDLan)		
					
			EndIf		
		EndIf

	    //zerar posicao 5 (conteudo da macro execucacao)dos arrays aCposForm, aCpos_Form
		AEval(aCposForm,{|x| x[5] := NIL })
		AEval(aCpos_Form,{|x| x[5] := NIL })
	    
	EndIf

Next // nX


oGDAKD:oBrowse:Refresh()

ErrorBlock(bBlock)

Recover
                 
lFormOk := .F.                  
oGDAKD:aCols :=	aClone(aColsOri)
oGDAKD:oBrowse:Refresh()

ErrorBlock(bBlock)

End Sequence

Return lFormOk 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoCposForm(nOpcCfg)
Local aCposForm := {}    

Local nQtd

/*
Descricao do vetor aCposForm:

aCposForm[1] : Nome do campo na tabela de configuracao de lancamentos (AKC)
aCposForm[2] : Nome do campo na tabela de lancamentos (AKD)
aCposForm[3] : .T. - Utiliza funcao PcoPlancel()
			   .F. - Formula em expressao ADVPL        
aCposForm[4] : Nome do campo na grade de configuracao de lancamentos (AKC)p/ tratar erro
aCposForm[5] : Resultado apos macro execucao
*/

If nOpcCfg == 1    //Wizard de Configuracao de lancamento
	aCposForm     := {	{ "AKC_CO"    , "AKD_CO"    , .F., "AKC_CO"		, NIL },;
						 { "AKC_DATA"  , "AKD_DATA"  , .F., "AKC_DATA"		, NIL },;
						 { "AKC_CLASSE", "AKD_CLASSE", .F., "AKC_CLASSE"	, NIL },;
 						 { "AKC_HIST"  , "AKD_HIST"  , .F., "AKC_HIST"		, NIL },;
						 { "AKC_TPSALD", "AKD_TPSALD", .F., "AKC_TPSALD"	, NIL },;
						 { "AKC_TIPO"  , "AKD_TIPO"  , .F., "AKC_TIPO"		, NIL },;
						 { "AKC_UM"    , "AKD_UM"    , .F., "AKC_UM"		, NIL },;
						 { "AKC_VALOR1", "AKD_VAL1"  , .T., "AKC_VALOR1"	, NIL },;
						 { "AKC_VALOR2", "AKD_VAL2"  , .T., "AKC_VALOR2"	, NIL },;
						 { "AKC_VALOR3", "AKD_VAL3"  , .T., "AKC_VALOR3"	, NIL },;
						 { "AKC_VALOR4", "AKD_VAL4"  , .T., "AKC_VALOR4"	, NIL },;
						 { "AKC_VALOR5", "AKD_VAL5"  , .T., "AKC_VALOR5"	, NIL },;
						 { "AKC_OPER"  , "AKD_OPER"  , .F., "AKC_OPER"		, NIL } ;
					   }    
ElseIf nOpcCfg == 2    //Wizard de Configuracao de bloqueio

	aCposForm     := {	{ "AKI_CO"    , "AKD_CO"    , .F., "AKI_CO", NIL  },;
						 { "AKI_DATA"  , "AKD_DATA"  , .F., "AKI_DATA", NIL  },;
						 { "AKI_CLASSE", "AKD_CLASSE", .F., "AKI_CLASSE", NIL  },;
 						 { "AKI_HIST"  , "AKD_HIST"  , .F., "AKI_HIST", NIL  },;
						 { "AKI_TPSALD", "AKD_TPSALD", .F., "AKI_TPSALD", NIL  },;
						 { "AKI_TIPO"  , "AKD_TIPO"  , .F., "AKI_TIPO", NIL  },;
						 { "AKI_UM"    , "AKD_UM"    , .F., "AKI_UM", NIL  },;
						 { "AKI_VALOR1", "AKD_VAL1"  , .T., "AKI_VALOR1"	, NIL  },;
						 { "AKI_VALOR2", "AKD_VAL2"  , .T., "AKI_VALOR2"	, NIL  },;
						 { "AKI_VALOR3", "AKD_VAL3"  , .T., "AKI_VALOR3"	, NIL  },;
						 { "AKI_VALOR4", "AKD_VAL4"  , .T., "AKI_VALOR4"	, NIL  },;
						 { "AKI_VALOR5", "AKD_VAL5"  , .T., "AKI_VALOR5"	, NIL  },;
						 { "AKI_OPER"  , "AKD_OPER"  , .F., "AKI_OPER", NIL  } ;
					   }

ElseIf nOpcCfg == 3    //lancamento - utilizado na pcoDetLan()
	aCposForm     := {	{ "AKC_CO"    , "AKD_CO"    , .F., "AKC_CO"		, NIL },;
						 { "AKC_DATA"  , "AKD_DATA"  , .F., "AKC_DATA"		, NIL },;
						 { "AKC_CLASSE", "AKD_CLASSE", .F., "AKC_CLASSE"	, NIL },;
 						 { "AKC_HIST"  , "AKD_HIST"  , .F., "AKC_HIST"		, NIL },;
						 { "AKC_TPSALD", "AKD_TPSALD", .F., "AKC_TPSALD"	, NIL },;
						 { "AKC_TIPO"  , "AKD_TIPO"  , .F., "AKC_TIPO"		, NIL },;
						 { "AKC_UM"    , "AKD_UM"    , .F., "AKC_UM"		, NIL },;
						 { "AKC_VALOR1", "AKD_VALOR1", .T., "AKC_VALOR1"	, NIL },;
						 { "AKC_VALOR2", "AKD_VALOR2", .T., "AKC_VALOR2"	, NIL },;
						 { "AKC_VALOR3", "AKD_VALOR3", .T., "AKC_VALOR3"	, NIL },;
						 { "AKC_VALOR4", "AKD_VALOR4", .T., "AKC_VALOR4"	, NIL },;
						 { "AKC_VALOR5", "AKD_VALOR5", .T., "AKC_VALOR5"	, NIL },;
						 { "AKC_OPER"  , "AKD_OPER"  , .F., "AKC_OPER"		, NIL } ;
					   }    

ElseIf nOpcCfg == 4    //Configuracao de bloqueio utilizado funcao pcoVldLan()

	aCposForm     := {	{ "AKI_CO"    , "AKD_CO"    , .F., "AKI_CO", NIL  },;
						 { "AKI_DATA"  , "AKD_DATA"  , .F., "AKI_DATA", NIL  },;
						 { "AKI_CLASSE", "AKD_CLASSE", .F., "AKI_CLASSE", NIL  },;
 						 { "AKI_HIST"  , "AKD_HIST"  , .F., "AKI_HIST", NIL  },;
						 { "AKI_TPSALD", "AKD_TPSALD", .F., "AKI_TPSALD", NIL  },;
						 { "AKI_TIPO"  , "AKD_TIPO"  , .F., "AKI_TIPO", NIL  },;
						 { "AKI_UM"    , "AKD_UM"    , .F., "AKI_UM", NIL  },;
						 { "AKI_VALOR1", "AKD_VALOR1", .T., "AKI_VALOR1"	, NIL  },;
						 { "AKI_VALOR2", "AKD_VALOR2", .T., "AKI_VALOR2"	, NIL  },;
						 { "AKI_VALOR3", "AKD_VALOR3", .T., "AKI_VALOR3"	, NIL  },;
						 { "AKI_VALOR4", "AKD_VALOR4", .T., "AKI_VALOR4"	, NIL  },;
						 { "AKI_VALOR5", "AKD_VALOR5", .T., "AKI_VALOR5"	, NIL  },;
						 { "AKI_OPER"  , "AKD_OPER"  , .F., "AKI_OPER", NIL  } ;
					   }

ElseIf nOpcCfg == 5    //lancamento Integração - utilizado na pcoDetInt()
	aCposForm		:= {{ "AMK_CO"    , "AMJ_CO"    , .F., "AMK_CO"			, NIL },;
							 { "AMK_DATA"  , "AMJ_DATA"  , .F., "AMK_DATA"		, NIL },;
							 { "AMK_DATPLA", "AMJ_DATPLA", .F., "AMK_DATPLA"		, NIL },;
							 { "AMK_CLASSE", "AMJ_CLASSE", .F., "AMK_CLASSE"	, NIL },;
							 { "AMK_OPER"  , "AMJ_OPER"  , .F., "AMK_OPER"		, NIL },;
							 { "AMK_CC"		, "AMJ_CC"    , .F., "AMK_CC"			, NIL },;
							 { "AMK_ITCTB" , "AMJ_ITCTB" , .F., "AMK_ITCTB" 	, NIL },;
							 { "AMK_CLVLR" , "AMJ_CLVLR" , .F., "AMK_CLVLR" 	, NIL },;
							 { "AMK_TIPO"  , "AMJ_TIPO"  , .F., "AMK_TIPO"		, NIL },;
							 { "AMK_VALOR1", "AMJ_VALOR1", .F., "AMK_VALOR1"	, NIL },;
							 { "AMK_VALOR2", "AMJ_VALOR2", .F., "AMK_VALOR2"	, NIL },;
							 { "AMK_VALOR3", "AMJ_VALOR3", .F., "AMK_VALOR3"	, NIL },;
							 { "AMK_VALOR4", "AMJ_VALOR4", .F., "AMK_VALOR4"	, NIL },;
							 { "AMK_VALOR5", "AMJ_VALOR5", .F., "AMK_VALOR5"	, NIL };
					   	}         

	// Incluir a Unidade Orcamentaria e as novas entidades cadastradas
	If AMK->(FieldPos("AMK_UNIORC")) >  0
		aAdd(aCposForm,{ "AMK_UNIORC", "AMJ_UNIORC", .F., "AMK_UNIORC"	, NIL })
	EndIf 

	// Verifica a quantidade de entidades contabeis
	If nQtdEntid == NIL
		nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
	EndIf 

	If nQtdEntid > 4
		For nQtd := 5 To nQtdEntid
	   		aAdd(aCposForm,{ "AMK_ENT"+STRZERO(nQtd,2), "AMJ_ENT"+STRZERO(nQtd,2), .F., "AMK_ENT"+STRZERO(nQtd,2)	, NIL }) 
	 	Next
	EndIf 

EndIf

Return(aCposForm)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoCposNew(nOpcCfg)
Local aCposNew := {} 
Local nQtd

// Verifica a quantidade de entidades contabeis
If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf 

If nOpcCfg == 1  //lancamento
	aAdd(aCposNew, "AKC_CODPLA")
	aAdd(aCposNew, "AKC_VERSAO")
	aAdd(aCposNew, "AKC_CC")
	aAdd(aCposNew, "AKC_ITCTB")
	aAdd(aCposNew, "AKC_CLVLR")  
	
	// Incluir a Unidade Orcamentaria e as novas entidades cadastradas
	If AKC->(FieldPos("AKC_UNIORC")) >  0
		aAdd(aCposNew, "AKC_UNIORC")
	EndIf 
		
	If nQtdEntid > 4
		For nQtd := 5 To nQtdEntid
	   		aAdd(aCposNew,"AKC_ENT"+STRZERO(nQtd,2)) 
	 	Next
	EndIf     
	
	If aCpoUsrAKC == Nil
		aCpoUsrAKC :=	{}
		DbSelectArea('SX3')
		DbSetOrder(1)
	   	DbSeek('AKC')
	   	While !EOF() .And. X3_ARQUIVO == "AKC"
			If SX3->X3_PROPRI == "U" 
	  		 	AAdd(aCpoUsrAKC,Alltrim(SX3->X3_CAMPO))
	  		Endif	
	  		DbSkip()
	  	Enddo                                    
	Endif                
	AEval(aCpoUsrAKC,{|x| aAdd(aCposNew,x)})

ElseIf nOpcCfg == 2  //bloqueio
	aAdd(aCposNew, "AKI_CODPLA")
	aAdd(aCposNew, "AKI_VERSAO")
	aAdd(aCposNew, "AKI_CC")
	aAdd(aCposNew, "AKI_ITCTB")
	aAdd(aCposNew, "AKI_CLVLR")  
	
	// Incluir a Unidade Orcamentaria e as novas entidades cadastradas
	If AKI->(FieldPos("AKI_UNIORC")) >  0
		aAdd(aCposNew, "AKI_UNIORC")
	EndIf 
		
	If nQtdEntid > 4
		For nQtd := 5 To nQtdEntid
	   		aAdd(aCposNew,"AKI_ENT"+STRZERO(nQtd,2)) 
	 	Next
	EndIf 
	
	If aCpoUsrAKI == Nil
		aCpoUsrAKI :=	{}
		DbSelectArea('SX3')
		DbSetOrder(1)
	   	DbSeek('AKI')
	   	While !EOF() .And. X3_ARQUIVO == "AKI"
		   If SX3->X3_PROPRI == "U" 
	  		 	AAdd(aCpoUsrAKI,Alltrim(SX3->X3_CAMPO))
	  		Endif	
	  		DbSkip()
	  	Enddo                                    
	Endif                
	AEval(aCpoUsrAKI,{|x| aAdd(aCposNew,x)})

ElseIf nOpcCfg == 3  //utilizado na funcao PcoDetLan()/PcoVldLan()
	aAdd(aCposNew, "AKD_CODPLA")
	aAdd(aCposNew, "AKD_VERSAO")
	aAdd(aCposNew, "AKD_CC")
	aAdd(aCposNew, "AKD_ITCTB")
	aAdd(aCposNew, "AKD_CLVLR")

	// Incluir a Unidade Orcamentaria e as novas entidades cadastradas
	If AKD->(FieldPos("AKD_UNIORC")) >  0
		aAdd(aCposNew, "AKD_UNIORC")
	EndIf 

	If nQtdEntid > 4
		For nQtd := 5 To nQtdEntid
	   		aAdd(aCposNew,"AKD_ENT"+STRZERO(nQtd,2)) 
	 	Next
	EndIf 

	If aCposUsr == Nil
		aCposUsr :=	{}
		DbSelectArea('SX3')
		DbSetOrder(1)
	   DbSeek('AKD')
	   While !EOF() .And. X3_ARQUIVO == "AKD"
		   If SX3->X3_PROPRI == "U" 
	  		 	AAdd(aCposUsr,Alltrim(SX3->X3_CAMPO))
	  		Endif	
	  		DbSkip()
	  	Enddo                                    
	Endif                
	AEval(aCposUsr,{|x| aAdd(aCposNew,x)})
ElseIf nOpcCfg == 4  //utilizado na funcao PcoDetInt()  


	// Incluir a Unidade Orcamentaria e as novas entidades cadastradas
	If AMJ->(FieldPos("AMJ_UNIORC")) >  0
		aAdd(aCposNew, "AMJ_UNIORC")
	EndIf 

	If nQtdEntid > 4
		For nQtd := 5 To nQtdEntid
	   		aAdd(aCposNew,"AMJ_ENT"+STRZERO(nQtd,2)) 
	 	Next
	EndIf 

	If aCpoUsrAMJ == Nil
		aCpoUsrAMJ :=	{}
		DbSelectArea('SX3')
		DbSetOrder(1)
	   DbSeek('AMJ')
	   While !EOF() .And. X3_ARQUIVO == "AMJ"
		   If SX3->X3_PROPRI == "U" 
	  		 	AAdd(aCpoUsrAMJ,Alltrim(SX3->X3_CAMPO))
	  		Endif	
	  		DbSkip()
	  	Enddo                                    
	Endif                
	AEval(aCpoUsrAMJ,{|x| aAdd(aCposNew,x)})
EndIf

Return(aCposNew)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoLanctoOk(oGdAKC,cProcess,cItem)

Local nI

If !LanctoVld(oGdAKC)
	Return .F.
EndIf

// Grava as configuracoes dos Lancamento
For nI := 1 To Len(oGdAKC:aCols)
	If nI <= Len(oGdAKC:Cargo) .And. oGdAKC:Cargo[nI] > 0
		AKC->(DbGoto(oGdAKC:Cargo[nI]))
		Reclock("AKC",.F.)
	Else
		If oGdAKC:aCols[nI][Len(oGdAKC:aCols[nI])] // Verifica se a linha esta deletada
			Loop
		Else
			Reclock("AKC",.T.)
		EndIf
	EndIf

	If oGdAKC:aCols[nI][Len(oGdAKC:aCols[nI])] // Verifica se a linha esta deletada
		AKC->(DbDelete())
	Else
		// Varre o aHeader e grava com base no acols
		AEval(oGdAKC:aHeader,{|x,y| FieldPut( FieldPos(x[2]) , oGdAKC:aCols[nI][y] ) })
		Replace AKC_FILIAL With xFilial()
		Replace AKC_PROCES With cProcess
		Replace AKC_ITEM   With cItem

	EndIf

	MsUnlock()
Next nI

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function LanctoVld(oGdAKC)
Local nI
Local nPosField

For nI := 1 To Len(oGdAKC:aCols)
	// Busca por campos obrigatorios que nao estjam preenchidos
	nPosField := AScanx(oGdAKC:aHeader,{|x,y| x[17] .And. Empty(oGdAKC:aCols[nI][y]) })
	If nPosField > 0
		SX2->(dbSetOrder(1))
		SX2->(MsSeek("AKD"))
		HELP("  ",1,"OBRIGAT2",,X2NOME()+CHR(10)+CHR(13)+STR0355 + AllTrim(oGdAKC:aHeader[nPosField][1]) + STR0356+Str(nI,3,0),3,1)  //"Campo:"###"Linha : "
		Return .F.
	EndIf
Next nI

Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoCfgBlq()

Local aArea			:= GetArea()
Local aAreaAKI		:= AKI->(GetArea())
Local aAreaAKA		:= AKA->(GetArea())
Local aAreaAKD		:= AKD->(GetArea())
Local oDlg
Local oTree
Local oTree2
Local aHeadAKI		:= {}
Local aColsAKI		:= {}
Local aRecAKI		:= {}
Local nLenAKI 		:= 0
Local nLinAKI 		:= 0
Local aHeadAKD		:= {}
Local aColsAKD		:= {}
Local aCposEnch	:= {"AKD_LOTE","AKD_STATUS"}
Local nLenAKD 		:= 0
Local nLinAKD		:= 0  
Local lOk			:= .F.
Local nPosAtivo
Local cX			:= "" 
Local cVar		:= SPACE(100)
Local oBold		
Local oPanel, oFolder, oPanel3, oPanel4, oPanel5, oPanel6, oPanel21, oPanel22

PRIVATE cTable		:= "   "
Private oGdAKD
Private oGdAKI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader do AKI                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aHeadAKI := GetaHeader("AKI")
nLenAKI  := Len(aHeadAKI) + 1
nPosAtivo:= AScan(aHeadAKI,{|x| Upper(AllTrim(x[2])) == "AKI_ATIVO" })

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aCols do AKI                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsAKI := {}
DbSelectArea("AKI")
DbSetOrder(1)
DbSeek(xFilial()+AKA->AKA_PROCES+AKA->AKA_ITEM)

While  !Eof() .And. AKI->AKI_FILIAL + AKI->AKI_PROCES + AKI->AKI_ITEM == xFilial() + AKA->AKA_PROCES + AKA->AKA_ITEM
	AAdd(aColsAKI,Array( nLenAKI ))
	nLinAKI++
	// Varre o aHeader para preencher o acols
	AEval(aHeadAKI, {|x,y| aColsAKI[nLinAKI][y] := IIf(x[10] == "V", CriaVar(AllTrim(x[2])), FieldGet(FieldPos(x[2])) ) })

	// Deleted
	aColsAKI[nLinAKI][nLenAKI] := .F.
	
	// Adiciona o Recno no aRec
	AAdd( aRecAKI, AKI->( Recno() ) )
	
	AKI->(DbSkip())
EndDo

// Verifica se não foi criada nenhuma linha para o aCols
If Len(aColsAKI) = 0
	AAdd(aColsAKI,Array( nLenAKI ))
	nLinAKI++

	// Varre o aHeader para preencher o acols
	AEval(aHeadAKI, {|x,y| aColsAKI[nLinAKI][y] := IIf(Upper(AllTrim(x[2])) == "AKI_SEQ", StrZero(1,Len(AKI->AKI_SEQ)),CriaVar(AllTrim(x[2])) ) })
	
	// Deleted
	aColsAKI[nLinAKI][nLenAKI] := .F.
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader do AKD                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AKD")

aHeadAKD := GetaHeader("AKD",,aCposEnch,{})
nLenAKD  := Len(aHeadAKD) + 1


nPosVal   := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL1"})
nPosVal2  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL2"})
nPosVal3  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL3"})
nPosVal4  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL4"})
nPosVal5  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_VAL5"})
nPosIDRef := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_IDREF"})
nPosIdent := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_IDENT"})
nPosUMed  := AScan(aHeadAKD,{|x| Upper(AllTrim(x[2])) == "AKD_UM"})
If nPosIDRef > 0
	aHeadAKD[nPosIDRef][1] := ""
	aHeadAKD[nPosIDRef][4] := 0
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aCols do AKD                                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aColsAKD := {}
AAdd(aColsAKD,Array( nLenAKD ))
nLinAKD++
// Varre o aHeader para preencher o acols
AEval(aHeadAKD, {|x,y| aColsAKD[nLinAKD][y] := IIf(x[10] == "V", CriaVar(AllTrim(x[2])), FieldGet(FieldPos(x[2])) ) })

If nPosVal > 0
	aColsAKD[nLinAKD][nPosVal] := PCOPlanCel(AKD->AKD_VALOR1,AKD->AKD_CLASSE)
EndIf

If nPosVal2 > 0
	aColsAKD[nLinAKD][nPosVal2] := PCOPlanCel(AKD->AKD_VALOR2,AKD->AKD_CLASSE)
EndIf

If nPosVal3 > 0
	aColsAKD[nLinAKD][nPosVal3] := PCOPlanCel(AKD->AKD_VALOR3,AKD->AKD_CLASSE)
EndIf

If nPosVal4 > 0
	aColsAKD[nLinAKD][nPosVal4] := PCOPlanCel(AKD->AKD_VALOR4,AKD->AKD_CLASSE)
EndIf

If nPosVal5 > 0
	aColsAKD[nLinAKD][nPosVal5] := PCOPlanCel(AKD->AKD_VALOR5,AKD->AKD_CLASSE)
EndIf

If nPosIdent > 0 .And. !Empty(AKD->AKD_IDREF)
	aAuxArea := GetArea()
	AK6->(dbSetOrder(1))
	AK6->(dbSeek(xFilial()+AKD->AKD_CLASSE))
	If !Empty(AK6->AK6_VISUAL)
		dbSelectArea(Substr(AKD->AKD_IDREF,1,3))
		dbSetOrder(Val(Substr(AKD->AKD_IDREF,4,2)))
		dbSeek(Substr(AKD->AKD_IDREF,6,Len(AKD->AKD_IDREF)))
		aColsAKD[nLinAKD][nPosIdent] := &(AK6->AK6_VISUAL)
	EndIf
	
	If nPosUMed > 0
		AK6->(dbSetOrder(1))
		AK6->(dbSeek(xFilial()+AKD->AKD_CLASSE))
		aAuxArea := GetArea()
		If !Empty(AK6->AK6_UM)
			If !Empty(AKD->AKD_IDREF)
				dbSelectArea(Substr(AKD->AKD_IDREF,1,3))
				dbSetOrder(Val(Substr(AKD->AKD_IDREF,4,2)))
				dbSeek(Substr(AKD->AKD_IDREF,6,Len(AKD->AKD_IDREF)))
			EndIf
			aColsAKD[nLinAKD][nPosUMed] := &(AK6->AK6_UM)
		EndIf
	EndIf
	RestArea(aAuxArea)
EndIf

// Deleted
aColsAKD[nLinAKD][nLenAKD] := .F.

// Verifica se não foi criada nenhuma linha para o aCols
If Len(aColsAKD) = 0
	AAdd(aColsAKD,Array( nLenAKD ))
	nLinAKD++
	// Varre o aHeader para preencher o acols
	AEval(aHeadAKD, {|x,y| aColsAKD[nLinAKD][y] := IIf(Upper(AllTrim(x[2])) == "AKD_ID", StrZero(1,Len(AKD->AKD_ID)),CriaVar(AllTrim(x[2])) ) })
	
	// Deleted
	aColsAKD[nLinAKD][nLenAKD] := .F.
EndIf

DbSelectArea("AKI")

DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD
DEFINE MSDIALOG oDlg TITLE STR0332+AllTrim(AKA->AKA_DESCRI) FROM 0,0 TO 480,850 PIXEL  //"Configuração On-Line de Lancamentos - "

	oPanel := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,110,110,.T.,.T. )
	oPanel:Align := CONTROL_ALIGN_LEFT

	oFolder := TFolder():New(121,2,{STR0333,STR0334},{},oPanel,,,, .T., .T.,390,110) //"Campos"###"Variaveis"
	oFolder:Align := CONTROL_ALIGN_ALLCLIENT

	oPanel3 := TPanel():New(0,0,'',oFolder:aDialogs[1], , .T., .T.,, ,30,30,.T.,.T. )
	oPanel3:Align := CONTROL_ALIGN_TOP

	oPanel4 := TPanel():New(0,0,'',oFolder:aDialogs[1], , .T., .T.,, ,30,30,.T.,.T. )
	oPanel4:Align := CONTROL_ALIGN_ALLCLIENT

	@ 1110,1110 MSGET oX VAR cX SIZE 1,1 


	TSay():New( 3, 3, MontaBlock("{|| '"+STR0327+"' }"), oPanel3 , ,oBold,,,,.T.) // "Tabela"
	@ 10,3 MSGET oTable VAR cTable SIZE 30,10 PIXEL Of oPanel3 F3 "SX21" VALID ExistCpo("SX2") .And. Processa({|| CfgLoadTree(cTable,oTree,.T.)},STR0407,STR0417) HASBUTTON	// Aguarde...  ### Carregando dados.

	@ 10,40 BUTTON oIns Prompt ">>" SIZE 10 ,7  FONT oDlg:oFont ACTION {|| PCOCliqLan(2,oTree,aHeadAKI) } OF oPanel3 PIXEL When Substr(oTree:GetCargo(),1,3)=="FLD"
	TSay():New( 10, 52, MontaBlock("{|| '"+STR0336+"' }"), oPanel3 , ,oBold,,,,.T.,,,50,20) //Clique aqui para inserir o campo

	oTree := DbTree():New(1,1,10,10, oPanel4,,,.T.)
	oTree:Align := CONTROL_ALIGN_ALLCLIENT	
	
	
	oPanel5 := TPanel():New(0,0,'',oFolder:aDialogs[2], , .T., .T.,, ,30,30,.T.,.T. )
	oPanel5:Align := CONTROL_ALIGN_TOP

	oPanel6 := TPanel():New(0,0,'',oFolder:aDialogs[2], , .T., .T.,, ,30,30,.T.,.T. )
	oPanel6:Align := CONTROL_ALIGN_ALLCLIENT


	TSay():New( 3, 3, MontaBlock("{|| '"+STR0178+"' }"), oPanel5 , ,oBold,,,,.T.) //Variavel
	@ 10,3 MSGET oVar VAR cVar SIZE 60,10 PIXEL Of oPanel5 VALID CfgLoadVar(cVar,oTree2) 

	oTree2 := DbTree():New(1,1,10,10, oPanel6,,,.T.)
	oTree2:Align := CONTROL_ALIGN_ALLCLIENT	

	oTree2:AddItem( Padr(STR0334,100),Padr("0",80),,,,,0)	 //"Variaveis"


	oPanel2 := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,90,90,.T.,.T. )
	oPanel2:Align := CONTROL_ALIGN_ALLCLIENT

	oPanel21 := TPanel():New(0,0,'',oPanel2, oDlg:oFont, .T., .T.,, ,15,15,.T.,.T. )
	oPanel21:Align := CONTROL_ALIGN_TOP

	TSay():New( 3, 4, MontaBlock("{|| '"+STR0398+"' }"), oPanel21 , ,oBold,,,,.T.) //"Configuração dos Lancamentos"

	oGdAKI:= MsNewGetDados():New(0,0,70,70,GD_INSERT+GD_UPDATE+GD_DELETE,,,"+AKI_SEQ",,,9999,,,,oPanel2,aHeadAKI,aColsAKI)
	oGdAKI:oBrowse:Align := CONTROL_ALIGN_TOP
	oGdAKI:CARGO := AClone(aRecAKI)
	oGdAKI:oBrowse:blDblClick:={|| If(  oGdAKI:oBrowse:nColPos == nPosAtivo , A040BMP(@oGdAKI,nPosAtivo), oGdAKI:EditCell() ) }

	oPanel22 := TPanel():New(0,0,'',oPanel2, oDlg:oFont, .T., .T.,, ,15,15,.T.,.T. )
	oPanel22:Align := CONTROL_ALIGN_TOP

	TSay():New( 3, 4, MontaBlock("{|| '"+STR0399+"' }"), oPanel22 , ,oBold,,,,.T.) //"Visualização dos Lancamentos"
	@1,180 BTNBMP oBmp1 RESOURCE "RELOAD"   SIZE 25,25 ACTION  PcoAtuBlq(@oGDAKI,@oGdAKD, 2) Of oPanel22

	oGdAKD:= MsNewGetDados():New(0,0,100,100,0,"AKDLinOK",,"+AKD_ID",,,9999,,,,oPanel2,aHeadAKD,aColsAKD)
	oGdAKD:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	PcoAtuBlq(oGDAKI,oGDAKD, 2)

If SetMDIChild()
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(PcoAtuBlq(oGDAKI,oGDAKD, 2).And.Aviso(STR0306,STR0337,{STR0304,STR0305},2)==1.And.BlqOk(oGdAKI,AKA->AKA_PROCES,AKA->AKA_ITEM),oDlg:End(),Nil) },{|| oDlg:End() }) //"Atenção!"###"Confirma gravaçao da configuração do ponto de lançamento de acordo com as modificações efetuadas ?"###"Sim"###"Nao"
Else
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{|| If(PcoAtuBlq(oGDAKI,oGDAKD, 2).And.Aviso(STR0306,STR0337,{STR0304,STR0305},2)==1.And.BlqOk(oGdAKI,AKA->AKA_PROCES,AKA->AKA_ITEM),oDlg:End(),Nil) },{|| oDlg:End() }) //"Atenção!"###"Confirma gravaçao da configuração do ponto de lançamento de acordo com as modificações efetuadas ?"###"Sim"###"Nao"
EndIf

RestArea(aAreaAKI)
RestArea(aAreaAKA)
RestArea(aAreaAKD)
RestArea(aArea)
Return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function BlqOk(oGdAKI,cProcess,cItem)
Local aArea := GetArea()
Local nI

If !BlqVld(oGdAKI)
	RestArea(aArea)
	Return .F.
EndIf

// Grava as configuracoes dos Lancamento
For nI := 1 To Len(oGdAKI:aCols)
	If nI <= Len(oGdAKI:Cargo) .And. oGdAKI:Cargo[nI] > 0
		dbSelectArea("AKI")
		DbGoto(oGdAKI:Cargo[nI])
		Reclock("AKI",.F.)
	Else
		If oGdAKI:aCols[nI][Len(oGdAKI:aCols[nI])] // Verifica se a linha esta deletada
			Loop
		Else
			dbSelectArea("AKI")
			Reclock("AKI",.T.)
		EndIf
	EndIf

	If oGdAKI:aCols[nI][Len(oGdAKI:aCols[nI])] // Verifica se a linha esta deletada
		AKI->(DbDelete())
	Else
		// Varre o aHeader e grava com base no acols
		AEval(oGdAKI:aHeader,{|x,y| FieldPut( FieldPos(x[2]) , oGdAKI:aCols[nI][y] ) })
		Replace AKI_FILIAL With xFilial()
		Replace AKI_PROCES With cProcess
		Replace AKI_ITEM   With cItem

	EndIf

	MsUnlock()
Next nI

RestArea(aArea)

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function BlqVld(oGdAKI)
Local nI
Local nPosField

For nI := 1 To Len(oGdAKI:aCols)
	// Busca por campos obrigatorios que nao estjam preenchidos
	nPosField := AScanx(oGdAKI:aHeader,{|x,y| x[17] .And. Empty(oGdAKI:aCols[nI][y]) })
	If nPosField > 0
		SX2->(dbSetOrder(1))
		SX2->(MsSeek("AKD"))
		HELP("  ",1,"OBRIGAT2",,X2NOME()+CHR(10)+CHR(13)+STR0355 + AllTrim(oGdAKI:aHeader[nPosField][1]) + STR0356+Str(nI,3,0),3,1)  //"Campo:"###"Linha : "
		Return .F.
	EndIf
Next nI

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAtuBlq(oGDAKI,oGDAKD, nOpcCfg)
Return(PcoAtuGrid(oGDAKI,oGDAKD, nOpcCfg))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAK2PLAN³ Autor ³ Paulo Carnelossi      ³ Data ³ 31/05/05   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de montagem da tela de planilha orcamentaria        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOAK2PLAN(cTitle, cArquivo, lConfirma, aMenu, oDlg, cFiltro, cCOInic, aHeaderFil, aHeaderAK2, aPeriodo, aCpoAK2, aCampos, aCpoSel, lEdtPar, lVisual)

Local nx
Local nTop      := oMainWnd:nTop+35
Local nLeft     := oMainWnd:nLeft+10
Local nBottom   := oMainWnd:nBottom-12
Local nRight    := oMainWnd:nRight-10

Local aAKKLoad	:= {}
Local aFolder1  := {STR0357} //"Filtro - Parametros"
Local aFolder	:= {STR0358} //"Itens Orcamentarios"
Local aSVAlias	:= {}
Local aButtons	:= {}

Local ny
Local aRecNoVisible := {}
Local lEdit := .F.
Local lAtlz_Bot	:= .T. 

Local oPanel
Local cFormAnt, cFormValid, cFormWhen, cFormPict
Local cBlkGet, cBlkWhen
Local oFont, oFontBt, cCpo

Local oBtnPar
Local oFntVerdana
Local oFolder1
Local lAMX	:= AliasInDic("AMX")

Private oFormula //botoes
Private oForm_Get  //get para edicao da formula
Private cFormula
PRIVATE oFx
PRIVATE nColGd := 0
PRIVATE aFormula := {}
PRIVATE oFormZe, oFormZe1
PRIVATE aRecAK2

PRIVATE aColsAK2	:= {}
PRIVATE aColsFil	:= {}
PRIVATE oGD[2]
PRIVATE oFolder
PRIVATE oCopia, oCola, oEdit, oWrite, oMarca, oAtua_Acols, oCancela
PRIVATE nRecEdic := 0
PRIVATE cChvPes := "" 
PRIVATE aCtaPlan 
PRIVATE aFixos := {}
PRIVATE cArquivx := cArquivo
PRIVATE aAuxHeader      

MSUnlockAll()

//jogar em variaveis de memoria tab itens (ak2) para utilizacao nas formulas
For nX := 1 TO AK2->(FCOUNT())
	cCpo := ("AK2->"+Trim(AK2->(FieldName(nX))))
	_SetOwnerPrvt(Trim(AK2->(FieldName(nX))), &cCpo)
Next

PcoAtlz_FilaCols(aColsFil, aHeaderFil)

PcoAtlz_AK2aCols(aColsAK2, aHeaderAK2)

DEFINE FONT oFntVerdana NAME "Verdana" SIZE 0, -10 BOLD
DEFINE FONT oFontBt NAME "Arial" SIZE 0, -8 BOLD
DEFINE FONT oFont NAME "Arial" SIZE 0, -11 BOLD
DEFINE MSDIALOG oDlg TITLE cTitle OF oMainWnd PIXEL FROM nTop,nLeft TO nBottom,nRight 
oDlg:lMaximized := .T.

//Alterado em 09/08/2011 por Fernando Radu Muscalu -> inibe a barra para versao 11
If !lVer11
	DEFINE BUTTONBAR oBar SIZE 25,25 3D TOP OF oDlg
Endif

//Alterado em 09/08/2011 por Fernando Radu Muscalu -> inibe a barra para versao 11
For nx := 1 to Len(aMenu)
	If !lVer11
		oBtn := TBtnBmp():NewBar( aMenu[nx][3],aMenu[nx][3],,,aMenu[nx][1], aMenu[nx][2],.T.,oBar,,,aMenu[nx][1])
		oBtn:cTitle := aMenu[nx][4]
	Else
		aAdd( aButtons , aMenu[nX] )
	EndIf
Next

/*
For nx := 1 to Len(aMenu)
	oBtn := TBtnBmp():NewBar( aMenu[nx][3],aMenu[nx][3],,,aMenu[nx][1], aMenu[nx][2],.T.,oBar,,,aMenu[nx][1])
	oBtn:cTitle := aMenu[nx][4]
Next
*/

If lConfirma<>Nil
	//Alterado em 09/08/2011 por Fernando Radu Muscalu -> inibe a barra para versao 11
	If !lVer11
		oBtn := TBtnBmp():NewBar( "OK","OK",,,"Ok < Ctrl-O >", {||(lConfirma:=.T.,oDlg:End())},.T.,oBar,,,"Ok < Ctrl-O >")
		oBtn:cTitle := "Ok"
	Endif	
EndIf

//Alterado em 09/08/2011 por Fernando Radu Muscalu -> inibe a barra para versao 11
If !lVer11
	oBtn := TBtnBmp():NewBar( "CANCEL","CANCEL",,,STR0167, {||If(PcoAbandEdt(oGd,,lVisual,cRevisa), oDlg:End(), NIL)},.T.,oBar,,,STR0167) //"Fechar < Ctrl-X >"###"Fechar < Ctrl-X >"
	oBtn:cTitle := STR0168 //"Fechar"
Endif

oPanel3 := TPanel():New(14,182,'',oDlg, oDlg:oFont, .T., .T.,,,(nRight-nLeft)/2-212,((oDLg:nBottom-oDLg:nTop)/2)-120,.T.,.T. )
oPanel3:Align := CONTROL_ALIGN_ALLCLIENT

oFolder1 := TPanel():New	(0,0,'',oDlg, oDlg:oFont, .T., .F.,,,290,52,.T.,.F. )
oFolder1:Align := CONTROL_ALIGN_TOP

oFolder := TFolder():New(121,2,aFolder,{},oDlg,,,, .T., .T.,390,110)
oFolder:Align := CONTROL_ALIGN_ALLCLIENT

@ 3,3 SAY STR0359 of oFolder1 SIZE 120,9 PIXEL FONT oFont COLOR RGB(80,80,80) //"Selecione o Filtro"
@ 3,1 BITMAP oBar RESNAME "MYBAR" Of oFolder1 SIZE BrwSize(oFolder1),8 NOBORDER When .F. PIXEL ADJUST

oGD[2]	:= MsNewGetDados():New(00,1,030,BrwSize(oFolder1),,"PcoxGD2LinOK","PcoxGD2TudOK","",/*aalter*/,0,MAX_COL_AK2,/*fieldok*/,/*superdel*/,/*delok*/,oFolder1, aHeaderFil, aColsFil)
oGD[2]:oBrowse:bGotFocus := {||Eval(oCancela:bAction)}
//oGD[2]:oBrowse:lvScroll := .F.
oGD[2]:oBrowse:lhScroll := .F.
oGD[2]:oBrowse:oFont := oFont

@ 32,3 BUTTON oAtua_Acols PROMPT ">" SIZE 10 ,7 ;
	ACTION {||If(! AcessAK2_CC_CV_IC(lVisual), oGD[2]:oBrowse:SetFocus(),;
			(aLineNew := {},lAtlz_Bot := PcoAtlz_Botao(oGd, oFolder:aDialogs[1], lVisual, aPeriodo, aHeaderFil, aHeaderAK2, aCpoAK2, aFixos),;
			oCancela:bWhen := {||lAtlz_Bot}))} OF oFolder1 PIXEL
@ 32,15 SAY STR0360 SIZE 90,7 Of oFOlder1 FONT oFntVerdana COLOR RGB(80,80,80) PIXEL //"Executar filtro"
oAtua_Acols:cToolTip := STR0361 //"Clique aqui para executar o filtro selecionado"

@ 40,3 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| Aviso(STR0362, STR0363,{"Ok"},2),lEdtPar := .T., oDlg:End() } OF oFolder1 PIXEL //"Configuração hablitada"###"A configuração da planilha poderá ser alterada na próxima edição."
@ 40,15 SAY STR0364 SIZE 90,7 Of oFOlder1 FONT oFntVerdana COLOR RGB(80,80,80) PIXEL //"Configurações das colunas do filtro"
oButton:cToolTip := STR0365 //"Clique aqui para altarar configurar as colunas de filtro da planilha"


If aScan(oGD[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CO"}) > 0
	oGD[2]:AddAction("XK2_CO",{||PcoDig_CO(oGd, .F., lVisual)})
EndIf

oGd[2]:nMax := 1
oGD[2]:lInsert := .T.
oGD[2]:lUpdate := .T.
oGD[2]:lDelete := .F.


oFolder:aDialogs[1]:oFont := oDlg:oFont

PcoGetDados(oGd, oFolder:aDialogs[1], lVisual, aHeaderAK2, aColsAK2)

oPanel := TPanel():New(1,1,'',oFolder:aDialogs[1],oDlg:oFont, .T., .T., , ,20,28,.T.,.T. )
oPanel:Align := CONTROL_ALIGN_BOTTOM

@ 15,4   BUTTON oCopia Prompt STR0366   SIZE 45 ,10 FONT oDlg:oFont ACTION {|| PcoCopAcols(oGd[1], aColsCopy, aClone(aFormula))} OF oPanel PIXEL When .F. //"&Copiar"
@ 15,51  BUTTON oCola  Prompt STR0367   SIZE 45 ,10 FONT oDlg:oFont ACTION {|| PcoColaACols(oGd[1], aColsCopy, aFormCopy)} OF oPanel PIXEL When .F. //"Co&lar"
@ 15,98  BUTTON oMarca Prompt STR0368   SIZE 45 ,10 FONT oDlg:oFont ACTION {|| (aAuxHeader:=aClone(oGd[1]:aHeader), PcoAK2BMP(oGd[1], COL_MARK))} OF oPanel PIXEL When .F. //"&Marcar"
@ 15,145 BUTTON oEdit  Prompt STR0369   SIZE 45 ,10 FONT oDlg:oFont ACTION {|| (aAuxHeader:=aClone(oGd[1]:aHeader), PcoAK2Edit(oGd[1], COL_EDIT))} OF oPanel PIXEL When .F. //"&Editar"
@ 15,192 BUTTON oWrite Prompt STR0370   SIZE 45 ,10 FONT oDlg:oFont ACTION {|| If( oGD[1]:TudoOk() .AND. Iif(lAMX,PcoVldLim(oGD[1],AK3->AK3_CO,AK1->AK1_CODIGO),.T.),(PcoIniLan("000252"),Processa({||PcoGrvItem(cRevisa, oGD[1], aFixos)},,STR0452),PcoFinLan("000252"), PcoHabFiltro(oGd) ), Nil) } OF oPanel PIXEL When .F. //"&Gravar" ### "Atualizando itens do orçamento..."
@ 15,239 BUTTON oCancela Prompt STR0371 SIZE 45 ,10 FONT oDlg:oFont ACTION {|| PcoAbandEdt(oGd,,lVisual,cRevisa) } OF oPanel PIXEL When .F. //"Cancela&r"

@ 3,51 BITMAP oFx RESNAME "RPMFUNC" Of oPanel SIZE 17,17 NOBORDER When .F. PIXEL 
@ 3,4  BUTTON oFormula Prompt STR0372 SIZE 45 ,10  FONT oDlg:oFont ACTION {|| If(lVisual.OR.Form_Edit(oGd), Digit_Form(oGd[1], oForm_Get, lVisual, nColGd), NIL) }	OF oPanel PIXEL WHEN (aAuxHeader:=aClone(oGd[1]:aHeader), If(lVisual, .T., oGd[1]:aCols[oGd[1]:nAt][COL_EDIT]==BMP_CHK)) //"&Formula"
oFormula:bGotFocus := {||nColGd := oGd[1]:oBrowse:nColPos,;
										cFormAnt:=cFormula:=PadR(Ret_Formula(oGd[1], oGd[1]:oBrowse:nColPos), Len(AK2->AK2_FORMUL)),;
										If(lVisual, NIL, Nil) }

cFormula := Space(LEN(AK2->AK2_FORMUL))
cBlkGet := "{ | u | If( PCount() == 0, cFormula, cFormula:= u ) }"
cFormValid := "Form_Valid(cFormula,lVisual, oGd[1], nColGd)"
cFormWhen := ".T."
cBlKVld := "{|| "+cFormValid+"}"
cBlKWhen := "{|| "+cFormWhen+"}"
cFormPict := "@"

oForm_Get := TGet():New( 2, 82,&cBlKGet,oPanel,(BrwSize(@oDlg)/2)-55,9,cFormPict, &(cBlkVld),,,, .F.,, .T.,, .F., &(cBlkWhen), .F., .F.,, .F., .F. ,/*cF3*/,cFormula)
oForm_Get:Hide()


@ 7,120 BTNBMP oFormAply 	RESOURCE "OK" 		SIZE 17,17 	ACTION (Form_Aplicar(cFormula,lVisual, oGd[1], nColGd), cFormula := Space(Len(AK2->AK2_FORMUL)), oForm_Get:refresh(), oForm_Get:Hide()) Of oPanel PIXEL WHEN oForm_Get:lVisible
@ 7,140 BTNBMP oFormAband 	RESOURCE "CANCEL" 	SIZE 17,17 	ACTION (Form_RetAnt(cFormAnt, lVisual, oGd[1], nColGd), cFormula := Space(Len(AK2->AK2_FORMUL)), oForm_Get:refresh(), oForm_Get:Hide()) OF oPanel PIXEL WHEN oForm_Get:lVisible
    //os botoes abaixo sao para desvio de foco
@ 6,5075 BUTTON oFormZe 	Prompt "" 	SIZE 35 ,9  	FONT oDlg:oFont 	ACTION {|| .T. }  	OF oPanel PIXEL 
@ 6,5075 BUTTON oFormZe1 	Prompt "" 	SIZE 35 ,9  	FONT oDlg:oFont 	ACTION {|| .T. }  	OF oPanel3 PIXEL 

dbSelectArea("AKE")
dbSetOrder(1)
If dbSeek(xFilial("AKE")+AK1->AK1_CODIGO+cRevisa) .And. ;
	AKE->AKE_TIPO=="2"   //simulacao
	TSay():New( 1, 150, MontaBlock("{||'"+STR0373+" - "+cRevisa+"'}"), oPanel3 , ,,,,,.T.,CLR_HRED,,,,,,,,)//"Simulacao"
EndIf

// Quando nao for MDI chama centralizada.
If SetMDIChild()
	//Alterado em 09/08/2011 por Fernando Radu Muscalu -> inibe a barra para versao 11
	If !lVer11
		ACTIVATE MSDIALOG oDlg
	Else
		ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{||(lConfirma:=.T.,oDlg:End())},{|| Iif(PcoAbandEdt(oGd,,lVisual,cRevisa), oDlg:End(), NIL)},, aButtons ))
	EndIf

	//ACTIVATE MSDIALOG oDlg
Else     
	//Alterado em 09/08/2011 por Fernando Radu Muscalu -> inibe a barra para versao 11
	If !lVer11
		ACTIVATE MSDIALOG oDlg CENTERED
	Else
		ACTIVATE MSDIALOG oDlg CENTERED ON INIT (EnchoiceBar(oDlg,{||(lConfirma:=.T.,oDlg:End())},{|| Iif(PcoAbandEdt(oGd,,lVisual,cRevisa), oDlg:End(), NIL)},, aButtons ))
	EndIf
	//ACTIVATE MSDIALOG oDlg CENTERED
EndIf

Return lConfirma


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoAtlz_Botao(oGd, oFolder, lVisual, aPeriodo, aHeaderFil, aHeaderAK2, aCpoAK2)
Local ny
Local aCposVazio := {}
Local lRet := .F.
Local aCampos := aClone(aCpoAK2)
Local cCpo
Local nPos
Local lValidUsr	:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de entrada para permitir customizar a validacao ao confirmar o botao "Executar Filtro" ³
//³ na edicao da planilha em modo "especificar campos"                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ExistBlock( "PCOVLDFLT" )
	lValidUsr := ExecBlock( "PCOVLDFLT", .F., .F., { oGD[2]:aHeader, oGD[2]:aCols } )
	If !lValidUsr                
		oGD[2]:oBrowse:SetFocus()
	EndIf
EndIf

If lValidUsr
	For ny := 1 TO Len(aHeaderFil)
		If Empty(oGd[2]:aCols[1,ny]) 
			aAdd(aCposVazio, aHeaderFil[ny,2])
		EndIf
	Next
	
	For ny := 1 TO Len(aCampos)
		cCpo := ("AK2->"+Trim(aCampos[ny]))
		If	cCpo == "AK2->AK2_DESCLA" 
			M->AK2_DESCLA := Space(60)
		ElseIf cCpo == "AK2->AK2_DESCCO" 
			M->AK2_DESCCO := Space(60)	
		ElseIf cCpo == "AK2->AK2_DESCCC" 
			M->AK2_DESCCC := Space(60)
		ElseIf cCpo == "AK2->AK2_DESCIT" 
			M->AK2_DESCIT := Space(60)	
		ElseIf cCpo == "AK2->AK2_DESCCL"
			M->AK2_DESCCL := Space(60)
		Else	
			_SetOwnerPrvt(Trim(aCampos[ny]), &cCpo)
		EndIf	
	Next
	
	//criar variaveis de memoria com conteudo da grade de selecao
	For ny := 1 TO Len(aHeaderFil)
		&("M->"+StrTran(aHeaderFil[ny][2], "XK2_", "AK2_")):= oGd[2]:aCols[1][ny]
	Next
	   
	aFilHead := aClone(aHeaderFil)
	
	For ny := 1 TO Len(aCposVazio)
		nPos := Ascan(aFilHead, {|aVal| Alltrim(aVal[2]) == aCposVazio[ny]})
		If nPos > 0
			ADEL(aFilHead, nPos)
		EndIf
	Next
	aSize(aFilHead, Len(aHeaderFil)-Len(aCposVazio))
	
	If !Empty(aFilHead)
	   //carregar acols de acordo com selecao acima
	   lRet := .T.
	
	   For ny := 1 TO Len(aFilHead)
			nPos := Ascan(aCampos, StrTran(aFilHead[ny][2],"XK2_","AK2_"))
			If nPos > 0
				ADEL(aCampos, nPos)
			EndIf
	   Next
	   aSize(aCampos, Len(aCampos)-Len(aFilHead))
	
		aFixos := {}
		For ny := 1 TO Len(aFilHead)
			cCpo := "M->"+StrTran(aFilHead[ny][2], "XK2_", "AK2_")
			aAdd(aFixos, {Subs(cCpo,4), &(cCpo)})
	   	Next
	   
	   	aHeaderAK2:={}
		PcoAK2MontHead(aPeriodo, aHeaderAK2, aFilHead, aCampos)
		
		aColsAK2 := {}
		PcoGetDados(oGd, oFolder, lVisual, aHeaderAK2, aColsAK2)
	   	Processa({|| PcoCar_AcolsAK2(oGd, aHeaderAK2, aColsAK2, aFilHead, aHeaderFil, oGd[2]:aCols)},'Carregando dados')
	Else
		//colocar os campos na grade dos itens orcamentarios
		If Aviso(STR0302, STR0374, {STR0304, STR0305}, 2)==1 //"Atencao"###"Nao digitado nenhum campo para selecao - Entrar em modo de <Inclusao> ?"###"Sim"###"Nao"
			lRet := .T.
			aHeaderAK2:={}
			PcoAK2MontHead(aPeriodo, aHeaderAK2, aFilHead, aCampos)
			aColsAK2 := {}
			PcoAtlz_AK2aCols(aColsAK2, aHeaderAK2)
			PcoGetDados(oGd, oFolder, lVisual, aHeaderAK2, aColsAK2)
			If aScan(oGD[1]:aHeader,{|x| AllTrim(x[2])=="AK2_CO"}) > 0
				//somente podera digitar a conta orcamentaria se for inclusao de itens
				oGD[1]:AddAction("AK2_CO",{||Iif( Empty(aRecAK2) .Or. oGD[1]:nAt > Len(aRecAK2), PcoDig_CO(oGd, .T., lVisual),(Aviso(STR0302,STR0597,{"Ok"}),M->AK2_CO))})  //"Conta Orcamentaria nao pode ser alterada, em virtude de itens vinculados a conta."
			EndIf
		EndIf
	EndIf
	
	If lRet
	
		//nao deixa editar mais a grade de selecao apos fixar
		oGD[2]:lInsert := .F.
		oGD[2]:lUpdate := .F.
		oGD[2]:lDelete := .F.
	
		oCopia:bWhen := {||.T.}
		oCola:bWhen := {||.T.}
		If lVisual
			oMarca:bWhen := {||.F.}
		Else
			oMarca:bWhen := {||.T.}
		EndIf	
		oEdit:bWhen := {||.T.}
		oWrite:bWhen := {||.F.}
		//oFormula:bWhen := {||.T.}
		oFormula:refresh()
		
		//desabilita o proprio botao ao ser pressionado
		oAtua_Acols:bWhen := {|| .F. } 
		
		//joga foco para outro objeto para provocar refresh de tela
		oFormZe1:SetFocus()
		oGd[1]:oBrowse:refresh()
		oGd[1]:oBrowse:SetFocus()
	
	
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAtlz_FilaCols(aColsFil, aHeaderFil)
Local ny

aadd(aColsFil,Array(Len(aHeaderFil)+1))
For ny := 1 to Len(aHeaderFil)
	aColsFil[1][ny] := aHeaderFil[ny][12]  //X3_RELACAO
Next ny
aColsFil[1][Len(aHeaderFil)+1] := .F.

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAtlz_AK2aCols(aColsAK2, aHeaderAK2)
Local ny
Local aAuxHeader

aadd(aColsAK2,Array(Len(aHeaderAK2)+1))
For ny := 1 to Len(aHeaderAK2)
	If AllTrim(aHeaderAK2[ny][2])=="AK2_ID"
		aColsAK2[1][ny] := PadR("*", Len(AK2->AK2_ID)) //StrZero(1,LEN(AK2->AK2_ID))
	ElseIf AllTrim(aHeaderAK2[ny][2])=="AK2_VAL"
		//inicializa todos os periodos orcamentarios com CriaVar()
		aColsAK2[1][nY] := PcoPlanCel(CriaVar(aHeaderAK2[ny][2]))
	Else
		aColsAK2[1][ny] := CriaVar(aHeaderAK2[ny][2])
	EndIf
Next ny

aAuxHeader := aClone(aHeaderAK2)
aColsAK2[1][COL_MARK] := BMP_OFF
aColsAK2[1][COL_EDIT] := BMP_INCL
aColsAK2[1][COL_COPY] := BMP_OFF
aColsAK2[1][COL_COLA] := BMP_OFF
aColsAK2[1][Len(aHeaderAK2)+1] := .F.

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAK2MontHead(aPeriodo, aHeaderAK2, aHeaderFil, aCposFixos)
Local nX
Local aTitCpo, aCpoVirt
Local aVirtCpo:={ 	PadR("AK2_MARK"	, Len(SX3->X3_CAMPO)), ;
					PadR("AK2_ALTER", Len(SX3->X3_CAMPO)), ;
					PadR("AK2_COPIA", Len(SX3->X3_CAMPO)), ;
					PadR("AK2_COLA"	, Len(SX3->X3_CAMPO)), ;
					PadR("AK2_FANTS", Len(SX3->X3_CAMPO))}

Local cFiller := Space( 1 )    // TGXEBL

DEFAULT aHeaderFil := {}
DEFAULT aCposFixos := {}

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader do AK2                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(2)
	aTitCpo := {"",""}
	aCpoVirt:={"AK2_MARK","AK2_ALTER"}
	
	For nX := 1 TO Len(aCpoVirt)
		dbSeek(aCpoVirt[nX])
		AADD(aHeaderAK2,{ aTitCpo[nX],;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							""/*SX3->X3_VALID*/,;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_F3,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							""/*SX3->X3_WHEN*/})
	Next

	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek("AK2")
	While !EOF() .And. (x3_arquivo == "AK2")
		
		nPos := Ascan(aHeaderFil, {|aVal| Alltrim(aVal[2]) == StrTran(Alltrim(SX3->X3_CAMPO), "AK2_", "XK2_")})
      	                                                                     
      	If X3Uso(x3_usado) .And. Alltrim(X3_TIPO) != "M" .And. Ascan(aVirtCpo, SX3->X3_CAMPO )==0
			IF (cNivel >= x3_nivel .And. nPos == 0) .OR. Ascan(aCposFixos, Alltrim(SX3->X3_CAMPO)) > 0
				If AllTrim(X3_CAMPO) = "AK2_CHAVE" 
					AADD(aHeaderAK2,{ 	TRIM(x3titulo()),;
										SX3->X3_CAMPO,;
										SX3->X3_PICTURE,;
										0,;
										SX3->X3_DECIMAL,;
										SX3->X3_VALID,;
										SX3->X3_USADO,;
										SX3->X3_TIPO,;
										SX3->X3_F3,;
										SX3->X3_CONTEXT,;
										SX3->X3_CBOX,;
										SX3->X3_RELACAO,;
										SX3->X3_WHEN})
				Else
						AADD(aHeaderAK2,{ 	TRIM(x3titulo()),;
										SX3->X3_CAMPO,;
										SX3->X3_PICTURE,;
										SX3->X3_TAMANHO,;
										SX3->X3_DECIMAL,;
										"PCOChk_NewAcesso(oGD, oGD[1]:nAt, '"+SX3->X3_CAMPO+"','"+cRevisa+"',.T.)"+If(!Empty(SX3->X3_VALID),".And.("+SX3->X3_VALID+")",""),;
										SX3->X3_USADO,;
										SX3->X3_TIPO,;
										SX3->X3_F3,;
										SX3->X3_CONTEXT,;
										SX3->X3_CBOX,;
										SX3->X3_RELACAO,;
										If(Alltrim(SX3->X3_CAMPO) != "AK2_CO", "PCOChk_NewAcesso(oGD, oGD[1]:nAt, '"+SX3->X3_CAMPO+"','"+cRevisa+"',.F.)"+If(!Empty(SX3->X3_WHEN),".And.("+SX3->X3_WHEN+")",""), SX3->X3_WHEN)})
				
				EndIf
			Endif
		EndIf
		dbSkip()
		
	End
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader do AK2                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("AK2_VAL")

	For nX := 1 TO Len(aPeriodo)
		AADD(aHeaderAK2,{ aPeriodo[nX],;
							SX3->X3_CAMPO,;
							cFiller,;  // SX3->X3_PICTURE,; - TGXEBL
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							"PCOChk_NewAcesso(oGD, oGD[1]:nAt, '"+SX3->X3_CAMPO+"','"+cRevisa+"',.T.)"+If(!Empty(SX3->X3_VALID),".And.("+SX3->X3_VALID+")",""),;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_F3,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							"PCOBlqRMes(oGD[1],'"+cRevisa+"').And.PCOChk_NewAcesso(oGD, oGD[1]:nAt, '"+SX3->X3_CAMPO+"','"+cRevisa+"',.F.)"+If(!Empty(SX3->X3_WHEN),".And.("+SX3->X3_WHEN+")","")})
	Next

	aTitCpo := {"","",""}
	aCpoVirt:={"AK2_COPIA","AK2_COLA", "AK2_FANTS"}
	For nX := 1 TO Len(aCpoVirt)
		dbSeek(aCpoVirt[nX])
		AADD(aHeaderAK2,{ aTitCpo[nX],;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							""/*SX3->X3_VALID*/,;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_F3,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							If(nX!=3,"",.F.)/*SX3->X3_WHEN*/})
	Next

	dbSelectArea("SX3")
	dbSetOrder(1)

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoGetDados(oGd, oFolder, lVisual, aHeaderAK2, aColsAK2)
Local aArea := GetArea()
Local aAreaSX3 := SX3->(GetArea())

If aScan(aHeaderAK2,{|x| AllTrim(x[2])=="AK2_CO"}) > 0
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("AK2_CO")
	RecLock("SX3", .F.)
	SX3->X3_VISUAL := ""
	MsUnLock()
	dbSetOrder(1)
	RestArea(aArea)
EndIf

oGD[1]:=MsNewGetDados():New(2,2,2,2,,"PcoxGD1LinOK","PcoxGD1TudOK",/*"+AK2_ID"*/,/*aalter*/,2,400,/*fieldok*/,/*superdel*/,/*delok*/,oFolder,aHeaderAK2,aColsAK2)
oGD[1]:AddAction("AK2_VAL",{||PcoPlanEdt()})
oGD[1]:AddAction("AK2_IDENT",{||PcoIdentF3("AK2", nMvPar)})
oGD[1]:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT
oGD[1]:oBrowse:bGotFocus := {||Eval(oGD[1]:oBrowse:bChange),oForm_Get:Hide(),If(lVisual, (oCopia:bWhen:={||.F.},oCola:bWhen:={||.F.},oEdit:bWhen:={||.F.},oWrite:bWhen:={||.F.}), Nil)}
oGD[1]:oBrowse:bChange:= {|| PcoPosicAK3(oGd, "AK2_CO"), /*oFormula:bWhen := {||.F.}, */PcoEditCell(.F.)}
oGd[1]:oBrowse:blDblClick:={|| If(Eval(oMarca:bWhen), If(oGd[1]:oBrowse:nColPos == 1, Eval(oMarca:bAction), PcoEditCell(.T.)), Nil) }

If aScan(oGD[1]:aHeader,{|x| AllTrim(x[2])=="AK2_CO"}) > 0
	//somente podera digitar a conta orcamentaria se for inclusao de itens
	oGD[1]:AddAction("AK2_CO",{||If( Empty(aRecAK2) .Or. oGD[1]:nAt > Len(aRecAK2), PcoDig_CO(oGd, .T., lVisual), (Aviso(STR0302,STR0597,{"Ok"}),M->AK2_CO))})  //"Conta Orcamentaria nao pode ser alterada, em virtude de itens vinculados a conta."
EndIf

If ! lVisual
	oGD[1]:lInsert := .T.
EndIf

If aScan(aHeaderAK2,{|x| AllTrim(x[2])=="AK2_CO"}) > 0
	dbSelectArea("SX3")
	dbSetOrder(2)
	dbSeek("AK2_CO")
	RecLock("SX3", .F.)
	SX3->X3_VISUAL := "V"
	MsUnLock()
	dbSetOrder(1)
	RestArea(aArea)
EndIf

RestArea(aArea)
RestArea(aAreaSX3)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoCar_AcolsAK2(oGd, aHeaderAK2, aColsAK2, aFilHead, aHeaderFil, aColsFil)
Local nY,nX,nZ
Local aAuxArea	:= {}
Local aArea		:= GetArea()
Local nHeadItem	:= aScan(oGD[1]:aHeader,{|x| AllTrim(x[2])=="AK2_ID"})
Local nHeadCtaOrc	:= aScan(oGD[1]:aHeader,{|x| AllTrim(x[2])=="AK2_CO"})
Local aAreaAK3 := AK3->(GetArea())
Local nOrdem, bSeek, bWhile, bFiltro
Local nPosCO, nPosClasse, nPosOper, nPosCC, nPosItCtb, nPosClVlr  

Local lContinua := .F.
Local aPeriodos	:=	PcoRetPer()
Local aAuxHeader := aClone(oGd[1]:aHeader)
Local aAc		:=	{{},{},{},{},{},{}}
Local nAcessos	:=0
Local nPosAc	:=0
Local cGroup 	:=""
Local cCoCabec 	:= ""  

Local nPosUniOrc
Local aNPosEnts := {}
Local nQtd        

aRecAK2 		:= {}

oGD[1]:aCols 	:= {}
aFormula 		:= {}   

// Verifica a quantidade de entidades contabeis
If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf

cWhere := "" 

For nX:= 1 To Len(aHeaderFil) 
	If !Empty(aColsFil[1,nX])
		Do Case
			Case aHeaderFild[nX,2] == "XK2_CO" .And. !Empty(aColsFil[1,nX])
				cWhere	+=	" AND AK2_CO = '"+aColsFil[1,nX]+"' "
				cCOCabec := aColsFil[1,nX]
			Case aHeaderFild[nX,2] == "XK2_CLASSE" .And. !Empty(aColsFil[1,nX])
				cWhere	+=	" AND AK2_CLASSE = '"+aColsFil[1,nX]+"' "
			Case aHeaderFild[nX,2] == "XK2_OPER" .And. !Empty(aColsFil[1,nX])
				cWhere	+=	" AND AK2_OPER = '"+aColsFil[1,nX]+"' "
			Case aHeaderFild[nX,2] == "XK2_CC" .And. !Empty(aColsFil[1,nX])
				cWhere	+=	" AND AK2_CC = '"+aColsFil[1,nX]+"' "
			Case aHeaderFild[nX,2] == "XK2_ITCTB" .And. !Empty(aColsFil[1,nX])
				cWhere	+=	" AND AK2_ITCTB = '"+aColsFil[1,nX]+"' "
			Case aHeaderFild[nX,2] == "XK2_CLVLR" .And. !Empty(aColsFil[1,nX])
				cWhere	+=	" AND AK2_CLVLR = '"+aColsFil[1,nX]+"' " 
			// Verifica Unidade Orcamentaria
			Case AK2->(FieldPos("AK2_UNIORC")) >  0 .And. aHeaderFild[nX,2] == "XK2_UNIORC" .And. !Empty(aColsFil[1,nX])
				cWhere	+=	" AND AK2_UNIORC = '"+aColsFil[1,nX]+"' " 
			// Verifica as novas entidades
			Case nQtdEntid > 4 .And. !Empty(aColsFil[1,nX]) 
				For nQtd := 5 To nQtdEntid 
					If (aHeaderFild[nX,2] == "XK2_ENT"+STRZERO(nQtd,2))
						cWhere	+=	" AND AK2_ENT"+STRZERO(nQtd,2)+" = '"+aColsFil[1,nX]+"' "
					EndIf
				Next
		EndCase		
	Endif	
Next

cGroup	:=	'SQ.AK2_CO,SQ.AK2_ID '
dbSelectArea("AK3")
dbSetOrder(1)

dbSelectArea("AK2")
//dbSetOrder(nOrdem)                                         
If !Empty(cCoCabec)
	cOrder	:=	"AK2_ID "
Else
	cOrder	:=	"AK2_CO,AK2_ID,AK2_CLASSE,AK2_OPER,AK2_CC,AK2_ITCTB,AK2_CLVLR "
Endif
If Alltrim(Upper(TcGetDB())) == "INFORMIX"
	cQuery	:=	""
Else	   							
	cQuery	:=	MontaQryAK2(cRevisa,  ,cWhere,cGroup, cOrder)
EndIf	
If !Empty(cQuery)
	lQueryAK2	:=	.T.
	If Select("QRYAK2") > 0
		DbSelectArea("QRYAK2")
		DbCloseArea()         
		DbSelectArea("AK2")
	Endif	
	PmsIncProc(.T.)
	cAliasAK2	:=	"QRYAK2"                                                  
  	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYAK2", .F., .F. )
	PmsIncProc(.T.)
   
  	aStrAK2	:=	AK2->(DbStruct())
	For ny := 1 to Len(aStrAK2)
		If aStrAK2[nY,2] <> "C"
			TcSetField("QRYAK2",aStrAK2[nY,1],aStrAK2[nY,2] ,aStrAK2[nY,3] ,aStrAK2[nY,4] )
		Endif      
	Next        

	QRYAK2->(DbGoTop())     
	While QRYAK2->(!Eof())                       
		
		PmsIncProc(.T.)
		lContinua := .T.
		//posicionar em AK3
		AK3->(dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+QRYAK2->AK2_CO))
		nPosAc := 0		
		lContinua := .T.
		For nAcessos := 1 To 5
			If lContinua
				Do Case
				Case nAcessos == 1
					nPosAc:= Ascan(aAc[1],{|x| QRYAK2->AK2_CO == x[1]})
				Case nAcessos == 2
					nPosAc:= Ascan(aAc[2],{|x| QRYAK2->AK2_CO+QRYAK2->AK2_CC == x[1]})
				Case nAcessos == 3
					nPosAc:= Ascan(aAc[3],{|x| QRYAK2->AK2_CO+QRYAK2->AK2_ITCTB == x[1]})
				Case nAcessos == 4
					nPosAc:= Ascan(aAc[4],{|x| QRYAK2->AK2_CO+QRYAK2->AK2_CLVLR == x[1]})
				Case nAcessos == 5
					nPosAc:= Ascan(aAc[5],{|x| AK3->(Recno()) == x[1]})
				Case nAcessos == 6
					nPosAc:= Ascan(aAc[6],{|x| AK3->(Recno()) == x[1]})
				EndCase
				//Verifica se tem acesso aos itens da conta
				If nPosAc > 0 
					If !aAc[nAcessos,nPosAc,2] 
						/*
						DbSelectArea(cAliasAK2)
						dbSkip()
						Loop
						*/
						lContinua := .F.
						Exit
					Endif
				Else
					Do Case
					Case nAcessos == 1
						lContinua	:=	PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,2,"ITENS",cRevisa) 
						aadd(aAc[1],{QRYAK2->AK2_CO,lContinua})
					Case nAcessos == 2
						lContinua	:=	PcoCC_User(AK1->AK1_CODIGO,QRYAK2->AK2_CO,AK3->AK3_PAI,2,"CCUSTO",cRevisa,QRYAK2->AK2_CC) 
						aadd(aAc[2],{QRYAK2->AK2_CO+QRYAK2->AK2_CC,lContinua})
					Case nAcessos == 3
						lContinua	:=	PcoIC_User(AK1->AK1_CODIGO,QRYAK2->AK2_CO,AK3->AK3_PAI,2,"ITMCTB",cRevisa,QRYAK2->AK2_ITCTB)
						aadd(aAc[3],{QRYAK2->AK2_CO+QRYAK2->AK2_ITCTB,lContinua})
					Case nAcessos == 4
						lContinua	:=	PcoCV_User(AK1->AK1_CODIGO,QRYAK2->AK2_CO,AK3->AK3_PAI,2,"CLAVLR",cRevisa,QRYAK2->AK2_CLVLR)
						aadd(aAc[4],{QRYAK2->AK2_CO+QRYAK2->AK2_CLVLR,lContinua})
					Case nAcessos == 5
						lContinua	:=	Pco_ChkEntd(AK1->AK1_CODIGO,cRevisa,QRYAK2->AK2_CO,AK3->AK3_PAI,2,AK3->(Recno()))
						aadd(aAc[5],{AK3->(Recno()),lContinua})
					Case nAcessos == 6 .And. lRevisao
						lContinua	:=	PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,2,"REVISA",cVersao)
						aadd(aAc[6],{AK3->(Recno()),lContinua})
					EndCase
				Endif
		   EndIf
		Next
		If lContinua                                                                
			nPosIt	:= 0 //aScan(oGD[1]:aCols,{|x| x[nHeadItem] == (cAliasAK2)->AK2_ID})
			//Isto so acontecera em ambiente sem Query, por isso nao é neessaria a validacao
			If nPosIt > 0
				nPosHead := aScan(oGD[1]:aHeader,{|x| CTOD(Substr(x[1],1,10))==(cAliasAK2)->AK2_PERIOD})
				If nPosHead > 0
					oGD[1]:aCols[nPosIt,nPosHead] := PcoPlanCel((cAliasAK2)->AK2_VALOR,(cAliasAK2)->AK2_CLASSE)
					If (nPos := Ascan(aFormula, {|aVal|aVal[1]==nPosIt .And. ;
										aVal[2]==Alltrim(oGD[1]:aHeader[nPosHead,1])})) == 0
				   		aAdd(aFormula, {nPosIt, Alltrim(oGD[1]:aHeader[nPosHead,1]), (cAliasAK2)->AK2_FORMUL})
				    EndIf
				EndIf
			Else                 
				aADD(oGD[1]:aCols,Array(Len(oGD[1]:aHeader)+1))
				oGD[1]:aCols[Len(oGD[1]:aCols),Len(oGD[1]:aHeader)+1] := .F.
				For ny := 1 to Len(oGD[1]:aHeader)
					Do Case
						Case AllTrim(oGD[1]:aHeader[ny,2])=="AK2_VAL"
							If lQueryAK2
								nPosHead := aScan(oGD[1]:aHeader,{|x| CTOD(Substr(x[1],1,10))==(cAliasAK2)->AK2_PERIOD})
								For nZ	:=	1	To Len(aPeriodos)
									nPosHead := aScan(oGD[1]:aHeader,{|x| x[1]==aPeriodos[nZ]})
									If nPosHead > 0
										oGD[1]:aCols[Len(oGD[1]:aCols),nPosHead] := PcoPlanCel(&("P"+StrZero(nZ,2)),	(cAliasAK2)->AK2_CLASSE)
									EndIf
								Next              
							Else
								nPosHead := aScan(oGD[1]:aHeader,{|x| CTOD(Substr(x[1],1,10))==	(cAliasAK2)->AK2_PERIOD})
								If nPosHead > 0
									oGD[1]:aCols[Len(oGD[1]:aCols),nPosHead] := PcoPlanCel(	(cAliasAK2)->AK2_VALOR,	(cAliasAK2)->AK2_CLASSE)
									If (nPos := Ascan(aFormula, {|aVal|aVal[1]==Len(oGD[1]:aCols) .And. ;
																		aVal[2]==Alltrim(oGD[1]:aHeader[nPosHead,1])})) == 0
										aAdd(aFormula, {Len(oGD[1]:aCols), Alltrim(oGD[1]:aHeader[nPosHead,1]), 	(cAliasAK2)->AK2_FORMUL})
								    EndIf
								EndIf
							Endif
							//inicializa todos os periodos orcamentarios com CriaVar()
							//caso esteja preenchida, passa classe como parametro para montar o formato dos valores
							If oGD[1]:aCols[Len(oGD[1]:aCols),nY] == Nil
								If Empty( oGD[1]:aCols[Len(oGD[1]:aCols),nPosClasse] )
									oGD[1]:aCols[Len(oGD[1]:aCols),nY] := PcoPlanCel(CriaVar(oGD[1]:aHeader[ny,2]))
								Else
									oGD[1]:aCols[Len(oGD[1]:aCols),nY] := PcoPlanCel(CriaVar(oGD[1]:aHeader[ny,2]),oGD[1]:aCols[Len(oGD[1]:aCols),nPosClasse])
								EndIf
							Endif
						Case AllTrim(oGD[1]:aHeader[ny,2])=="AK2_IDENT" 
							If !Empty(	(cAliasAK2)->AK2_CHAVE )
								aAuxArea := GetArea()                
								PcoPosAK6((cAliasAK2)->AK2_CLASSE)
								If !Empty(AK6->AK6_VISUAL)
									dbSelectArea(Substr(	(cAliasAK2)->AK2_CHAVE,1,3))
									dbSetOrder(If(!Empty(Substr(	(cAliasAK2)->AK2_CHAVE,4,2)), Val(Substr(	(cAliasAK2)->AK2_CHAVE,4,2)), 1))
									dbSeek(Substr(	(cAliasAK2)->AK2_CHAVE,6,Len(	(cAliasAK2)->AK2_CHAVE)))
									oGD[1]:aCols[Len(oGD[1]:aCols),ny] := &(AK6->AK6_VISUAL)
								EndIf
								RestArea(aAuxArea)
							EndIf
						Case AllTrim(oGD[1]:aHeader[ny,2])=="AK2_DESCLA" 
							aAuxArea := GetArea()
							If PcoPosAK6((cAliasAK2)->AK2_CLASSE )
								oGD[1]:aCols[Len(oGD[1]:aCols),ny] := AK6->AK6_DESCRI
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(oGD[1]:aHeader[ny,2])=="AK2_UM"
							aAuxArea := GetArea()
							PcoPosAK6((cAliasAK2)->AK2_CLASSE)
							If !Empty(AK6->AK6_UM)
								If !Empty(	(cAliasAK2)->AK2_CHAVE)
									dbSelectArea(Substr(	(cAliasAK2)->AK2_CHAVE,1,3))
									dbSetOrder(Val(Substr(	(cAliasAK2)->AK2_CHAVE,4,2)))
									MsSeek(Substr(	(cAliasAK2)->AK2_CHAVE,6,Len(	(cAliasAK2)->AK2_CHAVE)))
								EndIf
								oGD[1]:aCols[Len(oGD[1]:aCols),ny] := &(AK6->AK6_UM)
							EndIf
							RestArea(aAuxArea)						
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_DESCCO"
							AK5->(dbSetOrder(1))
							If AK5->(dbSeek(xFilial()+(cAliasAK2)->AK2_CO))
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := AK5->AK5_DESCRI
							EndIf	
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_DESCCC"
							CTT->(dbSetOrder(1))
							If CTT->(dbSeek(xFilial()+(cAliasAK2)->AK2_CC))
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := CTT->CTT_DESC01
							EndIf	
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_DESCIT"
							CTD->(dbSetOrder(1))
							If CTD->(dbSeek(xFilial()+(cAliasAK2)->AK2_ITCTB))
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := CTD->CTD_DESC01
							EndIf	
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_DESCCL"
							CTH->(dbSetOrder(1))
							If CTH->(dbSeek(xFilial()+(cAliasAK2)->AK2_CLVLR))
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := CTH->CTH_DESC01
							EndIf	
						OtherWise
							If ( oGD[1]:aHeader[ny,10] != "V") 
								oGD[1]:aCols[Len(oGD[1]:aCols),ny] := (cAliasAK2)->(&(oGD[1]:aHeader[ny,2]))
							EndIf   						
					EndCase
				Next
				//Carregar as formulas
				If lQueryAK2
		   			cQuery	:=	" SELECT AK2_FORMUL, AK2_PERIOD FROM "+RetSqlName('AK2')+" AK2 "
			   		cQuery	+=	" WHERE AK2_FILIAL='"+xFilial('AK2')+"' AND AK2_ORCAME='"+QRYAK2->AK2_ORCAME+"' "  
			   		cQuery	+=	" AND AK2_VERSAO='"+ QRYAK2->AK2_VERSAO +"' AND AK2_CO='"+ QRYAK2->AK2_CO +"' AND AK2_ID = '"+QRYAK2->AK2_ID+"' "
			   		cQuery	+=	" AND AK2_FORMUL <> '"+Space(Len(AK2->AK2_FORMUL))+"'  "
		   			cQuery	+=	" AND D_E_L_E_T_= ' ' "
   					cQuery	:=	ChangeQuery(cQuery)
	  				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
					While !EOF()
						nPosHead := aScan(oGD[1]:aHeader,{|x| Dtos(CTOD(Substr(x[1],1,10)))==QRYTRB->AK2_PERIOD})
						If nPosHead	>	0
							If (nPos := Ascan(aFormula, {|aVal| aVal[1] == Len(oGD[1]:aCols) .And. ;
																aVal[2]==Alltrim(oGD[1]:aHeader[nPosHead,1])})) == 0
								aAdd(aFormula, {Len(oGD[1]:aCols), Alltrim(oGd[1]:aHeader[nPosHead,1]), 	QRYTRB->AK2_FORMUL})
							Endif
						EndIf
						DbSkip()
					Enddo      
					DbCloseArea()
				Endif
				oGD[1]:aCols[Len(oGD[1]:aCols)][COL_MARK] := BMP_OFF//"LBNO"
				oGD[1]:aCols[Len(oGD[1]:aCols)][COL_EDIT] := BMP_BRANCO//"LBNO"
				oGD[1]:aCols[Len(oGD[1]:aCols)][COL_COPY] := BMP_OFF//"LBNO"
				oGD[1]:aCols[Len(oGD[1]:aCols)][COL_COLA] := BMP_OFF//"LBNO"
				aAdd(aRecAK2, { Len(oGD[1]:aCols), {}, QRYAK2->(AK2_CO+AK2_ID) } )
			EndIf
		Endif
		DbSelectArea(cAliasAK2)
		dbSkip()
	Enddo
Else
	lQueryAK2	:=	.F.
	//Monta Ordem, Seek, While, Filtro
	If aFilHead[1][2] == "XK2_CO"
	   nPosCO := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_CO"})
		nOrdem := 5
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosCO]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CO == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_CO", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_CLASSE"
	   nPosClasse := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_CLASSE"})
		nOrdem := 6
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosClasse]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CLASSE == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_CLASSE", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_OPER"
	   nPosOper := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_OPER"})
		nOrdem := 7
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosOper]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_OPER == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_OPER", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_CC"
	   nPosCC := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_CC"})
		nOrdem := 8
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosCC]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CC == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_CC", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_ITCTB"
	   nPosItCtb := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_ITCTB"})
		nOrdem := 9
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosItCtb]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_ITCTB == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_ITCTB", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_CLVLR"
	   nPosClVlr := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_CLVLR"})
		nOrdem := 10
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosClVlr]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CLVLR == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_CLVLR", aFilHead, aHeaderFil, aColsFil)
	EndIf						
	
	//Monta Ordem, Seek, While, Filtro
	If aFilHead[1][2] == "XK2_CO"
	   nPosCO := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_CO"})
		nOrdem := 5
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosCO]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CO == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_CO", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_CLASSE"
	   nPosClasse := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_CLASSE"})
		nOrdem := 6
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosClasse]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CLASSE == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_CLASSE", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_OPER"
	   nPosOper := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_OPER"})
		nOrdem := 7
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosOper]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_OPER == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_OPER", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_CC"
	   nPosCC := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_CC"})
		nOrdem := 8
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosCC]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CC == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_CC", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_ITCTB"
	   nPosItCtb := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_ITCTB"})
		nOrdem := 9
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosItCtb]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_ITCTB == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_ITCTB", aFilHead, aHeaderFil, aColsFil)						
	
	ElseIf aFilHead[1][2] == "XK2_CLVLR"
	   nPosClVlr := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_CLVLR"})
		nOrdem := 10
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosClVlr]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CLVLR == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_CLVLR", aFilHead, aHeaderFil, aColsFil)	
		
	ElseIf AK2->(FieldPos("AK2_UNIORC")) >  0 .And. aFilHead[1][2] == "XK2_UNIORC"   // Verifica Unidade Orcamentaria
	   nPosUniOrc := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_UNIORC"})
		nOrdem := 11
		bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][nPosUniOrc]}
		bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_UNIORC == ;
							Eval(bSeek))}
		bFiltro := PcoMontaFiltro("XK2_UNIORC", aFilHead, aHeaderFil, aColsFil)					
	
	ElseIf nQtdEntid > 4  // Verifica novas entidades contabeis 
		nOrdem := 12
		aNPosEnts := Array(nQtdEntid)
		For nQtd := 5 To nQtdEntid 
			If aFilHead[1][2] == "XK2_ENT"+STRZERO(nQtd,2) 
				aNPosEnts[nQtd] := aScan(aHeaderFil,{|x| AllTrim(x[2])=="XK2_ENT"+STRZERO(nQtd,2)})
				
				bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+oGd[2]:aCols[1][aNPosEnts[nQtd]]}
				bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+FieldGet(AK2->(FieldPos("XK2_ENT"+STRZERO(nQtd,2)))) == ;
									Eval(bSeek))}
				bFiltro := PcoMontaFiltro("XK2_ENT"+STRZERO(nQtd,2), aFilHead, aHeaderFil, aColsFil)	
			EndIf 
			nOrdem++
		Next
	
	EndIf

	dbSelectArea("AK3")
	dbSetOrder(1)
	
	dbSelectArea("AK2")
	dbSetOrder(nOrdem)
	If dbSeek(Eval(bSeek))
		While AK2->(!Eof() .And. Eval(bWhile))
			lContinua := Eval(bFiltro)
			If lContinua
				//posicionar em AK3
				AK3->(dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+AK2->AK2_CO))
				
				If 	! PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,2,"ITENS",cRevisa) .OR. ;
					! PcoCC_User(AK1->AK1_CODIGO,AK2->AK2_CO,AK3->AK3_PAI,2,"CCUSTO",cRevisa,AK2->AK2_CC) .OR. ;
					! PcoIC_User(AK1->AK1_CODIGO,AK2->AK2_CO,AK3->AK3_PAI,2,"ITMCTB",cRevisa,AK2->AK2_ITCTB) .OR. ;
					! PcoCV_User(AK1->AK1_CODIGO,AK2->AK2_CO,AK3->AK3_PAI,2,"CLAVLR",cRevisa,AK2->AK2_CLVLR) .OR. ;
					! Pco_ChkEntd(AK1->AK1_CODIGO,cRevisa,AK2->AK2_CO,AK3->AK3_PAI,2,AK3->(Recno()))  .Or. ;
					! PcoUserEnts()
					lContinua := .F.
				EndIf

		   EndIf
		   If ! lContinua
			   AK2->(dbSkip())
			   Loop
			EndIf
			If nHeadCtaOrc > 0
				nPosIt	:= aScan(oGD[1]:aCols,{|x| x[nHeadItem]+x[nHeadCtaOrc] == AK2->AK2_ID+AK2->AK2_CO})
			Else
				nPosIt	:= aScan(oGD[1]:aCols,{|x| x[nHeadItem] == AK2->AK2_ID})
			EndIf	
			If nPosIt > 0
				nPosHead := aScan(oGD[1]:aHeader,{|x| CTOD(Substr(x[1],1,10))==AK2->AK2_PERIOD})
				If nPosHead > 0
					oGD[1]:aCols[nPosIt][nPosHead] := PcoPlanCel(AK2->AK2_VALOR,AK2->AK2_CLASSE)
					If (nPos := Ascan(aFormula, {|aVal|aVal[1]==nPosIt .And. ;
										aVal[2]==Alltrim(oGD[1]:aHeader[nPosHead][1])})) == 0
				   		aAdd(aFormula, {nPosIt, Alltrim(oGd[1]:aHeader[nPosHead][1]), AK2->AK2_FORMUL})
				    EndIf
				EndIf
				aAdd(aRecAK2[nPosIt, 2], AK2->(Recno()))
			Else
				aADD(oGD[1]:aCols,Array(Len(oGD[1]:aHeader)+1))
				oGD[1]:aCols[Len(oGD[1]:aCols)][Len(oGD[1]:aHeader)+1] := .F.
			
				For ny := 1 to Len(oGD[1]:aHeader)
					Do Case
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_VAL"
							//inicializa todos os periodos orcamentarios com CriaVar()
							oGD[1]:aCols[Len(oGD[1]:aCols)][nY] := PcoPlanCel(CriaVar(oGD[1]:aHeader[ny][2]))
	                        //depois atribue o valor que estiver na base de dados
							nPosHead := aScan(oGD[1]:aHeader,{|x| CTOD(Substr(x[1],1,10))==AK2->AK2_PERIOD})
							If nPosHead > 0
								oGD[1]:aCols[Len(oGD[1]:aCols)][nPosHead] := PcoPlanCel(AK2->AK2_VALOR,AK2->AK2_CLASSE)
								If (nPos := Ascan(aFormula, {|aVal|aVal[1]==Len(oGD[1]:aCols) .And. ;
																	aVal[2]==Alltrim(oGD[1]:aHeader[nPosHead][1])})) == 0
									aAdd(aFormula, {Len(oGD[1]:aCols), Alltrim(oGd[1]:aHeader[nPosHead][1]), AK2->AK2_FORMUL})
							    EndIf
							EndIf
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_IDENT" 
							If !Empty(AK2->AK2_CHAVE)
								aAuxArea := GetArea()
								AK6->(dbSetOrder(1))
								AK6->(dbSeek(xFilial()+AK2->AK2_CLASSE))
								If !Empty(AK6->AK6_VISUAL)
									dbSelectArea(Substr(AK2->AK2_CHAVE,1,3))
									dbSetOrder(If(!Empty(Substr(AK2->AK2_CHAVE,4,2)), Val(Substr(AK2->AK2_CHAVE,4,2)), 1))
									dbSeek(Substr(AK2->AK2_CHAVE,6,Len(AK2->AK2_CHAVE)))
									oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := &(AK6->AK6_VISUAL)
								EndIf
								RestArea(aAuxArea)
							EndIf
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_DESCLA" 
							aAuxArea := GetArea()
							AK6->(dbSetOrder(1))
							If AK6->(dbSeek(xFilial()+AK2->AK2_CLASSE))
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := AK6->AK6_DESCRI
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_UM"
							AK6->(dbSetOrder(1))
							AK6->(dbSeek(xFilial()+AK2->AK2_CLASSE))
							aAuxArea := GetArea()
							If !Empty(AK6->AK6_UM)
								If !Empty(AK2->AK2_CHAVE)
									dbSelectArea(Substr(AK2->AK2_CHAVE,1,3))
									dbSetOrder(Val(Substr(AK2->AK2_CHAVE,4,2)))
									dbSeek(Substr(AK2->AK2_CHAVE,6,Len(AK2->AK2_CHAVE)))
								EndIf
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := &(AK6->AK6_UM)
							EndIf
							RestArea(aAuxArea)						
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_DESCCO"
							aAuxArea := GetArea()
							AK5->(dbSetOrder(1))
							If AK5->(dbSeek(xFilial()+AK2->AK2_CO))
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := AK5->AK5_DESCRI
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_DESCCC"
							aAuxArea := GetArea()
							CTT->(dbSetOrder(1))
							If CTT->(dbSeek(xFilial()+AK2->AK2_CC))
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := CTT->CTT_DESC01
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_DESCIT"
							aAuxArea := GetArea()
							CTD->(dbSetOrder(1))
							If CTD->(dbSeek(xFilial()+AK2->AK2_ITCTB))
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := CTD->CTD_DESC01
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(oGD[1]:aHeader[ny][2])=="AK2_DESCCL"
							aAuxArea := GetArea()
							CTH->(dbSetOrder(1))
							If CTH->(dbSeek(xFilial()+AK2->AK2_CLVLR))
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := CTH->CTH_DESC01
							EndIf	
							RestArea(aAuxArea)
						OtherWise
							If ( oGD[1]:aHeader[ny][10] != "V") 
								oGD[1]:aCols[Len(oGD[1]:aCols)][ny] := FieldGet(FieldPos(oGD[1]:aHeader[ny][2]))
							EndIf   						
					EndCase
				Next
				oGD[1]:aCols[Len(oGD[1]:aCols)][COL_MARK] := BMP_OFF//"LBNO"
				oGD[1]:aCols[Len(oGD[1]:aCols)][COL_EDIT] := BMP_BRANCO//"LBNO"
				oGD[1]:aCols[Len(oGD[1]:aCols)][COL_COPY] := BMP_OFF//"LBNO"
				oGD[1]:aCols[Len(oGD[1]:aCols)][COL_COLA] := BMP_OFF//"LBNO"
				aAdd(aRecAK2, { Len(oGD[1]:aCols), {AK2->(Recno())} } )
			EndIf
			dbSkip()
		End
	EndIf
Endif	

If Empty(oGD[1]:aCols)
	aadd(oGD[1]:aCols,Array(Len(oGD[1]:aHeader)+1))
	For ny := 1 to Len(oGD[1]:aHeader)
		If AllTrim(oGD[1]:aHeader[ny][2])=="AK2_ID"
			oGD[1]:aCols[1][ny] := Padr("*", Len(AK2->AK2_ID))
		ElseIf AllTrim(oGD[1]:aHeader[ny][2])=="AK2_VAL"
			//inicializa todos os periodos orcamentarios com CriaVar()
			oGD[1]:aCols[1][nY] := PcoPlanCel(CriaVar(oGD[1]:aHeader[ny][2]))
		Else
			oGD[1]:aCols[1][ny] := CriaVar(oGD[1]:aHeader[ny][2])
		EndIf
	Next ny
	oGD[1]:aCols[1][COL_MARK] := BMP_OFF
	oGD[1]:aCols[1][COL_EDIT] := BMP_INCL
	oGD[1]:aCols[1][COL_COPY] := BMP_OFF
	oGD[1]:aCols[1][COL_COLA] := BMP_OFF
	oGD[1]:aCols[1][Len(oGD[1]:aHeader)+1] := .F.
	Eval(oEdit:bAction)
EndIf
oGD[1]:oBrowse:GoTop()  //Danilo
oGD[1]:oBrowse:Refresh()
If lQueryAK2
	DbSelectArea("QRYAK2")
	DbCloseArea()         
EndIf	
DbSelectArea("AK2")

RestArea(aAreaAK3)	
RestArea(aArea)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoMontaFiltro(cCpoChv, aFilHead, aHeaderFil, aColsFil)						
Local bFilter := {||.T.}
Local nX, nY
Local cFiltro := ""
Local nPos
Local cCampo := ""

For nX := 2 TO Len(aFilHead)

		nPos := Ascan(aHeaderFil, {|aVal| Alltrim(aVal[2]) == aFilHead[nX][2]})
		cCampo := "AK2->"+StrTran(Alltrim(aFilHead[nX][2]), "XK2_", "AK2_")
		
		If	Alltrim(cCampo) == "AK2->AK2_DESCLA" .Or. AllTrim(cCampo) == "AK2->AK2_DESCCO" .Or.;
			Alltrim(cCampo) == "AK2->AK2_DESCCC" .Or. Alltrim(cCampo) == "AK2->AK2_DESCIT" .Or.;
			Alltrim(cCampo) == "AK2->AK2_DESCCL"
			Loop
		EndIf

		cFiltro += cCampo
		cFiltro += " == "
	   cFiltro += "PadR('"+AcolsFil[1][nPos]+"', Len("+cCampo+"))"

		If nX < Len(aFilHead)
			cFiltro += " .And. "
		EndIf
		
Next

If Right(cFiltro, 7)== " .And. "
	cFiltro := Subs(cFiltro, 1, Len(cFiltro)-7)
EndIf
	
//monta o bloco para filtro
If ! Empty(cFiltro)
	bFilter := MontaBlock("{|| "+cFiltro+"  }")
EndIf

Return(bFilter)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOChk_NewAcesso(oGetDados, nLin, cCampo,cRevisa,lValid)
Local lRet := .T.
Local nPosCC, nPosIC, nPosCV,nPosItem
Local nPosId	:=	aScan( oGetDados[1]:aHeader, {|x|AllTrim(x[2])=="AK2_ID"})	// Posicao do ID
Local	nHeadCtaOrc	:= aScan(  oGetDados[1]:aHeader,{|x| AllTrim(x[2])=="AK2_CO"})
Local lIncluiLin := .F.
Local lViewModify := .F.
Local lModify := .F.
Local cChvLck := ""
Local aColAlt := {}
Local aColEsp     
Local cEnt := ""
Local aNPosEnts := {} 
Local nQtd     

AK3->(DbSetorder(1))
If nHeadCtaOrc == 0
	nHeadCtaOrc	:= aScan(oGetDados[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CO"})
	If nHeadCtaOrc > 0
		cCo	:=	oGetDados[2]:aCols[1, nHeadCtaOrc] //so existe uma linha na grade de filtro
		AK3->(DbSeek(xFilial()+AK1->AK1_CODIGO+cRevisa+cCo))
	EndIf	
Else
	AK3->(DbSeek(xFilial()+AK1->AK1_CODIGO+cRevisa+oGetDados[1]:aCols[nLin][nHeadCtaOrc]))
	cCo	:=	oGetDados[1]:aCols[nLin][nHeadCtaOrc]
Endif 

cCampo := AllTrim(cCampo)
/* Implementar para entidade e para CO */                         

If oGetDados[1]:lNewLine .And. Empty(oGetDados[1]:aCols[nLin][nPosID]) .And. ! Empty(M->AK2_CLASSE)
	oGetDados[1]:aCols[nLin][nPosID] := PadR("*", Len(AK2->AK2_ID))
	PcoPlanCl()
EndIf	

If oGetDados[1]:lNewLine
	aAdd(aLineNew, AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+oGetDados[1]:aCols[nLin][nPosID] )
EndIf

If Ascan( aLineNew, AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+oGetDados[1]:aCols[nLin][nPosID] ) > 0
	lIncluiLin := .T.
EndIf

If lIncluiLin
	lRet    := .T.
Else	
	cChvLck := AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+oGetDados[1]:aCols[nLin][nPosID]	
	lRet	:=	PcoLockAK2(cChvLck,,@lViewModify)
EndIf	

If lRet
	If  ! PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,3,"ITENS",cRevisa)
		lRet	:=	.F.	
	Endif                 
	If  lRet .And. lRevisao .And. ! PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,2,"REVISA",cRevisa)
		lRet	:=	.F.	
	EndIf
	If lRet
		If Alltrim(cCampo) != "AK2_CO" .And. Empty(M->AK2_CO)
			Aviso(STR0302, STR0375, {"Ok"}) //"Atencao"###"Nao digitado conta orcamentaria"
		Else
			lRet := .T.
			nPosCC := aScan(oGetDados[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CC"})
			
			If nPosCC > 0 .And. !Empty(oGetDados[2]:aCols[1, nPosCC])
				M->AK2_CC := oGetDados[2]:aCols[1, nPosCC]
			Else
				nPosCC := aScan(oGetDados[1]:aHeader,{|x| AllTrim(x[2])=="AK2_CC"})
				If nPosCC > 0
					If ReadVar() != "M->AK2_CC"
						M->AK2_CC := oGetDados[1]:aCols[nLin, nPosCC]
					EndIf	
				Else
					M->AK2_CC := Space(Len(AK2->AK2_CC))
				EndIf	
			EndIf
			
			nPosIC := aScan(oGetDados[2]:aHeader,{|x| AllTrim(x[2])=="XK2_ITCTB"})
			If nPosIC > 0.And. !Empty(oGetDados[2]:aCols[1, nPosIC])
				M->AK2_ITCTB := oGetDados[2]:aCols[1, nPosIC]
			Else
				nPosIC := aScan(oGetDados[1]:aHeader,{|x| AllTrim(x[2])=="AK2_ITCTB"})
				If nPosIC > 0
					If ReadVar() != "M->AK2_ITCTB"
						M->AK2_ITCTB := oGetDados[1]:aCols[nLin, nPosIC]
					EndIf	
				Else
					M->AK2_ITCTB := Space(Len(AK2->AK2_ITCTB))
				EndIf
			EndIf
			
			nPosCV := aScan(oGetDados[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CLVLR"})
			If nPosCV > 0 .And. !Empty(oGetDados[2]:aCols[1, nPosCV])
				M->AK2_CLVLR := oGetDados[2]:aCols[1, nPosCV]
			Else
				nPosCV := aScan(oGetDados[1]:aHeader,{|x| AllTrim(x[2])=="AK2_CLVLR"})
				If nPosCV > 0
					If ReadVar() != "M->AK2_CLVLR"
						M->AK2_CLVLR := oGetDados[1]:aCols[1, nPosCV]
					EndIf	
				Else
					M->AK2_CLVLR := Space(Len(AK2->AK2_CLVLR))
				EndIf	
			EndIf 

			If(AK2->(FieldPos("AK2_UNIORC")) >  0)
					nPosUni := aScan(oGetDados[2]:aHeader,{|x| AllTrim(x[2])=="XK2_UNIORC"})
				If nPosUni > 0 .And. !Empty(oGetDados[2]:aCols[1, nPosUni])
					M->AK2_UNIORC := oGetDados[2]:aCols[1, nPosUni]
				Else
					nPosUni := aScan(oGetDados[1]:aHeader,{|x| AllTrim(x[2])=="AK2_UNIORC"})
					If nPosUni > 0
						If ReadVar() != "M->AK2_UNIORC"
							M->AK2_UNIORC := oGetDados[1]:aCols[1, nPosUni]
						EndIf
					Else
						M->AK2_UNIORC := Space(Len(AK2->AK2_UNIORC))
					EndIf
				EndIf
			EndIf

			// Verifica a quantidade de entidades contabeis
			If nQtdEntid == NIL
				nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
			EndIf

			If nQtdEntid > 4
				aNPosEnts := Array(nQtdEntid)
				For nQtd := 5 To nQtdEntid 
					cEnt := "AK2_ENT"+STRZERO(nQtd,2)

					If(AK2->(FieldPos("AK2_ENT"+STRZERO(nQtd,2))) >  0)
						aNPosEnts[nQtd] := aScan(oGetDados[2]:aHeader,{|x| AllTrim(x[2])=="XK2_ENT"+STRZERO(nQtd,2)})
						If aNPosEnts[nQtd] > 0 .And. !Empty(oGetDados[2]:aCols[1, aNPosEnts[nQtd]])
							M->&cEnt := oGetDados[2]:aCols[1, aNPosEnts[nQtd]]
						Else
							aNPosEnts[nQtd] := aScan(oGetDados[1]:aHeader,{|x| AllTrim(x[2])=="AK2_ENT"+STRZERO(nQtd,2)})
							If aNPosEnts[nQtd] > 0
								If ReadVar() != "M->AK2_ENT"+STRZERO(nQtd,2)
									M->&cEnt := oGetDados[1]:aCols[1, aNPosEnts[nQtd]]
								EndIf
							Else
								M->&cEnt := Space(Len(AK2->&cEnt))
							EndIf
						EndIf
					EndIf
				Next
			EndIf

			If !Empty(cCO)

				lRet := PCOChkCC_New(oGetDados, nLin, AllTrim(M->AK2_CC))
				lRet := lRet .And. PCOChkIC_New(oGetDados, nLin, AllTrim(M->AK2_ITCTB))
				lRet := lRet .And. PCOChkCV_New(oGetDados, nLin, AllTrim(M->AK2_CLVLR))
			EndIf	    
		EndIf
	Endif
	If lRet .And. lViewModify
        aColEsp := {}
        PcoCposEsp(aColEsp, oGetDados[2])
		lModify := PcoModifyAK2(cChvLck,oGetDados[1],nPosId,aColAlt,aColEsp)
		If lModify
			Aviso(STR0302, STR0618, {"Ok"})  //"Atencao"###"Foram alterados alguns valores deste item orcamentario apos a leitura. Dados serao atualizados."
			//se nao, destrava registro lockado e voltapara tela de digitacao
			Pco_Alt_Lin_GetDados(oGetDados[1],nPosId,aColAlt,aColEsp)
		EndIf	
	EndIf
Endif

//O ReadVar() foi acrescentado pois campo "M->AK2_VAL" nao passa pelo valid
//entao as validacoes sao feitas no when() nos demais so entra pelo Valid 
If lRet .And. (lValid .OR. ReadVar() = "M->AK2_VAL") .And. ;
	!(	oGetDados[1]:aCols[nLin][COL_EDIT] == BMP_CHK .OR. ;
		oGetDados[1]:aCols[nLin][COL_EDIT] == BMP_INCL )
	nPosItem := aScan(oGetDados[1]:aHeader,{|x| AllTrim(x[2])=="AK2_ID"})
	If !Empty(oGetDados[1]:aCols[nLin][nPosItem] ) .And. Padr(oGetDados[1]:aCols[nLin][nPosItem], Len(AK2->AK2_ID)) != Padr("*", Len(AK2->AK2_ID))
		oGetDados[1]:aCols[nLin][COL_EDIT] := BMP_CHK 
	Else
		oGetDados[1]:aCols[nLin][COL_EDIT] := BMP_INCL
		oGetDados[1]:aCols[nLin][nPosItem] := Padr("*", Len(AK2->AK2_ID))
	Endif
Endif

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOChkCC_New ºAutor  ³Paulo Carnelossi  º Data ³ 02/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para validacao se usuario tem direito ao centro de   º±±
±±º          ³custo informado e vericacao dos direitos                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOChkCC_New(oGetDados, nLin, cChvCC)
Local cCentroCusto, cOrcame, cCO, cCOPai, cRevisa
Local nCheck := 2
Local cCampo := "CCUSTO"
Local lRet := .F.

If !Empty(cChvCC)  // Se campo AK2_CC ESTIVER EM USO VALIDA DIR USUARIO
	cOrcame := AK1->AK1_CODIGO
	
	cCO :=  AK3->AK3_CO
	cCOPai := AK3->AK3_PAI
	cRevisa := AK3->AK3_VERSAO
	cCentroCusto := cChvCC
	
	lRet := PcoCC_User(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,cCentroCusto,2/*nDireito*/)
	
	If !lRet 
		HELP("  ",1,"PCONOITEM")
	EndIf
Else
	lRet := .T. //se campo AK2_CC == NAO USADO
EndIf

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOChkIC_New ºAutor  ³Paulo Carnelossi  º Data ³ 02/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para validacao se usuario tem direito ao Item Conta- º±±
±±º          ³bil informado e vericacao dos direitos                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOChkIC_New(oGetDados, nLin, cChvIC)
Local cItemCtb, cOrcame, cCO, cCOPai, cRevisa
Local nCheck := 2
Local cCampo := "ITMCTB"
Local lRet := .F.

If !Empty(cChvIC) // se campo AK2_ITCTB ESTIVER EM USO VALIDA DIREITO USUARIO
	cOrcame := AK1->AK1_CODIGO
	
	cCO :=  AK3->AK3_CO
	cCOPai := AK3->AK3_PAI
	cRevisa := AK3->AK3_VERSAO
	cItemCtb := cChvIC
	
	lRet := PcoIC_User(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,cItemCtb,2/*nDireito*/)
	
	If !lRet
		HELP("  ",1,"PCONOITEM")
	EndIf
Else
	lRet := .T. // Se campo AK2_ITCTB == NAO USADO
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOChkCV_New ºAutor ³Paulo Carnelossi  º Data ³  02/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³funcao para validacao se usuario tem direito a classe de    º±±
±±º          ³valor informado e vericacao dos direitos                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOChkCV_New(oGetDados, nLin, cChvCV)
Local cClasseValor, cOrcame, cCO, cCOPai, cRevisa
Local nCheck := 2
Local cCampo := "CLAVLR"
Local lRet := .F.

If !Empty(cChvCV) // se campo AK2_CLVLR ESTIVER EM USO VALIDA DIREITO DO USUARIO

	cOrcame := AK1->AK1_CODIGO
	
	cCO :=  AK3->AK3_CO
	cCOPai := AK3->AK3_PAI
	cRevisa := AK3->AK3_VERSAO
	cClasseValor := cChvCV
	
	lRet := PcoCV_User(cOrcame,cCO,cCOPai,nCheck,cCampo,cRevisa,cClasseValor,2/*nDireito*/)
	
	If !lRet
		HELP("  ",1,"PCONOITEM")
	EndIf
Else
	lRet := .T.  // se campo AK2_CLVLR == NAO USADO
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoxGD2LinOK()
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoxGD2TudOK()
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoPosicAK3(oGd, cCampAK2)
Local nPosCO 

//posicionar em AK3 a cada mudanca da linha de grade
If (nPosCO:=aScan(oGd[1]:aHeader,{|x| AllTrim(x[2])=="AK2_CO"})) > 0
	dbSelectArea("AK3")
	dbSetOrder(1)
	If dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+oGd[1]:aCols[oGd[1]:nAt][nPosCO])
		M->AK2_CO := AK3_CO
	Else
		M->AK2_CO := Space(Len(AK2->AK2_CO))
	EndIf	
EndIf	
	
Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoDig_CO(oGd, lChkAcess, lVisualiza)
Local cContaOrc := Space(Len(AK2->AK2_CO)), lRet := .T.
Local aArea := GetArea()
Local aAreaAK5 := AK5->(GetArea())
Local aAreaAK3 := AK3->(GetArea())

Local nPosCC := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CC"})
Local nPosIC := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_ITCTB"})
Local nPosCV := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CLVLR"})
Local nPosDescCO := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_DESCCO"})
Local nPosId := aScan(oGd[1]:aHeader,{|x| AllTrim(x[2])=="AK2_ID"})
Local cCCusto := Space(Len(AK2->AK2_CC))
Local cItCtb := Space(Len(AK2->AK2_ITCTB))
Local cClVlr := Space(Len(AK2->AK2_CLVLR))
Local lMore  
Local lSintetica := .F. 
Local nPosUni  
Local cUniOrc, cEnt
Local aNPosEnts := {}, aCEnts := {} 
Local nQtd 

If(AK2->(FieldPos("AK2_UNIORC")) >  0)
	nPosUni := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_UNIORC"})
	cUniOrc := Space(Len(AK2->AK2_UNIORC))
EndIf

// Verifica a quantidade de entidades contabeis
If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf

If nQtdEntid > 4
	aNPosEnts := Array(nQtdEntid)
	aCEnts		:= Array(nQtdEntid)

	For nQtd := 5 To nQtdEntid
		cEnt := "AK2->AK2_ENT"+STRZERO(nQtd,2)

		aNPosEnts[nQtd] := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])== "XK2_ENT"+STRZERO(nQtd,2)})
		aCEnts[nQtd] := Space(Len(&cEnt))
	Next
EndIf

If ConPad1( , , , "AK5" , , , .F. )
	cContaOrc := AK5->AK5_CODIGO
	lSintetica := (AK5->AK5_TIPO == "1")
	lRet := !lSintetica
	If lRet
		//verifica se a conta orcamentaria existe na planilha e direito do usuario
		dbSelectArea("AK3")
		dbSetOrder(1)
		If dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+cContaOrc)  //se existe
			M->AK2_CO := AK3->AK3_CO
			//verifica direito do usuario na conta orcamentaria
			If PcoChkUser(AK1->AK1_CODIGO, cContaOrc, AK3->AK3_PAI, 1, "ESTRUT", AK3->AK3_VERSAO)	
				//verifica direito do usuario nos itens da conta orcamentaria
				If !PcoChkUser(AK3->AK3_ORCAME,AK3->AK3_CO,AK3->AK3_PAI,3,"ITENS",AK3->AK3_VERSAO)
					lRet := .F.
				EndIf	
			Else
				lRet := .F.
			EndIf
		Else
			M->AK2_CO := cContaOrc
			//verifica direito do usuario na conta orcamentaria
		      lRet := PcoAssistCtaOrc(cContaOrc)
		      If lRet
					If dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+cContaOrc)  //se existe
						M->AK2_CO := AK3->AK3_CO
		         Else
		         	lRet := .F.
		         EndIf	
		      EndIf
		EndIf	
		If lRet        
			// Atualiza descricao da conta orcamentaria na GetDados de filtro
			If nPosDescCO > 0
				AK5->(dbSetOrder(1))
				AK5->(dbSeek(xFilial()+cContaOrc))
				oGd[2]:aCols[oGd[2]:nAt][nPosDescCO] := AK5->AK5_DESCRI
				oGd[2]:refresh()
			EndIf
		EndIf
	EndIf	
Else
	If nPosDescCO > 0
		oGd[2]:aCols[oGd[2]:nAt][nPosDescCO] := Space(oGD[2]:aHeader[nPosDescCO,4])
	EndIf
EndIf

If !lRet
	If lSintetica
		Aviso(STR0376, STR0624, {STR0168},2)	// "Atenção"###"Não é permitido informar conta orçamentária sintética. Por favor, verifique o código de CO digitado."###"Fechar"
	Else
		Aviso(STR0376, STR0377, {STR0168},2) //"Atenção"###"Conta não selecionada ou usuario sem direitos de utilizar a esta conta orcamentaria selecionada nesta planilha."###"Fechar"
	EndIf	
	cContaOrc := Space(Len(AK2->AK2_CO))
	M->AK2_CO := Space(Len(AK2->AK2_CO))
	oGd[1]:Acols[oGd[1]:nAt][oGd[1]:oBrowse:nColPos] := Space(Len(AK2->AK2_CO))
	oGd[1]:oBrowse:nColPos := nPosID
	oGd[1]:oBrowse:Refresh()
	RestArea(aAreaAK3)
Else
	If lChkAcess 
		//verifica direitos usuario se este digitou Centro de Custo 
		//Item Contabil e Classe de Valor na grade de filtro
		If nPosCC > 0 
			cCCusto := oGd[2]:aCols[1, nPosCC]
		EndIf
		
		If nPosIC > 0 
			cItCtb := oGd[2]:aCols[1, nPosIC]
		EndIf
		
		If nPosCV > 0 
			cClVlr := oGd[2]:aCols[1, nPosCV]
		EndIf
		
		lMore := .T.
		While lMore
		    // verifica centro de custo
			lRet := !Empty(cCCusto)
			If lRet
				lRet := PcoCC_User(AK1->AK1_CODIGO,AK3->AK3_CO,AK3->AK3_PAI,2,"CCUSTO",cRevisa,cCCusto,If(lVisualiza, 1, 2) )
				If ! lRet
		    	   Exit
		        EndIf
			EndIf
			//verifica item contabil
			lRet := !Empty(cItCtb)
			If lRet
				lRet := PcoIC_User(AK1->AK1_CODIGO,AK3->AK3_CO,AK3->AK3_PAI,2,"ITMCTB",cRevisa,cItCtb,If(lVisualiza, 1, 2) )
				If ! lRet
		    	   Exit
			    EndIf
			EndIf
		    //verifica classe de valor
		    lRet := !Empty(cClVlr)
			If lRet
				lRet := PcoCV_User(AK1->AK1_CODIGO,AK3->AK3_CO,AK3->AK3_PAI,2,"CLAVLR",cRevisa,cClVlr,If(lVisualiza, 1, 2) )
				If 	! lRet 
		    	   Exit
			    EndIf
			EndIf  

			//verifica Unidade Orcamentaria
			If !Empty(cUniOrc) .Or. !Empty(aCEnts)
				lRet := PcoUserEtd(cUniOrc,aCEnts)
				If !lRet 
					Exit
				EndIf
			EndIf 
			//Se nao sair em nenhum if encerra o laco e retorna .T.
			lRet  := .T.
			lMore := .F.
		End
		If lRet .And. oGd[1]:lNewLine
		   oGd[1]:Acols[oGd[1]:nAt, nPosId] := PadR("*", Len(AK2->AK2_ID))
		EndIf   
	EndIf	
EndIf
RestArea(aArea)
RestArea(aAreaAK5)

Return(cContaOrc)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAssistCtaOrc(cContaOrc, lPlanNormal)
Local lRet := .F.
Local aArea := GetArea()
Default lPlanNormal := .F.

lRet := PcoAuxCtaOrc(cContaOrc, lPlanNormal)

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAuxCtaOrcºAutor  ³Paulo Carnelossi   º Data ³ 16/05/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para exibir as contas orcamentaria a serem inseridas º±±
±±º          ³na planilha atual   (funcao auxiliar)                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAuxCtaOrc(cCtaOrc, lPlanNormal)
Local oDlg, oFont, oPanelCta
Local nTop      := oMainWnd:nTop+35
Local nLeft     := oMainWnd:nLeft+10
Local nBottom   := oMainWnd:nBottom-12
Local nRight    := oMainWnd:nRight-10
Local aButtons := {}

Local aArea:=GetArea()
Local aAreaAK5:=AK5->(GetArea())
Local oPanTree
Local oPanFix
Local oTree
Local lRet := .F.
Local oSay

DEFINE FONT oFont NAME "Arial" SIZE 0, -11 BOLD
DEFINE MSDIALOG oDlg TITLE cCadastro +STR0378 OF oMainWnd PIXEL FROM 0,0 TO 450,450  //" - Inclusao de contas"

oPanFix := TPanel():New(10,10,'',oDlg,oDlg:oFont, .T., .T., CLR_BLACK, RGB(245, 245, 240), 048, 030,.T.,.T. )
oPanFix:Align := CONTROL_ALIGN_TOP

oSay := TSay():New( 3, 2, {||STR0379} , oPanFix, ,oFont,,,,.T.,CLR_BLUE,,400,15,,,,) //"Atenção! Esta conta orçamentária nunca foi utilizada nesta planilha."
oSay := TSay():New( 15, 2, {||STR0380} , oPanFix, ,oFont,,,,.T.,CLR_BLUE,,400,15,,,,) //"Confirma inclusão da conta selecionada ? "

// Informacoes para montagem do Tree
oTree:= dbTree():New( 3, 3, 100, 100, oDlg ,,, .T.)
oTree:Align := CONTROL_ALIGN_ALLCLIENT
oTree:BeginUpdate()
oTree:Reset()
oTree:EndUpdate()

oTree:BeginUpdate()
aCtaPlan := {}
nNivAtu:=1
oTree:AddTree( Alltrim(AK1->AK1_CODIGO) + "- " + AK1->AK1_DESCRI, .F., "PMSEXPALL","PMSEXPCMP",,, "AK1"+AK1->AK1_CODIGO,,,nNivAtu)
aAdd(aCtaPlan, {"AK1"+AK1->AK1_CODIGO, 1})
nNivAtu++

PcoCtaAddPlan(cCtaOrc, oTree, AK5->AK5_COSUP, @nNivAtu)

oTree:AddTree( Alltrim(AK5->AK5_CODIGO) + " - " + AK5->AK5_DESCRI, .F., "", "",,, "AK5"+AK5->AK5_CODIGO,,,nNivAtu)

aAdd(aCtaPlan, {"AK5"+AK5->AK5_CODIGO, nNivAtu})

oTree:TreeSeek("AK5"+AK5->AK5_CODIGO)

dbEndTree oTree
oTree:EndUpdate()
oTree:Refresh()

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lRet := PCOChkDir(aCtaPlan),oDlg:End()},{||oDlg:End()},, aButtons )

RestArea(aAreaAK5)
RestArea(aArea)

If ! lPlanNormal
	If lRet
		If ! Empty(M->AK2_CLASSE)
			PcoPlanCl()
		EndIf
	EndIf	
EndIf	

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoCtaAddPlan(cCtaOrc, oTree, cCtaSup, nNivAtu)
Local aAreaAK5 := AK5->(GetArea())
Local cCtaTree := ""
Local lAdItem := .F.
dbSelectArea("AK5")
dbSetOrder(1)
MsSeek(xFilial()+cCtaSup)

While !Eof() .And. AK5->AK5_FILIAL+AK5->AK5_CODIGO==xFilial("AK5")+cCtaSup

	lAdItem := .T.
	cCtaTree := AK5->AK5_CODIGO
	
	If !Empty(AK5->AK5_COSUP) //nNivelMax >= Val(AK3->AK3_NIVEL)
		PcoCtaAddPlan(AK5->AK5_CODIGO, oTree, AK5->AK5_COSUP, @nNivAtu)
		oTree:AddTree( Alltrim(AK5->AK5_CODIGO) + " - " + AK5->AK5_DESCRI, .F., "MDIVISIO_PQ", "MDIVISIO_PQ",,, "AK5"+AK5->AK5_CODIGO,,,nNivAtu)
	Else
		oTree:AddTree( Alltrim(AK5->AK5_CODIGO) + " - " + AK5->AK5_DESCRI, .F., "MDIVISIO_PQ", "MDIVISIO_PQ",,, "AK5"+AK5->AK5_CODIGO,,,nNivAtu)
		Exit
	EndIf

	dbSelectArea("AK5")
	dbSkip()
End

If lAdItem
	aAdd(aCtaPlan, {"AK5"+cCtaTree, nNivAtu})
	nNivAtu++
EndIf	

RestArea(aAreaAK5)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOChkDir(aCtaPlan)
Local nX
Local lRet	:= .T.
aPlanCta := aClone(aCtaPlan)

ASORT(aCtaPlan,,, { |x, y| y[2] < x[2] })

For nX := 2 TO Len(aCtaPlan)-1
	lRet := PcoChkUser(AK1->AK1_CODIGO, Subs(aCtaPlan[nX][1],4), Subs(aCtaPlan[nX+1][1],4)/*AK3->AK3_PAI*/, 2, "ESTRUT", cRevisa/*AK3->AK3_VERSAO*/)
	If lRet
		Exit
	EndIf	
Next

If !lRet
	Aviso(STR0381,STR0382,{STR0168},2) //"Sem Permissão"###"Usuário sem permissao para inclusao de contas orcamentarias."###"Fechar"
Else
	If (lRet := Aviso(STR0383,STR0384,{STR0304, STR0305},2) == 1) //"Confirma inclusão ?"###"Confirma a inclusao da conta selecionada na planilha orçamentaria ?"###"Sim"###"Nao"
		ASORT(aPlanCta,,, { |x, y| x[2] < y[2]  })
		dbSelectArea("AK3")
		dbSetOrder(1)
		For nX := 2 TO Len(aPlanCta)
			If !dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+Subs(aPlanCta[nX][1],4))
				RecLock("AK3", .T.)
				AK3_FILIAL := xFilial("AK3") 
				AK3_ORCAME := AK1->AK1_CODIGO
				AK3_VERSAO := cRevisa
				AK3_CO := Subs(aPlanCta[nX][1],4)
				AK3_PAI := Subs(aPlanCta[nX-1][1],4)
		  		AK5->(dbSeek(xFilial("AK5")+Subs(aPlanCta[nX][1],4)))
				AK3_TIPO := AK5->AK5_TIPO
				AK3_NIVEL := StrZero(aPlanCta[nX][2], Len(AK3->AK3_NIVEL))
				AK3_DESCRI := AK5->AK5_DESCRI
				MsUnLock()
			EndIf
		Next
	EndIf
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAK2BMP ºAutor  ³Guilherme C. Leal   º Data ³  22/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera bitmap de uso do lancamento.                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAK2BMP(oGd,nPosAtivo)
If !oGd:aCols[oGd:nAt][Len(oGd:aHeader)+1]
	If Alltrim(oGd:aCols[oGd:nAt][nPosAtivo]) == BMP_ON
		oGd:aCols[oGd:nAt][nPosAtivo]:= BMP_OFF
	Else
		oGd:aCols[oGd:nAt][nPosAtivo]:= BMP_ON
	EndIf
EndIf

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAK2EditºAutor  ³Guilherme C. Leal   º Data ³  22/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera bitmap de uso do lancamento.                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAK2Edit(oGd,nPosAtivo, nLinha)
Local lIncl := .F.
DEFAULT nLinha := oGd:nAt

If !oGd:aCols[nLinha][Len(oGd:aHeader)+1]
	If Alltrim(oGd:aCols[nLinha][nPosAtivo]) == BMP_BRANCO .OR. ;
		(lIncl := (Alltrim(oGd:aCols[nLinha][nPosAtivo]) == BMP_INCL))
//		oGd:aCols[nLinha][nPosAtivo]:= If(lIncl, BMP_INCL, BMP_CHK)
		oGd:oBrowse:SetFocus()
		oGD:lInsert := .T.
		oGD:lUpdate := .T.
		oGD:lDelete := .T.
		oWrite:bWhen := {||.T.}
		oFormula:bWhen := {||.T.}
		oFormZe:SetFocus()
		oFormula:refresh()
		oGd:oBrowse:SetFocus()
		
	EndIf
EndIf

Return NIL
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAK2CopyºAutor  ³Guilherme C. Leal   º Data ³  22/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera bitmap de uso do lancamento.                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAK2Copy(oGd,nPosAtivo, nLinha)

DEFAULT nLinha := oGd:nAt

If !oGd:aCols[nLinha][Len(oGd:aHeader)+1]
	If Alltrim(oGd:aCols[nLinha][nPosAtivo]) == BMP_OFF
		oGd:aCols[nLinha][nPosAtivo]:= BMP_COPY
	EndIf
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAK2ColaºAutor  ³Guilherme C. Leal   º Data ³  22/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera bitmap de uso do lancamento.                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAK2Cola(oGd,nPosAtivo,nLinha)

DEFAULT nLinha := oGd:nAt

If !oGd:aCols[nLinha, Len(oGd:aHeader)+1]
	If Alltrim(oGd:aCols[nLinha, nPosAtivo]) == BMP_OFF
		oGd:aCols[nLinha, nPosAtivo]:= BMP_COLA
//		oGd:aCols[nLinha, COL_EDIT ]:= "PCO_ITINC"
		oWrite:bWhen := {||.T.}
		oFormZe:SetFocus()
		oGd:oBrowse:SetFocus()
	EndIf
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoCopAcols(oGd, aColsCopy, aForm)
Local lContinua := .T.
Local nOpcCopy, nX
Local aAuxCopy
Local aAuxHeader := aClone(oGD:aHeader)

If !Empty(aColsCopy)
	If Aviso(STR0302,STR0310,{STR0304, STR0305},2) == 2 //"Atencao"###"Os valores da grade o item orcamentario ja foi copiado! Sobrepor os valores ?"###"Sim"###"Nao"
		lContinua := .F.
	EndIf	
EndIf

If lContinua
	If (nOpcCopy := Aviso(STR0302,STR0385,{STR0386, STR0387, STR0388, STR0389},2)) == 4 //"Atencao"###"Copiar somente ?"###"Linha "###"Planilha "###"Marcadas"###"Cancelar"
		lContinua := .F.
	EndIf
	If lContinua
		aFormCopy := aClone(aForm)
		If nOpcCopy == 2 // Planilha Inteira	
			aColsCopy := {aClone(oGd:aCols), aClone(oGd:aHeader), oGd:nAt, {}}
			For nX := 1 TO Len(oGd:aCols)
				PcoAK2Copy(oGd,COL_COPY, nX)
				aAdd(aColsCopy[4], nX)
				aColsCopy[1][nX][COL_MARK] := BMP_OFF
				aColsCopy[1][nX][COL_EDIT] := BMP_INCL
				aColsCopy[1][nX][COL_COPY] := BMP_OFF
				aColsCopy[1][nX][COL_COLA] := BMP_OFF
			Next
			
		ElseIf nOpcCopy == 1 // Linha Posicionada
		   aAuxCopy := {}
		   aAdd(aAuxCopy, Array(Len(oGD:aHeader)+1))
		   For nX := 1 TO Len(oGd:aCols[oGd:nAt])
		   	aAuxCopy[Len(aAuxCopy)][nX] := oGd:aCols[oGd:nAt][nX]
		   Next
		   aAuxCopy[Len(aAuxCopy)][COL_MARK] := BMP_OFF
			aAuxCopy[Len(aAuxCopy)][COL_EDIT] := BMP_INCL
			aAuxCopy[Len(aAuxCopy)][COL_COPY] := BMP_OFF
			aAuxCopy[Len(aAuxCopy)][COL_MARK] := BMP_OFF
			aColsCopy := { aClone(aAuxCopy), aClone(oGd:aHeader), oGd:nAt, {oGd:nAt} }
			PcoAK2Copy(oGd,COL_COPY)
			
		ElseIf nOpcCopy == 3 // Linhas Marcadas
			aColsMark := {}
			aColsNumber := {}
			For nX := 1 TO Len(oGd:aCols)
				If oGd:Acols[nX][1] == "LBOK"
					//sinaliza como copiado
					PcoAK2Copy(oGd,COL_COPY, nX)
					//limpa campos Marca/Alter/Cola
					aAdd(aColsMark, aClone(oGd:Acols[nX]))
					aAdd(aColsNumber, nX)
					aColsMark[Len(aColsMark)][COL_MARK] := BMP_OFF
					aColsMark[Len(aColsMark)][COL_EDIT] := BMP_INCL
					aColsMark[Len(aColsMark)][COL_COPY] := BMP_OFF
					aColsMark[Len(aColsMark)][COL_COLA] := BMP_OFF
				EndIf
			Next
			aColsCopy := { aClone(aColsMark), aClone(oGd:aHeader), oGd:nAt, aColsNumber}
		EndIf
	EndIf
EndIf

oGd:oBrowse:SetFocus()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoColaACols(oGd, aColsCopy, aForm)
Local lContinua := .T.
Local nPosClasse, nX, nW
Local MyaCols, MyaHeader, nLinAt
Local aAuxHeader := aClone(oGd:aHeader)
Local nPosId, nPosCO

nPosClasse := aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})    
nPosId 		:= aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_ID"})    
nPosCO 		:= aScan(oGD:aHeader,{|x| AllTrim(x[2]) == "AK2_CO"})    

If Empty(aColsCopy)
	Aviso(STR0302,STR0311,{STR0168},2) //"Atencao"###"Nao sera possivel colar pois  os valores da grade do item orcamentario nao foram copiados!"###"Fechar"
	lContinua := .F.
Else
	MyaCols := aClone(aColsCopy[1])
	MyaHeader := aClone(aColsCopy[2])
	MyNumAcols := aClone(aColsCopy[4])
	nLinAt := aColsCopy[3]
EndIf

If lContinua   

	For nX := 1 TO Len(MyaCols)

		//acrescentar a linha
		aADD(oGD:aCols,Array(Len(oGD:aHeader)+1))
		oGD:aCols[Len(oGD:aCols)][Len(oGD:aHeader)+1] := .F.
		
		//primeiro copiar as formulas se existir
		For nW := 1 TO Len(aForm)
			If aForm[nW][1] == MyNumAcols[nX] /*nX eh a linha do acols*/
        		aAdd(aFormula, { Len(oGD:aCols), aForm[nW][2], aForm[nW][3]})
   			EndIf
   		Next
   	
	   	//copiar as linhas
		For nW := 1 TO Len(MyaCols[nX])
			oGD:aCols[Len(oGD:aCols)][nW] := MyaCols[nX][nW]
   		Next

        //coloca como inclusao de uma nova linha
		oGD:aCols[Len(oGD:aCols), nPosId] := PadR("*", Len(AK2->AK2_ID))
		oGD:aCols[Len(oGD:aCols),COL_EDIT] := BMP_INCL

		If nPosCO > 0
			//Posicionar em cada conta orcamentaria especificada na linha
			dbSelectArea("AK3")
			dbSetOrder(1)
			dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+oGd[1]:aCols[Len(oGD:aCols),nPosCO])
		/*Else 
			//ja esta posicionado*/
		EndIf

		aAdd(aLineNew, AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+PadR("*", Len(AK2->AK2_ID)) )

	   	PcoAK2Cola(oGd, COL_COLA, Len(oGD:aCols))
            
	Next
   
	oWrite:bWhen := {||.T.}
	oFormZe:SetFocus()
	
EndIf

oGd:oBrowse:SetFocus()

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoGrvItem³ Autor ³ Edson Maricate        ³ Data ³ 10-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de gravacao dos itens da planilha orcamentaria         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoGrvItem(cVersao, oGD, aFixos)

Local aArea		:= GetArea()
Local nHeadItem	:= aScan(oGD:aHeader,{|x| AllTrim(x[2])=="AK2_ID"})
Local nCpoMore
Local nColuna
Local nLine
Local nX, nY
Local cItemAK2  := Space(Len(AK2->AK2_ID))
Local nPos 			:= 0
Local nPosForm 		:= 0
Local aFormIncl 	:= {}
Local aAuxHeader 	:= aClone(oGd:aHeader)
Local nLenCols		:= Len(oGD:aCols)
Local nLenHeader	:= Len(oGD:aHeader)
Local nHeadCtaOrc	:= aScan(oGD:aHeader,{|x| AllTrim(x[2])=="AK2_CO"})
Local nColClasse 	:= aScan(oGD:aHeader,{|x| AllTrim(x[2])=="AK2_CLASSE"})
Local cCo	:=	''
Local cCoAtu:=	''
Local cQryRecAK2
Local nPosInc, nPosFix
Local lContinua 	:= .T.

If nHeadCtaOrc == 0
	nHeadCtaOrc	:= aScan(aFixos,{|x| AllTrim(x[1])=="AK2_CO"})
	If nHeadCtaOrc > 0
		cCo	:=	aFixos[nHeadCtaOrc][2]
	Else
		MsgStop("Erro na Gravacao.")
		Return
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava arquivo AK2 (Itens)                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AK2")

ProcRegua(nLenCols+2)

Begin Transaction

//primeiro gravar as alteracoes e incluir as inclusoes em array
aLinIncl := {}

For nLine := 1 to nLenCols
	IncProc()
	If !Empty(cCo)
		cCoAtu := cCo
	Else
		cCoAtu := oGD:aCols[nLine][nHeadCtaOrc]
	Endif

	cId	:= oGD:aCols[nLine][nHeadItem]
	
	nPosInc := Ascan(aLineNew, xFilial("AK3")+AK1->AK1_CODIGO+cVersao+cCoAtu+cId)

	If nPosInc == 0 .And. Alltrim(oGD:aCols[nLine][COL_EDIT]) <> BMP_INCL 
		If !oGD:aCols[nLine][Len(oGD:aCols[nLine])]   // se nao excluido
			If Alltrim(oGD:aCols[nLine][COL_EDIT]) == BMP_CHK 

				For nColuna := 1 to nLenHeader

					If AllTrim(oGD:aHeader[nColuna][2]) == "AK2_VAL" 
						AK2->(DbSetorder(1))//AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CO+DTOS(AK2_PERIOD)+AK2_ID
						If AK2->(DbSeek(xFilial('AK2')+AK1->AK1_CODIGO+cVersao+cCoAtu+ DTOS(Ctod(Substr(oGD:aHeader[nColuna][1],1,10)))+cId))
							RecLock("AK2",.F.)
							lContinua := .T.
						Else
							If PcoPlanVal(oGD:aCols[nLine][nColuna],oGD:aCols[nLine][nColClasse]) > 0
								lContinua := .T.
								RecLock("AK2",.T.)
							Else
								lContinua := .F.
							EndIf
						EndIf
						
						If lContinua
							//imprime os campos de acordo aheader da getdados
							For nCpoMore := 1 To nLenHeader
								If ( oGD:aHeader[nCpoMore][10] != "V" ) .And. AllTrim(oGD:aHeader[nCpoMore][2]) != "AK2_VAL" .And. AllTrim(oGD:aHeader[nCpoMore][2]) != "AK2_DESCLA"
									AK2->(FieldPut(FieldPos(oGD:aHeader[nCpoMore][2]),oGD:aCols[nLine][nCpoMore]))
								EndIf
							Next nCpoMore
							
							//campos fixos
							For nX := 1 TO Len(aFixos)    
								If ! (Alltrim(aFixos[nX,1]) $ "AK2_DESCLA|AK2_DESCCO|AK2_DESCCC|AK2_DESCIT|AK2_DESCCL"	)
									AK2->(FieldPut(FieldPos(aFixos[nX][1]),aFixos[nX][2]))
								EndIf	
							Next	
		
							//campos ref. planilha/valor/periodo 
							AK2->AK2_FILIAL	:= xFilial("AK2")
							AK2->AK2_ORCAME	:= AK1->AK1_CODIGO
							AK2->AK2_VERSAO	:= cVersao
							AK2->AK2_PERIOD	:= CTOD(Substr(oGD:aHeader[nColuna][1],1,10))
							AK2->AK2_VALOR		:= PcoPlanVal(oGD:aCols[nLine][nColuna],AK2->AK2_CLASSE)
							AK2->AK2_DATAI		:= CTOD(Substr(oGD:aHeader[nColuna][1],1,10))
							AK2->AK2_DATAF		:= CTOD(Substr(oGD:aHeader[nColuna][1],14,16))
							//campo de formula para o periodo
							If (nPosForm := Ascan(aFormula, {|aVal|aVal[1]==nLine .And. ;
									aVal[2]==Alltrim(oGD:aHeader[nColuna][1])})) >  0
								AK2->AK2_FORMUL := aFormula[nPosForm][3]
							EndIf
							
							MsUnlock()
							AK3->(DbSetorder(1))
							AK3->(MsSeek(xFilial()+AK2->(AK2_ORCAME+AK2_VERSAO+AK2_CO)))
							PcoUnLockAK2(AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+AK2->AK2_ID )
							
							If lSimulac
								PcoDetLan("000252","03","PCOA100")
							ElseIf lRevisao
								PcoDetLan("000252","02","PCOA100")
							Else
								PcoDetLan("000252","01","PCOA100")
							EndIf
						EndIf	
					EndIf
					
				Next nColuna
			
			EndIf
				
		Else // se excluido linha
		
			If !Empty(aRecAK2) .And. Len(aRecAK2[1]) > 2
				nPos := ASCAN(aRecAK2, {|x| x[3] == cCoAtu+cId })
				If nPos > 0
					If Empty(aRecAK2[nPos, 2])
						//entao faz query para descobrir os recnos do AK2
						//e coloca na posicao 2 do array para utilizar 
						//no for...next abaixo que deleta os registros
						cQryRecAK2 := ""
						cQryRecAK2 += " SELECT R_E_C_N_O_ FROM "
						cQryRecAK2 += RetSqlName("AK2")
						cQryRecAK2 += " WHERE "
						cQryRecAK2 += " AK2_FILIAL  = '"+xFilial("AK2")+"'"
						cQryRecAK2 += " AND AK2_ORCAME  = '"+AK1->AK1_CODIGO+"'"
						cQryRecAK2 += " AND AK2_VERSAO  = '"+cVersao+"'"
						cQryRecAK2 += " AND AK2_CO = '"+PadR(cCoAtu, Len(AK2->AK2_CO))+"'"
						cQryRecAK2 += " AND AK2_ID = '"+PadR(cId, Len(AK2->AK2_ID))+"'"
						cQryRecAK2 += " AND D_E_L_E_T_ = ' '
						cQryRecAK2	:= ChangeQuery(cQryRecAK2)

						dbUseArea( .T., "TOPCONN", TcGenQry(,,cQryRecAK2), "QRYAUX", .T., .T. )
						
						dbSelectArea("QRYAUX")
						dbGoTop()
						While ! Eof()
							aAdd(aRecAK2[nPos, 2], QRYAUX->R_E_C_N_O_)
							dbSkip()
						EndDO
						dbSelectArea("QRYAUX")
						dbCloseArea()	
	                EndIf
				EndIf
            EndIf

			For nX := 1 TO Len(aRecAK2[nPos][2])
				AK2->(dbGoto(aRecAK2[nPos][2][nX]))
				If lSimulac
					PcoDetLan("000252","03","PCOA100",.T.)
				ElseIf lRevisao
					PcoDetLan("000252","02","PCOA100",.T.)
				Else
					PcoDetLan("000252","01","PCOA100",.T.)
				EndIf
				RecLock("AK2",.F.,.T.)
				dbDelete()
				MsUnlock()
				UnLockbyName(AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+AK2->AK2_ID)
				If (nPosLock := Ascan(aLocksAK2,{|x| x==AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+AK2->AK2_ID })) > 0 
					aDel(aLocksAK2,nPosLock)
					aSize(aLocksAK2,Len(aLocksAK2)-1)
				Endif
			Next

		EndIf
	
	Else
	
		aAdd(aLinIncl, aClone(oGD:aCols[nLine]))
      
		For nColuna := 1 TO nLenHeader
			//campo de formula para o periodo
			If (nPosForm := Ascan(aFormula, {|aVal|aVal[1]==nLine .And. ;
								aVal[2]==Alltrim(oGD:aHeader[nColuna][1])})) >  0
				aAdd(aFormIncl, { Len(aLinIncl), oGD:aHeader[nColuna][1], aFormula[nPosForm][3]})
			EndIf
		Next // nColuna --- inclusao de novos registros	
	
	EndIf
	
Next  nLine

//grava as inclusoes de itens orcamentarios

For nLine := 1 TO Len(aLinIncl)
      cItemAK2 := ""
      
		If !oGD:aCols[nLine][Len(oGD:aCols[nLine])]   // se nao excluido

		For nColuna := 1 to nLenHeader
				If AllTrim(oGD:aHeader[nColuna][2]) == "AK2_VAL" 
	            
					RecLock("AK2",.T.)
					
					//imprime os campos de acordo aheader da getdados
					For nCpoMore := 1 To nLenHeader
						If ( oGD:aHeader[nCpoMore][10] != "V" ) .And. AllTrim(oGD:aHeader[nCpoMore][2]) != "AK2_VAL"
							AK2->(FieldPut(FieldPos(oGD:aHeader[nCpoMore][2]),aLinIncl[nLine][nCpoMore]))
						EndIf
					Next nCpoMore
					
					//campos fixos
					For nY := 1 TO Len(aFixos)
						If (nPosFix := FieldPos(aFixos[nY][1])) > 0
							AK2->(FieldPut(nPosFix,aFixos[nY][2]))
						EndIf	
					Next	
	
					//campos ref. planilha/valor/periodo 
					AK2->AK2_FILIAL	:= xFilial("AK2")
					AK2->AK2_ORCAME	:= AK1->AK1_CODIGO
					AK2->AK2_VERSAO	:= cVersao
					AK2->AK2_ID       := If(Empty(cItemAK2), (cItemAK2 := PcoAK2NextID()), cItemAK2)
					AK2->AK2_PERIOD	:= CTOD(Substr(oGD:aHeader[nColuna][1],1,10))
					AK2->AK2_VALOR		:= PcoPlanVal(aLinIncl[nLine][nColuna],AK2->AK2_CLASSE)
					AK2->AK2_DATAI		:= CTOD(Substr(oGD:aHeader[nColuna][1],1,10))
					AK2->AK2_DATAF		:= CTOD(Substr(oGD:aHeader[nColuna][1],14,16))
	
					//campo de formula para o periodo
					If (nPosForm := Ascan(aFormIncl, {|aVal|aVal[1]==nLine .And. ;
							aVal[2]==Alltrim(oGD:aHeader[nColuna][1])})) >  0
						AK2->AK2_FORMUL := aFormIncl[nPosForm][3]
					EndIf
					
					MsUnlock()
					
					If lSimulac
						PcoDetLan("000252","03","PCOA100")
					ElseIf lRevisao
						PcoDetLan("000252","02","PCOA100")
					Else
						PcoDetLan("000252","01","PCOA100")
					EndIf
			
				EndIf
				
			Next nColuna
			
      EndIf
      
Next

End Transaction

//desabilitar botoes e grade de edicao
IncProc()
PcoDesabBtn(oGd)

RestArea(aArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Form_Edit(oGd)
Local lEdtForm := .F.
Local aAuxHeader := aClone(oGd[1]:aHeader)
lEdtForm:=oGd[1]:aCols[oGd[1]:nAt][COL_EDIT]==BMP_CHK
If !lEdtForm
	lEdtForm:=oGd[1]:aCols[oGd[1]:nAt][COL_EDIT]==BMP_INCL
	If !lEdtForm
		lEdtForm:=oGd[1]:aCols[oGd[1]:nAt][COL_EDIT]==BMP_BRANCO
	EndIf
EndIf
Return(lEdtForm)	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAK2NextID()
Local nItAK2 := 0
Local cItAK2
Local aArea := AK2->(GetArea())
Local aAreaAK3 := AK3->(GetArea())
Local nRecAK2 := AK2->(Recno())

dbSelectArea("AK3")
dbSetOrder(1)
dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+AK2->AK2_CO)

dbSelectArea("AK2")
dbSetOrder(5)
If dbSeek(xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+AK3->AK3_CO)
	While AK2->(!Eof().And.AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CO == ;
					xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+AK3->AK3_CO)
		If nRecAK2 != AK2->(Recno())			
			nItAK2 := VAL(AK2->AK2_ID)
		EndIf	
		AK2->(dbSkip())
	End
EndIf

nItAK2++
cItAK2 := StrZero(nItAK2, Len(AK2->AK2_ID))

RestArea(aAreaAK3)
RestArea(aArea)
dbSelectArea("AK2")

Return(cItAK2)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoDesabBtn(oGd)

oGD:lInsert := .F.
oGD:lUpdate := .F.
oGD:lDelete := .F.
oCopia:bWhen := {||.F.}
oCola:bWhen := {||.F.}
oMarca:bWhen := {||.F.}
oEdit:bWhen := {||.F.}
oWrite:bWhen := {||.F.}
oFormula:bWhen := {||.F.}
oFormZe:SetFocus()
oFormula:refresh()
oGd:oBrowse:refresh()
oGd:oBrowse:SetFocus()

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoHabFiltro(oGd)
Local nPosDescCO := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_DESCCO"})
Local nPosCO 		:= aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CO"})

oCancela:bWhen := {||.F.}
oAtua_Acols:bWhen := {||.T.}
//joga foco para outro objeto para provocar refresh de tela
oFormZe1:SetFocus()
oGd[2]:lUpdate := .T.
oGd[2]:Show()
oGd[2]:oBrowse:SetFocus()

If nPosDescCO > 0
	oGd[2]:aCols[oGd[2]:nAt][nPosDescCO] := Space(oGD[2]:aHeader[nPosDescCO,4])
EndIf

If nPosCO > 0
	oGd[2]:aCols[oGd[2]:nAt][nPosCO] := Space(oGD[2]:aHeader[nPosCO,4])
EndIf

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAbandEdt(oGd, lFullPlan, lVisual,cRevisa)
Local lRet := .T.
Local nPosId		:=	0
Local nHeadCtaOrc	:= 0
Local nX
Local cCo	:=	''
Local cCoAtu:=	''
DEFAULT lFullPlan := .F.
DEFAULT lVisual   := .F.

If !lFullPlan
	If Eval(oCancela:bWhen)
	 	If Aviso(STR0302, STR0390+If(lVisual, STR0391, STR0392)+STR0393, {STR0304,STR0305},2)==1 //"Atencao"###"Abandonar "###"visualizacao"###"edicao"###" dos itens orcamentarios da grade ?"###"Sim"###"Nao"
			//nao tirar desta posicao por causa do bgotfocus()
			oCancela:bWhen := {||.F.}
			oCancela:refresh()
			PcoDesabBtn(oGd[1])
			PcoHabFiltro(oGd)

			AK3->(DbSetOrder(1))
			nPosId		:=	 aScan( oGD[1]:aHeader, {|x|AllTrim(x[2])=="AK2_ID"})	// Posicao da Classe Orcamentaria no aCols
			nHeadCtaOrc	:= aScan(  oGD[1]:aHeader,{|x| AllTrim(x[2])=="AK2_CO"})
			If nHeadCtaOrc == 0
				nHeadCtaOrc	:= aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CO"})
				cCo	:=	oGD[2]:Acols[1, nHeadCtaOrc]  //acols da grade de filtro soh tem 1 linha
				If ! Empty(cCo)
					AK3->(MsSeek(xFilial()+AK1->AK1_CODIGO+cRevisa+cCo))
				Else
					lRet := .F.
				EndIf		
			Endif
			If lRet
				For nX:=1 To Len(oGD[1]:aCols)
					If Empty(cCo)
						cCoAtu := oGD[1]:aCols[nX][nHeadCtaOrc]
						AK3->(MsSeek(xFilial()+AK1->AK1_CODIGO+cRevisa+cCoAtu))
					Endif
					PcoUnLockAK2(AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+oGD[1]:aCols[nX][nPosID]  )
				Next
			EndIf
		Else
			lRet := .F.	
		EndIf
	EndIf
Else
	If Eval(oWrite:bWhen)
		If Aviso(STR0302, STR0303, {STR0304,STR0305}, 2) == 2 //"Atencao"###"Nao foi gravado as alteracoes apos edicao. Abandona sem gravar ? "###"Sim"###"Nao"
			lRet := .F.
		Else
			AK3->(DbSetOrder(1))
			AK3->(MsSeek(xFilial()+AK1->AK1_CODIGO+cRevisa+cCo))
			For nX:=1 To Len(aLocksAK2)
				UnLockbyName(aLocksAK2[nX])
			Next      
			aLocksAK2	:=	{}
		EndIf
	EndIf
EndIf	

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BrwSize(oObj,nBorder)
Local nRet

DEFAULT nBorder	:= 70

oObj:CoorsUpdate()
nRet := (oObj:nRight-oObj:nLeft)-nBorder


Return nRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoEditCell(lEditCol)
Local cClasse
Local nPosClasse := aScan(oGD[1]:aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})
Local nPosId 		:= aScan(oGD[1]:aHeader,{|x| AllTrim(x[2]) == "AK2_ID"})
Local cId 			:= ""

aHeader := oGD[1]:aHeader
aCols := oGD[1]:aCols
n := oGD[1]:nAt

cId := oGD[1]:aCols[n, nPosId]

If nMvPar != 4 .Or. nPosClasse > 0
	cClasse	:= oGD[1]:aCols[oGD[1]:nAt][nPosClasse]
Else
	cClasse := M->AK2_CLASSE
EndIf

If oGD[1]:lNewLine .And. Empty(cId) .And. ! Empty(cClasse)
	PcoPlanCl()
EndIf	

If lEditCol
	oGd[1]:EditCell()
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoDetalhes(cError,cTitle)
Local oFont
Local oDlg
Local cMask    := STR0394 //"Arquivos Texto (*.TXT) |*.txt|"

DEFAULT cTitle := STR0395 //" - Detalhes"

DEFINE FONT oFont NAME "Verdana" SIZE 0, -11 
//DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE cCadastro + cTitle From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo  VAR cError MEMO SIZE 200,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cError))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."

ACTIVATE MSDIALOG oDlg CENTER


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAbreArqºAutor  ³Paulo Carnelossi    º Data ³  11/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina para abertura dos arquivos ao iniciar o processo de  º±±
±±º          ³contabilizacao do modulo SigaPCO                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAbreArq(cProcesso)
Local aArea := GetArea()
Local aAreaAKB := AKB->(GetArea())
dbSelectArea("AKB")
dbSetOrder(1)
dbSeek(xFilial("AKB")+cProcesso)

While AKB->(!Eof() .And. AKB_FILIAL+AKB_PROCES == xFilial("AKB")+cProcesso)

	dbSelectArea(AKB->AKB_ENTIDA)

	dbSelectArea("AKB")
	dbSkip()

End

RestArea(aAreaAKB)
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAjstBlqºAutor  ³Paulo Carnelossi    º Data ³  15/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ajuste no campo AKA_CHAVE pois estava truncando c 80 posic. º±±
±±º          ³alterado pco.prw para aumentar para 150                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAjstBlq()
Local aArea := GetArea()
Local aAreaAKA := AKA->(GetArea())

dbSelectArea("AKA")
If dbSeek(xFilial("AKA")+"000002"+"01") .And. ;
	Alltrim(AKA->AKA_CHAVE) != "xFilial('SE2')+M->E2_FILIAL+M->E2_PREFIXO+M->E2_NUM+M->E2_PARCELA+M->E2_TIPO+M->E2_FORNECE+M->E2_LOJA"
	RecLock("AKA", .F.)
	AKA_CHAVE := "xFilial('SE2')+M->E2_PREFIXO+M->E2_NUM+M->E2_PARCELA+M->E2_TIPO+M->E2_FORNECE+M->E2_LOJA"
	MsUnLock()
EndIf

RestArea(aAreaAKA)
RestArea(aArea)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCODetBlq(cCodCuboPrv, cCodCuboReal, dDataIni, dDataFim, cChaveR, nValPrv, nValReal, aAuxFil)

Local aArea := GetArea()
Local aAreaAKD := AKD->(GetArea())
Local aAreaAL1 := AL1->(GetArea())

Local cFiltroAKD := ""
Local cCadAnt := cCadastro

//primeiro o ORCADO
dbSelectArea("AL1")
dbSetOrder(1)
dbSeek(xFilial("AL1")+cCodCuboPrv)
cCadastro := STR0396 //"Detalhes do Saldo Orcado"
cFiltroAKD	:= 'AKD->AKD_FILIAL = "'+xFilial("AKD")+'" .And. DTOS(AKD->AKD_DATA) <= "' +DTOS(dDataFim)+'"'
C340MontaFiltro(cCodCuboPrv, @cFiltroAKD, aAuxFil, 1/*nSerie*/)
Pcoc330lct(cFiltroAKD)

//segundo o REALIZADO
dbSelectArea("AL1")
dbSetOrder(1)
dbSeek(xFilial("AL1")+cCodCuboReal)
cCadastro := STR0397 //"Detalhes do Saldo Realizado"
cFiltroAKD	:= 'AKD->AKD_FILIAL = "'+xFilial("AKD")+'" .And. DTOS(AKD->AKD_DATA) <= "' +DTOS(dDataFim)+'"'
C340MontaFiltro(cCodCuboReal, @cFiltroAKD, aAuxFil, 2/*nSerie*/)
Pcoc330lct(cFiltroAKD)

cCadastro := cCadAnt
RestArea(aAreaAL1)
RestArea(aAreaAKD)
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoDispBox ³ Autor ³ Edson Maricate       ³ Data ³ 09-02-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra conteudo de aInfo em tabela html                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoDispBox(aInfo,nCols,cText,aCols,cBackColor,nStyle,cClrLegend,cClrData,oDlg,nColIni,nLinIni,lAllClient,cDescri,cTextSay)

Local cColorSay     := CLR_BLACK
Local lCriaDlg		:= (oDlg==Nil)
Local nDlgX			:= 4
Local aArea			:= GetArea()
Local nDlgY         := If(Len(aInfo)>2,(Len(aInfo)*12)+6,45)
Local nX            := 0
Local nY            := 0
Local oSay, cSay, oPanel
Local aColorSay, aBackColor, aClrLegend, aClrData, nLinSay
Local nPixelsW	:= 0
Local aoSay := {}

DEFAULT cBackColor	:= CLR_WHITE
DEFAULT nStyle		:= 1
DEFAULT cClrLegend	:= RGB(190,190,200)
DEFAULT cClrData	:= RGB(200,200,200)
DEFAULT nColIni		:= 0
DEFAULT nLinIni		:= 0
DEFAULT lAllClient	:= .F.
DEFAULT cDescri		:= ""

aBackColor := ConvRGB(cBackColor)
cBackColor := ""
aEval(aBackColor, {|x|cBackColor+=Dec2Hex(x)})

aClrLegend := ConvRGB(cClrLegend)
cClrLegend := ""
aEval(aClrLegend, {|x|cClrLegend+=Dec2Hex(x)})

aClrData := ConvRGB(cClrData)
cClrData := ""
aEval(aClrData, {|x|cClrData+=Dec2Hex(x)})

For nx := 1 to Len(aCols)
	nDlgX += aCols[nx]
Next

If lCriaDlg
	DEFINE MSDIALOG oDlg TITLE cText OF oMainWnd PIXEL FROM 0,0 TO MAX(MIN(nDlgY*2,460),130),MIN(nDlgX*2,670) //STYLE nOR(WS_VISIBLE,WS_POPUP)
EndIf

DEFINE FONT oFont NAME "Arial" SIZE 0, -10

oPanel := TScrollBox():New( oDlg, nColIni,nLinIni,MIN(nDlgY,230),MIN(nDlgX+2,338))
If lAllClient
	oPanel:Align := CONTROL_ALIGN_ALLCLIENT
EndIf
nLin := 5
nCol := 3
If !Empty(cDescri)
    cTextSay := "{||' "+STRTRAN(cDescri,"'",'"')+" '}"
	oSay := TSay():New( 2,nCol, MontaBlock(cTextSay) , oPanel, ,oFont,,,,.T.,cColorSay,,400,15,,,,)
	nLin += 15
EndIf
nLinSay := nLin

aColorSay := ConvRGB(cColorSay)
cColorSay := "" 
aEval(aColorSay, {|x|cColorSay+=Dec2Hex(x)})

For nx := 1 to Len(aInfo)

    aAdd(aoSay, TSay():New())

	cSay:='<table cellpadding="2" bgcolor="#'+cClrData+'" cellspacing="1" border="0">' 
	cSay += CRLF

	If nX == 1
		cColor := cClrLegend
		cSay+='<tr bgcolor="#'+cColor+'"  ALIGN="center" >'
	Else
		cColor := cClrLegend//cClrData
  		cSay+='<tr  ALIGN="right" >'
 	EndIf

	For ny := 1 to nCols
		Do Case
			Case nStyle == 1
				If ny == 1
					cColor := cClrLegend
				Else
					cColor := cClrData
				EndIf
			Case nStyle == 2
				If nx == 1
					cColor := cClrLegend
				Else
					cColor := cClrData
				EndIf
			Case nStyle == 3
				If nx == 1 .Or. ny == 1
					cColor := cClrLegend
				Else
					cColor := cClrData
				EndIf
		EndCase
		If ValType(aInfo[nx][ny])=="C"
         cTextSay := STRTRAN(aInfo[nx][ny],"'",'"')
			cColorSay := CLR_BLACK
			aColorSay := ConvRGB(cColorSay)
			cColorSay := "" ; aEval(aColorSay, {|x|cColorSay+=Dec2Hex(x)})
		Else
         cTextSay := STRTRAN(aInfo[nx][ny][1],"'",'"')
			cColorSay := aInfo[nx][ny][2]
			aColorSay := ConvRGB(cColorSay)
			cColorSay := "" ; aEval(aColorSay, {|x|cColorSay+=Dec2Hex(x)})
		EndIf
		cTextSay := PadR(Alltrim(cTextSay),Int(aCols[ny]/3))
		If nX == 1
			cSay+='<th valign="top" Width="'+If(nY==1, "250","130")+'">'+StrTran(cTextSay,Space(1),'&nbsp;')+'</TH>'
			nPixelsW	+=	Len(cTextSay)*8
        Else
      	    If nY == 1
				cSay+='<td ALIGN="left" bgcolor="#'+cColor+'" Width="'+If(nY==1, "250","130")+'">'+cTextSay+"</TD>"
			Else	
				cSay+='<td Width="130">'+Alltrim(cTextSay)+"</TD>"
			EndIf	
        EndIf
		nCol += aCols[ny]
	next ny
	cSay += CRLF
	nLin += 9
	nCol := 3
	cSay+='</table>'

	@ nLin,1 SAY aoSay[nX] VAR "" OF oPanel FONT oFont PIXEL SIZE nPixelsW,2300 HTML
	aoSay[nX]:cCaption := cSay
	aoSay[nX]:cTitle := cSay	

Next

If lCriaDlg
	nLin += 20
	@ nLin,20 			BUTTON STR0168 SIZE 35 ,10  ACTION {||oDlg:End()}  OF oPanel PIXEL  //"Fechar"
	@ nLin,(nDlgX)-80 	BUTTON STR0168 SIZE 35 ,10  ACTION {||oDlg:End()}  OF oPanel PIXEL  //"Fechar"
	ACTIVATE MSDIALOG oDlg CENTERED
EndIf

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoDirEnt_User ³ Autor ³ Paulo Carnelossi  ³Data ³ 26/08/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna o direito do Usuario na Entidade do Sistema³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoDirEnt_User(cEntidade, cChave, cUser, lMsgHelp, cPlano)
Local nDireito := 0
Local cAlias := Alias()
Local aArea := GetArea()
Local aAreaAL7 := AL7->(GetArea())
Local aAreaAL6 := AL6->(GetArea())
Local nTamanho
Local lFound       
Local lExistAL6Plan := .F.                                                   
Local cPlanAux := ''

default cPlano := ""
DEFAULT cUser := __cUserID
DEFAULT lMsgHelp := .F.

cEntidade := PADR(Alltrim(cEntidade),LEN(AL7->AL7_ENTIDA))

dbSelectArea("AL6")
dbSetOrder(1)   

If FieldPos("AL6_PLANO") > 0          
	lExistAL6Plan := .T.
	lFound := MsSeek(xFilial("AL6")+cEntidade)           
	cPlanAux := AL6->AL6_PLANO
else
	lFound := MsSeek(xFilial("AL6")+cEntidade)           
	cPlanAux := ''
EndIf

If AL6->(!lFound .Or. (lFound .And. AL6_ATIVO == "2" .And.  ;
        (!lExistAL6Plan .or. (lExistAL6Plan .and. (cPlano == '' .or. cPlano == cPlanAux ) ) )   ))
	If lMsgHelp
		Aviso(STR0302, STR0408+cEntidade+STR0410,{"Ok"})//"Entidade - "###" - sem restricao de acesso por usuario."
	EndIf	
	nDireito := 3
Else
	dbSelectArea("AL7")
	dbSetOrder(1)
	If Empty(cChave)                       
		If lMsgHelp
			Aviso(STR0302, STR0408+cEntidade+STR0409,{"Ok"})//"Entidade - "###" - Chave de pesquisa não informado."
		EndIf	
 	ElseIf cUser=="000000"   
  	   	nDireito := 3
	ElseIf MsSeek(xFilial("AL7")+cEntidade+cUser)  

		if cPlano != '' .and. cPlano != cPlanAux
			//Fomos informados de que não haverá o vinculo de mais de um plano por AL6_ENTIDA. Entao fixamos!
			//Caso o plano não é o mesmo especificado no cadastro, não temos por que varrer AL7!		
		Else
			
			nTamanho := AL7->AL7_TAMANH
			While AL7->(!Eof() .And. AL7_FILIAL+AL7_ENTIDA+AL7_USER==xFilial("AL7")+cEntidade+cUser)
				If PadL(Alltrim(cChave),nTamanho) >= PadL(AllTrim(AL7->AL7_FX_INI),nTamanho) .And. ;
					PadL(Alltrim(cChave),nTamanho) <= PadL(AllTrim(AL7->AL7_FX_FIN),nTamanho) 
					nDireito := Val(AL7->AL7_DIREIT)
 					EXIT
				EndIf
				AL7->(dbSkip())
			End
			
		EndIf
		
	EndIf
EndIf

RestArea(aAreaAL6)
RestArea(aAreaAL7)
RestArea(aArea)

If !Empty(cAlias)
	dbSelectArea(cAlias)
EndIf 

Return(nDireito)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoEntd_User ³ Autor ³ Paulo Carnelossi   ³ Data ³ 26/08/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que verifica os direitos do Usuario x Entidade.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoEntd__User(cOrcame,cCO,cCOPai,nCheck,cRevisa,cEntidade,cChvEntid,nDireito)
Local lRet	:= .F.
Local aArea	:= GetArea()
Local aAreaAK2	:= AK2->(GetArea())
Local aAreaAK1	:= AK1->(GetArea())
Local aAreaAKG	:= AKG->(GetArea())
Local aAreaAK3	:= AK3->(GetArea())
//Local cCampo    := "ENTIDA"
Local nDirUsu 
DEFAULT nDireito := 0

AK1->(dbSetOrder(1))
AK1->(MsSeek(xFilial()+cOrcame))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se existe o controle de usuarios esta habilitado³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AK1->AK1_CTRUSR == "2"  //se nao tem retorna sempre .t.
	RestArea(aAreaAK1)
	RestArea(aAreaAK2)
	RestArea(aArea)
	Return(.T.)
ElseIf Empty(cChvEntid)
	Aviso(STR0302, STR0408+cEntidade+STR0409,{"Ok"})//"Entidade - "###" - Chave de pesquisa não informado."
	Return(.F.)
EndIf

If __cUserID=="000000"
	lRet := .T.
Else
	dbSelectArea("AKG")
	dbSetOrder(1)
	If MsSeek(xFilial()+cOrcame+cCO+__cUserID) 
		//Se tem acesso total libera
		If Val(AKG->AKG_ENTIDA) > 1
			lRet := .T.
		Else                        
			//Analisa o acesso por entidades para a conta
			nDirUsu := PcoDirEnt_User(cEntidade, cChvEntid, __cUserID, .F.)
			lRet := (nDirUsu >= nDireito)
		Endif	
	Else
		//Avalia os acessos para a conta PAI.
		AK3->(dbSetOrder(1))
		If AK3->(MsSeek(xFilial()+cOrcame+If(Empty(cRevisa),AK1->AK1_VERSAO,cRevisa)+cCOPai))
			lRet	:=	 PcoEntd__User(cOrcame,AK3->AK3_CO,AK3->AK3_PAI,nCheck,cRevisa,cEntidade,cChvEntid,nDireito)
		EndIf
	EndIf
EndIf

RestArea(aAreaAK1)
RestArea(aAreaAK2)
RestArea(aAreaAKG)
RestArea(aAreaAK3)
RestArea(aArea)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pco_ChkUsu(oGetDados, nLin, nRecAK3, aFixos)
Local lRet := .F.
DEFAULT aFixos := {}

lRet := PCOChk_Entida(oGetDados, nLin, nRecAK3, aFixos)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOChk_Entida(oGetDados, nLin, nRecAK3, aFixos)
Local nDireito, cChvEntida, cOrcame, cCO, cCOPai, cRevisa
Local nCheck := 2
Local lRet := .F.
Local aRet := {}, lContinua := .T., nY
Local aArea 	:= GetArea()
Local aAreaAK3 	:= AK3->(GetArea())
Local aAreaSX2 := SX2->(GetArea())
Local aAreaAL6
Local nCpoAux := 0
Local nCpoFil := 0

//PROTECAO PARA NAO DAR ERRO QDO NAO FOR RODADO U_UPDPCO
If AKG->(FieldPos("AKG_ENTIDA")) == 0
	Return(.T.)
Else
	dbSelectArea("SX2")
	If !dbSeek("AL6")
		RestArea(aAreaSX2)	
		RestArea(aArea)	
		Return(.T.)
	EndIf
	RestArea(aAreaSX2)	
	RestArea(aArea)	
EndIf

aAreaAL6 := AL6->(GetArea())

dbSelectArea("AK3")
dbGoto(nRecAK3)
cOrcame := AK1->AK1_CODIGO
cCO :=  AK3->AK3_CO
cCOPai := AK3->AK3_PAI
cRevisa := AK3->AK3_VERSAO

dbSelectArea("AL6")
dbSetOrder(1)
lRet := ! dbSeek(xFilial("AL6"))  //se nao estiver populado nem entra na validacao

While AL6->(!Eof() .And. AL6_FILIAL == xFilial("AL6"))
    nCpoAux := 0
    nCpoFil := 0
	cCpoEntidade := Alltrim(AL6->AL6_CPOITE)
	
	If AL6->AL6_ATIVO=="1" 
		If !Empty(aFixos)
			nCpoFil := aScan(aFixos,{|x| AllTrim(x[1]) == cCpoEntidade .Or.AllTrim(x[1]) == 'X'+Substr(cCpoEntidade,2) })
		EndIf
	
		If nCpoAux == 0
			nCpoAux := aScan(oGetDados:aHeader,{|x| AllTrim(x[2]) == cCpoEntidade})
		EndIf	

		If nCpoAux+nCpoFil > 0  // Se campo ESTIVER EM USO VALIDA DIR USUARIO
		
			If nCpoFil >0
				cChvEntida := aFixos[nCpoFil][2]
			Else
				cChvEntida := oGetDados:aCols[nLin][nCpoAux]
			EndIf
		
			lRet := PcoEntd__User(cOrcame,cCO,cCOPai,nCheck,cRevisa,AL6->AL6_ENTIDA,cChvEntida,2/*nDireito*/)
		
			If !lRet
				lContinua := .F.
				Exit
			EndIf
		Else
			lRet := .T. //se campo == NAO USADO
		EndIf
	Else
		lRet := .T. //se campo == NAO ATIVO
	EndIf
	
	aAdd(aRet, lRet)

	dbSelectArea("AL6")
	dbSkip()
	
End

If lContinua .And. !Empty(aRet)
	For nY := 1 TO Len(aRet)
	    If ! aRet[nY]
	    	 lRet := .F.
	    	 Exit
	    Else
			lRet := aRet[nY]
	    EndIf
	Next    
EndIf

RestArea(aAreaAL6)
RestArea(aAreaAK3)
RestArea(aArea)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Pco_ChkEntd(cOrcame,cRevisa,cCO,cCOPai,nCheck, nRecAK3,cAliasAK2)
Local cChvEntida
Local lRet := .F.
Local aRet := {}, lContinua := .T., nY
Local aArea := GetArea()
Local aAreaAK3 := AK3->(GetArea())
Local aAreaAL6
Local aAreaSX2 := SX2->(GetArea())
Local nCpoAux

Default cAliasAK2 := "AK2"

//PROTECAO PARA NAO DAR ERRO QDO NAO FOR RODADO U_UPDPCO
If AKG->(FieldPos("AKG_ENTIDA")) == 0
	Return(.T.)
Else
	dbSelectArea("SX2")
	If !dbSeek("AL6")
		RestArea(aAreaSX2)	
		RestArea(aArea)	
		Return .T.
	EndIf
	RestArea(aArea)	
EndIf

aAreaAL6 := AL6->(GetArea())

dbSelectArea("AK3")
dbGoto(nRecAK3)

dbSelectArea("AL6")
dbSetOrder(1)
lRet := ! dbSeek(xFilial("AL6"))  //se nao estiver populado nem entra na validacao

While AL6->(!Eof() .And. AL6_FILIAL == xFilial("AL6"))
	cCpoEntidade := Alltrim(AL6->AL6_CPOITE)
	nCpoAux := (cAliasAK2)->(FieldPos(cCpoEntidade))

	If AL6->AL6_ATIVO=="1" .And. nCpoAux > 0  // Se campo ESTIVER EM USO VALIDA DIR USUARIO

		cChvEntida := (cAliasAK2)->(FieldGet(nCpoAux))

		lRet := PcoEntd__User(cOrcame,cCO,cCOPai,nCheck,cRevisa,AL6->AL6_ENTIDA,cChvEntida,2/*nDireito*/)
		
		If !lRet 
			lContinua := .F.
			Exit
		EndIf
	Else
		lRet := .T. //se campo == NAO USADO
	EndIf
	aAdd(aRet, lRet)

	dbSelectArea("AL6")
	dbSkip()
	
End

If lContinua .And. !Empty(aRet)
	For nY := 1 TO Len(aRet)
	    If ! aRet[nY]
	    	 lRet := .F.
	    	 Exit
	    Else	 
			lRet := aRet[nY]
	    EndIf
	Next    
EndIf

RestArea(aAreaAL6)
RestArea(aAreaAK3)
RestArea(aArea)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Bco_Entidades(aAlias)
Local aEntidAux := MsRelation()
Local aEntidade := {}
Local nX, nScan

For nX := 1 TO Len(aAlias)
	If !Empty( nScan := AScan( aEntidAux, { |x| x[1] == aAlias[nX] } ) )
       aAdd(aEntidade, aClone(aEntidAux[nScan]))
	EndIf
Next

Return(aEntidade)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoCopyDocs(aDocs, aEntidades, cVerAtu, cNextVer, lRevisao, lSimulac)
Local cDirDocs   := MsDocPath()
Local cDrive := ""
Local cFile := ""
Local cFileNew := ""
Local cExtensao := ""
Local cNewArq := ""
Local lCopia
Local nRecNew
Local cNewCod
Local aRecACB := {}
Local nX, nY
Local nScan
Local InicCodObj
Local nSaveSx8   := 0
Local cChaveAKE
Local nRecACC

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retira a ultima barra invertida ( se houver )                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cDirDocs  := MsDocRmvBar( cDirDocs )
InicCodObj := Posicione("SX3", 2, "ACB_CODOBJ", "X3_RELACAO")

//primeiro vou copias os objetos do banco de conhecimento
For nX := 1 TO Len(aDocs)
	For nY := 1 TO Len(aDocs[nX][04])
		If (nScan := AScan( aRecACB, { |x| x[1] == aDocs[nX][04][nY] })) == 0
			dbSelectArea("ACB")
			dbGoto(aDocs[nX][04][nY])
			SplitPath(cDirDocs+"\"+Alltrim(ACB->ACB_OBJETO), @cDrive, @cDirDocs, @cFile, @cExtensao )

			//tem que usar a funcao novamente pois SplitPath sempre atualiza o valor de cDirDocs
			cDirDocs  := MsDocRmvBar( cDirDocs )
			cNewArq := PcoNameFile(@cDirDocs, @cFile, @cExtensao, @cFileNew, cVerAtu, cNextVer, ACB->ACB_OBJETO)
			
			If File(cDirDocs + "\" +Alltrim(ACB->ACB_OBJETO)).And. ;
				!File(cNewArq)			
				lCopia := .F.
				Processa( { || __CopyFile( cDirDocs + "\" +Alltrim(ACB->ACB_OBJETO), ;
											 cNewArq ),;
											 lCopia := File(cNewArq) },;
											  STR0406,STR0407 ,.F.)//"Copiando objeto"###"Aguarde..."
                If lCopia
    				nRecNew := 0
    				cNewCod := If(!Empty(InicCodObj), &(InicCodObj), GetSxeNum("ACB","ACB_CODOBJ"))
					PmsCopyReg("ACB",aDocs[nX][04][nY],{{"ACB_CODOBJ",cNewCod},{"ACB_OBJETO",cFileNew}},@nRecNew)
					While (GetSx8Len() > nSaveSx8)
						ConfirmSX8()
					EndDo
					aAdd(aRecACB, {aDocs[nX][04][nY], nRecNew, cNewCod, ACB->ACB_CODOBJ})
                EndIf
			EndIf
		EndIf
	Next //nY
Next //nx

//Atualizar palavras chave do banco de conhecimento
DbSelectArea("ACC")
dbSetOrder(1)
For nX := 1 TO Len(aRecACB)
	If dbSeek(xFilial("ACC")+aRecACB[nx][4])
		While ACC->(ACC_FILIAL+ACC_CODOBJ==xFilial("ACC")+aRecACB[nx][4])
			nRecACC := ACC->(Recno())
			PmsCopyReg("ACC",ACC->(Recno()),{{"ACC_CODOBJ", aRecACB[nx][3]}},@nRecNew)
			ACC->(dbGoto(nRecACC))
			ACC->(dbSkip())
		End	
	EndIf
Next


//criar os registros de relacionamento para a nova revisao
DbSelectArea("AKE")
dbSetOrder(1)

If lRevisao				
	cChaveAKE := AK1->AK1_CODIGO+AK1->AK1_VERREV
ElseIf lSimulac
	cChaveAKE := AK1->AK1_CODIGO+cNextVer
Else
	cChaveAKE := AK1->AK1_CODIGO+AK1->AK1_VERSAO
EndIf
dbSeek(xFilial("AKE")+cChaveAKE)
cEntidade:="AKE"
aChavDoc := aClone(aEntidades[1][2])
cCodEnt  := MaBuildKey( cEntidade, aChavDoc ) 
cCodEnt  := PadR( cCodEnt, Len( AC9->AC9_CODENT ) )

//sempre o primeiro elemento do array aDocs se refere a tabela AKE
For nx := 1 TO Len(aDocs[1][5])   //onde esta gravado aRecAC9
	dbSelectArea("AC9")
	dbGoto(aDocs[1][5][nx])
	cCodObjAnt := AC9->AC9_CODOBJ
	cCodObjAtu := PcoCodAtu(cCodObjAnt, aRecACB)
	If !Empty(cCodObjAtu)
		PmsCopyReg("AC9",aDocs[1][5][nx],{{"AC9_CODOBJ",cCodObjAtu},{"AC9_CODENT",cCodEnt}},@nRecNew)
	EndIf	
Next

//do segundo elemento em diante do array aDocs se refere a tabela AK3
dbSelectArea("AK3")
cEntidade:="AK3"
aChavDoc := aClone(aEntidades[2][2])

For nY := 2 TO Len(aDocs)

	If !Empty(aDocs[nY][5])
		For nx := 1 TO Len(aDocs[1][5])   //onde esta gravado aRecAC9
			dbSelectArea(AK3)
			dbGoto(aDocs[ny][3])
			cCodEnt  := MaBuildKey( cEntidade, aChavDoc ) 
			cCodEnt  := PadR( cCodEnt, Len( AC9->AC9_CODENT ) )
			dbSelectArea("AC9")
			dbGoto(aDocs[ny][5][nx])
			cCodObjAnt := AC9->AC9_CODOBJ
			cCodObjAtu := PcoCodAtu(cCodObjAnt, aRecACB)
			If !Empty(cCodObjAtu)
				PmsCopyReg("AC9",aDocs[ny][5][nx],{{"AC9_CODOBJ",cCodObjAtu},{"AC9_CODENT",cCodEnt}},@nRecNew)
			EndIf	
		Next //nx
	EndIf
Next //nY

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoCodAtu(cCodObjAnt, aRecACB)
Local cCodObj := "", nScan := 0

nScan := aScan( aRecACB, { |x| x[4] == cCodObjAnt})
If nScan > 0
	cCodObj := aRecACB[nScan][3]
Else
	Aviso(STR0404, STR0405+cCodObjAnt, {"Ok"})	//"Erro na Copia"###"Nao encontrado o objeto correspondente ao "
EndIf

Return(cCodObj)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoNameFile(cDirDocs, cFile, cExtensao, cFileNew, cVerAtu, cNextVer, cObjeto)
Local cNewArq := ""
Local cPlanilha := ""
Local cVerPla := ""
Local cArqNovo := ""
Local aArqObj := {"","",""}

cObjeto := Alltrim(cObjeto)
aArqObj := PcoEstr_Name(cObjeto)
cPlanilha := aArqObj[1]
cVerPla   := aArqObj[2]
cArqNovo  := aArqObj[3]

If At("["+Alltrim(AKE->AKE_ORCAME)+"]["+cVerAtu+"]", cObjeto) > 0 .OR. ;
    Empty(cPlanilha+cVerPla)
	cNewArq := cDirDocs + "\" + "["+Alltrim(AKE->AKE_ORCAME)+"]["+cNextVer+"]"+cArqNovo
	cFileNew := "["+Alltrim(AKE->AKE_ORCAME)+"]["+cNextVer+"]"+cArqNovo
Else
	If cPlanilha+cVerPla <> Alltrim(AKE->AKE_ORCAME)+cNextVer
		cNewArq := cDirDocs + "\" + "["+Alltrim(AKE->AKE_ORCAME)+"]["+cNextVer+"]"+cArqNovo
		cFileNew := "["+Alltrim(AKE->AKE_ORCAME)+"]["+cNextVer+"]"+cArqNovo
	Else
		MsgStop(STR0402+"["+Alltrim(AKE->AKE_ORCAME)+"]["+cNextVer+"]"+cArqNovo+STR0403)//"Erro ao definir nome do arquivo: "###" . Ja existente!)"
	EndIf
EndIf	

Return(cNewArq)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoEstr_Name(cObjeto)
Local aEstrNome := {"","",""}
Local nPos1, nPos2, nPos3
If Left(cObjeto,1)=="[" .And. At("][",cObjeto)>0
	nPos1 := 1
	nPos2 := At("][",cObjeto)
	nPos3 := At("]",Subs(cObjeto, nPos2+2))
	aEstrNome[1] := Subs(cObjeto,nPos1+1,nPos2-2)
	aEstrNome[2] := Subs(cObjeto,nPos2+2,nPos3-1)	
	aEstrNome[3] := Subs(cObjeto,nPos2+2+nPos3)
Else
	aEstrNome[3] := cObjeto
EndIf
Return(aEstrNome)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PCOCliqLan ºAutor  ³Gustavo Henrique    º Data ³ 10/10/05 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Atualiza a coluna da aCols com o campo selecioando no     º±±
±±º          ³ painel lateral com a estrutura da tabela.                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ nTipo    : 1 - Configuracao de lancamentos                º±±
±±º          ³            2 - Configuracao de bloqueios                  º±±
±±º          ³ oTree    : Objeto tree com a estrutura da tabela          º±±
±±º          ³ aHeadTmp : aHeader com o cabecalho do aCols posicionado   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCO - Configuracao de lancamento / bloqueio               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOCliqLan(nTipo,oTree,aHeadTmp)
                         
local oGDTmp
local cColuna := ""
local cCampo  := ""
     
// Cria um objeto de GetDados temporario a partir da GetDados de origem: lancamento ou bloqueio
oGDTmp  := Iif( nTipo == 1, oGDAKC, oGDAKI )

// Guarda o conteudo da coluna da aCols e o nome do campo da tabela selecionada no painel lateral
cColuna := Alltrim(oGDTmp:aCols[oGDTmp:nAt][oGdTmp:oBrowse:nColPos])
cCampo  := Alltrim(Substr(oTree:GetCargo(),4,Len(oTree:GetCargo())))

// Soma o campo selecionado no conteudo do campo no aCols posicionado       
oGDTmp:aCols[oGDTmp:nAt][oGdTmp:oBrowse:nColPos] := PadR( cColuna + cTable + "->" + cCampo, TamSX3(aHeadTmp[oGdTmp:oBrowse:nColPos][2])[1] )

// Restaura o objeto da GetDados utilizado a partir das alteracoes realizadas no objeto temporario
if nTipo == 1
	oGDAKC := oGDTmp
else
	oGDAKI := oGDTmp
endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PCOParseFil ºAutor ³ Bruno / Gustavo  º Data ³  27/10/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Converter uma expressao simples de filtro em Advpl para    º±±
±±º          ³ formato de Query - SQL                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Filtro de origem em Advpl                          º±±
±±º          ³ EXPC2 - Nome da tabela para montar e executar uma query    º±±
±±º          ³         de teste utilizando a expressao final SQL.         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ EXPC1 - Filtro de retorno em SQL (se vazio, indica que     º±±
±±º          ³         a expresao nao pode ser convertida)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCORunCube - Consultas e relatorios de cubos gerenciais    º±±
±±º          ³ Esta rotina deve ser utilizada para tentar interpretar     º±±
±±º          ³ filtros criados pelo usuario (como os da SetPrint,por      º±±
±±º          ³ exemplo) e o uso deve ser da seguinte forma:               º±±
±±º          ³                                                            º±±
±±º          ³ cFiltro := PcoParseFil(cFiltroAdvPl,cAlias)                º±±
±±º          ³ cQuery  := "SELECT * From "+RetSqlName(cAlias)+ " "+cAlias º±±
±±º          ³ cQuery  := "where "+Condicao padrao.                       º±±
±±º          ³ If !Empty(cFiltro)                                         º±±
±±º          ³    cQuery  := " AND ("+cFiltro+")"                         º±±
±±º          ³ Endif                                                      º±±
±±º          ³                                                            º±±
±±º          ³ Se o cFiltro estiver vazio deve ser interpretado o         º±±
±±º          ³ cFitlroAdvPl quando lido o retorno da query.               º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoParseFil( cFiltOri, cTabela )

Local aOpcoes		:= {".OR.",".AND.",".NOT.","+","-","/","*","SUBSTRING","SUBSTR","=","LEFT","RIGHT","$","ALLTRIM","LTRIM","RTRIM","TRIM","DTOS"}
Local cFiltro		:= ""  
Local cTestar		:= ""	// String parcial para testar parenteses
Local cQuery    	:= ""
Local cFltTmp		:= Upper( Alltrim( cFiltOri ) )		
Local nLenFlt		:= 0
Local nX,nY			:= 0	// Contadores genericos
Local nPars			:= 0
Local nLenOpcoes	:= Len( aOpcoes )
Local lFirstChar	:= .F.
Local lFiltroOK		:= .T.
Local lOracle	 	:= "ORACLE"   $ Upper(TCGetDB())
Local lPostgres 	:= "POSTGRES" $ Upper(TCGetDB())
Local lDB2		 	:= "DB2"      $ Upper(TCGetDB())
Local lPCOFiltOri := ExistBlock("PCOFiltOri")

//cFltTmp	:= StrTran( cFltTmp, "DTOS"	, ""	)
cFltTmp := StrTran( cFltTmp, "!="	, "<>"		)
cFltTmp := StrTran( cFltTmp, "#"	, "<>"		)
cFltTmp	:= StrTran( cFltTmp, "!"	, ".NOT."	)
cFltTmp := StrTran( cFltTmp, "$"	, " $ "		) 

If ExistBlock("PCOFiltOri")
	cFltTmp :=	ExecBlock("PCOFiltOri",.F.,.F.,cFltTmp)
EndIf	
                           
//Verificar se esta expressao ja foi avaliada para esta tabela
If (nPosQry := Ascan(aQueryCache,{ |x| x[1] == cTabela+cFiltOri})) > 0
	//Se foi avaliada 
	If aQueryCache[nPosQry,2]	
		cFiltro  := aQueryCache[nPosQry,3]		
	Else
		cFiltro	:=	""	
	Endif
	Return cFiltro
Endif
nLenFlt := Len( cFltTmp )

For nX := 1 To nLenFlt

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ignora os primeiros caracteres se sao parentesis.  ³
	//³Por exemplo : (((1=2 .....                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lFirstChar
		lFirstChar	:=	SubStr(cFltTmp,nX,1)<> "("
	ElseIf Substr(cFltTmp,nX,1) == "("				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se antes do parentesis achado existe algum operador cosiderado valido (que o banco³
		//³conseguira resolver). Por exemplo ".Or.(" ou ".And.(((" .ou ".NOT.". E todos os definidos  ³
		//³em aOpcoes, considerando os parentesis ja lidos. (variavek nPars).                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nY:= 1 To nLenOpcoes
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³O Replicate(nPars,"(") server para adicionar os parentesis ja ³
			//³lidos da expressao (".Or." e tao valido quanto ".Or.(((").    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTestar   := aOpcoes[nY]+Replicate("(",nPars)
			lFiltroOk := (Right(cFiltro,Len(cTestar)) ==  cTestar)
			If lFiltroOk
				Exit
			Endif          			
		Next nY
		If !lFiltroOk
			Exit
		EndIf
	EndIf
	cFiltro	+=	Substr(cFltTmp,nX,1)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Acumula a quantidade de parentesis consecutivos ou zera a con-³
	//³tagem em caso do caratcer lido nao ser um parametro.          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Substr(cFltTmp,nX,1) == "("
		nPars++
	Else
		nPars := 0			
	EndIf	
Next nX

If lFiltroOk 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz as conversoes das expresoes conhecidas de AdvPl para SQL. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltro := Upper(cFiltro)
	cFiltro := StrTran(cFiltro,	".OR."	, " OR "	)
	cFiltro := StrTran(cFiltro,	".AND."	, " AND "	)
	cFiltro := StrTran(cFiltro,	".NOT."	, " NOT "	)
	cFiltro := StrTran(cFiltro,	"=="	, "="		)
	cFiltro	:= StrTran(cFiltro,	"->"	, "."		)
	cFiltro	:= StrTran(cFiltro,	"DTOS"	,""			)
	cFiltro	:= StrTran(cFiltro,	'"'		,"'"		)

	If lOracle .Or. lPostgres .Or. lDB2
        cFiltro	:=	StrTran( cFiltro,"SUBSTRING","SUBSTR")
	Else
        cFiltro	:=	StrTran( cFiltro,"SUBSTR","SUBSTRING")
	Endif		       
                                                              
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Testa a expressao apos converter de Advpl para SQL, caso nao esteja ok, retorna a string vazia ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT 1 "
	cQuery += " FROM " + RetSQLName(cTabela) + " " + cTabela
	cQuery += "  WHERE "
	cQuery += If( SubStr(cTabela,1,1)=="S", SubStr(cTabela,2,2),cTabela) + "_FILIAL" + "='" + xFilial(cTabela) + "'"
	cQuery += " AND " + cFiltro	// Adiciona expressao de filtro convertida para SQL
	cQuery	:=	ChangeQuery(cQuery)
	If TcSQLExec( cQuery ) == 0
		lFiltroOK := .T.
	Else
		cFiltro   := ""	
	EndIf					    

Else 

	cFiltro := ""	
	
Endif          

AAdd(aQueryCache,{cTabela+cFiltOri,lFiltroOk,cFiltro})
Return( cFiltro )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Verif_Bloqueio ºAutor  ³Paulo Carnelossi º Data ³ 22/02/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se ira bloquear processo linha a linha quando for  º±±
±±º          ³uma grade (exemplo pedido de compras ou nota fiscal de      º±±
±±º          ³entrada                                                     º±±
±±º          ³O procedimento normal e validar o bloqueio sempre, mas por  º±±
±±º          ³performance e para agilizar digitacao nos casos de grade    º±±
±±º          ³pode ser validado no pressionar do botao OK (TudOK)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Verif_Bloqueio(lVldLinGrade)
Local lVldBloq := .T.
//considerando que a tabela AKA ja esta posicionado no processo / item
If 		lVldLinGrade .And. ; //se esta na validacao linha da Grade (LinOK)
			(AKA->(FieldPos("AKA_GRADE")) > 0 ) .And. ;
			(AKA->(FieldPos("AKA_VLDBLQ")) > 0 ) .And. ;
			AKA->AKA_GRADE == "1" /*1=Sim*/ .And. ;
			AKA->AKA_VLDBLQ <> "1" /*1-Por Linha 2-Por Grade*/ 
			lVldBloq  := .F.
EndIf
Return (lVldBloq)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoBlqFim      ºAutor  ³Paulo Carnelossi º Data ³ 23/02/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se ira bloquear processo no final da digitacao da  º±±
±±º          ³grade (exemplo pedido de compras ou nota fiscal de entrada  º±±
±±º          ³                                                            º±±
±±º          ³O procedimento normal e validar o bloqueio sempre, mas por  º±±
±±º          ³performance e para agilizar digitacao nos casos de grade    º±±
±±º          ³pode ser validado no pressionar do botao OK (TudOK)         º±±
±±º          ³                                                            º±±
±±º          ³//aProcItPco := { {"000054","07"},{"000054","05"},;         º±±
±±º          ³{"000054","01"} }                                           º±±
±±º          ³//onde o Elem 01 = Codigo do Processo                       º±±
±±º          ³//       Elem 02 = Item do Processo                         º±±
±±º          ³//que deveriam ser validados na linha OK                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoBlqFim(aProcItPco)
//aProcIt := { {"000054","07"},{"000054","05"},{"000054","01"} }
//onde o Elem 01 = Codigo do Processo
//       Elem 02 = Item do Processo
Local aArea := GetArea()
Local nX
Local aAreaAKA
Local nRet := 0
Local aRet := Array(Len(aProcItPco))

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"
	aFill(aRet, 0)
	aAreaAKA := AKA->(GetArea())
	dbSelectArea("AKA")
	dbSetOrder(1)
	
	For nX := 1 TO Len(aProcItPco)
		If dbSeek(xFilial("AKA")+aProcItPco[nX, 1]+aProcItPco[nX, 2])
			If 	AKA->(FieldPos("AKA_GRADE")) > 0  .And. ;
				AKA->(FieldPos("AKA_VLDBLQ")) > 0  .And. ;
				AKA->AKA_GRADE == "1" /*1=Sim*/ .And. ;
				AKA->AKA_VLDBLQ == "2" /*1-Por Linha 2-Por Grade*/
				aAdd(aRet, 1)
			Else
	    		aAdd(aRet, 0)
	    	EndIf   		
	    Else
	    	aAdd(aRet, 0)
	   	EndIf   		
	Next
	
	RestArea(aAreaAKA)
	
	For nX := 1 TO Len(aRet)
		nRet += aRet[nX]
	Next

EndIf

RestArea(aArea)

Return (nRet > 0)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function AcessAK2_CC_CV_IC(lVisualiza)
Local lRet := .T.
Local nPosCta := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CO"})
Local nPosCC := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CC"})
Local nPosIC := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_ITCTB"})
Local nPosCV := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_CLVLR"})
Local cCtaOrc := Space(Len(AK2->AK2_CO))
Local cCCusto := Space(Len(AK2->AK2_CC))
Local cItCtb := Space(Len(AK2->AK2_ITCTB))
Local cClVlr := Space(Len(AK2->AK2_CLVLR))
Local lMore  
Local nPosUni, nQtd  
Local cUniOrc, cEnt
Local aNPosEnts := {}, aCEnts := {}      

If(AK2->(FieldPos("AK2_UNIORC")) >  0)
	nPosUni := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])=="XK2_UNIORC"})
	cUniOrc := Space(Len(AK2->AK2_UNIORC))
EndIf

// Verifica a quantidade de entidades contabeis
If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf 

If nQtdEntid > 4
	aNPosEnts := Array(nQtdEntid)
	aCEnts		:= Array(nQtdEntid)

	For nQtd := 5 To nQtdEntid 
		cEnt := "AK2->AK2_ENT"+STRZERO(nQtd,2) 

		aNPosEnts[nQtd] := aScan(oGd[2]:aHeader,{|x| AllTrim(x[2])== "XK2_ENT"+STRZERO(nQtd,2)}) 
		aCEnts[nQtd] := Space(Len(&cEnt))

		If (aNPosEnts[nQtd] > 0)
			aCEnts[nQtd] := oGd[2]:aCols[1, aNPosEnts[nQtd]]
		EndIf
	Next
EndIf

If nPosCta > 0 
	cCtaOrc := oGd[2]:aCols[1, nPosCta]
EndIf

If nPosCC > 0 
	cCCusto := oGd[2]:aCols[1, nPosCC]
EndIf

If nPosIC > 0 
	cItCtb := oGd[2]:aCols[1, nPosIC]
EndIf

If nPosCV > 0 
	cClVlr := oGd[2]:aCols[1, nPosCV]
EndIf   

If nPosUni > 0 
	cUniOrc := oGd[2]:aCols[1, nPosUni]
EndIf

If !Empty(cCtaOrc)
	dbSelectArea("AK3")
	dbSetOrder(1)
	If MsSeek(xFilial()+AK1->AK1_CODIGO+cRevisa+cCtaOrc)
		lMore := .T.
		While lMore
		    // verifica centro de custo
			lRet := !Empty(cCCusto)
			If lRet
				lRet := PcoCC_User(AK1->AK1_CODIGO,AK3->AK3_CO,AK3->AK3_PAI,2,"CCUSTO",cRevisa,cCCusto,If(lVisualiza, 1, 2) )
				If ! lRet
		    	   Exit
		        EndIf
			EndIf
			//verifica item contabil
			lRet := !Empty(cItCtb)
			If lRet
				lRet := PcoIC_User(AK1->AK1_CODIGO,AK3->AK3_CO,AK3->AK3_PAI,2,"ITMCTB",cRevisa,cItCtb,If(lVisualiza, 1, 2) )
				If ! lRet
		    	   Exit
			    EndIf
			EndIf
		    //verifica classe de valor
		    lRet := !Empty(cClVlr)
			If lRet
				lRet := PcoCV_User(AK1->AK1_CODIGO,AK3->AK3_CO,AK3->AK3_PAI,2,"CLAVLR",cRevisa,cClVlr,If(lVisualiza, 1, 2) )
				If 	! lRet 
		    	   Exit
			    EndIf
			EndIf   

			//verifica Unidade Orcamentaria
			If !Empty(cUniOrc) .Or. !Empty(aCEnts)
				lRet := PcoUserEtd(cUniOrc,aCEnts)
				If 	! lRet 
		    	   Exit
			    EndIf
			EndIf  

			//Se nao sair em nenhum if encerra o laco e retorna .T.
			lRet  := .T.
			lMore := .F.
		End	
	EndIf
EndIf	    

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoChkBlq ºAutor  ³Paulo Carnelossi    º Data ³  27/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Implementacao da funcao PcoChkBlq() que  objetiva eliminar  º±±
±±º          ³os registros referente a lancamentos de bloqueio que por    º±±
±±º          ³alguma anormalidade nao foram aproveitados pela             º±±
±±º          ³funcao pcodetlan() ou por queda do sistema no momento da    º±±
±±º          ³gravacao dos lancamentos normais.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoChkBlq()
Local	aArea     := GetArea()
Local	aAreaAKD  := AKD->(GetArea())
Local 	cQuery    := ""
#IFDEF TOP
	Local lQuery := ( TcGetDb() # "AS/400" .and. TCGetDB()!="SYBASE" )
#ELSE
	Local lQuery := .F.	
#ENDIF                     

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"

	If AKD->(FieldPos("AKD_LCTBLQ")) > 0
	
		dbSelectArea("AKD")
		dbSetOrder(11)
		If dbSeek(xFilial("AKD")+"1")  // 1=Lancamento de Bloqueio
		
			If lQuery
				cQuery 	:= "  SELECT R_E_C_N_O_ REG_AUX "
				cQuery 	+= "  FROM " + RetSQLName("AKD") + " " + "AKD"
				cQuery 	+= "  WHERE "
				cQuery 	+= "  AKD_FILIAL = '"+xFilial("AKD")+"' AND "
				cQuery 	+= "  AKD_LCTBLQ = '1' AND "
				cQuery 	+= "  D_E_L_E_T_ <> '*' "
				cQuery 	+= "  ORDER BY  " + SqlOrder(AKD->(IndexKey()))			
				cQuery := ChangeQuery(cQuery)                
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Fecha o alias da query, para executá-la com o mesmo alias ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "AKD_Qry", .T., .T. )
				AKD_Qry->(dbGoTop())
				
				While AKD_Qry->(!Eof())
				   
					dbSelectArea("AKD")
					dbGoto(AKD_Qry->REG_AUX)
					
					If MsRLock()
						PcoDelBlq(AKD->(Recno()))
					EndIf
					
					dbSelectArea("AKD_Qry")
					AKD_Qry->(dbSkip())
	
				End
				
				//apos processar query fecha o alias correspondente
				dbSelectArea("AKD_Qry")
				DbCloseArea()
				dbSelectArea("AKD")
				
			Else	
						
				While AKD->(!Eof() .And. AKD_FILIAL+AKD_LCTBLQ ==xFilial("AKD")+"1")  // 1=Lancamento de Bloqueio 
					If MsRLock()
						PcoDelBlq(AKD->(Recno()))
					EndIf
					dbSelectArea("AKD")
					AKD->(dbSkip())
				End
				
			EndIf
		
		EndIf
		
	EndIf

EndIf

RestArea(aAreaAKD)
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoDelBlq ºAutor  ³Paulo Carnelossi    º Data ³  28/03/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao utilizada por PcoFreeBlq() e PcoChkBlq() para apagar º±±
±±º          ³lancamentos referente a bloqueios                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoDelBlq(nRecAKD)

dbSelectArea("AKD")
dbGoto(nRecAKD)
If AKD->(! Deleted())
	If AKD->AKD_LCTBLQ=='1'

		If AKD->AKD_STATUS == '1'
			PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{-AKD->AKD_VALOR1,-AKD->AKD_VALOR2,-AKD->AKD_VALOR3,-AKD->AKD_VALOR4,-AKD->AKD_VALOR5},AKD->AKD_DATA)
		EndIf
		RecLock("AKD",.F.,.T.)
		dbDelete()
		MsUnlock()

	EndIf
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAjstEntd ºAutor  ³Paulo Carnelossi  º Data ³  20/04/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verica se existe campo AKG_ENTIDA na tabela AKG e em caso  º±±
±±º          ³ positivo se estiver em branco popula com "2"controle total º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoAjstEntd()
Local aArea := GetArea()
#IFDEF TOP
Local cQuery
#ENDIF

If AKG->(FieldPos("AKG_ENTIDA")) > 0
	#IFDEF TOP

	cQuery := " SELECT R_E_C_N_O_ "
	cQuery += " FROM " + RetSQLName("AKG") + " AKG "
	cQuery += "  WHERE "
	cQuery	+=	" AKG_FILIAL='"+xFilial('AKG')+"' AND "	
	cQuery += "  AKG_ENTIDA = ' ' AND"
	cQuery	+=	" D_E_L_E_T_= ' ' "
	
	cQuery	:=	ChangeQuery(cQuery)
   	
   	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
   	dbSelectArea("QRYTRB")
   	dbGoTop()
    
    While !Eof()
     
    	dbSelectArea("AKG")
    	dbGoto(QRYTRB->R_E_C_N_O_) 
	    RecLock("AKG", .F.)
	    AKG->AKG_ENTIDA := "2"
	    MsUnLock()
	    
	   	dbSelectArea("QRYTRB")
	   	QRYTRB->(dbSkip())
	   	
	End

   	dbSelectArea("QRYTRB")
	DbCloseArea()   

	#ENDIF
EndIf	

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoProcRelacºAutor ³Paulo Carnelossi   º Data ³  23/05/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna um array contendo os processos filhos que serao     º±±
±±º          ³chamados nesta rotina para na primeira vez que executar     º±±
±±º          ³PcoIniLan() abrir todos os arquivos envolvidos na transacao,º±±
±±º          ³por isso,  deve ser feito unicamente na primeira PcoIniLan()º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoProcRelac(cProcesso)
Local aProcFilhos := {}

Do Case

	Case cProcesso == "000001"  // ---> "FINA040" - "CONTAS A RECEBER"
	
	Case cProcesso == "000002"  // ---> "FINA050" - "CONTAS A PAGAR"
	
	Case cProcesso == "000003"  // ---> "FINA060" - "TRANSFERENCIAS - FINANCEIRO"
	
	Case cProcesso == "000004"  // ---> "FINA070" - "BAIXAS A RECEBER"
	
	Case cProcesso == "000005"  // ---> "FINA080" - "BAIXAS A PAGAR"
	
	Case cProcesso == "000006"  // ---> "FINA090" - "BAIXAS A PAGAR AUTOMATICA"
	
	Case cProcesso == "000007"  // ---> "FINA100" - "MOVIMENTACAO BANCARIA"
	
	Case cProcesso == "000008"  // ---> "FINA171" - "APLICACOES FINANCEIRAS"
	
	Case cProcesso == "000009"  // ---> "FINA181" - "RESGATE DE APLICACOES"
	
	Case cProcesso == "000010"  // ---> "FINA182" - "APROPRIACAO DE EMPRESTIMO"
	
	Case cProcesso == "000011"  // ---> "FINA183" - "ESTORNO DE APROPRIACAO DE EMPRESTIMO"
	
	Case cProcesso == "000012"  // ---> "FINA110" - "BAIXAS A RECEBER AUTOMATICA"
	
	Case cProcesso == "000014"  // ---> "FINA280" - "FATURAS A RECEBER"
	     aAdd(aProcFilhos, "000001")  // ---> "FINA040" - "CONTAS A RECEBER"
	     aAdd(aProcFilhos, "000004")  // ---> "FINA070" - "BAIXAS A RECEBER"
	     
	Case cProcesso == "000015"  // ---> "FINA290" - "FATURAS A PAGAR"
	
	Case cProcesso == "000016"  // ---> "FINA330" - "COMPENSACAO CR"
	
	Case cProcesso == "000017"  // ---> "FINA340" - "COMPENSACAO CP"
	
	Case cProcesso == "000018"  // ---> "FINA450" - "COMPENSACAO ENTRE CARTEIRAS"
	
	Case cProcesso == "000019"  // ---> "FINA350" - "VARIACAO MONETARIA"
	
	Case cProcesso == "000020"  // ---> "FINA430" - "RETORNO DE COMUNICACAO BANCARIA A PAGAR"
	
	Case cProcesso == "000021"  // ---> "FINA050" - "CONTAS A PAGAR - RATEIO"//"Rateio"
	
	Case cProcesso == "000022"  // ---> "FINA300" - "RETORNO DE COMUNICACAO BANCARIA (SISPAG)"
	
	Case cProcesso == "000050"  // ---> "MATA125" - "CONTRATO DE PARCERIA"
	
	Case cProcesso == "000051"  // ---> "MATA110" - "SOLICITACAO DE COMPRAS"
	
	Case cProcesso == "000052"  // ---> "MATA121" - "PEDIDO DE COMPRAS"
	                                    
	Case cProcesso == "000053"  // ---> "MATA122" - "AUTORIZACAO DE ENTREGA"
	
	Case cProcesso == "000054"  // ---> "MATA103" - "DOCUMENTO DE ENTRADA"
	
	Case cProcesso == "000055"  // ---> "MATA097" - "LIBERACAO DE PEDIDO DE COMPRAS"
	
	Case cProcesso == "000080"  // ---> "RSPA100" - "LIBERACAO DE PEDIDO DE COMPRAS" //"Cadastro de vagas para contratacao"
	
	Case cProcesso == "000082"  // ---> "CTBA105" - "Contabilizacao"
	
	Case cProcesso == "000083"  // ---> "CSAA090" - "Quadro de Funcionarios"
	
	Case cProcesso == "000084"  // ---> "GPEA010" - "Cadastro de Funcionarios"
	
	Case cProcesso == "000085"  // ---> "GPEM120" - "Fechamento mensal da folha"
	
	Case cProcesso == "000100"  // ---> "MATA410" - "PEDIDO DE VENDAS"
	
	Case cProcesso == "000101"  // ---> "MATA461" - "NOTA FISCAL DE SAIDA"
	
//	Case cProcesso == "000102"  // ---> "MATA520" - "EXCLUSAO DE NOTA FISCAL DE SAIDA"
	
	Case cProcesso == "000150"  // ---> "MATA105" - "Solicitacao ao armazem"
	
	Case cProcesso == "000151"  // ---> "MATA240" - "MOVIMENTOS INTERNOS"
	
	Case cProcesso == "000152"  // ---> "MATA250" - "PRODUCAO"
	
	Case cProcesso == "000153"  // ---> "MATA340" - "ACERTO DO INVENTARIO"
	
	Case cProcesso == "000250"  // ---> "MATA953" - "APURACAO DE ICMS"
	
	Case cProcesso == "000251"  // ---> "MATA955" - "APURACAO DE IPI"
	
	Case cProcesso == "000252"  // ---> "PCOA100" - "PLANILHA ORCAMENTARIA"
	
	Case cProcesso == "000255"  // ---> "PCOA330" - "Importacao CTB"
	
	Case cProcesso == "000300"  // ---> "MATA467N" - "NOTA DE SAIDA MANUAL E DE BENDEFICIAMENTO A CLIENTE"
	
	Case cProcesso == "000301"  // ---> "MATA462N" - "REMITO DE SAIDA MANUAL E DE BENDEFICIAMENTO A CLIENTE"
	
	Case cProcesso == "000302"  // ---> "MATA462DN" - "REMITO DE DEVOLUCAO (FATURAMENTO)"
	
	Case cProcesso == "000303"  // ---> "MATA462R" - "REMITO DE RETORNO SIMBOLICO (FATURAMENTO)"
	
	Case cProcesso == "000304"  // ---> "MATA462TN" - "REMITO DE TRANSFERENCIA"
	
	Case cProcesso == "000305"  // ---> "MATA102DN" - "REMITO DE DEVOLUCAO (COMPRAS)"
	
	Case cProcesso == "000306"  // ---> "MATA101N" - "NOTA DE ENTRADA MANUAL"
	
	Case cProcesso == "000307"  // ---> "MATA102N" - "REMITO DE ENTRADA MANUAL E DE BENEFICIAMENTO A CLIENTE"
	
	Case cProcesso == "000308"  // ---> "MATA465N" - "NOTA DE DEBITO A CLIENTE"
	
	Case cProcesso == "000309"  // ---> "MATA465N" - "NOTA DE CREDITO A CLIENTE"
	
	Case cProcesso == "000310"  // ---> "MATA466N" - "NOTA DE DEBITO A FORNECEDOR"
	
	Case cProcesso == "000311"  // ---> "MATA466N" - "NOTA DE CREDITO A FORNECEDOR"
	
	Case cProcesso == "000312"  // ---> "MATA466N" - "RECIBO DE SERVICOS (COMPRAS)"
	
	Case cProcesso == "000350"  // ---> "PMSA110" -  "Geracao de projeto"

EndCase

Return(aProcFilhos)	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MontaQryAK2 ºAutor  ³Bruno Sobieski    º Data ³  18/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Query para carregar itens orcamentarios                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MontaQryAK2(cRevisa,cCO,cWhere,cGroupBy,cOrder)
Local cQuery	:=	" SELECT MIN(AK2_ID) AK2_ID "
Local nX			:=	1
Local nY			:=	1
Local aPeriodos	:=	PcoRetPer()
Local aStruct	:=	AK2->(DbStruct())
Local cQryAux   := " SELECT AK2_ID AS AK2_ID "
DEFAULT cGroupBy := "SQ.AK2_ID"
DEFAULT cOrder := "SQ.AK2_ID"

cCmpAK2Min	:=	""
For nX := 1 To Len(aStruct)             
	If Alltrim(aStruct[nX,2]) <> "M" .And. Alltrim(aStruct[nX,1]) <> "AK2_ID" .And. Alltrim(aStruct[nX,1]) <> "AK2_FORMUL"
		cCmpAK2Min	+=	" , MIN("+Alltrim(aStruct[nX,1])+") AS "+Alltrim(aStruct[nX,1]) 
		cQryAux += " , "+Alltrim(aStruct[nX,1])+" AS "+Alltrim(aStruct[nX,1]) 
	Endif                                    
Next	

cQuery	+=	cCmpAK2Min

For nX :=1 To Len(aPeriodos)
	cQuery	+=	",SUM(P"+StrZero(nX,2)+") AS P"+StrZero(nX,2)
Next
cQuery		+=	" FROM ("
For nX :=1 To Len(aPeriodos)
	cQuery	+= cQryAux + " , "          // "(SELECT AK2.*,"
	For nY:=1 To nX-1
		cQuery	+=	"0 AS P"+StrZero(nY,2)+","
	Next
	cQuery	+=	"AK2_VALOR AS P"+StrZero(nX,2)+Iif(nX==Len(aPeriodos),"",",")
	For nY:=nX+1 To Len(aPeriodos)
		cQuery	+=	"0 AS P"+StrZero(nY,2)+Iif(nY==Len(aPeriodos),"",",")
	Next         
	cQuery	+=	" FROM "+RetSqlName("AK2") + " AK2"
	cQuery	+=	" WHERE AK2_FILIAL='"+xFilial('AK2')+"' AND AK2_ORCAME='"+AK1->AK1_CODIGO+"'"  
	cQuery	+=	" AND AK2_VERSAO='"+ cRevisa +"' "
	If !Empty(cCo)
		cQuery	+=	" AND AK2_CO='"+ cCo +"'"
	ElseIf !Empty(cWhere)
		cQuery	+=	 cWhere 
	Endif
	cQuery	+=	" AND AK2_PERIOD='"+ DTOS(CTOD(Substr(aPeriodos[nX],1,10))) +"'"
	cQuery	+=	" AND D_E_L_E_T_=' '"
	cQuery	+=	" UNION "+CRLF
Next                               
cQuery	:=	Substr(cQuery,1,Len(cQuery)-Len(" UNION "+CRLF))
cQuery	+=	") SQ GROUP BY "+cGroupBy
If cOrder <> Nil
	cQuery	+=	" ORDER BY "+cOrder
Endif

If Len(cQuery) > 15980
	cQuery	:=	""
Endif	 
Return cQuery


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoPosAK6(cClasse)
Local lRet	:=	.T.                   
Local nPos
If AK6->AK6_CODIGO <> cClasse 
	If (nPos	:=	Ascan(aClassesSt,{|x| x[1] ==cClasse })) > 0
		AK6->(MsGoTo(aClassesSt[nPos,2]))
	Else
		AK6->(DbSetOrder(1))
		lRet	:=	AK6->(MsSeek(xFilial()+cClasse))	
		If lRet
			AAdd(aClassesSt,{cClasse,AK6->(Recno())})
		Endif		
	Endif	  
Endif
Return lRet	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCO_TOT_PARCELA ºAutor³Paulo Carnelossi  º Data ³ 20/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que retorna o valor das parcelas quando o titulo for º±±
±±º          ³desdobramento no contas a pagar                             º±±
±±º          ³utiliza array aParcelas Private dentro do fina050           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCO_TOT_PARCELA()
Local nRetVlr := 0
Local nX

For nX := 1 TO Len(aParcelas)
	nRetVlr += aParcelas[ nX, 2]   //2o elemento eh o valor da parcela
Next

Return(nRetVlr)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoVld_Key_Ref ºAutor ³ Paulo Carnelossi º Data ³ 25/09/06  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao a ser adicionada nos campos AKC_KEYREF/AKI_KEYREF de º±±
±±º          ³forma a minimizar erros de configuracao do lancto/bloqueio  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoVld_Key_Ref()
Local aArea := GetArea()
Local aAreaSIX := SIX->(GetArea())
Local aAreaSX2 := SX2->(GetArea())
Local lRet := .T.
Local cCampo := ReadVar()
Local cArq := ""
Local nInd := 0
Local cChv := ""
Local cCont := ""
Local xVar  := ""

If Alltrim(Subs(cCampo, 4)) $ "AKC_KEYREF|AKI_KEYREF"
	xVar := &(ReadVar())
	If !Empty(xVar)
		cCont := &(xVar)
		cArq := Subs(cCont,1,3)
		nInd := Val(Subs(cCont,4,2))
		cChv := Subs(cCont,6)
		dbSelectArea("SX2")
		dbSetOrder(1)
		lRet := dbSeek(cArq)
		If lRet
			dbSelectArea("SIX")
			dbSetOrder(1)
			lRet := dbSeek(cArq+StrZero(nInd,1))
		EndIf
		If lRet
			lRet := Aviso(STR0291, STR0468+" ["+STR0469+"] ? "+CRLF+;  //"Confirma a configuracao do campo"###"Chave Identificador"
    							STR0470+" : "+cArq+" - "+X2NOME()+CRLF+;  //"Entidade (Tabela)"
    							STR0471+"            : "+StrZero(nInd,1)+" - "+STR0472+" + "+SixDescricao()+CRLF+;//"Indice"##"Filial"
    							STR0473+" : "+cChv+CRLF, {STR0323, STR0324},2,STR0477+" ?",,"CADEADO") == 1  //"Chave a Pesquisar"###"Confirma"###"Cancela"###"Confirma a configuracao"
    	Else
    		Aviso(STR0291, STR0474+" ["+STR0469+"]."+CRLF+;  //"Verifique a configuração do campo"###"Chave Identificador"
    						STR0475+CRLF+CRLF+;  //" Onde as Posicões:"
    							"1-3           = "+STR0470+CRLF+;  //"Entidade (Tabela do Sistema)"
    							"4-5           = "+STR0471+CRLF+;  //"Indice"
    							STR0478+"     = "+STR0473+CRLF, {"Ok"},3,STR0476+"!",,"CADEADO") //"Chave a Pesquisar"###"Configuração Inválida"###"Demais"
    	EndIf	
    EndIf
EndIf

RestArea(aAreaSX2)
RestArea(aAreaSIX)
RestArea(aArea)

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PCOTotCO ºAutor  ³ Gustavo Henrique   º Data ³  28/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Totaliza as contas orcamentarias analiticas e sinteticas   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Planilha orcamentaria                              º±±
±±º          ³ EXPC2 - Versao da planilha                                 º±±
±±º          ³ EXPA3 - Vetor de filtro das CO's                           º±±
±±º          ³         aFilCO[ 1 ] - CO inicial                           º±±
±±º          ³         aFilCO[ 2 ] - CO final                             º±±
±±º          ³ EXPC4 - Processa contas sinteticas                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºRetorno   ³ EXPA1 - Array com as CO's sinteticas/analiticas totalizadasº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOTotCO( cOrcame, cVersao, aFilCO, lProcSint )

Local cQuery 	:= ""

Local nPos		:= 0

Local aTotCO	:= {}			// Vetor com o total das contas orcamentarias
Local aArea		:= GetArea()
Local aAreaAK5	:= AK5->(GetArea())         

Default aFilCO	:= {}
                      
cQuery := "Select "
cQuery += "    AK3.AK3_PAI, AK2.AK2_CO, Sum(AK2.AK2_VALOR) TOT_CO "
cQuery += "From " + RetSqlName("AK3") + " AK3 "
cQuery += "Inner Join " + RetSqlName("AK2") + " AK2 On "
cQuery += "    AK2.AK2_FILIAL = '" + xFilial("AK2") + "' "
cQuery += "And AK2.AK2_ORCAME = '" + cOrcame + "' "
cQuery += "And AK2.AK2_VERSAO = '" + cVersao + "' "
If Len(aFilCO) > 0	// Se passou filtro por CO
	cQuery += "And AK2.AK2_CO BETWEEN '" + aFilCO[1] + "' And '" + aFilCO[2] + "' "
EndIf
cQuery += "And AK2.D_E_L_E_T_ = ' ' "
cQuery += "Where "
cQuery += "    AK3.AK3_FILIAL = '" + xFilial("AK3") + "' "
cQuery += "And AK3.AK3_CO = AK2.AK2_CO "
cQuery += "And AK3.AK3_ORCAME = '" + cOrcame + "' "
cQuery += "And AK3.AK3_VERSAO = '" + cVersao + "' "
cQuery += "And AK3.D_E_L_E_T_ = ' ' "
cQuery += "Group By AK3.AK3_PAI, AK2.AK2_CO "
cQuery += "Order By AK3.AK3_PAI, AK2.AK2_CO "
                                             
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TRB", .T., .T. )
TCSetField( "TRB", "TOT_CO", "N", 14, 2 )

AK5->( dbSetOrder(1) )

Do While TRB->( ! EoF() )
    AAdd( aTotCO, { TRB->AK2_CO, TRB->TOT_CO, TRB->AK3_PAI } )
	nPos := AScan( aTotCO, { |aDet| aDet[1] == TRB->AK3_PAI } )
	If lProcSint .And. nPos == 0
		PCOTotSup( aTotCO[Len(aTotCO),3], cOrcame, cVersao, @aTotCo, aFilCO )
	EndIf
	TRB->( dbSkip() )
EndDo
                        
aSort( aTotCO,,, {|x,y| x[1] < y[1] } )
                 
TRB->( dbCloseArea() )

RestArea( aArea )
RestArea( aAreaAK5 )

Return aTotCO
      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PCOTotSup  ºAutor ³ Gustavo Henrique  º Data ³  28/09/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Monta o array aTotCO com os valores para as contas         º±±
±±º          ³ sinteticas, a partir de uma conta analitica.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPC1 - Conta orcamentaria superior                        º±±
±±º          ³ EXPC2 - Planilha orcamentaria                              º±±
±±º          ³ EXPC3 - Versao da planilha                                 º±±
±±º          ³ EXPA4 - Vetor com o total das contas sinteticas/analiticas º±±
±±º          ³         aTotCO[ n, 1 ] - Conta orcamentaria                º±±
±±º          ³         aTotCO[ n, 2 ] - Total da conta orcamentaria       º±±
±±º          ³         aTotCO[ n, 3 ] - Conta orcamentaria superior       º±±
±±º          ³ EXPA5 - Vetor de filtro das CO's                           º±±
±±º          ³         aFilCO[ 1 ] - CO inicial                           º±±
±±º          ³         aFilCO[ 2 ] - CO final                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOTotSup( cCOSup, cOrcame, cVersao, aTotCo, aFilCO )

Local cQuery	:= ""              
Local nPos		:= 0

AK5->( MsSeek( xFilial("AK5") + cCOSup ) )

cQuery := "Select "
cQuery += "    AK3.AK3_PAI, Sum(AK2.AK2_VALOR) TOT_CO "
cQuery += "From " + RetSqlName("AK3") + " AK3 "
cQuery += "Inner Join " + RetSqlName("AK2") + " AK2 On "
cQuery += "    AK2.AK2_FILIAL = '" + xFilial("AK2") + "' "
cQuery += "And AK2.AK2_ORCAME = '" + cOrcame + "' "
cQuery += "And AK2.AK2_VERSAO = '" + cVersao + "' "
If Len( aFilCO ) > 0	// Se passou filtro por CO
	cQuery += "And AK2.AK2_CO BETWEEN '" + aFilCO[1] + "' And '" + aFilCO[2] + "' "
EndIf
cQuery += "And AK2.D_E_L_E_T_ = ' ' "
cQuery += "Where "
cQuery += "    AK3.AK3_FILIAL = '" + xFilial("AK3") + "' "
cQuery += "And AK3.AK3_ORCAME = '" + cOrcame + "' "
cQuery += "And AK3.AK3_VERSAO = '" + cVersao + "' "
cQuery += "And AK3.AK3_PAI   >= '" + cCOSup + "' "
cQuery += "And AK3.AK3_PAI   <= '" + AllTrim(cCOSup) + Replicate( "Z", (TamSX3("AK2_CO")[1]-Len(AllTrim(cCOSup))) ) + "' "
cQuery += "And AK3.AK3_CO     = AK2.AK2_CO "
cQuery += "And AK3.D_E_L_E_T_ = ' ' "
cQuery += "Group By AK3.AK3_PAI "
cQuery += "Order by AK3.AK3_PAI "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TRB01", .T., .T. )
TCSetField( "TRB01", "TOT_CO", "N", 14, 2 )

Do While TRB01->( ! EoF() )
	nPos := aScan( aTotCO, { |x| x[1] == cCoSup } )
	If nPos == 0
		AAdd(aTotCO, { cCoSup, TRB01->TOT_CO, AK5->AK5_COSUP } )
	Else
		aTotCO[nPos,2] += TRB01->TOT_CO
	EndIf	
    TRB01->( dbSkip() )
EndDo       

TRB01->( dbCloseArea() )
dbSelectArea("AK3")

If !Empty(AK5->AK5_COSUP) .And. ( aScan( aTotCO, { |x| x[1] == AK5->AK5_COSUP } ) == 0 )
	PCOTotSup( AK5->AK5_COSUP, cOrcame, cVersao, @aTotCO, aFilCO )
EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AvisoTimerºAutor  ³Paulo Carnelossi    º Data ³  18/12/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Copia da funcao aviso() (matxfuna.prx) acrescentando timer  º±±
±±º          ³para nao ficar parado na tela de bloqueio do PCO            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION AvisoTimer(cCaption,cMensagem,aBotoes,nSize,cCaption2, nRotAutDefault,cBitmap,nTime,nOpcTimer)
 
Local ny        := 0
Local nx        := 0
Local aSize  := {  {134,304,35,155,35,113,51},;  // Tamanho 1
 {134,450,35,155,35,185,51},; // Tamanho 2
 {227,450,35,210,65,185,99} } // Tamanho 3
Local nLinha    := 0
Local cMsgButton:= ""
Local oGet
Local oTimer

Private oDlgAviso
Private nOpcAviso := 0

DEFAULT nTime 		:= 0
DEFAULT nOpcTimer 	:= 1
 
cCaption2 := Iif(cCaption2 == Nil, cCaption, cCaption2)
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando for rotina automatica, envia o aviso ao Log.          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type('lMsHelpAuto') == 'U'
 lMsHelpAuto := .F.
EndIf
 
If !lMsHelpAuto
 If nSize == Nil
  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  //³ Verifica o numero de botoes Max. 5 e o tamanho da Msg.       ³
  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  If  Len(aBotoes) > 3
   If Len(cMensagem) > 286
    nSize := 3
   Else
    nSize := 2
   EndIf
  Else
   Do Case
   Case Len(cMensagem) > 170 .And. Len(cMensagem) < 250
    nSize := 2
   Case Len(cMensagem) >= 250
    nSize := 3
   OtherWise
    nSize := 1
   EndCase
  EndIf
 EndIf
 If nSize <= 3
  nLinha := nSize
 Else
  nLinha := 3
 EndIf
 DEFINE MSDIALOG oDlgAviso FROM 0,0 TO aSize[nLinha][1],aSize[nLinha][2] TITLE cCaption Of oMainWnd PIXEL
 DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
 @ 0, 0 BITMAP RESNAME "LOGIN" oF oDlgAviso SIZE aSize[nSize][3],aSize[nSize][4] NOBORDER WHEN .F. PIXEL
 @ 11 ,35  TO 13 ,400 LABEL '' OF oDlgAviso PIXEL
 If cBitmap <> Nil
  @ 2, 37 BITMAP RESNAME cBitmap oF oDlgAviso SIZE 18,18 NOBORDER WHEN .F. PIXEL
  @ 3  ,50  SAY cCaption2 Of oDlgAviso PIXEL SIZE 130 ,9 FONT oBold 
 Else
  @ 3  ,37  SAY cCaption2 Of oDlgAviso PIXEL SIZE 130 ,9 FONT oBold 
 EndIf
 If nSize <= 3
  @ 16 ,38  SAY cMensagem Of oDlgAviso PIXEL SIZE aSize[nLinha][6],aSize[nLinha][5]
 Else
  @ 16 ,38  GET oGet VAR cMensagem Of oDlgAviso PIXEL SIZE aSize[nLinha][6],aSize[nLinha][5] READONLY MEMO
 EndIf
If Len(aBotoes) > 1
 TButton():New(1000,1000," ",oDlgAviso,{||Nil},32,10,,oDlgAviso:oFont,.F.,.T.,.F.,,.F.,,,.F.)
EndIf
 ny := (aSize[nLinha][2]/2)-36
 For nx:=1 to Len(aBotoes)
  cAction:="{||nOpcAviso:="+Str(Len(aBotoes)-nx+1)+",oDlgAviso:End()}"
  bAction:=&(cAction)
  cMsgButton:= OemToAnsi(AllTrim(aBotoes[Len(aBotoes)-nx+1]))
  cMsgButton:= IF( ( "&" $ SubStr( cMsgButton , 1 , 1 ) ) , cMsgButton , ( "&"+cMsgButton ) )
  TButton():New(aSize[nLinha][7],ny,cMsgButton, oDlgAviso,bAction,32,10,,oDlgAviso:oFont,.F.,.T.,.F.,,.F.,,,.F.)
  ny -= 35
 Next nx

 //timer para fechar tela aviso na tela de bloqueio do PCO
 If nTime > 0
	oTimer:= TTimer():New(nTime,{|| (nOpcAviso := nOpcTimer, oDlgAviso:End()) },oDlgAviso)
	oTimer:Activate()
 EndIf
 
 ACTIVATE MSDIALOG oDlgAviso CENTERED
 
Else
 If ValType(nRotAutDefault) == "N" .And. nRotAutDefault <= Len(aBotoes)
  cMensagem += " " + aBotoes[nRotAutDefault]
  nOpcAviso := nRotAutDefault
 Endif 
 ConOut(Repl("*",40))
 ConOut(cCaption)
 ConOut(cMensagem)
 ConOut(Repl("*",40))
 AutoGrLog(cCaption)
 AutoGrLog(cMensagem)
EndIf
 
Return (nOpcAviso)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoExistLc ³ Autor ³ Bruno Sobieski       ³ Data ³ 09-02-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se existe lancamento no PCO                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoExistLc(cProcess,cItem,cTipo)
Local lAchou := .F.
Local aArea	:=	GetArea()
DEFAULT cTipo := "2" //Bloqueio

If cTipo == "1"
	DbSelectArea('AKC')
	DbSetOrder(1)
	DbSeek(xFilial()+cProcess+cItem)
	While !lAchou .And. !Eof() .And. AKC_FILIAL+AKC_PROCES+AKC_ITEM == xFilial()+cProcess+cItem
		lAchou	:=	(Alltrim(AKC_ATIVO) == 'LBOK'	)
		DbSkip()
	Enddo
	If !lAchou
		DbSelectArea('AKB')
		DbSetOrder(1)
		lAchou	:= DbSeek(xFilial('AKB')+cProcess+cItem) .and. AKB->AKB_CFGON=="1"
	EndIf
Else
	DbSelectArea('AKI')
	DbSetOrder(1)
	DbSeek(xFilial()+cProcess+cItem)
	While !lAchou .And. !Eof() .And. AKI_FILIAL+AKI_PROCES+AKI_ITEM == xFilial()+cProcess+cItem
		lAchou	:=	(Alltrim(AKI_ATIVO) == 'LBOK'	)
		DbSkip()
	Enddo
	If !lAchou
		DbSelectArea('AKA')
		DbSetOrder(1)
		lAchou	:= DbSeek(xFilial('AKA')+cProcess+cItem) .and. AKA->AKA_CFGON=="1"
	EndIf
Endif
RestArea(aArea)
Return lAchou		

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PcoHasInt ³ Autor ³ Daniel Leme          ³ Data ³ 30-08-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se existe lancamento de Integração no PCO            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoHasInt(cProcess,cItem)
Local lAchou := .F.
Local aArea	:=	GetArea()

DbSelectArea('AMK')
DbSetOrder(1)
DbSeek(xFilial()+cProcess+cItem)
While !lAchou .And. !Eof() .And. AMK_FILIAL+AMK_PROCES+AMK_ITEM == xFilial()+cProcess+cItem
	lAchou	:=	(Alltrim(AMK_ATIVO) == 'LBOK'	)
	DbSkip()
Enddo

RestArea(aArea)
Return lAchou		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoIncr_QtBlq ºAutor ³Paulo Carnelossi º Data ³  16/02/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Incrementa quantidade de bloqueio por tipo quando lancamentoº±±
±±º          ³for bloqueado para uso no painel de gestao                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoIncr_QtBlq()
Local aAreaAux
Local cAlias := Alias()

If AKJ->(FieldPos("AKJ_QTDBLQ")) > 0

	aAreaAux := GetArea()
	dbSelectArea("AKJ")
	//como ja esta posicionado somente incrementar qtd bloqueio
	Reclock("AKJ",.F.)
	AKJ->AKJ_QTDBLQ := AKJ->AKJ_QTDBLQ+1
	MsUnlock()
	RestArea(aAreaAux)
	
EndIf

dbSelectArea(cAlias)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoHeaderWTºAutor  ³Paulo Carnelossi    º Data ³  28/02/07  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Montar no aheader os campos ALIAS _ALI_WT / _REC_WT para    º±±
±±º          ³utilizar nas getdados que nao possa utilizar fillgetdados() º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoHeaderWT(cAlias, aHeader)
Local aArea := GetARea()
Local aAreaSX3 := SX3->(GetArea())
Local cUsado

dbSelectArea("SX3")
dbSetOrder(2)
cAlias := Alltrim(cAlias)

If SX3->(DbSeek(cAlias+"_FILIAL"))
	cUsado := SX3->X3_USADO

	AADD( aHeader, { "Alias WT", cAlias+"_ALI_WT", "", 09, 0,, cUsado, "C", cAlias, "V"} )
	AADD( aHeader, { "Recno WT", cAlias+"_REC_WT", "", 09, 0,, cUsado, "N", cAlias, "V"} )
EndIf

RestArea(aAreaSX3)
RestArea(aArea)
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoBackupAKDºAutor  ³Paulo Carnelossi  º Data ³  09/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz backup dos dados da tabela AKD ref. ao processo que     º±±
±±º          ³sendo avaliado pela funcao PcoVldLan()                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoBackupAKD(aRecGrv)

Local nX, nPos 
Local nNumCpos := AKD->(FCount())

//aRecGrv tera 2 elementos
// elem 1 = recno do registro AKD ja posicionado
// elem 2 = array com conteudo do registro AKD { "NOME DO CAMPO", XCONTEUDO }

aAdd(aRecGrv, { AKD->(Recno()), {} } )
nPos := Len(aRecGrv)

For nX := 1 TO nNumCpos
	aAdd(aRecGrv[nPos,2], { AKD->(FieldName(nX)), AKD->(FieldGet(nX)) } )
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoRestoreAKDºAutor  ³Paulo Carnelossi  º Data ³ 09/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Faz restore dos dados da tabela AKD ref. ao processo que    º±±
±±º          ³sendo avaliado pela funcao PcoVldLan() e que foi bloqueado  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoRestoreAKD(aPcoBkpBlq, nRecno)

Local nX, nY, nPos 
Local nNumCpos := AKD->(FCount())

DEFAULT nRecno := 0

If nRecno > 0  //qdo passado o recno do AKD para a funcao

	nPos 	:= Ascan(aPcoBkpBlq, {|aVal| aVal[1] == nRecno})
	nRecAux := nRecno

	If nPos > 0
		dbSelectArea("AKD")
		dbGoto(nRecAux) 
	
		If  AKD->(Deleted())  //se foi deletado recupera
			RecLock("AKD",.F.)
			AKD->(dbRecall())
		Else	
			RecLock("AKD",.F.)
		EndIf
		//volta o conteudo dos campos
		For nX := 1 TO nNumCpos
			AKD->(FieldPut(nX, aPcoBkpBlq[nPos,2,nX,2]))
		Next
		MsUnLock()
		//atualiza o saldo dos cubos, caso anterior ao bloqueio estava com saldo ja grv
		If AKD->AKD_STATUS == '1'
			PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{AKD->AKD_VALOR1,AKD->AKD_VALOR2,AKD->AKD_VALOR3,AKD->AKD_VALOR4,AKD->AKD_VALOR5},AKD->AKD_DATA)
		EndIf	
		
	EndIf
	
Else

	//quando vai restaurar todos os registros armazenados no array de backup
	For nY := 1 TO Len(aPcoBkpBlq)
	
		nPos 	:= nY
		nRecAux := aPcoBkpBlq[nY, 1]
	
		dbSelectArea("AKD")
		dbGoto(nRecAux) 
	
		If  AKD->(Deleted())
			RecLock("AKD",.F.)
			AKD->(dbRecall())
		Else	
			RecLock("AKD",.F.)
		EndIf
		//volta o conteudo dos campos
		
		If Len(aPcoBkpBlq[nY, 2])>0
			For nX := 1 TO nNumCpos
				AKD->(FieldPut(nX, aPcoBkpBlq[nPos,2,nX,2]))
			Next
			MsUnLock()
			//atualiza o saldo dos cubos, caso anterior ao bloqueio estava com saldo ja grv
			If AKD->AKD_STATUS == '1'
				PcoAtuSld(If(AKD->AKD_TIPO=="1","C","D"),"AKD",{AKD->AKD_VALOR1,AKD->AKD_VALOR2,AKD->AKD_VALOR3,AKD->AKD_VALOR4,AKD->AKD_VALOR5},AKD->AKD_DATA)
			EndIf	

		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Apaga lançamentos de Contingencia                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MsUnLock()		
			If AKD->AKD_STATUS == '1'
				PcoAtuSld(If(AKD->AKD_TIPO=="1","D","C"),"AKD",{AKD->AKD_VALOR1,AKD->AKD_VALOR2,AKD->AKD_VALOR3,AKD->AKD_VALOR4,AKD->AKD_VALOR5},AKD->AKD_DATA)
			EndIf	
			RecLock("AKD",.F.)
			DbDelete()
			MsUnLock()	
		EndIf
		
	Next

EndIf

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoVerifAcolsºAutor ³Paulo Carnelossi  º Data ³  09/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna conteudo da variavel static utilizada/alimentada    º±±
±±º          ³nas funcoes PcoIniLan/PcoVldLan quando processo tem grade   º±±
±±º          ³e bloqueio ativo                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoVerifAcols(cProcesso)
Local lRet := .F.
//Verifica se foi alterado algo na getdados nos processos em que eh chamada a funcao PcoVldLan()
//e se alterou reprocessa a solicitacao de compras com PcoIniLan/PcoDetLan/PcoFinLan
//esta variavel static e alimentada nas funcoes pcoinilan/pcovldlan

If aScan( aMudouAcols , {|x| x[1]==cProcesso})>0
	lRet := aMudouAcols[aScan( aMudouAcols , {|x| x[1]==cProcesso}),2]
EndIf


Return(lRet)			


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoReproc ºAutor  ³Paulo Carnelossi    º Data ³  09/04/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Reprocessa quando tem grade e bloqueio ativo e quando       º±±
±±º          ³eh alterado as informacoes da grade                         º±±
±±º          ³chamado pela funcao pcofreeblq()                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoReproc(cProcess)  
//se alterou alguma informacao na getdados e nao foi confirmado devera 
//reprocessar a solicitacao ou pedido de compra para acertar a tabela AKD
If cProcess == "000051"   //Solicitacao de compras

	dbSelectArea("SC1")
	dbSetOrder(1)
	If PcoExistLc("000051","01","2") .And. ;  //se tem bloqueio ativo no processo
		PcoVerifAcols(cProcess) .And. ;    //se foi alterado a grade e nao confirmou
		dbSeek(xFilial("SC1")+cA110Num)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoIniLan("000051")
		While SC1->(! Eof() .And. C1_FILIAL+C1_NUM==xFilial("SC1")+cA110Num)
			PcoDetLan("000051","01","MATA110")
			SC1->(dbSkip())
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza a gravacao dos lancamentos do SIGAPCO            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoFinLan("000051")  
	EndIf		
	
ElseIf cProcess == "000052"

	dbSelectArea("SC7")
	dbSetOrder(1)
	If ( PcoExistLc("000052","01","2") .Or. ;  //se tem bloqueio ativo no processo
			PcoExistLc("000052","02","2") ) .And. ;  //se tem bloqueio ativo no processo
		PcoVerifAcols(cProcess) .And. ;    //se foi alterado a grade e nao confirmou
		dbSeek(xFilial("SC7")+cA120Num)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoIniLan("000052")
		While SC7->(! Eof() .And. C7_FILIAL+C7_NUM==xFilial("SC7")+cA120Num)
			If Empty(SC7->C7_NUMCOT)
				PcoDetLan("000052","01","MATA121")
			Else
				PcoDetLan("000052","02","MATA121")
			Endif
			SC7->(dbSkip())
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza a gravacao dos lancamentos do SIGAPCO            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoFinLan("000052")  
	EndIf		

ElseIf cProcess == "000053"

	dbSelectArea("SC7")
	dbSetOrder(1)
	If ( PcoExistLc("000053","01","2") .Or. ;  //se tem bloqueio ativo no processo
			PcoExistLc("000053","02","2") ) .And. ;  //se tem bloqueio ativo no processo
		PcoVerifAcols(cProcess) .And. ;    //se foi alterado a grade e nao confirmou
		dbSeek(xFilial("SC7")+cA120Num)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoIniLan("000053")
		While SC7->(! Eof() .And. C7_FILIAL+C7_NUM==xFilial("SC7")+cA120Num)
			If Empty(SC7->C7_NUMCOT)
				PcoDetLan("000053","01","MATA122")
			Else
				PcoDetLan("000053","02","MATA122")
			Endif
			SC7->(dbSkip())
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza a gravacao dos lancamentos do SIGAPCO            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoFinLan("000053")  
	EndIf		

ElseIf cProcess == "000055"

	dbSelectArea("SC7")
	dbSetOrder(1)
	If ( PcoExistLc("000055","01","2") .Or. ;  //se tem bloqueio ativo no processo
			PcoExistLc("000055","02","2") ) .And. ;  //se tem bloqueio ativo no processo
		dbSeek(xFilial("SC7")+cA120Num)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoIniLan("000055")
		lLibera	:= .F.
		While SC7->(! Eof() .And. C7_FILIAL+C7_NUM==xFilial("SC7")+cA120Num)
			If (SC7->C7_CONAPRO == "L")
				PcoDetLan("000055","01",'MATA097')
				lLibera := .T.
			Endif
			SC7->(dbSkip())
		EndDo
		If lLibera
			PcoDetLan("000055","02",'MATA097')
		Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza a gravacao dos lancamentos do SIGAPCO            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoFinLan("000055")  
	EndIf		
	
ElseIf cProcess == "000354"//Planilha de Contrato - SIGAGCT

	dbSelectArea("CNB")
	dbSetOrder(1)
	If PcoExistLc("000354","02","2") .And. ;//se tem bloqueio ativo no processo
		PcoVerifAcols(cProcess) .And. ;    //se foi alterado a grade e nao confirmou
		dbSeek(xFilial("CNB")+M->CNA_CONTRA+M->CNA_REVISA+M->CNA_NUMERO)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoIniLan("000354")
		While CNB->(! Eof() .And. CNB_FILIAL+CNB_CONTRA+CNB_REVISA+CNB_NUMERO==xFilial("CNB")+M->CNA_CONTRA+M->CNA_REVISA+M->CNA_NUMERO)
			PcoDetLan("000354","02","CNTA200")
			CNB->(dbSkip())
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza a gravacao dos lancamentos do SIGAPCO            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoFinLan("000354")  
	EndIf		

ElseIf cProcess == "000355"//Medicao de Contrato - SIGAGCT

	dbSelectArea("CNE")
	dbSetOrder(1)
	If PcoExistLc("000355","02","2") .And. ;//se tem bloqueio ativo no processo
		PcoVerifAcols(cProcess) .And. ;    //se foi alterado a grade e nao confirmou
		dbSeek(xFilial("CNE")+M->CND_CONTRA+M->CND_REVISA+M->CND_NUMERO+M->CND_NUMMED)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoIniLan("000355")
		While CNE->(! Eof() .And. CNE_FILIAL+CNE_CONTRA+CNE_REVISA+CNE_NUMERO+CNE_NUMMED==xFilial("CNE")+M->CND_CONTRA+M->CND_REVISA+M->CND_NUMERO+M->CND_NUMMED)
			PcoDetLan("000355","02","CNTA120")
			CNE->(dbSkip())
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza a gravacao dos lancamentos do SIGAPCO            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoFinLan("000355")
	EndIf

ElseIf cProcess == "000150"//Solicitacao ao Armazem - SIGAEST

	dbSelectArea("SCP")
	dbSetOrder(1)
	If PcoExistLc("000150","01","2") .And. ;//se tem bloqueio ativo no processo
		PcoVerifAcols(cProcess) .And. ;    //se foi alterado a grade e nao confirmou
		dbSeek(xFilial("SCP")+cA105Num)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Inicializa a gravacao dos lancamentos do SIGAPCO          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoIniLan("000150")
		While SCP->(! Eof() .And. CP_FILIAL+CP_NUM==xFilial("SCP")+cA105Num)
			PcoDetLan("000150","01","MATA105")
			SCP->(dbSkip())
		EndDo
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Finaliza a gravacao dos lancamentos do SIGAPCO            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		PcoFinLan("000150")
	EndIf

EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pco_Sup_CtaºAutor  ³Paulo Carnelossi    º Data ³ 18/05/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Carrega no Array aCtas as contas orcamentarias a partir da º±±
±±º          ³ e suas contas superiores na planilha                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pco_Sup_Cta(cConta, aCtas, cRevisa)
Local aArea := GetArea()
Local aAreaAK3 := AK3->(GetArea())
DEFAULT aCtas := {}

If !Empty(cConta)
	dbSelectArea("AK3")
	dbSetOrder(1)
	//Tem que estar posicionada na tabela AK1 - Orcamento
	If dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+PadR(cConta, Len(AK3->AK3_CO)))
		aAdd(aCtas, AK3->AK3_CO)
		Pco_Sup_Cta(AK3->AK3_PAI, aCtas, cRevisa)	
	EndIf
EndIf

RestArea(aAreaAK3)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoSaveGraf  ºAutor  ³Paulo Carnelossi  º Data ³ 11/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Salva o grafico em arquivo com formato .BMP                 º±±
±±º          ³Sera utilizado nas consultas do PCO que tem grafico exibido º±±
±±º          ³Grava no diretorio /SYSTEM do servidor                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoSaveGraf(oGraphic, lPergNomeArq, lShowMessage, lImprime, aListArq)
Local lRet := .F.
Local cBmpName := ""
Local cNomeArq := ""
Local cRaizServer := If(issrvunix(), "/", "\")

DEFAULT lPergNomeArq 	:= .F.
DEFAULT lShowMessage 	:= .T.
DEFAULT lImprime 		:= .F.

cBmpName := CriaTrab(,.F.)+".BMP"
oGraphic:SaveToBMP( cBmpName, cRaizServer )

If lPergNomeArq
	cNomeArq := PcoNomeGrf()
	If !Empty(cNomeArq)
		__CopyFile(cRaizServer+cBmpName,cNomeArq+".BMP")
		If !File(cNomeArq+".BMP")
			Alert(STR0598)  //"Erro ao gravar o arquivo de imagem. Tente novamente"
			lRet := .F.
		Else
			aAdd(aListArq, cNomeArq+".BMP")
			lRet := .T.
		Endif
	EndIf
Else
	lRet := ( Len(Alltrim(cBmpName)) > 4 )
	__CopyFile(cRaizServer+cBmpName,cBmpName)
	If !File(cBmpName)
		Alert(STR0598)  //"Erro ao gravar o arquivo de imagem. Tente novamente"
		lRet := .F.
	Else
		aAdd(aListArq, cBmpName)
		cNomeArq := Left(cBmpName,8)
		lRet := .T.
	Endif
EndIf

If lRet .And. lShowMessage
	lImprime := Aviso(STR0376,  STR0599 + Alltrim(cNomeArq) + STR0600,{STR0601, STR0168})==1  //"Atencao"##"Fechar"##"O arquivo [ "##".BMP ] gerado com sucesso."##"Imprimir"
EndIf

If lRet .And. lImprime
	PcoImprGraph(cRaizServer+cBmpName)
EndIf

If lRet  //apagar o arquivo de trabalho gerado no root do server
	Ferase(cRaizServer+cBmpName)
EndIf

Return(cNomeArq)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoNomeGrf   ºAutor  ³Paulo Carnelossi  º Data ³ 11/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Pergunta e retorna nome do arquivo que sera gravado no      º±±
±±º          ³formato .BMP (8 CARACTERES)                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoNomeGrf()
Local aRet := {}
Local cGrafName := ""

//While Empty(cGrafName)
	If ParamBox( {	{1,STR0602,Space(8),"","","","", 120,.T.} },STR0603, aRet,,,,,,,,.F.,)  //"Digite Nome do Arquivo"##"Arquivo em formato BMP"
		cGrafName := PadR(aRet[1], 8)
	EndIf
//EndDo

Return(Alltrim(cGrafName))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoImprGraph ºAutor  ³Paulo Carnelossi  º Data ³ 11/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o grafico gravado no arquivo                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoImprGraph(cBmpFile)
Local oPrint

If FindFunction("TRepInUse") .And. TRepInUse()
	oPrint := TReport():New(FunName(),"",, ;
			{|oReport| ReportPrint(oReport,cBmpFile)},;
			"")
	oPrint:SetPortrait()
	oPrint:PrintDialog()
Else
	oPrint := TMSPrinter():New("")
	oPrint:SetPortrait()
	oPrint:Setup()
	oPrint:StartPage()
	oPrint:SayBitmap( 250, 020 ,cBmpFile, 2400, 1200)
	oPrint:EndPage()
	oPrint:Preview()
EndIf

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrint  ºAutor  ³Paulo Carnelossi  º Data ³ 11/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime o grafico gravado no arquivo treport - R4           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint(oPrint,cBmpFile)

oPrint:StartPage()
oPrint:SayBitmap( 250, 020 ,cBmpFile, 2400, 1200)
oPrint:EndPage()

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoArqSave   ºAutor  ³Paulo Carnelossi  º Data ³ 11/07/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Salva os arquivos gerados conforme lista do array           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoArqSave(aListArq)
Local nX
Local cDirAtu := ""
Local cRelArq := STR0604+Repl(".",10)  //"Salvar os arquivos em formato .BMP gerados "

If Len(aListArq) > 0
	For nX := 1 TO Len(aListArq)
		cRelArq += If(nX==1," | ","")+aListArq[nX] + " | "
	Next
    If Aviso(STR0302,cRelArq+" ?",{STR0304, STR0305})==1  //"Atencao"##"Sim"##"Nao"
		cDirAtu := cGetFile(,STR0605,,cDirAtu,.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+128) //"Selecione o diretório "
    EndIf
	For nX := 1 TO Len(aListArq)
		__CopyFile(aListArq[nX], cDirAtu+aListArq[nX])
		Ferase(aListArq[nX])
	Next
	aListArq := {}
EndIf	

Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOLockAK2 ºAutor  ³Bruno Sobieski      º Data ³  18/09/07  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para bloquear logicamente item orcamentario a ser    º±±
±±º          ³alterado                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOLockAK2(cChave,lAviso,lViewModify)
Local lRet	:=	.T.                
Default lAviso	:=	.T.

If Right(Alltrim(cChave),1) != "*" .And. Ascan(aLocksAK2,{|x| x ==cChave }) == 0 
	If !LockByName( cChave, .T.  )
		If lAviso
			Aviso(STR0619, STR0620+CRLF+STR0621, {"Ok"})  //"Registro em uso"###"O registro esta em uso e nao pode ser alterado."###"Tente novamente em alguns instantes."
		Endif
		lRet	:=	.F.
	Else
		aadd(aLocksAK2,cChave)
		lViewModify := .T.
	Endif
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOUnLockAK2 ºAutor  ³Bruno Sobieski   º Data ³  18/09/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para tirar o lock logico do item orcamentario        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOUnLockAK2(cChave)
Local nPosLock	:=	0

If (nPosLock := Ascan(aLocksAK2,{|x| x==cChave } )) > 0 
	UnLockbyName(cChave)                                
	aDel(aLocksAK2,nPosLock)
	aSize(aLocksAK2,Len(aLocksAK2)-1)
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoModifyAK2 ºAutor ³Paulo Carnelossi  º Data ³  08/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se ocorrerarm alteracoes na linha em edicao por    º±±
±±º          ³outra sessao                                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoModifyAK2(cChvLck, oGetDados, nPosId, aColAlt, aColEsp)
Local aArea := GetArea()
Local aHeader := oGetDados:aHeader
Local aColLin := oGetDados:aCols[oGetDados:nAt]
Local cQuery, cFilAK2, cOrcame, cRevisa, cCo, cIdAK2
Local nPosVal, aTabAK2 := {}
Local lMudouaCols := .F.
Local nX, nPosCol, cColGrd,cPeriodo
Local aStrAK2
Local nY

DEFAULT aColEsp := {}

cFilAK2 := Left(cChvLck,2)
cOrcame := Subs(cChvLck,Len(AK2->(AK2_FILIAL))+1, Len(AK2->AK2_ORCAME))
cRevisa := Subs(cChvLck, Len(AK2->(AK2_FILIAL+AK2_ORCAME))+1, Len(AK2->AK2_VERSAO))
cCo 	:= Subs(cChvLck, Len(AK2->(AK2_FILIAL+AK2_ORCAME+AK2_VERSAO))+1, Len(AK2->AK2_CO))
cIdAK2 	:= Subs(cChvLck, Len(AK2->(AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CO))+1, Len(AK2->AK2_ID))

cQuery	:=	" SELECT * FROM "+RetSqlName('AK2')+" AK2 "
cQuery	+=	" WHERE AK2_FILIAL='"+cFilAK2+"' AND AK2_ORCAME='"+cOrcame+"' "  
cQuery	+=	" AND AK2_VERSAO='"+ cRevisa +"' AND AK2_CO='"+ cCo +"' "
cQuery	+=	" AND AK2_ID='"+ cIdAK2+"' "
cQuery	+=	" AND D_E_L_E_T_= ' ' "
cQuery	+=	" ORDER BY AK2_PERIOD "
cQuery	:=	ChangeQuery(cQuery)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRY_AK2", .F., .F. ) 

aStrAK2	:=	AK2->(DbStruct())
For ny := 1 to Len(aStrAK2)
	If aStrAK2[nY,2] <> "C"  .And. Alltrim(aStrAK2[nY,1]) != "AK2_PERIOD"
		TcSetField("QRY_AK2",aStrAK2[nY,1],aStrAK2[nY,2] ,aStrAK2[nY,3] ,aStrAK2[nY,4] )
	Endif      
Next        

While QRY_AK2->(! Eof())

    For nX := 1 TO FCOUNT()
    	If FieldName(nX) == "AK2_VALOR"
    		aAdd( aTabAK2, { AK2_PERIOD, AK2_VALOR })
    	ElseIf Ascan( aTabAK2, { | x | x[1] == FieldName(nX)} ) == 0
    		aAdd( aTabAK2, { FieldName(nX), FieldGet(nX) } )
        EndIf
    Next    

	QRY_AK2->(dbSkip())

EndDo

QRY_AK2->(dbCloseArea())

If nMvPar == 4
	If ( nPosCol := Ascan(aColEsp, { |x| AllTrim(x[1]) == "AK2_CLASSE"}) ) > 0
	   	cClasse := aColEsp[nPosCol, 2]
	EndIf   	
EndIf

lMudouaCols := .F.
For nX := 1 TO Len(aColLin) - 1  //- 1 pq ultima coluna indica se deletado apenas validando todas as colunas da linha atual

	cColGrd := AllTrim(aHeader[nX,2])
    
    If cColGrd == "AK2_CLASSE"
    	cClasse := aColLin[nX]
    EndIf
    	
	If nX != nPosId
		If cColGrd == "AK2_VAL"
			cPeriodo := DTOS(CTOD(Left(aHeader[nX,1],10)))
			If ( nPosCol := Ascan(aTabAK2, { |x| AllTrim(x[1]) == cPeriodo}) ) > 0
				If aTabAK2[nPosCol,2] != PcoPlanVal(aColLin[nX], cClasse)
					lMudouaCols := .T.
				EndIf
			EndIf
		Else
			If ( nPosCol := Ascan(aTabAK2, { |x| Alltrim(x[1]) == cColGrd}) ) > 0
				If aTabAK2[nPosCol,2] != aColLin[nX]
					lMudouaCols := .T.
				EndIf
			EndIf
		EndIf	
    EndIf	

Next

If lMudouaCols
	aColAlt := aClone(aTabAK2)
EndIf
	
RestArea(aArea)

Return(lMudouaCols)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pco_Alt_Lin_GetDadosºAutor³Paulo Carnelossi º Data ³08/10/07º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega linha da getdados com conteudo do array aColAlt     º±±
±±º          ³qdo ha mudanca dos dados em outra sessao                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function Pco_Alt_Lin_GetDados(oGetDados,nPosId,aColAlt,aColEsp)
Local aArea := GetArea()
Local aHeader := oGetDados:aHeader
Local nX
Local nLinAt  := oGetDados:nAt
Local aColLin := oGetDados:aCols[nLinAt]
Local cColGrd
Local nPosCol
Local cPeriodo
Local aAuxArea
Local cClasse, nPosClasse
Local cChaveIdent, nPosChaveIdent

DEFAULT aColEsp := {}

If nMvPar != 4

	nPosClasse := aScan(aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})

	If ( nPosCol := Ascan(aColAlt, { |x| Alltrim(x[1]) == "AK2_CLASSE"}) ) > 0
		If aColAlt[nPosCol,2] != aColLin[nPosClasse]
			cClasse := aColAlt[nPosCol,2]
		Else
			cClasse := aColLin[nPosClasse]
		EndIf
	Else
		Alert(STR0622)  //"Codigo da Classe Orcamentaria nao encontrada. Verifique!"
		Return
	EndIf

Else

	nPosClasse := aScan(aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})

	If nPosClasse >  0

		If ( nPosCol := Ascan(aColAlt, { |x| Alltrim(x[1]) == "AK2_CLASSE"}) ) > 0
			If aColAlt[nPosCol,2] != aColLin[nPosClasse]
				cClasse := aColAlt[nPosCol,2]
			Else
				cClasse := aColLin[nPosClasse]
			EndIf
		Else
			Alert(STR0622) //"Codigo da Classe Orcamentaria nao encontrada. Verifique!"
			Return
		EndIf

	Else

		If ( nPosCol := Ascan(aColEsp, { |x| AllTrim(x[1]) == "AK2_CLASSE"}) ) > 0
		   	cClasse := aColEsp[nPosCol, 2]
		EndIf   	
		
	EndIf
	
EndIf	

nPosChaveIdent := aScan(aHeader,{|x| AllTrim(x[2]) == "AK2_CHAVE"})

If ( nPosCol := Ascan(aColAlt, { |x| Alltrim(x[1]) == "AK2_CHAVE"}) ) > 0
	If aColAlt[nPosCol,2] != aColLin[nPosChaveIdent]
		cChaveIdent := aColAlt[nPosCol,2]
	Else
		cChaveIdent := aColLin[nPosChaveIdent]
	EndIf
Else
	Alert(STR0623)  //"Chave da entidade referenciada na Classe Orcamentaria nao encontrada. Verifique!"
	Return
EndIf

For nX := 1 TO Len(aHeader)

	cColGrd := Alltrim(aHeader[nX, 2])

	If cColGrd == "AK2_ID"
		Loop
	EndIf
	
	If 		cColGrd == "AK2_CLASSE"
		oGetDados:aCols[nLinAt, nX] := cClasse
		
	ElseIf 	cColGrd == "AK2_VAL"
		cPeriodo := DTOS(CTOD(Left(aHeader[nX,1],10)))
		If ( nPosCol := Ascan(aColAlt, { |x| AllTrim(x[1]) == cPeriodo}) ) > 0
			If aColAlt[nPosCol,2] != PcoPlanVal(aColLin[nX], cClasse)
				oGetDados:aCols[nLinAt, nX] := PcoPlanCel(aColAlt[nPosCol,2], cClasse)
			EndIf
		EndIf
		
	ElseIf 	cColGrd == "AK2_IDENT"
		If !Empty(	cChaveIdent )
			aAuxArea := GetArea()                
			PcoPosAK6( cClasse )
			If !Empty(AK6->AK6_VISUAL)
				dbSelectArea(Substr(cChaveIdent,1,3))
				dbSetOrder(If(!Empty(Substr(cChaveIdent,4,2)), Val(Substr(	cChaveIdent,4,2)), 1))
				dbSeek(Substr(cChaveIdent,6,Len(AK2->AK2_CHAVE)))
				oGetDados:aCols[nLinAt,nX] := &(AK6->AK6_VISUAL)
			EndIf
			RestArea(aAuxArea)
		EndIf
		
	ElseIf 	cColGrd == "AK2_DESCLA"
		aAuxArea := GetArea()
		If PcoPosAK6( cClasse )
			oGetDados:aCols[nLinAt,nX] := AK6->AK6_DESCRI
		EndIf	
		RestArea(aAuxArea)

	ElseIf 	cColGrd == "AK2_UM"
		aAuxArea := GetArea()
		PcoPosAK6( cClasse)
		If !Empty(AK6->AK6_UM)
			If !Empty(	cChaveIdent )
				dbSelectArea(Substr(cChaveIdent,1,3))
				dbSetOrder(Val(Substr(cChaveIdent,4,2)))
				MsSeek(Substr(cChaveIdent,6,Len(AK2->AK2_CHAVE)))
			EndIf
			oGetDados:aCols[nLinAt,nX] := &(AK6->AK6_UM)
		EndIf
		RestArea(aAuxArea)						

	Else
		If ( nPosCol := Ascan(aColAlt, { |x| AllTrim(x[1]) == cColGrd}) ) > 0
			If aColAlt[nPosCol,2] != aColLin[nX]
				oGetDados:aCols[nLinAt, nX] := aColAlt[nPosCol,2]
			EndIf
		EndIf
	
	EndIf
	
Next

oGetDados:oBrowse:refresh()
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoCposEspºAutor  ³Paulo Carnelossi    º Data ³  08/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Carrega array aColEsp com os campos digitados no filtro     º±±
±±º          ³na interface tipo 4-Espec.Campos                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function PcoCposEsp(aColEsp, oGetDados)
Local nX
Local nPosCol
Local aHeader := oGetDados:aHeader
Local aCampos := {}   
Local nQtd

aCampos := {	"XK2_CO", ;
				"XK2_CLASSE", ;
				"XK2_OPER", ;
				"XK2_CC", ;
				"XK2_ITCTB", ;
				"XK2_CLVLR", ;
				"XK2_UNIORC" }

// Verifica a quantidade de entidades contabeis
If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf

//Se houver novas entidades
If nQtdEntid > 4
	For nQtd := 5 To nQtdEntid 
		cEnt := "XK2_ENT"+STRZERO(nQtd,2)

		aAdd(aCampos, cEnt)
	Next
EndIf

For nX := 1 TO Len(aCampos)
	If ( nPosCol := Ascan(aHeader, { |x| AllTrim(x[2]) == aCampos[nX]}) ) > 0 .And. ;
		! Empty( oGetDados:aCols[1, nPosCol ] )
		aAdd(aColEsp, { StrTran(aCampos[nX], "XK2_", "AK2_"), oGetDados:aCols[1, nPosCol ] } )
	EndIf
Next

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PCOBlqRMes ºAutor ³ Gustavo Henrique  º Data ³  08/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Verifica se deve bloquear a revisao do orcamento do mes    º±±
±±º          ³ posicionado na planilha.                                   º±±
±±º          ³ Caso seja permitido revisar, o sistema apresenta uma       º±±
±±º          ³ mensagem de aviso.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPO1 - Objeto da MSGetDados utilizado para revisao dos    º±±
±±º          ³         itens da C.O. posicionada.                         º±±
±±º          ³ EXPC2 - Codigo da versao da planilha orcamentaria atual.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Planejamento e Controle Orcamentario                       º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOBlqRMes( oGD, cRevisa )
           
Local aAreaAKE	:= AKE->(GetArea())
Local lRet		:= .T.
Local cBlqRMes  := SuperGetMV( "MV_PCOBLRM", .F., "0" )
Local cDataPos	:= ""

If lRevisao
	If cBlqRMes == "1"	// Bloqueia revisao de orcamento anterior ao mes de inicio da revisao
		AKE->( dbSetOrder(1) )
		AKE->( MsSeek( xFilial("AKE") + AK1->AK1_CODIGO + cRevisa ) )
		cDataPos := DtoS(CtoD(SubStr(oGD:aHeader[oGD:oBrowse:nColPos,1],1,10)))
		lRet := Left(cDataPos,6) >= Left(DtoS(AKE->AKE_DATAI),6)
		If !lRet          
			// Atenção ### Período inválido. É permitido revisar apenas os períodos subsequentes à data de início da revisão.
			Aviso( STR0306, STR0630,{"Ok"})
		EndIf
	EndIf
EndIf
           
RestArea( aAreaAKE )

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ PCOCVldPer ºAutor ³ Gustavo Henrique  º Data ³  18/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Validacao de periodos utilizado nas consultas de saldos    º±±
±±º          ³ por periodo e visao por periodo.                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ EXPD1 - Data inicial do periodo                            º±±
±±º          ³ EXPD2 - Data final do periodo                              º±±
±±º          ³ EXPL3 - Indicar se deve mostrar a mensagem de validacao    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Consultas de Saldos / Visoes por periodo                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOCVldPer( dDataIni, dDataFim, lShowHelp)
Local lRet := .T.

Default lShowHelp := .T.

lRet := dDataFim >= dDataIni

If !lRet .and. lShowHelp                                          
	Aviso( STR0376, STR0635, {"Ok"} )	// "Atenção" ### "Período final informado é maior que o período inicial."
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoChkCuboºAutor  ³Paulo Carnelossi    º Data ³  19/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Implementacao da funcao PcoChkCubo() que objetiva retirar o º±±
±±º          ³status bloqueado (AL1_STATUS)quando reprocessamento de cubo º±±
±±º          ³gerencial por qq motivo nao terminar normalmente            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoChkCubo()
Local	aArea     := GetArea()
Local	aAreaAL1  := AL1->(GetArea())
Local 	cQuery    := ""
#IFDEF TOP
	Local lQuery := ( TcGetDb() # "AS/400" .and. TCGetDB()!="SYBASE")
#ELSE
	Local lQuery := .F.	
#ENDIF                     

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"

	If AL1->(FieldPos("AL1_STATUS")) > 0
	
		dbSelectArea("AL1")
		dbSetOrder(1)
		
		If lQuery
			cQuery 	:= "  SELECT R_E_C_N_O_ REG_AUX "
			cQuery 	+= "  FROM " + RetSQLName("AL1") + " " + "AL1"
			cQuery 	+= "  WHERE "
			cQuery 	+= "  AL1_FILIAL = '"+xFilial("AL1")+"' "
			cQuery 	+= "  AND AL1_STATUS <> '1' "
			cQuery 	+= "  AND D_E_L_E_T_ <> '*' "
			cQuery 	+= "  ORDER BY  " + SqlOrder(AL1->(IndexKey()))			
			cQuery := ChangeQuery(cQuery)                
			
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "AL1_QRY", .T., .T. )
			AL1_QRY->(dbGoTop())
				
			While AL1_QRY->(!Eof())
				   
				dbSelectArea("AL1")
				dbGoto(AL1_QRY->REG_AUX)
					
				If AL1_STATUS <> '1' .And. MsRLock()    //se conseguir travar atualiza status, senao eh pq esta reprocessando
					//AL1->AL1_STATUS := "1"
					PcoCubeStatus("1")
					MsUnLock()
				EndIf
					
				dbSelectArea("AL1_QRY")
				AL1_QRY->(dbSkip())
	
			End
				
			//apos processar query fecha o alias correspondente
			dbSelectArea("AL1_QRY")
			DbCloseArea()

			dbSelectArea("AL1")
				
		Else
		
			dbSeek(xFilial("AL1"))
						
			While AL1->(!Eof() .And. AL1_FILIAL ==xFilial("AL1"))
				If MsRLock()  //se conseguir travar atualiza status, senao eh pq esta reprocessando
					AL1->AL1_STATUS := "1"
					MsUnLock()
				EndIf
				dbSelectArea("AL1")
				AL1->(dbSkip())
			End
				
		EndIf
		
	EndIf

EndIf

RestArea(aAreaAL1)
RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Pco_CubeProc(cProcesso, lShowMessage)	
Local aArea := GetArea()
Local cQuery
Local cQryAKH
Local lRet := .F.
Local cSrvType := Alltrim(Upper(TCSrvType()))
Local aAreaAKH, aAreaAL3, aAreaAKJ, aTipoBlq := {}, nX

#IFDEF TOP
	Local lQuery := ( Alltrim(Upper(TCSrvType())) # "AS/400" .and. TCGetDB()!="SYBASE" )
#ELSE
	Local lQuery := .F.	
#ENDIF                     

If lQuery
	If cSrvType == "ISERIES"
		lQuery := .F.
	EndIf
	If Alltrim(Upper(TcGetDb())) == "INFORMIX"
		lQuery := .F.
	EndIf
EndIf
			
If lQuery
	cQryAKH := " SELECT DISTINCT AKH_CODBLQ FROM "
	cQryAKH += RetSqlName("AKH")
	cQryAKH += " WHERE "
	cQryAKH += " AKH_FILIAL  = '" + xFilial("AKH")+"' "
	cQryAKH += " AND AKH_PROCES = '" + cProcesso +"' "
	cQryAKH += " AND D_E_L_E_T_ = ' '"
	
	cQuery := " SELECT DISTINCT AL3_CONFIG FROM "
	cQuery += RetSqlName("AL3")+" AL3 "
	cQuery += " WHERE "
	cQuery += " AL3_FILIAL = '" + xFilial("AL3") + "' "
	cQuery += " AND AL3_CODIGO IN ( "
	cQuery += "                     SELECT DISTINCT AKJ_PRVCFG FROM "
	cQuery += 						RetSqlName("AKJ")+ " AKJ "
	cQuery += "                     WHERE AKJ_FILIAL = '" + xFilial("AKJ") +"' "
	cQuery += "                     AND AKJ_COD IN ( " + cQryAKH + " ) "
	cQuery += "                     AND AKJ.D_E_L_E_T_ = ' ' "
	cQuery += " 					UNION
	cQuery += " 					SELECT DISTINCT AKJ_REACFG FROM "
	cQuery += 						RetSqlName("AKJ")+ " AKJ1 "
	cQuery += "                     WHERE AKJ_FILIAL = '" + xFilial("AKJ") +"' "
	cQuery += "                     AND AKJ_COD IN ( " + cQryAKH + " ) "
	cQuery += "                     AND AKJ1.D_E_L_E_T_ = ' ' ) "
	cQuery += " AND AL3.D_E_L_E_T_ = ' '"
	
	cQuery := ChangeQuery(cQuery)                
				
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "AL3_QRY", .T., .T. )
	AL3_QRY->(dbGoTop())
					
	While AL3_QRY->(!Eof())
	
		If Pco_UsedCube(AL3_QRY->AL3_CONFIG)  
			//se o cubo estiver sendo reprocessado retorna .t. para nao permitir continuar a Digitacao
			If lShowMessage
				Aviso("Atencao", "Cubo "+AL3_QRY->AL3_CONFIG+" esta sendo reprocessado. Aguarde! ", {"Ok"})
			EndIf
			lRet := .T.	
			Exit
		EndIf
	
		AL3_QRY->( dbSkip() )	
		
	EndDo
	
	AL3_QRY->(dbCloseArea())

Else

	aAreaAKH := AKH->(GetArea())
	aAreaAL3 := AL3->(GetArea())
	aAreaAKJ := AKJ->(GetArea())
	
	dbSelectArea("AKH")
	dbSetOrder(1)
	dbSeek(xFilial("AKH")+cProcesso)
	
	While AKH->( ! Eof() .And. AKH_FILIAL+AKH_PROCES == xFilial("AKH")+cProcesso )
	
		If Ascan(aTipoBlq, AKH->AKH_CODBLQ) == 0
			aAdd(aTipoBlq, AKH->AKH_CODBLQ)
		EndIf	

		AKH->(dbSkip())	
		
	EndDo
	
	dbSelectArea("AL3")
	dbSetOrder(1)

	dbSelectArea("AKJ")
	dbSetOrder(1)

	For nX := 1 TO Len(aTipoBlq)
	
		dbSelectArea("AKJ")
		If dbSeek(xFilial("AKJ")+aTipoBlq[nX])
		
			dbSelectArea("AL3")
			//procura a configuracao referente ao orcado/previsto
			If dbSeek(xFilial("AL3")+AKJ->AKJ_PRVCFG)	
		
				If Pco_UsedCube(AL3->AL3_CONFIG)  
					//se o cubo estiver sendo reprocessado retorna .t. para nao permitir continuar a Digitacao
					If lShowMessage
						Aviso("Atencao", "Cubo "+AL3_QRY->AL3_CONFIG+" esta sendo reprocessado. Aguarde! ", {"Ok"})
					EndIf
					lRet := .T.	
					Exit
				EndIf
		
			EndIf
			
			//procura a configuracao referente ao realizado
			If dbSeek(xFilial("AL3")+AKJ->AKJ_REACFG)		
		
				If Pco_UsedCube(AL3->AL3_CONFIG)  
					//se o cubo estiver sendo reprocessado retorna .t. para nao permitir continuar a Digitacao
					If lShowMessage
						Aviso("Atencao", "Cubo "+AL3_QRY->AL3_CONFIG+" esta sendo reprocessado. Aguarde! ", {"Ok"})
					EndIf
					lRet := .T.	
					Exit
				EndIf
		
			EndIf

		EndIf

	Next
	
	RestArea(aAreaAKH)
	RestArea(aAreaAL3)
	RestArea(aAreaAKJ)

EndIf
RestArea(aArea)
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  02/15/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoCubeStatus(cStatus)
Local 	cQuery    := ""
#IFDEF TOP
	Local lQuery := ( TcGetDb() # "AS/400" .and. TCGetDB()!="SYBASE" )
#ELSE
	Local lQuery := .F.	
#ENDIF                     

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"

	If AL1->(FieldPos("AL1_STATUS")) > 0
	
		dbSelectArea("AL1")
		dbSetOrder(1)
		
		If lQuery
			cQuery 	+= "  UPDATE  "
			cQuery 	+= RetSQLName("AL1") + " "
			cQuery 	+= "  SET "
			cQuery 	+= "  AL1_STATUS = '"+cStatus+"' "
			cQuery 	+= "  WHERE "
			cQuery 	+= "  AL1_FILIAL  = '"+xFilial("AL1")+"' "
			cQuery 	+= "  AND AL1_CONFIG = '"+AL1->AL1_CONFIG+"' "
			cQuery 	+= "  AND D_E_L_E_T_ <> '*' "
			
			TcSqlExec(cQuery)
//			TcSqlExec("COMMIT")
			//apos processar query fecha o alias correspondente
			dbSelectArea("AL1")
				
		Else
		
			If MsRLock()  //se conseguir travar atualiza status, senao eh pq esta reprocessando
				AL1->AL1_STATUS := cStatus
				MsUnLock()
			EndIf
				
		EndIf
		
	EndIf

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pco_UsedCubeºAutor  ³Paulo Carnelossi    º Data ³ 19/05/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que verifica se o cubo informado esta em uso pela    º±±
±±º          ³rotina de reprocessamento de cubos (pcoa300)                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Pco_UsedCube(cCodCube)
Local aArea		:= GetArea()
Local aAreaAL1	:= AL1->(GetArea())
Local lRet 		:= .F.

DEFAULT cCodCube := ""

dbSelectArea("AL1")
dbSetOrder(1)

If cCodCube != AL1->AL1_CONFIG  //se nao estiver posicionado no cubo*/
	If dbSeek(xFilial("AL1")+cCodCube)  //posiciona no cubo
		If AL1->(FieldPos("AL1_STATUS")) > 0
			lRet := ( AL1->AL1_STATUS == "2" )
		Else
			lRet := .F.  //Quando nao existir o campo AL1_STATUS retorna sempre que o cubo nao esta sendo usado			lRet := .F.
		EndIf	
	EndIf

Else
	//se ja esta posicionado somente retorna status do cubo
	If AL1->(FieldPos("AL1_STATUS")) > 0
		lRet := ( AL1->AL1_STATUS == "2" )
	Else
		lRet := .F.  //Quando nao existir o campo AL1_STATUS retorna sempre que o cubo nao esta sendo usado
	EndIf	
EndIf

RestArea(aAreaAL1)
RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoGeraSup  ºAutor  ³Paulo Carnelossi    º Data ³ 13/06/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que popula tabela temporaria no banco com conteudo   º±±
±±º          ³CAMPOS - ANALITICA || SUPERIOR                              º±±
±±º          ³Padrao para as entidades 	AK5-Contas Orcamentarias          º±±
±±º          ³							CTT - Centros de Custos           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCOA300                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoGeraSup(cCodCubo, aTmpDim)
Local aArea := GetArea()
Local aAreaAKW := AKW->(GetArea())
Local aArqTrb := {}
Local cArqTrb
Local nPosVet
Local cNomeProc
Local cPlano
Local nPos := 0
DEFAULT cCodCubo := AL1->AL1_CONFIG
DEFAULT aTmpDim  := {}

dbSelectArea("AKW")
dbSetOrder(1)

If dbSeek(xFilial("AKW")+cCodCubo)
	While AKW->(! Eof() .And. AKW_COD == cCodCubo)

		If ! Empty(AKW->AKW_ATUSINT)
			If Alltrim(AKW->AKW_ALIAS) != 'CV0'  // AK5, CTT. CTD, CTH
				If (nPosVet := Ascan(aTmpDim, {|x| x[1] == Alltrim(AKW->AKW_ALIAS)})) == 0
					cArqTrb := _Pco_AK5PopSup(@cNomeProc, Alltrim(AKW->AKW_ALIAS), cPlano)
					aAdd(aArqTrb, { Alltrim(AKW->AKW_ALIAS), cArqTrb, cNomeProc, AKW->AKW_NIVEL  })
					aAdd(aTmpDim, { Alltrim(AKW->AKW_ALIAS), cArqTrb, cNomeProc, AKW->AKW_NIVEL  })
				Else
					aAdd(aArqTrb, { aTmpDim[nPosVet, 1], aTmpDim[nPosVet, 2], aTmpDim[nPosVet, 3], AKW->AKW_NIVEL })
				EndIf
			Else    // ENT05, ENT06, ENT07, ENT08,ENT09
				//POSICIONAR NA CTO NA ENTIDADE QUE VAI GERAR SUPERIOR
				nPos := AT("AKD_ENT",AKW->AKW_CHAVER)  //AKW->AKW_CHAVER -> AKD->AKD_ENT06
				cPlano := Substring(AKW->AKW_CHAVER, nPos + 7, 2 )  // 06
				cEnt   := "E"+cPlano  //E06
				If (nPosVet := Ascan(aTmpDim, {|x| x[1] == cEnt})) == 0
					cArqTrb := _Pco_AK5PopSup(@cNomeProc, Alltrim(AKW->AKW_ALIAS), cPlano)
					aAdd(aArqTrb, { cEnt, cArqTrb, cNomeProc, AKW->AKW_NIVEL })
					aAdd(aTmpDim, { cEnt, cArqTrb, cNomeProc, AKW->AKW_NIVEL })
				Else
					aAdd(aArqTrb, { aTmpDim[nPosVet, 1], aTmpDim[nPosVet, 2], aTmpDim[nPosVet, 3], AKW->AKW_NIVEL })
				EndIf				
			EndIf
		EndIf
		AKW->(dbSkip())
	EndDo
EndIf	
	
//aqui pode ser colocado um ponto de entrada para usuario colocar tabelas de usuarios com hierarquia
RestArea(aArea)
RestArea(aAreaAKW)

Return(aArqTrb)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pco_AK5PopSup ºAutor  ³Paulo Carnelossi  º Data ³ 13/06/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que popula tabela temporaria no banco com conteudo   º±±
±±º          ³CAMPOS - ANALITICA || SUPERIOR                              º±±
±±º          ³Padrao para as entidades 	AK5 - Contas Orcamentarias      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCOA300                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _Pco_AK5PopSup(cNomeProc, cAliasAKW, cPlano)
Local nOrdem
Local bSeek
Local bWhile
Local bAtual
Local bSuperior
Local bCondRecursiv	
Local bLeftWhile
Local bCond
Local bExecute 		:= {|x,y| Pco_InsereTabela(x,y) }
Local lProc         := .T.
Local aResult 		:= {}
Local nPos          := 0
Local aStruct 		:= {}
Local cIndTmp 		:= "ANALITICA+SUPERIOR"
Local aSup          := {}

Private cArquivo

If cAliasAKW == "AK5"
	nOrdem        := 1
	bSeek         := {|| dbSeek(xFilial()) }
	bWhile        := {|| AK5_FILIAL == xFilial() }
	bAtual        := {|| AK5_CODIGO }
	bSuperior     := {|| AK5_COSUP }
	bCondRecursiv := {|| ! Empty(AK5_COSUP) }
	bLeftWhile    := {|| AK5_FILIAL+AK5_CODIGO }
	bCond         := {|| AK5_TIPO == "2" }
ElseIf cAliasAKW == "CTT"
	nOrdem 		  := 1
	bSeek 		  := {|| dbSeek(xFilial()) }
	bWhile        := {|| CTT_FILIAL == xFilial() }
	bAtual 		  := {|| CTT_CUSTO }
	bSuperior 	  := {|| CTT_CCSUP }
	bCondRecursiv := {|| ! Empty(CTT_CCSUP) }
	bLeftWhile 	  := {|| CTT_FILIAL+CTT_CUSTO }
	bCond 		  := {|| CTT_CLASSE == "2" }
ElseIf cAliasAKW == "CTD"
	nOrdem 		  := 1
	bSeek 		  := {|| dbSeek(xFilial()) }
	bWhile        := {|| CTD_FILIAL == xFilial() }
	bAtual 		  := {|| CTD_ITEM }
	bSuperior 	  := {|| CTD_ITSUP }
	bCondRecursiv := {|| ! Empty(CTD_ITSUP) }
	bLeftWhile 	  := {|| CTD_FILIAL+CTD_ITEM }
	bCond 		  := {|| CTD_CLASSE == "2" }
ElseIf cAliasAKW == "CTH"
	nOrdem 		  := 1
	bSeek 		  := {|| dbSeek(xFilial()) }
	bWhile        := {|| CTH_FILIAL == xFilial() }
	bAtual 		  := {|| CTH_CLVL }
	bSuperior 	  := {|| CTH_CLSUP }
	bCondRecursiv := {|| ! Empty(CTH_CLSUP) }
	bLeftWhile 	  := {|| CTH_FILIAL+CTH_CLVL }
	bCond 		  := {|| CTH_CLASSE == "2" }
ElseIf cAliasAKW == "CV0"
	//POSICIONAR NA CTO NA ENTIDADE QUE VAI GERAR SUPERIOR
	dbSelectArea("CT0")
	dbSetOrder(1)
	dbSeek(xFilial()+cPlano)
	nOrdem := 1
	bSeek := {|| dbSeek(xFilial()+CT0->CT0_ENTIDA) }
	bWhile := {|| CV0_FILIAL == xFilial() .And. CV0_PLANO == CT0->CT0_ENTIDA }
	bAtual := {|| CV0_CODIGO }
	bSuperior := {|| CV0_ENTSUP }
	bCondRecursiv := {|| ! Empty(CV0_ENTSUP) }
	bLeftWhile := {|| CV0_FILIAL+CV0_PLANO+CV0_CODIGO }
	bCond := {|| CV0_CLASSE == "2" }
EndIf
//acaba definicao da estrutura do temporario
aAdd(aStruct,{"ANALITICA"	,	"C", Len( (cAliasAKW)->(Eval(bAtual)) ), 00})
aAdd(aStruct,{"SUPERIOR"	,	"C", Len( (cAliasAKW)->(Eval(bSuperior)) ), 00})
// Cria a tabela temporia direto no banco de dados	                					
cArquivo := CriaTrab( , .F.)
MsErase(cArquivo)
MsCreate(cArquivo,aStruct, "TOPCONN")
Sleep(500)

dbUseArea(.T., "TOPCONN",cArquivo,cArquivo/*cAlias*/,.T.,.F.)
// Cria o indice temporario
IndRegua(cArquivo/*cAlias*/,cArquivo,cIndTmp,,)
If lProc
	/* -------------------------------------------------------------------------
	  Cria e instala as procedures dinâmicas para gerar niveis superiores
	   para as entidades utilizadas CT1, CTT, CTD, CTH, ENT05, ENT06,..,ENT09
	   ------------------------------------------------------------------------- */ 
	aSup := GeraSupProc( cArquivo, cAliasAKW, cPlano ) 
	If aSup[1]  // Se procedure criada com sucesso
		cNomeProc:= aSup[2]
        //executar a procedure
		aResult := TCSPExec( xProcedures(StrTran(cNomeProc, "_"+cEmpAnt,"" )), xFilial(cAliasAKW))
		If Empty(aResult) .Or. Empty(aResult[1]) .Or. aResult[1] = "0"
			MsgAlert(STR0737)  //"Erro na Execucao da Procedure."
			lProc := .f.
		EndIf
	Else
		lProc := .f.
   	Endif
EndIf
If !lProc
	Pco_PrimSup(cAliasAKW, nOrdem, bSeek, bWhile, bCond, bAtual, bSuperior, bLeftWhile, bCondRecursiv, bExecute, cPlano )
EndIf

dbSelectArea(cArquivo)
dbCloseArea()
Return(cArquivo)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pco_InsereTabela ºAutor ³Paulo Carnelossi º Data ³ 13/06/08 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que popula tabela temporaria no banco com conteudo   º±±
±±º          ³CAMPOS - ANALITICA || SUPERIOR                              º±±
±±º          ³Padrao para as entidades                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCOA300                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±5±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pco_InsereTabela(cAtual, cSuperior)
Local aArea := GetArea()

dbSelectArea(cArquivo)

RecLock(cArquivo, .T.)
(cArquivo)->ANALITICA := cAtual
(cArquivo)->SUPERIOR := cSuperior
MsUnLock()

RestArea(aArea)
              
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pco_PrimSup  ºAutor  ³Paulo Carnelossi   º Data ³ 13/06/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que popula tabela temporaria no banco com conteudo   º±±
±±º          ³CAMPOS - ANALITICA || SUPERIOR                              º±±
±±º          ³Padrao para as entidades   ROTINA INICIAL                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCOA300                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pco_PrimSup(cAlias, nOrdem, bSeek, bWhile, bCond, bAtual, bSuperior, bLeftWhile, bCondRecursiv, bExecute, cPlano )

dbSelectArea(cAlias)
dbSetOrder(nOrdem)

Eval(bSeek)

While (cAlias)->( ! Eof() .And. Eval(bWhile) )

	If (cAlias)->(Eval(bCond))
		Pco_Superiores( cAlias, nOrdem, Eval(bAtual), Eval(bSuperior), bSuperior, bLeftWhile, bCondRecursiv, bExecute, cPlano)
	EndIf	

	dbSelectArea(cAlias)
	dbSkip()
EndDo

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pco_PrimSup  ºAutor  ³Paulo Carnelossi   º Data ³ 13/06/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao que popula tabela temporaria no banco com conteudo   º±±
±±º          ³CAMPOS - ANALITICA || SUPERIOR                              º±±
±±º          ³Padrao para as entidades                                    º±±
±±º          ³Recursiva para chegar ao topo da entidade superior          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCOA300                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Pco_Superiores( cAlias, nOrdem, cAtual, cSuperior, bSuperior, bLeftWhile, bCondRecursiv, bExecute, cPlano)
Local aArea := GetArea()

dbSelectArea(cAlias)
dbSetOrder(nOrdem)

If cAlias == 'CV0'
	MsSeek(xFilial()+cPlano+cSuperior)
	While (cAlias)->( ! Eof() .And. Alltrim(Eval(bLeftWhile)) == Alltrim(xFilial()+cPlano+cSuperior) )
	
		Eval(bExecute, cAtual, cSuperior)
	
		If Eval(bCondRecursiv)
			Pco_Superiores( cAlias, nOrdem, cAtual, Eval(bSuperior), bSuperior, bLeftWhile, bCondRecursiv, bExecute, cPlano)		
		Else
			Exit  //chegou ao topo
		EndIf
	
		dbSelectArea(cAlias)
		dbSkip()
		
	EndDo
Else 
	MsSeek(xFilial()+cSuperior)
	
	While (cAlias)->( ! Eof() .And. Eval(bLeftWhile) == xFilial()+cSuperior )
	
		Eval(bExecute, cAtual, cSuperior)
	
		If Eval(bCondRecursiv)
			Pco_Superiores( cAlias, nOrdem, cAtual, Eval(bSuperior), bSuperior, bLeftWhile, bCondRecursiv, bExecute)		
		Else
			Exit  //chegou ao topo
		EndIf
	
		dbSelectArea(cAlias)
		dbSkip()
		
	EndDo
EndIf	
RestArea(aArea)

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PCOSPAK5sup³ Autor ³ Alice Yaeko Yamamoto  ³ Data ³02.07.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria as procedures para popular a tabela de superiores       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOA300Sup( cTrb )                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso     ³ SigaPCO                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Par„metros³ ExpC1 = cTrb - nome da Tabela a popular                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PcoSPAK5Sup( cTrb) 
Local cQuery  := ""
Local aCampos := AK5->(DbStruct())
Local nPos    := 0
Local cTipo   := ""
Local cProc   := CriaTrab(,.F.)+"SUPAK5_"+cEmpAnt
Local lRet := .T.

cQuery:="Create Procedure "+cProc+" ("+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "AK5_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery+="   @IN_FILIAL  "+cTipo+CRLF
cQuery+="   @OUT_RESULT Char( 01 ) OutPut"+CRLF
cQuery+=")"+CRLF

cQuery+="as"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "AK5_CODIGO" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cCodigo    "+cTipo+CRLF
cQuery+="declare @cCodAux    "+cTipo+CRLF
cQuery+="declare @cSup       "+cTipo+CRLF
cQuery+="declare @cSupAux    "+cTipo+CRLF
cQuery+="declare @iRecno     integer"+CRLF
cQuery+="Declare @iTranCount integer"+CRLF
cQuery+="Declare @iRegs      integer"+CRLF
cQuery+="Declare @iRecnoAux  integer"+CRLF

cQuery+="begin"+CRLF
cQuery+="   Select @OUT_RESULT = '0'"+CRLF
cQuery+="   Select @cCodigo = ''"+CRLF
cQuery+="   Select @cSup    = ''"+CRLF
cQuery+="   Select @cCodAux = ''"+CRLF
cQuery+="   Select @cSupAux = ''"+CRLF
cQuery+="   Select @iRecno  = 0"+CRLF
cQuery+="   Select @iRegs      = 0"+CRLF
   
cQuery+="   Declare AK5Sup cursor for"+CRLF
cQuery+="   Select AK5_CODIGO, AK5_COSUP"+CRLF
cQuery+="     From "+RetSqlName("AK5")+CRLF
cQuery+="    where AK5_FILIAL = @IN_FILIAL"+CRLF
cQuery+="      AND AK5_TIPO   = '2'"+CRLF
cQuery+="      AND D_E_L_E_T_ = ' '"+CRLF
cQuery+="   Group by AK5_CODIGO, AK5_COSUP"+CRLF
cQuery+="   for read only"+CRLF
   
cQuery+="   Open AK5Sup"+CRLF
cQuery+="   Fetch AK5Sup into @cCodigo, @cSup"+CRLF
   
cQuery+="   While @@fetch_status = 0  begin"+CRLF
cQuery+="      Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="      Select @iRecno = @iRecno + 1"+CRLF
      
cQuery+="      If @cSup != ' ' begin"+CRLF
cQuery+="         Select @iRegs = @iRegs+1"+CRLF
cQuery+="         If @iRegs = 1 begin"+CRLF
cQuery+="            begin tran"+CRLF
cQuery+="            select @iRegs = @iRegs"+CRLF
cQuery+="         End"+CRLF
cQuery+="         Insert into "+cTrb+" ( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                        Values( @cCodigo,   @cSup,    @iRecno    )"+CRLF
cQuery+="         If @iRegs > 10000 begin"+CRLF
cQuery+="            commit tran"+CRLF
cQuery+="            select @iRegs = 0"+CRLF
cQuery+="         end"+CRLF
cQuery+="      End"+CRLF
      /* -------------------------------
          Ir subindo ate o ultimo nivel
         ------------------------------- */
cQuery+="      select @cCodAux = @cSup"+CRLF
cQuery+="      select @cSupAux = @cSup"+CRLF
cQuery+="      While @cCodAux != ' ' begin"+CRLF
         
cQuery+="         Select @iRecnoAux = null"+CRLF
cQuery+="         Select @iRecnoAux = R_E_C_N_O_"+CRLF
cQuery+="           From "+RetSqlName("AK5")+CRLF
cQuery+="          Where AK5_FILIAL = @IN_FILIAL"+CRLF
cQuery+="            and AK5_CODIGO = @cSupAux"+CRLF
cQuery+="            and D_E_L_E_T_ = ' '"+CRLF

cQuery+="         If @iRecnoAux is not null begin"+CRLF
cQuery+="            Select @cCodAux = AK5_COSUP"+CRLF
cQuery+="              From "+RetSqlName("AK5")+CRLF
cQuery+="             Where AK5_FILIAL = @IN_FILIAL"+CRLF
cQuery+="               and AK5_CODIGO = @cSupAux"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
         
cQuery+="            If @cCodAux != ' ' begin"+CRLF
cQuery+="               select @iRegs = @iRegs + 1"+CRLF
            
cQuery+="               Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="   		   	Select @iRecno = @iRecno + 1"+CRLF
            
cQuery+="               If @iRegs = 1 begin"+CRLF
cQuery+="                  begin tran"+CRLF
cQuery+="                  select @iRegs = @iRegs"+CRLF
cQuery+="               End"+CRLF
cQuery+="               Insert into "+cTrb+" ( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                              Values( @cCodigo,   @cCodAux,    @iRecno    )"+CRLF
cQuery+="               If @iRegs > 10000 begin"+CRLF
cQuery+="                  commit tran"+CRLF
cQuery+="                  Select @iRegs = 0"+CRLF
cQuery+="               End"+CRLF
cQuery+="            End"+CRLF
cQuery+="            select @cSupAux = @cCodAux"+CRLF
cQuery+="         End else begin"+CRLF
cQuery+="            select @cCodAux = ' '"+CRLF
cQuery+="         End"+CRLF
cQuery+="      End"+CRLF
      
cQuery+="      Fetch AK5Sup into @cCodigo, @cSup"+CRLF
cQuery+="   End"+CRLF
cQuery+="   close AK5Sup"+CRLF
cQuery+="   deallocate AK5Sup"+CRLF
cQuery+="   If @iRegs > 0 begin"+CRLF
cQuery+="      Commit tran"+CRLF
cQuery+="      select @iTranCount = 0"+CRLF
cQuery+="   End"+CRLF
cQuery+="   Select @OUT_RESULT = '1'"+CRLF
cQuery+="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.f., cQuery, 0)

If Empty( cQuery )
	MsgAlert(STR0738+cProc)  //'A query de geracao de Contas de niveis superiores nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		cRet := TcSqlExec(cQuery) 
		If cRet <> 0 
			If !__lBlind
				MsgAlert(STR0739+cProc)  //'Erro na criacao da procedure de geracaode superiores'
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

Return({lRet, cProc})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PcoSPCTTSup³ Autor ³ Alice Yaeko Yamamoto  ³ Data ³02.07.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria as procedures para popular a tabela de superiores       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOA300Sup( cTrb )                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso     ³ SigaPCO                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Par„metros³ ExpC1 = cTrb - nome da Tabela a popular                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PcoSPCTTSup( cTrb )
Local cQuery  := ""
Local aCampos := CTT->(DbStruct())
Local nPos    := 0
Local cTipo   := ""
Local cProc   := CriaTrab(,.F.)+"SUPCTT_"+cEmpAnt
Local lRet := .T.

cQuery:="Create Procedure "+cProc+"( "+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTT_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery+="   @IN_FILIAL  "+cTipo+CRLF
cQuery+="   @OUT_RESULT Char( 01 ) OutPut"+CRLF
cQuery+=")"+CRLF

cQuery+="as"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTT_CUSTO" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cCodigo    "+cTipo+CRLF
cQuery+="declare @cCodAux    "+cTipo+CRLF
cQuery+="declare @cSup       "+cTipo+CRLF
cQuery+="declare @cSupAux    "+cTipo+CRLF
cQuery+="declare @iRecno     integer"+CRLF
cQuery+="Declare @iTranCount integer"+CRLF
cQuery+="Declare @iRegs      integer  "+CRLF
cQuery+="Declare @iRecnoAux  integer  "+CRLF
cQuery+=CRLF
cQuery+="begin"+CRLF
cQuery+="   "+CRLF
cQuery+="   Select @cCodigo = ''"+CRLF
cQuery+="   Select @cSup    = ''"+CRLF
cQuery+="   Select @cCodAux = ''"+CRLF
cQuery+="   Select @cSupAux = ''"+CRLF
cQuery+="   Select @iRecno  = 0"+CRLF
cQuery+="   Select @iRegs      = 0"+CRLF

cQuery+="   Declare CTTSup cursor for"+CRLF
cQuery+="   Select CTT_CUSTO, CTT_CCSUP"+CRLF
cQuery+="     From "+RetSqlName("CTT")+CRLF
cQuery+="    where CTT_FILIAL = @IN_FILIAL"+CRLF
cQuery+="      AND CTT_CLASSE = '2'"+CRLF
cQuery+="      AND D_E_L_E_T_ = ' '"+CRLF
cQuery+="   Group by CTT_CUSTO, CTT_CCSUP"+CRLF
cQuery+="   for read only"+CRLF
   
cQuery+="   Open CTTSup"+CRLF
cQuery+="   Fetch CTTSup into @cCodigo, @cSup"+CRLF
   
cQuery+="   While @@fetch_status = 0  begin"+CRLF

cQuery+="      Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="      Select @iRecno = @iRecno + 1"+CRLF

cQuery+="      If @cSup != ' ' begin"+CRLF
cQuery+="         Select @iRegs = @iRegs+1"+CRLF
cQuery+="         If @iRegs = 1 begin"+CRLF
cQuery+="            begin tran"+CRLF
cQuery+="            select @iRegs = @iRegs"+CRLF
cQuery+="         End"+CRLF
cQuery+="         Insert into "+cTrb+" ( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                        Values( @cCodigo,   @cSup,    @iRecno    )"+CRLF
cQuery+="         If @iRegs > 10000 begin"+CRLF
cQuery+="            commit tran"+CRLF
cQuery+="            select @iRegs = 0"+CRLF
cQuery+="         end"+CRLF
cQuery+="      End"+CRLF
      /* -------------------------------
          Ir subindo ate o ultimo nivel
         ------------------------------- */
cQuery+="      select @cCodAux = @cSup"+CRLF
cQuery+="      select @cSupAux = @cSup"+CRLF
cQuery+="      While @cCodAux != ' ' begin"+CRLF

cQuery+="         Select @iRecnoAux = NULL"+CRLF
cQuery+="         Select @iRecnoAux = R_E_C_N_O_"+CRLF
cQuery+="           From "+RetSqlName("CTT")+CRLF
cQuery+="          Where CTT_FILIAL = @IN_FILIAL"+CRLF
cQuery+="            and CTT_CUSTO  = @cSupAux"+CRLF
cQuery+="            and D_E_L_E_T_ = ' '"+CRLF

cQuery+="         If @iRecnoAux is not null begin "+CRLF
cQuery+="            Select @cCodAux = CTT_CCSUP"+CRLF
cQuery+="              From "+RetSqlName("CTT")+CRLF
cQuery+="             Where CTT_FILIAL = @IN_FILIAL"+CRLF
cQuery+="               and CTT_CUSTO  = @cSupAux"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
         
cQuery+="            If @cCodAux != ' ' begin"+CRLF
cQuery+="               select @iRegs = @iRegs + 1"+CRLF
            
cQuery+="               Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="               Select @iRecno = @iRecno + 1"+CRLF
            
cQuery+="               If @iRegs = 1 begin"+CRLF
cQuery+="                  begin tran"+CRLF
cQuery+="                  select @iRegs = @iRegs"+CRLF
cQuery+="               End"+CRLF
cQuery+="               Insert into "+cTrb+"( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                              Values( @cCodigo,   @cCodAux,    @iRecno    )"+CRLF
cQuery+="               If @iRegs > 10000 begin"+CRLF
cQuery+="                  commit tran"+CRLF
cQuery+="                  Select @iRegs = 0"+CRLF
cQuery+="               End"+CRLF
cQuery+="            End"+CRLF
cQuery+="            select @cSupAux = @cCodAux"+CRLF
cQuery+="         end else begin"+CRLF
cQuery+="            select @cCodAux = ' '"+CRLF
cQuery+="         End"+CRLF
cQuery+="      End"+CRLF
cQuery+="      Fetch CTTSup into @cCodigo, @cSup"+CRLF
cQuery+="   End"+CRLF
cQuery+="   close CTTSup"+CRLF
cQuery+="   deallocate CTTSup"+CRLF            

cQuery+="   If @iRegs > 0 begin"+CRLF
cQuery+="      Commit tran"+CRLF
cQuery+="      select @iTranCount = 0"+CRLF
cQuery+="   End"+CRLF
cQuery+="   Select @OUT_RESULT = '1'"+CRLF
   
cQuery+="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())) )
cQuery := CtbAjustaP(.F., cQuery, 0)

If Empty( cQuery )
	MsgAlert(STR0740+cProc)//'A query de geracao de C Custos de niveis superiores nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		cRet := TcSqlExec(cQuery) 
		If cRet <> 0 
			If !__lBlind
				MsgAlert(STR0739+cProc) //'Erro na criacao da procedure de geracao de níveis superiores'
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

Return({lRet, cProc})
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoIniProcºAutor  ³ Acacio Egas        º Data ³  07/24/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de inicializacao da gravacao de lancamentos por     º±±
±±º          ³ processo. O Processo deve ter um Tipo de Saldo Especifico. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPCO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoIniProc( cProcesso )

Local cSldProc		:= ALLTRIM(SuperGetMV("MV_PCO" + SubStr( cProcesso , 4 , 3 ) ,.F.,""))

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"

	If !Empty(cSldProc)

		cUpd := "UPDATE " + RetSqlName("AKD") + " SET AKD_STATUS='3' WHERE AKD_PROCES='" + cProcesso + "' AND D_E_L_E_T_=' ' "
		TcSqlExec( cUpd )
		TcRefresh(RetSqlName("AKD"))

	EndIf
	PcoIniLan(cProcesso)

EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoDetProcºAutor  ³ Acacio Egas        º Data ³  07/24/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de geracao dos lancamentos por processo.            º±±
±±º          ³ O Processo deve ter um Tipo de Saldo Especifico.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPCO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoDetProc( cProcesso , cItem , cPrograma , lDeleta , cProcDel )

	PcoDetLan(cProcesso,cItem,cPrograma,lDeleta, cProcDel)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoDetProcºAutor  ³ Acacio Egas        º Data ³  07/24/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de Finalização dos lancamentos por processo.        º±±
±±º          ³ O Processo deve ter um Tipo de Saldo Especifico.           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPCO                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PcoFinProc( cProcesso , lForceVis , lProc , dDataIni , dDateFim )

Local aCposVisual	:= {} 
Local aArea			:= GetArea()
Local nX,  aLoteProc:= {}
Local lRet			:= .T.
Local nPosLote             
Local lNotBlind		:= !IsBlind()
Local nUltProc 		:= Len(aPcoProc)

//******************************************************************************
//   Para a Utilização desta rotina é necessario a criação de um parametro     *
// com MV_PCO + os 3 ultimos digitos do codigo do processo. Este parametro     *
// deve conter o Tipo de Saldo especifico para o Processo. o Tipo de Saldo     *
// informado não pode ser utilizado em outro lançamento.                       *
//******************************************************************************

Local cSldProc		:= ALLTRIM(SuperGetMV("MV_PCO" + SubStr( cProcesso , 4 , 3 ) ,.F.,""))

DEFAULT lForceVis	:= .F.                    
DEFAULT lProc       := .F.

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"

	If !Empty(cSldProc)

		If nUltProc > 0
		
			AK8->(dbSetOrder(1))
			AK8->(MsSeek(xFilial()+cProcesso))
			FreeUsedCodes(.T.)
			If !Empty(aPcoProc[nUltProc, PCO_REGLANC])
		
				cUpd := "UPDATE " + RetSqlName("AKD") + " SET AKD_STATUS='1' WHERE AKD_PROCES='" + cProcesso + "' AND D_E_L_E_T_=' ' AND AKD_STATUS='2'"
				TcSqlExec( cUpd )
				TcRefresh(RetSqlName("AKD"))
		
				For nX := 1 TO Len(aPcoProc[nUltProc, PCO_REGLANC]) 
					AKD->(dbGoto(aPcoProc[nUltProc, PCO_REGLANC, nX]))
					If AKD->AKD_STATUS != "3"
						If (nPosLote	:=	ASCAN(aLoteProc, {|x| x[1] == AKD->AKD_LOTE}))==0
							aAdd(aLoteProc, {AKD->AKD_LOTE,{aPcoProc[nUltProc, PCO_REGLANC, nX]}})
						Else
							AAdd(aLoteProc[nPosLote][2],aPcoProc[nUltProc, PCO_REGLANC, nX])
						EndIf		
					EndIf
				Next
				DbSelectArea('AKD')
				While ( GetSX8Len() > aPcoProc[nUltProc, PCO_SAVESX8] )
					ConFirmSX8()
				EndDo
			
				aRecLanc := aPcoProc[nUltProc, PCO_REGLANC 	]
				aRecBlq  := aPcoProc[nUltProc, PCO_REGBLOQ 	]
				nSaveSX8 := aPcoProc[nUltProc, PCO_SAVESX8  ]
				PcoFreeBlq( cProcesso )
				aSize(aPcoProc, nUltProc-1)
			
				For nX := 1 To Len(aLoteProc)
				
					dbSelectArea("SX3")
					dbSetOrder(1)
					dbSeek("AKD")
					While !Eof() .and. SX3->X3_ARQUIVO == "AKD"
				
						If X3USO(x3_usado) .AND. cNivel >= x3_nivel
				
							nPos := AT(Alltrim(SX3->X3_CAMPO)+";",AK8->AK8_PROPLC)
							If nPos > 0
				
								If Substr(AK8->AK8_PROPLC,Len(Alltrim(SX3->X3_CAMPO))+nPos+1,1) == "1"
				
									aAdd(aCposVisual,Alltrim(SX3->X3_CAMPO))
				
								EndIf
				
							EndIf
				
						EndIf
						dbSkip()
				
					End		        
					
					If lForceVis .Or. AK8->AK8_VISUAL == "1"

						lRet := PCOA050(4,,aCposVisual,aLoteProc[nX][2])

					Else
					
						//lRet := PCOA050(4,.T.,aCposVisual,aLoteProc[nX][2]) // A Rotina PCOA050 não valida automatica.
						lRet := .T.
					
					EndIf			
			
					If !lRet
						
						cUpd := "UPDATE " + RetSqlName("AKD") + " SET AKD_STATUS='2' WHERE AKD_PROCES='" + cProcesso + "' AND D_E_L_E_T_=' ' AND AKD_STATUS='1' AND AKD_LOTE='" + aLoteProc[nX][1] + "'"
						TcSqlExec( cUpd )
						TcRefresh(RetSqlName("AKD"))
					
					EndIf
					
				Next
						
				aParam := {" AND AKD_PROCES='" + cProcesso + "' ", " AND AKS_TPSALD='" + cSldProc + "' ", " AND AKT_TPSALD='" + cSldProc + "' " }
				
				aAuto := { "  " , "ZZ" , dDataIni , dDateFim }
				
				Pcoa300( aParam , aAuto )	
						
			EndIf
		
		EndIf

	Else
	
		PcoFinLan( cProcesso , lForceVis , lProc )
	
	EndIf    

EndIf

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoIntransºAutor  ³ Acacio Egas        º Data ³  08/12/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna se a Rotina PcoDetLan esta dentro de uma transacao º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCOXSLD                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoIntrans()
Return lDetTransa
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoIniInt³ Autor ³ Daniel Leme            ³ Data ³ 11-08-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao inicializacao da gravacao dos lancamentos de Integração³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoIniInt(cProcesso)
Local nUltProc
Local nX, aProcDep

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"

	//*********************************************************
	// Prepara variavel de controle do estorno da contigencia *
	//*********************************************************
	cIDLan		:= StrZero(1,Len(AMJ->AMJ_ID))
	lDetLanc		:= .F.
	aRecBlq		:= Nil
	aRecLanc		:= {}

	If aScan( aMudouAcols , {|x| x[1]==cProcesso})==0
		aAdd( aMudouAcols , {cProcesso,.F.} )
	EndIf

	If Empty(cPcoLote)
		nSaveSX8	:= GetSX8Len()
	EndIf
    
    //adiciona no array aPcoProc (Static )e insere um array com 
    // 1 - Codigo do Processo
    // 2 - Logico .F.  (lDetLan - qdo grava um lcto em pcodetlan muda para .T.)
    // 3 - array contendo os recnos AKD referente ao bloqueio
    // 4 - array contendo os recnos dos lancamentos (AKD)
    // 5 - NUMERO DO LOTE (VERIFICAR O Q COLOCA)
    // 6 - NUMERO SX8 (OS Q JA ESTAO RESERVADOS)
    // 7 - ID DO LANCAMENTO
    
	aAdd(aPcoProc, aClone(Array(7)) )
	nUltProc := Len(aPcoProc)
	aPcoProc[nUltProc, PCO_PROC 	] 	:= cProcesso
	aPcoProc[nUltProc, PCO_LDETLAN 	] 	:= .F.
	aPcoProc[nUltProc, PCO_REGBLOQ 	] 	:= aClone({})
	aPcoProc[nUltProc, PCO_REGLANC 	] 	:= aClone({})
	aPcoProc[nUltProc, PCO_LOTE 	] 	:= ""
	aPcoProc[nUltProc, PCO_SAVESX8 	] 	:= GetSX8Len()
	aPcoProc[nUltProc, PCO_IDLAN 	] 	:= StrZero(1,Len(AKD->AKD_ID))

	//abre arquivos 
	If nUltProc == 1

		PcoAbreArq(cProcesso)

		aProcDep := PcoProcRelac(cProcesso)
		For nX := 1 To Len(aProcDep)
			PcoAbreArq(aProcDep[nX])			
		Next // nX

	EndIf	
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoFinInt³ Autor ³ Daniel Leme            ³ Data ³ 11-08-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de finalizacao dos lancamentos de Integração           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoFinInt(cProcesso)
Local aArea			:= GetArea()
Local nUltProc 	:= Len(aPcoProc)
Local nQtReserv

If SuperGetMV("MV_PCOINTE",.F.,"2")=="1"
	
	AK8->(dbSetOrder(1))
	AK8->(MsSeek(xFilial()+cProcesso))
	FreeUsedCodes(.T.)

	DbSelectArea('AMJ')
	nQtReserv := GetSX8Len()
	While ( GetSX8Len() > aPcoProc[nUltProc, PCO_SAVESX8] )
		RollBackSX8()
		If nQtReserv == GetSX8Len()  //contingencia para nao entrar em loop infinito
			Exit                     //se depois do RollBackSX8() nao decrementou 
		EndIf
	EndDo
		
   
   If nUltProc > 0
    	aRecLanc := aPcoProc[nUltProc, PCO_REGLANC 	]
    	aSize(aPcoProc, nUltProc-1)
   EndIf

EndIf

RestArea(aArea)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoDetInt³ Autor ³ Daniel Leme            ³ Data ³ 06/08/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de geracao dos lancamentos na área de Integração       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoDetInt(cProcesso,cItem,cPrograma,lDeleta, cProcDel,cAliasLanc)
Local aArea			:= GetArea()
Local aAreaAMK		
Local aAreaAKB		
Local aAreaLanc		
Local aAreaSX3		:= SX3->(GetArea())
Local aRec_Lanc		:= {}
Local cChave		:= ""
Local lAtivo		:= .F.
Local nx
Local nZ, cNomCpo := "", aCposNew := {}
Local lFoundAMK
Local nLinhas := 1, aCposForm := {}, aCpos_Form := {}
Local nY, nTam, nElemChk, nPosCpo, cContCpo, aCposArray := {}
Local nRec_Lanc := 0
Local lNotBlind		:= !IsBlind()
Local nUltProc      := Len(aPcoProc)

Local cAliasQry := ""
Local lSeek 	 := .T.
Local cQuery := "" 

DEFAULT lDeleta 	:= .F.
DEFAULT cProcDel 	:= ""

DEFAULT cAliasLanc := "AMJ"

If SuperGetMV("MV_PCOINTE",.T.,"2")=="1"

	//***************************************************************
	//      Data: 12/08/09 - Acacio Egas                            *
	// Verrifica se a PcoDetLan foi chamada dentro de uma Transacao.*
	// Neste caso nao se pode manipular as Tabelas AKS e AKT dentro *
	// da transacao. A atualização sera feita na PcoFinLan.         *
	//***************************************************************
	If Intransact()
		lDetTransa := .T.
	EndIf
	
	//-- Colocado este retorno para quando as rotinas que chamar pcodetint()
	//-- nao for chamado entre as funcoes PcoIniInt() e PcoFinInt()
	If Empty(aPcoProc) .Or. aRecBlq != Nil
		RestArea( aArea )
		Return
	EndIf	

	aAreaAMK := AMK->(GetArea())
	aAreaAKB := AKB->(GetArea())
	aAreaLanc:= AMJ->(GetArea())

	lFoundAMK := PcoHasInt(cProcesso,cItem)

	dbSelectArea("AKB")
	dbSetOrder(1)
	If MsSeek(xFilial("AKB")+cProcesso+cItem) .And. (lFoundAMK .Or. AKB->AKB_CFGON == "1")

		/*/
		Descricao do vetor aCposForm e aCpos_Form:
		
		aCposForm[1] : Nome do campo na tabela de configuracao de lancamentos (AMK)
		aCposForm[2] : Nome do campo na tabela de lancamentos (AMJ)
		aCposForm[3] : .T. - Utiliza funcao PcoPlancel()
				   		.F. - Formula em expressao ADVPL        
		aCposForm[4] : Nome do campo na grade de configuracao de lancamentos (AMK)p/ tratar erro
		aCposForm[5] : Resultado apos macro execucao
		/*/
	
		aCposForm	:= PcoCposForm(5)
		aCposNew		:= PcoCposNew(4)
	
		//-- aCposNew  - Preenche o array aCpos_Form com campos de usuário-> estrutura idêntica ao array aCposForm
		For nZ := 1 To Len(aCposNew)  
				
			cNomCpo := aCposNew[nZ]
			If AMK->(FieldPos(StrTran(cNomCpo,"AMJ_","AMK_"))) > 0
				aAdd(aCpos_Form, { StrTran(cNomCpo,"AMJ_","AMK_"), ;
									cNomCpo, ;
									.F., ;
									StrTran(cNomCpo,"AMJ_","AMK_"), ;
									NIL })
			EndIf
				
		Next  //-- nZ
	
		dbSelectArea(AKB->AKB_ENTIDA)
		dbSetOrder(AKB->AKB_INDICE)
		//-- Quando o usuário seleciona opção de agrupar, limpa chave de origem		
		If Type("lAgrupa") != "U" .And. lAgrupa
			cChave := ""
		Else
			If cProcesso $ "000005" .And. ( cItem $ "04" )
				//-- Complemento da Chave para item Contabil e Classe de Valor
				cChave := Padr(AKB->AKB_ENTIDA+&(IndexKey())+SEZ->EZ_ITEMCTA+SEZ->EZ_CLVL,Len(AMJ->AMJ_CHAVE))
			ElseIf cProcesso $ "000006" .And. ( cItem $ "03" )
				//-- Complemento da Chave para item Contabil e Classe de Valor
				cChave := Padr(AKB->AKB_ENTIDA+&(IndexKey())+SEZ->EZ_ITEMCTA+SEZ->EZ_CLVL,Len(AMJ->AMJ_CHAVE))
			ElseIf cProcesso $ "000007"//|000102"
				cChave := ""
			ElseIf cProcesso == "000009" .And. ! ( cItem $ "01|30" )
				cChave := ""
			ElseIf cProcesso == "000010" .And. ! ( cItem $ "01|16" )
				cChave := ""
			ElseIf cProcesso == "000011" .And. ! ( cItem $ "01" )
				cChave := ""
			ElseIf cProcesso == "000016" .And. ! ( cItem $ "01|02" )
				cChave := ""
			ElseIf cProcesso == "000017" .And. ! ( cItem $ "01|02" )
				cChave := ""
			ElseIf cProcesso == "000056"  //Eliminacao de residuo sempre gera lcto
				cChave := ""              //em lote novo e nao fica vinculado pela chave
			ElseIf cProcesso == "000100" .And. cItem $ "02|04"
				cChave := ""		
			ElseIf cProcesso == "000356"  //Solicitação de Contignecia
				cChave := Padr("ALJ"+&(IndexKey())+ cItem,Len(AMJ->AMJ_CHAVE))
			Else
				cChave := Padr(AKB->AKB_ENTIDA+&(IndexKey()),Len(AMJ->AMJ_CHAVE))
			EndIf
	
		EndIf
		
		//-- Caso seja preenchida a chave, serão buscados os registros para esta chave
		If !Empty(cChave) 
		
				cAliasQry := GetNextAlias() 
				cQuery := " SELECT AMJ_LOTE LOTE,R_E_C_N_O_ RECNO FROM " + RetSqlName( "AMJ" ) 
				cQuery += " WHERE "
				cQuery += " 	AMJ_FILIAL 		= '" + xFilial("AMJ")	+ "'" 
				cQuery += " 	AND AMJ_CHAVE  = '" + cChave				+ "'" 
				cQuery += " 	AND AMJ_PROCES = '" + cProcesso			+ "'"
				cQuery += " 	AND D_E_L_E_T_ = ' '"                        
				
				cQuery := ChangeQuery( cQuery ) 
				
				dbUseArea( .T. ,"TOPCONN", TcGenQry( ,, cQuery ), cAliasQry, .f., .t. ) 
				TcSetField( cAliasQry, "RECNO", "N", 12, 0 ) 
				
				While !( cAliasQry )->( Eof() ) 
				
					aPcoProc[nUltProc, PCO_LOTE] := ( cAliasQry )->LOTE
					aAdd(aRec_Lanc, ( cAliasQry )->RECNO )

					( cAliasQry )->( dbSkip() ) 
										
				EndDo 
			    
				( cAliasQry )->( dbCloseArea()) 
				dbSelectArea( "AMJ" ) 
			
		EndIf

		//--  Se não foi encontrado registro para a chave, cria um novo lote para o(s) lancamentos.			
		If Empty(aRec_Lanc) .And. Empty(aPcoProc[nUltProc, PCO_LOTE])
			
				dbSelectArea("AMJ")
				dbSetOrder(1)
				aPcoProc[nUltProc, PCO_LOTE] := CriaVar("AMJ_LOTE",.T.)
				While !Empty(aPcoProc[nUltProc, PCO_LOTE]) .And. ;
						( AMJ->(dbSeek(xFilial("AMJ")+aPcoProc[nUltProc, PCO_LOTE])) .Or.;
						 !MayIUseCode("AMJ"+xFilial("AMJ")+aPcoProc[nUltProc, PCO_LOTE])  ) 
	
					aPcoProc[nUltProc, PCO_LOTE] := Soma1(aPcoProc[nUltProc, PCO_LOTE],Len(AMJ->AMJ_LOTE))
	
				End
		EndIf

		//-- Processa os lançamentos do Processo/Item		
		dbSelectArea("AMK")
		dbSetOrder(1)
		If MsSeek(xFilial("AMK")+cProcesso+cItem)
			While !Eof() .And. xFilial("AMK")+cProcesso+cItem==AMK->AMK_FILIAL+AMK->AMK_PROCES+AMK->AMK_ITEM
				If AMK_ATIVO == BMP_ON 
					lAtivo 	:= .T.
					If !lDeleta
					
						//-- Verifica se existe uma funcao de usuario para ser executada antes 
						//-- de comecar o lancamento 
						If FieldPos('AMK_EXEPRE') > 0 .And. !Empty(AMK_EXEPRE)
							&(Alltrim(AMK_EXEPRE)+IIf("("$Alltrim(AMK_EXEPRE),"","(.F.)"))				      
						Endif

						//-- Faz macro execucao em todos os campos da tabela AMK
						//-- e armazena na posicao 5 do array aCposForm
						nTam := Len(aCposForm)
						For nZ := 1 To nTam
						
							nPosCpo := AMK->(FieldPos(aCposForm[nZ,1]))
							If nPosCpo > 0
								cContCpo := AMK->(FieldGet(nPosCpo))
								If !Empty(cContCpo)
									uValor := Eval( &( "{|| " + cContCpo+" }")) 
									aCposForm[nZ, 5] := uValor
								EndIf    
							EndIf
					        
						Next //-- nZ
					
					
						//-- Faz macro execucao em todos os campos da tabela AMK
						//-- e armazena na posicao 5 do array aCpos_Form - Cpos de Usuário
						nTam := Len(aCpos_Form)  
						For nZ := 1 To nTam
						
							nPosCpo := AMK->(FieldPos(aCpos_Form[nZ,1]))
							If nPosCpo > 0
								cContCpo := AMK->(FieldGet(nPosCpo))
								If !Empty(cContCpo)
									uValor := Eval( &( "{|| " + cContCpo+" }")) 
									aCpos_Form[nZ, 5] := uValor
								EndIf
							EndIf
					        
						Next //-- nZ
						
						/*/ 
							Guarda no aCposArray todos os resultados Tipo = Array e para outros tipos valida tipo do campo
							Estrutura do Array aCposArray
								aCposArray[nL,1] : Nome do campo na tabela de lancamentos (AKD)
								aCposArray[nL,2] : Tamanho do Array de resultado da macro execucao
								aCposArray[nL,3] : 1=aCposForm - 2=aCpos_Form (em q array vai buscar resultado)
								aCposArray[nL,4] : Elemento do Array para busca do resultado da macro execucao
						/*/

						For nZ := 1 To Len(aCposForm)
							If ValType(aCposForm[nZ, 5])=="A" 
								aAdd(aCposArray, {aCposForm[nZ, 2], Len(aCposForm[nZ, 5]), 1, nZ } )
							Else
								//-- Se não é array, valida tipo do campo 
								If lNotBlind .And. aCposForm[nZ, 5] != NIL .And. ValType(aCposForm[nZ, 5]) # TamSX3(aCposForm[nZ,2])[3]
									Alert( STR0416 + AllTrim(aCposForm[nZ,1])) //-- Tipo de dado inválido informado na coluna: 
								EndIf
							EndIf	
						Next //-- nZ
						
						For nZ := 1 To Len(aCpos_Form)
							If ValType(aCpos_Form[nZ, 5])=="A"
								aAdd(aCposArray, {aCpos_Form[nZ, 2], Len(aCpos_Form[nZ, 5]), 2, nZ } )
							Else
								//-- Se não é array, valida tipo do campo 
								If lNotBlind .And. aCpos_Form[nZ, 5] != NIL .And. ValType(aCpos_Form[nZ, 5]) # TamSX3(aCpos_Form[nZ,2])[3]
									Alert( STR0416 + AllTrim(aCpos_Form[nZ,1])) //-- Tipo de dado inválido informado na coluna: 
								EndIf
							EndIf	
						Next //-- nZ
						

						//-- Testa se todos estao do mesmo tamanho e do mesmo tipo 
						//-- o comando "For" começa do segundo elemento para Retornos tipo Array
						For nZ := 2 To Len(aCposArray)
							//-- Verifica elemento anterior com atual
							If lNotBlind .And. aCposArray[nZ-1, 2] != aCposArray[nZ, 2]
								Alert( STR0449+;										//-- "Os vetores com resultados estao com tamanho diferente."
										STR0450+ aCposArray[nZ-1, 1] + "/" +;	//-- "Verifique a expressao dos campos "
										aCposArray[nZ, 1])
							EndIf
						Next //-- nZ
						
						//-- Verifica se tipo esta de acordo com dicionario
						//-- para os campos que retornaram array
						For nZ := 1 To Len(aCposArray)
							cTypeCpo := TamSX3(aCposArray[nZ,1])[3]
							
							//-- Verifica se tipo esta de acordo com dicionario
							nElemChk := aCposArray[nZ,4]
							If aCposArray[nZ,3] == 1
								For nY := 1 To Len(aCposForm[nElemChk, 5])
									If lNotBlind .And. ValType(aCposForm[nElemChk, 5, nY]) # cTypeCpo
										Alert( STR0416 + AllTrim(aCposForm[nElemChk,1]))	//-- Tipo de dado inválido informado na coluna: 
									EndIf
								Next //-- nY
							Else
								For nY := 1 To Len(aCpos_Form[nElemChk, 5])
									If lNotBlind .And. ValType(aCpos_Form[nElemChk, 5, nY]) # cTypeCpo
										Alert( STR0416 + AllTrim(aCpos_Form[nElemChk,1]))	//-- Tipo de dado inválido informado na coluna: 
									EndIf
								Next //-- nY
							EndIf	
							
						Next //-- nZ
						
						//-- Se não falhou nenhuma validacao acrescenta registro tabela de Lancamentos - AMJ
						//--    Então: Inicia gravacao na tabela de Lançamentos - AMJ
						If Len(aCposArray) > 0
							nLinhas := aCposArray[1, 2]
						Else
							nLinhas := 1
						EndIf
						
						//-- Se apenas uma única Linha
						If nLinhas == 1
							If (			Eval( &( "{|| " + If(!Empty(AMK->AMK_VALOR1), AMK->AMK_VALOR1, "0")+" }"))	> 0 .OR. ;
											Eval( &( "{|| " + If(!Empty(AMK->AMK_VALOR2), AMK->AMK_VALOR2, "0")+" }"))	> 0 .OR. ;
											Eval( &( "{|| " + If(!Empty(AMK->AMK_VALOR3), AMK->AMK_VALOR3, "0")+" }"))	> 0 .OR. ;
											Eval( &( "{|| " + If(!Empty(AMK->AMK_VALOR4), AMK->AMK_VALOR4, "0")+" }"))	> 0 .OR. ;
											Eval( &( "{|| " + If(!Empty(AMK->AMK_VALOR5), AMK->AMK_VALOR5, "0")+" }"))	> 0 )
								
								aPcoProc[nUltProc, PCO_LDETLAN 	] 	:= .T.

								AMJ->( dBSetOrder(2))
								
								lSeek := .T.
								If !Empty(cChave) .And. Len(aRec_Lanc) > 0

									For nX:= 1 To Len(aRec_Lanc)   
										If aRec_Lanc[nX] > 0
											AMJ->(dbGoto(aRec_Lanc[nX]))
											If AMK->AMK_SEQ == AMJ->AMJ_SEQ

												RecLock("AMJ",.F.)
												lSeek := .F.
												aRec_Lanc[aScan(aRec_Lanc,AMJ->(RecNo()))] := -1
												Exit
											EndIf
										EndIf
									Next nX

								ElseIf Empty(cChave) //-- As integrações que não possuem Chave serão tratadas como se fossem acumulados
                           
									cAliasQry := GetNextAlias()
									cQuery := " SELECT R_E_C_N_O_ RECNO"
									cQuery += " FROM " + RetSqlName( "AMJ" )
									cQuery += " WHERE "
									cQuery += " 	AMJ_FILIAL		= '" + xFilial("AMJ")  + "'"
									cQuery += " 	AND AMJ_PROCES	= '" + AMK->AMK_PROCES + "'"
									cQuery += " 	AND AMJ_ITEM   = '" + AMK->AMK_ITEM   + "'"
									cQuery += " 	AND AMJ_SEQ    = '" + AMK->AMK_SEQ    + "'"

									//-- Realiza busca pela Chave acumuladora                           
									AMJ->(DbSetOrder(4)) //-- AMJ_FILIAL+AMJ_PROCES+AMJ_ITEM+AMJ_SEQ+AMJ_CO+AMJ_CLASSE+AMJ_OPER+AMJ_CC+AMJ_ITCTB+AMJ_CLVLR+DtoS(AMJ_DATA)
									nTam := Len(aCposForm)
									For nZ := 1 To nTam
										
										If aCposForm[nZ,2] $ AMJ->(IndexKey()) // .And. (nPosCpo := AMJ->(FieldPos(aCposForm[nZ,2]))) > 0
											uValor := aCposForm[nZ, 5]
											If uValor != NIl .And. !Empty(uValor)
												If ValType(uValor) == "C"
													cQuery += " AND " + aCposForm[nZ,2] + " = '" + aCposForm[nZ][5] + "'"
												ElseIf ValType(uValor) == "D"
													cQuery += " AND " + aCposForm[nZ,2] + " = '" + DtoS(aCposForm[nZ][5]) + "'"
												ElseIf ValType(uValor) == "N"
													cQuery += " AND " + aCposForm[nZ,2] + " = " + Str( aCposForm[nZ][5] )
												EndIf
											Else
												If ValType(AMJ->&(aCposForm[nZ,2]) ) $ "D/C"
													cQuery += " AND " + aCposForm[nZ,2] + " = ' ' "
												ElseIf ValType(AMJ->&(aCposForm[nZ,2]) ) == "N"												
													cQuery += " AND " + aCposForm[nZ,2] + " = 0 "
												EndIf
											EndIf
										EndIf
						        
									Next //-- nZ
	
									cQuery += " 	AND D_E_L_E_T_ = ' '"

									cQuery := ChangeQuery( cQuery )

									dbUseArea( .T. ,"TOPCONN", TcGenQry( ,, cQuery ), cAliasQry, .f., .t. )

									//-- Se encontrar registro, soma os valores (1 a 5)
									If (cAliasQry)->(!Eof()) .And. !Empty( (cAliasQry)->RECNO )
									
										AMJ->(DbGoto( (cAliasQry)->RECNO ) )
									
										RecLock("AMJ",.F.)
										aEval(aCposForm,{|x| x[5] := If( x[5] != Nil .And. !Empty(x[5]) .And. "_VALOR" $ x[2] ,;
																					x[5] + AMJ->&(x[2]),;
																					AMJ->&(x[2]) ) })
										lSeek := .F.
								
									EndIf

									(cAliasQry)->( dbCloseArea())

								EndIf
								
								If lSeek
                           
									cAliasQry := GetNextAlias()
									cQuery := " SELECT MAX( AMJ_ID ) MAXID FROM " + RetSqlName( "AMJ" )
									cQuery += " WHERE "
									cQuery += " 	AMJ_FILIAL		= '" + xFilial("AMJ")                + "'"
									cQuery += " 	AND AMJ_LOTE	= '" + aPcoProc[nUltProc, PCO_LOTE]  + "'"
									cQuery += " 	AND AMJ_ID	  >= '" + aPcoProc[nUltProc, PCO_IDLAN] + "'"
									cQuery += " 	AND D_E_L_E_T_ = ' '"

									cQuery := ChangeQuery( cQuery )

									dbUseArea( .T. ,"TOPCONN", TcGenQry( ,, cQuery ), cAliasQry, .f., .t. )

									If (cAliasQry)->(!Eof()) .And. !Empty( (cAliasQry)->MAXID )
										aPcoProc[nUltProc, PCO_IDLAN] := SomaIt( (cAliasQry)->MAXID )
									EndIf

									(cAliasQry)->( dbCloseArea())

									dbSelectArea( "AMJ" )
								
									RecLock("AMJ",.T.)
									AMJ->AMJ_FILIAL	:= xFilial("AMJ")
									AMJ->AMJ_LOTE		:= aPcoProc[nUltProc, PCO_LOTE] //cPcoLote
									AMJ->AMJ_ID			:= aPcoProc[nUltProc, PCO_IDLAN]//cIDLan
									
									aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
								EndIf

								//-- Gravacao dos campos armazenados no array aCposForm
								nTam := Len(aCposForm)
								For nZ := 1 To nTam
						
									nPosCpo := AMJ->(FieldPos(aCposForm[nZ,2]))
									If nPosCpo > 0
										uValor := aCposForm[nZ, 5]
										If uValor != NIl .And. !Empty(uValor)
											AMJ->(FieldPut(nPosCpo, uValor))
										EndIf
									EndIf
					        
								Next //-- nZ

								//-- Gravacao dos campos armazenados no array aCpos_Form
								nTam := Len(aCpos_Form)
								For nZ := 1 To nTam
						
									nPosCpo := AMJ->(FieldPos(aCpos_Form[nZ,2]))
									If nPosCpo > 0
										uValor := aCpos_Form[nZ, 5]
										If uValor != Nil .And. !Empty(uValor)
											AMJ->(FieldPut(nPosCpo, uValor))
										EndIf
									EndIf
					        
								Next //-- nZ
								
								AMJ->AMJ_PROCES	:= AMK->AMK_PROCES
								AMJ->AMJ_ITEM		:= AMK->AMK_ITEM
								AMJ->AMJ_SEQ		:= AMK->AMK_SEQ
								//-- Estes campos somente são preenchidos se não houver agrupamento
								If Type("lAgrupa") != "U" .And. !lAgrupa								
									AMJ->AMJ_CHAVE		:= cChave
									AMJ->AMJ_IDREF		:= &(AMK->AMK_KEYREF)
								EndIf
								AMJ->( MsUnlock() )
														
								aAdd(aRecLanc,AMJ->(RecNo()))
								aAdd(aPcoProc[nUltProc, PCO_REGLANC],AMJ->(RecNo()))
							EndIf
							
						Else
							//-- Gravação de várias linhas quando retorno da macro for do tipo Array
							For nY := 1 To nLinhas
								lSeek := .T.
								If PcoAcumValue("AMK", aCposForm, aCpos_Form) > 0
									aPcoProc[nUltProc, PCO_LDETLAN 	] 	:= .T.
									nRec_Lanc++

									If !Empty(cChave) .And. nRec_Lanc <= Len(aRec_Lanc) 

										For nX:= 1 To Len(aRec_Lanc)
											If aRec_Lanc[nX] > 0
												AMJ->(dbGoto(aRec_Lanc[nRec_Lanc]))
												If AMK->AMK_SEQ == AMJ->AMJ_SEQ
													RecLock("AMJ",.F.)
													lSeek := .F.
													aRec_Lanc[nRec_Lanc] := -1
													Exit
												EndIf
											EndIf
										Next nX

									ElseIf Empty(cChave) //-- As integrações que não possuem Chave serão tratadas como se fossem acumulados
	                           
										cAliasQry := GetNextAlias()
										cQuery := " SELECT R_E_C_N_O_ RECNO"
										cQuery += " FROM " + RetSqlName( "AMJ" )
										cQuery += " WHERE "
										cQuery += " 	AMJ_FILIAL		= '" + xFilial("AMJ")  + "'"
										cQuery += " 	AND AMJ_PROCES	= '" + AMK->AMK_PROCES + "'"
										cQuery += " 	AND AMJ_ITEM   = '" + AMK->AMK_ITEM   + "'"
										cQuery += " 	AND AMJ_SEQ    = '" + AMK->AMK_SEQ    + "'"
	
										//-- Realiza busca pela Chave acumuladora                           
										AMJ->(DbSetOrder(4)) //-- AMJ_FILIAL+AMJ_PROCES+AMJ_ITEM+AMJ_SEQ+AMJ_CO+AMJ_CLASSE+AMJ_OPER+AMJ_CC+AMJ_ITCTB+AMJ_CLVLR+DtoS(AMJ_DATA)
										nTam := Len(aCposForm)
										For nZ := 1 To nTam
											
											If aCposForm[nZ,2] $ AMJ->(IndexKey()) // .And. (nPosCpo := AMJ->(FieldPos(aCposForm[nZ,2]))) > 0
												If ValType(aCposForm[nZ, 5]) == "A"
													uValor := aCposForm[nZ, 5, nY]
												Else
													uValor := aCposForm[nZ, 5]
												EndIf
												If uValor != Nil .And. !Empty(uValor)
													If ValType(uValor) == "C"
														cQuery += " AND " + aCposForm[nZ,2] + " = '" + uValor + "'"
													ElseIf ValType(uValor) == "D"
														cQuery += " AND " + aCposForm[nZ,2] + " = '" + DtoS(uValor) + "'"
													ElseIf ValType(uValor) == "N"
														cQuery += " AND " + aCposForm[nZ,2] + " = " + Str( uValor )
													EndIf
												Else
													If ValType(AMJ->&(aCposForm[nZ,2]) ) $ "D/C"
														cQuery += " AND " + aCposForm[nZ,2] + " = ' ' "
													ElseIf ValType(AMJ->&(aCposForm[nZ,2]) ) == "N"												
														cQuery += " AND " + aCposForm[nZ,2] + " = 0 "
													EndIf
												EndIf
											EndIf
							        
										Next //-- nZ
		
										cQuery += " 	AND D_E_L_E_T_ = ' '"
	
										cQuery := ChangeQuery( cQuery )
	
										dbUseArea( .T. ,"TOPCONN", TcGenQry( ,, cQuery ), cAliasQry, .f., .t. )
	
	
										//-- Se encontrar registro, altera-o, somando os valores (1 a 5)
										If (cAliasQry)->(!Eof()) .And. !Empty( (cAliasQry)->RECNO )
										
											AMJ->(DbGoto( (cAliasQry)->RECNO ) )
										
											RecLock("AMJ",.F.)


											//-- Soma os valores (1 a 5)
											nTam := Len(aCposForm)
											For nZ := 1 To nTam
									
												nPosCpo := AMJ->(FieldPos(aCposForm[nZ,2]))
												If nPosCpo > 0 .And. aCposForm[nZ,5] != NIL .And. !Empty(aCposForm[nZ,5])
													If ValType(aCposForm[nZ,5]) == "A"
														aCposForm[nZ,5,nY] += AMJ->&(aCposForm[nZ][2])
													ElseIf ValType(aCposForm[nZ,5]) == "N"
														aCposForm[nZ,5] += AMJ->&(aCposForm[nZ][2])
													Else
														aCposForm[nZ,5] := AMJ->&(aCposForm[nZ][2])
													EndIf	
												EndIf
								        
											Next //-- nZ
											lSeek := .F.
									
										EndIf
	
										(cAliasQry)->( dbCloseArea())
	
									EndIf
									
									If lSeek
										
										AMJ->( dbSetOrder(1) )
										Do While AMJ->( dbSeek( xFilial("AMJ")+;
															aPcoProc[nUltProc, PCO_LOTE]+;
															aPcoProc[nUltProc, PCO_IDLAN] ) )
											aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
										EndDo
										RecLock("AMJ",.T.)
										AMJ->AMJ_FILIAL	:= xFilial("AMJ")
										AMJ->AMJ_LOTE		:= aPcoProc[nUltProc, PCO_LOTE] //cPcoLote
										AMJ->AMJ_ID			:= aPcoProc[nUltProc, PCO_IDLAN]//cIDLan
										aPcoProc[nUltProc, PCO_IDLAN] := SomaIt(aPcoProc[nUltProc, PCO_IDLAN])
									EndIf
									
									//-- Gravação dos campos armazenados no array aCposForm
									nTam := Len(aCposForm)
									For nZ := 1 To nTam
							
										nPosCpo := AMJ->(FieldPos(aCposForm[nZ,2]))
										If nPosCpo > 0 .And. aCposForm[nZ,5] != NIL .And. !Empty(aCposForm[nZ,5])
											If ValType(aCposForm[nZ,5]) == "A"
												uValor := aCposForm[nZ,5,nY]
											Else
												uValor := aCposForm[nZ,5]
											EndIf	
											AMJ->(FieldPut(nPosCpo, uValor))
										EndIf
						        
									Next //-- nZ
	
									//-- Gravação dos campos armazenados no array aCpos_Form
									nTam := Len(aCpos_Form)
									For nZ := 1 To nTam
							
										nPosCpo := AMJ->(FieldPos(aCpos_Form[nZ,2]))
										If nPosCpo > 0 .And. aCpos_Form[nZ,5] != NIL .And. !Empty(aCpos_Form[nZ,5])
											If ValType(aCpos_Form[nZ,5]) == "A"
												uValor := aCpos_Form[nZ,5,nY]
											Else
												uValor := aCpos_Form[nZ,5]
											EndIf	
											AMJ->(FieldPut(nPosCpo, uValor))
										EndIf
						        
									Next //-- nZ
	
									AMJ->AMJ_PROCES	:= AMK->AMK_PROCES
									AMJ->AMJ_ITEM		:= AMK->AMK_ITEM
									AMJ->AMJ_SEQ		:= AMK->AMK_SEQ
									//-- Estes campos somente são preenchidos se não houver agrupamento
									If Type("lAgrupa") != "U" .And. !lAgrupa								
										AMJ->AMJ_CHAVE		:= cChave
										AMJ->AMJ_IDREF		:= &(AMK->AMK_KEYREF)
									EndIf
									AMJ->( MsUnlock() )
									
									aAdd(aRecLanc,AMJ->(RecNo()))
									aAdd(aPcoProc[nUltProc, PCO_REGLANC],AMJ->(RecNo()))
								EndIf
							Next //-- nZ

						EndIf

					Else

						If !Empty(cProcDel)
					
							//-- Quando deve considerar o processo-item para exclusao do lancamento
							For nx := 1 To Len(aRec_Lanc)
								dbSelectArea("AMJ")
								dbGoto(aRec_Lanc[nx])
								//-- Aqui, Revisar
								If Alltrim(AMJ->(AMJ_PROCES+AMJ_ITEM)) $ cProcDel
									aRec_Lanc[nx] := -1
								EndIf	
							Next
						EndIf
						Exit

					EndIf

					//-- Limpar resultados da macro execucao posicao 5 dos arrays aCposForm e aCpos_Form
					AEval(aCposForm,{|x| x[5] := NIL })
					AEval(aCpos_Form,{|x| x[5] := NIL })

				EndIf
				dbSelectArea("AMK")
				dbSkip()
			End
		EndIf
		If lAtivo
			For nX := 1 To Len(aRec_Lanc)
				If aRec_Lanc[nX] > 0
					dbSelectArea("AMJ")
					dbGoto(aRec_Lanc[nX])
					RecLock("AMJ",.F.,.T.)
					dbDelete()
					MsUnlock()                                         
				EndIf
			Next
		EndIf
	EndIf
	RestArea(aAreaLanc)
	RestArea(aAreaAKB)
	RestArea(aAreaAMK)
EndIf

RestArea(aAreaSX3)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOvldFase³ Autor ³ Luiz Enrique	        ³ Data ³ 02-08-2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de validacao das Fases do Planejamento/Orcamento/      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function PcoVldFase(cAlias,cCodFase,cCodAcao,lmsg,cCpoVld) 

Local cMensagem:= ""
Local lRet		:= .T.
Local aAre		:= {}
Local aAreAlias := {}

Default lmsg    := .T.
Default cCpoVld := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Protecao do campo AK1_FASE, se nao existir na base, nao valida e retorna true  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If AK1->(FieldPos("AK1_FASE")) == 0
	Return(.T.)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  MV_PCOEXFS | Tipo: C-Caracter | Valor padrao - 2                  ³
//³  Conteudo: Se "1", usa o controle de fases                         ³
//³            Se "2", nao usa o controle de fases                     ³
//³  Parametro para verificar se o SIGAPCO vai utilizar o controle de  ³
//³  fases, independente se for do Orcamento ou do Planejamento.       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetMv("MV_PCOEXFS",,"2") == "2" 

	lRet := .T.

Else

	aAre	  := GetArea()
	aAreAlias := (cAlias)->(GetArea()) 

	cCodFase:=Padr(cCodFase,3)
	cCodAcao:=Padr(cCodAcao,4)
	
	Do Case 
		Case cAlias=="AMH"	// Tratamento do Retorno da Funcao para o Modulo de Planejamento
		
		If !AliasInDic("AMH") .And. !AliasInDic("AMG")
			Return .T.
		EndIf
		
		//Posiciona na Tabela De Eventos AMG
		AMG->(dbSetOrder(1)) 
		If !AMG->(DbSeek(xFilial()+ cCodFase))
			cMensagem:= STR0718 // "Operação Inválida. Fase não Cadastrada."
		  	lRet:= .F.
		Endif  
		
		If lRet
			AMH->(dbSetOrder(1)) // Verifica se existe a Fase X Acao Cadastrado 
			If AMH->(DbSeek(xFilial()+ cCodFase + cCodAcao))
				If AMH->AMH_PERMIT == "2" //Nao Permite 
				   lRet:= .F.
					If !Empty(AMH->AMH_MSG)
						cMensagem:= MSMM(AMH->AMH_CODMEM) 
					Else
						If !Empty(AMG->AMG_MSG)
							cMensagem:= MSMM(AMG->AMG_CODMEM)
						Else
							cMensagem:= STR0719 // "Operacao não Permitida."  
						Endif
					Endif
		   		Endif
			Else
				If !Empty(AMG->AMG_MSG)
					cMensagem:= MSMM(AMG->AMG_CODMEM)
				Else
					cMensagem:= STR0719 // "Operacao não Permitida."   
				Endif				
				lRet:= .F.
			Endif
		EndIf
					
		Case cAlias=="AMR"	// Tratamento do Retorno da Funcao para o Modulo de Orcamento.
	
		If !AliasInDic("AMR") .And. !AliasInDic("AMO")
			Return .T.
		EndIf
	
		//Posiciona na Tabela De Eventos AMO
		AMO->(dbSetOrder(1)) 
		If !AMO->(DbSeek(xFilial()+ cCodFase))
			cMensagem:= STR0718 // "Operação Inválida. Fase não Cadastrada."
		  	lRet:= .F.
		Endif  
	
		If lRet
			AMR->(DbSetOrder(1))
			If AMR->( DbSeek( xFilial("AMR") + cCodFase + cCodAcao ) )
				If AMR->AMR_PERMIT == "2"
					If !Empty(cCpoVld) .And. !Empty(&cCpoVld) // Se for validacao em campo - AK2_
						lRet := .F.
						If !Empty(AMR->AMR_MSG)
							cMensagem := AMR->AMR_MSG
						Else
							If !Empty(AMO->AMO_MSG)
								cMensagem := AMO->AMO_MSG
							Else
								cMensagem := STR0719 // "Operacao não Permitida."  
							Endif
						EndIf
					Else
						lRet := .F.
						If !Empty(AMR->AMR_MSG)
 							cMensagem := AMR->AMR_MSG
						Else
							If !Empty(AMO->AMO_MSG)
								cMensagem := AMO->AMO_MSG
							Else
								cMensagem := STR0719 // "Operacao não Permitida."  
							Endif
						EndIf
					EndIf
				EndIf
			Else
				If !Empty(AMO->AMO_MSG)
					cMensagem:= AMO->AMO_MSG
				Else
					cMensagem:= STR0719 // "Operacao não Permitida."   
				Endif				
				lRet:= .F.
			EndIf
		EndIf
	
	EndCase 
		
	If !Empty(cMensagem) .And. lmsg
		Help(" ",1,"PCOXFASEORC",,cMensagem,1,0)
	Endif 

	RestArea(aAreAlias)
	RestArea(aAre)

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOVldFLinºAutor  ³Jair Ribeiro        º Data ³  11/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida inclusão de uma nova linha na acols de acordo com   º±±
±±º          ³ validacao de fases                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPCO                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PCOVldFLin()
Local cAK1Fase 	:= IIF(AK1->(FieldPos('AK1_FASE')) > 0 , AK1->AK1_FASE , "")

If PcoVldFase("AMR",cAK1Fase,"0007",.T.)
	oGD[1]:ADDLINE()
EndIf

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoDelGdOKºAutor  ³Jair RIbeiro        º Data ³  11/03/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validação para deletar linha acols de acordo com as fases  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPCO                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoDelGdOK
Local llRet := .T.
Local cAK1Fase 	:= IIF(AK1->(FieldPos('AK1_FASE')) > 0 , AK1->AK1_FASE , "")
Local lPCODLIN := ExistBlock("PCODLIN")

If AllTrim(aCols[oGd[1]:nAt,GDFieldPos("AK2_ID")]) != '*' .and. !Empty(AllTrim(aCols[oGd[1]:nAt,GDFieldPos("AK2_ID")]))
	llRet:= PcoVldFase("AMR",cAK1Fase,"0009",.T.)
EndIf  

If llRet == .T. .and. lPCODLIN
	llRet := ExecBlock ("PCODLIN",.F.,.F.)
EndIF

Return llRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOVLDLIM ºAutor	³ Abel Ribeiro    	 º Data ³  18/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida Limite das Contas Orcamentarias                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCOA100                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOVLDLIM(oGD,cCodConta,cCodPlan,nValTot,lAtu)
	Local cQuery 		:= ""
	Local nvalor 		:= 0
	Local lRet   		:= .T.
	Local nValDig    	:= 0
	Local cAliasTRB  	:= "TRB"
	Local Area			:= AMX->(GetArea())
	Local nXy,Nx,nCntFor2
	
	Default nValTot := 0
    Default lAtu := .T.
    
    DbSelectArea("AMX")
    AMX->(DbSetOrder(2))

	If AMX->(DbSeek(xFilial("AMX")+cCodPlan))
		
		DbSelectArea("AMV")
		AMV->(DbSetOrder(1))
		If AMV->(DbSeek(xFilial("AMV")+AMX->AMX_CODIGO+cCodConta))
			//Soma os Valores do Acols
			//ACHAR AS COLUNAS DE VALOR
			aHeadVal := {}
			For nX := 1 To Len(oGD:aHeader)
			    If AllTrim(oGD:aHeader[nX,2]) == "AK2_VAL" 
				   AADD(aHeadVal,{nX,DTOS(CTOD(Substr(oGD:aHeader[nX][1],1,10)))})
			    Endif	
		    Next nX	    
			
			For nXy := 1 To Len(oGD:aCols)
				For nCntFor2 := 1 to LEN(aHeadVal)
					nPosVal	:=	aHeadVal[nCntFor2,1]
				   	nValDIG += PcoPlanVal(oGD:aCols[nXy][nPosVal],oGD:aCols[nXy,5]) //VAL(oGD:aCols[nXy][nPosVal])
			    Next nCntFor2	
			Next nXy	    
			                         
			cQuery := "SELECT SUM(AMV_LIMITE) AS LIMITE 
			cQuery += " FROM " + RetSqlName("AMV")+" AMV"
			cQuery += " LEFT JOIN " + RetSqlName("AMX")+" AMX"
			cQuery += " ON(
			cQuery += " AMV.AMV_PROJOR = AMX.AMX_CODIGO" 
			cQuery += " AND AMX.D_E_L_E_T_ = ' '"
			cQuery += " AND AMX.AMX_FILIAL = '"+xFilial("AMX")+"'"		
			cQuery += " )"		
			cQuery += " WHERE AMV.AMV_FILIAL='"+xFilial("AMV")+"'"
			cQuery += " AND AMV_CODCON='"+cCodConta+ "'"
			cQuery += " AND AMX_PLNORC='"+cCodPlan +"'"
			cQuery += " AND AMV.D_E_L_E_T_ = ' '"
			
			cQuery := ChangeQuery(cQuery)
		
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery),cAliasTRB,.F.,.T. )
		    
		    IF (cAliasTRB)->( !EOF() )
		       nValor := (cAliasTRB)->LIMITE
		    ENDIF
		    
		    (cAliasTRB)->(dbCloseArea())  
		
		    IF nValDig > nvalor
				AVISO( STR0306 , STR0696 + CRLF +; // "Atenção!"  ### "O Soma dos valores para esta Conta Orçamentária excedeu o valor limite do Projeto"
				STR0706 + Transform(nValDig,"@E 999,999,999.99") +CRLF+; // "Valor do Período:"
				STR0707 + Transform(nvalor,"@E 999,999,999.99") , {"OK"}) // "Valor Limite:"
				lRet := .F. 
				lContinua:=.T.
			EndIf 
  		Endif
	EndIf 
	RestArea(Area)
Return(lRet)       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOXFUN   ºAutor  ³Microsiga           º Data ³  05/19/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DBLocate( nSearch )
Local aArea				:= GetArea()
Local nRecno			:= 0
Local bBlock			:= {|| nRecno := (ALIAS())->(RECNO()) }
Local bForCondition		:= {|| nSearch == (ALIAS())->RECNO }
Local bWhileCondition	:= nil
Local nNextRecords		:= nil
Local nRecord			:= nil
Local lRest				:= nil

(ALIAS())->(DBGOTOP())
DBEVAL( bBlock , bForCondition, bWhileCondition, nNextRecords, nRecord, lRest )

RestArea( aArea )
Return ( nRecno ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoUserEntºAutor  ³Bruna Paola		 º Data ³  17/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se usuario tem acesso a Unidade Orcamentaria e as  º±±
±±º          ³ novas entidades.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoUserEnts()
Local lRet := .T. 
Local nQt     
Local aAreaAK2 := GetArea()

/*
 PcoDirEnt_User retorna
0        - sem direito de acesso
1,2 ou 3 - com direito de acesso 
1 - Visualizar
2 - Alterar
3 - Controle Total
*/  


// Verifica a Unidade Orcamentaria se = 0 nao tem acesso
If(AK2->(FieldPos("AK2_UNIORC")) >  0) .And. PcoDirEnt_User("AMF", AK2->AK2_UNIORC, __cUserID, .F.) == 0 
  	lRet := .F.
EndIf

// Verifica a quantidade de entidades contabeis
If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf 

// Verificar as novas entidades 
If nQtdEntid > 4 .And. lRet == .T.   

	For nQt := 5 To nQtdEntid 

		dbSelectArea("CT0")
		dbSetOrder(1)
		
		dbSeek(xFilial("CT0")+STRZERO(nQt,2))    
		
		If PcoDirEnt_User(CT0->CT0_ALIAS, FieldGet(AK2->(FieldPos("AK2_ENT"+STRZERO(nQt,2)))), __cUserID, .F., CT0->CT0_ENTIDA) == 0
		   	lRet := .F.
		EndIf
	Next  
EndIf

RestArea(aAreaAK2)
Return (lRet) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoUserEntºAutor  ³Bruna Paola		 º Data ³  17/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se usuario tem acesso a Unidade Orcamentaria e as  º±±
±±º          ³ novas entidades.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoUserEtd(cUnidOrc, aCEntids)
Local lRet := .T. 
Local nQt  
Local aAreaAK2 := GetArea()

/*
 PcoDirEnt_User retorna
0        - sem direito de acesso
1,2 ou 3 - com direito de acesso 
1 - Visualizar
2 - Alterar
3 - Controle Total
*/  


// Verifica a Unidade Orcamentaria se = 0 nao tem acesso
If(AK2->(FieldPos("AK2_UNIORC")) >  0) .And. PcoDirEnt_User("AMF", cUnidOrc, __cUserID, .F.) == 0 
  	lRet := .F.
EndIf

// Verifica a quantidade de entidades contabeis
If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf 

// Verificar as novas entidades 
If nQtdEntid > 4 .And. lRet == .T.   

	For nQt := 5 To nQtdEntid 

		dbSelectArea("CT0")
		dbSetOrder(1)
		
		dbSeek(xFilial("CT0")+STRZERO(nQt,2))    
		
		If PcoDirEnt_User(CT0->CT0_ALIAS, aCEntids[nQt], __cUserID, .F., CT0->CT0_ENTIDA) == 0
		   	lRet := .F.
		EndIf
	Next  
EndIf

RestArea(aAreaAK2)
Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOF3PtLanºAutor  ³ Microsiga          º Data ³  15/02/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa a consulta F3 da entidade adicional incrementando  º±±
±±º          ³ aspas no retorno. Processo utilizado na configuracao dos   º±±
±±º          ³ pontos de lançamentos, bloqueios e integrações.            º±±
±±º          ³ Consulta "CT0001"                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAPCO                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOF3PtLan()
Local aSaveArea		:= GetArea()
Local cCpoEnt		:= ReadVar()
Local cIdEnt		:= ""
Local cRetorno		:= ""
Local cAliasEnt		:= ""
Local cCpoChvEnt	:= ""
Local cConsF3Ent	:= ""
Local nX			:= 0

//----------------------------------------------
// Verifica a quantidade de entidades contabeis
//----------------------------------------------
If nQtdEntid == Nil
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf

//--------------------------------------------------------------------
// Identifica a entidade adicional do campo
//--------------------------------------------------------------------
// Foi definida uma identificacao apenas numerica para atender campos
// com estruturas diversas. Exemplo: "CT5_EC05DB" ou "AKC_ENT05"
//--------------------------------------------------------------------
For nX := 5 To nQtdEntid
	If StrZero(nX,TamSX3("CT0_ID")[1]) $ cCpoEnt
		cIdEnt := StrZero(nX,TAMSX3("CT0_ID")[1])
		Exit
	EndIf
Next nX

//--------------------------------------------------------------
// Executa a consulta da entidade e incrementa aspas no retorno
//--------------------------------------------------------------
If !Empty(cIdEnt)

	DbSelectArea("CT0")
	DbSetOrder(1) //CT0_FILIAL+CT0_ID
	If DbSeek(XFilial("CT0")+cIdEnt)

		cAliasEnt	:= CT0->CT0_ALIAS
		cCpoChvEnt	:= CT0->CT0_CPOCHV
		cConsF3Ent	:= CT0->CT0_F3ENTI

		If ConPad1(,,,cConsF3Ent,,,.F. )
			cRetorno := '"'+RTrim((cAliasEnt)->&(cCpoChvEnt))+'"'
		Else
			cRetorno := &(cCpoEnt)
		EndIf

	EndIf

EndIf

RestArea(aSaveArea)

Return(cRetorno)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PcoSPCTDSup³ Autor ³ Alice                  ³ Data ³03.05.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria as procedures para popular a tabela de superiores - CTD ³±±
±±³          CTD- Item Contábil                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOA300Sup( cTrb )                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso     ³ SigaPCO                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Par„metros³ ExpC1 = cTrb - nome da Tabela a popular                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PcoSPCTDSup( cTrb )
Local cQuery  := ""
Local aCampos := CTD->(DbStruct())
Local nPos    := 0
Local cTipo   := ""
Local cProc   := CriaTrab(,.F.)+"SUPCTD_"+cEmpAnt
Local lRet := .T.

cQuery:="Create Procedure "+cProc+"( "+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTD_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery+="   @IN_FILIAL  "+cTipo+CRLF
cQuery+="   @OUT_RESULT Char( 01 ) OutPut"+CRLF
cQuery+=")"+CRLF

cQuery+="as"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTD_ITEM" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cCodigo    "+cTipo+CRLF
cQuery+="declare @cCodAux    "+cTipo+CRLF
cQuery+="declare @cSup       "+cTipo+CRLF
cQuery+="declare @cSupAux    "+cTipo+CRLF
cQuery+="declare @iRecno     integer"+CRLF
cQuery+="Declare @iTranCount integer"+CRLF
cQuery+="Declare @iRegs      integer  "+CRLF
cQuery+="Declare @iRecnoAux  integer  "+CRLF
cQuery+=CRLF
cQuery+="begin"+CRLF
cQuery+="   "+CRLF
cQuery+="   Select @cCodigo = ''"+CRLF
cQuery+="   Select @cSup    = ''"+CRLF
cQuery+="   Select @cCodAux = ''"+CRLF
cQuery+="   Select @cSupAux = ''"+CRLF
cQuery+="   Select @iRecno  = 0"+CRLF
cQuery+="   Select @iRegs      = 0"+CRLF

cQuery+="   Declare CTDSup cursor for"+CRLF
cQuery+="   Select CTD_ITEM, CTD_ITSUP"+CRLF
cQuery+="     From "+RetSqlName("CTD")+CRLF
cQuery+="    where CTD_FILIAL = @IN_FILIAL"+CRLF
cQuery+="      AND CTD_CLASSE = '2'"+CRLF
cQuery+="      AND D_E_L_E_T_ = ' '"+CRLF
cQuery+="   Group by CTD_ITEM, CTD_ITSUP"+CRLF
cQuery+="   for read only"+CRLF
   
cQuery+="   Open CTDSup"+CRLF
cQuery+="   Fetch CTDSup into @cCodigo, @cSup"+CRLF
   
cQuery+="   While @@fetch_status = 0  begin"+CRLF

cQuery+="      Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="      Select @iRecno = @iRecno + 1"+CRLF

cQuery+="      If @cSup != ' ' begin"+CRLF
cQuery+="         Select @iRegs = @iRegs+1"+CRLF
cQuery+="         If @iRegs = 1 begin"+CRLF
cQuery+="            begin tran"+CRLF
cQuery+="            select @iRegs = @iRegs"+CRLF
cQuery+="         End"+CRLF
cQuery+="         Insert into "+cTrb+" ( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                        Values( @cCodigo,   @cSup,    @iRecno    )"+CRLF
cQuery+="         If @iRegs > 10000 begin"+CRLF
cQuery+="            commit tran"+CRLF
cQuery+="            select @iRegs = 0"+CRLF
cQuery+="         end"+CRLF
cQuery+="      End"+CRLF
      /* -------------------------------
          Ir subindo ate o ultimo nivel
         ------------------------------- */
cQuery+="      select @cCodAux = @cSup"+CRLF
cQuery+="      select @cSupAux = @cSup"+CRLF
cQuery+="      While @cCodAux != ' ' begin"+CRLF

cQuery+="         Select @iRecnoAux = NULL"+CRLF
cQuery+="         Select @iRecnoAux = R_E_C_N_O_"+CRLF
cQuery+="           From "+RetSqlName("CTD")+CRLF
cQuery+="          Where CTD_FILIAL = @IN_FILIAL"+CRLF
cQuery+="            and CTD_ITEM  = @cSupAux"+CRLF
cQuery+="            and D_E_L_E_T_ = ' '"+CRLF

cQuery+="         If @iRecnoAux is not null begin "+CRLF
cQuery+="            Select @cCodAux = CTD_ITSUP"+CRLF
cQuery+="              From "+RetSqlName("CTD")+CRLF
cQuery+="             Where CTD_FILIAL = @IN_FILIAL"+CRLF
cQuery+="               and CTD_ITEM   = @cSupAux"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
         
cQuery+="            If @cCodAux != ' ' begin"+CRLF
cQuery+="               select @iRegs = @iRegs + 1"+CRLF
            
cQuery+="               Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="               Select @iRecno = @iRecno + 1"+CRLF
            
cQuery+="               If @iRegs = 1 begin"+CRLF
cQuery+="                  begin tran"+CRLF
cQuery+="                  select @iRegs = @iRegs"+CRLF
cQuery+="               End"+CRLF
cQuery+="               Insert into "+cTrb+"( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                              Values( @cCodigo,   @cCodAux,    @iRecno    )"+CRLF
cQuery+="               If @iRegs > 10000 begin"+CRLF
cQuery+="                  commit tran"+CRLF
cQuery+="                  Select @iRegs = 0"+CRLF
cQuery+="               End"+CRLF
cQuery+="            End"+CRLF
cQuery+="            select @cSupAux = @cCodAux"+CRLF
cQuery+="         end else begin"+CRLF
cQuery+="            select @cCodAux = ' '"+CRLF
cQuery+="         End"+CRLF
cQuery+="      End"+CRLF
cQuery+="      Fetch CTDSup into @cCodigo, @cSup"+CRLF
cQuery+="   End"+CRLF
cQuery+="   close CTDSup"+CRLF
cQuery+="   deallocate CTDSup"+CRLF            

cQuery+="   If @iRegs > 0 begin"+CRLF
cQuery+="      Commit tran"+CRLF
cQuery+="      select @iTranCount = 0"+CRLF
cQuery+="   End"+CRLF
cQuery+="   Select @OUT_RESULT = '1'"+CRLF
   
cQuery+="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())) )
cQuery := CtbAjustaP(.F., cQuery, 0)

If Empty( cQuery )
	MsgAlert(STR0741+cProc) //'A query de geracao de Item de niveis superiores nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		cRet := TcSqlExec(cQuery) 
		If cRet <> 0 
			If !__lBlind
				MsgAlert(STR0739+cProc)  //'Erro na criacao da procedure de geracao de níveis superiores'
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

Return({lRet, cProc})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PcoSPCTHSup³ Autor ³ Alice                  ³ Data ³03.05.13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria as procedures para popular a tabela de superiores - CTH ³±±
±±³          CTH- Classe de Valor                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOA300Sup( cTrb )                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso     ³ SigaPCO                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Par„metros³ ExpC1 = cTrb - nome da Tabela a popular                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PcoSPCTHSup( cTrb )
Local cQuery  := ""
Local aCampos := CTH->(DbStruct())
Local nPos    := 0
Local cTipo   := ""
Local cProc   := CriaTrab(,.F.)+"SUPCTH_"+cEmpAnt
Local lRet := .T.

cQuery:="Create Procedure "+cProc+"( "+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTH_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery+="   @IN_FILIAL  "+cTipo+CRLF
cQuery+="   @OUT_RESULT Char( 01 ) OutPut"+CRLF
cQuery+=")"+CRLF

cQuery+="as"+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == "CTH_CLVL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cCodigo    "+cTipo+CRLF
cQuery+="declare @cCodAux    "+cTipo+CRLF
cQuery+="declare @cSup       "+cTipo+CRLF
cQuery+="declare @cSupAux    "+cTipo+CRLF
cQuery+="declare @iRecno     integer"+CRLF
cQuery+="Declare @iTranCount integer"+CRLF
cQuery+="Declare @iRegs      integer  "+CRLF
cQuery+="Declare @iRecnoAux  integer  "+CRLF
cQuery+=CRLF
cQuery+="begin"+CRLF
cQuery+="   "+CRLF
cQuery+="   Select @cCodigo = ''"+CRLF
cQuery+="   Select @cSup    = ''"+CRLF
cQuery+="   Select @cCodAux = ''"+CRLF
cQuery+="   Select @cSupAux = ''"+CRLF
cQuery+="   Select @iRecno  = 0"+CRLF
cQuery+="   Select @iRegs      = 0"+CRLF
                    
cQuery+="   Declare CTHSup cursor for"+CRLF
cQuery+="   Select CTH_CLVL, CTH_CLSUP"+CRLF
cQuery+="     From "+RetSqlName("CTH")+CRLF
cQuery+="    where CTH_FILIAL = @IN_FILIAL"+CRLF
cQuery+="      AND CTH_CLASSE = '2'"+CRLF
cQuery+="      AND D_E_L_E_T_ = ' '"+CRLF
cQuery+="   Group by CTH_CLVL, CTH_CLSUP"+CRLF
cQuery+="   for read only"+CRLF
   
cQuery+="   Open CTHSup"+CRLF
cQuery+="   Fetch CTHSup into @cCodigo, @cSup"+CRLF
   
cQuery+="   While @@fetch_status = 0  begin"+CRLF

cQuery+="      Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="      Select @iRecno = @iRecno + 1"+CRLF
cQuery+="      If @cSup != ' ' begin"+CRLF
cQuery+="         Select @iRegs = @iRegs+1"+CRLF
cQuery+="         If @iRegs = 1 begin"+CRLF
cQuery+="            begin tran"+CRLF
cQuery+="            select @iRegs = @iRegs"+CRLF
cQuery+="         End"+CRLF
cQuery+="         Insert into "+cTrb+" ( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                        Values( @cCodigo,   @cSup,    @iRecno    )"+CRLF
cQuery+="         If @iRegs > 10000 begin"+CRLF
cQuery+="            commit tran"+CRLF
cQuery+="            select @iRegs = 0"+CRLF
cQuery+="         end"+CRLF
cQuery+="      End"+CRLF
      /* -------------------------------
          Ir subindo ate o ultimo nivel
         ------------------------------- */
cQuery+="      select @cCodAux = @cSup"+CRLF
cQuery+="      select @cSupAux = @cSup"+CRLF
cQuery+="      While @cCodAux != ' ' begin"+CRLF

cQuery+="         Select @iRecnoAux = NULL"+CRLF
cQuery+="         Select @iRecnoAux = R_E_C_N_O_"+CRLF
cQuery+="           From "+RetSqlName("CTH")+CRLF
cQuery+="          Where CTH_FILIAL = @IN_FILIAL"+CRLF
cQuery+="            and CTH_CLVL  = @cSupAux"+CRLF
cQuery+="            and D_E_L_E_T_ = ' '"+CRLF

cQuery+="         If @iRecnoAux is not null begin "+CRLF
cQuery+="            Select @cCodAux = CTH_CLSUP"+CRLF
cQuery+="              From "+RetSqlName("CTH")+CRLF
cQuery+="             Where CTH_FILIAL = @IN_FILIAL"+CRLF
cQuery+="               and CTH_CLVL   = @cSupAux"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
         
cQuery+="            If @cCodAux != ' ' begin"+CRLF
cQuery+="               select @iRegs = @iRegs + 1"+CRLF
            
cQuery+="               Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="               Select @iRecno = @iRecno + 1"+CRLF
            
cQuery+="               If @iRegs = 1 begin"+CRLF
cQuery+="                  begin tran"+CRLF
cQuery+="                  select @iRegs = @iRegs"+CRLF
cQuery+="               End"+CRLF
cQuery+="               Insert into "+cTrb+"( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                              Values( @cCodigo,   @cCodAux,    @iRecno    )"+CRLF
cQuery+="               If @iRegs > 10000 begin"+CRLF
cQuery+="                  commit tran"+CRLF
cQuery+="                  Select @iRegs = 0"+CRLF
cQuery+="               End"+CRLF
cQuery+="            End"+CRLF
cQuery+="            select @cSupAux = @cCodAux"+CRLF
cQuery+="         end else begin"+CRLF
cQuery+="            select @cCodAux = ' '"+CRLF
cQuery+="         End"+CRLF
cQuery+="      End"+CRLF
cQuery+="      Fetch CTHSup into @cCodigo, @cSup"+CRLF
cQuery+="   End"+CRLF
cQuery+="   close CTHSup"+CRLF
cQuery+="   deallocate CTHSup"+CRLF

cQuery+="   If @iRegs > 0 begin"+CRLF
cQuery+="      Commit tran"+CRLF
cQuery+="      select @iTranCount = 0"+CRLF
cQuery+="   End"+CRLF
cQuery+="   Select @OUT_RESULT = '1'"+CRLF
   
cQuery+="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())) )
cQuery := CtbAjustaP(.F., cQuery, 0)

If Empty( cQuery )
	Help("  ",1,"GPROCCLVL",,STR0742+cProc ,1,0) //'A query de geracao de Classe de valor de niveis superiores nao passou pelo Parse '
	lRet := .F.
Else
	If !TCSPExist( cProc )
		cRet := TcSqlExec(cQuery) 
		If cRet <> 0 
			If !__lBlind
				Help("  ",1,"GPROCPRD",,STR0739+cProc ,1,0) //'Erro na criacao da procedure de geracao de níveis superiores'
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf

Return({lRet, cProc})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³PCOSPCV0sup³ Autor ³ Alice                 ³ Data ³03.05.13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria as procedures para popular a tabela de superiores - CV0 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOA300Sup( cTrb, cAliasAKW, cPlano )                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso     ³ SigaPCO                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = cTrb - nome da Tabela a popular                     ³±±
±±             ExpC2 = cAliasAKW - Alias para o qual a tabela sera populada³±±
±±             ExpC1 = cPlano - codigo do Plano -> '05', '06',             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PcoSPCV0Sup( cTrb, cAliasAKW, cPlano )
Local cQuery  := ""
Local aCampos := &(cAliasAKW)->(DbStruct())
Local nPos    := 0
Local cTipo   := ""
Local cProc   := CriaTrab(,.F.)+"SUPE"+cPlano+"_"+cEmpAnt
Local lRet := .T.

cQuery:="Create Procedure "+cProc+" ("+CRLF
nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == cAliasAKW+"_FILIAL" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" ),"
cQuery+="   @IN_FILIAL  "+cTipo+CRLF
cQuery+="   @OUT_RESULT Char( 01 ) OutPut"+CRLF
cQuery+=")"+CRLF

cQuery+="as"+CRLF

nPos := Ascan( aCampos, {|x| Alltrim(x[1]) == cAliasAKW+"_CODIGO" } )
cTipo := " Char( "+StrZero(aCampos[nPos][3],3)+" )"
cQuery+="declare @cCodigo    "+cTipo+CRLF
cQuery+="declare @cCodAux    "+cTipo+CRLF
cQuery+="declare @cSup       "+cTipo+CRLF
cQuery+="declare @cSupAux    "+cTipo+CRLF
cQuery+="declare @iRecno     integer"+CRLF
cQuery+="Declare @iTranCount integer"+CRLF
cQuery+="Declare @iRegs      integer"+CRLF
cQuery+="Declare @iRecnoAux  integer"+CRLF

cQuery+="begin"+CRLF
cQuery+="   Select @OUT_RESULT = '0'"+CRLF
cQuery+="   Select @cCodigo = ''"+CRLF
cQuery+="   Select @cSup    = ''"+CRLF
cQuery+="   Select @cCodAux = ''"+CRLF
cQuery+="   Select @cSupAux = ''"+CRLF
cQuery+="   Select @iRecno  = 0"+CRLF
cQuery+="   Select @iRegs      = 0"+CRLF
   
cQuery+="   Declare ENT"+cPlano+"Sup cursor for"+CRLF
cQuery+="   Select CV0_CODIGO, CV0_ENTSUP"+CRLF
cQuery+="     From "+RetSqlName("CV0")+CRLF
cQuery+="    where CV0_FILIAL = @IN_FILIAL"+CRLF
cQuery+="      AND CV0_PLANO = '"+cPlano+"'"+CRLF
cQuery+="      AND CV0_CLASSE = '2'"+CRLF
cQuery+="      AND D_E_L_E_T_ = ' '"+CRLF
cQuery+="   Group by CV0_CODIGO, CV0_ENTSUP"+CRLF
cQuery+="   for read only"+CRLF
   
cQuery+="   Open ENT"+cPlano+"Sup"+CRLF
cQuery+="   Fetch ENT"+cPlano+"Sup into @cCodigo, @cSup"+CRLF
   
cQuery+="   While @@fetch_status = 0  begin"+CRLF
cQuery+="      Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="      Select @iRecno = @iRecno + 1"+CRLF
      
cQuery+="      If @cSup != ' ' begin"+CRLF
cQuery+="         Select @iRegs = @iRegs+1"+CRLF
cQuery+="         If @iRegs = 1 begin"+CRLF
cQuery+="            begin tran"+CRLF
cQuery+="            select @iRegs = @iRegs"+CRLF
cQuery+="         End"+CRLF
cQuery+="         Insert into "+cTrb+" ( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                        Values( @cCodigo,   @cSup,    @iRecno    )"+CRLF
cQuery+="         If @iRegs > 10000 begin"+CRLF
cQuery+="            commit tran"+CRLF
cQuery+="            select @iRegs = 0"+CRLF
cQuery+="         end"+CRLF
cQuery+="      End"+CRLF
      /* -------------------------------
          Ir subindo ate o ultimo nivel
         ------------------------------- */
cQuery+="      select @cCodAux = @cSup"+CRLF
cQuery+="      select @cSupAux = @cSup"+CRLF
cQuery+="      While @cCodAux != ' ' begin"+CRLF
         
cQuery+="         Select @iRecnoAux = null"+CRLF
cQuery+="         Select @iRecnoAux = R_E_C_N_O_"+CRLF
cQuery+="           From "+RetSqlName("CV0")+CRLF
cQuery+="          Where CV0_FILIAL = @IN_FILIAL"+CRLF
cQuery+="            and CV0_CODIGO = @cSupAux"+CRLF
cQuery+="            and CV0_PLANO  = '"+cPlano+"'"+CRLF
cQuery+="            and D_E_L_E_T_ = ' '"+CRLF

cQuery+="         If @iRecnoAux is not null begin"+CRLF
cQuery+="            Select @cCodAux = CV0_ENTSUP"+CRLF
cQuery+="              From "+RetSqlName("CV0")+CRLF
cQuery+="             Where CV0_FILIAL = @IN_FILIAL"+CRLF
cQuery+="               and CV0_CODIGO = @cSupAux"+CRLF
cQuery+="               and CV0_PLANO = '"+cPlano+"'"+CRLF
cQuery+="               and D_E_L_E_T_ = ' '"+CRLF
         
cQuery+="            If @cCodAux != ' ' begin"+CRLF
cQuery+="               select @iRegs = @iRegs + 1"+CRLF
            
cQuery+="               Select @iRecno = IsNull(Max( R_E_C_N_O_), 0 ) from "+cTrb+CRLF
cQuery+="   		   	Select @iRecno = @iRecno + 1"+CRLF
            
cQuery+="               If @iRegs = 1 begin"+CRLF
cQuery+="                  begin tran"+CRLF
cQuery+="                  select @iRegs = @iRegs"+CRLF
cQuery+="               End"+CRLF
cQuery+="               Insert into "+cTrb+" ( ANALITICA , SUPERIOR, R_E_C_N_O_ )"+CRLF
cQuery+="                              Values( @cCodigo,   @cCodAux,    @iRecno    )"+CRLF
cQuery+="               If @iRegs > 10000 begin"+CRLF
cQuery+="                  commit tran"+CRLF
cQuery+="                  Select @iRegs = 0"+CRLF
cQuery+="               End"+CRLF
cQuery+="            End"+CRLF
cQuery+="            select @cSupAux = @cCodAux"+CRLF
cQuery+="         End else begin"+CRLF
cQuery+="            select @cCodAux = ' '"+CRLF
cQuery+="         End"+CRLF
cQuery+="      End"+CRLF
      
cQuery+="      Fetch ENT"+cPlano+"Sup into @cCodigo, @cSup"+CRLF
cQuery+="   End"+CRLF
cQuery+="   close ENT"+cPlano+"Sup"+CRLF
cQuery+="   deallocate ENT"+cPlano+"Sup"+CRLF
cQuery+="   If @iRegs > 0 begin"+CRLF
cQuery+="      Commit tran"+CRLF
cQuery+="      select @iTranCount = 0"+CRLF
cQuery+="   End"+CRLF
cQuery+="   Select @OUT_RESULT = '1'"+CRLF
cQuery+="end"+CRLF

cQuery := MsParse(cQuery,If(Upper(TcSrvType())= "ISERIES", "DB2", Alltrim(TcGetDB())))
cQuery := CtbAjustaP(.f., cQuery, 0)

If Empty( cQuery )
	Help("  ",1,"GPROC",,STR0743+cProc ,1,0) //'Erro na criacao da procedure de geracao de níveis superiores'
	lRet := .F.
Else
	If !TCSPExist( cProc )
		cRet := TcSqlExec(cQuery) 
		If cRet <> 0 
			If !__lBlind
				Help("  ",1,"GPROC",,STR0743+cProc ,1,0) //'Erro na criacao da procedure de geracao de níveis superiores'
				lRet:= .F.
			EndIf
		EndIf
	EndIf
EndIf

Return({lRet, cProc})
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GeraSupProc³ Autor ³ Alice                 ³ Data ³03.05.13  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chama as funções q fazem a criação e instalação de procedures ±±
±±³        que geram osníveis superiores p as entidades                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³PCOA300Sup( cArquivo, cAliasAKW, cPlano )                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso     ³ SigaPCO                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = cArquivo  - nome da Tabela a popular                ³±±
±±             ExpC2 = cAliasAKW - Alias para o qual a tabela sera populada³±±
±±             ExpC3 = cPlano - codigo do Plano -> '05', '06' somente para ³±±
±±                     as novas entidades - Entidades que estão no CV0     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraSupProc( cArquivo, cAliasAKW, cPlano )
Local aRetorno := {}

If cAliasAKW == 'AK5'
	aRetorno := PcoSPAK5Sup( cArquivo )
ElseIf cAliasAKW == 'CTT'
	aRetorno := PcoSPCTTSup( cArquivo )
ElseIf cAliasAKW == 'CTD'
	aRetorno := PcoSPCTDSup( cArquivo )
ElseIf cAliasAKW == 'CTH'
	aRetorno := PcoSPCTHSup( cArquivo )
Else      //cAliasAKW == 'CV0'
	aRetorno := PcoSPCV0Sup( cArquivo, cAliasAKW, cPlano )
EndIf

Return(aRetorno)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoAvistoTm ºAutor  ³Microsiga         º Data ³  24/06/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Chamada da funcao PcoAvisoTimer() que eh um aviso com      º±±
±±º          ³ timer()                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAvisoTm(cCaption,cMensagem,aBotoes,nSize,cCaption2, nRotAutDefault,cBitmap,nTime,nOpcTimer)
Return(AvisoTimer(cCaption,cMensagem,aBotoes,nSize,cCaption2, nRotAutDefault,cBitmap,nTime,nOpcTimer))


//-------------------------------------------------------------------
/*/{Protheus.doc} PCOMail
Função genérica para envio de e-mail do ambiente Planejamento e Controle Orçamentário.

@param aDestinat Array com os e-mails destinatários
@param cAssunto	 Assunto do e-mail (Título)
@param cMensagem Mensagem do corpo do e-mail
@return lRet Retorno que indica se o e-mail foi enviado ou não.
@author marylly.araujo
@since 15/07/2013
@version MP11
/*/
//-------------------------------------------------------------------

Function PcoMail(aDestinat,cAssunto,cMensagem) 
Local lRet			:= .T.
Local cTO			:= ""
Local cCC			:= ""
Local cFrom		:= GETMV("MV_RELFROM",.F.,"")                                                                                  
Local cSMTPServer	:= GETMV("MV_RELSERV",.F.,"")
Local cSMTPUser 	:= GETMV("MV_RELACNT",.F.,"")
Local cSMTPPass 	:= GETMV("MV_RELPSW",.F.,"")
Local nSMTPPort	:= 25
Local oMail		:= Nil
Local oMessage 	:= Nil
Local nErro		:= 0
Local nEmail		:= 0
Local lRelAuth 	:= GetMv("MV_RELAUTH",.F., .F.)
Local nPortAux  := 0

DEFAULT aDestinat	:= {}
DEFAULT cAssunto	:= ""
DEFAULT cMensagem	:= ""

Private cError		:= ""
Private lSendOk	:=	.T.  

//tratamento para quando a porta estiver estipulada no parametro MV_RELSERV com ":" apos server
If ( nPortAux := At(":", cSMTPServer)) > 0
	nSMTPPort := Val(Alltrim(Substr(cSMTPServer, nPortAux+1)))
	cSMTPServer := Substr(cSMTPServer, 1, nPortAux - 1) 
EndIf

/*
 * Envio de e-mail só ocorre se existirem destinatários
 */
If Len(aDestinat) > 0
	cTo := aDestinat[1] // Primeiro e-mail de destinatários

	/*
	 * Próximos destinatários com cópia oculta.
	 */
	For nEmail := 2 To Len(aDestinat)
		If EMPTY(cCC)
			cCC += aDestinat[nEmail]
		Else
			cCC += ", " + aDestinat[nEmail]
		EndIf
	Next nEmail
	
	/*
	 * Iniciando conexão com o servidor de e-mails
	 */
	oMail := TMailManager():New()
	
	conout('Inicializando SMTP')
	oMail:Init( '', cSMTPServer , cSMTPUser, cSMTPPass, 0, nSMTPPort  )
	
	conout('Setando Time-Out')
	oMail:SetSmtpTimeOut( 500 )
	
	conout('Conectando com servidor...')
	nErro := oMail:SmtpConnect()
	
	conout('Status de Retorno = '+str(nErro,6))
	
	/*
	 * Autenticando o usuário no servidor de e-mails
	 */
	If lRelAuth
		Conout("Autenticando Usuario ")
		nErro := oMail:SmtpAuth(cSMTPUser ,cSMTPPass)
		conout('Status de Retorno = '+str(nErro,6))
		If nErro <> 0
	
			// Recupera erro ...
			cMAilError := oMail:GetErrorString(nErro)
			DEFAULT cMailError := '***UNKNOW***'
			Conout("Erro de Autenticacao "+str(nErro,4)+' ('+cMAilError+')')
			lRet := .F.
		Endif
	EndIf

	If nErro <> 0
		// Recupera erro
		cMAilError := oMail:GetErrorString(nErro)
		DEFAULT cMailError := '***UNKNOW***'
		conout(cMAilError)
		
		Conout("Erro de Conexão SMTP "+str(nErro,4))

		conout('Desconectando do SMTP')
		oMail:SMTPDisconnect()
		lRet := .F.
	Endif
				
	conout('Compondo mensagem em memória')
	/*
	 * Criando o objeto da mensagem do e-mail
	 */
	oMessage := TMailMessage():New()
	oMessage:Clear()      
    oMessage:cFrom		:= cFrom
    oMessage:cTo			:= cTo
    oMessage:cBcc			:= cCC
    oMessage:cSubject		:= cAssunto
    oMessage:cBody		:= cMensagem
    oMessage:MsgBodyType( "text/html" )
	
	conout(oMessage:cBody)
	conout('Enviando Mensagem para ['+cTo+'] ')
	nErro := oMessage:Send( oMail )
	
	If nErro <> 0
		xError := oMail:GetErrorString(nErro)
		Conout("Erro de Envio SMTP "+str(nErro,4)+" ("+xError+")")
		lRet := .F.
	Endif
	
	conout('Desconectando do SMTP')
	oMail:SMTPDisconnect()
Else
	CONOUT("Sem destinatários para envio do e-mail referente ao bloqueio orçamentário.")
	lRet := .F.
EndIf

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc} PCOVldMrg
Função para validação dos campos de percentual de margem para aviso de pré-bloqueio e/ou envio de e-mail
Utilizando o grupo de usuários do ambiente Planejamento e Controle Orçamentário.

@return lOk Retorno que indica se o e-mail foi enviado ou não.
@author marylly.araujo
@since 16/07/2013
@version MP11
/*/
//-------------------------------------------------------------------

Function PCOVldMrg(lTudoOk) 
Local lRet		:= .T.
Default lTudoOk := .F.

If Select("AKJ") > 0 .AND. (INCLUI .OR. ALTERA)
	If AKJ->(FieldPos("AKJ_PRCMRG")) > 0 .AND. AKJ->(FieldPos("AKJ_GRPUSR")) > 0 .AND. AKJ->(FieldPos("AKJ_TIPMSG")) > 0
		If lRet .AND. ValType(M->AKJ_PRCMRG) == 'C' // Quando o valor de percentual é inserido com o sinal de negativo na frente, o valor do campo entra como caracter na validação.
			If SUBSTR(M->AKJ_PRCMRG,0,1) == "-"
				Help("  ",1,"PRCMGRNEG",,STR0764 ,1,0) //"O valor do percentual de margem para aviso do pré-bloqueio orçamentário não pode ser negativo.   "
				lRet := .F.
			EndIf
		ElseIf lRet .AND. ValType(M->AKJ_PRCMRG) == 'N'
			If !Positivo(M->AKJ_PRCMRG)
				Help("  ",1,"PRCMGRNEG",,STR0764 ,1,0) //"O valor do percentual de margem para aviso do pré-bloqueio orçamentário não pode ser negativo.   "
				lRet := .F.
			EndIf
		EndIf	
		If lTudoOk
			If EMPTY(M->AKJ_TIPMSG) .AND. EMPTY(M->AKJ_GRPUSR) .AND. M->AKJ_PRCMRG == 0.00
				lRet = .T.
			Else				 								
				If lRet .And. M->AKJ_PRCMRG > 0.00 .AND. EMPTY(M->AKJ_GRPUSR)
					Help("  ",1,"PRCMRGVLD",,STR0758 ,1,0) //"Se for utilizada a margem para aviso de pré-bloqueio orçamentário, é necessário que seja informado o grupo de usuários do ambiente Planejamento e Controle Orçamento que receberão os avisos emitidos pelo sistema."
					lRet := .F.
				EndIf
							
				If lRet .AND. M->AKJ_PRCMRG >= 100.00
					Help("  ",1,"PRCMRGVLD",,STR0759 ,1,0) //"Se for utilizada a margem para aviso de pré-bloqueio orçamentário, é necessário que seja informado o grupo de usuários do ambiente Planejamento e Controle Orçamento que receberão os avisos emitidos pelo sistema."
					lRet := .F.
				EndIf
			
				If lRet .AND. !EMPTY(M->AKJ_GRPUSR)
					lRet := ExistCpo("ALB",M->AKJ_GRPUSR)
				EndIf
				
				If lRet .AND. M->AKJ_PRCMRG == 0.00 .AND. !EMPTY(M->AKJ_GRPUSR)
					Help("  ",1,"GRPMRGVLD",,STR0760 ,1,0) //"Se for utilizada a margem para aviso de pré-bloqueio orçamentário, é necessário que seja informado o grupo de usuários do ambiente Planejamento e Controle Orçamento que receberão os avisos emitidos pelo sistema."
					lRet := .F.
				EndIf
			
				If lRet .AND. EMPTY(M->AKJ_TIPMSG)
					Help("  ",1,"GRPTPMSGVLD",,STR0761 ,1,0) //""Se for utilizada a margem para aviso de pré-bloqueio orçamentário, é necessário que tipo de aviso será utilizado neste processo.""
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PCOAK1AUT ³ Autor ³ Alexandre Circenis    ³ Data ³ 08/04/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de montagem da tela de planilha orcamentaria        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAPCO                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOAK1Aut(cTitle,aCampos,cArquivo,lConfirma,aMenu,oDlg,bChange,lUser,lVisual, cFiltro, cCOInic,lDetalheCO, nOpc)

Local nx
Local nNivelMax
Local nTop      := 0
Local nLeft     := 0
Local nBottom   := 0
Local nRight    := 0

Local aAKKLoad		:= {}
Local aExpand		:= {}
Local aFolder		:= {"Itens"}
Local aSVAlias		:= {}
Local aEnch[3]
Local nOldEnch	:= 1

Local oAll		:= 	LoadBitmap( GetResources(), "PMSEXPALL" )
Local oCmp		:= 	LoadBitmap( GetResources(), "PMSEXPCMP" )
Local oMenos	:= 	LoadBitmap( GetResources(), "PMSMENOS" )
Local oMais		:=	LoadBitmap( GetResources(), "PMSMAIS" )
Local ny
Local aRecNoVisible := {}
Local lEdit := .F.

Local oForm_Get  //get para edicao da formula
Local cFormula, cFormAnt, cCpoForm, cFormValid, cFormWhen, cFormPict
Local cBlkGet, cBlkWhen
Local oFont, oFontBt, cCpo
Local aPeriodos
Local aButtons	:= {}
//Proteção campo AK1_FASE
Local cAK1Fase	:= IIF( AK1->(FieldPos('AK1_FASE')) > 0 , AK1->AK1_FASE , "" )
Local cValid	:= ""
//Proteção da tabela AMX
Local lAMX		:= AliasInDic("AMX")
Local lRet		:= .T.,aAreaAKK // usado no Ponto de Entrada PCOAKKLST
Local lPCOInfTree := ExistBlock("PCOInfTree")
Local lValid:= .T.

Local cFiller := Space( 1 )    // TGXEBL

DEFAULT bChange := {|| Nil }
DEFAULT lUser	:= .F.
DEFAULT lVisual	:= .F.
DEFAULT lDetalheCO	:=	.T.

DEFAULT aCampos	:= {{"AK3_DESCRI","AK3_DESCRI",55,,,.F.,"",Iif(lDetalheCO,300,600),Max(TamSx3("AK3_DESCRI")[1]+Iif(lDetalheCO,25,100),255)},{"AK3_CO","AK3_CO",55,,,.F.,"",50,TamSx3("AK3_CO")[1]}}

PRIVATE oBrowse
PRIVATE oFormula

PRIVATE nColGd := 0
PRIVATE aFormula := {}
PRIVATE oFormZe, oFormZe1

PRIVATE bRefresh	:= {|cFiltro| (PCOAtuPlan(cRevisa,cArquivo,If(lUser,12000,If(AK1->AK1_NMAX>0,AK1->AK1_NMAX,1)),aExpand,,lUser,cFiltro,cCOInic),oBrowse:Refresh(),PcoDlgView(cArquivo,@aSVAlias,@aEnch,{0,0,((oDLg:nBottom-oDLg:nTop)/2)-39,(nRight-nLeft)/2-152},@nOldEnch,@oPanel3,.T.)),Eval(bBrwChange) }
PRIVATE bRefreshAll	:= {|cFiltro| (PCOAtuPlan(cRevisa,cArquivo,If(lUser,12000,If(AK1->AK1_NMAX>0,AK1->AK1_NMAX,1)),,,lUser,cFiltro,cCOInic),oBrowse:Refresh(),PcoDlgView(cArquivo,@aSVAlias,@aEnch,{0,0,((oDLg:nBottom-oDLg:nTop)/2)-39,(nRight-nLeft)/2-152},@nOldEnch,@oPanel3,.T.)) }
PRIVATE bBrwChange	:= {|| Eval(oBrowse:bChange) }
PRIVATE aStru		:= {}
PRIVATE aAuxCps		:= aClone(aCampos)
PRIVATE aHeaderAK2	:= {}
PRIVATE aColsAK2	:= {}
PRIVATE oGD[1]
PRIVATE oFolder
PRIVATE oCopia, oCola, oEdit, oWrite, oCancel
PRIVATE cArquivx := cArquivo
PRIVATE nRecEdic := 0 
PRIVATE nRecPos	:= 0

PRIVATE aColsAux := {}
cRevisa := AK1->AK1_VERSAO

If !IsBlind()
	nTop      := oMainWnd:nTop+35
	nLeft     := oMainWnd:nLeft+10
	nBottom   := oMainWnd:nBottom-12
	nRight    := oMainWnd:nRight-10
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem do aHeader do AK2                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("AK2")
While !EOF() .And. (x3_arquivo == "AK2")
	IF X3USO(x3_usado) .AND. cNivel >= x3_nivel .And. ;
		! ( AllTrim(X3_CAMPO) $ "AK2_MARK|AK2_ALTER|AK2_COPIA|AK2_COLA|AK2_FANTS|AK2_DESCCO|AK2_DESCIT|AK2_DESCCL") ;
		.And. AllTrim(X3_TIPO) != "M"
	If AllTrim(X3_CAMPO) = "AK2_CHAVE" 
		AADD(aHeaderAK2,{ 	TRIM(x3titulo()),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							0,;
							SX3->X3_DECIMAL,;
							SX3->X3_VALID,;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_F3,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							SX3->X3_WHEN})
	Else
		AADD(aHeaderAK2,{ 	TRIM(x3titulo()),;
							SX3->X3_CAMPO,;
							SX3->X3_PICTURE,;
							SX3->X3_TAMANHO,;
							SX3->X3_DECIMAL,;
							SX3->X3_VALID,;
							SX3->X3_USADO,;
							SX3->X3_TIPO,;
							SX3->X3_F3,;
							SX3->X3_CONTEXT,;
							SX3->X3_CBOX,;
							SX3->X3_RELACAO,;
							SX3->X3_WHEN})
	EndIf

	Endif
	dbSkip()
End

If ExistBlock("PCOAK2HED")
	//P_EÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//P_E³ Ponto de entrada utilizado para alterar o aHeader da planilha de       ³
	//P_E³ orcamento.                                                             ³
	//P_E³ Parametros : aHeader (Padrão)                                          ³
	//P_E³ Retorno    : aHeader (Alterado)                                        ³
	//P_EÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aHeaderAK2 := ExecBlock("PCOAK2HED",.F.,.F.,aHeaderAK2)
EndIf

dbSelectArea("SX3")
dbSetOrder(2)
dbSeek("AK2_VAL")
aPeriodos	:=	PcoRetPer()
For nX :=1 To Len(aPeriodos)

	If !Empty(cAK1Fase)
		cValid := "PCOBlqRMes(oGD[1],'"+cRevisa+"') .And. PCOChk_Acesso(cArquivx, oGD[1], oGD[1]:nAt).And. PcoVldFase('AMR',AK1->AK1_FASE,'0014',.T.)"+If(!Empty(SX3->X3_WHEN),".And.("+SX3->X3_WHEN+")","")
	Else
		cValid := "PCOBlqRMes(oGD[1],'"+cRevisa+"') .And. PCOChk_Acesso(cArquivx, oGD[1], oGD[1]:nAt) "+If(!Empty(SX3->X3_WHEN),".And.("+SX3->X3_WHEN+")","")		
	EndIF

	AADD(aHeaderAK2,{ aPeriodos[nX],;
						SX3->X3_CAMPO,;
						cFiller,;  // SX3->X3_PICTURE,; - TGXEBL
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,;
						SX3->X3_VALID,;
						SX3->X3_USADO,;
						SX3->X3_TIPO,;
						SX3->X3_F3,;
						SX3->X3_CONTEXT,;
						SX3->X3_CBOX,;
						SX3->X3_RELACAO,;
						SX3->X3_WHEN})
Next


PcoRetAcolsAK2(aHeaderAK2, aColsAK2, .T.)  // Chamado da Rotina automatica

aCols := aColsAK2
aHeader := aHeaderAK2

if PCOGetDAut ( aAutoItens, "PcoxAK2LinOK", "PcoxAK2TudOK", , nOpc , .F.)                
	
	if lAMX
		lValid := PCOLIMAUTO(aHeaderAK2, AcolsAK2,AK3->AK3_CO,AK1->AK1_CODIGO)
    endif
    if lValid     
		PcoIniLan("000252")
		PcoAoolIt(AK1->AK1_VERSAO, aCols, aRecNoVisible)
		PcoFinLan("000252")
    endif
endif
	
Return lValid

//--------------------------------------------------------
//simula MSGETDADOS p/ ambiente automatico no ambiente PCO
//--------------------------------------------------------

Static Function PCOGetDAut(aField,uLinhaOk,uTudoOk,aEnchAuto,nOpc,lClear)
Local lRet := .T.
Local lSet := HelpInDark(.T.)
Local lDeleted

Local ni
Local nj
Local nPos
Local nLin
Local nLenCols := Len(aCols)
Local nLenHeader := Len(aHeader)

Local cVar
Local cTipo
Local cValid
Local cMsg := ""
Local cSvAlias := Alias()
Local cClasse := ''
Local nLinClas := 0

Local bLinhaOk
Local bBloco

Local aCache
Local aSeek
Local aVar


//+-----------------------------------------------------------+
//¦ Parametro utilizado para validar campos obrigatorios      ¦
//+-----------------------------------------------------------+
Local lVldObrig := SuperGetMv("MV_VLDOBRI",.F.,.F.)
Local nCnt2

Local nx
Local cVisual
Local cTitulo

Private cCampo := ""

Public n := 1	//variavel n declarada como na MSGETDADOS 

DEFAULT nOpc := 3
DEFAULT lClear := .T.

If Ascan(aField,{|x| Ascan(x,{|x| Upper(Alltrim(x[1])) == "LINPOS"}) > 0}) > 0
	lClear := .F.
EndIf

//prepara o bloco do LINHAOK
If Empty(uLinhaOk)
	bLinhaOk := {|| .T.}

ElseIf ValType(uLinhaOk) == "C"
	If !("(" $ uLinhaOk)
		uLinhaOk += "()"
	EndIf
	bLinhaOk := {|| &uLinhaOk}

ElseIf ValType(uTudoOk) == "B"
	bLinhaOk := {|| Eval(uLinhaOk)}
EndIf

For ni := 1 To Len(aField)

	nLinPos := Ascan(aField[ni],{|x| Upper(Alltrim(x[1])) == "LINPOS"})
	nLinClas := Ascan(aField[ni],{|x| Upper(Alltrim(x[1])) == "AK2_CLASSE"})
	If nLinPos > 0
		If "+"$aField[ni][nLinPos][2]	//posicionamento por chave composta
			bBloco := "{|x| "
			aVar := {}
			aSeek := StrTokArr(aField[ni][nLinPos][2],"+")
			For nj := 1 To Len(aSeek)
				nPos := Ascan(aHeader,{|x| AllTrim(x[2]) == aSeek[nj]})
				If nPos > 0
					bBloco += "x["+Str(nPos)+"] == aVar["+Str(nj)+"]"
					Aadd(aVar,aField[ni][nLinPos][2+nj])
					
					If nj <> Len(aSeek)
						bBloco += " .and. "
					EndIf
				Else
					MsLogGetD(aField[ni],aEnchAuto,nLinPos,"LINPOS - Parametro #2 invalido",0)
					lRet := .F.
					Exit
				EndIf
			Next
	
			If lRet
				bBloco += "}"
				bBloco := &bBloco
				n := Ascan(aCols,bBloco)
				If n == 0
					MsLogGetD(aField[ni],aEnchAuto,nLinPos,"LINPOS - Parametro #3 invalido",0)
					lRet := .F.
					Exit
				EndIf				
			Else
				Exit
			EndIf
		Else
			nPos := Ascan(aHeader,{|x| AllTrim(x[2]) == aField[ni][nLinPos][2]})
			If nPos > 0
				n := Ascan(aCols,{|x| x[nPos] == aField[ni][nLinPos][3]})
				If n == 0
					MsLogGetD(aField[ni],aEnchAuto,nLinPos,"LINPOS - Parametro #3 invalido",0)
					lRet := .F.
					Exit
				EndIf
			Else
				MsLogGetD(aField[ni],aEnchAuto,nLinPos,"LINPOS - Parametro #2 invalido",0)
				lRet := .F.
				Exit
			EndIf
		EndIf
	Else
		//monta a linha do ACOLS
		Aadd(aCols,Array(nLenHeader + 1))
		n := ++nLenCols
		For nj := 1 To nLenHeader
			cVar := Upper(AllTrim(aHeader[nj][2]))
			aCache := GetFldValue(cVar)
	
			//inicializador padrao
			If !Empty(aCache[4])
				aCols[n][nj] := InitPad(aCache[4])
	
			Else
	
				cTipo := aHeader[nj][8]
				If cTipo $ "CM"
					aCols[n][nj] := Space(aHeader[nj][4])
	
				ElseIf cTipo == "N"
					aCols[n][nj] := 0
	
				ElseIf cTipo == "D"
					aCols[n][nj] := dDataBase
	
				ElseIf cTipo == "L"
					aCols[n][nj] := .F.
				EndIf
			EndIf
		Next
		aCols[n][nj] := .F.
	EndIf

	If (nPos := Ascan(aField[ni],{|x| Upper(Alltrim(x[1])) == "AUTDELETA"})) > 0
		aCols[n][nLenHeader + 1] := (Upper(aField[ni][nPos][2]) == "S")
	EndIf
	
	lDeleted := (nOpc == 5 .or. aCols[n][nLenHeader + 1])

	For nj := 1 To Len(aField[ni])
	
		cVar := Upper(AllTrim(aField[ni][nj][1]))
		if Left(cVar,1) = "P" .and. Val(Right(cVar,2))> 0
			nLin:=Ascan(aHeader,{|x| AllTrim(x[2]) == "AK2_CLASSE"})//classe
			nPos := Ascan(aHeader,{|x| AllTrim(x[2]) == "AK2_VAL"})
			nPos += Val(Right(cVar,2)) - 1
		else
			nPos := Ascan(aHeader,{|x| AllTrim(x[2]) == cVar})
		endif	
		
		
		If nPos > 0                              
			cCampo := aField[ni][nj][2]
			If aHeader[nPos][8] == "C"
				cCampo := Padr(cCampo,aHeader[nPos][4])
			EndIf
			
			__READVAR := "M->" + cVar
			&(__READVAR) := cCampo

			aCache := GetFldValue(cVar)

			//validacao do campo (se nao for exclusao)
			If !lDeleted .and. !Empty(aCache[1]) .and. (nLinPos == 0 .or. cCampo <> if(aHeader[nPos][2]="AK2_VAL",Val(aCols[n][nPos]),aCols[n][nPos]))
				If Upper(AllTrim(aCache[1])) <> ".F."
					If aField[ni][nj][3] == NIL
						cValid := aCache[1]
					Else
						cValid := If(Empty(aField[ni][nj][3]),".T.",aField[ni][nj][3])
					EndIf

					If !(lRet := EvalValid(cValid,@cMsg,.F.))
						If !Empty(cSvAlias)
							DbSelectArea(cSvAlias)
						EndIf
						//grava log
						MsLogGetD(aField[ni],aEnchAuto,nJ,cMsg,n)
						Exit
					EndIf
				EndIf
			EndIf
			

			//atualiza ACOLS           
			if Left(cVar,1) = "P" .and. Val(Right(cVar,2))> 0
				cClasse:= aCols[n][nLin] 
				aCols[n][nPos] := PcoPlanCel(&(__READVAR), cClasse) 
			else 
				aCols[n][nPos] := &(__READVAR) 
			endif	

			//executa gatilhos (se nao for exclusao)
			If !lDeleted .and. aCache[2] == "S"
				RunTrigger(2,n,,,Padr(cVar,10))
			EndIf
		EndIf
	Next

	SX3->(DbSetOrder(2))
	for nj:=1 to Len(aHeader)
		AutoReadVar := "M->" + Upper( aHeader[nj][2] )
		&(AutoReadVar) := aCols[n][nJ]                          
		__ReadVar	:= AutoReadVar
		
		cVar := cEmpAnt+Upper(AllTrim(aHeader[nj][2]))
		If (nx := Ascan(aGetDCache,cVar)) == 0
			SX3->(DbSeek(aHeader[nj][2]))
			lObrigat := x3uso(SX3->X3_USADO) .and. ((SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x") .or. VerByte(SX3->X3_RESERV,7))
			cVisual := SX3->X3_VISUAL
			
			Aadd(aGetDCache,cVar)
			Aadd(aGetDInfo,{lObrigat,cVisual,X3TITULO()})
		Else
			lObrigat := aGetDInfo[nx][GETD_OBRIGAT]
			cVisual := aGetDInfo[nx][GETD_VISUAL]
		EndIf
		
		//SX3->(DbSeek(aHeader[nj][2]))
		//lObrigat := x3uso(SX3->X3_USADO) .and. ((SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x") .or. VerByte(SX3->X3_RESERV,7))
		If cVisual # "V" //SX3->X3_VISUAL # "V"
			uVar := aCols[n][nJ]
			If 	 (ValType(uVar) == "C")
				cConteudo := uVar
			ElseIf (ValType(uVar) == "N")
				cConteudo := Str(uVar)
			ElseIf (ValType(uVar) == "D")
				cConteudo := DtoC(uVar)
			ElseIf (ValType(uVar) == "L")
				cConteudo := If(uVar,"True","False")
			ElseIf (ValType(uVar) == "M")
				cConteudo := "Memo"
			ElseIf (ValType(uVar) == "U")
				cConteudo := "Nil"
			EndIf                 
	              
			If lVldObrig .And. (lObrigat .And. Empty(cConteudo))
				AutoGRLog("Tabela "+aHeader[nj][9]+" "+Dtoc(MsDate())+' '+Time() )
				For nCnt2 := 1 To Len(aHeader)
					cVar := cEmpAnt+Upper(AllTrim(aHeader[nCnt2][2]))
					If (nx := Ascan(aGetDCache,cVar)) == 0
						SX3->(DbSeek(aHeader[nCnt2][2]))
						cTitulo := X3TITULO()
						
						Aadd(aGetDCache,cVar)
						Aadd(aGetDInfo,{x3uso(SX3->X3_USADO) .and. ((SubStr(BIN2STR(SX3->X3_OBRIGAT),1,1) == "x") .or. VerByte(SX3->X3_RESERV,7)),SX3->X3_VISUAL,cTitulo})
					Else
						cTitulo := aGetDInfo[nx][GETD_TITULO]
					EndIf

					nPos := Ascan(aField[1], {|x| AllTrim(x[1]) == AllTrim(aHeader[nCnt2][2])})
					If nPos > 0
						uVar := afield[1][nPos][2]
						If 	 (ValType(uVar) == "C")
							cConteudo := uVar
						ElseIf (ValType(uVar) == "N")
							cConteudo := Str(uVar)
						ElseIf (ValType(uVar) == "D")
							cConteudo := DtoC(uVar)
						ElseIf (ValType(uVar) == "L")
							cConteudo := If(uVar,"True","False")
						ElseIf (ValType(uVar) == "M")
							cConteudo := "Memo"
						ElseIf (ValType(uVar) == "U")
							cConteudo := "Nil"
						EndIf                 
					else
						cConteudo := ""
					EndIf
					
					If (Padr(aHeader[nCnt2][2],12) == Padr(Subs(AutoReadVar,4),12))
						cErro := " < -- Invalido"
					Else
						cErro := ""
					EndIf
					//AutoGRLog(Padr(X3TITULO(),20)+'- '+Padr(SX3->X3_CAMPO,12)+":="+cConteudo+cErro)
					AutoGRLog(Padr(cTitulo,20)+'- '+Padr(aHeader[nCnt2][2],12)+":="+cConteudo+cErro)
				Next
				AutoGRLog(Repl("-",80))
				lMsHelpAuto := .F.
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next		
	//saida por erro na validacao de campo
	If !lRet
		Exit
	EndIf

	//valida LINHAOK (se nao for exclusao)
	If !lDeleted
		If !(lRet := Eval(bLinhaOk))
			If !Empty(cSvAlias)
				DbSelectArea(cSvAlias)
			EndIf
			//grava log
			MsLogGetD(aField[ni],aEnchAuto,,"Inconsistencia na Linha de Itens",n)
			Exit
		EndIf
	EndIf
Next

//valida TUDOOK (se nao for exclusao)
If lRet .and. nOpc <> 5 .and. !Empty(uTudoOk)
	If ValType(uTudoOk) == "C"
		If !("(" $ uTudoOk)
			uTudoOk += "()"
		EndIf
		lRet := &uTudoOk
	ElseIf ValType(uTudoOk) == "B"
		lRet := Eval(uTudoOk)
	EndIf
	
	If !lRet
		If !Empty(cSvAlias)
			DbSelectArea(cSvAlias)
		EndIf
		//grava log
		AutoGRLog("Tabela " + Alias() + " " + Dtoc(MsDate()) + " " + Time())
		AutoGRLog("Inconsistencia nos Itens")
		AutoGRLog(Repl("-",80))
	EndIf
EndIf

HelpInDark(lSet)

If !Empty(cSvAlias)
	DbSelectArea(cSvAlias)
EndIf                            
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PcoRetAcolºAutor  ³Alexandre Circenis  º Data ³  09/04/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna AK2 preenchido para execauto                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PcoRetAcolsAK2(aHeaderAK2, aColsAK2, lAuto)
Local nY,nX,nZ
Local aAuxArea	:= {}
Local aArea		:= GetArea()
Local nHeadItem	:= aScan(aHeaderAK2,{|x| AllTrim(x[2])=="AK2_ID"})
Local nHeadCtaOrc	:= aScan(aHeaderAK2,{|x| AllTrim(x[2])=="AK2_CO"})
Local aAreaAK3 := AK3->(GetArea())
Local nOrdem, bSeek, bWhile, bFiltro
Local nPosCO, nPosClasse, nPosOper, nPosCC, nPosItCtb, nPosClVlr  

Local lContinua := .F.
Local aPeriodos	:=	PcoRetPer()
Local aAuxHeader := aClone(aHeaderAK2)
Local aAc		:=	{{},{},{},{},{},{}}
Local nAcessos	:=0
Local nPosAc	:=0
Local cGroup 	:=""
Local cCoCabec 	:= ""  

Local nPosUniOrc
Local aNPosEnts := {}
Local nQtd        
Local lQueryAK2 := .F.

DEFAULT lAuto := .F.

aRecAK2 		:= {}

aColsAK2 	:= {}
aFormula 		:= {}   

// Verifica a quantidade de entidades contabeis
If nQtdEntid == NIL
	nQtdEntid := If(FindFunction("CtbQtdEntd"),CtbQtdEntd(),4) //sao 4 entidades padroes -> conta /centro custo /item contabil/ classe de valor
EndIf

cWhere := "" 

cGroup	:=	'SQ.AK2_CO,SQ.AK2_ID '
dbSelectArea("AK3")
dbSetOrder(1)

dbSelectArea("AK2")
//dbSetOrder(nOrdem)                                         
If !Empty(cCoCabec)
	cOrder	:=	"AK2_ID "
Else
	cOrder	:=	"AK2_CO,AK2_ID,AK2_CLASSE,AK2_OPER,AK2_CC,AK2_ITCTB,AK2_CLVLR "
Endif
If Alltrim(Upper(TcGetDB())) == "INFORMIX" .OR. lAuto
	cQuery	:=	""
Else	   							
	cQuery	:=	MontaQryAK2(cRevisa,  ,cWhere,cGroup, cOrder)
EndIf	
If !Empty(cQuery)
	lQueryAK2	:=	.T.
	If Select("QRYAK2") > 0
		DbSelectArea("QRYAK2")
		DbCloseArea()         
		DbSelectArea("AK2")
	Endif	
	PmsIncProc(.T.)
	cAliasAK2	:=	"QRYAK2"                                                  
  	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYAK2", .F., .F. )
	PmsIncProc(.T.)
   
  	aStrAK2	:=	AK2->(DbStruct())
	For ny := 1 to Len(aStrAK2)
		If aStrAK2[nY,2] <> "C"
			TcSetField("QRYAK2",aStrAK2[nY,1],aStrAK2[nY,2] ,aStrAK2[nY,3] ,aStrAK2[nY,4] )
		Endif      
	Next        

	QRYAK2->(DbGoTop())     
	While QRYAK2->(!Eof())                       
		
		PmsIncProc(.T.)
		lContinua := .T.
		//posicionar em AK3
		AK3->(dbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cRevisa+QRYAK2->AK2_CO))
		nPosAc := 0		
		lContinua := .T.
		If lContinua                                                                
			nPosIt	:= 0 //aScan(aColsAK2,{|x| x[nHeadItem] == (cAliasAK2)->AK2_ID})
			//Isto so acontecera em ambiente sem Query, por isso nao é neessaria a validacao
			If nPosIt > 0
				nPosHead := aScan(aHeaderAK2,{|x| CTOD(Substr(x[1],1,10))==(cAliasAK2)->AK2_PERIOD})
				If nPosHead > 0
					aColsAK2[nPosIt,nPosHead] := PcoPlanCel((cAliasAK2)->AK2_VALOR,(cAliasAK2)->AK2_CLASSE)
					If (nPos := Ascan(aFormula, {|aVal|aVal[1]==nPosIt .And. ;
										aVal[2]==Alltrim(aHeaderAk2[nPosHead,1])})) == 0
				   		aAdd(aFormula, {nPosIt, Alltrim(aHeaderAk2[nPosHead,1]), (cAliasAK2)->AK2_FORMUL})
				    EndIf
				EndIf
			Else                 
				aADD(aColsAK2,Array(Len(aHeaderAk2)+1))
				aColsAK2[Len(aColsAK2),Len(aHeaderAk2)+1] := .F.
				For ny := 1 to Len(aHeaderAk2)
					Do Case
						Case AllTrim(aHeaderAk2[ny,2])=="AK2_VAL"
							If lQueryAK2
								nPosHead := aScan(aHeaderAk2,{|x| CTOD(Substr(x[1],1,10))==(cAliasAK2)->AK2_PERIOD})
								For nZ	:=	1	To Len(aPeriodos)
									nPosHead := aScan(aHeaderAk2,{|x| x[1]==aPeriodos[nZ]})
									If nPosHead > 0
										aColsAK2[Len(aColsAK2),nPosHead] := PcoPlanCel(&("P"+StrZero(nZ,2)),	(cAliasAK2)->AK2_CLASSE)
									EndIf
								Next              
							Else
								nPosHead := aScan(aHeaderAk2,{|x| CTOD(Substr(x[1],1,10))==	(cAliasAK2)->AK2_PERIOD})
								If nPosHead > 0
									aColsAK2[Len(aColsAK2),nPosHead] := PcoPlanCel(	(cAliasAK2)->AK2_VALOR,	(cAliasAK2)->AK2_CLASSE)
									If (nPos := Ascan(aFormula, {|aVal|aVal[1]==Len(aColsAK2) .And. ;
																		aVal[2]==Alltrim(aHeaderAk2[nPosHead,1])})) == 0
										aAdd(aFormula, {Len(aColsAK2), Alltrim(aHeaderAk2[nPosHead,1]), 	(cAliasAK2)->AK2_FORMUL})
								    EndIf
								EndIf
							Endif
							//inicializa todos os periodos orcamentarios com CriaVar()
							//caso esteja preenchida, passa classe como parametro para montar o formato dos valores
							If aColsAK2[Len(aColsAK2),nY] == Nil
								If Empty( aColsAK2[Len(aColsAK2),nPosClasse] )
									aColsAK2[Len(aColsAK2),nY] := PcoPlanCel(CriaVar(aHeaderAk2[ny,2]))
								Else
									aColsAK2[Len(aColsAK2),nY] := PcoPlanCel(CriaVar(aHeaderAk2[ny,2]),aColsAK2[Len(aColsAK2),nPosClasse])
								EndIf
							Endif
						Case AllTrim(aHeaderAk2[ny,2])=="AK2_IDENT" 
							If !Empty(	(cAliasAK2)->AK2_CHAVE )
								aAuxArea := GetArea()                
								PcoPosAK6((cAliasAK2)->AK2_CLASSE)
								If !Empty(AK6->AK6_VISUAL)
									dbSelectArea(Substr(	(cAliasAK2)->AK2_CHAVE,1,3))
									dbSetOrder(If(!Empty(Substr(	(cAliasAK2)->AK2_CHAVE,4,2)), Val(Substr(	(cAliasAK2)->AK2_CHAVE,4,2)), 1))
									dbSeek(Substr(	(cAliasAK2)->AK2_CHAVE,6,Len(	(cAliasAK2)->AK2_CHAVE)))
									aColsAK2[Len(aColsAK2),ny] := &(AK6->AK6_VISUAL)
								EndIf
								RestArea(aAuxArea)
							EndIf
						Case AllTrim(aHeaderAk2[ny,2])=="AK2_DESCLA" 
							aAuxArea := GetArea()
							If PcoPosAK6((cAliasAK2)->AK2_CLASSE )
								aColsAK2[Len(aColsAK2),ny] := AK6->AK6_DESCRI
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(aHeaderAk2[ny,2])=="AK2_UM"
							aAuxArea := GetArea()
							PcoPosAK6((cAliasAK2)->AK2_CLASSE)
							If !Empty(AK6->AK6_UM)
								If !Empty(	(cAliasAK2)->AK2_CHAVE)
									dbSelectArea(Substr(	(cAliasAK2)->AK2_CHAVE,1,3))
									dbSetOrder(Val(Substr(	(cAliasAK2)->AK2_CHAVE,4,2)))
									MsSeek(Substr(	(cAliasAK2)->AK2_CHAVE,6,Len(	(cAliasAK2)->AK2_CHAVE)))
								EndIf
								aColsAK2[Len(aColsAK2),ny] := &(AK6->AK6_UM)
							EndIf
							RestArea(aAuxArea)						
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_DESCCO"
							AK5->(dbSetOrder(1))
							If AK5->(dbSeek(xFilial()+(cAliasAK2)->AK2_CO))
								aColsAK2[Len(aColsAK2)][ny] := AK5->AK5_DESCRI
							EndIf	
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_DESCCC"
							CTT->(dbSetOrder(1))
							If CTT->(dbSeek(xFilial()+(cAliasAK2)->AK2_CC))
								aColsAK2[Len(aColsAK2)][ny] := CTT->CTT_DESC01
							EndIf	
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_DESCIT"
							CTD->(dbSetOrder(1))
							If CTD->(dbSeek(xFilial()+(cAliasAK2)->AK2_ITCTB))
								aColsAK2[Len(aColsAK2)][ny] := CTD->CTD_DESC01
							EndIf	
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_DESCCL"
							CTH->(dbSetOrder(1))
							If CTH->(dbSeek(xFilial()+(cAliasAK2)->AK2_CLVLR))
								aColsAK2[Len(aColsAK2)][ny] := CTH->CTH_DESC01
							EndIf	
						OtherWise
							If ( aHeaderAk2[ny,10] != "V") 
								aColsAK2[Len(aColsAK2),ny] := (cAliasAK2)->(&(aHeaderAk2[ny,2]))
							EndIf   						
					EndCase
				Next
				//Carregar as formulas
				If lQueryAK2
		   			cQuery	:=	" SELECT AK2_FORMUL, AK2_PERIOD FROM "+RetSqlName('AK2')+" AK2 "
			   		cQuery	+=	" WHERE AK2_FILIAL='"+xFilial('AK2')+"' AND AK2_ORCAME='"+QRYAK2->AK2_ORCAME+"' "  
			   		cQuery	+=	" AND AK2_VERSAO='"+ QRYAK2->AK2_VERSAO +"' AND AK2_CO='"+ QRYAK2->AK2_CO +"' AND AK2_ID = '"+QRYAK2->AK2_ID+"' "
			   		cQuery	+=	" AND AK2_FORMUL <> '"+Space(Len(AK2->AK2_FORMUL))+"'  "
		   			cQuery	+=	" AND D_E_L_E_T_= ' ' "
   					cQuery	:=	ChangeQuery(cQuery)
	  				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
					While !EOF()
						nPosHead := aScan(aHeaderAk2,{|x| Dtos(CTOD(Substr(x[1],1,10)))==QRYTRB->AK2_PERIOD})
						If nPosHead	>	0
							If (nPos := Ascan(aFormula, {|aVal| aVal[1] == Len(aColsAK2) .And. ;
																aVal[2]==Alltrim(aHeaderAk2[nPosHead,1])})) == 0
								aAdd(aFormula, {Len(aColsAK2), Alltrim(aHeaderAk2[nPosHead,1]), 	QRYTRB->AK2_FORMUL})
							Endif
						EndIf
						DbSkip()
					Enddo      
					DbCloseArea()
				Endif
				aAdd(aRecAK2, { Len(aColsAK2), {}, QRYAK2->(AK2_CO+AK2_ID) } )
			EndIf
		Endif
		DbSelectArea(cAliasAK2)
		dbSkip()
	Enddo
Else
	//Monta Ordem, Seek, While, Filtro
	nOrdem := 5
	bSeek := {||xFilial("AK2")+AK1->AK1_CODIGO+cRevisa+AK3->AK3_CO}
	bWhile := {||AK2->(!Eof() .And. AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CO == Eval(bSeek))}
	bFiltro := {||.T.}
	
	dbSelectArea("AK3")
	dbSetOrder(1)
	
	dbSelectArea("AK2")
	dbSetOrder(nOrdem)
	If dbSeek(Eval(bSeek))
		While AK2->(!Eof() .And. Eval(bWhile))
			lContinua := Eval(bFiltro)
		   If ! lContinua
			   AK2->(dbSkip())
			   Loop
			EndIf

			If nHeadCtaOrc > 0
				nPosIt	:= aScan(aColsAK2,{|x| x[nHeadItem]+x[nHeadCtaOrc] == AK2->AK2_ID+AK2->AK2_CO})
			Else
				nPosIt	:= aScan(aColsAK2,{|x| x[nHeadItem] == AK2->AK2_ID})
			EndIf	
			If nPosIt > 0
				nPosHead := aScan(aHeaderAk2,{|x| CTOD(Substr(x[1],1,10))==AK2->AK2_PERIOD})
				If nPosHead > 0
					aColsAK2[nPosIt][nPosHead] := PcoPlanCel(AK2->AK2_VALOR,AK2->AK2_CLASSE)
					If (nPos := Ascan(aFormula, {|aVal|aVal[1]==nPosIt .And. ;
										aVal[2]==Alltrim(aHeaderAk2[nPosHead][1])})) == 0
				   		aAdd(aFormula, {nPosIt, Alltrim(aHeaderAk2[nPosHead][1]), AK2->AK2_FORMUL})
				    EndIf
				EndIf
				aAdd(aRecAK2[nPosIt, 2], AK2->(Recno()))
			Else
				aADD(aColsAK2,Array(Len(aHeaderAk2)+1))
				aColsAK2[Len(aColsAK2)][Len(aHeaderAk2)+1] := .F.
			
				For ny := 1 to Len(aHeaderAk2)
					Do Case
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_VAL"
							//inicializa todos os periodos orcamentarios com CriaVar()
							aColsAK2[Len(aColsAK2)][nY] := PcoPlanCel(CriaVar(aHeaderAk2[ny][2]))
	                        //depois atribue o valor que estiver na base de dados
							nPosHead := aScan(aHeaderAk2,{|x| CTOD(Substr(x[1],1,10))==AK2->AK2_PERIOD})
							If nPosHead > 0
								aColsAK2[Len(aColsAK2)][nPosHead] := PcoPlanCel(AK2->AK2_VALOR,AK2->AK2_CLASSE)
								If (nPos := Ascan(aFormula, {|aVal|aVal[1]==Len(aColsAK2) .And. ;
																	aVal[2]==Alltrim(aHeaderAk2[nPosHead][1])})) == 0
									aAdd(aFormula, {Len(aColsAK2), Alltrim(aHeaderAk2[nPosHead][1]), AK2->AK2_FORMUL})
							    EndIf
							EndIf
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_IDENT" 
							If !Empty(AK2->AK2_CHAVE)
								aAuxArea := GetArea()
								AK6->(dbSetOrder(1))
								AK6->(dbSeek(xFilial()+AK2->AK2_CLASSE))
								If !Empty(AK6->AK6_VISUAL)
									dbSelectArea(Substr(AK2->AK2_CHAVE,1,3))
									dbSetOrder(If(!Empty(Substr(AK2->AK2_CHAVE,4,2)), Val(Substr(AK2->AK2_CHAVE,4,2)), 1))
									dbSeek(Substr(AK2->AK2_CHAVE,6,Len(AK2->AK2_CHAVE)))
									aColsAK2[Len(aColsAK2)][ny] := &(AK6->AK6_VISUAL)
								EndIf
								RestArea(aAuxArea)
							EndIf
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_DESCLA" 
							aAuxArea := GetArea()
							AK6->(dbSetOrder(1))
							If AK6->(dbSeek(xFilial()+AK2->AK2_CLASSE))
								aColsAK2[Len(aColsAK2)][ny] := AK6->AK6_DESCRI
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_UM"
							AK6->(dbSetOrder(1))
							AK6->(dbSeek(xFilial()+AK2->AK2_CLASSE))
							aAuxArea := GetArea()
							If !Empty(AK6->AK6_UM)
								If !Empty(AK2->AK2_CHAVE)
									dbSelectArea(Substr(AK2->AK2_CHAVE,1,3))
									dbSetOrder(Val(Substr(AK2->AK2_CHAVE,4,2)))
									dbSeek(Substr(AK2->AK2_CHAVE,6,Len(AK2->AK2_CHAVE)))
								EndIf
								aColsAK2[Len(aColsAK2)][ny] := &(AK6->AK6_UM)
							EndIf
							RestArea(aAuxArea)						
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_DESCCO"
							aAuxArea := GetArea()
							AK5->(dbSetOrder(1))
							If AK5->(dbSeek(xFilial()+AK2->AK2_CO))
								aColsAK2[Len(aColsAK2)][ny] := AK5->AK5_DESCRI
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_DESCCC"
							aAuxArea := GetArea()
							CTT->(dbSetOrder(1))
							If CTT->(dbSeek(xFilial()+AK2->AK2_CC))
								aColsAK2[Len(aColsAK2)][ny] := CTT->CTT_DESC01
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_DESCIT"
							aAuxArea := GetArea()
							CTD->(dbSetOrder(1))
							If CTD->(dbSeek(xFilial()+AK2->AK2_ITCTB))
								aColsAK2[Len(aColsAK2)][ny] := CTD->CTD_DESC01
							EndIf	
							RestArea(aAuxArea)
						Case AllTrim(aHeaderAk2[ny][2])=="AK2_DESCCL"
							aAuxArea := GetArea()
							CTH->(dbSetOrder(1))
							If CTH->(dbSeek(xFilial()+AK2->AK2_CLVLR))
								aColsAK2[Len(aColsAK2)][ny] := CTH->CTH_DESC01
							EndIf	
							RestArea(aAuxArea)
						OtherWise
							If ( aHeaderAk2[ny][10] != "V") 
								aColsAK2[Len(aColsAK2)][ny] := FieldGet(FieldPos(aHeaderAk2[ny][2]))
							EndIf   						
					EndCase
				Next
				aAdd(aRecAK2, { Len(aColsAK2), {AK2->(Recno())} } )
			EndIf
			dbSkip()
		End
	EndIf
Endif	

If Empty(aColsAK2) .and. !lAuto
	aadd(aColsAK2,Array(Len(aHeaderAk2)+1))
	For ny := 1 to Len(aHeaderAk2)
		If AllTrim(aHeaderAk2[ny][2])=="AK2_ID"
			aColsAK2[1][ny] := Padr("*", Len(AK2->AK2_ID))
		ElseIf AllTrim(aHeaderAk2[ny][2])=="AK2_VAL"
			//inicializa todos os periodos orcamentarios com CriaVar()
			aColsAK2[1][nY] := PcoPlanCel(CriaVar(aHeaderAk2[ny][2]))
		Else
			aColsAK2[1][ny] := CriaVar(aHeaderAk2[ny][2])
		EndIf
	Next ny
EndIf

If lQueryAK2
	DbSelectArea("QRYAK2")
	DbCloseArea()         
EndIf	
DbSelectArea("AK2")

RestArea(aAreaAK3)	
RestArea(aArea)

Return NIL  


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoxAK2LinOK³ Autor ³ Edson Maricate      ³ Data ³ 17-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da LinOK da Getdados                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³PCOXFUN                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoxAK2LinOK()
Local lRet			:= .T.
Local nPosOper		:= aScan(aHeaderAK2,{|x|AllTrim(x[2])=="AK2_OPER"})
Local nPosClasse	:= aScan(aHeaderAK2,{|x|AllTrim(x[2])=="AK2_CLASSE"})
Local nPosChave	:= aScan(aHeaderAK2,{|x|AllTrim(x[2])=="AK2_CHAVE"})
Local cClasse
Local cOper

If nMvPar != 4 .Or. nPosClasse > 0
	cClasse := aColsAk2[n][nPosClasse]
Else
	cClasse := M->AK2_CLASSE
EndIf

If nMvPar != 4 .Or. nPosOper > 0
	cOper := aColsAk2[n][nPosOper]
Else
	cOper := M->AK2_OPER
EndIf

dbSelectArea("AK6")
dbSetOrder(1)
PcoPosAK6(cClasse)
//dbSeek(xFilial()+cClasse)

If AK6->AK6_OBRIGA=="1" .And. Empty(aColsAk2[n][nPosChave])
	HELP("  ",1,"PCONOCHAVE")
	lRet	:= .F.
EndIf

If lRet .And. AK6->AK6_OPER=="1" .And. Empty(cOper)
	HELP("  ",1,"PCONOOPER")
	lRet	:= .F.
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica os campos obrigatorios do SX3.              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	lRet := MaCheckCols(aHeaderAK2,aColsAk2,n) 
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa ponto de entrada para validacoes adicionais na linha da planilha editada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	If ExistBlock("PCOAK2LOK")
		//P_EÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//P_E³ Ponto de entrada utilizado para validacao da linha de digitacao do     ³
		//P_E³ orcamento                                                              ³
		//P_E³ Parametros : Nenhum                                                    ³
		//P_E³ Retorno    : .F. - Deve bloquear a linha de digitacao                  ³
		//P_E³              .T. - Liberar a linha digitada                            ³
		//P_EÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lRet := ExecBlock("PCOAK2LOK",.F.,.F.)
	EndIf
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoxAK2TudoK³ Autor ³ Alexandre Circenis  ³ Data ³ 09/04/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Validacao TudOk da GetDados Automatica                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PCOXFUN                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoxAK2TudoK()

Local lRet			:= .T.
Return lRet                    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PCOVLDLIM ºAutor	³ Abel Ribeiro    	 º Data ³  18/10/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida Limite das Contas Orcamentarias                     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PCOA100                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PCOLIMAUTO(aHeader, Acols,cCodConta,cCodPlan,nValTot,lAtu)

	Local cQuery 		:= ""
	Local nvalor 		:= 0
	Local lRet   		:= .T.
	Local nValDig    	:= 0
	Local cAliasTRB  	:= "TRB"
	LOcal aArea         := GetArea()
	Local aAreaAMX  	:= AMX->(GetArea())
	Local nXy,Nx,nCntFor2
	
	Default nValTot := 0
    Default lAtu := .T.
    
    DbSelectArea("AMX")
    AMX->(DbSetOrder(2))

	If AMX->(DbSeek(xFilial("AMX")+cCodPlan))
		
		DbSelectArea("AMV")
		AMV->(DbSetOrder(1))
		If AMV->(DbSeek(xFilial("AMV")+AMX->AMX_CODIGO+cCodConta))
			//Soma os Valores do Acols
			//ACHAR AS COLUNAS DE VALOR
			aHeadVal := {}
			For nX := 1 To Len(aHeader)
			    If AllTrim(aHeader[nX,2]) == "AK2_VAL" 
				   AADD(aHeadVal,{nX,DTOS(CTOD(Substr(aHeader[nX][1],1,10)))})
			    Endif	
		    Next nX	    
			
			For nXy := 1 To Len(oGD:aCols)
				For nCntFor2 := 1 to LEN(aHeadVal)
					nPosVal	:=	aHeadVal[nCntFor2,1]
				   	nValDIG += PcoPlanVal(aCols[nXy][nPosVal],aCols[nXy,5]) //VAL(oGD:aCols[nXy][nPosVal])
			    Next nCntFor2	
			Next nXy	    
			                         
			cQuery := "SELECT SUM(AMV_LIMITE) AS LIMITE 
			cQuery += " FROM " + RetSqlName("AMV")+" AMV"
			cQuery += " LEFT JOIN " + RetSqlName("AMX")+" AMX"
			cQuery += " ON(
			cQuery += " AMV.AMV_PROJOR = AMX.AMX_CODIGO" 
			cQuery += " AND AMX.D_E_L_E_T_ = ' '"
			cQuery += " AND AMX.AMX_FILIAL = '"+xFilial("AMX")+"'"		
			cQuery += " )"		
			cQuery += " WHERE AMV.AMV_FILIAL='"+xFilial("AMV")+"'"
			cQuery += " AND AMV_CODCON='"+cCodConta+ "'"
			cQuery += " AND AMX_PLNORC='"+cCodPlan +"'"
			cQuery += " AND AMV.D_E_L_E_T_ = ' '"
			
			cQuery := ChangeQuery(cQuery)
		
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery),cAliasTRB,.F.,.T. )
		    
		    IF (cAliasTRB)->( !EOF() )
		       nValor := (cAliasTRB)->LIMITE
		    ENDIF
		    
		    (cAliasTRB)->(dbCloseArea())  
		
		    IF nValDig > nvalor
		    HELP("   ",1,"PCOLIM",, STR0696 + CRLF +; // ### "O Soma dos valores para esta Conta Orçamentária excedeu o valor limite do Projeto"
				STR0706 + Transform(nValDig,"@E 999,999,999.99") +CRLF+; // "Valor do Período:"
				STR0707 + Transform(nvalor,"@E 999,999,999.99") ,3,0) // "Valor Limite:"
				lRet := .F. 
			
			EndIf 
  		Endif
	EndIf 
	RestArea(aAreaAMX)
	RestArea(aArea)
Return(lRet)       

//-------------------------------------

Static Function GetFldValue(cField)
Local cVarName := cEmpAnt + "__GLB" + cField
Local cCache := GetGlbValue(cVarName)
Local aRet := {"","","","",""}
Local cVldUser

/*
procura no AP6SRV.INI chave para desabilitar validacao do usuario
[AUTOVLDUSER]
enable=0
*/

If lAutoVldUser == NIL
	lAutoVldUser := (GetPvProfString("AUTOVLDUSER","ENABLE","1",GetADV97()) == "1")
EndIf

If nLenX3VALID == NIL
	nLenX3VALID	:= Len(SX3->X3_VALID)
	nLenX3VLDUSER	:= Len(SX3->X3_VLDUSER)
	nLenX3TRIGGER	:= Len(SX3->X3_TRIGGER)
	nLenX3TITULO	:= Len(X3Titulo())
	nLenX3RELACAO	:= Len(SX3->X3_RELACAO)
	nLenX3ARQUIVO := Len(SX3->X3_ARQUIVO)
EndIf

If Empty(cCache)
	DbSelectArea("SX3")
	DbSetOrder(2)
	DbSeek(cField)
	
	cCache := SX3->X3_VALID + SX3->X3_VLDUSER + SX3->X3_TRIGGER + X3Titulo() + SX3->X3_RELACAO + SX3->X3_ARQUIVO
	PutGlbValue(cVarName,cCache)
EndIf

cVldUser := Subs(cCache,1 + nLenX3VALID,nLenX3VLDUSER)

aRet[1] := Subs(cCache,1,nLenX3VALID)
aRet[1] := If(Empty(aRet[1]),".T.",aRet[1])
aRet[1] += If(!lAutoVldUser .or. Empty(cVldUser),""," .and. " + cVldUser)
aRet[2] := Subs(cCache,1 + nLenX3VALID + nLenX3VLDUSER,nLenX3TRIGGER)
aRet[3] := Subs(cCache,1 + nLenX3VALID + nLenX3VLDUSER + nLenX3TRIGGER,nLenX3TITULO)
aRet[4] := Subs(cCache,1 + nLenX3VALID + nLenX3VLDUSER + nLenX3TRIGGER + nLenX3TITULO,nLenX3RELACAO)
aRet[5] := Subs(cCache,1 + nLenX3VALID + nLenX3VLDUSER + nLenX3TRIGGER + nLenX3TITULO + nLenX3RELACAO,nLenX3ARQUIVO)
Return aRet

Static Function EvalValid(cValid,cMsg,lEnchAuto)
Local lRet := .T.
Local lErro := .F.
Local bErro := ErrorBlock({|e| lErro := .T.,cMsg := ErrMessage(e)})

Default cMsg := ""

BEGIN SEQUENCE
lRet := &(cValid)
END SEQUENCE

ErrorBlock(bErro)

If lErro
	lRet := .F.
ElseIf ValType(lRet) <> "L"

	//SE O RETORNO NAO FOR LOGICO A VALIDACAO RETORNARA 
	//VERDADEIRO POR COMPATIBILIDADE COM A ENCHOICE PADRAO
	If lEnchAuto
		lRet := .T.
	Else
		lRet := .F.
		cMsg := "Retorno invalido da validacao: " + MyX2Char(cValid)
	EndIf
EndIf
Return lRet

Static Function ErrMessage(e)
Local cErrMessage := "Ocorreu um erro durante a validacao:" + CRLF

cErrMessage += e:Description + " on " + ProcName(2) + " line : " + AllTrim(Str(ProcLine(2))) + CRLF
i := 3
While !Empty(ProcName(i))
	cErrMessage += "Called from " + ProcName(i) + " line : " + AllTrim(Str(ProcLine(i))) + CRLF
	i++
End
Return cErrMessage

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PcoAoolIt ³ Autor ³ Edson Maricate        ³ Data ³ 10-12-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de gravacao dos itens da planilha orcamentaria         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SIGAPCO                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PcoAoolIt(cVersao, aCols, aRecNoVisible)

Local aArea				:= GetArea()
Local nHeadItem			:= aScan(aHeader,{|x| AllTrim(x[2])=="AK2_ID"})
Local aRecAK2			:= {}
Local nCntFor3			:= 0
Local nCntFor2			:= 0
Local nCntFor			:= 0    
Local aItensOrcNoVisible:= {}, nX, aItensNew := {}, nPosAK2 := 0
Local cAK2Id   			:= Space(Len(AK2->AK2_ID))
Local cItemAK2 			:= Space(Len(AK2->AK2_ID))
Local nPos 				:= 0
Local nValDig           := 0    //Valor do acols
Local aRecProc			:=	{}
Local nLenCols			:= Len(aCols)
Local nLenHeader		:= Len(aHeader)
Local nPosClasse		:= aScan(aHeader,{|x|AllTrim(x[2])=="AK2_CLASSE"})
Local lChanged			:=	.F.
Local lMudou			:=	.F.
Local lNewRec			:=	.F.
Local cContaIn 			:= ""
Local nLastNoVisID		:= ""
Local nLastAColsID		:= ""
Local nLastID			:= ""
Local aContas 			:= {}
Local aItensCols		:= {}
Local nN_			    := 0
Local aStruct 			:= {}
Local lRetPe            := .F.
Local lPCOGRVITPL 		:= ExistBlock("PCOGRVITPL")
Local lPCODelItm 		:= ExistBlock("PCODelItm")
Local lPCOAK2GRV		:= ExistBlock("PCOAK2GRV")
Local cChvLck			:= ""

Local lQryAK2 := ( TcGetDb() # "AS/400" .and. TCGetDB()!="SYBASE" )

//posiciona em AK3
//AK3->(DbSetorder(1))
//AK3->(DbSeek(xFilial("AK3")+AK1->AK1_CODIGO+cVersao+(cArquivo)->XK3_CO))

//bloqueia a conta orcamentaria 
Do While !LockByName(xFilial("AK3")+AK1->AK1_CODIGO+cVersao+AK3->AK3_CO,.T.,.T.,.T.)
//	AvisoTimer(STR0291,	STR0625 +;	// "Aguardando o término da gravação dos itens da conta "
//						RTrim((cArquivo)->XK3_CO) + STR0626,{"Ok"},,;	// " por outro usuário."
//						STR0627,,"PCOLOCK",5000)	//"Conta Orçamentária em uso"

EndDo

cContaIn := ""
Pco_Sup_Cta( AK3->AK3_CO, aContas, cVersao)
For nX := 1 TO Len(aContas)
	cContaIn +=  "'"+aContas[nX]+If(nX!=Len(aContas), "',", "'")
Next	

If Empty(cContaIn)  //isto somente vai ocorrer quando usuario excluir a
        					//conta orcamentaria em outra sessao
   	Aviso(STR0302, STR0617, {"Ok"})  //"Atencao"##"Conta Orcamentaria nao encontrada, portanto as alteracoes nao foram gravadas. Verifique!!"
   	Return  // lContinua := .F.
EndIf					

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava arquivo AK2 (Itens)                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("AK2")

//ACHAR AS COLUNAS DE VALOR
aHeadVal	:=	{}
For nX := 1 To Len(aHeader)
	If AllTrim(aHeader[nX,2]) == "AK2_VAL" 
		AADD(aHeadVal,{nX,		DTOS(CTOD(Substr(aHeader[nX][1],1,10)))})
	Endif	
Next	
nLenHeadVal	:=	Len(aHeadVal)

//ProcRegua((nLenCols*nLenHeadVal)+Len(aRecAK2))
If Len(aRecNoVisible) > 998 //Tratamento p/ evitar erro abaixo, No Oracle o maximo de elementos para IN é 1000. 
                            //: Error : 1795 - ORA-01795: maximum number of expressions in a list is 1000
	If TCCanOpen("AK2TMP") 	
		TCDelFile("AK2TMP")
	EndIf 

	AAdd(aStruct, {"RECNO_","N",10,0})
	
		DbCreate("AK2TMP",aStruct,"TOPCONN")
		DbUseArea(.T., "TOPCONN", "AK2TMP", "AK2TMP", .T.,.F.)
		DbSelectArea("AK2TMP")


	For nN_ := 1 TO Len(aRecNoVisible)
		Reclock("AK2TMP",.T.)
		RECNO_ := aRecNoVisible[nN_]
		MsUnlock("AK2TMP")		
	Next                 
	
	AK2TMP->(DbGoTop())
	
EndIf

dbSelectArea("AK2")
For nX := 1 TO Len(aRecNoVisible)
    MsGoto(aRecNoVisible[nX])
    If Ascan(aItensOrcNoVisible, AK2->AK2_ID)==0
    	aAdd(aItensOrcNoVisible, AK2->AK2_ID)
    EndIf
Next

If lQryAK2
	cQuery	:=	" SELECT R_E_C_N_O_ RECNO,Max(AK2_ID) AK2_ID FROM "+RetSqlName('AK2')+" AK2 "
	cQuery	+=	" WHERE AK2_FILIAL='"+xFilial('AK2')+"' AND AK2_ORCAME='"+AK1->AK1_CODIGO+"' "  
	cQuery	+=	" AND AK2_VERSAO='"+ cVersao +"' AND AK2_CO='"+ AK3->AK3_CO +"' "
	If Len(aRecNoVisible) > 998
		cQuery	+=	" AND R_E_C_N_O_ NOT IN (SELECT RECNO_ FROM AK2TMP)"
 	ElseIf Len(aRecNoVisible) > 0
		cQuery	+=	" AND R_E_C_N_O_ NOT IN ("
		For nX := 1 TO Len(aRecNoVisible)
			cQuery	+=	Alltrim(STR(aRecNoVisible[nX]))+","
		Next nX                                            
		cQuery	:=	Substr(cQuery,1,Len(cQuery)-1)+")"
	Endif	
	cQuery	+=	" AND D_E_L_E_T_= ' ' GROUP BY R_E_C_N_O_"
	cQuery	+=	" ORDER BY AK2_ID"
	cQuery	:=	ChangeQuery(cQuery)
	dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"QRYTRB", .F., .F. )
	cAK2Id := QRYTRB->AK2_ID
	While !Eof() 
		aAdd(aRecAK2,QRYTRB->RECNO)
		cAK2Id := QRYTRB->AK2_ID
		DbSkip()			
	Enddo
	DbCloseArea()
    If Len(aRecNoVisible) > 998
    	AK2TMP->(DbClosearea())
		If TCCanOpen("AK2TMP") 	
			TCDelFile("AK2TMP")
		EndIf     	
    EndIf
Else
	dbSelectArea("AK2")
	dbSetOrder(5)
	dbSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + AK3->AK3_CO )
	While !Eof() .And. AK2->AK2_FILIAL + AK2->AK2_ORCAME + AK2->AK2_VERSAO + AK2->AK2_CO  == ;
						xFilial("AK2") + AK1->AK1_CODIGO + cVersao + AK3->AK3_CO
		If Ascan(aRecNoVisible, AK2->(RecNo()))==0				
			aAdd(aRecAK2,AK2->(RecNo()))
		EndIf
		cAK2Id := AK2->AK2_ID
		dbSkip()
	End
EndIf

Begin Transaction
nTimeVer := 0
nSeek2	:=	0
aRecProc	:=	{}

For nCntFor := 1 to nLenCols 

	If !aCols[nCntFor][Len(aCols[nCntFor])]
	    
		cItemAK2 := Padr(aCols[nCntFor][nHeadItem],Len(AK2->AK2_ID))
	    //somente entra quando em alteracao da linha
		cChvLck := AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+cItemAK2	
	  
		IF	!PcoLockAK2(cChvLck,.F.,)
			HELP("   ",1,"LOCKAK2",,STR0620+CRLF+STR0621,3,0)
        endif

		//tem que estar posicionado em AK3 (cChvIt)- se o item do orcamento nao for inclusao e 
		//nao estiver lockado logicamente com lockbyname
		//avancar para o proximo item
		cChvIt := AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+aCols[nCntFor, nHeadItem]
		If cItemAK2 != PadR("*", Len(AK2->AK2_ID)) .And. ;
			Ascan(aLocksAK2,{|x| x ==cChvIt }) == 0
			dbSelectArea("AK2")
			dbSetOrder(5)
			For nCntFor2 := 1 to nLenHeadVal
				If MsSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + AK3->AK3_CO +cItemAK2+aHeadVal[nCntFor2,2])
					Aadd(aRecProc, AK2->(Recno()))
				EndIf
			Next	
			Loop
		EndIf 
   		
		// Bloco para renumerar AK2_ID se existir em registros nao visiveis
		
		If cItemAK2 != PadR("*", Len(AK2->AK2_ID)) .And. ;
			Ascan(aItensOrcNoVisible, cItemAK2) > 0
			If (nPosAK2 := Ascan(aItensNew, {|aVal|aVal[1]==cItemAK2})) == 0
				cAk2Id := StrZero(Val(cAk2Id)+1, Len(AK2->AK2_ID))
			 	aAdd(aItensNew, {cItemAK2, cAk2Id})
			   cItemAK2 := cAk2Id
			Else
			   cItemAK2 := aItensNew[nPosAK2][2]
			EndIf                                

			aCols[nCntFor][nHeadItem] := cItemAK2
		Else
			If cItemAK2 == PadR("*", Len(AK2->AK2_ID)) .And. ;
				(nPosAK2 := Ascan(aItensNew, {|aVal|aVal[2]==cItemAK2})) == 0
				If Len(aRecNoVisible) > 0
					aItensCols := {}                
					For nPos := 1 To nLenCols
						AAdd(aItensCols, aCols[nPos,1])
					Next nPos           
		   
					// Encontra ID maximo entre itens nao visiveis em outro usuario com restricao de 
					// acesso e itens jah carregados no aCols
					nLastNoVisID := Val(aSort( aItensOrcNoVisible,,, {|x,y| x > y } )[1])
					nLastAColsID := Val(aSort( aItensCols,,, {|x,y| x > y } )[1])
					nLastID	:= Max( Max( nLastNoVisID, nLastAColsID ), Val(cAk2Id ) )
					// Incrementa cAk2ID a partir do maximo ID encontrado
					cAk2Id := StrZero(nLastID+1, Len(AK2->AK2_ID)) 
				Else
					cAk2Id := StrZero(Val(cAk2Id)+1, Len(AK2->AK2_ID))
				EndIf	
			   aAdd(aItensNew, {cItemAK2, cAk2Id})
			   cItemAK2 := cAk2Id
			
			    While aScan(aCols,{|x| x[nHeadItem] = cItemAK2 }) <> 0
			    	cItemAK2 := Soma1(cItemAK2)
			    EndDo	

		    EndIf
		                   
		    aCols[nCntFor][nHeadItem] := cItemAK2
		EndIf
		
		// Fim do bloco para renumerar 
		AK2->(DbSetOrder(1))
		dbSelectArea("AK2")
		dbSetOrder(5)

		For nCntFor2 := 1 to nLenHeadVal
			IncProc()
			lChanged	:=	.F.
			nPosVal	:=	aHeadVal[nCntFor2,1]  
			
			AK2->(DbSetOrder(1))
			dbSelectArea("AK2")
			dbSetOrder(5)
			If MsSeek(xFilial("AK2") + AK1->AK1_CODIGO + cVersao + AK3->AK3_CO +cItemAK2+aHeadVal[nCntFor2,2])
				Aadd(aRecProc, AK2->(Recno()))
				//Verificar se mudou o valor antes de  continuar.
				If PcoPlanVal(aCols[nCntFor,nPosVal],AK2->AK2_CLASSE) <> AK2->AK2_VALOR
					lChanged := .T.
				Endif	
				//Verificar se mudou algum campo antes de continuar.
				//Se nao mudou nao sera refeito o lancamento
				If !lChanged
					For nCntFor3 := 1 To nLenHeader
						If ( aHeader[nCntFor3,10] != "V" ) .And. AllTrim(aHeader[nCntFor3,2]) != "AK2_VAL"
							If AK2->(FieldGet(FieldPos(aHeader[nCntFor3,2]) )) <> aCols[nCntFor,nCntFor3]
								lChanged	:=	.T.
								Exit
							Endif	
						ElseIf AllTrim(aHeader[nCntFor3,2]) == "AK2_VAL"
							If (nPos := Ascan(aFormula, {|aVal|aVal[1]==nCntFor .And. ;
								aVal[2]==Alltrim(aHeader[nCntFor3][1])})) >  0 .And. Alltrim(AK2->AK2_FORMUL) <> Alltrim(aFormula[nPos][3])
								lChanged	:=	.T.
								Exit
							Endif					  
						EndIf
					Next nCntFor3
				Endif 
				
				If ExistBlock("PCOGRVITPL")
					lRetPe := ExecBlock("PCOGRVITPL",.F.,.F.)
				EndIf
				
	
				If !lChanged .and. !lRetPe  
				 	Loop
				Endif
				
				RecLock("AK2",.F.)
				lNewRec	:=	.F.
			Else     
				//So criar um registro novo se o valor e diferente de zero  ou se tiver formula para a coluna
				If PcoPlanVal(aCols[nCntFor][nPosVal],aCols[nCntFor,nPosClasse]) <> 0 .Or.;
					! MsSeek( xFilial("AK2") + AK1->AK1_CODIGO + cVersao + AK3->AK3_CO +cItemAK2 ) .Or. ;
					 (nPos := Ascan(aFormula, {|aVal|aVal[1]==nCntFor .And. ;
						aVal[2]==Alltrim(aHeader[nPosVal][1])})) >  0 .And. !Empty(Alltrim(aFormula[nPos][3]))					
					RecLock("AK2",.T.) 
					lNewRec	:=	.T.
				Else
					Loop
				Endif
			EndIf
			
			
			lMudou	:=	.F.
			
			For nCntFor3 := 1 To nLenHeader
				If ( aHeader[nCntFor3][10] != "V" ) .And. AllTrim(aHeader[nCntFor3][2]) != "AK2_VAL"
					If !lNewRec .And. !lMudou .And. AK2->(FieldGet(FieldPos(aHeader[nCntFor3][2])) <> aCols[nCntFor][nCntFor3])
						lMudou	:=	.T.
					Endif					
					AK2->(FieldPut(FieldPos(aHeader[nCntFor3][2]),aCols[nCntFor][nCntFor3]))
				EndIf
			Next nCntFor3
			
			If !lNewRec .And. !lMudou .And. AK2->AK2_VALOR		<> PcoPlanVal(aCols[nCntFor][nPosVal],AK2->AK2_CLASSE)
				lMudou	:=	.T.
			Endif	
			
			AK2->AK2_FILIAL	:= xFilial("AK2")
			AK2->AK2_ORCAME	:= AK1->AK1_CODIGO
			AK2->AK2_VERSAO	:= cVersao
			AK2->AK2_CO			:= AK3->AK3_CO
			AK2->AK2_VALOR		:= PcoPlanVal(aCols[nCntFor][nPosVal],AK2->AK2_CLASSE)
			AK2->AK2_PERIOD	:= CTOD(Substr(aHeader[nPosVal][1],1,10))
			AK2->AK2_DATAI		:= CTOD(Substr(aHeader[nPosVal][1],1,10))
			AK2->AK2_DATAF		:= CTOD(Substr(aHeader[nPosVal][1],14,16))
			If (nPos := Ascan(aFormula, {|aVal|aVal[1]==nCntFor .And. ;
								aVal[2]==Alltrim(aHeader[nPosVal][1])})) >  0
				AK2->AK2_FORMUL := aFormula[nPos][3]
			EndIf
			MsUnlock()
			
			If ExistBlock("PCOAK2GRV")
		   		ExecBlock("PCOAK2GRV",.F.,.F.)
   			EndIf
   				
			AK3->(DbSetorder(1))
			AK3->(DbSeek(xFilial()+AK2->(AK2_ORCAME+AK2_VERSAO+AK2_CO)))

			PcoUnLockAK2(AK3->(xFilial("AK3")+AK3_ORCAME+AK3_VERSAO+AK3_CO)+AK2->AK2_ID )
			
			//Condicoes para fazer lancamento:
				//-Lancar quando algum campo mudou (com execao da formula) e nao um registro novo
			   //-Se e um novo registro, que o valor seja <> de 0
			If (lMudou .And. !lNewRec) .Or. (lNewRec .And. AK2->AK2_VALOR <> 0 )
				If lSimulac
					PcoDetLan("000252","03","PCOA100")
				ElseIf lRevisao
					PcoDetLan("000252","02","PCOA100")
				Else
					PcoDetLan("000252","01","PCOA100")
				EndIf
			Endif
		Next nCntFor2
	EndIf
Next  nCntFor

If Len(aRecProc) < Len(aRecAK2)
	For nCntFor := 1 to Len(aRecAK2)
		IncProc()

		If Ascan(aRecProc,aRecAK2[nCntFor]) == 0 
			// Se eh um item jah gravado e incluso por outro usuario (nao estah na aCols), entao nao deve excluir.
			AK2->( dbGoto(aRecAK2[nCntFor] ) )
			nPos := aScan( aCols, { |x| x[nHeadItem] == AK2->AK2_ID } )

			If (nPos <> 0)
				If lSimulac
					PcoDetLan("000252","03","PCOA100",.T.)
				ElseIf lRevisao
					PcoDetLan("000252","02","PCOA100",.T.)
				Else
					PcoDetLan("000252","01","PCOA100",.T.)
				EndIf
				
				If ExistBlock("PCODelItm")
					 ExecBlock("PCODelItm",.F.,.F.)
   				EndIf
   			
				RecLock("AK2",.F.,.T.)
				dbDelete()
				MsUnlock() 
   			 
			EndIf
		Endif
				
	Next
EndIf

End Transaction

// Libera conta orcamentaria
UnLockByName(xFilial("AK3")+AK1->AK1_CODIGO+cVersao+AK3->AK3_CO,.T.,.T.,.T.)

AK3->(MsUnlockAll())  //libera registro travado com softlock para garantir integridade

RestArea(aArea)
Return
