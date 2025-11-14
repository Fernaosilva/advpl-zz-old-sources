#INCLUDE "protheus.ch"
#INCLUDE "fwcommand.ch"
#INCLUDE "finr020.ch"
#DEFINE CRLF CHR(13)+CHR(10)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ FINR020  ³ Autor ³ Daniel Batori         ³ Data ³ 26/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Movimento Diario do Caixa											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINR020()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static cArqTmp := ""


Function FINR020()

Local oReport

If FindFunction("TRepInUse") .And. TRepInUse()
	oReport := ReportDef()
	oReport:PrintDialog()
Else
	Return FINR020R3() // Executa versão anterior do fonte
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ReportDef³ Autor ³ Daniel Batori         ³ Data ³ 26/06/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Definicao do layout do Relatorio									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ReportDef(void)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportDef()
Local oReport  
Local oSection1
Local cAliasQry1 := GetNextAlias()
Local cPerg      := "FIN020"  // Nome do grupo de perguntas
Local cPictTit
Local aTam1, aTam2, aTam3
Local nTamOrdem, nTamDomic

Pergunte(cPerg, .F.)

oReport := TReport():New("FINR020",STR0030,cPerg,{|oReport| ReportPrint(oReport,@cAliasQry1)},STR0003)
/*
GESTAO - inicio */
#IFDEF TOP
	oReport:SetUseGC(.F.)
#ENDIF
/* GESTAO - fim
*/
oReport:SetLandScape()

cPictTit := PesqPict("SE1","E1_VALOR")
aTam1 := TamSX3("E1_PREFIXO")          
aTam2 := TamSX3("E1_NUM")
aTam3 := TamSX3("E1_PARCELA")
nTamOrdem  :=	aTam1[1] + aTam2[1] + aTam3[1] + 2
aTam1 := TamSX3("A1_MUN")
aTam2 := TamSX3("A1_EST")
nTamDomic :=	aTam1[1] + aTam2[1] + 1


oSection1 := TRSection():New(oReport,STR0030,{"SE1", "SA1" },)
TRCell():New(oSection1,"N_ORDEM" ,"SE1",STR0014,,nTamOrdem,.F.,{|| })  //definido por SetBlock
TRCell():New(oSection1,"E1_EMISSAO" ,"SE1",STR0015+CRLF+STR0016,,11,.F.,{|| (cAliasQry1)->E1_EMISSAO })
TRCell():New(oSection1,"E1_EMIS1" ,"SE1",STR0015+CRLF+STR0017,,10,.F.,{|| (cAliasQry1)->E1_EMIS1 })
TRCell():New(oSection1,"E1_VALOR" ,"SE1",STR0018,cPictTit,20,.F.,{|| },,,"CENTER")  //definido por SetBlock
TRCell():New(oSection1,"A1_NOME" ,"SA1",STR0019,,35,.F.,{|| Pad(SA1->A1_NOME,35) })
TRCell():New(oSection1,"DOMICILIO" ,"SE1",STR0020,,nTamDomic,.F.,{|| Trim(SA1->A1_MUN)+"/"+SA1->A1_EST })
TRCell():New(oSection1,"E1_VENCREA" ,"SE1",STR0021+CRLF+STR0022,,11,.F.,{|| (cAliasQry1)->E1_VENCREA })
TRCell():New(oSection1,"E1_BAIXA" ,"SE1",STR0021+CRLF+STR0023,,11,.F.,{|| (cAliasQry1)->E1_BAIXA })                                         
TRCell():New(oSection1,"ANOTACOES" ,,STR0024+CRLF+STR0025,,43,.F.,{||Replicate("_",43)})

Return oReport                                                                              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ReportPrint³ Autor ³Daniel Batori          ³ Data ³26/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³A funcao estatica ReportDef devera ser criada para todos os  ³±±
±±³          ³relatorios que poderao ser agendados pelo usuario.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ReportPrint(oReport,cAliasQry1)
Local oSection1		:= oReport:Section(1)
Local cNumOrdem		:= ""
Local lImplivro		:= .F.
Local lImpTermos	:= .F.
Local nX			:= 0
Local cFiltro		:= ""
Local cOrder		:= "DTOS(E1_EMISSAO)+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
Local nIndex		:= 0
Local sString1		:= ""
Local sString2		:= ""
Local cArqAbert		:= ""
Local cArqEncer		:= ""
/*
GESTAO - inicio */
Local cCNPJAtu		:= ""
Local cInscAtu		:= ""
Local oBrk			:= Nil
Local aSelFil		:= {}
Local aArea			:= {}
Local aVariaveis	:= {}
Local aVarParam		:= {}
Local nRegSM0		:= 0
Local nFil			:= 0

nRegSM0 := SM0->(Recno())
#IFDEF TOP
	/*
	Cria arquivo temporario */
	aArea := GetArea()
	If MV_PAR06 == 1 .Or. MV_PAR06 == 2		//imprime livro
		MsgRun(STR0030,"",{|| aSelFil := F020GerTrb(@cAliasQry1)})
		//oBrk := TRBreak():New(oSection1,{|| (cAliasQry1)->M0_CGC + (cAliasQry1)->M0_INSC},"",.F.,"",.T.)
	Else
		F020AgrFil(@aSelFil)
	Endif
	/* GESTAO - fim
	*/
	oSection1:Cell("DOMICILIO"):SetBlock({|| Trim((cAliasQry1)->A1_MUN)+"/"+(cAliasQry1)->A1_EST })
	oSection1:Cell("A1_NOME"):SetBlock({|| Pad((cAliasQry1)->A1_NOME,40) })
   
