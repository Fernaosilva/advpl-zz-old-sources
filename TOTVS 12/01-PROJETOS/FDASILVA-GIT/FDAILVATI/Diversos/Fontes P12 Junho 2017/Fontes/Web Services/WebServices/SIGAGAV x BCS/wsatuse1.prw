#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost/ws/WSTITULOSBCS.apw?WSDL
Gerado em        11/03/08 16:42:50
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.080707
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _MEMARVL ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSTITULOSBCS
------------------------------------------------------------------------------- */

WSCLIENT WSWSTITULOSBCS

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ATUDTVENCTO
	WSMETHOD EXCLOTEFAT

	WSDATA   _URL                      AS String
	WSDATA   cUSERCODE                 AS string
	WSDATA   cFILIALBILL               AS string
	WSDATA   cPREFIXO                  AS string
	WSDATA   cTITULO                   AS string
	WSDATA   cPARCELA                  AS string
	WSDATA   cTIPO                     AS string
	WSDATA   cDTVENCTO                 AS string
	WSDATA   lATUDTVENCTORESULT        AS boolean
	WSDATA   lEXCLOTEFATRESULT         AS boolean

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSTITULOSBCS
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080307A-20080627] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSTITULOSBCS
Return

WSMETHOD RESET WSCLIENT WSWSTITULOSBCS
	::cUSERCODE          := NIL 
	::cFILIALBILL        := NIL 
	::cPREFIXO           := NIL 
	::cTITULO            := NIL 
	::cPARCELA           := NIL 
	::cTIPO              := NIL 
	::cDTVENCTO          := NIL 
	::lATUDTVENCTORESULT := NIL 
	::lEXCLOTEFATRESULT  := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSTITULOSBCS
Local oClone := WSWSTITULOSBCS():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERCODE     := ::cUSERCODE
	oClone:cFILIALBILL   := ::cFILIALBILL
	oClone:cPREFIXO      := ::cPREFIXO
	oClone:cTITULO       := ::cTITULO
	oClone:cPARCELA      := ::cPARCELA
	oClone:cTIPO         := ::cTIPO
	oClone:cDTVENCTO     := ::cDTVENCTO
	oClone:lATUDTVENCTORESULT := ::lATUDTVENCTORESULT
	oClone:lEXCLOTEFATRESULT := ::lEXCLOTEFATRESULT
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method ATUDTVENCTO of Service WSWSTITULOSBCS
------------------------------------------------------------------------------- */

WSMETHOD ATUDTVENCTO WSSEND cUSERCODE,cFILIALBILL,cPREFIXO,cTITULO,cPARCELA,cTIPO,cDTVENCTO WSRECEIVE lATUDTVENCTORESULT WSCLIENT WSWSTITULOSBCS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ATUDTVENCTO xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FILIALBILL", ::cFILIALBILL, cFILIALBILL , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PREFIXO", ::cPREFIXO, cPREFIXO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TITULO", ::cTITULO, cTITULO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARCELA", ::cPARCELA, cPARCELA , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TIPO", ::cTIPO, cTIPO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DTVENCTO", ::cDTVENCTO, cDTVENCTO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</ATUDTVENCTO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/ATUDTVENCTO",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSTITULOSBCS.apw")

