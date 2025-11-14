#INCLUDE "Rwmake.ch"
#Include "Kexa730.ch" // Mantido o ch do kexa730 em funcao dos parametros
                       // que estao sendo gravados no arquivo texto 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ KEXA952    ³ Autor ³ Almeida               ³ Data ³ 12/11/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Imprime etiquetas para uso da mala direta.                   ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 						   	                            ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function KEXA952(_nEnvelope)

LOCAL _lRet         := .T.
LOCAL _nTamArq      := 0
LOCAL _nCol         := 0
LOCAL _nTam         := 0
LOCAL _nIndSA1      := 0
LOCAL _nLidos       := 0
LOCAL _nHdlBco      := 0
Local _nt           := 0
LOCAL _cDesc        := ""
LOCAL _cConTeudo    := "" 
LOCAL _cConTImp     := ""
LOCAL _cIndSA1      := ""
LOCAL _cIndex       := ""
LOCAL _xBuffer
Local _lPrint       := .T. 
Local _cDrive       := ""       
Local _aConfImp     := {}

Private _nTotReg      := 0
Private nLastKey    := 0
Private cWrel       := ""
Private _aModEtiqP  := {}
Private _cPortaImp  := ""                             
Private aReturn     := {}

Private _aMtzCabec  := {}
Private _nLinha     := 0
Private _nTotCarrei := 0 
Private _nTotLinCar := 0 
Private _nTotLinhas := 0
Private _nTotEspHor := 0
Private _nTotEspaca := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica nome do Arquivo configurador de etiquetas                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
// Solicita dados para ativacao da Impressora
_aConfImp  := DirectArq("*.ETQ",.T.) 
If Len(_aConfImp) == 0
   Return(Nil)
Endif   
_cDrive    := _aConfImp[1,1]  // - Drive da Impressora
_cPortaImp := _aConfImp[1,2]  // - Porta da Impressora
_cModEtiq  := _aConfImp[1,3]  // - Arquivo configurador de Nota Fiscal


If nLastKey == 27
   Return(.F.)
EndIf
	
If Len(_aConfImp)=0            // - Sai da rotina sem escolher
	Return(.f.)
Endif
	
IF !FILE(_cModEtiq)            // - Arquivo nao encontrado
	Help(" ",1,"NOARQPAR")
	Return(.f.)
endIf
                                // - Testa Impressora esta Pronta


While !IsPrinter(Val(Substr(_cPortaImp,4,1)))
	//	#DEFINE STR0059  "Impressora nao esta pronta. Deseja tenTar novamenTe? "
	If MsgYesNo(STR0059)
		Loop
	Else 
		Exit
	EndIf
EndDo

aReturn     := { "", 1, "" , 2, 1, _cPortaImp , "",IndexOrd() }

cWrel:=SetPrinT("SA1","","","",,,,.F.,,,,,,,_cDrive,.T.,,_cPortaImp) 
//cWrel:=SetPrint("SA1","KEXA952",,,,,,.F.,{},.F.,,,.F.) para verificar na tela - testes

If nLastKey == 27
	Return(.f.)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se ha registros a serem impressos        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_cIndSA1:= CriaTrab(nil,.f.)
_cIndex:= "A1_FILIAL+A1_MALADIR+A1_NOME"
DbSelectArea("SA1")
DbSetorder(1)
IndRegua("SA1",_cIndSA1,_cIndex,,,STR0060)//		#DEFINE STR0060  "Aguarde Gerando Arquivo"

_nIndSA1:= RetIndex("SA1")
dbSelectArea("SA1")
#IFNDEF TOP
	dbSetIndex(_cIndSA1+OrdBagExt())
#ENDIF
dbSetOrder(_nIndSA1+1)
CounT To _nTotReg For SA1->A1_MALADIR == "S"


If _nTotReg == 0
   Set Device To Screen
	//	#DEFINE STR0061  "Nao possui etiquetas a serem impressos.."
	MsgInfo(STR0061)
	RetIndex("SA1")
	Set Filter To
	dbGoTop()
	Ferase(_cIndSA1+OrdBagExt())
	Return
