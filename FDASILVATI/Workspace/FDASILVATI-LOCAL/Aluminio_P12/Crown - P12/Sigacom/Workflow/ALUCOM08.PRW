#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ALUCOM08 º Autor ³ Luiz Cesar         º Data ³ 10/09/2009  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³        Envio dos Pedidos de Compras p/ aviso de aprovacao  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ COMPRAS                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³29/09/09³Tratamento parametro TPPRO3                   ³±±
±±³Fernando Avelar³22/01/13³Exclui fornecedor estrangeiro do WF CH 255489 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³27/06/13³PROJETO A009/13 SEA - Chamado 275364          ³±±
±±³ (MRC)         ³        ³Chamada de funcao especifica para aprovacao de³±±
±±³               ³        ³PC via WF                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³03/12/14³ INCLUIDO MENSAGEM DE EMAIL POR FILIAL        ³±±
±±³               ³        ³ CHAMADO:  310351                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³12/12/14³ AJUSTE NA VARIAVEL DE MENSAGEM               ³±±
±±³               ³        ³ CHAMADO: 311526                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³19/10/15³ INCLUI CONDICAO DE PAGAMENTO                 ³±±
±±³               ³        ³ CHAMADO: 333200                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³04/11/15³ ALTERADO MENSAGEM DE NF DE SERVICO           ³±±
±±³               ³        ³ CHAMADO: 334414                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ALEX BORGES    ³03/03/18³ ALTERADO MENSAGEM DE NF DE SERVICO           ³±±
±±³               ³        ³ CHAMADO: 362811                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Murilo Santos  ³12/04/18³ Inserindo informações do comprador.          ³±±
±±³               ³        ³ CHAMADO: 375454 - #MS20180413                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUCOM08(_aParams, _oProcess, _lEnvAprov,_lViaWF)

_lViaMenu := .F.

Default _lViaWF := .F.

If ValType(_aParams) = 'A'                   // TRATAMENTO VIA SCHEDULE
    _lViaMenu  := .f.
    _lEnvAprov := .f.
	WfPrepEnv(_aParams[1], _aParams[2])
	_cFilAnt := _aParams[2]
	CHKFILE("SC7")
	CHKFILE("SX6")	
	CHKFILE("SCR")
	OkProc(_aParams,_lViaMenu,_lEnvAprov)
Elseif Valtype(_lEnvAprov)='L' .AND. _lViaWF  // Felipe Geraldo - 27/06/13 - Chamada de funcao especifica apara aprovacao via WF
	_aParams := { cEmpAnt, cFilAnt }
	OkProc(_aParams,_lViaMenu,_lEnvAprov)
Elseif Valtype(_lEnvAprov)='L'                // TRATAMENTO VIA APROVACAO DO PEDIDO
	_aParams := { cEmpAnt, cFilAnt }
	Processa( { || OkProc(_aParams,_lViaMenu,_lEnvAprov) }, 'Enviando Email do Pedido...' )
Else
	_lViaMenu  := .t.                         // TRATAMENTO PARA REENVIO    
	_lEnvAprov := .f.
	_aParams := { cEmpAnt, cFilAnt }
	Processa( { || OkProc(_aParams,_lViaMenu,_lEnvAprov) }, 'Processando Pedidos...' )
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ OkProc   ºAutor  ³ Luiz Cesar         º Data ³  set/2009   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processamento do programa.                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ workflow                                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function OkProc(aParams,_lViaMenu,_lEnvAprov)

Local  _nStart   := 0
Local _cNumero   := ""
Local _cMailFor  := ""     
Local _lProcesso := .f.
Local _aTipoPro  := &(GETMV("CE_TPPRO3"))
Local _cRWFForne :=GETMV("CE_CERECWF")
Local _cxPedido  := ""
Local _lparped := .f.

_nDias    :=GETMV("CE_DIASPD")
If Select("TRAC7") > 0
	DbSelectArea("TRAC7")
	DbcloseArea("TRAC7")
EndIf 

if _lEnvAprov
// Luiz Cesar - 29/09/09 - Verificacao dos parametros
   if Valtype(_aTipoPro)<>"A"
      Return
   Endif

   _cxPedido := SC7->C7_NUM                         
