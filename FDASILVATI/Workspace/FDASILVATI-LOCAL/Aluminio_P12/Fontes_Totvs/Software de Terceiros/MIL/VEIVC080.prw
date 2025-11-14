// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 27     º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#Include "Protheus.ch"
#Include "VEIVC080.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ VEIVC080 ³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Consulta Negocios com Veiculos (VV9/VV0)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VEIVC080(cPAREmp,aPAREmp,cPARCom,nPARCom,dPARDtI,dPARDtF,cPARCod,cPARLoj,cPARNom)
//variaveis controle de janela
Local aObjects  := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
Local nTam      := 0
////////////////////////////////////////////////////////////////////////////////////////////
Local lDClik    := .f.
Local aFWArrFilAtu := FWArrFilAtu()
Private aSizeAut   := MsAdvSize(.F.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Private lMarcar := .f.
Private aVetEmp := {}
Private aEmpr   := {} // Filiais Consolidadas
Private cEmpr   := "" // Nome da Empresa
Private aNVei   := {} // VV9 / VV0 - ATENDIMENTOS
Private aGrp    := {} // Grupo Modelo
Private aGrpE   := {} // Especif do Grupo
Private aGrpEA  := {} // Especif Acessorios
Private aGrpEG  := {} // Especif Agregados
Private aMod    := {} // Modelo
Private aModE   := {} // Especif do Modelo
Private aModEA  := {} // Especif Acessorios
Private aModEG  := {} // Especif Agregados
Private aAte    := {} // Atendimento
Private aAteE   := {} // Especif do Atendimento
Private aAteEA  := {} // Especif Acessorios
Private aAteEG  := {} // Especif Agregados
Private oDiaHrG
Private oDiaHrM
Private cDiaHrG := ""
Private cDiaHrM := ""
Private cDiaHrA := ""
Private cDiaHrE := ""
Private cTitulo := ""
Private cFiltro := ""
Private aCombo  := {STR0004,STR0005}             // Tipo de Analise: 1-Valor / 2-Qtde.
Private cComboG := cComboM := cComboA := STR0004 // Tipo de Analise: 1-Valor / 2-Qtde.
Private nComboG := nComboM := nComboA := 1       // Tipo de Analise: 1-Valor / 2-Qtde.
Private cCodCli := space(TamSX3("A1_COD")[1])
Private cLojCli := space(TamSX3("A1_LOJA")[1])
Private cNomCli := space(TamSX3("A1_NOME")[1])
Private dDatIni := dDataBase
Private dDatFin := dDataBase
Private nTot1 := nTot2 := nTot3 := nTot4 := nTot5 := nTot6 := nTot7 := nQtde := 0
Private Inclui  := .f. // Variavel INTERNA utilizada no VEIVM011
Private Altera  := .f. // Variavel INTERNA utilizada no VEIVM011
Private lEmiNfi := .t. // Variavel INTERNA utilizada no VEIVM011
Private lNegPag := .t. // Variavel INTERNA utilizada no VEIVM011
Private lLibVei := .f. // Variavel INTERNA utilizada no VEIVM011
Private lAutFat := .f. // Variavel INTERNA utilizada no VEIVM011
Private _lVerBotoes := .f. // Variavel INTERNA utilizada no VEIVM011
Private bFiltraBrw := {|| Nil}
Private aCampos := {}
Private cCadastro := (STR0007)
Private aNewBot := {}
Private aRotina := {{"","PesqV011", 0, 1},;
					{"","ATEND011", 0, 2},;
					{"","ATEND011", 0, 3},;
					{"","ATEND011", 0, 4},;
					{"","ATEND011", 0, 5}}
Default cPARCom := cComboG
Default nPARCom := nComboG
Default dPARDtI := dDatIni
Default dPARDtF := dDatFin
Default cPARCod := cCodCli
Default cPARLoj := cLojCli
Default cPARNom := cNomCli
Default cPAREmp := ""
Default aPAREmp := aEmpr
aEmpr := aPAREmp
If !Empty(cPAREmp)
	cEmpr := " - "+STR0010+" "
	aEmpr := FS_FILIAIS() // Levantamento das Filiais
	If len(aEmpr) == 0
		MsgAlert(STR0003,STR0002)
		Return
	EndIf
Else
	aAdd(aEmpr,{ cFilAnt , aFWArrFilAtu[SM0_FILIAL] })
EndIf
If len(aEmpr) == 1 .and. (aEmpr[1,1]==cFilAnt)
	cEmpr := " - "+Alltrim(FWFilialName())+" ( "+cFilAnt+" )"
EndIf
cComboG := cComboM := cComboA := cPARCom
nComboG := nComboM := nComboA := nPARCom
dDatIni := dPARDtI
dDatFin := dPARDtF
cCodCli := cPARCod
cLojCli := cPARLoj
cNomCli := cPARNom
Processa( {|| FS_GRPMOD(0) } )

// Configura os tamanhos dos objetos
aObjects := {}
AAdd( aObjects, { 000, 020 , .T. , .F. } )//cabecalho
AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox
AAdd( aObjects, { 000, 022 , .T. , .F. } )//rodape

aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
aPos  := MsObjSize (aInfo, aObjects,.F.)

DEFINE MSDIALOG oNegVei FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE (STR0001+" ("+STR0006+")"+cEmpr) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS
	oNegVei:lEscClose := .F.

	@ aPos[1,1],aPos[1,2] TO aPos[1,3],aPos[1,4]-108 LABEL (" "+STR0012+" ") OF oNegVei PIXEL
	@ aPos[1,1]+007,aPos[1,2]+004 SAY STR0031 SIZE 30,08 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+006,aPos[1,2]+034 MSCOMBOBOX oNegCombo VAR cComboG ITEMS aCombo VALID (nComboG:=IIf(cComboG==STR0004,1,2),FS_GRPMOD(2)) SIZE 27,07 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+067 SAY STR0013 SIZE 30,08 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+006,aPos[1,2]+087 MSGET oDatIni VAR dDatIni VALID( dDatIni <= dDataBase ) SIZE 38,08 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+125 SAY STR0014 SIZE 10,08 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+006,aPos[1,2]+130 MSGET oDatFin VAR dDatFin VALID( dDatIni <= dDatFin .and. dDatFin <= dDataBase ) SIZE 38,08 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+170 SAY STR0015 SIZE 30,08 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+006,aPos[1,2]+188 MSGET oCodCli VAR cCodCli VALID FS_NOMCLI() F3 "SA1" SIZE 31,08 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+006,aPos[1,2]+221 MSGET oLojCli VAR cLojCli VALID FS_NOMCLI() SIZE 10,08 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+248 SAY cNomCli SIZE 80,08 OF oNegVei PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+006,aPos[1,4]-100 BUTTON oOk PROMPT STR0016 OF oNegVei SIZE 45,10 PIXEL ACTION Processa( {|| FS_GRPMOD(1) } )
	@ aPos[1,1]+006,aPos[1,4]-48 BUTTON oEmpr PROMPT UPPER(STR0017) OF oNegVei SIZE 45,10 PIXEL ACTION (lDClik:=.t.,oNegVei:End())
	
	@ aPos[3,1]+009,aPos[1,4]-48 BUTTON oGrpSair PROMPT STR0034 OF oNegVei SIZE 45,10 PIXEL ACTION oNegVei:End()
	
	@ aPos[2,1]+002,aPos[2,2]+001 LISTBOX oLbGrp FIELDS HEADER (STR0023),(STR0024),(STR0026),(STR0027),(STR0028),(STR0029),(STR0030) COLSIZES 93,30,30,58,58,58,58 SIZE aPos[2,4]-aPos[2,2], aPos[2,3]-aPos[2,1] OF oNegVei PIXEL ON DBLCLICK (nComboM:=nComboG,cComboM:=cComboG,FS_ANALIT("M",oLbGrp:nAt))
	
	oLbGrp:SetArray(aGrp)
	oLbGrp:bLine := { || { aGrp[oLbGrp:nAt,8]+" "+Alltrim(left(aGrp[oLbGrp:nAt,1],6))+" "+Alltrim(substr(aGrp[oLbGrp:nAt,1],7)),Transform(aGrp[oLbGrp:nAt,2],"@E 9,999,999"),Transform(aGrp[oLbGrp:nAt,3],"@E 9,999,999"),;
	FG_AlinVlrs(Transform((aGrp[oLbGrp:nAt,4]/IIf(cComboG==STR0004,1000,1)),"@E 99,999,999"))+Transform((aGrp[oLbGrp:nAt,4]/aGrp[1,4])*100,"@E 9999")+"%" ,;
	IIf(aGrp[oLbGrp:nAt,5]>0,FG_AlinVlrs(Transform((aGrp[oLbGrp:nAt,5]/IIf(cComboG==STR0004,1000,1)),"@EZ 99,999,999"))+Transform((aGrp[oLbGrp:nAt,5]/aGrp[oLbGrp:nAt,4])*100,"@E 9999")+"%","") ,;
	IIf(aGrp[oLbGrp:nAt,6]>0,FG_AlinVlrs(Transform((aGrp[oLbGrp:nAt,6]/IIf(cComboG==STR0004,1000,1)),"@EZ 99,999,999"))+Transform((aGrp[oLbGrp:nAt,6]/aGrp[oLbGrp:nAt,4])*100,"@E 9999")+"%","") ,;
	IIf(aGrp[oLbGrp:nAt,7]>0,FG_AlinVlrs(Transform((aGrp[oLbGrp:nAt,7]/IIf(cComboG==STR0004,1000,1)),"@EZ 99,999,999"))+Transform((aGrp[oLbGrp:nAt,7]/aGrp[oLbGrp:nAt,4])*100,"@E 9999")+"%","") }}

	//divide a janela em tres colunas.
	nTam := ( (aPos[1,4]-78-102) / 5 )
	
	@ aPos[3,1]+001,002 SAY oDiaHrG VAR cDiaHrG SIZE 80,08 OF oNegVei PIXEL COLOR CLR_RED
	@ aPos[3,1]+009,002 BUTTON oGrpAtual PROMPT STR0032 OF oNegVei SIZE 71,10 PIXEL ACTION Processa( {|| FS_GRPMOD(1) } )
	
	@ aPos[3,1]+000,075+(nTam*0) TO aPos[3,3],075+(nTam*5) LABEL (" "+STR0018+" ") OF oNegVei PIXEL
	@ aPos[3,1]+009,075+(nTam*0)+((((nTam*1)-(nTam*0))-43)/2) BUTTON oGrpGra1 PROMPT STR0033 OF oNegVei SIZE 45,10 PIXEL ACTION FS_GRAFICO("1",aGrp,oLbGrp:nAt,6,STR0036,cComboG)
	@ aPos[3,1]+009,075+(nTam*1)+((((nTam*2)-(nTam*1))-43)/2) BUTTON oGrpGra2 PROMPT STR0028 OF oNegVei SIZE 45,10 PIXEL ACTION FS_GRAFICO("2",aGrp,5,6,STR0037,cComboG)
	@ aPos[3,1]+009,075+(nTam*2)+((((nTam*3)-(nTam*2))-43)/2) BUTTON oGrpGra3 PROMPT STR0029 OF oNegVei SIZE 45,10 PIXEL ACTION FS_GRAFICO("2",aGrp,6,6,STR0037,cComboG)
	@ aPos[3,1]+009,075+(nTam*3)+((((nTam*4)-(nTam*3))-43)/2) BUTTON oGrpGra4 PROMPT STR0030 OF oNegVei SIZE 45,10 PIXEL ACTION FS_GRAFICO("2",aGrp,7,6,STR0037,cComboG)
	@ aPos[3,1]+009,075+(nTam*4)+((((nTam*5)-(nTam*4))-43)/2) BUTTON oGrpGra5 PROMPT STR0035 OF oNegVei SIZE 45,10 PIXEL ACTION FS_GRAFICO("3",aGrp,1,6,UPPER(STR0037),cComboG)
	
	@ aPos[3,1]+000,aPos[1,4]-102 TO aPos[3,3],aPos[1,4]-52 LABEL (" "+STR0019+" ") OF oNegVei PIXEL
	@ aPos[3,1]+009,aPos[1,4]-100 BUTTON oRanking PROMPT STR0021 OF oNegVei SIZE 45,10 PIXEL ACTION FS_RANKING(aGrp[oLbGrp:nAt,8],aGrp[oLbGrp:nAt,1],,nComboG,cComboG)
	
ACTIVATE MSDIALOG oNegVei CENTER
	
If lDClik
	VEIVC080(cEmpr,aEmpr,cComboG,nComboG,dDatIni,dDatFin,cCodCli,cLojCli,cNomCli)
EndIf
	
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_NOMCLI³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Levantamento do Nome do Cliente (SA1)                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_NOMCLI()
Local lRet := .f.
Local cQuery  := ""
Local cQAlSA1 := "SQLSA1"
cNomCli := space(TamSX3("A1_NOME")[1])
If Empty(cCodCli)
	lRet := .t.
	cLojCli := space(TamSX3("A1_LOJA")[1])
Else
	// Posiciona no SA1
	cQuery := "SELECT SA1.A1_NOME , SA1.A1_COD , SA1.A1_LOJA FROM "+RetSqlName("SA1")+" SA1 WHERE SA1.A1_FILIAL='"+xFilial("SA1")+"' AND "
	cQuery += "SA1.A1_COD='"+cCodCli+"' AND "+IIf(!Empty(cLojCli),"SA1.A1_LOJA='"+cLojCli+"' AND ","")+"SA1.D_E_L_E_T_=' '"
	
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSA1, .F., .T. )
	If ( cQAlSA1 )->( A1_COD ) == cCodCli .and. ( Empty(cLojCli) .or. ( cQAlSA1 )->( A1_LOJA ) == cLojCli )
		lRet := .t.
		cNomCli := ( cQAlSA1 )->( A1_NOME )
		cLojCli := ( cQAlSA1 )->( A1_LOJA )
	EndIf
	( cQAlSA1 )->( dbCloseArea() )
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_ATEND ³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Levantamento dos Atendimentos conforme o Filtro            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ATEND(lLevant)
Local nEmpr    := 0
Local cQuery   := ""
Local cQAlVV09 := "SQLVV09" // VV0 / VV9
Local cFilSALVA:= cFilAnt
Default lLevant:= .f.
If dDatFin == dDataBase .or. lLevant
	aNVei := {}
	For nEmpr := 1 to len(aEmpr)
		cFilAnt := aEmpr[nEmpr,1]
		// Levanta os Atendimentos VV9 / VV0
		cQuery := FS_ABRESQL("VV09_1",,,,,)
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV09, .F., .T. )
		Do While !( cQAlVV09 )->( Eof() )
			If !Empty( ( cQAlVV09 )->( VV9_NUMATE ) )
				Aadd(aNVei,{ ( cQAlVV09 )->( VV9_NUMATE ) , aEmpr[nEmpr,1] , aEmpr[nEmpr,2] })
			EndIf
			( cQAlVV09 )->( DbSkip() )
		EndDo
		( cQAlVV09 )->( dbCloseArea() )
	Next
	aSort(aNVei,1,,{|x,y| x[2]+x[3]+x[1] < y[2]+y[3]+y[1] })
