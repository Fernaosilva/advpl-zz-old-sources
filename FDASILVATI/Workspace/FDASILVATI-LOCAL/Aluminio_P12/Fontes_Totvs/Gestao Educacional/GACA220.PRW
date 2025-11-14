#Include "Protheus.CH"
#Include "GACA220.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA220   บAutor  ณ Itamar Oliveira    บ Data ณ 20/10/05    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณTela para sele็ใo de Locais                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GACA220()
Local _cUsuario := __cUserID //Codigo do Usuario Corrente
Local oDlg
Local aCab     	:= {"","C๓digo","Desc. Local"}
Local aTam		:= {5,30,50}
Local oOk    	:= LoadBitMap(GetResources(), "LBTIK")       	// Bitmap utilizado no Lisbox  (Marcado)
Local oNo    	:= LoadBitMap(GetResources(), "LBNO")			// Bitmap utilizado no Lisbox  (Desmarcado)
Local oRed   	:= LoadBitMap(GetResources(), "BR_VERMELHO")
Local aLin   	:= {	{1,'','',0} }
Local lOk 		:= .F.
Local _cLocal 	:= Space(30)
Local nPos		:= 0
Local lLoad		:= IsInCallStack("GACLoad") //Verifica se a rotina foi chamada via GACLOAD
Private oLbx

if !TCCanOpen( RetSQLName("JMT") )
	Return
endif

//FUNCAO QUE CARREGARAH O CONTEUDO DO LISTBOX
aLin :=	GACA220_02(_cUsuario)

If Len(aLin) > 0 
	If Len(aLin) == 1	 //Se o usuario possuir acesso somente a 1 local nao mostrar tela para selecao
		GacxSetLoc(aLin[1][2]) //Codigo do Local
		_cLocal	  := aLin[1][3] //Descricao do Local

		If !lLoad
		    MsgInfo(STR0005 + Alltrim(aLin[1][2]) + "-" + AllTrim(_cLocal) + STR0006)
		EndIf
	Else
		DEFINE MSDIALOG oDlg TITLE STR0003 From 02,03 To 260,440 PIXEL STYLE DS_MODALFRAME //"Selecione o Local desejado"
			@015,005 TO 125,215 OF oDlg PIXEL
		
			oLbx:=TwBrowse():New(021,010,200,100,,aCab,aTam,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
			oLbx:lColDrag	:= .T.
			oLbx:nFreeze	:= 1
			oLbx:bChange	:={ || GACA220_03(), aLin[oLbx:nAt][1] := 1, _cLocal := aLin[oLbx:nAt][3], oLBX:Refresh()}
			
			oLbx:SetArray(aLin)
			oLbx:bLine		:= { ||{IF(	oLbx:aArray[oLbx:nAt,1]>0,oOk,IF(oLbx:aArray[oLbx:nAt,1]<0,oNo,oRed)),;
										oLbx:aArray[oLbx:nAt][2],;
										oLbx:aArray[oLbx:nAt][3],;
										oLbx:aArray[oLbx:nAt][4] } }
										
			If GacxGetLoc() = Nil
				oLbx:AARRAY[1][1] := 1 //Deixa o primeiro item selecionado
				GacxSetLoc(oLbx:AARRAY[1][2])
			Else
				nPos := Ascan(oLbx:AARRAY, {|x| x[2] == GacxGetLoc() } )
				If nPos > 0
					oLbx:AARRAY[nPos][1] := 1
					oLbx:nAt := nPos
				Else
					oLbx:AARRAY[1][1] := 1 //Deixa o primeiro item selecionado
				EndIf
	
			EndIf
			
			If nPos > 0
				_cLocal	  := oLbx:AARRAY[nPos][3]
			Else
				_cLocal	  := oLbx:AARRAY[1][3]
			EndIf
			
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| lOk := .T., If(GacxGetLoc() = Nil, GACA220_01(), GacxSetLoc(oLbx:AARRAY[oLbx:nAt][2]) ), oDlg:End() }, {|| If(GacxGetLoc() = Nil, GACA220_01(), Nil), oDlg:End() }) CENTER VALID lOk
	EndIf
Else
	GacxSetLoc("")
	MsgInfo(STR0004) //"Nao existem Locais cadastrados. Voc๊ nใo consiguirแ realizar algumas opera็๕es."
EndIf

If "MP8" $ oApp:cVersion
	If !SetMdiChild()
		If GacxGetLoc() != ""
			If At("-", oMainWnd:oBar:cMsgDef) > 0
				oMainWnd:oBar:cMsgDef := AllTrim(Left(oMainWnd:oBar:cMsgDef, At("-", oMainWnd:oBar:cMsgDef) -1))
			EndIf
			oMainWnd:oBar:cMsgDef := oMainWnd:oBar:cMsgDef + ' - ' + Rtrim(_cLocal)
			oMainWnd:oBar:Refresh()
		EndIf
	EndIf
EndIf
		
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA220_02บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSeta a variavel cLocalLog com o valor do local escolhido	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GACA220_01()
Local nContador := 1 

 	For nContador := 1 To Len(oLbx:AARRAY)
		If oLbx:AARRAY[nContador][1] == 1
			GacxSetLoc(oLbx:AARRAY[nContador][2])
		EndIf
	Next 
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA220_02บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega lista de Locais permitidos para o usuario logado	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GACA220_02(cCodigo) 
// cCodigo --> Codigo do Usuario Microsiga
Local aList := {}, aArea := GetArea(), _cQuery := ""

	_cQuery := "Select JA3.JA3_CODLOC, JA3.JA3_DESLOC "
	_cQuery += "From " + RetSQLName("JMT") + " JMT, "
	_cQuery += RetSQLName("JA3") + " JA3 "
	_cQuery += "Where JMT.D_E_L_E_T_ <> '*' And "
	_cQuery += "JMT.JMT_CODLOC = JA3.JA3_CODLOC And "
	_cQuery += "JMT.JMT_FILIAL = '" + xFilial("JMT") + "' And "
	_cQuery += "JMT.JMT_CODUSR = '" + cCodigo + "' And "
	_cQuery += "JA3.JA3_ACERVO IN ('1','3')"
	
	_cQuery := ChangeQuery( _cQuery )
	dbUseArea(.T.,"TopConn",TCGenQry(,,_cQuery),"TMPGAC",.F.,.F.)


	DbGoTop()
	Do While !EOF() //Carrega todos os locais que o usuario tem acesso dentro da listas
		Aadd(aList, {-1,JA3_CODLOC,JA3_DESLOC,0} )
		DbSKip()
	EndDo
	
	TMPGAC->(DbCloseArea())
	
RestArea(aArea)			
Return aList

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA220_03บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDesmarca todos os Locais da lista 					      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GACA220_03()
Local nContador := 1
	For nContador := 1 To Len(oLbx:AARRAY)
		oLbx:AARRAY[nContador][1] := -1
	Next 
	oLbx:Refresh()
Return