Else   
   if Valtype(_aTipoPro)<>"A"
      Alert("Parametro CE_TPPRO3 preenchido incorretamente nao e possivel executar o envio de Pedido")
      Return
   Endif
endif

If	_lViaMenu .and. Aviso("Atencao","Deseja informar parametros?",{"Sim","Nao"}) = 1
    _lparped := .t.
    
    cPerg      := "ALUCOM08PG"

    PutSX1(cperg,"01","Pedido de         ?","","","mv_ch1","C",09,0,0,"G","",""	,"",,"mv_par01","","","","","","","","","","","","","","","","",{""})
    PutSX1(cperg,"02","Pedido ate        ?","","","mv_ch2","C",09,0,0,"G","",""	,"",,"mv_par02","","","","","","","","","","","","","","","","",{""})
    PutSX1(cperg,"03","Data de (Necess.) ?","","","mv_ch3","D",08,0,0,"G","",""	,"",,"mv_par03","","","","","","","","","","","","","","","","",{""})
    PutSX1(cperg,"04","Data Ate          ?","","","mv_ch4","D",08,0,0,"G","",""	,"",,"mv_par04","","","","","","","","","","","","","","","","",{""})

    if !pergunte(cPerg,.T.)    
       Return
    endif
	
endif

//Fernando Avelar  - 22/01/2013 - inclusao da validacao do fornecedor estrangeiro (A2_EST)

_cQ10 := " SELECT '  ' AS TROK,' ' AS VAI, SC7.R_E_C_N_O_ AS NREC, SC7.C7_EMISSAO, SC7.C7_NUM, SC7.C7_ITEM, "+Chr(13)+Chr(10)
_cQ10 += " SC7.C7_PRODUTO, SC7.C7_QUANT, SC7.C7_UM, SC7.C7_DATPRF,SC7.C7_PRECO, SC7.C7_TOTAL, SC7.C7_DESC1, SC7.C7_CEULTHO,SC7.C7_CONAPRO,  "+Chr(13)+Chr(10)
_cQ10 += " SA2.A2_NREDUZ, SA2.A2_NOME, SA2.A2_COD, SA2.A2_LOJA, SA2.A2_END, SA2.A2_CONTATO, "+Chr(13)+Chr(10)	
_cQ10 += " SA2.A2_NR_END, SA2.A2_BAIRRO, SA2.A2_MUN,  SA2.A2_FAX,"+Chr(13)+Chr(10)	
_cQ10 += " SA2.A2_EMAIL,SA2.A2_TEL, SC7.C7_CEDATA1, SC7.C7_CEDATA2,SC7.C7_USER, SC7.C7_FILIAL, SC7.C7_COND "+Chr(13)+Chr(10)	
_cQ10 += " FROM  "+RetSqlName("SC7")+" SC7, "+RetSqlName("SA2")+" SA2 "+Chr(13)+Chr(10)
_cQ10 += " WHERE SC7.C7_FILIAL      =  '"+xFilial("SC7")+"'  "+Chr(13)+Chr(10)

_nPrimeir:=1
_quantos:=Len(_aTipoPro)
For _ii:= 1 to _quantos
	_cQ10 += IF(_nPrimeir=1," and("," or ")+" Substr(SC7.C7_PRODUTO,1,"+STRZERO(Len(ALLTRIM(_aTipoPro[_II])),2,0)+")= '"+ALLTRIM(_aTipoPro[_II])+"' "+Chr(13)+Chr(10)
	_nPrimeir:=_nPrimeir+1
Next
_cQ10 += ") AND   SC7.C7_QUJE        <  SC7.C7_QUANT   "+Chr(13)+Chr(10)
_cQ10 += " AND   SC7.C7_RESIDUO    <>  'S'             "+Chr(13)+Chr(10)

if _lparped
   _cQ10 += " AND   SC7.C7_NUM BETWEEN  '"+MV_PAR01+"' AND '"+MV_PAR02+"' "+Chr(13)+Chr(10)
   _cQ10 += " AND   SC7.C7_DATPRF BETWEEN  '"+dtos(MV_PAR03)+"' AND '"+dtos(MV_PAR04)+"' "+Chr(13)+Chr(10)
