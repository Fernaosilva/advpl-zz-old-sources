#include "protheus.ch"
#include "rwmake.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUCTB02  ³AUTOR: ³Katia Cilene Cruz Bugov(JMJ)³DATA: ³ 12/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio conciliacao financeira x contabilidade                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Contabilidade Gerencial - Crown Embalagens                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov(JMJ³30/10/06³Criacao de Query/melhora de performance.           ³±±
±±³Luiz Cesar     ³30/05/07³Correcao da busca das informacoes no SF1 e SE2     ³±±
±±³Luiz Cesar     ³04/06/07³ Verificacao abertura arquivos de trabalho         ³±±
±±³Luiz Cesar     ³27/10/08³ Correcao tamanho do campo nota fiscal             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function AluCtb02()  

Local   _ctitulo	:= ""
Private _oPrn       := TMSPrinter():New("Relatorio de Conciliacao Contabil x Financeiro")
Private _cPerg	 	:= "ALCT01    "
Private _nomeProg   := "ALUCTB02"
Private _nLin       := 0
Private _nPag       := 0

_oPrn:SetPorTrait()  

_oFont1    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont6    := TFont():New("Arial"      ,9,08,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont3    := TFont():New("Courier New",9,12,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
_oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)

AjustaSx1()

If !Pergunte("ALCT01    ",.T.)
	Return(.T.)
EndIf	

MsgRun("Gerando relatorio, aguarde...","",{|| AlCtImp()})

DbSelectArea ("TRB1")
dbCloseArea ()

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALCTIMP   ³AUTOR: ³Katia Cilene Cruz Bugov(JMJ)³DATA: ³ 12/07/06 ³±±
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
±±³Katia Bugov    ³30/10/06³ Query para agilizar o processo.                   ³±±
±±³Luiz Cesar     ³30/05/07³Correcao da busca das informacoes no SF1 e SE2     ³±±
±±³Luiz Cesar     ³04/06/07³ Verificacao abertura arquivos de trabalho         ³±±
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
Local _cQuery    := ''
Local _nRecno    := 0
Local _cchaveSF1 := ''
Local _cchaveSE2 := ''

DbSelectArea("CT2")

*--------------------------------------------------------------* 
*  Alterado por Katia Bugov - 08/03/2006                              *
*--------------------------------------------------------------*

_cQuery := " SELECT * FROM "+RetSqlName('CT2')+" "
_cQuery += " WHERE D_E_L_E_T_ <> '*' AND "
_cQuery += " RTRIM(LTRIM(CT2_CREDIT)) IN ("+_cParCC+") AND "
_cQuery += " CT2_DATA BETWEEN '"+dtos(MV_PAR03)+"' AND '"+dtos(MV_PAR04)+"' "
_cQuery += " AND CT2_FILIAL = '" +xFilial("CT2")+ "'"
_cQuery  := ChangeQuery(_cQuery)

*--------------------------------------------------------------* 
*  Alterado por Luiz Cesar - 04/06/2007 Verificacao se arquivo de trabalho ja esta aberto
*--------------------------------------------------------------*
If ( Select ( "TRB1" ) <> 0 )
	dbSelectArea ("TRB1")
	dbCloseArea ()
Endif
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TRB1", .F.)                  

DbSelectArea("TRB1")
DbGotop()

*--------------------------------------------------------------*

AlCtCab()
_nLin := 300

While ! TRB1->(Eof())   

   _cForn    := ''
   _cCodForn := ''
   
   _cNfForn   := TRB1->CT2_A_NF
   _nValorCtb := 0
*--------------------------------------------------------------* 
*  Alterado por Luiz Cesar - 30/05/2007 criada variaveis para controle da busca de informacoes
*--------------------------------------------------------------*
   _cchaveSF1 :=xFilial("SF1")+SUBSTR(TRB1->CT2_A_NF,4,9)+SUBSTR(TRB1->CT2_A_NF,1,3)+SUBSTR(TRB1->CT2_A_NF,13,6)+SUBSTR(TRB1->CT2_A_NF,19,2) 
   _cchaveSE2 :=xFilial("SE2")+SUBSTR(TRB1->CT2_A_NF,13,8)+SUBSTR(TRB1->CT2_A_NF,1,12)
   _cdata     := SUBSTR(TRB1->CT2_DATA,7,2)+"/"+SUBSTR(TRB1->CT2_DATA,5,2)+"/"+SUBSTR(TRB1->CT2_DATA,3,2)

// Luiz Cesar - 27/10/2008 - Corrigido tamanho da NF para impressao - de 9 para 12 (Prefixo + Numero)
   _cNf       := SUBSTR(TRB1->CT2_A_NF,1,12)
   
*--------------------------------------------------------------* 
*  Alterado por Luiz Cesar - 30/05/2007 Otimizacao da busca de informacoes
*--------------------------------------------------------------*
   if ! TRB1->(EOF()) .AND. Alltrim(_cNfForn)<>''
      While ! TRB1->(EOF()) .AND. TRB1->CT2_FILIAL+TRB1->CT2_A_NF = xFilial("CT2")+_cNfForn
   
         _nValorCtb += TRB1->CT2_VALOR        
         _nRecno := TRB1->(Recno())
      
         TRB1->(DbSkip()) 
      Enddo             
   else
         TRB1->(DbSkip()) 
         loop
   endif   
   
    
   DbSelectArea("SF1")
   DbSetOrder(1)
   
*--------------------------------------------------------------* 
*  Alterado por Luiz Cesar - 30/05/2007 substituida busca atraves da variavel
*--------------------------------------------------------------*
   If DbSeek(_cchaveSF1)
   
      DbSelectArea("SA2")
      DbSetOrder(1)
	  
         If DbSeek(xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA)
	     
            _cForn    := SA2->A2_NREDUZ
            _cCodForn := SF1->F1_FORNECE+SF1->F1_LOJA
	       
         Endif  
           
   Else
   
      TRB1->(DbSkip())   
      Loop 
	     
   Endif
   
   DbSelectArea("SE2")
   DbSetOrder(6)
   
*--------------------------------------------------------------* 
*  Alterado por Luiz Cesar - 30/05/2007 substituida busca atraves da variavel
*--------------------------------------------------------------*
  If DbSeek(_cchaveSE2)  
   
      _nValorFin := 0
      
      While ! SE2->(Eof()) .and. Alltrim(_cchaveSE2) = Alltrim(SE2->E2_FILIAL+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM)  
                                                
         If SE2->E2_TIPO $ alltrim(MV_PAR05)
         
            _nValorFin += SE2->E2_VALOR
            
         Endif   
         
         SE2->(DbSkip())
	        
      Enddo
   
   Else
   
     _nValorFin := 0   
     
   Endif   

   _oPrn:Say( _nLin , 0050 , _cdata , _oFont3 )
   
   _oPrn:Say( _nLin , 0400 , _cNf , _oFont3 )
  	
   _oPrn:Say( _nLin , 0700 , _cForn , _oFont3 )	     
	  
   _oPrn:Say( _nLin , 1400 , Transform(_nValorCtb    , "@E 99,999,999.99") , _oFont3 )
	     
   _oPrn:Say( _nLin , 2050 , Transform(_nValorFin , "@E 99,999,999.99")  , _oFont3 )     
   
   If _nValorCtb <> _nValorFin
   
      _nLin+= 70
      
     _oPrn:Say( _nLin , 2050 , Transform((_nValorFin-_nValorCtb) , "@E 99,999,999.99")  , _oFont3 )  
     
     _nLin+=50
     
     _oPrn:Line(_nlin,2050,_nlin,2500)   	  // horizontal  
     
     _nLin-=50
     
     
   Endif  
   
   _nTVlFin += _nValorFin
   _nTVlCtb += _nValorCtb
  
//   TRB1->(DbSkip())
   
   if _nlin >= 2730 //.or. TRB1->(Eof())
           
      _nLin+=70
      _oPrn:Line(_nlin,0050,_nlin,2500)   	  // horizontal
      _oPrn:EndPage() 	 		
      AlCtCab()
      _nLin := 200
      
   Endif   
   
   _nLin += 70

Enddo
                         
_oPrn:Line(_nlin,0050,_nlin,2500)   	  // horizontal
_nLin += 70
_oPrn:Say( _nLin , 1000 , "TOTAL" , _oFont5 )
_oPrn:Say( _nLin , 1400 , Transform(_nTVlFin, "@E 99,999,999.99"), _oFont5 )
_oPrn:Say( _nLin , 2050 , Transform(_nTVlCtb, "@E 99,999,999.99"), _oFont5 )     
_nLin += 70
_oPrn:Line(_nlin,0050,_nlin,2500)   	  // horizontal
_oPrn:EndPage() 	 		
_oPrn:Preview()  	// Visualiza antes de imprimir

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALCTCAB   ³AUTOR: ³Katia Cilene Cruz Bugov(JMJ)³DATA: ³ 12/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Relatorio conciliacao financeira x contabilidade 	           ³±±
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

_oPrn:Say( _nLin , 050  , "CROWN/ALUCTB02"                                  , _oFont1 )
_oPrn:Say( _nLin , 650  , "Relatorio de Conciliacao Financeiro x Contabil"  , _oFont2 )
_oPrn:Say( _nLin , 2200 , "PAG.:"                                           , _oFont1 )
_oPrn:Say( _nLin , 2300 , strzero(_nPag,3)                                  , _oFont1 )
_nLin +=50
_oPrn:Say( _nLin , 1200 , "( Entradas )"                                  , _oFont6 )
_nLin += 100
_oPrn:Line(_nlin,0050,_nlin,2500)   	  // horizontal
_nLin += 20
_oPrn:Say( _nLin , 0050 , "Data"                               , _oFont3 )
_oPrn:Say( _nLin , 0450 , "Nota"                               , _oFont3 )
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
PutSx1("ALCT01    ","01","Nota de ?"     ,"","","MV_CH1","C",6,0,0,"G","","","","","MV_PAR01","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "")	
Aadd (aHelpPor, "")	                               
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")                               
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")                               
PutSx1 ("ALCT01    ","02","Nota ate ?","","","MV_CH2","C",6,0,0,"G","","","","","MV_PAR02","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
Aadd (aHelpPor, "")	
Aadd (aHelpPor, "")	
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")	
PutSx1("ALCT01    ","03","Data de ?"     ,"","","MV_CH3","D",8,0,0,"G","","","","","MV_PAR03","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)	
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "")	
Aadd (aHelpPor, "")	                               
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")                               
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")                               
PutSx1 ("ALCT01    ","04","Data ate ?","","","MV_CH4","D",8,0,0,"G","","","","","MV_PAR04","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)
aHelpPor	:=	{}
aHelpEng	:=	{}
aHelpSpa	:=	{}
Aadd (aHelpPor, "")	
Aadd (aHelpPor, "")	                               
Aadd (aHelpEng, "")
Aadd (aHelpEng, "")                               
Aadd (aHelpSpa, "")
Aadd (aHelpSpa, "")                               
PutSx1 ("ALCT01    ","05","Tipo     ?","","","MV_CH5","C",20,0,0,"G","","","","","MV_PAR05","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa)


Return(.t.)