EndIf
cFilAnt := cFilSALVA
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_GRPMOD³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Levantamento pela Marca / Grupos de Modelo                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_GRPMOD(nx)
Local nNVei := 0
Local nPos  := 0
Local ni    := 0
Local cData := ""
Local cQuery  := ""
Local cQAlVV09:= "SQLVV09" // VV0 / VV9
Local cQAlVV1 := "SQLVV1"
Local cQAlVVR := "SQLVVR"
Local nEstoq  := 0
Local aEstoq  := {}
Local cFilSALVA:= cFilAnt
nTot1 := nTot2 := nTot3 := nTot4 := nTot5 := nTot6 := nTot7 := nQtde := 0
aGrp := {}
If nx # 2
	cFiltro := STR0013+" "+Transform(dDatIni,"@D")+" "+STR0014+" "+Transform(dDatFin,"@D")+IIf(!Empty(cCodCli+cLojCli),"      "+STR0015+" "+cCodCli+"-"+cLojCli+"  "+cNomCli,"")
	FS_ATEND(.t.)
EndIf
For nNVei := 1 to len(aNVei)
	cFilAnt := aNVei[nNVei,2]
	// Posiciona no VV9/VV0 com NRO.ATENDIMENTO
	cQuery := FS_ABRESQL("VV09_2",aNVei[nNVei,1],,,,)
	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ),cQAlVV09, .F., .T. )
	If !Empty( ( cQAlVV09 )->( VV0_GRUMOD ) + ( cQAlVV09 )->( VV0_MODVEI ) )
		nPos := aScan(aGrp, {|x| x[8]+left(x[1],6) == ( cQAlVV09 )->( VV0_CODMAR )+left(( cQAlVV09 )->( VV0_GRUMOD ),6) })
		If nPos == 0
			// Posiciona no VVR com VV0_CODMAR+VV0_GRUMOD
			cQuery := FS_ABRESQL("VVR",( cQAlVV09 )->( VV0_CODMAR ),left(( cQAlVV09 )->( VV0_GRUMOD ),6),,,)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ),cQAlVVR, .F., .T. )
			Aadd(aGrp,{	left(( cQAlVV09 )->( VV0_GRUMOD ),6)+" - "+( cQAlVVR )->( VVR_DESCRI ), 0 , 0 , 0 , 0 , 0 , 0 , ( cQAlVV09 )->( VV0_CODMAR ) })
			( cQAlVVR )->( dbCloseArea() )
			nPos := len(aGrp)
		EndIf
		nEstoq := aScan(aEstoq, {|x| x[1] == ( cQAlVV09 )->( VV0_CODMAR )+left(( cQAlVV09 )->( VV0_GRUMOD ),6)+aNVei[nNVei,2] })
		If nEstoq == 0
			Aadd(aEstoq,{( cQAlVV09 )->( VV0_CODMAR )+left(( cQAlVV09 )->( VV0_GRUMOD ),6)+aNVei[nNVei,2] })
			// Levanta Qtde de Estoque no VV1 por Grupo de Modelo
			nQtde := 0
			cQuery := FS_ABRESQL("VV1_1",( cQAlVV09 )->( VV0_CODMAR ),left(( cQAlVV09 )->( VV0_GRUMOD ),6),,,)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV1, .F., .T. )
			If !( cQAlVV1 )->( Eof() )
				nQtde := ( cQAlVV1 )->( QTDVEI )
			EndIf
			( cQAlVV1 )->( dbCloseArea() )
			aGrp[nPos,3] += nQtde
			nTot3 += nQtde
			// Levanta Qtde de Veiculos Pedidos no VV1 por Grupo de Modelo
			nQtde := 0
			cQuery := FS_ABRESQL("VV1_2",( cQAlVV09 )->( VV0_CODMAR ),left(( cQAlVV09 )->( VV0_GRUMOD ),6),,,)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV1, .F., .T. )
			If !( cQAlVV1 )->( Eof() )
				nQtde := ( cQAlVV1 )->( QTDVEI )
			EndIf
			( cQAlVV1 )->( dbCloseArea() )
			aGrp[nPos,2] += nQtde
			nTot2 += nQtde
		EndIf
		nComboM := nComboA := nComboG
		cComboM := cComboA := cComboG
		ni := 0
		If ( cQAlVV09 )->( VV9_STATUS ) $ "FT" // Finalizados
			ni := 5
		ElseIf ( cQAlVV09 )->( VV9_STATUS ) $ "ORLAP" // Nao Finalizados
			ni := 6
		ElseIf ( cQAlVV09 )->( VV9_STATUS ) $ "CD" // Canceladas
			ni := 7
		EndIf
		If ni > 0
			If nComboG == 1 // Por Valor
				nTot1 := ( cQAlVV09 )->( VV0_VALMOV ) + ( cQAlVV09 )->( VV0_ACESSO ) + ( cQAlVV09 )->( VV0_AGREGA ) // Vlr Movto + Acessorios + Agregados
				If nTot1 == 0
					nTot1 := (0.0000001)
				EndIf
			Else // Por Qtde.
				nTot1 := 1
			EndIf
			aGrp[nPos,4] += nTot1
			nTot4 += nTot1
			aGrp[nPos,ni] += nTot1
			&("nTot"+strzero(ni,1)) += nTot1
		EndIf
	EndIf
	( cQAlVV09 )->( dbCloseArea() )
