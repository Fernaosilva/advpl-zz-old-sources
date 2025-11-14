#INCLUDE "ICEXFUN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APVISIO.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXIsAdmin³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se Usuario e do Grupo de Administrador...         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEXIsAdmin(ExpC1)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 := __cUserID (Codigo de ID do Usuario)               |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   | ExpL1 := .T. ou .F.                                        |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAICE (ICEA110,ICEA200)                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEXIsAdmin(cUser)

Local lReturn := .F.

If cUser == "000000"
	lReturn := .T.
EndIf
Return( lReturn )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXUser   ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna dados do Usuario com base no ID User...            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC2 := ICEXUser(ExpC1,ExpN1) 				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 := __cUserID (Codigo de ID do Usuario).              |±±
±±³          | ExpN1 := Numero do dado a retornar.                        |±±
±±³          | 	  Onde: 1 - Devolve o proprio ID User.                    |±±
±±³          |          2 - Devolve o Login Ex. Administrador.            |±±
±±³          |          3 - Devolve o PSW.                                |±±
±±³          |          4 - Devolve o Nome do Usuario.                    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (ICEA110,ICEA200)                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEXUser(cIdUser,nRet,lComite)
Local cUser := {}

If PCount() <= 2
	lComite := If(PCount() < 3,.F.,lComite)
EndIf	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ nRet == 1 -> Retorna ID User                                 ³ 
//³ nRet == 2 -> Retorna Login                                   ³
//³ nRet == 3 -> Retorna PSW                                     ³
//³ nRet == 4 -> Retorna Nome                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Default nRet := 1
 
PswOrder(1)
If PswSeek(cIdUser)
	cUser := PswRet()[1][nRet]
EndIf

Return( cUser )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXMat    ³Autor  ³ Lucas                ³ Data ³ 15/09/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna Codigo de Matricula do Usuario...                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC2 := ICEXMat(ExpC1,ExpN1) 				              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 := __cUserID (Codigo de ID do Usuario).              |±±
±±³          | ExpN1 := Numero do dado a retornar.                        |±±
±±³          | 	  Onde: 1 - Devolve o proprio ID User.                    |±±
±±³          |          2 - Devolve o Login Ex. Administrador.            |±±
±±³          |          3 - Devolve o PSW.                                |±±
±±³          |          4 - Devolve o Nome do Usuario.                    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (ICEA110,ICEA200)                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEXMat(cUsrLogin)
Local aArea := GetArea()
Local cCodMat := ""

If !Empty(cUsrLogin)
	DbSelectArea("QAA")
	DbSetOrder(6)
	If DbSeek(UPPER(cUsrLogin))
		cCodMat := QAA->QAA_MAT
	EndIf
EndIf
RestArea( aArea )
Return( cCodMat )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXHaGestao ³Autor  ³ Lucas              ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna dados do Usuario com base no ID User...            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEXHaGestao(ExpC1)     				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 := Gestao (IC5_GESTAO) Exemplo: 2-Sarbanes-Oxley     |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (ICEA110,ICEA200)                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEXHaGestao(cGestao)
Local lRet := .T.
//Local nQtdGestao := 0
Local aArea := GetArea()
Local cCodPQ := IC5->IC5_CODPQ

DbSelectArea("IC6")
DbSetOrder(1)
If DbSeek(xFilial("IC6")+cCodPQ)
	lRet := .F.
EndIf

RestArea(aArea)
Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXHaPergs  ³Autor  ³ Lucas              ³ Data ³ 07/12/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se perguntas associadas a Pesquisa/Questionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEXHaPergs(ExpC1)       				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 := Codigo da pesquisa (IC5_CODPQ)                    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (ICEA120,ICEA200)                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEXHaPergs(cCodPQ)
Local lRet := .F.
Local lHaPergs := .F.
Local aArea := GetArea()

DbSelectArea("IC6")
DbSetOrder(1)
If DbSeek(xFilial("IC6")+cCodPQ)
	DbSelectArea("IC9")
	DbSetOrder(1)
	If DbSeek(xFilial("IC9")+IC6->IC6_CODQT)
		lHaPergs := .T.
	EndIf		
EndIf
			  	
If lHaPergs
	lRet := .T.
EndIf

RestArea(aArea)
Return( lRet )
	   	
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXHead   ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao do aHeader para utilização na GetDados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEXHead(ExpC1,ExpN1,ExpC2,ExpC3)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 - Alias do Arquivo                                   |±±
±±³          | ExpL1 - Somente Campo ou Header Completo-SX3               |±±
±±³          | ExpN1 - Numero da Ordem do Indice para Seek.               |±±
±±³          | ExpC2 - Expressao Chave                                    |±±
±±³          | ExpC3 - Objeto (MarkBrowse ou ListBox).                    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/ICEA200                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICExHead(cAlias,lOnlyCpo,cObjeto)

Local cHead  := "aHead"+cAlias   	// Nome do aHeader
Local aAlter := {}
Local nX := 0         
Local nC := 0
Local nIcePer := VAL(GETMV("MV_QICEMEP",.F.,"5"))

lOnlyCpo := If(PCount()>1,lOnlyCpo,.F.)
cObjeto  := If(PCount()>2,cObJeto,"")

DbSelectArea("SX3")
DbSetOrder(1)
MsSeek(cAlias)

If cAlias == "ICI"
	If IC5->IC5_GESTAO == "1"
		aAlter := { "ICI_ITEM","ICI_DESC","ICI_TIPO","ICI_VALOR","ICI_DESALT","ICI_PESO","ICI_PB","ICI_IMPACT" }
	ElseIf IC5->IC5_GESTAO == "2"
		aAlter := { "ICI_ITEM","ICI_DESC","ICI_TIPO","ICI_PB","ICI_IMPACT" }
	EndIf
ElseIf cAlias == "ICJ"
	aAlter := { "ICJ_ITEM","ICJ_DESC","ICJ_TIPO","ICJ_PROBAB","ICJ_FUNCAO","ICJ_SUBST","ICJ_PROFUN","ICJ_EXTENS",;
	            "ICJ_IMPACT","ICJ_PB","ICJ_ER","ICJ_MAGUIN","ICJ_DANOS","ICJ_PE"}
ElseIf cAlias == "ICK"
	aAlter := { "ICK_ITEM","ICK_DESC","ICK_TIPO","ICK_PROBAB","ICK_GC","ICK_EXPOSIC","ICK_PB","ICK_CONS","ICK_ER",;
	            "ICK_IMPACT","ICK_IMPVUL" }
ElseIf cAlias == "ICL"
    nC:=nIcePer
	
	AAdd(aAlter, "ICL_ITEM")
	AAdd(aAlter, "ICL_DESC")
	AAdd(aAlter, "ICL_TIPO")
	For nX := 1 to 99
		If ICL->(FieldPos("ICL_FATO"+strzero(nX,2))) > 0
			If nC > 0
				AAdd(aAlter, "ICL_FATO"+strzero(nX,2))
				nC --
			EndiF			
		Else
			nX := 99
		EndIf
	Next nX
	AAdd(aAlter, "ICL_DESVIO")
	AAdd(aAlter, "ICL_COEVAR")
	AAdd(aAlter, "ICL_MEDIA")
	AAdd(aAlter, "ICL_PROBAB")
	AAdd(aAlter, "ICL_IMPACT")
EndIf
	
If ExistBlock("ICEHEAD")
	aAlter := ExecBlock("ICEHEAD",.F.,.F.,{aAlias})
EndIf

If cObjeto == "oMark"
	Aadd(&(cHead),"  ")
EndIf			
	
While 	(!Eof()) 				.And. ;
		(X3_ARQUIVO == cAlias)
	
	If 	X3USO(X3_USADO) .And. ;
		cNivel >= X3_NIVEL 
		
		If Len(aAlter) > 0
		
			If Ascan(aAlter,AllTrim(X3_CAMPO)) > 0 

				If ! lOnlyCpo
					Aadd(&(cHead),{Trim(X3_TITULO)	,;
				    	          AllTrim(X3_CAMPO)	,;
								  X3_PICTURE		,;
								  X3_TAMANHO		,;
								  X3_DECIMAL		,;
								  X3_VALID			,;
								  X3_USADO			,;
								  X3_TIPO			,;
								  X3_ARQUIVO		,;
								  X3_CONTEXT} )
				Else
					Aadd(&(cHead),AllTrim(X3_CAMPO))		
				EndIf
			EndIf					  
		Else
			If ! lOnlyCpo
				Aadd(&(cHead),{Trim(X3_TITULO)	,;
				              AllTrim(X3_CAMPO)	,;
							  X3_PICTURE		,;
							  X3_TAMANHO		,;
							  X3_DECIMAL		,;
							  X3_VALID			,;
							  X3_USADO			,;
							  X3_TIPO			,;
							  X3_ARQUIVO		,;
							  X3_CONTEXT} )
			Else
				Aadd(&(cHead),AllTrim(X3_CAMPO))		
			EndIf				  
		EndIf				
	EndIf

	SX3 -> ( DbSkip() )
End

Return(&(cHead))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXFld    ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Criacao do aHeader para utilização na GetDados             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEXHead(ExpC1,ExpN1,ExpC2,ExpC3)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 - Alias do Arquivo                                   |±±
±±³          | ExpL1 - Somente Campo ou Header Completo-SX3               |±±
±±³          | ExpN1 - Numero da Ordem do Indice para Seek.               |±±
±±³          | ExpC2 - Expressao Chave                                    |±±
±±³          | ExpC3 - Objeto (MarkBrowse ou ListBox).                    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/ICEA200                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICExFld(cAlias,lOnlyCpo,cObjeto,dData,aSize)

Local cFld   := "aFld"+cAlias   	// Nome do aHeader
Local aAlter := {}
Local nX := 0     
Local nC := 0  
Local nIcePer := VAL(GETMV("MV_QICEMEP",.F.,"5"))   
                                                    
Default aSize := {}
Default dData := dDataBase

lOnlyCpo := If(PCount()>1,lOnlyCpo,.F.)
cObjeto  := If(PCount()>2,cObJeto,"")

If cAlias == "ICI"
	If IC5->IC5_GESTAO == "1"
		aAlter := { "ICI_ITEM","ICI_DESC","ICI_TIPO","ICI_VALOR","ICI_DESALT","ICI_PESO","ICI_PB","ICI_IMPACT" }
	ElseIf IC5->IC5_GESTAO == "2"
		aAlter := { "ICI_ITEM","ICI_DESC","ICI_TIPO","ICI_PB","ICI_IMPACT" }
	EndIf
ElseIf cAlias == "ICJ"
	aAlter := { "ICJ_ITEM","ICJ_DESC","ICJ_TIPO","ICJ_PROBAB","ICJ_FUNCAO","ICJ_SUBST","ICJ_PROFUN","ICJ_EXTENS",;
	            "ICJ_IMPACT","ICJ_PB","ICJ_ER","ICJ_MAGUIN","ICJ_DANOS","ICJ_PE"}
ElseIf cAlias == "ICK"
	aAlter := { "ICK_ITEM","ICK_DESC","ICK_TIPO","ICK_PROBAB","ICK_GC","ICK_EXPOSIC","ICK_PB","ICK_CONS","ICK_ER",;
	            "ICK_IMPACT","ICK_IMPVUL" }
ElseIf cAlias == "ICL"
    nC:=nIcePer
	AAdd(aSize,05)
	AAdd(aAlter, "ICL_ITEM")   
	AAdd(aSize,32)
	AAdd(aAlter, "ICL_DESC")
	AAdd(aSize,90)
	AAdd(aAlter, "ICL_TIPO")
	AAdd(aSize,15)
	For nX := 1 to 99
		If ICL->(FieldPos("ICL_FATO"+strzero(nX,2))) > 0
			If nC > 0
				AAdd(aAlter, "ICL_FATO"+strzero(nX,2))
				AAdd(aSize,30)
				nC --
			EndiF
		Else
			nX := 99
		EndIf
	Next nX
	AAdd(aAlter, "ICL_DESVIO")
	AAdd(aSize,30)
	AAdd(aAlter, "ICL_COEVAR")
	AAdd(aSize,20)
	AAdd(aAlter, "ICL_MEDIA")
	AAdd(aSize,30)
	AAdd(aAlter, "ICL_PROBAB")
	AAdd(aSize,32)
	AAdd(aAlter, "ICL_IMPACT")
	AAdd(aSize,25)
EndIf

If ExistBlock("ICEHEAD")
	aAlter := ExecBlock("ICEHEAD",.F.,.F.,{aAlias})
EndIf

DbSelectArea("SX3")
DbSetOrder(1)
MsSeek(cAlias)

If cObjeto == "oMark"
	Aadd(&(cFld),"  ")
EndIf			

nX := nIcePer	
While 	(!Eof()) 				.And. ;
		(X3_ARQUIVO == cAlias)
	
	If 	X3USO(X3_USADO) .And. ;
		cNivel >= X3_NIVEL
		
		If Len(aAlter) > 0
		
			If Ascan(aAlter,AllTrim(X3_CAMPO)) > 0 
				IF "ICL_FATO" $ X3_CAMPO
					If val(SubStr(X3_CAMPO,9,2)) <= nX
						Aadd(&(cFld),STR0156+" "+STRZERO(val(StrZero(Year(dData),4))-Val(SubStr(X3_CAMPO,9,2)),4))
					EndIf
				Else							
					Aadd(&(cFld),AllTrim(X3_TITULO))
				EndIf
			EndIf	
		Else
			Aadd(&(cFld),AllTrim(X3_TITULO))
		EndIf						  
	EndIf

	SX3 -> ( DbSkip() )
