#Include "Protheus.ch"
#Include "Topconn.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LIPEDCOM บ Autor ณ Mauro Yuji Yokota  บ Data ณ  22/01/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina para Inclusใo do Pedido/Solicita็ใo de Compras.     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Linter                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function LIPEDCOM()

//Rotina para ler a tabela Customizada. (ZPC) - Processar os TIPO "P"

Private oDlg,oRadio1,oSBtn2
Private nxOpcao 	:= 1
Private lRet	:= .T.

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := "Selecione a Op็ใo desejada"
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 406
oDlg:nHeight := 248
oDlg:lShowHint := .F.
oDlg:lCentered := .F.

oRadio1 := TRADMENU():Create(oDlg)
oRadio1:cName := "oRadio1"
oRadio1:cCaption := "oRadio1"
oRadio1:nLeft := 100
oRadio1:nTop := 72
oRadio1:nWidth := 185
oRadio1:nHeight := 41
oRadio1:lShowHint := .F.
oRadio1:lReadOnly := .F.
oRadio1:Align := 0
oRadio1:cVariable := "nxOpcao"
oRadio1:bSetGet := {|u| If(PCount()>0,nxOpcao:=u,nxOpcao) }
oRadio1:lVisibleControl := .T.
oRadio1:nOption := 0
oRadio1:aItems := { "Nใo Processado","Processados","Com Erros"}

oSBtn2 := SBUTTON():Create(oDlg)
oSBtn2:cName := "oSBtn2"
oSBtn2:cCaption := "Confirma"
oSBtn2:nLeft := 266
oSBtn2:nTop := 167
oSBtn2:nWidth := 52
oSBtn2:nHeight := 22
oSBtn2:lShowHint := .F.
oSBtn2:lReadOnly := .F.
oSBtn2:Align := 0
oSBtn2:lVisibleControl := .T.
oSBtn2:nType := 1
oSBtn2:bLClicked := {|| U_LiProComp(nxOpcao) }

oSBtn3 := SBUTTON():Create(oDlg)
oSBtn3:cName := "oSBtn3"
oSBtn3:cCaption := "Cancela"
oSBtn3:nLeft := 326
oSBtn3:nTop := 167
oSBtn3:nWidth := 52
oSBtn3:nHeight := 22
oSBtn3:lShowHint := .F.
oSBtn3:lReadOnly := .F.
oSBtn3:Align := 0
oSBtn3:lVisibleControl := .T.
oSBtn3:nType := 2
oSBtn3:bLClicked := {|| lRet := .F., oDlg:End() }

oDlg:Activate()

If lRet
	U_LIPEDCOM()
Endif	

Return

User Function LIPROCOMP(nxOpcao)