Next
cFilAnt := cFilSALVA
If len(aGrp) > 0
	Aadd(aGrp,{	space(6)+"***  "+STR0038+"  ***" , nTot2 , nTot3 , nTot4 , nTot5 , nTot6 , nTot7 , "" })
	aSort(aGrp,1,,{|x,y| x[8]+x[1] < y[8]+y[1] })
Else
	Aadd(aGrp,{"",0,0,0,0,0,0,""})
EndIf
cDiaHrG := STR0039+" "+Transform(dDataBase,"@D")+" "+left(time(),5)+STR0040
If nx # 0
	If oLbGrp:nAt > len(aGrp)
		oLbGrp:nAt := 1
	EndIf
	oDiaHrG:Refresh()
	oLbGrp:SetArray(aGrp)
	oLbGrp:bLine := { || { aGrp[oLbGrp:nAt,8]+" "+Alltrim(left(aGrp[oLbGrp:nAt,1],6))+" "+Alltrim(substr(aGrp[oLbGrp:nAt,1],7)) ,;
	Transform(aGrp[oLbGrp:nAt,2],"@E 9,999,999") ,;
	Transform(aGrp[oLbGrp:nAt,3],"@E 9,999,999") ,;
	FG_AlinVlrs(Transform((aGrp[oLbGrp:nAt,4]/IIf(cComboG==STR0004,1000,1)),"@E 99,999,999"))+Transform((aGrp[oLbGrp:nAt,4]/aGrp[1,4])*100,"@E 9999")+"%" ,;
	IIf(aGrp[oLbGrp:nAt,5]>0,FG_AlinVlrs(Transform((aGrp[oLbGrp:nAt,5]/IIf(cComboG==STR0004,1000,1)),"@EZ 99,999,999"))+Transform((aGrp[oLbGrp:nAt,5]/aGrp[oLbGrp:nAt,4])*100,"@E 9999")+"%","") ,;
	IIf(aGrp[oLbGrp:nAt,6]>0,FG_AlinVlrs(Transform((aGrp[oLbGrp:nAt,6]/IIf(cComboG==STR0004,1000,1)),"@EZ 99,999,999"))+Transform((aGrp[oLbGrp:nAt,6]/aGrp[oLbGrp:nAt,4])*100,"@E 9999")+"%","") ,;
	IIf(aGrp[oLbGrp:nAt,7]>0,FG_AlinVlrs(Transform((aGrp[oLbGrp:nAt,7]/IIf(cComboG==STR0004,1000,1)),"@EZ 99,999,999"))+Transform((aGrp[oLbGrp:nAt,7]/aGrp[oLbGrp:nAt,4])*100,"@E 9999")+"%","") }}
	oLbGrp:SetFocus()
	oLbGrp:Refresh()
