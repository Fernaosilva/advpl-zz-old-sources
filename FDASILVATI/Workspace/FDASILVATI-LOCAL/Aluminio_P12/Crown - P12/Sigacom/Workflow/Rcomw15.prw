#Include "rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Rcomw15  ºAutor  ³ Valdir Faria       º Data ³  Jan/2008   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³        Envio dos Pedidos de Compras  confirmado            º±±
±± o prazo de entrega. - PDconfirmacao.htm                                º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Crown - MR - Inntecnet                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³22/07/08³ Correcao e-mail fornecedor                   ³±±
±±³Luiz Cesar     ³02/07/09³ Destacar resposta prazo de entrega           ³±±
±±³Fernando Avelar³24/05/11³ Enviar e-mail com copia oculta               ³±±
±±³Fernando Avelar³22/01/13³ Exclui fornecedor estrangeiro do WF CH 255489³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function Rcomw15(aParams,_cPedido,_aData1,_aAprov,_aDEntre,_cNumConf,_aPedItem)

WfPrepEnv(aParams[1], aParams[2])
cFilAnt := aParams[2]
CHKFILE("SC7")
_nStart   := 0
_cNumero   := ""
_cMailFor  := ""
_lProcesso := .f.
 
If Select("TRC7") > 0
	DbSelectArea("TRC7")
	DbcloseArea("TRC7")
EndIf 

//Fernando Avelar  - 22/01/2013 - inclusao da validacao do fornecedor estrangeiro (A2_EST)

	_cQ10 := " SELECT '  ' AS TROK,' ' AS VAI, SC7.R_E_C_N_O_ AS NREC, SC7.C7_EMISSAO, SC7.C7_NUM, SC7.C7_ITEM, SC7.C7_COMPRAD, "+Chr(13)+Chr(10)
	_cQ10 += " SC7.C7_PRODUTO, SC7.C7_QUANT, SC7.C7_UM, SC7.C7_DATPRF,SC7.C7_PRECO, SC7.C7_TOTAL, SC7.C7_DESC1, SC7.C7_CEULTHO,SC7.C7_CONAPRO,  "+Chr(13)+Chr(10)
	_cQ10 += " SA2.A2_NREDUZ, SA2.A2_NOME, SA2.A2_COD, SA2.A2_LOJA, SA2.A2_END, SA2.A2_CONTATO, "+Chr(13)+Chr(10)	
	_cQ10 += " SA2.A2_NR_END, SA2.A2_BAIRRO, SA2.A2_MUN,  SA2.A2_FAX,"+Chr(13)+Chr(10)	
	_cQ10 += " SA2.A2_EMAIL,SA2.A2_TEL, SC7.C7_CEDATA1, SC7.C7_CEDATA2,SC7.C7_USER, SC7.C7_FILIAL "+Chr(13)+Chr(10)	
	_cQ10 += " FROM  "+RetSqlName("SC7")+" SC7, "+RetSqlName("SA2")+" SA2 "+Chr(13)+Chr(10)
	_cQ10 += " WHERE SC7.C7_FILIAL      =  '"+Substr(_cPedido,1,2)+"'  "+Chr(13)+Chr(10)
	_cQ10 += " AND   SC7.C7_NUM           =   '"+Substr(_cPedido,3,6)+"'  "+Chr(13)+Chr(10)
	_cQ10 += " AND   SC7.D_E_L_E_T_     <>  '*'             "+Chr(13)+Chr(10)
	_cQ10 += " AND   SA2.A2_FILIAL      =  '"+xFilial("SA2")+"'  "+Chr(13)+Chr(10)    
	_cQ10 += " AND   SA2.A2_EST <> 'EX' "+Chr(13)+Chr(10)
	_cQ10 += " AND   SA2.A2_COD         =  SC7.C7_FORNECE  "+Chr(13)+Chr(10)
	_cQ10 += " AND   SA2.A2_LOJA        =  SC7.C7_LOJA     "+Chr(13)+Chr(10)
	_cQ10 += " AND   SA2.D_E_L_E_T_     <>  '*'             "+Chr(13)+Chr(10)
	_cQ10 += " ORDER BY C7_FILIAL, C7_NUM, C7_ITEM "

