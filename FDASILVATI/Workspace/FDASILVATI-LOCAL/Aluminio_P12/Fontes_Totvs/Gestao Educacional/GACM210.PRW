#INCLUDE "gacm210.ch"
#Include "Protheus.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA210   บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCadastrar operadores em Locais (Dar permissao p/ os locais) บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function GACM210() 
Local oDlg

Local aCab     	:= {"","C๓digo","Filial","Desc. Local"}
Local aTam		:= {5,30,10,50}

Local oBtnMarcar
Local oBtnDesmarcar 

Local _cUsuario := Space(06), _oUsuario, _cNome	:= Space(50), _oNome
Local _aPerm := ComboX3Box("JMT_TIPPER"),_cPerm := Space(TamSx3("JMT_TIPPER")[1]), _oPerm, cPermTit := AvSX3("JMT_TIPPER", 5)

Private oLbx
Private aLin   	:= {	{1,'','',0} }

Private oOk    	:= LoadBitMap(GetResources(), "LBTIK")       	// Bitmap utilizado no Lisbox  (Marcado)
Private oNo    	:= LoadBitMap(GetResources(), "LBNO")			// Bitmap utilizado no Lisbox  (Desmarcado)
Private oRed   	:= LoadBitMap(GetResources(), "BR_VERMELHO")

//FUNCAO QUE CARREGARAh O CONTEUDO DO LISTBOX
aLin :=	GACA210_04(_cUsuario)
If Len(aLin) > 0	
	DEFINE MSDIALOG oDlg TITLE STR0001 From 02,03 To 400,540 PIXEL //"Cadastro de Operadores"
	
		@015,005 TO 050,260 OF oDlg PIXEL
		
		@ 022,015 SAY STR0002 OF oDlg PIXEL //'Usuแrio:'
		@ 021,050 MSGET _oUsuario Var _cUsuario Picture '@!' SIZE 20,07 Valid GACA210_03(_cUsuario, @_cNome, @_cPerm, @_oPerm) F3('USR') OF oDlg PIXEL
		@ 021,083 MSGET _oNome Var _cNome Picture '@!' Size 163,07 When .F. OF oDlg PIXEL

		@ 035,015 SAY cPermTit OF oDlg PIXEL
		@ 034,050 ComboBox _oPerm Var _cPerm Items _aPerm Size 40,12 Of oDlg Pixel
	
		@174,161 BUTTON oBtnMarcar PROMPT STR0003  SIZE 48,12 ACTION (GACA210_05()) OF oDlg  PIXEL //"Marcar Todos"
		@174,209 BUTTON oBtnDesmarcar PROMPT STR0004 SIZE 48,12 ACTION (GACA210_06()) OF oDlg PIXEL //"Desmarcar Todos"
		  
		@051,005 TO 170,260 OF oDlg PIXEL
	
		_oNome:Refresh()
		oLbx:=TwBrowse():New(057,010,243,110,,aCab,aTam,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
		oLbx:lColDrag	:= .T.
		oLbx:nFreeze	:= 1
		oLbx:bLDblClick	:={ || ChgMarkLb(@oLbx,@aLin,{|| .T. }, .T.) }
		
		oLbx:SetArray(aLin)
		oLbx:bLine		:= { ||{IF(	oLbx:aArray[oLbx:nAt,1]>0,oOk,IF(oLbx:aArray[oLbx:nAt,1]<0,oNo,oRed)),;
									oLbx:aArray[oLbx:nAt][2],;
									oLbx:aArray[oLbx:nAt][3],;
									oLbx:aArray[oLbx:nAt][4],;
									oLbx:aArray[oLbx:nAt][5] } }
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, {|| GACA210_01(_cUsuario, _cPerm), GACA210_02(@_cUsuario, @_oUsuario, @_cNome, @_oNome), _oUsuario:SetFocus() }, {|| oDlg:End() }) CENTER
Else
	MsgInfo(STR0005) //"Nao existem Locais cadastrados."
