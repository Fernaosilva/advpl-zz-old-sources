// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º   4    º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼
#Include "Protheus.ch"
#Include "VEICA660.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEICA660 ³ Autor ³ Andre Luis Almeida    ³ Data ³ 08/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cadastro de Seguros                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEICA660()
Private cCadastro := STR0001 // Cadastro de Seguros
Private aMemos    := {{"VQ8_OBSMEM","VQ8_OBSERV"}} // Memo Observacao 
Private aMemoA    := {{"VQ8_OBSMEA","VQ8_OBSERA"}} // Memo Alteracoes
Private aNewBut   := {}
Private aCpoAlt   := {}
// Campos a terem historico de Alteracoes //
aAdd(aCpoAlt,{"VQ8_STATUS",})
aAdd(aCpoAlt,{"VQ8_DATALT",})
//
AADD(aNewBut, {STR0003,"VCA660IMP()",0,2} ) // Impressão Seguros
MV_PAR01 := "" // Compatibilizacao da consulta VX3 (modelo do veiculo)
DbSelectArea("VQ8")
axCadastro("VQ8",cCadastro,"VCA660EXC()",,aNewBut,{ || VCA660INI() },{ || VCA660INI() },{ || VCA660DEP() })
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCA660VLD³ Autor ³ Andre Luis Almeida    ³ Data ³ 08/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacoes nos campos VQ8                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCA660VLD()
Local lRet := .t.
If ReadVar() == "M->VQ8_CODMAR"
	If !Empty(M->VQ8_CODMAR)
		lRet := FG_Seek("VE1","M->VQ8_CODMAR",1,.f.)
		MV_PAR01 := M->VQ8_CODMAR // Compatibilizacao da consulta VX3 (modelo do veiculo)
	EndIf
	M->VQ8_MODVEI := space(30)
ElseIf ReadVar() $ "M->VQ8_VALTOT/M->VQ8_QTDPAR"
	M->VQ8_VALPAR := ( M->VQ8_VALTOT / M->VQ8_QTDPAR )
	M->VQ8_COMTOT := ( ( M->VQ8_PERCOM / 100 ) * M->VQ8_VALTOT )
	M->VQ8_VALPCM := ( M->VQ8_COMTOT / M->VQ8_QTDPCM )
	M->VQ8_SALDO  := M->VQ8_COMTOT
ElseIf ReadVar() $ "M->VQ8_COMTOT/M->VQ8_PERCOM/M->VQ8_QTDPCM"
	If ReadVar() == "M->VQ8_COMTOT"
		M->VQ8_PERCOM := ( ( M->VQ8_COMTOT / M->VQ8_VALTOT ) * 100 )
	ElseIf ReadVar() == "M->VQ8_PERCOM"
		M->VQ8_COMTOT := ( ( M->VQ8_PERCOM / 100 ) * M->VQ8_VALTOT )
	EndIf
	M->VQ8_VALPCM := ( M->VQ8_COMTOT / M->VQ8_QTDPCM )
	M->VQ8_SALDO  := M->VQ8_COMTOT
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCA660INI³ Autor ³ Andre Luis Almeida    ³ Data ³ 08/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Inicializador executado antes de montar a tela VQ8         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCA660INI()
Local lRet := .t.
Local ni   := 0
If Altera
	For ni := 1 to len(aCpoAlt)
		aCpoAlt[ni,2] := &("VQ8->"+aCpoAlt[ni,1])
	Next
