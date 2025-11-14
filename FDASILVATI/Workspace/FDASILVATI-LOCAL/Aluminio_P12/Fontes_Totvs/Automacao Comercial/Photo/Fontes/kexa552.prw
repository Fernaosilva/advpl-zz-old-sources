#include "rwmake.ch"
#include "tbiconn.ch"
#include "KEXA552.CH"

#define KX_EMP 1
#define KX_FIL 2

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA552   ºAutor  ³Marcelo L. Hruschka º Data ³  10/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³- KEXJ552a() - JOB Exportacao Guia de terceiros             º±±
±±º          ³- KEXJ552b() - JOB Importacao Guia de terceiros             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXJ552A  ºAutor  ³Marcelo L. Hruschka º Data ³  10/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³- KEXJ552a() - JOB Exportacao Guia de terceiros             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXJ552A()

Local _lJob := .T.
Local _aRet := RetEmpJob()		//Funcao que busca no INI do Server a empresa e filial

PREPARE ENVIRONMENT EMPRESA _aRet[KX_EMP] FILIAL _aRet[KX_FIL] TABLES "SA1","PA1","PA2","PA3","PA4","PA5"

KConOut(STR0001)	//"--> Inicio do JOB de exportacao das guias...."

KJobConnect("CriaExp(1,.T.)") //U_CriaExp(1,_lJob)

KConOut(STR0002)	//"--> Fim do JOB de exportacao das guias...."

RESET ENVIRONMENT

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXJ552B  ºAutor  ³Marcelo L. Hruschka º Data ³  10/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³- KEXJ552b() - JOB Importacao Guia de terceiros             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXJ552B()

Local _lJob := .T.
Local _aRet := RetEmpJob()		//Funcao que busca no INI do Server a empresa e filial

PREPARE ENVIRONMENT EMPRESA _aRet[KX_EMP] FILIAL _aRet[KX_FIL] TABLES "SA1","PA1","PA2","PA3","PA4","PA5"

KConOut(STR0003)	//"--> Inicio do JOB de importacao das guias...."

KJobConnect('KBxEmail("KDK-002",.F.)')
ImpExp(1,.T.)

	//KBxEmail("KDK-002",.F.)		//Baixa e-mail com o titulo KDK-002 Guias de Terceiros
	//ImpExp(1,_lJob)		//Importa as guias que estao na pasta RECEBER

KConOut(STR0004)	//"--> Fim do JOB de importacao das guias...."

RESET ENVIRONMENT

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA552B  ºAutor  ³Marcelo L. Hruschka º Data ³  10/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³															  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA552B()

If Type("_cMsgMail") = "U"
	_cMsgMail := ""
Endif

Processa({||k552b()},OemToAnsi(STR0005) + _cMsgMail)	//"Importando..."

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K552B     ºAutor  ³Marcelo L. Hruschka º Data ³  10/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa chamada para rotina de importacao das guias.		  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function K552b()

ImpExp(1,.T.)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K552MAIL  ºAutor  ³Marcelo L. Hruschka º Data ³  10/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Envia email da guia.										  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³KRMS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function K552MAIL(_cGuia,_aArq,_lJob)

