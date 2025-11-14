#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ F050ROT  ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ponto de Entrada que adiciona opcoes na rotina do contas a   ³±±
±±³          ³ pagar														³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Contas a Pagar - Chamado 258639								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista        ³  Data  ³Chamado³ Manutencao Efetuada                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³Marcos Vieira MRC³26/05/16³346263 ³ PROJETO A021/14 - INTEGRACAO FINNET  ³±±
±±³                 ³        ³       ³ Adiciona Opcao Visualiza aprovadores ³±±
±±³                 ³        ³       ³ dos borderos liberados no menu Contas³±±
±±³                 ³        ³       ³ a pagar.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function F050ROT()

//Variaveis Locais
Local _aRetBut := ParamIxb

//Adiciona opcao
aAdd ( _aRetBut , { "Cod.Barras" 		, "U_F050CODB()" , 0 , 4 })
aAdd ( _aRetBut , { "Vis.Aprov.Bord." 	, "U_F050VBOR()" , 0 , 5 })	// Marcos Vieira - Chamado 346263 - Projeto FINNET.

Return _aRetBut

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ F050CODB ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/05/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Abre janela para digitação do codigo de barras				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Contas a Pagar - Chamado 258639								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function F050CODB()

//Variaveis Locais
Local _lTudoOk := .T.
Local _aTamSX3 := TamSX3("E2_CODBAR")
Local _oCodBar
Local _oVencto 
Local _oVencReal

//Variaveis Privadas
Private _cCodBar  := SPACE(_aTamSX3[1])
Private _dVencto  := StoD("")
Private _dVencReal:= StoD("")
Private _lGrv := .F.
Private _oDlg

//Verifica se o titulo esta em bordero
If !Empty(SE2->E2_NUMBOR)
	_lTudoOk := .F.
	Help(" ",1,"F050BORD",,"Esete título não pode ser alterado pois o mesmo se encontra em um borderô." ,1,0)
	Return
EndIf

//Verifica se o titulo tem saldo
If SE2->E2_SALDO = 0
	_lTudoOk := .F.
	Help(" ",1,"FA050BAIXA")
	Return 
EndIf

//Se tudo Ok abre janela
If _lTudoOk

	//Atualiza as variaveis
	_cCodBar   := SE2->E2_CODBAR
	_dVencto   := SE2->E2_VENCTO
	_dVencReal := SE2->E2_VENCREA

	//Janela para digitacao do codigo de barras
	DEFINE MSDIALOG _oDlg TITLE "Código de Barras" FROM 257,204 TO 415,670 PIXEL
   	@ 003,002 TO 050,234 OF _oDlg PIXEL
   	@ 052,002 TO 076,234 OF _oDlg PIXEL
	@ 012,010 SAY "Código de Barras:" SIZE 049,010 COLOR CLR_RED PIXEL OF _oDlg
	@ 012,060 MSGET _oCodBar Var _cCodBar PICTURE "@!" SIZE 165,10 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 032,010 SAY "Vencimento:" SIZE 049,010 COLOR CLR_RED PIXEL OF _oDlg
	@ 032,060 MSGET _oVencto Var _dVencto SIZE 040,10 VALID !Empty(_dVencto) ON CHANGE _dVencReal:=DataValida(_dVencto,.T.) COLOR CLR_BLACK PIXEL OF _oDlg
	@ 032,135 SAY "Vencto Real:" SIZE 049,010 COLOR CLR_RED PIXEL OF _oDlg
	@ 032,185 MSGET _oVencReal Var _dVencReal SIZE 040,10 COLOR CLR_BLACK WHEN .F. PIXEL OF _oDlg
	DEFINE SBUTTON FROM 058,200 TYPE 1 ACTION F050GRAV() ENABLE OF _oDlg
	DEFINE SBUTTON FROM 058,170 TYPE 2 ACTION _oDlg:End() ENABLE OF _oDlg
	ACTIVATE MSDIALOG _oDlg CENTERED 

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ F050GRAV ³ Autor ³ Felipe Geraldo        ³ Data ³ 29/06/2013 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Envia email aos aprovadores									³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum								                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum														³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function F050GRAV()

//Variaveis Locais
Local _nValor  := 0
Local _cFatVen := ""
Local _cCodTmp := _cCodBar
Local _lTudoOk := .T.