dbUseArea(.T.,"TOPCONN",TCGenQry(,,_cQ10),"TRC7",.F.,.T.)
DbSelectArea("TRC7")
DbGoTop()
_cContato:=  Alltrim(TRC7->A2_CONTATO)
_cNumero  := TRC7->C7_NUM
_cA2Nome:=TRC7->A2_NOME
_cA2Cod:=TRC7->A2_COD
_cLoja:=TRC7->A2_LOJA
_cEnd:=TRC7->A2_END
_cnEnd:=TRC7->A2_NR_END
_cBairro:=TRC7->A2_BAIRRO
_cMun:=TRC7->A2_MUN + " - " + Alltrim(TRC7->A2_EMAIL)
_cTel1:=TRC7->A2_TEL
_cFax:=TRC7->A2_FAX
_cTel2:=Alltrim(TRC7->A2_TEL)
_cNum:=TRC7->C7_NUM
_cfilial:=TRC7->C7_FILIAL 
_lProcesso:= .t.
_lSC      := .f.
_xUser    := TRC7->C7_COMPRAD
/* Luiz Cesar - 22/07/2008 - Ajuste e-mail fornecedor
*/
_cMailFor := Alltrim(TRC7->A2_EMAIL)
_cEmCompr :=""
DbSelectArea("TRC7")
DbSelectArea("SC7")
DbSetOrder(1)
FOR ii:=1 to Len(_aPedItem)
    If DbSeek(xFilial("SC7")+_aPedItem[ii])
       If !_lSC
	  _lSC := .t.
	  oProcess:= TWFProcess():New( "000006", "Retorno da Confirmação do Prazo de Entrega" )
	  oProcess:NewVersion(.T.)
	  oProcess:NewTask( "RESPOSTA DA CONFIRMAÇÃO DO PRAZO DE ENTREGA", "\WORKFLOW\HTML\PDCONFIRMACAO.HTM" )
	  oHtml   := oProcess:oHTML
	  _cWFID := oProcess:fProcessId
	  /*** Preenche os dados do cabecalho ***/
	  oHtml:ValByName( "CROWN"      , SM0->M0_NOMECOM)
	  oHtml:ValByName( "A2_NOME"    , _cA2Nome)
	  oHtml:ValByName( "A2_COD"     , _cA2Cod)
	  oHtml:ValByName( "A2_LOJA"    , _cLoja)
	  oHtml:ValByName( "A2_END"     , _cEnd)
	  oHtml:ValByName( "A2_NR_END"  , _cnEnd)
	  oHtml:ValByName( "A2_BAIRRO"  , _cBairro)
	  oHtml:ValByName( "A2_MUN"     , _cMun)
	  oHtml:ValByName( "A2_TEL"     , _cTel1)
	  oHtml:ValByName( "A2_FAX"     , _cFax)
	  oHtml:ValByName( "dDatabase"  , dDataBase)
	  oHtml:ValByName( "TELCOMP"    ,_cTel2)
           aArea:=GetArea()
           PswOrder(2)
           If PswSeek(_xUser)
             _xUser:=PswRet(1)[1][14]
           EndIf
           RestArea(aArea)  		    
	  If !Empty(_xUser)
   		   oHtml:ValByName( "EMLCOMP",Alltrim(UsrRetMail(SY1->Y1_USER)))
   		   _cEmCompr  :=  Alltrim(_xUser)
      Else
  		   oHtml:ValByName( "EMLCOMP","")
      Endif
      oHtml:ValByName( "C7_NUM"     , _cNum )
	  oHtml:ValByName( "NUMCONF" ,_cNumConf)            
	  oHtml:ValByName( "WFID" , _cWFID  )				
	        
       EndIf
       AAdd( (oHtml:ValByName( "it.1"     )),   SC7->C7_ITEM )
       AAdd( (oHtml:ValByName( "it.2"     )),   SC7->C7_PRODUTO )                        
       AAdd( (oHtml:ValByName( "it.3"     )),   SC7->C7_DESCRI )
       AAdd( (oHtml:ValByName( "it.4"     )),   SC7->C7_UM )
       AAdd( (oHtml:ValByName( "it.5"     )),   TRANSFORM(SC7->C7_QUANT,"@E 999999999.99") )
       AAdd( (oHtml:ValByName( "it.6"     )),   TRANSFORM(SC7->C7_PRECO,"@E 999,999,999.99") )
       AAdd( (oHtml:ValByName( "it.7"     )),   TRANSFORM(SC7->C7_TOTAL,"@E 999,999,999.99") )
       AAdd( (oHtml:ValByName( "it.8"     )),   _aDEntre[ii])
//       AAdd( (oHtml:ValByName( "it.0"     )),   If(_aAprov[ii]='S',"Sim","Não"))
       AAdd( (oHtml:ValByName( "it.9"     )),   _aData1[ii])   	      	   

   Endif
Next
If _lSC   
   _nStart ++
   ConOut('PD :: ENVIANDO PD '+_cNumero+' PARA '+_cEmCompr)
   oProcess:cTo      := _cEmCompr
   
   *---------------------------------------------------------------*
   *Alterado por Fernando Avelar em 24/05/11 - Enviar copia oculta *
   *---------------------------------------------------------------*
   oProcess:cBCC := GetMv("CE_WFCBCC")		   
   *---------------------------------------------------------------*

   // Luiz Cesar - 02/07/2009 - Destacar resposta prazo de entrega
   oProcess:cSubject := "Pedidos de Compras respondido! - Ver Prazo de Entrega"
   oProcess:cCC:=nil
   oProcess:cBCC:=nil
   oProcess:Start()
   oProcess:Finish()	
EndIf
DbSelectArea("TRC7")	
If Select("TRC7") > 0
   DbSelectArea("TRC7")
   DbcloseArea("TRC7")
EndIf
If !_lProcesso
   ConOut('Nao Houve Processamento')
Else
   ConOut('E-Mails Enviados: '+Str(_nStart))
EndIf
Return