End
Return(&(cFld))


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICExCols   ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICExCols(cAlias,nOpc)

Local nCntFor	:= 0    		 	// Contador de Laço do For
Local cCampo 	:= ""  			 	// Auxiliar para criacao das colunas do aCols
Local nUsado    := 0             	// Qtde de campos da tabela
Local cSeek     := ""            	// Variavel para controle de localizacao nas tabelas
Local cWhile    := ""            	// Variavel para controle do laco de restauracao de dados
Local cCpoAut   := ""            	// Nome do campo com calculo automatico
Local cHead     := "aHead"+cAlias  	// Nome do aHeader
Local cCols     := "aCols"+cAlias  	// Nome do aCols
Local nInd		:= 0 
	
// Qtde de Campos Utilizados na Tabela
nUsado := Len(&(cHead))

If cAlias == "ICA"
   cCpoAut := "ICA_CODALT"
Else
   cCpoAut := "ICB_CODCOL"
EndIf

If nOpc == 3
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ INCLUSAO                                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&(cCols) := {}
	Aadd(&(cCols),Array(nUsado+1))
	For nCntFor:=1 to nUsado
		If !Empty(cCpoAut) .And. AllTrim(&(cHead)[nCntFor][2]) == cCpoAut
			&(cCols)[1][nCntFor] := '01'
		Else
			&(cCols)[1][nCntFor] := Criavar(&(cHead)[nCntFor][2])
		EndIf
	Next nCntFor
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atribui .F. para a coluna que determina se alinha do aCols esta deletada ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	&(cCols)[1][nUsado+1] := .F.
	
Else
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VISUALIZACAO, ALTERACAO E EXCLUSAO                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSeek  := xFilial(cAlias) + M->IC9_CODQT + M->IC9_CODQST
	
	DbSelectArea(cAlias)
	DbSetOrder(1)
	If DbSeek(cSeek)
		
		If cAlias == "ICA"
			cWhile := "ICA->ICA_FILIAL + ICA->ICA_CODQT + ICA->ICA_CODQST"
		Else
			cWhile := "ICB->ICB_FILIAL + ICB->ICB_CODQT + ICB->ICB_CODQST"
		EndIf
		
		While &(cWhile) == cSeek
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Funcao para carregar os dados na aCols                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Aadd(&(cCols),Array(nUsado+1))
			For nInd:=1 To nUsado
				cCampo := Alltrim(&(cHead)[nInd,2])
				If &(cHead)[nInd,10] # "V"
					&(cCols)[Len(&(cCols))][nInd] := FieldGet(FieldPos(cCampo))
				Else
					&(cCols)[Len(&(cCols))][nInd] := CriaVar(cCampo)
				EndIf
			Next nInd
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atribui .F. p/ a coluna que determina se a linha do aCols esta deletada.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			&(cCols)[Len(&(cCols))][nUsado + 1] := .F.
			
			DbSelectArea(cAlias)
			DbSkip()
		End
		
	EndIf
	
EndIf
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICExBrw    ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o Browse de trabalho                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICExBrw(ExpC1,ExpN1,ExpC1)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 - Alias do Arquivo                                   |±±
±±³          | ExpN1 - Numero da Ordem do Indice para Seek.               |±±
±±³          | ExpC2 - Expressao Chave                                    |±±
±±³          | ExpC3 - Objeto (MarkBrowse ou ListBox).                    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA200/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICExBrw(cAlias,nOrder,cWhile,cSeek,cObjeto,lOnlyCpo)

Local aArea     := GetArea()
Local nCntFor	:= 0    		 	// Contador de Laço do For
Local cCampo 	:= ""  			 	// Auxiliar para criacao das colunas do aCols
Local nUsado    := 0             	// Qtde de campos da tabela
Local cCpoAut   := ""            	// Nome do campo com calculo automatico
Local cHead     := "aHead"+cAlias  	// Nome do aHeader
Local cCols     := "aCols"+cAlias  	// Nome do aCols
Local nInd		:= 0                 

lOnlyCpo := If(PCount()>5,lOnlyCpo,.F.)
cObjeto  := If(PCount()>4,cObjeto,"")
	
nUsado := Len(&(cHead))

DbSelectArea(cAlias)
DbSetOrder(nOrder)
If DbSeek(cSeek)
	
	While !Eof() .AND. &(cWhile) == cSeek
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para carregar os dados na aCols                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		AADD(&(cCols),Array(nUsado+If(!lOnlyCpo,1,0)))
		If cObjeto == "oMark"
			&(cCols)[Len(&(cCols))][1] := -1
			If cCols == "aColsICI"
				If !Empty(ICI->ICI_PB) .and. !Empty(ICI->ICI_IMPACT)
					&(cCols)[Len(&(cCols))][1] := 1
				EndIf
			Elseif cCols == "aColsICJ"
				If !Empty(ICJ->ICJ_PB) .and. !Empty(ICJ->ICJ_IMPACT)
					&(cCols)[Len(&(cCols))][1] := 1
				EndIf
			Elseif cCols == "aColsICK"
				If !Empty(ICK->ICK_PB) .and. !Empty(ICK->ICK_IMPACT)
					&(cCols)[Len(&(cCols))][1] := 1
				EndIf
			Elseif cCols == "aColsICL"
				If !Empty(ICL->ICL_IMPACT)
					&(cCols)[Len(&(cCols))][1] := 1
				EndIf					
			EndIf				
		EndIf			
		For nInd:=1 To nUsado
			If ! lOnlyCpo 
				cCampo := Alltrim(&(cHead)[nInd,2])
				If !Empty(cCampo)
					If &(cHead)[nInd,10] # "V"
						&(cCols)[Len(&(cCols))][nInd] := FieldGet(FieldPos(cCampo))
					Else
						&(cCols)[Len(&(cCols))][nInd] := CriaVar(cCampo)
					EndIf
				EndIf	
			Else
				cCampo := Alltrim(&(cHead)[nInd])
				If !Empty(cCampo)
					&(cCols)[Len(&(cCols))][nInd] := FieldGet(FieldPos(cCampo))
				EndIf	
			EndIf
		Next nInd
			
		DbSelectArea(cAlias)
		DbSkip()
	End
		
EndIf
RestArea(aArea)
Return(&(cCols))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXPATH   ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Chamada da tela de Diretorios, usado no SX3                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GRPXPATH()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGPR                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICExPath()

Local cArquivo := ""
Local cType    := ""
Local cUnidade := ""
Local cCampo   := ReadVar()

cType  := STR0003 //"Arquivos Doc       (*.DOC)     | *.DOC | "
cType  += STR0004 //"Arquivos Texto     (*.TXT)     | *.TXT | "
cType  += STR0005 //"Planilhas          (*.XLS)     | *.XLS | "
cType  += STR0006 //"Todos os Arquivos  (*.*)       | *.* |   "

cArquivo := cGetFile (cType,OemToAnsi(STR0001),1,cUnidade,.T.,GETF_LOCALFLOPPY+GETF_LOCALHARD+GETF_NETWORKDRIVE) //Selecione o Anexo
cArquivo := alltrim(cArquivo)

if !empty(cArquivo) .and. file(cArquivo) 
    &(cCampo) := cArquivo
else
    MsgStop(OemToAnsi(STR0002) ) // "Arquivo não encontrado"
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXFILE   ³Autor  ³ Lucas                ³ Data ³ 20/10/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se o arquivo existe, usado no SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEXFILE()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICExFile()

Local lRet     := .T.
Local cCampArq := Readvar()  

// Se o campo não estiver em braco e não for nulo
If !Empty(Alltrim(&(cCampArq))) .And. &(cCampArq) <> NIL 
   // Verifico a existência do Arquivo
   If !File(&(cCampArq)) 
      MsgStop(OemToAnsi(STR0002) ) // "Arquivo não encontrado"
      lRet := .F.
   EndIf    
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICExVldOpc ³Autora ³ Lucas                ³ Data ³ 18/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica se existem respostas para este questionário       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExVldOpc(ExpN1,ExpN2)                                    ³±±
±±³          | ExpN1 - Op´cao do aRotina                                  ³±±
±±³          | ExpC2 - Codigo do Questionário                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA100/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICExVldOpc(nOpc,cCodQt,cCodPq)

Local aArea		:= GetArea() 	// Area de Trabalho
Local lRet		:= .T. 			// Retorno da Função

Default cCodPq 	:= ""           // Codigo da Pesquisa
Default cCodQt 	:= ""           // Código do Questionário


// A partir do momento que tivermos respostas cadastradas, estariamos bloqueando as
// operacoes de INCLUSAO, ALTERACAO, EXCLUSAO

If nOpc == 3 .Or. nOpc ==4 .Or. nOpc ==5

	If Empty(cCodPq)
	   DbSelectArea("IC6")
 	   DbSetOrder(3) // FILIAL - QUESTIONARIO
	   If DbSeek( xFilial("IC6") + cCodQt )
	      cCodPq := IC6->IC6_CODPQ
	   EndIf
	EndIf
	
	// Verificando a Existência de Respostas
	DbSelectArea("ICC")
	DbSetOrder(2) // FILIAL - PESQUISA - IDENTIFICACAO DO PESQUISADO
	If DbSeek( xFilial("ICC") + cCodPq )
		DbSelectArea("ICD")
		DbSetOrder(1) // FILIAL - PESQPQ
		If DbSeek( xFilial("ICD") + ICC->ICC_RESPPQ )
		   MsgAlert(STR0007) // "Já existem respostas relacionadas a pesquisa em questão, impossível modificá-la!"
		   lRet := .F.
		EndIf
	Else
  	   // Vou verificar se a Pesquisa está Ativa 
	   DbSelectArea("IC5")
	   DbSetOrder(1)
  	   If DbSeek( xFilial("IC5") + cCodPq )
  	      If IC5->IC5_STATUS == "1"  // Se a pesquisa estiver Ativa
			 MsgStop(STR0008+chr(13)+chr(10)+; // "A pesquisa em questão encontra-se ativa, porém sem respostas."
			 		 STR0009) 				   // "Faça a desativação da mesma antes de prosseguir a operação." 
			 lRet := .F.
  	      Endif
  	   Endif   
	Endif
	
EndIf

// Restaurando Área de Trabalho Anterior
If Len(aArea)>0      
   RestArea(aArea)   
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICExCols   ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICExMatriz(cAlias,cMatQT)

Local nCntFor	:= 0    		 	// Contador de Laço do For
Local cCampo 	:= ""  			 	// Auxiliar para criacao das colunas do aCols
Local nUsado    := 0             	// Qtde de campos da tabela
Local cSeek     := ""            	// Variavel para controle de localizacao nas tabelas
Local cWhile    := ""            	// Variavel para controle do laco de restauracao de dados
Local cCpoAut   := ""            	// Nome do campo com calculo automatico
Local cHead     := "aHead"+cAlias  	// Nome do aHeader
Local cCols     := "aCols"+cAlias  	// Nome do aCols
Local nInd		:= 0 
	
// Qtde de Campos Utilizados na Tabela
nUsado := Len(&(cHead))

If cAlias == "ICA"
   cCpoAut := "ICA_CODALT"
ElseIf cAlias == "ICB"
   cCpoAut := "ICB_CODCOL"  
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posicionamento no 1o. registro.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSeek  := xFilial(cAlias) + cMatQT 	//+ cCodQst
	
DbSelectArea(cAlias)
If cAlias == "IC9"
	DbSetOrder(8)	// MATRIZ + CODIGO DA QUESTAO
Else
	DbSetOrder(5)	// MATRIZ + CODIGO DA QUESTAO
EndIf		
If DbSeek(cSeek)
	
	If cAlias == "IC9"
		cWhile := "IC9->IC9_FILIAL + IC9->IC9_MATQT"	// + IC9->IC9_CODQST"
	ElseIf cAlias == "ICA"
		cWhile := "ICA->ICA_FILIAL + ICA->ICA_MATQT"	// + ICA->ICA_CODQST"
	ElseIf cAlias == "ICB"
		cWhile := "ICB->ICB_FILIAL + ICB->ICB_MATQT"	// + ICB->ICB_CODQST"
	EndIf
		
	While &(cWhile) == cSeek
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Funcao para carregar os dados na aCols                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Aadd(&(cCols),Array(nUsado+1))
		For nInd:=1 To nUsado
			cCampo := Alltrim(&(cHead)[nInd,1])
			&(cCols)[Len(&(cCols))][nInd] := FieldGet(FieldPos(cCampo))
		Next nInd
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atribui .F. p/ a coluna que determina se a linha do aCols esta deletada.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		&(cCols)[Len(&(cCols))][nUsado + 1] := .F.
			
		DbSelectArea(cAlias)
		DbSkip()
	End
			
