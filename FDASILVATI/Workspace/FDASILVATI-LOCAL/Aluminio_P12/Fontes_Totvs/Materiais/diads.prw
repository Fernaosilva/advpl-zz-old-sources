#Include "Protheus.Ch"
#Include "DiaDs.Ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³fDiaDs    ³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Preparacao do meio-magnetico para o Dia/Ds 7.10 (SEFA/ES) de³±±
±±³          ³25/08/2003.                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN -> nFuncao - Funcao a ser chamada pela principal.      ³±±
±±³          ³ExpC -> String - String qualquer utilizada pelas funcoes.   ³±±
±±³          ³ExpN -> nPosFimCfp - Posicao final do arquivo CFP utilizado ³±±
±±³          ³ pela funcao sfRetCfop().                                   ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function fDiaDs (nFuncao, cString)
	Local	xRet	:=	.T.
	Local	cCfpDia		:=	""
	//
	Default	nFuncao		:=	1
	Default	cString		:=	""
	//
	If (MV_PAR02==1) .Or. (MV_PAR02==2) .Or. (MV_PAR02==4)
		cCfpDia	:=	"DIADS.CFP"
	ElseIf (MV_PAR02==3)
		cCfpDia	:=	"DIADS3.CFP"
	ElseIf (MV_PAR02==5)
		cCfpDia	:=	"DIADS5.CFP"
	EndIf
	//
	If (nFuncao==1)
		xRet	:=	sfDiaDsCfp (cCfpDia)
	ElseIf (nFuncao==2)	
		xRet	:=	sfLeCfp (AllTrim (cCfpDia))
	ElseIf (nFuncao==3)	
		xRet	:=	AllTrim (sfRetCfop (AllTrim (cString)))
	ElseIf (nFuncao==5)	
		xRet	:=	sfCafe ()
	EndIf
	//