#ELSE
	
	cFiltro := "E1_FILIAL  == '"+xFilial("SE1") + "' .And. "
	cFiltro += "DTOS(E1_EMISSAO) >= '"+DTOS(MV_PAR01) + "' .And. "
	cFiltro += "DTOS(E1_EMISSAO) <= '"+DTOS(MV_PAR02) + "' .And. "
	cFiltro += "E1_TIPO 	$ '"+MVDUPLIC+"/"+MVNOTAFIS + "'"

	cAliasQry1 := "SE1"
	dbSelectArea(cAliasQry1)
	dbSetOrder(6)
	cIndTmp := CriaTrab(,.F.)
	IndRegua(cAliasQry1,cIndTmp,cOrder,,cFiltro)
	nIndex := RetIndex(cAliasQry1)
	dbSetIndex(cIndTmp+OrdBagExt())
  	dbSetOrder(nIndex+1)
	dbGotop()

	TRPosition():New(oSection1, "SA1", 1, {|| xFilial("SA1")+(cAliasQry1)->(E1_CLIENTE)}, .T. )
	/*
	GESTAO - inicio */
	aSelFil := {SM0->M0_CGC,SM0->M0_INSC,SM0->(RECNO()),{}}
	/* GESTAO - fim 
	*/
#ENDIF

Do Case
	Case mv_par06 == 1  // Imprime so livro
		lImpLivro	:= .T. 
		lImpTermos	:= .F.
	Case mv_par06 == 2 // Imprime livro e termos
		lImpLivro	:= .T. 
		lImpTermos	:= .T.
	Case mv_par06 == 3 // Imprime so termos
		lImpLivro	:= .F. 
		lImpTermos	:= .T.
EndCase

oSection1:Cell("N_ORDEM"):SetBlock({|| cNumOrdem := (cAliasQry1)->E1_PREFIXO,;
													If (!Empty((cAliasQry1)->E1_PREFIXO), cNumOrdem += "-"+(cAliasQry1)->E1_NUM, cNumOrdem :=(cAliasQry1)->E1_NUM),;
													If (!Empty((cAliasQry1)->E1_PARCELA),	cNumOrdem += "-"+(cAliasQry1)->E1_PARCELA, cNumOrdem) })

oSection1:Cell("E1_VALOR"):SetBlock({|| xMoeda((cAliasQry1)->E1_VALOR,(cAliasQry1)->E1_MOEDA,1,,,If(cPaisLoc=="BRA",(cAliasQry1)->E1_TXMOEDA,0))})

cPicCgc	:=PesqPict("SA1","A1_CGC")

sString1 :=	STR0026 + " " + PadR(SM0->M0_NOMECOM,100) 
sString2 :=	STR0027 + " " + PadR(SM0->M0_INSC,30) + STR0028 + " " + Transform(SM0->M0_CGC,cPicCgc)
/*
GESTAO - inicio */
If !Empty(aSelFil)
	oReport:OnPageBreak({||	If ( oReport:Page() > MV_PAR04,oReport:SetPageNumber(MV_PAR05), ""),;
							oReport:PrintText(STR0026 + " " + PadR(SM0->M0_NOMECOM,100) + STR0029 + "  " + Str(oReport:Page())),;
							oReport:PrintText(STR0027 + " " + PadR(SM0->M0_INSC,30) + STR0028 + " " + Transform(SM0->M0_CGC,cPicCgc)),;
							oReport:SkipLine() })
Else
	oReport:OnPageBreak({||	If ( oReport:Page() > MV_PAR04,oReport:SetPageNumber(MV_PAR05), ""),;
							oReport:PrintText(sString1+ STR0029 + "  " + Str(oReport:Page()) ),;
							oReport:PrintText(sString2),;
							oReport:SkipLine() })
Endif
/* GESTAO - fim
*/

//acerta pagina inicial 
oReport:SetPageNumber(MV_PAR03)		
/*
GESTAO - inicio */
If Select(cAliasQry1) > 0
	oReport:SetMeter((cAliasQry1)->(LastRec()))
Endif

If lImpTermos 		// Impressao dos Termos
	cArqAbert := GetMv("MV_LDUPABE",,"")
	cArqEncer := GetMv("MV_LDUPENC",,"")
//   If Empty(cArqAbert)
//		ApMsgAlert(	STR0005+; //"Devem ser criados os parametros MV_LDUPABE e MV_LDUPENC."
//						STR0006) //"Utilize como base o parametro MV_LDIARAB."
//	Endif
Endif                                      