EndIf
Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_ANALIT³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Levantamento por Modelo / Atendimento                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ANALIT(cx,nx,cEmpF)
Local aObjects := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
Local aSizeAut := MsAdvSize(.F.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nCntTam := 0
Local nTam := 0
////////////////////////////////////////////////////////////////////////////////////////////
Local ni     := 0
Local nNVei  := 0
Local nAtVet := 0
Local lDClik := .f.
Local nCMAux := nComboM
Local cCMAux := cComboM
Local cQuery  := ""
Local cQAlVV09:= "SQLVV09" // VV0 / VV9
Local cQAlVV1 := "SQLVV1"
Local cQAlVV2 := "SQLVV2"
Local cQAlSA1 := "SQLSA1"
Local nEstoq  := 0
Local aEstoq  := {}
Local cFilSALVA:= cFilAnt
Default cEmpF := cFilAnt
If cx $ "MA" // Modelo/Atendimento
	If cx == "M" .and. dDatFin == dDataBase .and. left(Alltrim(aGrp[oLbGrp:nAt,1]),3)#"***"
		Processa( {|| FS_GRPMOD(1) } )
		nComboM := nCMAux
		cComboM := cCMAux
	Else
		FS_ATEND()
	EndIf
EndIf
nTot1 := nTot2 := nTot3 := nTot4 := nTot5 := nTot6 := nTot7 := nQtde := 0
If cx == "M" // Modelo
	If left(Alltrim(aGrp[nx,1]),3) # "***" .and. !Empty(aGrp[nx,1])
		cTitulo := aGrp[nx,8]+" "+Alltrim(left(aGrp[nx,1],6))+" "+Alltrim(substr(aGrp[nx,1],7))
		cDiaHrM := STR0039+" "+Transform(dDataBase,"@D")+" "+left(time(),5)+STR0040
		aMod := {}
		For nNVei := 1 to len(aNVei)
			cFilAnt := aNVei[nNVei,2]
			// Posiciona no VV9/VV0 com NRO.ATENDIMENTO
			cQuery := FS_ABRESQL("VV09_2",aNVei[nNVei,1],aGrp[nx,8],left(aGrp[nx,1],6),,)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ),cQAlVV09, .F., .T. )
			If !Empty( ( cQAlVV09 )->( VV0_GRUMOD ) + ( cQAlVV09 )->( VV0_MODVEI ) )
				nPos := aScan(aMod, {|x| x[8]+left(x[1],30) == ( cQAlVV09 )->( VV0_CODMAR )+left(( cQAlVV09 )->( VV0_MODVEI ),30) })
				If nPos == 0
					// Posiciona no VV2 para mostrar a Descricao do Modelo
					cQuery := FS_ABRESQL("VV2",( cQAlVV09 )->( VV0_CODMAR ),( cQAlVV09 )->( VV0_MODVEI ),,,)
					dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV2, .F., .T. )
					Aadd(aMod,{ ( cQAlVV09 )->( VV0_MODVEI ) +" - "+left(( cQAlVV2 )->( VV2_DESMOD ),30) , 0 , 0 , 0 , 0 , 0 , 0 , ( cQAlVV09 )->( VV0_CODMAR ) })
					( cQAlVV2 )->( dbCloseArea() )
					nPos := len(aMod)
				EndIf
				nEstoq := aScan(aEstoq, {|x| x[1] == ( cQAlVV09 )->( VV0_CODMAR )+left(( cQAlVV09 )->( VV0_GRUMOD ),6)+left(( cQAlVV09 )->( VV0_MODVEI ),30)+aNVei[nNVei,2] })
				If nEstoq == 0
					Aadd(aEstoq,{( cQAlVV09 )->( VV0_CODMAR )+left(( cQAlVV09 )->( VV0_GRUMOD ),6)+left(( cQAlVV09 )->( VV0_MODVEI ),30)+aNVei[nNVei,2] })
					// Levanta Qtde de Estoque no VV1 por Modelo
					nQtde := 0
					cQuery := FS_ABRESQL("VV1_1",( cQAlVV09 )->( VV0_CODMAR ),left(( cQAlVV09 )->( VV0_GRUMOD ),6),left(( cQAlVV09 )->( VV0_MODVEI ),30),,)
					dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV1, .F., .T. )
					If !( cQAlVV1 )->( Eof() )
						nQtde := ( cQAlVV1 )->( QTDVEI )
					EndIf
					( cQAlVV1 )->( dbCloseArea() )
					aMod[nPos,3] += nQtde
					nTot3 += nQtde
					// Levanta Qtde de Veiculos Pedidos no VV1 por Modelo
					nQtde := 0
					cQuery := FS_ABRESQL("VV1_2",( cQAlVV09 )->( VV0_CODMAR ),left(( cQAlVV09 )->( VV0_GRUMOD ),6),left(( cQAlVV09 )->( VV0_MODVEI ),30),,)
					dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlVV1, .F., .T. )
					If !( cQAlVV1 )->( Eof() )
						nQtde := ( cQAlVV1 )->( QTDVEI )
					EndIf
					( cQAlVV1 )->( dbCloseArea() )
					aMod[nPos,2] += nQtde
					nTot2 += nQtde
				EndIf
				nComboA := nComboM
				cComboA := cComboM
				ni := 0
				If ( cQAlVV09 )->( VV9_STATUS ) $ "FT" // Finalizados
					ni := 5
				ElseIf ( cQAlVV09 )->( VV9_STATUS ) $ "ORLAP" // Nao Finalizados
					ni := 6
				ElseIf ( cQAlVV09 )->( VV9_STATUS ) $ "CD" // Canceladas
					ni := 7
				EndIf
				If ni > 0
					If nComboM == 1 // Por Valor
						nTot1 := ( cQAlVV09 )->( VV0_VALMOV ) + ( cQAlVV09 )->( VV0_ACESSO ) + ( cQAlVV09 )->( VV0_AGREGA ) // Vlr Movto + Acessorios + Agregados
						If nTot1 == 0
							nTot1 := (0.0000001)
						EndIf
					Else // Por Qtde.
						nTot1 := 1
					EndIf
					aMod[nPos,4] += nTot1
					nTot4 += nTot1
					aMod[nPos,ni] += nTot1
					&("nTot"+strzero(ni,1)) += nTot1
				EndIf
			EndIf
			( cQAlVV09 )->( dbCloseArea() )
		Next
		If len(aMod) > 0
			Aadd(aMod,{ space(6)+"***  "+STR0038+"  ***" , nTot2 , nTot3 , nTot4 , nTot5 , nTot6 , nTot7 , "" })
			aSort(aMod,1,,{|x,y| x[8]+x[1] < y[8]+y[1] })
		Else
			Aadd(aMod,{"",0,0,0,0,0,0,""})
		EndIf
		
		// Configura os tamanhos dos objetos
		aObjects := {}
		AAdd( aObjects, { 000, 020 , .T. , .F. } )//cabecalho
		AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox
		AAdd( aObjects, { 000, 022 , .T. , .F. } )//rodape
		
		aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
		aPos  := MsObjSize (aInfo, aObjects,.F.)
		
		DEFINE MSDIALOG oMod FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE (cTitulo+" ("+STR0006+")"+cEmpr) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS
		oMod:lEscClose := .F.
		
		//divide a janela em tres colunas.
		nTam := ( (aPos[1,4]-78-102) / 5 )
		
		@ aPos[1,1],aPos[1,2] TO aPos[1,3],aPos[1,4] LABEL (" "+STR0008+" ") OF oMod PIXEL
		@ aPos[1,1]+007,aPos[1,2]+067 SAY cFiltro SIZE 380,08 OF oMod PIXEL COLOR CLR_BLUE
		
		@ aPos[3,1]+000,075+(nTam*0) TO aPos[3,3],075+(nTam*5)  LABEL (" "+STR0018+" ") OF oMod PIXEL
		@ aPos[3,1]+000,aPos[1,4]-102 TO aPos[3,3],aPos[1,4]-52 LABEL (" "+STR0019+" ") OF oMod PIXEL
		
		@ aPos[2,1]+002,aPos[2,2]+001 LISTBOX oLbMod FIELDS HEADER (STR0025),(STR0024),(STR0026),(STR0041),(STR0028),(STR0029),(STR0030) COLSIZES 93,30,30,58,58,58,58 SIZE aPos[2,4]-aPos[2,2], aPos[2,3]-aPos[2,1] OF oMod PIXEL ON DBLCLICK (nComboA:=nComboM,cComboA:=cComboM,FS_ANALIT("A",oLbMod:nAt))
		oLbMod:SetArray(aMod)
		oLbMod:bLine := { || { aMod[oLbMod:nAt,8]+" "+IIf(left(Alltrim(aMod[oLbMod:nAt,1]),3)=="***",Alltrim(aMod[oLbMod:nAt,1]),Alltrim(left(aMod[oLbMod:nAt,1],30))+" "+Alltrim(substr(aMod[oLbMod:nAt,1],31))),;
		Transform(aMod[oLbMod:nAt,2],"@E 9,999,999"),Transform(aMod[oLbMod:nAt,3],"@E 9,999,999"),;
		FG_AlinVlrs(Transform((aMod[oLbMod:nAt,4]/IIf(cComboM==STR0004,1000,1)),"@E 99,999,999"))+Transform((aMod[oLbMod:nAt,4]/aMod[1,4])*100,"@E 9999")+"%" ,;
		IIf(aMod[oLbMod:nAt,5]>0,FG_AlinVlrs(Transform((aMod[oLbMod:nAt,5]/IIf(cComboM==STR0004,1000,1)),"@EZ 99,999,999"))+Transform((aMod[oLbMod:nAt,5]/aMod[oLbMod:nAt,4])*100,"@E 9999")+"%","") ,;
		IIf(aMod[oLbMod:nAt,6]>0,FG_AlinVlrs(Transform((aMod[oLbMod:nAt,6]/IIf(cComboM==STR0004,1000,1)),"@EZ 99,999,999"))+Transform((aMod[oLbMod:nAt,6]/aMod[oLbMod:nAt,4])*100,"@E 9999")+"%","") ,;
		IIf(aMod[oLbMod:nAt,7]>0,FG_AlinVlrs(Transform((aMod[oLbMod:nAt,7]/IIf(cComboM==STR0004,1000,1)),"@EZ 99,999,999"))+Transform((aMod[oLbMod:nAt,7]/aMod[oLbMod:nAt,4])*100,"@E 9999")+"%","") }}
		
		@ aPos[1,1]+007,aPos[1,2]+004 SAY STR0031 SIZE 30,08 OF oMod PIXEL COLOR CLR_BLUE
		@ aPos[1,1]+006,aPos[1,2]+034 MSCOMBOBOX oModCombo VAR cComboM ITEMS aCombo VALID (nComboM:=IIf(cComboM==STR0004,1,2),lDClik:=.t.,nAtVet:=oLbGrp:nAt,oMod:End()) SIZE 27,08 OF oMod PIXEL COLOR CLR_BLUE
		
		@ aPos[3,1]+009,075+(nTam*0)+((((nTam*1)-(nTam*0))-43)/2) BUTTON oModGra1 PROMPT STR0042 OF oMod SIZE 43,10 PIXEL ACTION FS_GRAFICO("1",aMod,oLbMod:nAt,30,STR0025,cComboM)
		@ aPos[3,1]+009,075+(nTam*1)+((((nTam*2)-(nTam*1))-43)/2) BUTTON oModGra2 PROMPT STR0028 OF oMod SIZE 43,10 PIXEL ACTION FS_GRAFICO("2",aMod,5,30,STR0043,cComboM)
		@ aPos[3,1]+009,075+(nTam*2)+((((nTam*3)-(nTam*2))-43)/2) BUTTON oModGra3 PROMPT STR0029 OF oMod SIZE 43,10 PIXEL ACTION FS_GRAFICO("2",aMod,6,30,STR0043,cComboM)
		@ aPos[3,1]+009,075+(nTam*3)+((((nTam*4)-(nTam*3))-43)/2) BUTTON oModGra4 PROMPT STR0030 OF oMod SIZE 43,10 PIXEL ACTION FS_GRAFICO("2",aMod,7,30,STR0043,cComboM)
		@ aPos[3,1]+009,075+(nTam*4)+((((nTam*5)-(nTam*4))-43)/2) BUTTON oModGra5 PROMPT STR0035 OF oMod SIZE 43,10 PIXEL ACTION FS_GRAFICO("3",aMod,1,10,UPPER(STR0043),cComboM)
		
		@ aPos[3,1]+009,aPos[1,4]-100 BUTTON oRanking PROMPT STR0021 OF oMod SIZE 45,10 PIXEL ACTION FS_RANKING(aMod[oLbMod:nAt,8],,aMod[oLbMod:nAt,1],nComboM,cComboM)
		
		@ aPos[3,1]+001,002 SAY oDiaHrM VAR cDiaHrM SIZE 80,08 OF oMod PIXEL COLOR CLR_RED
		@ aPos[3,1]+009,002 BUTTON oModAtual PROMPT STR0032 OF oMod SIZE 71,10 PIXEL ACTION (Processa( {|| FS_GRPMOD(1) } ),oDiaHrM:Refresh(),lDClik:=.t.,nAtVet:=oLbGrp:nAt,oMod:End())
		
		@ aPos[3,1]+009,aPos[1,4]-48 BUTTON oModVolta PROMPT STR0044 OF oMod SIZE 45,10 PIXEL ACTION oMod:End()
		
		ACTIVATE MSDIALOG oMod
		
		If lDClik
			FS_ANALIT("M",nAtVet)
		EndIf
	EndIf