EndIf
Return( &(cCols) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MultiCheckBox³Autor  ³ Lucas              ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MultiCheckBox(aPergs,nPerg,aCheckBox,oCheckBox,oFolder)
Local nC   := 0
Local aLin := { 21, 32, 43, 54, 65, 74 }
Local nLen := 0

If Len(aCheckBox[nPerg][3]) == 6

	@ aLin[1],005	CHECKBOX aCheckBox[nPerg][1][1] VAR aCheckBox[nPerg][2][1] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][1];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,1)) FONT oDlg:oFont WHEN .T.
				
	@ aLin[2],005	CHECKBOX aCheckBox[nPerg][1][2]	VAR aCheckBox[nPerg][2][2] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][2];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,2)) FONT oDlg:oFont WHEN .T.

	@ aLin[3],005	CHECKBOX aCheckBox[nPerg][1][3]	VAR aCheckBox[nPerg][2][3] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][3];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,3)) FONT oDlg:oFont WHEN .T.
			
	@ aLin[4],005	CHECKBOX aCheckBox[nPerg][1][4]	VAR aCheckBox[nPerg][2][4] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][4];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,4)) FONT oDlg:oFont WHEN .T.

	@ aLin[5],005	CHECKBOX aCheckBox[nPerg][1][5]	VAR aCheckBox[nPerg][2][5] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][5];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,5)) FONT oDlg:oFont WHEN .T.

	@ aLin[6],005	CHECKBOX aCheckBox[nPerg][1][6]	VAR aCheckBox[nPerg][2][6] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][6];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,6)) FONT oDlg:oFont WHEN .T.

ElseIf Len(aCheckBox[nPerg][3]) == 5

	@ aLin[1],005	CHECKBOX aCheckBox[nPerg][1][1] VAR aCheckBox[nPerg][2][1] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][1];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,1)) FONT oDlg:oFont WHEN .T.
				
	@ aLin[2],005	CHECKBOX aCheckBox[nPerg][1][2]	 VAR aCheckBox[nPerg][2][2] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][2];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,2)) FONT oDlg:oFont WHEN .T.

	@ aLin[3],005	CHECKBOX aCheckBox[nPerg][1][3] VAR aCheckBox[nPerg][2][3] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][3];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,3)) FONT oDlg:oFont WHEN .T.
			
	@ aLin[4],005	CHECKBOX aCheckBox[nPerg][1][4]	 VAR aCheckBox[nPerg][2][4] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][4];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,4)) FONT oDlg:oFont WHEN .T.

	@ aLin[5],005	CHECKBOX aCheckBox[nPerg][1][5] VAR aCheckBox[nPerg][2][5] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][5];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,5)) FONT oDlg:oFont WHEN .T.

ElseIf Len(aCheckBox[nPerg][3]) == 4

	@ aLin[1],005	CHECKBOX aCheckBox[nPerg][1][1]	 VAR aCheckBox[nPerg][2][1] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][1];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,1)) FONT oDlg:oFont WHEN .T.
				
	@ aLin[2],005	CHECKBOX aCheckBox[nPerg][1][2] VAR aCheckBox[nPerg][2][2] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][2];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,2)) FONT oDlg:oFont WHEN .T.

	@ aLin[3],005	CHECKBOX aCheckBox[nPerg][1][3] VAR aCheckBox[nPerg][2][3] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][3];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,3)) FONT oDlg:oFont WHEN .T.

	@ aLin[4],005	CHECKBOX aCheckBox[nPerg][1][4] VAR aCheckBox[nPerg][2][4] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][4];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,4)) FONT oDlg:oFont WHEN .T.

ElseIf Len(aCheckBox[nPerg][3]) == 3

	@ aLin[1],005	CHECKBOX aCheckBox[nPerg][1][1] VAR aCheckBox[nPerg][2][1] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][1];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,1)) FONT oDlg:oFont WHEN .T.
				
	@ aLin[2],005	CHECKBOX aCheckBox[nPerg][1][2] VAR aCheckBox[nPerg][2][2] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][2];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,2)) FONT oDlg:oFont WHEN .T.

	@ aLin[3],005	CHECKBOX aCheckBox[nPerg][1][3] VAR aCheckBox[nPerg][2][3] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][3];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,3)) FONT oDlg:oFont WHEN .T.

ElseIf Len(aCheckBox[nPerg][3]) == 2

	@ aLin[1],005	CHECKBOX aCheckBox[nPerg][1][1] VAR aCheckBox[nPerg][2][1] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][1];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,1)) FONT oDlg:oFont WHEN .T.
				
	@ aLin[2],005	CHECKBOX aCheckBox[nPerg][1][2] VAR aCheckBox[nPerg][2][2] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][2];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,2)) FONT oDlg:oFont WHEN .T.

Else

	@ aLin[1],005	CHECKBOX aCheckBox[nPerg][1][1] VAR aCheckBox[nPerg][2][1] SIZE ICEA120Len(aCheckBox,nPerg),12 PROMPT aCheckBox[nPerg][3][1];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (CheckOK(aCheckBox,aPergs,nPerg,1)) FONT oDlg:oFont WHEN .T.

EndIf				
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MultiComboBox³Autor  ³ Lucas              ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MultiComboBox(aPergs,nPerg,aComboLin,oComboLin,oFolder)
Local nC   := 0
Local nLin := 10

If Len(aComboLin[nPerg][3]) == 6

	@ nLin+14,005 SAY aComboLin[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+12,180 COMBOBOX aComboLin[nPerg][1][1] VAR aComboLin[nPerg][2][1] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,1) WHEN .T.

	@ nLin+26,005 SAY aComboLin[nPerg][3][2] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+24,180 COMBOBOX aComboLin[nPerg][1][2] VAR aComboLin[nPerg][2][2] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,2) WHEN .T.

	@ nLin+38,005 SAY aComboLin[nPerg][3][3] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+36,180 COMBOBOX aComboLin[nPerg][1][3] VAR aComboLin[nPerg][2][3] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,3) WHEN .T.

	@ nLin+50,005 SAY aComboLin[nPerg][3][4] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+48,180 COMBOBOX aComboLin[nPerg][1][4] VAR aComboLin[nPerg][2][4] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,4) WHEN .T.

	@ nLin+62,005 SAY aComboLin[nPerg][3][5] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+60,180 COMBOBOX aComboLin[nPerg][1][5] VAR aComboLin[nPerg][2][5] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,5) WHEN .T.

	@ nLin+74,005 SAY aComboLin[nPerg][3][6] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+72,180 COMBOBOX aComboLin[nPerg][1][6] VAR aComboLin[nPerg][2][6] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,6) WHEN .T.

ElseIf Len(aComboLin[nPerg][3]) == 5

	@ nLin+14,005 SAY aComboLin[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+12,180 COMBOBOX aComboLin[nPerg][1][1] VAR aComboLin[nPerg][2][1] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,1) WHEN .T.

	@ nLin+26,005 SAY aComboLin[nPerg][3][2] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+24,180 COMBOBOX aComboLin[nPerg][1][2] VAR aComboLin[nPerg][2][2] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,2) WHEN .T.

	@ nLin+38,005 SAY aComboLin[nPerg][3][3] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+36,180 COMBOBOX aComboLin[nPerg][1][3] VAR aComboLin[nPerg][2][3] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,3) WHEN .T.

	@ nLin+50,005 SAY aComboLin[nPerg][3][4] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+48,180 COMBOBOX aComboLin[nPerg][1][4] VAR aComboLin[nPerg][2][4] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,4) WHEN .T.

	@ nLin+62,005 SAY aComboLin[nPerg][3][5] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+60,180 COMBOBOX aComboLin[nPerg][1][5] VAR aComboLin[nPerg][2][5] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,5) WHEN .T.

ElseIf Len(aComboLin[nPerg][3]) == 4

	@ nLin+14,005 SAY aComboLin[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+12,180 COMBOBOX aComboLin[nPerg][1][1] VAR aComboLin[nPerg][2][1] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,1) WHEN .T.

	@ nLin+26,005 SAY aComboLin[nPerg][3][2] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+24,180 COMBOBOX aComboLin[nPerg][1][2] VAR aComboLin[nPerg][2][2] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,2) WHEN .T.

	@ nLin+38,005 SAY aComboLin[nPerg][3][3] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+36,180 COMBOBOX aComboLin[nPerg][1][3] VAR aComboLin[nPerg][2][3] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,3) WHEN .T.

	@ nLin+50,005 SAY aComboLin[nPerg][3][4] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+48,180 COMBOBOX aComboLin[nPerg][1][4] VAR aComboLin[nPerg][2][4] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,4) WHEN .T.

ElseIf Len(aComboLin[nPerg][3]) == 3

	@ nLin+14,005 SAY aComboLin[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+12,180 COMBOBOX aComboLin[nPerg][1][1] VAR aComboLin[nPerg][2][1] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,1) WHEN .T.;
							VALID MComboOk(aComboLin,nPerg,1)
							
	@ nLin+26,005 SAY aComboLin[nPerg][3][2] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+24,180 COMBOBOX aComboLin[nPerg][1][2] VAR aComboLin[nPerg][2][2] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,2) WHEN .T.;
							VALID MComboOk(aComboLin,nPerg,2)
							
	@ nLin+38,005 SAY aComboLin[nPerg][3][3] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+36,180 COMBOBOX aComboLin[nPerg][1][3] VAR aComboLin[nPerg][2][3] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,3) WHEN .T.;
							VALID MComboOk(aComboLin,nPerg,3)
							
ElseIf Len(aComboLin[nPerg][3]) == 2

	@ nLin+14,005 SAY aComboLin[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+12,180 COMBOBOX aComboLin[nPerg][1][1] VAR aComboLin[nPerg][2][1] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,1) WHEN .T.
                            
	@ nLin+26,005 SAY aComboLin[nPerg][3][2] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+24,180 COMBOBOX aComboLin[nPerg][1][2] VAR aComboLin[nPerg][2][2] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,2) WHEN .T.
Else

	@ nLin+14,005 SAY aComboLin[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 80,09
	@ nLin+12,180 COMBOBOX aComboLin[nPerg][1][1] VAR aComboLin[nPerg][2][1] ITEMS aComboLin[nPerg][4];
							SIZE 71, 50 OF oFolder:aDialogs[1] PIXEL ON CHANGE MComboOk(aComboLin,nPerg,1) WHEN .T.
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³MultiRadioBox ³Autor  ³ Lucas             ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MultiRadioBox(aPergs,nPerg,aRadioCol,oRadioCol,oFolder)
Local nC   := 0
Local nLin := 20
Local nCol := 80
Local aCol := {115,155,195,235,275}
Local aLen := {0,0,0,0,0}

Local nColunas := Len(aRadioCol[nPerg][3])
Local nLinhas  := Len(aRadioCol[nPerg][4])

If nLinhas == 0 .OR. nColunas == 0
	HELP("",1,"ICEA120_01")	//Perguntas Inconsitente...
	Return
EndIf
	
If nColunas == 5
	aLen[1] := Len(Alltrim(aRadioCol[nPerg][3][1]))/2
	aLen[2] := Len(Alltrim(aRadioCol[nPerg][3][2]))/2
	aLen[3] := Len(Alltrim(aRadioCol[nPerg][3][3]))/2
	aLen[4] := Len(Alltrim(aRadioCol[nPerg][3][4]))/2
	aLen[5] := Len(Alltrim(aRadioCol[nPerg][3][5]))/2

	@ nLin,aCol[1]-aLen[1]	SAY aRadioCol[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,aCol[2]-aLen[2]  SAY aRadioCol[nPerg][3][2] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,aCol[3]-aLen[3]	SAY aRadioCol[nPerg][3][3] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,aCol[4]-aLen[4]  SAY aRadioCol[nPerg][3][4] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,aCol[5]-aLen[5]  SAY aRadioCol[nPerg][3][5] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
ElseIf nColunas == 4
	@ nLin,nCol+35  SAY aRadioCol[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,nCol+70  SAY aRadioCol[nPerg][3][2] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,nCol+105 SAY aRadioCol[nPerg][3][3] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,nCol+140 SAY aRadioCol[nPerg][3][4] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
ElseIf nColunas == 3
	@ nLin,nCol+35  SAY aRadioCol[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,nCol+70  SAY aRadioCol[nPerg][3][2] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,nCol+105 SAY aRadioCol[nPerg][3][3] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
ElseIf nColunas == 2
	@ nLin,nCol+35  SAY aRadioCol[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
	@ nLin,nCol+70  SAY aRadioCol[nPerg][3][2] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
ElseIf nColunas == 1
	@ nLin,nCol+35  SAY aRadioCol[nPerg][3][1] OF oFolder:aDialogs[1] PIXEL SIZE 50,10	
EndIf

If nLinhas == 5
	@ nLin+10,005 SAY aRadioCol[nPerg][4][1] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+20,005 SAY aRadioCol[nPerg][4][2] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+30,005 SAY aRadioCol[nPerg][4][3] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+40,005 SAY aRadioCol[nPerg][4][4] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+50,005 SAY aRadioCol[nPerg][4][5] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
EndIf

If nLinhas == 4
	@ nLin+10,005 SAY aRadioCol[nPerg][4][1] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+20,005 SAY aRadioCol[nPerg][4][2] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+30,005 SAY aRadioCol[nPerg][4][3] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+40,005 SAY aRadioCol[nPerg][4][4] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
EndIf

If nLinhas == 3
	@ nLin+10,005 SAY aRadioCol[nPerg][4][1] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+20,005 SAY aRadioCol[nPerg][4][2] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+30,005 SAY aRadioCol[nPerg][4][3] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
EndIf

If nLinhas == 2
	@ nLin+10,005 SAY aRadioCol[nPerg][4][1] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
	@ nLin+20,005 SAY aRadioCol[nPerg][4][2] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
EndIf

If nLinhas == 1
	@ nLin+10,005 SAY aRadioCol[nPerg][4][1] OF oFolder:aDialogs[1] PIXEL SIZE 90,10
EndIf

If nColunas == 5
	If nLinhas == 5        
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)

			@ nLin+10,280 RADIO aRadioCol[nPerg][1][5] VAR aRadioCol[nPerg][2][5] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,5),aRadioCol[nPerg][1][5]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][5]:hWnd)
	ElseIf nLinhas == 4
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)

			@ nLin+10,280 RADIO aRadioCol[nPerg][1][5] VAR aRadioCol[nPerg][2][5] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,5),aRadioCol[nPerg][1][5]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][5]:hWnd)

	ElseIf nLinhas == 3
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)
							
			@ nLin+10,280 RADIO aRadioCol[nPerg][1][5] VAR aRadioCol[nPerg][2][5] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,5),aRadioCol[nPerg][1][5]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][5]:hWnd)
							
	ElseIf nLinhas == 2
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)

			@ nLin+10,280 RADIO aRadioCol[nPerg][1][5] VAR aRadioCol[nPerg][2][5] DESIGN SIZE 30,10 ;		
						  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,5),aRadioCol[nPerg][1][5]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][5]:hWnd)
	Else
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)

			@ nLin+10,280 RADIO aRadioCol[nPerg][1][5] VAR aRadioCol[nPerg][2][5] DESIGN SIZE 30,10 ;		
						  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,5),aRadioCol[nPerg][1][5]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][5]:hWnd)
	EndIf