If lImpTermos .And. !Empty(cArqAbert)

	If !File(cArqAbert)
		aSavSet := __SetSets()
		cArqAbert := CFGX024(,STR0007) // Editor de Termos de Livros //"Livro de Duplicatas"
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
	Endif

	If !File(cArqEncer)
		aSavSet := __SetSets()
		cArqEncer := CFGX024(,STR0007) // Editor de Termos de Livros //"Livro de Duplicatas"
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
	Endif

	dbSelectArea("SX1")
	dbSeek( Padr( "FIN020" , Len( X1_GRUPO ) , ' ' ) + "01" )
	aVarParam := {}
	While SX1->X1_GRUPO == Padr( "FIN020" , Len( X1_GRUPO ) , ' ' )
		AADD(aVarParam,{Rtrim(Upper(X1_VAR01)),&(X1_VAR01)})
		dbSkip()
	End
	
Endif

oSection1:Init()

If lImpLivro
	(cAliasQry1)->(DbGotop())
	While (cAliasQry1)->(!eof())
		cCNPJAtu := (cAliasQry1)->M0_CGC
		cInscAtu := (cAliasQry1)->M0_INSC
		SM0->(DbGoTo(aSelFil[(cAliasQry1)->ASM0RECNO,3]))
		dbSelectArea("SM0")
		aVariaveis := Aclone(aVarParam)
		For nX := 1 to FCount()	
			If AllTrim(FieldName(nX)) == "M0_CGC"
				AADD(aVariaveis,{FieldName(nX),Transform(FieldGet(nX),"@R 99.999.999/9999-99")})
			Else
				If !(AllTrim(FieldName(nX)) == "M0_NOME")
					AADD(aVariaveis,{FieldName(nX),FieldGet(nX)})
				Endif
			Endif
		Next
		/*-*/
		nPosSE5 := SE1->(Recno())
		(cArqTmp)->(DbGotop())
		
		While (cAliasQry1)->(!eof()) .And. ((cAliasQry1)->M0_CGC == cCNPJAtu) .And. ((cAliasQry1)->M0_INSC == cInscAtu)  
			SE1->(DbSeek((cAliasQry1)->(E1_FILIAL + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO)))
			oSection1:PrintLine()
			(cAliasQry1)->(DbSkip())
			(cArqTmp)->(DbSkip())	
			oReport:IncMeter()
		Enddo
		
		SE1->(DbGoto(nPosSE5))
		/*-*/
		bBreak := oReport:bOnPageBreak
		oReport:OnPageBreak({||	})
		If lImpTermos
			If ! Empty(cArqAbert)
				ImpTerm2(cArqAbert,aVariaveis,,,,oReport)
				oReport:EndPage()
			Endif
			If ! Empty(cArqEncer)
				ImpTerm2(cArqEncer,aVariaveis,,,,oReport)
				oReport:EndPage()
			Endif
		Endif
		oReport:SetPageNumber(MV_PAR03)
		oReport:OnPageBreak(bBreak)
	EndDo
	lImpTermos := .F.
EndIf
/* GESTAO - fim
*/
oSection1:Finish()                  

oReport:OnPageBreak({||	})
/*
GESTAO - inicio*/
If lImpTermos .And. !Empty(cArqAbert) // Impressao dos Termos
	For nFil := 1 To Len(aSelFil)
		dbSelectArea("SM0")
		SM0->(DbGoTo(aSelFil[nFil,3]))
		aVariaveis := Aclone(aVarParam)

		For nX := 1 to FCount()	
			If AllTrim(FieldName(nX)) == "M0_CGC"
				AADD(aVariaveis,{FieldName(nX),Transform(FieldGet(nX),"@R 99.999.999/9999-99")})
			Else
				If !(AllTrim(FieldName(nX)) == "M0_NOME")
					AADD(aVariaveis,{FieldName(nX),FieldGet(nX)})
				Endif
			Endif
		Next
		
		If cArqAbert#""
			oReport:EndPage()
			ImpTerm2(cArqAbert,aVariaveis,,,,oReport)
		Endif
	
		If cArqEncer#""
			oReport:EndPage()
			ImpTerm2(cArqEncer,aVariaveis,,,,oReport)
		Endif
	Next
Endif
/*
GESTAO - inicio */
SM0->(DbGoTo(nRegSM0))
#IFDEF TOP
	If Select(cAliasQry1) > 0 
		DbSelectArea(cAliasQry1)
		DbCloseArea()
		Ferase(cAliasQry1 + GetDBExtension())	// Elimina arquivos de Trabalho
		Ferase(cAliasQry1 + OrdBagExt())		// Elimina arquivos de Trabalho
	Endif
	If Select( cArqTmp ) > 0 .And. !Empty( cArqTmp )
		DbSelectArea( cArqTmp )
		DbCloseArea()
	EndIf
	RestArea(aArea)
#ENDIF
/* GESTAO - fim
*/
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fa020GerTrb³ Autor ³                      ³ Data ³27/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F020GerTrb(cAliasQry1)		
Local cQuery		:= ""
Local nPosFil		:= 0
Local nRegSM0		:= 0
Local nX			:= 0
Local cTmpFil		:= ""
Local aSM0			:= {}
Local aArea			:= {}
Local aSelFil		:= {}
Local aFilCNPJ		:= {}
Local lRastro := If(FindFunction("FVerRstFin"),FVerRstFin(),.F.)
Local cFilImp := ""

aArea := GetArea()
nRegSM0 := SM0->(Recno())
F020AgrFil(,@aSelFil)

