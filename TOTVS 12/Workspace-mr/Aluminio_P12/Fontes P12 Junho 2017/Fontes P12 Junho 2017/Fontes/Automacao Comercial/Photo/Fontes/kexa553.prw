#include "rwmake.ch"
#include "tbiconn.ch"
#include "KEXA553.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA553   ºAutor  ³Marcelo L. Hruschka º Data ³  08/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³KEXJ553A - Importacao NF via JOB                            º±±
±±º          ³K553MAIL - Envia NF (TXT) via e-mail                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXA553A  ºAutor  ³Marcelo L. Hruschka º Data ³  08/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³															  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXA553A()

Local _aArqTxt := Directory("\RECEBER\*.TXT")
Local _nI

ProcRegua(Len(_aArqTxt))

For _nI := 1 To Len(_aArqTXT)
    IncProc(OemtoAnsi(STR0001) + _aArqTXT[_nI,1])	//"Importando "
    ImpNf(1,.T.,_aArqTXT[_nI,1])
Next

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXJ553A  ºAutor  ³Marcelo L. Hruschka º Data ³  08/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³KEXJ553A - Importacao NF via JOB                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXJ553A()     

Local _aRet     := RetEmpJob()		//Funcao que busca no INI do Server a empresa e filial
Local _aKEXJ553 := {}

PREPARE ENVIRONMENT EMPRESA _aRet[1] FILIAL _aRet[2] TABLES "SA2","SB1","SD1","SF1","SF4"

KConOut(IIF(cPaisLoc=="SAL",STR0005,STR0002))	//"--> Inicio do JOB de importacao de notas fiscais...."

KJobConnect('KBxEmail("KDK-003",.F.)')

_aKEXJ553 := Directory("\RECEBER\*.TXT")
If Len(_aKEXJ553) > 0
   AEVAL(_aKEXJ553,{|x| ImpNf(1,.T.,x[1]) })
EndIf

	//KBxEmail("KDK-003",.F.)		//Baixa e-mail com o titulo KDK-003 Notas Fiscais
    //_aArqTxt := Directory("\RECEBER\*.TXT")		//Monta lista de arquivos que estao na pasta RECEBER
    //For _nI := 1 To Len(_aArqTXT)
    //	ImpNf(1,.T.,_aArqTXT[_nI,1])		//Executa programa de importacao das Notas Fiscais
    //Next

KConOut(IIF(cPaisLoc=="SAL",STR0006,STR0003))	//"--> Fim do JOB de importacao de notas fiscais..."

RESET ENVIRONMENT

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³K553MAIL  ºAutor  ³Marcelo L. Hruschka º Data ³  08/10/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³K553MAIL - Envia NF (TXT) via e-mail                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function K553MAIL(_cArq,_cDoc,_cSerie)

// Declaracao de variavies
Local _aArea    := GetArea()
Local _aAreaSF2 := SF2->(GetArea())
Local _aAreaSA1 := SA1->(GetArea())
Local _lConect  := .T.
Local _lRet     := .F.
Local cKDir554 := KAjustaDir(SuperGetMV("MV_KDIR554",,""))	//Conteudo do parametro (diretorio)
Local cDirFile := ""										//Diretorio do Arquivo
Local cFile	:= ""											//Arquivo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se preenchido o MV_KDIR554, apenas transfere o arquivo³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cKDir554)

	If !("\" $ _cArq)
		cFile	  := _cArq
		cDirFile := cKDir554 + cFile
	   _cArq 	  := "\ENVIAR\"+_cArq
	Else
		cFile	  := SUBSTR(_cArq,RAT("\",_cArq)+1,LEN(_cArq))
		cDirFile := cKDir554 + cFile
	Endif
		
	//"--> EXP: Copiando arquivo "+_cArq+" para "+cDirFile
	KConOut(STR0008+_cArq+STR0009+cDirFile)
	MontaDir(cKDir554)
	MontaDir("\ENVIADOS\")
		
	If File(cDirFile)
		FErase(cDirFile)
	EndIF
		
	__CopyFile(_cArq,cDirFile)
	__CopyFile(_cArq,"\ENVIADOS\"+cFile)
		
	If File("\ENVIADOS\"+cFile)
		FErase(_cArq)
	EndIf

Else

	// Busca nota exportada, para saber qual e' o fornecedor (filial de transferencia)
	DbSelectArea("SF2")
	DbSetOrder(1)
	If !DbSeek(xFilial("SF2")+_cDoc+_cSerie)
	   RestArea(_aAreaSF2)
	   RestArea(_aAreaSA1)
	   RestArea(_aArea)
	   Return(.F.)
	Endif

	// Busca qual o fornecer, para saber para qual email enviar
	DbSelectArea("SA1") 
	DbSetOrder(1)
	If !DbSeek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA)
	   RestArea(_aAreaSF2)
	   RestArea(_aAreaSA1)
	   RestArea(_aArea)
	   Return(.F.)
	Endif
	
	// Envia e-mail
	cEmail       := AllTrim(SA1->A1_EMAIL)
	cAccount     := GetNewPar("MV_KMACNT","")
	cPass        := GetNewPar("MV_KMPSW","")
	cServer      := GetNewPar("MV_SERVER","")
	cFrom        := GetNewPar("MV_MAILORI","")
	cAssunto     := "KDK-003 - " + OemToAnsi(IIF(cPaisLoc=="SAL",STR0007,STR0004)) + "- " + _cDoc + "/" + _cSerie	//"NF Transferencia "
	cMensagem    := ""
	aAttach      := ""                           
	
	If !("\" $ _cArq)
	   aAttach += "\ENVIAR\"
	Endif
	
	aAttach += _cArq
	
	_cParametros := ""
	If Empty(cEmail)	; _cParametros += "SA1->A1_EMAIL" + Chr(13) ;Endif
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
	
		_lRet := KSendMail(cAccount,cPass,cServer,cFrom,cEmail,cAssunto,"",aAttach,"","",.T.)
		
		// Se foi realiza a conexao via Dial-up, finaliza a conexao
		If _lConect
			kDisconect(.T.)
		Endif
	Else
		KConOut("Error: "+_cParametros)
	Endif
EndIf

RestArea(_aAreaSF2)
RestArea(_aAreaSA1)
RestArea(_aArea)

Return(_lRet)