ElseIf nColunas == 4
	
	If nLinhas == 5        
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)

	ElseIf nLinhas == 4
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)

	ElseIf nLinhas == 3
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)

	ElseIf nLinhas == 2
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)
	Else
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)

			@ nLin+10,240 RADIO aRadioCol[nPerg][1][4] VAR aRadioCol[nPerg][2][4] DESIGN SIZE 30,10 ;		
						  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,4),aRadioCol[nPerg][1][4]:Refresh(.F.))  
							SetFocus(aRadioCol[nPerg][1][4]:hWnd)
	EndIf

ElseIf nColunas == 3
	
	If nLinhas == 5        
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)
	ElseIf nLinhas == 4
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)
	ElseIf nLinhas == 3
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)
	ElseIf nLinhas == 2
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)
	Else
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)

			@ nLin+10,200 RADIO aRadioCol[nPerg][1][3] VAR aRadioCol[nPerg][2][3] DESIGN SIZE 30,10 ;		
						  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
						  	ON CHANGE (MRadioOk(aRadioCol,nPerg,3),aRadioCol[nPerg][1][3]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][3]:hWnd)
	EndIf

ElseIf nColunas == 2
	
	If nLinhas == 5        
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)
	ElseIf nLinhas == 4
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)
	ElseIf nLinhas == 3
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)
	ElseIf nLinhas == 2
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)
	Else
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)

			@ nLin+10,160 RADIO aRadioCol[nPerg][1][2] VAR aRadioCol[nPerg][2][2] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,2),aRadioCol[nPerg][1][2]:Refresh(.F.))  
						  	SetFocus(aRadioCol[nPerg][1][2]:hWnd)
	EndIf	

ElseIf nColunas == 1
	
	If nLinhas == 5        
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)
	ElseIf nLinhas == 4
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)
	ElseIf nLinhas == 3
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","","" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)
	ElseIf nLinhas == 2
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "","", OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)
	Else
			@ nLin+10,120 RADIO aRadioCol[nPerg][1][1] VAR aRadioCol[nPerg][2][1] DESIGN SIZE 30,10 ;		
					  	  	PROMPT "" OF oFolder:aDialogs[1] PIXEL;
					  	  	ON CHANGE (MRadioOk(aRadioCol,nPerg,1),aRadioCol[nPerg][1][1]:Refresh(.F.)); 
  	   				  	  	VALID MRadioOk(aRadioCol,nPerg,1)
 						  	SetFocus(aRadioCol[nPerg][1][1]:hWnd)
	EndIf	
EndIf		 
				  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RadioBox     ³Autor  ³ Lucas             ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RadioBox(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,oDlgProx)
Local nQtdOpcoes := Len(aRadio[nPerg][3])
Local nLin := 0

If nQtdOpcoes > 0 
	If Len(Alltrim(aPergs[nPerg][5])) > 148
		nLin := 24
	ElseIf Len(AllTrim(aPergs[nPerg][5])) >= 66 .AND. Len(AllTrim(aPergs[nPerg][5])) <= 147
		nLin := 20
	Else
		nLin := 17
	EndIf		
	
	If nQtdOpcoes == 1
		@ nLin,005	RADIO oRadio VAR aRadio[nPerg][2] 3D SIZE ICEA120Len(aRadio,nPerg),12 ;
					PROMPT aRadio[nPerg][3][1];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (RadioOk(aRadio,nPerg,oFolder).AND. PegaCompl(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,"1"),oRadio:Refresh(.F.)); 
					VALID (RadioOk(aRadio,nPerg,oFolder)) WHEN lChange 
					SetFocus(oRadio:hWnd)   	
	ElseIf nQtdOpcoes == 2
		@ nLin,005	RADIO oRadio VAR aRadio[nPerg][2] 3D SIZE ICEA120Len(aRadio,nPerg),12 ;
					PROMPT aRadio[nPerg][3][1],aRadio[nPerg][3][2];
					OF oFolder:aDialogs[1] PIXEL ON CHANGE (RadioOk(aRadio,nPerg,oFolder).AND. PegaCompl(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,"1"),oRadio:Refresh(.F.)); 
					VALID (RadioOk(aRadio,nPerg,oFolder)) WHEN lChange 
					SetFocus(oRadio:hWnd)   	
	ElseIf nQtdOpcoes == 3
		@ nLin,005	RADIO oRadio VAR aRadio[nPerg][2] 3D SIZE ICEA120Len(aRadio,nPerg),12 ;
				PROMPT aRadio[nPerg][3][1],aRadio[nPerg][3][2],aRadio[nPerg][3][3];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (RadioOk(aRadio,nPerg,oFolder).AND. PegaCompl(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,"1"),oRadio:Refresh(.F.)); 
				VALID (RadioOk(aRadio,nPerg,,oFolder)) WHEN lChange 
				SetFocus(oRadio:hWnd)		
	ElseIf nQtdOpcoes == 4
		@ nLin,005	RADIO oRadio VAR aRadio[nPerg][2] 3D SIZE ICEA120Len(aRadio,nPerg),12 ;
				PROMPT aRadio[nPerg][3][1],aRadio[nPerg][3][2],aRadio[nPerg][3][3],aRadio[nPerg][3][4];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (RadioOk(aRadio,nPerg,oFolder).AND. PegaCompl(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,"1"),oRadio:Refresh(.F.)); 
				VALID (RadioOk(aRadio,nPerg,oFolder)) WHEN lChange 
				SetFocus(oRadio:hWnd)
	ElseIf nQtdOpcoes == 5
		@ nLin,005	RADIO oRadio VAR aRadio[nPerg][2] 3D SIZE ICEA120Len(aRadio,nPerg),12 ;
				PROMPT aRadio[nPerg][3][1],aRadio[nPerg][3][2],aRadio[nPerg][3][3],aRadio[nPerg][3][4],aRadio[nPerg][3][5];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (RadioOk(aRadio,nPerg,,oFolder).AND. PegaCompl(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,"1"),oRadio:Refresh(.F.)); 
				VALID (RadioOk(aRadio,nPerg,oFolder)) WHEN lChange 
				SetFocus(oRadio:hWnd)
								
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Get do Complemento da Resposta.                                   ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				If aPergs[nPerg][17] == "2"
					GetCompl(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,"1")	
				EndIf
	ElseIf nQtdOpcoes == 6
		@ nLin,005	RADIO oRadio VAR aRadio[nPerg][2] 3D SIZE ICEA120Len(aRadio,nPerg),12 ;
				PROMPT aRadio[nPerg][3][1],aRadio[nPerg][3][2],aRadio[nPerg][3][3],aRadio[nPerg][3][4],;
					   aRadio[nPerg][3][5],aRadio[nPerg][3][6];
				OF oFolder:aDialogs[1] PIXEL ON CHANGE (RadioOk(aRadio,nPerg,oFolder).AND. PegaCompl(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,"1"),oRadio:Refresh(.F.)); 
				VALID (RadioOk(aRadio,nPerg,oFolder)) WHEN lChange 
				SetFocus(oRadio:hWnd)						
	EndIf
EndIf	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ComboOk   ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ComboOk(aCombo,nPerg)                
Local lRet := .T.
Local nPosOption := Ascan(aCombo[nPerg][3],aCombo[nPerg][2])
If nPosOption > 0
	aCombo[nPerg][5][1] := StrZero(nPosOption,2)
EndIf
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MComboOk  ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MComboOk(aComboLin,nPerg,nPosLinha)                
Local lRet := .T.
Local cVar := aComboLin[nPerg][2][nPosLinha]
Local nPosCol := 0

nPosCol := Ascan(aComboLin[nPerg][4],cVar)
If nPosCol > 0
	aComboLin[nPerg][6][nPosLinha] := StrZero(nPosCol,2)
EndIf
aComboLin[nPerg][5][nPosLinha] := StrZero(nPosLinha,2)
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CheckOk   ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CheckOk(aCheckBox,aPergs,nPerg,nPosElem)
Local lRet := .T. 
Local nC := 1
Local nQtdSel := 0
Local nLimiteSel := If(aPergs[nPerg][4]=="1",aPergs[nPerg][9],1)	//Limite de Selecoes
Default nPosElem := 1

For nC := 1 To Len(aCheckBox[nPerg][3])
	If aCheckBox[nPerg][2][nC]
		nQtdSel++
	EndIf
Next nC
If nQtdSel > nLimiteSel
	Help("",1,"ICEA120_20")	//Quantidade de selecçoes acima do limite
	aCheckBox[nPerg][2][nPosElem]:=.F.
	aCheckBox[nPerg][1][nPosElem]:Refresh()
	lRet := .F.                               
EndIf
For nC := 1 To Len(aCheckBox[nPerg][3])
	If aCheckBox[nPerg][2][nC]
		aCheckBox[nPerg][5][nC] := StrZero(nC,2)
	Else
		aCheckBox[nPerg][5][nC] := "  "	
	EndIf
Next nC                        
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RadiOk    ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RadioOk(aRadio,nPerg,oFolder)
Local lRet := .T.
//Local lIntQNC := SuperGetMV("MV_ICEXQNC")=="1"

lCancelQT := .F.

aRadio[nPerg][5][1] := StrZero(aRadio[nPerg][2],2)

If IC5->IC5_GESTAO == "1" 
	If	aRadio[nPerg][2] == 1	//Respondeu Sim  
		oBtnPlan:Hide() 
		oSayPlan:Hide()
	EndIf            
	If	aRadio[nPerg][2] == 2	//Respondeu Nao, cadastrar plano de acao
		oBtnPlan:Show()
		oSayPlan:Show()		
	EndIf
EndIf
If IC5->IC5_GESTAO == "2" 
	If	aRadio[nPerg][2] == 1	//Respondeu Sim  
		oBtnPlan:Hide() 
		oSayPlan:Hide()
		If IC9->IC9_TEMTAB == "1" 
			If IC9->IC9_TABELA == "ICP"	//Browse na Tabela de Riscos par avincular respostas
				aRiskAnswer := ICEA120BrwTab(IC9->IC9_TABELA)					
			ElseIf IC9->IC9_TABELA == "ICR"
				aPontosAnswer := ICEA120BrwTab(IC9->IC9_TABELA)				
			Else
				aEvideAnswer := ICEA120BrwTab(IC9->IC9_TABELA)				
			EndIf	
		EndIf	
	EndIf                                
	// Verifica se resposta interrompe o continuacao do questinario
	ICA->(DbSeek(xFilial("ICA")+IC9->IC9_CODQT+IC9->IC9_CODQST+StrZero(aRadio[nPerg][2],2)))
	If ICA->ICA_CANCQT == "1"  //Cancela prosseguimento das respostas...
		oBtnPlan:Hide()
		oSayPlan:Hide()
		lCancelQT := .T.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executar FNC, Plano de Acao e gravar dados na tab de Riscos.  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If	aRadio[nPerg][2] == 2	//Respondeu Nao, cadastrar plano de acao
		oBtnPlan:Show()
		oSayPlan:Show()		
	EndIf