Do Case
	Case nxOpcao == 1
		cQuery := "SELECT ZPC.ZPC_FILIAL, ZPC.ZPC_NUPM, ZPC.ZPC_NFAN, ZPC.ZPC_CITM, ZPC.ZPC_QTOR, ZPC.ZPC_DTRC, ZPC.ZPC_DTLB, "
		cQuery += "       ZPC.ZPC_STPC, ZPC.ZPC_CFLL, ZPC.R_E_C_N_O_ ZPC_NUMREG "
		cQuery += "FROM "+RetSqlName('ZPC')+" ZPC "
		cQuery += "WHERE "
		cQuery += "	  ZPC.ZPC_FILIAL ='"+xFilial('ZPC')+"' AND "
		cQuery += "   ZPC.ZPC_STPR = 'N' AND "
		cQuery += "   ZPC.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY ZPC_NUPM"
	Case nxOpcao == 2
		cQuery := "SELECT ZPC.ZPC_FILIAL, ZPC.ZPC_NUPM, ZPC.ZPC_NFAN, ZPC.ZPC_CITM, ZPC.ZPC_QTOR, ZPC.ZPC_DTRC, ZPC.ZPC_DTLB, "
		cQuery += "       ZPC.ZPC_STPC, ZPC.ZPC_CFLL, ZPC.R_E_C_N_O_ ZPC_NUMREG "
		cQuery += "FROM "+RetSqlName('ZPC')+" ZPC "
		cQuery += "WHERE "
		cQuery += "	  ZPC.ZPC_FILIAL ='"+xFilial('ZPC')+"' AND "
		cQuery += "   ZPC.ZPC_STPR = 'P' AND "
		cQuery += "   ZPC.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY ZPC_NUPM"
	Case nxOpcao == 3
		cQuery := "SELECT ZPC.ZPC_FILIAL, ZPC.ZPC_NUPM, ZPC.ZPC_NFAN, ZPC.ZPC_CITM, ZPC.ZPC_QTOR, ZPC.ZPC_DTRC, ZPC.ZPC_DTLB, "
		cQuery += "       ZPC.ZPC_STPC, ZPC.ZPC_CFLL, ZPC.R_E_C_N_O_ ZPC_NUMREG "
		cQuery += "FROM "+RetSqlName('ZPC')+" ZPC "
		cQuery += "WHERE "
		cQuery += "	  ZPC.ZPC_FILIAL ='"+xFilial('ZPC')+"' AND "
		cQuery += "   ZPC.ZPC_STPR = 'E' AND "
		cQuery += "   ZPC.D_E_L_E_T_ = ' ' "
		cQuery += "ORDER BY ZPC_NUPM"
Endcase

If Select("QRY") <> 0
	QRY->(dbCloseArea())
Endif
TcQuery cQuery NEW Alias "QRY"

TcSetField( "QRY","ZPC_DTRC","D")
TcSetField( "QRY","ZPC_DTLB","D")
//TcSetField( "QRY","ZPC_QTOR","N",16,4)

dbSelectArea("QRY")
dbGotop()
IF Eof()
	Alert("Nใo hแ Registros para a Gera็ใo da Solicita็ใo/Pedido de Compra !!")
	Return
Endif

//Montar uma tela em Listbox pra mostrar os dados, com bot๕es de CANCELA  e  CONFIRMA
aLista	:= {}

dbSelectArea("QRY")
dbGoTop()
While !Eof()
	IF QRY->ZPC_STPC == "P"
		aAdd(aLista,{.T.,ZPC_NUPM, ALLTRIM(ZPC_NFAN), ZPC_CITM, Transform(ZPC_QTOR,"@E 999,999.99"), DTOC(ZPC_DTRC), DTOC(ZPC_DTLB), "Previsto", ZPC_CFLL})
	Else
		aAdd(aLista,{.F.,ZPC_NUPM, ALLTRIM(ZPC_NFAN), ZPC_CITM, Transform(ZPC_QTOR,"@E 999,999.99"), DTOC(ZPC_DTRC), DTOC(ZPC_DTLB), "Firme", ZPC_CFLL})
	Endif
	dbSkip()
Enddo

Private oDlgx,oSay1,oSay2,oGet3,oGet4,oSay6,oSay7,oSay8,oSay9,oSay10,oGet11,oGet12,oGet13,oGet14,oGet16,oGet17,oGet19,oGrp20,oGrp22,oGet23
Private oOk1    	:= LoadBitmap( GetResources(), "BR_VERDE" )
Private oNo1    	:= LoadBitmap( GetResources(), "BR_VERMELHO" )
Private oOk     	:= LoadBitmap( GetResources(), "LBOK" )
Private oNo     	:= LoadBitmap( GetResources(), "LBNO" )
Private oLbx

aSize := MsAdvSize()

aObjects := {}
AAdd( aObjects, { 100, 100, .t., .t. } )
AAdd( aObjects, { 100, 015, .t., .f. } )

aInfo := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

DEFINE MSDIALOG oDlgx TITLE "Gera็ao da Solicita็ใo/Pedido de Compras"  From aSize[7],0 to aSize[6],aSize[5] of oMainWnd PIXEL

