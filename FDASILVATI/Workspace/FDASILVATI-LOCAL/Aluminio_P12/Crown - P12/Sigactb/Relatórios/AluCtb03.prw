#include "protheus.ch"
#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUCTB03  ³AUTOR: ³Adriano Marion (MR)         ³DATA: ³ 15/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio conciliacao financeira (bx pagar) x contabilidade     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - Crown Embalagens                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marion         ³23/03/07³ Tratamento do campo CT2_ATIVDE                    ³±±
±±³Marion         ³10/05/07³ Lista somente titulos que o tipo esta contido no  ³±±
±±³               ³        ³ MV_PAR05                                          ³±±
±±³Luiz Cesar     ³04/06/07³ Verificacao abertura arquivos de trabalho         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function AluCtb03()  

Local   _ctitulo	:= ""
Private _oPrn       := TMSPrinter():New("Relatorio de Conciliacao Contabil (Bx a pagar) x Financeiro")
Private _cPerg	 	:= "ALCT01"
Private _nomeProg   := "ALUCTB03"
Private _nLin       := 0
Private _nPag       := 0

Private _aCpoTRBCT2:= {	{ "DT"      , "C" ,8  , 0},;
						{ "NF"      , "C" ,20 , 0},;
					    { "VALOR"   , "N" ,17 , 2},; 
					    { "INTEGRA" , "C" ,1  , 0}}


_oPrn:SetPorTrait()  

_oFont1    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont6    := TFont():New("Arial"      ,9,08,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont3    := TFont():New("Courier New",9,12,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
_oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)

AjustaSx1()

If !Pergunte("ALCT01",.T.)
	Return(.T.)
EndIf	

MsgRun("Gerando relatorio, aguarde...","",{|| AlCtImp()})

DbSelectArea("TRB1")
DbCloseArea()
DbSelectArea("TRB2")
DbCloseArea()
DbSelectArea("TRB3")
DbCloseArea()
DbSelectArea("TRBCT2")
DbCloseArea()
DbSelectArea("TR2CT2")
DbCloseArea()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALCTIMP   ³AUTOR: ³Adriano Marion (MR)         ³DATA: ³ 15/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Impressão do relatorio                                   	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - Crown Embalagens                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function AlCtImp()

Local _cParCC    := GetMv("CE_CTB02")
Local _cForn     := ''
Local _cCodForn  := ''
Local _nValorFin := 0
Local _nValorCtb := 0 
Local _nLin      := 0 
Local _nTVlFin   := 0
Local _nTVlCtb   := 0
Local _cQueryCtb := " "

DbSelectArea("SE5")
DbGoTop()
_cQueryCtb := " "
_cQueryCtb := "SELECT E5_DATA,E5_PREFIXO,E5_NUMERO,E5_TIPO,E5_CLIFOR,E5_LOJA,E5_DTDIGIT,Sum(E5_VALOR)-Sum(E5_VLMULTA) E5_VALOR FROM" + RetSqlName('SE5')
_cQueryCtb += " WHERE D_E_L_E_T_ <> '*' AND"
_cQueryCtb += " E5_FILIAL = '"+xFilial("SE5")+"' AND"
_cQueryCtb += " E5_DATA BETWEEN '"+dtos(MV_PAR03)+"' AND '"+dtos(MV_PAR04)+"' AND"
_cQueryCtb += " E5_RECPAG = 'P' AND"
_cQueryCtb += " E5_TIPODOC IN ('BA','VL') AND"
_cQueryCtb += " E5_MOTBX NOT IN ('FAT') AND"
_cQueryCtb += " E5_SITUACA <> 'C'"  
_cQueryCtb += " GROUP BY E5_DATA,E5_PREFIXO,E5_NUMERO,E5_TIPO,E5_CLIFOR,E5_LOJA,E5_DTDIGIT"  
_cQueryCtb  := ChangeQuery(_cQueryCtb)

*--------------------------------------------------------------* 
*  Alterado por Luiz Cesar - 04/06/2007 Verificacao se arquivo de trabalho ja esta aberto
*--------------------------------------------------------------*
If ( Select ( "TRB1" ) <> 0 )
	dbSelectArea ("TRB1")
	dbCloseArea ()
Endif
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQueryCtb), "TRB1", .F.)                  