//Busca o valor no codigo de barras
If Len(Alltrim(_cCodBar)) = 44 
	_nValor := Val(Substr(_cCodBar,10,10)) * 0.01                     
ElseIf Len(Alltrim(_cCodBar)) = 47 
	_nValor := Val(Substr(_cCodBar,38,10)) * 0.01
EndIf

//Validacao do codigo de barras
If Len(Alltrim(_cCodBar)) < 44
	_lTudoOk := .F.
	MsgInfo( "Código de barras inválido!!! Possui menos de 44 dígitos. Verifique a leitura!!!" , "Inválido 1" )
ElseIf Len(Alltrim(_cCodBar)) > 44 .AND. Len(Alltrim(_cCodBar)) < 47
	_lTudoOk := .F.
	MsgInfo( "Código de barras inválido!!! Possui menos de 47 dígitos. Verifique a leitura!!!" , "Inválido 2" )
ElseIf Len(Alltrim(_cCodBar)) = 44 .AND. SE2->(E2_SALDO + E2_ACRESC - E2_DECRESC) <> _nValor
	_lTudoOk := .F.
	MsgInfo( "Valor do código de barras diverge do valor do título. Favor verificar!!!" , "Inválido 3" )
ElseIf _nValor > 0 .and. SE2->(E2_SALDO + E2_ACRESC - E2_DECRESC) <> _nValor
	_lTudoOk := .F.
	MsgInfo( "Valor do código de barras diverge do valor do título. Favor verificar!!!" , "Inválido 4" )
ElseIf Empty(_dVencto) .OR. Empty(_dVencReal)
	_lTudoOk := .F.
	MsgInfo( "Data de vencimento não informada ou inválida. Favor verificar!!!" , "Inválido 5" )
ElseIf Len(Alltrim(_cCodBar)) = 44 .AND. ( Round(_nValor,0) = 0 .OR. SE2->E2_SALDO + SE2->E2_ACRESC - SE2->E2_DECRESC = _nValor )
	If SE2->(Reclock("SE2",.F.))
		SE2->E2_CODBAR  := Alltrim(_cCodBar)
		SE2->E2_CRWBARR := Alltrim(_cCodBar)
		SE2->E2_VENCTO  := _dVencto
		SE2->E2_VENCREA := _dVencReal
		SE2->(MsUnlock())
		MsgInfo( "Alteração gravada com sucesso!!!" , "Sucesso" )
	Else
		MsgInfo( "O título selecionado está em uso por outro usuário. Alteração não será permitida!!!" , "Em uso" )
	EndIf
	_oDlg:End()
	Return
EndIf

//Se tudo Ok
If _lTudoOk

	//Monta o codigo de barras
	_cFatVen := Substr(_cCodTmp,34,14)  //Campo referente ao fator de vencimento e valor.  
	_cFatVen := Iif(Len(Alltrim(_cFatVen))< 14,Replicate("0",14),_cFatVen)
	_cCodBar := Substr(_cCodTmp,01,03)  //Codigo do banco destino.
	_cCodBar += Substr(_cCodTmp,04,01)  //Digito verificador do codigo de barras.  
	_cCodBar += Substr(_cCodTmp,33,01)  //Digito verificador do codigo de barras.  
	_cCodBar += _cFatVen                 //Campo referente ao fator de vencimento e valor.  
	_cCodBar += Substr(_cCodTmp,05,05)  //Campo livre.   
	_cCodBar += Substr(_cCodTmp,11,10)  //Campo livre.  
	_cCodBar += Substr(_cCodTmp,22,10)  //Campo livre.  
	
	//Grava o codigo de barras
	If SE2->(Reclock("SE2",.F.))
		SE2->E2_CODBAR  := Alltrim(_cCodBar)
		SE2->E2_CRWBARR := Alltrim(_cCodBar)
		SE2->E2_VENCTO  := _dVencto
		SE2->E2_VENCREA := _dVencReal
		SE2->(MsUnlock())
		MsgInfo( "Alteração gravada com sucesso!!!" , "Sucesso" )
	Else
		MsgInfo( "O título selecionado está em uso por outro usuário. Alteração não será permitida!!!" , "Em uso" )
	EndIf
	
	//Fecha a janela
	_oDlg:End()
	
EndIf

Return 



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ F050VBOR ³ Autor ³ Marcos Vieira         ³ Data ³ 26/05/2016 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualiza bordero e seus aprovadores          				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Contas a Pagar - Chamado 346263								³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³        ³       ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function F050VBOR()

