#INCLUDE "protheus.ch"
#INCLUDE "UPDPCP04.ch"
Static __cEmpFil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UPDPCP04 ³ Autor ³Andre Anjos	        ³ Data ³31/03/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de atualizacao de base do PCP		        		  ³±±
±±³			 ³ 31/03/08 - Ajuste dos saldos de empenhos 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao PCP                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UPDPCP04()  
Local cTexto := ""
Local cQuery := ""  
Local cAlias := ""
Local nQuantItem := 0
Local nSldEmp := 0
Local aOPs := {}
Local oOk := LoadBitmap(GetResources(),"LBOK")
Local oNo := LoadBitmap(GetResources(),"LBNO")
Local lOK := .F.
Local oDlg
Local nI := 0
Local lQual := .F.

cArqEmp := "SigaMat.Emp"
__cInterNet := Nil
OpenSm0()
dbSelectArea("SM0")

If ! MsLogin()
	Return .f.
EndIf

RpcSetType(2)
RpcSetEnv(Left(__cEmpFil,2),Substr(__cEmpFil,4,2))
nModulo := 10 //SIGAPCP
lMsFinalAuto := .F.

cTexto := OemToAnsi(STR0001)
cTexto += chr(13)+chr(13)
cTexto += OemToAnsi(STR0002)
cTexto += chr(13)+chr(13)
cTexto += OemToAnsi(STR0003)
cTexto += chr(13)+chr(13)
cTexto += OemToAnsi(STR0004)
cTexto += chr(13)+chr(13)
cTexto += OemToAnsi(STR0005)

If !MsgYesNo(cTexto)
	Return
Endif

If !SuperGetMV("MV_PERDINF",.F.,.F.) .Or. !(GetMv("MV_REQAUT")=="A")
	Final(OemToAnsi(STR0019))
EndIf

#IFDEF TOP
	cAlias := GetNextAlias()
	cQuery := "SELECT * FROM " +RetSQLName("SC2") +" WHERE D_E_L_E_T_ = '' AND C2_FILIAL = '" +xFilial("SC2") +"' AND "
	cQuery += "C2_DATRF = '" +Space(TamSX3("C2_DATRF")[1]) +"' AND (C2_QUANT-C2_QUJE)>0"
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.T.,.T.) 
#ELSE 
	cAlias := CriaTrab(,.F.)
	cQuery := '(C2_FILIAL=="' +xFilial("SC2") +'").And.(C2_DATRF=="' +Space(TamSX3("C2_DATRF")[1]) +'").And.'
	cQuery += '((C2_QUANT-C2_QUJE)>0)'
	IndRegua("SC2",cAlias,"C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD",,cQuery,"")
	cAlias := "SC2"
#ENDIF

dbSelectArea(cAlias)
While !(cAlias)->(EOF())
	aAdd(aOPs,{.F.,(cAlias)->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD),(cAlias)->C2_PRODUTO,STOD((cAlias)->C2_EMISSAO)})	
	(cAlias)->(dbSkip())
End

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0006) From 0,0 To 275,490 OF oMainWnd PIXEL
@05,05 CHECKBOX oChkQual VAR lQual  PROMPT OemToAnsi(STR0007) SIZE 60, 10 OF oDlg PIXEL ON CLICK (AEval(aOps , {|z| z[1] := If(z[1]==.T.,.F.,.T.)}), oQual:Refresh(.F.)) //"Inverter Selecao"
oQual := TCBrowse():New(20,05,235,100,,,,oDlg,,,,,{||aOPs:=Troca(oQual:nAt,aOPs),oQual:Refresh()},,,,,,,.T.,,.T.,,.F.,,.T.,.F.)
oQual:SetArray(aOPs)

oQual:AddColumn(TCColumn():New("",{|| If(aOPs[oQual:nAt,1],oOk,oNo)},,,,"LEFT",,.T.,.F.,,,,.T.,))
oQual:AddColumn(TCColumn():New(OemToAnsi(STR0008),{|| aOPs[oQual:nAt,2]},,,,"LEFT",,.F.,.F.,,,,.F.,))
oQual:AddColumn(TCColumn():New(OemToAnsi(STR0009),{|| aOPs[oQual:nAt,3]},,,,"LEFT",,.F.,.F.,,,,.F.,))
oQual:AddColumn(TCColumn():New(OemToAnsi(STR0010),{|| aOPs[oQual:nAt,4]},,,,"LEFT",,.F.,.F.,,,,.F.,))
oQual:Refresh()

oSButton1 := SButton():New(125,160,1,{||lOk := .T.,oDlg:End()},oDlg,.T.,,)
oSButton2 := SButton():New(125,200,2,{||lOk := .F.,oDlg:End()},oDlg,.T.,,)

ACTIVATE MSDIALOG oDlg CENTERED