End



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre arquivo com as configuracoes da Etiqueta³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Le Arquivo de Parametrizacao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³O arquivo esta gravado na segui_nTe ordem: ³
//³Define CHR[5] Paramtetros                 ³
//³       CHR[1] Cabecalhoos                 ³
//³       CHR[2] Detalhe                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
_nHdlBco:=FOPEN(_cModEtiq,0+64)

FSEEK(_nHdlBco,0,0)
_nTamArq:=FSEEK(_nHdlBco,0,2)
FSEEK(_nHdlBco,0,0)

While _nLidos <= _nTamArq
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o tipo qual registro foi lido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	_xBuffer:=Space(117)
	FREAD(_nHdlBco,@_xBuffer,117)
	
	_cDesc     := SubStr(_xBuffer,02,25)
	_nLinha    := Val(SubStr(_xBuffer,27,3))
	_nCol      := Val(SubStr(_xBuffer,30,3))
	_nTam      := Val(SubStr(_xBuffer,33,3))
	_cConTeudo := SubStr(_xBuffer,36,80)           
	
	
	If !fa150Orig( _cConTeudo )           // Verifica se conteudo esta correto
		_nLidos+=117  
		_lRet:=.F.
		lOOP
	Endif            

	
	_cConTImp := &_cConTeudo   // Se Caracter ajusta o Tamanho
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia Processo de Impressao³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Do Case
		Case SubStr(_xBuffer,1,1) == CHR(1)  // Imprime o Cabecalho
			aadd(_aMtzCabec,{_cDesc,_nLinha,_nCol,_nTam,_cConTeudo})
		Case SubStr(_xBuffer,1,1) == CHR(2)
		   //#DEFINE STR0062  "Favor deixar os campos do configurador nas pastas Detalhes e Fim em Branco"
	    	//#DEFINE STR0063  "Devido os mesmos nao serem utilizadados na geracao de etiquetas para  Mala"
		   //#DEFINE STR0064  "Direta."
			MsgInfo(	STR0062+CHR(13)+;
						STR0063+CHR(13)+;
						STR0064+CHR(13))
         Return(.f.)
		Case SubStr(_xBuffer,1,1) == CHR(3)
		   //#DEFINE STR0062  "Favor deixar os campos do configurador nas pastas Detalhes e Fim em Branco"
	    	//#DEFINE STR0063  "Devido os mesmos nao serem utilizadados na geracao de etiquetas para  Mala"
		   //#DEFINE STR0064  "Direta."
			MsgInfo(	STR0062+CHR(13)+;
						STR0063+CHR(13)+;
						STR0064+CHR(13))  
			Return(.f.)			
		Case SubStr(_xBuffer,1,1) == CHR(5)         // Pega os Pagametros
			// STR0032    //"Qua_nT. de Carreiras      "
			// STR0033	  //"Caracters por Linha      "
			// STR0034    //"Qua_nTidade de Linhas     "
			// STR0035    //"Espacame_nTo Horizo_nTal   "
			// STR0036    //"Espacame_nTo Vertical     "
			If Upper(Alltrim(Substr(_xBuffer,2,30)))     == Upper(Alltrim(STR0032))    //"Qua_nT. de Carreiras      "
				_nTotCarrei := _nTam
			ElseIf Upper(Alltrim(Substr(_xBuffer,2,30))) == Upper(Alltrim(STR0033))   //"Caracters por Linha      "
				_nTotLinCar := _nTam
			ElseIf Upper(Alltrim(Substr(_xBuffer,2,30))) == Upper(Alltrim(STR0034))    //"Qua_nTidade de Linhas     "
				_nTotLinhas := _nTam
			ElseIf Upper(Alltrim(Substr(_xBuffer,2,30))) == Upper(Alltrim(STR0035))    //"Espacame_nTo Horizo_nTal   "
				_nTotEspHor := _nTam
			ElseIf Upper(Alltrim(Substr(_xBuffer,2,30))) == Upper(Alltrim(STR0036))    //"Espacame_nTo Vertical     "
				_nTotEspaca := _nTam
			Endif
	EndCase
	_nLidos+=117
	Loop