/*-*/
aCampos:={}		
Aadd(aCampos,{"M0_CGC","C",TamSX3("A1_CGC")[1],0})		
Aadd(aCampos,{"M0_INSC","C",TamSX3("A1_INSCR")[1],0})				
Aadd(aCampos,{"ASM0RECNO","N",10,0})
Aadd(aCampos,{"E1_FILIAL","C",TamSX3("E1_FILIAL")[1],0})		
Aadd(aCampos,{"E1_PREFIXO","C",TamSX3("E1_PREFIXO")[1],0})		
Aadd(aCampos,{"E1_NUM","C",TamSX3("E1_NUM")[1],0})		
Aadd(aCampos,{"E1_PARCELA","C",TamSX3("E1_PARCELA")[1],0})				
Aadd(aCampos,{"E1_TIPO","C",TamSX3("E1_TIPO")[1],0})
Aadd(aCampos,{"E1_EMISSAO","D",8,0})		
Aadd(aCampos,{"E1_EMIS1","D",8,0})		
Aadd(aCampos,{"E1_VENCREA","D",8,0})		
Aadd(aCampos,{"E1_BAIXA","D",8,0})							
Aadd(aCampos,{"E1_VALOR","N",TamSX3("E1_VALOR")[1],TamSX3("E1_VALOR")[2]})		
Aadd(aCampos,{"E1_MOEDA","N",TamSX3("E1_MOEDA")[1],0})							
Aadd(aCampos,{"E1_TXMOEDA","N",TamSX3("E1_TXMOEDA")[1],TamSX3("E1_TXMOEDA")[2]})		
Aadd(aCampos,{"E1_CLIENTE","C",TamSX3("E1_CLIENTE")[1],0})		
Aadd(aCampos,{"E1_LOJA","C",TamSX3("E1_LOJA")[1],0})		
Aadd(aCampos,{"A1_NOME","C",TamSX3("A1_NOME")[1],0})
Aadd(aCampos,{"A1_MUN","C",TamSX3("A1_MUN")[1],0})
Aadd(aCampos,{"A1_EST","C",TamSX3("A1_EST")[1],0})

cAliasQry1 := CriaTrab(aCampos)
DbUseArea(.T.,,cAliasQry1,cAliasQry1,.F.,.F.)
IndRegua(cAliasQry1,cAliasQry1,"M0_CGC + M0_INSC + E1_FILIAL + DTOS(E1_EMISSAO) + E1_PREFIXO + E1_NUM + E1_PARCELA + E1_TIPO",,,"Selecionando Registros...")
/*
Crio o arquivo temporario para aglutinar por CNPJ */
cQuery := "SELECT SE1.E1_FILIAL,SE1.E1_PREFIXO,SE1.E1_NUM,SE1.E1_PARCELA,SE1.E1_TIPO,SE1.E1_EMISSAO,SE1.E1_EMIS1,SE1.E1_VALOR,SE1.E1_VENCREA,SE1.E1_BAIXA,SE1.E1_MOEDA,SE1.E1_TXMOEDA,SE1.E1_CLIENTE,SE1.E1_LOJA"
cQuery += " FROM " + RetSqlName("SE1") + " SE1"
cQuery += " WHERE SE1.E1_FILIAL " + GetRngFil( aSelFil, "SE1", .T., @cTmpFil)
cQuery += " AND SE1.E1_EMISSAO >= '" + Dtos(MV_PAR01) + "'" 
cQuery += " AND SE1.E1_EMISSAO <= '" + Dtos(MV_PAR02) + "'"
cQuery += " AND SE1.E1_TIPO IN ('" + MVDUPLIC + "','" + MVNOTAFIS + "') "
cQuery += " AND SE1.D_E_L_E_T_=' '"
If lRastro
	// Seleciona apenas as parcelas de um dedobramento, removendo o titulo que foi desdobrado.
	cQuery += " AND( SE1.E1_DESDOBR = '2'"
	cQuery += " OR 'FINA040' NOT IN (SE1.E1_ORIGEM)"
	cQuery += " OR ( SE1.E1_DESDOBR = '1'" 
	cQuery += " AND EXISTS(SELECT * FROM "+ RetSqlName("FI7")+" FI7"+;
				" WHERE SE1.E1_FILIAL = FI7.FI7_FILIAL"+;
				" AND SE1.E1_FILIAL = FI7.FI7_FILDES"+;
				" AND SE1.E1_PREFIXO = FI7.FI7_PRFDES"+;
				" AND SE1.E1_NUM = FI7.FI7_NUMDES"+;
				" AND SE1.E1_PARCELA = FI7.FI7_PARDES"+;
				" AND SE1.E1_TIPO = FI7.FI7_TIPDES"+;
				" AND SE1.E1_CLIENTE = FI7.FI7_CLIDES"+;
				" AND SE1.E1_LOJA = FI7.FI7_LOJDES"+;
				" AND FI7.D_E_L_E_T_ = ' ' )))"
EndIf

cQuery := ChangeQuery(cQuery)