Return (xRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³sfDiaDsCfp³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta arquivo CFP com parametros a serem utilizados no      ³±±
±±³          ³DIADS.INI                                                   ³±±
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
Static Function sfDiaDsCfp (cCfpDia)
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
	If (SubStr (AllTrim (Str (MV_PAR02)), 1, 1)$"/1/2/3/4")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³3-Registro de custos e despesas do DIA-ICMS/DS(2002)/DS Industria.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd (aListBox, Upper (OemToAnsi (STR0004)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") //"3-Registro de custos e despesas do DIA-ICMS/DS(2002)/DS Industria."
		aAdd (aListBox, Replicate ("-", Len (STR0004)*1.6)); aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "")
		aAdd (aListBox, OemToAnsi (STR0005))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0005)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0003 - Valor agua!"
		aAdd (aListBox, OemToAnsi (STR0006))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0006)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0004 - Valor energia eletrica!"
		aAdd (aListBox, OemToAnsi (STR0007))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0007)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0005 - Valor telefone!"
		aAdd (aListBox, OemToAnsi (STR0008))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0008)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0006 - Valor aluguel/condominio!"
		aAdd (aListBox, OemToAnsi (STR0009))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0009)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0007 - Valor pro-labore/honorarios!"
		aAdd (aListBox, OemToAnsi (STR0010))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0010)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0008 - Valor tributos federais!"
		aAdd (aListBox, OemToAnsi (STR0011))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0011)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0009 - Valor contribuicoes previdenciarias!"
		aAdd (aListBox, OemToAnsi (STR0012))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0012)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0010 - Valor tributos municipais!"
		aAdd (aListBox, OemToAnsi (STR0013))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0013)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0011 - Valor bruto da folha de pagamento!"
		aAdd (aListBox, OemToAnsi (STR0014))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0014)); 	aAdd (aValid, "sfVldCfp ('C', 'DESC')") 	//"0012 - (1)Descricao outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0015))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0015)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0013 - (1)Valor outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0016))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0016)); 	aAdd (aValid, "sfVldCfp ('C', 'DESC')") 	//"0014 - (2)Descricao outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0017))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0017)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0015 - (2)Valor outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0018))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0018)); 	aAdd (aValid, "sfVldCfp ('C', 'DESC')") 	//"0016 - (3)Descricao outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0019))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0019)); 	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0017 - (3)Valor outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0020))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0020));	aAdd (aValid, "sfVldCfp ('C', 'DESC')") 	//"0018 - (4)Descricao outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0021))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0021));	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0019 - (4)Valor outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0022))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0022));	aAdd (aValid, "sfVldCfp ('C', 'DESC')") 	//"0020 - (5)Descricao outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0023))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0023));	aAdd (aValid, "sfVldCfp ('N', 'VALOR')") 	//"0021 - (5)Valor outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0024))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0024));	aAdd (aValid, "sfVldCfp ('C', 'DESC')") 	//"0022 - (6)Descricao outras despesas!"
		aAdd (aListBox, OemToAnsi (STR0025))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0025));	aAdd (aValid, "sfVldCfp ('N', 'VALOR')")	//"0023 - (6)Valor outras despesas!"
		aAdd (aListBox, "") 	  	 						; aAdd (aSel, .F.); aAdd (aMsg, "")                ;	aAdd (aValid, "")
	EndIf
	//		
	If (SubStr (AllTrim (Str (MV_PAR02)), 1, 1)$"/1/2/4")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³5-Resumo de operacoes da DIA-ICMS/DS(2002)/DS Industria.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd (aListBox, Upper (OemToAnsi (STR0028)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") //"5-Resumo de operacoes da DIA-ICMS/DS(2002)/DS Industria."
		aAdd (aListBox, Replicate ("-", Len (STR0028)*1.6)); aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "")
		aAdd (aListBox, Upper (OemToAnsi (STR0029)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") //"             Entradas no estado."
		aAdd (aListBox, OemToAnsi (STR0030))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0030)); 	aAdd (aValid, "") 	//"0024 - Compras!"
		aAdd (aListBox, OemToAnsi (STR0031))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0031)); 	aAdd (aValid, "") 	//"0025 - Transferencias!"
		aAdd (aListBox, OemToAnsi (STR0032))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0032)); 	aAdd (aValid, "") 	//"0026 - Devolucoes!"
		aAdd (aListBox, OemToAnsi (STR0033))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0033)); 	aAdd (aValid, "") 	//"0027 - Energia eletrica!"
		aAdd (aListBox, OemToAnsi (STR0034))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0034)); 	aAdd (aValid, "") 	//"0028 - Comunicacoes!"
		aAdd (aListBox, OemToAnsi (STR0035))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0035)); 	aAdd (aValid, "") 	//"0029 - Transportes!"
		aAdd (aListBox, OemToAnsi (STR0036))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0036)); 	aAdd (aValid, "") 	//"0030 - Substituicao tributaria!"
		aAdd (aListBox, OemToAnsi (STR0079))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0079)); 	aAdd (aValid, "") 	//"0031 - Sistemas de integracao!"
		aAdd (aListBox, OemToAnsi (STR0080))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0080)); 	aAdd (aValid, "") 	//"0032 - Com fim de exportacao!"
		aAdd (aListBox, OemToAnsi (STR0081))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0081)); 	aAdd (aValid, "") 	//"0033 - Imobilizado/uso ou consumo!"
		aAdd (aListBox, OemToAnsi (STR0082))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0082)); 	aAdd (aValid, "") 	//"0034 - Credito de ICMS!"
		aAdd (aListBox, OemToAnsi (STR0037))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0037)); 	aAdd (aValid, "") 	//"0035 - Outras!"
		aAdd (aListBox, OemToAnsi (STR0133))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0133)); 	aAdd (aValid, "") 	//"0101 - Combustiveis e Lubrificantes!"
		aAdd (aListBox, "") 	  	 						; aAdd (aSel, .F.); aAdd (aMsg, "")                ;	aAdd (aValid, "")
		//
		aAdd (aListBox, Upper (OemToAnsi (STR0038)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") //"          Entradas de outros estados."
		aAdd (aListBox, OemToAnsi (STR0039))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0039)); 	aAdd (aValid, "") 	//"0036 - Compras!"
		aAdd (aListBox, OemToAnsi (STR0040))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0040)); 	aAdd (aValid, "") 	//"0037 - Transferencias!"
		aAdd (aListBox, OemToAnsi (STR0041))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0041)); 	aAdd (aValid, "") 	//"0038 - Devolucoes!"
		aAdd (aListBox, OemToAnsi (STR0042))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0042)); 	aAdd (aValid, "") 	//"0039 - Energia eletrica!"
		aAdd (aListBox, OemToAnsi (STR0043))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0043)); 	aAdd (aValid, "") 	//"0040 - Comunicacoes!"
		aAdd (aListBox, OemToAnsi (STR0044))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0044)); 	aAdd (aValid, "") 	//"0041 - Transportes!"
		aAdd (aListBox, OemToAnsi (STR0045))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0045)); 	aAdd (aValid, "") 	//"0042 - Substituicao tributaria!"
		aAdd (aListBox, OemToAnsi (STR0083))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0083)); 	aAdd (aValid, "") 	//"0043 - Com fim de exportacao!"
		aAdd (aListBox, OemToAnsi (STR0084))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0084)); 	aAdd (aValid, "") 	//"0044 - Imobilizado/Uso ou consumo!"
		aAdd (aListBox, OemToAnsi (STR0085))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0085)); 	aAdd (aValid, "") 	//"0045 - Credito de ICMS!"	
		aAdd (aListBox, OemToAnsi (STR0046))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0046)); 	aAdd (aValid, "") 	//"0046 - Outras!"
		aAdd (aListBox, OemToAnsi (STR0134))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0134)); 	aAdd (aValid, "") 	//"0102 - Combustiveis e Lubrificantes!"
		aAdd (aListBox, "") 	  	 						; aAdd (aSel, .F.); aAdd (aMsg, "")                ;	aAdd (aValid, "")
		//
		aAdd (aListBox, Upper (OemToAnsi (STR0047)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") 	//"            Entradas do exterior."
		aAdd (aListBox, OemToAnsi (STR0048))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0048)); 	aAdd (aValid, "") 	//"0047 - Compras!"
		aAdd (aListBox, OemToAnsi (STR0049))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0049)); 	aAdd (aValid, "") 	//"0048 - Devolucoes!"
		aAdd (aListBox, OemToAnsi (STR0050))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0050)); 	aAdd (aValid, "") 	//"0049 - Energia eletrica!"
		aAdd (aListBox, OemToAnsi (STR0051))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0051)); 	aAdd (aValid, "") 	//"0050 - Comunicacoes!"
		aAdd (aListBox, OemToAnsi (STR0052))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0052)); 	aAdd (aValid, "") 	//"0051 - Transportes!"	
		aAdd (aListBox, OemToAnsi (STR0086))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0086)); 	aAdd (aValid, "") 	//"0052 - Com fim de exportacao!"
		aAdd (aListBox, OemToAnsi (STR0087))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0087)); 	aAdd (aValid, "") 	//"0053 - Imobilizado/Uso ou Consumo!"
		aAdd (aListBox, OemToAnsi (STR0053))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0053)); 	aAdd (aValid, "") 	//"0054 - Outras!"
		aAdd (aListBox, OemToAnsi (STR0135))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0135)); 	aAdd (aValid, "") 	//"0103 - Combustiveis e Lubrificantes!"
		aAdd (aListBox, "") 	  	 						; aAdd (aSel, .F.); aAdd (aMsg, "")                ;	aAdd (aValid, "")
		//
		aAdd (aListBox, Upper (OemToAnsi (STR0054)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") //"             Saidas para o estado."
		aAdd (aListBox, OemToAnsi (STR0055))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0055)); 	aAdd (aValid, "") 	//"0055 - Saidas!"
		aAdd (aListBox, OemToAnsi (STR0056))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0056)); 	aAdd (aValid, "") 	//"0056 - Transferencias!"
		aAdd (aListBox, OemToAnsi (STR0057))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0057)); 	aAdd (aValid, "") 	//"0057 - Devolucoes!"
		aAdd (aListBox, OemToAnsi (STR0058))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0058)); 	aAdd (aValid, "") 	//"0058 - Energia eletrica!"
		aAdd (aListBox, OemToAnsi (STR0059))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0059)); 	aAdd (aValid, "") 	//"0059 - Comunicacoes!"
		aAdd (aListBox, OemToAnsi (STR0060))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0060)); 	aAdd (aValid, "") 	//"0060 - Transportes!"
		aAdd (aListBox, OemToAnsi (STR0061))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0061)); 	aAdd (aValid, "") 	//"0061 - Substituicao tributaria!"
		aAdd (aListBox, OemToAnsi (STR0088))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0088)); 	aAdd (aValid, "") 	//"0062 - Sistema de integracao!"
		aAdd (aListBox, OemToAnsi (STR0089))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0089)); 	aAdd (aValid, "") 	//"0063 - Com fim de exportacao!"
		aAdd (aListBox, OemToAnsi (STR0090))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0090)); 	aAdd (aValid, "") 	//"0064 - Imobilizado/Uso ou Consumo!"
		aAdd (aListBox, OemToAnsi (STR0091))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0091)); 	aAdd (aValid, "") 	//"0065 - Credito de ICMS!"
		aAdd (aListBox, OemToAnsi (STR0062))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0062)); 	aAdd (aValid, "") 	//"0066 - Outras!"
		aAdd (aListBox, OemToAnsi (STR0136))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0136)); 	aAdd (aValid, "") 	//"0104 - Combustiveis e Lubrificantes!"
		aAdd (aListBox, "") 	  	 						; aAdd (aSel, .F.); aAdd (aMsg, "")                ;	aAdd (aValid, "")
		//
		aAdd (aListBox, Upper (OemToAnsi (STR0063)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") //"         Saidas para outros estados."
		aAdd (aListBox, OemToAnsi (STR0064))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0064)); 	aAdd (aValid, "") 	//"0067 - Saidas!"
		aAdd (aListBox, OemToAnsi (STR0065))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0065)); 	aAdd (aValid, "") 	//"0068 - Transferencias!"
		aAdd (aListBox, OemToAnsi (STR0066))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0066)); 	aAdd (aValid, "") 	//"0069 - Devolucoes!"
		aAdd (aListBox, OemToAnsi (STR0067))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0067)); 	aAdd (aValid, "") 	//"0070 - Energia eletrica!"
		aAdd (aListBox, OemToAnsi (STR0068))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0068)); 	aAdd (aValid, "") 	//"0071 - Comunicacoes!"
		aAdd (aListBox, OemToAnsi (STR0069))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0069)); 	aAdd (aValid, "") 	//"0072 - Transportes!"
		aAdd (aListBox, OemToAnsi (STR0070))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0070)); 	aAdd (aValid, "") 	//"0073 - Substituicao tributaria!"
		aAdd (aListBox, OemToAnsi (STR0092))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0092)); 	aAdd (aValid, "") 	//"0074 - Com fim de exportacao!"
		aAdd (aListBox, OemToAnsi (STR0093))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0093)); 	aAdd (aValid, "") 	//"0075 - Imobilizado/Uso ou consumo!"
		aAdd (aListBox, OemToAnsi (STR0094))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0094)); 	aAdd (aValid, "") 	//"0076 - Credito de ICMS!"
		aAdd (aListBox, OemToAnsi (STR0071))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0071)); 	aAdd (aValid, "") 	//"0077 - Outras!"
		aAdd (aListBox, OemToAnsi (STR0137))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0137)); 	aAdd (aValid, "") 	//"0105 - Combustiveis e Lubrificantes!"
		aAdd (aListBox, "") 	  	 						; aAdd (aSel, .F.); aAdd (aMsg, "")                ;	aAdd (aValid, "")
		//
		aAdd (aListBox, Upper (OemToAnsi (STR0072)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") 	//"           Saidas para o exterior."
		aAdd (aListBox, OemToAnsi (STR0073))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0073)); 	aAdd (aValid, "") 	//"0078 - Saidas!"
		aAdd (aListBox, OemToAnsi (STR0074))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0074)); 	aAdd (aValid, "") 	//"0079 - Devolucoes!"
		aAdd (aListBox, OemToAnsi (STR0075))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0075)); 	aAdd (aValid, "") 	//"0080 - Energia eletrica!"
		aAdd (aListBox, OemToAnsi (STR0076))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0076)); 	aAdd (aValid, "") 	//"0081 - Comunicacoes!"
		aAdd (aListBox, OemToAnsi (STR0077))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0077)); 	aAdd (aValid, "") 	//"0082 - Transportes!"
		aAdd (aListBox, OemToAnsi (STR0095))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0095)); 	aAdd (aValid, "") 	//"0083 - Com fim de exportacao!"
		aAdd (aListBox, OemToAnsi (STR0096))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0096)); 	aAdd (aValid, "") 	//"0084 - Imobilizado/Uso ou consumo!"
		aAdd (aListBox, OemToAnsi (STR0078))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0078)); 	aAdd (aValid, "") 	//"0085 - Outras!"
		aAdd (aListBox, OemToAnsi (STR0138))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0138)); 	aAdd (aValid, "") 	//"0106 - Combustiveis e Lubrificantes!"
		aAdd (aListBox, "") 	  	 						; aAdd (aSel, .F.); aAdd (aMsg, "")                ;	aAdd (aValid, "")
	EndIf
	//
	If (SubStr (AllTrim (Str (MV_PAR02)), 1, 1)$"/5/")
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³B-Movimento de cafe cru.³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd (aListBox, Upper (OemToAnsi (STR0097)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") 	//"B-Movimento de cafe cru."
		aAdd (aListBox, Replicate ("-", Len (STR0097)*1.6)); aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "")
		aAdd (aListBox, OemToAnsi (STR0099))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0098)); 	aAdd (aValid, "sfVldCfp ('C', 'GRPPROD')") 	//"0086 - Do grupo de produtos que cotem cafe cru!", "0086/0087 - Grupo de produtos que cotem cafe cru!"
		aAdd (aListBox, OemToAnsi (STR0100))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0098)); 	aAdd (aValid, "sfVldCfp ('C', 'GRPPROD')") 	//"0087 - Ate o grupo de produtos que cotem cafe cru!", "0086/0087 - Grupo de produtos que cotem cafe cru!"
		aAdd (aListBox, OemToAnsi (STR0115))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0115)); 	aAdd (aValid, "sfVldCfp ('C', 'LIGA')") 	//"0088 - Liga (AR - Arabica, CO - Conilon)!"
		aAdd (aListBox, "") 	  	 						; aAdd (aSel, .F.); aAdd (aMsg, "")                ;	aAdd (aValid, "")
		//
		aAdd (aListBox, Upper (OemToAnsi (STR0102)))		; aAdd (aSel, .F.); aAdd (aMsg, "")				; 	aAdd (aValid, "") 	//"           Tipo de operacoes (ST)."
		aAdd (aListBox, OemToAnsi (STR0103))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0103)); 	aAdd (aValid, "") 	//"0089 - Op. tributadas internas(dentro do Espirito Santo!"
		aAdd (aListBox, OemToAnsi (STR0104))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0104)); 	aAdd (aValid, "") 	//"0090 - Op. tributadas interestaduais(de outros estados)!"
		aAdd (aListBox, OemToAnsi (STR0105))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0105)); 	aAdd (aValid, "") 	//"0091 - Op. tributadas para estabelecimento industrial(operacao interna)!"
		aAdd (aListBox, OemToAnsi (STR0106))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0106)); 	aAdd (aValid, "") 	//"0092 - Op. nao tributadas internas(com fim especifico de exportacao)!"
		aAdd (aListBox, OemToAnsi (STR0107))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0107)); 	aAdd (aValid, "") 	//"0093 - Op. nao tributadas interestaduais(com fim especifico de exportacao)!"
		aAdd (aListBox, OemToAnsi (STR0108))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0108)); 	aAdd (aValid, "") 	//"0094 - Op. diferidas para estab. exclusivamente exportador do E.S.!"
		aAdd (aListBox, OemToAnsi (STR0109))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0109)); 	aAdd (aValid, "") 	//"0095 - Op. de remessa para armazenagem!"
		aAdd (aListBox, OemToAnsi (STR0110))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0110)); 	aAdd (aValid, "") 	//"0096 - Op. de retorno de armazenagem!"
		aAdd (aListBox, OemToAnsi (STR0111))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0111)); 	aAdd (aValid, "") 	//"0097 - Op. de devolucao!"
		aAdd (aListBox, OemToAnsi (STR0112))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0112)); 	aAdd (aValid, "") 	//"0098 - Op. de exportacao!"
		aAdd (aListBox, OemToAnsi (STR0113))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0113)); 	aAdd (aValid, "") 	//"0099 - Op. diferidas!"
		aAdd (aListBox, OemToAnsi (STR0114))				; aAdd (aSel, .T.); aAdd (aMsg, OemToAnsi(STR0114)); 	aAdd (aValid, "") 	//"0100 - Armazem!"	
		aAdd (aListBox, "") 	  	 						; aAdd (aSel, .F.); aAdd (aMsg, "")                ;	aAdd (aValid, "")		
	EndIf
	//
	For nI := 1 To (Len (aListBox))
		aListBox [nI]	:=	OemToAnsi (aListBox [nI])
		aMsg [nI]		:=	OemToAnsi (aMsg [nI])
	Next (nI)                
	//
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Le informacoes do arquivo de configuracao DIADS?.CFP    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	sfLoad (cCfpDia)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ativa ListBox com opcoes para o array da configuracao ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (MV_PAR02==1)
		cBarra	:=	STR0026	//"Parametros adicionais da DIA-ICMS."	
		cTitJan	:=	STR0027	//"DIA-ICMS."
	ElseIf (MV_PAR02==2)
		cBarra	:=	STR0101	//"Parametros adicionais da DS(2002)."
		cTitJan	:=	STR0116	//"DS(2002)."
	ElseIf (MV_PAR02==3)
		cBarra	:=	STR0001	//"Parametros adicionais da DS MEE/EPPE."
		cTitJan	:=	STR0002	//"DS MEE/EPPE."
	ElseIf (MV_PAR02==4)
		cBarra	:=	STR0003	//"Parametros adicionais da DS INDUSTRIA."
		cTitJan	:=	STR0128	//"DS INDUSTRIA."
	Else
		cBarra	:=	STR0129	//"Parametros adicionais do CAFE."
		cTitJan	:=	STR0130	//"CAFE."
	EndIf
	//
	Define MSDialog oDlgGet Title OemToAnsi (cBarra) From 180, 110 To 550, 700 Pixel Of oMainWnd
	@ 010, 020 Say OemToAnsi (cTitJan) Size 140, 007 Of oDlgGet Pixel
	@ 026, 018 To 155, 277 LABEL "" OF oDlgGet Pixel
	@ 033, 022 ListBox oListBox Var cVar Fields Header "" On DBLCLICK (sfList (oListBox)) Size 250, 115 Pixel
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
	//³ Grava itens no arquivo de configuracao DIADS?.CFP   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (nOpcA==1)
		sfGravaIt (cCfpDia)
	Endif
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³sfLoad    ³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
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
Static Function sfLoad (ArqIni)
	Local nI			:=	0
	Local cConteudo	:=	""
	Local lRet		:=	.T.
	//	
	If (File (ArqIni))
		For nI := 1 To (Len (aListBox))
			cConteudo	:=	""
			If (IsDigit (SubStr (aListBox[nI], 2, 4)))
				cConteudo	:=	sfLer (ArqIni, Substr (aListBox[nI], 2, 4))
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
±±³Programa  ³sfGravaIt ³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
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
Static Function sfGravaIt (ArqIni)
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
±±³Programa  ³sfList    ³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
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
Static Function sfList (oListBox)
	Local oDlgGet2
	Local nOpcaGet	:=	2
	Local lUpdated	:=	.F.
	Local bValid
	Local lRet		:=	.T.
	Private cCampo	:=	"cCpoItem"
	//
	nAt	:=	oListBox:nAt
	//
	Private cValid	:=	"{||"+aValid[nAt]+"}"
	//
	If (aSel[nAt])
		&cCampo	:=	aConteudo[nAt]
		bValid	:=	&(cValid)
		//
		Define MSDialog oDlgGet2 Title aMsg[nAt] From  300,100 To 400,620 Pixel Of oListBox
		@ 08, 20 To 27, 237 LABEL "" Of oDlgGet2 Pixel
		@ 15, 24 MSGet &cCampo Picture "@!" Valid Eval (bValid) Size 210, 08 Of oDlgGet2 Pixel
		//
		Define SButton From 032, 182 Type 1 Action (lUpdated:=.t.,oDlgGet2:End ()) Enable Of oDlgGet2
		Define SButton From 032, 210 Type 2 Action (lUpdated:=.f.,oDlgGet2:End ()) Enable Of oDlgGet2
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
±±³Programa  ³sfLer     ³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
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
Static Function sfLer (cArqIni, cCPO, lEnd)
	Local cIni		:=	""
	Local cConteudo	:=	""
	Local nI		:=	0
	//
	lEnd := If (lEnd==NIL, .F., lEnd)
	cCPO := "["+cCPO+"]="
	//
	If !File (cArqIni)
		Help (" ",1,"DIADS?.CFP")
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
±±³Programa  ³sfVldCfp  ³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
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
Static Function sfVldCfp (cTipo, cCampo)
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
		For nI := 1 To (Len (cConteudo))
			If !(Isdigit (SubStr (cConteudo, nI, 1))) .And. SubStr (cConteudo, nI, 1)<>","
				lRet	:=	.F.
				Exit
			Endif
		Next
	ElseIf cTipo=="D"
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Avalia datas.                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
		If (CToD (cConteudo)==CToD (Space (8)))
		   lRet	:=	.F.
		Endif
	EndIf
	//
	If (cCampo=="0001")
		If !(AllTrim (cConteudo)$"1234") .Or. (Len (AllTrim (cConteudo))>1)
			Help (" ", 1, "EXCONT",, STR0123, 3, 0)	//"Permitido somente 1 digito! [1=Orig. prz., 2=Retif. prz., 3=Orig. fora prz., 4=Retif. fora prz.]"
			lRet	:=	.F.
		Endif
	ElseIf (cCampo=="0002")	
		If !(AllTrim (cConteudo)$"123456") .Or. (Len (AllTrim (cConteudo))>1)
			Help (" ", 1, "EXCONT",, STR0122, 3, 0)	//"Permitido somente 1 digito! [1-DIA-ICMS(2002), 2-DIA-ICMS(2003), 3-DS(2002), 4-DS(2003), 5-DS Industria, 6-Cafe]."
			lRet	:=	.F.
		Endif
	ElseIf (cCampo=="VALOR")
		If (Len (AllTrim (cConteudo))>11)
			Help (" ", 1, "EXCONT",,STR0121, 3, 0)	//"Permitido somente ate 11 digitos!"
			lRet	:=	.F.
		Endif
	ElseIf (cCampo=="DESC")
		If (Len (AllTrim (cConteudo))>30)
			Help (" ", 1, "EXCONT",,STR0120, 3, 0)	//"Permitido somente ate 30 digitos!"
			lRet	:=	.F.
		Endif
	ElseIf (cCampo=="GRPPROD")
		If AllTrim (cConteudo) == ""
			Help (" ", 1, "EXCONT",,STR0119, 3, 0)	//"Preenchimento Obrigatorio"
			lRet	:=	.F.
		Endif
	ElseIf (cCampo=="LIGA")
		If (SB1->(FieldPos (GetNewPar ("MV_LIGA","")))==0)
			If !(AllTrim (cConteudo)$"/AR/CO/")
				Help (" ", 1, "EXCONT",,STR0118, 3, 0)	//"Permitido somente [AR, CO]!"
				lRet	:=	.F.
			Endif
		Endif
	EndIf	