Enddo

FCLOSE(_nHdlBco)

	
If len(_aMtzCabec) == 0       // Nao tem cabecalho
	//	#DEFINE STR0065  "Configuracao da Etiqueta esta Incorreta Falta preencher o cabacalho"
	MsgInfo(STR0065)
   _lRet:=.f.
ElseIf	_nTotCarrei <= 0     //"QuanT. de Carreiras      "
	//	#DEFINE STR0066  "A Quantidade de Carreiras esta Incorreta"
	MsgInfo(STR0066)
   _lRet:=.f.
ElseIf	_nTotLinCar <= 0     //"Caracters por Linha      "
	//	#DEFINE STR0067  "O total de Caracter por linha esta Incorreto"
	MsgInfo(STR0067)
   _lRet:=.f.
ElseIf	_nTotLinhas <= 0      //"QuanTidade de Linhas     "
	//	#DEFINE STR0068  "A Quantidades de linhas esta Incorreto"
	MsgInfo(STR0068)
   _lRet:=.f.
ElseIf	_nTotEspHor < 0        //"EspacamenTo Horizo_nTal   "
	//	#DEFINE STR0069  "O Espacamento horizontal esta Incorreto"
	MsgInfo(STR0069)
   _lRet:=.f.
ElseIf	_nTotEspaca < 0        //"EspacamenTo Vertical     "
	//	#DEFINE STR0070  "O Espacamento Vertical esta Incorreto"
	MsgInfo(STR0070)
   _lRet:=.f.
Endif


If !_lRet
	Set Device To Screen
	Set PrinTer TO

	DbselectArea("SA1")     
	Set Filter To
	Ferase( _cIndSA1 + OrdBagExt())
	RetIndex("SA1")
//	dbSetOrder(8)
	DbOrderNickName("KEXSA13")
	Dbseek(xFilial("SA1") + 'S') 

   Return(Nil)
Endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Chama rotina de Impressao                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetDefault(aReturn,"SA1")

RptStatus({|| EtiqEnve()})

Set Device To Screen

DbselectArea("SA1")     
Set Filter To
Ferase( _cIndSA1 + OrdBagExt())
RetIndex("SA1")
//dbSetOrder(8)
DbOrderNickName("KEXSA13")
Dbseek(xFilial("SA1") + 'S') 

if aReturn[5] == 1
	Set PrinTer TO
	dbcommitAll()
//   OurSpool(cWrel) - para testes na rotina
Endif

MS_FLUSH()

Return(.T.)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o    ³ EtiqEnve   ³ Autor ³ Almeida               ³ Data ³ 12/11/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Esta rotina apenas e a responsavel pela impressoa            ³ ±±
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

Local _aEtqImp   := {}
Local _nEtq      := 0

SetRegua(_nTotReg)


dbSelectArea("SA1")
Dbseek(xFilial("SA1")+"S")

While !Eof() .and.  xFilial("SA1")+"S" == (SA1->A1_FILIAL+SA1->A1_MALADIR)

     _aEtqImp:=MonTa_Etiq()
     iF len(_aEtqImp) == 0
        exit
     endif

	  SetPrc(0,0)
	  FOR _nEtq := 1 TO LEN(_aEtqImp)
	      @ VAL(_aEtqImp[_nEtq,1]) , VAL(_aEtqImp[_nEtq,2]) PSAY _aEtqImp[_nEtq,3]
	  NEXT nEtq
         