cArqTmp := GetNextAlias()
DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cArqTmp, .T., .T.)
TCSetField(cArqTmp,"E1_EMISSAO","D",8,0)
TCSetField(cArqTmp,"E1_EMIS1","D",8,0)
TCSetField(cArqTmp,"E1_VENCREA","D",8,0)
TCSetField(cArqTmp,"E1_BAIXA","D",8,0)
/*-*/
aSM0 := FwLoadSM0(.T.)
While !((cArqTmp)->(Eof()))
	If Empty((cArqTmp)->E1_FILIAL) .And. Empty(FwFilial("SE1")) 
		cFilImp:= FWCodFil() 
	Else 
		cFilImp:= (cArqTmp)->E1_FILIAL
	EndIf
	nPosFil := Ascan(aSM0,{|sm0| sm0[SM0_CODFIL] == cFilImp .And. sm0[SM0_GRPEMP] == cEmpAnt})
	If nPosFil > 0
		DbSelectArea("SA1")
		SA1->(DbSeek(xFilial("SA1",(cArqTmp)->E1_FILIAL) + (cArqTmp)->E1_CLIENTE + (cArqTmp)->E1_LOJA))
		SM0->(DbGoto(aSM0[nPosFil,SM0_RECNO]))
		/*
		Agrupa as filiais por CNPJ */
		nPosFil := Ascan(aFilCNPJ,{|sm0| sm0[1] == SM0->M0_CGC .And. sm0[2] == SM0->M0_INSC})
		If nPosFil == 0
			Aadd(aFilCNPJ,{SM0->M0_CGC,SM0->M0_INSC,SM0->(Recno()),{(cArqTmp)->E1_FILIAL}})
			nPosFil := Len(aFilCNPJ)
		Else
			If Ascan(aFilCNPJ[nPosFil,4],(cArqTmp)->E1_FILIAL) == 0
				Aadd(aFilCNPJ[nPosFil,4],(cArqTmp)->E1_FILIAL)
			Endif
		Endif
		RecLock(cAliasQry1,.T.)
		Replace (cAliasQry1)->M0_CGC		With SM0->M0_CGC
		Replace (cAliasQry1)->M0_INSC		With SM0->M0_INSC
		Replace (cAliasQry1)->E1_FILIAL		With (cArqTmp)->E1_FILIAL		
		Replace (cAliasQry1)->E1_PREFIXO	With (cArqTmp)->E1_PREFIXO		
		Replace (cAliasQry1)->E1_NUM		With (cArqTmp)->E1_NUM		
		Replace (cAliasQry1)->E1_PARCELA	With (cArqTmp)->E1_PARCELA		
		Replace (cAliasQry1)->E1_TIPO		With (cArqTmp)->E1_TIPO
		Replace (cAliasQry1)->E1_EMISSAO	With (cArqTmp)->E1_EMISSAO		
		Replace (cAliasQry1)->E1_EMIS1		With (cArqTmp)->E1_EMIS1			
		Replace (cAliasQry1)->E1_VENCREA	With (cArqTmp)->E1_VENCREA		
		Replace (cAliasQry1)->E1_BAIXA		With (cArqTmp)->E1_BAIXA							
		Replace (cAliasQry1)->E1_VALOR		With (cArqTmp)->E1_VALOR		
		Replace (cAliasQry1)->E1_MOEDA		With (cArqTmp)->E1_MOEDA		
		Replace (cAliasQry1)->E1_TXMOEDA	With (cArqTmp)->E1_TXMOEDA
		Replace (cAliasQry1)->E1_CLIENTE	With (cArqTmp)->E1_CLIENTE		
		Replace (cAliasQry1)->E1_LOJA		With (cArqTmp)->E1_LOJA		
		Replace (cAliasQry1)->A1_NOME		With SA1->A1_NOME		
		Replace (cAliasQry1)->A1_MUN		With SA1->A1_MUN		
		Replace (cAliasQry1)->A1_EST		With SA1->A1_EST
		Replace (cAliasQry1)->ASM0RECNO		With nPosFil
		MsUnLock()
	Endif
	(cArqTmp)->(DbSkip())
Enddo
DbSelectArea(cArqTmp)
CtbTmpErase(cTmpFil)
SM0->(DbGoTo(nRegSM0))
RestArea(aArea)
Return(Aclone(aFilCNPJ))

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³Fa020AgrFil³ Autor ³                      ³ Data ³27/08/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto Report do Relatório                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function F020AgrFil(aCNPJ,aFil)
Local nPosFil		:= 0
Local nX			:= 0
Local nRegSM0		:= 0
Local aSM0			:= {}
Local aArea			:= {}

Default aCNPJ		:= {}
Default aFil		:= {}

aArea := GetArea()
nRegSM0 := SM0->(Recno())

If  FindFunction("AdmGetFil")
	aFil := AdmGetFil(.F.,.F.,"SE1")
Endif
If Empty(aFil)
	Aadd(aFil,cFilAnt)
Endif