endif   

_cQ10 += " AND   SC7.C7_CECONFD    NOT IN('SRC')            "+Chr(13)+Chr(10)
_cQ10 += " AND   SC7.C7_CE_FERW     =  ' ' "+Chr(13)+Chr(10)
_cQ10 += " AND   SubStr(SC7.C7_CEULTHO,1,8) <> '"+Dtos(dDataBase)+"' "+Chr(13)+Chr(10)
_cQ10 += " AND   SC7.D_E_L_E_T_     <>  '*'             "+Chr(13)+Chr(10)      

if _lEnvAprov             
   _cQ10 += " AND   SC7.C7_NUM='"+_cxPedido+"'"+Chr(13)+Chr(10)                   
endif   

_cQ10 += " AND   SA2.A2_FILIAL      =  '"+xFilial("SA2")+"'  "+Chr(13)+Chr(10)    
_cQ10 += " AND   SA2.A2_COD         =  SC7.C7_FORNECE  "+Chr(13)+Chr(10)
_cQ10 += " AND   SA2.A2_LOJA        =  SC7.C7_LOJA     "+Chr(13)+Chr(10)
_cQ10 += " AND   SA2.A2_EMAIL      <> '"+Space(TamSX3( "A2_EMAIL" )[1])+"' "+Chr(13)+Chr(10)
_cQ10 += " AND   SA2.A2_EST <> 'EX' "+Chr(13)+Chr(10)
_cQ10 += " AND   SA2.D_E_L_E_T_     <>  '*'             "+Chr(13)+Chr(10)

_cQ10 += " ORDER BY C7_FILIAL, C7_NUM, C7_ITEM "
	
memowrite("CONFWF2.SQL",_cQ10)	

dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQ10),"TRAC7",.F.,.T.)
DbGoTop()

if _lparPed .and. TRAC7->(eof())
   alert("Nao ha pedido(s) encontrado(s)")
   Return
endif

IF _lViaMenu  .and. !_lparPed
   If !MarcaBRW()
      	If Select("TRAC7") > 0
	    	DbSelectArea("TRAC7")
		    DbcloseArea("TRAC7")
	    EndIf
	    Return
   EndIf
Endif

DbSelectArea("TRAC7")
DbGoTop()