If nxOpcao <> 2
	oSBtn27 := SBUTTON():Create(oDlgx)
	oSBtn27:cName := "oSBtn27"
	oSBtn27:cCaption := "Processa"
	oSBtn27:nLeft := C(95)
	oSBtn27:nTop := C(500)
	oSBtn27:nWidth := 52
	oSBtn27:nHeight := 22
	oSBtn27:lShowHint := .F.
	oSBtn27:lReadOnly := .F.
	oSBtn27:Align := 0
	oSBtn27:lVisibleControl := .T.
	oSBtn27:nType := 1
	oSBtn27:bLClicked := {|| U_EXPROCES(oLbx:nAt) }
Endif

oSBtn28 := SBUTTON():Create(oDlgx)
oSBtn28:cName := "oSBtn28"
oSBtn28:cCaption := "Cancela"
oSBtn28:nLeft := C(245)
oSBtn28:nTop := C(500)
oSBtn28:nWidth := 52
oSBtn28:nHeight := 22
oSBtn28:lShowHint := .F.
oSBtn28:lReadOnly := .F.
oSBtn28:Align := 0
oSBtn28:lVisibleControl := .T.
oSBtn28:nType := 2
oSBtn28:bLClicked := {|| oDlgx:End() }

@ C(20),C(010) LISTBOX oLbx FIELDS HEADER " ","Nm.Pedido","Fornecedor","Produto","Qtdade","Data Receb.","Data Lib.","Status","Filial" PIXEL ;
SIZE C(600),C(200) OF oDlgx PIXEL

oLbx:SetArray( aLista )
oLbx:bLine := {|| {Iif(	aLista[oLbx:nAt,1],oOk1,oNo1),;
aLista[oLbx:nAt,2],;
aLista[oLbx:nAt,3],;
aLista[oLbx:nAt,4],;
aLista[oLbx:nAt,5],;
aLista[oLbx:nAt,6],;
aLista[oLbx:nAt,7],;
aLista[oLbx:nAt,8],;
aLista[oLbx:nAt,9]}}

oDlgx:Activate()

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ExProces บAutor  ณMicrosiga           บ Data ณ  06/02/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gera Solicita็ao de Compra e/ou Pedido de Compra quando AE บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ExProces()
IF nxOpcao  <> 2
	Processa({|| U_GERASC1()},'Aguarde...  Gerando as Solicita็๕es/Pedido de Compras !!!')
Endif

dbSelectArea("QRY")
dbGotop()
IF !Eof()
	IF nxOpcao  <> 2
		Processa({|| U_ALTESC7()},'Aguarde...  Alterando os Pedidos de Compras !!!')
	Endif
Endif

Return


User Function GeraSC1()

Local nQtdRec	:= 0

aProdProc	:= {}

dbSelectArea("QRY")
dbGoTop()
While !Eof()
	nQtdRec ++
	dbSkip()
Enddo
ProcRegua(nQtdRec)