DbSelectArea("CT2")
DbGoTop()
_cQueryCtb := " "
_cQueryCtb := "SELECT CT2_DATA,CT2_ATIVDE,Sum(CT2_VALOR) VALOR FROM" + RetSqlName('CT2')
_cQueryCtb += " WHERE D_E_L_E_T_ <> '*' AND"
_cQueryCtb += " CT2_FILIAL = '"+xFilial("CT2")+"' AND"
_cQueryCtb += " RTRIM(LTRIM(CT2_DEBITO)) IN ("+_cParCC+") AND" 
_cQueryCtb += " CT2_ROTINA <> 'FINA050' AND" 
_cQueryCtb += " CT2_DATA BETWEEN '"+dtos(MV_PAR03)+"' AND '"+dtos(MV_PAR04)+"'"
_cQueryCtb += " GROUP BY CT2_DATA,CT2_ATIVDE"
_cQueryCtb += " ORDER BY CT2_DATA,CT2_ATIVDE"
_cQueryCtb  := ChangeQuery(_cQueryCtb)

*--------------------------------------------------------------* 
*  Alterado por Luiz Cesar - 04/06/2007 Verificacao se arquivo de trabalho ja esta aberto
*--------------------------------------------------------------*
If ( Select ( "TRB2" ) <> 0 )
	dbSelectArea ("TRB2")
	dbCloseArea ()
Endif
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQueryCtb), "TRB2", .F.)                  
_cTabAux := CriaTrab(_aCpoTRBCT2, .T.)

dbUseArea(.T.,,_cTabAux,"TRBCT2",.F.)
IndRegua("TRBCT2",_cTabAux,"NF",,)   
DbSelectArea("TRB2")
DbGoTop()
Do While !Eof()                                             
   Reclock("TRBCT2",.T.)
   DT     := TRB2->CT2_DATA
   NF     := TRB2->CT2_ATIVDE
   VALOR  := TRB2->VALOR
   MsUnlock()
   DbSelectArea("TRB2")
   DbSkip()
Enddo   

DbSelectArea("CT2")
DbGoTop()
_cQueryCtb := " "
_cQueryCtb := "SELECT CT2_DATA,CT2_ATIVDE,CT2_DEBITO,CT2_VALOR VALOR FROM" + RetSqlName('CT2')
_cQueryCtb += " WHERE D_E_L_E_T_ <> '*' AND"
_cQueryCtb += " CT2_FILIAL = '"+xFilial("CT2")+"' AND"
_cQueryCtb += " RTRIM(LTRIM(CT2_DEBITO)) IN ("+_cParCC+") AND" 
_cQueryCtb += " CT2_DATA BETWEEN '"+dtos(MV_PAR03)+"' AND '"+dtos(MV_PAR04)+"' AND"
_cQueryCtb += " CT2_ROTINA <> 'FINA050' AND" 
_cQueryCtb += " CT2_ATIVDE = ' '" 
_cQueryCtb += " ORDER BY CT2_DATA,CT2_ATIVDE"
_cQueryCtb := ChangeQuery(_cQueryCtb)

*--------------------------------------------------------------* 
*  Alterado por Luiz Cesar - 04/06/2007 Verificacao se arquivo de trabalho ja esta aberto
*--------------------------------------------------------------*
If ( Select ( "TRB3" ) <> 0 )
	dbSelectArea ("TRB3")
	dbCloseArea ()
Endif
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQueryCtb), "TRB3", .F.)                  
_cTabAux := CriaTrab(_aCpoTRBCT2, .T.)

dbUseArea(.T.,,_cTabAux,"TR2CT2",.F.)
IndRegua("TR2CT2",_cTabAux,"NF",,)   
DbSelectArea("TRB3")
DbGoTop()
Do While !Eof()
   Reclock("TR2CT2",.T.)
   DT     := TRB3->CT2_DATA
   NF     := TRB3->CT2_DEBITO
   VALOR  := TRB3->VALOR
   MsUnlock()
   DbSelectArea("TRB3")
   DbSkip()
Enddo   

AlCtCab()
_nLin := 300

