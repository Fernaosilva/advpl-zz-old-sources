#Include "rwmake.ch"
#Include "TbiConn.ch"
#Include "TbiCode.ch"

/*                                                           
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RCOMW10    ºAutor  ³VALDIR FARIA       º Data ³  28/12/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Trabalha em conjunto com dois pontos de Entrada:          º±±
±±º          ³  SF1140I() e SF1100I()                                     º±±
±±º          ³ 	Envia um Workflow no enderecos do comprador     	      º±±
±±º          ³ 	e conforme tipo de material: parametro CE_TPPRO2          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Mp8 - Adptacao para Crown em 28/12/2007                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³               ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³11/07/08³ Envio de email na pre-nota                   ³±±
±±³Luiz Cesar     ³26/09/08³ Ajuste sem comprador                         ³±±
±±³Luiz Cesar     ³14/10/08³ Separacao de email do solicitante e comprad. ³±±
±±³Luiz Cesar     ³27/10/08³ Nao considera Autorizacao de Entrega         ³±±
±±³Luiz Cesar     ³28/01/09³ Nao considera EIC                            ³±±
±±³Fernando Avelar³24/05/11³ Enviar e-mail com copia oculta               ³±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
*************************************************************************************************************************************************************
User Function RCOMW10(_cVem)
*************************************************************************************************************************************************************
If _cVem=nil
   _cVem:=" "
Endif

If SF1->F1_TIPO<>"N"
   Return 
Endif

// Luiz Cesar - 28/01/2009 - Nao considerar PRE-NOTA originada do SIGAEIC
IF alltrim(Funname())="EICDI154"
   Return 
Endif

// Luiz Cesar - 07/07/08 - Desabilitado envio de Email na Entrada de Notas - substituido pela Pre-Nota

if _cVem="N"
   Return 
endif

_aTPProd:=&(GETMV("CE_TPPRO2"))
_cMail       := ""
_llWFtem      :=.f.
aAreaSF1     := SF1->(GetArea())
aAreaSD1     := SD1->(GetArea())

_cTpAe := alltrim(GETMV("CE_TPAE"))

dbSelectArea("SA2")
dbSetOrder(1)
dbSeek(xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA)

dbSelectArea("SD1")
dbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)
Do While !Eof() .And. SD1->D1_DOC == SF1->F1_DOC .and. SF1->F1_FORNECE+SF1->F1_LOJA = SD1->D1_FORNECE+SD1->D1_LOJA

	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial("SB1")+SD1->D1_COD)
   
/*
  Luiz Cesar - 26/06/2008 - Correcao envio de e-mail
*/

	_lTem:=.f.
    _nTam:=Len(_aTPProd)
    _nItem:=1
	While _nItem<_nTam
	    If Substr(SB1->B1_COD,1,Len(   ALLTRIM(   _aTPProd[_nItem])   )    )    = ALLTRIM(_aTPProd[_nItem])
	       _lTem:=.t.
	    Endif
	    _nItem:=_nItem+1
	End

    DbSelectArea("SC7")
    DbSetOrder(1)
       // Luiz Cesar - 27/10/2008 - NAO CONSIDERAR AE
    IF _ltem .and. DbSeek(xFilial("SC7")+SD1->D1_PEDIDO+SD1->D1_ITEMPC) .and. Alltrim(SC7->C7_TIPO)<>Alltrim(_cTpAe)

       // Identifica solicitante 
       SC1->(dbsetorder(1))
       SC1->(dbseek(xFilial("SC1")+SC7->C7_NUMSC+SC7->C7_ITEMSC))
          
       // Luiz Cesar - 14/10/2008 - Separacao de email do solicitante e comprador
       PB3->(dbsetorder(1))
       if PB3->( dbseek(xfilial("PB3")+SC1->C1_USER) ) 
          _cMail := UsrRetMail(SC1->C1_USER)
	   Endif   

       // Luiz Cesar - 26/09/2008 - Ajuste sem comprador
       PswOrder(2)
       if PswSeek(SC7->C7_COMPRAD)  
          _aUser:= PswRet(1)
          _cUserID := _aUser[1][1]
	      SY1->(dbSetOrder(3))
	      If SY1->(MsSeek(xFilial("SY1")+_cUserID))
	         _cMail :=Alltrim(_cMail)+If(!Empty(_cMail),";","")+ SY1->Y1_EMAIL
	      Endif                                    	                              	            
	   Endif   
	   	    
    Endif   

    If !_lTem .or. Empty(_cMail)
       DbSelectArea("SD1")
       Dbskip()
       Loop
    Endif
	If !_llWFtem
		_llWFtem := .t.
		oProcess:= TWFProcess():New( "000005", "Entrada de Nota Fiscal" )
		oProcess:NewVersion(.T.)
		oProcess:NewTask( "Entrada de Nota Fiscal", "\WORKFLOW\HTML\AVISONF.HTM" )
		oHtml   := oProcess:oHTML
		/*** Preenche os dados do cabecalho ***/
