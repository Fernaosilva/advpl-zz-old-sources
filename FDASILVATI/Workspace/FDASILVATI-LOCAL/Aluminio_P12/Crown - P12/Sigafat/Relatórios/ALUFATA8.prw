#include "rwmake.ch"     
#INCLUDE "TOPCONN.CH"
#include "Font.ch"
#INCLUDE "Protheus.ch"



#xtranslate TRACO_BOLD1  => _oPrn:Line( _Linha - 1 , 10 , _Linha - 1 , 3500 ) ; //2340
; _oPrn:Line( _Linha     , 10 , _Linha     , 3500 ) ;
; _oPrn:Line( _Linha + 1 , 10 , _Linha + 1 , 3500 )

#xtranslate TRACO_NORMAL  => _oPrn:Line( _Linha     , 10 , _Linha     , 2340 )

#xtranslate TRACO_QUADRAC => _oPrn:Line( _Linha     , 1010 , _Linha      ,1060)
#xtranslate TRACO_QUADRAD => _oPrn:Line( _Linha     , 1060 , _Linha + 50 ,1060)
#xtranslate TRACO_QUADRAE => _oPrn:Line( _Linha     , 1010 , _Linha + 50 ,1010)
#xtranslate TRACO_QUADRAB => _oPrn:Line( _Linha + 50, 1010 , _Linha + 50 ,1060)
                                                                           
#xtranslate TRACO_QUADRAC1 => _oPrn:Line( _Linha     ,1300 , _Linha      ,1350)
#xtranslate TRACO_QUADRAD1 => _oPrn:Line( _Linha     ,1350 , _Linha + 50 ,1350)
#xtranslate TRACO_QUADRAE2 => _oPrn:Line( _Linha     ,1300 , _Linha + 50 ,1300)
#xtranslate TRACO_QUADRAB1 => _oPrn:Line( _Linha + 50,1300 , _Linha + 50 ,1350)

#xtranslate TRACO_QUADRAC2 => _oPrn:Line( _Linha        ,600  , _Linha       ,2400)
#xtranslate TRACO_QUADRAD2 => _oPrn:Line( _Linha        ,2400 , _Linha + 870 ,2400)
#xtranslate TRACO_QUADRAE2 => _oPrn:Line( _Linha        ,600  , _Linha + 870 , 600)
#xtranslate TRACO_QUADRAB2 => _oPrn:Line( _Linha + 870  ,600  , _Linha + 870 ,2400)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFATA8 ³ AUTOR ³ Ricardo Lima                    ³ DATA ³ 26/06/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Relatorio de fechamento de cambio                                    ³±±
±±³          ³ Chamado: 324578                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³CHAMADO ³ DATA   ³ Motivo da Alteracao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA³335798  ³17/12/15³ AJUSTE PARA QUEBRA DE LINHA DO CAMPO HISTORICO   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

USER FUNCTION ALUFATA8(lAuto)

Private _cPerg     := ''
Private _cTitulo   := ''
Private _dDataBaix := dDataBase
Private _dDataCred := dDataBase
Private _cMudaPar  := Space(06)
Private aPergunte := {}
Default lAuto      := .T.

   _cPerg     := "ALUFATA8A "                        
   _cTitrel   := "Este relatorio tem como funcao, a impressao do Relatorio de Fechamento de Cambio"
   
if lAuto    

 VldPerg()
 _aCampos    := {}
 _Linha      := 0
 _nOpcA      := 0

 If !Pergunte(_cPerg,.T.)
   	Return(.T.)
 EndIf	  

 _oDlg := oSend( MSDialog(), "New", 8, 10, 18, 63,"Relatorio de Fechamento de Cambio",,,.F.,,,,,GetWndDefault(),.F.,,,.F.)
 @ 20,18  SAY  _ctitrel
 @ 30,18  SAY "        de acordo com os parametros informados  "
 @ 57,170 BMPBUTTON TYPE 05 ACTION (Pergunte(_cPerg))  

 _bOk     := {||_nOpcA := 1, oSend(_oDlg, "End")}
 _bCancel := {||_nOpcA := 0, oSend(_oDlg, "End")}
 _bInit   := {|| EnchoiceBar(_oDlg, _bOk, _bCancel) }

 oSend( _oDlg, "Activate",,,,.T.,,, _bInit )

 If _nOpcA == 0
	Return
 EndIf
 
 MsAguarde({|| FilREB04() },"Aguarde","Este processamento poderá levar alguns minutos...")
 
