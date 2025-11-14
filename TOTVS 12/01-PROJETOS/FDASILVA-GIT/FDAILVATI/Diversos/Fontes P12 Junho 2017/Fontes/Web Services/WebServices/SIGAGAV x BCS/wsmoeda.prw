
#INCLUDE "APWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"

// http://localhost/ws/WSMOEDA.apw?WSDL
// http://localhost/ws/WSMOEDA.apw?WSDL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³WSMOEDA   | Autor ³Adilson Soeiro         ³ Data ³03.02.2009  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Web Service responsavel pela inclusao,alteracao e exclusao   ³±±
±±³          ³ da taxa de moedas	                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Integracao Protheus com SisJuri                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function __WsMoeda() //Dummy function

Return .F.

// http://localhost/ws/WSMOEDA.apw?WSDL
// http://localhost/ws/WSMOEDA.apw?WSDL
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definicao do Web Service                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//////////////////////////////////////////////////////////////////////////////////
// ESTRUTURA CONTENDO RETORNO DO WS (T OU F) E MENSAGEM - DEFINIDA NO WSBILL.PRW
// WSSTRUCT BCSstructSucessView
// 		WSDATA OK				AS Boolean 				// F ou T caso o webservice funcione ou de algum erro
//		WSDATA MessageText		AS String	OPTIONAL	// Msg de erro caso ocorra
// ENDWSSTRUCT                   

WSSERVICE WSMOEDA   DESCRIPTION 'Integração Protheus com SisJuri'
	
	WSDATA UserCode   	 As String 	//Usuario
	WSDATA DataDia 		 As String	//Data da Cotacao yyyyMMdd 
	WSDATA Moeda 		 As string	//Moeda  1,2,3,4,5 ...
	WSDATA Valor 		 As float	//Valor da Cotacao
	WSDATA lInclui		 As Boolean
	WSDATA lAltera		 As Boolean
//	WSDATA lExclui		 As Boolean
	WSDATA BCSsucessView As BCSstructSucessView	 OPTIONAL	// Retorno de erro
	
	WSMETHOD INCMOEDA 	DESCRIPTION 'Inclusao da Taxa de Cotacao das Moedas'
	WSMETHOD ALTMOEDA  	DESCRIPTION 'Alteracao da Taxa de Cotacao das Moedas'
//	WSMETHOD EXCMOEDA  	DESCRIPTION 'Exclusao da Taxa de Cotacao das Moedas'

ENDWSSERVICE 	

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³INCMOEDA  |Autor  ³ Adilson Soeiro        ³ Data ³03.02.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Inclusao de Taxas de Conversao das Moedas                    ³±±
±±³          |                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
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

// WSMETHOD INCMOEDA  WSRECEIVE UserCode, DataDia, Moeda, Valor WSSEND lInclui WSSERVICE WSMOEDA  //(Definicao referente a autenticacao do usuario)
WSMETHOD INCMOEDA  WSRECEIVE UserCode, DataDia, Moeda, Valor WSSEND BCSsucessView WSSERVICE WSMOEDA  //(Definicao referente a autenticacao do usuario)

Local aArea	 	:= GetArea()
Local lRet	 	:= .T.
Local aErros 	:=	{}							
Local cErros 	:=	""
Local nX 	 	:= 0
Local cData  	:= ""
Local cMoedaRef	:= ""
Local cTxMoeda 	:= ""
Local cMoeda1   := ""
Local dKey      := ctod("  /  /  ")
Local cdat      := "" 
Local cNamSM2   := ""
Local cMSG		:= ""
Local lAchou	:= .F.

If PrtChkUser(UserCode,"WSMOEDA","INCMOEDA")
     
	If len( Alltrim(SubStr(Moeda,1,2)) ) = 1
		cMoeda1	:= GetMv("MV_MOEDA"	+Alltrim(SubStr(Moeda,1,2)),,"N")
   	Else
   		cMoeda1	:= GetMv("MV_MOED"	+Alltrim(SubStr(Moeda,1,2)),,"N")    	
	Endif
	
    // cdat := subs(Datadia,7,2) +"/"+ subs(Datadia,5,2) +"/"+ subs(Datadia,5,2)
    cDat	:= DtoS (StoD(Datadia)) 
	dkey	:= stod(Datadia)
    cVar	:= "MV_MOEDA"		+Alltrim(SubStr(Moeda,1,2))
	cNamSM2	:= "SM2->M2_MOEDA"	+Alltrim(SubStr(Moeda,1,2))
	SM2->(DbSetOrder(1))
	lAchou	:= SM2->(DbSeek(dKey))

	Do case
       case cMoeda1 = "N"
			cMoedaRef := "Moeda       : MV_MOEDA"+Moeda+" := " + Moeda + " <-- Invalido "
			cData 	  := "Data        : M2_DATA  := " + Alltrim(DataDia)
			cTxMoeda  := "Taxa Moeda"+Moeda+" : M2_MOEDA"+Moeda+" := " + Alltrim(Str(Valor,11,4))
            cMSG	 := "Codigo da moeda nao cadastrado no sistema PROTHEUS"
			aErros	 := {cMSG, cMoedaRef, cData, cTxMoeda}

		case len(DataDia) <> 8 .or. cDat <> DataDia
			cMoedaRef:= "Moeda       : MV_MOEDA"+Moeda+" := " + Moeda  + " / " + &cVar
			cData 	 := "Data        : M2_DATA  := " + Alltrim(DataDia)+ " <-- Invalido "
			cTxMoeda := "Taxa Moeda"+Moeda+" : M2_MOEDA"+Moeda+" := "  + Alltrim(str(Valor,11,4))
            cMSG	 := "Digite a data corretamente no formato AAAAMMDD" 
			aErros	 := {cMSG, cMoedaRef, cData, cTxMoeda}

