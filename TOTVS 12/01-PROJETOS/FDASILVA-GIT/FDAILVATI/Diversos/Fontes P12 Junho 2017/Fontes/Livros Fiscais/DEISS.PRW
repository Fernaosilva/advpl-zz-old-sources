#include 'protheus.ch'
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³DEISS     ºAutor  ³Microsiga           º Data ³  24/08/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para processamento do livro fiscal de ISS onde ar-   º±±
±±º          ³ mazenas as informacoes em um arquivo trabalho para poste-  º±±
±±º          ³ riores leituras no .INI                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function DEISS(aTrbs, aFilsCalc)
Local lRet		:=	.T.
Local lProcessa	:=	.T.
Local nX		:=	0
Local aStru		:=	{}
Local cArq		:=	""
Local cDbf1		:=	"F3_FILIAL=='"+xFilial ("SF3")+"' .AND. DToS (F3_ENTRADA)>='"+DToS (MV_PAR01)+"' .AND. DToS (F3_ENTRADA)<='"+DToS (MV_PAR02)+"' .AND. F3_TIPO=='S' "
Local cTop1		:=	"F3_FILIAL='"+xFilial ("SF3")+"' AND F3_ENTRADA>='"+DToS (MV_PAR01)+"' AND F3_ENTRADA<='"+DToS (MV_PAR02)+"' AND F3_TIPO='S' "
Local aSF3		:=	{"SF3", ""}
Local cFilOrig	:= cFilAnt
Local cRecIss	:= ''

Default aFilsCalc:= { { .T., cFilAnt } }

If Len (aTrbs)>0
	For nX := 1 To Len (aTrbs)
		If File (aTrbs[nX,1]+GetDBExtension ())
			DbSelectArea (aTrbs[nX,2])
			DbCloseArea ()
			Ferase (aTrbs[nX,1]+GetDBExtension ())
			Ferase (aTrbs[nX,1]+OrdBagExt ())
		Endif
	Next (nX)
	
	lProcessa	:=	.F.
EndIf