Local _aAreaAtu := GetArea()

Private _oDlg    := Nil
Private _cTitulo := "Aprovação de Pagamento - Visualiza Bordero"
Private _cLine   := "" 
Private _lCont   := .T. 
Private _aVetor  := {}
Private oLbx     := Nil
Private oTimer   := Nil   
Private cNumBor  := SE2->E2_NUMBOR
Private cPortado := ""
Private cModBor  := ""
Private cTipoBor := ""
Private cEmisBor := ""
Private cUsuLN1  := ""
Private cUsuLN2  := ""
Private cTipoSEA := ""
Private nVlrBor  := 0
Private nVlrTit  := 0
Private nOpc     := 0   

//Verifica se o titulo esta em bordero
If Empty(SE2->E2_NUMBOR)	
	Help(" ",1,"F050VBOR",,"Este título não esta relacionado a um borderô." ,1,0) 
	_lCont := .F.
Else
	If Empty(SE2->E2_A_APRN1)
		Help(" ",1,"F050VBOR",,"Este título não foi aprovado em Nivel 1." ,1,0)
		_lCont := .F.    
	ElseIf Empty(SE2->E2_A_APRN2)
		Help(" ",1,"F050VBOR",,"Este título não foi aprovado em Nivel 2." ,1,0)
		_lCont := .F.   
	Endif		
EndIf

If !_lCont
	RestArea(_aAreaAtu)
	Return()
Endif                     

//Guarda dados do bordero
dbSelectArea("SEA")
dbSetOrder(1)
If dbSeek( xFilial("SEA") + cNumBor )
	cEmisBor := DtoC(SEA->EA_DATABOR)
	cPortado := SEA->EA_PORTADO + " - " + Alltrim( Posicione("SA6",1,xFilial("SA6") + SEA->EA_PORTADO , "A6_NOME") )
	cModBor  := SEA->EA_MODELO  + " - " + Alltrim( Posicione("SX5",1,xFilial("SX5") + "58" + SEA->EA_MODELO  , "X5_DESCRI") )
	cTipoBor := SEA->EA_TIPOPAG + " - " + Alltrim( Posicione("SX5",1,xFilial("SX5") + "59" + SEA->EA_TIPOPAG , "X5_DESCRI") )
	cTipoSEA := Iif(Alltrim(SEA->EA_TIPO)=="NF",Space(TamSX3("ZD_TIPO")[1]),SEA->EA_TIPO)
EndIf

//Percorre todos os titulos do bordero
dbSelectArea("SE2")
dbSetOrder(15)
dbSeek( xFilial("SE2") + cNumBor )
While SE2->(!Eof()) .AND. xFilial("SE2") == SE2->E2_FILIAL .AND. cNumBor == SE2->E2_NUMBOR
	
	//Posiciona no Fornecedor do titulo
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSeek (xFilial("SA2") + SE2->E2_FORNECE + SE2->E2_LOJA)
	
	cUsuLN1 := SE2->E2_A_APRN1
	cUsuLN2 := SE2->E2_A_APRN2
	
	If SE2->E2_MOEDA=1 
		nVlrTit := SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE
	Else
		nVlrTit := (SE2->E2_SALDO - SomaAbat(SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,"P",SE2->E2_MOEDA,dDataBase,SE2->E2_FORNECE,SE2->E2_LOJA)+SE2->E2_SDACRES-SE2->E2_SDDECRE) * SE2->E2_TXMOEDA
	EndIf
	
	nVlrBor += nVlrTit
	
	aAdd(_aVetor,{SE2->E2_PREFIXO ,; 
	  		SE2->E2_NUM ,;
			SE2->E2_PARCELA ,;
			SE2->E2_TIPO ,;
			Alltrim(SA2->A2_BANCO) ,; 
			Alltrim(SA2->A2_AGENCIA) ,; 
			Alltrim(SA2->A2_NUMCON) ,;
			Alltrim(SA2->A2_CGC) ,; 
			Alltrim(SA2->A2_COD) + "/" + Alltrim(SA2->A2_LOJA) + "-" + Alltrim(SA2->A2_NOME) ,; 
			dToC(SE2->E2_VENCORI) ,;
  			dToC(SE2->E2_VENCREA) ,; 
  			Alltrim(Transform( nVlrTit , X3Picture("E2_SALDO"))) ,;
   			cUsuLN1 ,; 
   			cUsuLN2 ,; 
   			Alltrim(SE2->E2_HIST) ,;
   			SE2->(Recno()) })
   				  
	dbSelectArea("SE2")
	SE2->(dbSkip())
	
