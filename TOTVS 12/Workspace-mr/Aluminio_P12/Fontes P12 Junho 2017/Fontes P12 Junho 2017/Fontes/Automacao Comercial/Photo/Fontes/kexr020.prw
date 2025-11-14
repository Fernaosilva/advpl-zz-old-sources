#INCLUDE "Rwmake.ch"
#Include "Kexa730.ch" // Mantido o ch do kexa730 em funcao dos parametros
                       // que estao sendo gravados no arquivo texto 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ KEXA020H   ³ Autor ³ Ronaldo               ³ Data ³ 20/05/02 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Imprime etiquetas na precificacao em lote, onde e utilizada  ³ ±±
±±³			 ³ uma configuracao padrao (MV_ETIQPAD) para o formulario e na  ³ ±±
±±³			 ³ impressao da etiqueta de cada cliente e utilizada a configu- ³ ±±
±±³			 ³ racao que esta no cadastro de cliente (A1_ETIQUE).				 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja - Belcolor 			   	                            ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXR020(_aCols)

Local _lPrint := .T.,_nX	// Retorna se realiza Print
Local _nC,_nL              	// Controle de For
Local aRegs       := {}  	// Array com registros
Local _nE					// Controle de For
Local aCumCli	  := {}    	// Armazena os códigos de clientes que nao possuem modelo de etiqueta
Local lAchou 	  := .F.   	// Controle para achar o codigo no array aCumCli
Local cClientes   := "" 	// Armazena os códigos de clientes que nao possuem modelo de etiqueta
Local ny          := 0   
Local nX 		  := 0
Local _nLin 	  := 0

Private titulo     := PadC(OemToAnsi(STR0051),74)
Private cDesc1     := PadC(OemToAnsi(STR0052),74)
Private cDesc2     := ""
Private cDesc3     := ""
Private aReturn    := {}
Private nomeprog   := "KEXR020"
Private Wnrel      := "KEXR020"
Private nLastKey   := 0
Private lSaida     := .t.

Private _aModEtiqP := {}
Private _cPortaImp := GetNewPar("MV_ETIPORT","LPT1")
Private aReturn    //:= { "", 1, "" , 2, 1, _cPortaImp , "",IndexOrd() }
Private _cEnvelope,_cCodCli,_cLoja
Private _cEnvAtu := "",_cCliAtu := "",_cLojaAtu := ""
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas pelos Paramentros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _TotCarreir := 0
Private _TotLinCarc := 0
Private _nTotLinhas := 0
Private _nTotEspHor := 0
Private _nTotEspaca := 0

Private _nLinha     := 0
Private _nLinhaT    := 0
Private  _nFaltaLin := 0
Private _aEtiquetas := {}

Private cPerg := "KER020"
Private cString := "PA2"
Private cTamanho := "G"
Private dDataEnvel		//Data da ultima precificacao
Private dDatPrec  
Private dDatProd  
Private lProduz   

Private _aNewEtq := {}
Private _nCol    := 0

Private _nColEx := 0,nColEx := 0
Private _nLinEx := 0,_nLinT := 0
Private _nColEtq:= 0

Private _cModPad  := ""		//Modelo da etiqueta padrao MV_ETIQPAD que sera utilizado caso o cliente
									//nao possua modelo cadastrado ou o mesmo esteja incorreto

Public _cModEtiq  := GetNewPar("MV_ETIQPAD" ,"SIGA.ETQ")
Public _cEnvPrec                                             

#Define CTRL Chr(13)+Chr(10)