While !Eof()

   	 _cContato:=  Alltrim(TRAC7->A2_CONTATO)
	_cNumero  := TRAC7->C7_NUM
	_cA2Nome:=TRAC7->A2_NOME
	_cA2Cod:=TRAC7->A2_COD
	_cLoja:=TRAC7->A2_LOJA
	_cEnd:=TRAC7->A2_END
	_cnEnd:=TRAC7->A2_NR_END
	_cBairro:=TRAC7->A2_BAIRRO

	_cMun     := TRAC7->A2_MUN + " - " + Alltrim(TRAC7->A2_EMAIL)
	_cTel1    := TRAC7->A2_TEL
	_cFax     := TRAC7->A2_FAX
	_cTel2    := Alltrim(TRAC7->A2_TEL)
	_cNum     := TRAC7->C7_NUM
	_cfilial  := TRAC7->C7_FILIAL 
	_cCondPag := alltrim(TRAC7->C7_COND)  // Ricardo Lima - 20/10/15
	_cDescrCP := ALLTRIM(Posicione("SE4",1,xFilial("SE4") + _cCondPag ,"E4_DESCRI"))  // Ricardo Lima - 20/10/15
	_lProcesso:= .t.
	_lSC      := .f.
	_xUser    := TRAC7->C7_USER

	_cMailFor := Alltrim(TRAC7->A2_EMAIL)
	_cEmCompr :=""
	DbSelectArea("TRAC7")
	_cSC7num:=" "
	_ncIntes:=0
	_lBloqueio:=.f.            
	
	if !_lEnvAprov	.and. !_lViaMenu
       While TRAC7->C7_NUM == _cNumero .AND. !EOF()
          DbselectArea("TRAC7")
          If TRAC7->C7_CONAPRO<>"L"
	         _lBloqueio:=.t.
          Endif
          DbSkip()
       End
    Endif
       
    DbSelectArea("SC7")
    DbSetOrder(1)
    If DbSeek(xFilial("SC7")+_cNumero)
		While !Eof() .And. SC7->C7_NUM == _cNumero .and. !_lBloqueio
		
			If !_lSC
				_lSC := .t.
				_oProcess:= TWFProcess():New( "0000011", "Confirmação do Pedido" )
				_oProcess:NewVersion(.T.)
				_oProcess:NewTask( "Confirmação do Pedido", "\WORKFLOW\HTML\PDCONFIRMA2.HTM" )
	
				_oHtml   := _oProcess:oHTML
			    _cWFID   := _oProcess:fProcessId
				_oProcess:bReturn  	:= "U_ALUCOM09({'"+aParams[1]+"','"+aParams[2]+"'})"	    
	
	        	/*** Preenche os dados do cabecalho ***/
				_oHtml:ValByName( "CROWN" , SM0->M0_NOMECOM + " - " + SM0->M0_FILIAL )			
				_oHtml:ValByName( "A2_NOME"    , _cA2Nome)
				_oHtml:ValByName( "A2_COD"     , _cA2Cod)
				_oHtml:ValByName( "A2_LOJA"    , _cLoja)
				_oHtml:ValByName( "A2_END"     , _cEnd)
				_oHtml:ValByName( "A2_NR_END"  , _cnEnd)
				_oHtml:ValByName( "A2_BAIRRO"  , _cBairro)
				_oHtml:ValByName( "A2_MUN"     , _cMun)
				_oHtml:ValByName( "A2_TEL"     , _cTel1)
				_oHtml:ValByName( "A2_FAX"     , _cFax)
				_oHtml:ValByName( "dDatabase" , dDataBase  )
				_oHtml:ValByName( "xdDatabase" , dDataBase  )
		                  
	            /*** Dados para faturamento ***/
				_oHtml:ValByName( "M0_NOMECOM" , SM0->M0_NOMECOM)			
				//
				_oHtml:ValByName( "M0_ENDENT"  , SM0->M0_ENDENT )
				_oHtml:ValByName( "M0_BAIRENT" , SM0->M0_BAIRENT)
				_oHtml:ValByName( "M0_CIDENT"  , SM0->M0_CIDENT )
				_oHtml:ValByName( "M0_ESTENT"  , SM0->M0_ESTENT )
				_oHtml:ValByName( "M0_CEPENT"  , SM0->M0_CEPENT )    
				//
				_oHtml:ValByName( "M0_ENDCOB"  , SM0->M0_ENDCOB )
				_oHtml:ValByName( "M0_BAIRCOB" , SM0->M0_BAIRCOB)
				_oHtml:ValByName( "M0_CIDCOB"  , SM0->M0_CIDCOB )
				_oHtml:ValByName( "M0_ESTCOB"  , SM0->M0_ESTCOB )
				_oHtml:ValByName( "M0_CEPCOB"  , SM0->M0_CEPCOB )
	
	            /*** Dados Compras ***/
				//_oHtml:ValByName( "TELCOMP"   ,_cTel2) 	//#MS20180412.o
				_oHtml:ValByName( "TELCOMP"   ,ALLTRIM(Posicione("SY1",3,xFilial("SY1") + _xUser ,"Y1_TEL"))) 	//#MS20180412.N
				_oHtml:ValByName( "C7_NUM"    , _cNum )
				_oHtml:ValByName( "C7_FILIAL" , _cfilial )     
				_oHtml:ValByName( "CONDPAG"   ,_cCondPag)  // Ricardo Lima - 20/10/15
				_oHtml:ValByName( "DESPAG"    ,_cDescrCP)  // Ricardo Lima - 20/10/15       
		        _oHtml:ValByName( "WFID"      , _cWFID  )	
		        
		        //#MS20180413.bn -- Chamado 375454
		        
		        _oHtml:ValByName( "COMPRADOR" , UsrFullName(_xUser) )
		        _oHtml:ValByName( "EMLCOMP"   , UsrRetMail(_xUser) ) 
		        
		        //#MS20180413.bn
		      
		      // RICARDO LIMA - 12/12/14  
		      	// RICARDO LIMA - 03/12/14
				IF cEmpAnt = '01'
		  			IF cFilAnt = '01'
		   				cEmail_nfe := "nf-e_manaus_metal@crowncork.com.br"
		  			ELSEIF cFilAnt = '02'
		   				cEmail_nfe := "nf-e_cabreuva@crowncork.com.br"  
		  			ELSEIF cFilAnt = '04'
		   				cEmail_nfe := "nf-e_pontagrossa@crowncork.com.br"  
                    // Alex Borges  - 03/03/2018 -  362811 
		  			ELSEIF cFilAnt = '05'
		   				cEmail_nfe := "nf-e_estancia@crowncork.com.br"  
		  			ELSEIF cFilAnt = '06'
		   				cEmail_nfe := "nf-e_teresina@crowncork.com.br"  
		  			ENDIF   
		  			// correcao email
				ELSEIF cEmpAnt = '03'
		  			IF cFilAnt = '01'
		   				cEmail_nfe := "nf-e_estancia@crowncork.com.br"
		  			ELSEIF  cFilAnt = '03'
		   				cEmail_nfe := "nf-e_teresina@crowncork.com.br"
		  			ENDIF 
				ENDIF
		
				If !Empty(cEmail_nfe)		
					_oHtml:ValByName( "CMSGMAIL"  , "Endereço Eletrônico para envio do arquivo XML da NF Eletrônica: " + cEmail_nfe )            		    
				Endif
					// RICARDO LIMA - 04/11/15
		 			_oHtml:ValByName( "CMSGMAIL2", "É obrigatório o envio da NF_Serviço ATÉ O DIA 25 DO MÊS CORRENTE para o email: nfservicos@crowncork.com.br" )
		 			_oHtml:ValByName( "CMSGMAIL3", "Não deixe de enviar! Ela é sua garantia de pagamento na data negociada." )						
				//  			
		        
			EndIf

			_cAgora:=U_fAgoraWF()
			_ncIntes:=	_ncIntes+1
			AAdd( (_oHtml:ValByName( "it.1"     )),   SC7->C7_ITEM )
			AAdd( (_oHtml:ValByName( "it.2"     )),   SC7->C7_PRODUTO ) 
			AAdd( (_oHtml:ValByName( "it.3"     )),   SC7->C7_DESCRI )
			AAdd( (_oHtml:ValByName( "it.4"     )),   SC7->C7_UM )
			AAdd( (_oHtml:ValByName( "it.5"     )),   TRANSFORM(SC7->C7_QUANT,"@E 999999999.99") )
			AAdd( (_oHtml:ValByName( "it.6"     )),   TRANSFORM(SC7->C7_PRECO,"@E 999,999,999.99") )
			AAdd( (_oHtml:ValByName( "it.7"     )),   TRANSFORM(SC7->C7_TOTAL,"@E 999,999,999.99") )
			AAdd( (_oHtml:ValByName( "it.8"     )),   SubStr(DTOS(SC7->C7_DATPRF),7,2)+"/"+SubStr(DTOS(SC7->C7_DATPRF),5,2)+"/"+SubStr(DTOS(SC7->C7_DATPRF),3,2))

			If SC7->C7_CECONFD<>'S' .AND. !(   (SC7->C7_DATPRF-dDataBase)>_nDias)
				AAdd( (_oHtml:ValByName( "it.vai"     )),   "S" )
				AAdd( (_oHtml:ValByName( "it.9"     )),   "Confirmando" )
			Else
				AAdd( (_oHtml:ValByName( "it.vai"     )),   "N" )    	
				AAdd( (_oHtml:ValByName( "it.9"     )),   If(SC7->C7_CECONFD<>'S',"Bloqueado",If(SC7->C7_RESIDUO="S","Eliminado",if(SC7->C7_QUANT>=SC7->C7_QUJE,"Atendido","Confirmado"))))
			Endif 

			If Reclock("SC7",.f.)
				SC7->C7_WFID = _cWFID
				Msunlock()
			Endif
   	                                    	
			DbSelectArea('SC7')

			if _lEnvAprov .or. _lViaMenu
				DbSkip()
			endif   
		
		EndDo
		
	
		
	Endif    

	If _lSC   
	    _oHtml:ValByName( "xitens" , If(_ncIntes>1,"2","1"))				
		_nStart ++
		ConOut('PD :: ENVIANDO PD '+_cNumero+' PARA '+_cMailFor)
		_oProcess:cTo      := _cMailFor+IF(_cRWFForne="S",If(!empty(_cEmCompr),(";"+_cEmCompr),""),"")

		_oProcess:cSubject := "Confirmação do Pedido"
		_oProcess:cCC:=nil
		_oProcess:cBCC:=nil

		If GetNewPar('MV_X_LNKEM','L') == 'L'
		    _cProcesso := "Queira por gentileza clicar no link ao lado para proceder com a confirmação"
		    _cProcesso  += " do Recebimento do Pedido."
	
			_cOldTo  := _oProcess:cTo
			_cOldCC  := _oProcess:cCC
			_cOldBCC := _oProcess:cBCC
		
			//Uso um endereco invalido, apenas para criar o processo de workflow, mas sem envia-lo
			_oProcess:cTo  := NIL
			_oProcess:cCC  := NIL
			_oProcess:cBCC := NIL
		
			//_cMailId    := _oProcess:Start()  // Crio o processo e gravo o ID do processo de Workflow
			//_chtmlfile  := _cmailid + ".htm"
			//_cmailto    := "mailto:" + AllTrim( GetMV('MV_WFMAIL') )
			//_chtmltexto := wfloadfile("\workflow\emp"+cEmpAnt+"\temp\" + _chtmlfile )
			//_chtmltexto := strtran( _chtmltexto, _cmailto, "WFHTTPRET.APL" )
			//wfsavefile("\workflow\Crown\" + _chtmlfile+'l ', _chtmltexto)
			
			_oProcess:cSubject:="Confirmação do Pedido"
			_oProcess:cTo:=""
			_cMailId := _oProcess:Start("\WORKFLOW\CROWN")
			_chtmlfile := _cMailId + ".htm"
	
    		//A fc abaixo faz a criacao e envio do link para resposta
	    	U_EnviaLink(_chtmlfile , _cOldTo , _cOldCC , _cOldBCC , _oProcess:cSubject , cFilAnt , 'CO' , _cNumero , _cProcesso , _cContato )

		Else
			_oProcess:Start()
		EndIf
		       
	EndIf

    if _lEnvAprov
       exit       
    endif

    DbSelectArea("TRAC7")	          
    dbskip()