ElseIf cx == "A" // Atendimento
	If left(Alltrim(aMod[nx,1]),3) # "***" .and. !Empty(aMod[nx,1])
		cTitulo := aMod[nx,8]+" "+Alltrim(left(aMod[nx,1],30))+" "+Alltrim(substr(aMod[nx,1],31))
		cDiaHrA := STR0039+" "+Transform(dDataBase,"@D")+" "+left(time(),5)+STR0040
		aAte := {}
		For nNVei := 1 to len(aNVei)
			cFilAnt := aNVei[nNVei,2]
			// Posiciona no VV9/VV0 com NRO.ATENDIMENTO
			cQuery := FS_ABRESQL("VV09_2",aNVei[nNVei,1],aMod[nx,8],,left(aMod[nx,1],30),)
			dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ),cQAlVV09, .F., .T. )
			If !Empty( ( cQAlVV09 )->( VV0_GRUMOD ) + ( cQAlVV09 )->( VV0_MODVEI ) )
				nPos := aScan(aAte, {|x| x[6]+x[1] == aNVei[nNVei,2]+( cQAlVV09 )->( VV9_NUMATE ) })
				If nPos == 0
					If !Empty( ( cQAlVV09 )->( VV9_CODCLI) + ( cQAlVV09 )->( VV9_LOJA ) )
						// Posiciona no SA1 para mostrar A1_NOME
						cQuery := FS_ABRESQL("SA1",( cQAlVV09 )->( VV9_CODCLI ),( cQAlVV09 )->( VV9_LOJA ),,,)
						dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ), cQAlSA1, .F., .T. )
						Aadd(aAte,{ ( cQAlVV09 )->( VV9_NUMATE )+" - "+Transform(stod(( cQAlVV09 )->( VV9_DATVIS )),"@D")+" - "+left(( cQAlSA1 )->( A1_NOME ),25) , 0 , 0 , 0 , 0 , aNVei[nNVei,2] })
						( cQAlSA1 )->( dbCloseArea() )
					Else
						Aadd(aAte,{ ( cQAlVV09 )->( VV9_NUMATE )+" - "+Transform(stod(( cQAlVV09 )->( VV9_DATVIS )),"@D")+" - "+left(( cQAlVV09 )->( VV9_NOMVIS ),25) , 0 , 0 , 0 , 0 , aNVei[nNVei,2] })
					EndIf
					nPos := len(aAte)
				EndIf
				ni := 0
				If ( cQAlVV09 )->( VV9_STATUS ) $ "FT" // Finalizados
					ni := 3
				ElseIf ( cQAlVV09 )->( VV9_STATUS ) $ "ORLAP" // Nao Finalizados
					ni := 4
				ElseIf ( cQAlVV09 )->( VV9_STATUS ) $ "CD" // Canceladas
					ni := 5
				EndIf
				If ni > 0
					If nComboA == 1 // Por Valor
						nTot1 := ( cQAlVV09 )->( VV0_VALMOV ) + ( cQAlVV09 )->( VV0_ACESSO ) + ( cQAlVV09 )->( VV0_AGREGA ) // Vlr Movto + Acessorios + Agregados
						If nTot1 == 0
							nTot1 := (0.0000001)
						EndIf
					Else // Por Qtde.
						nTot1 := 1
					EndIf
					aAte[nPos,2] += nTot1
					nTot2 += nTot1
					aAte[nPos,ni] += nTot1
					&("nTot"+strzero(ni,1)) += nTot1
				EndIf
			EndIf
			( cQAlVV09 )->( dbCloseArea() )
		Next
		If len(aAte) > 0
			Aadd(aAte,{ space(6)+"***  "+STR0038+"  ***" , nTot2 , nTot3 , nTot4 , nTot5 , "" })
			aSort(aAte,1,,{|x,y| x[6]+x[1] < y[6]+y[1] })
		Else
			Aadd(aAte,{"",0,0,0,0,""})
		EndIf
		
		// Configura os tamanhos dos objetos
		aObjects := {}
		AAdd( aObjects, { 000, 020 , .T. , .F. } )//cabecalho
		AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox
		AAdd( aObjects, { 000, 022 , .T. , .F. } )//rodape
		
		aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
		aPos  := MsObjSize (aInfo, aObjects,.F.)
		
		DEFINE MSDIALOG oAte FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE (cTitulo+cEmpr) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS
		oAte:lEscClose := .F.
		
		@ aPos[1,1]+007,aPos[1,2]+067 SAY cFiltro SIZE 380,08 OF oMod PIXEL COLOR CLR_BLUE
		
		@ aPos[1,1],aPos[1,2] TO aPos[1,3],aPos[1,4] LABEL (" "+STR0008+" ") OF oAte PIXEL
		@ aPos[1,1]+009,aPos[1,2]+067 SAY cFiltro SIZE 380,08 OF oAte PIXEL COLOR CLR_BLUE
		
		@ aPos[2,1]+002,aPos[2,2]+001 LISTBOX oLbAte FIELDS HEADER (STR0045),(STR0035),(STR0028),(STR0029),(STR0030) COLSIZES 153,58,58,58,58 SIZE aPos[2,4]-aPos[2,2], aPos[2,3]-aPos[2,1] OF oAte PIXEL ON DBLCLICK FS_ANALIT("X"+left(aAte[oLbAte:nAt,1],10),,aAte[oLbAte:nAt,6])
		oLbAte:SetArray(aAte)
		oLbAte:bLine := { || { aAte[oLbAte:nAt,6]+" "+Alltrim(aAte[oLbAte:nAt,1]) ,;
		FG_AlinVlrs(Transform(aAte[oLbAte:nAt,2],"@E 99,999,999"))+Transform((aAte[oLbAte:nAt,2]/aAte[1,2])*100,"@E 9999")+"%" ,;
		IIf(aAte[oLbAte:nAt,3]>0,FG_AlinVlrs(Transform(aAte[oLbAte:nAt,3],"@EZ 99,999,999"))+Transform((aAte[oLbAte:nAt,3]/aAte[oLbAte:nAt,2])*100,"@E 9999")+"%","") ,;
		IIf(aAte[oLbAte:nAt,4]>0,FG_AlinVlrs(Transform(aAte[oLbAte:nAt,4],"@EZ 99,999,999"))+Transform((aAte[oLbAte:nAt,4]/aAte[oLbAte:nAt,2])*100,"@E 9999")+"%","") ,;
		IIf(aAte[oLbAte:nAt,5]>0,FG_AlinVlrs(Transform(aAte[oLbAte:nAt,5],"@EZ 99,999,999"))+Transform((aAte[oLbAte:nAt,5]/aAte[oLbAte:nAt,2])*100,"@E 9999")+"%","") }}
		
		@ aPos[1,1]+009,aPos[1,2]+004 SAY STR0031 SIZE 30,08 OF oAte PIXEL COLOR CLR_BLUE
		@ aPos[1,1]+006,aPos[1,2]+034 MSCOMBOBOX oModCombo VAR cComboA ITEMS aCombo VALID (nComboA:=IIf(cComboA==STR0004,1,2),lDClik:=.t.,nAtVet:=oLbMod:nAt,oAte:End()) SIZE 27,08 OF oAte PIXEL COLOR CLR_BLUE
		
		@ aPos[3,1]+008,aPos[3,2]+005 SAY cDiaHrA SIZE 80,08 OF oAte PIXEL COLOR CLR_RED
		@ aPos[3,1]+007,aPos[3,4]-050 BUTTON oAteVolta PROMPT STR0044 OF oAte SIZE 45,10 PIXEL ACTION oAte:End()
		
		ACTIVATE MSDIALOG oAte
		If lDClik
			FS_ANALIT("A",nAtVet)
		EndIf
	EndIf