Local _lRet     := .F.  
Local _aAreaPA3 := PA3->(GetArea())
Local _cCampo   := ""  
Local _lConect  := .F.
Local cKDir554 := KAjustaDir(SuperGetMV("MV_KDIR554",NIL,""))//Armazena o conteudo do parametro (diretorio)
Local cDirFile := ""											//Diretorio do arquivo
Local cFile	:= ""												//Arquivo
Local nAux		:= 0											//Contador (for)
Local _nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se preenchido o MV_KDIR554, apenas transfere o arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cKDir554)
	For nAux := 1 To Len(_aArq)
		cFile := SUBSTR(_aArq[nAux],RAT("\",_aArq[nAux])+1,LEN(_aArq[nAux]))
		cDirFile := cKDir554+cFile
		
		//"--> EXP: Copiando arquivo "+_aArq[nAux]+" para "+cKDir554
		KConOut(STR0010+_aArq[nAux]+STR0011+cKDir554)
		// Cria o diretorio caso nao exista
		MontaDir(cKDir554)               
		MontaDir("\ENVIADOS\")
		
		If File(cDirFile)
			FErase(cDirFile)
		EndIF
		
		__CopyFile(_aArq[nAux],cDirFile)
		__CopyFile(_aArq[nAux],"\ENVIADOS\"+cFile)
		
		If File("\ENVIADOS\"+cFile)
			Ferase(_aArq[nAux])
		EndIf
	Next nAux   
	
	_lRet := .T.

Else
	// Busca qual e a Guia para enviar email
	DbSelectArea("PA3")
	DbSetOrder(1)
	If !DbSeek(xFilial("PA3")+_cGuia)
	   Return(_lRet)
	Endif              
	
	// Envia e-mail, quando, PA3->PA3_TIPO for:
	// R -> Fornecedor
	// D -> Cliente
	// M -> Manual (nao envia)
	
	Do Case
	   Case PA3->PA3_TIPO == "D"
	        _cTipo := STR0006	//"Cliente"
	        _cCampo := "SA1->A1_EMAIL"
	        DbSelectArea("SA1")
	        DbSetOrder(1)
	        DbSeek(xFilial("SA1")+PA3->PA3_PRESTA+PA3->PA3_LOJA)
	        
	   Case PA3->PA3_TIPO == "R"
	        _cTipo := STR0007	//"Fornecedor"
	        _cCampo := "SA2->A2_EMAIL"
	        DbSelectArea("SA2") 
	        DbSetOrder(1)
	        DbSeek(xFilial("SA2")+PA3->PA3_PRESTA+PA3->PA3_LOJA)
	        
	EndCase
	
	If !Empty(&(_cCampo))
		
		cEmail       := &(_cCampo)
		cAccount     := GetNewPar("MV_KMACNT","")
		cPass        := GetNewPar("MV_KMPSW","")
		cServer      := GetNewPar("MV_SERVER","")
		cFrom        := GetNewPar("MV_MAILORI","")
		cAssunto     := "KDK-002 - " + OemtoAnsi(STR0008) + " (" + _cTipo + ") - " + STR0009 + _cGuia	//"Guia de terceiros" ### "No. "
		cMensagem    := ""
		aAttach      := ""
		
		For _nI := 1 to Len(_aArq)
			If !Empty(aAttach)
				aAttach += ", "
			Endif
			aAttach += _aArq[_nI]
		Next
		
		_cParametros := ""
		If Empty(cEmail)	; _cParametros += _cCampo 		+ Chr(13) ;Endif
		If Empty(cAccount)	; _cParametros += "MV_KMACNT" 	+ Chr(13) ;Endif
		If Empty(cPass)		; _cParametros += "MV_KMPSW" 	+ Chr(13) ;Endif
		If Empty(cServer)	; _cParametros += "MV_SERVER" 	+ Chr(13) ;Endif
		If Empty(cFrom)		; _cParametros += "MV_MAILORI" 	+ Chr(13) ;Endif
		
		If Empty(_cParametros)
		
			// Conecta a internet, caso esteja configurado no cadastro de discadores
			// Caso nao exista conexao, subtende-se que a conexao sera via speedy
			_lConect := .F.
			If KExDialUp()
				_lConect:= kConect()
			Endif
		
			_lRet := KSendMail(cAccount,cPass,cServer,cFrom,cEmail,cAssunto,"",aAttach,"","",_lJob)
	
			// Se foi realiza a conexao via Dial-up, finaliza a conexao
			If _lConect
				kDisconect(_lJob)
			Endif
		Else
			If _lJob
				KConOut("Error: "+_cParametros)
			Else                              
				Aviso("Error: ",_cParametros,{"OK"})
			EndIf	
		EndIf
	EndIf
EndIf

RestArea(_aAreaPA3)

Return(_lRet)