EndDo

If Select("TRAC7") > 0
	DbSelectArea("TRAC7")
	DbcloseArea("TRAC7")
EndIf


If !_lProcesso
	ConOut('Nao Houve Processamento')
Else
	ConOut('E-Mails Enviados: '+Str(_nStart))
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MarcaBrw  ³ Autor ³ Luiz Cesar            ³ Data ³Out/2009  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Marcar itens                                                ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ workflow                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MarcaBrw()

Local _cSelect := "", _cArqDBF := CriaTrab(Nil,.f.)
Private _lVai := .f.

DbSelectArea('TRAC7')
DbGoTop()
If Eof()
	Aviso('Sem Dados','Nao ha Dados a Serem Enviados.',{'Ok'})
	Return(.f.)
EndIf

Copy To &_cArqDBF

Vai(_cArqDbf)

Return(_lVai)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Vai      ³ Autor ³ Sergio Oliveira       ³ Data ³Dez/2006  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Exibe as informacoes para a selecao.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Adaptado por Valdir Faria - Inntecnet            Nov/2007  ³±±
±±³Uso       ³ Confirme_W17 para Rcomw17.prw                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Vai( _cpcDbf )

// variavel Interna MarkBrw
aRotina   := { { "Mark/Desmk"   ,'U_MarkDw17()' , 0 , 4} }