ElseIf left(cx,1) == "X" // Visualiza Atendimento
	If left(cx,4) # "X***"
		DbSelectArea("VV9")
		cFilAnt := cEmpF
		DbSelectArea("VV9")
		DbSetOrder(1)
		If DbSeek( xFilial("VV9") + substr(cx,2,10) )
			If !FM_PILHA("VEIXX002") .and. !FM_PILHA("VEIXX030")
				VEIXX002(NIL,NIL,NIL,2,)
			EndIf
		EndIf
	EndIf
EndIf
cFilAnt := cFilSALVA
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_GRAFICO³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta GRAFICOS                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_GRAFICO(cTp,aVet,nx,nt,cTit,cAna)
Local aGrafico := {}
Local cTitGraf := ""
Local nGraf := 4
Local ni := 0
Default nt := 6
Default cTit := ""
Default cAna := ""
If cTp == "1"
	nGraf := 10
	cTitGraf := IIf(!Empty(cTit),cTit+" ","")+aVet[nx,8]+Alltrim(left(aVet[nx,1],nt))+" "+Alltrim(substr(aVet[nx,1],nt+1))
	Aadd(aGrafico,{int((aVet[nx,5]/IIf(cAna==STR0004,1000,1))+(0.49)),STR0028+Transform((aVet[nx,5]/IIf(cAna==STR0004,1000,1)),"@E 999,999,999")+Transform((aVet[nx,5]/aVet[nx,4])*100,"@E 9999")+"%",CLR_GREEN})
	Aadd(aGrafico,{int((aVet[nx,6]/IIf(cAna==STR0004,1000,1))+(0.49)),STR0029+Transform((aVet[nx,6]/IIf(cAna==STR0004,1000,1)),"@E 999,999,999")+Transform((aVet[nx,6]/aVet[nx,4])*100,"@E 9999")+"%",CLR_YELLOW})
	Aadd(aGrafico,{int((aVet[nx,7]/IIf(cAna==STR0004,1000,1))+(0.49)),STR0030+Transform((aVet[nx,7]/IIf(cAna==STR0004,1000,1)),"@E 999,999,999")+Transform((aVet[nx,7]/aVet[nx,4])*100,"@E 9999")+"%",CLR_RED})
ElseIf cTp == "2"
	If nx == 5
		cTitGraf := IIf(!Empty(cTit),cTit+" ","")+STR0028
	ElseIf nx == 6
		cTitGraf := IIf(!Empty(cTit),cTit+" ","")+STR0029
	ElseIf nx == 7
		cTitGraf := IIf(!Empty(cTit),cTit+" ","")+STR0030
	EndIf
	For ni := 1 to len(aVet)
		If left(Alltrim(aVet[ni,1]),3) # "***"
			Aadd(aGrafico,{int((aVet[ni,nx]/IIf(cAna==STR0004,1000,1))+(0.49)),Alltrim(aVet[ni,8])+"-"+Alltrim(left(aVet[ni,1],nt)),})
		EndIf
	Next
ElseIf cTp == "3"
	cTitGraf := IIf(!Empty(cTit),cTit+" ","")+STR0035
	For ni := 1 to len(aVet)
		If left(Alltrim(aVet[ni,1]),3) # "***"
			Aadd(aGrafico,{int((aVet[ni,5]/IIf(cAna==STR0004,1000,1))+(0.49)),Alltrim(aVet[ni,8])+"-"+Alltrim(left(aVet[ni,1],nt)),})
			Aadd(aGrafico,{int((aVet[ni,6]/IIf(cAna==STR0004,1000,1))+(0.49)),Alltrim(aVet[ni,8])+"-"+Alltrim(left(aVet[ni,1],nt)),})
			Aadd(aGrafico,{int((aVet[ni,7]/IIf(cAna==STR0004,1000,1))+(0.49)),Alltrim(aVet[ni,8])+"-"+Alltrim(left(aVet[ni,1],nt)),})
		EndIf
	Next