/*-*/
aSM0 := FwLoadSM0(.T.)
For nX := 1 To Len(aFil)
	nPosFil := Ascan(aSM0,{|sm0| sm0[SM0_CODFIL] == aFil[nX]})
	If nPosFil > 0
		SM0->(DbGoto(aSM0[nPosFil,SM0_RECNO]))
		nPosFil := Ascan(aCNPJ,{|sm0| sm0[1] == SM0->M0_CGC .And. sm0[2] == SM0->M0_INSC})
		If nPosFil == 0
			Aadd(aCNPJ,{SM0->M0_CGC,SM0->M0_INSC,SM0->(Recno()),{aFil[nX]}})
			nPosFil := Len(aCNPJ)
		Else
			If Ascan(aCNPJ[nPosFil,4],aFil[nX]) == 0
				Aadd(aCNPJ[nPosFil,4],aFil[nX])
			Endif
		Endif
	Endif
Next
SM0->(DbGoTo(nRegSM0))
RestArea(aArea)
Return()

/*
---------------------------------------------------------- RELEASE 3 ---------------------------------------------
*/





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINR020R3 ºAutor  ³Claudio D. de Souza º Data ³  10/04/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Imprime o livro registro de duplicatas                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Finr020R3
// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para a fun‡„o SetPrint () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cArea      := ""
Local cDesc1     := ""
Local cDesc2     := ""
Local cDesc3     := ""
Local cTamanho 
Local wnrel		  := "FINR020"
Local cString:="SE1"

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Par„metros para a fun‡„o Cabec () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cPerg      := ""
Local cRelatorio := ""
Local cTitulo    := ""

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Vari veis utilizadas para impressao do cabe‡alho e rodap‚ ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private Li     := 0
Private M_Pag  := 1

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Vari veis utilizadas pela fun‡„o SetDefault () ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := { STR0001, 1,STR0002, 1, 2, 1, "",1 } //"Zebrado"###"Administração"
Private nLastKey := 0

cArea      := "SE1"
cDesc1     := STR0003 //"Este programa imprimirá o Livro Registro de duplicatas"
cDesc2     := ""
cDesc3     := ""
cPerg      := "FIN020"  // Nome do grupo de perguntas
cRelatorio := "FINR020" // Nome do relat¢rio em disco
cTitulo    := STR0004 //"Livro do registro de duplicatas"
cTamanho   := "G"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros												³
//³ mv_par01		 // Da Emissao															³
//³ mv_par02		 // Ate a Emissao														³
//³ mv_par03       // Pagina Inicial                       						³
//³ mv_par04       // Pagina Final                          					³
//³ mv_par05       // Numero da Pag p/ Reiniciar            					³
//³ mv_par06       // So Livro/Livro e Termos/So Termos    						³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte ( cPerg, .F. )

cRelatorio := SetPrint ( cArea, cRelatorio,  cPerg, @cTitulo, cDesc1, cDesc2, cDesc3,;
															  .F.,, NIL, cTamanho )

If nLastKey != 27
	SetDefault ( aReturn, cArea )
	RptStatus({|lEnd| Fa020Imp(@lEnd,wnRel,cString)},cTitulo)
Endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³ FA020Imp ³ Autor ³ Claudio D. de Souza   ³ Data ³ 10/04/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³ Livro de Duplicatas                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³ FA020Imp(lEnd,wnRel,cString)                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ FINR020                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros ³ lEnd    - A‡Æo do Codeblock                                ³±±
±±³           ³ wnRel   - T¡tulo do relat¢rio                              ³±±
±±³           ³ cString - Mensagem                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function FA020Imp(lEnd,wnRel,cString)

Local cAliasTmp
Local nX
Local aVariaveis
Local lImplivro
Local lImpTermos
Local	cArqAbert := ""
Local	cArqEncer := ""
Local cOrder	 := "DTOS(E1_EMISSAO)+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
Local nLin		 := 80
Local nPagina 	 := MV_PAR03 // Pagina inicial
Local cFilterUser := aReturn[7]
Local lRastro := If(FindFunction("FVerRstFin"),FVerRstFin(),.F.)

#IFDEF TOP
	Local aStru := SE1->(DbStruct())
	Local cQuery
#ELSE
	Local cIndTmp
	Local nIndex
	Local cFiltro	 := ""
#ENDIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao de Termo / Livro                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case mv_par06 == 1  // Imprime so livro
		lImpLivro	:= .T. 
		lImpTermos	:= .F.
	Case mv_par06 == 2 // Imprime livro e termos
		lImpLivro	:= .T. 
		lImpTermos	:= .T.
	Case mv_par06 == 3 // Imprime so termos
		lImpLivro	:= .F. 
		lImpTermos	:= .T.
EndCase		

