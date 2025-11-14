#INCLUDE "Rwmake.ch"
#INCLUDE "KEXA730.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ ImprEtiq   ³ Autor ³ Marcelo L. Hruschka   ³ Data ³ 17/07/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Imprime etiquetas apos a precificacao. Deve-se configurar os ³ ±±
±±³          ³ parametros MV_AUTENTI como "E", MV_ETIPORT e MV_ETIQPAD, com ³ ±±
±±³          ³ o modelo desejado.                                           ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 						   	                        ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ImprEtiq(_nEnvelope)

Local _lPrint := .T. 
Local ny

Private titulo     := PadC(OemToAnsi(STR0051),74)
Private cDesc1     := PadC(OemToAnsi(STR0052),74)
Private cDesc2     := ""
Private cDesc3     := ""
Private aReturn    := {}
Private nomeprog   := "KEXA020"
Private wnrel      := "KEXA020"
Private nLastKey   := 0
Private lRetorno   := .t.
Private lSaida     := .t.

Private _aModEtiqP := {}
Private _cPortaImp := GetNewPar("MV_ETIPORT","LPT1")
Private aReturn    := { "", 1, "" , 2, 1, _cPortaImp , "",IndexOrd() }
Private _cEnvelope := _nEnvelope

Public _cModEtiq  := GetNewPar("MV_ETIQPAD" ,"SIGA.ETQ")
Public _cEnvPrec   := _nEnvelope


If Upper(Substr(_cPortaImp,1,3)) <> "LPT"
   MsgAlert(OemToAnsi(STR0058))
   Return(.T.)
Endif   

If !MsgYesNo(OemToAnsi(STR0055))
   Return(.T.)
Endif



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicia processo de Impressao.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While .t.
    lRetorno    := .t.
    lSaida      := .t.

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
	If DbSeek(xFilial("SA1") + _cCliente)
	   If !Empty(A1_ETIQUE) 
	      If aScan(_aModEtiqP,Alltrim(A1_ETIQUE)) == 0
	         MsgInfo(OemToAnsi(STR0054)) 
	         Return(.F.)
	      Else 
	         _cModEtiq := Alltrim(A1_ETIQUE)+".ETQ"
	      Endif
	   Endif
	Endif      
	
	IF !File(_cModEtiq)
		Help(" ",1,"NOARQPAR")
		Return(.F.)
	endIf

	DbSelectArea("PA2")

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
	   	      cWrel:=SetPrint("PA2","","","",,,,.F.,,,,,,,'EPSON.DRV',.T.,,_cPortaImp)
		      if nLastKey == 27
		   	     Return (.F.)
		      EndIf
		   Endif   
		Else
		   Exit
		Endif      

	If nLastKey == 27
		Return(.f.)
	Endif
	
	SetDefault(aReturn,"PA2")
	
	RptStatus({|| lSaida:=EtiqEnve()})
	
	Set Device To Screen
	          
	If !lSaida
	   Loop
   	Endif

    //Comando para nao pular linhas apos impressao da ultima pagina 
	SetPgEject(.F.)    
	
    If aReturn[5] == 1
	   Set Printer TO
	   dbcommitAll()
       //ourspool(wnrel)
    Endif
	
	MS_FLUSH()

    Exit    	
Enddo

Return(.T.)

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
Local  _nFaltaLin
Private _lFim := .F.    
Private _lPriCabe := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas pelos Paramentros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _aMtzDeta   := {}    // Numero de Colunas Impressao do Produto
Private _aMtzRoda   := {}    // Numero de Colunas Impressao do Produto
Private _aCabecalho := {}    // Impressao do cabecalho
Private aTamEtiq    := {}	  // Tamanho da Nota Fiscal em Linhas
Private _nTotal     := 0
Private _nEtqAtual  := 1
Private _nLinha     := 0
Private _nLinhaT    := 0  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas pelos Paramentros                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private _TotCarreir := 0 
Private _TotLinCarc := 0 
Private _nTotLinhas := 0
Private _nTotEspHor := 0
Private _nTotEspaca := 0

Private _nTotBrut:= 0
Private _nDesc   := 0
Private _nItBrut := 0
Private nMtLinha := 0

If nLastKey == 27
   Return(.F.)
EndIf