else 

  _aCampos    := {}
  _Linha      := 0
  _nOpcA      := 0

 aPergunte := {SE2->E2_PREFIXO, SE2->E2_PREFIXO, SE2->E2_FORNECE, SE2->E2_LOJA, SE2->E2_FORNECE, SE2->E2_LOJA, SE2->E2_NUM, SE2->E2_NUM, '                              ', '                              ', '                              ', '                              ', ;
						'                              ', '                              ' , '                              ', '                              ', "1" }
	dbSelectArea("SX1")
	SX1->( dbSetOrder(1) )
	SX1->( dbSeek(PadR("ALUFATA8A ", 10)) )
	While !SX1->( Eof() ) .And. SX1->X1_GRUPO == PadR("ALUFATA8A ", 10)
		
		RecLock("SX1", .F.)
			
			 SX1->X1_CNT01 := aPergunte[val(SX1->X1_ORDEM)]
			
		SX1->( MsUnlock() )
		
		SX1->( dbSkip() )
		
	EndDo
	
	PswOrder(1)
	 If PswSeek(RetCodUsr())
	  cUserName := cEmpAnt + PswRet(1)[1][2]
		If FindProfDef(cUserName, "GFEA050", "PERGUNTE", "MV_PAR")
				WriteProfDef(cUserName, "GFEA050", "PERGUNTE", "MV_PAR", ; // Chave antiga
			 				 cUserName, "GFEA050", "PERGUNTE", "MV_PAR", ; // Chave nova
			                 "C#G#" + SE2->E2_PREFIXO + CRLF + ;
							 "C#G#" + SE2->E2_PREFIXO + CRLF + ;
							 "C#G#" + SE2->E2_FORNECE + CRLF + ;
							 "C#G#" + SE2->E2_LOJA    + CRLF + ;
							 "C#G#" + SE2->E2_FORNECE + CRLF + ;
							 "C#G#" + SE2->E2_LOJA    + CRLF + ;
							 "C#G#" + SE2->E2_NUM     + CRLF + ;
							 "C#G#" + SE2->E2_NUM     + CRLF + ;
							 "C#G#                              " + CRLF + ;
							 "C#G#                              " + CRLF + ;
							 "C#G#                              " + CRLF + ;
							 "C#G#                              " + CRLF + ;
							 "C#G#                              " + CRLF + ;
							 "C#G#                              " + CRLF + ;
							 "C#G#                              " + CRLF + ;
							 "C#G#                              " + CRLF + ;							 
							 "C#G#" + "1" )
		EndIf
	 EndIf
 Pergunte("ALUFATA8A ", .T.)					

MsAguarde({|| FilREB04() },"Aguarde","Este processamento poderá levar alguns minutos...")
endif

Return Nil                             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ FILREB04 ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gerando Tabelas Auxiliares de Notas de Credito de Rebate   ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function FILREB04 

Local _nTamLin, _cLin, _cCpo, _oDlg, _oMark
Local _cQuery, _acpobrw,_aCampos,_aStru
Local _nOpc		:= 0
Local _lInverte	:= .f.
                                   
Private _cEol := CHR(13)+CHR(10)
Private _cMarca	:= GetMark()
Private _cdatai,_cdataf,_cCliini,_clojini,_cClifin,_clojfin,_cAss1,_cAss2,_cAss3,_cAss4,_cCar1,_cCar2,_cCar3,_cCar4,_cCreditoi,_cCreditof

   cCreditoi := MV_PAR07
   cCreditof := MV_PAR08 
   
   _cAss1 := MV_PAR09
   _cCar1 := MV_PAR10
   _cAss2 := MV_PAR11
   _cCar2 := MV_PAR12
   _cAss3 := MV_PAR13
   _cCar3 := MV_PAR14
   _cAss4 := MV_PAR15
   _cCar4 := MV_PAR16

_acpobrw := {}
_aCampos := {}
_aStru   := {}