::Init()
::lATUDTVENCTORESULT :=  WSAdvValue( oXmlRet,"_ATUDTVENCTORESPONSE:_ATUDTVENCTORESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method EXCLOTEFAT of Service WSWSTITULOSBCS
------------------------------------------------------------------------------- */

WSMETHOD EXCLOTEFAT WSSEND cUSERCODE,cFILIALBILL,cPREFIXO,cTITULO,cTIPO WSRECEIVE lEXCLOTEFATRESULT WSCLIENT WSWSTITULOSBCS
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<EXCLOTEFAT xmlns="http://localhost/">'
cSoap += WSSoapValue("USERCODE", ::cUSERCODE, cUSERCODE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FILIALBILL", ::cFILIALBILL, cFILIALBILL , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PREFIXO", ::cPREFIXO, cPREFIXO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TITULO", ::cTITULO, cTITULO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TIPO", ::cTIPO, cTIPO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</EXCLOTEFAT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost/EXCLOTEFAT",; 
	"DOCUMENT","http://localhost/",,"1.031217",; 
	"http://localhost/ws/WSTITULOSBCS.apw")

::Init()
::lEXCLOTEFATRESULT  :=  WSAdvValue( oXmlRet,"_EXCLOTEFATRESPONSE:_EXCLOTEFATRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSATUSE1  ³ Autor ³Roberto Vagner	        ³ Data ³27.05.2008  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela atualiza da data de vencimento  ³±±
±±³          ³ dos títulos E1_E_BCS=="1".                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus com SisJuri                              ³±±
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Web Service                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

WSSERVICE WSTITULOSBCS   DESCRIPTION 'Integração Protheus com SisJuri'

	WSDATA UserCode		AS String //(Aguardando definicao)
	WSDATA FilialBill	As String
	WSDATA Prefixo		As String
	WSDATA Titulo		As String
	WSDATA Parcela		As String
	WSDATA Tipo			As String
	WSDATA DtVencto		As String			
	WSDATA lAtualiza	As Boolean			
	WSDATA lExcLote		As Boolean				

	WSMETHOD ATUDTVENCTO DESCRIPTION 'Atualiza a data de vencimento dos titulos a Receber(BCS)'
	WSMETHOD EXCLOTEFAT  DESCRIPTION 'Exclusao do Lote dos titulos a Receber(BCS)'

ENDWSSERVICE 	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³METODO DO WEBSERVICE WSTITULOSBCS  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ATUDTVENCTOAutor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina para atualizacao da data de vencimento dos titulos    ³±±
±±³          ³onde o campo E1_E_BCS =="1"                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                             .               ³±±
±±³          ³.T.-Atualizado .F.-Nao atualizado                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus com SisJuri                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD ATUDTVENCTO WSRECEIVE UserCode,FilialBill,Prefixo,Titulo,Parcela,Tipo,DtVencto WSSEND lAtualiza WSSERVICE WSTITULOSBCS //(Definicao referente a autenticacao do usuario)
Local aArea  := GetArea()
Local lRet	 := .F.

Local cPrefx := Prefixo
Local cTit   := Titulo
Local cParc  := Parcela
Local cTip   := Tipo
Local lAchei := .F.
Local cAche  := ""

Local cSvFilAnt	:= cFilAnt
Local cFilBCS	:= FilialBill
Local lFilBCS	:= .F.
Local lTudoOK	:= .T.

// Parametro utilizado pela consultoria de implantacao
// Define o tamanho de digitos na numeração do documento de entrada na tabela "SE1"
Local nTamSE1   := GetNewPar("MV_MGV40D",6)

// Tratamento na numeracao do documento SE1
// O cliente Siqueira Castro trata com 6 casas decimais e as demais casas (3) serao conpletadas com brancos
// O tamanho no dicionario de "E1_NUM" eh 9. O cliente trata com 6 casas com zeros a esquerda e as demais com brancos

If TamSX3("E1_NUM")[1] < nTamSE1+1 
	cTit := strzero( val(cTit), TamSX3("E1_NUM")[1] )
Else
	cTit := strzero( val(cTit), nTamSE1) + space( TamSX3("E1_NUM")[1] - nTamSE1 )
Endif

cFilBCS := strzero( val(cFilBCS),TamSX3("E1_FILIAL")[1] )

If  cFilAnt <> cFilBCS
	dbselectArea("SM0")
	cSvEmpFil	:= SM0->M0_CODIGO + SM0->M0_FILIAL 
	cAche		:= SM0->M0_CODIGO + cFilBCS
	dbseek( cAche )
	if !eof()
		cFilAnt :=cFilBCS
		lFilBcs := .T.
	Else
  		dbseek( cSvEmpFil )
		lTudook := .F.
 		lRet	:= .F.
		SetSoapFault("ATUDTVENCTO","Codigo da filial invalido")	
	Endif
Else
	lFilBcs := .F.
Endif


If lTudoOK

dbselectArea("SE1")
SE1->(DbSetOrder(1)) //E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO

If PrtChkUser(UserCode,"WSTITULOSBCS","ATUDTVENCTO") //Verificar com Denis a publicacao para associar ao usuario 
	SE1->(DbSetOrder(1))
	SX3->(DbSetOrder(2))

	If	SX3->(DbSeek("E1_E_BCS"))
		cAche  :=  xFilial("SE1")+ Padr(cPrefx,len(E1_PREFIXO))+ cTit +Padr(cParc,len(E1_PARCELA))+Padr(cTip,len(E1_TIPO))
		lAchei := SE1->( DbSeek( cAche )) 
			
		if lAchei .And. SE1->E1_E_BCS = "1" .And. SE1->E1_VALOR = SE1->E1_SALDO
			
            If !empty(DtVencto)
				SE1->(RecLock("SE1"),.F.)
				SE1->E1_VENCTO := u_AtDateFormat(DtVencto)
				SE1->E1_VENCREA:= DataValida(SE1->E1_VENCTO,.T.)		
				SE1->(MsUnlock())
			Endif
			lRet := .T.
		Else
			lRet := .F.
			SetSoapFault("ATUDTVENCTO","Titulo encontrado! Saldo com baixas ou título não Bcs.")	
		Endif
	Else
			lRet := .F.
			SetSoapFault("ATUDTVENCTO","Campo relacionado ao SisJuri não incluido.")		
	Endif		
Else 
	lRet := .F.	
	SetSoapFault("ATUDTVENCTO","Usuário sem permissao de acesso.")		
Endif	


Endif

If lFilBCS
   cFilAnt := cSvFilAnt
Endif

::lAtualiza:= lRet
RestArea(aArea)

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ATUDTVENCTOAutor  ³ Roberto Vagner        ³ Data ³27.04.2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina para atualizacao da data de vencimento dos titulos    ³±±
±±³          ³onde o campo E1_E_BCS =="1"                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                             .               ³±±
±±³          ³.T.-Atualizado .F.-Nao atualizado                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³                                                             ³±±
±±³          ³                                                             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus com SisJuri                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
WSMETHOD EXCLOTEFAT WSRECEIVE UserCode,FilialBill,Prefixo,Titulo,Tipo WSSEND lExcLote WSSERVICE WSTITULOSBCS //(Definicao referente a autenticacao do usuario)

Local aArea  := GetArea()
Local aAreaE1:= SE1->( GetArea() )
Local lRet	 := .T.
Local aTitulo
Local cTitDel:= ""

Local nx     := 0	
Local cPrefx := Prefixo
Local cTit   := Titulo
Local cTip   := Tipo
Local cCodFil:= ""
Local lAchei := .F.
Local cAche  := ""

Local cSvFilAnt	:= cFilAnt
Local cFilBCS	:= FilialBill
Local lFilBCS	:= .F.
Local lTudoOK   := .T.

Local nTamSE1   := GetNewPar("MV_MGV40D",6)

// Tratamento na numeracao do documento SE1
// O cliente Siqueira Castro trata com 6 casas decimais e as demais casas (3) serao conpletadas com brancos
// O tamanho no dicionario de "E1_NUM" eh 9. O cliente trata com 6 casas com zeros a esquerda e as demais com brancos

If TamSX3("E1_NUM")[1] < nTamSE1+1 
	cTit := strzero( val(cTit), TamSX3("E1_NUM")[1] )
Else
	cTit := strzero( val(cTit), nTamSE1) + space( TamSX3("E1_NUM")[1] - nTamSE1 )
Endif

cFilBCS := strzero( val(cFilBCS),TamSX3("E1_FILIAL")[1] ) 

If  cFilAnt <> cFilBCS
	dbselectArea("SM0")
	cSvEmpFil	:= SM0->M0_CODIGO + SM0->M0_FILIAL 
	cAche		:= SM0->M0_CODIGO + cFilBCS
	dbseek( cAche )
	if !eof()
		cFilAnt :=cFilBCS
		lFilBcs := .T.
	Else
  		dbseek( cSvEmpFil )
		lTudook := .F.
 		lRet	:= .F.
		SetSoapFault("ATUDTVENCTO","Codigo da filial invalido")	
	Endif
Else
	lFilBcs := .F.
Endif


if lTudoOK

lMsErroAuto  := .F.	

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³                 Abre a Tabela de Titulos a Receber                         ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/

DbselectArea("SE1")
SE1->(DbSetOrder(1)) //E1_FILIAL + E1_PREFIXO + E1_NUM + E1_TIPO
cCodFil := xFilial("SE1")


If PrtChkUser(UserCode,"WSTITULOSBCS","EXCLOTEFAT") 

   Begin Transaction 

      cPrefx:= Padr(cPrefx,len(E1_PREFIXO))
      cTit	:= Padr(cTit,len(E1_NUM))
      cTIP	:= Padr( cTIP, len(E1_TIPO) )
    
      cAche  := cCodFil + cPrefx +  cTit
      lAchei := SE1->( DbSeek( cAche )) 
      cTitDel:= ""
	
      If lAchei
         SX3->(DbSetOrder(2))

         If SX3->(DbSeek("E1_E_BCS"))

            Do While SE1->E1_FILIAL  == cCodFil .and. SE1->E1_PREFIXO == cPrefx  .and.;
			         SE1->E1_NUM     == cTit    .and. !SE1->(Eof() )

               If  SE1->E1_E_BCS == "1" .And. SE1->E1_VALOR == SE1->E1_SALDO .and. SE1->E1_TIPO  == cTip
					
		   	   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			   //³Exclusao do Lote de Titulos a Receber                                   ³
			   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

                  aTitulo := {}
				  aadd(aTitulo, {"E1_PREFIXO", SE1->E1_PREFIXO , Nil} )
				  aadd(aTitulo, {"E1_NUM"    , SE1->E1_NUM     , Nil} )
				  aadd(aTitulo, {"E1_PARCELA", SE1->E1_PARCELA  ,Nil} )
				  aadd(aTitulo, {"E1_TIPO"   , SE1->E1_TIPO     ,Nil} )
                  FINA040(aTitulo ,5)   // excluir
				
                  If lMsErroAuto 	
							
                     DisarmTransaction()
					 aErro := GetAutoGRLog()
					 cErro := ""
					 
					 For nX := 1 To Len(aErro)
					    cErro += aErro[nX] + Chr(13)+Chr(10)
					 Next nX
					 
					 lRet := .F.
					 SetSoapFault( "EXCLOTEFAT","Problema na exclusao automatica" + cErro) 
				  
				  Else 
				     // New
				     cTitDel := cAche
				     //New
				     
				  Endif					
			     
			     Endif					

                 DbselectArea("SE1")
				 SE1->(DbSkip())

			Enddo

		Else
			lRet := .F.	
			SetSoapFault("EXCLOTEFAT","Campo relacionado ao SisJuri não incluido.")					
		Endif				
	Else
		lRet := .F.
		SetSoapFault("EXCLOTEFAT","Titulo não encontrado ou não referente ao Sisjuri.")	
	Endif

	End Transaction 	
Else 
	lRet := .F.	
	SetSoapFault("EXCLOTEFAT","Usuário sem permissao de acesso.")		
Endif	


Endif

// Verifica o Titulo Deletado de Imposto // New

If ! Empty( Alltrim ( cTitDel ) )

   If SE1->( DbSeek( cTitDel ) )
   
      Do While SE1->E1_FILIAL == cCodFil .and. SE1->E1_PREFIXO == cPrefx  .and. SE1->E1_NUM  == cTit    .and. !SE1->(Eof() )

         If SE1->E1_TIPO $ ("CF-;CS-;IR-;PI-") .And. SE1->E1_VALOR == SE1->E1_SALDO
            Reclock("SE1" , .F.)
            SE1->E1_HIST := "X"
            MsUnlock()
            
            Reclock("SE1" , .F.)
            DbDelete()
            MsUnlock()
         Endif
         
         DbSkip()
         Loop
         
      Enddo
   
   Endif

Endif

// Verifica o Titulo Deletado de Imposto // New
                     
If lFilBCS
   cFilAnt := cSvFilAnt
Endif

::lExcLote:= lRet

RestArea(aAreaE1)
RestArea(aArea)

Return lRet  