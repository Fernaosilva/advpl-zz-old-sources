#Include "Protheus.Ch"
#Include "DPIGO.Ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³DPIGO     ³ Autor ³THIAGO GALVAO SILVEIRA ³ Data ³27.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preparacao do meio-magnetico para DPIGO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN -> nFuncao - Funcao a ser chamada pela principal.      ³±±
±±³          ³ExpC -> String - String qualquer utilizada pelas funcoes.   ³±±
±±³          ³ExpN -> nPosFimCfp - Posicao final do arquivo CFP utilizado ³±±
±±³          ³ pela funcao sfRetCfop().                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function DPIGO (nFuncao) 
	Local	xRet	:=	.T.
	Local	cCfpDia		:=	""
	//
	Default	nFuncao		:=	1
	//
	cCfpDia	:=	"DPIGO.CFP"
	//
	If (nFuncao==1)
		xRet	:=	DPIGOCfp (cCfpDia)
	ElseIf (nFuncao==2)	
		xRet	:=	LeCfp (AllTrim (cCfpDia))
	EndIf
	//
Return (xRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³DPIGOCfp  ³ Autor ³Thiago Galvao Silveira ³ Data ³27.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta arquivo CFP com parametros a serem utilizados no      ³±±
±±³          ³DPIGO.INI                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function DPIGOCfp (cCfpDia)
	Local 	cValid 		:= ""
	Local 	nI	 		:= 1
	Local 	nOpcA	 	:= 2
	Local 	lRet	 	:= .T.
	Local 	oDlgGet
	Local	cBarra		:=	""
	Local	cTitJan		:=	""
    //
	Private	aSel		:= {}
	Private aListBox	:= {}
	Private	aMsg	  	:= {}
	Private	aValid	  	:= {}
	Private	aConteudo 	:= {}
	//                                                                                                                                                                                                                
    aAdd (aListBox, OemToAnsi ("0001 - Disponibilidade de caixa no Início do Período"))	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0001 - Disponibilidade de caixa no Inicio do Periodo"))	; 	aAdd (aValid, "VLDCFPGO ('N', 'VALOR')")    //"0001 - Disponibilidade de caixa no Inicio do Periodo"    
    aAdd (aListBox, OemToAnsi ("0002 - Disponibilidade de caixa no Final do Período")) 	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0002 - Disponibilidade de caixa no Final do Periodo"))	; 	aAdd (aValid, "VLDCFPGO ('N', 'VALOR')")    //"0002 - Disponibilidade de caixa no Final do Periodo"    
    aAdd (aListBox, OemToAnsi ("0003 - Número de funcionários no Início do Período"))  	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0003 - Numero de funcionarios no Inicio do periodo"))	; 	aAdd (aValid, "VLDCFPGO ('N', 'STR')")      //"0003 - Numero de funcionarios no Inicio do periodo"    
    aAdd (aListBox, OemToAnsi ("0004 - Número de funcionários no Final do Período"))   	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0004 - Numero de funcionarios no Final do Periodo"))	; 	aAdd (aValid, "VLDCFPGO ('N', 'STR')")      //"0004 - Numero de funcionarios no Final do Periodo"    
    aAdd (aListBox, OemToAnsi ("0005 - Tipo de Escrita do Contribuinte"))              	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0005 - Tipo de Escrita do Contribuinte"))				; 	aAdd (aValid, "VLDCFPGO ('C', 'STR')")      //"0005 - Tipo de Escrita do Contribuinte"    
    aAdd (aListBox, OemToAnsi ("0006 - Número do livro do LRE?"))                      	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0006 - Numero do livro do LRE?"))						; 	aAdd (aValid, "VLDCFPGO ('N', 'NUM')")      //"0006 - Numero do livro do LRE?"
    aAdd (aListBox, OemToAnsi ("0007 - Número da folha do LRE?"))                      	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0007 - Numero da folha do LRE?"))						; 	aAdd (aValid, "VLDCFPGO ('N', 'NUM')")      //"0007 - Numero da folha do LRE?"    
	aAdd (aListBox, OemToAnsi ("0008 - CFOP´S referentes a Petróleo/Energia?"))        	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0008 - CFOP´S referentes a Petróleo/Energia?"))			; 	aAdd (aValid, "VLDCFPGO ('C', 'STR')")      //"0008 - CFOP´S referentes a Petróleo/Energia?"
	aAdd (aListBox, OemToAnsi ("0009 - E-mail do Contador"))                           	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0009 - E-mail do Contador"))							; 	aAdd (aValid, "VLDCFPGO ('C', 'STR')")      //"0009 - E-mail do Contador"    
	aAdd (aListBox, OemToAnsi ("0010 - Telefone do Contabilista"))                     	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0010 - Telefone do Contabilista"))						; 	aAdd (aValid, "VLDCFPGO ('C', 'STR')")      //"0010 - Telefone do Contabilista"    
    aAdd (aListBox, OemToAnsi ("0011 - Depósito Judicial"))   						 	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0011 - Depósito Judicial"))								; 	aAdd (aValid, "VLDCFPGO ('N', 'VALOR')")    //"0011 - Depósito Judicial"    
	aAdd (aListBox, OemToAnsi ("0012 - E-mail do Contribuinte"))                       	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0012 - E-mail do Contribuinte"))						; 	aAdd (aValid, "VLDCFPGO ('C', 'STR')")      //"0012 - E-mail do Contribuinte"    
	aAdd (aListBox, OemToAnsi ("0013 - Telefone do Contribuinte"))                     	; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0013 - Telefone do Contribuinte"))						; 	aAdd (aValid, "VLDCFPGO ('C', 'STR')")      //"0013 - Telefone do Contribuinte"    
	aAdd (aListBox, OemToAnsi ("0014 - Utilizou o Benefício Fiscal condicionado à contrib. ao PROTEGE no Período?")) ; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi("0014 - Utilizou o Benefício Fiscal condicionado à contrib. ao PROTEGE no Período?")) ; 	aAdd (aValid, "VLDCFPGO ('C', 'STR')") 
	
	For nI := 1 To (Len (aListBox))
		aListBox [nI]	:=	OemToAnsi (aListBox [nI])
		aMsg [nI]		:=	OemToAnsi (aMsg [nI])
	Next (nI)                
	//
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le informacoes do arquivo de configuracao DPIGO?.CFP   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Load (cCfpDia)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa ListBox com opcoes para o array da configuracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cBarra	:=	"Parametros adicionais da DPI Goias"	//"Parametros adicionais da DPI Goias"	
	cTitJan	:=	"DPI - GO"	//"DPI - GO"
	
	//
	Define MSDialog oDlgGet Title OemToAnsi (cBarra) From 180, 110 To 550, 700 Pixel Of oMainWnd
	@ 010, 020 Say OemToAnsi (cTitJan) Size 140, 007 Of oDlgGet Pixel
	@ 026, 018 To 155, 277 LABEL "" OF oDlgGet Pixel
	@ 033, 022 ListBox oListBox Var cVar Fields Header "" On DBLCLICK (List (oListBox)) Size 250, 115 Pixel
	//	
	oListBox:SetArray (aListBox)
    oListBox:bLine := {||{aListBox[oListBox:nAt]}}
	//
	Define SButton From 165, 220 Type 1 Action (nOpca := 1, oDlgGet:End ()) Enable Of oDlgGet
	Define SButton From 165, 248 Type 2 Action (nOpca := 2, oDlgGet:End ()) Enable Of oDlgGet
	//
	Activate MSDialog oDlgGet Centered
	//
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava itens no arquivo de configuracao DPIGO?.CFP   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nOpcA==1)
		GravaIt (cCfpDia)
	Endif
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Load      ³ Autor ³Thiago Galvao Silveira ³ Data ³27.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Carrega conteudo do arquivo ini passado como parametro.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet (.T.)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC -> Arquivo .CFP a ser criado.                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Load (ArqIni)
	Local nI			:=	0
	Local cConteudo	:=	""
	Local lRet		:=	.T.
	//	
	If (File (ArqIni))
		For nI := 1 To (Len (aListBox))
			cConteudo	:=	""
			If (IsDigit (SubStr (aListBox[nI], 2, 4)))
				cConteudo	:=	Ler (ArqIni, Substr (aListBox[nI], 2, 4))
				If (Len (cConteudo)<254)
					cConteudo	:=	cConteudo+Space (254-Len (cConteudo))
				EndIf
			Endif
			aAdd (aConteudo, cConteudo)
		Next
	Else
		For nI := 1 To (Len (aListBox))
			aAdd (aConteudo, Space (254))
		Next
	Endif
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GravaIt   ³ Autor ³Thiago Galvao Silveira ³ Data ³27.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Grava arquivo INI.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet (.T.)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC -> Arquivo .CFP a ser criado.                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GravaIt (ArqIni)
	Local	cArqBkp	:=	StrTran (ArqIni, ".CFP", ".#CF")
	Local	aGravar	:=	{}
	Local	nI		:=	0
	Local	lRet	:=	.T.
	//
	If File(cArqBkp)
		Ferase(cArqBkp)
	Endif
	FRename(ArqIni,cArqBkp)
	nHandle	:=	MSFCREATE(ArqIni)
	//
	For nI := 1 To (Len (aListBox))
		If (IsDigit (Substr (aListBox[nI], 2, 4)))
			aAdd (aGravar, "["+Substr (aListBox[nI], 2, 4)+"]="+Rtrim (aConteudo[nI])+Chr(13)+Chr(10))
		EndIf
	Next
	For nI := 1 To (Len (aGravar))
		FWrite (nHandle, aGravar[nI], Len(aGravar[nI]))
	Next
	FClose(nHandle)
