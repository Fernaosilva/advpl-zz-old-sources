#INCLUDE "rwmake.ch"
#INCLUDE "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ F240MARK³AUTOR: ³Luis Felipe Geraldo    ³DATA: ³ 31/08/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ P.E. que inverte a posicao das colunas Codigo de Barras e ³±±
±±³          ³ Centro de Custos na tela do bordero                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAFIN - Alumínio                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Financeiro                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³10/07/14³ INCLUSAO DE CAMPOS NO ORDENACAO CUSTOMIZADA ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ADRIANO GUEDES ³14/10/14³ CHAMADO 306137 NOVA ORDENAO DE CAMPOS       ³±±  
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function F240MARK()

Local _aRet     := {}
Local _aColunas := PARAMIXB
Local _nPosOK   := 0
Local _nPosPre  := 0
Local _nPosNum  := 0
Local _nPosFor  := 0
Local _nPosLoj  := 0
Local _nPosNom  := 0
Local _nPosTip  := 0
Local _nPosEmi  := 0
Local _nPosVen  := 0
Local _nPosVal  := 0
Local _nPosCod  := 0
Local _nPosbco  := 0 // RICARDO LIMA - 10/07/14
Local _nPosagf  := 0 // RICARDO LIMA - 10/07/14
Local _nPoscta  := 0 // RICARDO LIMA - 10/07/14
Local _nPosHist := 0 // Adriano Guedes   08/10/2014
Local _nPosVenR := 0 // Adriano Guedes   08/10/2014

//Adriano Guedes  chamado 306137   alterado as posicoes 08/10/2014
_nPosOK  := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_OK"} )
_nPosTip := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_TIPO"} )    // Adriano Guedes   08/10/2014 ALTERADO POSICAO
_nPosNum := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_NUM"} )     // Adriano Guedes   08/10/2014 ALTERADO POSICAO
_nPosPre := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_PREFIXO"} ) // Adriano Guedes   08/10/2014 ALTERADO POSICAO
_nPosFor := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_FORNECE"} ) // Adriano Guedes   08/10/2014 ALTERADO POSICAO
_nPosNom := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_NOMFOR"} )  // Adriano Guedes   08/10/2014 ALTERADO POSICAO
_nPosEmi := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_EMISSAO"} ) // Adriano Guedes   08/10/2014 ALTERADO POSICAO
_nPosVen := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_VENCREA"} ) // Adriano Guedes   08/10/2014 ALTERADO POSICAO
_nPosVal := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_VALOR"} )   // Adriano Guedes   08/10/2014 ALTERADO POSICAO
_nPosbco := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_A_BCFOR"} ) // RICARDO LIMA - 10/07/14
_nPosagf := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_A_AGFOR"} ) // RICARDO LIMA - 10/07/14
_nPoscta := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_A_CTFOR"} ) // RICARDO LIMA - 10/07/14
_nPosCod := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_CODBAR"} ) 
_nPosHist:= aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_HIST"} )    // Adriano Guedes   08/10/2014  NOVO CAMPO NA TELA 
_nPosVenR:= aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_VENCORI"} ) // Adriano Guedes   08/10/2014  NOVO CAMPO NA TELA
_nPosLoj := aScan( _aColunas , {|x| AllTrim(Upper(x[1])) == "E2_LOJA"} )
//---------------------------------------------------------------------------------------------
//Primeiro FOR = Adiciona as colunas que desejam que aparecam na frente
For _ni := 1 To Len(_aColunas)
  // Adriano Guedes  chamado 306137  08/10/2014   ajuste na posicao dos campos
	If _ni = _nPosOK .OR. _ni = _nPosTip .OR. _ni = _nPosNum .OR. _ni = _nPosFor .OR. _ni = _nPosNom .OR. _ni = _nPosEmi .OR. ;
	   _ni = _nPosVen .OR. _ni = _nPosVal 
	  /*
	   If _ni = _nPosOK .OR. _ni = _nPosPre .OR. _ni = _nPosNum .OR. _ni = _nPosFor .OR. _ni = _nPosLoj .OR. _ni = _nPosNom .OR. ;
	   _ni = _nPosbco .OR. _ni = _nPosagf .OR. _ni = _nPoscta .OR. _ni = _nPosTip .OR. ;  // RICARDO LIMA - 10/07/14
	   _ni = _nPosEmi .OR. _ni = _nPosVen .OR. _ni = _nPosVal .OR. _ni = _nPosCod
      */
  //------------------------------------------------------------------------------------------------------------------------------	
		AAdd( _aRet, { _aColunas[_ni,1] , _aColunas[_ni,2] , _aColunas[_ni,3] , _aColunas[_ni,4] })
	
	EndIf

Next

// Adriano Guedes  chamado 306137  08/10/2014   ajuste na posicao dos campos -------------------------------------------------------------
//Segundo FOR = Adiciona colunas sequencia seguinte conforme chamado 306137  14/10/2014
For _nj := 1 To Len(_aColunas)     
     If _nj = _nPosbco .OR. _nj = _nPosagf .OR. _nj = _nPoscta .OR. /*_nj = _nPosCod .OR.*/ _nj = _nPosHist .OR. _nj = _nPosVenR 
         If _nj = _nPosHist
          AAdd( _aRet, { _aColunas[_nPosCod,1] , _aColunas[_nPosCod,2] , _aColunas[_nPosCod,3] , _aColunas[_nPosCod,4] })
         Endif
          AAdd( _aRet, { _aColunas[_nj,1] , _aColunas[_nj,2] , _aColunas[_nj,3] , _aColunas[_nj,4] }) 
     Endif
Next     
//Terceiro FOR = Adiciona as demais colunas
For _nk := 1 To Len(_aColunas)
  
  If _nk <> _nPosOK .AND. _nk <> _nPosTip .AND. _nk <> _nPosNum .AND. _nk <> _nPosFor .AND. _nk <> _nPosNom .AND. _nk <> _nPosEmi .AND. ;
	   _nk <> _nPosVen .AND. _nk <> _nPosVal .AND. _nk <> _nPosCod .AND. _nk <> _nPosHist .AND. _nk <> _nPosVenR .AND. _nk <> _nPosbco ;
	   .AND. _nk <> _nPosagf .AND. _nk <> _nPoscta .AND. _nk <> _nPosCod .AND. _nk <> _nPosHist .AND. _nk <> _nPosVenR  
    
	/*
	If _nj <> _nPosOK .AND. _nj <> _nPosPre .AND. _nj <> _nPosNum .AND. _nj <> _nPosFor .AND. _nj <> _nPosLoj .AND. _nj <> _nPosNom .AND. ;
	   _nj <> _nPosbco .AND. _nj <> _nPosagf .AND. _nj <> _nPoscta .AND. ;  // RICARDO LIMA - 10/07/14
	   _nj <> _nPosTip .AND. _nj <> _nPosEmi .AND. _nj <> _nPosVen .AND. _nj <> _nPosVal .AND. _nj <> _nPosCod
	*/
		AAdd( _aRet, { _aColunas[_nk,1] , _aColunas[_nk,2] , _aColunas[_nk,3] , _aColunas[_nk,4] })
//---------------------------------------------------------------------------------------------------------------------------------------
	EndIf

Next

If Len(_aRet) = 0
	_aRet := PARAMIXB
EndIf
	    
Return _aRet