DbSelectArea("TRB1")
DbGotop()
Do While !Eof() 

   If TRB1->E5_TIPO $ alltrim(MV_PAR05)
   	     
      _nValorCtb := 0 
      _cForn := ' '
      _cCodForn := ' '

      DbSelectArea("SA2")
      DbSetOrder(1)
      If DbSeek(xFilial("SA2")+ TRB1->E5_CLIFOR + TRB1->E5_LOJA)
         _cForn    := SA2->A2_NREDUZ
         _cCodForn := TRB1->E5_CLIFOR + TRB1->E5_LOJA
      Endif  
   
      DbSelectArea("TRBCT2")
      DbSeek(TRB1->E5_NUMERO+TRB1->E5_PREFIXO)
      Do While !Eof() .AND. TRB1->E5_PREFIXO == SUBSTR(TRBCT2->NF,10,3)  .AND. ;
                             TRB1->E5_NUMERO  == SUBSTR(TRBCT2->NF,1,9)  .AND. ;
                             TRB1->E5_CLIFOR  == SUBSTR(TRBCT2->NF,13,6) .AND. ;
                             TRB1->E5_LOJA    == SUBSTR(TRBCT2->NF,19,2) 
                                                  
         
         
         If TRB1->E5_DTDIGIT == TRB1->E5_DATA
            _nValorCtb += TRBCT2->VALOR  
         Endif   

         If Reclock("TRBCT2",.F.)
            TRBCT2->INTEGRA := "S"
            MsUnlock()
         Endif   
  
         DbSelectArea("TRBCT2")
         DbSkip()
      
      Enddo
     
      _oPrn:Say( _nLin , 0050 , SUBSTR(TRB1->E5_DTDIGIT,7,2)+"/"+SUBSTR(TRB1->E5_DTDIGIT,5,2)+"/"+SUBSTR(TRB1->E5_DTDIGIT,3,2) , _oFont3 )
      _oPrn:Say( _nLin , 0400 , TRB1->E5_PREFIXO+TRB1->E5_NUMERO , _oFont3 )
      _oPrn:Say( _nLin , 0700 , _cForn , _oFont3 )	     
      _oPrn:Say( _nLin , 1400 , Transform(_nValorCtb, "@E 99,999,999.99") , _oFont3 )
      _oPrn:Say( _nLin , 2050 , Transform(TRB1->E5_VALOR , "@E 99,999,999.99")  , _oFont3 )     
      
      If TRB1->E5_VALOR <> _nValorCtb
        _nLin+= 70
        _oPrn:Say( _nLin , 2050 , Transform((TRB1->E5_VALOR-_nValorCtb) , "@E 99,999,999.99")  , _oFont3 )  
        _nLin+=50
        _oPrn:Line(_nlin,2050,_nlin,2500)   	  // horizontal  
        _nLin-=50
      Endif  
      
      _nTVlFin += TRB1->E5_VALOR 
      _nTVlCtb += _nValorCtb
   
      if _nlin >= 2730 .or. TRB1->(Eof())
         _nLin+=70
         _oPrn:Line(_nlin,0050,_nlin,2500)   	  // horizontal
         _oPrn:EndPage() 	 		
         AlCtCab()
         _nLin := 200
      Endif   
   
      _nLin += 70

   Endif
   
   DbSelectArea("TRB1")
   DbSkip()
   
Enddo
                         
_oPrn:Line(_nlin,0050,_nlin,2500)   	  // horizontal
_nLin += 70
_oPrn:Say( _nLin , 1000 , "TOTAL" , _oFont5 )
_oPrn:Say( _nLin , 1400 , Transform(_nTVlCtb, "@E 99,999,999.99"), _oFont5 )
_oPrn:Say( _nLin , 2050 , Transform(_nTVlFin, "@E 99,999,999.99"), _oFont5 )     
_nLin += 70
_oPrn:Line(_nlin,0050,_nlin,2500)   	  // horizontal
_nLin += 70
DbSelectArea("TRBCT2")
DbGoTop()
Do While !Eof()
   If TRBCT2->INTEGRA <> "S"
      *------------------------------*
      * Incluido por Marion em 10/05/07 *
      *------------------------------*     
      DbSelectArea("SE2")
      DbSetOrder(6)
      If DbSeek(xFilial("SE2") + SUBSTR(TRBCT2->NF,10,6) + SUBSTR(TRBCT2->NF,16,2) + SUBSTR(TRBCT2->NF,7,3) + SUBSTR(TRBCT2->NF,1,6))
         If ALLTRIM(SE2->E2_TIPO) $ alltrim(MV_PAR05)
      *------------------------------*
            _oPrn:Say( _nLin , 0050 , SUBSTR(TRBCT2->DT,7,2)+"/"+SUBSTR(TRBCT2->DT,5,2)+"/"+SUBSTR(TRBCT2->DT,3,2) , _oFont3 )
            _oPrn:Say( _nLin , 0400 , SUBSTR(TRBCT2->NF,1,9) , _oFont3 )
            _oPrn:Say( _nLin , 1400 , Transform(TRBCT2->VALOR, "@E 99,999,999.99") , _oFont3 )
            _oPrn:Say( _nLin , 2050 , "CTB sem FIN" , _oFont3 )     
            _nLin += 70
         Endif   
      Endif   
   Endif
   DbSelectArea("TRBCT2")
   DbSkip()