EndIf
cTitGraf += IIf(cAna==STR0004," ("+STR0006+")"," ("+STR0005+")")+cEmpr
FG_GRAFICO(,cTitGraf,,,,,aGrafico,nGraf)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_RANKING³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ranking dos Vendedores                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_RANKING(cRMar,cRGrp,cRMod,nComboR,cComboR)
Local aObjects := {} , aPosObj := {} , aPosObjApon := {} , aInfo := {}
Local aSizeAut := MsAdvSize(.F.)  // Tamanho Maximo da Janela (.t.=TOOLBAR,.f.=SEM TOOLBAR)
Local nCntTam := 0
Local nTam := 0
////////////////////////////////////////////////////////////////////////////////////////////
Local lDClik := .f.
Local nNVei  := 0
Local nPos   := 0
Local ni     := 0
Local aRankT := {}
Local aRankF := {}
Local aRankN := {}
Local aRankC := {}
Local cRTit  := ""
Local cFilSALVA := cFilAnt
Local cQAlVV09  := "SQLVV09"
Local cQAlSA3   := "SQLSA3"
Default cRMar := ""
Default cRGrp := ""
Default cRMod := ""
Default nComboR := nComboG
Default cComboR := cComboG
nTot1 := 0
If !Empty(cRGrp+cRMod)
	FS_ATEND()
	cRTit := cRMar+" "+IIf(!Empty(cRGrp),Alltrim(left(cRGrp,6))+" "+Alltrim(substr(cRGrp,7)),Alltrim(left(cRMod,30))+" "+Alltrim(substr(cRMod,31)))
	If left(Alltrim(cRMod),3) == "***"
		cRGrp := aGrp[oLbGrp:nAt,1]
		cRTit := Alltrim(left(aGrp[oLbGrp:nAt,1],6))+" "+Alltrim(substr(aGrp[oLbGrp:nAt,1],7))
	EndIf
	Aadd(aRankT,{0,UPPER(STR0046),0})
	Aadd(aRankF,{0,UPPER(STR0047),0,0})
	Aadd(aRankN,{0,UPPER(STR0048),0,0})
	Aadd(aRankC,{0,UPPER(STR0049),0,0})
	For nNVei := 1 to len(aNVei)
		cFilAnt := aNVei[nNVei,2]
		If Empty(cRGrp) .or. left(Alltrim(cRGrp),3)=="***"
			If Empty(cRMod) .or. left(Alltrim(cRMod),3)=="***"
				cQuery := FS_ABRESQL("VV09_2",aNVei[nNVei,1],cRMar,,,"T")
			Else
				cQuery := FS_ABRESQL("VV09_2",aNVei[nNVei,1],cRMar,,left(cRMod,30),"T")
			EndIf
		Else
			If Empty(cRMod) .or. left(Alltrim(cRMod),3)=="***"
				cQuery := FS_ABRESQL("VV09_2",aNVei[nNVei,1],cRMar,left(cRGrp,6),,"T")
			Else
				cQuery := FS_ABRESQL("VV09_2",aNVei[nNVei,1],cRMar,left(cRGrp,6),left(cRMod,30),"T")
			EndIf
		EndIf
		dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ),cQAlVV09, .F., .T. )
		If !Empty( ( cQAlVV09 )->( VV0_CODVEN ) )
			nPos := aScan(aRankT, {|x| left(x[2],len(aNVei[nNVei,2]+" "+( cQAlVV09 )->( VV0_CODVEN ))) == aNVei[nNVei,2]+" "+( cQAlVV09 )->( VV0_CODVEN ) })
			If nPos == 0
				cQuery := FS_ABRESQL("SA3",( cQAlVV09 )->( VV0_CODVEN ),,,,)
				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ),cQAlSA3, .F., .T. )
				Aadd(aRankT,{ 1 , aNVei[nNVei,2]+" "+( cQAlVV09 )->( VV0_CODVEN ) +" - "+ ( cQAlSA3 )->( A3_NOME ) , 0 })
				Aadd(aRankF,{ 1 , aNVei[nNVei,2]+" "+( cQAlVV09 )->( VV0_CODVEN ) +" - "+ ( cQAlSA3 )->( A3_NOME ) , 0 , 0 })
				Aadd(aRankN,{ 1 , aNVei[nNVei,2]+" "+( cQAlVV09 )->( VV0_CODVEN ) +" - "+ ( cQAlSA3 )->( A3_NOME ) , 0 , 0 })
				Aadd(aRankC,{ 1 , aNVei[nNVei,2]+" "+( cQAlVV09 )->( VV0_CODVEN ) +" - "+ ( cQAlSA3 )->( A3_NOME ) , 0 , 0 })
				( cQAlSA3 )->( dbCloseArea() )
				nPos := len(aRankT)
			EndIf
			nTot1 := 0
			If nComboR == 1 // Por Valor
				nTot1 := ( cQAlVV09 )->( VV0_VALMOV ) + ( cQAlVV09 )->( VV0_ACESSO ) + ( cQAlVV09 )->( VV0_AGREGA ) // Vlr Movto + Acessorios + Agregados
				If nTot1 == 0
					nTot1 := (0.0000001)
				EndIf
			Else // Por Qtde.
				nTot1 := 1
			EndIf
			If nTot1 > 0
				aRankT[1,3]    += nTot1
				aRankT[nPos,3] += nTot1
				If ( cQAlVV09 )->( VV9_STATUS ) $ "FT" // Finalizados
					aRankF[1,3]    += nTot1
					aRankF[nPos,3] += nTot1
				ElseIf ( cQAlVV09 )->( VV9_STATUS ) $ "ORLAP" // Nao Finalizados
					aRankN[1,3]    += nTot1
					aRankN[nPos,3] += nTot1
				ElseIf ( cQAlVV09 )->( VV9_STATUS ) $ "CD" // Canceladas
					aRankC[1,3]    += nTot1
					aRankC[nPos,3] += nTot1
				EndIf
			EndIf
		EndIf
		( cQAlVV09 )->( dbCloseArea() )
	Next
	For ni := 1 to len(aRankT)
		aRankF[ni,4] := aRankT[ni,3]
		aRankN[ni,4] := aRankT[ni,3]
		aRankC[ni,4] := aRankT[ni,3]
	Next
	aSort(aRankT,1,,{|x,y| (1000000000-x[1])+x[3] > (1000000000-y[1])+y[3] })
	aSort(aRankF,1,,{|x,y| (1000000000-x[1])+x[3] > (1000000000-y[1])+y[3] })
	aSort(aRankN,1,,{|x,y| (1000000000-x[1])+x[3] > (1000000000-y[1])+y[3] })
	aSort(aRankC,1,,{|x,y| (1000000000-x[1])+x[3] > (1000000000-y[1])+y[3] })
	nPos := 1
	For ni := 1 to len(aRankT)
		If aRankT[ni,1] == 1
			aRankT[ni,1] := nPos++
		EndIf
	Next
	nPos := 1
	For ni := 1 to len(aRankF)
		If aRankF[ni,1] == 1
			aRankF[ni,1] := nPos++
		EndIf
	Next
	nPos := 1
	For ni := 1 to len(aRankN)
		If aRankN[ni,1] == 1
			aRankN[ni,1] := nPos++
		EndIf
	Next
	nPos := 1
	For ni := 1 to len(aRankC)
		If aRankC[ni,1] == 1
			aRankC[ni,1] := nPos++
		EndIf
	Next
	
	// Configura os tamanhos dos objetos
	aObjects := {}
	AAdd( aObjects, { 000, 020 , .T. , .F. } )//cabecalho
	AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox 1
	AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox 2
	AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox 3
	AAdd( aObjects, { 000, 000 , .T. , .T. } )//listbox 4
	AAdd( aObjects, { 000, 022 , .T. , .F. } )//rodape
	
	aInfo := {aSizeAut[1] , aSizeAut[2] , aSizeAut[3] , aSizeAut[4] , 2 , 2 }
	aPos  := MsObjSize (aInfo, aObjects,.F.)
	
	DEFINE MSDIALOG oRank FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] TITLE (cRTit+cEmpr) OF oMainWnd PIXEL STYLE DS_MODALFRAME STATUS
	oRank:lEscClose := .F.
	
	@ aPos[1,1],aPos[1,2] TO aPos[1,3],aPos[1,4]  LABEL (" "+STR0008+" ") OF oRank PIXEL
	
	@ aPos[1,1]+009,aPos[1,2]+075 SAY cFiltro SIZE 380,08 OF oRank PIXEL COLOR CLR_BLUE
	
	@ aPos[2,1]+002,aPos[2,2]+001 LISTBOX oLbRankT FIELDS HEADER (STR0022),(STR0021),(STR0050) COLSIZES 20,175,180 SIZE aPos[2,4]-aPos[2,2], aPos[2,3]-aPos[2,1] OF oRank PIXEL
	oLbRankT:SetArray(aRankT)
	oLbRankT:bLine := { || {IIf(aRankT[oLbRankT:nAt,1]>0,strzero(aRankT[oLbRankT:nAt,1],4)," "),aRankT[oLbRankT:nAt,2],;
	FG_AlinVlrs(Transform(aRankT[oLbRankT:nAt,3],"@E 999,999,999"))+space(4)+Transform((aRankT[oLbRankT:nAt,3]/aRankT[1,3])*100,"@E 9999")+"%" }}
	
	@ aPos[3,1]+002,aPos[3,2]+001 LISTBOX oLbRankF FIELDS HEADER (STR0022),(STR0021),(STR0052),(STR0051) COLSIZES 20,175,90,90 SIZE aPos[3,4]-aPos[3,2], aPos[3,3]-aPos[3,1] OF oRank PIXEL
	oLbRankF:SetArray(aRankF)
	oLbRankF:bLine := { || {IIf(aRankF[oLbRankF:nAt,1]>0,strzero(aRankF[oLbRankF:nAt,1],4)," "),aRankF[oLbRankF:nAt,2],;
	FG_AlinVlrs(Transform(aRankF[oLbRankF:nAt,3],"@E 999,999,999"))+space(4)+Transform((aRankF[oLbRankF:nAt,3]/aRankF[1,3])*100,"@E 9999")+"%"  ,;
	space(4)+Transform((aRankF[oLbRankF:nAt,3]/aRankF[oLbRankF:nAt,4])*100,"@E 9999")+"%" }}
	
	@ aPos[4,1]+002,aPos[4,2]+001 LISTBOX oLbRankN FIELDS HEADER (STR0022),(STR0021),(STR0053),(STR0051) COLSIZES 20,175,90,90 SIZE aPos[4,4]-aPos[4,2], aPos[4,3]-aPos[4,1] OF oRank PIXEL
	oLbRankN:SetArray(aRankN)
	oLbRankN:bLine := { || {IIf(aRankN[oLbRankN:nAt,1]>0,strzero(aRankN[oLbRankN:nAt,1],4)," "),aRankN[oLbRankN:nAt,2],;
	FG_AlinVlrs(Transform(aRankN[oLbRankN:nAt,3],"@E 999,999,999"))+space(4)+Transform((aRankN[oLbRankN:nAt,3]/aRankN[1,3])*100,"@E 9999")+"%"  ,;
	space(4)+Transform((aRankN[oLbRankN:nAt,3]/aRankN[oLbRankN:nAt,4])*100,"@E 9999")+"%" }}
	
	@ aPos[5,1]+002,aPos[5,2]+001 LISTBOX oLbRankC FIELDS HEADER (STR0022),(STR0021),(STR0054),(STR0051) COLSIZES 20,175,90,90 SIZE aPos[5,4]-aPos[5,2], aPos[5,3]-aPos[5,1] OF oRank PIXEL
	oLbRankC:SetArray(aRankC)
	oLbRankC:bLine := { || {IIf(aRankC[oLbRankC:nAt,1]>0,strzero(aRankC[oLbRankC:nAt,1],4)," "),aRankC[oLbRankC:nAt,2],;
	FG_AlinVlrs(Transform(aRankC[oLbRankC:nAt,3],"@E 999,999,999"))+space(4)+Transform((aRankC[oLbRankC:nAt,3]/aRankC[1,3])*100,"@E 9999")+"%"  ,;
	space(4)+Transform((aRankC[oLbRankC:nAt,3]/aRankC[oLbRankC:nAt,4])*100,"@E 9999")+"%" }}
	
	@ aPos[6,1]+007,aPos[6,4]-050 BUTTON oRankVolta PROMPT STR0044 OF oRank SIZE 45,10 PIXEL ACTION oRank:End()
	
	@ aPos[1,1]+009,aPos[1,2]+004 SAY STR0031 SIZE 30,08 OF oRank PIXEL COLOR CLR_BLUE
	@ aPos[1,1]+007,aPos[1,2]+035 MSCOMBOBOX oRankCombo VAR cComboR ITEMS aCombo VALID (nComboR:=IIf(cComboR==STR0004,1,2),lDClik:=.t.,oRank:End()) SIZE 27,07 OF oRank PIXEL COLOR CLR_BLUE
	
	@ aPos[6,1]+007,aPos[6,2]+004 SAY (STR0039+" "+Transform(dDataBase,"@D")+" "+left(time(),5)+STR0040) SIZE 80,08 OF oRank PIXEL COLOR CLR_RED
	
	//divide a janela em tres colunas.
	nTam := ( aPos[1,4] / 3 )
	
	@ aPos[6,1]+007,(nTam*1)+((((nTam*2)-(nTam*1))-150)/2) SAY UPPER(STR0020) SIZE 150,08 OF oRank PIXEL COLOR CLR_BLACK
	
	ACTIVATE MSDIALOG oRank CENTER
	If lDClik
		FS_RANKING(cRMar,cRGrp,cRMod,nComboR,cComboR)
	EndIf
EndIf
cFilAnt := cFilSALVA
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_FILIAIS³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Levanta Filiais                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_FILIAIS()
Local aVetAux      := {}
Local ni           := {}
Local aFilAtu      := FWArrFilAtu()
Local aSM0         := FWAllFilial( aFilAtu[3] , aFilAtu[4] , aFilAtu[1] , .f. )
Local cBkpFilAnt   := cFilAnt
Local nCont        := 0
Local aFWArrFilAtu := {}
Private oOk := LoadBitmap( GetResources(), "LBOK" )
Private oNo := LoadBitmap( GetResources(), "LBNO" )
For nCont := 1 to Len(aSM0)
	cFilAnt := aSM0[nCont]
	aFWArrFilAtu := FWArrFilAtu()
	ni := aScan(aEmpr,{|x| x[1] == cFilAnt })
	aAdd( aVetEmp, { (ni>0) , cFilAnt , aFWArrFilAtu[SM0_FILIAL] , FWFilialName() })