//      o metodo com dupla funcao: inclusao e alteracao
//
//		case SM2->(DbSeek(dKey))
//
//			cMoedaRef:= "Moeda       : MV_MOEDA"+Moeda+" := " + Moeda  + " / " + &cVar
//			cData 	 := "Data        : M2_DATA  := " + Alltrim(DataDia)+ " <-- Invalido "
//			cTxMoeda := "Taxa Moeda"+Moeda+" : M2_MOEDA"+Moeda+" := "  + Alltrim(str(Valor,11,4))
//          cMSG	 := "Data ja cadastrada no sistema PROTHEUS"
//			aErros	 := {cMSG, cMoedaRef, cData, cTxMoeda}

	Endcase		
    
	If Len(aErros) = 0
		if lAchou
			SM2->(RecLock("SM2",.F.))	
			::BCSsucessView:MessageText := "Alteracao do indice da moeda - data: "+ dtoc(dKEY) + " com sucesso."
		Else
			SM2->(RecLock("SM2",.T.))	
			::BCSsucessView:MessageText := "Inclusao do indice da moeda - data: "+ dtoc(dKEY) + " com sucesso."
			SM2->M2_DATA:= StoD(DataDia)
        Endif
	   	&(cNamSM2)	:= Valor
		SM2->(MsUnlock())
		::BCSsucessView:OK	:= .T.

	Else
        cErros := ""
		For nX := 1 To Len(aErros)
			cErros += aErros[nX] + Chr(13)+Chr(10)
		Next nX
		
//		SetSoapFault("INCMOEDA", cMSG + Chr(13)+Chr(10) + cErros)
		::BCSsucessView:MessageText := cErros
		::BCSsucessView:OK	:= .F.
	EndIf
	   
Else 
	lRet := .F.	
	SetSoapFault("INCMOEDA","Usuario sem permissao de acesso.")		
	::BCSsucessView:OK	:= .F.
Endif	

// ::lInclui:= lRet
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ALTMMOEDA |Autor  ³ Adilson Soeiro        ³ Data ³03.02.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Alteracao de Taxas de Conversao das Moedas                   ³±±
±±³          |                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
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
//WSMETHOD ALTMOEDA  WSRECEIVE UserCode, DataDia, Moeda, Valor WSSEND lAltera WSSERVICE WSMOEDA  //(Definicao referente a autenticacao do usuario)
WSMETHOD ALTMOEDA  WSRECEIVE UserCode, DataDia, Moeda, Valor WSSEND BCSsucessView WSSERVICE WSMOEDA  //(Definicao referente a autenticacao do usuario)

Local aArea 	:= GetArea()
Local lRet		:= .T.
Local aErros 	:=	{}							
Local cErros 	:=	""
Local nX 	 	:= 0
Local cData  	:= ""
Local cMoedaRef	:= ""
Local cTxMoeda 	:= ""
Local dKey      := ctod("  /  /  ")
Local cdat      := "" 
Local cNamSM2   := ""
Local cMSG		:= ""