Enddo

For _ni:=1 To 15
	If _ni = 1
		_cLine += "{_aVetor[oLbx:nAt]["+AllTrim(Str(_ni))+"]"
	Else
		_cLine += ",_aVetor[oLbx:nAt]["+AllTrim(Str(_ni))+"]"   
	EndIf
Next
_cLine += "}"
_bLine := &("{|| "+_cLine+"}")

If Len(_aVetor) = 0

	aAdd(_aVetor,{Space(TamSX3("EA_PREFIXO")[1]) ,; 
	              Space(TamSX3("EA_NUM")[1]) ,;
				  Space(TamSX3("EA_PARCELA")[1]) ,;
				  Space(TamSX3("EA_TIPO")[1]) ,;
				  Space(TamSX3("A2_BANCO")[1]) ,; 
				  Space(TamSX3("A2_AGENCIA")[1]) ,; 
				  Space(TamSX3("A2_NUMCON")[1]) ,;
				  Space(TamSX3("A2_CGC")[1]) ,; 
				  Space(TamSX3("A2_COD")[1]) + Space(TamSX3("A2_LOJA")[1]) + Space(TamSX3("A2_NOME")[1]) ,; 
				  Space(8) ,;
  				  Space(8) ,; 
  				  Transform(0, X3Picture("E2_SALDO")) ,; 
   				  Space(TamSX3("ZD_USULIB")[1]) ,; 
   				  Space(TamSX3("ZD_USULIBF")[1]),; 
   				  Space(TamSX3("E2_HIST")[1]) ,;
   				  0 })

EndIf

DEFINE MSDIALOG _oDlg TITLE _cTitulo FROM 0,0 TO 500,900 PIXEL
@ 010,030 SAY "Bordero"	    SIZE 50,009 OF _oDlg PIXEL
@ 010,060 MSGET cNumBor     Size 50,009 OF _oDlg PIXEL When .F.
@ 010,120 SAY "Dt.Bordero"	SIZE 50,009 OF _oDlg PIXEL
@ 010,150 MSGET cEmisBor    Size 50,009 OF _oDlg PIXEL When .F.
@ 010,220 SAY "Portador"	SIZE 50,009 OF _oDlg PIXEL
@ 010,250 MSGET cPortado    Size 150,009 OF _oDlg PIXEL When .F.
@ 025,030 SAY "Modelo"	    SIZE 50,009 OF _oDlg PIXEL
@ 025,060 MSGET cModBor     Size 150,009 OF _oDlg PIXEL When .F.
@ 025,220 SAY "Tipo"    	SIZE 50,009 OF _oDlg PIXEL
@ 025,250 MSGET cTipoBor    Size 150,009 OF _oDlg PIXEL When .F.
@ 040,010 LISTBOX oLbx FIELDS HEADER "Prefixo","Numero","Parcela","Tipo","Banco","Agencia","Num.CC","Cnpj","Beneficiario","Venc.Orig.","Venc.Real","Vlr.Pagar","Usu.Lib.N1","Usu.Lib.N2","Historico" SIZE 430,180 OF _oDlg PIXEL ON DBLCLICK( FIN50SE2(_aVetor[oLbx:nAt,17]) )

If Len(_aVetor) = 0
	aAdd(_aVetor,{"","","","","","","","","","","","","","","",0})
EndIf
oLbx:SetArray(_aVetor)
oLbx:bLine := _bLine 
oLbx:Refresh()

@ 230,010 SAY "TOTAL DO BORDERO: " + Alltrim(Transform(nVlrBor, "@E 99999,999,999.99")) SIZE 150,009 OF _oDlg PIXEL
@ 230,350 BUTTON "&"+"Imprimir" SIZE 44, 11 ACTION U_ALUFIN20() Of _oDlg PIXEL 
@ 230,395 BUTTON "&"+"Fechar"   SIZE 44, 11 ACTION _oDlg:End()  Of _oDlg PIXEL 

ACTIVATE MSDIALOG _oDlg CENTER

RestArea(_aAreaAtu)

Return