Next
cFilAnt := cBkpFilAnt
If Len(aVetEmp) > 1
	DEFINE MSDIALOG oDlgEmp FROM 05,01 TO 250,400 TITLE STR0017 PIXEL
	@ 001,001 LISTBOX oLbEmp FIELDS HEADER "",STR0009,STR0011 COLSIZES 10,15,50 SIZE 165,120 OF oDlgEmp ON DBLCLICK (aVetEmp[oLbEmp:nAt,1]:=!aVetEmp[oLbEmp:nAt,1]) PIXEL
	oLbEmp:SetArray(aVetEmp)
	oLbEmp:bLine := { || {  IIf(aVetEmp[oLbEmp:nAt,1],oOk,oNo) ,;
	aVetEmp[oLbEmp:nAt,3],;
	aVetEmp[oLbEmp:nAt,4] }}
	DEFINE SBUTTON FROM 001,170 TYPE 1  ACTION (oDlgEmp:End()) ENABLE OF oDlgEmp
	@ 002, 002 CHECKBOX oMacTod VAR lMarcar PROMPT "" OF oDlgEmp ON CLICK IIf( FS_TIK(lMarcar ) , .t. , ( lMarcar:=!lMarcar , oDlgEmp:Refresh() ) ) 	SIZE 70,08 PIXEL COLOR CLR_BLUE
	ACTIVATE MSDIALOG oDlgEmp CENTER
EndIf
If len(aVetEmp) == 1
	aVetEmp[1,1] := .t.
EndIf
For ni := 1 to len(aVetEmp)
	If aVetEmp[ni,1]
		aAdd( aVetAux, { aVetEmp[ni,2] , aVetEmp[ni,3] })
		cEmpr += Alltrim(aVetEmp[ni,2])+", "
	EndIf
Next
If len(aVetAux) > 1
	cEmpr := substr(cEmpr,1,len(cEmpr)-2)
EndIf
Return(aVetAux)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ FS_TIK   ³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ TIK das Filais                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_TIK(lMarcar)
Local ni := 0
Default lMarcar := .f.
For ni := 1 to Len(aVetEmp)
	If lMarcar
		aVetEmp[ni,1] := .t.
	Else
		aVetEmp[ni,1] := .f.
	EndIf
Next
oLbEmp:SetFocus()
oLbEmp:Refresh()
Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FS_ABRESQL³ Autor ³  Andre Luis Almeida   ³ Data ³ 11/06/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Monta cQuery para os SQLs da Consulta                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FS_ABRESQL(cTp,cAux1,cAux2,cAux3,cAux4,cAux5)
Local cQuery  := ""
Default cAux1 := ""
Default cAux2 := ""
Default cAux3 := ""
Default cAux4 := ""
Default cAux5 := ""
Do Case
	Case left(cTp,4) == "VV09" // Atendimentos ( VV9 / VV0 )
		If cTp == "VV09_1"
			cQuery := "SELECT VV9.VV9_NUMATE FROM "+RetSqlName("VV9")+" VV9 INNER JOIN "+RetSqlName("VV0")+" VV0 ON VV9.VV9_NUMATE=VV0.VV0_NUMTRA WHERE "
			cQuery += "VV9.VV9_FILIAL='"+xFilial("VV9")+"' AND VV0.VV0_FILIAL='"+xFilial("VV0")+"' AND VV9.VV9_DATVIS>='"+dtos(dDatIni)+"' AND VV9.VV9_DATVIS<='"+dtos(dDatFin)+"' AND "
			cQuery += "VV9.VV9_STATUS IN ('F','T','O','R','L','A','P','C','D') AND "
			If !Empty(cCodCli+cLojCli)
				cQuery += "VV9.VV9_CODCLI='"+cCodCli+"' AND VV9.VV9_LOJA='"+cLojCli+"' AND "
			EndIf
		ElseIf cTp == "VV09_2"
			cQuery := "SELECT * FROM "+RetSqlName("VV9")+" VV9 INNER JOIN "+RetSqlName("VV0")+" VV0 ON VV9.VV9_NUMATE=VV0.VV0_NUMTRA WHERE "
			cQuery += "VV9.VV9_FILIAL='"+xFilial("VV9")+"' AND VV0.VV0_FILIAL='"+xFilial("VV0")+"' AND VV9.VV9_NUMATE='"+cAux1+"' AND "
			If !Empty(cAux2)
				cQuery += "VV0.VV0_CODMAR='"+cAux2+"' AND "
			EndIf
			If !Empty(cAux3)
				cQuery += "VV0.VV0_GRUMOD='"+cAux3+"' AND "
			EndIf
			If !Empty(cAux4)
				cQuery += "VV0.VV0_MODVEI='"+cAux4+"' AND "
			EndIf
			If !Empty(cAux5)
				If cAux5 # "T"
					If cAux5 == "F"
						cQuery += "VV9.VV9_STATUS IN ('F','T') AND "
					ElseIf cAux5 == "C"
						cQuery += "VV9.VV9_STATUS IN ('C','D') AND "
					ElseIf cAux5 == "N"
						cQuery += "VV9.VV9_STATUS IN ('O','R','L','A','P') AND "
					EndIf
				Else
					cQuery += "VV9.VV9_STATUS IN ('F','T','O','R','L','A','P','C','D') AND "
				EndIf
			EndIf
		EndIf
		cQuery += "VV9.D_E_L_E_T_=' ' AND VV0.D_E_L_E_T_=' '"
	Case left(cTp,3) == "VV1" // Veiculos
		cQuery := "SELECT COUNT(VV1.VV1_CHAINT) QTDVEI FROM "+RetSqlName("VV1")+" VV1 INNER JOIN "+RetSqlName("VV2")+" VV2 ON "
		cQuery += "VV1.VV1_CODMAR=VV2.VV2_CODMAR AND VV1.VV1_MODVEI=VV2.VV2_MODVEI WHERE "
		cQuery += "VV1.VV1_FILIAL='"+xFilial("VV1")+"' AND VV2.VV2_FILIAL='"+xFilial("VV2")+"' AND "
		If cTp == "VV1_1"
			cQuery += "VV1.VV1_SITVEI IN ('0','4','5','6') AND " // Estoque ( 0-Estoque / 4-Consignado / 5-Transferido / 6-Reservado )
		ElseIf cTp == "VV1_2"
			cQuery += "VV1.VV1_SITVEI IN ('2','7') AND " // Pedidos ( 2-Em Transito / 7-Progresso )
		EndIf
		cQuery += "VV2.VV2_CODMAR='"+cAux1+"' AND VV2.VV2_GRUMOD='"+cAux2+"' AND "
		If !Empty(cAux3)
			cQuery += "VV2.VV2_MODVEI='"+cAux3+"' AND "
		EndIf
		cQuery += "VV1.D_E_L_E_T_=' ' AND VV2.D_E_L_E_T_=' '"
	Case cTp == "VV2" // Modelos de Veiculos
		cQuery := "SELECT VV2.VV2_DESMOD FROM "+RetSqlName("VV2")+" VV2 WHERE "
		cQuery += "VV2.VV2_FILIAL='"+xFilial("VV2")+"' AND VV2.VV2_CODMAR='"+cAux1+"' AND VV2.VV2_MODVEI='"+cAux2+"' AND VV2.D_E_L_E_T_=' '"
	Case cTp == "VVR" // Grupos de Modelos
		cQuery := "SELECT VVR.VVR_DESCRI FROM "+RetSqlName("VVR")+" VVR WHERE "
		cQuery += "VVR.VVR_FILIAL='"+xFilial("VVR")+"' AND VVR.VVR_CODMAR='"+cAux1+"' AND VVR.VVR_GRUMOD='"+cAux2+"' AND VVR.D_E_L_E_T_=' '"
	Case cTp == "SA1" // Cliente
		cQuery := "SELECT SA1.A1_NOME FROM "+RetSqlName("SA1")+" SA1 WHERE "
		cQuery += "SA1.A1_FILIAL='"+xFilial("SA1")+"' AND SA1.A1_COD='"+cAux1+"' AND SA1.A1_LOJA='"+cAux2+"' AND SA1.D_E_L_E_T_=' '"
	Case cTp == "SA3" // Vendedor
		cQuery := "SELECT SA3.A3_NOME FROM "+RetSqlName("SA3")+" SA3 WHERE "
		cQuery += "SA3.A3_FILIAL='"+xFilial("SA3")+"' AND SA3.A3_COD='"+cAux1+"' AND SA3.D_E_L_E_T_=' '"
EndCase
Return( cQuery )