Do While !_lFim

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Abre arquivo com as configuracoes da Etiqueta³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nHdlBco:=FOPEN(_cModEtiq,0+64)
	
	SetPrc(0,0)
	@ 00,00 pSay chr(15)
	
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
		nTam      := Val(SubStr(xBuffer,33,3))
		cConteudo := SubStr(xBuffer,36,80)
		
		cConteImp := &cConteudo   // Se Caracter ajusta o Tamanho
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inicia Processo de Impressao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case
			Case SubStr(xBuffer,1,1) == CHR(1)  // Imprime o Cabecalho
           	     @ nLinha,nCol pSay cConteImp
           	     _nLinha := nLinha
           	     _nLinhaT := nLinha
            	 AADD( _aCabecalho, {nCol,cConteudo} )
			Case SubStr(xBuffer,1,1) == CHR(2)
			     aadd(_aMtzDeta,{nCol,cConteudo})  
			Case SubStr(xBuffer,1,1) == CHR(3)     
			     aadd(_aMtzRoda,{nCol,cConteudo,nLinha})  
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

    If Len(_aMtzDeta) > 0
	   DetaEtiq(_aMtzDeta,_cEnvPrec)
	 Else
	 	If Len(_aMtzRoda) > 0
	 		CalcTot()
	 	EndIf  
	Endif                                    
	
	_nLinha++                       
	_nLinhaT++
	If Len(_aMtzRoda) > 0
	
		nMtLinha := _aMtzRoda[1,3]
		
       For _ny := 1 to Len(_aMtzRoda) 
           _cContMat := _aMtzRoda[_ny,2]
           _cContImp := &_cContMat                   
				If nMtLinha <> _aMtzRoda[_ny,3]		
					_nLinha++
					_nLinhaT++
				EndIf           
           If _nLinhaT < _nTotLinha   // Faz o tratamento, se ultrapassar a linha limite, sai o loop
              @ _nLinha,_aMtzRoda[_ny,1] pSay _cContImp          
           Else          
             _nLinhaT := 0
             _nEtqAtual++                    
             _lImpCabe := .T.                                                 
             For _nz := 1 To Len(_aCabecalho)
                 If _lImpCabe
                    _lImpCabe := .F.                                                 
                    _nLinha := _nLinha + _nTotEspaca         
                    cConteudo := _aCabecalho[_nz,2]
                    cConteImp := &cConteudo
                    @ _nLinha,_aCabecalho[_nz,1] pSay cConteImp
                 Else                               
                    cConteudo := _aCabecalho[_nz,2]
                    cConteImp := &cConteudo
                    @ _nLinha,_aCabecalho[_nz,1] pSay cConteImp
                 Endif   
             Next    
             _nLinha++
             _nLinhaT++
             @ _nLinha,_aMtzRoda[_ny,1] pSay _cContImp             
          Endif   
       Next   
	Endif   
	
	// Finalizacao da etiqueta e posicionamento na proxima
	_nFaltaLin := (_nTotLinha + _nTotEspaca) - _nLinhaT
	
	If _nFaltaLin  > 0
	   @ _nLinha+_nFaltaLin,00 pSay ""
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha os Arquivos ASC II                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FCLOSE(nHdlBco)
	
End

SetPrc(0,0)
@ 00,00 pSay chr(18)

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
±±³ Uso		 ³ Kodak    	              								    ³ ±±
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
Local ny , _nz


DbSelectArea("PA2")                
DbSetOrder(1)
DbSeek(xFilial("PA2") + _cEnvPrec + PA1->PA1_CODCLI + PA1->PA1_LOJA)
Do While !("PA2")->(Eof()) .and. PA2->PA2_ENVELO == _cEnvPrec .And. ;
			PA2->PA2_CLIENT+PA2->PA2_LOJA == PA1->PA1_CODCLI+PA1->PA1_LOJA
       
   // Cadastro de Produtos
   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1") + PA2->PA2_PRODUT)

	DbSelectArea("SB0")
	DbSetOrder(1)
	DbSeek(xFilial("SB0") + PA2->PA2_PRODUT)
	
   DbSelectArea("PA2")       

	//item bruto
	_nItBrut := (PA2->PA2_QUANT * IIF(SB0->B0_PRV1==0,PA2->PA2_VRUNIT,SB0->B0_PRV1))

   For ny := 1 to Len(_aMatriz)                                      
       _cContMat := _aMatriz[ny,2]
       _cContImp := &_cContMat                   
       If ny == 1     
          _nLinha++       
          _nLinhaT++
          If _nLinhaT < _nTotLinha   // Faz o tratamento, se ultrapassar a linha limite, sai o loop
             @ _nLinha,_aMatriz[ny,1] pSay _cContImp
          Else          
             _nLinhaT := 0
             _nEtqAtual++                    
             _lImpCabe := .T.                                                 
             For _nz := 1 To Len(_aCabecalho)
                 If _lImpCabe
                    _lImpCabe := .F.                                                 
                    _nLinha := _nLinha + _nTotEspaca
                    cConteudo := _aCabecalho[_nz,2]
                    cConteImp := &cConteudo
                    @ _nLinha,_aCabecalho[_nz,1] pSay cConteImp
                 Else                               
                    cConteudo := _aCabecalho[_nz,2]
                    cConteImp := &cConteudo
                    @ _nLinha,_aCabecalho[_nz,1] pSay cConteImp
                 Endif   
             Next    
             _nLinha++
             _nLinhaT++
             @ _nLinha,_aMatriz[ny,1] pSay _cContImp             
          Endif   
       Else
          @ _nLinha,_aMatriz[ny,1] pSay _cContImp          
       Endif   
   Next
   
   _nTotal := _nTotal + (PA2->PA2_QUANT * PA2->PA2_VRUNIT)

	//total bruto
	_nTotBrut := _nTotBrut + (PA2->PA2_QUANT * IIF(SB0->B0_PRV1==0,PA2->PA2_VRUNIT,SB0->B0_PRV1) )
	
	//desconto total
	_nDesc := _nTotBrut - _nTotal
	
   DbSkip()
   
   If Eof() .or. PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA <> _cEnvPrec+PA1->PA1_CODCLI+PA1->PA1_LOJA
      _lFim := .T.
   Endif   

Enddo

Return(.t.)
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
DbSeek(xFilial("PA2") + _cEnvPrec + PA1->PA1_CODCLI + PA1->PA1_LOJA)
Do While !("PA2")->(Eof()) .and. PA2->PA2_ENVELO == _cEnvPrec .And. ;
	PA2->PA2_CLIENT+PA2->PA2_LOJA == PA1->PA1_CODCLI+PA1->PA1_LOJA
	
	// Cadastro de Produtos
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1") + PA2->PA2_PRODUT)

	DbSelectArea("SB0")
	DbSetOrder(1)
	DbSeek(xFilial("SB0") + PA2->PA2_PRODUT)
		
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
	
	If Eof() .or. PA2->PA2_ENVELO+PA2->PA2_CLIENT+PA2->PA2_LOJA <> _cEnvPrec+PA1->PA1_CODCLI+PA1->PA1_LOJA
		_lFim := .T.
	Endif
	
Enddo

Return(.t.)