If Alltrim(FunName()) == "KEXR020"		//impressao pelo menu
	
	aReturn   := {OemToAnsi(STR0006), 1,OemToAnsi(STR0007), 1, 2, 1, "",1 }   //Zebrado ### Administracao
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ "Lote de            ?" ³
	//³ "Lote ate           ?" ³
	//³ "Envelope de        ?"	³
	//³ "Envelope ate       ?" ³
	//³ "Do Cliente         ?" ³
	//³ "Da Loja            ?" ³
	//³ "Ate o Cliente      ?" ³
	//³ "Ate a Loja         ?" ³
	//³ "Da Data Precif.    ?" ³
	//³ "Ate Data Precif.   ?" ³	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	AADD(aRegs,{cPerg,"01",STR0071,STR0071,STR0071,"mv_ch1","C",06,0,0,"G","","mv_par01",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 						// "Lote de            ?"
	AADD(aRegs,{cPerg,"02",STR0072,STR0072,STR0072,"mv_ch2","C",06,0,0,"G","(mv_par02>=mv_par01)","mv_par02",""         ,""         ,""      ,""             ,"",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Lote ate           ?"
	AADD(aRegs,{cPerg,"03",STR0073,STR0073,STR0073,"mv_ch3","C",10,0,0,"G","","mv_par03",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","",""}) 							// "Envelope de        ?"
	AADD(aRegs,{cPerg,"04",STR0074,STR0074,STR0074,"mv_ch4","C",10,0,0,"G","(mv_par04>=mv_par03)","mv_par04",""         ,""         ,""      ,""     ,"",""         ,"","","","","","","","","","","","","","","","","","","",""}) 				// "Envelope ate       ?"
	AADD(aRegs,{cPerg,"05",STR0075,STR0075,STR0075,"mv_ch5","C",06,0,0,"G","","mv_par05",""         ,""         ,""      ,""               ,"",""         ,"","","","","","","","","","","","","","","","","","","SA1",""}) 						// "Do Cliente         ?"
	AADD(aRegs,{cPerg,"06",STR0076,STR0076,STR0076,"mv_ch6","C",02,0,0,"G","","mv_par06",""         ,""         ,""      ,""         ,"",""         ,"","","","","","","","","","","","","","","","","","","",""}) 									// "Da Loja            ?"
	AADD(aRegs,{cPerg,"07",STR0077,STR0077,STR0077,"mv_ch7","C",06,0,0,"G","(mv_par07>=mv_par05)","mv_par07",""         ,""         ,""      ,"","",""         ,"","","","","","","","","","","","","","","","","","","SA1"   ,""}) 				// Ate o Cliente
	AADD(aRegs,{cPerg,"08",STR0078,STR0078,STR0078,"mv_ch8","C",02,0,0,"G","(mv_par08>=mv_par06)","mv_par08",""         ,""         ,""      ,"","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 					// "Ate a Loja         ?"
	AADD(aRegs,{cPerg,"09",STR0079,STR0079,STR0079,"mv_ch9","D",08,0,0,"G","","mv_par09",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) 						// "Da Data Precif.    ?"
	AADD(aRegs,{cPerg,"10",STR0080,STR0080,STR0080,"mv_chA","D",08,0,0,"G","(mv_par10>=mv_par09)","mv_par10",""         ,""         ,""      ,"dtoc(dDatabase)","",""         ,"","","","","","","","","","","","","","","","","","",""   ,""}) // "Ate Data Precif.   ?"
	
	ValidPerg(aRegs,cPerg)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica as perguntas selecionadas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Pergunte(cPerg,.F.)
	
Else		//impressao pela precificacao por lote
	
	aReturn  := { "", 1, "" , 2, 1, _cPortaImp , "",IndexOrd() }
	
	If Upper(Substr(_cPortaImp,1,3)) <> "LPT"
		MsgAlert(OemToAnsi(STR0058))
		Return(.T.)
	Endif
	
	If !MsgYesNo(OemToAnsi(STR0055))
		Return(.T.)
	Endif
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica configuracao do formulario padrao de impressao das etiquetas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !File(_cModEtiq)
	Help(" ",1,"NOARQPAR")
	Return(.F.)
endIf

_cModPad := _cModEtiq		//Modelo da etiqueta padrao

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre arquivo com as configuracoes da Etiqueta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nHdlBco:=FOPEN(_cModEtiq,0+64)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O arquivo esta gravado na seguinte ordem: ³
//³Define CHR[5] Paramtetros                 ³
//³       CHR[1] Cabecalhoos                 ³
//³       CHR[2] Detalhe                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLidos:=0
FSEEK(nHdlBco,0,0)
nTamArq:=FSEEK(nHdlBco,0,2)
FSEEK(nHdlBco,0,0)

While nLidos <= nTamArq
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o tipo qual registro foi lido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	xBuffer:=Space(117)
	FREAD(nHdlBco,@xBuffer,117)
	
	nTam      := Val(SubStr(xBuffer,33,3))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia montagem dos parametros do formulario padrao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		Case SubStr(xBuffer,1,1) == CHR(5)
			// STR0032    //"Quant. de Carreiras      "
			// STR0033	 //"Caracters por Linha      "
			// STR0034    //"Quantidade de Linhas     "
			// STR0035    //"Espacamento Horizontal   "
			// STR0036    //"Espacamento Vertical     "
			If Upper(Alltrim(Substr(xBuffer,2,30)))     == Upper(Alltrim(STR0032))    //"Quant. de Carreiras      "
				_TotCarreir := nTam
			ElseIf Upper(Alltrim(Substr(xBuffer,2,30))) == Upper(Alltrim(STR0033))	   //"Caracters por Linha      "
				_TotLinCarc := nTam
			ElseIf Upper(Alltrim(Substr(xBuffer,2,30))) == Upper(Alltrim(STR0034))    //"Quantidade de Linhas     "
				_nTotLinhas := nTam
			ElseIf Upper(Alltrim(Substr(xBuffer,2,30))) == Upper(Alltrim(STR0035))    //"Espacamento Horizontal   "
				_nTotEspHor := nTam
			ElseIf Upper(Alltrim(Substr(xBuffer,2,30))) == Upper(Alltrim(STR0036))    //"Espacamento Vertical     "
				_nTotEspaca := nTam
			Endif
	EndCase
	
	nLidos+=117
	Loop
	
Enddo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha os Arquivos ASC II                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FCLOSE(nHdlBco)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia processo de Impressao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nCol := 1

DbSelectArea("PA2")
	
If Alltrim(FunName()) == "KEXR020"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Envia controle para a funcao SETPRINT ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Wnrel := SetPrint(cString,Wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,,,cTamanho,,)
	
	If nLastKey == 27
		Return(.f.)
	Endif
	
	SetDefault(aReturn,"PA2")
	
	DbSelectArea("PA1")
	DbSetOrder(9)
	Set SoftSeek on
	MsSeek(xFilial("PA1")+mv_par01)
	Set SoftSeek off
	While !PA1->(Eof()) .AND. PA1->PA1_FILIAL == xFilial("PA1") .AND. PA1->PA1_NUMLOT <= mv_par02
	
		lAchou := .F.		
		//Filtra os registros
		DbSelectArea("PA1")
		If (PA1->PA1_NUMLOT  < mv_par01 .OR. PA1->PA1_NUMLOT   > mv_par02)	.OR.;
			(PA1->PA1_ENVELO  < mv_par03 .OR. PA1->PA1_ENVELO   > mv_par04)	.OR.;
			(PA1->PA1_CODCLI+PA1->PA1_LOJA  < mv_par05+mv_par06 .OR. PA1->PA1_CODCLI+PA1->PA1_LOJA   > mv_par07+mv_par08)
			
			dbSkip()
			Loop
		Endif
		
		//Filtra data de precificacao
		dDataEnvel := CTOD("  /  /  ")
		dDatPrec   := CTOD("  /  /  ")
		dDatProd   := CTOD("  /  /  ")
		lProduz    := .F.
		// Posiciona na data de precificacao que sera considerada com data de producao
		//
		DbSelectArea("PA5")
		DbSetOrder(1)
		If MsSeek(PA1->PA1_FILIAL+PA1->PA1_ENVELO+PA1->PA1_CODCLI+PA1->PA1_LOJA)
			While !PA5->(Eof()) .AND. PA5->PA5_FILIAL == PA1->PA1_FILIAL .AND. PA5->PA5_ENVELO == PA1->PA1_ENVELO .AND. ;
				PA5->PA5_CLIENT == PA1->PA1_CODCLI .AND. PA5->PA5_LOJA == PA1->PA1_LOJA
				If PA5->PA5_STATUS == "P"  //Precificados
					dDataEnvel := PA5->PA5_DATA
					dDatPrec   := PA5->PA5_DATA
					// Verifica se o orcamento foi cancelado, e utiliza a data da precificacao anterior
					nRegAnt := Recno()
					DbSkip(-1)
					If PA5->PA5_FILIAL == PA1->PA1_FILIAL .AND. PA5->PA5_ENVELO == PA1->PA1_ENVELO .AND. ;
						PA5->PA5_CLIENT == PA1->PA1_CODCLI .AND. PA5->PA5_LOJA == PA1->PA1_LOJA .AND. ;
						(PA5->PA5_STATUS = "O"  .OR. PA5->PA5_STATUS = "F" .OR. PA5->PA5_STATUS = "N")
						DbSkip(-1)
						While PA5->PA5_FILIAL == PA1->PA1_FILIAL .AND. PA5->PA5_ENVELO == PA1->PA1_ENVELO .AND. ;
							PA5->PA5_CLIENT == PA1->PA1_CODCLI .AND. PA5->PA5_LOJA == PA1->PA1_LOJA .AND. !EOF() .AND. !BOF()
							If PA5->PA5_STATUS == "P"
								dDataEnvel := PA5->PA5_DATA
								dDatPrec   := PA5->PA5_DATA
							Endif
							DbSkip(-1)
							If PA5->PA5_FILIAL == PA1->PA1_FILIAL .AND. PA5->PA5_ENVELO == PA1->PA1_ENVELO .AND. ;
								PA5->PA5_CLIENT == PA1->PA1_CODCLI .AND. PA5->PA5_LOJA == PA1->PA1_LOJA .AND. ;
								(PA5->PA5_STATUS = "O" .OR. PA5->PA5_STATUS = "F" .OR. PA5->PA5_STATUS = "N")
								DbSkip(-1)
								If PA5->PA5_STATUS == "P"
									dDataEnvel := PA5->PA5_DATA
									dDatPrec   := PA5->PA5_DATA
								Endif
							Else
								If PA5->PA5_FILIAL == PA1->PA1_FILIAL .AND. PA5->PA5_ENVELO == PA1->PA1_ENVELO .AND. ;
									PA5->PA5_CLIENT == PA1->PA1_CODCLI .AND. PA5->PA5_LOJA == PA1->PA1_LOJA .AND. PA5->PA5_STATUS = "P"
									dDataEnvel := PA5->PA5_DATA
									dDatPrec   := PA5->PA5_DATA
								EndIf
								Exit
							Endif
							DbSkip(-1)
						End
					Endif
					DbGoTo(nRegAnt)
				ElseIf PA5->PA5_STATUS == "D" .AND. (dDataEnvel < mv_par09 .OR. dDataEnvel > mv_par10 )	//produzidos pela reutilizacao
					dDataEnvel := PA5->PA5_DATA
					lProduz := .T.
				ElseIf PA5->PA5_STATUS == "D" .AND. PA5->PA5_DATA == dDatPrec
					dDatProd   := PA5->PA5_DATA
				ElseIf PA5->PA5_STATUS == "D" .AND. (PA5->PA5_DATA >= mv_par09 .OR. PA5->PA5_DATA <= mv_par10)
					dDatprod   := PA5->PA5_DATA
				EndIf
				DbSelectArea("PA5")
				PA5->(DbSkip())
			End
		EndIf
		
		//Filtra data de precificacao/producao
		//
		DbSelectArea("PA1")
		If Empty(dDataEnvel)
			DbSkip()
			LOOP
		ElseIf DTOS(dDataEnvel) < DTOS(mv_par09) .OR. DTOS(dDataEnvel) > DTOS(mv_par10)
			DbSkip()
			LOOP
		EndIf
		
		lSaida      := .t.
		
		If _nCol == 1
			SetPrc(0,0)
			//			@ 00,00 pSay chr(15)
		EndIf
		
		_cEnvelope 	:= PA1->PA1_ENVELO
		_cCodCli		:= PA1->PA1_CODCLI
		_cLoja   	:= PA1->PA1_LOJA
		_cEnvPrec   := _cEnvelope
		
		If _cEnvAtu+_cCliAtu+_cLojaAtu # _cEnvelope+_cCodCli+_cLoja
			
			_cModEtiq  := GetNewPar("MV_ETIQPAD" ,"SIGA.ETQ")
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Agrupa todos modelos de etiquetas disponiveis, para futura pesquisa.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_aModEtiqP  := {}
			_aDirectory := Directory("*.ETQ")
			For ny:= 1 to len(_aDirectory)
				AADD(_aModEtiqP,_aDirectory[ny,1])
			Next
			If len(_aModEtiqP)=0
				MsgInfo(OemToAnsi(STR0053))
				Return(.F.)
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Define qual o modelo de etiqueta (Cliente/Parametro MV_ETIQPAD)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			_cCliente := PA1->PA1_CODCLI + PA1->PA1_LOJA
			DbSelectArea("SA1")
			DbSetOrder(1)
			If MsSeek(xFilial("SA1") + _cCliente)
				If !Empty(A1_ETIQUE)
					If aScan(_aModEtiqP,Alltrim(A1_ETIQUE)) == 0
//						MsgInfo(OemToAnsi(STR0054))
//						Return(.F.)
						//Se o modelo estiver errado sera utilizado o modelo padrao
						_cModEtiq := _cModPad
						MsgInfo(OemToAnsi(STR0084+SA1->A1_COD+"/"+SA1->A1_LOJA+STR0085)+CHR(13)+OemToAnsi(STR0086))
								//"O modelo cadastrado para o cliente "  ## " e invalido." ## "Verifique!"
					Else
						_cModEtiq := Alltrim(A1_ETIQUE)+".ETQ"
					Endif
				Else
					//Se o cliente nao possuir modelo sera usado o modelo padrao
					_cModEtiq := _cModPad					

				    For nX := 1 To Len(aCumCli)
				    	If aCumCli[nX] == SA1->A1_COD+"/"+SA1->A1_LOJA 
					       	lAchou := .T.
					    EndIf
					Next nX
					
					If !lAchou
						AAdd(aCumCli,Alltrim(SA1->A1_COD)+"/"+Alltrim(SA1->A1_LOJA))
                    EndIf
                                                       
				Endif
			Endif
			
			IF !File(_cModEtiq)
				Help(" ",1,"NOARQPAR")
				Return(.F.)
			endIf
			
		EndIf
		
		DbSelectArea("PA2")
		
		If nLastKey == 27
			Return(.f.)
		Endif
		
		//			SetDefault(aReturn,"PA2")
		
		RptStatus({|| lSaida:=EtiqEnve()})
		
		_cEnvAtu 	:= PA1->PA1_ENVELO
		_cCliAtu 	:= PA1->PA1_CODCLI
		_cLojaAtu 	:= PA1->PA1_LOJA
		
		If !lSaida
			Loop
		Endif
		
		_nCol := _nCol + 1
		
		If _nCol > _TotCarreir .AND. Len(_aNewEtq) == 0 //.OR. _nX == Len(_aCols)
			
			//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
			_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
			
			//Imprime a carreira atual da etiqueta
			For _nLin := 1 To Len(_aEtiquetas)
				@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
			Next _nLin
			
			//Zera a matriz para inicio da proxima carreira de etiquetas
			_aEtiquetas := {}
			
			//Inicio contador das carreiras
			_nCol := 1
			
			// Finalizacao da etiqueta e posicionamento na proxima
			_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinhaT		//OK
			
			If _nFaltaLin  > 0
				@ _nLinha+_nFaltaLin,00 pSay " "
			Endif
			
		EndIf
		
		If Len(_aNewEtq) > 0
			
			If Len(_aEtiquetas) > 0
				
				For _nE := 1 to Len(_aEtiquetas)
					AADD(_aNewEtq,{_aEtiquetas[_nE,1],_aEtiquetas[_nE,2],_aEtiquetas[_nE,3]})
				Next _nE
				
				_aEtiquetas := {}
				
			Else
				
				If _nFaltaLin <= 0
					@ _nTotLinhas + _nTotEspHor,00 pSay " "		//ok
					_nFaltaLin := 1
				EndIf
				
				If _nCol == 1
					SetPrc(0,0)
					//					@ 00,00 pSay chr(15)
				EndIf
				
			EndIf
			_aEtiquetas := AClone(_aNewEtq)
			
			//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
			_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
			
			//Imprime a carreira atual da etiqueta
			For _nLin := 1 To Len(_aEtiquetas)
//				If _aEtiquetas[_nLin,2] == "PULA"
//					@ Val(_aEtiquetas[_nLin,1]),001 pSay " "
//					SetPrc(0,0)

//				Else
					@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
//				EndIf
			Next _nLin
			
			//Zera a matriz para inicio da proxima carreira de etiquetas
			_aEtiquetas := {}
			
			//Inicio contador das carreiras
			_nCol := 1
			
			// Finalizacao da etiqueta e posicionamento na proxima
			_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinT		//ok
			
			If _nFaltaLin  > 0
				@ _nLinEx+_nFaltaLin,00 pSay " "
			Endif
			
			_aNewEtq := {}
			
		EndIf

		DbSelectArea("PA1")
		DbSkip()
			
	End
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Mostra mensagem com os codigos dos clientes³
	//³que nao possue modelo de etiqueta no       ³
	//³cadastro de cliente                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(aCumCli)
		For nX :=1 to Len(aCumCli)
			cClientes += aCumCli[nX]+Chr(10)
	    Next nX
	    //O Cliente nao possue modelo cadastrado. Verifique"+cTexto
		MsgAlert(STR0087+STR0088+Chr(10)+STR0089+Chr(10)+Chr(10)+cClientes)
	EndIf
	
Else
	
	While !IsPrinter(Val(Substr(_cPortaImp,4,1)))
		If MsgYesNo(STR0057) // Impressora nao esta pronta. Deseja tentar novamente?
			Loop
		Else
			_lPrint := .F.
			Exit
		EndIf
	EndDo
	
	IF _lPrint
		If SUBSTR(_cPortaImp,1,3) = "LPT"
			Wnrel:=SetPrint("PA2","","","",,,,.F.,,,,,,,'EPSON.DRV',.T.,,_cPortaImp)
			if nLastKey == 27
				Return (.F.)
			EndIf
		Endif
	Else
		Return(.F.)
	Endif
	
	SetDefault(aReturn,"PA2")
				
	While .t.
		
		lSaida      := .t.
		
		For _nX := 1 To Len(_aCols)
			
			If _nCol == 1
				SetPrc(0,0)
				//				@ 00,00 pSay chr(15)
			EndIf
			
			_cEnvelope 	:= _aCols[_nX,2]
			_cCodCli		:= _aCols[_nX,3]
			_cLoja   	:= _aCols[_nX,4]
			_cEnvPrec   := _cEnvelope
			
			If _cEnvAtu+_cCliAtu+_cLojaAtu # _cEnvelope+_cCodCli+_cLoja
				
				_cModEtiq  := GetNewPar("MV_ETIQPAD" ,"SIGA.ETQ")
				
				DbSelectArea("PA1")
				DbSetOrder(1)
				MsSeek(xFilial("PA1")+_cEnvelope+_cCodCli+_cLoja)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Agrupa todos modelos de etiquetas disponiveis, para futura pesquisa.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				_aModEtiqP  := {}
				_aDirectory := Directory("*.ETQ")
				For ny:= 1 to len(_aDirectory)
					AADD(_aModEtiqP,_aDirectory[ny,1])
				Next
				If len(_aModEtiqP)=0
					MsgInfo(OemToAnsi(STR0053))
					Return(.F.)
				Endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Define qual o modelo de etiqueta (Cliente/Parametro MV_ETIQPAD)³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				_cCliente := PA1->PA1_CODCLI + PA1->PA1_LOJA
				DbSelectArea("SA1")
				DbSetOrder(1)
				If MsSeek(xFilial("SA1") + _cCliente)
					If !Empty(A1_ETIQUE)
						If aScan(_aModEtiqP,Alltrim(A1_ETIQUE)) == 0
//							MsgInfo(OemToAnsi(STR0054))
//							Return(.F.)
							//Se o modelo estiver errado sera utilizado o modelo padrao
							_cModEtiq := _cModPad
							MsgInfo(OemToAnsi(STR0084+SA1->A1_COD+"/"+SA1->A1_LOJA+STR0085)+CHR(13)+OemToAnsi(STR0086))		
									//"O modelo cadastrado para o cliente " ## " e invalido." ## "Verifique!"
						Else
							_cModEtiq := Alltrim(A1_ETIQUE)+".ETQ"
						Endif
					Else
						//Se o cliente nao possuir modelo sera usado o modelo padrao					
						_cModEtiq := _cModPad					
						MsgInfo(OemToAnsi(STR0087+SA1->A1_COD+"/"+SA1->A1_LOJA+STR0088)+CHR(13)+OemToAnsi(STR0086))		
								//"O Cliente " ## " nao possue modelo cadastrado."  ## "Verifique!"
					Endif
				Endif
				
				IF !File(_cModEtiq)
					Help(" ",1,"NOARQPAR")
					Return(.F.)
				endIf
				
			EndIf
			
			DbSelectArea("PA2")
			
			If nLastKey == 27
				Return(.f.)
			Endif
			
//			SetDefault(aReturn,"PA2")
			
			RptStatus({|| lSaida:=EtiqEnve()})
			
			_cEnvAtu 	:= _aCols[_nX,2]
			_cCliAtu 	:= _aCols[_nX,3]
			_cLojaAtu 	:= _aCols[_nX,4]
			
			If !lSaida
				Loop
			Endif
			
			_nCol := _nCol + 1
			
			If _nCol > _TotCarreir .OR. _nX == Len(_aCols)
				
				//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
				_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
				
				//Imprime a carreira atual da etiqueta
				For _nLin := 1 To Len(_aEtiquetas)
					@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
				Next _nLin
				
				//Zera a matriz para inicio da proxima carreira de etiquetas
				_aEtiquetas := {}
				
				//Inicio contador das carreiras
				_nCol := 1
				
				// Finalizacao da etiqueta e posicionamento na proxima
				_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinhaT		//ok
				
				If _nFaltaLin  > 0
					@ _nLinha+_nFaltaLin,00 pSay " "
				Endif
				
			EndIf
			
			If Len(_aNewEtq) > 0
				
				If Len(_aEtiquetas) > 0
					
					For _nE := 1 to Len(_aEtiquetas)
						AADD(_aNewEtq,{_aEtiquetas[_nE,1],_aEtiquetas[_nE,2],_aEtiquetas[_nE,3]})
					Next _nE
					
					_aEtiquetas := {}
					
				Else
					
					If _nFaltaLin <= 0
						@ _nTotLinhas + _nTotEspHor,00 pSay " "		//ok
						_nFaltaLin := 1
					EndIf
					
					If _nCol == 1
						SetPrc(0,0)
						//						@ 00,00 pSay chr(15)
					EndIf
					
				EndIf
				
				_aEtiquetas := AClone(_aNewEtq)
				
				//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
				_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
				
				//Imprime a carreira atual da etiqueta
				For _nLin := 1 To Len(_aEtiquetas)
//					If _aEtiquetas[_nLin,2] == "PULA"
//						@ Val(_aEtiquetas[_nLin,1]),"001" pSay " "
//						SetPrc(0,0)

//					Else
						@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
//					EndIf
				Next _nLin
				
				//Zera a matriz para inicio da proxima carreira de etiquetas
				_aEtiquetas := {}
				
				//Inicio contador das carreiras
				_nCol := 1
				
				// Finalizacao da etiqueta e posicionamento na proxima
				_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinT		//ok
				
				If _nFaltaLin  > 0
					@ _nLinEx+_nFaltaLin,00 pSay " "
				Endif
				
				_aNewEtq := {}
				
			EndIf
			
		Next _nX
		
		Exit
		
	Enddo
	
EndIf

If Len(_aEtiquetas) > 0
	
	//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
	_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
	
	//Imprime a carreira atual da etiqueta
	For _nLin := 1 To Len(_aEtiquetas)
		@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
	Next _nLin
	
	//Zera a matriz para inicio da proxima carreira de etiquetas
	_aEtiquetas := {}
	
	//Inicio contador das carreiras
	_nCol := 1
	
	// Finalizacao da etiqueta e posicionamento na proxima
	_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinhaT		//ok
	
	If _nFaltaLin  > 0
		@ _nLinha+_nFaltaLin,00 pSay " "
	Endif
	
EndIf

If Len(_aNewEtq) > 0
	
	If _nFaltaLin <= 0
		@ _nTotLinhas + _nTotEspHor,00 pSay " "		//ok
		_nFaltaLin := 1
	EndIf
	
	If _nCol == 1
		SetPrc(0,0)
		//		@ 00,00 pSay chr(15)
	EndIf
	
	_aEtiquetas := AClone(_aNewEtq)
	
	//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
	_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
	
	//Imprime a carreira atual da etiqueta
	For _nLin := 1 To Len(_aEtiquetas)
//		If _aEtiquetas[_nLin,2] == "PULA"
//			@ Val(_aEtiquetas[_nLin,1]),"001" pSay " "
//			SetPrc(0,0)

//		Else
			@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
//		EndIf
	Next _nLin
	
	//Zera a matriz para inicio da proxima carreira de etiquetas
	_aEtiquetas := {}
	
	//Inicio contador das carreiras
	_nCol := 1
	
	// Finalizacao da etiqueta e posicionamento na proxima
	_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinT		//ok
	
	If _nFaltaLin  > 0
		@ _nLinEx+_nFaltaLin,00 pSay " "
	Endif
	
	_aNewEtq := {}
	
EndIf

//Se for impressao direta do lote e' impressa uma etiqueta de controle
//com o numero do lote que foi impresso acima
If Alltrim(FunName()) # "KEXR020"
					
	//         1         2         3    
	//1234567890123456789012345678901234
	//Operador : FERNANDOXXXXX  XX:XX 
	//Lote : 123456  Data : 99/99/99
	SetPrc(0,0)
	
	_nLin := 1
	@ _nLin,001 pSay STR0081 + SubStr(cUsuario,7,13)		//"Operador : "
	@ _nLin,Pcol()+1 pSay SubStr(Time(),1,5)
	_nLin++
	@ _nLin,001 pSay STR0082 + cNumLote		//"Lote : "
	@ _nLin,Pcol()+2 pSay STR0083 + Dtoc(dDataBase)	//"Data : "
	
	// Finalizacao da etiqueta e posicionamento na proxima
	_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLin
	
	If _nFaltaLin  > 0
		@ _nLin+_nFaltaLin,00 pSay " "
	Endif
		
	SetPrc(0,0)
	
EndIf

Set Device to Screen

//Comando para nao pular linhas apos impressao da ultima pagina 
SetPgEject(.F.)    

if aReturn[5] == 1
	Set Printer TO
	dbcommitAll()
	If Alltrim(FunName()) == "KEXR020"
		ourspool(Wnrel)
	EndIf
Endif

MS_FLUSH()

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ EtiqEnve   ³ Autor ³ Marcelo Luis Hruschka ³ Data ³ 17/07/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³                                                              ³ ±±
±±³          ³                                                              ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso      ³ Kodak                                                        ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Retorno  ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function EtiqEnve()

Local  lRet := .T.
Local  _cContMat
Local  _cContImp
Local  _ny
Local  _nz

Local _nMr

Local nAntCol

Private _lFim := .F.
Private _lPriCabe := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas pelos Paramentros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _aMtzDeta   := {}    // Numero de Colunas Impressao do Produto
Private _aMtzRoda   := {}    // Numero de Colunas Impressao do Produto
Private _aCabecalho := {}    // Impressao do cabecalho
Private aTamEtiq    := {}	  // Tamanho da Nota Fiscal em Linhas
Private _nTotal     := 0		//total liquido
Private _nEtqAtual  := 1

Private nCol := 0

Private _nTotBrut := 0		//Total bruto
Private _nDesc    := 0    //desconto total
Private _nItBrut  := 0    //item bruto
Private nMtLinha  := 0
Private _lConf := .F.
Private _lMonCol := .T.
Private _lAntiga := .F.

If nLastKey == 27
	Return(.F.)
EndIf

Do While !_lFim
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre arquivo com as configuracoes da Etiqueta³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHdlBco:=FOPEN(_cModEtiq,0+64)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le Arquivo de Parametrizacao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³O arquivo esta gravado na seguinte ordem: ³
	//³Define CHR[5] Paramtetros                 ³
	//³       CHR[1] Cabecalhoos                 ³
	//³       CHR[2] Detalhe                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLidos:=0
	FSEEK(nHdlBco,0,0)
	nTamArq:=FSEEK(nHdlBco,0,2)
	FSEEK(nHdlBco,0,0)
	
	While nLidos <= nTamArq
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o tipo qual registro foi lido³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		xBuffer:=Space(117)
		FREAD(nHdlBco,@xBuffer,117)
		
		cDesc     := SubStr(xBuffer,02,25)
		nLinha    := Val(SubStr(xBuffer,27,3))
		nCol      := Val(SubStr(xBuffer,30,3))
		nAntCol   := Val(SubStr(xBuffer,30,3))
		nTam      := Val(SubStr(xBuffer,33,3))
		cConteudo := SubStr(xBuffer,36,80)
		
		cConteImp := &cConteudo   // Se Caracter ajusta o Tamanho
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicia Processo de Impressao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If _nCol > 1 .AND. _nCol <= _TotCarreir
			nCol := ((_TotLinCarc + _nTotEspaca) * (_nCol - 1)) + nCol
		EndIf
		
		Do Case
			Case SubStr(xBuffer,1,1) == CHR(1)  // Imprime o Cabecalho
				AADD(_AEtiquetas,{StrZero(nLinha,3),StrZero(nCol,3),cConteImp})
				_nLinha := nLinha
				_nLinhaT := nLinha
				AADD( _aCabecalho, {nCol,cConteImp,nLinha,nAntCol} )
			Case SubStr(xBuffer,1,1) == CHR(2)
				aadd(_aMtzDeta,{nCol,cConteudo})
			Case SubStr(xBuffer,1,1) == CHR(3)
				aadd(_aMtzRoda,{nCol,cConteudo,nLinha,nAntCol})
		EndCase
		
		nLidos+=117
		Loop
		
	Enddo
	
	If Len(_aMtzDeta) > 0
		DetaEtiq(_aMtzDeta,_cEnvPrec)
	Else
		If Len(_aMtzRoda) > 0
			CalcTot()
		EndIf
	Endif
	
	_lVez := .T.
	_nLinha++
	_nLinhaT++
	If Len(_aNewEtq) > 0
		_nLinEx++
		_nLinT++	
		
		If Len(_aMtzRoda) > 0
			nMtLinha	:= _aMtzRoda[1,3]
		EndIf
		
		For _nMr := 1 to Len(_aMtzRoda)
			_cContMat := _aMtzRoda[_nMr,2]
			_cContImp := &_cContMat
			If !_lAntiga
			   PassRoda(_aMtzRoda[_nMr,1],_aMtzRoda[_nMr,2],_aMtzRoda[_nMr,3],_aMtzRoda[_nMr,4])
			Else
				If nMtLinha <> _aMtzRoda[_nMr,3]		
					_nLinha++
					_nLinhaT++
				EndIf			
				If _nLinhaT <= _nTotLinhas   // Faz o tratamento, se ultrapassar a linha limite, sai o loop
					If _lConf
						AADD(_aEtiquetas,{StrZero(_nlinha,3),StrZero(_aMtzRoda[_nMr,1]-nCol,3),_cContImp})					
						_nLinEx:= 1
						_nLinT:= 1
					Else
						AADD(_aEtiquetas,{StrZero(_nlinha,3),StrZero(_aMtzRoda[_nMr,1],3),_cContImp})
					EndIf
					nMtLinha := _aMtzRoda[_nMr,3]		
				Else
					If _lMonCol
					   _nLinT := _nLinhaT
					   _nLinEx := _nLinha
					   _lMonCol := .F.
					EndIf   
					PassRoda(_aMtzRoda[_nMr,1],_aMtzRoda[_nMr,2],_aMtzRoda[_nMr,3],_aMtzRoda[_nMr,4])
				Endif
			EndIf   
	   Next _nMr
	Else
		If Len(_aMtzRoda) > 0
		
			nMtLinha	:= _aMtzRoda[1,3]		
			
			For _ny := 1 to Len(_aMtzRoda)
				_cContMat := _aMtzRoda[_ny,2]
				_cContImp := &_cContMat
				If nMtLinha <> _aMtzRoda[_ny,3]		
					_nLinha++
					_nLinhaT++
				EndIf
				If _nLinhaT <= _nTotLinhas   // Faz o tratamento, se ultrapassar a linha limite, sai o loop
					If _lConf
						AADD(_aEtiquetas,{StrZero(_nlinha,3),StrZero(_aMtzRoda[_ny,1]-nCol,3),_cContImp})					
						_nLinEx:= 1
						_nLinT:= 1
					Else
						AADD(_aEtiquetas,{StrZero(_nlinha,3),StrZero(_aMtzRoda[_ny,1],3),_cContImp})
					EndIf
					nMtLinha := _aMtzRoda[_ny,3]		
				Else
					If _lMonCol
					   _nLinT := _nLinhaT
					   _nLinEx := _nLinha
					   _lMonCol := .F.
					EndIf   
					PassRoda(_aMtzRoda[_ny,1],_aMtzRoda[_ny,2],_aMtzRoda[_ny,3],_aMtzRoda[_ny,4])
				Endif
				
			Next
			
		Endif
   EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha os Arquivos ASC II                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FCLOSE(nHdlBco)
	
	lFim := .T.
	
	_lMonCol	:= .T.
	
End

Return (.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ DetaEtiq   ³ Autor ³ Marcelo Luis Hruschka ³ Data ³ 15/03/00 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Imprime os itens da nota fiscal de Saida                     ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorno   ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              								    			 ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function  DetaEtiq(_aMatriz,_cNumEnve)

//Local _cNumEnve		// Numero do Envelope
//Local _aMatriz      // Matriz com as colunas a serem impressas

Local ny     	 :=0
Local nz     	 :=0
Local nX     	 := 0
Local lVoltaFor := .F.
Local _lImpCabe := .T.

Local _cContMat
Local _cContImp

Private _lVez := .T.
Private _lNovo := .F.

DbSelectArea("PA2")
DbSetOrder(1)
MsSeek(xFilial("PA2") + _cEnvPrec + PA1->PA1_CODCLI + PA1->PA1_LOJA)
Do While !("PA2")->(Eof()) .AND. PA2->PA2_ENVELO == _cEnvPrec .AND. ;
	PA2->PA2_CLIENT+PA2->PA2_LOJA == PA1->PA1_CODCLI+PA1->PA1_LOJA
	
	// Cadastro de Produtos
	DbSelectArea("SB1")
	DbSetOrder(1)
	MsSeek(xFilial("SB1") + PA2->PA2_PRODUT)

	DbSelectArea("SB0")
	DbSetOrder(1)
	MsSeek(xFilial("SB0") + PA2->PA2_PRODUT)
		
	DbSelectArea("PA2")

	//item bruto
	_nItBrut := (PA2->PA2_QUANT * IIF(SB0->B0_PRV1==0,PA2->PA2_VRUNIT,SB0->B0_PRV1))
		
	For ny := 1 to Len(_aMatriz)
		_cContMat := _aMatriz[ny,2]
		_cContImp := &_cContMat
		If ny == 1
			_nLinha++
			_nLinhaT++
		EndIf	
			If _nLinhaT <= _nTotLinhas   // Faz o tratamento, se ultrapassar a linha limite, sai o loop
			   If _lConf
					AADD(_aEtiquetas,{StrZero(_nlinha,3),StrZero(_aMatriz[ny,1]-nCol,3),_cContImp})			   
			   Else
					AADD(_aEtiquetas,{StrZero(_nlinha,3),StrZero(_aMatriz[ny,1],3),_cContImp})
				EndIf	
			Else
				If _lVez
					_nColEx := _nCol + 1
				EndIf
				PassEtiq(nY,_cContImp,_aMatriz)
			Endif
	Next

	//total liquido	
	_nTotal := _nTotal + (PA2->PA2_QUANT * PA2->PA2_VRUNIT)

	//total bruto
	_nTotBrut := _nTotBrut + (PA2->PA2_QUANT * IIF(SB0->B0_PRV1==0,PA2->PA2_VRUNIT,SB0->B0_PRV1) )
	
	//desconto total
	_nDesc := _nTotBrut - _nTotal
	
	PA2->(DbSkip())
	
	If Eof() .OR. PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA <> _cEnvPrec+PA1->PA1_CODCLI+PA1->PA1_LOJA
		_lFim := .T.
	Endif
	
Enddo

Return(.t.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ PassEtiq   ³ Autor ³ Ronaldo					 ³ Data ³ 10/06/02 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Monta os itens do envelope que passam de uma etiqueta.		 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorno   ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              								    			 ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PassEtiq(_nI,_cCont,_aMtz)

Local nC,_nE
Local nLin
Local _nI  
Local _nLin
Local _nC

If _nI == 1
	_nLinEx++
	_nLinT++
EndIf

If Len(_aNewEtq) == 0
	_nColEtq := _nCol
	_nCol++
EndIf

If _nCol > _TotCarreir .AND. Len(_aEtiquetas) > 0		//ultima inclusao
	
	//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
	_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
	
	//Imprime a carreira atual da etiqueta
	For _nLin := 1 To Len(_aEtiquetas)
		@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
	Next _nLin
	
	_nLinha := Val(_aEtiquetas[Len(_aEtiquetas),1])
	
	_nLinhaT := _nLinha
	
	//Zera a matriz para inicio da proxima carreira de etiquetas
	_aEtiquetas := {}
	
	//Inicio contador das carreiras
	_nCol := 1
	
	// Finalizacao da etiqueta e posicionamento na proxima
	_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinhaT		//ok
	
	If _nFaltaLin  > 0
		@ _nLinha+_nFaltaLin,00 pSay " "
	Endif
	
	If _nCol == 1
		SetPrc(0,0)
//		@ 00,00 pSay chr(15)
	EndIf
	
	_nCol := 1
	
	_lVez := .T.
	
	_nLinha:= 1
	
	_nLinhaT:= 1

	For _nC := 1 to Len(_aCabecalho)
		AADD(_aEtiquetas,{StrZero(_aCabecalho[_nC,3],3),StrZero(_aCabecalho[_nC,1]-nCol,3),_aCabecalho[_nC,2]})
		_nLinha := _aCabecalho[_nC,3] + 1
		_nLinhaT := _nLinha
		_lVez := .F.
	Next _nC
	
	_cContMat := _aMtz[_nI,2]
	_cContImp := &_cContMat
	
	AADD(_aEtiquetas,{StrZero(_nlinha,3),StrZero(_aMtz[_nI,1]-nCol,3),_cContImp})
	
	_lConf := .T.
	
	_lNovo := .T.
	
	Return

EndIf

If _nLinT > _nTotLinhas // Faz o tratamento, se ultrapassar a linha limite, sai o loop
	//	AADD(_aNewEtq,{StrZero((_nTotLinhas + _nTotEspHor) - _nLinT,3),"PULA"," "})		//ok
	
	_nColEx++
	_nLinT  := 1
	_nLinEx  := 1
	_lVez := .T.
	
	If _nColEx > _TotCarreir
		
		If Len(_aEtiquetas) > 0 .AND. _nCol > _TotCarreir
		
			_lConf := .F.
			
			//Imprime _aEtiquetas
			
			//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
			_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
			
			//Imprime a carreira atual da etiqueta
			For _nLin := 1 To Len(_aEtiquetas)
				@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
			Next _nLin
			
			//Zera a matriz para inicio da proxima carreira de etiquetas
			_aEtiquetas := {}
			
			//Inicio contador das carreiras
			_nCol := 1
			
			// Finalizacao da etiqueta e posicionamento na proxima
			_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinhaT		//ok
			
			If _nFaltaLin  > 0
				@ _nLinha+_nFaltaLin,00 pSay " "
			Endif
			
			If _nCol == 1
				SetPrc(0,0)
//				@ 00,00 pSay chr(15)
			EndIf
			
		ElseIf Len(_aNewEtq) > 0

			_lConf := .F.
						
			//Imprime _aEtiquetas
			
			If Len(_aEtiquetas) > 0
				
				For _nE := 1 to Len(_aEtiquetas)
					AADD(_aNewEtq,{_aEtiquetas[_nE,1],_aEtiquetas[_nE,2],_aEtiquetas[_nE,3]})
				Next _nE
				
				_aEtiquetas := {}
				
			EndIf
			
			_aEtiquetas := ACLONE(_aNewEtq)
			
			_aNewEtq := {}
			
			//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
			_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
			
			//Imprime a carreira atual da etiqueta
			For _nLin := 1 To Len(_aEtiquetas)
				@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
			Next _nLin
			
			_nLinha := Val(_aEtiquetas[Len(_aEtiquetas),1])
			
			_nLinhaT := _nLinha
			
			//Zera a matriz para inicio da proxima carreira de etiquetas
			_aEtiquetas := {}
			
			//Inicio contador das carreiras
			_nCol := 1
			
			// Finalizacao da etiqueta e posicionamento na proxima
			_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinhaT		//ok
			
			If _nFaltaLin  > 0
				@ _nLinha+_nFaltaLin,00 pSay " "
			Endif
			
			If _nCol == 1
				SetPrc(0,0)
//				@ 00,00 pSay chr(15)
			EndIf
			
			_nColEx := 1
			
			_nCol := 1
			
			_nLinT  := 1
			_nLinEx  := 1
			_lVez := .T.
			
			_nLinha:= 1
			
			_nLinhaT:= 1
			
			For _nC := 1 to Len(_aCabecalho)
				AADD(_aEtiquetas,{StrZero(_aCabecalho[_nC,3],3),StrZero(_aCabecalho[_nC,1],3),_aCabecalho[_nC,2]})
				_nLinha := _aCabecalho[_nC,3] + 1
				_nLinhaT := _nLinha
				_lVez := .F.
			Next _nC
			
			_cContMat := _aMtz[_nI,2]
			_cContImp := &_cContMat
			
			AADD(_aEtiquetas,{StrZero(_nlinha,3),StrZero(_aMtz[_nI,1],3),_cContImp})
			
			Return
		Else	//Aqui
			_nColEx := _nCol	
		EndIf
		
		
	EndIf
	
EndIf

If _nColEx > 1 .AND. _nColEx <= _TotCarreir
	If _nColEx == _TotCarreir
		nColEx := (_TotLinCarc + _nTotEspaca)	
	Else
		nColEx := (_TotLinCarc + _nTotEspaca) * IIF(_nColEx > 1,(_nColEx - 1),1)//+ nColEx
	EndIf
Else
	nColEx := 1
EndIf

//Adiciono o cabecalho
If _nLinT > _nTotLinhas .OR. _lVez .OR. _lNovo
	For _nC := 1 to Len(_aCabecalho)
		AADD(_aNewEtq,{StrZero(_aCabecalho[_nC,3],3),StrZero(_aCabecalho[_nC,1]+nColEx,3),_aCabecalho[_nC,2]})
		_nLinEx := _aCabecalho[_nC,3] + 1
		_nLinT := _nLinEx
		_lVez := .F.
		_lNovo := .F.
	Next _nC
EndIf

AADD(_aNewEtq,{StrZero(_nLinEx,3),StrZero(_aMtz[_nI,1]+nColEx,3),_cCont})

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ PassRoda   ³ Autor ³ Ronaldo					 ³ Data ³ 10/06/02 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Monta os itens do rodape que passam de uma etiqueta.			 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorno   ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              								    			 ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PassRoda(_Mtz1,_Mtz2,_Mtz3,_Mtz4)

Local _nR, _nC
//Local nMtLinha
Local _cMat,_cImp
Local _nLin            
Local _nE

If Len(_aNewEtq) == 0
	_nColEtq := _nCol
	_nColEx  := _nCol
	_nCol++
Else
	_lVez := .F.	
EndIf

If _nCol > _TotCarreir .AND. Len(_aEtiquetas) > 0		//ultima inclusao
	
	//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
	_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
	
	//Imprime a carreira atual da etiqueta
	For _nLin := 1 To Len(_aEtiquetas)
		@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
	Next _nLin
	
	_nLinha := Val(_aEtiquetas[Len(_aEtiquetas),1])
	
	_nLinhaT := _nLinha
	
	//Zera a matriz para inicio da proxima carreira de etiquetas
	_aEtiquetas := {}
	
	//Inicio contador das carreiras
	_nCol := 1
	
	// Finalizacao da etiqueta e posicionamento na proxima
	_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinhaT		//ok
	
	If _nFaltaLin  > 0
		@ _nLinha+_nFaltaLin,00 pSay " "
	Endif
	
	If _nCol == 1
		SetPrc(0,0)
//		@ 00,00 pSay chr(15)
	EndIf
	
	
	_nCol := 1
	
	_lVez := .T.
	
	_nLinha:= 1
	
	_nLinhaT:= 1

	For _nC := 1 to Len(_aCabecalho)
		AADD(_aEtiquetas,{StrZero(_aCabecalho[_nC,3],3),StrZero(_aCabecalho[_nC,1]-nCol,3),_aCabecalho[_nC,2]})
		_nLinha := _aCabecalho[_nC,3] + 1
		_nLinhaT := _nLinha
		_lVez := .F.
	Next _nC
	

	_cMat := _Mtz2
	_cImp := &_cMat
	AADD(_aEtiquetas,{StrZero(_nlinha,3),StrZero(_Mtz1-nCol,3),_cImp})
	
	_lConf := .T.
	
	Return

EndIf

If _nLinT > _nTotLinhas // Faz o tratamento, se ultrapassar a linha limite, sai o loop
	
	_nColEx++
	_nLinT  := 1
	_nLinEx  := 1
	_lVez := .T.
	
	If _nColEx > _TotCarreir
		
		If Len(_aEtiquetas) > 0 .AND. _nCol > _TotCarreir
		
			_lConf := .F.
			
			//Imprime _aEtiquetas
			
			//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
			_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
			
			//Imprime a carreira atual da etiqueta
			For _nLin := 1 To Len(_aEtiquetas)
				@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
			Next _nLin
			
			//Zera a matriz para inicio da proxima carreira de etiquetas
			_aEtiquetas := {}
			
			//Inicio contador das carreiras
			_nCol := 1
			
			// Finalizacao da etiqueta e posicionamento na proxima
			_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinhaT		//ok
			
			If _nFaltaLin  > 0
				@ _nLinha+_nFaltaLin,00 pSay " "
			Endif
			
			If _nCol == 1
				SetPrc(0,0)
//				@ 00,00 pSay chr(15)
			EndIf
			
		ElseIf Len(_aNewEtq) > 0

			_lConf := .F.
						
			//Imprime _aEtiquetas
			
			If Len(_aEtiquetas) > 0
				
				For _nE := 1 to Len(_aEtiquetas)
					AADD(_aNewEtq,{_aEtiquetas[_nE,1],_aEtiquetas[_nE,2],_aEtiquetas[_nE,3]})
				Next _nE
				
				_aEtiquetas := {}
				
			EndIf
			
			_aEtiquetas := ACLONE(_aNewEtq)
			
			_aNewEtq := {}
			
			//Ordena a matriz com as posicoes da linha, levando em consideracao a quantidade de carreiras
			_aEtiquetas := ASORT(_aEtiquetas,,,{|x,y| (x[1]+X[2]) < (Y[1]+y[2])})
			
			//Imprime a carreira atual da etiqueta
			For _nLin := 1 To Len(_aEtiquetas)
				@ Val(_aEtiquetas[_nLin,1]),Val(_aEtiquetas[_nLin,2]) pSay _aEtiquetas[_nLin,3]
			Next _nLin
			
			_nLinha := Val(_aEtiquetas[Len(_aEtiquetas),1])
			
			_nLinhaT := _nLinha
			
			//Zera a matriz para inicio da proxima carreira de etiquetas
			_aEtiquetas := {}
			
			//Inicio contador das carreiras
			_nCol := 1
			
			// Finalizacao da etiqueta e posicionamento na proxima
			_nFaltaLin := (_nTotLinhas + _nTotEspHor) - _nLinhaT		//ok
			
			If _nFaltaLin  > 0
				@ _nLinha+_nFaltaLin,00 pSay " "
			Endif
			
			If _nCol == 1
				SetPrc(0,0)
//				@ 00,00 pSay chr(15)
			EndIf
			
			_nColEx := 1
			
			_nCol := 1
			
			_nLinT  := 1
			_nLinEx  := 1
			_lVez := .T.
			
			_nLinha:= 1
			
			_nLinhaT:= 1
			
			For _nC := 1 to Len(_aCabecalho)
				AADD(_aEtiquetas,{StrZero(_aCabecalho[_nC,3],3),StrZero(_aCabecalho[_nC,1],3),_aCabecalho[_nC,2]})
				_nLinha := _aCabecalho[_nC,3] + 1
				_nLinhaT := _nLinha
				_lVez := .F.
			Next _nC
			
			If _nColEx > 1 .AND. _nColEx <= _TotCarreir
				nColEx := (_TotLinCarc + _nTotEspaca) * IIF(_nColEx > 1,(_nColEx - 1),1) //+ nColEx
			Else
				nColEx := 1
			EndIf

			_cMat := _Mtz2
			_cImp := &_cMat
			AADD(_aEtiquetas,{StrZero(_nLinha,3),StrZero(_Mtz1+nColEx-1,3),_cImp})			
			
			_lAntiga := .T.
			
			Return
			
		EndIf
		
	EndIf
	
EndIf

If _nColEx > 1 .AND. _nColEx <= _TotCarreir
	If _nColEx == _TotCarreir
		nColEx := (_TotLinCarc + _nTotEspaca)	
	Else
		nColEx := (_TotLinCarc + _nTotEspaca) * IIF(_nColEx > 1,(_nColEx - 1),1) //+ nColEx
	EndIf
	//aqui
	If _nColEx == _TotCarreir  .AND. _Mtz4 == _TotCarreir
		nColEx := 0		
	EndIf
Else
	nColEx := 1
EndIf

//Adiciono o cabecalho
If _nLinT > _nTotLinhas .OR. _lVez
	For _nC := 1 to Len(_aCabecalho)
		AADD(_aNewEtq,{StrZero(_aCabecalho[_nC,3],3),StrZero(_aCabecalho[_nC,1]+nColEx,3),_aCabecalho[_nC,2]})
		_nLinEx := _aCabecalho[_nC,3] + 1
		_nLinT := _nLinEx
		_lVez := .F.
	Next _nC
EndIf

_cMat := _Mtz2
_cImp := &_cMat
AADD(_aNewEtq,{StrZero(_nLinEx,3),StrZero(_Mtz1+nColEx,3),_cImp})

_nLinT++
_nLinEx++

_lAntiga := .F.

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ CalcTota   ³ Autor ³ Ronaldo					 ³ Data ³ 12/06/02 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Calcula os totais se nao tiver impressao dos detalhes.   	 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorno   ³ Retorna .t. caso nao tenha ocorrido nenhuma falha            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ Kodak    	              								    			 ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CalcTot()

DbSelectArea("PA2")
DbSetOrder(1)
MsSeek(xFilial("PA2") + _cEnvPrec + PA1->PA1_CODCLI + PA1->PA1_LOJA)
Do While !("PA2")->(Eof()) .AND. PA2->PA2_ENVELO == _cEnvPrec .AND. ;
	PA2->PA2_CLIENT+PA2->PA2_LOJA == PA1->PA1_CODCLI+PA1->PA1_LOJA
	
	// Cadastro de Produtos
	DbSelectArea("SB1")
	DbSetOrder(1)
	MsSeek(xFilial("SB1") + PA2->PA2_PRODUT)

	DbSelectArea("SB0")
	DbSetOrder(1)
	MsSeek(xFilial("SB0") + PA2->PA2_PRODUT)
		
	DbSelectArea("PA2")

	//item bruto
	_nItBrut := (PA2->PA2_QUANT * IIF(SB0->B0_PRV1==0,PA2->PA2_VRUNIT,SB0->B0_PRV1))
	
	//total liquido	
	_nTotal := _nTotal + (PA2->PA2_QUANT * PA2->PA2_VRUNIT)

	//total bruto
	_nTotBrut := _nTotBrut + (PA2->PA2_QUANT * IIF(SB0->B0_PRV1==0,PA2->PA2_VRUNIT,SB0->B0_PRV1) )
	
	//desconto total
	_nDesc := _nTotBrut - _nTotal
	
	PA2->(DbSkip())
	
	If Eof() .OR. PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA <> _cEnvPrec+PA1->PA1_CODCLI+PA1->PA1_LOJA
		_lFim := .T.
	Endif
	
Enddo

Return(.t.)