EndIf	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA210_01บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava permissoes dos usuarios								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GACA210_01(_cCodigo, _cPerm)
Local nContador := 1, aArea:=GetArea()

	If MsgYesNo(STR0006) //"Confirma grava็ใo dos dados atuais?"
	
	//Verifica se existe dados de outras filiais na JMT, caso existir e nใo estiver selecionado, o mesmo sera excluido
	 		
		For nContador := 1 To Len(oLbx:aArray)
			DbSelectArea("JMT")
			DbSetOrder(1) //JMT_FILIAL, JMT_CODUSR, JMT_CODLOC
			If (DbSeek(oLbx:AARRAY[nContador][3]+_cCodigo+oLbx:AARRAY[nContador][2]))
					If oLbx:AARRAY[nContador][1] == -1 	 
						RecLock('JMT', .F.)
						JMT->(dbDelete())
						JMT->(msUnlock())
						
						//Caso tenha alterado somente campo Perm.Exec. Lim
					ElseIf oLbx:AARRAY[nContador][1] == 1 
						RecLock('JMT', .F.) 
						JMT->JMT_FILIAL := oLbx:aArray[nContador][3]
						JMT->JMT_CODUSR := _cCodigo
						JMT->JMT_CODLOC := oLbx:AARRAY[nContador][2]
						JMT->JMT_TIPPER := _cPerm
						JMT->(MsUnlock())   
					EndIf
			 ElseIf oLbx:AARRAY[nContador][1] == 1
					RecLock('JMT', .T.) 
					JMT->JMT_FILIAL := oLbx:aArray[nContador][3]
					JMT->JMT_CODUSR := _cCodigo
					JMT->JMT_CODLOC := oLbx:AARRAY[nContador][2]
					JMT->JMT_TIPPER := _cPerm
					JMT->(MsUnlock())
			EndIf
			
		
		Next

		MsgInfo(STR0007) //"Permiss๕es gravadas com sucesso."
	EndIF
		
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA210_02บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLimpa a tela para uma nova opera็ใo						  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GACA210_02(_cUsuario, _oUsuario, _cNome, _oNome)
	_cUsuario :=Space(06)
	_cNome:=Space(50)
	_oUsuario:Refresh()
	_oNome:Refresh()
	GACA210_06()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA210_03บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o Get do Campo Codigo do Usuario					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GACA210_03(_cCodigo, _cNome, _cPerm, _oPerm)
Local aArea := GetArea(), lRet := .T., aLin2:={}

	_cNome := UsrFullName(_cCodigo)

	If UsrExist(_cCodigo)
		aLin2 := GACA210_04(_cCodigo, @_cPerm)
		oLbx:Refresh()		
		_oPerm:Refresh()
	Else
		_cNome := ""
		lRet := .F.
	EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA210_04บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCarrega lista de Locais 									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GACA210_04(cCodigo, _cPerm) 
// cCodigo --> Codigo do Usuario Microsiga
Local aList := {}, aArea := GetArea(), nContador:=1, _cUNome := UsrFullName(cCodigo)

	DbSelectArea("JA3") //Tabela de Locais
	DbSetOrder(2) //Ordem por Descri็ใo
	
	DbGoTop()
	Do While !EOF() //Carrega todos os locais dentro da lista
		If JA3->JA3_ACERVO == "1" .Or. JA3->JA3_ACERVO == "3"
			Aadd(aList, {-1,JA3_CODLOC,JA3_FILIAL,JA3_DESLOC,0} )
		EndIf
		DbSKip()
	EndDo

	If Alltrim(cCodigo) != "" //Codigo do Usuario
		If AllTrim(_cUNome) == ""
			MsgInfo(STR0009) //"O c๓digo de usuแrio nใo estแ correto. Por favor, verifique!"
		EndIf
	EndIf

	If Alltrim(_cUNome) != "" //Nome do Usuario
		DbSelectArea("JMT")
		DbSetOrder(1)//JMT_FILIAL, JMT_CODUSR, JMT_CODLOC
		//If JMT->(DbSeek(xFilial()+cCodigo)) // Cod Usuario + Cod Local
		If JMT->(DbSeek(oLbx:AARRAY[nContador][3]+cCodigo)) // Cod Usuario + Cod Local
			_cPerm := JMT_TIPPER
		EndIf
		For nContador := 1 To Len(oLbx:AARRAY)
			//If JMT->(DbSeek(xFilial()+cCodigo+oLbx:AARRAY[nContador][2])) // Cod Usuario + Cod Local
			If JMT->(DbSeek(oLbx:AARRAY[nContador][3]+cCodigo+oLbx:AARRAY[nContador][2])) // Cod Usuario + Cod Local
				//Se achou, possui acesso ao local
				oLbx:AARRAY[nContador][1] := 1
			Else                              
				//Se nao achou, nao possui acesso ao local
				oLbx:AARRAY[nContador][1] := -1
			EndIf
		Next
	EndIf
	
RestArea(aArea)			
Return aList
                                          	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA210_05บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMarca todos os Locais da lista 							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function GACA210_05()
Local nContador := 1
	For nContador := 1 To Len(oLbx:AARRAY)
		oLbx:AARRAY[nContador][1] := 1
	Next 
	oLbx:Refresh()
Return			

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGACA210_06บAutor  ณ Itamar Oliveira    บ Data ณ 19/10/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณDesmarca todos os Locais da lista 					      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGAC                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function GACA210_06()
Local nContador := 1
	
	For nContador := 1 To Len(oLbx:AARRAY)
		oLbx:AARRAY[nContador][1] := -1
	Next 
	oLbx:Refresh()
Return