If lOk         
	For nI:=1 To Len(aOPs)
		If aOPs[nI][1]
			//posiciona OP
			dbSelectArea("SC2")
			dbSetOrder(1)
			dbSeek(xFilial("SC2")+aOPs[nI][2])
			//posiciona estrutura
			dbSelectArea("SG1")
			dbSetOrder(1)
			dbSeek(xFilial("SG1")+SC2->C2_PRODUTO)
			While !Eof() .And. G1_FILIAL+G1_COD == xFilial("SG1")+SC2->C2_PRODUTO
				nQuantItem:=Round(ExplEstr(SC2->(C2_QUANT-C2_QUJE),SC2->C2_DATPRI,SC2->C2_OPC,SC2->C2_REVISAO),TamSX3('D4_QUANT')[2])
				nSldEmp := CalcSld(SG1->G1_COMP,SC2->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD))
				nSldEmp := nQuantItem - nSldEmp
		      
				If nSldEmp > 0
					GravaEmp(SG1->G1_COMP,;
						RetFldProd(SG1->G1_COMP,"B1_LOCPAD"),;
						nSldEmp,;
						ConvUm(SG1->G1_COMP,nSldEmp,0,2),;
						NIL,;
						NIL,;
						NIL,;
						NIL,;
					   SC2->(C2_NUM+C2_ITEM+C2_SEQUEN+C2_ITEMGRD),;
						"AJU",;
						NIL,;
						NIL,;
						"SC2",;
						NIL,;
						SC2->C2_DATPRI,;
						NIL,;
						NIL,;
						NIL,;
						.T.,;
						.T.,;
						NIL)
				EndIf
	   	
				dbSkip()
			End         
		Endif
	Next nI
Final(OemToAnsi(STR0011))
Else
Final(OemToAnsi(STR0012))
EndIf

Return

Static Function Troca(nIt,aArray)
aArray[nIt,1] := !aArray[nIt,1]
Return aArray

Static Function CalcSld(cProduto,cOP)
Local aArea := GetArea()
Local nRet := 0

dbSelectArea("SD4")
dbSetOrder(1)
dbSeek(xFilial("SD4")+cProduto+cOP)
While !EOF() .And. xFilial("SD4")+cProduto+cOP == SD4->(D4_FILIAL+D4_COD+D4_OP)
	nRet += SD4->D4_QUANT
	dbSkip()
End

RestArea(aArea)
Return nRet

Static Function MsLogin()
Local oBmp, oDlgLogin,oCbxEmp,oUsuario, oSenha, oBtnOk, oBtnCancel, oFont
Local cUserName		:= Padr("Administrador",15) //"Administrador"
Local cSenha		:= Space(6)
Local cEmpAtu		:= ""
Local lOk			:= .F.
Local aCbxEmp		:= {}

oFont := TFont():New('Arial',, -11, .T., .T.)

SM0->(DbGotop())
While ! SM0->(Eof())
	Aadd(aCbxEmp,AllTrim(SM0->M0_CODIGO)+'/'+AllTrim(SM0->M0_CODFIL)+' - '+AllTrim(SM0->M0_NOME)+' / '+AllTrim(SM0->M0_FILIAL))
	SM0->(DbSkip())
EndDo

DEFINE MSDIALOG oDlgLogin FROM  0,0 TO 160,380  Pixel TITLE OemToAnsi(STR0013)
	oDlgLogin:lEscClose := .F.
	@ 000,000 BITMAP oBmp RESNAME OemToAnsi(STR0013) oF oDlgLogin SIZE 95,oDlgLogin:nBottom NOBORDER WHEN .F. PIXEL
	@ 010,056 Say OemToAnsi(STR0014)  PIXEL of oDlgLogin FONT oFont //"Usuario:"
	@ 018,056 GET oUsuario VAR cUserName SIZE 70, 9 OF oDlgLogin PIXEL FONT oFont
	@ 010,130 Say OemToAnsi(STR0015)  PIXEL of oDlgLogin  FONT oFont //"Senha:"
	@ 018,130 GET oSenha   VAR cSenha PASSWORD SIZE 50, 9 OF oDlgLogin PIXEL FONT oFont
	@ 034,056 Say OemToAnsi(STR0016) PIXEL of oDlgLogin FONT oFont //"Selecione a Empresa:"
	@ 042,056 MSCOMBOBOX oCbxEmp VAR cEmpAtu ITEMS aCbxEmp SIZE 130,10 OF oDlgLogin PIXEL

	TButton():New( 060,100,"&Ok", oDlgLogin, {|| aUser := getUser(cUserName, cSenha),  IF(Empty(aUser),(lOk := .F.,  IW_Msgbox(OemToAnsi(STR0018))), (lOk := .T.  ,__cEmpFil :=Left(cEmpAtu,5),oDlgLogin:End()) )	},38, 14,,, .F., .t., .F.,, .F.,,, .F. ) //"Usuario Invalido!"
	TButton():New( 060,140,OemToAnsi(STR0017), oDlgLogin, {|| lOk := .F. , oDlgLogin:End() }, 38, 14,,, .F., .t., .F.,, .F.,,, .F. ) //"&Cancelar"
ACTIVATE MSDIALOG oDlgLogin CENTERED
Return lOk

Static Function getUser(cUserName, cSenha)
PswOrder(3)
PswSeek(cSenha)
__Ap5NoMv(.T.)
aUser := PswRet()
If Len(aUser) > 0
	If aUser[1,2]<>AllTrim(cUserName)
		aUser := {}
	EndIf
EndIf
Return aUser