If lImpLivro
	#IFDEF TOP
		cAliasTmp := "FINR020"
		cOrder	 := "E1_EMISSAO+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO"
		cQuery := " SELECT *"
		cQuery += " FROM "+RetSqlName("SE1") + " SE1"
		cQuery += " WHERE"
		cQuery += " SE1.E1_FILIAL = '"+xFilial("SE1") + "' AND "
		cQuery += " SE1.E1_EMISSAO 	BETWEEN '"+DTOS(MV_PAR01)+ "' AND '" + DTOS(MV_PAR02) + "' AND"
		cQuery += " SE1.E1_TIPO IN " + FormatIn(MVDUPLIC + "/" + MVNOTAFIS,"/") + " AND"
		cQuery += " SE1.D_E_L_E_T_=' '"
		If lRastro
			// Seleciona apenas as parcelas de um dedobramento, removendo o titulo que foi desdobrado.
			cQuery += " AND( SE1.E1_DESDOBR = '2'"
			cQuery += " OR 'FINA040' NOT IN (SE1.E1_ORIGEM)"
			cQuery += " OR ( SE1.E1_DESDOBR = '1'" 
			cQuery += " AND EXISTS(SELECT * FROM "+ RetSqlName("FI7")+" FI7"+;
						" WHERE SE1.E1_FILIAL = FI7.FI7_FILIAL"+;
						" AND SE1.E1_FILIAL = FI7.FI7_FILDES"+;
						" AND SE1.E1_PREFIXO = FI7.FI7_PRFDES"+;
						" AND SE1.E1_NUM = FI7.FI7_NUMDES"+;
						" AND SE1.E1_PARCELA = FI7.FI7_PARDES"+;
						" AND SE1.E1_TIPO = FI7.FI7_TIPDES"+;
						" AND SE1.E1_CLIENTE = FI7.FI7_CLIDES"+;
						" AND SE1.E1_LOJA = FI7.FI7_LOJDES"+;
						" AND FI7.D_E_L_E_T_ = ' ' )))"
		EndIf
		cQuery += " ORDER BY " + SqlOrder(cOrder)
		cQuery := ChangeQuery(cQuery)
	
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasTmp,.T.,.T.)	
		For nX :=  1 To Len(aStru)
			If aStru[nX][2] <> "C"
				TcSetField(cAliasTmp,aStru[nX][1],aStru[nX][2],aStru[nX][3],aStru[nX][4])
			EndIf
		Next nX
	#ELSE
		cFiltro := "E1_FILIAL  == '"+xFilial("SE1") + "' .And. "
		cFiltro += "DTOS(E1_EMISSAO) >= '"+DTOS(MV_PAR01) + "' .And. "
		cFiltro += "DTOS(E1_EMISSAO) <= '"+DTOS(MV_PAR02) + "' .And. "
		cFiltro += "E1_TIPO 	$ '"+MVDUPLIC+"/"+MVNOTAFIS + "'"
		dbSelectArea("SE1")
		dbSetOrder(6)
		cIndTmp := CriaTrab(,.F.)
		IndRegua("SE1",cIndTmp,cOrder,,cFiltro)
		nIndex := RetIndex("SE1")
		dbSetIndex(cIndTmp+OrdBagExt())
		dbSetOrder(nIndex+1)
		dbGotop()
		cAliasTmp := "SE1"
	#ENDIF
	While (cAliasTmp)->(!Eof())
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Considera filtro do usuario                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(cFilterUser).and.!(&cFilterUser)
			dbSkip()
			Loop
		Endif
	
		If nLin > 58
			// Se a pagina atual for maior que a pagina a final, reinicia a numeracao
			// pela pagina definida pelo usuario
			If nPagina > MV_PAR04
				nPagina := MV_PAR05
			EndIf
			Fr020Cabec(@nLin,@nPagina)
      EndIf
      Fr020Detalhe(@nLin,cAliasTmp)
      FmtLin(,{"+-------------+---------------+-------------------+----------------+----------------------------------------+-------------------+---------------+--------------+-------------------------------------------------+"},,,@nLin) // "+-------------+---------------+-------------------+----------------+----------------------------------------+-------------------+---------------+--------------+-------------------------------------------------+"
		(cAliasTmp)->(DbSkip())
	End
Endif
If lImpTermos 							// Impressao dos Termos
	cArqAbert := GetMv("MV_LDUPABE",,"")
	cArqEncer := GetMv("MV_LDUPENC",,"")
//   If Empty(cArqAbert)
//		ApMsgAlert(	STR0005+; //"Devem ser criados os parametros MV_LDUPABE e MV_LDUPENC."
//						STR0006) //"Utilize como base o parametro MV_LDIARAB."
//	Endif
Endif

If lImpTermos .And. ! Empty(cArqAbert)	// Impressao dos Termos

	dbSelectArea("SM0")
	aVariaveis:={}

	For nX := 1 to FCount()	
		If FieldName(nX)=="M0_CGC"
			AADD(aVariaveis,{FieldName(nX),Transform(FieldGet(nX),"@R 99.999.999/9999-99")})
		Else
			If FieldName(nX)!="M0_NOME"
				AADD(aVariaveis,{FieldName(nX),FieldGet(nX)})
			Endif
		Endif
	Next

	dbSelectArea("SX1")
	dbSeek( Padr( "FIN020" , Len( X1_GRUPO ) , ' ' ) + "01" )

	While SX1->X1_GRUPO == Padr( "FIN020" , Len( X1_GRUPO ) , ' ' )
		AADD(aVariaveis,{Rtrim(Upper(X1_VAR01)),&(X1_VAR01)})
		dbSkip()
	End

	If !File(cArqAbert)
		aSavSet := __SetSets()
		cArqAbert := CFGX024(,STR0007) // Editor de Termos de Livros //"Livro de Duplicatas"
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
	Endif

	If !File(cArqEncer)
		aSavSet := __SetSets()
		cArqEncer := CFGX024(,STR0007) // Editor de Termos de Livros //"Livro de Duplicatas"
		__SetSets(aSavSet)
		Set(24,Set(24),.t.)
	Endif

	If cArqAbert#NIL
		ImpTerm2(cArqAbert,aVariaveis,AvalImp(132))
	Endif

	If cArqEncer#NIL
		ImpTerm2(cArqEncer,aVariaveis,AvalImp(132))
	Endif	 
