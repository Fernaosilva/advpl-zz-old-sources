#xcommand DEFAULT <uVar1> := <uVal1> ;
      [, <uVarN> := <uValN> ] => ;
    <uVar1> := If( <uVar1> == nil, <uVal1>, <uVar1> ) ;;
   [ <uVarN> := If( <uVarN> == nil, <uValN>, <uVarN> ); ]

#Include "RWMAKE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCYINVA06  บAutor  ณMauricio Canalle    บ Data ณ  26/02/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCopia de estrutura de imoveis entre empresas                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP7 - Cia City                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function CYINVA06(cAlias,nReg,nOpcx)

Local cArquivo := Space(50)
Local lCont    := .F.
Local cCodigo  := ""
Local nTam     := 0

Default cAlias := "LE8"
Default nReg   := 1
Default nOpcx  := 8

If !MsgYesNo("Esta rotina ira "+Iif(nOpcx==8,"importar","exportar")+" um lote. Deseja prosseguir?")
	Return
EndIf

DEFINE MSDIALOG oDlg TITLE "Exportar / Importar empreendimentos." FROM 000,000 TO 80,450 PIXEL
oSay1 := IW_Say(005,002,"Caminho",,,,,)
oGet1 := IW_Edit(004,030,cArquivo,"@!",150,10,,,,,,{|x| Iif(PCount()>0,cArquivo := x,cArquivo)} )
oBmt1 := SButton():New(003,__DlgWidth(oDlg)-33, 14, {|| cArquivo := cGetFile("Dados |*.DBF|","Escolha o diret๓rio e a mascara ou arquivo.",0,"C:\",.T.) },,)
oBmt2 := SButton():New(__DlgHeight(oDlg)-18,__DlgWidth(oDlg)-80, 2, {|| oDlg:End() },,)
oBmt3 := SButton():New(__DlgHeight(oDlg)-18,__DlgWidth(oDlg)-140, 1, {|| lCont := .T., oDlg:End() },,)

ACTIVATE MSDIALOG oDlg CENTERED

cArquivo := AllTrim(cArquivo)

If !lCont
	Return
EndIf

LE8->(DbGoTo(nReg))
cCodigo := AllTrim(LE8->LE8_COD)
nTam    := Len(cCodigo)

If nOpcx == 7
//	SqlCopy(cArquivo,"LEFT(LE8_COD,"+Str(nTam,1)+") = '"+cCodigo+"'",,"LE8")
	RpcClearEnv()
	MsgRun("Configurando ambiente...","Aguarde...",{|| RpcSetEnv("99","01"), })
Else

EndIf

Return

/*/
Template Function CYINVA06()

Local aArea := GetArea()
Local cPerg := "INVA06"

ChkTemplate("LOT")

ValidPerg(cPerg)
Pergunte(cPerg,.T.)

If MsgYesNo("Inicia copia do im๓vel "+Alltrim(LE8->LE8_COD)+" ?")
	If MV_PAR01 == Left(cNumEmp,2)
		MsgAlert("A copia do im๓vel deve ser feita para outra empresa!")
	Else
		Le8Copiar()
	Endif
Endif

RestArea(aArea)
Return NIL
/*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCopiar    บAutor  ณMauricio Canalle    บ Data ณ  26/02/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCopia de estrutura de imoveis entre empresas                บฑฑ
ฑฑบ          ณAlterado por Carlos A. Gomes Jr. - Templates - 02/03/04     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function Le8Copiar()
Local cCond
Local cAlias  := "LE8"
Local cProd   := LE8->LE8_COD
Local aCampos := {}
Local a := 0

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(cAlias)

While !EOF() .And. (x3_arquivo == cAlias)
	If Alltrim(X3_Campo) <> "LE8_FILIAL"
		AADD(aCampos,{Alltrim(x3_campo),Alltrim(x3_tipo),x3_tamanho,x3_decimal})
	EndIf
	SX3->(dbSkip())
End

If MV_PAR03 == 1 // Toda a estrutura
	cCond := "Substr(LE8->LE8_COD,1,1) == Substr(cProd,1,1)"
Else
	cCond := "LE8->LE8_COD == cProd"
Endif

DbSelectArea("LE8")                // Garantia que o arquivo esta na ordem de produto
DbSetOrder(1)                      // e posicionado no produto escolhido
DbSeek( xFilial("LE8") + cProd )

While !LE8->(Eof()) .and. xFilial("LE8") == LE8->LE8_FILIAL .and. &(cCond)
	GrvProd()
	LE8->(DbSkip())
End
Return NIL*/


/*Static Function GrvProd()
Local aArea := GetArea(), nReg := 0, cPict, _nPartic := 100, _lTemPart := .T.
Local _i := 0

// Busca a participacao na menor unidade
If Len(Alltrim(LE8->LE8_COD)) == Len(LE8->LE8_COD)  // menor unidade
	If !Empty(LE8->LE8_PARTRE)
		LE7->(DbSetOrder(1))
		If LE7->(DbSeek(xFilial("LE7")+LE8->LE8_PARTRE))
			_lTemPart := .F.
			While !LE7->(Eof()) .and. LE7->LE7_GRUPO == LE8->LE8_PARTRE
				If LE7->LE7_EMPRES == MV_PAR01 .and. LE7->LE7_EMPFIL == MV_PAR02
					_nPartic := LE7->LE7_PARTIC
					_lTemPart := .T.
				Endif
				LE7->(DbSkip())
			End
		Else
			_lTemPart := .F.
		Endif
	Else
		_lTemPart := .F.
	Endif
Endif

// Nao tem participacao. A unidade nao e copiada para a empresa destino
If !_lTemPart
	RestArea(aArea)
	Return NIL
Endif

// Verifica se o imovel ja existe no destino
cQry := "SELECT LE8_COD"
cQry += " FROM "+"LE8"+MV_PAR01+"0"
cQry += " WHERE D_E_L_E_T_ <> '*' AND LE8_FILIAL = '"+MV_PAR02+"'"
cQry += " AND LE8_COD = '"+LE8->LE8_COD+"'"

cQry := ChangeQuery(cQry)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRB", .F., .T.)

If TRB->(EOF()) .AND. TRB->(BOF())  // Nao existe o imovel cadastrado
	// Pega o No. do ultimo recno
	TRB->(DbCloseArea())
	cQry := "SELECT MAX(R_E_C_N_O_) ULTREG"
	cQry += " FROM "+"LE8"+MV_PAR01+"0"
	cQry += " WHERE D_E_L_E_T_ <> '*'"

	cQry := ChangeQuery(cQry)
	dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRB", .F., .T.)
	nReg := TRB->ULTREG + 1  // Soma 1 no ultimo recno
	TRB->(DbCloseArea())
	
	// Insere o registro
	cQry := "INSERT INTO "+"LE8"+MV_PAR01+"0"
	cQry += " ( LE8_FILIAL, "
	
	For _i := 1 to Len(aCampos)    // Monta os campos que serao gravados baseado no SX3
		If Upper(Alltrim(aCampos[_i,1])) <> "LE8_OBSERV"  // rever gravacao do campo LONG RAW
			cQry += " "+aCampos[_i,1]+", "
		Endif
	Next
	
	cQry += " R_E_C_N_O_ ) "
	cQry += " VALUES ('"+MV_PAR02+"',"
	
	For _i := 1 to Len(aCampos)  // Monta o conteudo dos campos do LE8 para gravar
		If Upper(Alltrim(aCampos[_i,1])) <> "LE8_OBSERV"  // rever gravacao do campo LONG RAW
			If aCampos[_i,2] == "N"
				If aCampos[_i,4] > 0   // Tem decimal
					cPict := Replicate("9",((aCampos[_i,3]-aCampos[_i,4])-1))+"."+Replicate("9",aCampos[_i,4])
				Else
					cPict := Replicate("9",aCampos[_i,3])
				Endif
				
				If Upper(Alltrim(aCampos[_i,1])) == "LE8_CUSTO"
					cQry += " "+TRANSFORM(LE8->&(aCampos[_i,1])/(_nPartic/100),cPict)+", "
				Else
					cQry += " "+TRANSFORM(LE8->&(aCampos[_i,1]),cPict)+", "
				Endif
			Elseif aCampos[_i,2] == "D"
				cQry += " '"+DTOS(LE8->&(aCampos[_i,1]))+"', "
			Else
				cQry += " '"+LE8->&(aCampos[_i,1])+"', "
			Endif
		Endif
	Next
	
	cQry += " "+TRANSFORM(nReg,"9999999999")+" )"
	TCSQLExec(cQry)
	
	TCSQLEXEC("commit")
	LE8->(MsUnLock())
Else                               
	TRB->(DbCloseArea())
	MsgBox("Imovel "+Alltrim(LE8->LE8_COD)+" ja existe no cadastro. Verifique.","ATENCAO","ALERT")
Endif

RestArea(aArea)
Return NIL
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCYINVA06  บAutor  ณMauricio Canalle    บ Data ณ  03/02/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica็ใo do SX1.                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*Static Function ValidPerg(_cPerg)
Local aArea := GetArea(), aRegs := {}
Local j := 0
Local i := 0

DbSelectArea("SX1")
DbSetOrder(1)

AAdd(aRegs,{_cPerg,"01","Empresa Destino","Empresa Destino","Empresa Destino","mv_ch1","C",2,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","L29","","","",""})
AAdd(aRegs,{_cPerg,"02","Empreendimento Destino","Empreendimento Destino","Empreendimento Destino","mv_ch2","C",2,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","SM0","","","",""})
AAdd(aRegs,{_cPerg,"03","Toda estrutura","Toda Estrutura","Toda Estrutura","mv_ch3","N",1,0,0,"C","","mv_par03","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","","",""})

For i:=1 to Len(aRegs)
	If !dbSeek(_cPerg+aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			FieldPut(j,aRegs[i,j])
		Next
		MsUnlock()
		dbCommit()
	Endif
Next

RestArea(aArea)
Return Nil*/