dbGoTop()
While !Eof()
	IncProc("Processando...")
	If QRY->ZPC_STPC == "L"
		dbSkip()
		Loop
	Endif

	nPos 	:= Ascan(aProdProc,Substr(QRY->ZPC_CITM,1,15))
	If nPos == 0
		//Apagar os registros no SC1 que estใo com o campo C1_TPOP = "P"
		cQuery := "SELECT * FROM "+RetSqlName('SC1')+" "
		cQuery += "WHERE "
		cQuery += "   C1_FILIAL  = '"+xFilial('SC1')+"' AND "
		cQuery += "   C1_PRODUTO = '"+Substr(QRY->ZPC_CITM,1,15)+"' AND "
		cQuery += "   C1_TPOP = 'P' AND "
		cQuery += "   D_E_L_E_T_ = ' '"
		If Select("TMP") <> 0
			TMP->(dbCloseArea())
		Endif
		TcQuery cQuery NEW Alias "TMP"
		dbSelectArea("TMP")
		dbGotop()
		If !Eof()
			While !Eof()
				arraycab := {}
				aadd(arraycab,{"C1_NUM",TMP->C1_NUM,NIL})
				arrayitens := {}
				aadd(arrayitens,{{"C1_NUM",TMP->C1_NUM,NIL},{"C1_ITEM",TMP->C1_ITEM,NIL}} )
				mata110(arraycab,arrayitens,5)  //Exclusใo da Solicita็ใo de Compras
				dbSelectArea("TMP")
				dbSkip()
			Enddo
		Endif
		aAdd(aProdProc,Substr(QRY->ZPC_CITM,1,15))
	Endif
	cFornec		:= Substr(QRY->ZPC_NFAN,1,6)
	cLoja		:= Substr(QRY->ZPC_NFAN,8,2)
	IncProc()
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+Substr(QRY->ZPC_CITM,1,15))
	IF !Eof()
		lContrato	:= IF(SB1->B1_CONTRAT=="S",.T.,.F.)
	Else
		lContrato	:= .F.
	Endif
	
	If nPos == 0
		IF lContrato
			//Verificar se tem AE em Aberto e Excluir (Nใo excluir as AE's parcialmente atendidas)
			cQuery := "SELECT * FROM "+RetSqlName('SC7')+" "
			cQuery += "WHERE "
			cQuery += "   C7_FILIAL  = '"+xFilial('SC7')+"' AND "
			cQuery += "   C7_PRODUTO = '"+Substr(QRY->ZPC_CITM,1,15)+"' AND "
			cQuery += "   C7_QUANT - C7_QUJE > 0 AND C7_QUJE <> 0 AND "
			cQuery += "   C7_FORNECE = '"+cFornec+"' AND "
			cQuery += "   C7_LOJA    = '"+cLoja+"' AND "
			cQuery += "   D_E_L_E_T_ = ' '"
			If Select("TMP") <> 0
				TMP->(dbCloseArea())
			Endif
			TcQuery cQuery NEW Alias "TMP"
			dbSelectArea("TMP")
			dbGotop()
			If !Eof()
				While !Eof()
					arraycab := {}
					aadd(arraycab,{"C7_NUM",TMP->C7_NUM,NIL})
					arrayitens := {}
					aadd(arrayitens,{{"C7_NUM",TMP->C7_NUM,NIL},{"C7_ITEM",TMP->C7_ITEM,NIL}} )
					mata120(2,arraycab,arrayitens,5)
					dbSelectArea("TMP")
					dbSkip()
				Enddo
			Endif
		Endif
	Endif
	
	dbSelectArea("SA5")     
	dbsetOrder(1)
	dbSeek(xFilial("SA5")+cFornec+cLoja+Substr(QRY->ZPC_CITM,1,15))   
	If !Eof()                                                         
	    DbSelectArea("AIA")
		dbsetOrder(1)
	    dbSeek(xFilial("AIA")+cFornec+cLoja+SA5->A5_CODTAB)   	    
	    IF !Eof()
		   cCondica	:= AIA->AIA_CONDPG
	      Else
		   cCondica	:= ""
     	Endif
     Else
		dbSelectArea("SA2")   
		dbsetOrder(1)
		dbSeek(xFilial("SA2")+cFornec+cLoja)
		IF !Eof()
			cCondica	:= SA2->A2_COND
		Else
			cCondica	:= ""
		Endif
	Endif
	
	If !lContrato //Nใo tem Contrato , Incluir Solicita็ใo de Compra SC1
		dbSelectArea("QRY")
		cPedido	:= QRY->ZPC_NUPM
		nNumIte	:= 1
		cSCAtu := ""
		//GetSxENum("SC1","C1_NUM")
		//ConfirmSX8()
		aCab:= {{"C1_NUM"    ,cSCAtu              	,NIL},;
		{"C1_SOLICIT",GetMv("MV_SOLIDRU")	,NIL},;
		{"C1_UNIDREQ",""            	  	,NIL},;
		{"C1_CODCOMP",""                	,NIL},;
		{"C1_EMISSAO",dDataBase            	,NIL}}
		aItem  := {}
		dbSelectArea("SB1")
		dbsetOrder(1)
		dbSeek(xFilial("SB1")+Substr(QRY->ZPC_CITM,1,15))
		dbSelectArea("QRY")
		cProduto	:= Substr(QRY->ZPC_CITM,1,15)
		cDescricao	:= SB1->B1_DESC
		nQuant		:= QRY->ZPC_QTOR
		dData		:= QRY->ZPC_DTRC
		cItem		:= StrZero(nNumIte,4)
		Aadd(aItem, {{"C1_ITEM"    ,cItem               				,NIL},;
		{"C1_PRODUTO" ,cProduto     						,NIL},;
		{"C1_DESCRI"  ,cDescricao  				 		,NIL},;
		{"C1_QUANT"   ,nQuant              				,NIL},;
		{"C1_TPOP"    ,"P"              				,NIL},;
		{"C1_DATPRF"  ,dData                             	,NIL},;
		{"C1_OBS"     ,"Incluido pela Rotina Automatica"   ,NIL}})
		nNumIte ++
		lMSErroAuto := .F.
		lMSHelpAuto := .T.
		MSExecAuto({|x,y,z| mata110(x,y,z)},aCab,aItem,3) //Inclui SC
		If lMsErroAuto
			DisarmTransaction()
			IF nxOpcao == 3
				MostraErro()
				IF !MsgYesNo("Continua o Processamento ? ")
					Return
				Endif
			Endif
			dbSelectArea("ZPC")
			dbGoto(QRY->ZPC_NUMREG)
			Reclock("ZPC",.F.)
			ZPC->ZPC_STPR	:= "E"
			ZPC->(MsUnlock())
		Else
			dbSelectArea("ZPC")
			dbGoto(QRY->ZPC_NUMREG)
			Reclock("ZPC",.F.)
			ZPC->ZPC_STPR	:= "P"
			ZPC->(MsUnlock())
		EndIf
	Else // Incluir um Pedido de Compras (SC7) AE
		dbSelectArea("QRY")
		cPedido	:= QRY->ZPC_NUPM
	    cContra	:= Substr(QRY->ZPC_NUPM,1,6)
	    cItCont := Substr(QRY->ZPC_NUPM,7,4)
	    dbselectArea("SC3")
	    dbSetOrder(1)
	    dbseek(xFilial("SC3")+cContra+cItCont)
	    If !Eof()
	    	nPreUnit	:= SC3->C3_PRECO
	    Else
	    	nPreUnit	:= 0
	    Endif
		nNumIte	:= 1
		cSCAtu := "" //GetSxENum("SC1","C1_NUM")
		//   	ConfirmSX8()
		aCab:= {{"C7_NUM"   		,cSCAtu            	,NIL},;
				{"C7_EMISSAO"		,dDataBase         	,NIL},;
				{"C7_FORNECE"		,cFornec			,NIL},;
				{"C7_LOJA"			,cLoja            	,NIL},;
				{"C7_CONTATO"		,""	            	,NIL},;
				{"C7_COND"			,cCondica          	,NIL},;
				{"C7_FILENT"		,cFilAnt           	,NIL}}
		aItem  := {}
		dbSelectArea("SB1")
		dbsetOrder(1)
		dbSeek(xFilial("SB1")+Substr(QRY->ZPC_CITM,1,15))
		dbSelectArea("QRY")
		cProduto	:= Substr(QRY->ZPC_CITM,1,15)
		cDescricao	:= SB1->B1_DESC
		nQuant		:= QRY->ZPC_QTOR
		dData		:= QRY->ZPC_DTRC
		cItem		:= StrZero(nNumIte,4)
		aAdd( aItem, {{"C7_ITEM"    ,cItem               				,NIL},;
		{"C7_PRODUTO" ,cProduto     						,NIL},;
		{"C7_DESCRI"  ,cDescricao  				 		,NIL},;
		{"C7_QUANT"   ,nQuant              				,NIL},;
		{"C7_NUMSC"   ,cContra  				 		,NIL},;
		{"C7_ITEMSC"  ,cItCont              				,NIL},;
		{"C7_PRECO"   ,nPreUnit              				,NIL},;
		{"C7_DATPRF"  ,dData                             	,NIL},;
		{"C7_OBS"     ,"Incluido pela Rotina Automatica"   ,NIL}})
		
		lMSErroAuto := .F.
		lMSHelpAuto := .T.
		MSExecAuto({|v,x,y,z| mata120(v,x,y,z)},2,aCab,aItem,3) //Inclui AE
		If lMsErroAuto
			DisarmTransaction()
			If nxOpcao == 3
				MOSTRAERRO()
				IF !MsgYesNo("Continua o Processamento ? ")
					Return
				Endif
			Endif
			dbSelectArea("ZPC")
			dbGoto(QRY->ZPC_NUMREG)
			Reclock("ZPC",.F.)
			ZPC->ZPC_STPR	:= "E"
			ZPC->(MsUnlock())
		Else
			dbSelectArea("ZPC")
			dbGoto(QRY->ZPC_NUMREG)
			Reclock("ZPC",.F.)
			ZPC->ZPC_STPR	:= "P"
			ZPC->(MsUnlock())
		EndIf
	Endif
	dbSelectArea("QRY")
	dbSkip()