Aadd( aRotina, { "Reenvio", 'U_Confw17()' , 0 , 4} )


_aCampos  := {}
AADD(_aCampos,{"TROK"      ,"","  ",""})
AADD(_aCampos,{"C7_NUM"    ,"","Pedido",""})
AADD(_aCampos,{"C7_ITEM"   ,"","Item",""})
AADD(_aCampos,{"C7_PRODUTO","","Produto",""})
AADD(_aCampos,{"C7_DESC1" ,"","Descricao",""})
AADD(_aCampos,{"C7_DATPRF" ,"","Data Necessid",""})
AADD(_aCampos,{"C7_QUANT" ,"","Quantidade","@E 999999999.99"})

U_UsarDbf( _cpcDbf+GetDbExtension(), "TRAC7" ) // Funcao esta no fonte Rcomw02
DbSelectArea("TRAC7")
DbGoTop()

While !Eof()

    _dDatprf := substr(TRAC7->C7_DATPRF,7,2)+"/"+substr(TRAC7->C7_DATPRF,5,2)+"/"+substr(TRAC7->C7_DATPRF,3,2)
    _dDatprf := ctod(_dDatprf)

   	If (!Empty(TRAC7->C7_CEULTHO) .and. _nDias>=(_dDatprf-dDataBase))
   	   If Reclock("TRAC7",.F.)
   	      delete
   	     MsUnlock()
   	   Endif
   	Endif  
   	DbSkip()