Return (lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³List      ³ Autor ³Thiago Galvao Silveira ³ Data ³27.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Atualiza parametro clicando.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet (.T.)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO -> oListBox = Objeto listbox.                          ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function List (oListBox)
	Local oDlgGet2
	Local nOpcaGet	:=	2
	Local lUpdated	:=	.F.
	Local bValid
    Local oOpcoes
	Local cOpcao    := ""
	Local aOpcao    := {}
	Local lCombo    := .F.
	Local lRet		:=	.T.  
	Private cCampo	:=	"cCpoItem"
	//
	nAt	:=	oListBox:nAt
	//
	Private cValid	:=	"{||"+aValid[nAt]+"}"
	//
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Define opcoes do ComboBox                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
   	If Substr(aListBox[nAt],1,4) == "0005"
   		aOpcao    := {"1 - Fiscal","2 - Contábil"}
        lCombo    := .T.
   	ElseIf Substr(aListBox[nAt],1,4) == "0014"
          aOpcao    := {"1 - Sim","2 - Não"}
	      lCombo    := .T.
    EndIf
	
	If (aSel[nAt])
		&cCampo	:=	aConteudo[nAt]
		bValid	:=	&(cValid)
		//
		Define MSDialog oDlgGet2 Title aMsg[nAt] From  300,100 To 400,620 Pixel Of oListBox
		@ 08, 20 To 27, 237 LABEL "" Of oDlgGet2 Pixel
  		If lCombo
		   @ 15, 24 ComboBox &cCampo items aOpcao size 210,08 of oDlgGet2 pixel
		Else
		   @ 15, 24 MSGet &cCampo Picture "@!" Valid Eval (bValid) Size 210, 08 Of oDlgGet2 Pixel
		EndIf  
        //
		Define SButton From 032, 182 Type 1 Action (lUpdated:=.T.,oDlgGet2:End ()) Enable Of oDlgGet2
		Define SButton From 032, 210 Type 2 Action (lUpdated:=.F.,oDlgGet2:End ()) Enable Of oDlgGet2
		//
		Activate MSDialog oDlgGet2 Centered
		//
		If (lUpdated)
			aConteudo[nAt]	:=	StrTran (&cCampo,'"',"'")
		Endif
	Endif
Return (lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Ler       ³ Autor ³Thiago Galvao Silveira ³ Data ³27.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Le o CFP.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet (.T.)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL -> lEnd                                                ³±±
±±³          ³ExpC -> cCpo                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ler (cArqIni, cCPO, lEnd)
	Local cIni		:=	""
	Local cConteudo	:=	""
	Local nI		:=	0
	//
	lEnd := If (lEnd==NIL, .F., lEnd)
	cCPO := "["+cCPO+"]="
	//
	If !File (cArqIni)
		Help (" ",1,"DPIGO?.CFP")
		lContinua	:=	.F.
		lEnd		:=	.T.
		Return (cIni)
	Else
		cConteudo	:=	MemoRead (cArqIni)
		nLinhas		:=	MlCount (cConteudo, 254)
		//
		For nI := 1 To nLinhas
			cLinha	:=	AllTrim (MemoLine (cConteudo, 254, nI))
			If (cCPO$cLinha)
				cIni := SubStr (cLinha, 8)
				Exit
			Endif
		Next
	Endif
Return(cIni)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³VLDCFPGO  ³ Autor ³Thiago Galvao Silveira ³ Data ³27.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Valida string do CFP.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet (.T./.F.)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC -> cTipo - Tipo do campo.                              ³±±
±±³          ³ExpC -> cCampo - Campo a ser tratado.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function VldCfpGO (cTipo, cCampo)
	Local	lRet		:=	.T.
	Local	cConteudo	:=	&(ReadVar())
	Local	nI			:=	0
	//
	Default	cTipo	:=	""
	Default	cCampo	:=	""
	//
	cConteudo	:=	Alltrim (cConteudo)
	//
	If (cTipo=="N")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Avalia valores numericos                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !(Isdigit (SubStr (cConteudo, nI, 1)))
			lRet	:=	.F.
		Endif
	ElseIf cTipo=="D"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Avalia datas.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		If (CToD (cConteudo)==CToD (Space (8)))
		   lRet	:=	.F.
		Endif
	EndIf
	//
	If (cCampo=="VALOR")
		If (Len (AllTrim (cConteudo))>16) .OR. !("."$((cConteudo)))
		   Help (" ", 1, "VALOR INVALIDO",,"Inserir Valor no formato 9999999999999.99", 3, 0)	//"Inserir Valor no formato 9999999999999.99"
		   lRet	:=	.F.
		Endif
	ElseIf (cCampo=="NUM")
		If (Len (AllTrim (cConteudo))>3) .OR. ("."$((cConteudo)))
		   Help (" ", 1, "VALOR INVALIDO",,"Inserir Valor no formato 999", 3, 0)	//"Inserir Valor no formato 999"
		   lRet	:=	.F.
		Endif
	EndIf	
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³LeCfp     ³ Autor ³Thiago Galvao Silveira ³ Data ³27.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta o CFP em um array para ser utilizado no INI.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> aRet - array conteudo CFP.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC -> cArquivo - Arquivo CFP.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function LeCfp (cArquivo)
	Local	cConteudo	:= MemoRead (cArquivo)
	Local	nLinhas		:= MlCount (cConteudo, 254)
	Local	nI			:= 0
	Local	aRet		:= {}
	//
	For nI := 1 To nLinhas
		cLinha	:=	AllTrim (MemoLine (cConteudo, 254, nI))
		aAdd (aRet, {SubStr (cLinha, 2, 3), SubStr (cLinha, 8)})
	Next
Return (aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³STRConv   ³ Autor ³Thiago Galvao Silveira ³ Data ³27.01.2004³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Converte um campo para o formato STR                       ³±±	
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIS                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function STRConv(cCampo,nTamanho,lComma)

Default cCampo   := ""  // Campo a ser convertido 
Default nTamanho := 0   // Tamanho do Campo a ser convertido
Default lComma   := .F.

IF valtype(cCampo)<>"C"
   IF valtype(cCampo)=="D"
      cCampo:= DtoS(cCampo)
      cCampo:= substr(cCampo,7,2)+"/"+substr(cCampo,5,2)+"/"+substr(cCampo,1,4)
   Else
      cCampo:= Alltrim(str(cCampo)) 
   EndIf
Else
   cCampo:= Alltrim(cCampo)
EndIf

If lComma                           
   cCampo := StrTran(cCampo,".",",") 
   cCampo := Replicate(" ",nTamanho-Len(cCampo))+cCampo 
Else                                                   
   cCampo := cCampo+Replicate(" ",nTamanho-Len(cCampo))
EndIf

Return(cCampo)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AglutMun   ³ Autor ³Luciana P. Munhoz      ³ Data ³ 15.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Aglutina os valores das movimentações de Entrada             ³±±
±±³          |e Prestações de Serviços (SD2) por município e produto/serv. |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AglutMun(dDtInicial, dDtFinal)
	Local aValor		:= {}       
	Local aCampos  		:= {}
		
	Local cMunA1		:= GetNewPar("MV_DPIMUN1","")
	Local cMunA2		:= GetNewPar("MV_DPIMUN2","")
	Local cMunic 		:= ""        
	Local cProd			:= GetNewPar("MV_DPIPROD","")
	Local cServ			:= GetNewPar("MV_DPISERV","")
	Local cProduto		:= ""
	Local cAliasSD1		:= "SD1"
	Local cAliasSD2		:= "SD2"
	Local cAliasSB5		:= "SB5"
	Local cMensagem		:= "" 
	Local cTitulo		:= ""
    Local cHelp			:= ""	
	                                         
	Local nTot			:= 0
	Local nMunA1		:= Iif(!Empty(cMunA1),SA1->(FieldPos((cMunA1))),0)      
	Local nMunA2		:= Iif(!Empty(cMunA2),SA2->(FieldPos((cMunA2))),0)
	Local nProd			:= Iif(!Empty(cProd),SB5->(FieldPos((cProd))),0)
	Local nServ			:= Iif(!Empty(cServ),SB5->(FieldPos((cServ))),0)
	Local nY
	Local nZ
			                     
	Local dDtEstIni		:= 	CTOD("01/01/"+StrZero(Year(dDtInicial),4))
	Local dDtEstFim		:=	CTOD("31/12/"+StrZero(Year(dDtInicial),4))	
	
	#IFDEF TOP
		Local nX		:= 0     
		Local aStruSD1	:= {}                                       
		Local aStruSD2	:= {}
		Local lQuery	:= .F.
	#ELSE
		Local cChave	:= ""
	#ENDIF
	
	If Empty(cMunA1) .Or. nMunA1 == 0
		cTitulo			:= STR0001 		//"Parâmetro não existe"
		cMensagem		:= STR0002 		//"O parâmetro MV_DPIMUN1 não está definido no dicionário de dados ou o seu conteúdo é inválido. "
		cMensagem   	+= STR0003 		//"Para que a rotina continue corretamente, "
		cMensagem		+= STR0004 		//"será necessário respeitar a solução proposta abaixo."
		cHelp			:= STR0005 		//"Incluir o parâmetro MV_DPIMUN1 na tabela SX6 com a seguinte estrutura: "
		cHelp			+= STR0006 		//"<campo da tabela SA1 que indica o codigo do município>"
		cHelp			+= STR0007 		//" Para maiores referências, consultar a documentação que acompanha a rotina."
		xMagHelpFis(cTitulo,cMensagem,cHelp)
	Endif     
	
	If Empty(cMunA2) .Or. nMunA2 == 0
		cTitulo			:= STR0001 		//"Parâmetro não existe"
		cMensagem		:= STR0008 		//"O parâmetro MV_DPIMUN2 não está definido no dicionário de dados ou o seu conteúdo é inválido. "
		cMensagem   	+= STR0003 		//"Para que a rotina continue corretamente, "
		cMensagem		+= STR0004 		//"será necessário respeitar a solução proposta abaixo."
		cHelp			:= STR0009 		//"Incluir o parâmetro MV_DPIMUN2 na tabela SX6 com a seguinte estrutura: "
		cHelp			+= STR0010 		//"<campo da tabela SA2 que indica o codigo do município>"
		cHelp			+= STR0007 		//" Para maiores referências, consultar a documentação que acompanha a rotina."
		xMagHelpFis(cTitulo,cMensagem,cHelp)
	Endif

	If Empty(cProd) .Or. nProd == 0
		cTitulo			:= STR0001 		//"Parâmetro não existe"
		cMensagem		:= STR0011 		//"O parâmetro MV_DPIPROD não está definido no dicionário de dados ou o seu conteúdo é inválido. "
		cMensagem   	+= STR0003 		//"Para que a rotina continue corretamente, "
		cMensagem		+= STR0004 		//"será necessário respeitar a solução proposta abaixo."
		cHelp			:= STR0012 		//"Incluir o parâmetro MV_DPIPROD na tabela SX6 com a seguinte estrutura: "
		cHelp			+= STR0013 		//"<campo da tabela SB5 que indica o codigo do Produto>"
		cHelp			+= STR0007 		//" Para maiores referências, consultar a documentação que acompanha a rotina."
		xMagHelpFis(cTitulo,cMensagem,cHelp)
	Endif

	If Empty(cServ) .Or. nServ == 0
		cTitulo			:= STR0001 		//"Parâmetro não existe"
		cMensagem		:= STR0014 		//"O parâmetro MV_DPISERV não está definido no dicionário de dados ou o seu conteúdo é inválido. "
		cMensagem   	+= STR0003 		//"Para que a rotina continue corretamente, "
		cMensagem		+= STR0004 		//"será necessário respeitar a solução proposta abaixo."
		cHelp			:= STR0015 		//"Incluir o parâmetro MV_DPISERV na tabela SX6 com a seguinte estrutura: "
		cHelp			+= STR0016 		//"<campo da tabela SB5 que indica o codigo do Serviço>"
		cHelp			+= STR0007 		//" Para maiores referências, consultar a documentação que acompanha a rotina."
		xMagHelpFis(cTitulo,cMensagem,cHelp)
	Endif    

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processamento das Entradas por Municipio                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If !Empty(cProd) .And. nProd <> 0
		
		dbSelectArea("SD1")
		dbSetOrder(1)
		ProcRegua(LastRec())
		#IFDEF TOP
		    If TcSrvType()<>"AS/400"
		    	lQuery	  := .T.       
				cAliasSD1 := "SD1_DPI"
				aStruSD1  := SD1->(dbStruct())
				cQuery := "SELECT SD1.D1_TOTAL, SD1.D1_COD, SD1.D1_FORNECE, SD1.D1_LOJA, SB5." + cProd + " "
				cQuery += "FROM " + RetSqlName("SD1") + " SD1, " + RetSqlName("SB5") + " SB5 "
				cQuery += "WHERE SD1.D1_FILIAL='" + xFilial("SD1") + "' AND "
				cQuery += "SD1.D1_DTDIGIT >= '" + Dtos(dDtEstIni) + "' AND "
				cQuery += "SD1.D1_DTDIGIT <= '" + Dtos(dDtEstFim) + "' AND "                
				cQuery += "SD1.D1_CF LIKE '1%' AND "
				cQuery += "NOT SD1.D1_TIPO IN ('S','D','B') AND "
				cQuery += "SD1.D1_FORMUL = 'S' AND "
	   			cQuery += "SB5." + cProd + " >= '01' AND SB5." + cProd + " <= '31' AND "
	   			cQuery += "SB5.B5_FILIAL='"+xFilial("SB5")+"' AND SD1.D1_COD=SB5.B5_COD "
				cQuery += "ORDER BY SB5." + cProd
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD1)
			
				For nX := 1 To len(aStruSD1)
					If aStruSD1[nX][2] <> "C" .And. FieldPos(aStruSD1[nX][1])<>0
						TcSetField(cAliasSD1,aStruSD1[nX][1],aStruSD1[nX][2],aStruSD1[nX][3],aStruSD1[nX][4])
					EndIf
				Next nX
				dbSelectArea(cAliasSD1)	
			Else
		#ENDIF
			    cIndex    := CriaTrab(NIL,.F.)
			    cCondicao := 'D1_FILIAL == "' + xFilial("SD1") + '" .And. '
			   	cCondicao += 'DTOS(D1_DTDIGIT) >= "' + DTOS(dDtEstIni) + '" '
			   	cCondicao += '.And. DTOS(D1_DTDIGIT) <= "' + DTOS(dDtEstFim) + '" '
	   		   	cCondicao += '.And. SUBSTR(D1_CF,1,1) == "1" '
	   		   	cCondicao += '.And. ! D1_TIPO $ ("SDB") '
	   		   	cCondicao += '.And. D1_FORMUL == "S" '
			    IndRegua(cAliasSD1,cIndex,SD1->(IndexKey()),,cCondicao)
			    nIndex := RetIndex("SD1")
				#IFNDEF TOP
					dbSetIndex(cIndex+OrdBagExt())
				#ENDIF    
				dbSelectArea("SD1")
			    dbSetOrder(nIndex+1)
			    dbSelectArea(cAliasSD1)
			    ProcRegua(LastRec())
		    	dbGoTop()
		#IFDEF TOP
			Endif                                           
		#ENDIF
	
		Do While !(cAliasSD1)->(Eof())
	                                                                                         
			If ! lQuery    
				If 	!(cAliasSB5)->(dbSeek(xFilial("SB5")+((cAliasSD1)->D1_COD))) .And. AllTrim((cAliasSB5)->&(cProd))=="" .And.;
					(cAliasSB5)->&(cProd) < "01" .And. (cAliasSB5)->&(cProd) > "31" 	
					(cAliasSD1)->(dbSkip())
					Loop			
				Endif
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Fornecedor        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMunic 		:= ""  
			
			If ! SA2->(dbSeek(xFilial("SA2")+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA))
				(cAliasSD1)->(dbSkip())
				Loop
			Else
				If nMunA2 > 0
					cMunic := SA2->(FieldGet(nMunA2))
				Endif
			Endif
			
			//Tratamento para evitar type mismatch
			If ValType(cMunic) == "N"
				cMunic := AllTrim(Str(cMunic))
			EndIf
		 	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Produto           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cProduto	:= ""  
			
			If ! SB5->(dbSeek(xFilial("SB5")+(cAliasSD1)->D1_COD))
				(cAliasSD1)->(dbSkip())
				Loop
			Else
				If nProd > 0
					cProduto := SB5->(FieldGet(nProd))
				Endif                                                  
			Endif
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Incluindo dados no Array                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If (nScan := aScan(aValor,{|x| x[01]==cMunic}) > 0)
				nScan := aScan(aValor,{|x| x[01]==cMunic})				
				aValor[nScan][Val(cProduto)+1] += (cAliasSD1)->D1_TOTAL
			Else
				AADD(aValor,{cMunic,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})	
				nScan := aScan(aValor,{|x| x[01]==cMunic})
				aValor[nScan][Val(cProduto)+1] := (cAliasSD1)->D1_TOTAL
			Endif

			(cAliasSD1)->(dbSkip())
		Enddo   			
			
	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui area de trabalho utilizada - SD1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lQuery
			RetIndex("SD1")	
			dbClearFilter()	
			Ferase(cIndex+OrdBagExt())
		Else
			dbSelectArea(cAliasSD1)
			dbCloseArea()
		Endif		
	Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Processamento das Prestações de Serviços por Municipio                    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If !Empty(cServ) .And. nServ <> 0
		dbSelectArea("SD2")
		dbSetOrder(1)
		ProcRegua(LastRec())
		#IFDEF TOP
		    If TcSrvType()<>"AS/400"
		    	lQuery	  := .T.       
				cAliasSD2 := "SD2_DPI"
				aStruSD2  := SD2->(dbStruct())
				cQuery := "SELECT SD2.D2_TOTAL, SD2.D2_COD, SD2.D2_CLIENTE, SD2.D2_LOJA, SB5." + cServ + " "
				cQuery += "FROM " + RetSqlName("SD2") + " SD2, " + RetSqlName("SB5") + " SB5 "
				cQuery += "WHERE SD2.D2_FILIAL='" + xFilial("SD2") + "' AND "
				cQuery += "SD2.D2_EMISSAO >= '" + Dtos(dDtEstIni) + "' AND "
				cQuery += "SD2.D2_EMISSAO <= '" + Dtos(dDtEstFim) + "' AND "                
				cQuery += "SD2.D2_CF LIKE '5%' AND "
	   			cQuery += "SB5." + cServ + " >= '01' AND SB5." + cProd + " <= '31' AND "
	   			cQuery += "SB5.B5_FILIAL='" +xFilial("SB5")+ "' AND SD2.D2_COD=SB5.B5_COD "
				cQuery += "ORDER BY SD2.D2_COD "
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD2)
			
				For nX := 1 To len(aStruSD2)
					If aStruSD2[nX][2] <> "C" .And. FieldPos(aStruSD2[nX][1])<>0
						TcSetField(cAliasSD2,aStruSD2[nX][1],aStruSD2[nX][2],aStruSD2[nX][3],aStruSD2[nX][4])
					EndIf
				Next nX
				dbSelectArea(cAliasSD2)	
			Else
		#ENDIF
			    cIndex    := CriaTrab(NIL,.F.)
			    cCondicao := 'D2_FILIAL == "' + xFilial("SD2") + '" .And. '
			   	cCondicao += 'DTOS(D2_EMISSAO) >= "' + DTOS(dDtEstIni) + '" '
			   	cCondicao += '.And. DTOS(D2_EMISSAO) <= "' + DTOS(dDtEstFim) + '" '
	   		   	cCondicao += '.And. SUBSTR(D2_CF,1,1) == "5" '
			    IndRegua(cAliasSD2,cIndex,SD2->(IndexKey()),,cCondicao)
			    nIndex := RetIndex("SD2")
				#IFNDEF TOP
					dbSetIndex(cIndex+OrdBagExt())
				#ENDIF    
				dbSelectArea("SD2")
			    dbSetOrder(nIndex+1)
			    dbSelectArea(cAliasSD2)
			    ProcRegua(LastRec())
		    	dbGoTop()
		#IFDEF TOP
			Endif                                           
		#ENDIF
	
		Do While ! (cAliasSD2)->(Eof())
			If !lQuery    
				If 	!(cAliasSB5)->(dbSeek(xFilial("SB5")+(cAliasSD2)->D2_COD)) .And. AllTrim((cAliasSB5)->&(cServ))=="" .And.;
					(cAliasSB5)->&(cServ) > "31"	
					(cAliasSD2)->(dbSkip())
					Loop			
				Endif
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Cliente           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cMunic 		:= ""  
			
			If ! SA1->(dbSeek(xFilial("SA1")+(cAliasSD2)->D2_CLIENTE+(cAliasSD2)->D2_LOJA))
				(cAliasSD2)->(dbSkip())
				Loop
			Else
				If nMunA1 > 0
					cMunic := SA1->(FieldGet(nMunA1))
				Endif
			Endif
			
			//Tratamento para evitar type mismatch
			If ValType(cMunic) == "N"
				cMunic := AllTrim(Str(cMunic))
			EndIf
		 	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Serviço           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cProduto	:= ""  
			
			If ! SB5->(dbSeek(xFilial("SB5")+(cAliasSD2)->D2_COD))
				(cAliasSD2)->(dbSkip())
				Loop
			Else
				If nServ > 0
					cProduto := SB5->(FieldGet(nServ))
				Endif
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Incluindo dados no Array                   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
			If (nScan := aScan(aValor,{|x| x[01]==cMunic}) > 0)
				nScan := aScan(aValor,{|x| x[01]==cMunic})
				aValor[nScan][Val(cProduto)+1] += (cAliasSD2)->D2_TOTAL
			Else
				AADD(aValor,{cMunic,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0})	
				nScan := aScan(aValor,{|x| x[01]==cMunic})
				aValor[nScan][Val(cProduto)+1] := (cAliasSD2)->D2_TOTAL
			Endif

 			(cAliasSD2)->(dbSkip())
		Enddo     
		
	  	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclui area de trabalho utilizada - SD2³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lQuery
			RetIndex("SD2")	
			dbClearFilter()	
			Ferase(cIndex+OrdBagExt())
		Else
			dbSelectArea(cAliasSD2)
			dbCloseArea()
		Endif		
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montando o arquivo temporário              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nChave 		:= 0              
	nContador	:= 1
	
	AADD(aCampos,{"CHAVE","N",5,0})               
	AADD(aCampos,{"REGISTRO","C",100,0})

  	cArqTrb  := CriaTrab(aCampos,.T.)           
   	dbUseArea(.T.,__LocalDriver,cArqTrb,"IPM",.T.,.F.)
   	IndRegua("IPM",cArqTrb,"CHAVE")
	DbSelectArea("IPM")

 	If ! Empty(aValor)
	 	For nY := 1 To Len(aValor) 
		// Grava apenas 1 registro por linha
			RecLock("IPM",.T.)
			IPM->CHAVE		:= nChave++
			IPM->REGISTRO	:= Alltrim(Str(nContador)) + "~" + IIf(Empty(aValor[nY][01]),"0",AllTrim(aValor[nY][01])) + "~"
			MsUnLock()
			
			For nZ := 2 To 32
				RecLock("IPM",.T.)
				IPM->CHAVE		:= nChave++
				If (aValor[nY][nZ]) > 0
					IPM->REGISTRO 	:= Alltrim(Str(nContador)) + "~" + Alltrim(Transform(aValor[nY][nZ],"@E 99999999999999.99")) + "~"
				Else
					IPM->REGISTRO 	:= Alltrim(Str(nContador)) + "~0~"
				Endif
				MsUnLock()
			Next
			nContador++
		Next              
	Endif	
	                                                	
Return ()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AglutUFS   ³ Autor ³Luciana P. Munhoz      ³ Data ³ 15.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Aglutina os valores de Saidas de Mercadorias ou Serviços por ³±±
±±³          |Unidade da Federação de Destino.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AglutUFS(dDtInicial, dDtFinal)
	Local aSaidas	:= {}
	Local aCampos  	:= {}
		
	Local cResume 	:= ""
	
	Local nICMST	:= 0
	Local nZ, nY
	
	Local dDtEstIni	:= 	CTOD("01/01/"+StrZero(Year(dDtInicial),4))
	Local dDtEstFim	:=	CTOD("31/12/"+StrZero(Year(dDtInicial),4))	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processamento por Unidade de Federacao                          	       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	
	cResume := ResumeF3("IC",dDtEstIni,dDtEstFim,"*",.F.,.T.,1,.F.,2,Nil,Nil,{},{},"",.T.,"ICS",.T.,.F.,.T.,,,,,.F.,)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criando o Array          	                                   	       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	
   		AADD(aSaidas,{"AC",0,0,0,0,0,0})	
		AADD(aSaidas,{"AL",0,0,0,0,0,0})	
		AADD(aSaidas,{"AP",0,0,0,0,0,0})	
		AADD(aSaidas,{"AM",0,0,0,0,0,0})			
		AADD(aSaidas,{"BA",0,0,0,0,0,0})	
		AADD(aSaidas,{"CE",0,0,0,0,0,0})	
		AADD(aSaidas,{"DF",0,0,0,0,0,0})	
		AADD(aSaidas,{"ES",0,0,0,0,0,0})	
		AADD(aSaidas,{"MA",0,0,0,0,0,0})	
		AADD(aSaidas,{"MT",0,0,0,0,0,0})	
		AADD(aSaidas,{"MS",0,0,0,0,0,0})	
		AADD(aSaidas,{"MG",0,0,0,0,0,0})	
		AADD(aSaidas,{"PA",0,0,0,0,0,0})
		AADD(aSaidas,{"PB",0,0,0,0,0,0})																	
		AADD(aSaidas,{"PR",0,0,0,0,0,0})	
		AADD(aSaidas,{"PE",0,0,0,0,0,0})
		AADD(aSaidas,{"PI",0,0,0,0,0,0})	
		AADD(aSaidas,{"RN",0,0,0,0,0,0})	
		AADD(aSaidas,{"RS",0,0,0,0,0,0})	
		AADD(aSaidas,{"RJ",0,0,0,0,0,0})	
		AADD(aSaidas,{"RO",0,0,0,0,0,0})	
		AADD(aSaidas,{"RR",0,0,0,0,0,0})	
		AADD(aSaidas,{"SC",0,0,0,0,0,0})	
		AADD(aSaidas,{"SP",0,0,0,0,0,0})	
		AADD(aSaidas,{"SE",0,0,0,0,0,0})			                                    
		AADD(aSaidas,{"TO",0,0,0,0,0,0})			
		AADD(aSaidas,{"GO",0,0,0,0,0,0})	
		AADD(aSaidas,{"EX",0,0,0,0,0,0})	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processamento dos Valores	                                   	       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  		
		
	DbSelectArea("ICS")
	DbGoTop()

    Do While ! ICS->(Eof())         
		If ! Left(ICS->CFOP,1) $ "567"
			ICS->(dbSkip())
			Loop			
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Incluindo dados no Array                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If (nScan := aScan(aSaidas,{|x| x[01]==ICS->UF}) > 0)
			nScan := aScan(aSaidas,{|x| x[01]==ICS->UF})
			aSaidas[nScan][2] += ICS->VALCONNC
			aSaidas[nScan][3] += ICS->VALCONC
			aSaidas[nScan][4] += ICS->BASEICNC
			aSaidas[nScan][5] += ICS->BASEICC
			aSaidas[nScan][6] += ICS->OUTRICM+ICS->ISENICM
			aSaidas[nScan][7] += ICS->ICMSRET
		Endif
		ICS->(dbSkip())
	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montando o arquivo temporário              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nChave 		:= 0              
	         
	AADD(aCampos,{"CHAVE","N",5,0})               
	AADD(aCampos,{"REGISTRO","C",100,0})

  	cArqTrb  := CriaTrab(aCampos,.T.)           
   	dbUseArea(.T.,__LocalDriver,cArqTrb,"SAI",.T.,.F.)
   	IndRegua("SAI",cArqTrb,"CHAVE")
	DbSelectArea("SAI")
	
 	If ! Empty(aSaidas)
	 	For nY := 1 To Len(aSaidas) 
			// Grava apenas 1 registro por linha
			For nZ := 2 To 7
				RecLock("SAI",.T.)
				SAI->CHAVE	:= nChave++
				If (aSaidas[nY][nZ]) > 0
					SAI->REGISTRO 	:= Alltrim(Transform(aSaidas[nY][nZ],"@E 99999999999999.99")) + "~"
				Else
					SAI->REGISTRO 	:= "0~"
				Endif
				MsUnLock()
			Next
		Next         
	Endif	

Return Nil
                               

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AglutUFE	 ³ Autor ³Luciana P. Munhoz      ³ Data ³ 15.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Aglutina os valores de Entradas de Mercadorias ou Serviços   ³±±
±±³          |por Unidade da Federação de Origem.                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AglutUFE(dDtInicial, dDtFinal, ArqIni)
	Local aEntradas	:= {}
	Local aCampos  	:= {}
	Local aCpf		:= {}
		
	Local cResume 	:= ""
	
	Local nICMST	:= 0
	Local nZ, nY
	
	Local dDtEstIni	:= 	CTOD("01/01/"+StrZero(Year(dDtInicial),4))
	Local dDtEstFim	:=	CTOD("31/12/"+StrZero(Year(dDtInicial),4))	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processamento por Unidade de Federacao                          	       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	
	cResume := ResumeF3("IC",dDtEstIni,dDtEstFim,"*",.F.,.T.,1,.F.,2,Nil,Nil,{},{},"",.T.,"ICE",.T.,.F.,.T.,,,,,.F.,)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Criando o Array          	                                   	       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	
   		AADD(aEntradas,{"AC",0,0,0,0,0,0})	
		AADD(aEntradas,{"AL",0,0,0,0,0,0})	
		AADD(aEntradas,{"AP",0,0,0,0,0,0})	
		AADD(aEntradas,{"AM",0,0,0,0,0,0})			
		AADD(aEntradas,{"BA",0,0,0,0,0,0})	
		AADD(aEntradas,{"CE",0,0,0,0,0,0})	
		AADD(aEntradas,{"DF",0,0,0,0,0,0})	
		AADD(aEntradas,{"ES",0,0,0,0,0,0})	
		AADD(aEntradas,{"MA",0,0,0,0,0,0})	
		AADD(aEntradas,{"MT",0,0,0,0,0,0})	
		AADD(aEntradas,{"MS",0,0,0,0,0,0})	
		AADD(aEntradas,{"MG",0,0,0,0,0,0})	
		AADD(aEntradas,{"PA",0,0,0,0,0,0})
		AADD(aEntradas,{"PB",0,0,0,0,0,0})																	
		AADD(aEntradas,{"PR",0,0,0,0,0,0})	
		AADD(aEntradas,{"PE",0,0,0,0,0,0})
		AADD(aEntradas,{"PI",0,0,0,0,0,0})	
		AADD(aEntradas,{"RN",0,0,0,0,0,0})	
		AADD(aEntradas,{"RS",0,0,0,0,0,0})	
		AADD(aEntradas,{"RJ",0,0,0,0,0,0})	
		AADD(aEntradas,{"RO",0,0,0,0,0,0})	
		AADD(aEntradas,{"RR",0,0,0,0,0,0})	
		AADD(aEntradas,{"SC",0,0,0,0,0,0})	
		AADD(aEntradas,{"SP",0,0,0,0,0,0})	
		AADD(aEntradas,{"SE",0,0,0,0,0,0})			                                    
		AADD(aEntradas,{"TO",0,0,0,0,0,0})			
		AADD(aEntradas,{"GO",0,0,0,0,0,0})	
		AADD(aEntradas,{"EX",0,0,0,0,0,0})	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processamento dos Valores	                                   	       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
	
	DbSelectArea("ICE")
	DbGoTop()
	
	// Le o CFP
	aCfp := DPIGO (2) 
	
	Do While ! ICE->(Eof())         
		If ! Left(ICE->CFOP,1) $ "123"
			ICE->(dbSkip())
			Loop			
		Endif
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Incluindo dados no Array                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		If (nScan := aScan(aEntradas,{|x| x[01]==ICE->UF}) > 0)
			nScan := aScan(aEntradas,{|x| x[01]==ICE->UF})
			aEntradas[nScan][2] += ICE->VALCONT
			aEntradas[nScan][3] += ICE->BASEICM
			aEntradas[nScan][4] += ICE->OUTRICM+ICE->ISENICM

		    If AllTrim(ICE->CFOP) $ Alltrim(aCfp[8][2])
				aEntradas[nScan][5] += ICE->ICMSRET
				aEntradas[nScan][6] += 0
			Else
				aEntradas[nScan][5] += 0
				aEntradas[nScan][6] += ICE->ICMSRET			
			Endif
		Endif
		ICE->(dbSkip())
	Enddo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montando o arquivo temporário              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nChave 		:= 0              

	AADD(aCampos,{"CHAVE","N",5,0})               
	AADD(aCampos,{"REGISTRO","C",100,0})

  	cArqTrb  := CriaTrab(aCampos,.T.)           
   	dbUseArea(.T.,__LocalDriver,cArqTrb,"ENT",.T.,.F.)
   	IndRegua("ENT",cArqTrb,"CHAVE")
	DbSelectArea("ENT")

 	If ! Empty(aEntradas)
	 	For nY := 1 To Len(aEntradas) 
			// Grava apenas 1 registro por linha
			For nZ := 2 To 6
				RecLock("ENT",.T.)
				ENT->CHAVE	:= nChave++
				If (aEntradas[nY][nZ]) > 0
					ENT->REGISTRO 	:= Alltrim(Transform(aEntradas[nY][nZ],"@E 99999999999999.99")) + "~"
				Else
					ENT->REGISTRO 	:= "0~"
				Endif
				MsUnLock()
			Next
		Next         
	Endif		
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Invent     ³ Autor ³Luciana P. Munhoz      ³ Data ³ 20.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Informações de Inventários Iniciais e Finais.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SIGAFIS                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                                          

/*BEGINDOC
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conforme manual da DPI de GO, a partir de 2010     ³
//³este quadro do inventário será excluído, não sendo ³
//³mais necessária a geração destes dados.            ³      
//³Alteradoi em 16/06/2010 - Patrícia Rajão           ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ENDDOC*/

Function Invent(dDtInicial, dDtFinal)
Local aCampos := {}

Local dDtEstIni	
Local dDtEstFim

Local nY
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula Estoques Iniciais e Finais³   
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

	dDtEstIni		:= 	CTOD("01/01/"+StrZero(Year(dDtInicial),4))
	dDtEstFim		:=	CTOD("31/12/"+StrZero(Year(dDtInicial),4))	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processando o Inventário Inicial      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	aEst := {"EST",""}
	aVal := {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0}
	FsEstInv(aEst,1,.T.,.F.,dDtEstIni,.F.,.F.)
			
	EST->(dbGoTop())
	Do While ! EST->(Eof())

		If EST->SITUACA == "1" // Mercadorias de propriedade do informante e em seu poder.
			Do Case
			Case EST->CLASSFIS $ "10/30/60/70" 	//Substituição Tributária
				aVal[2]	+= EST->CUSTO
			Case EST->CLASSFIS $ "40/41"		//Não Tributadas
				aVal[3]	+= EST->CUSTO
			OtherWise                       	//Tributadas
				aVal[1]	+= EST->CUSTO
			EndCase
		ElseIf EST->SITUACA == "2" // Mercadorias de propriedade do informante e em poder de terceiros.
			Do Case
			Case EST->CLASSFIS $ "10/30/60/70" 	//Substituição Tributária
				aVal[8]	+= EST->CUSTO
			Case EST->CLASSFIS $ "40/41"		//Não Tributadas
				aVal[9]	+= EST->CUSTO
			OtherWise                       	//Tributadas
				aVal[7]	+= EST->CUSTO             
			EndCase
		ElseIf EST->SITUACA == "3" // Estoque de terceiros na empresa (nao deve fazer parte do montante)
			Do Case
			Case EST->CLASSFIS $ "10/30/60/70" 	//Substituição Tributária
				aVal[14]	+= EST->CUSTO
			Case EST->CLASSFIS $ "40/41"		//Não Tributadas
				aVal[15]	+= EST->CUSTO
			OtherWise                       	//Tributadas
				aVal[13]	+= EST->CUSTO
			EndCase
		Endif

		EST->(dbSkip())
	Enddo  
	
	// Excluindo area aberta pela funcao FsEstInv
	FsEstInv(aEst,2,,,dDtEstIni,.F.,.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processando o saldo final do periodo  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FsEstInv(aEst,1,.T.,.F.,dDtEstFim,.F.,.F.)

	EST->(dbGoTop())
	Do While ! EST->(Eof())

		If EST->SITUACA == "1" // Mercadorias de propriedade do informante e em seu poder.
			Do Case
			Case EST->CLASSFIS $ "10/30/60/70" 	//Substituição Tributária
				aVal[5]	+= EST->CUSTO
			Case EST->CLASSFIS $ "40/41"		//Não Tributadas
				aVal[6]	+= EST->CUSTO
			OtherWise                       	//Tributadas
				aVal[4]	+= EST->CUSTO
			EndCase
		ElseIf EST->SITUACA == "2" // Mercadorias de propriedade do informante e em poder de terceiros.
			Do Case
			Case EST->CLASSFIS $ "10/30/60/70" 	//Substituição Tributária
				aVal[11]	+= EST->CUSTO
			Case EST->CLASSFIS $ "40/41"		//Não Tributadas
				aVal[12]	+= EST->CUSTO
			OtherWise                       	//Tributadas
				aVal[10]	+= EST->CUSTO
			EndCase
		ElseIf EST->SITUACA == "3" // Estoque de terceiros na empresa (nao deve fazer parte do montante)
			Do Case
			Case EST->CLASSFIS $ "10/30/60/70" 	//Substituição Tributária
				aVal[17]	+= EST->CUSTO
			Case EST->CLASSFIS $ "40/41"		//Não Tributadas
				aVal[18]	+= EST->CUSTO
			OtherWise                       	//Tributadas
				aVal[16]	+= EST->CUSTO
			EndCase
		Endif

		EST->(dbSkip())
	Enddo  
	
	// Excluindo area aberta pela funcao FsEstInv
	FsEstInv(aEst,2,,,dDtEstFim,.F.,.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montando o arquivo temporário              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	nChave 		:= 0              

	AADD(aCampos,{"CHAVE","N",5,0})               
	AADD(aCampos,{"REGISTRO","C",100,0})

  	cArqTrb  := CriaTrab(aCampos,.T.)           
   	dbUseArea(.T.,__LocalDriver,cArqTrb,"INV",.T.,.F.)
   	IndRegua("INV",cArqTrb,"CHAVE")
	DbSelectArea("INV")

 	If ! Empty(aVal)
	 	For nY := 1 To Len(aVal) 
			// Grava apenas 1 registro por linha
			RecLock("INV",.T.)
			INV->CHAVE	:= nChave++
			If (aVal[nY]) > 0
				INV->REGISTRO 	:= Alltrim(Transform(aVal[nY],"@E 99999999999999.99")) + "~"
			Else
				INV->REGISTRO 	:= "0~"
			Endif
			MsUnLock()
		Next         
	Endif		
Return Nil