Endif

dbSelectArea("SE1")
dbCloseArea()
ChKFile("SE1")
dbSelectArea(cAliasTmp)
dbCloseArea()

If aReturn[5] = 1
	Set Printer To
	Commit
	Ourspool(wnrel)
End
MS_FLUSH()
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³Fr020Cabec     ³Autor³Claudio D. de Souza ³ Data ³ 17.04.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cabecalho do Livro de Duplicatas                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function Fr020Cabec(nLin,nPagina)
Local aL
Local cPicCgc

aL := Array(10)

aL[01] :=	"+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
aL[02] :=	"|"+ PadC(STR0008,166)+STR0009 //"R E G I S T R O   D E   D U P L I C A T A S"###"FOLHA: ####### |"
aL[03] :=	"|                                                                                                                                                                                                                |"
aL[04] :=	STR0010 //"| EMPRESA:#############################################################################################################################                                               |"
aL[05] :=	STR0011 //"| INSC.EST.: ################   C.N.P.J: ################################                                                                                                             |"
aL[06] :=	"|                                                                                                                                                                                                                |"
aL[07] :=	"+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
aL[08] :=	STR0012 //"|No. de Ordem |Data da |Data da   |           Valor|Nome do Comprador                       | Domicilio         |Data do   |Data do |                  Anotacoes das reformas         |"
aL[09] :=	STR0013 //"|             |Emissao |Expedicao |                |                                        |                   |Vencimento|Pagto.  |Prorrogaçoes e outras circunstancias necessarias |"
aL[10] :=	"+-------------+---------------+-------------------+----------------+----------------------------------------+-------------------+---------------+--------------+-------------------------------------------------+"
//		       123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123456789x123
//    	            10        20        30        40        50        60        70        80        90       100       110       120       130       140       150       160       170       180
cPicCgc	:=PesqPict("SA1","A1_CGC")

nLin:=1
@ 00,00 PSAY AvalImp(220)
FmtLin(,aL[01],,,@nLin) // "+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
FmtLin({Transform(nPagina,"@E 999,999")},aL[02],,,@nLin) // "|                                                     REGISTRO DE DUPLICADAS                                                                                           FOLHA: 999.999 |"
FmtLin(,aL[03],,,@nLin) // "|                                                                                                                                                                                     |"
FmtLin({SM0->M0_NOMECOM},aL[04],,,@nLin) // "| EMPRESA:#########################################                                                                                   																|"
FmtLin({InscrEst(),Transform(SM0->M0_CGC,cPicCgc)},aL[05],,,@nLin)  // "| INSC.EST.: ################   C.N.P.J: ################################                                                                                                             |"
FmtLin(,aL[06],,,@nLin) // "|                                                                                                                                                                                     |"
FmtLin(,aL[07],,,@nLin) // "+-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
FmtLin(,aL[08],,,@nLin) // "|No. de Ordem |Data da |Data da   |           Valor|Nome do Comprador                       | Domicilio         |Data do   |Data do |                  Anotacoes das reformas         |"
FmtLin(,aL[09],,,@nLin) // "|             |Emissao |Expedicao |9.999.999.999,99|1234567890123456789012345678901234567890|1234567890123456789|Vencimento|Pagto.  |Prorrograçoes e outras circunstancias necessarias|"
FmtLin(,aL[10],,,@nLin) // "+-------------+--------+----------+----------------+----------------------------------------+-------------------+----------+--------+-------------------------------------------------+"

nPagina:=nPagina+1

Return Nil

Static Function Fr020Detalhe(nLin,cAliasTmp)
Local aL :=	{"|#############|###############|###################|################|########################################|###################|###############|##############|                                                 |"}
Local cNumOrdem := (cAliasTmp)->E1_PREFIXO

If !Empty((cAliasTmp)->E1_PREFIXO)
	cNumOrdem += "-"+(cAliasTmp)->E1_NUM
Else	
	cNumOrdem := (cAliasTmp)->E1_NUM
Endif
If !Empty((cAliasTmp)->E1_PARCELA)
	cNumOrdem += "-"+(cAliasTmp)->E1_PARCELA
Endif

SA1->(MsSeek(xFilial("SA1")+(cAliasTmp)->E1_CLIENTE))
FmtLin({cNumOrdem,(cAliasTmp)->E1_EMISSAO,(cAliasTmp)->E1_EMIS1,Transform(xMoeda((cAliasTmp)->E1_VALOR,(cAliasTmp)->E1_MOEDA,1,,,If(cPaisLoc=="BRA",(cAliasTmp)->E1_TXMOEDA,0)),"@E 9,999,999,999.99"),Pad(SA1->A1_NOME,40),Pad(SA1->A1_MUN,16)+"/"+SA1->A1_EST,(cAliasTmp)->E1_VENCREA,(cAliasTmp)->E1_BAIXA},aL[01],,,@nLin)

Return Nil