EndIf
If !Inclui
	MV_PAR01 := VQ8->VQ8_CODMAR // Compatibilizacao da consulta VX3 (modelo do veiculo)
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCA660DEP³ Autor ³ Andre Luis Almeida    ³ Data ³ 08/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Gravacoes APOS OK da tela VQ8                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCA660DEP()
Local ni     := 0
Local lAlt   := .f.
Local cAnt   := ""
Local cDep   := ""
Local cQuery := ""
If Inclui .or. Altera
	//
	MSMM(VQ8->VQ8_OBSMEM,TamSx3("VQ8_OBSERV")[1],,&(aMemos[1][2]),1,,,"VQ8","VQ8_OBSMEM")
	If Altera
		M->VQ8_OBSERA += left(UPPER(UsrRetName(__CUSERID)),15)+" - "+STR0004+" "+Transform(dDataBase,"@D")+" "+STR0005+" "+left(Time(),5)+"h"+CHR(13)+CHR(10) // Alteracoes: / as
		For ni := 1 to len(aCpoAlt)
			If aCpoAlt[ni,2] <> &("M->"+aCpoAlt[ni,1])
				SX3->(DbSetOrder(2))
				SX3->(DbSeek(aCpoAlt[ni,1]))
				If SX3->X3_TIPO $ "D/N"
					cAnt := Transform(aCpoAlt[ni,2],VQ8->(X3PICTURE(aCpoAlt[ni,1])))
					cDep := Transform(&("M->"+aCpoAlt[ni,1]),VQ8->(X3PICTURE(aCpoAlt[ni,1])))
				Else
					If !Empty(SX3->X3_CBOX)
						cAnt := X3CBOXDESC(aCpoAlt[ni,1],aCpoAlt[ni,2])
						cDep := X3CBOXDESC(aCpoAlt[ni,1],&("M->"+aCpoAlt[ni,1]))
					Else
						cAnt := aCpoAlt[ni,2]
						cDep := &("M->"+aCpoAlt[ni,1])
					EndIf
				EndIf			
				lAlt := .t.
				M->VQ8_OBSERA += AllTrim(RetTitle(aCpoAlt[ni,1]))+" - "+STR0006+" "+cAnt+" - "+STR0007+" "+cDep+CHR(13)+CHR(10) // De: / Para:
			EndIf
		Next
		M->VQ8_OBSERA += repl("_",47)+CHR(13)+CHR(10)
		If lAlt
			MSMM(VQ8->VQ8_OBSMEA,TamSx3("VQ8_OBSERA")[1],,&(aMemoA[1][2]),1,,,"VQ8","VQ8_OBSMEA")
		EndIf
	EndIf
	//
	cQuery := "SELECT SUM(VQ9.VQ9_VALCOM) FROM "+RetSQLName("VQ9")+" VQ9 WHERE VQ9.VQ9_FILIAL='"+xFilial("VQ9")+"' AND "
	cQuery += "VQ9.VQ9_TIPO='3' AND VQ9.VQ9_CODIGO='"+VQ8->VQ8_CODIGO+"' AND VQ9.VQ9_NUMNFI<>' ' AND VQ9.D_E_L_E_T_=' ' "
	//
	RecLock("VQ8",.f.)
	VQ8->VQ8_SALDO := VQ8->VQ8_COMTOT - FM_SQL(cQuery)
	MsUnLock()
	//
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCA660IMP³ Autor ³ Andre Luis Almeida    ³ Data ³ 08/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressao VQ8                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCA660IMP()
Local aParamBox := {}
Local aRet      := {}
Local cQuery    := ""
Local cSQLAlias := "SQLVQ8"
Local cSQLAlAux := "SQLVQ9"
Local cImp      := ""
Local nTot      := 0
Local nCom      := 0
Local nSal      := 0
Local aIndica   := X3CBOXAVET("VQ8_STATUS","0")
Local aStatus   := {"0="+STR0008,"1="+STR0009,"2="+STR0010,"3="+STR0011,"4="+STR0012}
Local aSinAna   := {"1="+STR0013,"2="+STR0014,"3="+STR0015}
Private cDesc1  := ""
Private cDesc2  := ""
Private cDesc3  := ""
Private tamanho := "G"
Private limite  := 220
Private cString := "VQ8"
Private titulo  := cCadastro
Private cabec1  := ""
Private cabec2  := ""
Private aReturn := {"",1,"",1,2,1,"",1}  
Private nomeprog:= "VEICA660"
Private nLastKey:= 0
DbSelectArea("VQ8") 
AADD(aParamBox,{1,STR0016,(dDataBase-day(dDataBase)+1),"@D","","","",50,.t.}) // Dt.Inicial Venda
AADD(aParamBox,{1,STR0017,dDataBase                    ,"@D","","","",50,.t.}) // Dt.Final Venda
AADD(aParamBox,{1,STR0018,space(TamSx3("VCG_CORRET")[1]),"@!","Empty(MV_PAR03).or.FG_Seek('VCG','MV_PAR03',1,.f.)"                  ,"VCG","",50,.f.}) // Seguradora
AADD(aParamBox,{1,STR0019,space(TamSx3("A3_COD")[1])    ,"@!","Empty(MV_PAR04).or.FG_Seek('SA3','MV_PAR04',1,.f.)"                  ,"SA3","",60,.f.}) // Vendedor
AADD(aParamBox,{1,STR0020,space(TamSx3("A1_COD")[1])    ,"@!","Empty(MV_PAR05).or.FG_Seek('SA1','MV_PAR05+Alltrim(MV_PAR06)',1,.f.)","SA1","",60,.f.}) // Cliente
AADD(aParamBox,{1,STR0021,space(TamSx3("A1_LOJA")[1])   ,"@!","Empty(MV_PAR06).or.FG_Seek('SA1','MV_PAR05+MV_PAR06',1,.f.)"         ,""   ,"",20,.f.}) // Loja
AADD(aParamBox,{2,STR0022,"1",aIndica, 80,"",.t.}) // Indicador
AADD(aParamBox,{2,STR0023,"0",aStatus,100,"",.t.}) // Status
AADD(aParamBox,{2,STR0024,"2",aSinAna, 60,"",.t.}) // Tipo
If ParamBox(aParamBox,STR0025,@aRet,,,,,,,,.f.) // Parametros
	nomeprog := SetPrint(cString,nomeprog,nil,titulo,cDesc1,cDesc2,cDesc3,.F.,,,tamanho)
	If nLastKey == 27
		Return
	EndIf     
	SetDefault(aReturn,cString)
	nLin  := 60
	m_pag := 1
	Set Printer to &nomeprog
	Set Printer On
	Set Device  to Printer
	//
	cabec1 := STR0026 // Cliente                          Seguradora/Apolice     Data Venda   Indicador       Vendedor                  Total Venda  %Comis   Vlr.Comissão          Saldo
	//
	cQuery := "SELECT VQ8.VQ8_CODIGO , VQ8.VQ8_CODCLI , VQ8.VQ8_LOJCLI , VQ8.VQ8_APOLIC , VQ8.VQ8_SEGURA , VQ8.VQ8_DATVIG , VQ8.VQ8_STATUS , VQ8.VQ8_CODVEN , VQ8.VQ8_VALTOT , VQ8.VQ8_PERCOM , VQ8.VQ8_COMTOT , VQ8.VQ8_SALDO , SA1.A1_NOME , SA3.A3_NOME "
	cQuery += "FROM "+RetSQLName("VQ8")+" VQ8 "
	cQuery += "LEFT JOIN "+RetSQLName("SA1")+" SA1 ON ( SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD=VQ8.VQ8_CODCLI AND SA1.A1_LOJA=VQ8.VQ8_LOJCLI AND SA1.D_E_L_E_T_=' ' ) "
	cQuery += "LEFT JOIN "+RetSQLName("SA3")+" SA3 ON ( SA3.A3_FILIAL='"+xFilial("SA3")+"' AND SA3.A3_COD=VQ8.VQ8_CODVEN AND SA3.D_E_L_E_T_=' ' ) "
	cQuery += "WHERE VQ8.VQ8_FILIAL='"+xFilial("VQ8")+"' AND "
	cQuery += "VQ8.VQ8_DATVIG>='"+dtos(aRet[1])+"' AND VQ8.VQ8_DATVIG<='"+dtos(aRet[2])+"' AND "
	cQuery += "VQ8.VQ8_STATUS='"+aRet[7]+"' AND "
	If !Empty(aRet[3])
		cQuery += "VQ8.VQ8_SEGURA='"+aRet[3]+"' AND "
	EndIf
	If !Empty(aRet[4])
		cQuery += "VQ8.VQ8_CODVEN='"+aRet[4]+"' AND "
	EndIf
	If !Empty(aRet[5])
		cQuery += "VQ8.VQ8_CODCLI='"+aRet[5]+"' AND VQ8.VQ8_LOJCLI='"+aRet[6]+"' AND "
	EndIf
	If aRet[8] <> "0"
		If aRet[8] == "1" // 1=Recebido (Integral + Parcial)
			cQuery += "( VQ8.VQ8_SALDO=0 OR VQ8.VQ8_COMTOT<>VQ8.VQ8_SALDO ) AND "
		ElseIf aRet[8] == "2" // 2=Recebido Integral
			cQuery += "VQ8.VQ8_SALDO=0 AND "
		ElseIf aRet[8] == "1" // 3=Recebido Parcial
			cQuery += "VQ8.VQ8_SALDO<>0 AND VQ8.VQ8_COMTOT<>VQ8.VQ8_SALDO AND "
		ElseIf aRet[8] == "4" // 4=A Receber
			cQuery += "VQ8.VQ8_SALDO<>0 AND "
		EndIf
	EndIf
	cQuery += "VQ8.D_E_L_E_T_=' '"
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlias, .F., .T. )
	While !(cSQLAlias)->(Eof())
		If nLin >= 55
			nLin := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15) + 1
		EndIf
		//
		nTot += (cSQLAlias)->( VQ8_VALTOT )
		nCom += (cSQLAlias)->( VQ8_COMTOT )
		nSal += (cSQLAlias)->( VQ8_SALDO )
		//
		If aRet[9] <> "1" // 2=Sintetico ou 3=Analitico
			cImp := left((cSQLAlias)->( VQ8_CODCLI )+"-"+(cSQLAlias)->( VQ8_LOJCLI )+" "+(cSQLAlias)->( A1_NOME )+space(32),32)+" "
			cImp += left((cSQLAlias)->( VQ8_SEGURA )+" "+(cSQLAlias)->( VQ8_APOLIC )+space(22),22)+" "
			cImp += left(Transform(stod((cSQLAlias)->( VQ8_DATVIG )),"@D")+space(12),12)+" "
			cImp += left(X3CBOXDESC("VQ8_STATUS",(cSQLAlias)->( VQ8_STATUS ))+space(15),15)+" "
			cImp += left((cSQLAlias)->( VQ8_CODVEN )+"-"+(cSQLAlias)->( A3_NOME )+space(22),22)+" "
			cImp += Transform((cSQLAlias)->( VQ8_VALTOT ),"@E 999,999,999.99")+" "
			cImp += Transform((cSQLAlias)->( VQ8_PERCOM ),"@E 99.9999")+" "
			cImp += Transform((cSQLAlias)->( VQ8_COMTOT ),"@E 999,999,999.99")+" "
			cImp += Transform((cSQLAlias)->( VQ8_SALDO ),"@E 999,999,999.99")
			@ nLin++, 00 PSAY left(cImp+space(220),220)
			If aRet[9] == "3" // 3=Analitico
				cImp := right(space(95)+STR0027+" ",95) // Parcelas: 
				cQuery := "SELECT VQ9.VQ9_NUMPAR , VQ9.VQ9_DATVEN , VQ9.VQ9_VALCOM , VQ9.VQ9_NUMNFI , VQ9.VQ9_SERNFI "
				cQuery += "FROM "+RetSQLName("VQ9")+" VQ9 WHERE VQ9.VQ9_FILIAL='"+xFilial("VQ9")+"' AND "
				cQuery += "VQ9.VQ9_TIPO='3' AND VQ9.VQ9_CODIGO='"+(cSQLAlias)->( VQ8_CODIGO )+"' AND VQ9.D_E_L_E_T_=' ' ORDER BY VQ9.VQ9_NUMPAR"
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cSQLAlAux, .F., .T. )
				While !(cSQLAlAux)->(Eof())
					If nLin >= 55
						nLin := cabec(titulo,cabec1,cabec2,nomeprog,tamanho,15) + 1
					EndIf
					cImp += Transform((cSQLAlAux)->( VQ9_NUMPAR ),"@R 999/999")+" "+left(Transform(stod((cSQLAlAux)->( VQ9_DATVEN )),"@D")+space(12),12)+space(16)+Transform((cSQLAlAux)->( VQ9_VALCOM ),"@E 999,999,999.99")+" "+IIf(!Empty((cSQLAlAux)->( VQ9_NUMNFI )),STR0030+" "+(cSQLAlAux)->( VQ9_NUMNFI )+"-"+(cSQLAlAux)->( VQ9_SERNFI ),"")
					@ nLin++, 00 PSAY left(cImp+space(220),220)
					cImp := right(space(95),95)
					(cSQLAlAux)->(dbSkip())
				EndDo
				(cSQLAlAux)->(dbCloseArea())
				nLin++
			EndIf
		EndIf
		//
		(cSQLAlias)->(dbSkip())
	EndDo
	(cSQLAlias)->(dbCloseArea())
	If nTot > 0
		nLin++
		@ nLin++, 00 PSAY left(STR0028+space(108),108)+Transform(nTot,"@E 999,999,999.99")+"         "+Transform(nCom,"@E 999,999,999.99")+" "+Transform(nSal,"@E 999,999,999.99")
	EndIf
	DbSelectArea("VQ8") 
	Set Printer to
	Set Device to Screen
	If aReturn[5] == 1
		OurSpool( nomeprog )
	EndIf
	MS_Flush()
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VCA660EXC³ Autor ³ Andre Luis Almeida    ³ Data ³ 08/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validacao no Excluir VQ8                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VCA660EXC()
Local lRet := .t.
If VQ8->VQ8_GEROUP <> "0"
	MsgStop(STR0029,STR0002) // Impossivel EXCLUIR o Seguro, ja existe NF gerada para uma ou mais parcelas. / Atencao
	lRet := .f.
EndIf
Return(lRet)