If lProcessa
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³TRP para o Registros Prestados ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                                                               

	aAdd (aStru, {"RP_CHAVE",	"C",	060,	0})
	aAdd (aStru, {"RP_CNPJP",	"C",	014,	0})
	aAdd (aStru, {"RP_SERIE",	"C",	TamSx3("F3_SERIE")[1],	0})		
	aAdd (aStru, {"RP_INSCR",  	"N",	009,	0})
	aAdd (aStru, {"RP_ANOMES",	"C",	006,	0})
	aAdd (aStru, {"RP_CODATIV",	"C",	006,	0})
	aAdd (aStru, {"RP_DEMISS",	"C",	002,	0})
	aAdd (aStru, {"RP_NFINICI",	"N",	009,	0})
	aAdd (aStru, {"RP_NFFINAL",	"N",	009,	0})
	aAdd (aStru, {"RP_TPLANC",	"C",	025,	0})
	aAdd (aStru, {"RP_VLNF",		"N",	012,	2})
	aAdd (aStru, {"RP_ALIQISS",	"N",	005,	2})
	aAdd (aStru, {"RP_VLISS",	"N",	011,	2})
	aAdd (aStru, {"RP_RAZAO",	"C",	100,	0})
	aAdd (aStru, {"RP_VLDESC",	"N",	012,	2})
	aAdd (aStru, {"RP_CNPJT",	"C",	014,	0})
	aAdd (aStru, {"RP_SDOC",		"C",	005,	0})	
                          
	cArq	:=	CriaTrab(aStru)
	dbUseArea(.T.,__LocalDriver,cArq,"TRP")
	IndRegua("TRP",cArq,"RP_CHAVE") 
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³TRB para o registro M³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd (aStru, {"RC_CHAVE",	"C",	060,	0})
	aAdd (aStru, {"RC_INSCR",  "N",		009,	0})
	aAdd (aStru, {"RC_ANOMES",	"C",	006,	0})
	aAdd (aStru, {"RC_CODATIV",	"C",	006,	0})
	aAdd (aStru, {"RC_DEMISS",	"C",	002,	0})
	aAdd (aStru, {"RC_NFINICI",	"N",	009,	0})
	aAdd (aStru, {"RC_NFFINAL",	"N",	009,	0})
	aAdd (aStru, {"RC_SERIE",	"C",	TamSx3("F3_SERIE")[1],	0})
	aAdd (aStru, {"RC_TPLANC",	"C",	025,	0})
	aAdd (aStru, {"RC_VLNF",	"N",	012,	2})
	aAdd (aStru, {"RC_ALIQISS",	"N",	005,	2})
	aAdd (aStru, {"RC_VLISS",	"N",	011,	2})
	aAdd (aStru, {"RC_CNPJT",	"C",	014,	0})
	aAdd (aStru, {"RC_RAZAO",	"C",	100,	0})
	aAdd (aStru, {"RC_VLDESC",	"N",	012,	2})
	aAdd (aStru, {"RC_CNPJP",	"C",	014,	0})
	aAdd (aStru, {"RC_SDOC",		"C",	005,	0})	
	   
	cArq	:=	CriaTrab(aStru)
	dbUseArea(.T.,__LocalDriver,cArq,"TRC")
	IndRegua("TRC",cArq,"RC_CHAVE") 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processamento para alimentar os TRs criados acima³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//	DbSelectArea ("SA1")
	SA1->(DbSetOrder (1))

	DbSelectArea ("SF3")
	SF3->(DbSetOrder (1))
	FsQuery (aSF3, 1, cTop1, cDbf1, SF3->(IndexKey ()),,,,,,,IIf(lAglFil,aFilsCalc,NIL))
	SF3->(DbGoTop ())
	Do While !SF3->(Eof ()) 
		cFilAnt := IIf(Empty(SF3->F3_FILIAL),cFilAnt,SF3->F3_FILIAL)
		If Left (SF3->F3_CFO, 1)>="5"
			If SA1->(DbSeek (xFilial ("SA1")+SF3->F3_CLIEFOR+SF3->F3_LOJA))
                 
				If !Empty (SF3->F3_RECISS)
					cRecIss		:=	Iif (SF3->F3_RECISS$"1S", "S", "N")
				Else
					cRecIss		:=	Iif (SA1->A1_RECISS$"1S", "S", "N")
				EndIf

				If !TRP->(DbSeek (xFilial ("SF3")+SF3->F3_NFISCAL+SF3->F3_SERIE+SF3->F3_CLIEFOR+SF3->F3_LOJA))
					RecLock ("TRP", .T.)                          
					TRP->RP_CHAVE  	:= xFilial ("SF3")+SF3->F3_NFISCAL+SF3->F3_SERIE+SF3->F3_CLIEFOR+SF3->F3_LOJA
					TRP->RP_ANOMES	:=	StrZero(Year(SF3->F3_EMISSAO),4)+StrZero(Month(SF3->F3_EMISSAO),2)
					TRP->RP_CODATIV	:= Iif(!Empty (SF3->F3_CFPS),SF3->F3_CFPS,"")
					TRP->RP_DEMISS	:=	StrZero(Day(SF3->F3_EMISSAO),2)
					TRP->RP_NFINICI	:=	Val(SF3->F3_NFISCAL)
					TRP->RP_NFFINAL	:=	Val(SF3->F3_NFISCAL)
					TRP->RP_SERIE	:=	Left(Alltrim(SF3->F3_SERIE),5)
					TRP->RP_TPLANC	:=	Iif(!Empty(SF3->F3_DTCANC).Or."CANCEL"$SF3->F3_OBSERV,"C",Iif(cRecIss$"S","R",Iif(!Empty(SF3->F3_ISENICM),"I","N")))
					TRP->RP_VLNF	:=	SF3->F3_VALCONT
					TRP->RP_ALIQISS	:=	SF3->F3_ALIQICM
					TRP->RP_VLISS	:=	Iif(SF3->F3_TIPO=='S',SF3->F3_VALICM,0) 
					TRP->RP_CNPJT	:=	SA1->A1_CGC
					TRP->RP_RAZAO	:=	AllTrim (SA1->A1_NOME)    
					TRP->RP_CNPJP	:= SM0->M0_CGC
					TRP->RP_SDOC	:=	Left(Alltrim(SerieNfId("SF3",2,"F3_SERIE")),5)
					MsUnLock()
				EndIf
			EndIf
		Else
			DbSelectArea ("SA2")
				SA2->(DbSetOrder (1))
			If SA2->(DbSeek (xFilial ("SA2")+SF3->F3_CLIEFOR+SF3->F3_LOJA))
	
				If !Empty (SF3->F3_RECISS)
					cRecIss		:=	Iif (SF3->F3_RECISS$"2N", "S", "N")
				Else
					cRecIss		:=	Iif (SA2->A2_RECISS$"2N", "S", "N")
				EndIf
				
				If !TRC->(DbSeek (xFilial ("SF3")+ SF3->F3_NFISCAL+SF3->F3_SERIE+SF3->F3_CLIEFOR+SF3->F3_LOJA))
					RecLock ("TRC", .T.)
					TRC->RC_CHAVE  	:= xFilial ("SF3")+ SF3->F3_NFISCAL+SF3->F3_SERIE+SF3->F3_CLIEFOR+SF3->F3_LOJA
					TRC->RC_ANOMES	:=	StrZero(Year(SF3->F3_EMISSAO),4)+StrZero(Month(SF3->F3_EMISSAO),2)
					TRC->RC_CODATIV	:=	Iif(!Empty (SF3->F3_CFPS), SF3->F3_CFPS, "")
					TRC->RC_DEMISS	:=	StrZero(Day(SF3->F3_EMISSAO),2)
					TRC->RC_NFINICI	:=	Val(SF3->F3_NFISCAL)
					TRC->RC_NFFINAL	:=	Val(SF3->F3_NFISCAL)
					TRC->RC_SERIE	:=	Left(Alltrim(SF3->F3_SERIE),5)
					TRC->RC_TPLANC	:=	Iif(!Empty(SF3->F3_DTCANC).Or."CANCEL"$SF3->F3_OBSERV,"C",Iif(cRecIss$"S","R",Iif(!Empty(SF3->F3_ISENICM),"I","N")))
					TRC->RC_VLNF	:=	SF3->F3_VALCONT
					TRC->RC_ALIQISS	:=	SF3->F3_ALIQICM
					TRC->RC_VLISS	:=	Iif(SF3->F3_TIPO=='S',SF3->F3_VALICM,0) 
					TRC->RC_CNPJP	:=	SA2->A2_CGC
					TRC->RC_RAZAO	:=	AllTrim (SA2->A2_NOME)
					TRC->RC_CNPJT	:=	SM0->M0_CGC
					TRC->RC_SDOC	:=	Left(Alltrim(SerieNfId("SF3",2,"F3_SERIE")),5)
					MsUnLock()
				EndIf				
			EndIf
		EndIf	
	
		SF3->(DbSkip ())
	EndDo
	FsQuery (aSF3, 2)
	cFilAnt := cFilOrig
EndIf

Return (lRet)
