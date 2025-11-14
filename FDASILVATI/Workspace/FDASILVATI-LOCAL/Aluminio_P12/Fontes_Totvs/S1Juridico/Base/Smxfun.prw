#INCLUDE "smxfun.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"
Static aFormBatch:={}
Static cLine	:= ''
Static __aMoeda
Static __aSimbMoeda
Static __aCampos
Static __cSavAlias


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ExistChave³ Autor ³ Jorge Queiroz 	     ³ Data ³	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o criterio de validacao das chaves			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := Existchav(ExpC1,ExpC2,ExpN1,ExpC3)			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 		      ³±±                     
±±³			 ³ ExpC1 = Alias do arquivo a verificar					      ³±±
±±³			 ³ ExpC2 = Chave de pesquisa							      ³±±
±±³			 ³ ExpN1 = Numero da ordem de pesquisa 				  	      ³±±
±±³			 ³ ExpC3 = Help a ser acionado								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function existchav(cAlias,cChave,nOrdem,cHelp)
LOCAL xAlias,nSalvReg,nSavOrd,nRegSeek,lRetorno:=.T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pega o conteudo da variavel caso nao venha como parametro	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(cChave) = "U"
	cChave := &(ReadVar())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva o ALIAS do arquivo ativo								 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
xAlias := Alias()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona o arquivo a ser consultado						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona a ordem escolhida									   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nSavOrd := IndexOrd()
If nOrdem != NIL
	dbSetOrder(nOrdem)
else
	dbSetOrder(1)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva o registro original do arquivo a ser consultado		 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If EOF() .Or. RecC() == 0
	nSalvReg := 0
Else
	nSalvReg := RecN()
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Quando seleciona ordem ele salva a ordem original 			   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case valtype(cChave) == "D"
		dbSeek(xFilial(cAlias)+DTOS(cChave))
	Otherwise
		dbSeek(xFilial(cAlias)+cChave)
End Case
If inclui
	If !Found()
		If nSalvReg > 0
			Go nSalvReg
		EndIf
		dbSetOrder(nSavOrd)
		dbSelectArea(xAlias)
		Return .T.
	Else
		lRetorno := .F.
	EndIf
Else
	If Found()
		nRegSeek := RecNo()
		If nSalvReg > 0
			Go nSalvReg
		EndIf
		dbSetOrder(nSavOrd)
		dbSelectArea(xAlias)
		lRetorno :=Iif( nRegSeek == nSalvReg, .T. , .F. )
	EndIf
EndIf

If !lRetorno
	IF cHelp == NIL
		HELP(2,"JAGRAVADO",STR0001,STR0002) //"Já existe registro com esta informação"###"Troque a chave principal deste registro."
	Else
		HELP(2,"JAGRAVADO",cHelp,"")
	EndIF
End

dbSelectArea(cAlias)
If nSalvReg > 0
	Go nSalvReg
EndIf
dbSetOrder(nSavOrd)
dbSelectArea(xAlias)
Return lRetorno

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ existcpo ³ Autor ³ Jorge Queiroz 		³ Data ³	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o criterio de validacao dos campos				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1:=Existcpo(ExpC1,ExpC2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			  ³±±
±±³			 ³ ExpC1 = Alias do arquivo a verificar						  ³±±
±±³			 ³ ExpC2 = Chave de pesquisa								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ExistCpo(cAlias,cChave,nOrdem)
Local xAlias,nSalvReg,nOldOrder,lRet

If ValType(cChave) == "U"
	cChave := &(ReadVar())
EndIf

xAlias := Alias()

DbSelectArea(cAlias)
nOldOrder := IndexOrd()

If Eof() .Or. RecC() == 0
	nSalvReg := 0
Else
	nSalvReg := RecNo()
EndIf

nOrdem := If(nOrdem == NIL,1,nOrdem)
DbSetOrder(nOrdem)
lRet := DbSeek(xFilial(cAlias)+cChave)

If !lRet
	Help(2,"REGNOIS",STR0003,STR0004) //"Não existe registro relacionado a este código."###"Informe um código que exista no cadastro, ou efetue a implantação no programa de manutenção do cadastro."
EndIf

If nSalvReg > 0
	DbGoTo(nSalvReg)
EndIf

DbSetOrder(nOldOrder)
DbSelectArea(xAlias)

Return( lRet )
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Positivo	³ Autor ³ Jorge Queiroz 		³ Data ³    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se e' positivo                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1 :=   Positivo(ExpC1) 							      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			  ³±±
±±³			 ³ ExpC1 = Campo a verificar								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function Positivo(cTexto)
IF ValType(cTexto) = "U"
	cTexto := &(ReadVar())
EndIF
IF ValType(cTexto) != "N"
	Return .F.
ENDIF
IF cTexto < 0
	HELP(2,"POSIT",STR0005,STR0006) //"Quantidade deste item não pode ser negativa."###"Entre com um valor positivo."
	Return .F.
EndIF
Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Posicione³ Autor ³ Ary Medeiros			³ Data ³ 19/08/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para posicionamento e retorno de um campo de 1 arq. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Posicione(Alias,Ordem,Expressao,Campo) 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGAPLAN 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Posicione(cAlias,nOrdem,cExpr,cCpo,lFilial)
Local cSavAlias := Alias(), cRet

DbSelectArea(cAlias)
DbSetOrder(nOrdem)
DbSeek(cExpr)

cRet := &(cCpo)
DbSelectArea(cSavAlias)
Return cRet  

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ cgc		³ Autor ³ Wagner Xavier 		³ Data ³		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o criterio de validacao dos campos				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1:=cgc(ExpC1) 									      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			  ³±±
±±³			 ³ ExpC1 = Numero do CGC									  ³±±
±±³			 ³ ExpC2 = Variavel de Memoria a ser retornada 				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracoes³ Aline 22/03/99 Inclusao do parametro cVar 			  	  ³±±
±±³Alteracoes³ Thiago 25/05/05 Inclusao do parametro lAviso			  	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function cgc(cCGC, cVar, lAviso)
LOCAL nCnt,i,j,cDVC,nSum,nDIG,cDIG:="",cSavAlias,nSavRec,nSavOrd
Local cFormAnt := cCGC
DEFAULT lAviso := .T.      
//If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM" 
	cCGC := strtran(cCGC, ".", "")
	cCGC := strtran(cCGC, "-", "")
	cCGC := strtran(cCGC, "/", "")
//EndIf
 
cCGC	:= IIF(cCgc  == Nil,&(ReadVar()),cCGC)
cVar  := If(ValType(cVar) = "U", ReadVar(), cVar)
If cCgc == "00000000000000"
		Return .T.
Endif

nTamanho:=Len(AllTrim(cCGC))

cDVC:=SubStr(cCGC,13,2)
cCGC:=SubStr(cCGC,1,12)

FOR j := 12 TO 13
	nCnt := 1
	nSum := 0
	FOR i := j TO 1 Step -1
		nCnt++
		IF nCnt>9;nCnt:=2;EndIf
		nSum += (Val(SubStr(cCGC,i,1))*nCnt)
	Next i
	nDIG := IIF((nSum%11)<2,0,11-(nSum%11))
	cCGC := cCGC+STR(nDIG,1)
	cDIG := cDIG+STR(nDIG,1)
Next j
lRet:=IIF(cDIG==cDVC,.T.,.F.)

IF !lRet
	IF nTamanho < 14
		cDVC:=SubStr(cCGC,10,2)
		cCPF:=SubStr(cCGC,1,9)
		cDIG:=""

		FOR j := 10 TO 11
			nCnt := j
			nSum := 0
			For i:= 1 To Len(Trim(cCPF))
				nSum += (Val(SubStr(cCPF,i,1))*nCnt)
				nCnt--
			Next i
			nDIG:=IIF((nSum%11)<2,0,11-(nSum%11))
			cCPF:=cCPF+STR(nDIG,1)
			cDIG:=cDIG+STR(nDIG,1)
		Next j

		IF cDIG != cDVC .And. lAviso 
			HELP(2,STR0007,STR0008,STR0009) //"CGC"###"Dígito verificador incorreto."###"Entre com um código válido."
		Endif

		lRet:=IIF(cDIG==cDVC,.T.,.F.)
		IF lRet;&cVar:=cCPF+Space(3);EndIF
	Else
		If lAviso 	
			HELP(2,STR0007,STR0008,STR0009) //"CGC"###"Dígito verificador incorreto."###"Entre com um código válido."
	    EndIf
	EndIF
EndIF           
If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|JURI" 
	&(ReadVar()) := cFormAnt
EndIf

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DataValida³ Autor ³ Edson Maricate        ³ Data ³07.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a proxima data util.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³DataValida(dData)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1 = Data a ser verificada                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DataValida(dData,cTipoVenc)
Local aArea     := GetArea()
Local lTeste1	:= lTeste2 := .F.
Default cTipoVenc := "1"

If  cTipoVenc <> "2" //Vencimento Normal - A1_VENCIM
	Do While .T.   
		lTeste1 := lTeste2 := .F.
		If StrZero(Dow(dData),1,0)$"71"
			dData++
		Else
			lTeste1 := .T.
		Endif             
		
		dbSelectArea("SA7")
		dbSetOrder(1)
		
		If dbSeek(xFilial("SA7")+StrZero(Day(dData),2)+StrZero(Month(dData),2)+StrZero(Year(dData),4))
			dData++
		ElseIf dbSeek(xFilial("SA7")+StrZero(Day(dData),2)+StrZero(Month(dData),2)+Space(4))
			dData++				
		Else
			lTeste2 := .T.
		Endif          
		If lTeste1 .and. lTeste2
			Exit
		EndIf
	Enddo
Else //Vencimento Antecipado - A1_VENCIM
	Do While .T.   
		lTeste1 := lTeste2 := .F.
		If StrZero(Dow(dData),1,0)$"71"
			dData--
		Else
			lTeste1 := .T.
		Endif             
		
		dbSelectArea("SA7")
		dbSetOrder(1)
		
		If dbSeek(xFilial("SA7")+StrZero(Day(dData),2)+StrZero(Month(dData),2)+StrZero(Year(dData),4))
			dData--
		ElseIf dbSeek(xFilial("SA7")+StrZero(Day(dData),2)+StrZero(Month(dData),2)+Space(4))
			dData--				
		Else
			lTeste2 := .T.
		Endif          
		If lTeste1 .and. lTeste2
			Exit
		EndIf
	Enddo
EndIf

RestArea( aArea )
Return dData

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GetArea()³ Autor ³ Fernando G/Sergio	    ³ Data ³ 07/10/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Guarda a area de trabalho				    			  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpA1 := GetArea()										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJAXFUN 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ ExpA1 										    		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function GetArea(cAlias)

If cAlias<>Nil .And. cAlias==Alias()
	Return( { Alias(), IndexOrd(), Nil } )
Else
	Return( { Alias() , IndexOrd() , RecNo() })
EndIf

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³RestArea()³ Autor ³ Fernando G/Sergio	    ³ Data ³ 07/10/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Restaura a area de trabalho								  ³±±
±±³			 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ RestArea( ExpA1 ) 										  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ LOJAXFUN 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³ ExpA1 -> Vetor contEndo a area ( retornado pela GetArea() )³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function RestArea( aArea )
If !Empty(aArea[ 1 ] )
    If Select(aArea[ 1 ]) > 0
	   DbSelectArea( aArea[ 1 ] )
	   DbSetOrder( aArea[ 2 ] )
	   If ( aArea[ 3 ] <> Nil .And. aArea[ 3 ] <> RecNo() ) // Melhoria de Performace para o Top Connect
		  DbGoTo( aArea[ 3 ] )
	   EndIf
	Endif   
EndIf
Return( nil )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ entre 	³ Autor ³ Jorge Queiroz 		³ Data ³	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o criterio de validacao dos campos				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1:=Entre(ExpX1,ExpX2,ExpC1)							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			  ³±±
±±³			 ³ ExpX1 = Expressao a comparar >=							  ³±±
±±³			 ³ ExpX2 = Expressao a comparar <=							  ³±±
±±³			 ³ ExpC1 = Nome do Campo									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function Entre(xOper1,xOper2,cCampo)

IF ValType(cCampo) = "U"
	cCampo := &(ReadVar())
ENDIF

If (cCampo<xOper1).OR.(cCampo>xOper2)
	Return .F.
Endif
Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Pertence ³ Autor ³ Jorge Queiroz 		³ Data ³		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Processa o criterio de validacao dos campos				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1 :=  Pertence(ExpC1,ExpC2)							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 	    	  ³±±
±±³			 ³ ExpC1 = Campo a verificar								  ³±±
±±³			 ³ ExpC2 = String onde deve estar contida a ExpC1			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function Pertence(cString,cCampo)
LOCAL cElem
IF cCampo == nil
	cCampo := &(ReadVar())
ENDIF
IF ValType(cCampo) = "N"
	While Len(cString) > 0
		cElem:=Parse(@cString)
		IF Val(cElem) = cCampo
			Return .T.
		Endif
	End
	cCampo:=" "
ENDIF
If !(cCampo$cString)
	Return .F.
Endif
Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SmAtuSalBco³ Autor ³ Edson Maricate       ³ Data ³07.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa a atualizacao dos saldos bancarios.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³SmAtuSalBco(ExpC1,ExpC2,ExpC3,ExpD4,ExpN5,ExpC6             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Codigo do Banco                                     ³±±
±±³          ³ExpC2 = Codigo da Agencia                                   ³±±
±±³          ³ExpC3 = Codigo da Conta                                     ³±±
±±³          ³ExpD4 = Data do Pagamento                                   ³±±
±±³          ³ExpN5 = Valor a ser atualizado                              ³±±
±±³          ³ExpC6 = Operacao : "+" ou "-"                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmAtuSalBco( cBanco, cAgencia, cConta, dData, nValor, cSinal )

Local aAreaSE5		:= SE5->(GetArea())
Local aAreaSA6		:= SA6->(GetArea())
Local aArea			:= GetArea()
Local lAppEnd		:=.F.
Local nSalIni		:= 0
Local cTpCat		:= ""
Local cFilCod       := ""

SED->(dbSetOrder(1))
If SED->(dbSeek(xFilial("SED")+SE5->E5_CODCAT))
	cTpCat := SED->ED_TPCART
EndIf

If !Empty(cBanco) .And. !(cTpCat$"890")
	dbSelectArea( "SA6" )
	dbSetOrder(1)
	If !(dbSeek( xFilial("SA6")+cBanco+cAgencia+cConta ) )
		Reclock( "SA6", .T. )
		SA6 -> A6_FILIAL    := xFilial("SA6")
		SA6 -> A6_BANCO	 	:= cBanco
		SA6 -> A6_AGENCIA	:= cAgencia
		SA6 -> A6_CONTA		:= cConta
		SA6 -> A6_NOME   	:= "."
		MsUnlock()
	End
	
	cFilCod := xFilial("SE8")
	dbSelectArea("SE8")
	dbSetOrder(1)
	DbSeek(cFilCod+cBanco+cAgencia+cConta+DtoS(dData),.T.)
	If SE8->E8_DATA != dData .or. Eof() .or. SE8->E8_FILIAL+SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA != cFilCod+cBanco+cAgencia+cConta
		lAppEnd := .T.
		DbSkip(-1)
		If SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA == cBanco+cAgencia+cConta .and. dData >= SE8->E8_DATA
			nSalIni := SE8->E8_VALOR
		Else
			nSalIni := 0
		EndIf
	Else
		nSalIni := SE8->E8_VALOR
	EndIf
	RecLock("SE8",lAppEnd)
	If lAppEnd
		SE8->E8_BANCO	:= cBanco
		SE8->E8_AGENCIA	:= cAgencia
		SE8->E8_CONTA	:= cConta
		SE8->E8_DATA	:= dData
		SE8->E8_FILIAL  := xFilial("SE8")
	EndIf
	SE8->E8_VALOR := nSalini + if(cSinal=="+",nValor,nValor*-1)
	MsUnlock()
	dbSkip()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recalcula os saldos do diante em diante, se necess rio. 	 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !Eof().and. SE8->E8_FILIAL+SE8->E8_BANCO+SE8->E8_AGENCIA+SE8->E8_CONTA==cFilCod+cBanco+cAgencia+cConta
		Reclock("SE8",.F.)
		If cSinal == "+"
			SE8->E8_VALOR += nValor
		Else
			SE8->E8_VALOR -= nValor
		End
		MsUnlock()
		DbSkip()
	End
EndIf

RestArea(aAreaSE5)
RestArea(aAreaSA6)
RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³BrwLegenda   ³Rev.  ³ Edson Maricate      ³ Data ³ 04/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Janela contendo uma legenda das cores para mBrowse.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³BrwLegenda(cTitulo,cMensagem,aCores)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cTitulo    :Titulo da Janela                                ³±±
±±³          ³cMensagem  :Mensagem exibida                                ³±±
±±³          ³aCores     :Array contendo as cores                         ³±±
±±³          ³nXSize     :Tamanho do Bitmap para ajuste da mensagem       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION BrwLegenda(cTitulo,cMensagem,aCores,nXSize)

Local ny       := 0
Local nx       := 0
Local aBmp[Len(aCores)]
Local aSays[Len(aCores)]
Local oDlgLeg
                            
Default  nXSize := 14

DEFINE MSDIALOG oDlgLeg FROM 0,0 TO (Len(aCores)*20)+50,304 TITLE cTitulo  PIXEL 
oDlgLeg:bLClicked:= {||oDlgLeg:End()}
DEFINE FONT oBold NAME "Arial" SIZE 0, -13 BOLD
@ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlgLeg SIZE 35,155 NOBORDER WHEN .F. PIXEL
@ 11 ,35  TO 13 ,400 LABEL '' OF oDlgLeg PIXEL
@ 3  ,37  SAY cMensagem Of oDlgLeg PIXEL SIZE 35 ,9 FONT oBold
For nx := 1 to Len(aCores)
	@ 19+((nx-1)*10),44 BITMAP aBmp[nx] RESNAME aCores[nx][1] of oDlgLeg SIZE 20,20 NOBORDER WHEN .F. PIXEL
	@ 19+((nx-1)*10),(nXSize/2) + 47 SAY If((ny+=1)==ny,aCores[ny][2]+If(ny==Len(aCores),If((ny:=0)==ny,"",""),""),"") of oDlgLeg PIXEL
Next
ny := 0

ACTIVATE MSDIALOG oDlgLeg CENTERED

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ SetPrvt  º Autor ³ Luiz Carlos Vieira º Data ³Mon  26/07/99º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Criacao de variaveis para compatibilizacao Rdmake          º±±
±±º          ³ O unico parametro recebido e uma lista de variaveis separa º±±
±±º          ³ das por virgula (,). Toda variavel tem sua existencia checaº±±
±±º          ³ da (verificando se nao e uma variavel do Siga utilizada no º±±
±±º          ³ programa) antes da criacao no escopo anterior.             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Conversao de Rdmakes atraves do Siga Advanced Protheus IDE º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SetPrvt(cVarList)
Local nP,cVar
Local lRet := .F.

If cVarList == nil .Or. AllTrim(cVarList) == ""
    Return(lRet)
Endif

nP := At(",",cVarList)

While nP <> 0
    cVar := Substr(cVarList,1,nP-1)
    If "U" $ Type(cVar)
        _SetOwnerPrvt(cVar,Nil)
        lRet := .T.
    Endif
    cVarList := Substr(cVarList,nP+1)
    nP       := At(",",cVarList)
EndDo

If AllTrim(cVarList) <> ""
	If "U" $ Type(cVarList)
		_SetOwnerPrvt(cVarList,Nil)
    	lRet := .T.
    Endif
Endif

Return(lRet)


Function MontaBlock( cBlock )
Return (&cBlock)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ CriaVar	³ Autor ³ Marcelo Pimentel      ³ Data ³ 10.01.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Cria uma variavel de acordo com Dicion rio de Dados.		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ CriaVar( ExpC1,ExpC2,ExpC3,ExpC4 )    	     			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Alias do campo               					  ³±±
±±³          ³ ExpC2 : Nome do campo dicion rio 						  ³±±
±±³          ³ ExpC3 : Alias utilizado           						  ³±±
±±³			 ³ ExpC4 : Lado para inicializa‡„o padr„o 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CriaVar( cAlias,cCampo,lInitPad,cLado )
Local xConteudo
Local nPos			:= 0
Local nSize			:= 0
Local cTipo			:= ''
DEFAULT lInitPad	:= .T.
DEFAULT cLado		:= "L"
DEFAULT cAlias		:= Alias()

If __aCampos == Nil .Or. __cSavAlias!=cAlias
	__aCampos	:= FieldList(cAlias)
	__cSavAlias	:= cAlias
EndIf

nPos := Ascan(__aCampos,	{|x| AllTrim(x[SD_FFIELD]) == AllTrim(cCampo) } )

If nPos > 0               
	cTipo    := __aCampos[nPos][SD_FTYPE]
	nSize    := __aCampos[nPos][SD_FSIZE]
	cInitPad := &(__aCampos[nPos][SD_FINITPAD])

	If cTipo == "C"
		xConteudo	:= Space(nSize)
	ElseIf cTipo == "N"
		xConteudo	:= 0
	ElseIf cTipo == "L"
		xConteudo	:= .F.
	ElseIf cTipo == "D"
		xConteudo	:= Ctod("")
	Else
		xConteudo	:= ""
	EndIf

	If lInitPad .And. !Empty(cInitPad)
		xConteudo := cInitPad
		If cTipo == "C"
			xConteudo += Space( nSize - Len ( xConteudo ) )
			If cLado == "L"
				xConteudo := PadL( xConteudo, nSize )
			ElseIf cLado == "C"
				xConteudo := PadC( xConteudo, nSize )
			Else
				xConteudo := PadR( xConteudo, nSize )
			EndIf
		EndIf
	EndIf
Else
	Help(2,"NOCPODIC",STR0040+cCampo,STR0041) //"Não existe este campo cadastrado no Dicionário de dados, portanto não poderá ser utilizado : "###"Utilize campo cadastrado no Dicionário."
EndIf
Return( xConteudo )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FieldDIC ³ Autor ³ Marcelo Pimentel      ³ Data ³ 10/01/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o conteudo de um elemento do array do Dicionario.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 : Campo para retorno conteudo.                       ³±±
±±³          ³ ExpC2 : Posicao da Estrutura do Campo. Conforme Segue:     ³±±
±±³          ³         SD_FFIELD		1   ==> Campo                     ³±±
±±³          ³         SD_FTYPE			2	==> Tipo                      ³±±
±±³          ³         SD_FSIZE			3	==> Tamanho                   ³±±
±±³          ³         SD_FDECIMAL		4	==> Decimal                   ³±±
±±³          ³         SD_FTITLE		5	==> Titulo                    ³±±
±±³          ³         SD_FDESC			6	==> Descricao                 ³±±
±±³          ³         SD_FPICTURE		7	==> Picture                   ³±±
±±³          ³         SD_FCOMBOBOX		10	==> ComboBox                  ³±±
±±³          ³         SD_FINITPAD		11	==> Inic. padrao              ³±±
±±³          ³         SD_FVALID		14	==> Validacao                 ³±±
±±³          ³         SD_FWHEN			15	==> When                      ³±±
±±³          ³         SD_FTRIGGER		16	==> Gatilhos                  ³±±
±±³          ³         SD_FFOLDER		17	==> Pasta                     ³±±
±±³          ³ ExpC3 : Alias do campo.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Small ERP                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FieldDIC( cCampo,nPosicao, cAlias )
Local nPos		:= 0
Local cConteudo := ''

If __aCampos == Nil .Or. __cSavAlias!=cAlias
	__aCampos	:= FieldList(cAlias)
	__cSavAlias	:= cAlias
EndIf

nPos := Ascan(__aCampos,	{|x| AllTrim(x[SD_FFIELD]) == AllTrim(cCampo) } )

If nPos > 0
	cConteudo := __aCampos[nPos][nPosicao]
EndIf
Return( cConteudo )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Parse    ³ Autor ³ Wilson Godoy          ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Quebra um campo separado por virgulas em seus valores      ³±±
±±³          ³ elementares                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpC1 := Parse(ExpC2)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Expressao separada por virgulas                    ³±±
±±³          ³ ExpC2 = Campo devolvido                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION parse(cEntrada,cChar)
LOCAL cSaida,nK
cChar := If(cChar==NIL,"",cChar)
nK=AT(',',cEntrada)
IF nK > 0
   cSaida=ALLTRIM(SUBSTR(cEntrada,1,nK-1))
   cEntrada =ALLTRIM(SUBSTR(cEntrada,nK+1))
Else
   cSaida=TRIM(cEntrada)
   cEntrada := ""
Endif
cSaida := cChar+cSaida+cChar
RETURN cSaida
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MsAdvSize  ³ Autor ³ Sergio Silveira      ³ Data ³24/08/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a area util das janelas padrao Protheus            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := MsAdvSize( [ ExpL1 ], [ ExpL2 ], [ ExpN1 ] )      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 -> Enchoicebar .T. ou .F.                            ³±±
±±³          ³ ExpL2 -> Retorna janela padrao siga                        ³±±
±±³          ³ ExpN1 -> Tamanho minimo ( altura )                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 -> Dimensoes da janela / area de trabalho            ³±±
±±³          ³     1 -> Linha inicial area trabalho                       ³±±
±±³          ³     2 -> Coluna inicial area trabalho                      ³±±
±±³          ³     3 -> Linha final area trabalho                         ³±±
±±³          ³     4 -> Coluna final area trabalho                        ³±±
±±³          ³     5 -> Coluna final dialog                               ³±±
±±³          ³     6 -> Linha final dialog                                ³±±
±±³          ³     7 -> Linha inicial dialog                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Small ERP                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MsAdvSize( lEnchoiceBar, lPadraoSiga , nMinY )

Local aReturn      := Array( 7 )
Local oWnd		:= GetMainWnd()
Local nSizeBar     := 0
Local nTopDlg      := 120
Local nRightDlg    := 0
Local nBottomDlg   := 0 
Local nBarHeight   := 12
Local nDecreaseY   := 0 
Local nAdjustX     := 16 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi criada a MainWindow      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ      
lEnchoiceBar := If( ValType( lEnchoiceBar ) =="L", lEnchoiceBar, .T. )
lPadraoSiga  := If( ValType( lPadraoSiga  ) =="L", lPadraoSiga , .F. )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento diferenciado para MDI e normal³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nTopDlg    := 17
nAdjustX   := 10

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza coordenadas da MainWindow       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWnd:CoorsUpdate()

nRightDlg    := oWnd:nRight  - oWnd:nLeft - nAdjustX 
nBottomDlg   := oWnd:nBottom - oWnd:nTop  - 51

nMinY		 := If( ValType( nMinY ) == "N", nMinY,  0 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Janela padrao siga                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPadraoSiga
	nRightDlg  := 632
	nBottomDlg := 426 - 17
	nTopDlg    := 136
EndIf 	

If ( nBottomDlg - nTopDlg ) < nMinY
//	nTopDlg := nBottomDlg - nMinY
	nBottomDlg := nTopDlg + nMinY
EndIf

nSizeBar := If( lEnchoiceBar, nBarHeight, 0 )

aReturn := { 0, nSizeBar, nRightDlg / 2, ( nBottomDlg  - nTopDlg - nDecreaseY ) / 2, nRightDlg, nBottomDlg, nTopDlg }

Return aReturn

Function OldMsAdvSize( lEnchoiceBar, lPadraoSiga , nMinY)

Local nSizeBar		:= 0  
Local nTopDlg		:= 120
Local nRightDlg		:= 0
Local nBottomDlg	:= 0
Local oWnd			:= GetMainWnd()
DEFAULT nMinY		:= 480

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza coordenadas da MainWindow       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oWnd:CoorsUpdate() 

nRightDlg    := oWnd:nRight  - oWnd:nLeft - 16
nBottomDlg   := oWnd:nBottom - oWnd:nTop  - 34   

lEnchoiceBar := If( ValType( lEnchoiceBar ) =="L", lEnchoiceBar, .T. ) 
lPadraoSiga  := If( ValType( lPadraoSiga  ) =="L", lPadraoSiga , .F. ) 
nMinY		 := If( ValType( nMinY ) 		 =="N", nMinY       ,  0 )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Janela padrao siga                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lPadraoSiga 
	nRightDlg  := 632
	nBottomDlg := 426
	nTopDlg    := 136 
EndIf 	

If ( nBottomDlg - nTopDlg ) < nMinY
	nTopDlg := nBottomDlg - nMinY
EndIf

nSizeBar := If( lEnchoiceBar, 12, 0 ) 

Return( { 0, nSizeBar, nRightDlg / 2, ( nBottomDlg  - nTopDlg ) / 2, nRightDlg, nBottomDlg , nTopDlg } )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MsObjSize  ³ Autor ³ Sergio Silveira      ³ Data ³24/08/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo automatico de dimensoes de objetos (altura/largura)³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := MsObjSize( ExpA2, ExpA3, [ ExpL1 ], [ ExpL2 ] )   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA2 -> Area de trabalho                                  ³±±
±±³          ³ ExpA3 -> Definicoes de objetos                             ³±± 
±±³          ³    1 - Tamanho X    / 2 - Tamanho Y  / 3 - Dimensiona X    ³±± 
±±³          ³    4 - Dimensiona Y / 5 - Retorna dimensoes X e Y ao inves ³±± 
±±³          ³       de linha / coluna final                              ³±± 
±±³          ³ ExpL1 -> Mantem a proporcao dos objetos                    ³±± 
±±³          ³ ExpL2 -> Indica calculo de objetos horizontais             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 -> Array com as posicoes de cada objeto              ³±±
±±³          ³     1 -> Linha inicial                                     ³±±
±±³          ³     2 -> Coluna inicial                                    ³±±
±±³          ³     3 -> Linha final                                       ³±±
±±³          ³     4 -> Coluna final Ou:                                  ³±±
±±³          ³     Caso seja passado o elemento 5 de cada definicao de    ³±±
±±³          ³     objetos como .t. o retorno sera:                       ³±±
±±³          ³     3 -> Tamanho da dimensao X                             ³±±
±±³          ³     4 -> Tamanho da dimensao Y                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MsObjSize( aArea, aObjects, lProp, lLateral )
LOCAL aPosObj     := {}
LOCAL nXStart     := aArea[ 1 ] 
LOCAL nYStart     := aArea[ 2 ]
LOCAL nXSize      := aArea[ 3 ] - aArea[ 1 ]
LOCAL nYSize      := aArea[ 4 ] - aArea[ 2 ] 
LOCAL nXInter     := aArea[ 5 ]
LOCAL nYInter     := aArea[ 6 ]        
LOCAL nTotYInter  := 0 
LOCAL nQtdDimen   := 0
LOCAL nTotYNDimen := 0 
LOCAL nTotYDimen  := 0 
LOCAL nTotXInter  := 0 
LOCAL nTotXNDimen := 0 
LOCAL nTotXDimen  := 0 
LOCAL nLoop       := 0 
LOCAL nYPosObj    := 0 
LOCAL nXPosObj    := 0                       
LOCAL nXSizeObj   := 0                        
LOCAL nYSizeObj   := 0                               
LOCAL nXBorda     := 0 
LOCAL nYBorda     := 0 

If Len( aArea ) > 7 
	nXBorda  := aArea[ 7 ] 
	nYBorda  := aArea[ 8 ] 
Else
	nXBorda  := aArea[ 5 ] 
	nYBorda  := aArea[ 6 ] 
EndIf 
lProp    := If( ValType( lProp )    == "L", lProp   , .F. ) 
lLateral := If( ValType( lLateral ) == "L", lLateral, .F. ) 

If lLateral 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo dos objetos horizontais                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotXInter := ( Len( aObjects ) - 1 ) * nXInter   
	nTotXInter += nXBorda * 2 
	
	nXSize -= nTotXInter               
	
	nQtdDimen   := 0 
	nTotXNDimen := 0 
	
	For nLoop := 1 to Len( aObjects ) 
		If !aObjects[ nLoop, 3 ]
	       	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula espaco nao dimensionavel x                           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTotXNDimen  += aObjects[ nLoop, 1 ]	                       
		Else	
			nQtdDimen ++		
	       	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Calcula soma x dos dimensionaveis                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nTotXDimen += aObjects[ nLoop, 1 ]	                       		
		EndIf 
	Next nLoop
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula x dos dimensionaveis                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lProp 
		nXDimen := ( nXSize - nTotXNDimen ) / nQtdDimen
	EndIf 	
	    
	aPosObj := {} 
	
	nPosXAtu := nXStart 
	
	For nLoop := 1 To Len( aObjects )
	                                                    
		nPosXAtu += If( nLoop == 1, nXBorda, nXInter ) 
		nXPosObj   := nPosXAtu 
		
		nYPosObj   := nYStart + nYBorda
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se permite dimensionar Y                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If 	aObjects[ nLoop, 4 ]  
			nYSizeObj := nYSize - nYBorda * 2 
		Else 			
			nYSizeObj := aObjects[ nLoop, 2 ] 		
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se permite dimensionar x                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If 	aObjects[ nLoop, 3 ]
			If lProp                
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Proporcional                                                 ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nXSizeObj := ( aObjects[ nLoop, 1 ] / nTotXDimen ) * ( nXSize - nTotXNDimen ) 
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Tamanhos iguais                                              ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nXSizeObj := nXDimen
			EndIf			
		Else 			
			nXSizeObj := aObjects[ nLoop, 1 ] 		
		EndIf
		
		If Len( aObjects[ nLoop ] ) == 5
			aObjects[ nLoop, 5 ] := If( ValType( aObjects[ nLoop, 5 ] ) == "L", aObjects[ nLoop, 5 ], .F. ) 
			If aObjects[ nLoop, 5 ] 
				AAdd( aPosObj, { nYPosObj, nXPosObj, nXSizeObj, nYSizeObj } ) 		
			Else
				AAdd( aPosObj, { nYPosObj, nXPosObj, nYSizeObj + nYPosObj, nXSizeObj + nXPosObj } ) 
			EndIf			
		Else	
			AAdd( aPosObj, { nYPosObj, nXPosObj, nYSizeObj + nYPosObj, nXSizeObj + nXPosObj } ) 	
		EndIf		
	
		// AAdd( aPosObj, { nYPosObj, nXPosObj, nYSizeObj + nYPosObj, nXSizeObj + nXPosObj } ) 
	    
		nPosXAtu += nXSizeObj 
	
	Next nLoop 

Else 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calculo dos objetos verticais ( padrao siga )                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTotYInter := ( Len( aObjects ) - 1 ) * nYInter   
	nTotYInter += nYBorda * 2 
	
	nYSize -= nTotYInter               
	
	nQtdDimen   := 0 
	nTotYNDimen := 0 
	
	For nLoop := 1 to Len( aObjects ) 
		If !aObjects[ nLoop, 4 ]
			// Calcula espaco nao dimensionavel y 
			nTotYNDimen  += aObjects[ nLoop, 2 ]	                       
		Else	
			nQtdDimen ++		
			// Calcula soma y dos dimensionaveis 
			nTotYDimen += aObjects[ nLoop, 2 ]	                       		
		EndIf 
	Next nLoop
	
	// Calcula y dos dimensionaveis 
	
	If !lProp 
		nYDimen := ( nYSize - nTotYNDimen ) / nQtdDimen
	EndIf 	
	    
	aPosObj := {} 
	
	nPosYAtu := nYStart 
	
	For nLoop := 1 To Len( aObjects )
	
		nPosYAtu += If( nLoop == 1, nYBorda, nYInter ) 
		
		nYPosObj   := nPosYAtu 
		nXPosObj   := nXStart + nXBorda	
	
		// Se permite dimensionar X 
			             
		If 	aObjects[ nLoop, 3 ]  
			nXSizeObj := nXSize - nXBorda * 2 
		Else 			
			nXSizeObj := aObjects[ nLoop, 1 ] 		
		EndIf
		
		// Se permite dimensionar Y 
	
		If 	aObjects[ nLoop, 4 ]
			If lProp   
				// Proporcional 	
				nYSizeObj := ( aObjects[ nLoop, 2 ] / nTotYDimen ) * ( nYSize - nTotYNDimen ) 
			Else
				// Tamanhos iguais 			
				nYSizeObj := nYDimen
			EndIf			
		Else 			
			nYSizeObj := aObjects[ nLoop, 2 ] 		
		EndIf
		
  		If Len( aObjects[ nLoop ] ) == 5
			aObjects[ nLoop, 5 ] := If( ValType( aObjects[ nLoop, 5 ] ) == "L", aObjects[ nLoop, 5 ], .F. ) 
			If aObjects[ nLoop, 5 ] 
				AAdd( aPosObj, { nYPosObj, nXPosObj, nXSizeObj, nYSizeObj } ) 		
			Else
				AAdd( aPosObj, { nYPosObj, nXPosObj, nYSizeObj + nYPosObj, nXSizeObj + nXPosObj } ) 
			EndIf			
		Else	
			AAdd( aPosObj, { nYPosObj, nXPosObj, nYSizeObj + nYPosObj, nXSizeObj + nXPosObj } ) 	
		EndIf		

		nPosYAtu += nYSizeObj 
	
	Next nLoop 

EndIf
Return( aPosObj )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MsGetPos   ³ Autor ³ Edson Maricate       ³ Data ³24/08/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo automatico de dimensoes de objetos GET             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MsObjGetPos(nSizeAtu,nSizeDef,aPosDef)
Local aRet	:= aClone(aPosDef)
Local ny 	:= 0
Local nx 	:= 0

For nx := 1 to Len(aPosDef)
	For ny := 1 to (Len(aPosDef[nx]))
		aRet[nx,ny] := aPosDef[nx,ny]*(nSizeAtu/nSizeDef)
	Next
Next
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³BuildAcols ³ Autor ³ Marcelo Pimentel     ³ Data ³22/01/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta Acols 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ BuildAcols(ExpC1,ExpN1,ExpC2,ExpA1,ExpB1)				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpO1 = Alias                                              ³±±
±±³          ³ ExpB1 = Ordem                                              ³±±
±±³          ³ ExpB2 = Chave de Pesquisa                                  ³±±
±±³          ³ ExpA1 = Array com aHeader                                  ³±±
±±³          ³ ExpB1 = Code Block de Condicao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna array com Acols                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Small ERP                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BuildAcols(cAlias,nOrdem,cChave,aHeader,bCondic,lSoftLock,oGetDPar) 

Local nUsado      := Len(aHeader)
Local nC	         := 0
Local nAcols		:= 0
Local aRecNo		:= {}
Local lContinua   := .T.
Local lGetDPar    := ValType( oGetDPar ) == "O" 

DEFAULT lSoftLock	:= .F.

dbSelectArea(cAlias)
dbSetOrder(nOrdem)
If dbSeek(xFilial(cAlias)+cChave)
	While Eval(bCondic) .And. lContinua
		If !lSoftLock .OR. SoftLock(cAlias)
			Aadd(aRecNo,RecNo())
			//carrego as variaveis de memoria por causa dos inicializador padrao
			RegToMemory(cAlias, .F., .T. )
			If lGetDPar 
				Aadd(oGetDPar:aCols,Array(nUsado+1))
				nAcols := Len(oGetDPar:aCols)
				For nC := 1 To nUsado
					If FieldDic(aHeader[nC,2],SD_FVIRTUAL,cAlias)
						oGetDPar:aCols[nAcols,nC] := &( FieldDic(aHeader[nC,2],SD_FINITPAD,cAlias) )
					Else
						oGetDPar:aCols[nAcols,nC] := FieldGet(FieldPos(aHeader[nC,2]))
					EndIf
				Next
				oGetDPar:aCols[nAcols,nUsado+1] := .F.
			Else 				
				Aadd(oGetDados:aCols,Array(nUsado+1))
				nAcols := Len(oGetDados:aCols)
				For nC := 1 To nUsado                                  
					If FieldDic(aHeader[nC,2],SD_FVIRTUAL,cAlias)
						oGetDados:aCols[nAcols,nC] := &( FieldDic(aHeader[nC,2],SD_FINITPAD,cAlias) )
					Else
						oGetDados:aCols[nAcols,nC] := FieldGet(FieldPos(aHeader[nC,2]))
					EndIf
				Next
				oGetDados:aCols[nAcols,nUsado+1] := .F.
			EndIf 	
		Else          
		
			If lGetDPar 
				oGetDPar:aCols := {} 
			Else 			
				oGetDados:aCols := {}
			EndIf	  
			aRecNo			:= {}
			lContinua		:= .F.
		EndIf
		dbSkip()
	EndDo
EndIf

Return aRecNo
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SMSeekSB2³ Autor ³ Edson Maricate         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica a existencia do Armazem e posiciona o SB2.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³SMSeekSB2(cCodProd,cArmazem)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cCodProd : Codigo do Produto                                ³±±
±±³          ³cArmazem : Codigo do Armazem                                ³±± 
±±³          ³cFilEnt  : Filial  										  ³±± 
±±³          ³cFilEnt  : Filial  										  ³±± 
±±³          ³cLote    : Codigo do lote 								  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±  
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR     ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Rafael Almeida  ³03/02/09³      ³Alteracao na chave do SB2 para       ³±±
±±³                 ³        ³      ³utilizar controle de lote.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMSeekSB2(cCodProd,cArmazem,cFilEnt,cLote,dValidade,dFabrica)

Local aAreaSB1	:= SB1->(GetArea())
Local cDescProd := " "
Local cFilSB2   := xFilial("SB2")

DEFAULT cFilEnt := cFilSB2  
Default cLote	:= CriaVar("SB2","B2_LOTE")
Default dValidade := Stod("")       
Default dFabrica := Stod("")       

If Empty(cLote)                            
	cLote	:= CriaVar("SB2","B2_LOTE")
EndIf

If Empty(cFilSB2)
	cFilEnt := cFilSB2
EndIf

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+cCodProd)      
If !SB1->(Eof())
	cDescProd := SB1->B1_DESCRI
EndIf	

dbSelectArea("SB2")
dbSetOrder(1)
If !dbSeek(cFilEnt+cCodProd+cArmazem+cLote)
	RecLock("SB2",.T.)
	SB2->B2_FILIAL  := cFilEnt
	SB2->B2_CODPROD := cCodProd
	SB2->B2_DESCRI  := cDescProd 
	SB2->B2_LOCAL   := cArmazem
	SB2->B2_LOTE    := cLote
	SB2->B2_DTVALID := dValidade
	SB2->B2_DTFABRI := dFabrica
	MsUnlock()
EndIf

RestArea(aAreaSB1)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Vazio		³ Autor ³ Eveli Morasco 		³ Data ³		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o campo esta' vazio                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ ExpL1 := Vazio(ExpC1)									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			  ³±±
±±³			 ³ ExpC1 = Campo a verificar								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function Vazio(cTexto)
IF ValType(cTexto) = "U"
	cTexto := &(ReadVar())
EndIF
IF Empty(cTexto)
	Return .T.
EndIF
Return .F.

FUNCTION NoRound(nVal,nCasas,nDif,nWalk)
Return __NoRound(@nVal,@nCasas,@nDif,@nWalk)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SMAvalSC³ Autor ³ Edson Maricate          ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³da Solicitacao de Compras                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³SMAvalSC(nOpcx,cAlias)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³nOpcx : Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³cAlias: Alias do Arquivo de Pedido                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMAvalSC(nOpcx,cAlias)
Local aArea		:= GetArea()

Do Case
	Case nOpcx == 1
		If SMSeekSB2((cAlias)->C1_CODPROD,(cAlias)->C1_LOCAL,"","",StoD(""),StoD(""))
			RecLock("SB2",.F.)
			SB2->B2_SALSC += (cAlias)->C1_QUANT-(cAlias)->C1_QUJE
			MsUnlock()
		EndIf
	Case nOpcx == 2
		If SMSeekSB2((cAlias)->C1_CODPROD,(cAlias)->C1_LOCAL,"","",StoD(""),StoD(""))
			RecLock("SB2",.F.)
			SB2->B2_SALSC -= (cAlias)->C1_QUANT-(cAlias)->C1_QUJE
			MsUnlock()
		EndIf
	Case nOpcx == 3
		/* Nil */
EndCase

RestArea(aArea)
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SMAvalOP³ Autor ³ Marcelo Pimentel        ³ Data ³05.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³da Ordem de Producao                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³SMAvalOP(ExpC1,ExpC2,ExpN1,ExpC3,ExpN2)                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1 = Codigo do Produto                                   ³±±
±±³          ³ExpC2 = Armazem                                             ³±±
±±³          ³ExpN1 = Quantidade                                          ³±±
±±³          ³ExpC3 = Tipo "E" Entrada - "S" Saida                        ³±±
±±³          ³ExpN2 = Opcao - 1 Inclusao , 2 Estorno, 3 Exclusao          ³±±
±±³          ³ExpC3 = Codigo do lote                                      ³±±
±±³          ³ExpD1 = Validade do lote                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMAvalOP(cProduto,cLocal,nQuant,cTipo,nOpcX,cLote,dValidade,dFabrica)
Local aArea		:= GetArea()

Default cLote := CriaVar("SB2","B2_LOTE")
Default dValidade := CtoD("")   
Default dFabrica := CtoD("") 

Do Case
	Case nOpcx == 1
		If SMSeekSB2(cProduto,cLocal,"",cLote,dValidade,dFabrica)
			RecLock("SB2",.F.)
			If cTipo == "E"
				SB2->B2_SALOPE += nQuant
			Else
				SB2->B2_SALOPS += nQuant
			EndIf
			MsUnlock()
		EndIf
	Case nOpcx == 2
		If SMSeekSB2(cProduto,cLocal,"",cLote,dValidade,dFabrica)
			RecLock("SB2",.F.)
			If cTipo == "E"
				SB2->B2_SALOPE -= nQuant
			Else
				SB2->B2_SALOPS -= nQuant
			EndIf
			MsUnlock()
		EndIf
	Case nOpcx == 3
		/* Nil */
EndCase

RestArea(aArea)
Return

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³AtuSB2  ³ Autor ³ Marcelo Pimentel        ³ Data ³04.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³nas Movimentacoes SD3                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³AtuSB2(ExpC1,ExpC2,ExpN1,ExpC3)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1  : Codigo do Produto                                  ³±±
±±³          ³ExpC2  : Local Padrao                                       ³±±
±±³          ³ExpN1  : Quantidade                                         ³±±
±±³          ³ExpC3  : Operacao : "+" ou "-"                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR     ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Rafael Almeida  ³04/02/09³      ³Alteracao na chave do SB2 para       ³±±
±±³                 ³        ³      ³utilizar controle de lote.           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AtuSB2(cProduto,cLocal,nQuant,cSinal,cLote,dValidade,dFabrica)
Local aArea			:= GetArea()      
Default cLote := CriaVar("SB2","B2_LOTE")
Default dValidade := StoD("")
Default dFabrica := StoD("")

If SMSeekSB2(cProduto,cLocal,"",cLote,dValidade,dFabrica)

	RecLock("SB2",.F.)
	SB2->B2_QATU	:= SB2->B2_QATU    + Iif(cSinal=="+",nQuant,nQuant*-1)
	MsUnlock()
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ xMoeda   ³ Autor ³ Wilson Junior         ³ Data ³ 13/03/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para conversao de valores entre Moedas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ nExp4:= xMoeda(nExp1,nExp2,nExp3,dExp1)                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Valor da Moeda de Partida                          ³±±
±±³          ³ nExp2:= Numero da Moeda de Partida                         ³±±
±±³          ³ nExp3:= Numero da Moeda de Destino                         ³±±
±±³          ³ nExp4:= Valor na Moeda de Destino                          ³±±
±±³          ³ dExp1:= Data base da Conversao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION xMoeda(nValor,nMoedp,nMoedd,dData,nDecimal,nTaxap,nTaxad)
Local nValret
dData := Iif(dData == Nil,dDataBase(),dData)
nDecimal:= Iif(nDecimal == Nil,2,nDecimal)
nMoedp:= Iif(nMoedp == Nil,1,nMoedp)
nMoedp:= Iif(nMoedp == 0,1,nMoedp)
nMoedd:= Iif(nMoedd == Nil,1,nMoedd)

nTaxap := Iif(nTaxap==Nil,0,nTaxap)
nTaxad := Iif(nTaxad==Nil,0,nTaxad)

If nMoedd == nMoedp
	nValRet := nValor
Else
	nValRet := (nValor * Iif (nMoedp!=1,Iif(nTaxap==0,RecMoeda(dData,nMoedp),nTaxap) ,1 ))
	nValRet := NoRound (nValRet / Iif (nMoedd!=1, Iif(nTaxad==0,RecMoeda(dData,nMoedd),nTaxad) ,1 ) ,nDecimal)
EndIf
Return (nValRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RecMoeda ³ Autor ³ Claudinei M. Benzi    ³ Data ³ 10/11/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de verIficacao de valor da moeda em detrminada data ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ nExp1:= RecMoeda(dExp1,cExp1)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nExp1:= Retorna valor da moeda solicitada                  ³±±
±±³          ³ dExp1:= Data recebida para posicionamento no Arq. de Moedas³±±
±±³          ³ cExp1:= Moeda a qual deseja-se verIficar o valor           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA370                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

FUNCTION RecMoeda(dData,cMoeda)

Local aArea   	:= GetArea()
Local nMoeda
Local nX, cX

DEFAULT __aMoeda := {CTOD("  /  /  ")}

If ( ValType(cMoeda) = "N" )
	cMoeda := AllTrim(Str(cMoeda,2))
EndIf

If ( Empty(cMoeda) .Or. cMoeda = "0" )
	cMoeda := "1"
EndIf
nMoeda := Val(cMoeda)

If Empty(dData)       // Nao Pediu Nada
	Return 0
EndIf

If nMoeda == 1
	Return 1
EndIf

If __aMoeda[1] == dData
	Return __aMoeda[nMoeda]
EndIf

DbSelectArea("SM2")
If Len(__aMoeda) == 1          // Ainda nao vi o Tamanho do Array
	For nX := 2 to 99
		cX := AllTrim(Str(nX,2,0))
		If FieldPos("M2_MOEDA"+cX) > 0
			AADD(__aMoeda,0)
		Else
			Exit
		EndIf
	Next
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona arquivo SM2 na data mais proxima                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSeek(xFilial("SM2")+DTOS(dData),.T.)
If ( Eof() )
	DbSkip(-1)
EndIf

__aMoeda[1] := dData
For nX := 2 to Len(__aMoeda)
	cX := AllTrim(Str(nX,2,0))
	__aMoeda[nX] := FieldGet(FieldPos("M2_MOEDA"+cX))
Next

RestArea(aArea)

Return( __aMoeda[nMoeda] )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ Condicao ³ Autor ³ Claudinei M. Benzi	  ³ Data ³ 11.02.92	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para avaliar condicao de pagamento 				   	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpA1 := Condicao(ExpN1,ExpC1,ExpN2,ExpD1,ExpN3,ExpA2)	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpA1 = Array contEndo os valores e os vencimentos de cada  ³±±
±±³			 ³ 		  parcela.											   			³±±
±±³			 ³ ExpN1 = Valor total a ser parcelado.						   	³±±
±±³			 ³ ExpC1 = Codigo da condicao de pagamento a ser considerada.  ³±±
±±³			 ³ ExpN2 = Valor do IPI destacado para condicao que obrigue o  ³±±
±±³			 ³ 		  IPI a entrar na 1a parcela. 						   	³±±
±±³			 ³ ExpD1 = Data inicial para considerar desdobramento 		   ³±±
±±³			 ³ ExpN3 = Valor do ICMS Solidario							   		³±±
±±³			 ³ ExpA2 = Array contEndo a sigla e valor dos impostos calcula-³±±
±±³			 ³ 		  dos para os paises Internacionais (MercoSul...)	   ³±±
±±³			 ³ ExpA3 = Array contendo dados semelhantes ao que teria no    ³±±
±±³			 ³ 		  SE6 												   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 								   				³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION Condicao(nValTot,cCond,nValIpi,dData0,nValSolid,aImpVar,aE6)
Local aArr,aElem, cString, dProx, i
Local aVenc := { }, nDup, nValor
Local nValPed,nRegSE6:=SE6->(Recno())
Local nDias,n
Local lVista:=.f.
Local lEntrada := .f.,nDIf:=0
Local aTipo3:={}, nAux3
Local lIPI := .F.
Local aTP8:={},nValTp8:=0
Local cCalcImpV := "N"
Local cE6_CODCND 	:= SE6->E6_CODCND
Local cE6_DDD		:= SE6->E6_DDD
Local cE6_COND		:= SE6->E6_COND
Local cE6_TIPO		:= SE6->E6_TIPO
Local x 			:= 0
Local nC 			:= 0

If aE6 <> NIL
   cE6_CODCND 	:= aE6[1]
   cE6_COND		:= aE6[2]
   cE6_TIPO		:= aE6[3]
   cE6_DDD 		:= If(Empty(aE6[4])," ",aE6[4])
Endif
If dData0 == NIL
	dData0 := dDataBase()
EndIf

If aImpVar == NIL
	aImpVar := {}
EndIf

nValSolid := Iif(nValSolid == Nil,0,nValSolid)
aElem:=aArr:={ }
nValIpi:=Iif(nValIpi==NIL,0,nValIpi)
dbSelectArea("SE6")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Somente dar o seek se o registro corrente for != do desejado. 	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (cE6_CODCND != cCond .Or. Empty(cE6_CODCND)) .and. aE6 == NIL
	DbSeek(xFilial("SE6")+cCond)
	If !Found()
		nDup := 1
		dProx := dData0
		AADD(aVenc,{ dProx , nValTot })
		DbGoTo(nRegSE6)
		Return(aVenc)
	EndIf
   cE6_CODCND 	:= SE6->E6_CODCND
   cE6_COND		:= SE6->E6_COND
   cE6_TIPO		:= SE6->E6_TIPO
   cE6_DDD 		:= SE6->E6_DDD
EndIf

cString:=cE6_COND

While Len(cString) > 0
	AADD(aElem,Parse(@cString))
End

aArr := aClone( aElem )

FOR i:=1 TO Len(aArr)
	aArr[i]:=Val(aArr[i])
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tratamento para o campo E6_DDD												  ³
//³	  D = Data do dia 															  ³
//³	  L = Fora o dia																  ³
//³	  S = Fora a semana															  ³
//³	  Z = Fora a dezena															  ³
//³	  Q = Fora a quinzena														  ³
//³	  F = Fora o mes																  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cE6_TIPO <> "9" .And.;
	cE6_TIPO <> "7"
	If cE6_DDD $ "1 "
		dProx := dData0
	ElseIf cE6_DDD == "2"
		dProx   := dData0 + 1
	ElseIf cE6_DDD == "3"
		nDias   := Dow(dData0)
		If nDias == 7						  // Sabado
			dProx := dData0 + 1
		ElseIf nDias == 6 				  // Sexta
			dProx := dData0 + 2
		ElseIf nDias == 5 				  // Quinta
			dProx := dData0 + 3
		ElseIf nDias == 4 				  // Quarta
			dProx := dData0 + 4
		ElseIf nDias == 3 				  // Terca
			dProx := dData0 + 5
		ElseIf nDias == 2 				  // Segunda
			dProx := dData0 + 6
		ElseIf nDias == 1 				  // Domingo
			dProx := dData0 + 7
		EndIf
	ElseIf cE6_DDD == "6"
		nDia := day(dData0)
		nMes := month(dData0)
		nAno := year(dData0)
		If nDia >= 01 .And. nDia <= 10
			nDia := 11
		ElseIf nDia >= 11 .And. nDia <= 20
			nDia := 21
		Else
			nDia := 01
			nMes := nMes + 1
		EndIf
		
		If nMes == 13
			nMes := 01
			nAno := nAno + 1
		EndIf
		nDia	  := strzero(nDia,2)
		nMes	  := strzero(nMes,2)
		nAno	  := substr(lTrim(str(nAno)),3,2)
		dProx   := CtoD(nDia+"/"+nMes+"/"+nAno,"ddmmyy")
	ElseIf cE6_DDD == "4"
		nMes := month(dData0)
		nAno := year (dData0)
		If day(dData0) > 15
			nDia := 01
			nMes		:= nMes + 1
		Else
			nDia := 16
		EndIf
		If nMes == 13
			nMes		:= 01
			nAno := nAno + 1
		EndIf
		nDia	  := strzero(nDia,2)
		nMes	  := strzero(nMes,2)
		nAno	  := substr(lTrim(str(nAno)),3,2)
		dProx   := CtoD(nDia+"/"+nMes+"/"+nAno,"ddmmyy")
	ElseIf cE6_DDD == "5"
		nDia := 01
		nMes := month(dData0) + 1
		nAno := year (dData0)
		If nMes == 13
			nMes		:= 01
			nAno := nAno + 1
		EndIf
		nDia	  := strzero(nDia,2)
		nMes	  := strzero(nMes,2)
		nAno	  := substr(lTrim(str(nAno)),3,2)
		dProx   := CtoD(nDia+"/"+nMes+"/"+nAno,"ddmmyy")
	EndIf
Else
	dProx := dData0
EndIf

If cE6_TIPO == "1"
	For i:= 1 TO Len(aArr)
		If ( aArr[1] > 0 )
			aArr[i] -= 1
		EndIf
		AADD(aVenc,{ dProx + aArr[i], 0 })
	Next i
ElseIf cE6_TIPO == "2"   
//	For i:= 1 TO Val(Subs(cCond,2,1))
	If Val(Subs(cE6_COND,2,1)) == 0
		Help(2,,STR0090,STR0091)
	Else
		For i:= 1 TO Val(Subs(cE6_COND,2,1))	
			If i == 1
				dProx += (7 * Val(Subs(cE6_COND,1,1)))
			Else
				dProx += (7 * Val(Subs(cE6_COND,3,1)))
			EndIf
			AADD(aVenc,{ dProx , 0 })
		Next i 
	EndIf
ElseIf cE6_TIPO == "3"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Dados do Array - aArr										  ³
	//³	[1] - Numero de duplicatas a gerar					  ³
	//³	[2] - Intervalo entre as duplicatas 				  ³
	//³	[3]...[n] - Dias possiveis de vencimento no mes   ³
	//³		Obs. : Se o primeiro vencto for 00, a primeira ³
	//³				 duplicata sera a vista, caso haja 00 nos³
	//³				 nos outros venctos sera desconsiderado. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If aArr[3] == 00				// Primeira parcela a vista
		nAux3 := 4
		lVista:= .T.
	Else
		nAux3 := 3
	EndIf
	
	For n:=nAux3 To Len(aArr)	// Elimino a parcela 00 e crio array dos possiveis dias vencto
		If aArr[n] != 00
			Aadd(aTipo3,aArr[n])
		EndIf
	Next n
	
	If Len(aTipo3) != 0
		aTipo3:= aSort(aTipo3)		//  Colocar em ordem crescente de vencimentos
		For i:=1 to aArr[1]
			If !lVista
				If i == 1
					dProx+= aArr[2]
				Else
					dProx:= If(Day(++dProx)>30,dProx+1,dProx)
				EndIf
				nDia:= Day(dProx)
				nMes:= Month(dProx)
				nAno:= Year(dProx)
				For n:= 1 to Len(aTipo3)
					If nDia <= aTipo3[n]
						nDia:= aTipo3[n]
						lEntrada:=.T.
						Exit
					EndIf
				Next n
				If !lEntrada
					nDia := aTipo3[1]
					nMes := Iif(++nMes > 12,1 ,nMes)
					nAno := Iif( nMes == 1, ++nAno, nAno)
					lEntrada:= .F.
				EndIf
			Else
				lVista := .F.
				nDia := Day(dProx)
				nMes := Month(dProx)
				nAno := Year(dProx)
			EndIf
			If nDia > Day(LastDay(CTOD("01/"+StrZero(nMes,2)+"/"+StrZero(nAno,4),"ddmmyy")))
				nDia := Day(LastDay(CTOD("01/"+StrZero(nMes,2)+"/"+StrZero(nAno,4),"ddmmyy")))
			EndIf
			dProx := CTOD(StrZero(nDia,2)+"/"+StrZero(nMes,2)+"/"+StrZero(nAno,4),"ddmmyy")
			AADD(aVenc, { dProx , 0 } )
			lEntrada := .F.
		Next i
	Else
		For i:=1 To aArr[1]
			nDia := Day(dProx)
			nMes := Month(dProx)
			nAno := Year(dProx)
			If nDia > Day(LastDay(CTOD("01/"+StrZero(nMes,2)+"/"+StrZero(nAno,4),"ddmmyy")))
				nDia := Day(LastDay(CTOD("01/"+StrZero(nMes,2)+"/"+StrZero(nAno,4),"ddmmyy")))
			EndIf
			dProx := CTOD(StrZero(nDia,2)+"/"+StrZero(nMes,2)+"/"+StrZero(nAno,4),"ddmmyy")
			AADD(aVenc, { dProx , 0 } )
			dProx+=aArr[2]
		Next i
	EndIf
ElseIf cE6_TIPO == "4"
	For i:=1 To aArr[1]
		dProx   += aArr[2]
		For x := 1 to 7
			If Dow(dProx) == aArr[3]
				Exit
			EndIf
			dProx++
		Next i
		AADD(aVenc,{ (dProx), 0 } )
	Next i
ElseIf cE6_TIPO == "5"
	If Len(aArr) == 3
		For i:= 1 TO aArr[2] //Val(Subs(cCond,2,1))
			If i == 1
				dProx += aArr[1]
			Else
				dProx += aArr[3]
			EndIf
			AADD(aVenc,{ dProx , 0 })
		Next i
	Else
		AADD(aVenc,{ dData0 , 0 })
	EndIf
ElseIf cE6_TIPO == "6"
	For i:=1 To aArr[1]
		If i==1
			dProx += aArr[2]
		Else
			dProx   += aArr[4]
		EndIf
		For x:=1 to 7
			If DOW(dProx) == aArr[3]
				Exit
			EndIf
			dProx++
		Next x
		AADD(aVenc,{ (dProx), 0 } )
	Next i
ElseIf cE6_TIPO == "7"
	// Descricao da Condicao de Pagamento Tipo 7
	// Cadastrar na Condicao 13 parametros separados por virgula onde o sistema
	// ira considerar o 1o parametro como o numero de parcelas e os outros 12
	// como as datas fixas de vencimento referente ao mes, ex.:
	// 10,1,2,3,4,5,6,7,8,9,10,11,12 (serao 10 parcelas com vencimento no dia
	// referente ao mes, ou seja o mes 4 vai vencer no dia 4)
	nDia := Day( dData0 )
	nMes := Month( dData0 )
	nAno := Year( dData0 )
	If cE6_DDD == "5"  //Fora o mes
		nMes ++
		nAno := If(nMes > 12, nAno++, nAno)
		nMes := If(nMes>12,1,nMes)
	EndIf
	While Len(aVenc) < aArr[1]  //Numero de Parcelas
		If (Len( aArr ) # 13)
			aAdd( aVenc,{ dData0,0 } )
			Exit
		EndIf
		nDia := aArr[nMes+1]
		If !Empty(aArr[nMes+1])
			If nDia > Day(LastDay(CTOD("01/"+StrZero(nMes,2)+"/"+StrZero(nAno,4),"ddmmyy")))
				nDia := Day(LastDay(CTOD("01/"+StrZero(nMes,2)+"/"+StrZero(nAno,4),"ddmmyy")))
			EndIf
			dProx := CTOD(StrZero(nDia,2)+"/"+StrZero(nMes,2)+"/"+StrZero(nAno,4),"ddmmyy")
			If dProx >= dData0
				AADD(aVenc, { dProx , 0 } )
			EndIf
		EndIf
		nMes ++
		If (nMes > 12)
			nAno++
			nMes := 1
		EndIf
	End
ElseIf cE6_TIPO == "8"
	aTP8:=ArrayTP8(cE6_COND)
	For i := 1 to Len(aTP8)
		AAdd(aVenc,{dProx+aTP8[i][1],Round((nValTot/100)*aTP8[i][2],2)})
		nValTp8 += Round((nValTot/100)*aTP8[i][2],2)
	Next i
	If nValTp8 != nValTot
		aVenc[Len(aVenc)][2] := Round(nValTot - nValTp8,2)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³		Desdobramento dos valores baseado no numero de duplicatas	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nDup:=Len(aVenc)

If !(cE6_TIPO $ "89")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desdobrar valores dos impostos variaveis baseando se campo FB_JNS ³
	//³ de cada imposto correspondente. 											 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄLucasÄÙ
	If cCalcImpV == "S"
		
		nIniLoop := 1
		
		For nC := 1 To Len(aImpVar)
			SFB->( DbSetOrder(1) )
			SFB->( DbSeek(xFilial("SFB")+AllTrim(aImpVar[nC][1])) )
			
			If SFB->FB_JNS $ "JS"
				aVenc[1][2] := If( nC==1,aImpVar[nC][2],aVenc[1][2] + aImpVar[nC][2] )
				nValTot -= aImpVar[nC][2]
				nIniLoop := 2
			EndIf
			If !("S" $ SFB->FB_JNS)
				nIniLoop := 1
			EndIf
		Next nC
		
		If nIniLoop == 2
			nValor := Round( nValTot / (nDup-1) ,2 )
		Else
			nValor := Round( nValTot / nDup ,2 )
		EndIf
		
		For i := nIniLoop TO nDup
			aVenc[i][2] += nValor
		Next i
		
	Else
		
		nIniLoop := 1
		

		If nIniLoop == 2
			nValor := Round( nValTot / (nDup-1) ,2 )
		Else
			nValor := Round( nValTot / nDup ,2 )
		EndIf
		
		For i := nIniLoop TO nDup
			aVenc[i][2] += nValor
		Next i
	EndIf
Else
	If Trim(cE6_COND) == "0"  .and.  nValPed < nValTot
		If Len(aVenc) > 0
			nDup:=Len(aVenc)
			nDIf := nValTot - nValPed
			If NoRound(nDIf,4) > 0
				aVenc[nDup][2] += nDIf
			EndIf
			nDIf := nValIpi / nDup
			If !lIPI
				For i:=1 To nDup
					aVenc[i][2] += nDIf
				Next
			EndIf
		EndIf
	ElseIf Trim(cE6_COND) == "0"  .and.  nValPed >= nValTot
		If Len(aVenc) > 0
			nDup:=Len(aVenc)
			aVenc[nDup][2] -= nValIpi
			nDIf := nValIPI / nDup
			If nValIPI == 0
				aVenc[nDup][2] += nDIf
			Else
				If !lIPI
					For i:=1 To nDup
						aVenc[i][2] += nDIf
					Next
				EndIf
			EndIf
		EndIf
	EndIf
EndIf
SE6->(DbGoTo(nRegSE6))
Return(aVenc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ SmParcela  ³ Autor ³ Edson Maricate      ³ Data ³07.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o Numero da Proxima Parcela                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SmParcela( cParcela )

Return( Soma1(cParcela,1) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ SmSldBanco ³ Autor ³ Edson Maricate      ³ Data ³07.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna o saldo do Banco na data.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SmSldBanco(cBco,cAgencia,cConta,dDtIni)

DbSelectArea("SE8")
dbSetOrder(1)
DbSeek(xFilial("SE8")+cBco+cAgencia+cConta+DtoS(dDtIni),.T.)
If E8_DATA != dDtIni .or. Eof() .or. E8_BANCO+E8_AGENCIA+E8_CONTA != cBco+cAgencia+cConta
	dbSkip(-1)
	If E8_BANCO+E8_AGENCIA+E8_CONTA == cBco+cAgencia+cConta .and. dDtIni >= SE8->E8_DATA
		nSalIni := E8_VALOR
	Else
		nSalIni := 0
	EndIf
Else
	nSalIni := E8_VALOR
EndIf


Return nSalIni

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ PesqPict   ³ Rev . ³ Edson Maricate      ³ Data ³07.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a picture do campo.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PesqPict(cAlias,cCampo)

Local cPicture	:= ''
Local nScan

If __aCampos == Nil .Or. __cSavAlias!=cAlias
	__aCampos	:= FieldList(cAlias)
	__cSavAlias	:= cAlias
EndIf

nScan	:= aScan(__aCampos,{|x| AllTrim(x[SD_FFIELD]) == AllTrim(cCampo) })

If nScan > 0
	cPicture := __aCampos[nScan][SD_FPICTURE]
EndIf

Return( Trim(cPicture) )

//-----------------------------------
Function ChkSAH()

Local aSAH	:= {}
Local nx 	:= 0

dbSelectArea("SAH")

aSAH	:= {;
{"UN",STR0042},; //"UNIDADE"
{"KG",STR0043},; //"QUILOGRAMA"
{"HR",STR0044},; //"HORA"
{"M",STR0045},; //"METRO"
{"M2",STR0046},; //"METRO QUADRADO"
{"M3",STR0047},; //"METRO CUBICO"
{"MI",STR0048},; //"MILHEIRO"
{"L",STR0049},; //"LITRO"
{"ML",STR0050},; //"MILILITRO"
{"MM",STR0051},; //"MILIMETRO"
{"MG",STR0052},; //"MILIGRAMA"
{"FL",STR0053},; //"FOLHAS"
{"CX",STR0054},; //"CAIXA"
{"AR",STR0055},; //"ARROBA"
{"G",STR0056},; //"GRAMA"
{"LB",STR0057},; //"LIBRA"
{"PC",STR0058},; //"PECA"
{"SC",STR0059},; //"SACO"
{"YD",STR0060}} //"JARDA"

For nx := 1 to len(aSAH)
	If !dbSeek(xFilial("SAH")+aSAH[nx][1])
		RecLock("SAH",.T.)
		SAH->AH_FILIAL  := xFilial("SAH")
		SAH->AH_CODUM	:= aSAH[nx][1]
		SAH->AH_DESCRI	:= aSAH[nx][2]
		MsUnlock()
	EndIf
Next
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SMCalSIni  ³ Autor ³ Daniel A.M.Moreira	³ Data ³ 21/08/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo inicial por Produto/Local do arquivo SB9 - ³±±
±±³          ³ Saldos Iniciais.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := SMCalEst(ExpC1,ExpC2,ExpD1)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Produto                                  ³±±
±±³          ³ ExpC2 = Local (AlmoxarIfado)                               ³±±
±±³          ³ ExpD1 = Data para obter o Saldo Inicial.                   ³±±
±±³          ³ ExpC3 = Lote                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SMALLERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMCalSIni(cCod,cLocal,dData,cLote)

Local aSaldo	:= { 0, 0, 0, 0, 0, 0 }
Local aArea		:= SB9->(GetArea())


DEFAULT dData	:= dDataBase()                  
DEFAULT cLote	:= CriaVar("SB2","B2_LOTE")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de partida para compor o saldo inicial.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SB9" )
DbSeek( xFilial("SB9")+cCod+cLocal+cLote+Dtos( dData ),.T. )
DbSkip(-1)

If ((cCod+cLocal == SB9->B9_CODPROD+SB9->B9_Local) .And.(SB9->B9_DATA < dData) .And. SB9->B9_LOTE == cLote)
	aSaldo[1] := SB9->B9_QINI
	aSaldo[2] := SB9->B9_VINI1
	aSaldo[3] := SB9->B9_VINI2
	aSaldo[4] := SB9->B9_VINI3
	aSaldo[5] := SB9->B9_VINI4
	aSaldo[6] := SB9->B9_VINI5
EndIf

RestArea(aArea)

Return(aSaldo)



/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SMCalEst  ³ Autor ³ Marcelo Pimentel  	³ Data ³ 14/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o Saldo inicial por Produto/Local do arquivo SB9 - ³±±
±±³          ³ Saldos Iniciais.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := SMCalEst(ExpC1,ExpC2,ExpD1)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Produto                                  ³±±
±±³          ³ ExpC2 = Local (AlmoxarIfado)                               ³±±
±±³          ³ ExpD1 = Data para obter o Saldo Inicial.                   ³±±
±±³          ³ ExpC3 = Lote                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SMALLERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMCalEst(cCod,cLocal,dData,cLote)
Local nReg		:= 0
Local nReg1		:= 0
Local nOrd		:= 0
Local nOrd1		:= 0
Local dDtVai	:= 0
Local aSaldo	:= { 0, 0, 0, 0, 0, 0 }
Local aArea		:= GetArea()
Local lEstorn	:= NIL
Local cFilCod   := ""                   

DEFAULT dData	:= dDataBase()                  
Default cLote	:= CriaVar("SB2","B2_LOTE")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se considera registros estornados no SD3            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lEstorn := IF(lEstorn == NIL,.T.,lEstorn)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ponto de partida para compor o saldo inicial.        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SB9" )
DbSeek( xFilial("SB9")+cCod+cLocal+cLote+Dtos( dData ),.T. )
DbSkip(-1)

If ((cCod+cLocal == SB9->B9_CODPROD+SB9->B9_Local) .And.(SB9->B9_DATA < dData) .And. SB9->B9_LOTE == cLote)
	aSaldo[1] := SB9->B9_QINI
	aSaldo[2] := SB9->B9_VINI1
	aSaldo[3] := SB9->B9_VINI2
	aSaldo[4] := SB9->B9_VINI3
	aSaldo[5] := SB9->B9_VINI4
	aSaldo[6] := SB9->B9_VINI5
	dDtVai	:= SB9->B9_DATA+1
Else
	dDtVai	:= Ctod( "01/01/80","ddmmyy" )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Correr SD1, SD2 e SD3 para  obter o saldo na Data desejada. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SF4" )
nReg1 := Recno()
nOrd1 := Indexord()

cFilCod := xFilial("SD1")
DbSelectArea( "SD1" )
nReg := Recno()
nOrd := IndexOrd()
DbSetOrder(3)
DbSeek( cFilCod+cCod+cLocal+Dtos(dDtVai)+cLote,.T. )
While (!Eof() .And.	(cFilCod+cCod+cLocal) == (SD1->D1_FILIAL+SD1->D1_CODPROD+SD1->D1_Local) .And.(SD1->D1_DTDIGIT >= dData) .And.SD1->D1_LOTE == cLote)

	If cPaisLoc != "BRA"
		If !Empty(SD1->D1_REMITO)
			SD1->(DbSkip())
			Loop
		EndIf
	EndIf
	
	If Posicione("SF1",1,SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO,"F1_STATUS") == "2"
	    SD1->(DbSkip())
		Loop	
	EndIf

	DbSelectArea( "SF4" )
	If ((SF4->F4_COD == SD1->D1_TES ) .Or. ;
		DbSeek( xFilial("SF4")+SD1->D1_TES,.F. ))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Somente TES Que Movimenta Estoque Deve Ser Considerada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SF4->F4_ESTOQUE == "1")
			aSaldo[1] += SD1->D1_QUANT
			aSaldo[2] += SD1->D1_CUSTO1
			aSaldo[3] += SD1->D1_CUSTO2
			aSaldo[4] += SD1->D1_CUSTO3
			aSaldo[5] += SD1->D1_CUSTO4
			aSaldo[6] += SD1->D1_CUSTO5
		EndIf
	EndIf
	DbSelectArea( "SD1" )
	DbSkip(1)
EndDo

cFilCod := xFilial("SD2")
DbSetOrder(nOrd)
DbGoTo( nReg )
DbSelectArea( "SD2" )
nReg := Recno()
nOrd := IndexOrd()
DbSetOrder(3)
DbSeek( cFilCod+cCod+cLocal+Dtos( dDtVai )+cLote,.T. )
While (!Eof() .And.	(cFilCod+cCod+cLocal == SD2->D2_FILIAL+SD2->D2_CODPROD+SD2->D2_Local) .And.( SD2->D2_EMISSAO >= dData ) .And. SD2->D2_LOTE == cLote )

	If cPaisLoc != "BRA"
		If !Empty(SD2->D2_REMITO)
		   SD2->(DbSkip())
		   Loop
		EndIf
	EndIf
	
	If Posicione("SF2",1,SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA+SD2->D2_TIPO,"F2_STATUS") == "2"
	    SD2->(DbSkip())
		Loop	
	EndIf
	
	DbSelectArea("SF4")
	If ((SF4->F4_COD == SD2->D2_TES ) .Or. ;
		DbSeek( xFilial("SF4")+SD2->D2_TES,.F. ))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Somente TES Que Movimenta Estoque Deve Ser Considerada ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If (SF4->F4_ESTOQUE == "1")
			aSaldo[1] -= SD2->D2_QUANT
			aSaldo[2] -= SD2->D2_CUSTO1
			aSaldo[3] -= SD2->D2_CUSTO2
			aSaldo[4] -= SD2->D2_CUSTO3
			aSaldo[5] -= SD2->D2_CUSTO4
			aSaldo[6] -= SD2->D2_CUSTO5
		EndIf
	EndIf
	DbSelectArea( "SD2" )
	DbSkip(1)
EndDo

DbSetOrder(nOrd)
DbGoTo(nReg)
DbSelectArea("SF4")
DbSetOrder(nOrd1)
DbGoTo(nReg1)

DbSelectArea("SF5")
nReg1 := Recno()
nOrd1 := IndexOrd()

cFilCod := xFilial("SD3")
DbSelectArea("SD3")
nReg := Recno()
nOrd := IndexOrd()
DbSetOrder(1)
DbSeek( cFilCod+cCod+cLocal+Dtos( dDtVai )+cLote,.T.)
While (!Eof() .And.	(cFilCod+cCod+cLocal == SD3->D3_FILIAL+SD3->D3_CODPROD+SD3->D3_Local) .And.(SD3->D3_EMISSAO >= dData) .And. SD3->D3_LOTE == cLote)
	If D3_ESTORNO == "1" .And. !lEstorn
		DbSkip()
		Loop
	EndIf
	DbSelectArea("SF5")
	If ((SF5->F5_CODTM == SD3->D3_CODTM) .Or. ;
		(SD3->D3_CODTM == "499") .Or. ;
		(SD3->D3_CODTM == "999") .Or. ;
		DbSeek( xFilial("SF5")+SD3->D3_CODTM,.F. ))
		If SD3->D3_CODTM >"500"
			aSaldo[1] -= SD3->D3_QUANT
			aSaldo[2] -= SD3->D3_CUSTO1
			aSaldo[3] -= SD3->D3_CUSTO2
			aSaldo[4] -= SD3->D3_CUSTO3
			aSaldo[5] -= SD3->D3_CUSTO4
			aSaldo[6] -= SD3->D3_CUSTO5
		Else
			aSaldo[1] += SD3->D3_QUANT
			aSaldo[2] += SD3->D3_CUSTO1
			aSaldo[3] += SD3->D3_CUSTO2
			aSaldo[4] += SD3->D3_CUSTO3
			aSaldo[5] += SD3->D3_CUSTO4
			aSaldo[6] += SD3->D3_CUSTO5
		EndIf
	EndIf
	DbSelectArea("SD3")
	DbSkip()
EndDo

DbSetOrder(nOrd)
DbGoTo(nReg)
DbSelectArea("SF5")
DbSetOrder(nOrd1)
DbGoTo(nReg1)
RestArea(aArea)

Return(aSaldo) 



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ValidCuit ³ Autor ³ Fernando Machima      ³ Data ³14/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao do CUIT (Loc. Argentina)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := ValidCuit()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function ValidCuit()        

LOCAL lRet    := .T.

LOCAL cNroCUIT := &(Alltrim(ReadVar()))

LOCAL nDigN0, nDigN1, nDigN2, nDigN3, nDigN4, nDigN5, nDigN6, nDigN7, nDigN8, nDigN9
LOCAL nValor
LOCAL nDif

LOCAL aArea   := GetArea()

nDigN0 := Val(Substr(cNroCUIT,1,1)) * 5
nDigN1 := Val(Substr(cNroCUIT,2,1)) * 4
nDigN2 := Val(Substr(cNroCUIT,3,1)) * 3
nDigN3 := Val(Substr(cNroCUIT,4,1)) * 2
nDigN4 := Val(Substr(cNroCUIT,5,1)) * 7
nDigN5 := Val(Substr(cNroCUIT,6,1)) * 6
nDigN6 := Val(Substr(cNroCUIT,7,1)) * 5
nDigN7 := Val(Substr(cNroCUIT,8,1)) * 4
nDigN8 := Val(Substr(cNroCUIT,9,1)) * 3
nDigN9 := Val(Substr(cNroCUIT,10,1))* 2

nValor := (nDigN0+nDigN1+nDigN2+nDigN3+nDigN4+nDigN5+nDigN6+nDigN7+nDigN8+nDigN9) % 11
nDif := 11 - nValor

If nDif > 9.5
   nDif := 0
Endif

If Substr(cNroCUIT,11,1) == Str(nDif,1,0)
   lRet := .T.
Else
   HELP(2,STR0013,STR0008,STR0009) //"CUIT"###"Dígito verificador incorreto."###"Entre com um código válido."
   lRet := .F.
Endif

If lRet
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se o CUIT ja foi cadastrado                         ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
   DBSelectArea("SA1")
   DBSetOrder(3)           
   DBSeek(xFilial("SA1")+cNroCUIT)
			
   If Found() 
      MsgStop(OemToAnsi(STR0010))  //"Numero de C.U.I.T./C.U.I.L. ja cadastrado"
	  lRet := .F.
   EndIf
EndIf
           
RestArea(aArea)

Return(lRet)        

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ValidRUT  ³ Autor ³ Fernando Machima      ³ Data ³14/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao do RUT (Loc. Chile)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := ValidRUT()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function ValidRut()        

LOCAL cRUT     := &(Alltrim(ReadVar()))
LOCAL cDigVer  := Substr(cRUT,9,1)
LOCAL cDig     := " "

LOCAL nI       := 8
LOCAL nX       := 2
LOCAL nAux     := 0
LOCAL nAcum    := 0

LOCAL lRet     := .T.

LOCAL aArea   := GetArea()

Do While nI > 0
   nAcum := nAcum+((Val(Substr(cRUT,nI,1)))*nX)
	If nX == 7	
	   nX := 2
	Else
	   nX := nX + 1	
	EndIf
	nI := nI -1
EndDo
nAux := (11-(Mod(nAcum,11)))
If nAux == 11
   cDig := "0"  
ElseIf nAux == 10
   cDig := "K"
Else
   cDig := Str(nAux,1)
EndIf
cDig := Alltrim(cDig)
If cDig <> cDigVer
   HELP(2,STR0014,STR0008,STR0009) //"RUT"###"Dígito verificador incorreto."###"Entre com um código válido."
   lRet := .F.
EndIf
If lRet
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica se o RUT ja foi cadastrado                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
   DBSelectArea("SA1")
   DBSetOrder(3)           
   DBSeek(xFilial("SA1")+cRUT)
			
   If Found() 
      MsgStop(OemToAnsi(STR0011))  //"Numero de RUT ja cadastrado"
	  lRet := .F.
   EndIf
EndIf 

RestArea(aArea)

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao	 ³ValidNIT  ³ Autor ³ Fernando Machima      ³ Data ³14/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Validacao do NIT (Loc. Colombia)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := ValidNIT()				                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function ValidNit()        
         
LOCAL lRet    := .T.

LOCAL cNIT    := &(ReadVar())
LOCAL cNroNIT

LOCAL aArea   := GetArea()

LOCAL nDigN0, nDigN1, nDigN2, nDigN3, nDigN4, nDigN5, nDigN6, nDigN7, nDigN8, nDigN9
LOCAL nDigN10, nDigN11, nDigN12, nDigN13, nDigN14
LOCAL nDigInt  
LOCAL nDigNum    
LOCAL nDigND
LOCAL nDigito

If Len(Alltrim(cNIT)) < 10
    MsgStop(OemToAnsi(STR0012))  //"Quantidade de digitos incorreta"
    lRet := .F.
Endif

If !lRet
	Return(lRet)
Endif

cNroNit := Replicate("0",15 - Len(Alltrim(cNIT))) + Alltrim(cNIT)

nDigito := Val(Substr(cNroNit,15,1))

cNroNit := (Stuff(cNroNit,15,1,""))

cNroNit :=replicate("0",15 - Len(Alltrim(cNroNit))) + Alltrim(cNroNit)

nDigN0  := Val(Substr(cNroNit,1,1)) * 71
nDigN1  := Val(Substr(cNroNit,2,1)) * 67
nDigN2  := Val(Substr(cNroNit,3,1)) * 59
nDigN3  := Val(Substr(cNroNit,4,1)) * 53
nDigN4  := Val(Substr(cNroNit,5,1)) * 47
nDigN5  := Val(Substr(cNroNit,6,1)) * 43
nDigN6  := Val(Substr(cNroNit,7,1)) * 41
nDigN7  := Val(Substr(cNroNit,8,1)) * 37
nDigN8  := Val(Substr(cNroNit,9,1)) * 29
nDigN9  := Val(Substr(cNroNit,10,1)) * 23
nDigN10 := Val(Substr(cNroNit,11,1)) * 19
nDigN11 := Val(Substr(cNroNit,12,1)) * 17
nDigN12 := Val(Substr(cNroNit,13,1)) * 13
nDigN13 := Val(Substr(cNroNit,14,1)) * 7
nDigN14 := Val(Substr(cNroNit,15,1)) * 3

nDigInt :=(nDigN0+nDigN1+nDigN2+nDigN3+nDigN4+nDigN5+nDigN6+nDigN7+nDigN8+nDigN9+;
		  nDigN10+nDigN11+nDigN12+nDigN13+nDigN14) 

nDigNum := (nDigInt) % 11 // Obtem parte inteira

nDigND := 11 - nDigNum                

If nDigND > 9
   nDigND := 11 - nDigND
Endif

If nDigito == nDigND
   lRet := .T.
Else
   HELP(2,STR0015,STR0008,STR0009) //"NIT"###"Dígito verificador incorreto."###"Entre com um código válido."
   lRet := .F.
Endif

RestArea(aArea)

Return(lRet)  

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ QtdComp() ³ Autor ³ Fernando Joly Siquini ³ Data ³ 31/03/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Arredonda um numero em N casas decimais.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ QtdComp(ExpN1)                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Variavel Num‚rica                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna um numero com quandidade fixa de casas decimais.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Gen‚rica !!! UTILIZAR SOMENTE PARA COMPARACOES !!!          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QtdComp(nQtdOrig)

Local nDecimais  := 8
Local nQtdDest   := Round(0,nDecimais)
Local cQtdDest   := ""

If nQtdOrig # Nil .And. ValType(nQtdOrig) == 'N'
	nQtdDest := Round(nQtdOrig, nDecimais)
	cQtdDest := Str(nQtdDest,30,nDecimais)
	nQtdDest := Val(cQtdDest)
EndIf
               
Return nQtdDest

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PesqPictQt  ³Revisao³ Marcelo Pimentel    ³ Data ³24.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna a picture do campo.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PesqPictQt(cAlias,cCampo,nTamMax)
Local cPicture	:= ''
Local nDIf  := 0
Local nRef  := 0
Local nPos	:= 0

If __aCampos == Nil .Or. __cSavAlias!=cAlias
	__aCampos	:= FieldList(cAlias)
	__cSavAlias	:= cAlias
EndIf

nPos	:= aScan(__aCampos,{|x| AllTrim(x[SD_FFIELD]) == AllTrim(cCampo) })
If nPos > 0
	nTamMax := If(nTamMax==Nil,__aCampos[nPos][SD_FSIZE],nTamMax)
	If ( __aCampos[nPos][SD_FDECIMAL] == 0 )
		cPicture := Replicate( "9" , __aCampos[nPos][SD_FSIZE] )
	Else
		cPicture := Replicate( "9" , __aCampos[nPos][SD_FSIZE]-__aCampos[nPos][SD_FDECIMAL]-1 ) + "." + Replicate( "9" , __aCampos[nPos][SD_FDECIMAL] )
	EndIf
Else
	nTamMax := If(nTamMax==Nil,Len(&cCampo),nTamMax)
	cPicture := Replicate(Iif(Type(&cCampo)=="N","9","X"),Min(Len(&cCampo),nTamMax))
EndIf

cPicture := AllTrim(cPicture)
If ( Len(cPicture) > nTamMax )
	nDIf := Len(cPicture)-nTamMax
	If ( nDIf <= (__aCampos[nPos][SD_FDECIMAL]+1) )
		cPicture := SubStr(cPicture,1,nTamMax)
	EndIf
EndIf

cPicture := "@E "+cPicture
Return(cPicture)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³MsgGet2	³ Rev.  ³ Marcelo Pimentel    	³ Data ³24/02/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Dialog para Get com um texto na tela 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³[ExpC1] - Titulo da Janela								  ³±±
±±³			 ³[ExpC2] - Texto a ser mostrado na tela					  ³±±
±±³			 ³[ExpC3] - Variavel passada com parametro @ para o GET		  ³±±
±±³			 ³[ExpC4] - Nome do icone na Dll ativa 						  ³±±
±±³			 ³[ExpB1] - Bloco de codigo com valid do GET 				  ³±±
±±³			 ³[ExpC5] - Picture do GET 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ExpL1 - .T. ou .F. dependendo do botao presionado			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³SMALLERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MsgGet2( cTitle, cText, uVar, cIcoFile, bValidGet, cPict )
Local oDlg
Local lOk	:= .f.
Local oGet

DEFAULT uVar		:= ""
DEFAULT cText		:= ""
DEFAULT cTitle		:= STR0016	//"Atenção"
DEFAULT bValidGet	:= {||.T.}
DEFAULT cIcoFile	:= "WATCH"
DEFAULT cPict		:= ""

DEFINE MSDIALOG oDlg FROM 10, 20 TO 18, 59.5 TITLE cTitle OF GetMainWnd()
@ 0.4, 4 SAY cText OF oDlg SIZE 120, 20
@ 2.2, 4 MSGET oGet VAR uVar SIZE 120, 10 OF oDlg PICTURE cPict
oGet:bGotFocus := {|| oGet:SetPos(0)}
oGet:Set3dLook()
oGet:bValid := bValidGet
@ 0.5, 1 ICON RESOURCE cIcoFile OF oDlg
@ 4, 20 BUTTON STR0017 OF oDlg SIZE 35, 12 ACTION ( oDlg:End(), lOk := .T. )	//"&Ok"
@ 4, 29 BUTTON STR0018 OF oDlg SIZE 35, 12 ACTION ( oDlg:End(), lOk := .F. ) CANCEL	//"&Cancela"
ACTIVATE MSDIALOG oDlg CENTERED
Return lOk

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ExplEstr ³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 24/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula a quantidade usada de um componente da estrutura   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := ExplEstr(ExpN2,ExpD1,ExpC1,ExpC2)                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Quantidade utilizada pelo componente               ³±±
±±³          ³ ExpN2 = Quantidade do pai para calcular neces. do filho    ³±±
±±³          ³ ExpD1 = Data para validacao do componente na estrutura     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ExplEstr(nQuant,dDataStru)
Local nQuantItem:= 0
Local cUnidMod	:= ''
Local nG1Quant	:= 0
Local nQBase	:= 0
Local nDecOrig	:=Set(3,8)
Local nDecimal	:= 0
Local nBack		:= 0
Local lOk		:=.T.
nDecimal		:= FieldDic("G1_QUANT",SD_FDECIMAL,"SG1")
// Verifica a data de validade
dDataStru := If((dDataStru == NIL),dDataBase(),dDataStru)
If dDataStru >= SG1->G1_INI .And. dDataStru <= SG1->G1_FIM .And. lOk
   cUnidMod := "H"
   dbSelectArea("SB1")
   dbSeek(xFilial("SB1")+SG1->G1_CODPROD)
	nQBase := B1_QB
   dbSeek(xFilial("SB1")+SG1->G1_COMP)
   dbSelectArea("SG1")
   nG1Quant := G1_QUANT
   If SubStr(G1_COMP,1,3)=="MOD"
      cTpHr := "N"
      If cTpHr == "N"
			nG1Quant := Int(nG1Quant)
         nG1Quant += ((G1_QUANT-nG1Quant)/60)*100
		EndIf
	EndIf
	If G1_FIXVAR $ " 1"
		 If SubStr(G1_COMP,1,3)=="MOD" .And. cUnidMOD != "H"
			 nQuantItem := ((nQuant / nG1Quant) / (100 - G1_PERDA)) * 100
		 Else
			 nQuantItem := ((nQuant * nG1Quant) / (100 - G1_PERDA)) * 100
		 EndIf
		 nQuantItem := nQuantItem / Iif(nQBase <= 0,1,nQBase)
	Else
		 If SubStr(G1_COMP,1,3)=="MOD" .And. cUnidMOD != "H"
			 nQuantItem := (nG1Quant / (100 - G1_PERDA)) * 100
		 Else
			 nQuantItem := (nG1Quant / (100 - G1_PERDA)) * 100
		 EndIf
	Endif
	nQuantItem:=Round(nQuantitem,nDecimal)
EndIf
Do Case
	Case (SB1->B1_TIPODEC == "2")
		nBack := Round( nQuantItem,0)
	OtherWise
		nBack := nQuantItem
EndCase
Set(3,nDecOrig)
Return( nBack )

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³FimEstrut2³ Autor ³ Rodrigo de A. Sartorio³ Data ³ 04/02/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Encerra arquivo utilizado na explosao de uma estrutura     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ FimEstrut2(ExpC1,ExpC2)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do Arquivo de Trabalho                       ³±±
±±³          ³ ExpC2 = Nome do Arquivo de Trabalho                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function FimEstrut2(cAliasEstru,cArqTrab)
cAliasEstru:=IF(cAliasEstru == NIL,"ESTRUT",cAliasEstru)
dbSelectArea(cAliasEstru)
dbCloseArea()
FErase(AllTrim(cArqTrab)+GetDBExtension())
FErase(AllTrim(cArqTrab)+OrdBagExt())
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MsgMeter  ³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 25/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Progress de processamento                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MsgMeter( bAction, cMsg, cTitle )
Local oDlg
Local oMeter
Local oText
Local lEnd := .f.
Local nVal := 0

DEFAULT bAction := { || nil }, cMsg := STR0019, cTitle := STR0020	//"Processando..."###"Aguarde"

DEFINE MSDIALOG oDlg FROM 5, 5 TO 12.5, 45 TITLE cTitle STYLE DS_MODALFRAME
@ 0.2, 0.5  SAY oText VAR cMsg SIZE 130, 10 OF oDlg
@ 1,   1  METER oMeter VAR nVal TOTAL 10 SIZE 150, 10 OF oDlg
DEFINE SBUTTON FROM 31.5,127.5 TYPE 2 ACTION lEnd := .t. ENABLE OF oDlg
oDlg:bStart = {|| Eval( bAction, oMeter, oText, oDlg, @lEnd ),lEnd := .t., oDlg:End() }

ACTIVATE MSDIALOG oDlg CENTERED VALID lEnd
Return nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Nivel     ³ Autor ³ Wilson jr.            ³ Data ³ 23/08/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Acerta os niveis das estruturas no SG1                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA320                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Nivel(cComp,cNivel)
Local nRec 		:= SG1->(Recno())
Local nSalRec	:= 0
Local lRet 		:= .t.
dbSeek(xFilial()+cComp)
While !Eof() .and. xFilial()+cComp==G1_FILIAL+G1_CODPROD
	nSalRec:=Recno()
	dbSeek(xFilial("SG1")+SG1->G1_COMP)
	lEof := Eof()
	dbGoto(nSalRec)
	IF Val(cNivel) >= 98  // Testa Erro de estrutura
		lRet := .f.
	Endif
	If Val(cNivel)+1 > Val(G1_NIV) .and. lRet
		RecLock("SG1")
		G1_FILIAL   := xFilial("SG1")
		G1_NIV 		:= Strzero(Val(cNivel)+1,2)
		G1_NIVINV	:= Strzero(100-Val(G1_NIV),2,0)
		MsUnLock()
		If !lEof
			lRet := NIVEL(SG1->G1_COMP,G1_NIV)
		Endif
	Endif
	IF !lRet
		Exit
	Endif
	dbSkip()
End
SG1->(dbGoto(nRec))
Return(lRet)


Function PutMv(cMvPar,xValor)
Local lRet		:= .F.
Local cSvAlias	:= Alias()
Local nSvOrder	:= IndexOrd()

DbSelectArea('SX6')
DbSetOrder(1)

If DbSeek( xFilial("SX6") + Subs( cMvPar, 1, 10 ) )
	lRet	:= .T.

	If ( ValType(xValor) == 'D' )
	   IF "/"$X6_CONTEUD
            xValor := Dtoc(xValor,"ddmmyy")
		Else
		   xValor	:= Dtos(xValor)
		Endif
	ElseIf ( ValType(xValor) == 'N' )
		xValor	:= AllTrim( Str(xValor) )
	ElseIf ( ValType(xValor) == 'L' )
		xValor	:= If ( xValor , '.T.', '.F.' )
	EndIf

	RecLock('SX6', .F. )
	FieldPut( FieldPos('X6_CONTEUD'), xValor ) 
	FieldPut( FieldPos('X6_CONTSPA'), xValor ) 
	FieldPut( FieldPos('X6_CONTENG'), xValor ) 
	MsUnlock()	
EndIf

DbSelectArea(cSvAlias)
DbSetOrder(nSvOrder)

Return(lRet)


Function NewMV(cMvPar,xValor,cTipo,cDesc,cDescSpa,cDescEng,lAlter)
Local cSvAlias	:= Alias()
Local nSvOrder	:= IndexOrd()
Local lRecLock
     
Default lAlter := .F.

DbSelectArea('SX6')
DbSetOrder(1)

lRecLock := !DbSeek( xFilial("SX6") + Subs(cMvPar,1,10))
RecLock('SX6',lRecLock)

If ( ValType(xValor) == 'D' )
	IF "/"$X6_CONTEUD
		xValor := Dtoc(xValor,"ddmmyy")
	Else
		xValor	:= Dtos(xValor)
	Endif
ElseIf ( ValType(xValor) == 'N' )
	xValor	:= AllTrim( Str(xValor) )
ElseIf ( ValType(xValor) == 'L' )
	xValor	:= If ( xValor , '.T.', '.F.' )
EndIf

FieldPut( FieldPos('X6_VAR'), cMvPar )
If lRecLock .or. lAlter
	FieldPut( FieldPos('X6_CONTEUD'), xValor ) 
	FieldPut( FieldPos('X6_CONTSPA'), xValor ) 
	FieldPut( FieldPos('X6_CONTENG'), xValor ) 
	FieldPut( FieldPos('X6_FIL')    , xFilial("SX6") ) 
EndIf
FieldPut( FieldPos('X6_TIPO'), cTipo )
FieldPut( FieldPos('X6_PROPRI'), "S" )
If !Empty(cDesc)
	FieldPut( FieldPos('X6_DESCRIC'), cDesc ) 
EndIf
If !Empty(cDescSpa)
	FieldPut( FieldPos('X6_DSCSPA'), cDescSpa ) 
EndIf
If !Empty(cDescEng)
	FieldPut( FieldPos('X6_DSCENG'), cDescEng ) 
EndIf
MsUnlock()

If !Empty(cSvAlias)
	DbSelectArea(cSvAlias)
	DbSetOrder(nSvOrder)
EndIf
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MsFCreate  ³Autor  ³ J. Ricardo            ³ Data ³ 02/02/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Redirecionamento do MSFCREATE()                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³MsMSFCREATE(cFile,nAtribute)                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MSFCREATE(cFile,nAtribute)
Local nError := SetErrorMode(1)
Local nHdl := FCREATE(cFile,nAtribute)
SetErrorMode(nError)
Return nHdl

Function SetErrorMode(nType)
Return 1

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ExecBlock ³ Autor ³ Ary Medeiros          ³ Data ³ 08/04/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Func„o para chamada de funcoes                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -                                                    ³±±
±±³          ³ ExpX1 -                                                    ³±±
±±³          ³ ExpX2 -                                                    ³±±
±±³          ³ ExpN1 -                                                    ³±±
±±³          ³ ExpX3 -                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpX4 -                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function ExecBlock(cBlock,lSave,lSets,uParam,lLocaliz)
Local cMemFile := CriaTrab(,.f.)+".MEM", aSets,x, cIntBlock
Local cAlias := Alias()
Local nOrd   := IndexOrd()
Local nReg   := Recno()
Local aAux

Private lEnd := .f.    //Compatibilizar com o Advanced

DEFAULT lLocaliz := .f.
DEFAULT lSave := .t.
DEFAULT lSets := .t.

IF !lLocaliz
	cIntBlock := "U_"+Alltrim(cBlock)
Else
	cIntBlock := Alltrim(cBlock)
Endif

If !FindFunction(cIntBlock)
   Help(2,"NO_IX",STR0061 + cBlock + STR0062) //"A função "###" não pode ser encontrada"
   Return Nil
EndIf

If lSave
	SAVE TO &(cMemFile)
EndIf

If lSets
   aSets := __SetSets()
EndIf
                       
Private PARAMIXB

If ValType(uParam) == "A"
	PARAMIXB := aClone(uParam)
Else
   	PARAMIXB := uParam
EndIf

x := &(cIntBlock+"()")

If lSave
	 aAux := {cArqTab}
    Restore from &(cMemFile) ADDITIVE
	 cArqTab := aAux[1]
    FErase(cMemFile)
EndIf

If lSets
   __SetSets(aSets)
EndIf

IF !Empty(cAlias)
	dbSelectArea(cAlias)
    dbSetOrder(nOrd)
Endif

Return x

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ __SetSets  ³ Autor ³ Ary Medeiros        ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta SET's e salva Status Anterior                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAIXB                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function __SetSets(aNewSets)
Local i, aSets := {}

If aNewSets == nil
   For i:=1 to 38
      AADD(aSets,Set(i))
   Next
Else
   For i:= 1 to 38
      AADD(aSets,Set(i,aNewSets[i]))
   Next
EndIf
Return aSets

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmallNumNF³ Autor ³Edson Maricate         ³ Data ³27.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica qual a serie de Nota a ser considerada             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Serie escolhida                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmallNumNF(cSerie,cNumero,lDocSaida)

Local nx
Local oDlg
Local oTimer
Local lSerie  	:= .T.
Local cSeries 	:= GetMV("MV_NUMNF")+" "
Local aSeries 	:= {}
Local cAuxSer 	:= ''
Local cAuxNum 	:= ''
Local cConteudo	:= ''
Local nOpcA   	:= 0
Local lContinua	:= .T.
Local nTamNota  := FieldDic("F1_DOC",SD_FSIZE,"SF1")

DEFAULT lDocSaida := .T.

For nx := 1 to Len(cSeries)
	cAtu := Substr(cSeries,nx,1)
	If cAtu == ";" .Or. nx==Len(cSeries)
		If !Empty(cAuxNum)
		    cAuxNum  := StrZero(Val(cAuxNum),nTamNota)
			aAdd(aSeries,{cAuxSer+SPACE(Len(SF1->F1_SERIE)-LEN(cAuxSer)),cAuxNum+Space(Len(SF1->F1_DOC)-Len(cAuxNum))})
			cAuxSer	:= ''
			cAuxNum	:= ''
		EndIf
		lSerie := .T.
	Else
		If cAtu =="="
			lSerie := .F.
		Else
			If lSerie
				cAuxSer += cAtu
			Else
				cAuxNum += cAtu
			EndIf
		EndIf
	EndIf
Next

DEFINE MSDIALOG oDlg TITLE Iif( lDocSaida ,STR0063 ,STR0084 ) From 140,320 To 290,560 OF GetMainWnd() PIXEL //"Documento de Saida"
	@ 004,08 LISTBOX oQual VAR cVarQ ;
	FIELDS HEADER STR0064,STR0065 ;  //"Serie"###"Numero"
	SIZE 105,054 ;
	ON DBLCLICK MaFisEditCell(aSeries[oQual:nAT][2],oQual,'',2,'.T.')   NOSCROLL PIXEL
	oQual:SetArray(aSeries)
	oQual:bLine := { || {aSeries[oQual:nAT,1],aSeries[oQual:nAT,2]}}
	oTimer:= TTimer():New(20000,{|| oDlg:End() })
	oTimer:Activate()	
	DEFINE SBUTTON FROM 060,055 TYPE 1 ACTION (nOpcA := oQual:nAt,oDlg:End()) ENABLE OF oDlg PIXEL
	DEFINE SBUTTON FROM 060,085 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg VALID (oTimer:End(),.T.) CENTERED

If ( lContinua .And. nOpcA != 0 )
	GetMV("MV_NUMNF",.T.)
	RecLock("SX6",.F.)
	For nx := 1 to Len(aSeries)
		cConteudo += AllTrim(If(Empty(aSeries[nx][1])," ",aSeries[nx][1]))+"="+AllTrim(aSeries[nx][2])+";"
	Next
	SX6->X6_CONTEUD	:= Substr(cConteudo,1,Len(cConteudo)-1)
	SX6->X6_CONTSPA	:= Substr(cConteudo,1,Len(cConteudo)-1)
	SX6->X6_CONTENG	:= Substr(cConteudo,1,Len(cConteudo)-1)		
	MsUnlock()
	cSerie := aSeries[nOpcA][1]+Space(Len(SF1->F1_SERIE)-Len(aSeries[nOpcA][1]))
	cNumero:= aSeries[nOpcA][2]+Space(Len(SF1->F1_DOC)-Len(aSeries[nOpcA][2]))
Else
	lContinua := .F.
EndIf

Return lContinua



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmallNumLK³ Autor ³Daniel Matos           ³ Data ³19.09.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica qual a serie de Nota a ser considerada,            ³±±
±±³          ³com controle de lock.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: 0 = Cancelado                                        ³±±
±±³          ³       1 = Confirmado                                       ³±±
±±³          ³       1 = Em Lock                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmallNumLK(cSerie,cNumero,lDocSaida)

Local nx
Local oDlg
Local oTimer
Local lSerie  	:= .T.
Local cSeries 	:= GetMV("MV_NUMNF")+" "
Local aSeries 	:= {}
Local cAuxSer 	:= ''
Local cAuxNum 	:= ''
Local cConteudo	:= ''
Local nOpcA   	:= 0
Local nRet  	:= 0 // 0 = Cancelado 1 = Ok 2 = Lock
Local nTamNota  := FieldDic("F1_DOC",SD_FSIZE,"SF1")
Local cArqLck   := "\SEMAFORO\SMALLNUMNF.001.LCK"
Local nTentativas := 0

DEFAULT lDocSaida := .T.

For nx := 1 to Len(cSeries)
	cAtu := Substr(cSeries,nx,1)
	If cAtu == ";" .Or. nx==Len(cSeries)
		If !Empty(cAuxNum)
		    cAuxNum  := StrZero(Val(cAuxNum),nTamNota)
			aAdd(aSeries,{cAuxSer+SPACE(Len(SF1->F1_SERIE)-LEN(cAuxSer)),cAuxNum+Space(Len(SF1->F1_DOC)-Len(cAuxNum))})
			cAuxSer	:= ''
			cAuxNum	:= ''
		EndIf
		lSerie := .T.
	Else
		If cAtu =="="
			lSerie := .F.
		Else
			If lSerie
				cAuxSer += cAtu
			Else
				cAuxNum += cAtu
			EndIf
		EndIf
	EndIf
Next

If !File(cArqLck)

	// Trava arquivo para somente este usuario utilizar rotina
	While !LockByName("SMALLNUMNF.001") .And. nTentativas <= 50
		nTentativas++
		Sleep(5000)
	EndDo
	// Se apos 50 tentativas nao conseguir travar chave aborta sistema
	If nTentativas >= 50
		MsgAlert("NÃO CONSEGUI LOCAR REG","DANGER") //"NAO CONSEGUI LOCKBYNAME A461NUMNF !!"###"ATENCAO"
		Return
	EndIf 
		
	DEFINE MSDIALOG oDlg TITLE Iif( lDocSaida ,STR0063 ,STR0084 ) From 140,320 To 290,560 OF GetMainWnd() PIXEL //"Documento de Saida"
		@ 004,08 LISTBOX oQual VAR cVarQ ;
		FIELDS HEADER STR0064,STR0065 ;  //"Serie"###"Numero"
		SIZE 105,054 ;
		ON DBLCLICK MaFisEditCell(aSeries[oQual:nAT][2],oQual,'',2,'.T.')   NOSCROLL PIXEL
		oQual:SetArray(aSeries)
		oQual:bLine := { || {aSeries[oQual:nAT,1],aSeries[oQual:nAT,2]}}
		oTimer:= TTimer():New(20000,{|| oDlg:End() })
		oTimer:Activate()
		DEFINE SBUTTON FROM 060,055 TYPE 1 ACTION (nOpcA := oQual:nAt,oDlg:End()) ENABLE OF oDlg PIXEL
		DEFINE SBUTTON FROM 060,085 TYPE 2 ACTION (oDlg:End()) ENABLE OF oDlg
	ACTIVATE MSDIALOG oDlg VALID (oTimer:End(),.T.) CENTERED
	
	If ( nOpcA != 0 )

		cSerie := aSeries[nOpcA][1]+Space(Len(SF1->F1_SERIE)-Len(aSeries[nOpcA][1]))
		cNumero:= aSeries[nOpcA][2]+Space(Len(SF1->F1_DOC)-Len(aSeries[nOpcA][2]))
		If Len(AllTrim(cNumero)) == TamSx3("F2_DOC")[1]

			DbSelectArea("SF2")
			DbSetOrder(1)
			If DbSeek(xFilial("SF2")+cNumero+cSerie)
				nRet := 0
				HELP(2,"NUMNOTA",STR0204,STR0205)
			Else
				//ok
				nRet := 1		
			EndIf
		Else
			nRet := 0
			HELP(2,"NUMNOTA",STR0206,STR0207)
		EndIf

		If nRet == 0
			UnLockByName("SMALLNUMNF.001")		
		EndIf			
	
		If nRet == 1
			GetMV("MV_NUMNF",.T.)
			RecLock("SX6",.F.)
			For nx := 1 to Len(aSeries)
				cConteudo += AllTrim(If(Empty(aSeries[nx][1])," ",aSeries[nx][1]))+"="+AllTrim(aSeries[nx][2])+";"
			Next
			SX6->X6_CONTEUD	:= Substr(cConteudo,1,Len(cConteudo)-1)
			SX6->X6_CONTSPA	:= Substr(cConteudo,1,Len(cConteudo)-1)
			SX6->X6_CONTENG	:= Substr(cConteudo,1,Len(cConteudo)-1)
			MsUnlock()
		EndIf		
	Else
		UnLockByName("SMALLNUMNF.001")		
	EndIf
	
Else
	If Aviso("ATENÇÃO - Controle de Lock","Numeração de Nota Fiscal reservada para outro usuário! Tentar novamente?.",{'Sim','Não'}) == 1
		//LOCK
		nRet := 2
	Else
		//Cancelado
		nRet := 0
	EndIf
EndIf

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmallNxtNF³ Autor ³Edson Maricate         ³ Data ³27.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o proximo numero de NF a ser utilizada da serie.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Serie escolhida                                      ³±±
±±³          ³ExpC2: Numero da NF                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmallNxtNF(cSerie,cNumero)

Local cSeries
Local lRet		:= .T.
Local lAchou	:= .T.
Local lSerie  	:= .T.
Local lLockX6	:= .F.
Local cAuxSer 	:= ''
Local cAuxNum 	:= ''
Local cAtu		:= ''
Local cConteudo	:= ''
Local nCnt01	:= 0
Local aSeries 	:= {}
Local aArea		:= GetArea()
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSF2	:= SF2->(GetArea())
Local nTamNota  := FieldDic("F1_DOC",SD_FSIZE,"SF1")
Local nX		:= 0
Local cFilCod   := ""

dbSelectArea("SX6")
If GETMV("MV_NUMNF",.T.)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Trava o registro no SX6               				         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !lLockX6 .And. (nCnt01++ < 200)
		lLockX6 := MsRLock()
		If !lLockX6
			Inkey(1)
		EndIf
	EndDo
	If lLockX6
		cSeries := GETMV("MV_NUMNF")+" "
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Monta o array contendo as series do parametro                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nx := 1 to Len(cSeries)
			cAtu := Substr(cSeries,nx,1)
			If cAtu == ";".Or. nx==Len(cSeries)
				If !Empty(cAuxNum)
				    cAuxNum  := StrZero(Val(cAuxNum),nTamNota)
					aAdd(aSeries,{cAuxSer+SPACE(Len(SF1->F1_SERIE)-LEN(cAuxSer)),cAuxNum+Space(Len(SF1->F1_DOC)-Len(cAuxNum))})
					If AllTrim(cAuxSer)==Alltrim(cSerie)
						cNumero := aSeries[Len(aSeries)][2]
					EndIf
					cAuxSer	:= ''
					cAuxNum	:= ''
				EndIf
				lSerie := .T.
			Else
				If cAtu =="="
					lSerie := .F.
				Else
					If lSerie
						cAuxSer += cAtu
					Else
						cAuxNum += cAtu
					EndIf
				EndIf
			EndIf
		Next
		While lAchou 
			cFilCod := xFilial("SF1")
		
			dbSelectArea("SF1")
			dbSetOrder(1)
			lAchou	:= .F.
			dbSeek(cFilCod+cNumero+cSerie)
			While !Eof() .And. cFilCod+cNumero+cSerie==SF1->F1_FILIAL+SF1->F1_DOC+SF1->F1_SERIE
				If SF1->F1_FORMUL == "1"
					lAchou := .T.
					Exit
				EndIf
				dbSkip()
			End
			dbSelectArea("SF2")
			dbSetOrder(1)
			If dbSeek(xFilial("SF2")+cNumero+cSerie)
				lAchou := .T.
			EndIf
			If lAchou
				cNumero	:= Soma1( cNumero , Len(SF1->F1_DOC) )
			EndIf
		End
		RecLock("SX6",.F.)
		For nx := 1 to Len(aSeries)
		   If AllTrim(aSeries[nx][1])==AllTrim(cSerie)
		      cConteudo += Alltrim(If(Empty(cSerie)," ",cSerie))+"="+AllTrim(Soma1( cNumero , Len(SF2->F2_DOC) ))+";"
		   Else
		      cConteudo += AllTrim(If(Empty(aSeries[nx][1])," ",aSeries[nx][1]))+"="+AllTrim(aSeries[nx][2])+";"
		   EndIf
		Next
		SX6->X6_CONTEUD	:= Substr(cConteudo,1,Len(cConteudo)-1)
		SX6->X6_CONTSPA	:= Substr(cConteudo,1,Len(cConteudo)-1)
		SX6->X6_CONTENG	:= Substr(cConteudo,1,Len(cConteudo)-1)				
		MsUnlock()		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Libera o SX6                                                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !InTransact() //Nao retirar
			SX6->(MsRUnLock())
		EndIf			
	Else
	    //"Problema no travamento da numeracao da Nota Fiscal."
	    //"Verifique o possivel travamento da numeracao por outras estacoes."				
		HELP(2,"NUMNOTA",STR0035,STR0036)
		lRet := .F.
	EndIf
EndIf
RestArea(aAreaSF2)
RestArea(aAreaSF1)
RestArea(aArea)

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmallGerNF³ Autor ³Edson Maricate         ³ Data ³27.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera a Nota Fiscal de Saida com base no pedido de Vendas.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Serie escolhida                                      ³±±
±±³          ³ExpN2: RecNo do Pedido                                      ³±±
±±³          ³ExpC3: Numero do remito                                     ³±±
±±³          ³ExpA4: Array com os recnos dos remitos gerados              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmallGerNF(cSerie,nRecSC5,cNumRem,cSerieRem,aRecnoRem)

Local cNumero	:= ''
Local aArea		:= GetArea()
Local nX, nY
Local nPosCampo
Local nValor
Local lPis     := !Empty( SD2->( FieldPos( "D2_VALPIS" ) ) ) 
Local lCsll    := !Empty( SD2->( FieldPos( "D2_VALCSLL" ) ) )
Local cNumBCO	:= ""
Local cFilCod   := ""

If SmallNxtNF(@cSerie,@cNumero)
	dbSelectArea("SC5")
	dbGoto(nRecSC5)
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+SC5->C5_PESSOA))
	RecLock("SF2",.T.)
	SF2->F2_FILIAL  := xFilial("SF2")
	SF2->F2_TIPO	:= SC5->C5_TIPO
	SF2->F2_DOC		:= cNumero
	SF2->F2_PESSOA	:= SC5->C5_PESSOA
	SF2->F2_SERIE	:= cSerie
	SF2->F2_EMISSAO	:= dDataBase()
	SF2->F2_COND	:= SC5->C5_COND
	SF2->F2_EST		:= SA1->A1_EST
	SF2->F2_FRETE	:= SC5->C5_FRETE
	SF2->F2_DESPESA	:= SC5->C5_DESPESA
	SF2->F2_VALDESC	:= SC5->C5_VALDESC
	SF2->F2_BASEICM	:= SC5->C5_BASEICM
	SF2->F2_VALICM	:= SC5->C5_VALICM
	SF2->F2_BASEIPI	:= SC5->C5_BASEIPI
	SF2->F2_VALIPI	:= SC5->C5_VALIPI
	SF2->F2_VALMERC	:= SC5->C5_VALMERC
	SF2->F2_VALBRUT	:= SC5->C5_VALBRUT
	SF2->F2_BRICMS	:= SC5->C5_BRICMS
	SF2->F2_ICMSRET	:= SC5->C5_ICMSRET
	SF2->F2_IRRF	:= SC5->C5_IRRF
	SF2->F2_INSS	:= SC5->C5_INSS
	SF2->F2_ISS		:= SC5->C5_ISS
	SF2->F2_BASEDUP	:= SC5->C5_BASEDUP
	SF2->F2_VEND1	:= SC5->C5_VEND1
	SF2->F2_VEND2	:= SC5->C5_VEND2
	SF2->F2_COMIS1	:= SC5->C5_COMIS1
	SF2->F2_COMIS2	:= SC5->C5_COMIS2
	SF2->F2_MENNOTA := SC5->C5_MENNOTA
	SF2->F2_TABELA	 := SC5->C5_TABELA
	SF2->F2_TRANSP	 := SC5->C5_TRANSP
	SF2->F2_QTDVOL	 := SC5->C5_QTDVOL
	SF2->F2_ESPVOL := SC5->C5_ESPVOL
	SF2->F2_MARCA   := SC5->C5_MARCA
	SF2->F2_PEDCLI  := SC5->C5_PEDCLI
	SF2->F2_PESLIQ  := SC5->C5_PESLIQ
	SF2->F2_PESBRUT := SC5->C5_PESBRUT
	SF2->F2_STATUS  := "1"
	SF2->F2_TPFRETE := SC5->C5_TPFRETE
	SF2->F2_PEMISS1	:= SC5->C5_PEMISS1
	SF2->F2_PBAIXA1 := SC5->C5_PBAIXA1
	SF2->F2_PEMISS2	:= SC5->C5_PEMISS2
	SF2->F2_PBAIXA2	:= SC5->C5_PBAIXA2
	SF2->F2_VEND3	:= SC5->C5_VEND3
	SF2->F2_COMIS3	:= SC5->C5_COMIS3
	SF2->F2_PEMISS3	:= SC5->C5_PEMISS3
	SF2->F2_PBAIXA3	:= SC5->C5_PBAIXA3

	
	If !Empty( SF2->( FieldPos( "F2_DTDIGIT" ) ) ) 
		SF2->F2_DTDIGIT := dDataBase()
	EndIf 	
		
	If cPaisLoc != "BRA"
	   SF2->F2_ESPECIE	:= "NF"
	   SF2->F2_MOEDA	:= Str(Max(Val(SC5->C5_MOEDA),1),1)
	   SF2->F2_TXMOEDA	:= SC5->C5_TXMOEDA		   
	   For nX := 1 to 9
	      nValor     := SC5->(FieldGet(FieldPos("C5_BASIMP"+Str(nX,1))))
	      nPosCampo  := SF2->(FieldPos("F2_BASIMP"+Str(nX,1)))
	      If nPosCampo > 0 .And. nValor > 0
	         SF2->(FieldPut(nPosCampo,nValor))
	      EndIf   
	      nValor     := SC5->(FieldGet(FieldPos("C5_VALIMP"+Str(nX,1))))
	      nPosCampo  := SF2->(FieldPos("F2_VALIMP"+Str(nX,1)))
	      If nPosCampo > 0 .And. nValor > 0
	         SF2->(FieldPut(nPosCampo,nValor))
	      EndIf   	   
	   Next nX
	EndIf   
	MsUnlock()
	
	cFilCod := xFilial("SC6")
	dbSelectArea("SC6")
	dbSetOrder(1)
	dbSeek(cFilCod+SC5->C5_NUM)
	nY  := 1
	While !Eof() .And. cFilCod == SC6->C6_FILIAL .AND. SC5->C5_NUM==SC6->C6_NUM
		RecLock("SD2",.T.)
		SD2->D2_FILIAl  := xFilial("SD2")
		SD2->D2_TIPO	:= SC5->C5_TIPO
		SD2->D2_DOC		:= cNumero
		SD2->D2_SERIE	:= cSerie
		SD2->D2_PESSOA	:= SC5->C5_PESSOA
		SD2->D2_ITEM	:= SC6->C6_ITEM
		SD2->D2_CODPROD:= SC6->C6_CODPROD
		SD2->D2_CODUM	:= SC6->C6_CODUM
		SD2->D2_QUANT	:= SC6->C6_QUANT
		SD2->D2_PRCUNI	:= SC6->C6_PRCUNI
		SD2->D2_TOTAL	:= SC6->C6_TOTAL
		SD2->D2_CODCAT  := SC6->C6_CODCAT
		SD2->D2_VALIPI	:= SC6->C6_VALIPI
		SD2->D2_VALICM	:= SC6->C6_VALICM
		SD2->D2_TES		:= SC6->C6_TES
		SD2->D2_CFOP	:= SC6->C6_CFOP
		SD2->D2_VALDESC	:= SC6->C6_VALDESC
		SD2->D2_IPI		:= SC6->C6_IPI
		SD2->D2_PICM	:= SC6->C6_PICM
		SD2->D2_BASEIPI	:= SC6->C6_BASEIPI
      SD2->D2_BASEICM   := SC6->C6_BASEICM
		SD2->D2_LOCAL	:= SC6->C6_LOCAL
		SD2->D2_NUMPED	:= SC6->C6_NUM
		SD2->D2_ITEMPV	:= SC6->C6_ITEM
		SD2->D2_ICMSRET:= SC6->C6_ICMSRET
		SD2->D2_BRICMS	:= SC6->C6_BRICMS
		SD2->D2_BASEISS:= SC6->C6_BASEISS
		SD2->D2_ALIQISS:= SC6->C6_ALIQISS
		SD2->D2_VALISS	:= SC6->C6_VALISS
		SD2->D2_BASEINS:= SC6->C6_BASEINS
		SD2->D2_ALIQINS:= SC6->C6_ALIQINS
		SD2->D2_VALINS	:= SC6->C6_VALINS
		SD2->D2_VALCMP	:= SC6->C6_VALCMP
		SD2->D2_FRETE	:= SC6->C6_FRETE
		SD2->D2_DESPESA := SC6->C6_DESPESA
		SD2->D2_NFORI   := SC6->C6_NFORI
		SD2->D2_SERIORI := SC6->C6_SERIORI
		SD2->D2_ITEMORI := SC6->C6_ITEMORI
		SD2->D2_EMISSAO:= dDataBase()
		SD2->D2_DTDIGIT:= dDataBase()
		SD2->D2_CLASFIS := SC6->C6_CLASFIS 
		SD2->D2_VALIRRF := SC6->C6_VALIRRF
		
		If lPis 
			SD2->D2_BASEPIS := SC6->C6_BASEPIS
			SD2->D2_ALIQPIS := SC6->C6_ALIQPIS
			SD2->D2_VALPIS  := SC6->C6_VALPIS
			SD2->D2_BASECOF := SC6->C6_BASECOF
			SD2->D2_ALIQCOF := SC6->C6_ALIQCOF
			SD2->D2_VALCOF  := SC6->C6_VALCOF
		EndIf
		
		If lCsll
			SD2->D2_BASECSL := SC6->C6_BASECSL
			SD2->D2_ALIQCSL := SC6->C6_ALIQCSL
			SD2->D2_VALCSLL := SC6->C6_VALCSLL		
		EndIf
			
	   If cPaisLoc != "BRA"		
	       For nX := 1 to 9
	          nValor     := SC6->(FieldGet(FieldPos("C6_BASIMP"+Str(nX,1))))
	          nPosCampo  := SD2->(FieldPos("D2_BASIMP"+Str(nX,1)))
	          If nPosCampo > 0 .And. nValor > 0
	             SD2->(FieldPut(nPosCampo,nValor))
	          EndIf   
	          nValor     := SC6->(FieldGet(FieldPos("C6_VALIMP"+Str(nX,1))))
	          nPosCampo  := SD2->(FieldPos("D2_VALIMP"+Str(nX,1)))
	          If nPosCampo > 0 .And. nValor > 0
	             SD2->(FieldPut(nPosCampo,nValor))
	          EndIf   	   
	          nValor     := SC6->(FieldGet(FieldPos("C6_ALQIMP"+Str(nX,1))))
	          nPosCampo  := SD2->(FieldPos("D2_ALQIMP"+Str(nX,1)))
	          If nPosCampo > 0 .And. nValor > 0
	             SD2->(FieldPut(nPosCampo,nValor))
	          EndIf   	   	       
	       Next nX		
	       If !Empty(cNumRem)  //Esta gerando NF a partir de um remito
	          SD2->D2_REMITO  := cNumRem         
	          SD2->D2_SERIREM := cSerieRem
	          SD2->D2_ITEMREM := SC6->C6_ITEM
	       EndIf
	    EndIf
	    
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Baixa a Quantidade devolvida (Devolucao)             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		 If (SC5->C5_TIPO == "2").or.(SC5->C5_TIPO$ "1|4".and.(SF4TIPOD(SC6->C6_TES)=="D"))
			dbSelectArea("SD1")
			dbSetOrder(1)
			If dbSeek(xFilial("SD1")+SC6->C6_NFORI+SC6->C6_SERIORI+SC5->C5_PESSOA+"1"+SC6->C6_ITEMORI)
				RecLock("SD1",.F.)
				SD1->D1_QTDDEV += SC6->C6_QUANT
				MsUnlock()
			EndIf
		EndIf
		  
		MsUnlock()
		M4M030AvalNF(1,"SD2")
		//Atualiza a quantidade classificada do remito que originou a nota fiscal
		If cPaisLoc != "BRA" .And. !Empty(cNumRem)
		   DbGoto(aRecnoRem[nY])
		   Reclock("SD2",.F.)
		   SD2->D2_QTDCLAS  := SC6->C6_QUANT
		   MsUnlock()
		EndIf

		//Daniel Matos
		Reclock("SC9",.T.)
			SC9->C9_DOC     := SF2->F2_DOC
			SC9->C9_SERIE   := SF2->F2_SERIE
			SC9->C9_PEDIDO  := SC6->C6_NUM
			SC9->C9_ITEM    := SC6->C6_ITEM
			SC9->C9_CODPROD := SC6->C6_CODPROD
			SC9->C9_QUANT   := SC6->C6_QUANT
		MsUnlock()
			
		dbSelectArea("SC6")
		RecLock("SC6",.F.)
			SC6->C6_QTDFAT += SC6->C6_QUANT
		MsUnlock()
				
		nY++					
		dbSelectArea("SC6")
		dbSkip()
	End
	If SC5->C5_REVENC == "2"
		cFilCod := xFilial("SEA")

		dbSelectArea("SEA")
		dbSetOrder(1)
		dbSeek(cFilCod+SC5->C5_NUM)
		While ( !Eof() .And. cFilCod == SEA->EA_FILIAL .And. ;
			SC5->C5_NUM == SEA->EA_NUM )
			RecLock("SE1",.T.)
			If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
				cNumBCO	:= GetSx8Num( "SE1" , "E1_NUMBCO" )
				If __lSx8
					ConfirmSx8()
				Else
					RollBackSx8()
				EndIf
			EndIf
			SE1->E1_FILIAL  	:= xFilial("SE1")
			SE1->E1_SERIE		:= SF2->F2_SERIE
			SE1->E1_NUM 		:= SF2->F2_DOC
			SE1->E1_TIPO		:= "2"
			SE1->E1_CODCAT 		:= SEA->EA_CODCAT
			SE1->E1_EMISSAO		:= SF2->F2_EMISSAO
			SE1->E1_PESSOA		:= SF2->F2_PESSOA
			SE1->E1_NOME		:= SA1->A1_NOME
			SE1->E1_MOEDA		:= SEA->EA_MOEDA
			SE1->E1_PARCELA		:= SEA->EA_PARCELA
			SE1->E1_VENCTO		:= SEA->EA_VENCTO
			SE1->E1_VENCORI		:= SE1->E1_VENCTO
			SE1->E1_VENCREA		:= DataValida(SEA->EA_VENCTO, POSICIONE("SA1",1,SF2->F2_PESSOA,"A1_VENCIM"))
			SE1->E1_VALOR		:= SEA->EA_VALOR
			SE1->E1_SALDO		:= SEA->EA_VALOR
			SE1->E1_ORIGEM		:= "SM4M010"  
	      SE1->E1_DESCRI		:= SEA->EA_DESCRI
	      If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		  		SE1->E1_SEUNUM		:= SF2->F2_DOC+SEA->EA_PARCELA+"2"+SF2->F2_PESSOA+SF2->F2_SERIE
		  		SE1->E1_NUMBCO		:= cNumBCO
	      EndIf
			If cPaisLoc != "BRA"
			   SE1->E1_VLCRUZ	:= xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,SE1->E1_EMISSAO)
			EndIf       
			
			If !Empty( SE1->( FieldPos( "E1_DTDIGIT" ) ) ) 
				SE1->E1_DTDIGIT := dDataBase()
			EndIf 	
			SE1->E1_FilORIG	:= IIf(Empty(SF2->F2_FILIAL),cFilAnt,SF2->F2_FILIAL)
			SE1->E1_FLUXO		:= "1" //"Sim"
			MsUnlock()
			dbSelectArea("SEA")
			dbSkip()
		EndDo
	Else
		cFilCod := xFilial("SEA")
	
		aVenc := Condicao(SC5->C5_BASEDUP,SC5->C5_COND,SC5->C5_VALIPI,dDataBase(),SC5->C5_ICMSRET)
		nx	  := 1
		dbSelectArea("SEA")
		dbSetOrder(1)
		dbSeek(cFilCod+SC5->C5_NUM)
		While ( !Eof() .And. cFilCod == SEA->EA_FILIAL .And. ;
			SC5->C5_NUM == SEA->EA_NUM )
			RecLock("SE1",.T.)
			If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
				cNumBCO	:= GetSx8Num( "SE1" , "E1_NUMBCO" )
				If __lSx8
					ConfirmSx8()
				Else
					RollBackSx8()
				EndIf
			EndIf
			SE1->E1_FILIAL		:= xFilial("SE1")
			SE1->E1_SERIE		:= SF2->F2_SERIE
			SE1->E1_NUM 		:= SF2->F2_DOC
			SE1->E1_TIPO		:= "2"
			SE1->E1_CODCAT 	:= SEA->EA_CODCAT
			SE1->E1_EMISSAO	:= SF2->F2_EMISSAO
			SE1->E1_PESSOA		:= SF2->F2_PESSOA
			SE1->E1_NOME		:= SA1->A1_NOME
			SE1->E1_MOEDA		:= SEA->EA_MOEDA
			SE1->E1_PARCELA	:= SEA->EA_PARCELA
			If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM" 
				SE1->E1_VENCTO		:= aVenc[nx][1]
				SE1->E1_VENCORI		:= SE1->E1_VENCTO
				SE1->E1_VENCREA		:= DataValida(aVenc[nx][1], POSICIONE("SA1",1,SF2->F2_PESSOA,"A1_VENCIM"))
			ElseIf FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
				SE1->E1_VENCTO		:= aVenc[1][1]
				SE1->E1_VENCORI		:= SE1->E1_VENCTO
				SE1->E1_VENCREA		:= DataValida(aVenc[1][1], POSICIONE("SA1",1,SF2->F2_PESSOA,"A1_VENCIM"))
			EndIf
			
			SE1->E1_VALOR		:= SEA->EA_VALOR
			SE1->E1_SALDO		:= SEA->EA_VALOR
			SE1->E1_ORIGEM		:= "SM4M010"  
	  	   SE1->E1_DESCRI		:= SEA->EA_DESCRI
	  	    
	  	   If FindFunction("FWGetProduct") .And. FWGetProduct() == "ST" 
		  		SE1->E1_SEUNUM		:= SF2->F2_DOC+SEA->EA_PARCELA+"2"+SF2->F2_PESSOA+SF2->F2_SERIE
		  		SE1->E1_NUMBCO		:= cNumBCO
	  	   EndIf
			If cPaisLoc != "BRA"
			   SE1->E1_VLCRUZ	:= xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,SE1->E1_EMISSAO)
			EndIf
			
			If !Empty( SE1->( FieldPos( "E1_DTDIGIT" ) ) ) 
				SE1->E1_DTDIGIT	:= dDataBase()
			EndIf 	
			SE1->E1_FilORIG	:= IIf(Empty(SF2->F2_FILIAL),cFilAnt,SF2->F2_FILIAL)	
			SE1->E1_FLUXO		:= "1" //"Sim"
			MsUnlock()
			dbSelectArea("SEA")
			dbSkip()
			nx++
		EndDo
	EndIf
	RecLock("SC5",.F.)
	SC5->C5_NUMNF	:= SF2->F2_DOC
	SC5->C5_SERNF	:= SF2->F2_SERIE
	SC5->C5_STATUS	:= "3"
	MsUnlock()
	
	//NSU - Daniel Matos 
	If cPaisLoc == "BRA" .And. GetMV("Mv_Estado") == "SC"
		FSD9Grv(SF2->F2_DOC,SF2->F2_SERIE,"SF2")
	EndIf
	
	If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM" 
		M4M030GrRa("") // Grava o Rateio por Centro de Custo
	EndIf		
EndIf

RestArea(aArea)
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RetIndex ³ Autor ³ Paulo Buscheta        ³ Data ³ 04/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os indices padroes do sistema para o arquivo       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Void  := RetIndex(ExpC1)                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Alias do arquivo                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RetIndex(xAlias,cNewAlias)
Local cIndex := ""
Local nIndex := 0
Local cArquivo := SDPath() + xAlias
Local aIdx
Local ni

DEFAULT xAlias := Alias()
DEFAULT cNewAlias := xAlias

If Select(cNewAlias) > 0
	DbSelectarea(cNewAlias)
Else
	Return -1
EndIf

If RddName()== "TOPCONN" .or. RddName()== "WIN400"
	DbSetOrder(1)
	Return -1
EndIf

SET FILTER TO           // Limpando Filtros 
DbClearInd()
aIdx := IndexList(xAlias)	//carrega lista de indices
nIndex := Len(aIdx)

If "CDX" $ RddName()
	DbSelectArea(cNewAlias)
	cIndex := RetArq(RddName(),cArquivo,.F.)
	DbSetIndex(cIndex)
Else
	For ni := 1 To Len(aIdx)
		DbSelectArea(cNewAlias)
		cIndex := RetArq(RddName(),cArquivo + RetAsc(ni,1,.T.),.F.)
		DbSetIndex(cIndex)
	Next
EndIf

DbSelectArea(cNewAlias)
DbSetOrder(1)
Return nIndex

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ChkSA8   ³ Autor ³ Wanderley Goncalves   ³ Data ³ 01/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Carrega tabela de Estados, de acordo com o pais corrente   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ChkSA8()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALL                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ChkSA8()
                       
Local aSA8	:= {}    
Local nX

dbSelectArea("SA8")

If cPaisLoc == "BRA"
	aSA8	:= {;
	{"AC", "ACRE" },;
	{"AL", "ALAGOAS"},;
	{"AM", "AMAZONAS"},;
	{"AP", "AMAPA"},;
	{"BA", "BAHIA"},;
	{"CE", "CEARA"},;
	{"DF", "DISTRITO FEDERAL"},;
	{"ES", "ESPIRITO SANTO"},;
	{"GO", "GOIAS"},;
	{"MA", "MARANHAO"},;
	{"MG", "MINAS GERAIS"},;
	{"MS", "MATO GROSSO DO SUL"},;
	{"MT", "MATO GROSSO"},;
	{"PA", "PARA"},;
	{"PB", "PARAIBA"},;
	{"PE", "PERNAMBUCO"},;
	{"PI", "PIAUI"},;
	{"PR", "PARANA"},;
	{"RJ", "RIO DE JANEIRO"},;
	{"RN", "RIO GRANDE DO NORTE"},;
	{"RO", "RONDONIA"},;
	{"RR", "RORAIMA"},;
	{"RS", "RIO GRANDE DO SUL"},;
	{"SC", "SANTA CATARINA"},;
	{"SE", "SERGIPE"},;
	{"SP", "SAO PAULO"},;
	{"TO", "TOCANTINS"}}
ElseIf cPaisLoc == "ARG"
	aSA8	:= {;         
	{"BA", "BUENOS AIRES" },;	
	{"CA", "CATAMARCA" },;
	{"CB", "CHUBUT"},;
	{"CF", "CAPITAL FEDERAL"},;
	{"CH", "CHACO"},;
	{"CO", "CORDOBA"},;
	{"CR", "CORRIENTES"},;
	{"DF", "DISTRICTO FEDERAL"},;
	{"ER", "ENTRE RIOS"},;
	{"EX", "EXTRANJERO"},;
	{"FO", "FORMOSA"},;
	{"JU", "JUJUY"},;
	{"LP", "LA PAMPA"},;
	{"LR", "LA RIOJA"},;
	{"ME", "MENDOZA"},;
	{"MI", "MISIONES"},;
	{"NE", "NEUQUEN"},;
	{"SA", "SALTA"},;
	{"SF", "SANTA FE"},;
	{"SJ", "SAN JUAN"},;
	{"SL", "SAN LUIS"},;
	{"TF", "TIERRA DEL FUEGO"},;
	{"TU", "TUCUMA"}}
ElseIf cPaisLoc == "CHI"
	aSA8	:= {;
	{"01", "AISEN DEL GENERAL CARLOS IBANEZ DEL CAMPO" },;
	{"02", "ANTOFAGASTA"},;
	{"03", "ARAUCANIA"},;
	{"04", "ATACAMA"},;
	{"05", "BIO-BIO"},;
	{"06", "COQUIMBO"},;
	{"07", "EXTRANJERO"},;	
	{"08", "LIBERTADOR GENERAL BERNARDO O'HIGGINS"},;
	{"09", "LOS LAGOS"},;
	{"10", "MAGALLANES Y DE LA ANTARTICA CHILENA"},;
	{"11", "MAULE"},;
	{"12", "REGION METROPOLITANA"},;
	{"13", "TARAPACA"},;
	{"14", "VALPARAISO"}}
ElseIf cPaisLoc == "PAR"
	aSA8	:= {;
	{"01", "ALTO PARAGUAY" },;
	{"02", "ALTO PARANA"},;
	{"03", "AMAMBAY"},;
	{"04", "ASUNCION"},;
	{"05", "BOQUERON"},;
	{"06", "CAAGUAZU"},;
	{"07", "CAAZAPA"},;	
	{"08", "CANINDEYU"},;
	{"09", "CENTRAL"},;
	{"10", "CONCEPCION"},;
	{"11", "CORDILLERA"},;
	{"12", "EXTRANJERO"},;	
	{"13", "GUAIRA"},;
	{"14", "ITAPUA"},;
	{"15", "MISIONES"},;
	{"16", "NEEMBUCU"},;
	{"17", "PARAGUARI"},;
	{"18", "PRESIDENTE HAYES"},;
	{"19", "SAN PEDRO"}}
ElseIf cPaisLoc == "MEX"
	aSA8	:= {;
	{"AC", "AGUASCALIENTES" },;
	{"BN", "BAJA CALIFORNIA NORTE"},;
	{"BS", "BAJA CALIFORNIA SUR"},;
	{"CA", "CAMPECHE"},;
	{"CL", "COLIMA"},;
	{"CH", "CHIAPAS"},; 
	{"CO", "COAHUILA"},;	
	{"CU", "CHIHUAHUA"},;
	{"DF", "DISTRITO FEDERAL"},;
	{"DG", "DURANGO"},;   
	{"GR", "GUERRERO"},;	
	{"HG", "HIDALGO"},;
	{"JA", "JALISCO"},;	
	{"JT", "GUANAJUATO"},;
	{"ME", "MEXICO"},;
	{"MI", "MICHOACAN"},;
	{"MO", "MORELOS"},;
	{"NA", "NAYARIT"},;
	{"NL", "NUEVO LEON"},;
	{"OA", "OAXACA"},;
	{"PU", "PUEBLA"},;   
	{"QR", "QUINTA ROO"},;	
	{"QT", "QUERETARO"},;      
	{"SI", "SINALOA"},;	
	{"SL", "SAN LUIS POTOSI"},;
	{"SN", "SONORA"},;
	{"TA", "TAMAULIPAS"},;	
	{"TB", "TABASCO"},;
	{"TL", "TLAXCALA"},;
	{"VE", "VERA CRUZ"},;
	{"YU", "YUCATAN"},;
	{"ZA", "ZACATECAS"}}
ElseIf cPaisLoc == "COL"
	aSA8	:= {;
	{"AM", "AMAZONAS" },;
	{"AN", "ANTIOQUIA"},;
	{"AR", "ARAUCA"},;
	{"AT", "ATHANTICO"},;
	{"BO", "BOLIVAR"},;
	{"BY", "BOYACA"},;
	{"CC", "CAUCA"},;
	{"CE", "CESAR"},;
	{"CH", "CHOCO"},;
	{"CO", "CORDOBA"},;
	{"CQ", "CAQUETA"},;
	{"CS", "CASANARE"},;
	{"CU", "CUNDINAMARCA"},;
	{"EX", "EXTRANJERO"},;
	{"GA", "GUAJIRA"},;
	{"GU", "GUAINIA"},;
	{"GV", "GUAVIARE"},;
	{"HU", "HUILA"},;
	{"MA", "MAGDALENA"},;
	{"ME", "META"},;
	{"NA", "NARIO"},;
	{"NS", "NORTE DE SANTADER"},;
	{"PU", "PUTUMAYO"},;
	{"QU", "QUINDIO"},;
	{"RI", "RISARALDA"},;
	{"SA", "SANTADER"},;
	{"SD", "SAN ANDRES Y PROVIDENCIA"},;
	{"SU", "SUCRE"},;
	{"TO", "TOLIMA"},;
	{"VA", "VALLE"},;
	{"VI", "VICHADA"},;
	{"VU", "VAUPES"}}	
ElseIf cPaisLoc $ "POR|EUA"
	aSA8	:= {;
	{"AA", "ARMED FORCES OF AMERICA" },;
	{"AE", "AREA EUROPE"},;
	{"AK", "ALASKA" },;	
	{"AL", "ALABAMA"},;
	{"AP", "AREA PACIFIC"},;	
	{"AR", "ARKANSAS"},;
	{"AZ", "ARIZONA"},;
	{"CT", "CONNECTICUT"},;
	{"DC", "DISTRICT OF COLUMBIA"},;	
	{"DE", "DELAWARE"},;		
	{"FL", "FLORIDA" },;
	{"GA", "GEORGIA"},;
	{"HI", "HAWAII"},; 
	{"IA", "IOWA"},;	
	{"ID", "IDAHO" },;
	{"IL", "ILLINOIS"},;
	{"IN", "INDIANA"},;
	{"KS", "KANSAS" },;
	{"KY", "KENTUCKY"},;
	{"LA", "LOUISIANA"},;
	{"MA", "MASSACHUSETTS"},;
	{"MD", "MARYLAND" },;
	{"MN", "MINNESOTA"},;
	{"MO", "MISSOURI"},;
	{"MP", "NORTHERN MARIANA ISLANDS" },;	
	{"MS", "MISSISSIPPI"},;
	{"MT", "MONTANA"},;
	{"NC", "NORTH CAROLINA"},;
	{"ND", "NORTH DAKOTA" },;	
	{"NH", "NEW HAMPSHIRE"},;
	{"NJ", "NEW JERSEY"},;	
	{"NM", "NEW MEXICO" },;
	{"NV", "NEVADA"},;	
	{"NY", "NEW YORK"},;
	{"OH", "OHIO"},;
	{"OK", "OKLAHOMA"},;
	{"OR", "OREGON"},;
	{"PA", "PENNSYLVANIA" },;
	{"PR", "PUERTO RICO"},;
	{"RI", "RHODE ISLAND"},;
	{"SC", "SOUTH CAROLINA"},;
	{"SD", "SOUTH DAKOTA"},;
	{"TN", "TENNESSEE"},;
	{"TX", "TEXAS" },;
	{"UT", "UTAH"},;
	{"VA", "VIRGINIA"},;
	{"VI", "US VIRGIN ISLANDS"},;
	{"VT", "VERMONT"},;	
	{"WA", "WASHINGTON"},;    
	{"WI", "WISCONSIN"},;	
	{"WV", "WEST VIRGINIA" },;
	{"WY", "WYOMING"}}
ElseIf cPaisLoc == "DOM"
	aSA8	:= {;
	{"01", "AZUA" },;
	{"02", "BAORUCO"},;
	{"03", "BARAHONA"},;
	{"04", "DAJABON"},;
	{"05", "DISTRITO NACIONAL"},;
	{"06", "DUARTE"},;
	{"07", "ELIAS PINA"},;
	{"08", "EL SEIBO"},;		
	{"09", "ESPAILLAT"},;
	{"10", "HATO MAYOR"},;
	{"11", "INDEPENDENCIA"},;
	{"12", "LA ALTAGRACIA"},;	
	{"13", "LA ROMANA"},;
	{"14", "LA VEGA"},;
	{"15", "MARIA TRINIDAD SANCHEZ"},;
	{"16", "MONSENOR NOUEL"},;
	{"17", "MONTE CRISTI"},;	
	{"18", "MONTE PLATA"},;	 
	{"19", "PEDERNALES"},;
	{"20", "PERAVIA"},;
	{"21", "PUERTO PLATA"},;
	{"22", "SALCEDO"},;
	{"23", "SAMANA"},;
	{"24", "SANCHEZ RAMIREZ"},;	
	{"25", "SAN CRISTOBAL"},;
	{"26", "SAN JUAN"},;	
	{"27", "SAN PEDRO DE MACORIS"},;	
	{"28", "SANTIAGO"},;		
	{"29", "SANTIAGO RODRIGUEZ"},;
	{"30", "VALVERDE"}}
ElseIf cPaisLoc == "URU"
	aSA8	:= {;
	{"AR", "ARTIGAS" },;
	{"CA", "CANELONES"},;
	{"CL", "CERRO LARGO"},;
	{"CO", "COLONIA"},;
	{"DU", "DURAZNO"},;
	{"EX", "EXTRANJERO"},;	
	{"FL", "FLORES"},;
	{"FO", "FLORIDA"},;
	{"LA", "LAVALLEJA"},;
	{"MA", "MALDONADO"},;
	{"MO", "MONTEVIDEO"},;
	{"PA", "PAYSANDU"},;
	{"RN", "RIO NEGRO"},;
	{"RI", "RIVERA"},;
	{"RO", "ROCHA"},;
	{"SA", "SALTO"},;
	{"SJ", "SAN JOSE"},;
	{"SO", "SORIANO"},;
	{"TA", "TACUAREMBO"},;
	{"TT", "TREINTA Y TRES"},;
	{"TF", "TIERRA DEL FUEGO"},;
	{"TU", "TUCUMAN"}}	
ElseIf cPaisLoc == "VEN"
	aSA8	:= {;
	{"01", "AMAZONAS" },;
	{"02", "ANZOATEGUI"},;
	{"03", "APURE"},;
	{"04", "ARAGUA"},;
	{"05", "BARINAS"},;
	{"06", "BOLIVAR"},;
	{"07", "CARABOBO"},;
	{"08", "COJEDES"},;		
	{"09", "DELTA AMACURO"},;
	{"10", "DEPENDENCIAS FEDERALES"},;
	{"11", "DISTRITO FEDERAL"},;
	{"12", "FALCON"},;	
	{"13", "GUARICO"},;
	{"14", "LARA"},;
	{"15", "MERIDA"},;
	{"16", "MIRANDA"},;
	{"17", "MONAGAS"},;	
	{"18", "NUEVA ESPARTA"},;	 
	{"19", "PORTUGUESA"},;
	{"20", "SUCRE"},;
	{"21", "TACHIRA"},;
	{"22", "TRUJILLO"},;
	{"23", "VARGAS"},;
	{"24", "YARACUY"},;
	{"25", "ZULIA"}}	
ElseIf cPaisLoc == "COS"
	aSA8	:= {;
	{"01", "ALAJUELA" },;
	{"02", "CARTAGO"},;
	{"03", "GUANACASTE"},;
	{"04", "HEREDIA"},;
	{"05", "LIMON"},;
	{"06", "PUNTARENAS"},;
	{"07", "SAN JOSE"}}
ElseIf cPaisLoc == "PER"
	aSA8	:= {;
	{"01", "AMAZONAS" },;
	{"02", "ANCASH"},;
	{"03", "APURIMAC"},;
	{"04", "AREQUIPA"},;
	{"05", "AYACUCHO"},;
	{"06", "CAJAMARCA"},;
	{"07", "CALLAO"},;
	{"08", "CUSCO"},;		
	{"09", "HUANCAVELICA"},;
	{"10", "HUANUCO"},;
	{"11", "ICA"},;
	{"12", "JUNIN"},;	
	{"13", "LA LIBERTAD"},;
	{"14", "LAMBAYEQUE"},;
	{"15", "LIMA"},;
	{"16", "LORETO"},;
	{"17", "MADRE DE DIOS"},;	
	{"18", "MOQUEGUA"},;	 
	{"19", "PASCO"},;
	{"20", "PIURA"},;
	{"21", "PUNO"},;
	{"22", "SAN MARTIN"},;
	{"23", "TACNA"},;
	{"24", "TUMBES"},;
	{"25", "UCAYALI"}}	
ElseIf cPaisLoc == "EQU"
	aSA8	:= {;
	{"01", "AZUAY" },;
	{"02", "BOLIVAR"},;
	{"03", "CANAR"},;
	{"04", "CARCHI"},;
	{"05", "CHIMBORAZO"},;
	{"06", "COTOPAXI"},;
	{"07", "EL ORO"},;
	{"08", "ESMERALDAS"},;		
	{"09", "GALAPAGOS"},;
	{"10", "GUAYAS"},;
	{"11", "IMBABURA"},;
	{"12", "LOJA"},;	
	{"13", "LOS RIOS"},;
	{"14", "MANABI"},;
	{"15", "MORONA-SANTIAGO"},;
	{"16", "NAPO"},;
	{"17", "ORELLANA"},;	
	{"18", "PASTAZA"},;	 
	{"19", "PICHINCHA"},;
	{"20", "SUCUMBIOS"},;
	{"21", "TUNGURAHUA"},;
	{"22", "ZAMORA-CHINCHIPE"}}
ElseIf cPaisLoc == "PAN"
	aSA8	:= {;
	{"01", "BOCAS DEL TORO" },;
	{"02", "CHIRIQUE"},;
	{"03", "COCLE"},;
	{"04", "COLON"},;
	{"05", "DARIEN"},;
	{"06", "HERRERA"},;
	{"07", "LOS SANTOS"},;
	{"08", "PANAMA"},;		
	{"09", "SAN BLAS"},;
	{"10", "VERAGUAS"}}
ElseIf cPaisLoc == "BOL"
	aSA8	:= {;
	{"01", "CHUQUISACA" },;
	{"02", "COCHABAMBA"},;
	{"03", "BENI"},;
	{"04", "LA PAZ"},;
	{"05", "ORURO"},;
	{"06", "PANDO"},;
	{"07", "POTOSI"},;
	{"08", "SANTA CRUZ"},;		
	{"09", "TARIJA"}}
ElseIf cPaisLoc == "SAL"
	aSA8	:= {;
	{"01", "AHUACHAPAN" },;
	{"02", "CABANAS"},;
	{"03", "CHALATENANGO"},;
	{"04", "CUSCATLAN"},;
	{"05", "LA LIBERTAD"},;
	{"06", "LA PAZ"},;
	{"07", "LA UNION"},;
	{"08", "MORAZAN"},;		
	{"09", "SAN MIGUEL"},;
	{"10", "SAN SALVADOR"},;
	{"11", "SANTA ANA"},;
	{"12", "SAN VICENTE"},;	
	{"13", "SONSONATE"},;
	{"14", "USULUTAN"}}	
EndIf

For nx := 1 to len(aSA8)
	If !dbSeek(xFilial("SA8")+aSA8[nx][1])
		RecLock("SA8",.T.)
		SA8->A8_FILIAL  := xFilial("SA8")		
		SA8->A8_SIGLA	:= aSA8[nx][1]
		SA8->A8_DESCRI	:= aSA8[nx][2]
		MsUnlock()
	EndIf
Next
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMEstado ³ Autor ³ Wanderley Goncalves   ³ Data ³ 01/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida Estado                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SMEstado(cEst)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Sigla                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALL                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SMEstado(cEst,lDesc)
                     
Local lRet := .T.

   
DbSelectArea("SA8")
DbSetOrder(1)

If !DbSeek(xFilial("SA8")+cEst)
	MsgStop(OemToAnsi(STR0032))  //"Sigla de Estado inválida"
	lRet := .F.  
EndIf	

Return lRet


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMVldCat ³ Autor ³ Wanderley Goncalves   ³ Data ³ 04/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida se Categoria e receita ou despesa                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SMVldCat(ExpC1,ExpC2)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 := Categoria                                         ³±±
±±³          ³ ExpC2 := "1" = Receita, "2" = Despesa                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALL                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SMVldCat(cCateg,cTipo)
Local aAreaSED := SED->( GetArea() )
Local lRet := .T.
Do Case
	Case cTipo == "1"
		cTipo := "1/7"
	Case cTipo == "2"
		cTipo := "2/3/4/5/6/8/9/0"
EndCase

SED->( DbSetOrder(1) )
If SED->( MsSeek(xFilial("SED")+cCateg) )
	If !SED->ED_TPCART $ cTipo
		HELP(2,"TIPOINV",STR0033) //"Categoria nao compativel com o Tipo da Carteira"
		lRet := .F.
	EndIf		
Else
	lRet := .F.
EndIf
RestArea(aAreaSED)
Return lRet	

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³FUN€ÇO    ³ CalcPrazo  ³ AUTOR ³ ARY MEDEIROS        ³ DATA ³ 25/08/92 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI‡…O ³ DEVOLVE O PRAZO DE ENTREGA DE UM PRODUTO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE   ³ ExpN1 := CalcPrazo(Expc2)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³PARAMETROS³ ExpN1 := Retorna prazo de entrega em numero de dias        ³±±
±±³          ³ ExpC2 := Produto a ser pesquisado                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CalcPrazo(cProduto,nQuant)
Local cAlias	:= Alias()
Local nPrazo	:=0 
Local nSavRec	:= RecNo()
nQuant := IIF(nQuant == Nil,0,nQuant)

DbSelectArea("SB1")
If B1_CODPROD != cProduto
    dbSeek(xFilial("SB1")+cProduto)
Endif
nQuant 		:= IIF(nQuant==0,B1_LE,nQuant)
nQuant 		:= IIF(nQuant==0,1,nQuant)

nPrazo := B1_PE

If B1_TIPE == "1"			// Hora
	nPrazo := Int(nPrazo/24)
ElseIf B1_TIPE == "3"		// Semana
	nPrazo *= 7
ElseIf B1_TIPE == "4"		// Mes
	nPrazo *= 30
ElseIf B1_TIPE == "5"		// Ano
	nPrazo *= 365
EndIf

dbSelectArea(cAlias)
dbGoTo(nSavRec)
Return nPrazo
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o    ³ PrazoEstru                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor     ³ Rodrigo de Almeida Sartorio              ³ Data ³ 30/09/97 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Varre a estrutura do produto e calcula o prazo de entrega  ³±±
±±³           ³ somado de todos os seus niveis                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe    ³ ExpN1:=PrazoEstru(ExpC1,ExpN2)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ ExpC1 = String com o codigo do produto                     ³±±
±±³           ³ ExpN1 = Retorno do numero de dias do prazo de entrega      ³±±
±±³           ³ ExpN2 = Quantidade do Produto                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PrazoEstru(cProduto,nQuant)
Local nTotPrazo  := 0  // Prazo de Entrega total do produto
Local nPrazoNiv  := 0  // Prazo de Entrega deste Nivel
Local nTestPrazo := 0  // Prazo de Entrega teste (se maior que o atual, se torna o atual)
Local nNivel     := "" // Nivel da Estrutura em que esta sendo feito o calculo
Local cNomeArq   := ""
Local i          := 0
Local cAlias     := Alias()
Local nRecno     := Recno()
Local nOrder     := IndexOrd()
Local nOrdSG1    := SG1->(IndexOrd())
Local nRecSG1    := SG1->(Recno())
Local nOrdSB1    := SB1->(IndexOrd())
Local nRecSB1    := SB1->(Recno())

Private nEstru     := 0

cNomeArq := Estrut2(cProduto,nQuant)
dbSelectArea("ESTRUT")
For i := ESTRUT->(LastRec()) to 1 Step -1
	ESTRUT->(dbGoto(i))
	If Empty(nNivel)
		nNivel    := ESTRUT->NIVEL
		nPrazoNiv := CalcPrazo(ESTRUT->COMP, ESTRUT->QUANT)
	ElseIf !Empty(nNivel)
		If ESTRUT->NIVEL < nNivel
			nNivel    := ESTRUT->NIVEL
			nTotPrazo += nPrazoNiv
			nPrazoNiv := CalcPrazo(ESTRUT->COMP, ESTRUT->QUANT)
		Else
			nTestPrazo := CalcPrazo(ESTRUT->COMP, ESTRUT->QUANT)
			If nTestPrazo > nPrazoNiv
				nPrazoNiv := nTestPrazo
			EndIf
		EndIf
	EndIf
	// Soma Prazo do Ultimo
	If i == 1
		nTotPrazo += nPrazoNiv
	EndIf
Next i

dbSelectArea("ESTRUT")
dbCloseArea()
Ferase(cNomeArq+GetDBExtension())
Ferase(cNomeArq+OrdBagExt())

dbSelectArea(cAlias)
dbSetOrder(nOrder)
dbGoto(nRecno)
SG1->(dbSetOrder(nOrdSG1))
SG1->(dbGoto(nRecSG1))
SB1->(dbSetOrder(nOrdSB1))
SB1->(dbGoto(nRecSB1))

Return nTotPrazo

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ Estrut2  ³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 24/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Faz a explosao de uma estrutura a partir do SG1            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ Estrut2(ExpC1,ExpN1,ExpC2,ExpC3)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do produto a ser explodido                  ³±±
±±³          ³ ExpN1 = Quantidade a ser explodida                         ³±±
±±³          ³ ExpC2 = Alias do arquivo de trabalho                       ³±±
±±³          ³ ExpC3 = Nome do arquivo criado                             ³±±
±±³          ³ ExpL1 = Monta a Estrutura exatamente como se ve na tela    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observa‡„o³ Como e uma funcao recursiva precisa ser criada uma variavel³±±
±±³          ³ private nEstru com valor 0 antes da chamada da fun‡„o.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function Estrut2(cProduto,nQuant,cAliasEstru,cArqTrab,lAsShow)
Local nRegi			:=0
Local nQuantItem	:=0
Local aCampos		:={}
Local lAdd			:=.F.
Local nRecno		:= 0
Local cTam			:= ''
Local cTamDec		:= ''
Local cFilCod       := ""

cAliasEstru:=IF(cAliasEstru == NIL,"ESTRUT",cAliasEstru)
nQuant:=IF(nQuant == NIL,1,nQuant)
lAsShow:=IF(lAsShow==NIL,.F.,lAsShow)
nEstru++
If nEstru == 1
	// Cria arquivo de Trabalho
	AADD(aCampos,{"NIVEL","C",6,0})
	cTam	:= FieldDic("G1_CODPROD",SD_FSIZE,"SG1")
	AADD(aCampos,{"CODIGO","C",cTam,0})
	cTam	:= FieldDic("G1_COMP",SD_FSIZE,"SG1")
	AADD(aCampos,{"COMP","C",cTam,0})
	cTam	:= FieldDic("G1_QUANT",SD_FSIZE,"SG1")
	cTamDec	:= FieldDic("G1_QUANT",SD_FDECIMAL,"SG1")
	AADD(aCampos,{"QUANT","N",Max(cTam,18),cTamDec})
	cTam	:= FieldDic("G1_TRT",SD_FSIZE,"SG1")
	AADD(aCampos,{"TRT","C",cTam,0})
	cArqTrab := CriaTrab(aCampos)
	If Select(cAliasEstru) > 0
		dbSelectArea(cAliasEstru)
		dbCloseArea()
	EndIf
	Use &cArqTrab NEW Exclusive Alias &(cAliasEstru)
	IndRegua(cAliasEstru,cArqTrab,"NIVEL+CODIGO+COMP+TRT",,,STR0034)	//"Selecionando Registros..."
	dbSetIndex(cArqtrab+OrdBagExt())
EndIf

cFilCod := xFilial("SG1")
dbSelectArea("SG1")
dbSetOrder(1)
dbSeek(cFilCod+cProduto)
While !Eof() .And. cFilCod == G1_FILIAL .And. G1_CODPROD == cProduto
	nRegi:=Recno()
	If G1_CODPROD != G1_COMP
		lAdd:=.F.
		If !(&(cAliasEstru)->(dbSeek(xFilial("SG1")+StrZero(nEstru,6)+SG1->G1_CODPROD+SG1->G1_COMP+SG1->G1_TRT)))
			nQuantItem:=ExplEstr(nQuant)
			RecLock(cAliasEstru,.T.)
			NIVEL 	:= 	StrZero(nEstru,6)
			CODIGO	:= 	SG1->G1_CODPROD
			COMP	:= 	SG1->G1_COMP
			QUANT	:= 	nQuantItem
			TRT		:=	SG1->G1_TRT
			MsUnlock()
			lAdd:=.T.
			dbSelectArea("SG1")
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se existe sub-estrutura                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nRecno:=Recno()
		IF dbSeek(xFilial("SG1")+G1_COMP)
			Estrut2(G1_CODPROD,nQuantItem,cAliasEstru,cArqTrab,lAsShow)
			nEstru --
		Else
			dbGoto(nRecno)
			If !(&(cAliasEstru)->(dbSeek(xFilial("SG1")+StrZero(nEstru,6)+SG1->G1_CODPROD+SG1->G1_COMP+SG1->G1_TRT))) .Or. (lAsShow.And.!lAdd)
				nQuantItem:=ExplEstr(nQuant)
				RecLock(cAliasEstru,.T.)
				NIVEL	:= StrZero(nEstru,6)
				CODIGO	:= SG1->G1_CODPROD
				COMP	:= SG1->G1_COMP
				QUANT	:= nQuantItem
				TRT		:= SG1->G1_TRT
				MsUnlock()
				dbSelectArea("SG1")
			EndIf
		Endif
	EndIf
	dbGoto(nRegi)
	dbSkip()
Enddo
Return cArqTrab

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ EndFilBrw³ Autor ³ Edson Maricate        ³ Data ³08.07.1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna os indices padroes e apaga os arquivos temporarios.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias : Alias do Arquivo da MBrowse                        ³±±
±±³          ³aQuery : [1] Nome do Arquivo Fisico                         ³±±
±±³          ³         [2] Ordem Correspondente ao Sindex                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function EndFilBrw(cAlias,aQuery)

dbSelectArea(cAlias)
RetIndex(cAlias)
dbClearFilter()
aEval(aQuery,{|x| Ferase(x[1]+OrdBagExt())})
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MsDecimais³ Autor ³ Fernando Machima      ³ Data ³15.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a qtde de casas decimais da moeda selecionada      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cMoeda : moeda                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MsDecimais(cMoeda)

DEFAULT cMoeda := "1"

Return GetMv("MV_CENT"+cMoeda)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³GravaEmp  ³ Rev.  ³ Marcelo Pimentel      ³ Data ³ 07.03.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tratamento na geracao de empenhos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³GravaEmp(ExpC01,ExpC02,ExpN01,ExpC03,ExpC04,ExpC05,ExpC06,  ³±±
±±³          ³         ExpD01,ExpD01,ExpL01,ExpL02,ExpL03)                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC01: Codigo do Produto         - Obrigatorio             ³±±
±±³          ³ExpC02: Local                     - Obrigatorio             ³±±
±±³          ³ExpN01: Quantidade                - Obrigatorio             ³±±
±±³          ³ExpC03: Ordem de Producao                                   ³±±
±±³          ³ExpC04: Pedido de Vendas                                    ³±±
±±³          ³ExpC05: Item do Pedido de Vendas                            ³±±
±±³          ³ExpC06: Op original                                         ³±±
±±³          ³ExpD01: Data de Entrega do Empenho                          ³±±
±±³          ³ExpA01: Array para o travamento dos saldos, caso nao seja   ³±±
±±³          ³        informado nao havera travamento.                    ³±±
±±³          ³ExpL01: Flag que indica se estorna empenho                  ³±±
±±³          ³ExpL04: Flag que indica se grava registro no SD4            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GravaEmp(cProduto,cLocal,nQtd,cOp,cTrt,cPedido,cItem,cOpOrig,dEntrega,aTravas,lEstorno,lEmpSB2,lGravaSD4,cLote,dValidade,dFabrica)
Local aArea:=GetArea()

Default cLote := CriaVar("SB2","B2_LOTE")
Default dValidade := CtoD("")
Default dFabrica := CtoD("")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preenche parametros nao recebidos pela funcao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lEstorno  :=IF(lEstorno		== NIL,.F.,lEstorno)
lGravaSD4 :=IF(lGravaSD4	== NIL,.F.,lGravaSD4)
lEmpSB2   :=IF(lEmpSB2		== NIL,.T.,lEmpSB2)
cPedido   :=IF(cPedido		== NIL,CriaVar("SC2","C2_PEDIDO"),cPedido)
cOpOrig   :=IF(cOpOrig		== NIL,CriaVar("SD4","D4_OPORIG"),cOpOrig)
cOp       :=IF(cOp			== NIL,CriaVar("SD4","D4_OP"),cOp)
cTrt      :=IF(cTrt			== NIL,CriaVar("SD4","D4_TRT"),cTrt)

If !lEstorno
	If lGravaSD4
		SMReplD4(cProduto,cLocal,dEntrega,nQtd,cOp,cTrt,cOpOrig,cLote,dValidade,dFabrica)
	EndIf
	If lEmpSB2
		If SMSeekSB2(cProduto,cLocal,"",cLote,dValidade,dFabrica)
			SMAvalOP(cProduto,cLocal,nQtd,"S",1,cLote,dValidade,dFabrica)
		EndIf
	EndIf
Else
	If SMSeekSB2(cProduto,cLocal,"",cLote,dValidade,dFabrica)
		SMAvalOP(cProduto,cLocal,nQtd,"S",2,cLote,dValidade,dFabrica)
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Remove travas dos registros utilizados                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MaDesTrava(aTravas)
RestArea(aArea)
Return(.T.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ SMReplD4     ³Rev.  ³Marcelo Pimentel      ³Data³ 07/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava registros de empenho (SD4)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Produto                                  ³±±
±±³          ³ ExpC2 = Local do Empenho                                   ³±±
±±³          ³ ExpD1 = Data do Empenho                                    ³±±
±±³          ³ ExpN1 = Quantidade do Empenho                              ³±±
±±³          ³ ExpC3 = Ordem de Producao                                  ³±±
±±³          ³ ExpC7 = OP origem do produto                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function SMReplD4(cProduto,cLocal,dEntrega,nQuantItem,cOp,cTrt,cOpOrig,cLote,dValidade,dFabrica)
Local lNew := .F.
Default cLote		:= CriaVar("SB2","B2_LOTE")
Default dValidade	:= CtoD("")
Default dFabrica	:= CtoD("")


SD4->( dbSetOrder(1) )
SD4->( MsSeek(xFilial("SD4")+cProduto+cOp+cTrt) )
If SD4->( Eof() )
	lNew := .T.
ElseIf (SD4->D4_OPORIG <> cOpOrig) .Or. ( SD4->D4_LOTE <> cLote ) .Or. ( SD4->D4_LOCAL <> cLocal )
	lNew := .T.
EndIf

RecLock("SD4",lNew)
SD4->D4_FILIAL  := xFilial("SD4")
SD4->D4_CODPROD	:= cProduto
SD4->D4_OP		:= cOp
SD4->D4_TRT    := cTrt
SD4->D4_DATA	:= dEntrega
SD4->D4_LOCAL	:= cLocal
SD4->D4_QUANT	:= D4_QUANT+nQuantItem
SD4->D4_QTDEORI	:= D4_QTDEORI+nQuantItem
SD4->D4_OPORIG	:= cOpOrig
SD4->D4_LOTE	:= cLote
SD4->D4_DTVALID	:= dValidade      
SD4->D4_DTFABRI := dFabrica
MsUnlock()
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SMSaldoSB2³ Rev.  ³Marcelo Pimentel       ³ Data ³ 08/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o saldo do arquivo SB2                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SaldoSB2() 									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SMALLERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function SMSaldoSB2()
Return QtdComp(SB2->B2_QATU+SB2->B2_SALSC+SB2->B2_SALPC+SB2->B2_SALOPE-SB2->B2_SALPV-SB2->B2_SALOPS)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SMSalOSB2³Autor  ³ Rafael Almeida      º Data ³  28/08/09  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna o saldo disponivel para OS de um produto           º±±
±±º          ³ no SB2.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMSalOSB2(cProduto,cLocal,cLote)  
/*****************************************
*
*
***/
Local aAreaOld := GetArea()
Local nSaldo   := 0

dbSelectArea("SB2")
dbSetOrder(1)
dbSeek(xFilial("SB2")+cProduto+cLocal+cLote)
nSaldo := QtdComp(SB2->B2_QATU-SB2->B2_SALPV-SB2->B2_SALOPS-SB2->B2_SALOS)

RestArea(aAreaOld)

Return(nSaldo)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±D±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CalcLote  ³ Autor ³ Waldemiro L. Lustosa  ³ Data ³ 24/02/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calcula a Necessidade para Geracao de Ordens de Producao ou ³±±
±±³          ³Solicitacoes de Compra de acordo com o Lote Economico.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ExpA1 := CalcLote(ExpC1,ExpN1,ExpC2)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ ExpA1 = Array Simples com Quantidades calculadas           ³±±
±±³          ³ ExpC1 = Produto a ser pesquisado                           ³±±
±±³          ³ ExpN1 = Necessidade de Producao                            ³±±
±±³          ³ ExpC2 = "C" - Comprado ou "F" - Fabricado                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Gen‚rico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CalcLote(cProduto,nNeces,cModo)
Local aQtd := {}
Local cAlias := Alias()
Local nRecno := Recno()
Local nIndice := IndexOrd()
Local nQtdUlt
Local nLoteMin
Local cQuebra
Local aQtdNQ := {}
Local nQuant := 0
Local nX	:= 0

nNeces  :=IIF( nNeces > 0 , nNeces , 0 )
cQuebra := Iif(cModo == "F" , GetMv("MV_QUEBROP") , GetMv("MV_QUEBRSC"))

DbSelectArea("SB1")
DbSetOrder(1)
If DbSeek(xFilial("SB1")+cProduto)
	nLoteMin := B1_LM

	If B1_LE > 0
		// Tenta Lote Minimo e apos isso Lote Economico
		If nNeces <= nLoteMin
			Aadd(aQtd,nLoteMin)
			nNeces := 0
		ElseIf nNeces < B1_LE
			Aadd(aQtd,B1_LE)
			nNeces := 0
		EndIf
		While nNeces > 0
			If nNeces < B1_LE
				If nLoteMin > 0
					If nNeces <= nLoteMin
						Aadd(aQtd,nLoteMin)
					Else
						If nNeces > ( Round( nNeces / nLoteMin ,0) * nLoteMin )
							nQtdUlt := ( Round( nNeces / nLoteMin ,0) +1 ) * nLoteMin
						Else
							nQtdUlt := Round( nNeces / nLoteMin ,0) * nLoteMin
						EndIf
						Aadd(aQtd,nQtdUlt)
					EndIf
				Else
					Aadd(aQtd,nNeces)
				EndIf
			Else
				Aadd(aQtd,B1_LE)
				If nNeces <= B1_LE
					nNeces := 0
				EndIf
			EndIf
			nNeces -= aQtd[Len(aQtd)]
		End
	Else
		Aadd(aQtd,Max(nLoteMin,nNeces))
	EndIf
Else
	Aadd(aQtd,nNeces)
EndIf

If cQuebra == "N"
	For nX := 1 to Len(aQtd)
		nQuant += aQtd[nX]
	Next
	Aadd(aQtdNQ,nQuant)
EndIf

DbSelectArea(cAlias)
DbSetOrder(nIndice)
DbGoTo(nRecno)

Return Iif( cQuebra == "N", aQtdNQ , aQtd )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MaDesTrava³ Autor ³Eduardo Riera          ³ Data ³23.03.99  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Destravamento de Multiplos Registros                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: Array [1] Alias()                                    ³±±
±±³          ³             [2] RecNo(0                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MaDesTrava(aTravas)

Local aArea 	:= GetArea()
Local nCntFor	:= 0

If ( aTravas!=Nil )
	For nCntFor := 1 To Len(aTravas)
		dbSelectArea(aTravas[nCntFor,1])
		dbGoto(aTravas[nCntFor,2])
		MsUnLock()
	Next nCntFor
EndIf

RestArea(aArea)
Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CarregaSa6³ Autor ³ Wagner Xavier 		³ Data ³ 21/03/96 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Carrega  as variaveis banco/agencia/conta em get's.         ³±±
±±³			 ³As variaveis cBanco,cAgencia,cConta,cMoeda deverao ser pas- ³±±
±±³			 ³sadas por referencia. 								      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³CarregaSa6(Exp1,ExpC2,ExpC3,ExpC4)       				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Banco, Agencia, Conta, Moeda                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CarregaSa6(cBanco,cAgencia,cConta,cMoeda)

Local aArea  := GetArea()
Local cChave := cBanco+Iif(Empty(cAgencia),"",cAgencia)+Iif(Empty(cConta),"",cConta)
Local lRet   := .T.

DbSelectArea("SA6")
DbSetOrder(1)
DbSeek(xFilial("SA6")+cChave)
If !Found()
   HELP(2,"BCONOTFOUND",STR0037,STR0038)  //"Banco nao cadastrado"###"Verifique o codigo do banco, agencia e conta digitados"	
   lRet  := .F.
Else
   cAgencia  := Iif(cAgencia==NIl .Or. Empty(cAgencia),SA6->A6_AGENCIA, cAgencia)
   cConta    := Iif(cConta  ==Nil .Or. Empty(cConta  ),SA6->A6_CONTA  , cConta  )
   cMoeda    := Iif(cPaisLoc != "BRA",SA6->A6_MOEDA,"1")
End

RestArea(aArea)

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SetMoedaNi³ Autor ³ Fernando Machima      ³ Data ³ 20/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Inicializa o array de taxa de moeda(__aMoeda - static).     ³±±
±±³          ³Rotina chamada quando insere, deleta ou modifica uma moeda  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³SetMoedaNil()                          				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SetMoedaNil()

__aMoeda := Nil

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SmallNumRe³ Autor ³Fernando Machima       ³ Data ³06.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o proximo numero do remito a ser utilizado          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero do Remito                                     ³±±
±±³          ³ExpC2: Serie do remito                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SmallNumRem(cSerieRem,cNumRem)

Local lRet		:= .T.
Local lAchou	:= .T.
Local lLockX6	:= .F.
Local cConteudo	:= ''
Local nCnt01	:= 0
Local aArea		:= GetArea()
Local aAreaSF2	:= SF2->(GetArea())
Local cNomeDoc  := FieldDic("D2_REMITO",SD_FTITLE,"SD2")
Local nTamNota  := FieldDic("F1_DOC",SD_FSIZE,"SF1")
Local nTamSer   := FieldDic("F1_SERIE",SD_FSIZE,"SF1")-1

dbSelectArea("SX6")
cNumRem   := StrZero(Val(GETMV("MV_NUMREM")),nTamNota)
cSerieRem := Iif(cPaisLoc<>"ARG",SPACE(nTamSer),"R"+Space(nTamSer-1))   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trava o registro no SX6               				         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !lLockX6 .And. (nCnt01++ < 200)
   lLockX6 := MsRLock()
   If !lLockX6
      Inkey(1)
   EndIf
EndDo
If lLockX6
   While lAchou
      lAchou	:= .F.
      dbSelectArea("SF2")
	  dbSetOrder(3)
	  If dbSeek(xFilial("SF2")+"4"+cNumRem+cSerieRem) //Tipo+Doc+Serie
	     lAchou := .T.
      EndIf
	  If lAchou
	     cNumRem	:= Soma1( cNumRem , Len(SF2->F2_DOC) )
      EndIf
   End
   RecLock("SX6",.F.)
   cConteudo := Soma1(cNumRem,Len(SF2->F2_DOC))			
   SX6->X6_CONTEUD	:= cConteudo
   SX6->X6_CONTSPA	:= cConteudo
   SX6->X6_CONTENG	:= cConteudo
   MsUnlock()		
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Libera o SX6                                                           ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   If !InTransact() //Nao retirar
      SX6->(MsRUnLock())
   EndIf
Else
   //"Problema no travamento da numeracao do(a)"+cNomeDoc
   //"Verifique o possivel travamento da numeracao por outras estacoes."				
   HELP(2,"NUMREM",STR0039+cNomeDoc,STR0036)
   lRet := .F.
EndIf

RestArea(aAreaSF2)
RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³TesImpInf ³ Autor ³ Julio Cesar    	    ³ Data ³ 21.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna um array com os dados dos impostos relacionados com³±±
±±³			 ³ o tes que ‚ pasado como parametro. Usado para Impostos nas |±±
±±³			 ³ Localizacoes no Exterior.				   			      ³±±
±±³			 ³ aImpFlag[n][1]-> Codigo do Imposto						  ³±±
±±³			 ³ 		   [n][2]-> Se o valor do imposto incide na Nota 	  ³±±
±±³			 ³ 		   [n][3]-> Se o valor do imposto incide na Duplicata ³±±
±±³			 ³ 		   [n][4]-> Aliquota do imposto                       ³±±
±±³			 ³ 		   [n][5]-> Campo onde e gravada a base e o valor do  ³±±
±±³			 ³ 		            imposto.                                  ³±± 
±±³			 ³ 		   [n][6]-> Descricao do Imposto                      ³±±
±±³			 ³ 		   [n][7]-> Se o valor do imposto incide no custo     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Parametro³ cTes -> Codigo de Entrada-Saida							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico Localizacoes.									  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function TesImpInf(cTes)
Local aArea    := {}
Local aImpFlag := {}
Local cFilCod  := xFilial("SFC") 

aArea := GetArea()

SFB->(DbSetOrder(1))

DbSelectArea("SFC")
DbSetOrder(1)
DbSeek(cFilCod+cTes)
While !Eof() .and. cFilCod == SFC->FC_FILIAL .and. cTes == SFC->FC_COD
	If SFB->(DbSeek(xFilial("SFB")+SFC->FC_IMPOSTO))
		Aadd(aImpFlag,{SFB->FB_CODIGO,SFC->FC_INCNOTA,SFC->FC_INCDUPL,SFB->FB_ALIQ,SFB->FB_CPOIMP,SFB->FB_DESCR,SFC->FC_CREDITA})
	EndIf
	DbSkip()
End

RestArea(aArea)

Return(aImpFlag)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³SerieNF   ³ Autor ³ Fernando Machima      ³ Data ³ 21/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna a serie correspondente do cliente/fornecedor de     ³±±
±±³          ³acordo com seu tipo(Loc. ARG)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³SerieNF(cPessoa)                        				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SerieNF(cPessoa,cArq)
   
Local cSerie  := ""

If cPaisLoc == "ARG"
	SA1->(DbSetOrder(1))
	If SA1->(DbSeek(xFilial("SA1")+cPessoa))
		If SA1->A1_TIPO == "4"  //Exportacao
			cSerie  := "E  "
		ElseIf SA1->A1_TIPO == "1"  //Responsavel Inscrito
			cSerie  := "A  "
		Else
			cSerie  := "B  "  //Consumidor Final, Monotributarista, Resp. Nao Insc., Nao Sujeito, Isento
		EndIf
	EndIf
	If cArq  == "SF1"
	   M->F1_SERIE := cSerie
	Else 
	   M->F2_SERIE := cSerie	
	EndIf   
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GenZerTela   ³ Autor ³ Julio Cesar        ³ Data ³ 22.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Insere zeros a esquerda da variavel que foi informada como ³±±
±±³          ³ parametro. 												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³  GenZerTela( cCaptura )                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GenZerTela(cCaptura)

If !Empty(cCaptura) .and. !(cPaisLoc$"EUA|POR|BRA")
	cCaptura:=StrZero(Val(cCaptura),Len(cCaptura))
Endif

Return(cCaptura)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldPessoa    ³ Autor ³Wagner / Marcelo    ³ Data ³ 22.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a pessoa no contexto 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³VldPessoa(cPessoa,cTipoEsperado )                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldPessoa(cPessoa)
Local lRet := .T.
Local aArea := GetArea()

dbSelectArea("SA1")
dbSetOrder(1)
If ! dbSeek( xFilial("SA1")+cPessoa )
	Help(2,"NOPESSOA",STR0066) //"Pessoa não encontrada"
	lRet := .F.
EndIf

/*If lRet .And. !(SA1->A1_IDENT $ cTipoEsp)
	Help(2,"PESSOAINV",STR0067) //"Pessoa Invalida para operação"
	lRet := .F.
EndIf */       

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FirstDay ³ Autor ³ Cesar C S Prado	    ³ Data ³ 09/02/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Devolve o 1o. dia de um mes.				     			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 									    		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FirstDay(dData)
Local cData := Dtos(dData)
cData := "01/"+SubStr(cData,5,2)+"/"+Substr(cData,1,4)
Return ( Ctod(cData,"ddmmyy") )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LastDay      ³ Autor ³                    ³ Data ³   .  .   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³LastDay(dData ,nTipo)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LastDay(dData,nTipo)

LOCAL dDataI,dDataF,mes,ano,cPesq
LOCAL tData:=("0101ú2104ú0105ú0709ú1210ú0211ú1511ú2512")
IF ValType(nTipo) == "U"
   nTipo := 0
EndIF

dDataI := CTOD("01/"+StrZero(Month(dData),2)+"/"+SubStr(STR(Year(dData),4),3,2),"ddmmyy")
mes:=Month(dData)+1;ano:=Year(dData)
IF mes>12;mes:=1;ano++;ENDIF
dDataF := CTOD("01/"+StrZero(mes,2)+"/"+SubStr(STR(ano,4),3,2),"DDMMYY")
IF nTipo == 0 
   dDataF := dDataF - 1
ELSEIF nTipo == 1
   dDataF := dDataI
   IF DOW(dDataF) == 7;dDataF+=2;End 
   IF DOW(dDataF) == 1;dDataF+=1;End 
ELSEIF nTipo == 2
   dDataF := dDataF - 1
   IF DOW(dDataF) == 1;dDataF-=2;End 
   IF DOW(dDataF) == 7;dDataF-=1;End 
ELSEIF nTipo == 3
   dDataF := dData
   IF DOW(dDataF) == 1;dDataF+=1;End 
   IF DOW(dDataF) == 7;dDataF+=2;End 
ENDIF
cPesq:=StrZero(Day(dDataF),2)+StrZero(Month(dDataF),2)
IF (cPesq $ tData)
   DO CASE
   CASE nTipo == 1;dDataF++
   CASE nTipo == 2;dDataF--
   CASE nTipo == 3;dDataF++
   ENDCASE
ENDIF
Return dDataF

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldPessoa    ³ Autor ³Wagner / Marcelo    ³ Data ³ 22.03.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a pessoa no contexto 								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³VldPessoa(cPessoa,cTipoEsperado )                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetMoeda(cMoeda)
 
Local cRet := GetMv("MV_MOEDA"+cMoeda)

If empty(cRet)
	cRet := STR0068 + cMoeda //"Taxa Moeda "
EndIf

Return cRet	


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldTESDev    ³ Autor ³Fernando Machima    ³ Data ³ 17.05.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o TES de devolucao                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³VldTESDev(cTESDev)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldTESDev(cTESDev,cTES)

Local lRet := .F.

If cTES <= "500"
   lRet := cTESDev >= "501"
Else
   lRet := cTESDev <= "500"
EndIf 

If !lRet
   HELP(2,"TESINV",STR0069,STR0070+; //"TES de devolucao invertido"###"Para um TES de entrada deve ser "
        STR0071) //"selecionado um TES de devolucao de saida e vice-versa"
EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SEPProxData³ Autor ³ Edson Maricate       ³ Data ³ 03-01-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a proxima data para a execucao da Transacao           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³SEPProxData(dData,cFrequen,dDataIni)                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³dData    : Data do ultimo fluxo                               ³±±
±±³          ³cFrequen : Frequencia da ocorrencia (1=Sem,2=Quin,3=Men,4=Anu)³±±
±±³          ³dDataIni : Data do primeiro lancamento para utilizar o dia    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMALLERP                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SEPProxData(dData,cFrequen,dDataIni)
Local dRet := dDataBase()

Default dDataIni := dData

Do Case
	Case cFrequen == "1" // Semanal
		dRet := dData+7
	Case cFrequen == "2" // Quinzenal
		dRet := dData+15	
	Case cFrequen == "3" // Mensal
    	nDia	 := DAY(dDataIni)   //Pegar dia do primeiro lancamento para garantir
		nProxMes := MONTH(dData)+1  //pagamento no ultimo dia do mes, quando vencto
		nAno 	 := YEAR(dData)     //cair dias 30 ou 31.
		If nProxMes > 12
			nProxMes := nProxmes - 12
			nAno++
		EndIf
		If nProxMes == 2 .and. nDia > 28
			If Int(nAno/4) == nAno/4
				nDia := 29
			Else
				nDia := 28
			EndIf
		ElseIf StrZero(nProxMes,2) $ "04#06#09#11" .and. nDia == 31
			nDia := 30
		EndIf
		dRet := CTOD(AllTrim(STR(nDia))+"/"+Alltrim(STR(nProxMes))+"/"+Alltrim(STR(nAno)))
	Case cFrequen == "4" // Anual
    	nDia	 := DAY(dData)
		nProxMes := MONTH(dData)
		nAno 	 := YEAR(dData)+1
		dRet := CTOD(AllTrim(STR(nDia))+"/"+Alltrim(STR(nProxMes))+"/"+Alltrim(STR(nAno)))
EndCase

Return dRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DescFolder³ Autor ³ Fernando Machima      ³ Data ³ 22-05-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mostra a descricao do folder de acordo com o documento        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallErp                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DescFolder()

Local cDesc     := STR0072 //"Dados da Nota"
Local cNomeRem  := FieldDic("D2_REMITO",SD_FTITLE,"SD2")

If FunName() == "SM2M080"       //Remito de Devolucao de Entrada
   cDesc  := STR0073+Substr(cNomeRem,1,3)+STR0074 //"Dados "###" Dev."
ElseIf FunName() == "SM4M060"  //Remito de Saida
   cDesc  := STR0073+cNomeRem //"Dados "
EndIf

Return (cDesc)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Extenso	³ Autor ³ Julio Wittwer         ³ Data ³ 23/02/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera extenso de um valor Numerico.						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Extenso(nValor[,lQuantid][,nMoeda][,cPrefixo])             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nValor     -Valor a ser gerado o extenso.				  ³±±
±±³			 ³ lQuantid   -Determina se a impressao do Extenso sera para  ³±±
±±³			 ³ 			   Valores ou apenas quantidade. (Default = .F.)  ³±±
±±³			 ³ nMoeda     -Identifica a moeda (1-5)                       ³±±
±±³			 ³ cPrefixo   -Prefixo alternativo. Caso especificado, prefixa³±±
±±³			 ³             o retorno do extenso, fazendo com que a unidade³±±
±±³			 ³             monet ria n„o seja impressa. (Default = "")    ³±±
±±³			 ³ cIdioma    -Especifica em que idioma devera ser retornado  ³±±
±±³			 ³             o valor do extenso. (1=Port.2=Espa.3=Ingl      ³±±
±±³			 ³             O padrao e o idioma do repositorio             ³±±
±±³			 ³ lCent      -Especifica se a funcao devera retornar os cent.³±±
±±³			 ³             o padrao e .t.                                 ³±±
±±³			 ³ lFrac      -Especifica se os centavos deverao ser retornado³±±
±±³			 ³             em modo fracionado.                            ³±±
±±³			 ³             (Somente funciona com cIdioma sendo Ingles)    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION Extenso(nNumToExt,lQuantid,nMoeda,cPrefixo,cIdioma,lCent,lFrac)

Local nInt := 0
Local nDec := 0
Local cExt := ""
Local aM1  				// {"Milh„o","Milh”es"}
Local aM2  				// {"Bilh„o","Bilh”es"}
Local cTheNum                                       
Local cIdMoedaS 
Local cIdMoedaP 

DEFAULT nMoeda	:=	1

If ValType(nNumtoExt) != "N" .or. nNumToExt <= 0
	Return("")
EndIf

If ValType(cIdioma) == "U"
	cIdioma := iif(__Language == "PORTUGUESE", "1",iif(__Language == "SPANISH", "2", "3"))
Else
	cIdioma := iif(!(cIdioma $ "123"),iif(__Language == "PORTUGUESE", "1",iif(__Language == "SPANISH", "2", "3")), cIdioma)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Caso o parametro nao exista, sugere-se o     ³
//³default de acordo com a lingua do repositorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbselectarea("SX6")
If dbseek(xFilial("SX6")+"MV_MOEDA"+AllTrim(Str(nMoeda)))
	cIdMoedaS := AllTrim(iif(cIdioma == "1",SX6->X6_CONTEUD,IIF(cIdioma == "2",SX6->X6_CONTSPA,SX6->X6_CONTENG)))
Else             
    cIdMoedaS := iif(__Language == "PORTUGUESE","REAL",iif(__Language == "SPANISH","PESO","DOLLAR"))
EndIf
If dbseek(xFilial("SX6")+"MV_MOEDAP"+AllTrim(Str(nMoeda)))
	cIdMoedaP := AllTrim(iif(cIdioma == "1",SX6->X6_CONTEUD,IIF(cIdioma == "2",SX6->X6_CONTSPA,SX6->X6_CONTENG)))
Else             
    cIdMoedaP := iif(__Language == "PORTUGUESE","REAIS",iif(__Language == "SPANISH","PESOS","DOLLARS"))
EndIf

lCent := iif(lCent = NIL,.t.,lCent)
lFrac := iif(lFrac = NIL,.f.,lFrac)

aM1 := {DevStr("STR0001",cIdioma),DevStr("STR0002",cIdioma)}
aM2 := {DevStr("STR0003",cIdioma),DevStr("STR0004",cIdioma)}                                    

lQuantid		:= if(lQuantid=NIL,.f.,lQuantid)
cPrefixo    := if(valtype(cPrefixo)="C",cPrefixo,"")

cTheNum 	:= strzero(nNumToExt,20,4)
nInt 		:= val(left(cTheNum,15))
nDec 		:= val(substr(cTheNum,17,2))

If nInt >= 1000000000000
	Return(DevStr("STR0005",cIdioma))	//	"NUMERO MAIOR QUE 1 TRILHAO"
Endif

Do While nInt >0
	
	if nInt>=1 .and. nInt<1000
		cExt += extens_(nInt, cIdioma)
		nInt :=0
	elseif nInt>=1000 .and. nInt <1000000
		cExt += extens_(int(nInt/1000),cIdioma) + " "+ DevStr("STR0006",cIdioma) // "Mil"
		nInt -= (1000*int(nInt/1000))
		If cPaisLoc $ "CHI|PAR" .And. nMoeda == 1
			nInt := Round(nInt,0)
		Endif
		If cIdioma == "1"  // Espanhol/Ingles nao tem nenhum tipo de separacao, nem "E"/"AND", nem ","
			cExt += if(nInt>0,if(nInt<99," "+DevStr("STR0009",cIdioma), "," ),"")	// "E"
		EndIf
	elseif nInt >=1000000 .and. nInt<1000000000
		cExt += extens_(int(nInt/1000000),cIdioma) + " "+if(int(nInt/1000000)=1,aM1[1],aM1[2] )
		nInt -= (1000000*int(nInt/1000000))
		If cPaisLoc $ "CHI|PAR" .And. nMoeda == 1
			nInt := Round(nInt,0)
		Endif
		If cIdioma == "1"  // Espanhol/ Ingles nao tem nenhum tipo de separacao, nem "E"/"AND", nem ","
			cExt += if(nInt>0,if(nInt<99," "+DevStr("STR0009",cIdioma), "," ),"")	// "E"
		EndIf
	elseif nInt >=1000000000 .and. nInt<1000000000000
		cExt += extens_(int(nInt/1000000000),cIdioma) + " "+if(int(nInt/1000000000)=1,aM2[1],aM2[2] )
		nInt -= (1000000000*int(nInt/1000000000))
		If cPaisLoc $ "CHI|PAR" .And. nMoeda == 1
			nInt := Round(nInt,0)
		Endif
		If cIdioma == "1"  // Espanhol/Ingles nao tem nenhum tipo de separacao, nem "E"/"AND", nem ","
			cExt += if(nInt>0,if(nInt<99," "+DevStr("STR0009",cIdioma), "," ),"")	// "E"
		ElseIf cIdioma == "2" 
			If nInt > 999999
				cExt := Substr(cExt,1,Len(cExt)-9)
			EndIf
		EndIf
	endif
	if nInt >0
		if Int(nInt * 1000) > 0
			cExt += " "
		else
			nInt := 0
		endif
	endif
Enddo
// NOME DA MOEDA           
If !lFrac .or. cIdioma <> "3"
	If !lQuantid .and. nNumToExt >= 1 .and. empty(cPrefixo)
		cExt += " "+if(int(nNumToExt)=1,cIdMoedaS,cIdMoedaP) 	// Real ### REais
	Endif
Endif
// CENTAVOS
if !lQuantid .and. (nDec > 0 .or. cIdioma=="3")  // Mostrar como moeda
	if lCent // Mostrar os centavos
		if cIdioma == "1" // Portugues 
			cExt += if(int(nNumToExt)>0," "+DevStr("STR0009",cIdioma)+" ","")+extens_(nDec,cIdioma)+" "+;	// " e "
				if(nDec=1,DevStr("STR0010",cIdioma),DevStr("STR0011",cIdioma))	 // "Centavo","Centavos"
		elseif cIdioma == "2" // Espanhol
			// Em espanhol, usar separador "COM" entre inteiros e centavos, caso
			// seja especificado um prefixo. Cao contrario, usar "e"
			cExt += if(int(nNumToExt)>0," "+if(empty(cPrefixo),DevStr("STR0009",cIdioma),DevStr("STR0053",cIdioma))+" ","")+extens_(nDec,cIdioma)+" "+;	// " e " ### "com"
				if(nDec=1,DevStr("STR0010",cIdioma),DevStr("STR0011",cIdioma))	 // "Centavo","Centavos"
		elseif cIdioma == "3" // Ingles
			if lFrac  // em ingles, deve-se informar centavos em formato fracionario mesmo quando for zero.
				cExt += if(int(nNumToExt)>0," "+DevStr("STR0009",cIdioma)+" ","")+StrZero(nDec,2)+"/100 "+;	// " e " 
						if(int(nNumToExt)=1,cIdMoedaS,cIdMoedaP) 	// Real ### REais
			elseif nDec > 0
				cExt += if(int(nNumToExt)>0," "+DevStr("STR0009",cIdioma)+" ","")+extens_(nDec,cIdioma)+" "+;	// " e "
					if(nDec=1,DevStr("STR0010",cIdioma),DevStr("STR0011",cIdioma))	 // "Centavo","Centavos"
			endif
		endif
	endif
endif
Return if(!empty(cPrefixo),cPrefixo+" ","")+upper(cExt)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ Extens_	³ Autor ³ Julio Wittwer         ³ Data ³ 23/02/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Gera extenso de um valor Numerico de 1 a 999				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ _Extens(nNumero,cIdioma)                  				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ nNumero    -Valor a ser gerado o extenso.				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Usado Internamente pela Funcao EXTENSO()					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          | ALTERACOES                           					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Ronny C .³ 01/11/00 - Adicionado novo parametro: cIdioma     		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function extens_(nNumero, cIdioma)

Local aNum:={DevStr("STR0012",cIdioma),DevStr("STR0013",cIdioma),;
    		 DevStr("STR0014",cIdioma),DevStr("STR0015",cIdioma),;
    		 DevStr("STR0016",cIdioma),DevStr("STR0017",cIdioma),;
    		 DevStr("STR0018",cIdioma),DevStr("STR0019",cIdioma),;
    		 DevStr("STR0020",cIdioma)}
    		 // Um#Dois#Tres#Quatro#Cinco#Seis#Sete#Oito#Nove

Local aDez:={DevStr("STR0021",cIdioma),DevStr("STR0022",cIdioma),;
			 DevStr("STR0023",cIdioma),DevStr("STR0024",cIdioma),;
			 DevStr("STR0025",cIdioma),DevStr("STR0026",cIdioma),;
			 DevStr("STR0027",cIdioma),DevStr("STR0028",cIdioma),;
			 DevStr("STR0029",cIdioma)}
			 // Onze#Doze#Treze#Quatorze#Quinze#Desesseis#desessete#dezoito#dezenove

Local aDec:={DevStr("STR0030",cIdioma),DevStr("STR0031",cIdioma),;
			 DevStr("STR0032",cIdioma),DevStr("STR0033",cIdioma),;
			 DevStr("STR0034",cIdioma),DevStr("STR0035",cIdioma),;
			 DevStr("STR0036",cIdioma),DevStr("STR0037",cIdioma),;
			 DevStr("STR0038",cIdioma)}
			 // Dez#Vinte#Trinta#Quarenta#Cinquenta#Sessenta#setenta#Oitenta#Noventa

Local aCen:={DevStr("STR0039",cIdioma),DevStr("STR0040",cIdioma),;
			 DevStr("STR0041",cIdioma),DevStr("STR0042",cIdioma),;
			 DevStr("STR0043",cIdioma),DevStr("STR0044",cIdioma),;
			 DevStr("STR0045",cIdioma),DevStr("STR0046",cIdioma),;
			 DevStr("STR0047",cIdioma)}
			 // Cento#Duzentos#Trezentos#Quatrocentos#quinhentos#Seiscentos#Setecentos#Oitocentos#Novecentos


if nNumero >=1 .and. nNumero<10
	Return aNum[nNumero]
elseif nNumero >=10 .and. nNumero<100
	if nNumero = 10
		Return aDec[1]
	elseif nNumero>=11 .and. nNumero<=19
		Return aDez[nNumero-10]
	else
		if cIdioma == "3" // ENGLISH
			// Montagem da String em Ingles n„o usa <E> entre dezena e unidade
			Return aDec[int(nNumero/10)] + if(nNumero/10 != int(nNumero/10),;
				"-"+ aNum[nNumero-(10*int(nNumero/10))],"")
		elseif cIdioma == "2" // SPANISH
				If nNumero > 20 .and. nNumero < 30
					// Em espanhol, as dezenas com vinte e ... s„o juntas.
					Return "VEINTI"+aNum[nNumero-20]
				Else
					Return aDec[int(nNumero/10)] + if(nNumero/10 != int(nNumero/10),;
						" "+DevStr("STR0009",cIdioma) +" " + aNum[nNumero-(10*int(nNumero/10))],"")
				Endif
		elseif cIdioma == "1" // Portugues
				Return aDec[int(nNumero/10)] + if(nNumero/10 != int(nNumero/10),;
					" "+DevStr("STR0009",cIdioma) +" " + aNum[nNumero-(10*int(nNumero/10))],"")
		endif
	endif
elseif nNumero >=100 .and. nNumero <1000
	If nNumero = 100
		Return(DevStr("STR0048",cIdioma)) // "Cem"
	Else
		if cIdioma == "2" .Or. cIdioma == "3"  // SPANISH e ENGLISH
			// Montagem em espanhol e ingles n„o usa "e" entre centena e dezena
			Return aCen[int(nNumero/100)] +  if(nNumero/100 != int(nNumero/100),;
				" "+extens_(nNumero-(100*int(nNumero/100)),cIdioma),"")
		else
			Return aCen[int(nNumero/100)] +  if(nNumero/100 != int(nNumero/100),;
				" "+DevStr("STR0009",cIdioma)+" "+extens_(nNumero-(100*int(nNumero/100)),cIdioma),"")
		endif
	Endif
Endif
Return ""

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ DevStr	³ Autor ³ RONNY CTVRTNIK        ³ Data ³ 30/10/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Retorna texto dependendo do parametro cIdioma              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DevStr(cStrTexto, cIdioma)					              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTexto    - Codigo do String a ser retornado				  ³±±
±±³			 ³ cIdioma   - Idioma para retorno da string                  ³±±
±±³			 ³ 			   sendo 1 = portugues, 2 = Espanhol 3 = Ingles   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Extenso   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DevStr(cTexto,cIdioma)                
Local cRet := ""
	if cIdioma == "1" // Portugues
		Do Case 
			case cTexto == "STR0001";cRet := "Milhao"
			case cTexto == "STR0002";cRet := "Milhoes"
			case cTexto == "STR0003";cRet := "Bilhao"
			case cTexto == "STR0004";cRet := "Bilhoes"
			case cTexto == "STR0005";cRet := "NUMERO MAIOR QUE 1 TRILHAO"
			case cTexto == "STR0006";cRet := "Mil"
			case cTexto == "STR0007";cRet := "Sem Uso"
			case cTexto == "STR0008";cRet := "Sem Uso"
			case cTexto == "STR0009";cRet := "e"
			case cTexto == "STR0010";cRet := "Centavo"
			case cTexto == "STR0011";cRet := "Centavos"
			case cTexto == "STR0012";cRet := "Um"
			case cTexto == "STR0013";cRet := "Dois"
			case cTexto == "STR0014";cRet := "Tres"
			case cTexto == "STR0015";cRet := "Quatro"
			case cTexto == "STR0016";cRet := "Cinco"
			case cTexto == "STR0017";cRet := "Seis"
			case cTexto == "STR0018";cRet := "Sete"
			case cTexto == "STR0019";cRet := "Oito"
			case cTexto == "STR0020";cRet := "Nove"
			case cTexto == "STR0021";cRet := "Onze"
			case cTexto == "STR0022";cRet := "Doze"
			case cTexto == "STR0023";cRet := "Treze"
			case cTexto == "STR0024";cRet := "Quatorze"
			case cTexto == "STR0025";cRet := "Quinze"
			case cTexto == "STR0026";cRet := "Dezesseis" 
			case cTexto == "STR0027";cRet := "Dezessete"
			case cTexto == "STR0028";cRet := "Dezoito"
			case cTexto == "STR0029";cRet := "Dezenove"
			case cTexto == "STR0030";cRet := "Dez"
			case cTexto == "STR0031";cRet := "Vinte"
			case cTexto == "STR0032";cRet := "Trinta"
			case cTexto == "STR0033";cRet := "Quarenta"
			case cTexto == "STR0034";cRet := "Cinquenta"
			case cTexto == "STR0035";cRet := "Sessenta"
			case cTexto == "STR0036";cRet := "Setenta"
			case cTexto == "STR0037";cRet := "Oitenta"
			case cTexto == "STR0038";cRet := "Noventa"
			case cTexto == "STR0039";cRet := "Cento"
			case cTexto == "STR0040";cRet := "Duzentos"
			case cTexto == "STR0041";cRet := "Trezentos"
			case cTexto == "STR0042";cRet := "Quatrocentos"
			case cTexto == "STR0043";cRet := "Quinhentos"
			case cTexto == "STR0044";cRet := "Seiscentos"
			case cTexto == "STR0045";cRet := "Setecentos"
			case cTexto == "STR0046";cRet := "Oitocentos"
			case cTexto == "STR0047";cRet := "Novecentos"
			case cTexto == "STR0048";cRet := "Cem"
		end case
	elseif cIdioma == "2" // Espanhol
		do case
			case cTexto == "STR0001";cRet := "Millon"
			case cTexto == "STR0002";cRet := "Millones"
			case cTexto == "STR0003";cRet := "Mil Millones"
			case cTexto == "STR0004";cRet := "Mil Millones"
			case cTexto == "STR0005";cRet := "NUMERO MAYOR QUE 1 BILLON"
			case cTexto == "STR0006";cRet := "Mil"
			case cTexto == "STR0007";cRet := "Sem Uso"
			case cTexto == "STR0008";cRet := "Sem Uso"
			case cTexto == "STR0009";cRet := "y"
			case cTexto == "STR0010";cRet := "Centavo"
			case cTexto == "STR0011";cRet := "Centavos"
			case cTexto == "STR0012";cRet := "Un"
			case cTexto == "STR0013";cRet := "Dos"
			case cTexto == "STR0014";cRet := "Tres"
			case cTexto == "STR0015";cRet := "Cuatro"
			case cTexto == "STR0016";cRet := "Cinco"
			case cTexto == "STR0017";cRet := "Seis"
			case cTexto == "STR0018";cRet := "Siete"
			case cTexto == "STR0019";cRet := "Ocho"
			case cTexto == "STR0020";cRet := "Nueve"
			case cTexto == "STR0021";cRet := "Once"
			case cTexto == "STR0022";cRet := "Doce"
			case cTexto == "STR0023";cRet := "Trece"
			case cTexto == "STR0024";cRet := "Catorce"
			case cTexto == "STR0025";cRet := "Quince"
			case cTexto == "STR0026";cRet := "Dieciseis"
			case cTexto == "STR0027";cRet := "Diecisiete"
			case cTexto == "STR0028";cRet := "Dieciocho"
			case cTexto == "STR0029";cRet := "Diecinueve"
			case cTexto == "STR0030";cRet := "Diez"
			case cTexto == "STR0031";cRet := "Veinte"
			case cTexto == "STR0032";cRet := "Treinta"
			case cTexto == "STR0033";cRet := "Cuarenta"
			case cTexto == "STR0034";cRet := "Cincuenta"
			case cTexto == "STR0035";cRet := "Sesenta"
			case cTexto == "STR0036";cRet := "Setenta"
			case cTexto == "STR0037";cRet := "Ochenta"
			case cTexto == "STR0038";cRet := "Noventa"
			case cTexto == "STR0039";cRet := "Ciento"
			case cTexto == "STR0040";cRet := "Doscientos"
			case cTexto == "STR0041";cRet := "Trescientos"
			case cTexto == "STR0042";cRet := "Cuatrocientos"
			case cTexto == "STR0043";cRet := "Quinientos"
			case cTexto == "STR0044";cRet := "Seiscientos"
			case cTexto == "STR0045";cRet := "Setecientos"
			case cTexto == "STR0046";cRet := "Ochocientos"
			case cTexto == "STR0047";cRet := "Novecientos"
			case cTexto == "STR0048";cRet := "Cien"
		end case  
	elseif cIdioma == "3" // Ingles
		do case
			case cTexto == "STR0001";cRet := "Million"
			case cTexto == "STR0002";cRet := "Millions"
			case cTexto == "STR0003";cRet := "Billion"
			case cTexto == "STR0004";cRet := "Billions"
			case cTexto == "STR0005";cRet := "NUMBER GREATER THAN 1000 BILLION"
			case cTexto == "STR0006";cRet := "Thousand"
			case cTexto == "STR0007";cRet := "Sem Uso"
			case cTexto == "STR0008";cRet := "Sem Uso"
			case cTexto == "STR0009";cRet := "and"
			case cTexto == "STR0010";cRet := "Cents"
			case cTexto == "STR0011";cRet := "Cents" 
			case cTexto == "STR0012";cRet := "One"
			case cTexto == "STR0013";cRet := "Two"
			case cTexto == "STR0014";cRet := "Three"
			case cTexto == "STR0015";cRet := "Four"
			case cTexto == "STR0016";cRet := "Five"
			case cTexto == "STR0017";cRet := "Six"
			case cTexto == "STR0018";cRet := "Seven"
			case cTexto == "STR0019";cRet := "Eight"     
			case cTexto == "STR0020";cRet := "Nine"
			case cTexto == "STR0021";cRet := "Eleven"
			case cTexto == "STR0022";cRet := "Twelve"
			case cTexto == "STR0023";cRet := "Thirteen"
			case cTexto == "STR0024";cRet := "Fourteen"
			case cTexto == "STR0025";cRet := "Fifteen"
			case cTexto == "STR0026";cRet := "Sixteen"
			case cTexto == "STR0027";cRet := "Seventeen"
			case cTexto == "STR0028";cRet := "Eighteen"
			case cTexto == "STR0029";cRet := "Nineteen"
			case cTexto == "STR0030";cRet := "Ten"
			case cTexto == "STR0031";cRet := "Twenty"
			case cTexto == "STR0032";cRet := "Thirty"
			case cTexto == "STR0033";cRet := "Fourty"
			case cTexto == "STR0034";cRet := "Fifty"
			case cTexto == "STR0035";cRet := "Sixty"
			case cTexto == "STR0036";cRet := "Seventy"
			case cTexto == "STR0037";cRet := "Eighty"
			case cTexto == "STR0038";cRet := "Ninety"
			case cTexto == "STR0039";cRet := "One Hundred"
			case cTexto == "STR0040";cRet := "Two Hundred"
			case cTexto == "STR0041";cRet := "Three Hundred"
			case cTexto == "STR0042";cRet := "Four Hundred"
			case cTexto == "STR0043";cRet := "Five Hundred"
			case cTexto == "STR0044";cRet := "Six Hundred"
			case cTexto == "STR0045";cRet := "Seven Hundred"
			case cTexto == "STR0046";cRet := "Eight Hundred"
			case cTexto == "STR0047";cRet := "Nine Hundred"
			case cTexto == "STR0048";cRet := "One Hundred"
		end case
	endif
Return(cRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³DelLinOK  ³ Autor ³ Fernando Machima      ³ Data ³ 06-06-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Nao permitir deletar a linha do aCols caso nao tenha digitado ³±±
±±³          ³o produto                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := DelLinOK(ExpC1)                 				    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpL1 = Valor Logico de Retorno (.T. ou .F.) 			    ³±±
±±³			 ³ ExpC1 = Alias do arquivo para verificar se e entrada ou saida³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Documentos de entrada/saida(Pedido,NF,Remito,Nota Cred/Deb)   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DelLinOK(cArq)

Local lRet     := .T.
Local nPosProd := 0
Local nLin     := oGetDados:nAt
Local cCampo   := cArq+"_CODPROD"

nPosProd  := Ascan(oGetDados:aHeader,{|x| Trim(x[2]) == cCampo})

If nPosProd > 0 
   If Empty(oGetDados:aCols[nLin][nPosProd])
      lRet  := .F.
   EndIf
EndIf

Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡„o	  ³ Mascara ( cCodigo, cMascara, cLado, nTamanho ) 	 		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Autor	  ³ Lu¡s C. Cunha  							 ³ Data ³ 25.08.93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡„o ³ Retorna uma conta com a formata‡„o de n¡veis.			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Par„metros³ cCodigo ú C¢digo formatado.								   ³±±
±±³			  ³ cMascara ú M scara de formata‡„o.						   ³±±
±±³			  ³ cLado ú Orienta‡„o do c¢digo formatado : 				   ³±±
±±³			  ³			"E" - … esquerda                                   ³±±
±±³			  ³			"C" - centralizado                                 ³±±
±±³			  ³			"D" - … direita                                    ³±±
±±³			  ³ nTamanho ú Tamanho m ximo do c¢digo retornado. 			   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  Uso 	  ³ SigaCon ú Advanced										   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Mascara ( cCodigo, cMascara, cLado, nTamanho )

Local nNivel	:= 0
Local nPosicao := 0

cMascara := Iif( cMascara == NIL, GetMV("MV_MASCNAT"), cMascara)

IF Val(cMascara) != 0
	cCodigo	:= AllTrim ( cCodigo )
	cLado 	:= iIf ( cLado == NIL, "E", Upper ( cLado ) )
	nTamanho := iIf ( 													;
		nTamanho == NIL, 							  ;
		Len ( cCodigo ) + Len ( cMascara ) - 1, ;
		nTamanho										  ;
		)

	For nNivel = 1 to Len ( cMascara )
		nPosicao += Val ( Substr ( cMascara, nNivel, 1 ) ) + 1
		If ( nPosicao <= Len ( cCodigo ) )
			cCodigo := Stuff ( cCodigo, nPosicao, 0, "." )
		End
	Next

	Do Case
	Case ( cLado == "E" )
		cCodigo := PadR ( cCodigo, nTamanho )
	Case ( cLado == "C" )
		cCodigo := PadC ( cCodigo, nTamanho )
	Case ( cLado == "D" )
		cCodigo := PadL ( cCodigo, nTamanho )
	End
EndIf	

Return ( cCodigo )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SmPrcVen ³ Autor ³ Edson Maricate	    ³ Data ³14.10.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o preco de venda do produto na tabela solicitada   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpN1 := SmPrcVen(ExpC1,ExpC2)              			      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Tabela de Precos                      		      ³±±
±±³			 ³ ExpC2 = Codigo do Produto                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function SmPrcVen(cTabela,cCodProd)
Local aArea     := GetArea()
Local nPreco	:= 0
Local cTabAnt   := SubStr(cTabela,3,1)

If cTabAnt$'123'
	DbSelectArea("SB1")
	dbSetOrder(1)
	If dbSeek(xFilial("SB1")+cCodProd)
		nPreco := &("B1_PRV"+cTabAnt)
	EndIf
EndIf
RestArea(aArea)
Return nPreco

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ FormBatch³ Autor ³ Juan Jose Pereira	  ³ Data ³ 04/12/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta tela generica para processo batch						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FormBatch( cTitle, aSays, aButtons, lOk, bValid )			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³ cTitle = Titulo da janela											  ³±±
±±³			 ³ aSays  = Array com Says 											  ³±±
±±³			 ³ aButtons = Array com bottoes										  ³±±
±±³			 ³ aButtons[i,1] = Tipo de botao 									  ³±±
±±³			 ³ aButtons[i,2] = Tipo de enabled									  ³±±
±±³			 ³ aButtons[i,3] = bAction 											  ³±±
±±³			 ³ bValid = Bloco de validacao do Form 							  ³±±
±±³			 ³ nAltura= Altura do Form em Pixel (Default 250)				  ³±±
±±³			 ³ nLargura = Largura do Form em Pixel (Default 520)			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#DEFINE LARGURA_DO_SBUTTON 32

Function FormBatch( cTitle, aSays, aButtons, bValid, nAltura, nLargura )

Local nButtons:= Len(aButtons),;
nSays:= Len(aSays),;
oSay,;
i,nTop, nType, lEnabled, oFormPai, oFont, ;
nLarguraBox, nAlturaBox, nLarguraSay, cTextSay

DEFAULT aSays:={}, aButtons:={}
DEFAULT nAltura:= 250, nLargura:= 520

// Numero maximo de linhas //
If( nSays>7 )
	nSays:=7
EndIf

// Numero maximo de botoes //
If( nButtons>5 )
	nButtons:= 5
EndIf

oFormPai:= Atail(aFormBatch)
If( oFormPai==NIL )
	oFormPai:= GetMainWnd()
EndIf

DEFINE FONT oFont NAME "Arial" SIZE 0, -11

DEFINE MSDIALOG oDlg TITLE cTitle FROM 0,0 TO nAltura,nLargura OF oFormPai PIXEL

AADD(aFormBatch,oDlg)

nAlturaBox:= (nAltura-60)/2
nLarguraBox:= (nLargura-20)/2
@ 10,10 TO nAlturaBox,nLarguraBox OF oDlg PIXEL

//======================================================//
// monta says (bof)												 //
//======================================================//
nTop:=20

nLarguraSay:= nLarguraBox-30
for i:=1 to nSays
	cTextSay:= "{||'"+aSays[i]+"'}"
	oSay := TSay():New( nTop, 20, MontaBlock(cTextSay),oDlg,, oFont, .F., .F., .F., .T.,,, nLarguraSay, 10, .F., .F., .F., .F., .F. )
	nTop+= 10
next
//======================================================//
// monta says (eof)												 //
//======================================================//

//======================================================//
// monta bottoes(bof) 											 //
//======================================================//
nPosIni:= ((nLargura-20)/2) - (nButtons* LARGURA_DO_SBUTTON )
nAlturaButton:= nAlturaBox+10

for i:=1 to nButtons
	nType:= aButtons[i,1]
	lEnabled:= aButtons[i,2]
	
	DEFAULT lEnabled:= .T.
	
	If lEnabled
		SButton():New( nAlturaButton, nPosIni, nType,aButtons[i,3],oDlg,.T.,,)
	Else
		SButton():New( nAlturaButton, nPosIni, nType,,oDlg,.F.,,)
	EndIf
	
	nPosIni+= LARGURA_DO_SBUTTON
next
//======================================================//
// monta bottoes(bof) 											 //
//======================================================//
oDlg:Activate( ,,,.T.,bValid,,,, )

Return nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CanDelSB1³ Autor ³ Edson Maricate         ³ Data ³ 23/01/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica se pode excluir o produto.        			        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parƒmetros³lHelp  = indica se deve exibir help                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SmCanDel(lHelp,aCheck,cSeek,cAlias)
Local lAchou	:= .F.
Local lRet		:= .T.
Local aTable	:= {}
Local aArea		:= GetArea()
Local aAreaTmp	:= {}
Local nX		:= 0
Local lCompart  := Empty(xFilial(cAlias))
Local lCompFil  := .T.
Local aFilial   := FWFilManut()
Local ni        := 0

For nx := 1 to Len(aCheck)
	aAreaTmp	:= (aCheck[nx][1])->(GetArea())
	dbSelectArea(aCheck[nx][1])
	dbSetOrder(aCheck[nx][2])
    lCompFil := Empty(xFilial(aCheck[nx][1]))

	If aCheck[nx][3]//Houver indice
    	If lCompFil .Or. !lCompart//CC + EC + EE
			If dbSeek(xFilial(aCheck[nx][1])+cSeek)
				aTable := TableInfo(aCheck[nx][1])			
				HELP(2,"SMCANDEL",STR0075+aTable[2],STR0076) //"Este registro nao poderá ser excluído pois foram encontradas referências no seguinte arquivo : "###"Exclua promeiro as referências deste registro em outros arquivos ou verifique o registro a ser excluido."
				lRet := .F.
				Exit
			EndIf
    	Else//CE
			For ni := 1 to len(aFilial[1])
				If dbSeek(aFilial[1,ni]+cSeek)
					aTable := TableInfo(aCheck[nx][1])			
					HELP(2,"SMCANDEL",STR0075+aTable[2],STR0076) //"Este registro nao poderá ser excluído pois foram encontradas referências no seguinte arquivo : "###"Exclua promeiro as referências deste registro em outros arquivos ou verifique o registro a ser excluido."
					lRet := .F.
					Exit
				EndIf			
			Next
    	EndIf
	Else//Sem indice de relacionamento
		If lCompart .OR. lCompFil//CC + CE + EC
			dbSelectArea(aCheck[nx][1])
			dbSetOrder(aCheck[nx][2])
			dbGotop()
					
			(aCheck[nx][1])->( dbEval( { || lAchou := .T. } ,aCheck[nx][4] ,{ || !lAchou }, , , .T. ) )
		Else//EE
			dbSelectArea(aCheck[nx][1])
			dbSetOrder(aCheck[nx][2])
			
			If dbSeek(xFilial(aCheck[nx][1]))//Posiciona e filtra a filial
				While !(aCheck[nx][1])->(Eof()) .AND. (aCheck[nx][1])->(substr(aCheck[nx][1],2,2)+"_FILIAL") == xFilial(aCheck[nx][1])
					lAchou := Eval(aCheck[nx][4])//Valida condicao
					
					If lAchou
						Exit
					EndIf
				EndDo
			EndIf
		EndIf
		
		If lAchou 
			aTable := TableInfo(aCheck[nx][1])			
			HELP(2,"SMCANDEL",STR0075+aTable[2],STR0076) //"Este registro nao poderá ser excluído pois foram encontradas referências no seguinte arquivo : "###"Exclua promeiro as referências deste registro em outros arquivos ou verifique o registro a ser excluido."
			lRet := .F.
			Exit
		EndIf
	EndIf
	RestArea(aAreaTMP)
Next

RestArea(aArea)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValDataEstºAutor  ³Microsiga           º Data ³  23/01/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Validar data de emissao das movimentacoes de Estoque        º±±
±±º          ³Documento Entrada/Saida e Movimentos Internos/Transferenciasº±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ValDataEst(cAlias,dEmissao,cOp)

LOCAL dDataFec 	:= GetMV("MV_ULMES")
LOCAL lRet			:=.T.
Local aArea			:= GetArea()
Local aAreaSC2 		:= SC2->(GetArea())
Local lContinua 	:= .T.

DEFAULT dEmissao 	:= If(cAlias=="SD3", M->D3_EMISSAO, If(cAlias=="SD2", M->D2_EMISSAO, M->D1_DTDIGIT ) )
DEFAULT cOp      	:= If(cAlias=="SD3", M->D3_OP,"") 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verificar data do ultimo fechamento em SX6 com data base ou se esta vazia.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If dDataBase() <= dDataFec
	Help ( 2, "FECHTO1", STR0077, STR0078 )//"Movimentações não podem ser realizadas com Data Base do sistema inferior ou igual a data de fechamento do estoque.","Verifique a Data Base."
   lRet 		 := .F.
	lContinua := .F.
ElseIf Empty(dEmissao)
	Help ( 2, "NOEMISS", STR0079, STR0080 ) //"A data de emissão não está preenchida.","Verifique a data de emissão."
	lRet 		 := .F.
	lContinua := .F.
EndIf

If lContinua

	If dEmissao <= dDataFec
		Help ( 2, "FECHTO2", STR0081, STR0082 ) //"Movimentações não pode ter data de emissão inferior ou igual  a data de fechamento do estoque.","Verifique a Data de emissão."
		lRet:=.F.
		lContinua := .F.
	EndIf

	If lContinua .And. cAlias == "SD3" .And. !Empty(cOp)
		dbSelectArea("SC2")
		dbSetOrder(1)
		If dbSeek(xFilial("SC2")+cOp)
			If dEmissao < SC2->C2_EMISSAO
				HELP(2,"DATAOP",STR0083, STR0082)//"Data de Emissão da Movimentacao não pode ser anterior a data da OP.","Verifique a data de emissão."
				lRet:=.F.
				lContinua := .F. 
			EndIf
		EndIf
	EndIf	

EndIf	

RestArea(aAreaSC2)
RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³X3uso     ºAutor  ³Paulo Carnelossi    º Data ³  24/02/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para verificar se o campo e  usado ou nao            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function X3Uso(cNomeCampo, cAlias)

Local aField
Local nPos
Local lRet := .F.

DEFAULT cAlias := Alias()

aField := FieldList(cAlias)

If (nPos := Ascan(aField,{|x| AllTrim(Upper(x[1])) == AllTrim(Upper(cNomeCampo))})) > 0
	lRet := aField[nPos][SD_FUSED]
EndIf

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CalcPeso  ºAutor  ³                    º Data ³    /  /     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CalcPeso(nTipo)

Local nX		:= 0
Local nPesoLiq := 0
Local nPesoBrt := 0
Local nQtdVol  := 0

SB1->(dbSetOrder(1))
If nTipo == 1
    
	//Função (CalcPeso) chamada da GetDados do SC6 e com o cabeçalho do PDV (Por Daniel Matos em 25/06/08)
	If Type("M->C5_PESBRUT") <> "U"
		nPesoLiq := 0                                 '
		nPesoBrt := 0
		For nx := 1 to Len(oGetDados:aCols)                                                              '
			If !oGetDados:aCols[nx][Len(oGetDados:aCols[nx])]
				SB1->(dbSeek(xFilial("SB1")+oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="C6_CODPROD"})]))
				nPesoLiq += SB1->B1_PESLIQ*oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="C6_QUANT"})]
				nPesoBrt += SB1->B1_PESO*oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="C6_QUANT"})]
 				nQtdVol	+= oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="C6_QUANT"})]
			EndIf
		Next
		M->C5_PESBRUT	:= nPesoBrt
		M->C5_PESLIQ	:= nPesoLiq
	  	//Acumula os volumes do pedido de venda baseado na quantidade de cada item. Rafael Almeida 24/03/10
	  	If Alltrim(GetMv("MV_AUTVOL")) == "1"
			M->C5_QTDVOL	:= nQtdVol
		EndIf
		oMsmget:Refresh()
	//Função (CalcPeso) chamada da GetDados do SC6 e sem o cabeçalho do PDV	(Por Daniel Matos em 25/06/08)	
	Else	
		MaFisAlt("IT_PRODUTO",M->C6_CODPROD,oGetDados:nAt)
		MaFisAlt("IT_QUANT",M->C6_QUANT,oGetDados:nAt)
		MaFisAlt("IT_PRCUNI",M->C6_PRCUNI,oGetDados:nAt)
		MaFisAlt("IT_VALMERC",M->C6_QUANT*M->C6_PRCUNI,oGetDados:nAt)
		MaFisAlt("IT_TES",M->C6_TES,oGetDados:nAt)	
		MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT100")
	EndIf	

ElseIf nTipo == 2
	nPesoLiq := 0
	nPesoBrt := 0
	For nx := 1 to Len(oGetDados:aCols)
		If !oGetDados:aCols[nx][Len(oGetDados:aCols[nx])]
			SB1->(dbSeek(xFilial("SB1")+oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="D2_CODPROD"})]))
			nPesoLiq += SB1->B1_PESLIQ*oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="D2_QUANT"})]
			nPesoBrt += SB1->B1_PESO*oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="D2_QUANT"})]
			nQtdVol	+=oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="D2_QUANT"})]
		EndIf
	Next
	M->F2_PESBRUT	:= nPesoBrt
	M->F2_PESLIQ	:= nPesoLiq   
	//Acumula os volumes da NF de saída baseado na quantidade de cada item. Rafael Almeida 24/03/10
  	If Alltrim(GetMv("MV_AUTVOL")) == "1"
		M->F2_QTDVOL	:= nQtdVol
	EndIf
	oMsmget:Refresh()
ElseIf nTipo == 3
	nPesoLiq := 0
	nPesoBrt := 0
	For nx := 1 to Len(oGetDados:aCols)
		If !oGetDados:aCols[nx][Len(oGetDados:aCols[nx])]
			SB1->(dbSeek(xFilial("SB1")+oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="D1_CODPROD"})]))
			nPesoLiq += SB1->B1_PESLIQ*oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="D1_QUANT"})]
			nPesoBrt += SB1->B1_PESO*oGetDados:aCols[nx][aScan(oGetDados:aHeader,{|x|Alltrim(x[2])=="D1_QUANT"})]
		EndIf
	Next
	M->F1_PESBRUT	:= nPesoBrt
	M->F1_PESLIQ	:= nPesoLiq
	oMsmget:Refresh()
EndIf

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AxManut³ Autor ³ Edson Maricate         ³ Data ³ ??.09.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³			 ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function AxManut(cAlias,cTitle,nMode,aAcho,aCpos,cFunc,cTudoOk,cTransact)
Local ni
Local nx
Local oApp := GetAppDefault()
Local oMsmget
Local oPanel
Local oBold
Local bOk
Local uVar
Local cCampo
Local nOpca	:= 0
Local aArea := (cAlias)->(GetArea())
Local aButtons	:= {}

Private oDlgManut
DEFAULT cAlias := ""
DEFAULT cTudoOk := ".T."

If Select(cAlias) == 0
	Return .F.
EndIf

If Empty(cTitle)
	cTitle := TableInfo(cAlias,SD_TDESC)
EndIf

If ValType(aAcho) <> "A"
	aAcho := {}
EndIf

DEFINE FONT oBold NAME "Arial" SIZE 0, -11 BOLD
DEFINE MSDIALOG oDlgManut TITLE cTitle FROM 9,0 TO oApp:GetBottom(.F.,28),80
oDlgManut:lMaximized := .T.	

oPanel := TPanel():New(2,2,'',oDlgManut, , .T., .F.,, ,51,51,.F.,.F. )
oPanel:Align := CONTROL_ALIGN_LEFT
nPosIni := 15
@ 03,03 SAY "Opções" of oPanel SIZE 120,9 PIXEL FONT oBold COLOR RGB(80,80,80)
@ 3, 01 BITMAP oBar RESNAME "MYBAR" Of oPanel SIZE 50,8 NOBORDER When .F. PIXEL ADJUST


For nx := 1 to Len(aRotina) 

	If aRotina[nx][3] > 3	
	    cTextSay:= "{|| "+aRotina[nx,2]+'("'+cAlias+'","'+cTitle+'",'+Str(aRotina[nx,3])+"),oDlgManut:End() }"
	    bBlock := MontaBlock(cTextSay)
		TBrowseButton():New(1+ nPosIni,01,Alltrim(aRotina[nx][1]),oPanel,bBlock,49,10,,oPanel:oFont,.F.,.T.,.F.,,.F.,,,)
//		@ 1+(nx*10),1 BUTTON oButton PROMPT aRotina[nx][1] SIZE 35 ,9   ACTION Eval(bBlock)  OF oPanel PIXEL  
		nPosIni += 12
	EndIf
Next


oMsmGet := Msmget():New(,,(oDlgManut:nClientHeight - 4)/2,,cAlias,nMode,aAcho,aCpos)
oMsmGet:oBox:Align := CONTROL_ALIGN_ALLCLIENT

ACTIVATE MSDIALOG oDlgManut ON INIT EnchoiceBar(oDlgManut,{|| oDlgManut:End() },{|| oDlgManut:End() },,aButtons)

(cAlias)->(RestArea(aArea))
Return( nOpca )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ParamBox³ Autor ³ Edson Maricate          ³ Data ³ 09-02-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma tela de parametros.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 : Array contendo os parametros                          ³±±
±±³          ³        [1] Tipo do parametro -                               ³±±
±±³          ³         1 - MsGet                                            ³±±
±±³          ³           [2] : Descricao                                    ³±±
±±³          ³           [3] : String contendo o inicializador do campo     ³±±
±±³          ³           [4] : String contendo a Picture do campo           ³±±
±±³          ³           [5] : String contendo a validacao                  ³±±
±±³          ³           [6] : Consulta F3                                  ³±±
±±³          ³           [7] : String contendo a validacao When             ³±±
±±³          ³           [8] : Tamanho do MsGet                             ³±±
±±³          ³           [9] : Flag .T./.F. Parametro Obrigatorio ?         ³±±
±±³          ³         2 - Combo                                            ³±±
±±³          ³           [2] : Descricao                                    ³±±
±±³          ³           [3] : Numerico contendo a opcao inicial do combo   ³±±
±±³          ³           [4] : Array contendo as opcoes do Combo            ³±±
±±³          ³           [5] : Tamanho do Combo                             ³±±
±±³          ³           [6] : Validacao                                    ³±±
±±³          ³           [7] : Flag .T./.F. Parametro Obrigatorio ?         ³±±
±±³          ³         3 - Radio                                            ³±±
±±³          ³           [2] : Descricao                                    ³±±
±±³          ³           [3] : Numerico contendo a opcao inicial do Radio   ³±±
±±³          ³           [4] : Array contendo as opcoes do Radio            ³±±
±±³          ³           [5] : Tamanho do Radio                             ³±±
±±³          ³           [6] : Validacao                                    ³±±
±±³          ³           [7] : Flag .T./.F. Parametro Obrigatorio ?         ³±±
±±³          ³         4 - CheckBox ( Com Say )                             ³±±
±±³          ³           [2] : Descricao                                    ³±±
±±³          ³           [3] : Indicador Logico contendo o inicial do Check ³±±
±±³          ³           [4] : Texto do CheckBox                            ³±±
±±³          ³           [5] : Tamanho do Radio                             ³±±
±±³          ³           [6] : Validacao                                    ³±±
±±³          ³           [7] : Flag .T./.F. Parametro Obrigatorio ?         ³±±
±±³          ³         5 - CheckBox ( linha inteira )                       ³±±
±±³          ³           [2] : Descricao                                    ³±±
±±³          ³           [3] : Indicador Logico contendo o inicial do Check ³±±
±±³          ³           [4] : Tamanho do Radio                             ³±±
±±³          ³           [5] : Validacao                                    ³±±
±±³          ³           [6] : Flag .T./.F. Parametro Obrigatorio ?         ³±±
±±³          ³         6 - File                                             ³±±
±±³          ³           [2] : Descricao                                    ³±±
±±³          ³           [3] : String contendo o inicializador do campo     ³±±
±±³          ³           [4] : String contendo a Picture do campo           ³±±
±±³          ³           [5] : String contendo a validacao                  ³±±
±±³          ³           [6] : String contendo a validacao When             ³±±
±±³          ³           [7] : Tamanho do MsGet                             ³±±
±±³          ³           [8] : Flag .T./.F. Parametro Obrigatorio ?         ³±±
±±³          ³           [9] : Texto contendo os tipos de arquivo           ³±±
±±³          ³                 Ex.: "Arquivos .CSV |*.CSV"                  ³±±
±±³          ³           [10]: Diretorio inicial do cGetFile                ³±±
±±³          ³         7 - Montagem de expressao de filtro                  ³±±
±±³          ³           [2] : Descricao                                    ³±±
±±³          ³           [3] : Alias da tabela                              ³±±
±±³          ³           [4] : Filtro inicial                               ³±±
±±³          ³         8 - MsGet Password                                   ³±±
±±³          ³           [2] : Descricao                                    ³±±
±±³          ³           [3] : String contendo o inicializador do campo     ³±±
±±³          ³           [4] : String contendo a Picture do campo           ³±±
±±³          ³           [5] : String contendo a validacao                  ³±±
±±³          ³           [6] : Consulta F3                                  ³±±
±±³          ³           [7] : String contendo a validacao When             ³±±
±±³          ³           [8] : Tamanho do MsGet                             ³±±
±±³          ³           [9] : Flag .T./.F. Parametro Obrigatorio ?         ³±±
±±³          ³ExpC2  : Titulo da Janela                                     ³±±
±±³          ³ExpA3  : Array passado por referencia que contem o retorno    ³±±
±±³          ³         dos parametros.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ParamBox(aParametros,cTitle,aRet,bOk,aButtons,lCentered,nPosx,nPosy)

Local nx
Local oDlg
Local cPath     := ""
Local oPanel
Local oPanelB
Local cTextSay
Local lOk			:= .F.
Local nLinha		:= 8
Local cArquivos := ""
Local nBottom
Local cLoad		:= ProcName(1)
Local oFntVerdana     
Local oMainWnd		:= GetMainWnd()
DEFAULT bOk			:= {|| (.T.)}
DEFAULT aButtons	:= {}
DEFAULT lCentered	:= .T.
DEFAULT nPosX		:= 0
DEFAULT nPosY		:= 0


DEFINE FONT oFntVerdana NAME "Verdana" SIZE 0, -10 BOLD

DEFINE MSDIALOG oDlg TITLE cTitle FROM nPosX,nPosY TO nPosX+274,nPosY+445 OF oMainWnd Pixel


oPanel := TScrollBox():New( oDlg, 8,10,104,203)
oPanel:Align := CONTROL_ALIGN_ALLCLIENT
//oPanel := TPanel():New(8,10,'',oDlg, oDlg:oFont, .F., .F.,, ,203 ,104 ,.T.,.T. )

For nx := 1 to Len(aParametros)
	Do Case 
		Case aParametros[nx][1]==1 // SAY + GET
			SetPrvt("MV_PAR"+AllTrim(STRZERO(nx,2,0)))
			&("MV_PAR"+AllTrim(STRZERO(nx,2,0))) := ParamLoad(cLoad,aParametros,nx,aParametros[nx][3])
                        cTextSay:= "{||'"+STRTRAN(aParametros[nx][2],"'",'"')+" ? "+"'}"
			TSay():New( nLinha, 15 , MontaBlock(cTextSay) , oPanel , ,,,,,.T.,If(aParametros[nx][9],CLR_HBLUE,CLR_BLACK),,,,,,,,)
			cWhen	:= Iif(Empty(aParametros[nx][7]),".T.",aParametros[nx][7])
			cValid	:=Iif(Empty(aParametros[nx][5]),".T.",aParametros[nx][5])
			cF3		:=Iif(Empty(aParametros[nx][6]),NIL,aParametros[nx][6])
			cBlkGet := "{ | u | If( PCount() == 0, "+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+","+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+":= u ) }"
			cBlKVld := "{|| "+cValid+"}"
			cBlKWhen := "{|| "+cWhen+"}"
			If ParamLoad(cLoad,aParametros,0,"1")=="2"
				cBlKWhen := "{|| .F. }"
			EndIf

		TGet():New( nLinha,75 ,&cBlKGet,oPanel,aParametros[nx][8],,aParametros[nx][4], &(cBlkVld),,,, .T.,, .T.,, .T., &(cBlkWhen), .F., .F.,, .F., .F. ,cF3,,,,,.T.)
		Case aParametros[nx][1]==2 // SAY + COMBO
			SetPrvt("MV_PAR"+AllTrim(STRZERO(nx,2,0)))
			&("MV_PAR"+AllTrim(STRZERO(nx,2,0))) := ParamLoad(cLoad,aParametros,nx,aParametros[nx][3])
                        cTextSay:= "{||'"+STRTRAN(aParametros[nx][2],"'",'"')+" ? "+"'}"
			TSay():New( nLinha, 15 , MontaBlock(cTextSay) , oPanel , ,,,,,.T.,If(aParametros[nx][7],CLR_HBLUE,CLR_BLACK),,,,,,,,)
			cValid	:=Iif(Empty(aParametros[nx][6]),".T.",aParametros[nx][6])
			cBlKVld := "{|| "+cValid+"}"
			cBlkGet := "{ | u | If( PCount() == 0, "+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+","+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+":= u ) }"
			cBlkWhen := "{|| .T. }"
			If ParamLoad(cLoad,aParametros,0,"1")=="2"
				cBlKWhen := "{|| .F. }"
			EndIf
			TComboBox():New( nLinha,75, &cBlkGet,aParametros[nx][4], aParametros[nx][5], 10, oPanel, ,,       ,,,.T.,,,.F.,&(cBlkWhen),.T.,,)
		Case aParametros[nx][1]==3 // SAY + RADIO
			nLinha += 8
			SetPrvt("MV_PAR"+AllTrim(STRZERO(nx,2,0)))
			&("MV_PAR"+AllTrim(STRZERO(nx,2,0))) := ParamLoad(cLoad,aParametros,nx,aParametros[nx][3])
			cTextSay:= "{||'"+aParametros[nx][2]+" ? "+"'}"
			TGroup():New( nLinha-8,15, nLinha+(Len(aParametros[nx][4])*9)+7,205,aParametros[nx][2]+ " ? ",oPanel,If(aParametros[nx][7],CLR_HBLUE,CLR_BLACK),,.T.)
//			TSay():New( nLinha, 15 , MontaBlock(cTextSay) , oPanel , ,,,,,.T.,If(aParametros[nx][7],CLR_HBLUE,CLR_BLACK),,,,,,,,)
//			@ nLinha-5,75 TO nLinha+(Len(aParametros[nx][4])*9)+5,80+aParametros[nx][5]+1 LABEl "" of oPanel PIXEL
			cBlkGet := "{ | u | If( PCount() == 0, "+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+","+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+":= u ) }"
			cBlkWhen := "{|| .T. }"
			If ParamLoad(cLoad,aParametros,0,"1")=="2"
				cBlKWhen := "{|| .F. }"
			EndIf
			TRadMenu():New( nLinha, 30, aParametros[nx][4],&cBlkGet, oPanel,,,,,,,&(cBlkWhen),aParametros[nx][5],9, ,,,.T.)
			nLinha += (Len(aParametros[nx][4])*10)-3
		Case aParametros[nx][1]==4 // SAY + CheckBox
			SetPrvt("MV_PAR"+AllTrim(STRZERO(nx,2,0)))
			&("MV_PAR"+AllTrim(STRZERO(nx,2,0))) := ParamLoad(cLoad,aParametros,nx,aParametros[nx][3])
                        cTextSay:= "{||'"+aParametros[nx][2]+"  "+"'}"
			cBlkGet := "{ | u | If( PCount() == 0, "+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+","+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+":= u ) }"
			TSay():New( nLinha, 15 , MontaBlock(cTextSay) , oPanel , ,,,,,.T.,If(aParametros[nx][7],CLR_HBLUE,CLR_BLACK),,,,,,,,)
			cBlkWhen := "{|| .T. }"
			If ParamLoad(cLoad,aParametros,0,"1")=="2"
				cBlKWhen := "{|| .F. }"
			EndIf
			TCheckBox():New(nLinha,75,aParametros[nx][4], &cBlkGet,oPanel, aParametros[nx][5],10,,,,,,,,.T.,,,&(cBlkWhen))
		Case aParametros[nx][1]==5 // CheckBox Linha Inteira
			SetPrvt("MV_PAR"+AllTrim(STRZERO(nx,2,0)))
			&("MV_PAR"+AllTrim(STRZERO(nx,2,0))) := ParamLoad(cLoad,aParametros,nx,aParametros[nx][3])
			cBlkGet := "{ | u | If( PCount() == 0, "+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+","+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+":= u ) }"
			cBlkWhen := "{|| .T. }"
			If ParamLoad(cLoad,aParametros,0,"1")=="2"
				cBlKWhen := "{|| .F. }"
			EndIf
			TCheckBox():New(nLinha,15,aParametros[nx][2], &cBlkGet,oPanel, aParametros[nx][4],10,,,,,,,,.T.,,,&(cBlkWhen))
		Case aParametros[nx][1]==6 // File + Procura de Arquivo
			SetPrvt("MV_PAR"+AllTrim(STRZERO(nx,2,0)))
			&("MV_PAR"+AllTrim(STRZERO(nx,2,0))) := ParamLoad(cLoad,aParametros,nx,aParametros[nx][3])
                        cTextSay:= "{||'"+STRTRAN(aParametros[nx][2],"'",'"')+" ? "+"'}"
			TSay():New( nLinha, 15 , MontaBlock(cTextSay) , oPanel , ,,,,,.T.,If(aParametros[nx][8],CLR_HBLUE,CLR_BLACK),,,,,,,,)
			cWhen	    := Iif(Empty(aParametros[nx][6]),".T.",aParametros[nx][6])
			cValid	  := Iif(Empty(aParametros[nx][5]),".T.","("+aParametros[nx][5]+").Or.Vazio("+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+")")
			cBlkGet   := "{ | u | If( PCount() == 0, "+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+","+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+":= u ) }"
			cBlKVld   := "{|| " + cValid + "}"
			cBlKWhen  := "{|| " + cWhen + "}"
			cArquivos := aParametros[nx][9]
			
			If Len(aParametros[nx]) == 10
				cPath := aParametros[nx][10]
			EndIf			
			
			If ParamLoad(cLoad,aParametros,0,"1")=="2"
				cBlKWhen := "{|| .F. }"
			EndIf

			cGetfile := "{|| MV_PAR"+AllTrim(STRZERO(nx,2,0))+" := cGetFile(cArquivos,'"+;
								STR0086+"',0,cPath,.T.,"+AllTrim(Str(GETF_LOCALHARD+GETF_LOCALFLOPPY+aParametros[nX][14]))+;
								")+SPACE(40), If(Empty(MV_PAR"+AllTrim(STRZERO(nx,2,0))+;
								"), MV_PAR"+AllTrim(STRZERO(nx,2,0))+" := '"+;
								aParametros[nx][3]+"',)  }"
	
			
			TGet():New( nLinha,75 ,&cBlKGet,oPanel,aParametros[nx][7],,aParametros[nx][4], &(cBlkVld),,,, .T.,, .T.,, .T., &(cBlkWhen), .F., .F.,, .F., .F. ,)
			TButton():New( nLinha,75+aParametros[nx][7], STR0085, oPanel,&(cGetFile), 29, 12, , oDlg:oFont, ,.T.,.F.,,.T., &(cBlkWhen),, .F.)
		
		Case aParametros[nx][1]==7 // Filtro de Arquivos
			nLinha += 2
			SetPrvt("MV_PAR"+AllTrim(STRZERO(nx,2,0)))
			SetPrvt("MV_FIL"+AllTrim(STRZERO(nx,2,0)))

			&("MV_PAR"+AllTrim(STRZERO(nx,2,0))) := ParamLoad(cLoad,aParametros,nx,aParametros[nx][4])
			&("MV_FIL"+AllTrim(STRZERO(nx,2,0))) := MontDescr(aParametros[nx][3],ParamLoad(cLoad,aParametros,nx,aParametros[nx][4]))
			TGroup():New( nLinha-8,15, nLinha+40,170,aParametros[nx][2]+ " ? ",oPanel,,,.T.)		
			cWhen	:= ".T."
			cValid	:=".T."
			cBlkGet := "{ | u | If( PCount() == 0, "+"MV_FIL"+AllTrim(STRZERO(nx,2,0))+","+"MV_FIL"+AllTrim(STRZERO(nx,2,0))+":= u ) }"
			cBlKVld := "{|| "+cValid+"}"
			cBlKWhen := "{|| "+cWhen+"}"
			If ParamLoad(cLoad,aParametros,0,"1")=="2" 
				cBlKWhen := "{|| .F. }"
			EndIf
			cGetFilter := "{|| MV_PAR"+AllTrim(STRZERO(nx,2,0))+" := BuildExpr('"+aParametros[nx,3]+"',,MV_PAR"+AllTrim(STRZERO(nx,2,0))+"),MV_FIL"+AllTrim(STRZERO(nx,2,0))+":=MontDescr('"+aParametros[nx,3]+"',MV_PAR"+AllTrim(STRZERO(nx,2,0))+") }"
			TButton():New( nLinha-2,18, "Editar", oPanel,MontaBlock(cGetFilter), 35, 14, , oDlg:oFont, ,.T.,.F.,,.T., ,, .F.)
			TMultiGet():New( nLinha, 55, &cBlKGet,oPanel,109,33,,,,,,.T.,,.T.,&(cBlkWhen),,,.T.,&(cBlkVld),,.T.,.F., )
			nLinha += 31
		Case aParametros[nx][1]==8 // SAY + GET PASSWORD
			SetPrvt("MV_PAR"+AllTrim(STRZERO(nx,2,0)))
			&("MV_PAR"+AllTrim(STRZERO(nx,2,0))) := ParamLoad(cLoad,aParametros,nx,aParametros[nx][3])
                        cTextSay:= "{||'"+STRTRAN(aParametros[nx][2],"'",'"')+" ? "+"'}"
			TSay():New( nLinha, 15 , MontaBlock(cTextSay) , oPanel , ,,,,,.T.,If(aParametros[nx][9],CLR_HBLUE,CLR_BLACK),,,,,,,,)
			cWhen	:= Iif(Empty(aParametros[nx][7]),".T.",aParametros[nx][7])
			cValid	:=Iif(Empty(aParametros[nx][5]),".T.",aParametros[nx][5])
			cF3		:=Iif(Empty(aParametros[nx][6]),NIL,aParametros[nx][6])
			cBlkGet := "{ | u | If( PCount() == 0, "+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+","+"MV_PAR"+AllTrim(STRZERO(nx,2,0))+":= u ) }"
			cBlKVld := "{|| "+cValid+"}"
			cBlKWhen := "{|| "+cWhen+"}"
			If ParamLoad(cLoad,aParametros,0,"1")=="2"
				cBlKWhen := "{|| .F. }"
			EndIf
			TGet():New( nLinha,75 ,&cBlKGet,oPanel,aParametros[nx][8],,aParametros[nx][4], &(cBlkVld),,,, .T.,, .T.,, .T., &(cBlkWhen), .F., .F.,, .F., .T. ,cF3,,,,,.T.)
    EndCase
	nLinha += 17
Next

oPanelB := TPanel():New(0,0,'',oDlg, oDlg:oFont, .T., .T.,, ,40,20,.T.,.T. )
oPanelB:Align := CONTROL_ALIGN_BOTTOM
 
/*
If __cUserID=="000000"
	//115,10 e 115,22 -> passei pra 270
	@ nlinha+8,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| ParamSave(cLoad,aParametros,"1") } OF oDlg PIXEL
	@ nlinha+8,22 SAY "Admininstrador : Salvar configuações" SIZE 120,7 Of oDlg FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	oButton:cToolTip := "Clique aqui para salvar as configurações de : " + cTitle
	
	//122,10 e 122,22
	@ nlinha+15,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| ParamSave(cLoad,aParametros,"2"),Alert("Bloqueio efetuado. Os parametros estarão bloqueados a partir da próxima chamada.") } OF oDlg PIXEL
	@ nlinha+15,22 SAY "Admininstrador : Bloquear" SIZE 120,7 Of oDlg FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	oButton:cToolTip := "Clique aqui para Bloquear as configurações de : " + cTitle
	
	//129,10 e 129,22
	@ nlinha+22,10 BUTTON oButton PROMPT "+" SIZE 10 ,7   ACTION {|| ParamSave(cLoad,aParametros,"1"),Alert("Desbloqueio efetuado. Os parametros estarão desbloqueados a partir da próxima chamada.")  } OF oDlg PIXEL
	@ nlinha+22,22 SAY "Admininstrador : Desbloquear" SIZE 120,7 Of oDlg FONT oFntVerdana COLOR RGB(80,80,80) PIXEL
	oButton:cToolTip := "Clique aqui para Desbloquear as configurações de : " + cTitle
EndIf
*/	
	
For nx := 1 to Len(aButtons)
	SButton():New( 4, 157-(nx*33), aButtons[nx][1],aButtons[nx,2],oPanelB,.T.,IIf(Len(aButtons[nx])==3,aButtons[nx,3],Nil),)
Next                  

oMainWnd:CoorsUpdate()

//DEFINE SBUTTON FROM 4, 114   TYPE 4 ENABLE OF oDlg ACTION ParamSave(cLoad,aParametros)
DEFINE SBUTTON FROM 4, 157   TYPE 1 ENABLE OF oPanelB ACTION (If(ParamOk(aParametros,@aRet).And.Eval(bOk),(oDlg:End(),lOk:=.T.),(lOk:=.F.)))
DEFINE SBUTTON FROM 4, 190   TYPE 2 ENABLE OF oPanelB ACTION (lOk:=.F.,oDlg:End())

If (nLinha*2) + 80 > oMAinWnd:nBottom-oMAinWnd:nTop
	nBottom  := oDLg:nTop + oMAinWnd:nBottom-oMAinWnd:nTop - 5
Else
	nBottom := oDLg:nTop + (nLinha*2) + 80
EndIf

nBottom := MAX(310,nBottom)
oDlg:nBottom := nBottom

ACTIVATE MSDIALOG oDlg CENTERED 

Return lOk 


Function ParamLoad(cLoad,aParametros,nx,xDefault)
local ny

If File("\PROFILE\"+Alltrim(cLoad)+".PRB")
	If FT_FUse("\PROFILE\"+Alltrim(cLoad)+".PRB")<> -1
		FT_FGOTOP()
		If nx == 0 
			cLinha := FT_FREADLN()
			FT_FUSE()		
			Return Substr(cLinha,1,1)
		EndIf
		For ny := 1 to nx
			FT_FSKIP()
		Next
		cLinha := FT_FREADLN()
		Do case
			Case Substr(cLinha,1,1) == "L"
				xRet := If(Substr(cLinha,2,1)=="F",.F.,.T.)
			Case Substr(cLinha,1,1) == "D"
				xRet := CTOD(Substr(cLinha,2,10))
			Case Substr(cLinha,1,1) == "C"
				xRet := Substr(cLinha,2,Len(cLinha))
			Case Substr(cLinha,1,1) == "N"
				xRet := Val(Substr(cLinha,2,Len(cLinha)))
			OtherWise
				xRet := xDefault
		EndCase
		FT_FUSE()		
	EndIf
Else
	xRet := xDefault
EndIf

Return xRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ParamOk ³ Autor ³ Edson Maricate          ³ Data ³ 09-02-2001 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida a digitacao de todos oa parametros.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ParamOk(aParametros,aRet)
Local nx
Local lRet	:= .T.

For nx := 1 to Len(aParametros)
	Do case
		Case aParametros[nx][1]==1
			If aParametros[nx][9] .And. Empty(&("MV_PAR"+AllTrim(STRZERO(nx,2,0))))
				lRet := .F.
				HELP("   ",1,"OBRIGAT",,STR0087+aParametros[nx][2]+SPACE(40),3,0) //"Campo : "
				Exit
			EndIf
		Case aParametros[nx][1]==3			
			If aParametros[nx][7] .And. Empty(&("MV_PAR"+AllTrim(STRZERO(nx,2,0))))
				lRet := .F.
				HELP("   ",1,"OBRIGAT",,STR0087+aParametros[nx][2]+SPACE(40),3,0) //"Campo : "
				Exit
			EndIf
		Case aParametros[nx][1]==6
			If aParametros[nx][8] .And. Empty(&("MV_PAR"+AllTrim(STRZERO(nx,2,0))))
				lRet := .F.
				HELP("   ",1,"OBRIGAT",,STR0087+aParametros[nx][2]+SPACE(40),3,0) //"Campo : "
				Exit
			EndIf
	EndCase
Next

If lRet 
	aRet := Array(Len(aParametros))
	For nx := 1 to Len(aParametros)
		aRet[nx] := &("MV_PAR"+AllTrim(STRZERO(nx,2,0)))
	Next
EndIf

Return lRet


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AliasInDic³ Autor ³ Sergio Silveira       ³ Data ³02/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Indica se determinado alias esta presente no dicionario    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := AliasInDic( ExpC1 )                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 = Valor Logico de Retorno (.T. ou .F.)               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/

Function AliasInDic( cAlias ) 

Local aSmallDic := SmallDic()
Local lRet      := .F. 

lRet := !Empty( Ascan(aSmallDic,{|x| x[SD_TALIAS] == cAlias } ) ) 

Return( lRet )    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EstNegGet ³Autor  ³ Daniel A.M.Moreira  º Data ³  13/11/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite estoque negativo de acordo com o parâmentro        º±±
±±º          ³ MV_ESTNEG. Chamada em Modelo 1                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function EstNegGet(cAlias)

Local aAreOLD := GetArea()
Local cAlia   := SubStr(cAlias,2,2)
Local cTpMovim:= val( &("M->"+cAlia+"_CODTM")) // WALDIR
Local cCodPro := &("M->"+cAlia+"_CODPROD")
Local cCodLoc := &("M->"+cAlia+"_LOCAL")
Local cCodLot := &("M->"+cAlia+"_LOTE")
Local lEstNeg := GetMv("MV_ESTNEG")=="2" 
Local lRetFun := .T.   
Local nQatu   := Posicione("SB2",1,cCodPro+cCodLoc+cCodLot,"B2_QATU")
Local nQuant  := &("M->"+cAlia+"_QUANT")

// se não permitir estoque negativo, e o tipo de movimentação for de saída, então deve retornar erro
If (lEstNeg  .and. 	cTpMovim >500)	//  Produçao    - Códigos < ou = 500 	 Requisiçao  - Códigos > que 500  Devoluçao   - Códigos < ou = 500
	If nQuant > nQatu
	   HELP(2,"ESTNEG",STR0088,STR0089) 
	   lRetFun := .F. 
	EndIf				
					
EndIf

RestArea(aAreOLD)

Return (lRetFun)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EstNegGetD³Autor  ³ Daniel A.M.Moreira  º Data ³  13/11/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite estoque negativo de acordo com o parâmentro        º±±
±±º          ³ MV_ESTNEG. Chamda em GetDados.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function EstNegGetD(cAlias,nLin,aHeader,aCols,lDic)

Local aAreOLD := GetArea()
Local aAreSF4 := {}
Local cAlia   := Iif(SubStr(cAlias,1,1)=="S",SubStr(cAlias,2,2),cAlias)
Local cCodPro := Iif(SubStr(cAlias,1,1)=="S",GdFieldGet(cAlia+"_CODPROD",nLin,,aHeader,aCols),GdFieldGet(cAlia+"_CODPRO",nLin,,aHeader,aCols))
Local cCodLoc := ""
Local cCodLot := ""
Local lEstNeg := GetMv("MV_ESTNEG")=="2" 
Local lRetFun := .T.   
Local nQatu   := 0
Local nQuant  := 0
Local nxI     := 0                     
Local cCmpPrd := Iif(cAlias$"AB8","_CODPRO","_CODPROD")

Default lDic 	:= .T.


dbSelectArea("SF4")
aAreSF4:=GetArea()

If cAlias $ "AB8" 
	dbSelectArea("AA5") // Tipo de Serviços - Rafael Almeida
	dbSetOrder(1)
EndIf

If lEstNeg
	For nxI := 1 To Len(aCols)
	    
		cCodLoc := Iif(nxI==nLin .And. lDic,&("M->"+cAlia+"_LOCAL"),GdFieldGet(cAlia+"_LOCAL",nxI,,aHeader,aCols))
		cCodLot := Iif(nxI==nLin .And. lDic,&("M->"+cAlia+"_LOTE"),GdFieldGet(cAlia+"_LOTE",nxI,,aHeader,aCols))
		
		If cAlias $ "AB8" 
			nQatu   := SMSalOSB2(cCodPro,cCodLoc,cCodLot)                 
		Else
			nQatu   := Posicione("SB2",1,cCodPro+cCodLoc+cCodLot,"B2_QATU")
		EndIf
		
		If	!GdDeleted(nXi,aHeader,aCols) .And. ;
			GdFieldGet(cAlia+cCmpPrd,nxI,,aHeader,aCols) == cCodPro .And. ;
			Iif(nxI==nLin .And. lDic,&("M->"+cAlia+"_LOCAL"),GdFieldGet(cAlia+"_LOCAL",nxI,,aHeader,aCols)) == cCodLoc

			//Posiciono cadastro de TES			
			If (nxI==nLin .And. lDic)                      	
				If cAlias $ "AB8"// Sub-Itens da Ordem de Serviço - Rafael Almeida                          
					AA5->(dbSeek(xFilial("AA5")+&("M->"+cAlia+"_CODSER")))
					SF4->(dbSeek(xFilial("SF4")+AA5->AA5_TES))
				Else
					SF4->(dbSeek(xFilial("SF4")+&("M->"+cAlia+"_TES")))
				EndIf
			Else
				If cAlias $ "AB8"// Sub-Itens da Ordem de Serviço - Rafael Almeida
					AA5->(dbSeek(xFilial("AA5")+&("M->"+cAlia+"_CODSER")))
					SF4->(dbSeek(xFilial("SF4")+AA5->AA5_TES))
				Else
					SF4->(dbSeek(xFilial("SF4")+GdFieldGet(cAlia+"_TES",nxI,,aHeader,aCols)))
				EndIf
			EndIf
			
			If SF4->F4_ESTOQUE == "1"										  
				nQuant := Iif(nxI==nLin .And. lDic,&("M->"+cAlia+"_QUANT"),GdFieldGet(cAlia+"_QUANT",nxI,,aHeader,aCols))

				If nQuant > nQatu
				   HELP(2,"ESTNEG",STR0088,STR0089) 
				   lRetFun := .F. 
				   Exit
				EndIf				
			EndIf
					
		EndIf
	Next nxI
EndIf

RestArea(aAreOLD)
RestArea(aAreSF4)

Return (lRetFun)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PMSR130   ºAutor  ³Michel Dantas       º Data ³  26/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Quebra de campos memos                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QuebraMemo(cMemo,nTamanho)  // String , Tamanho a ser quebrado

Local aMemo := {}, nMemo

For nMemo := 1 To MlCount(cMemo, nTamanho)
   Aadd(aMemo, Memoline(cMemo, nTamanho, nMemo))
Next

Return aMemo 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldFilial ºAutor  ³Raphael Zampieri    º Data ³  15/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica se exsite a Filial Selecionada                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VldFilial(cFilCod)
Local lRet := .T.
Local aFilial := FWFilManut()
Local nI

For nI := 1 To Len(aFilial[1])
	If aFilial[1,nI] != cFilCod
		lRet := .F.    
	Else
		lRet := .T.
		Exit
	EndIf
Next nI 

If !lRet
	MsgAlert(STR0094)  //Filial Inexistente no cadastro de Filiais
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³WFilOrig  ºAutor  ³Fluvio              º Data ³  04/15/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica a Filial de Origem na alteraçao                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function WFilOrig(cFilCod)
Return Inclui

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ExistSerieºAutor  ³Jorge Cury          º Data ³  18/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se a serie digitada existe                         º±±
±±º          ³cSerie - Serie a verificar, lRetNum - Se deve retornar o    º±±
±±º          ³         proximo numero da NF                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ExistSerie(cSerie,cNumNF,lAtuaNum)

Local lRetorno := .T.
Local cAreaAuxi := GetArea()
Local cSeries 	:= GetMV("MV_NUMNF")+" "
Local nTamNota := FieldDic("F1_DOC",SD_FSIZE,"SF1")
Local nPosNF   := 0

cSerie   := AllTrim(cSerie)
nPosNF   := At(cSerie+"=",cSeries)
lAtuaNum := IIf(lAtuaNum == Nil,.F.,lAtuaNum)

If nPosNF <> 0
	cNumNF := IIf(!Empty(cNumNF),cNumNF,Substr(cSeries,nPosNF+Len(cSerie+"="),nTamNota))
	If ExistChav("SF2",cNumNF+cSerie)
		If lAtuaNum
			dbSelectArea("SX6")
			RecLock("SX6",.F.)
			SX6->X6_CONTEUD := StrTran(SX6->X6_CONTEUD,cSerie+"="+Substr(cSeries,nPosNF+Len(cSerie+"="),nTamNota),cSerie+"="+Soma1(cNumNF))
			MsUnLock()
		EndIf
	Else
		lRetorno := .F.
	EndIf	
Else
	lRetorno := .F.
	Help(2,"NOSERIE",STR0108,STR0109)
EndIf

RestArea(cAreaAuxi)

Return(lRetorno)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RetCodProdºAutor  ³Jorge Cury          º Data ³  18/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o codigo do produto se for digitado tanto o codigo  º±±
±±º          ³normal quanto o codigo de barras. Funcao de VALIDACAO       º±±
±±º          ³Na chamada da funcao passar parametro como referencia &     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetCodProd(cCodSeek,cCodiProd)

Local aAreaAuxi := GetArea()
Local lRetorno  := .T.

    

dbSelectArea("SB4")
dbSetOrder(1)              

If (len(allTrim(cCodSeek))==11)
	dbSeek(xFilial("SB4")+allTrim(cCodSeek))
	If SB4->(!Eof())
		&(cCodiProd) := SB4->B4_COD
		Return .T.
	EndIf
EndIf

dbSelectArea("SB1")
dbSetOrder(1)

dbSeek(xFilial("SB1")+ cCodSeek)
If Eof()
	dbSetOrder(5)
	dbSeek(xFilial("SB1")+cCodSeek)
	If !Eof()
		&(cCodiProd) := SB1->B1_CodProd
	Else
		dbSetOrder(6)
		dbSeek(xFilial("SB1")+cCodSeek)
		If !Eof()
			&(cCodiProd) := SB1->B1_CodProd2
		Else
			HELP(2,"NOPRODUTO",STR0092,STR0093) //"Produto não cadastrado"###"Informe um código de produto válido ou código de barras cadastrado"
			lRetorno := .F.
		EndIf
	EndIf
Else
	&(cCodiProd) := SB1->B1_CodProd
EndIf

RestArea(aAreaAuxi)

Return(lRetorno)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³AdmRatEst ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 16/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Escolhe rateio externo (pre-configurado) e preenche tela 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Rateio de Contas a Pagar/Compras								     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AdmRatExt(aHeader, aCols, bCarTmp)

Local oDlg1
Local cCodRateio	:= CriaVar("CTJ","CTJ_RATEIO")
Local nOpca 		:= 0
Local cItem			:= "00"

DEFINE MSDIALOG oDlg1 FROM  94,1 TO 170,175 TITLE STR0137 PIXEL //"Escolha o Rateio"

@ 02,05 TO 22, 82 OF oDlg1  PIXEL
	
@ 07,10 MSGET cCodRateio F3 "CTJ" Picture "@!" SIZE 070,10 OF oDLG1 PIXEL ;
		Valid Fa050CodRat(cCodRateio,2)

DEFINE SBUTTON FROM 25,005 TYPE 1 ENABLE OF oDlg1 ACTION (nOpca := 1,;
Iif(Fa050ValRat(2,cCodRateio),oDlg1:End(),nOpca := 0))

DEFINE SBUTTON FROM 25,055 TYPE 2 ENABLE OF oDlg1 ACTION (oDlg1:End(),nOpca := 0)
			
ACTIVATE MSDIALOG oDlg1 CENTERED

If nOpca == 1

	Eval(bCarTmp, aCols, aHeader, @cItem, .T.)

	dbSelectArea("CTJ")			// Vale somente para digitacao
	dbSetOrder(1)
	dbSeek(xFilial("CTJ")+cCodRateio)
	While !Eof() .And. CTJ->CTJ_FILIAL == xFilial("CTJ") .And. CTJ->CTJ_RATEIO == cCodRateio
		Eval(bCarTmp, aCols, aHeader, @cItem, .F.)
		dbSelectArea("CTJ")
		dbSkip()
	EndDo
EndIf	

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GDFieldPos³ Autor ³ Sergio Silveira       ³ Data ³ 05/03/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Devolve a posicao de um campo na GetDados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpN1 := GDFieldPos( ExpC1 , [ ExpA2 ] )                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Campo                                             ³±±
±±³          ³ ExpA2 -> aHeader Opcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1 -> Posicao                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GdFieldPos( cCampo , aHeadOpc )

Local nRet := 0

DEFAULT aHeadOpc := aHeader

cCampo	 := Upper( AllTrim( cCampo ) )
IF !( cCampo == "GDDELETED" )
	nRet := aScan( aHeadOpc , { |x| Upper( AllTrim( x[2] ) ) == cCampo } )
Else
	nRet := GdPosDeleted( aHeadOpc )
EndIF	

Return( nRet )


/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³GdPosDeleted	 ³Autor³Marinaldo de Jesus³ Data ³04/12/2002³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Retorna a Posicao Correspondente ao Elemento Delecao da Gd	³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³Generico 													³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function GdPosDeleted( aHeaderPastPar )

aHeaderPastPar := IF( ( ValType( aHeaderPastPar ) == "A" ) .and. !Empty( aHeaderPastPar ) , aHeaderPastPar , aHeader )

Return( ( Len( aHeaderPastPar ) + 1 ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GDFieldGet³ Autor ³ Sergio Silveira       ³ Data ³ 05/03/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Devolve o conteudo de um campo na GetDados                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpX1 := GDFieldGet( ExpC1, [ ExpL1 ] )                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Campo / ExpL1 -> Linha do aCols / lReadVar        ³±±
±±³          ³ lReadVar -> Se .T. e cCampo = ReadVar() retorna conteudo de³±±
±±³          ³ ReadVar(), Se .F. (Default) retorna conteudo do Acols      ³±±
±±³          ³ aHeaderPastPar -> aHeader opicional					      ³±±
±±³          ³ aColsPastPar	  -> aCols opicional					      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpX1 -> Conteudo                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GdFieldGet( cCampo , nLine , lReadVar , aHeaderPastPar , aColsPastPar )

Local nPos      		:= 0
Local xConteudo 		:= NIL

cCampo 					:= Upper( AllTrim( cCampo ) )
DEFAULT nLine			:= n
DEFAULT lReadVar		:= .F.
DEFAULT aHeaderPastPar	:= aHeader
DEFAULT aColsPastPar	:= aCols

IF ( lReadVar .and. ( nLine == n ) .and. ( ValType( ReadVar() ) == "C" ) .and. ( ReadVar() == "M->" + cCampo ) )
	xConteudo := &( ReadVar() )
Else	
	IF !Empty( ( nPos := GdFieldPos( cCampo , aHeaderPastPar ) ) )
		xConteudo := aColsPastPar[ nLine , nPos ]
	EndIF
EndIF

Return( xConteudo )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GdFieldPut³ Autor ³ Sergio Silveira       ³ Data ³ 05/03/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Coloca o conteudo de um campo na GetDados                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GDFieldPut( ExpC1, ExpX1, [ ExpN1 ] )                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Campo/ExpX1 -> Conteudo/ExpN1 -> Linha do Acols   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nil                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GdFieldPut( cCampo , xConteudo , nLine , aHeaderPastPar , aColsPastPar , lReadVar )

Local nPos		:= 0
Local uLastCnt	:= NIL

DEFAULT nLine		   	:= n
DEFAULT aHeaderPastPar	:= aHeader
DEFAULT aColsPastPar	:= aCols
DEFAULT lReadVar		:= .F.

IF !Empty( nPos := GdFieldPos( cCampo , aHeaderPastPar ) )
	uLastCnt := GdFieldGet( cCampo , nLine , lReadVar , aHeaderPastPar , aColsPastPar )
	aColsPastPar[ nLine , nPos ] := xConteudo
EndIF

Return( uLastCnt )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GdDeleted ³ Autor ³ Sergio Silveira       ³ Data ³ 05/03/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Identifica Linha excluida na Getdados                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpA1 := GDDeleted( [ ExpN1] )                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 -> ExpN1 -> Linha do Acols                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpA1 -> Item excluido ou nao                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GENERICO                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GdDeleted( nLine , aHeaderPastPar , aColsPastPar )

Local lDeleted	:= .F.
Local nPos		:= 0

DEFAULT nLine			:= n
DEFAULT aHeaderPastPar	:= aHeader
DEFAULT aColsPastPar	:= aCols

IF !Empty( nPos := GdFieldPos( "GDDELETED" , aHeaderPastPar ) )
	lDeleted := aColsPastPar[ nLine, nPos ]
EndIF

Return( lDeleted )

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NfeRatCC  ³ Autor ³ Eduardo Riera         ³ Data ³15.10.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Interface com o usuario para o rateio de centro de custo dos ³±±
±±³          ³itens do documento de entrada                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1: aHeader do alias SDE                                  ³±±
±±³          ³ExpA2: aCols do alias SDE com a seguinte estrutura:          ³±±
±±³          ³       [1] Item do documento de entrada                      ³±±
±±³          ³       [2] aCols do SDE                                      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo controlar a interface com o usu³±±
±±³          ³ario do rateio dos itens do documento de entrada             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NfeRatCC(aHeadSDE,aColsSDE,lAltera,lValidX3,lVisual,nOpc,cOrigem,cStrChave,lFatura)

Local aArea       := GetArea()
Local aSavaRotina := aClone(aRotina)
Local aColsCC     := {}
Local aButtons	   := {}
Local aButtonUsr  := {}
Local bSavKeyF4   := SetKey(VK_F4 ,Nil)
Local bSavKeyF5   := SetKey(VK_F5 ,Nil)
Local bSavKeyF6   := SetKey(VK_F6 ,Nil)
Local bSavKeyF7   := SetKey(VK_F7 ,Nil)
Local bSavKeyF8   := SetKey(VK_F8 ,Nil)
Local bSavKeyF10  := SetKey(VK_F10,Nil)
Local bSavKeyF11  := SetKey(VK_F11,Nil)
Local nUsadoSDE   := 0
Local nX          := 0
Local nSavN       := N
Local nPPercSDE   := 0
Local nTotPerc    := 0
Local nOpcA       := 0
Local nNewTam     := 0
Local lContinua   := .T.
Local oDlg
Local oGetDad
Local cCampo      := ReadVar()
Local nPItemNF    := 0	   
Local cItem            
Local nItem       := 0
Local cChaveSDE   := ""
Local nY          := 0

DEFAULT aHeadSDE  := {}
DEFAULT aColsSDE  := {}
DEFAULT lAltera   := .T.
DEFAULT lValidX3  := .F.

If cOrigem == "SM2M040"
	nPItemNF	   := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_ITEM"} )
	cItem       := aCols[N][nPItemNF]
	nItem  	   := aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]})
ElseIf cOrigem == "SM4M030"
	nPItemNF	   := aScan(aHeader,{|x| AllTrim(x[2]) == "D2_ITEM"} )
	cItem       := aCols[N][nPItemNF]
	nItem  	   := aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]})	
ElseIf (cOrigem == "SM1M010")// .Or. (cOrigem == "SM1M020")
	If nOpc == 4 .Or. nOpc == 2//Alteracao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Item possui rateio no pedido.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aColsSDE) == 0
			DbSelectArea("SDE")
			DbSetOrder(1)
			cChaveSDE := xFilial("SDE")+M->E1_NUM+M->E1_SERIE+M->E1_PESSOA+M->E1_TIPO+DToS(M->E1_EMISSAO)
			If dbSeek(cChaveSDE) // Na alteracao se encontrou registro na tabela SDE cria registro no aColsSDE
				If AllTrim(UPPER(SDE->DE_ORIGEM)) $ "SM1M010|SM1M400"
					cChaveSDE += M->E1_PARCELA
				EndIf
				Aadd(aColsSDE,{"001",CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,1)})
			Else
				cChaveSDE := xFilial("SDE")+M->E1_NUM+M->E1_SERIE+M->E1_PESSOA
				If dbSeek(cChaveSDE) // Na alteracao se encontrou registro na tabela SDE cria registro no aColsSDE
					If AllTrim(UPPER(SDE->DE_ORIGEM)) == "SM4M030"
						DbSelectArea("SF2")
						DbSetOrder(1)
						If dbSeek(cChaveSDE)
							cChaveSDE += SF2->F2_TIPO
							Aadd(aColsSDE,{"001",CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,1)})
						EndIf
					EndIf
				EndIf
			EndIf		
		EndIf
		
		nItem  	   := aScan(aColsSDE,{|x| x[1] == "001"})
	EndIf		
	nPItemNF   := 1
	cItem      := "001"
	nItem  	   := aScan(aColsSDE,{|x| x[1] == "001"})
ElseIf cOrigem == "SM1M020"
	If nOpc == 4 .Or. nOpc == 2//Alteracao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Item possui rateio no pedido.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aColsSDE) == 0
			DbSelectArea("SDE")
			DbSetOrder(1)
			cChaveSDE := xFilial("SDE")+M->E2_NUM+M->E2_SERIE+M->E2_PESSOA+M->E2_TIPO+DToS(M->E2_EMISSAO)
			If dbSeek(cChaveSDE) // Na alteracao se encontrou registro na tabela SDE cria registro no aColsSDE
				If AllTrim(UPPER(SDE->DE_ORIGEM)) $ "SM1M020|SM1M400"
					cChaveSDE += M->E2_PARCELA
				EndIf
				Aadd(aColsSDE,{"001",CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,1)})
			Else
				cChaveSDE := xFilial("SDE")+M->E2_NUM+M->E2_SERIE+M->E2_PESSOA
				If dbSeek(cChaveSDE) // Na alteracao se encontrou registro na tabela SDE cria registro no aColsSDE
					If AllTrim(UPPER(SDE->DE_ORIGEM)) == "SM2M040"
						DbSelectArea("SF1")
						DbSetOrder(1)
						If dbSeek(cChaveSDE)
							cChaveSDE += SF1->F1_TIPO
							Aadd(aColsSDE,{"001",CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,1)})
						EndIf
					EndIf
				EndIf
			EndIf		
		EndIf
		
		nItem  	   := aScan(aColsSDE,{|x| x[1] == "001"})
	EndIf		
	nPItemNF   := 1
	cItem      := "001"
	nItem  	   := aScan(aColsSDE,{|x| x[1] == "001"})
ElseIf cOrigem == "SM2M030" // Pedido de Compra
	nPItemNF	   := aScan(aHeader,{|x| AllTrim(x[2]) == "C8_ITEM"} )
	cItem       := aCols[N][nPItemNF]
	If nOpc == 4 //Alteracao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Item possui rateio no pedido.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aColsSDE) == 0
			DbSelectArea("SDE")
			DbSetOrder(1)
			For nY := 1 to Len(oGetDados:aCols)
				cChaveSDE := xFilial("SDE")+SC7->C7_NUMPED+"   "+SC7->C7_PESSOA+"1"+DToS(SC7->C7_EMISSAO)+oGetDados:aCols[nY][nPItemNF]
				If dbSeek(cChaveSDE) // Na alteracao se encontrou registro na tabela SDE cria registro no aColsSDE
					Aadd(aColsSDE,{aCols[nY][nPItemNF],CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,1)})
				EndIf		
			Next
		EndIf
		
		If aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]}) == 1		
			nItem  	   := aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]})
		EndIf		
	EndIf
	If nItem == NIL	
		nItem  	   := aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]})
	EndIf
ElseIf cOrigem == "SM4M010" // Pedido de Venda
	If lFatura 
		nPItemNF	   := aScan(aHeader,{|x| AllTrim(x[2]) == "D2_ITEM"} )
	Else
		nPItemNF	   := aScan(aHeader,{|x| AllTrim(x[2]) == "C6_ITEM"} )
	EndIf
	cItem       := aCols[N][nPItemNF]
	If nOpc == 4 .Or. (nOpc == 3 .And. lFatura) //Alteracao ou Faturamento
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se o Item possui rateio no pedido.              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aColsSDE) == 0
			DbSelectArea("SDE")
			DbSetOrder(1)
			For nY := 1 to Len(oGetDados:aCols)
				cChaveSDE := xFilial("SDE")+SC5->C5_NUM+"   "+SC5->C5_PESSOA+"1"+DToS(SC5->C5_EMISSAO)+oGetDados:aCols[nY][nPItemNF]
				If dbSeek(cChaveSDE) // Na alteracao se encontrou registro na tabela SDE cria registro no aColsSDE
					Aadd(aColsSDE,{aCols[nY][nPItemNF],CriaACols("SDE",aHeadSDE,.F.,cChaveSDE,1)})
				EndIf		
			Next
		EndIf
		
		If aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]}) == 1		
			nItem  	   := aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]})
		EndIf
	EndIf
	
	If nItem == NIL
		nItem  	   := aScan(aColsSDE,{|x| x[1] == aCols[n][nPItemNF]})
	EndIf
EndIf

Private aOrigHeader := aClone(aCols)
Private aOrigAcols  := aClone(aHeader)
Private oGetMan
Private nOrigN      := N 
Private nPercRat	  := 0
Private nPercARat	  := 100
Private oPercRat
Private oPercARat

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa os botoes da toolbar                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (!lVisual)
	aadd(aButtons,{'AUTOM',{|| AdmRatExt(aHeadSde,oGetDad:aCols,{ |x,y,z,w| NfeCarCC(x,y,@z,w)}) },STR0095,OemToAnsi("Rat. Pré")})  //"Rateio Pré COnfigurado"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impede de executar a rotina quando a tecla F3 estiver ativa		    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Type("InConPad") == "L"
	lContinua := !InConPad
EndIf
If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aHeader do SDE                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nUsadoSde := Len(aHeadSde)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem do aCols do SDE                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nItem > 0 
		aColsCC := aClone(aColsSDE[nItem][2])
	Else
		aadd(aColsCC,Array(nUsadoSDE+1))
		For nX := 1 To nUsadoSde
			If Trim(aHeadSDE[nX][2]) == "DE_ITEM"
				aColsCC[1][nX] 	:= "01"
			Else
				aColsCC[1][nX] := CriaVar("SDE",aHeadSDE[nX][2])
			EndIf
			aColsCC[1][nUsadoSde+1] := .F.
		Next nX
	EndIf

	DEFINE MSDIALOG oDlg FROM 100,100 TO 350,600 TITLE STR0096 Of oMainWnd PIXEL //"Rateio por Centro de Custo" //"Rateio por Centro de Custo"
	@ 018,003 SAY "Chave"  OF oDlg PIXEL SIZE 20,09
	@ 018,026 SAY cStrChave OF oDlg PIXEL SIZE 80,09
	@ 018,126 SAY "Item" OF oDlg PIXEL SIZE 20,09
	@ 018,150 SAY cItem  OF oDlg PIXEL SIZE 20,09
	oGetDad := MsGetDados():New(030,005,105,245,aHeadSDE,Iif(lVisual,2,nOpc),,,"NfeRatLOk","NfeRatTOk","+DE_ITEM",,,,,,,)
	oGetDad:aCols := aColsCC
	
	For nX := 1 to Len(aColsCC)
		nPercRat  += aColsCC[nx][2]
		nPercARat -= aColsCC[nx][2]
	Next nX
	
	aHeader := oGetDad:aHeader
	oGetMan := oGetDad
	@ 110,005 Say OemToAnsi("% Rateada: ") FONT oDlg:oFont OF oDlg PIXEL	 // "% Rateada: "
	@ 110,035 Say oPercRat VAR nPercRat Picture PesqPict("SDE","DE_PERC",6) FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL
	@ 110,199 Say OemToAnsi("% A Ratear: ") FONT oDlg:oFont OF oDlg PIXEL	 // "% A Ratear: "
	@ 110,229 Say oPercARat VAR nPercARat Picture PesqPict("SDE","DE_PERC",6) FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL		
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF( ( lVisual .And. !lAltera) .Or. oGetDad:TudoOk(),(nOpcA:=1,oDlg:End()),(nOpcA:=0))},{||oDlg:End()},,aButtons)
	If lAltera
		aColsCC := Aclone(oGetDad:aCols)
	EndIf

	nPPercSDE := aScan(aHeadSDE,{|x| AllTrim(x[2])=="DE_PERC"})
	nTotPerc := 0
	
	aColsPar :={}
	AEval( aColsCC, { |x| If( !x[ nUsadoSDE + 1], AAdd( aColsPar, x ), ) } ) 
	aColsCC := aClone( aColsPar )   
	
	For nX := 1 To Len(aColsCC)
		nTotPerc += aColsCC[nX][nPPercSDE]
	Next nX			
	If nOpcA == 1 .And. lAltera
		If nTotPerc > 0
			If nItem > 0
				aColsSDE[nItem][2]	:= aClone(aColsCC)
			Else
				aadd(aColsSDE,{If(Empty(cItem), "001", cItem) ,aClone(aColsCC)})
			EndIf
			If N == 1 .And. Len(aCols) > 1
				If Aviso("Atenção",STR0097,{"Sim","Não"})==1 //"Replicar informações para os demais itens do documento?"
					For nX := 1 To Len(aCols)
						nItem  	  := aScan(aColsSDE,{|x| x[1] == aCols[nX][nPItemNF]})
						If nItem == 0
							aadd(aColsSDE,{aCols[nX][nPItemNF],aClone(aColsCC)})
						EndIf
					Next nX			
				EndIf
			EndIf
		ElseIf Len(aColsCC) == 0 //Se todos os rateios do item forem deletados
			If Len(aColsSDE) <> 0
				aDel(aColsSDE,nItem)
				ASIZE(aColsSDE,Len(aColsSDE)-1)
				Aadd(aColsSDE,{cItem,CriaACols("SDE",aHeadSDE,.T.,cChaveSDE,1)}) // E necessario criar registro em branco para que nao recrie o registro no aColsSDE com os dados gravados na base.
			EndIf
		EndIf	
	EndIf	
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da rotina                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aRotina	:= aClone(aSavaRotina)
N := nSavN
SetKey(VK_F4 ,bSavKeyF4)
SetKey(VK_F5 ,bSavKeyF5)
SetKey(VK_F6 ,bSavKeyF6)
SetKey(VK_F7 ,bSavKeyF7)
SetKey(VK_F8 ,bSavKeyF8)
SetKey(VK_F10,bSavKeyF10)
SetKey(VK_F11,bSavKeyF11)
RestArea(aArea)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³NfeCarCC ³ Autor ³ Wagner Mobile Costa    ³ Data ³21.10.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Carrega as definicoes de rateio externo                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA103                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function NfeCarCC(aCols, aHeader, cItem, lPrimeiro, oGetDad)

Local lCusto		:= .T.
Local nPosPerc		:= aScan(aHeader,{|x| AllTrim(x[2]) == "DE_PERC" } )
Local nPosItem		:= aScan(aHeader,{|x| AllTrim(x[2]) == "DE_ITEM" } )
Local nPosCC		:= aScan(aHeader,{|x| AllTrim(x[2]) == "DE_CC"} )
Local nPosConta	:= aScan(aHeader,{|x| AllTrim(x[2]) == "DE_CONTA"} )
Local nHeader     := 0 

If lPrimeiro    
   //-- Se ja foi informado algum rateio, limpar o aCols
	If aCols[Len(aCols)][nPosPerc] <> 0
   	aCols := {}                   
		Aadd(aCols, Array(Len(aHeader) + 1))	
		For nHeader := 1 To Len(aHeader)
			aCols[Len(aCols)][nHeader] := CriaVar("SDE",aHeader[nHeader][2])
		Next	               
   EndIf		
	cItem := Soma1(cItem)   	
	aCols[Len(aCols)][nPosItem]  := cItem	
	aCols[Len(aCols)][Len(aHeader)+1] := .F.	
Else                                 
	If aCols[Len(aCols)][nPosPerc] = 0
		nCols := Len(aCols)
		cItem := aCols[nCols][nPosItem]
	Else
		If Len(aCols) > 0
			cItem := aCols[Len(aCols)][nPosItem]
		Endif	
		Aadd(aCols, Array(Len(aHeader) + 1))
		cItem := Soma1(cItem)
	EndIf	
   
	For nHeader := 1 To Len(aHeader)
		aCols[Len(aCols)][nHeader] := CriaVar("SDE",aHeader[nHeader][2])
	Next

	aCols[Len(aCols)][nPosItem] := cItem

	If lCusto
		If ! Empty(CTJ->CTJ_CCD)
			aCols[Len(aCols)][nPosCc]	:= CTJ->CTJ_CCD
		Else
			aCols[Len(aCols)][nPosCc]	:= CTJ->CTJ_CCC
		Endif
	EndIf

	aCols[Len(aCols)][nPosPerc] := CTJ->CTJ_PERCEN
	aCols[Len(aCols)][Len(aHeader) + 1] := .F.
	
EndIf

Return .T.
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NfeRatLok ³ Autor ³ Eduardo Riera         ³ Data ³15.10.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Validacao da linhaok dos itens do rateio dos itens do documen³±±
±±³          ³to de entrada                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica se a linha esta valida                         ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo validar a linhaok do rateio dos³±±
±±³          ³itens do documento de entrada                                ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NfeRatLOk(oGetDad)

Local nPPerc    := aScan(aHeader,{|x| AllTrim(x[2]) == "DE_PERC"} )
Local nCC       := aScan(aHeader,{|x| AllTrim(x[2]) == "DE_CC"} )
Local lRetorno  := .T.       
Local nX        := 0

If !oGetDad:aCols[oGetDad:nAt][Len(oGetDad:aCols[oGetDad:nAt])]
	If oGetDad:aCols[oGetDad:nAt][nPPerc] == 0
		Help(2,"PERCEN",STR0098,STR0099) //"Percentual Inválido"###"Informe um percentual maior que zero"
		lRetorno := .F.
	EndIf	
    If lRetorno
		If Empty(oGetDad:aCols[oGetDad:nAt][nCC])
			Help(2,"SEMCUSTO",STR0100,STR0101) //"C. Custo Inválido"###"Informe um Centro de Custo"
			lRetorno := .F.
		EndIf
	EndIf
EndIf

If lRetorno
	nPercRat := 0
	nPercARat:= 0
	For nX	:= 1 To Len(oGetDad:aCols)
		If !oGetDad:aCols[nX][Len(oGetDad:aCols[nX])]
			//Validação de Centros de Custo iguais - por Daniel Matos - 13/05/2008
			If oGetDad:nAt <> nX .And. oGetDad:aCols[oGetDad:nAt][nCC] == oGetDad:aCols[nX][nCC]
				Help(2,"VALCUSTO",STR0110,STR0111) //"C. Custo já informado"###"Apenas Centros de Custo distintos podem ser informados."
				lRetorno := .F.
				Exit
			EndIf
			nPercRat += oGetDad:aCols[nX][nPPerc]
		EndIf

		//Validação de Centros de Custo bloqueados - por Daniel Matos - 13/05/2008
		If ValidCCBloq(oGetDad:aCols[nX][nCC])
			Help(2,"VALCUSTO",STR0112,STR0113) //"C. Custo bloqueado"###"Apenas Centros de Custo ativos podem ser informados."
			lRetorno := .F. 
			Exit
		EndIf
	Next
	nPercARat := 100 - nPercRat
	If Type("oPercRat")=="O"
		oPercRat:Refresh()
		oPercARat:Refresh()
	Endif
EndIf

Return(lRetorno)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³NfeRatLok ³ Autor ³ Eduardo Riera         ³ Data ³15.10.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Validacao da TudoOk dos itens do rateio dos itens do documen-³±±
±±³          ³to de entrada                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica se a todas as linhas estao validas             ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo validar a tudook do rateio dos ³±±
±±³          ³itens do documento de entrada                                ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Materiais                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function NfeRatTok(oGetDad)

Local nPPerc   := aScan(aHeader,{|x| AllTrim(x[2]) == "DE_PERC"} )
Local nTotal   := 0   
Local nX       := 0 
Local lRetorno := .T.

If NfeRatLOk(oGetDad)
	For nX	:= 1 To Len(oGetDad:aCols)
		If !oGetDad:aCols[nX][Len(oGetDad:aCols[nX])]
			nTotal += oGetDad:aCols[nX][nPPerc]
		EndIf
	Next
	
	If nTotal > 0 .And. nTotal <> 100
		Help(2,"TOTRAT",STR0102,STR0103) //"Erro no total do rateio"###"Total do rateio deve ser igual a 100%"
		lRetorno := .F.
	EndIf
EndIf

Return(lRetorno)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³fa050CodRa³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 21/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Analisa a tela digitada									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³fa050CodRat												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA050													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa050CodRat(cCodRateio,nRadio)

Local lRet	:= .T.

If nRadio == 2 .And. Empty(cCodRateio)
	lRet := .F.
EndIf                   

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³Fa050ValRa³ Autor ³ Pilar S. Albaladejo	³ Data ³ 15/05/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida Tela de Rateio - Financeiro                  		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³Fa050ValRat()												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA050													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function Fa050ValRat(nRadio,cCodRateio, oDlg1, cDebito, cCredito, nOpca)

Local aSaveArea := GetArea()
Local lRet := .T.

nOpca := 1

If nRadio == 1 .And. ! Empty(cCodRateio)
	nOpca := 0
EndIf

If lRet
	If nRadio == 2
		dbSelectArea("CTJ")
		dbSetOrder(1)
		If !dbSeek(xFilial("CTJ")+cCodRateio)
			Help(2,"FA050VALRAT",STR0138+AllTrim(cCodRateio)+STR0139,STR0140)	// "O código '" ### "' do Rateio Pré         Configurado de CC não foi encontrado." ### "Entre com um código válido."
			nOpca := 0
		EndIf
	EndIf
EndIF

If nOpca = 1 .And. oDlg1 # Nil
	oDlg1:End()
Endif

RestArea(aSaveArea)

Return lRet



Function FieldDicT(cCampo,nPosicao,cAlias)
Local nPos:= 0
Local cConteudo:= ''
Local aCpoT:={}
Local cValCTT:=Iif(cCampo=="CTT_CUSTO",".And.CCSupGetD(M->CTT_CUSTO)","")

//Dicionário HARDCODE para arquivos com Templates
AADD(aCpoT,{cCampo	,AllTrim("FMesmaChv('"+cAlias+"')"+cValCTT)})

nPos := Ascan(aCpoT,{|x| AllTrim(x[1]) == AllTrim(cCampo) } )

If nPos > 0
	cConteudo := aCpoT[nPos][nPosicao]
EndIf

Return( cConteudo )



Function FMesmaChv(cAlias)

Local cVar:="",cIndexKey:="",cCpoChave:="",cChave:=""
Local nCampo:=0
Local nxZ:=0,nxI:=0
Local nPos:=0
Local lRet:=.T.

dbSelectArea(cAlias)
cIndexKey := (cAlias)->(IndexKey())  	//  F4_FILIAL+F4_COD
aIndex := StrTokArr(cIndexKey,"+")  	//{"F4_FILIAL","F4_COD"}
cCpoChave := aIndex[2]  				// "F4_COD"

nCampo := GdFieldPos(cCpoChave)

If Type("M->"+cCpoChave)<>"U"
	cVar:="M->"+cCpoChave
	cChave:=&cVar
Else
	cChave:=GdFieldGet(cCpoChave,oGetDados:nAT)  	//"05"
EndIf

If !Empty(cChave)
	For nxI := 1 To Len(aCols)
		If aCols[nxI,nCampo] == cChave .And. nxI <> oGetDados:nAT .And. !aCols[nxI,Len(aHeader)+1]
			lRet:=.F.
		EndIf
	Next
EndIf
	
Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CriaAhead ³ Autor ³ Jorge C. P. Cury      ³ Data ³ 01.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aHeader                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CriaAHead(cAlias,cFora,aDetro)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias utilizado para o aheader                     ³±±
±±³          ³ ExpC2 = String com os campos que nao devem entrar          ³±±
±±³          ³ ExpA3 = Array com os campos fora do padrao que devem entrar³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//FieldInfo(cCampo) //Retorna informação de determinado campo
//FieldList(cAlias) //Retorna informação de terminada tabela
//FieldDic(cCampo,Posicao_array,Alias) // Retorna determinada propriedade do campo 
/*/

Function CriaAhead(cAlias,cFora,aDentro,cTipo)

Local __aHeadAuxi := {}
Local nxI		   := 0
Local aSaveArea   := GetArea()
Local aCampAlias  := FieldList(cAlias)
Local cCampo		:= ""
Default cAlias 	:= Alias()
Default cFora		:= ""
Default aDentro	:= {}
Default cTipo	:= "D"

For nxI := 1 To Len(aCampAlias)

	cCampo := aCampAlias[nxI][1]
	
	If !(cCampo $cFora) .And. FieldDic(cCampo,SD_FUSED,cAlias)

		dbSelectArea(cAlias)
		cIndexKey := (cAlias)->(IndexKey())
		aIndex := StrTokArr(cIndexKey,"+")
		cCpoChave := aIndex[2]	

		AADD(__aHeadAuxi,{FieldDic(cCampo,SD_FTITLE,cAlias),;
				FieldDic(cCampo,SD_FFIELD,cAlias),;
				Iif(Left(FieldDic(cCampo,SD_FPICTURE,cAlias),1)<>"F",FieldDic(cCampo,SD_FPICTURE,cAlias),&(FieldDic(cCampo,SD_FPICTURE,cAlias))),;
				FieldDic(cCampo,SD_FSIZE,cAlias),;
				FieldDic(cCampo,SD_FDECIMAL,cAlias),;
				Iif(cTipo=="T".And.cCpoChave==cCampo,FieldDicT(cCampo,2,cAlias),FieldFunction(FieldDic(cCampo,SD_FVALID,cAlias),VM_INSERT)),;
				"",;
				FieldDic(cCampo,SD_FTYPE,cAlias),;
				FieldDic(cCampo,SD_FCONPAD,cAlias),;              
				"",;
				FieldDic(cCampo,SD_FCOMBOBOX,cAlias),;    
				FieldDic(cCampo,SD_FINITPAD,cAlias),;
				.F.,;
				FieldDic(cCampo,SD_FVISUAL,cAlias),;
				FieldFunction(FieldDic(cCampo,SD_FWHEN,cAlias),VM_INSERT),;
				AClone(FieldDic(cCampo,SD_FTRIGGER,cAlias))})
	EndIf			
Next

For nxI := 1 To Len(aDentro)
	Aadd(__aHeadAuxi,aDentro[nxI])
Next

RestArea(aSaveArea)

Return(__aHeadAuxi)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CriaACols ³ Autor ³ Jorge C. P. Cury      ³ Data ³ 01.03.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta aCols                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CriaACols(cAlias,aHeader,lInclui,cChave,nIndice)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias utilizado para o aheader                     ³±±
±±³          ³ ExpC2 = aHeader utilizado para carga                       ³±±
±±³          ³ ExpL3 = Se inclui cria acols vazio senao carrega dados     ³±±
±±³          ³ ExpC4 = Chave para seek na tabela e loop                   ³±±
±±³          ³ ExpN5 = Indice para o loop                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CriaACols(cAlias,aHeader,lInclui,cChave,nIndice)

Local __aCols 	 := {}
Local nCont	  	 := 0
Local aSaveArea := GetArea()
Local nTamChave
Local cChavAuxi
Local nUsadoSDE	:= 0
Local nX       	:= 0

Default cAlias 	:= Alias()
Default lInclui	:= .T.
Default cChave 	:= &((cAlias)->(IndexKey()))
Default nIndice	:= (cAlias)->(IndexOrd())
nTamChave := Len(cChave)

If lInclui
	aadd(__acols,Array(Len(aHeader)+1))
	For nCont := 1 To Len(aHeader)
//		If (aHeader[nCont][08] <> "M" .And. aHeader[nCont][10] <> "V" )
		If ( aHeader[nCont][10] <> "V" )
			__aCols[Len(__aCols),nCont] := CriaVar(cAlias,aHeader[nCont][2],.T.)
		EndIf
	Next nCont
	__aCols[Len(__aCols),Len(aHeader)+1] := .F.
Else
	dbSelectArea(cAlias)
	dbSetOrder(nIndice)
 	If dbSeek(cChave)
 		cChavAuxi := Left(&((cAlias)->(IndexKey())),nTamChave)
		While !Eof() .And. cChavAuxi == cChave
			Aadd(__aCols,Array(Len(aHeader)+1))
			For nCont := 1 To Len(aHeader)
				If ( aHeader[nCont][10] <> "V" )
					__aCols[Len(__aCols),nCont] := (cAlias)->(FieldGet(FieldPos(aHeader[nCont][2])))
				EndIf
			Next nCont
			__aCols[Len(__aCols),Len(aHeader)+1] := .F.
			dbSelectArea(cAlias)
			dbSkip()
	 		cChavAuxi := Left(&((cAlias)->(IndexKey())),nTamChave)
		EndDo
	Else
        // Atribuir valores default pois nao encontrou o rateio
		aadd(__aCols,Array(Len(aHeader)+1))
		nUsadoSde := Len(aHeader)

		For nX := 1 To nUsadoSde
			Do Case
				Case Trim(aHeader[nX][2]) == "DE_ITEM"
					__aCols[1][nX] 	:= "001"
				Case Trim(aHeader[nX][2]) == "DE_PERC"
					__aCols[1][nX] 	:= 100
				Case Trim(aHeader[nX][2]) == "DE_CC"
					__aCols[1][nX] 	:= Space(Len(SDE->DE_CC))
			EndCase
		Next nX
		__aCols[Len(__aCols),Len(aHeader)+1] := .F.
	EndIf
EndIf

RestArea(aSaveArea)

Return(__aCols)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerCredCliºAutor  ³Raphael Zampieri    º Data ³  27/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se cliente possui credito ou nao                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VerCredCli(cCliente)
Local lRet := .T.

dbSelectArea("SA1")
dbSetOrder(1)

dbSeek(xFilial("SA1")+cCliente)

If (A1_CREDITO == "N")
	lRet := .F.
EndIf

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidCC   ºAutor  ³Raphael Zampieri    º Data ³  27/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o lançamento do centro de custo                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ValidCC()

Local lRetorno := .T.
Local aAreaAuxi := GetArea()
Local cReadVar  := ReadVar()

dbSelectArea("CTT")
dbSetOrder(1)
dbSeek(xFilial("CTT")+&cReadVar)

If !Eof()
	If CTT->CTT_Classe == "1"
		lRetorno := .F.
		Help(2,"CCSINT",STR0104,STR0105)
	EndIf
Else
	lRetorno := .F.
	Help(2,"NOCC",STR0106,STR0107)
EndIf

RestArea(aAreaAuxi)

Return(lRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ValidCCBloqºAutor  ³Daniel Matosº 		   Data ³  13/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida centro de custo bloqueado                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ cCC = Código do Centro de Custo               		      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Retorno³    Boolean = Se Centro de Custo está bloqueado ou não	      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                     
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function ValidCCBloq(cCC)

Local lRetorno  := .F.
Local aAreaAux  := CTT->(GetArea())
Local dDataRef  := dDataBase()  

dbSelectArea("CTT")
dbSetOrder(1)
dbSeek(xFilial("CTT")+cCC)

If !Eof()

	If CTT->CTT_BLOQ == "1"
		lRetorno := .T.
	   If !Empty(CTT->CTT_DTBLIN) .AND. !Empty(CTT->CTT_DTBLFI)
	      If CTT->CTT_DTBLIN <= dDataRef .AND. CTT->CTT_DTBLFI >= dDataRef
		     lRetorno := .T.
		  Else
  		     lRetorno := .F.
		  EndIf
	   Else
   		  lRetorno := .T.
       EndIf
    Else
    	lRetorno := .F.
	EndIf
EndIf

RestArea(aAreaAux)

Return(lRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VldPessoaTpºAutor  ³Daniel Matosº 		   Data ³  14/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida pessoa de acordo com o tipo                          º±±
±±º          ³(Cliente,Fornecedor,Vendedor)                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ cPessoa = Código da Pessoa                   		      ³±±
±±³          ³ cTipo   = Tipo da Pessoa                      		      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Retorno³    Boolean = Se Pessoa é válida ou não	                      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                     
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VldPessoaTp(cPessoa,cTipoPessoa,cTipo)

Local lRetorno  := .F.
Local aAreaAux  := SA1->(GetArea())   

If ((cTipo == "2").or.(cTipo == "4")) //Devolução
	Do Case
		Case cTipoPessoa == "C"
			cTipoPessoa := "F"
		Case cTipoPessoa == "F"
			cTipoPessoa := "C"
	End Case
EndIf

If AllTrim(cPessoa) <> ""
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+cPessoa)
	
	If !Eof()
		Do Case
			Case cTipoPessoa == "C" .AND. SA1->A1_CLIENTE == "S"
				lRetorno := .T.
			Case cTipoPessoa == "F" .AND. SA1->A1_FORNEC == "S"
				lRetorno := .T.
			Case cTipoPessoa == "V" .AND. SA1->A1_VEND == "S"		
				lRetorno := .T.
		End Case				
	EndIf
Else
	lRetorno := .T.
EndIf

If !lRetorno
	Do Case
		Case cTipoPessoa == "C"
			Help(2,"PESSOAINV",STR0067,STR0114) //"Pessoa inválida para operação."###"Informe uma pessoa que seja um cliente."
		Case cTipoPessoa == "F"			
			Help(2,"PESSOAINV",STR0067,STR0115)	//"Pessoa inválida para operação."###"Informe uma pessoa que seja um fornecedor."
		Case cTipoPessoa == "V"
			Help(2,"PESSOAINV",STR0067,STR0116) //"Pessoa inválida para operação."###"Informe uma pessoa que seja um vendedor."
	EndCase
EndIf

RestArea(aAreaAux)

Return(lRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VldEndereTpºAutor  ³Daniel Matosº 		   Data ³  15/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida endereço alternativo de acordo com o tipo            º±±
±±º          ³(Entrega,Cobranca)                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³ cPessoa = Código da Pessoa                   		      ³±±
±±³          ³ cTipo   = Tipo do Endereço                      		      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Retorno³    Boolean = Se Endereço é válido ou não	                  ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±                     
±±ºUso       ³ First                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VldEndereTp(cPessoa,cTipo)

Local lRetorno  := .F.
Local aAreaAux  := SA2->(GetArea())

If AllTrim(cPessoa) <> ""
	dbSelectArea("SA2")
	dbSetOrder(1)
	dbSeek(xFilial("SA2")+cPessoa+cTipo)
	
	If !Eof()
		Do Case
			Case cTipo == "1" .AND. SA2->A2_TIPO == "1"
				lRetorno := .T.
			Case cTipo == "2" .AND. SA2->A2_TIPO == "2"
				lRetorno := .T.
		End Case				
	EndIf
Else
	lRetorno := .T.
EndIf

If !lRetorno
	Do Case
		Case cTipo == "1"
			Help(2,"ENDEREINV",STR0067,STR0117) //"Pessoa inválida para operação."###"Informe uma pessoa com endereço de cobrança."
		Case cTipo == "2"
			Help(2,"ENDEREINV",STR0067,STR0118)	//"Pessoa inválida para operação."###"Informe uma pessoa com endereço de entrega."
	EndCase
EndIf

RestArea(aAreaAux)

Return(lRetorno)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³RetPosCpo ³ Autor ³ Daniel Matos          ³ Data ³ 29.05.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica Posição de campo na tela                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Posição do campo na tela                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RetPosCpo(cAlias,cCpo)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias utilizado para consulta ao dicionário        ³±±
±±³          ³ ExpC2 = Campo onde será verificado seu posicionamento      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
//FolderList(cAlias) //Retorna informação das abas da tabela
//FieldList(cAlias) //Retorna informação de terminada tabela
//FieldDic(cCampo,Posicao_array,Alias) // Retorna determinada propriedade do campo 
/*/

Function RetPosCpo(cAlias,cCpo)

Local aSaveArea    := GetArea()
Local aCampAlias   := FieldList(cAlias)
Local aFolderTot   := FolderList(cAlias)
Local aDicPos      := {}
Local aDicPosSort  := {}
Local cCampo	   := ""
Local nxI		   := 0
Local nxZ		   := 0
Local nL           := 0
Local nPos         := 0

Default cAlias 	   := Alias()

//Loop em todos os campos do alias
For nxI := 1 To Len(aCampAlias)

	//Campo corrente
	cCampo := aCampAlias[nxI][1]

	//Verifica em qual aba (folder)	o campo está contido
	If Len(aFolderTot) > 0
		For nxZ := 1 To Len(aFolderTot)
			//Somente para campos usados
			If FieldDic(cCampo,SD_FUSED,cAlias) .And. FieldDic(cCampo,SD_FFOLDER,cAlias) == nxZ
				nL++
				AADD(aDicPos,{cCampo,nxZ**Len(aCampAlias),nL})
				Exit
			EndIf	
		Next nxZ
	Else
		If FieldDic(cCampo,SD_FUSED,cAlias) 
			nL++
			AADD(aDicPos,{cCampo,1,nL})
		EndIf
	EndIf
		
Next nxI

If Len(aDicPos)>0
	//Ordena de acordo com o folder e com a ordem original do dicionário
	//aDicPosSort:=ASort(aDicPos,,,{|x,y| x[2]+x[3] < y[2]+y[3]})
	//por Daniel Matos - repeti o aSort pois o primeiro não sei pq motivo não está ordenando.
	//ao passar pelo segundo o array é ordenado.
	ASort(aDicPos,,,{|x,y| x[2]+x[3] < y[2]+y[3]})
	ASort(aDicPos,,,{|x,y| x[2]+x[3] < y[2]+y[3]})	
	//Retorna posição do campo no array
	nPos:=aScan(aDicPos,{|x| x[1] == cCpo})
EndIf

RestArea(aSaveArea)

Return(nPos)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   FSD9Grv    ³ Autor ³ Daniel Matos          ³ Data ³ 04.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava arquivo SD9                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FSD9Grv(cChavSD9)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = SERIE+DOCUMENTO                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FSD9Grv(cDocuSD9,cSeriSD9,cAlias)

Local cProxNSU:=""
Local cAli:=SubStr(cAlias,2,2)
Local cArqLck:="\SEMAFORO\M4A020TMP.001.LCK"
Local nTentativas:=0

While File(cArqLck) .And. nTentativas <= 50 
	nTentativas++	
	// Se apos 50 tentativas nao conseguir travar chave aborta sistema
	If nTentativas >= 50
		If MsgYesNo(STR0121)//"Número do NSU travado por outra rotina! Deseja tentar novamente?"
			nTentativas:=0
		Else
			MsgAlert(STR0122)//"Realizar o controle do NSU manualmente pela rotina de Controle de Docs."
			Return Nil
		EndIf
	EndIf
	Sleep(50)
EndDo

While !LockByName("SD9GRVTMP.001")
	Sleep(50)
EndDo

cProxNSU:=FProxSNU()

RecLock("SD9", .T.)
	Replace D9_FILIAL	With xFilial("SD9")
	Replace D9_DOC 		With cDocuSD9
	Replace D9_SERIE	With cSeriSD9
	Replace D9_DTUSO	With dDataBase
	Replace D9_HORA		With AllTrim(StrTran(SubStr(Time(),1,5),":",""))
	Replace D9_USUARIO	With AllTrim(cUsuario())
	Replace D9_NSU		With cProxNSU
MsUnlock()

RecLock(cAlias,.F.)
	Replace &(cAli+"_NSU") With cProxNSU
	Replace &(cAli+"_DTNSU") With dDataBase
	Replace &(cAli+"_HORNSU") With AllTrim(StrTran(SubStr(Time(),1,5),":",""))		
MsUnlock()

UnlockByName("SD9GRVTMP.001")

Return Nil



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   DlgNSUMot  ³ Autor ³ Daniel Matos          ³ Data ³ 04.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Tela de Motivo da não geração                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ DlgNSUMot(cChavSD9)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = SERIE+DOCUMENTO                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DlgNSUMot(cChavSD9)

Local oDlg
Local oWnd := GetMainWnd() 
Local nOpc := 0
Local cMot := Space(50)
Local nFec := 0
Local aAre := {}

dbSelectArea("SD9")
aAre:=GetArea()

While nFec == 0

	DEFINE MSDIALOG oDlg TITLE STR0119 From 001,001 To 115,355 Of oWnd PIXEL //"Motivo"
	
	    @ 05,05 TO 32, 175 Label STR0120 Of oDlg PIXEL //"Informe o motivo do cancelamento/exclusão"
		@ 12,10 MSGET cMot PIXEL SIZE 160,9
	    @ 38,140 BUTTON OemToAnsi(STR0017) SIZE 35 ,15 ACTION (nOpc:=1,Iif(AllTrim(cMot)<>"",nFec:=1,nFec:=0),oDlg:End()) OF oDlg PIXEL   //"Ok"
		
	ACTIVATE MSDIALOG oDlg

End

If nOpc==1
	dbSelectArea("SD9")
	dbSetOrder(2) //INDEX2 = IK#D9_FILIAL+D9_SERIE+D9_DOC+DTOS(D9_DTUSO)
	dbSeek(xFilial("SD9")+cChavSD9)	
	If (!Eof())				
		Reclock("SD9",.F.)
			D9_MOTIVO := cMot
		MsUnLock()
	EndIf	
EndIf

RestArea(aAre)

Return Nil



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   FProxSNU   ³ Autor ³ Daniel Matos          ³ Data ³ 05.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica próximo número da SNU                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FProxSNU()                                                 ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retotno   ³ Próximo número de SNU                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FProxSNU()

Local aAre:={}
Local cLastNSU:=""

dbSelectArea("SD9")
aAre:=GetArea()
dbSetOrder(3)
dbSeek(xFilial("SD9")+"ZZZZZZZZZZ",.T.)
dbSkip(-1)
cLastNSU := IIf(!Eof() .And. SD9->D9_FILIAL == xFilial("SD9"),Soma1(SD9->D9_NSU),"0000000001")

RestArea(aAre)
		
Return(cLastNSU)


Function FAtuStaSC5(aPedRec)

Local aAreSC5:= {}
Local aAreSC6:= {}
Local lFatPar:=.F.
Local lFatTot:=.F.
Local lNotFat:=.F.
Local cStatus:=""
Local nXi:=0

dbSelectArea("SC5")
aAreSC5:=GetArea()
dbSelectArea("SC6")
aAreSC6:=GetArea()

For nXi:=1 To Len(aPedRec)

	lFatPar:=.F.
	lFatTot:=.F.
	lNotFat:=.F.
	cStatus:=""

	dbSelectArea("SC6")
	dbSetOrder(1)
	dbSeek(xFilial("SC6")+aPedRec[nXi][1])
	While !Eof() .And.	SC6->C6_FILIAL == xFilial("SC6") .And. ;
						SC6->C6_NUM == aPedRec[nXi][1]
		
		If SC6->C6_QUANT > SC6->C6_QTDFAT .And. SC6->C6_QTDFAT > 0
			lFatPar:=.T.									
		ElseIf SC6->C6_QUANT == SC6->C6_QTDFAT
			lFatTot:=.T.
		ElseIf SC6->C6_QTDFAT == 0
			lNotFat:=.T.
		EndIf				
										
		dbSelectArea("SC6")								
		dbSkip()
	EndDo
	
	Do Case
		Case lFatPar
			cStatus:="6"
		Case lFatTot .And. !lFatPar .And. !lNotFat
			cStatus:="3"					
		Case lFatTot .And. (!lFatPar .Or. !lNotFat)
			cStatus:="6"
		Case !lFatPar .And. !lFatTot .And. lNotFat
			cStatus:="1"
	End Case
	
	dbSelectArea("SC5")
	dbSetOrder(1)
	If dbSeek(xFilial("SC5")+aPedRec[nXi][1])
		Reclock("SC5",.F.)
			SC5->C5_STATUS := cStatus
		MsUnlock()
	EndIf

Next nXi

RestArea(aAreSC5)
RestArea(aAreSC6)
		
Return Nil		


Function FExcSC9(cSerie,cDocumento)

Local aAreSC9:={}
Local aAreSC6:={}
Local aPedRec:={}

dbSelectArea("SC6")
aAreSC6:=GetArea()

dbSelectArea("SC9")
aAreSC9:=GetArea()
dbSetOrder(1)
dbSeek(xFilial("SC9")+cDocumento+cSerie)

While !Eof() .And.	SC9->C9_FILIAL == xFilial("SC9")	.And. ;
					SC9->C9_DOC == cDocumento 			.And. ;
					SC9->C9_SERIE == cSerie
					
		If Ascan(aPedRec,{ |x| Alltrim(x)==SC9->C9_PEDIDO}) == 0
			AADD(aPedRec,{SC9->C9_PEDIDO})
		EndIf						
									
		dbSelectArea("SC6")
		dbSetOrder(1)
		If dbSeek(xFilial("SC6")+SC9->C9_PEDIDO+SC9->C9_ITEM)
			RecLock("SC6",.F.)
				SC6->C6_QTDFAT -= SC9->C9_QUANT
			MsUnlock()								
		EndIf
		
		
		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4")+SC6->C6_TES)
		If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2(SC6->C6_CODPROD,SC6->C6_LOCAL,"",SC6->C6_LOTE,SC6->C6_DTVALID,SC6->C6_DTFABRI)
			RecLock("SB2",.F.)
			SB2->B2_SALPV += SC9->C9_QUANT
			MsUnlock()
		EndIf			
		
		dbSelectArea("SC9")
		RecLock("SC9",.F.)
			dbDelete()
		MsUnlock()

	dbSelectArea("SC9")
	dbSkip()

EndDo

RestArea(aAreSC9)
RestArea(aAreSC6)
	
Return(aPedRec)



Function FRetPict(cMascara)
***************************************************************************
* Retorna a picture de um campo baseado na mascara
* Serve para o CTT, SED e outros que tiverem mascara definida
* TODA FUNCAO DE PICTURE QUE FOR COLOCADA NO SMALLDIC.INI DEVE COMECAR COM "F"
* IMPLEMENTACAO FEITA NO SLIB100 NA CARGA DA VARIAVEL CPICTURE
***

Local nxI, cPicture := "@R "

For nxI := 1 To Len(AllTrim(cMascara))
	cPicture += Replicate("9",Val(Substr(cMascara,nxI,1))) + "."
Next

cPicture := Left(cPicture,Len(cPicture)-1)

Return cPicture



Function ValidCat()

Local lRetorno:=.T.
Local aAreaAuxi:=GetArea()
Local cReadVar:=ReadVar()

dbSelectArea("SED")
dbSetOrder(1)
dbSeek(xFilial("SED")+&cReadVar)

If !Eof()
	If SED->ED_Classe == "1"
		lRetorno := .F.
		Help(2,"CCSINT",STR0123,STR0124)
	EndIf
Else
	lRetorno := .F.
	Help(2,"NOCC",STR0125,STR0126)
EndIf

RestArea(aAreaAuxi)

Return(lRetorno)



Function FValPesAti(cPessoa)

Local lRetorno:=.T.
Local aAreaAuxi:=GetArea()
Local cReadVar:=Iif(cPessoa==Nil,ReadVar(),cPessoa)

dbSelectArea("SA1")
dbSetOrder(1)
dbSeek(xFilial("SA1")+&cReadVar)

If !Eof()
	If SA1->A1_ATIVO == "2"
		lRetorno := .F.
		Help(2,"PESATI",STR0127,STR0128)
	EndIf
EndIf

RestArea(aAreaAuxi)

Return(lRetorno)



Function FValProAti(cCodPro, lShowMsg)

Local lRetorno:=.T.
Local aAreaAuxi:=GetArea()
Local cReadVar:=Iif(cCodPro==Nil,ReadVar(),cCodPro)
Default lShowMsg   := .T.

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+Iif(cCodPro==Nil,&cReadVar,cReadVar))

If !Eof()
	If SB1->B1_ATIVO == "2"
		lRetorno := .F.
		If lShowMsg
			Help(2,"PROATI",STR0129,STR0130)
		EndIf
	EndIf
EndIf

RestArea(aAreaAuxi)

Return(lRetorno)



Function FValStaPdv(cNumPed,cCodPro)

Local lRetorno:=.T.
Local aAreAux:=GetArea()
Local aAreSC5:={}
Local aAreSC6:={}

dbSelectArea("SC5")
aAreSC5:=GetArea()

dbSelectArea("SC6")
aAreSC6:=GetArea()
dbSetOrder(1)
dbSeek(xFilial("SC6")+cNumPed)
If !Eof()

	If SC6->C6_CODPROD <> cCodPro
		lRetorno := .F.
		Help(2,"VALPDV",STR0131,STR0132)
	EndIf
    
	If lRetorno
		dbSelectArea("SC5")
		aAreSC5:=GetArea()
		dbSetOrder(1)
		dbSeek(xFilial("SC5")+cNumPed)
		
		If !Eof()
			If !SC5->C5_STATUS $ "1/6"
				lRetorno := .F.
				Help(2,"VALPDV",STR0133,STR0134)
			EndIf
		EndIf
	EndIf
Else
	lRetorno := .F.
	Help(2,"VALPDV",STR0135,STR0136)
EndIf

RestArea(aAreAux)
RestArea(aAreSC5)
RestArea(aAreSC6)

Return(lRetorno)



Function FLipCpo(cVar)
&cVar:=Space(Len(&cVar))
Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SMXFUN    ºAutor  ³Microsiga           º Data ³  07/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FVerRatIteºAutor  ³Fluvio              º Data ³  07/10/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se Item do Pedido possui Rateio.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function FVerRatIte(cNumPed,cCodCli,dEmissao,cItemPed)
Local cChaveSDE := ""
Local lRet      := .F.

dbSelectArea("SDE")
dbSetOrder(1)
cChaveSDE := xFilial("SDE")+cNumPed+"   "+cCodCli+"1"+DToS(dEmissao)+SubStr(cItemPed,2)
If dbSeek(cChaveSDE) // Verifica se existe rateio para o item
	lRet := .T.	
EndIf

Return lRet




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   FVerMovAli     ³ Autor ³ Daniel Matos      ³ Data ³ 09.06.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se existe algum conteúdo no(s) campo(s) da cChave ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FVerMovAli(cAlias,cChave)                                  ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retotno   ³ Boolean                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³Uso       ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FVerMovAli(cAlias,cChave)

Local aAreAli:={}
Local aChave:= StrTokArr(cChave,"+")
Local nxI:=0
Local lRet:=.T.

dbSelectArea(cAlias)
ProcRegua((cAlias)->(RecCount()))
aAreAli:=GetArea()
dbSeek(xFilial(cAlias))
While (!Eof() .And. lRet)
	IncProc("Verificando movimentação em: "+cAlias)
	For nxI:=1 To Len(aChave)
		If !Empty(AllTrim(&(aChave[nxI])))
			lRet:=.F.
			Exit
		EndIf
	Next nxI
	(cAlias)->(dbSkip())
EndDo

RestArea(aAreAli)

Return lRet


Function FManutAcel(cAlias,cDescTabe)
**************************************************************************************
* Lista de itens da tabela auxiliar de cadastro
****

Local aStruTRB  := TRBTPT->(dbStruct())
Local aArrayTrb := {Array(Len(aStruTRB)+1)}
Local nxI, nxZ
Local aCampos := {""}
Local aDentro := {}
Local aTabRel := {}
Local lRet    := .T.
Private oOk := LoadBitMap(GetResources(), "LBTIK")
Private oNo := LoadBitMap(GetResources(), "LBNO")
Inclui := .F.
Altera := .T.

If cAlias == "SE6"
	Private bRefresh := {|| .T. }
EndIf

//Inserido por Daniel Matos em 09/07/08
aTabRel:=FCarrSX9()
For nxZ:=1 To Len(aTabRel)
	If cAlias==aTabRel[nxZ][1] .And. cAlias <> aTabRel[nxZ][3]
		Processa({|| lRet:=FVerMovAli(aTabRel[nxZ][3],aTabRel[nxZ][5]),"Aguarde","Processando..."})
		If !lRet
			Aviso("Atenção","Já existe MOVIMENTAÇÃO! Acelerador de Implantação não pode ser usado!",{"OK"})
			Exit
		EndIf
	EndIf
Next nxZ

If lRet
	If X31CompStru((cAlias)->(dbStruct()),aStruTRB,.T.,.F.,cAlias)
		Help(2,"ERRSTRU","Estrutura da Tabela de Template difere da tabela do sistema","Entre em contato com o suporte ao produto e solicite uma nova tabela de Template")
		Return
	EndIf
	
	dbSelectArea("TRBTPT")
	dbGoTop()
	
	While !Eof()
	
		aArrayTrb[Len(aArrayTrb)][1] := .T.
		For nxI := 2 To FCount()
			aArrayTrb[Len(aArrayTrb)][nxI] := TRBTPT->(FieldGet(nxI))
		Next
		
	   dbSkip()
	
	   If !Eof()
	   	aadd(aArrayTrb,Array(Len(aStruTRB)))
	   EndIf
	EndDo
	
	For nxI := 1 To Len(aStruTRB)
		aadd(aCampos,FieldDIC(aStruTRB[nxI,1],SD_FTITLE,cAlias))
		aadd(aDentro,aStruTRB[nxI,1])
	Next
	
	aHeader := CriaAhead(cAlias,,,"T")
	If aCols == Nil .Or. !MsgYesNo(STR0141)	 //"Ja existe um padrão carregado em meória. Deseja recuperá-lo?"
		aCols := CriaACols("TRBTPT", aHeader, .F., "    ", TRBTPT->(IndexOrd()))
	EndIf	
	
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	DEFINE MSDIALOG oDlg2 From 0,0 To 030,098 TITLE "Template de "+cDescTabe OF GetMainWnd()
		
	oDlg:lMaximized := .F.	
	
	oGetDados := MsGetDados():New( 005,010,200,380,aHeader,4,,,,,,,,,,,,"FMesmaChv('"+cAlias+"')",)
	oGetDados:aCols := aCols
	
	DEFINE SBUTTON FROM 210,350 TYPE 1 ACTION oDlg2:End() ENABLE OF oDlg2
	
	ACTIVATE MSDIALOG oDlg2 CENTER

EndIf

Return lRet


Function FGrvAcel(cAlias,aHeader,aCols)
**************************************************************************************
* 
****

Local cChave   := TRBTPT->(IndexKey())
Local cNomeFil := IIf(Upper(Left(cAlias,1)) == "S",Substr(cAlias,2,2),Substr(cAlias,1,3))+"_FILIAL"
Local aStrSeek := StrTokArr(StrTran(cChave,cNomeFil+"+",""),"+")
Local cSeek, nxI, cStrSeek, nxJ, nxK
Local aPosCpo  := {}
Local lLimpa   := .F.
Local lCancel  := .F.
Local cIcoFile	:= "MDILOGO1"

For nxK := 1 To Len(aStrSeek)
	aadd(aPosCpo,Ascan(aHeader,{ |x| Alltrim(Upper(x[2])) == AllTrim(Upper(aStrSeek[nxK]))}))
Next

dbSelectArea(cAlias)
nCountReg := (cAlias)->(RecCount())

ProcRegua(nCountReg)

If nCountReg > 0

	DEFINE MSDIALOG oDlg1 FROM 10, 20 TO 17, 70.0 TITLE STR0141 OF GetMainWnd() //"Acelerador de Implantação - First"
	nLin := 5
	@ 1, 0.5 SAY "Já existem registros cadastrados na tabela. A operação deve:" OF oDlg1 SIZE 40, 20 
	@ 1, 20 ICON RESOURCE cIcoFile OF oDlg1
	@ 3, 15 BUTTON "Limpar Tabela"  OF oDlg1 SIZE 38, 12 ACTION ( lLimpa := .T., oDlg1:End() )
	@ 3, 25 BUTTON "Manter Dados"   OF oDlg1 SIZE 38, 12 ACTION ( oDlg1:End() )
	@ 3, 35 BUTTON "Cancelar"       OF oDlg1 SIZE 38, 12 ACTION ( lCancel := .T., oDlg1:End() ) CANCEL 
	ACTIVATE MSDIALOG oDlg1 CENTERED
	
   If lCancel
   	Return(.F.)
   EndIf
   
	If lLimpa
		dbSelectArea(cAlias)
		dbGoTop()
		While !Eof()
			IncProc(STR0143) //"Excluindo registros ..."
			RecLock(cAlias,.F.)
			dbDelete()
			MsUnLock()
			dbSkip()
		EndDo
	EndIf
EndIf

ProcRegua(Len(aCols))

For nxJ := 1 To Len(aCols)
   
   cSeek := ""
   For nxK := 1 To Len(aPosCpo)
   	cSeek += aCols[nxJ,aPosCpo[nxK]]
   Next

	IncProc(STR0144+cSeek) //"Gravando registro: "
   
   If !(aCols[nxJ,Len(aHeader)+1])
   
		dbSelectArea(cAlias)
		dbSetOrder(1)
		lGrava := IIf(!dbSeek(xFilial(cAlias)+cSeek),.T.,MsgYesNo(STR0145+cSeek+STR0146)) //"Existe um registro já gravado na tabela com a chave "###". Deseja sobrepor?"
	
	   If lGrava
	     	RecLock(cAlias,Eof())
	     	
	     	&(cNomeFil) := xFilial(cAlias)
	     	For nxI := 1 To Len(aHeader)
				If ( aHeader[nxI][10] != "V" )
		     		FieldPut(FieldPos(AllTrim(aHeader[nxI,2])),aCols[nxJ,nxI])
		     	EndIf	
	     	Next
	     	
	     	MsUnLock()
	   EndIf
   EndIf
Next

Return(.T.)




/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CCSupGetD ³ Autor ³ Daniel A. M. Moreira  ³ Data ³ 09.07.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera Codigo do Centro de Custo Superior                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CCSupGetD(cCodigo)                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cCod                                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Centro de Custo                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function CCSupGetD(cCodigo)

Local nTamCC	:= Len(CriaVar("CTT","CTT_CUSTO"))
Local cCod , nxZ, nxY, nPosSup

cCodigo := Alltrim(cCodigo)

For nxZ := 1 To Len(cCodigo)
	cCod  := padr(Substr(cCodigo,1,Len(cCodigo)-nxZ),nTamCC)
	If (nxY	:= aScan(aCols,{|x| x[1] == cCod})) > 0
		nPosSup := aScan(aHeader,{|x| AllTrim(x[2]) == "CTT_CCSUP"})
		aCols[oGetDados:nAT][nPosSup] := cCod
		Exit
	EndIf
Next

Return .T.


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FAtuSX1   ³ Autor ³ Daniel A. M. Moreira  ³ Data ³ 23.07.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza conteúdo das perguntas                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FAtuSX1(cPerg,cOrdem,cConteudo)                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nulo                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da pergunta a ser atualizada                ³±±
±±³          ³ ExpC2 = Ordem (sequencia) da pergunta a ser atualizada     ³±±
±±³          ³ ExpC3 = Conteúdo a ser atualizado                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function FAtuSX1(cPerg,cOrdem,cConteudo)

Local aAreSX1:={}

dbSelectArea("SX1")
aAreSX1:=GetArea()
dbSeek(cPerg+cOrdem)
RecLock("SX1",.F.)
SX1->X1_CNT01 := cConteudo
MsUnlock()

RestArea(aAreSX1)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ArqSemDir ºAutor  ³Fluvio              º Data ³  07/24/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina generica para tirar o path do caminho do arquivo e   º±±
±±º          ³retornar apenas o nome e extensao.                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ArqSemDir(cArquivo)
Local		cStr
Local 	i

cStr := AllTrim(cArquivo)
For i := Len(cStr) to 1 Step -1
	If Substr(cStr,i,1) == "\"
		cArquivo := Substr(cStr,i+1,Len(cStr)-i)
	   Exit
	EndIf 
	Loop
Next

Return(cArquivo)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³RenegMult ºAutor  ³Fluvio              º Data ³  08/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Renegociacao Multipla.                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RenegMult(cAliasLan)

Local lContinua	:= .T.
Private oDlg
Private oOk := LoadBitMap(GetResources(), "LBTIK")
Private oNo := LoadBitMap(GetResources(), "LBNO")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela de selecao da Pessoa.                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg FROM 70,1 TO 190,293 PIXEL TITLE OemToAnsi(STR0147)  //"Selecione a Pessoa"

@ 08, 005 SAY STR0148 of oDlg SIZE 20,20 PIXEL //"Pessoa: "
@ 08, 035 MSGET oCodPes VAR cCodPes F3 "SA1" Picture "@!" Valid !Vazio(cCodPes).And. VldNomePes(cCodPes,@cNomePes) SIZE 50, 10 ON CHANGE cNomCli:=Posicione("SA1",1,cCodPes,"A1_NOME") OF oDlg PIXEL HASBUTTON
@ 26 ,005 MSGET oNomePes VAR cNomePes SIZE 140,10 OF oDlg PIXEL FONT oBold When .F.
@ 45, 073 Button OemToAnsi(STR0149) SIZE 33, 11 OF oDlg PIXEL   Action(lContinua := .F.,oDlg:End()) Font oDlg:oFont // "Cancelar"
@ 45, 106 Button OemToAnsi(STR0150) SIZE 33, 11 OF oDlg PIXEL   Action(lContinua := .T.,oDlg:End()) Font oDlg:oFont // "OK"

ACTIVATE MSDIALOG oDlg CENTERED 

If lContinua
	aArqLan:=FBusLan(cAliasLan)
	If Len(aArqLan) == 0
		Aviso(STR0151,STR0152,{STR0153})//"ATENÇÃO"###"Não existem Lançamentos para Renegociação com o Código da Pessoa informado!"###"&Ok"
		Return
	Else
		LancReneg(cCodPes,cNomePes,aArqLan,cAliasLan)
	EndIf
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldNomePesºAutor  ³Fluvio              º Data ³  08/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o codigo da Pessoa e Retorna o Nome da Pessoa.       º±±
±±º          ³(Renegociacao)                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function VldNomePes(cCodPes,cNomePes)
Local lReturn 	:= .T.
Local aArea 	:= {}

If ! Empty( cCodPes )
	aArea := getArea()
	dbSelectArea("SA1")
	dbSeek(xFilial("SA1")+cCodPes)
	If !eof()
		cNomePes := A1_NOME
	Else
		Help(2,"NOPESSOA",STR0066) //"Pessoa não encontrada"
		lReturn := .F.
	EndIf
	restArea(aArea)
EndIf

Return( lReturn )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LancReneg ºAutor  ³Fluvio              º Data ³  08/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Tela Principal de selecao de Lancamentos. (Renegociacao)    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010 e SM1M020                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LancReneg(cCodPes,cNomePes,aArqLan,cAliasLan)
Local nValLanc		:= 0
Local nX				:= 0
Local nY				:= 0
Local lContinua	:= .F.
Local nValMerL	:= 0

DEFINE MSDIALOG oDlg FROM 0,0 TO 440,600 PIXEL TITLE STR0154 //"Lançamentos a Renegociar"

	@ 00,005 TO 18,296 LABEL '' OF oDlg PIXEL //Borda
	@ 05,010 SAY STR0155 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
	@ 05,050 SAY cCodPes+" - "+cNomePes of oDlg SIZE 200,30 PIXEL FONT oFont
	@ 20,005 TO 200,296 LABEL STR0156 OF oDlg PIXEL //"Marque os Lançamentos a serem renegociados"
	
	oListBox := TWBrowse():New(030,010,280,165,,{"",STR0157,STR0158,STR0159,STR0160,STR0161,STR0162,STR0163,STR0164},{5,30,30,30},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  //"Numero"###"Parcela"###"Tipo"###"Serie"###"Emissao"###"Vencimento"###"Valor"###"Saldo"	
	If Len(aArqLan) > 0
		oListBox:SetArray(aArqLan)
		oListBox:bLine := { || {If(aArqLan[oListBox:nAt,1],oOk,oNo),aArqLan[oListBox:nAT][2],aArqLan[oListBox:nAT][3],aArqLan[oListBox:nAT][4],aArqLan[oListBox:nAT][5],aArqLan[oListBox:nAT][6],aArqLan[oListBox:nAT][7],aArqLan[oListBox:nAT][8],aArqLan[oListBox:nAT][9]}}	
		oListBox:bLDblClick := { || {aArqLan[oListBox:nAt,1] := !aArqLan[oListBox:nAt,1],,,,,oListBox:Refresh()}}
		oListBox:bHeaderClick := { || { FRefrMark(),oListBox:Refresh() }}
		oListBox:bChange := { || { oDlg:Refresh()}}  
		oListBox:lAutoEdit := .T. 
		oListBox:Refresh()
	EndIf
	
	DEFINE SBUTTON FROM 205,235 TYPE 2 ACTION (lContinua := .F.,oDlg:End()) ENABLE OF oDlg
	DEFINE SBUTTON FROM 205,265 TYPE 1 ACTION (lContinua := .T.,oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTER

If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Totaliza o valor de todos os lancamentos                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nX := 1 To Len(aArqLan)
		If aArqLan[nX][1] == .T.
			nValLanc += aArqLan[nX][9] //Soma valor dos Lançamentos
			If (cAliasLan == "SE1")			
				nValMerL += aArqLan[nX][16] //Soma valor das Mercadorias			
				If nY == 0
				  nY := nX
				EndIf
				If aArqLan[nY][10] <> aArqLan[nX][10] //VEND1
				  lVenIgual	:= .F.  
				EndIf
				If aArqLan[nY][11] <> aArqLan[nX][11] //COMIS1
				  lComIgual	:= .F.
				EndIf	
				If aArqLan[nY][12] <> aArqLan[nX][12] //VEND2
				  lVenIgual	:= .F.  
				EndIf
				If aArqLan[nY][13] <> aArqLan[nX][13] //COMIS2
				  lComIgual	:= .F.
				EndIf	
				If aArqLan[nY][14] <> aArqLan[nX][14] //VEND3
				  lVenIgual	:= .F.  
				EndIf
				If aArqLan[nY][15] <> aArqLan[nX][15] //COMIS3
				  lComIgual	:= .F.
				EndIf									
			EndIf
		EndIf
	Next nX
	If nValLanc >0
		If (cAliasLan == "SE1") //Contas a Receber   
			If (lVenIgual) .And. (lComIgual)
				ParcelaRen(cCodPes,cNomePes,aArqLan,nValLanc,lRenMult,cAliasLan,nValMerL)
			ElseIf MsgYesNo(STR0188+STR0189) //"Os Lançamentos Financeiros selecionados possuem Vendedor e/ou Comissão divergentes. Prosseguindo com o "###"processo de Renegociação os valores de Vendedor e Comissão não serão transportados para os novos Lançamentos renegociados."
				nValMerL := 0
				ParcelaRen(cCodPes,cNomePes,aArqLan,nValLanc,lRenMult,cAliasLan,nValMerL)
			End      
		Elseif (cAliasLan == "SE2") //Contas a Pagar   
			ParcelaRen(cCodPes,cNomePes,aArqLan,nValLanc,lRenMult,cAliasLan,0)
		EndIf
	Else
		Aviso(STR0151,STR0165,{STR0153}) //"Atenção"###"A soma dos valores dos Lançamentos a serem renegociados deve ser maior que zero."###"&OK"
	EndIf
EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ParcelaRenºAutor  ³Fluvio              º Data ³  08/04/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta a tela e gera as parcelas da renegociacao.(Renegocia.)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010 e SM1M020                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ParcelaRen(cCodPes,cNomePes,aArqLan,nValLanc,lRenMult,cAliasLan,nValMerL)

Local oCateg, oCondi
Local cCateg		:= Criavar("SED","ED_CODCAT")
Local cCondi		:= Criavar("SE6","E6_CODCND")
Local cNumRen		:= ""
Local nDesc			:= 0
Local nJuros		:= 0
Local nValPag		:= 0
Local nAbat			:= 0
Local cDescri		:= Space(30)
Local oList
Local oNatu
Local oCond
Local nOpcao
Local cPrefLan	:= SubStr(cAliasLan,2,2)

Local cVEND1	:= ""
Local nCOMIS1	:= 0
Local cVEND2	:= ""
Local nCOMIS2	:= 0
Local cVEND3	:= ""
Local nCOMIS3	:= 0
Local nX		:= 0


PRIVATE aTemp	    := {{"","","",CTOD("  /  /  "),0,""}}
PRIVATE bDoRefresh
PRIVATE cMoedaCor	:= "1"
PRIVATE dDataPag		:= dDataBase()

nValPag := nValLanc
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Tela de geracao dos titulos                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg FROM 0,0 TO 440,600 PIXEL TITLE STR0166 //"Geração dos Titulos"
	
	@ 00,005 TO 18,296 LABEL '' OF oDlg PIXEL //Borda
	@ 05,010 SAY STR0155 of oDlg SIZE 150,30 PIXEL FONT oBold //"PESSOA:"
	@ 05,050 SAY cCodPes+" - "+cNomePes of oDlg SIZE 200,30 PIXEL FONT oFont
	@ 20,005 TO 200,296 LABEL STR0167 OF oDlg PIXEL //"Dados da geracao dos Titulos"
	
	@ 028 ,010 SAY STR0168 Of oDlg PIXEL SIZE 48 ,9 //"Data"
	@ 028 ,050 MSGET dDataPag Picture "@D" Valid If( dDataPag > CTOD("01/01/80") .and. dDataPag <= dDataBase() , .T., Eval( { || HELP(2,"DATPAG","Data de Pagamento inválida: "+DTOC(dDataPag),"Data de Pagamento não pode ser superior a database."), .F. } ) ) Of oDlg HASBUTTON PIXEL SIZE 50,9
	@ 042 ,010 SAY STR0169 Of oDlg PIXEL SIZE 54 ,9 COLOR CLR_HBLUE //"Categoria"
	If (cAliasLan == "SE1")//Contas a Receber
		@ 042 ,050 MSGET oCateg VAR cCateg  PICTURE "@!" F3 "EDS" Valid Vazio(cCateg) .Or. (ExistCpo("SED",cCateg) .And. SMVldCat(cCateg,"1")) OF oDlg HASBUTTON PIXEL SIZE 75 ,9
	ElseIf (cAliasLan == "SE2")//Contas a Pagar
		@ 042 ,050 MSGET oCateg VAR cCateg  PICTURE "@!" F3 "EDE" Valid Vazio(cCateg) .Or. (ExistCpo("SED",cCateg) .And. SMVldCat(cCateg,"2")) OF oDlg HASBUTTON PIXEL SIZE 75 ,9
	EndIf			
	@ 056 ,010 SAY STR0170 Of oDlg PIXEL SIZE 40,9 //"VALOR"
	@ 056 ,050 MSGET nValLanc Picture "@E 999,999,999,999.99" When .F. OF oDlg HASBUTTON PIXEL SIZE 75,9
	@ 070 ,010 SAY STR0171 Of oDlg PIXEL SIZE 40,9 //"Desconto"
	@ 070 ,050 MSGET nDesc Picture "@E 999,999,999,999.99" Valid If (Positivo(nDesc) .And. nDesc <= nValLanc .And. AtuValMov(nValPag,nDesc,nAbat,nJuros,@nValLanc), .T., Eval( { || HELP(2,"DESCONTO","O valor do desconto está incorreto.","O desconto deverá ser menor ou igual ao valor do Título."), .F. }) ) OF oDlg HASBUTTON PIXEL SIZE 75,9
	@ 084 ,010 SAY STR0172 Of oDlg PIXEL SIZE 40,9 //"Acréscimo"
	@ 084 ,050 MSGET nJuros Picture "@E 999,999,999,999.99" Valid If (Positivo(nJuros) .And. nJuros <= nValLanc .And. AtuValMov(nValPag,nDesc,nAbat,nJuros,@nValLanc), .T., Eval( { || HELP(2,"ACRESCIMO","O valor do acréscimo está incorreto.","O acréscimo deverá ser menor ou igual ao valor do Título."), .F. }) ) OF oDlg HASBUTTON PIXEL SIZE 75,9
	@ 098 ,010 SAY STR0173 Of oDlg PIXEL SIZE 40,9 //"Abatimento"
	@ 098 ,050 MSGET nAbat Picture "@E 999,999,999,999.99" Valid If (Positivo(nAbat) .And. nAbat <= nValLanc .And. AtuValMov(nValPag,nDesc,nAbat,nJuros,@nValLanc), .T., Eval( { || HELP(2,"ABATIMENTO","O valor do abatimento está incorreto.","O abatimento deverá ser menor ou igual ao valor do Título."), .F. }) ) OF oDlg HASBUTTON PIXEL SIZE 75,9
	@ 112 ,010 SAY STR0174 Of oDlg PIXEL SIZE 48,9 //"Descricao"
	@ 112 ,050 MSGET cDescri Picture "@!" SIZE 100, 9 OF oDlg PIXEL hasbutton
	@ 126 ,010 SAY STR0175 Of oDlg PIXEL SIZE 48,9 COLOR CLR_HBLUE //"Condicao"
	@ 126 ,050 MSGET oCondi VAR cCondi PICTURE "@!" F3 "SE6" Valid Eval(bDoRefresh) OF oDlg HASBUTTON PIXEL SIZE 75 ,9	

	oList := TWBrowse():New( 140, 010, 280, 055,,{STR0176,STR0177,STR0178,STR0179,STR0180,STR0181},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, )  //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"###"Descricao"
	oList:SetArray(aTemp)
	oList:bLDblClick := {||EditDuplRe(oList,aTemp,.F./*lVisual*/)}
	oList:bLine := {|| A030Line(oList,aTemp) }
	oList:lAutoEdit	:= .T.//!lVisual
 	bDoRefresh	:= {||  M010Dupl(nValLanc,Val(cMoedaCor),dDataPag,cCondi,@aTemp,oList,@oCondi,cCateg,@cNumRen,cDescri,cAliasLan,cPrefLan,nValMerL)}

   If lRenMult
		@ 205, 206 Button OemToAnsi(STR0182) SIZE 29, 13 OF oDlg PIXEL  Action(nOpcao := 1,oDlg:End()) Font oDlg:oFont // "Voltar"
	EndIf
	@ 205, 236 Button OemToAnsi(STR0149) SIZE 29, 13 OF oDlg PIXEL   Action(nOpcao := 2,oDlg:End()) Font oDlg:oFont // "Cancelar"
	@ 205, 266 Button OemToAnsi(STR0150) SIZE 29, 13 OF oDlg PIXEL   Action(If(LanRenTOk({ cCateg, cCondi},),(oDlg:End(),nOpcao := 3),(nOpcao := 2))) Font oDlg:oFont // "OK"	

ACTIVATE MSDIALOG oDlg CENTER

Do Case
	Case nOpcao == 1 
		LancReneg(cCodPes,cNomePes,aArqLan,cAliasLan)
	Case nOpcao == 3
		If (cAliasLan == "SE1") //Contas a Receber
			If (lVenIgual) .And. (lComIgual)
				For nX := 1 To Len(aArqLan)
					If aArqLan[nX][1] == .T.
						cVEND1 := aArqLan[nX][10]
						nCOMIS1 := aArqLan[nX][11]
						cVEND2 := aArqLan[nX][12]
						nCOMIS2 := aArqLan[nX][13]
						cVEND3 := aArqLan[nX][14]
						nCOMIS3 := aArqLan[nX][15]
						Exit
					EndIf
				Next nX	
			EndIf
		EndIf 
	GravaReneg(cCodPes,aArqLan,aTemp,cNumRen,cCateg,cAliasLan,cPrefLan,lRenMult,cVEND1,nCOMIS1,cVEND2,nCOMIS2,cVEND3,nCOMIS3)
EndCase

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FRefrMark ºAutor  ³Fluvio              º Data ³  08/12/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca e desmarca os itens da lista. (Renegociacao)          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010 e SM1M020                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FRefrMark()
Local nxI

For nxI := 1 To Len(aArqLan)
   aArqLan[nxI,1] := !aArqLan[nxI,1]
Next

Return(aArqLan)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FBusLan   ºAutor  ³Fluvio              º Data ³  08/01/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para buscar os Lancamentos em aberto. (Renegociacao) º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010 e SM1M020                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FBusLan(cAliasLan)

Local aAreAtu	:=GetArea()
Local aAreSE1	:={}
Local aRetLan	:={}
Local cPrefLan	:= SubStr(cAliasLan,2,2)
Local nSldAbat	:= 0

dbSelectArea(cAliasLan)
aAreSE1:=GetArea()
dbSetOrder(2)
dbSeek(xFilial(cAliasLan)+cCodPes)
//	aTotal[nPos,NPOSIPI,nValor]  += (cAlias1)->&(cPref1+"_VALIPI")
While !Eof() .And. (cAliasLan)->&(cPrefLan+"_FILIAL") == xFilial(cAliasLan) .And. ;
				   (cAliasLan)->&(cPrefLan+"_PESSOA") == cCodPes

	//Valida para nao considerar tipos especiais
	If ValTpEsp((cAliasLan)->&(cPrefLan+"_TIPO"), .T.)
		dbSelectArea(cAliasLan)
		dbSkip()
		Loop
	EndIf

	If (cAliasLan)->&(cPrefLan+"_STATUS")  <> "1" .And. (cAliasLan)->&(cPrefLan+"_SALDO") > 0 //nao pega baixado

		//Busca valor do titulo de abatimento de tiver
		nSldAbat:= SumAbatFin( (cAliasLan)->&(cPrefLan+"_NUM"), (cAliasLan)->&(cPrefLan+"_PARCELA"), Val((cAliasLan)->&(cPrefLan+"_MOEDA")), "S",, cAliasLan, "->"+cPrefLan)
      
      If (cAliasLan == "SE1")//Contas a Receber
			AADD(aRetLan,{	.T.,;
							(cAliasLan)->&(cPrefLan+"_NUM"),;
							(cAliasLan)->&(cPrefLan+"_PARCELA"),;
							(cAliasLan)->&(cPrefLan+"_TIPO"),;
							(cAliasLan)->&(cPrefLan+"_SERIE"),;
							(cAliasLan)->&(cPrefLan+"_EMISSAO"),;
							(cAliasLan)->&(cPrefLan+"_VENCTO"),;
							(cAliasLan)->&(cPrefLan+"_VALOR"),;
							(cAliasLan)->&(cPrefLan+"_SALDO")-nSldAbat,;
							(cAliasLan)->&(cPrefLan+"_VEND1"),;
							(cAliasLan)->&(cPrefLan+"_COMIS1"),;
							(cAliasLan)->&(cPrefLan+"_VEND2"),;
							(cAliasLan)->&(cPrefLan+"_COMIS2"),;
							(cAliasLan)->&(cPrefLan+"_VEND3"),;
							(cAliasLan)->&(cPrefLan+"_COMIS3"),;
							(cAliasLan)->&(cPrefLan+"_VALMERC")})
		ElseIf (cAliasLan == "SE2")//Contas a Pagar
			AADD(aRetLan,{	.T.,;
							(cAliasLan)->&(cPrefLan+"_NUM"),;
							(cAliasLan)->&(cPrefLan+"_PARCELA"),;
							(cAliasLan)->&(cPrefLan+"_TIPO"),;
							(cAliasLan)->&(cPrefLan+"_SERIE"),;
							(cAliasLan)->&(cPrefLan+"_EMISSAO"),;
							(cAliasLan)->&(cPrefLan+"_VENCTO"),;
							(cAliasLan)->&(cPrefLan+"_VALOR"),;
							(cAliasLan)->&(cPrefLan+"_SALDO")-nSldAbat})		
		EndIf
		
	EndIf    

	dbSelectArea(cAliasLan)
	dbSkip()
EndDo

RestArea(aAreAtu)
RestArea(aAreSE1)

Return(aRetLan)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³M010Dupl  ³ Rev   ³Fluvio                 ³ Data ³  08/04/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder financeiro                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Valor Base das duplicatas                             ³±±
±±³          ³ExpN2: Moeda em que se encontra a Duplicata                  ³±±
±±³          ³ExpD3: Data a ser considerada para o calculo das duplicatas  ³±±
±±³          ³ExpC4: Condicao de pagamento para tratamento das duplicatas  ³±±
±±³          ³ExpA5: Array com as duplicatas a serem demonstradas          ³±±
±±³          ³ExpO6: Objeto do ListBox da lista de duplicata               ³±±
±±³          ³ExpO7: Objeto do Get da Condicao de Pagamento                ³±±
±±³          ³ExpO8: Categoria Financeira                                  ³±±
±±³          ³ExpO9: Numero do Lancamento Financeiro renegociado           ³±±
±±³          ³ExpOA: Descricao da Pessoa                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro. (Renegociacao)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³SM1M010 e SM1M020                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M010Dupl(nBaseDup,nMoeda,dConvert,cCondicao,aRet,oList,oCondi,cCateg,cNumRen,cDescri,cAliasLan,cPrefLan,nValMerL)

Local aVenc		:= {}
Local a103Cnd2	:= {}
Local nX		:= 0
Local nValor	:= 0
Local nTotDup	:= 0
Local cParcela	:= ""
Local cSerRen	:= "REN"

Local nValorMerc:= 0 // Valor das mercadorias do movimento que gerou o Titulo no Lançamento E1_VALMERC
Local nTotMerc	:= 0 // Valor das mercadorias do movimento que gerou o Titulo no Lançamento E1_VALMERC 
Local aVencMerc	:= {} // Array para ratear o Valor das Mercadorias pela condição

DEFAULT cCateg := ''

If Len(cCateg)==0
	cCodCat:=Criavar(cAliasLan,&(cPrefLan+"_CODCAT"))//POR DANIEL
EndIf

cNumRen	:= Iif(cAliasLan == "SE1",Soma1( GetMV("MV_PRXPGR")),Soma1( GetMV("MV_PRXRER")))

If !Empty(cCondicao) .And. nBaseDup> 0 //Seleicona lancamentos que podem ser renegociados
	nValor	:=	xMoeda(nBaseDup,1,nMoeda,dConvert)
	aVenc		:=	Condicao(nValor,cCondicao,0,dConvert,0)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Tratamento do Valor das mercadorias para geração de comissao do título renegociado.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (cAliasLan == "SE1") //Contas a Receber
		nValorMerc	:=	xMoeda(nValMerL,1,nMoeda,dConvert) // Valor das mercadorias do movimento que gerou o Titulo no Lançamento E1_VALMERC 
		aVencMerc	:=	Condicao(nValorMerc,cCondicao,0,dConvert,0)
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se condicao de pagamento é valida          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVenc)==0
		aVenc:={{Ctod("  /  /  "),0}}
	EndIf
	If Len(aVencMerc)==0
		aVencMerc	:={{Ctod("  /  /  "),0}}
	EndIf	
	
	cParcela:= IIF(Len(aVenc)>1,"01","  ")
	aRet := {}
	For nX := 1 To Len(aVenc)
		If nX == Len(aVenc)
			If (cAliasLan == "SE1") //Contas a Receber
				aADD(aRet,{cNumRen,cSerRen,cParcela,aVenc[nX][1],NoRound(nValor-nTotDup,2),cDescri,NoRound(nValorMerc-nTotMerc,2)})
			Else
				aADD(aRet,{cNumRen,cSerRen,cParcela,aVenc[nX][1],NoRound(nValor-nTotDup,2),cDescri})
			EndIf
		Else
			If (cAliasLan == "SE1") //Contas a Receber
				aADD(aRet,{cNumRen,cSerRen,cParcela,aVenc[nX][1],aVenc[nX][2],cDescri,aVencMerc[nX][2]})
				nTotMerc += aVencMerc[nx][2]
			Else
				aADD(aRet,{cNumRen,cSerRen,cParcela,aVenc[nX][1],aVenc[nX][2],cDescri})
			EndIf
			nTotDup += aVenc[nx][2]
		EndIf
		cParcela := IIF(cParcela=="  ","01",SmParcela(cParcela))
	Next nX
Else
	If (cAliasLan == "SE1") //Contas a Receber
		aRet := {{"      ","   "," ",CTOD("  /  /  "),0,"",0}}
	Else
		aRet := {{"      ","   "," ",CTOD("  /  /  "),0,""}}
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl	:= aClone(aRet)
oCondi:Refresh()
oList:SetArray(aRet)
oList:bLine := {|| A030Line(oList,aRet) }
oList:Refresh()

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GravaRenegºAutor  ³Fluvio              º Data ³  08/05/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza a gravacao da renegociacao. (Renegociacao)          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010 e SM1M020                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GravaReneg(cCodPes,aArqLan,aTemp,cNumRen,cCateg,cAliasLan,cPrefLan,lRenMult,cVEND1,nCOMIS1,cVEND2,nCOMIS2,cVEND3,nCOMIS3)
Local nX			:= 0
Local lGravou		:= .F.
Local nVlrOrig		:= 0
Local nVlrReneg		:= 0
Local nXRCont		:= 0
Local nXO			:= 0 // Para o for do lancamento original
Local nXR			:= 0 // Para o for do lancamento renegociado
Local nValor		:= 0

	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+cCodPes))
	For nx := 1 to Len(aTemp)
		If aTemp[nx][5] > 0  
			dbSelectArea(cAliasLan)
			RecLock(cAliasLan,.T.)
			(cAliasLan)->&(cPrefLan+"_FILIAL")	:= xFilial(cAliasLan)
			(cAliasLan)->&(cPrefLan+"_SERIE")	:= aTemp[nx][2]	//SERIE
			(cAliasLan)->&(cPrefLan+"_NUM")		:= aTemp[nx][1]	//DOC
			(cAliasLan)->&(cPrefLan+"_CODCAT")	:= cCateg
			(cAliasLan)->&(cPrefLan+"_EMISSAO")	:= dDataBase()		//EMISSAO
			(cAliasLan)->&(cPrefLan+"_PESSOA")	:= cCodPes			//PESSOA
			(cAliasLan)->&(cPrefLan+"_NOME")	:= SA1->A1_NOME
			(cAliasLan)->&(cPrefLan+"_MOEDA")	:= cMoedaCor
			(cAliasLan)->&(cPrefLan+"_PARCELA")	:= aTemp[nx][3]	//PARCELA
			(cAliasLan)->&(cPrefLan+"_VENCTO")	:= aTemp[nx][4]	//VENCIMENTO
			(cAliasLan)->&(cPrefLan+"_VENCREA")	:= DataValida(aTemp[nx][4], POSICIONE("SA1",1,cCodPes,"A1_VENCIM"))
			(cAliasLan)->&(cPrefLan+"_VALOR")	:= aTemp[nx][5]	//SALDO
			(cAliasLan)->&(cPrefLan+"_SALDO")	:= aTemp[nx][5]
			If !Empty(aTemp[nx][6])
				(cAliasLan)->&(cPrefLan+"_DESCRI")	:= aTemp[nx][6]
			Else
				(cAliasLan)->&(cPrefLan+"_DESCRI")	:= STR0183			//"LANCAMENTO RENEGOCIADO"
			EndIf
			(cAliasLan)->&(cPrefLan+"_TIPO")	:= "8"
			(cAliasLan)->&(cPrefLan+"_ORIGEM")	:= FunName()//"SM1M010"
			(cAliasLan)->&(cPrefLan+"_DTDIGIT")	:= dDataBase()
			(cAliasLan)->&(cPrefLan+"_FILORIG")	:= cFilAnt
			(cAliasLan)->&(cPrefLan+"_FLUXO")	:= "1" //"Sim"
			(cAliasLan)->&(cPrefLan+"_CNAB")	:= "2" //"Nao"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava dados da comissao do lancamento financeiro.            ³ 
			//³ Grava dados do valor da mercadoria do lancamento financeiro. ³ 
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (cAliasLan == "SE1") //Contas a Receber
				If !Empty(cVEND1) ; (cAliasLan)->&(cPrefLan+"_VEND1") := cVEND1 ; Endif
				If (nCOMIS1 > 0) ; (cAliasLan)->&(cPrefLan+"_COMIS1") := nCOMIS1 ; Endif
				If !Empty(cVEND2) ; (cAliasLan)->&(cPrefLan+"_VEND2") := cVEND2 ; Endif 
				If (nCOMIS2 > 0) ; (cAliasLan)->&(cPrefLan+"_COMIS2") := nCOMIS2 ; Endif
				If !Empty(cVEND3) ; (cAliasLan)->&(cPrefLan+"_VEND3") := cVEND3 ; Endif
				If (nCOMIS3 > 0) ; (cAliasLan)->&(cPrefLan+"_COMIS3") := nCOMIS3 ; Endif
				If (aTemp[nx][7] > 0) ; (cAliasLan)->&(cPrefLan+"_VALMERC")	:= aTemp[nx][7] ; Endif
			EndIf
//		  	If FindFunction("FWGetProduct") .And. FWGetProduct() == "RM" 
//			  	If (cAliasLan)->&(cPrefLan+"_PARCELA == "01" .Or. (cAliasLan)->&(cPrefLan+"_PARCELA=="  "
//				    (cAliasLan)->&(cPrefLan+"_VALIRRF := MaFisRet(,"NF_VALIRR")			
//				Endif      
//			EndIf
//			If cPaisLoc != "BRA"
//				(cAliasLan)->&(cPrefLan+"_VLCRUZ		:= xMoeda((cAliasLan)->&(cPrefLan+"_VALOR,Val((cAliasLan)->&(cPrefLan+"_MOEDA),1,(cAliasLan)->&(cPrefLan+"_EMISSAO,,IIf(SF2->F2_TXMOEDA>0,SF2->F2_TXMOEDA,0))
//			EndIf
//			If IsRateio(aColsSDE,aHeadSDE)
//				(cAliasLan)->&(cPrefLan+"_RATEIO	   := "S"
//			EndIf
			lGravou	:= .T.
			MsUnlock()
		EndIf
	Next nx

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava o numero do Lancamento atualizado                      ³
	//³ Utilize sempre GetMv para posicionar o SX6. N"o use SEEK !!! ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGravou
		dbSelectArea( "SX6" )
		Iif(cAliasLan == "SE1",Soma1( GetMV("MV_PRXPGR")),Soma1( GetMV("MV_PRXRER")))//GetMv( "MV_PRXPGR" )
		// Garante que o numero do Lancamento seja sempre superior ao numero anterior
		If SX6->X6_CONTEUD < cNumRen
			RecLock( "SX6",.F. )
			SX6->X6_CONTEUD := cNumRen
			msUnlock()
		Endif
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o SE1.                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lGravou
		For nx := 1 to Len(aArqLan)
			If aArqLan[nX][1] == .T.
				dbSelectArea(cAliasLan)
				dbSetOrder(1)
				If dbSeek(xFilial(cAliasLan)+aArqLan[nx][2]+aArqLan[nx][3]+aArqLan[nx][4]+cCodPes+aArqLan[nx][5])
					RecLock(cAliasLan,.F.)
					(cAliasLan)->&(cPrefLan+"_SALDO")	:= 0
					(cAliasLan)->&(cPrefLan+"_STATUS	")	:= "4" // Numero de status criado para renegociação  If((cAliasLan)->&(cPrefLan+"_SALDO")>0," ","1")
					MsUnlock()

					//Baixa o Titulo de Abatimento do Titulo
					SumAbatFin( (cAliasLan)->&(cPrefLan+"_NUM"), (cAliasLan)->&(cPrefLan+"_PARCELA"), Val((cAliasLan)->&(cPrefLan+"_MOEDA")), "S",, cAliasLan, "->"+cPrefLan, "BA")
	
				EndIf
	
			EndIf
		Next nx
	EndIf	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava transacao na tabela SEZ.                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If lGravou
		nXRCont	:= 1
		For nXO := 1 to Len(aArqLan)
			If aArqLan[nXO][1] == .T.
			   nVlrOrig := aArqLan[nXO][9] //Valor original
				For nXR	:= nXRCont to Len(aTemp)
				   If nVlrReneg == 0
						nVlrReneg := aTemp[nXR][5]	 //Valor rateado
					EndIf
					nXRCont := nXR
					If nVlrOrig < nVlrReneg
						nValor		:= nVlrOrig
						nVlrReneg	-= nVlrOrig
					   nVlrOrig		:= 0
					   GravaSEZ(nXO,nXR,nValor,cCodPes,aArqLan,aTemp)
					   Exit
					ElseIf nVlrOrig > nVlrReneg
						nValor		:= nVlrReneg
						nVlrOrig		-= nVlrReneg
						nVlrReneg	:= 0
						GravaSEZ(nXO,nXR,nValor,cCodPes,aArqLan,aTemp)
					ElseIf nVlrOrig == nVlrReneg
						nValor		:= nVlrOrig
						nVlrReneg	:= 0
					   nVlrOrig		:= 0
					   GravaSEZ(nXO,nXR,nValor,cCodPes,aArqLan,aTemp)
						++nXRCont
						Exit
					EndIf
				Next nXR
			EndIf
		Next nXO		
	EndIf	
	
Return



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava transacao na tabela SEZ.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Static Function GravaSEZ(nXO,nXR,nValor,cCodPes,aArqLan,aTemp)
	RecLock("SEZ",.T.)
	EZ_FILIAL	:= xFilial("SEZ")
	EZ_CHORIG	:= xFilial("SEZ")+aArqLan[nXO][2]+aArqLan[nXO][3]+aArqLan[nXO][4]+cCodPes+aArqLan[nXO][5]
	EZ_VALOR		:= nValor
	EZ_CHDEST	:= xFilial("SEZ")+aTemp[nXR][1]+aTemp[nXR][3]+"8"+cCodPes+aTemp[nXR][2]
	If FunName() == "SM1M010"
		EZ_TIPOLAN	:= "R"
	ElseIf FunName() == "SM1M020"
		EZ_TIPOLAN	:= "P"
	EndIf
	msUnlock()
Return .T.



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ExcReabSEZºAutor  ³Fluvio              º Data ³  08/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Exclui o lancamento renegociado e reabre os lancamentos de  º±±
±±º          ³origem. (Renegociacao)                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010 e SM1M020                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ExcReabSEZ(cFilSEZ,cNumSEZ,cParcSEZ,cPessSEZ,cAliasLan)
              
Local nValOrig		:= 0
Local cPrefLan		:= SubStr(cAliasLan,2,2)
Local cTipoLan		:= ""
Local cCHORIG       := ""
Local nSldAbat		:= 0
Local aArea         := GetArea()

If FunName() == "SM1M010"
	cTipoLan	:= "R"
ElseIf FunName() == "SM1M020"
	cTipoLan	:= "P"
EndIf

DbSelectArea("SEZ")
dbSetOrder(2)
If dbSeek(xFilial("SEZ")+cTipoLan+cFilSEZ+cNumSEZ)
	cCHORIG := SEZ->EZ_CHORIG
	While !SEZ->(EOF()) .And. SEZ->EZ_FILIAL == xFilial("SEZ")
		IF cNumSEZ+cPessSEZ == Substr(SEZ->EZ_CHDEST,3,6)+Substr(SEZ->EZ_CHDEST,12,6)
		//	MsgAlert("OPA, achei a parcela " + Substr(SEZ->EZ_CHDEST,9,2))
			dbSelectArea(cAliasLan)	
			dbSetOrder(1)
			If DbSeek(Trim(SEZ->EZ_CHORIG))
				If nValOrig <> 0 .And. (cAliasLan)->&(cPrefLan+"_PARCELA") == cParcOrig 
				   	nValOrig += SEZ->EZ_VALOR
			 	Else
			 		nValOrig := SEZ->EZ_VALOR
			 		cParcOrig := Substr(SEZ->EZ_CHORIG,9,2)
				EndIf
		
				//Estorna o Titulo de Abatimento do Titulo
				nSldAbat:= 	SumAbatFin( (cAliasLan)->&(cPrefLan+"_NUM"), (cAliasLan)->&(cPrefLan+"_PARCELA"), Val((cAliasLan)->&(cPrefLan+"_MOEDA")), "V",, cAliasLan, "->"+cPrefLan, "ES")
	
				dbSelectArea(cAliasLan)	
				RecLock(cAliasLan,.F.)
				(cAliasLan)->&(cPrefLan+"_SALDO")	:= nValOrig + nSldAbat
				(cAliasLan)->&(cPrefLan+"_STATUS")	:= If((cAliasLan)->&(cPrefLan+"_SALDO")>0," ","1")
				MsUnlock()
	
				If (cAliasLan)->(DbSeek(Trim(SEZ->EZ_CHDEST)))
					RecLock(cAliasLan,.F.,.T.)
					dbDelete()
					MsUnlock()
				EndIf
			EndIf
			RecLock("SEZ",.F.,.T.)
			dbDelete()
			MsUnlock()
		EndIF
		SEZ->(dbSkip())
		
		If cCHORIG <> SEZ->EZ_CHORIG
			nValOrig := 0
			cCHORIG  := SEZ->EZ_CHORIG
		EndIf
	EndDo
EndIf

RestArea( aArea )
Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³LanRenTOk ºAutor  ³Fluvio              º Data ³  08/13/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Consiste os campos obrigatorios da tela de renegociacao     º±±
±±º          ³dos titulos. (Renegociacao)                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM1M010 e SM1M020                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function LanRenTOk(aArrayChk)
Local nx
Local lRet := .T.

For nx := 1 to Len(aArrayChk)
	If Empty(aArrayChk[nx])
		Help(2,"LanRenTOk",STR0184,STR0185)  //"Um ou alguns campos obrigatorios nao foram preenchidos."###"Verifique os campos obrigatorios."
		lRet := .F.
		Exit
	EndIf
Next

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FilBrowse ³ Autor ³Eduardo Riera          ³ Data ³18.05.99  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de tratamento de filtragem para MBrowse              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias : Alias do Arquivo da MBrowse                        ³±±
±±³          ³aQuery : [1] Nome do Arquivo Fisico                         ³±±
±±³          ³         [2] Ordem Correspondente ao Sindex                 ³±±
±±³          ³cFiltro: Expressao de Filtro para IndRegua                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Observacao³Ver Utilizacao no Mata130                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FilBrowse(cAlias,aQuery,cFiltro,lShowProc)

Local cArqTmp	:= ""
Local nIndex	:= 0
Local nScan		:= 0
Local nOrdem   := 0
Local cKey		:= ""
Local nCntFor	:= 0

dbSelectArea(cAlias)
If Empty(IndexKey())
	dbSetOrder(1)
EndIf
If ( IndexOrd() != 0 )
	cKey	:= &(IndexKey())
EndIf

If ( !Empty(cFiltro) )

	dbSelectArea(cAlias)
	nOrdem := IndexOrd()

	nScan := aScan(aQuery,{|x| x[2] == nOrdem })

	#IFNDEF TOP
		If ( nScan==0 )
	#ELSE
		If ( Len(dbFilter()) == 0 )
	#ENDIF
		cArqTmp := CriaTrab(,.F.)
	 	#IFNDEF TOP
	 		IndRegua( cAlias , cArqTmp , IndexKey() , NIL , cFiltro , OemToAnsi(STR0002) , lShowProc )		//"Selecionando Registros..."
	 		nIndex := RetIndex(cAlias)
	 	#ELSE
			
			Set Filter To &cFiltro    
			
			nIndex := IndexOrd()-1
	 	#ENDIF
		aadd(aQuery,{ cArqTmp , nOrdem })
	 	#IFNDEF TOP
	 		dbSetIndex(aQuery[Len(aQuery)][1]+OrdBagExt())
	 		For nCntFor := 1 To (Len(aQuery)-1)
	 			dbSetIndex(aQuery[nCntFor][1]+OrdBagExt())
	  		Next nCntFor
			dbGotop()
	 	#ENDIF
	Else

		#IFNDEF TOP
			nIndex := RetIndex(cAlias)
			dbSetIndex(aQuery[nScan][1]+OrdBagExt())
			For nCntFor := 1 To (Len(aQuery))
				If ( nCntFor != nScan )
					dbSetIndex(aQuery[nCntFor][1]+OrdBagExt())
				EndIf
			Next nCntFor
		#ELSE
			nIndex := IndexOrd()-1
		#ENDIF

	EndIf
	dbSetOrder(nIndex+1)
	If ( Len(aQuery) > 0 )
		dbSeek(cKey,.T.)
	EndIf

EndIf

Return(nIndex)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FisGetEnd ³ Autor ³Rafael O de Almeida    ³ Data ³01.10.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a estrutura do endereco passado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA:  [1] Endereco                                         ³±±
±±³          ³       [2] Numero -  Tipo(N)                                ³±±
±±³          ³       [3] Numero -  Tipo(C)                                ³±±
±±³          ³       [4] Complemento                                      ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Texto do Endereco                                    ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FisGetEnd(cEndereco)

Local	nVirgula		:= 0
Local	cNumero		   	:= ""
Local	nNumero 		:= 0
Local	cEnderec		:= ""
Local	cComplemen		:= ""

Default cEndereco 		:= ""

nVirgula	:= At(",",AllTrim(cEndereco))
        
If nVirgula > 0 .Or. !Empty(cEndereco) 
	cEnderec	:= SubStr(AllTrim(cEndereco),1,nVirgula-1)//Rua para retorno.
	
	cEndereco	:= SubStr(AllTrim(cEndereco),nVirgula+1,Len(AllTrim(cEndereco)))	
	nVirgula	:= At(",",AllTrim(cEndereco))       
	If nVirgula > 0//Para endereços com complemento.
		cNumero		:= SubStr(AllTrim(cEndereco),1,nVirgula-1)//Numero para retorno. Tipo(C) 
		nNumero		:= Val(cNumero)//Numero para retorno. Tipo(N)
				
		cEndereco	:= SubStr(AllTrim(cEndereco),nVirgula+1,Len(AllTrim(cEndereco)))	
		nVirgula	:= At(",",AllTrim(cEndereco))
		cComplemen	:= SubStr(AllTrim(cEndereco),nVirgula+1,Len(AllTrim(cEndereco)))//Complemento para retorno.
	Else//Para endereços sem complemento.
		cNumero		:= SubStr(AllTrim(cEndereco),1,Len(AllTrim(cEndereco)))//Numero para retorno. Tipo(C) 
		nNumero		:= Val(cNumero)//Numero para retorno. Tipo(N)
	EndIf
	
Else        
	cEnderec := cEndereco// Retorna o mesmo endereço caso a variavel não possua virgula ou esteja vazia.
EndIf	                  

Return({cEnderec,nNumero,cNumero,cComplemen})

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³FisGetTel ³ Autor ³Eduardo Riera          ³ Data ³26.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna a estrutura do telefone passado                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA:  ExpN[1] Codigo do Pais                               ³±±
±±³          ³       ExpN[2] Codigo de Area                               ³±±
±±³          ³       ExpN[3] Telefone                                     ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Texto do Telefone                                    ³±±
±±³          ³ExpC2: Codigo de area                                       ³±±
±±³          ³ExpC3: Codigo do Pais                                       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FisGetTel(cTelefone,cArea,cPais)

Local nX      := 0
Local cAux    := ""
Local cNumero := ""
Local lFone   := .T.
Local lArea   := .F.
Local lPais   := .F.

DEFAULT cArea := ""
DEFAULT cPais := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifico o que deve ser extraido do numero do telefone        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lArea := Empty(cArea)
lPais := Empty(cPais) .And. lArea
cTelefone := AllTrim(cTelefone)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Obtenho o codigo de pais/area e telefone do Telefone          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := Len(cTelefone) To 1 Step -1
	cAux := SubStr(cTelefone,nX,1)
	If cAux >= "0" .And. cAux <= "9"
		Do Case
		Case lFone
			cNumero := cAux + cNumero
		Case lArea
			cArea := cAux + cArea
		Case lPais
			cPais := cAux + cPais
		EndCase
	Else
		Do Case
		Case lFone
			If Len(cNumero) > 5
				lFone := .F.
			EndIf
		Case lArea
			If !Empty(cArea)
				lArea := .F.
			EndIf
		EndCase
	EndIf
Next nX

Return({Val(cPais),Val(cArea),Val(cNumero)})

Function ParamSave(cLoad,aParametros,cBloq)

local nx

Local cWrite := cBloq+"Arquivo de configuração - Parambox Protheus "+CRLF
Local cBarra := If(issrvunix(), "/", "\")

For nx := 1 to Len(aParametros)
	Do Case
		Case ValType(&("MV_PAR"+AllTrim(STRZERO(nx,2,0)))) == "C"
			cWrite += "C"+&("MV_PAR"+AllTrim(STRZERO(nx,2,0)))+CRLF
		Case ValType(&("MV_PAR"+AllTrim(STRZERO(nx,2,0)))) == "N"
			cWrite += "N"+Str(&("MV_PAR"+AllTrim(STRZERO(nx,2,0))))+CRLF
		Case ValType(&("MV_PAR"+AllTrim(STRZERO(nx,2,0)))) == "L"
			cWrite += "L"+If(&("MV_PAR"+AllTrim(STRZERO(nx,2,0))),"T","F")+CRLF
		Case ValType(&("MV_PAR"+AllTrim(STRZERO(nx,2,0)))) == "D"
			cWrite += "D"+DTOC(&("MV_PAR"+AllTrim(STRZERO(nx,2,0))))+CRLF
		OtherWise
			cWrite += "X"+CRLF
	EndCase
Next

MemoWrit(cBarra + "PROFILE" + cBarra +Alltrim(cLoad)+".PRB",cWrite)

Return



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IntToHora ³ Autor ³ Eduardo Riera         ³ Data ³ 28.10.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte Inteiro em Horas                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpC1: String no Formato "HH:MM"                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1: Numero de Horas                                     ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function IntToHora(nHora,nDigitos)

Local nHoras    := 0 
Local nMinutos  := 0 
Local cHora     := ""             
Local lNegativo := .F.

lNegativo := ( nHora < 0 ) 

nHora     := ABS( nHora ) 

nHoras    := Int(nHora)
nMinutos  := (nHora-nHoras)*60
											
nDigitos := If( ValType( nDigitos )=="N", nDigitos, 2 ) - If( lNegativo, 1, 0 ) 

If nHoras > 99                                                           
	cHora := If( lNegativo, "-", "" ) + StrZero( nHoras, 3 )+":"+StrZero( nMinutos, 2 )
Else
	cHora := If( lNegativo, "-", "" ) + StrZero( nHoras, nDigitos )+":"+StrZero( nMinutos, 2 )
Endif

Return(cHora)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³SubtHoras ³ Autor ³ Eduardo Riera         ³ Data ³ 28.10.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o Numero de Horas entre dois tempos.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1: Numero de Horas entre duas datas                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpD1: Data Inicial                                        ³±±
±±³          ³ ExpH1: Hora Inicial                                        ³±±
±±³          ³ ExpD2: Data Final                                          ³±±
±±³          ³ ExpH2: Hora Final                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SubtHoras(dDataIni,cHoraIni,dDataFim,cHoraFim)

Local nDias := dDataFim - dDataIni
Local nHoras:= HoraToInt(cHoraFim)-HoraToInt(cHoraIni)

Return(nHoras+(nDias*24))

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³HoraToInt ³ Autor ³ Eduardo Riera         ³ Data ³ 28.10.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte Horas em Inteiro.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpN1: Inteiro                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: String no Formato "HH:MM"                           ³±±
±±³          ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function HoraToInt(cHora,nDigitos)

Local nHoras   
Local nMinutos                            
Local nExtDigit 

nExtDigit := If( ValType( nDigitos ) == "N", nDigitos - 2, 0 ) 
					
nHoras    := Val(SubStr(cHora,1,2 + nExtDigit ))
nMinutos  := Val(SubStr(cHora,4 + nExtDigit,2))/60

Return(nHoras+nMinutos)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FsDateConv³ Autor ³Eduardo Riera          ³ Data ³20.10.2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao de conversao de data para string em varios formatos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1: String                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpD1: Alias do arquivo temporario                          ³±±
±±³          ³ExpC2: Formato onde:                                        ³±±
±±³          ³       DD = Dia                                             ³±±
±±³          ³       MM = Mes                                             ³±±
±±³          ³       YYYY ou YY = Ano                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FsDateConv(dData,cMasc)

Local cDia    := ""
Local cMes    := ""
Local cAno    := ""
Local cData   := Dtos(dData)
Local cResult := ""
Local cAux    := ""

DEFAULT cMasc := "DDMMYYYY"

cDia := SubStr(cData,7,2)
cMes := SubStr(cData,5,2)
cAno := SubStr(cData,1,4)

While !Empty(cMasc)
	cAux := SubStr(cMasc,1,2)
	Do Case
		Case cAux == "DD"
			cResult += cDia
		Case cAux == "MM"
			cResult += cMes
		Case cAux == "YY"
			If SubStr(cMasc,1,4) == "YYYY"
				cResult += cAno
				cMasc := SubStr(cMasc,3)
			Else
				cResult += SubStr(cAno,3)
			EndIf			
	EndCase
	cMasc := SubStr(cMasc,3)
EndDo
Return(cResult)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DelCharºAutor  ³Rafael Almeida      º Data ³  08/08/08      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retira caracteres especificos de uma variavel caracter      º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±³Parametros³ExpC1: Variavel caracter                                    ³±±
±±³          ³ExpA2: Array com caracteres que serão retirados 			  ³±±
±±³                                                                       ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/      
Function DelChar(cVarStr,aChrDel)

Local nXi := 0           

If (ValType(cVarStr) <> 'C') .Or. (ValType(aChrDel) <> 'A')
	MsgStop("ERRO AO USAR A FUNÇÃO DELCHAR(). VERIFIQUE OS PARAMETROS!")
EndIf

For nXi := 1 To Len(aChrDel)
	cVarStr := StrTran(cVarStr,aChrDel[nXi])
Next

Return(cVarStr)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EditDuplReºAutor  ³Fluvio              º Data ³  09/09/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Permite a edicao dos valores das duplicatas de renegociacao.º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SMXFUN                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function EditDuplRe(oList,aTemp,lVisual)
Local dVenctoAnt	:= aTemp[oList:nAT][4]
Local dVencto		:= dVenctoAnt

If ! lVisual
	If oList:nColPos == 4
		MaFisEditCell(@dVencto,oList,'',4,'VldDuplRen(1)')
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta o array utilizado na geracao das duplicatas    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDupl	:= aClone(aTemp)
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldDuplRen ³ Autor ³ Fluvio               ³ Data ³ 09/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os dados digitados pelo usuario na Duplicata         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SMXFUN                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldDuplRen(nCpo)
Local lRet	:= .T.

If nCpo == 1 .And. M->CELL < dDataPag
	lRet := .F.
EndIf

Return lRet          
                      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPROGRAMA: RETLOCAL()	AUTOR:	ADALTON MARTINS GOMES º Data ³  16/09/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³verifica a obrigatoriedade de informar o armazem como CQ ou º±±
±±º          ³sugere o armazem como "CQ" quando no cadastro do produto    º±±
±±º          ³a opção sugerir controle de qualidade for marcada e         º±±
±±º          ³retorna o armazem correto.                                  º±±
±±º          ³                                                            º±±
±±³Parametros³nExp01 = 1=verifica sugestão;2=ver. obrigatoriedade          ³±±
±±³          ³cCodPro = Codigo do produto a ser verificado                  ³±±
±±³          ³cTexto = Texto do armazem digitado pelo usuario              ³±±
±±º          ³                                                            º±±
±±ºRetorno   ³Valor do Armazem                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function RETLOCAL(nExp01,cCodPro,cTexto)  
local RetLocal:=""
local _area:=getarea()

                      
dbselectarea("SB1")
dbSetOrder(1)
dbseek(xFilial()+cCodPro,.t.)
if nExp01=1
	RetLocal:=IIF(SB1->B1_CQ!="2","CQ",SB1->B1_LOCAL)//sugestão	
else 
	RetLocal:=IIF(SB1->B1_CQ!="2",IIF(SB1->B1_CQ=="3","CQ",cTexto),cTexto)//obrigatoriedade
	IF RetLocal!=cTexto
		Alert(STR0186+chr(13)+chr(10)+STR0187)
	EndIf
endif
restarea(_area)
return(RetLocal)       
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPROGRAMA: RETVERIF()	AUTOR:	ADALTON MARTINS GOMES º Data ³  16/09/08  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³verifica se em um processo de saída de produto o usuario    º±±
±±º          ³está tentando realizar com o armazem "CQ". Caso for esta    º±±
±±º          ³a opção, o sistema não permite e exibe uma mensagem de      º±±
±±º          ³erro para o usuario.                                        º±±
±±º          ³                                                            º±±
±±³Parametros³cCodLocal =  Codigo do Armazem a ser verificado             ³±±
±±³          ³           											      ³±±
±±ºRetorno   ³Valor do Armazem                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                
Function RETVERIF(cCodLocal)  
local RetLocal:= IIF(cCodLocal=="CQ","",cCodLocal)       
if cCodLocal=="CQ"
	Alert(STR0186+chr(13)+chr(10)+STR0187)
endif
Return(RetLocal)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³VldObrigat³ Autor ³ Rafael Almeida        ³ Data ³ 10/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se os campos obrigatórios foram preenchidos.      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ VldObrigat(ExpC1)					                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

*/
Function VldObrigat(cAlias)
/***************************
*
*
***/
Local aAreaOld	:= GetArea()
Local cCampo	:= ''
Local lCmpObrig	:= .F.
Local lRetorno	:= .T.     
Local nXi		:= 1    

dbSelectArea(cAlias)
For nXi := 1 To FCount()        
	cCampo		:= FieldName(nXi)
	lCmpObrig	:= FieldDic(cCampo,SD_FREQUIRED,cAlias)
	cCampo		:= 'M->'+cCampo
	If lCmpObrig .And. Empty(&cCampo)
		lRetorno := .F.
		Aviso("Atenção","Existem campos obrigatórios em branco!",{'Ok'})
		Exit
	EndIf

Next

RestArea(aAreaOld)
                                 
Return (lRetorno)




/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³RetPessoa | Autor ³ Eduardo Motta 		³ Data ³08/08/2000³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o tipo da pessoa de acordo com o tamanho do cCgcCpf³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ ExpL1 := RetPessoa(cCgcCpf)                             	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCgcCpf - Codigo do CGC ou CPF                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function RetPessoa(cCgcCpf)
Local cRetPes := " "
If Left(cCgcCPF,2) =='  '
	Return ' '
EndIf
if Len(Trim(cCgcCpf)) >= 14
	cRetPes := "J"
else
	cRetPes := "F"
endif
Return cRetPes



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFunction  ³aFISFILL  ºAutor  ³Andreia dos Santos  º Data ³  05/04/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Encaixa conteudo no espaco especificado.                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function aFISFill(cConteudo,nTam)

cConteudo	:=	If(cConteudo==NIL,"",cConteudo)
If Len(cConteudo)>nTam
	cRetorno	:=	Substr(cConteudo,1,nTam)
Else
	cRetorno	:=	cConteudo+Space(nTam-Len(cConteudo))
Endif

Return (cRetorno)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Num2Chr  	   ³Autor ³ Daniel A.M.Moreira  ³ Data ³ 26/08/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Converte numerico para formato binario                      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FIRST                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Num2Chr(nValor,nTam,nDec)

Local nInteiro
LOCAL nDecimal
LOCAL cInteiro
LOCAL cDecimal
LOCAL cValor

nDec	:=	If(nDec==NIL,2,nDec)

nInteiro	:=	Int(nValor)
nDecimal	:=	Abs(nValor-nInteiro)

cInteiro	:=	StrZero(nInteiro,IIF(Len(AllTrim(Str(nInteiro))) <= nTam-nDec, nTam-nDec, nTam ))
cDecimal	:=	StrZero(nDecimal*(10^nDec),nDec)

cValor	:=	cInteiro+cDecimal

Return (cValor)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AModNot      ³Autor ³ Andreia dos Santos  ³ Data ³ 05/04/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna codigo do modelo da nota fiscal  de acordo com o    ³±±
±±³          ³Convenio 31/99.                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AModNot(cEspecie)
	
Local cCodigo:="01" // Default Nota Fiscal ou Nota Fiscal Fatura
	
Do Case
	Case Alltrim(cEspecie)=="CA"		
		cCodigo:="10" // Conh.Aereo
	Case Alltrim(cEspecie)=="CTA" 	
		cCodigo:="09" // Conh.Transp.Aquaviario
	Case Alltrim(cEspecie)=="CTF" 	
		cCodigo:="11" // Conh.Transp.Ferroviario
	Case Alltrim(cEspecie)=="CTR" 	
		cCodigo:="08" // Conh.Transp.Rodoviario
	Case Alltrim(cEspecie)=="NFCEE" 
		cCodigo:="06" // Conta de Energia Eletrica
	Case Alltrim(cEspecie)=="NFE" 	
		cCodigo:="01" // NF Entrada
	Case Alltrim(cEspecie)=="NFPS" 	
		cCodigo:="  " // NF Prestacao de Servico  
	Case Alltrim(cEspecie)=="NFS" 	
		cCodigo:="  " // NF Servico 
	Case Alltrim(cEspecie)=="NFST" 	
		cCodigo:="07" // NF Servico de Transporte
	Case Alltrim(cEspecie)=="NFSC" 	
		cCodigo:="21" // NF Servico de Comunicacao
	Case Alltrim(cEspecie)=="NTSC" 	
		cCodigo:="21" // NF Servico de Comunicacao
	Case Alltrim(cEspecie)=="NTST" 	
		cCodigo:="22" // NF Servico de Telecomunicacoes
	Case Alltrim(cEspecie)=="NFCF" 	
		cCodigo:="02" // NF de venda a Consumidor Final
	Case Alltrim(cEspecie)=="NFP" 	
		cCodigo:="04" // NF de Produtor
	Case Alltrim(cEspecie)=="RMD" 	
		cCodigo:="18" // Resumo Movimento Diario		
	Case Alltrim(cEspecie)=="CTM" 	
		cCodigo:="26" // Conh.Transp.Multimodal
	Case Alltrim(cEspecie)=="CF" 	
		cCodigo:="02" // Cupon Fiscal gerado pelo SIGALOJA
	Case Alltrim(cEspecie)=="RPS" 
		cCodigo:="  " // Recibo Provisorio de Servicos - Nota Fiscal Eletronica de Sao Paulo 			
	Case Alltrim(cEspecie)=="SPED" 	
		cCodigo:="55" // Nota fiscal eletronica do SEFAZ.
	Case Alltrim(cEspecie)=="NFFA" 	
		cCodigo:="29" // Nota fiscal de fornecimento de agua
	Case Alltrim(cEspecie)=="NFCFG" 	
		cCodigo:="28" // Nota fiscal/conta de fornecimento de gas
EndCase
	
Return (cCodigo)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ARETDIG	³Autor  ³Andreia dos Santos     ³ Data ³05/04/01  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna um valor numerico formatado.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1: Valor formatado                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Valor a ser Formatado                                ³±±
±±³          ³ExpC2: Inscricao Estadual                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ARETDIG(cValor,lInscr,cEstado)
Local cRet 	:= ""
Local nX	:=0

For nX := 1 To Len(cValor)
	If IsDigit(Substr(cValor,nX,1)) .or. (If(lInscr,IsAlpha(Substr(cValor,nX,1)),.f.))
		cRet	+=	Substr(cValor,nX,1)
	Endif
Next

If lInscr .and.( empty(cRet) .or. cEstado =="EX" .OR."ISENT"$upper(cRet)) 
	cRet := "ISENTO"
EndIf
	
Return(cRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³RetNomArq	³Autor  ³Daniel A.M.Moreira     ³ Data ³23/10/08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o nome do arquivo                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC1: Nome Arquivo                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Caminho onde se encontra o caminho                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function RetNomArq(cPatch)

Local nPosBar := 0 
Local cNomArq := ""
Default cPatch  := ""

nPosBar := At("\",cPatch)
cNomArq := SubStr(cPatch,nPosBar+1,Len(cPatch))

While (nPosBar <> 0)
	
	nPosBar := At("\",cNomArq)
	cNomArq := SubStr(cNomArq,nPosBar+1,Len(cNomArq))
	
EndDo

Return cNomArq

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RetAreader³ Autor ³ Jorge Cury            ³ Data ³ 10/09/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna o AHeader completo a partir de um aHeader informado³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ RetAreader(ExpC1)					                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = AHeader a completar                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

*/
Function RetAHeader(aHeader)
Local aAuxHeader := {}
Local nX, cCampo
Local nMode := VM_UPDATE
                   
For nX := 1 TO Len(aHeader)
	cCampo := aHeader[nX][2]
      
	AADD(aAuxHeader,{ aHeader[nX][1],;//FieldDic(cCampo,SD_FTITLE,"SE1"),;
						   cCampo,;//FieldDic(cCampo,SD_FFIELD,"SE1"),;
    	               aHeader[nX][3],;//FieldDic(cCampo,SD_FPICTURE,"SE1"),;
							aHeader[nX][4],;//FieldDic(cCampo,SD_FSIZE,"SE1"),;
							aHeader[nX][5],;//FieldDic(cCampo,SD_FDECIMAL,"SE1"),;
                	   FieldFunction({{nMode,aHeader[nX][6]}},nMode),;
							"",;
							aHeader[nX][8],;//FieldDic(cCampo,SD_FTYPE,"SE1"),;
							"",;//FieldDic(cCampo,SD_FCONPAD,"SE1"),;	
							"",;
			 		    	"",;//FieldDic(cCampo,SD_FCOMBOBOX,"SE1"),;	
		      	  		"",;//FieldDic(cCampo,SD_FINITPAD,"SE1"),;
		        			.F.,;//FieldDic(cCampo,SD_FREQUIRED,"SE1"),;
							.F.,;//FieldDic(cCampo,SD_FVISUAL,"SE1"),;
							FieldFunction({{nMode,".T."}},nMode),;
	        				{};//AClone(FieldDic(cCampo,SD_FTRIGGER,"SE1"));
							} )

Next

Return(aAuxHeader)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValUsuPc  ³ Autor ³ Daniel A. M. Moreira  ³ Data ³ 09.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Soma todos os Pedidos de Compra Incluídos por determinado  ³±±
±±³          ³ usuário.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValUsuPc(cUsuario)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Númerico: Valor Total                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Login do Usuário                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValUsuPc(cUsuario)

Local aAreSC7 := {}
Local aAreSC8 := {}
Local nRetFun := 0
Local nMes := Month(dDataBase)

dbSelectArea("SC8")
aAreSC8:=GetArea()

dbSelectArea("SC7")
aAreSC7:=GetArea()
dbSetOrder(7)
//Set SoftSeek On
//dbSeek(xFilial("SC7")+cUsuario+Space(5)+Dtos(FirstDay(dDataBase)),.T.)
dbSeek(xFilial("SC7")+cUsuario+Space(5))
//Set SoftSeek Off
		
While ( !EoF() .And. SC7->C7_FILIAL == xFilial("SC7") .And. ;
					 AllTrim(SC7->C7_USUARIO) == AllTrim(cUsuario) )

		If Val(SubStr(DTOC(SC7->C7_EMISSAO),4,2)) <> nMes
			dbSelectArea("SC7")
			dbSkip()		
			Loop
		EndIf

		dbSelectArea("SC8")
		dbSetOrder(1)
		dbSeek(xFilial("SC8")+SC7->C7_NUMPED)
		
		While ( !EoF() .And.	SC8->C8_FILIAL == xFilial("SC8") .And. ;
							    SC8->C8_NUMPED == SC7->C7_NUMPED )

			nRetFun += SC8->C8_TOTAL

			dbSelectArea("SC8")		
			dbSkip()
		EndDo

	dbSelectArea("SC7")					 
	dbSkip()
EndDo

RestArea(aAreSC7)
RestArea(aAreSC8)

Return nRetFun



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValUsuCta ³ Autor ³ Daniel A. M. Moreira  ³ Data ³ 09.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Soma todos os Títulos a Pagar Incluídos por determinado    ³±±
±±³          ³ usuário.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ValUsuCta(cUsuario)                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Númerico: Valor Total                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Login do Usuário                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ValUsuCta(cUsuario)

Local aAreSE2 := {}
Local nRetFun := 0
Local nMes := Month(dDataBase)

dbSelectArea("SE2")
aAreSE2:=GetArea()
dbSetOrder(12)
//dbSeek(xFilial("SE2")+cUsuario+Space(5)+Dtos(FirstDay(dDataBase)),.T.)
dbSeek(xFilial("SE2")+cUsuario+Space(5))

While ( !EoF() .And. SE2->E2_FILIAL == xFilial("SE2") .And. ;
					 AllTrim(SE2->E2_USUARIO) == AllTrim(cUsuario) )

		If Val(SubStr(DTOC(SE2->E2_EMISSAO),4,2)) <> nMes
			dbSelectArea("SC7")
			dbSkip()		
			Loop
		EndIf

		nRetFun += SE2->E2_VALOR

	dbSelectArea("SE2")
	dbSkip()
EndDo

RestArea(aAreSE2)

Return nRetFun



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LimUsuPc ³ Autor ³ Daniel A. M. Moreira  ³ Data ³ 09.10.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retornar o Limite Unitário, mensal e o valor em aberto      ±±
±±³          ³ mensal do usuário no PC                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LimUsuPc()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array: [1] Limite Unitário                                 ³±±
±±³          ³      : [2] Limite Mensal                                   ³±±
±±³          ³        [3] Soma total dos PC´s                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LimUsuPc()

Local aRetFun := {}
Local aUsers  := PswUsers()
Local nUsers  := Ascan(aUsers,{ |x| UPPER(AllTrim(x[2]))==UPPER(AllTrim(cUsuario()))})
Local cString := ""
Local nTotUsu := 0
Local nLimUni := 99999999999.99
Local nLimMen := 99999999999.99

If !IsAdmin(cUsuario())
	cString := Iif(Len(aUsers[nUsers])>5,aUsers[nUsers][6][6],"")
	If !Empty(cString)
		//Limite Unitário 
		nLimUni := Val(SubStr(cString,1,At("|",cString)-1))
		cString := SubStr(cString,At("|",cString)+1,Len(cString))
		//Limite Mensal
		nLimMen := Val(SubStr(cString,1,At("|",cString)-1))
	EndIf
	
	//Valor Total de Pedidos de Compra para o Usuário, dentro do mês
	nTotUsu := ValUsuPc(cUsuario())
EndIf

AADD(aRetFun,{nLimUni,nLimMen,nTotUsu})

Return(aRetFun)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³LimUsuCta ³ Autor ³ Daniel A. M. Moreira  ³ Data ³ 09.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retornar o Limite Unitário, mensal e o valor em aberto      ±±
±±³          ³ mensal do usuário no Contas a Pagar                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LimUsuCta()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Array: [1] Limite Unitário                                 ³±±
±±³          ³      : [2] Limite Mensal                                   ³±±
±±³          ³        [3] Soma total dos PC´s                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LimUsuCta()

Local aRetFun := {}
Local aUsers  := PswUsers()
Local nUsers  := Ascan(aUsers,{ |x| UPPER(AllTrim(x[2]))==UPPER(AllTrim(cUsuario()))})
Local cString := ""
Local nTotUsu := 0
Local nLimUni := 99999999999.99
Local nLimMen := 99999999999.99

If !IsAdmin(cUsuario())
	cString := Iif(Len(aUsers[nUsers])>5,aUsers[nUsers][6][7],"")
	If !Empty(cString)
		//Limite Unitário 
		nLimUni := Val(SubStr(cString,1,At("|",cString)-1))
		cString := SubStr(cString,At("|",cString)+1,Len(cString))
		//Limite Mensal
		nLimMen := Val(SubStr(cString,1,At("|",cString)-1))
	EndIf
	
	//Valor Total dos Títulos a Pagar para o Usuário, dentro do mês
	nTotUsu := ValUsuCta(cUsuario())
EndIf

AADD(aRetFun,{nLimUni,nLimMen,nTotUsu})

Return(aRetFun)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MakeDir2³ Autor ³ Rafael Almeida          ³ Data ³ 13/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria diretorio considerando todo o caminho mesmo que a     ³±±
±±³          ³ pasta superior não exista.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ MakeDir2(ExpC1)		    			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Diretorio                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function MakeDir2(cDiretorio)

Local lCriou		:= .F.
Local cSubDir		:= ""        
Local nPosBarra		:= 0 

Default cDiretorio	:= ""

If Empty(cDiretorio)
	Return .F.
EndIf     

If !(Right(cDiretorio,Len(AllTrim(cDiretorio))) == "\")
	cDiretorio += "\"
EndIf

nPosBarra := At("\",cDiretorio)

While !(nPosBarra == 0)
	/*Se a barra for o primeiro caracter pego a segunda barra da string.*/
	If nPosBarra == 1
		nPosBarra := At("\",SubStr(cDiretorio,2,Len(cDiretorio)))+1	
	EndIf      
	cSubDir := SubStr(cDiretorio,1,nPosBarra)

	If (MakeDir(cSubDir) == 0)
		lCriou := .T.                                            
	EndIf
	                                                        
	nPosBarra := At("\",SubStr(cDiretorio,Len(cSubDir)+1,Len(cDiretorio)))+Len(cSubDir)//At("\",SubStr(cDiretorio,nPosBarra,Len(cDiretorio)))
   	
   	If AllTrim(cSubDir) == AllTrim(cDiretorio)
		Exit
	EndIf
	
EndDo

Return lCriou


Function CriaAhead3(cAlias,cFora,aDentro,cTipo,lUsado)

Local __aHeadAuxi := {}
Local nxI		  := 0
Local aSaveArea   := GetArea()
Local aCampAlias  := FieldList(cAlias)
Local cCampo	  := ""
Default cAlias 	  := Alias()
Default cFora	  := ""
Default aDentro	  := {}
Default cTipo	  := "D"
Default lUsado    := .T.

//Paliativo para a campo pessoa ser o primeiro campo do array
Aadd(__aHeadAuxi,{"CT2_PESSOA","C",6,0})

For nxI := 1 To Len(aCampAlias)

	cCampo := aCampAlias[nxI][1]
	
	If !(cCampo $ cFora) .And. Iif(lUsado,FieldDic(cCampo,SD_FUSED,cAlias),.T.)

		dbSelectArea(cAlias)
		cIndexKey := (cAlias)->(IndexKey())
		aIndex := StrTokArr(cIndexKey,"+")
		cCpoChave := aIndex[2]	

		AADD(__aHeadAuxi,{FieldDic(cCampo,SD_FFIELD,cAlias),;
				FieldDic(cCampo,SD_FTYPE,cAlias),;
				FieldDic(cCampo,SD_FSIZE,cAlias),;
				FieldDic(cCampo,SD_FDECIMAL,cAlias)})
	EndIf			
Next

For nxI := 1 To Len(aDentro)
	Aadd(__aHeadAuxi,aDentro[nxI])
Next

RestArea(aSaveArea)

Return(__aHeadAuxi)



Function FValLPAtiv(cCodLP,cTipo)

Local aArea   := GetArea()
Local aAreCVA := CVA->(GetArea())
Local lRet    := .T.

Default cTipo := ""

If CVA->(dbSeek(xFilial("CVA")+cCodLP))
	If !Empty(cTipo) .And. CVA->CVA_Tipo <> cTipo
		Help("LPTIPO",2,"Lançamento padrão incorreto","Verifique lançamento padrão e seu respectivo tipo")
		lRet:=.F.	
	EndIf
	If lRet .And. CVA->CVA_Ativo == "N"
		Help("LPATIVO",2,"Lançamento padrão inativo","Verifique o cadastro de tipo de lançamento padrão")
		lRet:=.F.
	EndIf
EndIf

RestArea(aArea)
RestArea(aAreCVA)

Return lRet





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³TamSX3    ³ Autor ³ Claudio Silva         ³ Data ³ 11.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³VerIfica tamanho do campo no DIC                    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo (Nome do Campo a ser pesquisado)              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna o Array com o tamanho campo e nr.decimais          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function TamSX3( cCampo )

Local aRetorno 	:= {}
Local nTamanho 	:= 0
Local cAlias	:= ""

cCampo 	:= Upper(cCampo)
cAlias	:= Iif( At("_",cCampo)-1==2, "S"+Left(cCampo,2), Left(cCampo,3) )

nTamanho := FieldDic(cCampo,SD_FSIZE,cAlias)
If nTamanho<>Nil
	aRetorno := {nTamanho,FieldDic(cCampo,SD_FDECIMAL,cAlias),FieldDic(cCampo,SD_FTYPE,cAlias)}
EndIf

Return(aRetorno)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³RetTitle ³ Autor ³ Claudio Silva         ³ Data ³ 18.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³VerIfica tamanho do campo no DIC                    		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCampo (Nome do Campo a ser pesquisado)              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna o Array com o tamanho campo e nr.decimais          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function RetTitle(cCampo)

Local cAlias	:= ""

cCampo 	:= Upper(cCampo)
cAlias	:= Iif( At("_",cCampo)-1==2, "S"+Left(cCampo,2), Left(cCampo,3) )

If Vazio(cCampo)
	Return ""
Else
	Return(FieldDic(cCampo,SD_FTITLE,cAlias))
Endif	



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ValFormula³ Autor ³ Daniel A.M. Moreira  ³ Data ³  23/03/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina verIficadora da formula digitada                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1:= Tipo C= Contabilidade                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValFormula(cTipo)

Local xResult,cForm:=&(ReadVar()),cStrForm, cAlias, aAlias := {}
Local bBlock:=ErrorBlock(),bErro := ErrorBlock( { |e| ChecErr260(e,cForm) } )
Local i, cSavAlias := Alias(), cTitle := "", cCampo := ""
Private lRet:=.T.

cStrForm := UPPER(cForm)

//Tratamento para as fórmulas da contabilidade
If cTipo == "C" .And. AT("{",cStrForm) > 0 .And. AT("}",cStrForm) > 0	
	cAlias:=FRetAli()
	While AT("{",cStrForm) > 0 .And. AT("}",cStrForm) > 0
		n1:=AT("{",cStrForm)
		n2:=AT("}",cStrForm)							
		cTitle:=Substr(cStrForm,n1+1,(n2-1)-(n1+1)+1)
		cCampo:=FFieldCpo(cAlias,cTitle)
		cStrForm:=StrTran(cStrForm,"{"+cTitle+"}",cAlias+"->"+cCampo)
		cStrForm:=StrTran(cStrForm,"X","*")
	EndDo
EndIf

//Alterando o ReadVar
If cTipo == "C"
	cForm := cStrForm
EndIf

For i:= 1 to Len(cStrForm)
	nPos := At("_",cStrForm)
	If nPos == 0
		Exit
	EndIf
	If Substr(cStrForm,nPos-3,1)$(">()-+*/[]{}'"+'"')
		cAlias := "S"+Subs(cStrForm,nPos-2,2)
	Else
		cAlias := Subs(cStrForm,nPos-3,2)
	EndIf
	If Select(cAlias) == 0 .and. ASCAN(aAlias,cAlias) == 0
		AADD(aAlias,cAlias)
		ChkFile(cAlias)
	EndIf
	cStrForm := Substr(cStrForm,nPos+1,Len(cStrForm))
Next

BEGIN SEQUENCE
   
	xResult := &cForm

END SEQUENCE

DbSelectArea(cSavAlias)
ErrorBlock(bBlock)

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FVerAVista³ Autor ³ Daniel A.M. Moreira  ³ Data ³  06/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna se a condicao de pagamento eh a vista              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1:=cCond (Condicao de Pagamento                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ A vista == .T.                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FVerAVista(cCond)

Local aCond := Condicao(10, cCond,,dDataBase())
Local lRet  := .F.

If Len(aCond) == 1 .And. aCond[1][1] == dDataBase()
	lRet:= .T.
EndIf

Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FRefTES   ³ Autor ³ Daniel A.M. Moreira  ³ Data ³  27/05/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna TES default do cadastro de pessoas executando      ³±±
±±           ³ funções fiscais.                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1:=cCodPro Codigo do Produto                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Codigo TES == Caracter                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FRefTES(cCodPro,cTipo)

Local cRetFun := Space(3)
Local aAreSb1 := SB1->(GetArea())

SB1->(dbSetOrder(1))
If SB1->(dbSeek(xFilial("SB1")+cCodPro))
	cRetFun := Iif(cTipo=="S",SB1->B1_Ts,SB1->B1_Te)
	If !Empty(cRetFun) .And. Type("aItemRef") <> "U"
		MaFisAlt("IT_TES",cRetFun,n)
		MaFisLoad("IT_TES",cRetFun,n)
	   	MaFisRef("IT_TES","MT100",cRetFun)
	EndIf
EndIf

RestArea(aAreSb1)

Return cRetFun

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldVendMovºAutor  ³Flúvio              º Data ³  06/30/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consiste se o vendedor já foi utilizado na operação.       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico ()                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function VldVendMov(cVendA,cVendB,cVendC)
Local lRet:=.T.

If AllTrim(cVendA) <> ""
	If (AllTrim(cVendB) <> "") .And. (AllTrim(cVendA) ==  AllTrim(cVendB))
		Help(2,"VENDIGUAL",STR0190,STR0191) //"O Vendedor selecionado já foi utilizado nessa operação."###"Selecione outro Vendedor."
		lRet := .F.
	EndIf
	If (AllTrim(cVendC) <> "") .And. (AllTrim(cVendA) ==  AllTrim(cVendC))
		Help(2,"VENDIGUAL",STR0190,STR0191) //"O Vendedor selecionado já foi utilizado nessa operação."###"Selecione outro Vendedor."
		lRet := .F.
	EndIf
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValidPer  ºAutor  ³Flúvio              º Data ³  06/29/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Consiste se a soma do percentual de comissao da Emissao e  º±±
±±º          ³ da baixa totaliza 100%.                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico ()                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValidPer(nPEmiss,nPBaixa)
Local lRet:=.T.
If (nPEmiss+nPBaixa) <> 100
	Help(2,"TOTCOMIS",STR0192,STR0193) //"A soma do Percentual de Comissão na     Emissão e do Percentual de Comissão na  Baixa deverá totalizar 100%."###"Entre novamente com os valores corretos."
	lRet := .F.
	M->F2_PBAIXA1 := 100.00 - nPEmiss
EndIf
Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ValCQProd ºAutor  ³Fluvio              º Data ³  08/10/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMXFUN                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ValCQProd(cLocalProd)
Local lRet:=.T.

If cLocalProd == "CQ"
	Help(2,"LOCPADRAO",STR0194,STR0195) //"O Armazém Padrão do Produto não pode ser 'CQ' (Controle de Qualidade)."###"insira um Armazém válido que não seja o 'CQ'."
	lRet := .F.		
EndIf
Return(lRet)


Function FSX5Permit(cCodTab)

Local lRet := .F.
Local aAre := SX5->(GetArea())

If SX5->(dbSeek(xFilial("SX5")+cCodTab))
	If SX5->X5_LIBINC == "S"
		lRet:=.T.
	EndIf
EndIf

RestArea(aAre)

Return (lRet)



/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³SmDescFat ³ Autor ³ Daniel Mattos         ³ Data ³	      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a conversao percentual/valor dos descontos dos pedidos ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallDic.ini												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/

Function SmDescFat

Local cReadVar  := ReadVar()
Local xConteudo := &(cReadVar)
Local lRetFun   := .F.
Local nPDescont := 0
Local nPValDesc := 0

If xConteudo >= 0
	If "C6_PRCUNI" $ cReadVar .Or. "C6_QUANT" $ cReadVar
		If M->C6_DESCONT > 0 
			nPValDesc := aScan(aHeader,{|x| AllTrim(x[2])=="C6_VALDESC"})				
			aCols[n][nPValDesc]:= Round(M->C6_DESCONT/100*NoRound(M->C6_QUANT*M->C6_PRCUNI),2)
			MaFisRef("IT_DESCONTO","MT100",aCols[n][nPValDesc])
		EndIf
	ElseIf "D2_PRCUNI" $ cReadVar .Or. "D2_QUANT" $ cReadVar
		If M->D2_DESCONT > 0 
			nPValDesc := aScan(aHeader,{|x| AllTrim(x[2])=="D2_VALDESC"})
			aCols[n][nPValDesc]:= Round(M->D2_DESCONT/100*NoRound(M->D2_QUANT*M->D2_PRCUNI),2)
			MaFisRef("IT_DESCONTO","MT100",aCols[n][nPValDesc])
		EndIf
	ElseIf "C6_DESCONT" $ cReadVar
		M->C6_VALDESC := Round(M->C6_DESCONT/100*M->C6_TOTAL,2)	
	   	MaFisRef("IT_DESCONTO","MT100",M->C6_VALDESC)	   	
	ElseIf "C6_VALDESC" $ cReadVar
		nPDescont := aScan(aHeader,{|x| AllTrim(x[2])=="C6_DESCONT"})	
		aCols[n][nPDescont] :=	Round(M->C6_VALDESC/M->C6_TOTAL*100,2)	
	ElseIf "D2_DESCONT" $ cReadVar
		M->D2_VALDESC := Round(M->D2_DESCONT/100*M->D2_TOTAL,2)
		MaFisRef("IT_DESCONTO","MT100",M->D2_VALDESC)
	ElseIf "D2_VALDESC" $ cReadVar
		nPDescont := aScan(aHeader,{|x| AllTrim(x[2])=="D2_DESCONT"})
		MaFisRef("IT_DESCONTO","MT100",M->D2_VALDESC)
		aCols[n][nPDescont] :=	Round(M->D2_VALDESC/M->D2_TOTAL*100,2)			
//waldir
	ElseIf "C8_DESCONT" $ cReadVar	
		M->C8_VALDESC:= Round(M->C8_DESCONT/100*M->C8_TOTAL,2)	
		MaFisRef("IT_DESCONTO","MT100",M->C8_VALDESC) 
    ElseIf "C8_VALDESC" $ cReadVar
		nPDescont := aScan(aHeader,{|x| AllTrim(x[2])=="C8_DESCONT"})	
		aCols[n][nPDescont] :=	Round(M->C8_VALDESC/M->C8_TOTAL*100,2)			
	ElseIf "D1_DESCONT" $ cReadVar
		M->D1_VALDESC := Round(M->D1_DESCONT/100*M->D1_TOTAL,2)		
		MaFisRef("IT_DESCONTO","MT100",M->D1_VALDESC)
	ElseIf "D1_VALDESC" $ cReadVar
		nPDescont := aScan(aHeader,{|x| AllTrim(x[2])=="D1_DESCONT"})	
		aCols[n][nPDescont] :=	Round(M->D1_VALDESC/M->D1_TOTAL*100,2)
//waldir
	EndIf

	lRetFun := .T.	
EndIf

Return lRetFun



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FDescCfIt ³ Autor ³ Daniel A.M. Moreira  ³ Data ³  15/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna a descrição dos CFOP´s de tabelas de itens         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1:=cAlias  Nome da Tabela de Item                      ³±±
±±³          ³ cExp2:=cChave  Chave de pesquisa na Tabela de Item         ³±±
±±³          ³ cExp3:=cLoop   String de controle de Loop                  ³±±
±±³          ³ nExp4:=nTamFim Quantidade de caracteres que cabem no Item  ³±±
±±³          ³ nExp5:=nQtdLin Quantidade de linhas para impressão da desc.³±±
±±³          ³ lExp6:=lFirstIt Imprime somente o 1o item?                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Descrição das CFOP´s == Caracter                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FDescCfIt(cAlias,cChave,cLoop,nTamFim,nQtdLin,lFirstIt)

Local cDescri := ""
Local cReturn := ""
Local cAlias2 := SubStr(cAlias,2,2)
Local nxI     := 0
Local nLin    := 0
Local lFirst  := .T.

Default nTamFim := 1000
Default nQtdLin := 1
Default lFirstIt:=.F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca os CFOPS distintos dos itens                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
(cAlias)->(dbSetOrder(1))
(cAlias)->(dbSeek(cChave))

While (cAlias)->(!Eof()) .And. &cLoop == cChave

	If At((cAlias)->&((cAlias2)+"_CFOP"),cDescri) <= 0
		
		SFF->(dbSetOrder(1))
		SFF->(dbSeek(xFilial("SFF")+(cAlias)->&((cAlias2)+"_CFOP")))
		If lFirst
			cDescri+=(cAlias)->&((cAlias2)+"_CFOP")+"-"+AllTrim(SFF->FF_DESCRI)
		Else
			cDescri+="|"+(cAlias)->&((cAlias2)+"_CFOP")+"-"+AllTrim(SFF->FF_DESCRI)
		EndIf
		
		If lFirstIt
			Exit
		EndIf
		
		lFirst:=.F.
	EndIf
	
	dbSelectArea(cAlias)
	dbSkip()
EndDo

For nxI:=1 To Len(cDescri) Step nTamFim
	nLin++
	If nxI+nTamFim < Len(cDescri) .And. nLin <> nQtdLin
		cReturn+=SubStr(cDescri,nxI,nTamFim)+CHR(13)+CHR(10)
	Else
		cReturn+=SubStr(cDescri,nxI,nTamFim)
	EndIf
	If nLin == nQtdLin
		Exit
	EndIf
Next nxI

Return cReturn



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³FPosMovInt³ Autor ³ Daniel A.M. Moreira  ³ Data ³  26/01/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Busca descrição dos tipo de movimentação, avaliando os     ³±±
±±³          ³ tipos internos do Sistema.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cExp1:=cCodTM  Código da Movimentação                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Descrição das TM´s == Caracter                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico ()                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FPosMovInt(cCodTM)

Local cReturn := Space(TamSX3("F5_DESCRI")[1])

If !Empty(cCodTM)
	Do Case
		Case cCodTM == "499"
			cReturn:=STR0196
		Case cCodTM == "999"
			cReturn:=STR0197
		Otherwise
			cReturn:=Posicione("SF5",1,cCodTM,"F5_DESCRI")
	End Case
EndIf

Return cReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VldHora   ³ Autor ³ Eduardo Riera         ³ Data ³ 23.10.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida a Hora Informada                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := AtVldHora( ExpC1, [ ExpL1 ] )                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1: Logico                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1: String da Hora                                      ³±±
±±³          ³ ExpL1: Indica se valida apenas os minutos                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AtVldHora(cHorario,lMinutos)

Local cHora    := SubStr(cHorario,1,2)
Local cMinuto  := ""

Local lRetorno := .F.               
                    
Local nAchou :=  At( ":", cHorario )  //Verificar se a hora foi passada no formato 99:99 ou 9999
Local nPosMin := If(nAchou>0,nAchou+1,3)      
cMinuto  := SubStr(cHorario,nPosMin,2)
lMinutos := If( ValType( lMinutos ) == "L", lMinutos, .F. ) 

If ( If( lMinutos, .T., ( cHora >= "00" .AND. cHora < "24" ) ) .AND.;
		cMinuto >= "00" .AND. cMinuto < "60" )
	lRetorno := .T.
EndIf        

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o Horario e positivo                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetorno 
	lRetorno := Val( StrTran( cHorario, ":", "" ) ) >= 0 
EndIf 

Do Case

Case ( !lRetorno) .AND. !lMinutos
	Help(" ",1,"VLDHORA")
Case ( !lRetorno) .AND. lMinutos
	Help(" ",1,"VLDMIN")
EndCase
Return(lRetorno)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³CsNotPed  ³ Autor ³Wellington A Santos    ³ Data ³ 18/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Tela para consulta de pedidos ou notas fiscais Venda/Compras³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Tipo de Consulta                                   ³±±
±±³          ³         [1] Pedido de Venda                                ³±±
±±³          ³ ExpA2 = Array com os Pedidos de Venda                      ³±±
±±³          ³ ExpC3 = Texto a ser exibido em tela                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CsNotPed(cAlias)

Local aArea      := GetArea()
Local aRecNo     := {}
Local nUsado     := 0
Local nX         := 0
Local nY         := 0
Local oDlg
Local oGetDad
Local oBtn
Local nPos
Local cTexto    := SF2->F2_DOC + " - " + SF2->F2_SERIE
Local nCount
Local cTitle
Local aDocs   := {}
Local cAliasGet := ""
SaveInter()

Private aHeader := {}
Private aCols   := {}
Private N		 := 1

If cAlias == "SF2"
	nTipo     := 1 //consulta pedidos de venda
	cTexto    := SF2->F2_DOC + " - " + SF2->F2_SERIE
	cAliasGet := "SC5"
ElseIf cAlias == "SC5"
	nTipo := 2 //consulta notas fiscais de venda
	cTexto:= SC5->C5_NUM
	cAliasGet := "SF2"
ElseIf cAlias == "SC7"
	nTipo := 3 //consulta notas fiscais de entrada
	cAliasGet := "SF1"
	cTexto:= SC7->C7_NUMPED
ElseIf cAlias == "SF1"
	nTipo := 4 //consulta pedidos de compra
	cTexto:= SF1->F1_DOC + " - " + SF1->F1_SERIE
	cAliasGet := "SC7"
EndIf

If nTipo == 1
	SC9->( DbSetOrder(1) )
	If SC9->( MsSeek(xFilial("SC9") + SF2->F2_DOC + SF2->F2_SERIE ) )
		Do While SC9->( !Eof() .And. C9_DOC == SF2->F2_DOC .And. C9_SERIE == SF2->F2_SERIE )
	 		nPos := Ascan( aDocs, { |x| x[1] == SC9->C9_PEDIDO } )
			If nPos == 0
				Aadd(aDocs,{SC9->C9_PEDIDO } )
			EndIf
			SC9->( DbSkip() )
			
		EndDo
	EndIf
	cTitle := STR0198
ElseIf nTipo == 2
	SC9->( DbSetOrder(2) )
	If SC9->( MsSeek(xFilial("SC9") + SC5->C5_NUM ) )
		Do While SC9->( !Eof() .And. SC9->C9_PEDIDO == SC5->C5_NUM )
	 		nPos := Ascan( aDocs, { |x| x[1] == SC9->(C9_DOC + C9_SERIE) } )
			If nPos == 0
				Aadd(aDocs,{ SC9->(C9_DOC + C9_SERIE) } )
			EndIf
			SC9->( DbSkip() )
			
		EndDo
	EndIf
	cTitle := STR0199
ElseIf nTipo == 3
	SD1->( DbSetOrder(11) )
	If SD1->( MsSeek(xFilial("SD1") + SC7->C7_NUMPED ) )
		Do While SD1->( !Eof() .And.  xFilial("SD1") + SC7->C7_NUMPED == SD1->D1_FILIAL + SD1->D1_NUMPED )
	 		nPos := Ascan( aDocs, { |x| x[1] == SD1->( D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO) } )
			If nPos == 0
				Aadd(aDocs,{ SD1->( D1_DOC+D1_SERIE+D1_PESSOA+D1_TIPO) } )
			EndIf

			SD1->( DbSkip() )
			
		EndDo
	EndIf
	DbSelectarea("SC7")
	SC7->( DbSetOrder(1) )
	cTitle := STR0200
ElseIf nTipo == 4
	SD1->( DbSetOrder(1) )
	If SD1->( MsSeek(xFilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_PESSOA + SF1->F1_TIPO ) )
		Do While SD1->( !Eof() .And.  xFilial("SD1") + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_PESSOA + SF1->F1_TIPO == ;
			SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + SD1->D1_TIPO )
			If !Empty(SD1->D1_NUMPED)
		 		nPos := Ascan( aDocs, { |x| x[1] == SD1->D1_NUMPED } )
				If nPos == 0
					Aadd(aDocs,{ SD1->D1_NUMPED } )
				EndIf
			EndIf
			SD1->( DbSkip() )
			
		EndDo
	EndIf
	cTitle := STR0201
	DbSelectarea("SC7")
	SC7->( DbSetOrder(1) )
EndIf



If ( Len(aDocs) > 0 )

	DEFINE MSDIALOG oDlg FROM	09,0 TO 28,80 TITLE cTitle OF oMainWnd
	@ 001,002 TO 031,267 OF oDlg	PIXEL
	@ 015,005 SAY STR0202 SIZE 040,009 OF oDlg PIXEL  //"Documento
	@ 015,090 SAY cTexto  SIZE 150,009 OF oDlg PIXEL
	oGetDad := MsGetDados():New(035,002,135,315,cAliasGet,2 ,,,,,,,,,,,,)

	For nCount := 1 To Len(aDocs)
		If nTipo == 1
			bCondic := { || SC5->( !Eof() .And. aDocs[nCount,1] = C5_NUM ) }
		ElseIf nTipo == 2
	 		bCondic := { || SF2->( !Eof() .And. aDocs[nCount,1] = F2_DOC+F2_SERIE ) }
		ElseIf nTipo == 3
	 		bCondic := { || SF1->( !Eof() .And. aDocs[nCount,1] = F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO)  }
		ElseIf nTipo == 4
			bCondic := { || SC7->( !Eof() .And. aDocs[nCount,1] = C7_NUMPED ) }
		EndIf
		Aadd(aRecno, BuildAcols(cAliasGet,1, aDocs[nCount,1] ,oGetDad:aHeader,bCondic,( .F. ), oGetDad ) )
	Next nCount
	
	DEFINE SBUTTON      FROM 005,280 TYPE 1  ENABLE OF oDlg ACTION ( oDlg:End() )
	DEFINE SBUTTON oBtn FROM 020,280 TYPE 15 ENABLE OF oDlg ACTION ( oGetDad:oBrowse:lDisablePaint:=.T.,MsNotPed(nTipo,aRecNo[oGetDad:nAT,1]),oGetDad:oBrowse:lDisablePaint:=.F. )
	oBtn:lAutDisable := .F.
	ACTIVATE MSDIALOG oDlg
Else
	Alert(STR0203)
EndIf



RestArea(aArea)
RestInter()
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ MsNotPed  ³ Autor ³Wellington A Santos   ³ Data ³ 18/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa de detalhamento da consulta aos anexos da NFS     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Tipo de Consulta                                   ³±±
±±³          ³         [1] Pedido de Venda                                ³±±
±±³          ³ ExpN2 = Nr do Registro                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MsNotPed(nTipo,nRecNo)

Local aArea := GetArea()
SaveInter()
Private N        := 1
Do Case
Case ( nTipo == 1 )
	dbSelectArea("SC5")
	dbSetOrder(1)
	MsGoto(nRecNo)	
	M4010Dlg("SC5",nRecNo,2)
Case ( nTipo == 2 )

	dbSelectArea("SF2")
	dbSetOrder(1)
	MsGoto(nRecNo)	
	M4030Dlg("SF2",nRecNo,2)
Case ( nTipo == 3 )

	dbSelectArea("SF1")
	dbSetOrder(1)
	MsGoto(nRecNo)	
	M2M040Dlg("SF1",nRecNo,2)
Case ( nTipo == 4 )

	dbSelectArea("SC7")
	dbSetOrder(1)
	MsGoto(nRecNo)	
	M2030Dlg("SC7",nRecNo,2)
EndCase


RestInter()
RestArea(aArea)
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SMConvUM³ Rev.  ³Rafael Almeida           ³ Data ³ 01/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte da 1ª Und. de Medida para a 2ª ou da 2ª para 1ª   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SMConvUM() 									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Código do Produto. 		                          ³±±                     
±±³			 ³ ExpN1 = Quantidade a ser convertida.					      ³±±
±±³			 ³ ExpC2 = Unidade de Medida para a qual deseja converter.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                 
Function SMConvUM(cProduto,nQuant,cUMRet)

Local aAreaOld	:= GetArea()
Local nQtdConv	:= 0    

Default cProduto 	:= ""  
Default cUMRet		:= ""

If Empty(cUMRet)
	Return nQuant
EndIf

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cProduto)
If SB1->(!Eof()) .And. !Empty(SB1->B1_SEGUM) 
	If SB1->B1_CONV <= 0 
		Help(2,"Fator","Este produto possue segunda unidade de medida!","Verifique o fator de conversão no cadastro do produto!") //"Este produto possue segunda unidade de medida!","Verifique o fator de conversão no cadastro do produto!"
		RestArea(aAreaOld)
		Return nQtdConv

	EndIf  

	If Empty(SB1->B1_TIPCONV)
		Help(2,"Fator","Este produto possue segunda unidade de medida!","Verifique o tipo de conversão no cadastro do produto!") //"Este produto possue segunda unidade de medida!","Verifique o fator de conversão no cadastro do produto!"
		RestArea(aAreaOld)
		Return nQtdConv

	EndIf

	Do Case

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Converte da 1ªUM para a 2ª com fator multiplicador.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case SB1->B1_TIPCONV == "M" .And. cUMRet == "2" 
			nQtdConv := nQuant*SB1->B1_CONV            
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Converte da 2ªUM para a 1ª com fator multiplicador.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case SB1->B1_TIPCONV == "M" .And. cUMRet == "1" 
			nQtdConv := Round((nQuant/SB1->B1_CONV),4)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Converte da 1ªUM para a 2ª com fator divisor.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case SB1->B1_TIPCONV == "D" .And. cUMRet == "2" 
			nQtdConv := Round((nQuant/SB1->B1_CONV),4)           
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Converte da 1ªUM para a 2ª com fator divisor.        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Case SB1->B1_TIPCONV == "D" .And. cUMRet == "1" 
			nQtdConv := nQuant*SB1->B1_CONV	            
	EndCase	
	
EndIf

RestArea(aAreaOld)

Return nQtdConv

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SMVldSegUM³ Rev.  ³Rafael Almeida         ³ Data ³ 02/02/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se existe segunda unidade de medida para o produto³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SMConvUM() 									              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Código do Produto. 		                          ³±±                     
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Genérico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/                 
Function SMVldSegUM(cProduto) 

Local	aAreaOld := GetArea()   
Default cProduto := ""

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cProduto)
If SB1->(!Eof()).And.!Empty(SB1->B1_SEGUM)
	RestArea(aAreaOld)	
	Return .T.
Endif

RestArea(aAreaOld)

Return .F.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A1010CGC  ³ Autor ³ Jose C. Frasson       ³ Data ³ 24.06.10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Permite ou não cadastrar CPF ou CNPJ duplicado no cadastro  ³±±
±±³          ³de pesseoas, de acordo com os parametros MV_VALCNPJ e       ³±±
±±³          ³MV_VALCPF (1= Permite 2=Nao Permite - Padrao =2)            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Cadastro de Pessoas                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß    
/*/
Function A1010CGC(cTipPes,cCNPJ)
Local aArea       := GetArea()
Local lRetorno    := .T.
Local cCNPJBase   := ""
Local cMv_ValCNPJ := GetMv("MV_VALCNPJ")
Local cMv_ValCPF  := GetMv("MV_VALCPF")
DEFAULT cCNPJ     := &(ReadVar())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida o tipo de pessoa                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipPes == "F" .AND. !(Len(AllTrim( DelChar(cCNPJ,{"/",".","-"}) ))==11)
	Aviso(STR0016,STR0212,{"Ok"})
	lRetorno := .F.
ElseIf cTipPes == "J" .AND. !(Len(AllTrim( DelChar(cCNPJ,{"/",".","-"}) ))==14)  
	Aviso(STR0016,STR0212,{"Ok"})
	lRetorno := .F.
Else
	If Empty(cTipPes)
		Aviso(STR0016,STR0212,{"Ok"})
		lRetorno := .F.
	Endif
EndIf     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida a duplicidade do CGC                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetorno .AND. Pcount() > 1 

	If cTipPes == "J"
		DbSelectArea("SA1")
		DbSetOrder(3)

		If DbSeek(xFilial("SA1") + cCNPJ) .And. M->A1_PESSOA <> SA1->A1_PESSOA
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³O parametro MV_VALCNPJ verifica se a validacao do CNPJ deve ser feita:                            ³
			//³1 = informando ao usuario que ja existe o CNPJ na base e verificando se deseja incluir mesmo assim³
			//³2 = nao permitindo que o usuario insira o mesmo CNPJ                                              ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If cMv_ValCNPJ == "1" 
				If Aviso(STR0016,STR0215 + " " + AllTrim(SA1->A1_PESSOA) + " - " + AllTrim(SA1->A1_NOME) + ".",{STR0214,STR0149},2) <> 1
					lRetorno   := .F.
				EndIf
			Else
				Aviso(STR0016,STR0215 + " " + AllTrim(SA1->A1_PESSOA) + " - " + AllTrim(SA1->A1_NOME) + ".",{STR0153})
				lRetorno := .F.
			Endif
		ElseIf lRetorno			
			cCNPJBase := SubStr(cCNPJ,1,8)
			DbSelectArea("SA1")
			DbSetOrder(3)

		  	If DbSeek(xFilial("SA1")+cCNPJBase) .And. M->A1_PESSOA <> SA1->A1_PESSOA
				If Aviso(STR0016,STR0215 + " " + AllTrim(SA1->A1_PESSOA) + " - " + AllTrim(SA1->A1_NOME) + ".",{STR0214,STR0149},2) <> 1
					lRetorno   := .F.
				EndIf
			EndIf
		EndIf
	Else
		DbSelectArea("SA1")
		DbSetOrder(3)
	
		If DbSeek(xFilial("SA1") + cCNPJ) .And. M->A1_PESSOA <> SA1->A1_PESSOA
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³O parametro MV_VALCPF verifica se a validacao do CPF deve ser feita:                              ³
			//³1 = informando ao usuario que ja existe o CPF na base e verificando se deseja incluir mesmo assim ³
			//³2 = nao permitindo que o usuario insira o mesmo CPF                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cMv_ValCPF == "1"
				If Aviso(STR0016,STR0216 + " " + AllTrim(SA1->A1_PESSOA) + " - " + AllTrim(SA1->A1_NOME) + ".",{STR0214,STR0149},2) <> 1
					lRetorno   := .F.
				EndIf
			Else 
				Aviso(STR0016,STR0216 + " " + AllTrim(SA1->A1_PESSOA) + " - " + AllTrim(SA1->A1_NOME) + ".",{STR0153})
				lRetorno := .F.
			Endif
		EndIf		
	EndIf	
EndIf

RestArea(aArea)
Return(lRetorno)          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³IE        ³ Autor ³Fabio Alves Silva      ³ Data ³09/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de validacao do digito verificador da IE             ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL: Indica se a Inscricao estadual eh valida              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Codigo da Inscricao estadual                         ³±±
±±³          ³ExpL2: Unidade Federativa                                   ³±±
±±³          ³ExpL3: Indica se o help devera ser demonstrado         (OPC)³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
#DEFINE TCD_UF     01
#DEFINE TCD_TAM    02
#DEFINE TCD_FATF   03
#DEFINE TCD_DVXROT 04
#DEFINE TCD_DVXMD  05
#DEFINE TCD_DVXTP  06
#DEFINE TCD_DVYROT 07
#DEFINE TCD_DVYMD  08
#DEFINE TCD_DVYTP  09
#DEFINE TCD_DIG14  10
#DEFINE TCD_DIG13  11
#DEFINE TCD_DIG12  12
#DEFINE TCD_DIG11  13
#DEFINE TCD_DIG10  14
#DEFINE TCD_DIG09  15
#DEFINE TCD_DIG08  16
#DEFINE TCD_DIG07  17
#DEFINE TCD_DIG06  18
#DEFINE TCD_DIG05  19
#DEFINE TCD_DIG04  20
#DEFINE TCD_DIG03  21
#DEFINE TCD_DIG02  22
#DEFINE TCD_DIG01  23
#DEFINE TCD_CRIT   24

Function IE(cIE,cUF,lHelp)

Local aPesos   := {}
Local aDigitos := {}
Local aCalculo := {}
Local aMi      := {}
Local nX       := 0
Local nY       := 0
Local nDVX     := 0
Local nDVY     := 0
Local nPUF     := 0
Local nPPeso   := 0
Local nSomaS   := 0
Local cDigito  := ""
Local cDVX     := ""
Local cDVY     := ""
Local lRetorno := .T.
Local cIEOrig  := cIE

DEFAULT lHelp := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta o codigo da Inscricao Estadual                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cIE := AllTrim(cIE)
cIE := StrTran(cIE,".","")
cIE := StrTran(cIE,"/","")
cIE := StrTran(cIE,"-","")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Montagem da Tabela de Calculo                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(cIEOrig) .And. Empty(cIE) .And. !Empty(cUF)
	lRetorno := .F.
EndIf
If !Empty(cIE) .And. !"ISENT"$cIE .And. lRetorno
	aadd(aCalculo,{"AC",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=0","=1","09","09","09","09","09","09","DVX",{||Len(cIE)==09}})
	aadd(aCalculo,{"AC",13,00,"E ",11,"P02","E ",11,"P01","--","=0","=1","09","09","09","09","09","09","09","09","09","DVX","DVY",{||Len(cIE)==13}})
	aadd(aCalculo,{"AL",09,00,"BD",11,"P01","  ",00,"   ","--","--","--","--","--","=2","=4","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"AP",09,00,"CE",11,"P01","  ",00,"   ","--","--","--","--","--","=0","=3","09","09","09","09","09","09","DVX",{||cIE<="030170009"}})
	aadd(aCalculo,{"AP",09,01,"CE",11,"P01","  ",00,"   ","--","--","--","--","--","=0","=3","09","09","09","09","09","09","DVX",{||cIE>="030170010".And.cIE<="030190229"}})
	aadd(aCalculo,{"AP",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=0","=3","09","09","09","09","09","09","DVX",{||cIE>="030190230"}})
	aadd(aCalculo,{"AM",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=0","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"BA",08,00,"E ",10,"P02","E ",10,"P03","--","--","--","--","--","--","09","09","09","09","09","09","DVY","DVX",{||SubStr(cIE,1,1)$"0123458"}})
	aadd(aCalculo,{"BA",08,00,"E ",11,"P02","E ",11,"P03","--","--","--","--","--","--","09","09","09","09","09","09","DVY","DVX",{||SubStr(cIE,1,1)$"679"}})
	aadd(aCalculo,{"CE",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=0","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"DF",13,00,"E ",11,"P02","E ",11,"P01","--","=0","=7","=345","09","09","09","09","09","09","09","09","DVX","DVY",{||.T.}})
	aadd(aCalculo,{"ES",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=0","08","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"GO",09,01,"F ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=015","09","09","09","09","09","09","DVX",{||cIE>="101031050".And.cIE<="101199979"}})
	aadd(aCalculo,{"GO",09,00,"F ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=015","09","09","09","09","09","09","DVX",{||!(cIE>="101031050".And.cIE<="101199979")}})
	aadd(aCalculo,{"MA",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=2","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"MT",11,00,"E ",11,"P01","  ",00,"   ","--","--","--","09","09","09","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"MS",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=2","=8","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"MG",13,00,"AE",10,"P10","E ",11,"P11","--","09","09","09","09","09","09","09","09","09","09","09","DVX","DVY",{||SubStr(cIE,1,1)<>"P"}})
	aadd(aCalculo,{"MG",09,00,"  ",00,"P09","  ",00,"   ","--","--","--","--","--","=P","=R","09","09","09","09","09","09","09",{||SubStr(cIE,1,1)=="P"}})
	aadd(aCalculo,{"PA",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=5","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"PB",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=6","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"PR",10,00,"E ",11,"P09","E ",11,"P08","--","--","--","--","09","09","09","09","09","09","09","09","DVX","DVY",{||.T.}})
	aadd(aCalculo,{"PE",14,01,"E ",11,"P07","  ",00,"   ","=1","=8","19","09","09","09","09","09","09","09","09","09","09","DVX",{||Len(cIE)==14}})
	aadd(aCalculo,{"PE",09,00,"E ",11,"P02","E ",11,"P01","--","--","--","--","--","09","09","09","09","09","09","09","DVX","DVY",{||Len(cIE)==9}})				
	aadd(aCalculo,{"PI",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","=1","=9","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"RJ",08,00,"E ",11,"P08","  ",00,"   ","--","--","--","--","--","--","=1789","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"RN",09,00,"BD",11,"P01","  ",00,"   ","--","--","--","--","--","=2","=0","09","09","09","09","09","09","DVX",{||Len(cIE)==9}})
	aadd(aCalculo,{"RN",10,00,"BD",11,"P11","  ",00,"   ","--","--","--","--","=2","=0","09","09","09","09","09","09","09","DVX",{||Len(cIE)==10}})
	aadd(aCalculo,{"RS",10,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","04","09","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"RO",09,01,"E ",11,"P04","  ",00,"   ","--","--","--","--","--","19","09","09","09","09","09","09","09","DVX",{||Len(cIE)==9}})
	aadd(aCalculo,{"RO",14,01,"E ",11,"P01","  ",00,"   ","09","09","09","09","09","09","09","09","09","09","09","09","09","DVX",{||Len(cIE)==14}})
	aadd(aCalculo,{"RR",09,00,"D ",09,"P05","  ",00,"   ","--","--","--","--","--","=2","=4","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"SC",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","09","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"SP",12,00,"D ",11,"P12","D ",11,"P13","--","--","09","09","09","09","09","09","09","09","DVX","09","09","DVY",{||SubStr(cIE,1,1)<>"P"}})
	aadd(aCalculo,{"SP",13,00,"D ",11,"P12","  ",00,"   ","--","=P","09","09","09","09","09","09","09","09","DVX","09","09","09",{||SubStr(cIE,1,1)=="P"}})
	aadd(aCalculo,{"SE",09,00,"E ",11,"P01","  ",00,"   ","--","--","--","--","--","09","09","09","09","09","09","09","09","DVX",{||.T.}})
	aadd(aCalculo,{"TO",11,00,"E ",11,"P06","  ",00,"   ","--","--","--","=2","=9","09","=1239","09","09","09","09","09","09","DVX",{||.T.}})
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem da Tabela de Pesos                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aadd(aPesos,{06,05,04,03,02,09,08,07,06,05,04,03,02,00}) //01
	aadd(aPesos,{05,04,03,02,09,08,07,06,05,04,03,02,00,00}) //02
	aadd(aPesos,{06,05,04,03,02,09,08,07,06,05,04,03,00,02}) //03
	aadd(aPesos,{00,00,00,00,00,00,00,00,06,05,04,03,02,00}) //04
	aadd(aPesos,{00,00,00,00,00,01,02,03,04,05,06,07,08,00}) //05
	aadd(aPesos,{00,00,00,09,08,00,00,07,06,05,04,03,02,00}) //06
	aadd(aPesos,{05,04,03,02,01,09,08,07,06,05,04,03,02,00}) //07
	aadd(aPesos,{08,07,06,05,04,03,02,07,06,05,04,03,02,00}) //08
	aadd(aPesos,{07,06,05,04,03,02,07,06,05,04,03,02,00,00}) //09
	aadd(aPesos,{00,01,02,01,01,02,01,02,01,02,01,02,00,00}) //10
	aadd(aPesos,{00,03,02,11,10,09,08,07,06,05,04,03,02,00}) //11
	aadd(aPesos,{00,00,01,03,04,05,06,07,08,10,00,00,00,00}) //12
	aadd(aPesos,{00,00,03,02,10,09,08,07,06,05,04,03,02,00}) //13
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Validacao dos digitos da inscricao estadual                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nPUF := aScan(aCalculo,{|x| x[TCD_UF] == cUF .And. Eval(x[TCD_CRIT])})
	If nPUF <> 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Validacao do Tamanho da inscricao estadual                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		Do Case 
			Case aCalculo[nPUF][2] <> Len(cIE) .And. cUF == "TO"
				cIE := SubStr(cIe,1,2)+"01"+SubStr(cIe,3)
		EndCase
		nY := TCD_DIG01+1
		For nX := Len(cIE) To 1 STEP - 1
			cDigito := SubStr(cIE,nX,1)	
			nY--
			Do Case
			Case SubStr(aCalculo[nPUF][nY],1,2)=="DV"
				If IsAlpha(cDigito) .Or. IsDigit(cDigito)
					If SubStr(aCalculo[nPUF][nY],1,3)=="DVX"
						cDVX := cDigito
					Else
						cDVY := cDigito
					EndIf
				Else
					lRetorno := .F.
				EndIf
			Case SubStr(aCalculo[nPUF][nY],1,2)=="--"
				lRetorno := .F.
				Exit
			Case SubStr(aCalculo[nPUF][nY],1,1)=="="
				If !cDigito $ SubStr(aCalculo[nPUF][nY],2)
					lRetorno := .F.
					Exit
				EndIf
			OtherWise
				If !(cDigito >= SubStr(aCalculo[nPUF][nY],1,1) .And. cDigito <= SubStr(aCalculo[nPUF][nY],2,1))
					lRetorno := .F.
					Exit
				EndIf
			EndCase
			aadd(aDigitos,cDigito)
		Next nX
	Else
		lRetorno := .F.		
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calculo do digito verificador DVX                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lRetorno
		nPPeso := Val(SubStr(aCalculo[nPUF][TCD_DVXTP],2))
		nSomaS := 0
		aMI    := {}
		For nX := 1 To Len(aDigitos)
			aadd(aMi,Val(aDigitos[nX])*aPesos[nPPeso][15-nX])
			nSomaS += Val(aDigitos[nX])*aPesos[nPPeso][15-nX]
		Next nX	
		If "A"$aCalculo[nPUF][TCD_DVXROT]
			For nX := 1 To Len(aMi)				
				nSomaS += Int(aMi[nX] / 10)
			Next nX
		EndIf
		If "B"$aCalculo[nPUF][TCD_DVXROT]
			nSomaS *= 10
		EndIf
		If "C"$aCalculo[nPUF][TCD_DVXROT]
			nSomaS += 5+4*aCalculo[nPUF][TCD_FATF]
		EndIf
		If "D"$aCalculo[nPUF][TCD_DVXROT]
			nDVX := Mod(nSomaS,aCalculo[nPUF][TCD_DVXMD])
		EndIf
		If "E"$aCalculo[nPUF][TCD_DVXROT]
			nDVX := aCalculo[nPUF][TCD_DVXMD]-Mod(nSomaS,aCalculo[nPUF][TCD_DVXMD])
		EndIf
		If "F"$aCalculo[nPUF][TCD_DVXROT]
			nDVX := aCalculo[nPUF][TCD_DVXMD]-Mod(nSomaS,aCalculo[nPUF][TCD_DVXMD])
			If nDVX == 11
				nDVX := 0
			EndIf
			If nDVX == 10
				nDVX := aCalculo[nPUF][TCD_FATF]
			EndIf
		EndIf
		If nDVX == 10
			nDVX := 0
		EndIf
		If nDVX == 11
			nDVX := aCalculo[nPUF][TCD_FATF]
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Calculo do digito verificador DVY                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(aCalculo[nPUF][TCD_DVYROT])
			nPPeso := Val(SubStr(aCalculo[nPUF][TCD_DVYTP],2))
			nSomaS := 0
			aMi    := {}
			For nX := 1 To Len(aDigitos)
				aadd(aMi,Val(aDigitos[nX])*aPesos[nPPeso][15-nX])
				nSomaS += Val(aDigitos[nX])*aPesos[nPPeso][15-nX]
			Next nX	
			If "A"$aCalculo[nPUF][TCD_DVYROT]
				For nX := 1 To Len(aMi)				
					nSomaS += Int(aMi[nX] / 10)
				Next nX
			EndIf
			If "B"$aCalculo[nPUF][TCD_DVYROT]
				nSomaS *= 10
			EndIf
			If "C"$aCalculo[nPUF][TCD_DVYROT]
				nSomaS *= 5+4*aCalculo[nPUF][TCD_FATF]
			EndIf
			If "D"$aCalculo[nPUF][TCD_DVYROT]
				nDVY := Mod(nSomaS,aCalculo[nPUF][TCD_DVYMD])
			EndIf
			If "E"$aCalculo[nPUF][TCD_DVYROT]
				nDVY := aCalculo[nPUF][TCD_DVYMD]-Mod(nSomaS,aCalculo[nPUF][TCD_DVYMD])
			EndIf
			If nDVY == 10
				nDVY := 0
			EndIf
			If nDVY == 11
				nDVY := aCalculo[nPUF][TCD_FATF]
			EndIf
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verificacao dos digitos calculados                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Val(cDVX) <> nDVX .Or. Val(cDVY) <> nDVY
			lRetorno := .F.
		EndIf
	EndIf
EndIf
If !lRetorno .And. lHelp
   HELP(2,"IE",STR0222,STR0223)
EndIf
Return(lRetorno) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ F_ULTDIA ³ Autor ³ EQUIPE DE RH -Mauro   ³ Data ³ 29.03.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para Calcular Ultimo dia do mes                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ F_ULTDIA(Data)                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Data = Data de referencia                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION F_ULTDIA(dDat)
Local fmes , fdia := {31,28,31,30,31,30,31,31,30,31,30,31}
fmes := Month(dDat)
Return If(Mod(Year(dDat),4)=0 .And. fmes = 2 , 29, fdia[fmes] )


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ UsrExist ³ Autor ³ Edson Maricate        ³ Data ³ 30.09.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o usuario existe.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ Void UsrExist(ExpC1)                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo do Usuario                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UsrExist(cUser)
Local cAlias := Alias()
Local cSavOrd := IndexOrd()
Local lRet := .F.

PswOrder(1)
If PswSeek(cUser)
	lRet := .T.
Else
	Help(2,"USR_EXIST")
EndIf

dbSelectArea(cAlias)
dbSetOrder(cSavOrd)
Return lRet

//***********
//Removida devido a função ter sido adicionada na lib
/*Function PesqBrw( cAlias , nReg , bBrwFilter )

AxPesqui()
IF ( ValType( bBrwFilter ) == "B" )
	Eval( bBrwFilter )
ElseIF ( Type( "bFiltraBrw" ) == "B" )
	Eval( bFiltraBrw )
EndIF

Return( .T. )
*/
//*************************************
Function RetTitX2(cTab)


aCpos 	:= SmallBra() 
nAt := aScan(aCpos, {|aX|  aX[1] == cTab})         



Return aCpos[nAt][2]

//***************************************
Function IsInCallStack( cIsInCallStack , cStackExit )

Local IsInCallStack := .F.

Local cCallStack	:= ""
Local nCallStack	:= 0

DEFAULT cIsInCallStack	:= ""
DEFAULT cStackExit		:= "STACK_EXIT"

cIsInCallStack	:= Upper( AllTrim( cIsInCallStack ) )
cStackExit		:= Upper( AllTrim( cStackExit ) )
While (;
			!( ( cCallStack := ProcName( ++nCallStack ) ) $ cStackExit );
	  		.and.;
	  		!Empty( cCallStack );
	  )
	IF ( IsInCallStack := ( cCallStack == cIsInCallStack ) )
		Exit
	EndIF
End While

Return( IsInCallStack )

//-------------------------------------------------------------------
/*/{Protheus.doc} VldData
Verifica se a data informada é uma data válida

@author Guilherme Spadaccia
@since 24/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function VldData(dData)
Local lRet       := .T.
Local dDtValida  := DataValida(dData)
Local lValida    := Iif(GetMv("MV_JBLQFER") == "2",.T.,.F.)

If lValida
	If dDtValida == M->NTA_DTFLWP
		lRet := .T.
	Else
		lRet := .F.
		Help(2,"DtValida",STR0224,STR0225)
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AjustaArq
Ajusta nome do arquivo de acordo com sistema operacional (baseando-se que o nome inicial é para sistema Windows)

@param cArqName nome do arquivo a ajustar

@return Nome do arquivo ajustado
@author thiago.santos
@since 02/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function AjustaArq(cArqName)
Local cRet       := cArqName

If !isWindows()
	cRet := StrTran(cRet, "\", "/")
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} isWindows
Retorna se o usuário acessou o sistema via windows 
@author Felipe Leno
@since 22/10/2012

/*/
//-------------------------------------------------------------------
Function isWindows()
Return GetRemoteType()==1

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadPrfInf
Carrega informação de profile

@param cIdentifi Identificador da informação

@return nil
@author thiago.santos
@since 02/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function LoadPrfInf(cIdentifi, cValor)
Local cFile      := AjustaArq("\profile\" + cIdentifi)
Local cRet       := ""

If File(cFile)
	cRet := MemoRead(cFile)
EndIf

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SavePrfInf
Salva informação de profile

@param cIdentifi Identificador da informação
@param cValor Valor a ser salvo

@return nil
@author thiago.santos
@since 02/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SavePrfInf(cIdentifi, cValor)
Local cFile := AjustaArq("\profile\" + cIdentifi)

If File(cFile)
	FErase(cFile)
EndIf
MemoWrite(cFile, cValor)
Return