If PrtChkUser(UserCode,"WSMOEDA","ALTMOEDA")

	If len( Alltrim(SubStr(Moeda,1,2)) ) = 1
		cMoeda1	:= GetMv("MV_MOEDA"+Alltrim(SubStr(Moeda,1,2)),,"N")
   	Else
   		cMoeda1	:= GetMv("MV_MOED"+Alltrim(SubStr(Moeda,1,2)),,"N")    	
	Endif
	
	SM2->(DbSetOrder(1))
    dkey	:= stod(Datadia)
    cDat	:= DtoS (StoD(Datadia)) 
    cVar	:= "MV_MOEDA"+Alltrim(SubStr(Moeda,1,2))
	cNamSM2	:= "SM2->M2_MOEDA"+Alltrim(SubStr(Moeda,1,2))
   
    Do case
       case cMoeda1 = "N"
			cMoedaRef := "Moeda       : MV_MOEDA"+Moeda+" := " + Moeda + " <-- Invalido "
			cData 	  := "Data        : M2_DATA   := " + Alltrim(DataDia)
			cTxMoeda  := "Taxa Moeda"+Moeda+" : M2_MOEDA"+Moeda+" := " + Alltrim( str(Valor,11,4))
            cMSG	  := "Codigo da moeda nao cadastrado no sistema PROTHEUS"
			aErros	  := {cMSG, cMoedaRef, cData, cTxMoeda}

		case len(DataDia) <> 8 .or. cDat <> DataDia
			cMoedaRef := "Moeda       : MV_MOEDA"+Moeda+" := " + Moeda   + " / " + &cVar
			cData 	  := "Data        : M2_DATA   := " + Alltrim(DataDia)+ " <-- Invalido "
			cTxMoeda  := "Taxa Moeda"+Moeda+" : M2_MOEDA"+Moeda+" := "   + Alltrim( str(Valor,11,4))
            cMSG	  := "Digite a data corretamente no formato AAAAMMDD" 
			aErros	  := {cMSG, cMoedaRef, cData, cTxMoeda}

		case !SM2->(DbSeek(dKey))
			cMoedaRef := "Moeda       : MV_MOEDA"+Moeda+" := " + Moeda   + " / " + &cVar
			cData 	  := "Data        : M2_DATA   := " + Alltrim(DataDia)+ " <-- Invalido "
			cTxMoeda  := "Taxa Moeda"+Moeda+" : M2_MOEDA"+Moeda+" := "   + Alltrim( str(Valor,11,4))
            cMSG	  := "Data nao encontrada no sistema PROTHEUS"
			aErros	  := {cMSG, cMoedaRef, cData, cTxMoeda}

    Endcase		
	
	If Len(aErros) = 0
		SM2->(DbSetOrder(1))
		SM2->(DbSeek(dKey))
		SM2->(Reclock("SM2",.F.))
		&(cNamSM2):= Valor
		SM2->(MsUnlock())
		::BCSsucessView:MessageText := "Alteracao do indice da moeda - data: "+ dtoc(dKEY) + " com sucesso."
		::BCSsucessView:OK	:= .T.
	Else

        cErros := ""
        
		For nX := 1 To Len(aErros)
			cErros += aErros[nX] + Chr(13)+Chr(10)
		Next nX
		
//		SetSoapFault("ALTMOEDA", cMSG + Chr(13)+Chr(10) + cErros)
		::BCSsucessView:MessageText := cErros
		::BCSsucessView:OK	:= .F.
	EndIf

Else 
	lRet := .F.	
	SetSoapFault("ALTMOEDA","Usuario sem permissao de acesso.")		
	::BCSsucessView:OK	:= .F.
Endif	

// ::lAltera:= lRet
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³EXCMOEDA  |Autor  ³ Adilson Soeiro        ³ Data ³03.02.2009 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          |Exclusao de Taxas de Conversao das Moedas                    ³±±
±±³          |                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                             ³±±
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


WSMETHOD EXCMOEDA  WSRECEIVE UserCode, DataDia WSSEND lExclui WSSERVICE WSMOEDA  //(Definicao referente a autenticacao do usuario)

Local aArea	 	:= GetArea()
Local lRet	 	:= .T.
Local aErros 	:=	{}							
Local cErros 	:=	""
Local nX 	 	:= 0
Local cData  	:= ""
Local cMoedaRef	:= ""
Local cTxMoeda 	:= ""

If PrtChkUser(UserCode,"WSMOEDA","EXCMOEDA")

cData 		:= Alltrim("Data : M2_DATA := " + Alltrim(DataDia) + " <-- Invalido")
cMoedaRef	:= Alltrim("Moeda : MV_MOEDA := ")
cTxMoeda	:= Alltrim("Taxa Moeda : M2_MOEDA := ")

aErros	:=	{cData, cMoedaRef, cTxMoeda}

	SM2->(DbSetorder(1))
	If SM2->(DbSeek(DataDia))   
		SM2->(Reclock("SM2",.F.))
	  	SM2->(DbDelete())			
		SM2->(MsUnlock())      
   	Else
		cErros := ""
		
		For nX := 1 To Len(aErros)
			cErros += aErros[nX] + Chr(13)+Chr(10)
		Next nX
		
		lRet := .F.	
		SetSoapFault("EXCMOEDA","Erro ao Excluir a Moeda" + Chr(13)+Chr(10) + cErros)		
	
	Endif	   
Else 
	lRet := .F.	
	SetSoapFault("EXCMOEDA","Usuario sem permissao de acesso.")		
Endif	

::lExclui:= lRet
RestArea(aArea)

Return lRet

/*/