EndIf	
oScrollBox:Refresh()
Return( lRet ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MRadiOk   ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICExCols(ExpN1,ExpC2)                                      ³±±
±±³          | ExpN1 - Opcao do aRotina                                   |±±
±±³          | ExpC2 - Nome do campo com utilizacao de Seq. Automático    |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MRadioOk(aRadioCol,nPerg,nPosColuna)
Local lRet := .T.
Local nOpcRadio := aRadioCol[nPerg][2][nPosColuna]
aRadioCol[nPerg][5][nPosColuna] := StrZero(nPosColuna,2)
If nOpcRadio > 0
	aRadioCol[nPerg][6][nPosColuna] := StrZero(nOpcRadio,2)
EndIf	
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICEA120Len³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Prepara o aCols de trabalho                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := ICEA120Len(ExpO1,ExpN2,ExpN3)                     ³±±
±±³          | ExpN1 := Tamanho em Pixel do Objeto.                       |±±
±±³          | ExpO1 := Objeto (oRadio,oCombo, oGet, oSay)                |±±
±±³          | ExpN2 := Numero da Pergunta                                |±±
±±³          | ExpN3 := Posicao do elemento                               |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEA120Len(aObjeto,nPerg,nPosElem)
Local nLen := 30
Local nString := 0
Local nLenAnt := 0
Local nI := 0

nPosElem := If(PCount()==3,nPosElem,0)

If nPosElem > 0
	nString := Len(AllTrim(aObjeto[nPerg][3][nPosElem]))
	If nString <= 3
		nLen := 25
	ElseIf nString > 3 .and. nString <= 7
		nLen := 35
	ElseIf nString > 8 .and. nString <= 10
		nLen := 40	
	Else
		nLen := (Len(AllTrim(aObjeto[nPerg][3][nPosElem]))*3.8)
	EndIf	
Else
	For nI := 1 To Len(aObjeto[nPerg][3])
		nString := Len(AllTrim(aObjeto[nPerg][3][nI]))
		If nString <= 3
			nLen := 25
		ElseIf nString > 3 .and. nString <= 7
			nLen := 35
		ElseIf nString > 8 .and. nString <= 10
			nLen := 40
		Else		
			nLen := (Len(AllTrim(aObjeto[nPerg][3][nI]))*3.8)
		EndIf	
		nLen := If(nLen>nLenAnt,nLen,nLenAnt)
		nLenAnt := nLen
	Next nI 
EndIf	 		
Return(nLen)			 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GetCompl  ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua Get do Complemento da pergunta.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GetCompl(ExpA1,ExpN1,ExpA2,ExpO1,ExpO2,ExpA3,ExpC1)        ³±±
±±³          | ExpA1 := Array com as perguntas...                         |±±
±±³          | ExpN1 := Numero da pergunta processada...                  |±±
±±³          | ExpA2 := Array com elementos do objeto atual(aRadio,oCombo)|±±
±±³          | ExpO1 := Objeto atual (aRadio,oCombo...)                   |±±
±±³          | ExpO2 := Objeto Folder                                     |±±
±±³          | ExpA3 := Array com elementos do Complemento.               |±±
±±³          | ExpC1 := Variavel do conteudo inicial do objeto atual.     |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetCompl(aPergs,nPerg,aObjeto,oObjeto,oFolder,aCompl,cObjeto)
Local aLin := {}
Local cGet := ""
Local oGet 

If cObjeto == "1" // 1-Radio,2-Check,3-Combo
	If Len(Alltrim(aPergs[nPerg][5])) > 148
		aLin := { 30,41,52,63,74,85 }		
	ElseIf Len(AllTrim(aPergs[nPerg][5])) >= 66 .AND. Len(AllTrim(aPergs[nPerg][5])) <= 147
		aLin := { 25,36,47,58,69,80 }
	Else
	    aLin := { 17,27,37,47,57,67 }
	EndIf
Else
	If Len(Alltrim(aPergs[nPerg][5])) > 148
		aLin := { 30,42,53,64,75,86 }		
	ElseIf Len(AllTrim(aPergs[nPerg][5])) >= 66 .AND. Len(AllTrim(aPergs[nPerg][5])) <= 147
		aLin := { 25,36,47,58,69,80 }
	Else
		aLin := { 21,32,43,54,65,74 }
	EndIf	
EndIf
	    
If Len(aCompl[nPerg][1])>=1 .AND. aCompl[nPerg][1][1] == "1"
	cGet := aCompl[nPerg][2][1]
	@ aLin[1],7+ICEA120Len(aObjeto,nPerg,1) MSGET oGet VAR cGet OF oScrollBox;
			PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,1)
EndIf
If Len(aCompl[nPerg][1])>=2 .AND. aCompl[nPerg][1][2] == "1"
	cGet := aCompl[nPerg][2][2]
	@ aLin[2],7+ICEA120Len(aObjeto,nPerg,2) MSGET oGet VAR cGet OF oScrollBox;
			PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,2)
EndIf
If Len(aCompl[nPerg][1])>=3 .AND. aCompl[nPerg][1][3] == "1"
	cGet := aCompl[nPerg][2][3]
	@ aLin[3],7+ICEA120Len(aObjeto,nPerg,3) MSGET oGet VAR cGet OF oScrollBox;
			PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,3)
EndIf	
If Len(aCompl[nPerg][1])>=4 .AND. aCompl[nPerg][1][4] == "1"
	cGet := aCompl[nPerg][2][4]
	@ aLin[4],7+ICEA120Len(aObjeto,nPerg,4) MSGET oGet VAR cGet OF oScrollBox;
			PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,4)
EndIf	
If Len(aCompl[nPerg][1])>=5 .AND. aCompl[nPerg][1][5] == "1"
	cGet := aCompl[nPerg][2][5]
	@ aLin[5],7+ICEA120Len(aObjeto,nPerg,5) MSGET oGet VAR cGet OF oScrollBox;
			PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,5)
EndIf	
If Len(aCompl[nPerg][1])>=6 .AND. aCompl[nPerg][1][6] == "1"
	cGet := aCompl[nPerg][2][6]
	@ aLin[6],7+ICEA120Len(aObjeto,nPerg,6) MSGET oGet VAR cGet OF oScrollBox;
			PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,6)
EndIf	
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GetAfterCompl ³Autor  ³ Lucas            ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Efetua Get do Complemento da pergunta.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GetAfterCompl(ExpA1,ExpN1,ExpA2,ExpO1,ExpO2,ExpA3,ExpC1)   ³±±
±±³          | ExpA1 := Array com as perguntas...                         |±±
±±³          | ExpN1 := Numero da pergunta processada...                  |±±
±±³          | ExpA2 := Array com elementos do objeto atual(aRadio,oCombo)|±±
±±³          | ExpO1 := Objeto atual (aRadio,oCombo...)                   |±±
±±³          | ExpO2 := Objeto Folder                                     |±±
±±³          | ExpA3 := Array com elementos do Complemento.               |±±
±±³          | ExpC1 := Variavel do conteudo inicial do objeto atual.     |±±
±±³          | ExpN2 := Quantidade de Click para obter selecao final.     |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICEA110/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GetAfterCompl(aPergs,nPerg,aObjeto,oObjeto,oFolder,aCompl,cObjeto)
Local aLin := {}
Local nEl  := 0
Local cGet := ""
		
If cObjeto == "1" // 1-Radio,2-Check,3-Combo
	If Len(Alltrim(aPergs[nPerg][5])) > 148
		aLin := { 30,41,52,63,74,85 }		
		aTop := { 60,82,104,126,148,170 }	
	ElseIf Len(AllTrim(aPergs[nPerg][5])) >= 66 .AND. Len(AllTrim(aPergs[nPerg][5])) <= 147
		aLin := { 25,36,47,58,69,80 }
		aTop := { 50,72,94,116,138,160 }
	Else
		aTop := { 34,56,78,100,122,144 }
		aLin := { 17,27,37, 47, 57, 67 }
	EndIf
Else
	If Len(Alltrim(aPergs[nPerg][5])) > 148
		aLin := { 30,42,53,64,75,86 }		
	ElseIf Len(AllTrim(aPergs[nPerg][5])) >= 66 .AND. Len(AllTrim(aPergs[nPerg][5])) <= 147
		aLin := { 25,36,47,58,69,80 }
	Else
		aLin := { 21,32,43,54,65,74 }
	EndIf	
EndIf

nQtdClick ++

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se usuario clickar varias vezes no RadioBox, mover a caixa   ³ 
//³ do Get de Complemento, tangenciando a opcao selecionada.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nQtdClick > 1 
	If aObjeto[nPerg][2] <> 0
  		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Pegar coordenadas do objeto MSGet oObjGet.                   ³ 
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nTop    := oObjGet:nTop
		nLeft   := oObjGet:nLeft
		nWidth  := oObjGet:nWidth
		nHeight := oObjGet:nHeight
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Pegar valor de selecao e zerar variavel do objeto MSGet      |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nEl  := aObjeto[nPerg][2]
		aCompl[nPerg][2][nEl] := Space(aPergs[nPerg][8])
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//| Mover objeto MSGet                                           |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		oObjGet:Move(aTop[nEl],nLeft,nWidth,nHeight,.T.)
	EndIf
Else	    
	If Len(aCompl[nPerg][1])>=1 .AND. aObjeto[nPerg][2] == 1
		cGet := aCompl[nPerg][2][1]
		@ aLin[1],7+ICEA120Len(aObjeto,nPerg,1) MSGET oObjGet VAR cGet OF oFolder:aDialogs[1];
				PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,1)
	EndIf

	If Len(aCompl[nPerg][1])>=2 .AND. aObjeto[nPerg][2] == 2
		cGet := aCompl[nPerg][2][2]
		@ aLin[2],7+ICEA120Len(aObjeto,nPerg,2) MSGET oObjGet VAR cGet OF oFolder:aDialogs[1];
				PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,2)
	EndIf
	If Len(aCompl[nPerg][1])>=3 .AND. aObjeto[nPerg][2] == 3
		cGet := aCompl[nPerg][2][3]	
		@ aLin[3],7+ICEA120Len(aObjeto,nPerg,3) MSGET oObjGet VAR cGet OF oFolder:aDialogs[1];
				PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,3)
	EndIf	
	If Len(aCompl[nPerg][1])>=4 .AND. aObjeto[nPerg][2] == 4
		cGet := aCompl[nPerg][2][4]
		@ aLin[4],7+ICEA120Len(aObjeto,nPerg,4) MSGET oObjGet VAR cGet OF oFolder:aDialogs[1];
				PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,4)
	EndIf	
	If Len(aCompl[nPerg][1])>=5 .AND. aObjeto[nPerg][2] == 5
		cGet := aCompl[nPerg][2][5]
		@ aLin[5],7+ICEA120Len(aObjeto,nPerg,5) MSGET oObjGet VAR cGet OF oFolder:aDialogs[1];
				PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,5)
	EndIf	
	If Len(aCompl[nPerg][1])>=6 .AND. aObjeto[nPerg][2] == 6
		cGet := aCompl[nPerg][2][4]
		@ aLin[6],7+ICEA120Len(aObjeto,nPerg,6) MSGET oObjGet VAR cGet OF oFolder:aDialogs[1];
				PIXEL SIZE aPergs[nPerg][8],09 WHEN lChange	VALID VldGetCompl(nPerg,cGet,aObjeto,6)
	EndIf
EndIf 
oObjGet:Hide()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ AtuCbox   ³Autor  ³ Lucas                ³ Data ³ 15/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna array com os elementos do ComboCox do SX3.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := AtuCbox(Expc1)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Function AtuCBox()
Local aArea := GetArea()
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("ICH_CLASSE")
   RecLock("SX3",.F.)
   Replace X3_CBOX		With "1=Baixissimo;2=Baixo;3=Medio;4=Alto;5=Altissimo"
   Replace X3_CBOXSPA	With "1=Muy Bajo;2=Bajo;3=Mediano;4=Alto;5=Muy Alto"
   Replace X3_CBOXENG	With "1=Very Low;2=Low;3=Midle;4=High;5=Very High"
   MsUnLock()
EndIf
RestArea(aArea)
Return   
   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXCBox   ³Autor  ³ Lucas                ³ Data ³ 15/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna array com os elementos do ComboCox do SX3.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEXCbox(Expc1)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Function ICEXCBOX(cCampo)
Local aArea := GetArea()
Local nI := 0
Local cCBox := ""
Local aCBox := {}
Local nQtdOpcoes := 1

SX3->(DbSetOrder(2))
If SX3->(DbSeek(cCampo))
	cCBox := X3Cbox()
EndIf

For nI := 1 To Len(cCBox)
	If Subs(cCBox,nI,1) == ";"
		nQtdOpcoes ++
	EndIf	
Next nI		

If nQtdOpcoes > 0
	For nI := 1 To nQtdOpcoes
		nPosSep := AT(";",cCBox)
		If nI <> nQtdOpcoes
			cElem1 := Subs(cCBox,1,AT("=",cCBox)-1)
			cElem2 := Subs(cCBox,AT("=",cCBox)+1,nPosSep-3)
		Else
			cElem1 := Subs(cCBox,1,AT("=",cCBox)-1)
			cElem2 := Subs(cCBox,AT("=",cCBox)+1,Len(cCBox))	
		EndIf	
		AADD(aCBox,{cElem1,cElem2})
		cCbox  := Subs(cCBox,nPosSep+1)
 	Next nI