Enddo
Return(NIL)
        

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿ ±±
±±³Fun‡„o	 ³ MonTa_Etiq ³ Autor ³ Almeira               ³ Data ³ 12/11/01 ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Descri‡„o ³ Esta funcao retorna uma matriz com uma carreita de etiquetas ³ ±±
±±³          ³ a ser emitidas.                                              ³ ±±
±±³          ³ As carreiras estam totalme_nTe configuradas atraves dos      ³ ±±
±±³     	    ³ dos parametros.				   	                            ³ ±±
±±³     	    ³          						   	                            ³ ±±
±±³          ³ _nTotCarrei    // Numero de Carreiras                        ³ ±±
±±³          ³ _nTotLinCar    // Total de Caracter por etiqueta             ³ ±±
±±³          ³ _nTotLinhas    // Numero de Linhas por Etiqueta              ³ ±±
±±³          ³ _nTotEspHor    // Espaco Horizo_nTal                         ³ ±±
±±³          ³ _nTotEspaca    // Espaco Vertical                            ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³Retorna   ³ Retorna uma matriz com a carreira configurada com            ³ ±±
±±³     	    ³ espacame_nTo horizo_nTal e vertical.                         ³ ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´ ±±
±±³ Uso		 ³ SigaLoja 						   	                            ³ ±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function MonTa_Etiq()
		 LOCAL _aEtiquetas := {}   // Matriz de resposta
		 LOCAL _nCabec     := 0    // Contador dos itens do cabecalho  
		 LOCAL _nCarreira  := 1    // Contador do numero de carreiras
		 LOCAL _cConteudo  := ""   // Armazena o conteudo a ser impresso
		 LOCAL _nLin       := 0    // Armazena a linha a ser impressa
		 LOCAL _nCol       := 0    // Armazena a coluna a ser impressa
		 LOCAL _nTam       := 0    // Armazena o tamanho do conteudo a ser impresso
		 LOCAL _nLinha     := 0    // Armazena a qtde de linhas impressas
		 LOCAL _nLinAtu    := 0    // Controle da posicao atual da linha
       LOCAL _nTamAtu    := 0    // Controle do tamanho total de caracteres da linha
       LOCAL _nPriLin    := 0    // Armazena o valor da primeira linha da etiqueta
       
       FOR _nCarreira := 1 TO _nTotCarrei // Executa o numero de carreiras que houverem para cada registro do SA1
       	  // Se nao houver mais registros compativeis com o filtro da Mala Direta, finaliza o processo.
       	  IF SA1->(EOF()) .OR. xFilial("SA1")+"S" != SA1->(A1_FILIAL+A1_MALADIR)
       	     EXIT
       	  ENDIF

           IncRegua() 

       	  // Zera as variaveis de controle 
       	  _nLinAtu   := 999
           _nTamAtu   := 0
           _nLinha    := 0
           _nPriLin   := _aMtzCabec[1,2]

           // Loop para gerar a etiqueta
	 		  FOR _nCabec    := 1 TO LEN(_aMtzCabec)
 		 	      _nLin      := _aMtzCabec[_nCabec,2]
  		 		   _nCol      := _aMtzCabec[_nCabec,3]
  		 		   _nTam      := _aMtzCabec[_nCabec,4]
		 		   _cConteudo := _aMtzCabec[_nCabec,5]
		 		   _cConteudo := &(_cConteudo)

		 		   IF _nLinAtu <> _nLin    // Faz o controle de mudanca de linha para
		 		      _nLinAtu := _nLin    // zerar o controle de tamanho de caracteres da etiqueta
		 		      _nTamAtu := 0        // e somar o acumulador de linhas utilizadas
		 		      _nLinha  ++
		 		   ENDIF

		 		   IF _nLinha > _nTotLinhas // Se a linha estiver fora do tamanho especificado
		 		      EXIT                  // para a etiqueta, ignora a linha
		 		 	ENDIF                      
		 		 	
		 		 	IF _nCol > _nTotLinCar   // Se a coluna for maior que o tamanho de caracteres 
		 		 	   LOOP                  // especificado para a etiqueta, ignora a coluna
		 		 	ENDIF
		 		     
		 		        
		 		   // Nao permitir que o texto impresso seja maior que o tamanho definido para a etiqueta
		 		   _nTam      := IIF(_nTam >(_nTotLinCar-_nTamAtu),(_nTotLinCar-_nTamAtu),_nTam)     
		 		   
		 		   // Somar o espacamento para a proxima carreira
		 		   _nCol      += (_nCarreira-1)*(_nTotEspHor+_nTotLinCar)
		 		 
	 		      // Adiciona na matriz de retorno, a linha, a coluna e o conteudo a ser impresso
	 		      AADD(_aEtiquetas,{STRZERO(_nLin,3),STRZERO(_nCol,3),SUBSTR(_cConteudo,1,_nTam)})

               // Acumula a variavel para verificar o tamanho da etiqueta
	 		      _nTamAtu += _nTam
		 	  NEXT _nCabec	     
		 		     
		 	  SA1->(DBSKIP())
		 NEXT _nCarreira	   
		 
		 _nLinAtu += IIF( _nPriLin > 0 , 1 , 2) // pular para proxima linha
		 
		 // Acumula o espacamento vertical entre uma carreira e a proxima
		 FOR _nCarreira := _nLinAtu TO (_nLinAtu+_nTotEspaca+_nTotLinhas-_nLinha-1)

	        // Adiciona na matriz de retorno, a linha, a coluna e o conteudo a ser impresso
	 		  AADD(_aEtiquetas,{STRZERO(_nCarreira,3),STRZERO(0,3),SPACE(1)})
	 	 NEXT _nCarreira
		 
	    // coloca em ordem de impressao por linha + coluna
		 _aEtiquetas := ASORT(_aEtiquetas ,,,{ |x,y| (x[1]+x[2]) < (y[1]+y[2])})
		 