Return(lRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³sfLeCfp   ³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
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
Static Function sfLeCfp (cArquivo)
	Local	cConteudo	:=	MemoRead (cArquivo)
	Local	nLinhas		:= MlCount (cConteudo, 254)
	Local	nI			:=	0
	Local	aRet		:=	{}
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
±±³Programa  ³sfRetCfop ³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Retorna determinado codigo Cfop por categoria.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpC -> Codigo CFOP de acordo com layout.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN -> nPosFimCfp - Posicao final do arquivo CFP contendo  ³±±
±±³          ³ os relacionamentos de Cfop's.                              ³±±
±±³Parametros³ExpC -> cAlias - Alias criado pelo ResumeF3.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function sfRetCfop (cCond)
	Local	nI			:=	0
	Local	nPos		:=	0
	Local	aCfop		:=	{}
	Local	nCont		:=	0
	Local	aStruRg5	:=	{}
	Local	cArqRg5		:=	""
	Local	cMacro		:=	"/"
	Local	cCfop		:=	""
	//
	ResumeF3 ("IC", _aTotal[001], _aTotal[002], "*", .F., .T., 1, .F., 2, Nil, Nil, {}, {}, "", .T., "RF3", .F., .F., .F.)
	//
	aAdd (aStruRg5, {"G5_NRCFOP",	"N",	004,	000})
	aAdd (aStruRg5, {"G5_VLCONT",	"N",	011,	002})
	aAdd (aStruRg5, {"G5_VLBASE",	"N",	011,	002})
	aAdd (aStruRg5, {"G5_VLIMPO",	"N",	011,	002})
	aAdd (aStruRg5, {"G5_VLISEN",	"N",	011,	002})
	aAdd (aStruRg5, {"G5_VLOUTR",	"N",	011,	002})
	//
	cArqRg5	:=	CriaTrab (aStruRg5, .T.)
	DbUseArea (.T., __LocalDriver, cArqRg5, "RG5")
	IndRegua ("RG5", cArqRg5, "G5_NRCFOP")
	//
	aAdd (aCfop, {"024", "110", "1100"})
	aAdd (aCfop, {"025", "120", "1150"})
	aAdd (aCfop, {"026", "130", "1200"})
	aAdd (aCfop, {"027", "140", "1250"})
	aAdd (aCfop, {"028", "150", "1300"})
	aAdd (aCfop, {"029", "160", "1350"})
	aAdd (aCfop, {"030", "170", "1400"})
	aAdd (aCfop, {"031", "", "1450"})
	aAdd (aCfop, {"032", "", "1500"})
	aAdd (aCfop, {"033", "", "1550"})
	aAdd (aCfop, {"034", "", "1600"})
	aAdd (aCfop, {"035", "190", "1900"})
	aAdd (aCfop, {"036", "210", "2100"})
	aAdd (aCfop, {"037", "220", "2150"})
	aAdd (aCfop, {"038", "230", "2200"})
	aAdd (aCfop, {"039", "240", "2250"})
	aAdd (aCfop, {"040", "250", "2300"})
	aAdd (aCfop, {"041", "260", "2350"})
	aAdd (aCfop, {"042", "270", "2400"})
	aAdd (aCfop, {"043", "", "2500"})
	aAdd (aCfop, {"044", "", "2550"})
	aAdd (aCfop, {"045", "", "2600"})
	aAdd (aCfop, {"046", "290", "2900"})
	aAdd (aCfop, {"047", "310", "3100"})
	aAdd (aCfop, {"048", "320", "3200"})
	aAdd (aCfop, {"049", "330", "3250"})
	aAdd (aCfop, {"050", "340", "3300"})
	aAdd (aCfop, {"051", "350", "3350"})
	aAdd (aCfop, {"052", "", "3500"})
	aAdd (aCfop, {"053", "", "3550"})
	aAdd (aCfop, {"054", "390", "3900"})
	aAdd (aCfop, {"055", "510", "5100"})
	aAdd (aCfop, {"056", "520", "5150"})
	aAdd (aCfop, {"057", "530", "5200"})
	aAdd (aCfop, {"058", "540", "5250"})
	aAdd (aCfop, {"059", "550", "5300"})
	aAdd (aCfop, {"060", "560", "5350"})
	aAdd (aCfop, {"061", "570", "5400"})
	aAdd (aCfop, {"062", "", "5450"})
	aAdd (aCfop, {"063", "", "5500"})
	aAdd (aCfop, {"064", "", "5550"})
	aAdd (aCfop, {"065", "", "5600"})
	aAdd (aCfop, {"066", "590", "5900"})
	aAdd (aCfop, {"067", "610", "6100"})
	aAdd (aCfop, {"068", "620", "6150"})
	aAdd (aCfop, {"069", "630", "6200"})
	aAdd (aCfop, {"070", "640", "6250"})
	aAdd (aCfop, {"071", "650", "6300"})
	aAdd (aCfop, {"072", "660", "6350"})
	aAdd (aCfop, {"073", "670", "6400"})
	aAdd (aCfop, {"074", "", "6500"})
	aAdd (aCfop, {"075", "", "6550"})
	aAdd (aCfop, {"076", "", "6600"})
	aAdd (aCfop, {"077", "690", "6900"})
	aAdd (aCfop, {"078", "710", "7100"})
	aAdd (aCfop, {"079", "730", "7200"})
	aAdd (aCfop, {"080", "740", "7250"})
	aAdd (aCfop, {"081", "750", "7300"})
	aAdd (aCfop, {"082", "760", "7350"})
	aAdd (aCfop, {"083", "", "7500"})
	aAdd (aCfop, {"084", "", "7550"})
	aAdd (aCfop, {"085", "790", "7900"})
	//
	aAdd (aCfop, {"101", "", "1650"})
	aAdd (aCfop, {"102", "", "2650"})
	aAdd (aCfop, {"103", "", "3650"})
	aAdd (aCfop, {"104", "", "5650"})
	aAdd (aCfop, {"105", "", "6650"})
	aAdd (aCfop, {"106", "", "7650"})
	//
	RF3->(DbGoTop ())
	//
	Do While !(RF3->(Eof ())) .And. &(cCond)
		For nI := 24 To Val (aCfop[Len (aCfop)][1])
			//
			If !((nI>=86) .And. (nI<=100))
				If (AllTrim (RF3->CFOP)$AllTrim (_aTotal[022][aScan (_aTotal[022], {|x| x[1]==StrZero (nI, 3)})][2]))
					nPos	:=	aScan (aCfop, {|x| x[1]==StrZero (nI, 3)})
					Exit
				EndIf
			EndIf
		Next (nI)
		//
		If (nPos==0)
			Help (" ", 1, "FALTACFOP",,"Cfop ["+AllTrim (RF3->CFOP)+"] utilizado nao consta nos parametros.", 3, 0)
			cCfop	:=	"0"
			//
			RG5->(RecLock ("RG5", .T.))
				RG5->G5_NRCFOP	:=	Val (cCfop)
				RG5->G5_VLCONT	:=	RF3->VALCONT
				RG5->G5_VLBASE 	:=	RF3->BASEICM
				RG5->G5_VLIMPO	:=	RF3->VALICM
				RG5->G5_VLISEN	:=	RF3->ISENICM
				RG5->G5_VLOUTR	:=	RF3->OUTRICM
			RG5->(MsUnLock ())	
		Else
			If (RG5->(MsSeek (Val (aCfop[nPos][Iif ((Len (RF3->CFOP)==3),2 , 3)]))))
				RG5->(RecLock ("RG5", .F.))
					RG5->G5_VLCONT	+=	RF3->VALCONT
					RG5->G5_VLBASE 	+=	RF3->BASEICM
					RG5->G5_VLIMPO	+=	RF3->VALICM
					RG5->G5_VLISEN	+=	RF3->ISENICM
					RG5->G5_VLOUTR	+=	RF3->OUTRICM
				RG5->(MsUnLock ())
			Else
				cCfop	:=	aCfop[nPos][Iif ((Len (RF3->CFOP)==3),2 , 3)]
				cMacro	+=	AllTrim (aCfop[nPos][Iif ((Len (RF3->CFOP)==3),2 , 3)])+"/"
				//
				RG5->(RecLock ("RG5", .T.))
					RG5->G5_NRCFOP	:=	Val (cCfop)
					RG5->G5_VLCONT	:=	RF3->VALCONT
					RG5->G5_VLBASE 	:=	RF3->BASEICM
					RG5->G5_VLIMPO	:=	RF3->VALICM
					RG5->G5_VLISEN	:=	RF3->ISENICM
					RG5->G5_VLOUTR	:=	RF3->OUTRICM
				RG5->(MsUnLock ())	
			EndIf
		EndIf
		//
		RF3->(DbSkip ())
	EndDo
	//
	RF3->(DbCloseArea ())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Zerando os outros grupos de Cfops. Pois é exigido assim pelo validador.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 To (Len (aCfop))
		If !(aCfop[nI][Iif ((Val (SubStr (DToS (_aTotal[001]), 1, 4))<2002), 2, 3)]$cMacro)
			RG5->(RecLock ("RG5", .T.))
				RG5->G5_NRCFOP	:=	Val (aCfop[nI][Iif ((Val (SubStr (DToS (_aTotal[001]), 1, 4))<2002), 2, 3)])
				RG5->G5_VLCONT	:=	0
				RG5->G5_VLBASE 	:=	0
				RG5->G5_VLIMPO	:=	0
				RG5->G5_VLISEN	:=	0
				RG5->G5_VLOUTR	:=	0
			RG5->(MsUnLock ())
		EndIf
	Next (nI)
Return (cArqRg5)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³sfCafe    ³ Autor ³Gustavo G. Rueda       ³ Data ³27.08.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Monta o registro B de movimento de cafe cru.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL -> lRet - .T.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function sfCafe ()
	Local	aArea		:=	GetArea ()
	Local	cArqCafe	:=	""
	Local	aStruCafe	:=	{}
	Local	cArqCert	:=	""
	Local	aStruCert	:=	{}
	Local	cArqSf1		:=	""
	Local	cArqSf2		:=	""
	Local	lRet		:=	.T.
	Local	lNrcSicE	:=	Iif (GetNewPar ("MV_NCSICE", "0")=="0", .F., .T.)
	Local	lExistSd1	:=	.F.
	Local	lExistSd2	:=	.F.
	Local	cCafMunEst	:=	""
	Local	nCafInsc	:=	0
	Local   cMvLiga     := SB1->(FieldPos(GetNewPar("MV_LIGA","")))
	//
	If (MV_PAR02==5)	//Exibo a mensagem somente para quando for selecionado o tipo de declaracao como CAFE.
		If (lNrcSicE)
			If (SD1->(FieldPos (GetNewPar ("MV_NCSICE","")))>0)
				lExistSd1	:=	.T.
			Else
				Help (" ", 1, "CAMPO",,STR0126, 3, 0)	//"Campo cadastrado no parametro [MV_NCSICE] nao existe!"
			EndIf
		Else
			Help (" ", 1, "PARAM",,STR0124, 3, 0)	//"Parametro [MV_NCSICE] nao encontrado!"
		EndIf
	EndIf
	//	
	If !(SA1->(FieldPos ("A1_COD_MUN"))>0)
		Help (" ", 1, "DIADS1",, STR0131, 3, 0)
	EndIf
	//
	If !(SA2->(FieldPos ("A2_COD_MUN"))>0)
		Help (" ", 1, "DIADSA2",, STR0132, 3, 0)
	EndIf
	// 
	aAdd (aStruCafe, {"AF_NRNOTA",	"C",	TamSX3("F2_DOC")[1],	000})
	aAdd (aStruCafe, {"AF_DTNOTA",	"N",	008,	000})
	aAdd (aStruCafe, {"AF_INSCRI",	"N",	015,	000})
	aAdd (aStruCafe, {"AF_CDLOCAL",	"C",	005,	000})
	aAdd (aStruCafe, {"AF_QTSACAS",	"N",	004,	000})
	aAdd (aStruCafe, {"AF_SGLIGA",	"C",	002,	000})
	aAdd (aStruCafe, {"AF_TPCAFE",	"C",	003,	000})
	aAdd (aStruCafe, {"AF_CDCFOP",	"C",	004,	000})
	aAdd (aStruCafe, {"AF_STMOVI",	"C",	002,	000})
	aAdd (aStruCafe, {"AF_CDCONT",	"N",	002,	000})
	aAdd (aStruCafe, {"AF_NRCSIC",	"C",	017,	000})
	aAdd (aStruCafe, {"AF_VLICMSR",	"N",	011,	000})
	aAdd (aStruCafe, {"AF_INSCRI2",	"N",	015,	000})
	aAdd (aStruCafe, {"AF_CDUF",	"C",	002,	000})
	//
	cArqCafe	:=	CriaTrab (aStruCafe, .T.)
	DbUseArea (.T., __LocalDriver, cArqCafe, "CAF")
	IndRegua ("CAF", cArqCafe, "AF_NRNOTA+AF_STMOVI")
	//
	aAdd (aStruCert, {"ER_NRNOTA",	"C",	TamSX3("F2_DOC")[1],	000})
	aAdd (aStruCert, {"ER_STMOVI",	"C",	002,	000})
	aAdd (aStruCert, {"ER_NRCERT",	"N",	007,	000})
	aAdd (aStruCert, {"ER_VLCERT",	"N",	011,	002})
	//
	cArqCert	:=	CriaTrab (aStruCert, .T.)
	DbUseArea (.T., __LocalDriver, cArqCert, "CER")
	IndRegua ("CER", cArqCert, "ER_NRNOTA+ER_STMOVI")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processando notas fiscais de entrada!³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea ("SF1")
	cArqSf1	:=	CriaTrab (Nil, .F.)
	IndRegua ("SF1", cArqSf1, SF1->(IndexKey ()),, 'SF1->F1_FILIAL=="'+xFilial ("SF1")+'" .And. DToS (SF1->F1_DTDIGIT)>="'+DToS (_aTotal[001])+'" .And. DToS (SF1->F1_DTDIGIT)<="'+DToS (_aTotal[002])+'"')
	SF1->(DbGoTop ())	
	//
	Do While !(SF1->(Eof ()))
		SD1->(DbSetOrder (1))
		//
		If (SD1->(MsSeek (xFilial ("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)))
			Do While !(SD1->(Eof ())) .And.;
				(SD1->D1_DOC==SF1->F1_DOC) .And. (SD1->D1_SERIE==SF1->F1_SERIE) .And.;
				(SD1->D1_FORNECE==SF1->F1_FORNECE) .And. (SD1->D1_LOJA==SF1->F1_LOJA)
				//
				SB1->(DbSetOrder (1))
				If (SB1->(MsSeek (xFilial ("SB1")+SD1->D1_COD)) .And.;
					(SB1->B1_GRUPO>=_aTotal[062]) .And. (SB1->B1_GRUPO<=_aTotal[063])) .And.;
					(SubStr (AllTrim (SD1->D1_CF), 1, 1)<>"3")
					//
					If (CAF->(MsSeek (" "+SF1->F1_DOC+"E")))
						CAF->(RecLock ("CAF", .F.))
							CAF->AF_QTSACAS	+=	SD1->D1_QUANT
							CAF->AF_VLICMSR	+=	SD1->D1_VALICM
						CAF->(MsUnLock ())
					Else
						If (SD1->D1_TIPO$"DB")
							SA1->(DbGoTop ())
							SA1->(MsSeek (xFilial ("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA))
							//
							If !(SA1->(FieldPos ("A1_COD_MUN"))>0)
								Help (" ", 1, "DIADS1",, STR0131, 3, 0)
								cCafMunEst	:=	AllTrim (SA1->A1_EST)
							Else
								cCafMunEst	:=	Iif ((SubStr (AllTrim (SD1->D1_CF), 1, 1)=="1"), AllTrim (SA1->A1_COD_MUN), AllTrim (SA1->A1_EST))
							EndIf
							nCafInsc	:=	Val (aRetDig (SA1->A1_INSCR, .T., SA1->A1_EST))
						Else							
							SA2->(DbGoTop ())
							SA2->(MsSeek (xFilial ("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA))
							//
							If !(SA2->(FieldPos ("A2_COD_MUN"))>0)
								cCafMunEst	:=	AllTrim (SA2->A2_EST)
							Else
								cCafMunEst	:=	Iif ((SubStr (AllTrim (SD1->D1_CF), 1, 1)=="1"), AllTrim (SA2->A2_COD_MUN), AllTrim (SA2->A2_EST))
							EndIf
							nCafInsc	:=	Val (aRetDig (SA2->A2_INSCR, .T., SA2->A2_EST))
						EndIf
						//					
						CAF->(RecLock ("CAF", .T.))
							CAF->AF_NRNOTA	:=	" "+SF1->F1_DOC
							CAF->AF_DTNOTA	:=	Val (DToS (SF1->F1_EMISSAO))
							CAF->AF_INSCRI	:=	nCafInsc
							CAF->AF_CDLOCAL	:=	AllTrim (cCafMunEst)
							CAF->AF_QTSACAS	:=	SD1->D1_QUANT
							CAF->AF_SGLIGA	:= 	Iif(cMvLiga >0,SB1->(FieldGet(cMvLiga)),"")
							CAF->AF_TPCAFE	:=	SubStr (SF1->F1_ESPECIE, 1, 3)
							CAF->AF_CDCFOP	:=	Iif (Len (AllTrim (SD1->D1_CF))==3, SubStr (SD1->D1_CF, 1, 1)+"."+SubStr (SD1->D1_CF, 2, 2), AllTrim (SD1->D1_CF))
							CAF->AF_STMOVI	:=	"E"
							CAF->AF_CDCONT	:=	0	//Preenchido no ini
							CAF->AF_NRCSIC	:=	Iif ((lNrcSicE), Iif ((lExistSd1), &("SD1->"+GetNewPar ("MV_NCSICE")), ""), "")
							CAF->AF_VLICMSR	:=	SD1->D1_VALICM
							CAF->AF_INSCRI2	:=	Val (aRetDig (SM0->M0_INSC, .T., SM0->M0_ESTENT))
							CAF->AF_CDUF	:=	SM0->M0_ESTENT
						CAF->(MsUnLock ())
						//
						CER->(RecLock ("CER", .T.))
							CER->ER_NRNOTA	:=	" "+SF1->F1_DOC
							CER->ER_STMOVI	:=	"E"
							CER->ER_NRCERT	:=	0
							CER->ER_VLCERT	:=	0
						CER->(MsUnLock ())
					EndIf
	            EndIf
	            SD1->(DbSkip ())
	    	EndDo
	    EndIf
        SF1->(DbSkip ())
	EndDo	
	//
	RetIndex ("SF1")
	Ferase (cArqSf1+SF1->(OrdBagExt ()))
	SF1->(DbClearFilter ())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processando notas fiscais de saida!³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea ("SF2")
	cArqSf2	:=	CriaTrab (Nil, .F.)
	IndRegua ("SF2", cArqSf2, SF2->(IndexKey ()),, 'SF2->F2_FILIAL=="'+xFilial ("SF2")+'" .And. DToS (SF2->F2_EMISSAO)>="'+DToS (_aTotal[001])+'" .And. DToS (SF2->F2_EMISSAO)<="'+DToS (_aTotal[002])+'"')
	SF2->(DbGoTop ())	
	//
	Do While !(SF2->(Eof ()))
		SD2->(DbSetOrder (3))
		//
		If (SD2->(MsSeek (xFilial ("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA)))
			Do While !(SD2->(Eof ())) .And.;
				(SD2->D2_DOC==SF2->F2_DOC) .And. (SD2->D2_SERIE==SF2->F2_SERIE) .And.;
				(SD2->D2_CLIENTE==SF2->F2_CLIENTE) .And. (SD2->D2_LOJA==SF2->F2_LOJA)
				//
				SB1->(DbSetOrder (1))
				If (SB1->(MsSeek (xFilial ("SB1")+SD2->D2_COD)) .And.;
					(SB1->B1_GRUPO>=_aTotal[062]) .And. (SB1->B1_GRUPO<=_aTotal[063]))
					//
					If (CAF->(MsSeek (" "+SF2->F2_DOC+Iif (SubStr (SD2->D2_CF, 1, 1)=="7", "EX", "S"))))
						CAF->(RecLock ("CAF", .F.))
							CAF->AF_QTSACAS	+=	SD2->D2_QUANT
							CAF->AF_VLICMSR	+=	SD2->D2_VALICM
						CAF->(MsUnLock ())
					Else
						SA1->(DbGoTop ())
						SA1->(MsSeek (xFilial ("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA))
						//
						If !(SA1->(FieldPos ("A1_COD_MUN"))>0)
							cCafMunEst	:=	AllTrim (SA1->A1_EST)
						Else
							cCafMunEst	:=	Iif ((SubStr (AllTrim (SD2->D2_CF), 1, 1)=="5"), AllTrim (SA1->A1_COD_MUN), AllTrim (SA1->A1_EST))
						EndIf
						nCafInsc	:=	Iif (SubStr (SD2->D2_CF, 1, 1)=="7", 0, Val (aRetDig (SA1->A1_INSCR, .T., SA1->A1_EST)))
						//
						CAF->(RecLock ("CAF", .T.))
							CAF->AF_NRNOTA	:=	" "+SF2->F2_DOC
							CAF->AF_DTNOTA	:=	Val (DToS (SF2->F2_EMISSAO))
							CAF->AF_INSCRI	:=	nCafInsc
							CAF->AF_CDLOCAL	:=	AllTrim (cCafMunEst)
							CAF->AF_QTSACAS	:=	SD2->D2_QUANT
							CAF->AF_SGLIGA	:= 	Iif(cMvLiga >0,SB1->(FieldGet(cMvLiga)),"")
							CAF->AF_TPCAFE	:=	SubStr (SF2->F2_ESPECIE, 1, 3)
							CAF->AF_CDCFOP	:=	Iif (Len (AllTrim (SD2->D2_CF))==3, SubStr (SD2->D2_CF, 1, 1)+"."+SubStr (SD2->D2_CF, 2, 2), AllTrim (SD2->D2_CF))
							CAF->AF_STMOVI	:=	Iif (SubStr (SD2->D2_CF, 1, 1)=="7", "EX", "S")
							CAF->AF_CDCONT	:=	0	//Preenchido no ini
							CAF->AF_NRCSIC	:=	""
							CAF->AF_VLICMSR	:=	SD2->D2_VALICM
							CAF->AF_INSCRI2	:=	Iif (SubStr (SD2->D2_CF, 1, 1)=="7", 0, Val (aRetDig (SM0->M0_INSC, .T., SM0->M0_ESTENT)))
							CAF->AF_CDUF	:=	SM0->M0_ESTENT
						CAF->(MsUnLock ())
						//
						CER->(RecLock ("CER", .T.))
							CER->ER_NRNOTA	:=	" "+SF2->F2_DOC
							CER->ER_STMOVI	:=	Iif (SubStr (SD2->D2_CF, 1, 1)=="7", "EX", "S")
							CER->ER_NRCERT	:=	0
							CER->ER_VLCERT	:=	0
						CER->(MsUnLock ())
					EndIf
	            EndIf
	            SD2->(DbSkip ())
	    	EndDo
	    EndIf
        SF2->(DbSkip ())
	EndDo	
	//
	RetIndex ("SF2")
	Ferase (cArqSf2+SF2->(OrdBagExt ()))
	SF2->(DbClearFilter ())
	RestArea (aArea)
Return (lRet)