EndIf
SX3->(DbSetOrder(1))
RestArea(aArea)
Return(aCBox)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXClasse ³Autor  ³ Lucas                ³ Data ³ 15/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a Classe do Risco com base na Pontuacao e SX5.	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := ICEXClasse(ExpN1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpN1 := Pontuacao                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/	
Function ICEXClasse(nPontos)
Local aArea := GetArea()
Local aClasse := {}
Local nPeso := 0
Local nPosTab := 0

DbSelectArea("SX5")
DbSetOrder(1)
If DbSeek(xFilial("SX5")+"I2")
	While !Eof() .AND. X5_FILIAL == xFilial("SX5") .AND. X5_TABELA == "I2"
		AADD(aClasse,{X5_CHAVE,X5_DESCRI})
		DbSkip()
	End
EndIf
If Len(aClasse) > 0 .AND. nPontos > 0
	If nPontos >= 0 .AND. nPontos <= 29
		nPeso := 1
	ElseIf nPontos >= 30 .AND. nPontos <= 59
		nPeso := 2
	ElseIf nPontos >= 60 .AND. nPontos <= 89
		nPeso := 3
	ElseIf nPontos >= 90 .AND. nPontos <= 119
		nPeso := 4
	ElseIf nPontos >= 120 .AND. nPontos <= 99999
		nPeso := 5
	EndIf
	If nPeso <> 0
		nPosTab := Ascan(aClasse,{|x| Val(x[1])==nPeso})
	EndIf	
EndIf
RestArea( aArea )
Return(If(nPosTab<>0 .AND. Len(aClasse)>0,aClasse[nPosTab],{"",""}))		

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXAfill  ³Autor  ³ Lucas                ³ Data ³ 15/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Carrega questionario e questoes para uma nova pesquisa com ³±±
±±³          ³ no conceito da Gestao de Risco a ser analisada.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEXAfill(ExpC1)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 := Codigo da Gestao (IC5->IC5_GESTAO)                |±±
±±³          |    Onde: "1" - Riscos de Projetos                          |±±
±±³          |          "2" - Sarbanes-Oxley                              |±±
±±³          |          "3" - Basileia II                                 |±±
±±³          |          "4" - Especificos do Usuario                      |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAICE (ICEA110,ICEA200)                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEXAfill(cGestao)
Local aArea := GetArea()
Private aQuest := {}

	ICEFILIC3()                                  
	ICEFILICG() 
	ICEFILICQ()
	ICEFILIC6()
	ICEFILIC4()
	ICEFILIC9()
	ICEFILICS()
	ICEFILICT()

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PegaCompl   ³Autor  ³ Lucas              ³ Data ³ 20/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Verifica e executa funcao para efetuar MSGet antes/depois  ³±±
±±³          ³ da selecao...                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PegaCompl(ExpA1,ExpN1,ExpA1,ExpO1,ExpO2,ExpA2,ExpN2)	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 := Array com Perguntas                               |±±
±±³          | ExpN1 := Numero da pergunta                                |±±
±±³          | ExpA1 := Array com elementos do objeto RadioBox            |±±
±±³          | ExpO1 := Objeto RadioBox                                   |±±
±±³          | ExpO1 := Objeto Folder                                     |±±
±±³          | ExpA2 := Array com Complementos da resposta	.             |±±
±±³          | ExpN2 := Id do Tipo de Obj (1-RadioBox ou 2-ComboBox)      |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (ICEA110,ICEA200)                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PegaCompl(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,nTipo)	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Get do Complemento da Resposta.                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If aPergs[nPerg][17] == "2"
	GetAfterCompl(aPergs,nPerg,aRadio,oRadio,oFolder,aCompl,nTipo)	
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ VldGetCompl ³Autor  ³ Lucas              ³ Data ³ 23/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar o Get de complemento da pergunta...           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PegaCompl(ExpN1,ExpC1,ExpA1,ExpN2)					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpN1 := Numero da pergunta                                |±±
±±³          | ExpC1 := Variavel cGet           						  |±±
±±³          | ExpO1 := Objeto RadioBox                                   |±±
±±³          | ExpN2 := Elemento do do RadioBox                           |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (ICEA110,ICEA200)                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldGetCompl(nPerg,cGet,aObjeto,nElem)
Local lRet := .T.
If Empty(cGet) .AND. aObjeto[nPerg][2] == nElem
	Help("",1,"GET VAZIO")
	lRet := .F.
EndIf
Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICEXCallFlw ³Autor  ³ Lucas              ³ Data ³ 23/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Abrir Fluxo do processo, usando alguns dos aplicativos  	  ³±±
±±³          ³ WordPad, NotePad, PowerPnt, WinWord, MSVisio e (Outros).	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PegaCompl(ExpC1,ExpC2,ExpC3)     					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 := Descriçao do Path onde se encontra o arquivo.     |±±
±±³          | ExpC2 := Nome do arquivo (Fluxo).   						  |±±
±±³          | ExpC3 := Tipo do Arquivo (Word,MSVisio) etc...             |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (ICEA130)                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEXCallFlw(cPathTrms,cPathDocs,cFileName,cTipoDoc)

Local aFileTools := {{"1","WORDPAD ","Aplicativo WordPad MFC","   "},;		//"Aplicativo WordPad MFC"
					 {"2","NOTEPAD ","Bloco de Notas","   "},;				//"Bloco de Notas"
					 {"3","POWERPNT","Microsoft Office Power Point",".ppt"},;	//"Microsoft Office Power Point"
					 {"4","WINWORD ","Microsoft Office Word",".doc"},;			//"Microsoft Office Word"
					 {"5","MSVISIO ","Microsoft Visio",".vsd"},;				//"Microsoft Visio"
					 {"6","OUTROS  ","Outros","   "}}							//"Outros"...
					 
Local nPosType := Ascan(aFileTools,{|x| AllTrim(x[3]) == cTipoDoc})	 
Local cOtherFile := SuperGetMV("MV_ICEFLOW")
Local aQPath    := QDOPATH()
Local cQPath    := aQPath[1]	// Diretorio que contem os .CEL
Local cQPathD   := aQPath[2]
Local cQPathTrm := aQPath[3]
Local cTextoD   := aQPath[4]
Local cTexto    := ""
Local nPosExt := Ascan(aFileTools,{|x| AllTrim(x[3]) == AllTrim(cTipoDoc)})

If nPosExt > 0
	cFileName := AllTrim(cFileName)//+aFileTools[nPosExt][4]
EndIf	

If nPosType > 0 
	/*If aFileTools[nPosType][2] == "MSVISIO "
		If File(cPathTrms+cFileName)
			ICEXCallVisio(cPathTrms+cFileName)
		Else 
			ICEXCallVisio(cPathDocs+cFileName)		
		EndIf
    Else */
		If File(cPathTrms+cFileName)
			QA_OPENARQ(cPathTrms+cFileName)
		Else                               
			CpyS2T(cPathDocs+cFileName,cPathTrms,.T.)
			QA_OPENARQ(cPathTrms+cFileName)
		EndIf
//    EndIf
EndIf
Return	                                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICEXCallVisio ³Autor  ³ Lucas            ³ Data ³ 23/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar o Get de complemento da pergunta...           	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEXCallVisio(ExpC1)             					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros| ExpC1 := Nome do Fluxo (Arquivo no formaro MSVisio).       |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (ICEA130)                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//Method ICEXCallVisio(cFileName) class TWFVisioTracking
Function ICEXCallVisio(cFileName)

/*	Local cCaption, cShapeID, oVisio 
	Local oDlg, oDocuments, oDocument, oPages, oPage, oShapes, oShape, oCell
	Local nC
	
	If File( cFileName )
		cCaption := "Microsoft Visio"
		cCaption += " - "
		cCaption += "Fluxos"

		DEFINE MSDIALOG oDlg FROM 0,0 TO 480,640 TITLE cCaption PIXEL
	
				oOle:= TOleContainer():New( 03, 03, 315, 235, oDlg, .t., cFileName )
				oOle:DoVerbDefault()
			
				//If oVisio <> Nil	
					oVisio := VisioApp():New()
					oVisio:CellChanged := "_vsCellChange"
					oVisio:ShapeAdded := "_vsShapeAdded"
					oVisio:ShapesDeleted := "_vsShapesDeleted"
				//EndIf
				
				oDocuments := VisioDocuments():New()
				oDocument := oDocuments:Open(cFileName)
				oDocument := oDocuments:Item(1)

				oPages := oDocument:Pages
				oPage := oPages:Item(1)
				oShapes := oPage:Shapes
		        
				
			  	For nC := 1 to oShapes:Count
  					oShape := oShapes:Item(nC)
					cShapeID := StrZero( oShape:ID,4 )
	   				oCell := oShape:Cells("FillForegnd")
				Next  
		  	 	
    	ACTIVATE MSDIALOG oDlg CENTERED
    	
    	If oVisio <> Nil
    		oVisio:Release()
    	EndIf
    		
    EndIf	     */
Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICEEnchoOk ³Autor  ³ Lucas               ³ Data ³ 23/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar Enchoice no encerramento do Dialog MSDIALOG...  	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICEEnchoOk()                     			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   | ExpL1 := Sempre .T.                                        |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (Genericos)                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEEnchoOk()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICECboxOk()   ³Autor  ³ Lucas            ³ Data ³ 23/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar ComboBox enquanto programa encontra-se em desenvol-³±±
±±³          ³ mento.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICECboxOk()             					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   | ExpL1 := Sempre .T.                                        |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (Genericos)                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICECboxOk()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICECboxOk()   ³Autor  ³ Lucas            ³ Data ³ 23/10/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Validar ComboBox enquanto programa encontra-se em desenvol-³±±
±±³          ³ mento.                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := ICECboxOk()             					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   | ExpL1 := Sempre .T.                                        |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE (Genericos)                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEQNCNUM(cAlias,cCpoQNC,cQNC)
Local cCodQNC := cQNC+StrZero(Year(dDataBase),4)
Return(cCodQNC)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXGetAlt ³ Autor ³Lucas					 ³Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Montar array com alternativas da questao.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEXGetAlt(ExpC1,ExpC2)			 	              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Codigo da Questao.                                ³±±
±±³          ³ ExpC2 := Tipo de Pesquisa. 1- Alternativa, 2- Colunas      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER030/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEXGetAlt(cCodQst,nTipo,nModo)
Local aArea := GetArea()
Local aPergOpcoes := {}       
Default nModo := 1
DbSelectArea("ICA")
If nModo == 1
	DbSetOrder(3)		//FILIAL + QUESTAO
Else
	DbSetOrder(1)		//FILIAL + QUESTIONARIO + QUESTAO
EndIf
	
If  nModo == 1
	DbSeek(xFilial("ICA") + cCodQst)
Else                                
	DbSeek(xFilial("ICA") + IC9->IC9_CODQT + cCodQst)
EndIf

If !Eof()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Correr arquivo e compor array com alternativas.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                        
	While !Eof() .AND. ICA_FILIAL == xFilial("ICA") .AND. ICA_CODQST == cCodQst
		If nTipo == 1
			AADD(aPergOpcoes,ICA->ICA_POSCOM)
		ElseIf nTipo == 2	
			AADD(aPergOpcoes,ICA->ICA_HABILI)
		ElseIf nTipo == 3	
			AADD(aPergOpcoes,ICA->ICA_DESC)
		Else
			AADD(aPergOpcoes,ICA->ICA_PONTO)
		EndIf	
		DbSkip()
	End
EndIf
DbSetOrder(1)
RestArea(aArea)
Return( aPergOpcoes )		

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ICEXGetCol ³ Autor ³Lucas					 ³Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Montar array com colunas da questao.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEXGetCol(ExpC1)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Numero da Questao.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER030/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEXGetCol(cCodQst)
Local aArea := GetArea()
Local aPergOpcoes := {}

DbSelectArea("ICB")
DbSetOrder(3)		//FILIAL + QUESTAO
If DbSeek(xFilial("ICB") + cCodQst)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Correr arquivo e compor array com alternativas.              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	                        
	While !Eof() .AND. ICB_FILIAL == xFilial("ICB") .AND. ICB_CODQST == cCodQst
		AADD(aPergOpcoes,ICB->ICB_DESC)
		DbSkip()
	End
EndIf
DbSetOrder(1)
RestArea(aArea)
Return( aPergOpcoes )   

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICEXDestPQ³ Autor ³Lucas					 ³Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retornar array com destinatario da Pesquisa....                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEXDestPQ(ExpC1)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Codigo da Pesquisa                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER030/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEXDestPQ(cCodPQ)
Local nI := 0  
Local nFiltro := 0

Local cSeqFld  := ""
Local cArquivo := ""
Local cFiltro  := ""
Local cUsrPQ   := ""
Local cUsrName := ""
Local cEntidade := ""

Local aDestina  := {}
Local aUsuarios := {}
Local aArea := GetArea()

Local cMailConta
Local cMailServer
Local cMailSenha
Local cSendConta
Local lEnviaMail := .F.
Local aWhere := {}
Local cCabEMail  := ""
Local cMensEMail := ""
Local cSubject := ""
Local nC
Local oProcess 
Local aUsersPesq 

AADD(aWhere,{"AC4","AC4_FILIAL","AC4_FILIAL,AC4_PARTNE"})
AADD(aWhere,{"ACH","ACH_FILIAL","ACH_FILIAL,ACH_CODIGO"})
AADD(aWhere,{"SA1","A1_FILIAL" ,"A1_FILIAL,A1_COD,A1_LOJA"})
AADD(aWhere,{"SA2","A2_FILIAL" ,"A2_FILIAL,A2_COD,A2_LOJA"})
AADD(aWhere,{"SA4","A4_FILIAL" ,"A4_FILIAL,A4_COD"})
AADD(aWhere,{"SU2","U2_FILIAL" ,"U2_FILIAL,U2_COD,U2_CONCOR"})
AADD(aWhere,{"SUS","US_FILIAL" ,"US_FILIAL,US_COD,US_LOJA"})
AADD(aWhere,{"JA2","JA2_FILIAL","JA2_FILIAL,JA2_NUMRA"})
AADD(aWhere,{"IC2","IC2_FILIAL","IC2_FILIAL,IC2_COMITE,IC2_MAT"})
AADD(aWhere,{"QAA","QAA_FILIAL","QAA_FILIAL,QAA_MAT"})


DbSelectArea("IC5")
DbSetOrder(1)
DbSeek(xFilial("IC5")+cCodPQ) 

DbSelectArea("ICE")
DbSetOrder(1)
DbSeek(xFilial("ICE")+IC5->IC5_CODPQ)

While !Eof() .AND. ICE_FILIAL == xFilial("ICE") .AND. ICE_CODPQ == IC5->IC5_CODPQ
		
	cCodPQ   := ICE->ICE_CODPQ
	cSeqFld  := ICE->ICE_SEQFLD
	cArquivo := ICE->ICE_ARQUIV

	While ! Eof() ;
		.AND. ICE_FILIAL == xFilial("ICE");
		.AND. ICE_CODPQ == cCodPQ .AND. ICE_SEQFLD == cSeqFld ;
		.AND. ICE_ARQUIV == cArquivo

		If ICE_CAMPO == "TODOS(*)  "
			cFiltro := ".T."
		Else
			If AllTrim(ICE_OPER1) == "1"
				nTam := TamSX3(ICE_CAMPO)[1]
				#IFDEF TOP
					cFiltro += "AND "+AllTrim(ICE_CAMPO)+" = '"+Subs(ICE_CONT1,1,nTam)+"'"
				#ELSE
					If nFiltro == 1
						cFiltro += AllTrim(ICE_CAMPO)+' == "'+Subs(ICE_CONT1,1,nTam)+'"'
						nFiltro++
					Else 
						cFiltro += " .AND. "+AllTrim(ICE_CAMPO)+' == "'+Subs(ICE_CONT1,1,nTam)+'"'					
					EndIf
				#ENDIF						
			EndIf	
		EndIf
		DbSelectArea("ICE")
		DbSkip()
	End				
	nFiltro:=0      
	AADD(aDestina,{cSeqFld,cArquivo,cFiltro})
End

aUsersPesq := {}

For nI := 1 To Len(aDestina)
		
	cFiltro := aDestina[nI][3]
	If AllTrim(aDestina[nI][3])=="!Eof()"
		cFiltro := ".T."
	EndIf

	DbSelectArea(aDestina[nI][2])
	DbSetOrder(1)
        
	#IFDEF TOP
		nPosWhere := Ascan(aWhere,{|x| x[1]==aDestina[nI][2]})
		If cFiltro == ".T."
			lQuery := .T.
		   	cQuery := " SELECT * FROM "+ RetSqlName(aDestina[nI][2])
			cQuery += " ORDER BY "+aWhere[nPosWhere][3]
		Else
		   	cQuery := " SELECT * FROM "+ RetSqlName(aDestina[nI][2])
		   	If nPosWhere > 0
				lQuery := .T.
				cQuery += " WHERE "+ aWhere[nPosWhere][2]+" = '" + xFilial(aDestina[nI][2]) + "' "															
				cQuery += cFiltro
				cQuery += " AND D_E_L_E_T_ = ' ' "
				cQuery += " ORDER BY "+aWhere[nPosWhere][3]
			EndIf
			cQuery := ChangeQuery(cQuery)
			
			cAliasQry := aDestina[nI][2]+"QRY"

			If Select(cAliasQry) > 0
				DbSelectArea(cAliasQry)
				DbCloseArea()
			EndIf
			DbUseArea(.T.,"TOPCONN", TCGenQry(,,cQuery), cAliasQry, .F., .T.)

		EndIf		
	#ENDIF
 
	DbGoTop()
 			
	While !Eof()
			
		If !lQuery
			lFiltro := If(cFiltro==".T.",.T.,&(cFiltro))
		Else
			lFiltro := .T.
		EndIf
				   
		If lFiltro	

	      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Inicializar array de destinatarios para enviar comunicacao... ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			If Subs(Alias(),1,3) $ "AC4"
				AADD(aUsuarios,{AC4_NOME,;
							    AC4_HPAGE,;
							    {cCabEmail,cMensEmail,"",""}})
				cUsrPQ := AC4_MAT
				cUsrName := AC4_NOME
				
			ElseIf Subs(Alias(),1,3) $ "ACH"
				AADD(aUsuarios,{ACH_RAZAO,;
							    ACH_EMAIL,;
							    {cCabEmail,cMensEmail,"",""}})
				cUsrPQ := ACH_CODIGO
				cUsrName := ACH_RAZAO

			ElseIf Subs(Alias(),1,3) $ "SA1"
				AADD(aUsuarios,{A1_CONTATO,;
							    A1_EMAIL,;
							    {cCabEmail,cMensEmail,"",""}})
				cUsrPQ := A1_COD
				cUsrName := A1_CONTATO

			ElseIf Subs(Alias(),1,3) $ "SA2"
				AADD(aUsuarios,{A2_CONTATO,;
							    A2_EMAIL,;
							    {cCabEmail,cMensEmail,"",""}})
				cUsrPQ := A2_COD
				cUsrName := A2_CONTATO

			ElseIf Subs(Alias(),1,3) $ "SA4"
				AADD(aUsuarios,{A4_NOME,;
							    A4_EMAIL,;
							    {cCabEmail,cMensEmail,"",""}})
				cUsrPQ := A4_COD
				cUsrName := A4_CONTATO			

			ElseIf Subs(Alias(),1,3) $ "SUS"
				AADD(aUsuarios,{US_NOME,;
							    US_EMAIL,;
							    {cCabEmail,cMensEmail,"",""}})
				cUsrPQ := US_COD
				cUsrName := US_NOME
					   			
			ElseIf Subs(Alias(),1,3) $ "JA2"
				AADD(aUsuarios,{JA2_NOMCON,;
							    JA2_EMAIL,;
							    {cCabEmail,cMensEmail,"",""}})
				cUsrPQ := JA2_NUMRA
				cUsrName := JA2_NOMCON			

			ElseIf Subs(Alias(),1,3) $ "IC2"
				QAA->(dbSetOrder(1))
				QAA->(dbSeek(xFilial("QAA")+IC2->IC2_MAT))
				cUsrPQ     := IC2->IC2_MAT
				cUsrName := QAA->QAA_NOME
				cEntidade  := "IC2"

				If IC2_NIVEL != "4" 	//Somente executores do Comite
					cUsrPQ := ""
					cUsrName := ""
					cEntidade := ""	
				EndIf	

			ElseIf Subs(Alias(),1,3) $ "QAA"
				AADD(aUsuarios,{QAA_NOME,;
							    QAA_EMAIL,;
							    {cCabEmail,cMensEmail,"",""}})

				cUsrPQ := QAA_MAT
				cUsrName := QAA_NOME
			EndIf
				
	        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Gravar array com os destinatarios da Pesquisa...                                                                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(cUsrPQ)   .AND. ICEXHaPergs(IC5->IC5_CODPQ)
				AADD(aUsersPesq,{cUsrPQ,cUsrName,cEntidade})
			EndIf	   
		EndIf							
					
        DbSelectArea(aDestina[nI][2])
        DbSkip()
     End           
Next nI
RestArea(aArea)
Return(aUsersPesq)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ NomePais  ³ Autor ³Lucas					 ³Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retornar nome do Pais                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpC1 := NomePais()                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Nome do Pais                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAICE                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NomePais()
Local aPais := {}
Local nPos := 0
Local cNomePais := ""

If __language == "ENGLISH"

	aPais := {	{ "01", "ARG","ARGENTINA"},;
			   	{ "02", "BRA","BRAZIL"},;
				{ "03", "BOL","BOLIVIA"},;
			   	{ "04", "CHI","CHILE"},;
				{ "05", "COL","COLOMBIA"},;
				{ "06", "COR","COSTA RICA"},;
				{ "07", "EUA","UNIT STATES OF AMERICA"},;
				{ "08", "MEX","MEXICO"},;
				{ "09", "PAN","PANAMA"},;  
				{ "10", "PAR","PARAGUAY"},;
				{ "11", "PER","PERU"},;
				{ "12", "POR","PUERTO RICO"},;
				{ "13", "VEN","VENEZUELA"},;
				{ "14", "URU","URUGUAY" } }

ElseIf __language == "SPANISH"

	aPais := {	{ "01", "ARG","ARGENTINA"},;
			   	{ "02", "BRA","BRASIL"},;
				{ "03", "BOL","BOLIVIA"},;
			   	{ "04", "CHI","CHILE"},;
				{ "05", "COL","COLOMBIA"},;
				{ "06", "COR","COSTA RICA"},;
				{ "07", "EUA","ESTADOS UNIDOS"},;
				{ "08", "MEX","MEXICO"},;
				{ "09", "PAN","PANAMA"},;  
				{ "10", "PAR","PARAGUAY"},;
				{ "11", "PER","PERU"},;
				{ "12", "POR","PUERTO RICO"},;
				{ "13", "VEN","VENEZUELA"},;
				{ "14", "URU","URUGUAY" } }

Else
	aPais := {	{ "01", "ARG","ARGENTINA"},;
			   	{ "02", "BRA","BRASIL"},;
				{ "03", "BOL","BOLIVIA"},;
			   	{ "04", "CHI","CHILE"},;
				{ "05", "COL","COLOMBIA"},;
				{ "06", "COR","COSTA RICA"},;
				{ "07", "EUA","ESTADOS UNIDOS"},;
				{ "08", "MEX","MEXICO"},;
				{ "09", "PAN","PANAMA"},;  
				{ "10", "PAR","PARAGUAI"},;
				{ "11", "PER","PERU"},;
				{ "12", "POR","PORTO RICO"},;
				{ "13", "VEN","VENEZUELA"},;
				{ "14", "URU","URUGUAI" } }				
EndIf
nPos := Ascan(aPais,{|x| x[2] == cPaisLoc})
If nPos > 0
	cNomePais := aPais[nPos][3]
EndIf	
Return( cNomePais )	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ICELOAD   ºAutor  ³Cicero Cruz         º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Na entrada do Modulo Metrologia, dispara e-mail alertando   º±±
±±º          ³sobre as pendencias dos instrumentos(validade de afericao). º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QMTA160,QMTA010,QMTA070                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICELOAD()
//Realiza travamento do usuario...
QA_TRAVUSR()

AJUSTASX3()
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ICEGACOL  ³ Autor ³ Cicero Odilio Cruz    ³ Data ³ 05/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria a Strutura de um aCols baseada no aHeader Passado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEGACOL(aHeader)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ QPPA010													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEGACOL(aHeader)
Local aColsTmp := {}
Local nUsadTmp := 0
Local nX
nUsadTmp := Len(aHeader)+1          
//Monta o aCols em um array auxiliar                                                                   
aColsTmp := Array(nUsadTmp)    
nUsadTmp := 0
For nX := 1 To Len(aHeader)
            nUsadTmp++ 
            aColsTmp[nUsadTmp] := CriaVar(aHeader[nX,2],.T.)                                                    
Next nX
aColsTmp[nUsadTmp+1] := .F. 
Return(aColsTmp)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ICEXFUN_IQDO ³ Autor ³ Cicero Odilio Cruz ³ Data ³ 05/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria a Strutura de um aCols baseada no aHeader Passado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEXFUN_IQDO()                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³                   										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEXFUN_IQDO()
Local lIntQDO := SuperGetMV("MV_ICEXQDO") == "1"
Return lIntQDO

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ ICEXDestPQ³ Autor ³Lucas					 ³Data ³ 21/09/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retornar array com destinatario da Pesquisa....                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := ICEXDestPQ(ExpC1)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Codigo da Pesquisa                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICER030/SIGAICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ICEXDestICC(cCodPQ)
Local aArea := GetArea()

DbSelectArea("ICC")
DbSetOrder(2)
DbSeek(xFilial("ICC")+cCodPQ) 

aUsersPesq := {}
QAA->(DbSetOrder(1))

While !Eof() .AND. ICC_FILIAL == xFilial("ICC") .AND. UPPER(ALLTRIM(ICC_CODPQ)) == UPPER(ALLTRIM(cCodPQ))
	QAA->(DbSeek(xFilial("QAA")+ICC->ICC_MAT))
	AADD(aUsersPesq,{ICC->ICC_MAT,AllTrim(QAA->QAA_NOME),"IC2"})
	ICC->(dbskip())
End


RestArea(aArea)
Return(aUsersPesq)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ICEXFUN_ATU  ³ Autor ³ Cicero Odilio Cruz ³ Data ³ 05/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria a Strutura de um aCols baseada no aHeader Passado     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ICEXFUN_ATU()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Void                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³                   										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ICEXFUN_ATU()

		If dbSeek("IC4_DOCTO")
			RecLock("SX3",.F.)
			SX3->X3_WHEN := "ICEXFUN_IQDO()"		
			MsUnlock()
		Endif    
		
		If dbSeek("IC4_RV")
			RecLock("SX3",.F.)
			SX3->X3_WHEN := "ICEXFUN_IQDO()"		
			MsUnlock()
		Endif
		
		If dbSeek("IC4_CODQT")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Processo"
			SX3->X3_DESCRIC := "Codigo do Processo"	 
			SX3->X3_VALID  := "NaoVazio() .AND. ExistCpo('IC6',M->IC4_CODQT,3) .AND. ICEA130Pro()"		
			SX3->X3_RELACAO := ""
			MsUnlock()
		Endif

		If dbSeek("IC4_PROCES")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Sub-Processo"
			SX3->X3_DESCRIC := "Codigo do Sub-Processo"		
			SX3->X3_VALID   := ""		
			SX3->X3_RELACAO := ""		
			MsUnlock()
		Endif                                 
		
		If dbSeek("IC4_FUNBAS")
			RecLock("SX3",.F.)
			SX3->X3_VISUAL := " "		
			MsUnlock()
		Endif 		

		If dbSeek("IC4_FORMUL")
			RecLock("SX3",.F.)
			SX3->X3_VISUAL := " "		
			MsUnlock()
		Endif 		
		
		If dbSeek("IC4_DESCQT")
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := "04"		
			MsUnlock()
		Endif 

		If dbSeek("IC4_DESCRI")
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := "06"		
			MsUnlock()
		Endif 

		If dbSeek("IC4_CODOBJ")
			RecLock("SX3",.F.)
			SX3->X3_ORDEM := "10"		
			MsUnlock()
		Endif 

		If dbSeek("IC4_OBJETI")   
			RecLock("SX3",.F.)            
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "
			MsUnlock()
		Endif 
		
		If dbSeek("IC4_DESCQT")   
			RecLock("SX3",.F.)            
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "
			MsUnlock()
		Endif

		If dbSeek("IC4_CODTP")
			RecLock("SX3",.F.)
			SX3->X3_USADO  := "€€€€€€€€€€€€€€€"
			SX3->X3_RESERV := "þÀ"
			MsUnlock()       
		Endif
		
		If dbSeek("IC4_TITULO")
			RecLock("SX3",.F.)
			SX3->X3_USADO  := "€€€€€€€€€€€€€€€"
			SX3->X3_RESERV := "þÀ"
			MsUnlock()       
		Endif

		If dbSeek("IC4_NOMDOC")
			RecLock("SX3",.F.)
			SX3->X3_USADO  := "€€€€€€€€€€€€€€€"
			SX3->X3_RESERV := "þÀ"
			MsUnlock()       
		Endif

		If dbSeek("IC5_DATAINA")   
			RecLock("SX3",.F.)            
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "
			MsUnlock()
		Endif 
		
		If dbSeek("IC5_PUBLIC")   
			RecLock("SX3",.F.)            
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "
			MsUnlock()
		Endif                
		
		If dbSeek("IC5_RESP")   
			RecLock("SX3",.F.)            
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "
			MsUnlock()
		Endif              
		
		If dbSeek("IC5_OBJETI")   
			RecLock("SX3",.F.)            
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "
			MsUnlock()
		Endif 
		
		If dbSeek("IC6_DESCPQ")
			RecLock("SX3",.F.)            
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "
			MsUnlock()
		Endif
		
		If dbSeek("IC6_DESC")   
			RecLock("SX3",.F.)            
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "
			MsUnlock()
		Endif
		
		If dbSeek("IC6_CODQT")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Processo"
			SX3->X3_DESCRIC := "Codigo do Processo"		
			MsUnlock()
		Endif
		              
		If dbSeek("IC9_CODQT")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Processo"
			SX3->X3_DESCRIC := "Codigo do Processo"
			MsUnlock()
		Endif
		              
		If dbSeek("IC9_PROCES")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Sub-Processo"
			SX3->X3_DESCRIC := "Codigo do Sub-Processo"		
			SX3->X3_RESERV  := "þÀ"
			MsUnlock()
		Endif

		If dbSeek("ICI_IMPFIN")   
			RecLock("SX3",.F.)            
			SX3->X3_PICTURE  := "@E 9,999,999.99"
			MsUnlock()
		Endif
	
		If dbSeek("ICI_PERDA")
			RecLock("SX3",.F.)            
			SX3->X3_PICTURE  := "@E 9,999,999.99"
			MsUnlock()
		Endif
	
		If dbSeek("ICJ_IMPFIN")
			RecLock("SX3",.F.)            
			SX3->X3_PICTURE  := "@E 9,999,999.99"
			MsUnlock()
		Endif
	
		If dbSeek("ICJ_PERDA")
			RecLock("SX3",.F.)            
			SX3->X3_PICTURE  := "@E 9,999,999.99"
			MsUnlock()
		Endif
	
		If dbSeek("ICK_PERDA")
			RecLock("SX3",.F.)            
			SX3->X3_PICTURE  := "@E 9,999,999.99"
			MsUnlock()
		Endif
	
		If dbSeek("ICK_IMPFIN")
			RecLock("SX3",.F.)            
			SX3->X3_PICTURE  := "@E 9,999,999.99"
			MsUnlock()
		Endif
	
		If dbSeek("ICL_PERDA")
			RecLock("SX3",.F.)            
			SX3->X3_PICTURE  := "@E 9,999,999.99"
			MsUnlock()
		Endif
	
		If dbSeek("ICL_IMPFIN")
			RecLock("SX3",.F.)            
			SX3->X3_PICTURE  := "@E 9,999,999.99"
			MsUnlock()
		Endif
	
		If dbSeek("ICH_CLASSE")
			RecLock("SX3",.F.)
			SX3->X3_USADO  := "€€€€€€€€€€€€€€€"
			SX3->X3_RESERV := "þÀ"
			MsUnlock()       
		Endif

		If dbSeek("ICH_FCS")
			RecLock("SX3",.F.)
			SX3->X3_USADO  := "€€€€€€€€€€€€€€€" //Nao Ultilizado
			SX3->X3_RESERV := "þÀ" // Não Obrigatorio
			MsUnlock()       
		Endif
		
		If dbSeek("ICH_CODQT")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Processo"
			SX3->X3_DESCRIC := "Codigo do Processo"		
			MsUnlock()       
		Endif

		If dbSeek("ICH_PROCES")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Sub-Processo"
			SX3->X3_DESCRIC := "Codigo do Sub-Processo"		
			MsUnlock()       
		Endif

		If dbSeek("ICS_CODPQ")
			RecLock("SX3",.F.)
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "
			SX3->X3_WHEN   := "IIF(INCLUI,.T.,.F.)"
			SX3->X3_VALID  := "ICEA055PQ()"
			SX3->X3_RESERV := "ÇÀ"
			SX3->X3_BROWSE := "S"
			MsUnlock()
		Endif
		  
		If dbSeek("ICS_CODQT")
			RecLock("SX3",.F.)                
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "    
			SX3->X3_TITULO  := "Processo"
			SX3->X3_DESCRIC := "Codigo do Processo"		
			SX3->X3_WHEN   := "IIF(INCLUI,.T.,.F.)"
			SX3->X3_VALID  := "ICEA055PROC()"
			SX3->X3_RESERV := "ÇÀ"
			SX3->X3_BROWSE := "S"
			MsUnlock()
		Endif

		If dbSeek("ICS_PROCES")
			RecLock("SX3",.F.)
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ "    
			SX3->X3_TITULO  := "Sub-Processo"
			SX3->X3_DESCRIC := "Codigo do Sub-Processo"		
			SX3->X3_WHEN   := "IIF(INCLUI,.T.,.F.)"
			SX3->X3_VALID  := "ICEA055SPRO()"
			SX3->X3_RESERV := "ÇÀ"
			SX3->X3_BROWSE := "S"
			MsUnlock()
		Endif
		
		If dbSeek("ICS_OBJCON")
			RecLock("SX3",.F.)
			SX3->X3_USADO  := "€€€€€€€€€€€€€€ " // Usado
			SX3->X3_WHEN   := "IIF(INCLUI,.T.,.F.)"
			SX3->X3_VALID  := "ICEA055OBJ()"
			SX3->X3_RESERV := "ÇÀ"
			SX3->X3_BROWSE := "S"
			MsUnlock()
		Endif

		If dbSeek("ICS_DESCRI")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Aplicacao"
			SX3->X3_DESCRIC := "Aplicacao do Ponto"	
			MsUnlock()
		Endif
		
		If dbSeek("ICT_MODULO")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Ambiente"
			SX3->X3_DESCRIC := "Codigo do Ambiente"		
			SX3->X3_RESERV  := "ÇÀ"      
			MsUnlock()
		Endif
		
		If dbSeek("ICT_FUNCAO")
			RecLock("SX3",.F.)
			SX3->X3_WHEN   := "IIF(INCLUI,.T.,.F.)"
			SX3->X3_RESERV := "ÇÀ"
			MsUnlock()
		Endif

		If dbSeek("ICT_TOPICO")
			RecLock("SX3",.F.)
			SX3->X3_RESERV := "ÇÀ"
			MsUnlock()
		Endif
			
		If dbSeek("ICQ_MODULO")
			RecLock("SX3",.F.)
			SX3->X3_TITULO  := "Ambiente"
			SX3->X3_DESCRIC := "Codigo do Ambiente"		
			SX3->X3_RESERV := "ÇÀ"    //Obrigatorio
			MsUnlock()
		Endif         

		If dbSeek("ICQ_TOPICO")
			RecLock("SX3",.F.)
			SX3->X3_RESERV := "ÇÀ"                                
			MsUnlock()
		Endif
		
		ICEAtuSXB()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ICEAtuSXB ³ Autor ³Cicero Odilio Cruz     ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao ICE                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ICEAtuSXB()   
//  XB_ALIAS XB_TIPO XB_SEQ XB_COLUNA XB_DESCRI XB_DESCSPA XB_DESCENG XB_CONTEM 

Local aSXB   := {}                                       
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}