Return(_aEtiquetas)


/*/
Local	_cDescrico := ""
Local _nCol      := 0
Local _nLin      := 0
Local _aEtiquetas:= Array(_nTotCarrei,_nTotLinhas+_nTotEspHor)  // [Colunas][Linhas]
Local _nCol      := 0  // Controla a Coluna da Matriz a ser Impressa
Local _nLin      := 0  // Controla a Linha da Matriz a ser impressa
Local _nLinha    := 0  // Controla a linha de impressao
Local _nColuna   := 0  // Controla a Coluna de Impressao

     _nCol   :=0  // Controla a Coluna da Matriz a ser Impressa
     _nLin   :=0  // Controla a Linha da Matriz a ser impressa
     _nLinha :=0  // Controla a linha de impressao
     _nColuna:=0  // Controla a Coluna de Impressao
     
     For _nLin:= 1 to _nTotLinhas+_nTotEspHor
         _nLinha :=PROW()+1 
  	      For _nCol:= 1 to _nTotCarrei
				 _nColuna:=IIF(_nCol == 1,0,Pcol()) 
	          @ _nLinha,_nColuna PSAY _aEtqImp[_nCol,_nLin]
         Next
     Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Colunas das etiquetas³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

// _nTotCarrei            // Numero de Carreiras
For _nCol:= 1 to _nTotCarrei
	
	IncRegua()
	
	// Preenche todas as linhas da etiqueta com estacos em branco
	// inclusive a linha de espacamento horizontal e os caracteres
	// de espacamento Vertical.
	For _nLin:= 1 to (_nTotLinhas+_nTotEspHor)
		_aEtiquetas[_nCol][_nLin]:= Space(_nTotLinCar+_nTotEspaca)
	Next nY
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Linhas das etiquetas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	// _nTotLinhas            // Numero de Linhas por Etiqueta
	For _nLin:= 1 to _nTotLinhas
		_cDescrico := _aMtzCabec[_nLin,1]
		_cConTImp := &(_aMtzCabec[_nLin,5])
		
		// _nTotLinCar        // Total de Caracter por etiqueta
		If len(_cConTImp) > _nTotLinCar
			_cConTImp := substr(_cConTImp,1,_nTotLinCar)
		ElseIF len(_cConTImp) < _nTotLinCar
			_cConTImp := _cConTImp + Space(_nTotLinCar-len(_cConTImp))
		Endif
		// _nTotEspaca         // Espaco Vertical
		_cConTImp := _cConTImp + Space(_nTotEspaca)
		
		// Grava o conteudo nas etiquetas
		_aEtiquetas[_nCol][_nLin]:= _cConTImp
		
	Next
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Proxima etique e proximo registro ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbselectArea("SA1")
	SA1->(Dbskip())
	
	If Eof() .or.  xFilial("SA1")+"S" # (SA1->A1_FILIAL+SA1->A1_MALADIR)
		Return(_aEtiquetas)
	Endif

Next _nCol



Return(_aEtiquetas)