// Executa a seleção dos registros
_cQuery := "SELECT E2_OK, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_NATUREZ, E2_FORNECE," + _cEol
_cQuery += " E2_LOJA, E2_EMISSAO, E2_VENCTO, E2_VALOR, E2_MOEDA, E2_TXMOEDA, E2_HIST " + _cEol
_cQuery += "  FROM "+RetSqlName("SE2") + " SE2 " + _cEol
_cQuery += " WHERE E2_FILIAL = '"+xFilial("SE2")+"'" + _cEol
_cQuery += "   AND E2_PREFIXO BETWEEN '"+ MV_PAR01 +"' AND '"+ MV_PAR02 +"'" + _cEol
_cQuery += "   AND E2_FORNECE BETWEEN '"+ MV_PAR03 +"' AND '"+ MV_PAR05 +"'" + _cEol
_cQuery += "   AND E2_NUM BETWEEN '"+cCreditoi+"' AND '"+cCreditof+"'" + _cEol
_cQuery += "   AND SE2.D_E_L_E_T_<>'*'" + _cEol
_cQuery += " ORDER BY E2_FILIAL,E2_OK,E2_FORNECE,E2_LOJA,E2_PREFIXO,E2_NUM,E2_PARCELA" + _cEol

_aCampos := {"E2_OK",;
            "E2_FORNECE",;
            "E2_LOJA",;
            "E2_PREFIXO",;
            "E2_NUM",;
            "E2_PARCELA",;
            "E2_TIPO",;
            "E2_VALOR",;
            "E2_EMISSAO",;
            "E2_VENCTO",;
            "E2_MOEDA",;
            "E2_TXMOEDA",;
            "E2_HIST"}