AAdd( aSXB, {"IC5OBJ","1","01","DB","Pesquisas"          ,"","","IC5"})           
AAdd( aSXB, {"IC5OBJ","2","01","01","Cod.Pesquisa"       ,"","",""})              
AAdd( aSXB, {"IC5OBJ","4","01","01","Cod.Pesquisa"       ,"","","IC5_CODPQ"})
AAdd( aSXB, {"IC5OBJ","4","01","02","Desc.Pesquisa"      ,"","","IC5_DESC"})
AAdd( aSXB, {"IC5OBJ","5","01",""  ,""                   ,"","","IC5->IC5_CODPQ"}) 
AAdd( aSXB, {"IC4OBJ","1","01","DB","Sub-Processos"      ,"","","IC4"})            
AAdd( aSXB, {"IC4OBJ","2","01","02","Codigo Sub-Processo","","",""})               
AAdd( aSXB, {"IC4OBJ","4","01","01","Codigo Sub-Processo","","","IC4_PROCES"})     
AAdd( aSXB, {"IC4OBJ","4","01","02","Descricao"          ,"","","IC4_DESCRI"})     
AAdd( aSXB, {"IC4OBJ","5","01",""  ,""                   ,"","","IC4->IC4_PROCES"})
AAdd( aSXB, {"IC6OBJ","1","01","DB","Processos"          ,"","","IC6"})            
AAdd( aSXB, {"IC6OBJ","2","01","01","Cod.Pesq+Cod.Proc." ,"","",""})               
AAdd( aSXB, {"IC6OBJ","4","01","01","Cod.Processo"       ,"","","IC6_CODQT"})     
AAdd( aSXB, {"IC6OBJ","4","01","02","Descricao"          ,"","","IC6_DESC"})       
AAdd( aSXB, {"IC6OBJ","5","01",""  ,""                   ,"","","IC6->IC6_CODQT"}) 

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(aSXB[i,1]+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])	
			RecLock("SXB",.T.)
	   
			For j:=1 To Len(aSXB[i])		
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j
	  
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AjustaSX3 ³ Autor ³Cicero Odilio Cruz     ³ Data ³12/03/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Liberação altera  ordem dos  campos                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ ICE                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSX3  