Enddo   

DbSelectArea("TR2CT2")
DbGoTop()
Do While !Eof()
   _oPrn:Say( _nLin , 0050 , SUBSTR(TR2CT2->DT,7,2)+"/"+SUBSTR(TR2CT2->DT,5,2)+"/"+SUBSTR(TR2CT2->DT,3,2) , _oFont3 )
   _oPrn:Say( _nLin , 0400 , SUBSTR(TR2CT2->NF,1,9) , _oFont3 )
   _oPrn:Say( _nLin , 1400 , Transform(TR2CT2->VALOR, "@E 99,999,999.99") , _oFont3 )
   _oPrn:Say( _nLin , 2050 , "CTB sem FIN" , _oFont3 )     
   _nLin += 70
   DbSelectArea("TR2CT2")
   DbSkip()
Enddo   

_oPrn:EndPage() 	 		
_oPrn:Preview()  	// Visualiza antes de imprimir

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALCTCAB   ³AUTOR: ³Adriano Marion (MR)         ³DATA: ³ 16/03/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio conciliacao financeira bx pagar x contabilidade       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - Crown Embalagens                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

Static Function AlCtCab()

_oPrn :StartPage()
_nPag +=1

_nLin   := 10

_oPrn:Say( _nLin , 050  , "CROWN/ALUCTB03"                                  , _oFont1 )
_oPrn:Say( _nLin , 650  , "Relatorio de Conciliacao Financeiro x Contabil"  , _oFont2 )
_oPrn:Say( _nLin , 2200 , "PAG.:"                                           , _oFont1 )
_oPrn:Say( _nLin , 2300 , strzero(_nPag,3)                                  , _oFont1 )
_nLin +=50
_oPrn:Say( _nLin , 1200 , "( Baixas a Pagar )"                              , _oFont6 )
_nLin += 100
_oPrn:Line(_nlin,0050,_nlin,2500)   	  // horizontal
_nLin += 20
_oPrn:Say( _nLin , 0050 , "Data"                               , _oFont3 )
_oPrn:Say( _nLin , 0450 , "Titulo"                             , _oFont3 )
_oPrn:Say( _nLin , 0700 , "Fornecedor"                         , _oFont3 )
_oPrn:Say( _nLin , 1400 , "Valor Contabil"                     , _oFont3 )
_oPrn:Say( _nLin , 1980 , "Valor Financeiro"                   , _oFont3 )
_nLin += 50
_oPrn:Line(_nlin,0050,_nlin,2500)   	  // horizontal
_nLin := 200

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1  ³ Autor ³Katia Cilene Cruz Bugov(JMJ)³ Data ³ 31/07/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ALUCTB02                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX1(_cPerg)                                                                                                 

Local	lRet		:=	.T.
Local	aHelpPor	:=	{}
Local	aHelpEng	:=	{}
Local	aHelpSpa	:=	{}
//
Aadd (aHelpPor, "")	
Aadd (aHelpPor, "")	
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")	
PutSx1("ALCT01","01","Titulo de ?"     ,"","","MV_CH1","C",6,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "")	
Aadd (aHelpPor, "")	                               
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")                               
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")                               
PutSx1 ("ALCT01","02","Titulo ate ?","","","MV_CH2","C",6,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
Aadd (aHelpPor, "")	
Aadd (aHelpPor, "")	
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")	
PutSx1("ALCT01","03","Data de ?"     ,"","","MV_CH3","D",8,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "")	
Aadd (aHelpPor, "")	                               
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")                               
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")                               
PutSx1 ("ALCT01","04","Data ate ?","","","MV_CH4","D",8,0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "")	
Aadd (aHelpPor, "")	                               
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")                               
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")                               
PutSx1 ("ALCT01","05","Tipo     ?","","","MV_CH5","C",20,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


Return(.t.)