//		oHtml:ValByName( "cVem",IF(_cVem="N",'Nota',"Pre Nota"))
		oHtml:ValByName( "F1_DOC" , SF1->F1_DOC)
		oHtml:ValByName( "F1_SERIE",SF1->F1_SERIE)
		oHtml:ValByName( "A2_COD",SA2->A2_COD)
		oHtml:ValByName( "A2_LOJA",SA2->A2_LOJA)
		oHtml:ValByName( "A2_NOME",SA2->A2_NOME)
		oHtml:ValByName( "A2_CGC",Transform(SA2->A2_INSCR,"@E 99.999.999/9999-99"))
		oHtml:ValByName( "A2_INSCR",Transform(SA2->A2_INSCR,"@E 999.999.999.999"))
		oHtml:ValByName( "A2_END",AllTrim(SA2->A2_END))
		oHtml:ValByName( "A2_BAIRRO",AllTrim(SA2->A2_BAIRRO))
		oHtml:ValByName( "A2_MUN",AllTrim(SA2->A2_MUN))
		oHtml:ValByName( "A2_EST",AllTrim(SA2->A2_EST))
		oHtml:ValByName( "F1_EMISSAO",DTOC(SF1->F1_EMISSAO))
		oHtml:ValByName( "F1_DTDIGIT",DTOC(SF1->F1_DTDIGIT))
	Endif

	aAdd( oHtml:ValByName( "it.item") , SD1->D1_ITEM)
   	aAdd( oHtml:ValByName( "it.cod") , Alltrim(SD1->D1_COD))
   	aAdd( oHtml:ValByName( "it.cdescri"), Alltrim(SD1->D1_CDESCRI))
   	aAdd( oHtml:ValByName( "it.um") , SD1->D1_UM)
   	aAdd( oHtml:ValByName( "it.quant") , Transform(SD1->D1_QUANT,"@E 9,999.99"))
   	aAdd( oHtml:ValByName( "it.vunit") , Transform(SD1->D1_VUNIT,"@E 9,999.99"))
   	aAdd( oHtml:ValByName( "it.total") , Transform(SD1->D1_TOTAL,"@E 9,999.99"))
   	aAdd( oHtml:ValByName( "it.pedido") , SD1->D1_PEDIDO)
   	aAdd( oHtml:ValByName( "it.itempc") , SD1->D1_ITEMPC)
   	aAdd( oHtml:ValByName( "it.cc")   , SD1->D1_CC)
   	
	DbSelectArea('SD1')
	DbSkip()
Enddo
If _llWFtem

   	oProcess:cTo      := Alltrim(_cMail)
	oProcess:cSubject := "Aviso de NF. de Entrada"
	oProcess:cCC:=nil

	*---------------------------------------------------------------*
	*Alterado por Fernando Avelar em 24/05/11 - Enviar copia oculta *
	*---------------------------------------------------------------*
	oProcess:cBCC := GetMv("CE_WFCBCC")		   
//	oProcess:cBCC := nil
	*---------------------------------------------------------------*

	oProcess:Start()
	oProcess:Finish()	

   _aOldArea=GetArea() 
   DbSelectArea("SF1")
   If RecLock("SF1",.F.)
      SF1->F1_ENVWF:='S'
      msunlock()
   Endif            
   RestArea(_aOldArea)
	
Endif

SF1->(RestArea(aAreaSF1))
SD1->(RestArea(aAreaSD1))

Return 