Local aArea  := GetArea()
Local nOrder := SX3->(IndexOrd())

DBSelectArea("SX3")
DBSetOrder(2)
If DBSeek("IC5_GESTAO")
	RecLock("SX3", .F.)
	SX3->X3_RESERV := "‡€" //Usado - Torna o campo obrigatorio
	MsUnlock()
EndIf

DBSelectArea("SX3")
DBSetOrder(2)
If DBSeek("ICG_DESCRI")
	RecLock("SX3", .F.)
	SX3->X3_RESERV := "Æ€" //NÆo altera o Uso - Pode alterar ordem
	MsUnlock()
EndIf

If DBSeek("ICG_TIPO")
	RecLock("SX3", .F.)
	SX3->X3_RESERV := "Æ€" //NÆo altera o Uso - Pode alterar ordem
	MsUnlock()
EndIf

If DBSeek("ICG_DESTIP")
	RecLock("SX3", .F.)
	SX3->X3_RESERV := "Æ€" //NÆo altera o Uso - Pode alterar ordem
	MsUnlock()
EndIf

If DBSeek("ICG_CONSEQ")
	RecLock("SX3", .F.)
	SX3->X3_RESERV := "Æ€" //NÆo altera o Uso - Pode alterar ordem
	MsUnlock()
EndIf

If DBSeek("ICG_FATO")
	RecLock("SX3", .F.)
	SX3->X3_RESERV := "Æ€" //NÆo altera o Uso - Pode alterar ordem
	MsUnlock()
EndIf
DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QAA_OPERAD")
	If Upper(Alltrim(SX3->X3_WHEN)) <> "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_OPERAD),.T.,.F.)"
		RecLock("SX3",.F.)            
		SX3->X3_WHEN   := "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_OPERAD),.T.,.F.)"
		MsUnlock()                                      			
	Endif
Endif

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QAA_PARTIC")
	If Alltrim(SX3->X3_WHEN) <> "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_PARTIC),.T.,.F.)"
		RecLock("SX3",.F.)            
		SX3->X3_WHEN   := "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_PARTIC),.T.,.F.)"
		MsUnlock()                                      			
	Endif	
Endif

DbSelectArea("SX3")
DbSetOrder(2)
If DbSeek("QAA_RECUR")
	If Alltrim(SX3->X3_WHEN) <> "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_RECUR),.T.,.F.)"
		RecLock("SX3",.F.)            
		SX3->X3_WHEN   := "INCLUI .OR. IF(ALTERA .AND. EMPTY(QAA->QAA_RECUR),.T.,.F.)"
		MsUnlock()                                      			
	Endif	
Endif

DbSelectArea("SX3")
DbSetOrder(2)
If dbSeek("IC2_MAT") .AND. SX3->X3_TAMANHO <> TamSx3("QAA_MAT")[1]
   RecLock("SX3",.F.)
   SX3->X3_TAMANHO := TamSx3("QAA_MAT")[1] 
   SX3->X3_PICTURE  := REPLICATE('9', TamSx3("QAA_MAT")[1] )
   SX3->(MsUnlock())
   X31UpdTable ("IC2")    
EndIf        

SX3->(dbSetOrder(nOrder))
RestArea(aArea)

Return NIL