For i:=1 to Len(_aCampos)
    SX3->(dbsetorder(2))
    IF SX3->(dbseek(_aCampos[i]))
       // array contendo a formatação dos campos que serão vistos na markbrowse
       aadd(_acpobrw,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE})
       // array contendo os campos que serão vistos na markbrowse
       aadd(_aStru,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
    endif   
Next i

//Nome do arquivo temporario
_cArqTrab := CriaTrab(_aStru,.T.) 
dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBREB",.T.,.F.)

//Cria arquivo temporario
Processa({||SqlToTrb(_cQuery, _aStru, "TRBREB")})

_cE2PREB := GetMv("CE_PRFREB")
_nccreb  := GetMv("CE_REBNCC")

MsAguarde({|| IMPALUFATA8() },"Aguarde","Gerando Relatorio de Fechamento de Cambio...")

Return (.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³IMPALUFATA8³AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Geração da Notas de Credito de Rebate                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³Chamado : 208014 Projeto A024/10                 ³±±
±±³            ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function IMPALUFATA8

Local _nVez     := 1
Local _nTotal   := 0
 
Private lMsErroAuto := .F.

//INICIO DA IMPRESSAO DO RELATORIO
_oPrn:= TMSPrinter():New("Relatorio de Fechamento de Cambio")
_oPrn:SetPorTrait()      //SetPorTrait - SetLandscape()
_oFont1    := TFont():New("Arial"      ,9,07,.F.,.T.,5,.T.,5,.T.,.F.)
_oFont2    := TFont():New("Courier New",9,14,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont3    := TFont():New("Courier New",9,10,.F.,.T.,5,.F.,5,.T.,.F.)
_oFont4    := TFont():New("Courier New",9,12,.F.,.F.,5,.T.,5,.T.,.F.)
_oFont5    := TFont():New("Arial"      ,9,14,.F.,.T.,5,.T.,5,.T.,.F.)
_oPrn:StartPage()

IndRegua ("TRBREB",_cArqTrab,"E2_OK+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA",,,"Selecionando Registros...")

   _nVias := mv_par17

For i:=1 to _nVias // Impressao DE 3 VIAS

	dbSelectArea("TRBREB")      
	dbsetorder(1)

    _nAvanca := 2600
    _aPeriodo := {}

	dbgotop()
	
	//Numero de registros a processar
	ProcRegua(RecCount()) 

	While TRBREB->(!Eof())

   		_E2CREB  := ""
        _nVez    := 1                       
        _nTotal  := 0            
   		_E2CREB1 := ""         
   	    
        
   		While TRBREB->(!Eof())  
    		
	        //IMPRESSAO DO CABECALHO
       		If _nVez=1 

				//IMPRESSAO DO CABECALHO PRINCIPAL
          		REB05CAB1() 
          		_nVez := 0

       			//IMPRESSAO DA DATA
		        _oPrn:Say( _Linha , 0050 ,Alltrim(SM0->M0_CIDENT)+", "+str(day(ddatabase),2,0)+" de "+mesextenso(ddatabase)+" de "+str(year(ddatabase),4,0),_oFont3 )
          		_Linha+=150 
                _cE2PREB1 := GETMV("CE_PRFREB")

		       	_E2CREB1 := ""
        		
          
          		_oPrn:Say( _Linha , 0050 ,"Nota de Debito/Credito " , _oFont3 )    
         		_Linha+=100

		       //IMPRESSAO DOS DADOS DO CLIENTE
          			SA2->(dbsetorder(1))
             		SA2->(dbseek(xFilial("SA2") + TRBREB->E2_FORNECE + TRBREB->E2_LOJA))
          		

          		_oPrn:Say( _Linha , 0050 ,"A"       , _oFont3 )    
          		_Linha+=50
          		_oPrn:Say( _Linha , 0050 ,SA2->A2_NOME , _oFont3 )    
          		_Linha+=50
          		_oPrn:Say( _Linha , 0050 ,SA2->A2_END + if(SA2->A2_CEP<>" "," - CEP - " + SA2->A2_CEP," "), _oFont3 )    
          		_Linha+=50
          		_oPrn:Say( _Linha , 0050 ,SA2->A2_BAIRRO+ " - " + SA2->A2_MUN+ " - " +SA2->A2_EST , _oFont3 )                     
          		_Linha+=200
       
       			// IMPRESSAO DO INICIO DA CARTA
          		_oPrn:Say( _Linha , 0050 ,"Prezados Senhores"       , _oFont3 )    
          		_Linha+=50
          		_oPrn:Say( _Linha , 0050 ,"Levamos ao seu conhecimento que efetuamos o(s) seguinte(s) lançamentos(s) em sua conta"    , _oFont3 )    
          		_Linha+=150
                
                //IMPRESSAO DO CABECALHO DE DADOS
          		REB05CAB2(TRBREB->E2_TIPO) 

       		ElseIf _Linha > _navanca    

              	TRACO_NORMAL

             	_Linha := 3120
              	TRACO_NORMAL

				//IMPRESSAO DO CABECALHO PRINCIPAL
                REB05CAB1()
           
	           //IMPRESSAO DO CABECALHO DE DADOS
                REB05CAB2() 
		    
		    EndIf
    
			//Incrementa a regua                                                  ³
	   		IncProc()            		      	

		    //IMPRESSAO DO QUADRO DOS REBATES
       		_oPrn:Say( _Linha , 0050 , TRBREB->E2_PREFIXO + " - " + TRBREB->E2_NUM , _oFont1 )           		
       		_oPrn:Say( _Linha , 0300 , DTOC(TRBREB->E2_EMISSAO) , _oFont1 )
       		_oPrn:Say( _Linha , 0600 , SUBSTR(TRBREB->E2_HIST,1,80) , _oFont1 )  // Ricardo Lima - 17/12/15       		
            _periodo  := ""    
    
       		SA2->(dbsetorder(1))
       		SA2->(dbseek(xFilial("SA2")+TRBREB->E2_FORNECE+TRBREB->E2_LOJA))
       		
       		_nVlrReal := TRBREB->E2_VALOR
          	
			If TRBREB->E2_MOEDA=2   
                
       		    _ntxMoeda := TRBREB->E2_TXMOEDA
       		                                      
          		//_oPrn:Say( _Linha , 1380 , Transform(_nVlrReal , "@E 999,999,999.99") , _oFont1 ) 
          		//_oPrn:Say( _Linha , 1730 , Transform(_nTxMoeda , "@E 999,999.99999") , _oFont1 )
          		_nVlrReal := _nVlrReal

       		ElseIf TRBREB->E2_MOEDA=1

           		_nVlrDolar:= 0

				//J.FRANCISCO - 14/02/11 - CORRECAO DO HISTORICO DO TITULO CHAMADO 212483
                _nTxMoeda := 0           		

       		EndIf                     
       
       		_oPrn:Say( _Linha , 2180 , Transform(_nVlrReal , "@E 999,999,999.99") , _oFont1 )
       		_Linha += 50
       		// Ricardo Lima - 17/12/15
       		_oPrn:Say( _Linha , 0600 , SUBSTR(TRBREB->E2_HIST,81,80) , _oFont1 )
       		 _Linha += 50       		
       		_oPrn:Say( _Linha , 0600 , SUBSTR(TRBREB->E2_HIST,161,80) , _oFont1 )
       		 _Linha += 50
       		_oPrn:Say( _Linha , 0600 , SUBSTR(TRBREB->E2_HIST,241,80) , _oFont1 )
       		 _Linha += 50
       		//
       		_nTotal += _nVlrReal

	   		dbSelectArea("TRBREB")
	   		TRBREB->(dbSkip())
	   		
   		End

		//IMPRESSAO DOS DADOS FINAIS DA CARTA
   		If _nTotal <> 0
  
      		If _Linha > 2250
         		TRACO_NORMAL
         		_Linha := 3120
         		TRACO_NORMAL
				//IMPRESSAO DO CABECALHO PRINCIPAL
         		REB05CAB1() 
      		Else
        		TRACO_NORMAL
      		EndIf
      
      		aSort(_aPeriodo)
      		_ntam := Len(_aPeriodo)
      		_cCompl := ""
      		If _nTam > 1 .and. _aPeriodo[1]<>_aPeriodo[_nTam]
        		_cCompl:= " a " + mesextenso(val(substr(_aPeriodo[_nTam],5,2)))+"/"+substr(_aPeriodo[_nTam],1,4)
      		EndIf    
                                                               
            If _nTam > 1
      		   _oPrn:Say( _Linha , 0050 , "Nota de Debito/Credito "      , _oFont3 )
      		   _Linha += 50                                     		 
            EndIf                                               
			
            
      		_Linha := 2250
      		TRACO_NORMAL
      		_Linha += 20
      		_oPrn:Say( _Linha , 0050 , "TOTAL GERAL"      , _oFont2 )
      		_oPrn:Say( _Linha , 1880 , Transform(_nTotal , "@E 999,999,999.99") , _oFont2 )
      		_Linha += 50
      		TRACO_NORMAL 
      		_Linha += 150
      		_oPrn:Say( _Linha , 0050 ,"Atenciosamente"       , _oFont3 )    
      		_Linha+=300
      		_oPrn:Say( _Linha , 0050 ,_cAss1  , _oFont3 )    
      		_oPrn:Say( _Linha , 1680 ,_cAss2  , _oFont3 )
      		
      		_Linha += 50
      		_oPrn:Say( _Linha , 0050 ,_cCar1  , _oFont3 )    
      		_oPrn:Say( _Linha , 1680 ,_cCar2  , _oFont3 )
      		    
      		_Linha+=300
      		_oPrn:Say( _Linha , 0050 ,_cAss3  , _oFont3 )    
      		_oPrn:Say( _Linha , 1680 ,_cAss4  , _oFont3 )    
      		
      		_Linha += 50
      		_oPrn:Say( _Linha , 0050 ,_cCar3  , _oFont3 )    
      		_oPrn:Say( _Linha , 1680 ,_cCar4  , _oFont3 )
      		
      		_Linha += 50
      		_Linha += 50
      		TRACO_NORMAL
      		_Linha += 50
      		_oPrn:Say( _Linha , 0050 ,"Favor Devolver o Documento Assinado Para Suprimentos "       , _oFont1 )    

   		EndIf
   		
	End
	
NEXT // IMPRESSAO 3 VIAS

_oPrn:EndPage()
_oPrn:Preview()

_oFont1:End()
_oFont2:End()
_oFont3:End()
_oFont4:End()
_oFont5:End()

MS_FLUSH()

dbSelectArea("TRBREB")      
dbclosearea()

Return     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³REB05CAB1 º AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cabecalho Principal                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION REB05CAB1() // IMPRESSAO DO CABECALHO

if _Linha <> 0
   _oPrn:EndPage()
endif

_Linha := 0

//³J.FRANCISCO ³14/02/11³CORRECAO DO HISTORICO DO TITULO CHAMADO 212483
_oPrn:Say( _Linha , 0050 , ALLTRIM(SM0->M0_NOMECOM)                       , _oFont2 )   
_oPrn:SayBitmap(_Linha,2000, "LGRL99.BMP" , 350, 100)
_Linha += 50
_oPrn:Say( _Linha , 0050 , ALLTRIM(SM0->M0_ENDENT) + " " + ALLTRIM(SM0->M0_COMPENT) + " " + ALLTRIM(SM0->M0_BAIRENT) + " " + ALLTRIM(SM0->M0_CIDENT) + " " + SM0->M0_ESTENT , _oFont3 )   
//
_Linha += 50
_oPrn:Say( _Linha , 0050 , "TELEFONE:(0xx"+SUBSTR(SM0->M0_TEL,1,2)+") "+SUBSTR(SM0->M0_TEL,3,8) + " - FAX(0xx"+SUBSTR(SM0->M0_FAX,1,2)+") "+SUBSTR(SM0->M0_FAX,3,8) , _oFont3 )   
_Linha += 50
_oPrn:Say( _Linha , 0050 , "CNPJ : " + TRANSFORM(SM0->M0_CGC, "@R 99.999.999/9999-99")   , _oFont3 )   
_Linha += 90

TRACO_NORMAL
_Linha += 20
                                 
return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³REB05CAB2 º AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cabecalho dos Dados                                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC FUNCTION REB05CAB2(TIPO)

Local _SimbM := IIf(TRBREB->E2_MOEDA=1,"R$","US$")

TRACO_NORMAL
_Linha += 20
_oPrn:Say( _Linha , 0050 , "TITULO"         , _oFont2 )
_oPrn:Say( _Linha , 0300 , "EMISSÃO"        , _oFont2 )
_oPrn:Say( _Linha , 0600 , "HISTORICO"      , _oFont2 )
_oPrn:Say( _Linha , 2000 , IIF(TIPO="NDF","DEBITO " + _SimbM,"CREDITO " + _SimbM)     , _oFont2 )
_Linha += 50
TRACO_NORMAL
_Linha += 20

return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CR02marca º AUTOR ³ J.Francisco        º DATA ³ 17/01/11    ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca, desmarca os valores de rebates                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Cr02Marca(_cMarca)

Local _lMarca	:= IF( TRBREB->E2_OK == _cMarca, .f., .t.)

RecLock("TRBREB",.F.)
TRBREB->E2_OK := if(_lMarca, _cMarca, "  ")
MsUnlock()

Return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VldPerg  ³ AUTOR ³ J.Francisco           ³ DATA ³ 17/01/11   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria as perguntas no SX1, caso nao existam					³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ SIGAFAT                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais/Distribuicao/Logistica                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Programador  ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function VldPerg()
_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
_aRegs := {}

   AADD(_aRegs,{_cPerg,"01","Prefixo de "     ,"","","mv_ch1","C",03,0,0,"G","","mv_par01",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"02","Prefixo Ate"     ,"","","mv_ch2","C",03,0,0,"G","","mv_par02",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"03","Fornecedor de "  ,"","","mv_ch3","C",06,0,0,"G","","mv_par03",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"04","Loja de "        ,"","","mv_ch4","C",02,0,0,"G","","mv_par04",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"05","Fornecedor Ate " ,"","","mv_ch5","C",06,0,0,"G","","mv_par05",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"06","Loja Ate "       ,"","","mv_ch6","C",02,0,0,"G","","mv_par06",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
   AADD(_aRegs,{_cPerg,"07","Titulo de "      ,"","","mv_ch7","C",09,0,0,"G","","mv_par07",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"08","Titulo ate"      ,"","","mv_ch8","C",09,0,0,"G","","mv_par08",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
   AADD(_aRegs,{_cPerg,"09","Assinatura 1"    ,"","","mv_ch9","C",30,0,0,"G","","mv_par09",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"10","Cargo 1     "    ,"","","mv_ch10","C",30,0,0,"G","","mv_par10",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
   AADD(_aRegs,{_cPerg,"11","Assinatura 2"    ,"","","mv_ch11","C",30,0,0,"G","","mv_par11",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"12","Cargo 2     "    ,"","","mv_ch12","C",30,0,0,"G","","mv_par12",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
   AADD(_aRegs,{_cPerg,"13","Assinatura 3"    ,"","","mv_ch13","C",30,0,0,"G","","mv_par13",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"14","Cargo 3     "    ,"","","mv_ch14","C",30,0,0,"G","","mv_par14",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
   AADD(_aRegs,{_cPerg,"15","Assinatura 4"    ,"","","mv_ch15","C",30,0,0,"G","","mv_par15",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   AADD(_aRegs,{_cPerg,"16","Cargo 4     "    ,"","","mv_ch16","C",30,0,0,"G","","mv_par16",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})   
   AADD(_aRegs,{_cPerg,"17","Numero de vias"  ,"","","mv_ch17","N", 1,0,0,"G","","mv_par17",""   ,""   ,""   ,"","",""   ,""  ,""  ,"","","","","","","","","","","","","","","","","",""})
   
For i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg+_aRegs[i,2])
		RecLock("SX1",.T.)
		For j:=1 to FCount()
			If j <= Len(_aRegs[i])
				FieldPut(j,_aRegs[i,j])
			Endif
		Next
		MsUnlock()
	Endif
Next
                                                    
dbSelectArea(_sAlias)

Return