Enddo
oDlgx:End()
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ALTESC7  บAutor  ณ Mauro Y. Yokota    บ Data ณ  02/06/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Altera็ao na Programacao da Data de Entrega                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Linter                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

User Function ALTESC7()
Local nQtdRec	:= 0
Local aCab 		:= {}
Local aItem		:= {} 
Local nOpc		:= 4 

// Fazer a rotina para excluir e inclui o Pedido de compras.
dbSelectArea("QRY")
dbGoTop()
While !Eof()
	nQtdRec ++
	dbSkip()
Enddo
ProcRegua(nQtdRec)
dbGoTop()
While !Eof()
	IncProc("Processando ...")
	If QRY->ZPC_STPC == "P"
		dbSkip()
		Loop
	Endif
	If Substr(QRY->ZPC_NUPM,1,3) == "CF:"
		cContra	:= Substr(QRY->ZPC_NUPM,04,6)
		cPedido	:= Substr(QRY->ZPC_NUPM,10,6)
		cItem	:= Substr(QRY->ZPC_NUPM,16,4)
		nFuncao := 2
	Else
		cPedido	:= Substr(QRY->ZPC_NUPM,01,6)
		cItem	:= Substr(QRY->ZPC_NUPM,07,4)
		nFuncao := 1
	Endif
	dbSelectArea("SC7")
	dbSetorder(1)
	dbSeek(xFilial("SC7")+cPedido+cItem)

	If !Eof() .and. SC7->C7_QUJE == 0
		
		aCab:= {{"C7_NUM"   	 	,C7_NUM              	,NIL},;
				{"C7_EMISSAO"		,C7_EMISSAO         	,NIL},;
				{"C7_FORNECE"		,C7_FORNECE				,NIL},;
				{"C7_LOJA"			,C7_LOJA            	,NIL},;
				{"C7_CONTATO"		,C7_CONTATO            	,NIL},;
				{"C7_TIPO"			,C7_TIPO            	,NIL},;
				{"C7_COND"			,C7_COND            	,NIL},;
				{"C7_MOEDA"			,C7_MOEDA            	,NIL},;
				{"C7_TXMOEDA"		,C7_TXMOEDA            	,NIL},;
				{"C7_FILENT"		,C7_FILENT            	,NIL}}
		aItem  := {}
		Aadd(aItem, {	{"C7_NUM"    	,C7_NUM               					,NIL},;
						{"C7_ITEM"    	,C7_ITEM               					,NIL},;
						{"C7_PRODUTO" 	,C7_PRODUTO     						,NIL},;
						{"C7_QUANT"   	,C7_QUANT				 				,NIL},;
						{"C7_PRECO"   	,C7_PRECO 								,NIL},;
						{"C7_TOTAL"   	,C7_TOTAL								,NIL},;
						{"C7_NUMSC"   	,C7_NUMSC  						 		,NIL},;
						{"C7_ITEMSC"  	,C7_ITEMSC	              				,NIL},;
						{"C7_DATPRF"  	,C7_DATPRF		                       	,NIL}})
		nQtdent		:= C7_QUJE
		cProduto	:= C7_PRODUTO
		nPreco		:= C7_PRECO
		cNumSC		:= C7_NUMSC
		cItemSC		:= C7_ITEMSC
		
		lMSErroAuto := .F.
		lMSHelpAuto := .T.
		MSExecAuto({|v,x,y,z| mata120(v,x,y,z)},nFuncao,aCab,aItem,5,.T.) //Excluir
		If lMsErroAuto
			DisarmTransaction()
			If nxOpcao == 3
				MOSTRAERRO()
				IF !MsgYesNo("Continua o Processamento ? ")
					Return
				Endif
			Endif
			dbSelectArea("ZPC")
			dbGoto(QRY->ZPC_NUMREG)
			Reclock("ZPC",.F.)
			ZPC->ZPC_STPR	:= "E"
			ZPC->(MsUnlock())
		Else
			dbSelectArea("ZPC")
			dbGoto(QRY->ZPC_NUMREG)
			Reclock("ZPC",.F.)
			ZPC->ZPC_STPR	:= "P"
			ZPC->(MsUnlock())
		EndIf

		IF QRY->ZPC_QTOR != 0
			aItem	:= {}
			Aadd(aItem, {	{"C7_ITEM"    	,cItem        					,NIL},;
							{"C7_PRODUTO" 	,cProduto    					,NIL},;
							{"C7_QUANT"   	,(QRY->ZPC_QTOR+nQtdEnt) 		,NIL},;
							{"C7_PRECO"   	,nPreco 						,NIL},;
							{"C7_TOTAL"   	,(QRY->ZPC_QTOR+nQtdEnt)*nPreco	,NIL},;
							{"C7_QUJE"   	,nQtdEnt		  				,NIL},;
							{"C7_NUMSC"   	,cNumSC  				 		,NIL},;
							{"C7_ITEMSC"  	,cItemSC	            		,NIL},;
							{"C7_DATPRF"  	,QRY->ZPC_DTRC                 	,NIL}})
	
			lMSErroAuto := .F.
			lMSHelpAuto := .T.
			MSExecAuto({|v,x,y,z| mata120(v,x,y,z)},nFuncao,aCab,aItem,3,.T.) //Incluir
	
			If lMsErroAuto
				DisarmTransaction()
				If nxOpcao == 3
					MOSTRAERRO()
					IF !MsgYesNo("Continua o Processamento ? ")
						Return
					Endif
				Endif
				dbSelectArea("ZPC")
				dbGoto(QRY->ZPC_NUMREG)
				Reclock("ZPC",.F.)
				ZPC->ZPC_STPR	:= "E"
				ZPC->(MsUnlock())
			Else
				dbSelectArea("ZPC")
				dbGoto(QRY->ZPC_NUMREG)
				Reclock("ZPC",.F.)
				ZPC->ZPC_STPR	:= "P"
				ZPC->(MsUnlock())
			EndIf
		Endif
	Endif
	dbSelectArea("QRY")
    dbSkip()
 Enddo
 oDlgx:End()
 Return      
 
Static Function C(nTam)
Local nHRes	:=	oMainWnd:nClientWidth	//Resolucao horizontal do monitor      
	Do Case                                                                         
		Case nHRes == 640	//Resolucao 640x480                                         
			nTam *= 0.5                                                             
		Case nHRes >= 770 .and. nHRes <= 810 //Resolucao 800x600                                         
			nTam *= 0.625                                                                  
		Case nHRes >= 811 .and. nHRes <= 1010 //Resolucao 1024x768                               
			nTam *= 0.750
		OtherWise			//Resolucao acima de 1024x768                                    
			nTam *= 1         
	EndCase                                                                         
Return Int(nTam)