End


_xArqInd := Left(_cpcDbf, 7) + 'A'

IndRegua("TRAC7",_xArqInd,"C7_NUM+C7_ITEM",,,"Indexando...")

lInvert   := .f.
cCadastro := "Selecao dos Pedidos de Compras p/ validar o pedido"
_cMarca   := GetMark()
MarkBrow("TRAC7","TROK",,_aCampos,.F.,_cMarca)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Confirme  ³ Autor ³ Luiz Cesar            ³ Data ³Out/2009  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Marcar itens                                                ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ workflow                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function Confw17()

DbSelectArea('TRAC7')
DbGoTop()
ProcRegua(RecCount())

While !Eof()
	
	IncProc()
	
	If Empty(TRAC7->TROK)
		_cPedido:= TRAC7->C7_NUM
		DbGoTop()
		DbSelectArea('TRAC7')
		While !Eof()
		   RecLock('TRAC7',.f.)
		   DbDelete()
		   MsUnLock()
		   DbSeek(_cPedido)
		End	
	Else
		_lVai := .t.
	EndIf
	
	DbSkip()
	
EndDo

If _lVai == .f.
	Aviso('Nao Houve Processamento','Selecione pelo menos um Item. Acesse novamente esta rotina.',{'Ok'})
EndIf

_oMBrow := GetMBrowse()
_oMBrow:End()

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Marcar    ³ Autor ³ Luiz Cesar            ³ Data ³Out/2009  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Marcar itens                                                ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ workflow                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

***************************************************************************************************************
User Function MarkDw17()
***************************************************************************************************************
_aOp  := {"Todos","Atual","Cancelar"}
_cTit := "Marcacao x Remarcacao"
_cMsg := 'Escolha uma das Opcoes abaixo:'
_nOp  := Aviso(_cTit,_cMsg,_aOp)

DbSelectArea('TRAC7')
Procregua(1)
IncProc('Estabelecendo Selecao...')
If _nOp == 1      // Marcar/Desmarcar todos
	DbGoTop()
	While !Eof()
		RecLock('TRAC7',.f.)
		If !Empty(TRAC7->TROK)  // Esta Marcado. Desmarcar.
			Field->TROK := '  '
		Else                  // Nao esta Marcado. Marcar.
			Field->TROK := _cMarca
		EndIf
		MsUnLock()
		DbSkip() 
	EndDo
ElseIf _nOp == 2  // Marcar/Desmarcar somente o Atual
	RecLock('TRAC7',.f.)
	If !Empty(TRAC7->TROK)  // Esta Marcado. Desmarcar.
		Field->TROK := '  '
	Else                  // Nao esta Marcado. Marcar.
		Field->TROK := _cMarca
	EndIf
	MsUnLock()
Else             // Cancelar
	Return
EndIf

Return
