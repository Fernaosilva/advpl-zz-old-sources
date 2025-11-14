#include "FINR995.CH"
#include "SIGAWIN.CH"

#DEFINE _FORNECE  1
#DEFINE _LOJA     2
#DEFINE _VALOR    3
#DEFINE _MOEDA    4
#DEFINE _SALDO    5
#DEFINE _SALDO1   6
#DEFINE _EMISSAO  7
#DEFINE _VENCTO   8
#DEFINE _PREFIXO  9
#DEFINE _NUM     10
#DEFINE _PARCELA 11
#DEFINE _TIPO    12
#DEFINE _RECNO   13
#DEFINE _RETIVA  14
#DEFINE _RETIB   15
#DEFINE _NOME    16
#DEFINE _JUROS   17
#DEFINE _DESCONT 18
#DEFINE _NATUREZ 19
#DEFINE _ABATIM  20
#DEFINE _PAGAR   21
#DEFINE _MULTA   22
#DEFINE _RETIRIC 23
#DEFINE _RETSUSS 24
#DEFINE _RETSLI  25

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ FUNCAO   ³ FINR995  ³ AUTOR ³ Leonardo Ruben        ³ DATA ³ 30.12.99   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DESCRICAO³ Relacao das facturas na situacao de PRE-Orden de Pago        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ Generico - L
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando M.   ³25/08/00³xxxxxx³Tratamento para multi-moeda               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Finr995()        // incluido pelo assistente de conversao do AP5 IDE em 29/12/99



Local oReport

If FindFunction("TRepInUse") .And. TRepInUse()
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Interface de impressao                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oReport	:= ReportDef()
	oReport:PrintDialog()
Else
	FINR995R3()
EndIf

If Select("TRB") > 0
	DbSelectArea("TRB")
	DbCloseArea()
EndIf


Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportDef ºAutor  ³Paulo Augusto       º Data ³  21/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Tratamanto release 04                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Generico                                                   º±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef() 

Local oReport,oSection1,oSection2
Local cReport := "FINR995"
Local cTitulo := OemToAnsi(STR0005)
Local cDescri := OemToAnsi(STR0001) 

oReport  := TReport():New( cReport, STR0041, "FIR995" , { |oReport| ReportPrint( oReport, "SE2" ) }, cDescri )

oSection1 := TRSection():New( oReport,STR0009, {"SA2"}, )

TRCell():New( oSection1, "A2_COD" 	,"SA2",/*X3Titulo*/	,/*Picture*/,,/*lPixel*/,)
TRCell():New( oSection1, "A2_LOJA"	,"SA2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)	
TRCell():New( oSection1, "A2_NOME"	,"SA2",STR0027/*X3Titulo*/	,/*Picture*/,20/*Tamanho*/,/*lPixel*/,)
oSection1:SetNofilter({"SA2"})
                                                                                                            
oSection2 := TRSection():New( oSection1,STR0040, {"SE2"} )                                           
TRCell():New( oSection2, "A2_COD" 	,"SA2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "A2_LOJA"	,"SA2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "A2_NOME"	,"SA2",STR0027/*X3Titulo*/	,/*Picture*/,20/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "QTD" 	,"",STR0028+ CHR(13)+CHR(10) + STR0029 /*X3Titulo*/	,/*Picture*/,4/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_PREFIXO" 	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_NUM" 	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_PARCELA" 	,"SE2",/*X3Titulo*/	,/*Picture*//*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_TIPO"		,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_EMISSAO"	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_VENCTO"	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_SALDO"	,"SE2",/*X3Titulo*/	,/*Picture*/,13/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "E2_MOEDA"	,"SE2",/*X3Titulo*/	,/*Picture*/,/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "SLDMOEDA","",STR0030+ CHR(13)+CHR(10) + STR0031/*X3Titulo*/		,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "NVALIR"	,"",STR0032+ CHR(13)+CHR(10) + STR0033/*X3Titulo*/	,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "NVALIV"	,"",STR0032 + CHR(13)+CHR(10) +STR0034/*X3Titulo*/	,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "NVALRB" 	,"",STR0032+ CHR(13)+CHR(10) +STR0035 /*X3Titulo*/	,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "NVALOI"	,"",STR0036+ CHR(13)+CHR(10) +STR0037/*X3Titulo*/	,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,)
TRCell():New( oSection2, "NTOTPG"	,"",STR0038/*X3Titulo*/	,PesqPict("SE2","E2_VALOR")/*Picture*/,13/*Tamanho*/,/*lPixel*/,)
Return oReport




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ReportPrintºAutor  ³Paulo Augusto       º Data ³  21/07/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina de impressao                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAFIN                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportPrint( oReport )
Local nP:=1
Local nIndex
Local	lQuery	:=	.F.
//Declaracao de variaveis Multimoeda
Local cMoedaTx,nA,nC	:=	MoedFin()
Local oSection1 := oReport:Section(1)
Local oSection2 := oSection1:Section(1)  
Private lCalcRet	:=	.F.
Private nMoeda       
Private nDecs
Private nCondAgr	:=	1
Private aSE2	:=	{}
Private aRecnoSE2	:=	{}
Private aTxMoedas	:=	{}
Private nMoedaCor	:=	1
Private lRetPA	:=	(GetNewPar("MV_RETPA","N") == "S")
Private nTotBSUSS:= 0
Private nLimiteSUSS:= 0
Private lMsfil:= (cPaisLoc == "ARG") .And. SF1->(FieldPos("F1_MSFIL")) > 0 .And. SD1->(FieldPos("D1_MSFIL")) > 0 .AND. SE2->(FieldPos("E2_MSFIL")) > 0;
					.And. !Empty(xFilial("SF1")) .And. Empty(xFilial("SE2"))

If !Empty(oReport:uParam)
	Pergunte(oReport:uParam,.F.)
EndIf	
oReport:SetTitle(OemToAnsi(STR0004))

//Inicializar Array com as cotacoes e Nomes de Moedas segundo o arquivo SM2
Aadd(aTxMoedas,{"",1,PesqPict("SM2","M2_MOEDA1")})
For nA	:=	2	To nC
	cMoedaTx	:=	Str(nA,IIf(nA <= 9,1,2))
	If !Empty(GetMv("MV_MOEDA"+cMoedaTx))
		Aadd(aTxMoedas,{GetMv("MV_MOEDA"+cMoedaTx),RecMoeda(dDataBase,nA),PesqPict("SM2","M2_MOEDA"+cMoedaTx) })
	Else
		Exit
	Endif
Next


#IFDEF TOP
	If TcSrvType()<>"AS/400"
		lQuery	:=	.T.
	Endif
#ENDIF

lEnd    := .F.
cDesc1  := OemToAnsi(STR0001) // "Imprime informe de las PRE-ordenes de pago."
cDesc2  := ""
cDesc3  := ""
cString := "SE2"

//+------------------------------------+
//¦ Verifica as perguntas selecionadas ¦
//+------------------------------------+

//+-----------------------------------------+
//¦ Variaveis utilizadas para parametros    ¦
//¦ mv_par01       // Tipo                  ¦
//¦ mv_par02       // De Data de Vencimento ¦
//¦ mv_par03       // Ate Data de Vencimento¦
//¦ mv_par04       // De Fornecedor         ¦
//¦ mv_par05       // Ate Fornecedor        ¦
//¦ mv_par06       // Da Filial             ¦
//¦ mv_par07       // Ate Filial            ¦
//¦ mv_par08       // Calc. Retencoes       ¦
//¦ mv_par09       // Qual Moeda            ¦
//¦ mv_par10       // Outras Moedas         ¦
//¦ mv_par11       // De Emissao            ¦
//¦ mv_par12       // A Emissao             ¦
//+-----------------------------------------+
//+---------------------------------------+
//¦ Envia controle para a funçäo SETPRINT ¦
//+---------------------------------------+
Titulo := OemToAnsi(STR0004) // "Informe de PRE-Ordenes de pago"

dBaixa := dDataBase

lSint  := If( mv_par01==1,.f.,.t.)
lCalcRet := If(cPaisLoc <> "ARG",.F.,If( mv_par08==1,.T.,.F.)) // Acerto localizacao Argentina Alexandre Silva 10/10/01
nMoedaCor   := mv_par09
nDecs       := MsDecimais(mv_par09)

//+-----------------------------------------------------------+
//¦ Variáveis utilizadas para Impressäo do Cabeçalho e Rodapé ¦
//+-----------------------------------------------------------+
//+--------------------------+
//¦ Definiçäo dos cabeçalhos ¦
//+--------------------------+
//                      1         2         3         4         5         6         7         8         9        10        11        12        13
//             12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901

If lQuery
	cQuery	:=	"SELECT E2_FILIAL,E2_FORNECE,E2_LOJA,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO, R_E_C_N_O_ AS RECNO "
	cQuery	+= "FROM "+RetSqlName('SE2')+" SE2 "
	cQuery	+= " WHERE E2_FILIAL ='"+xFilial("SE2")+"'"
	cQuery	+= " And E2_VENCREA>='"+DtoS(mv_par02)+"' And E2_VENCREA<='"+DtoS(mv_par03)+"'"
	cQuery	+= " And E2_EMISSAO>='"+DtoS(mv_par11)+"' And E2_EMISSAO<='"+DtoS(mv_par12)+"'"
	cQuery	+= " And E2_FORNECE>='"+mv_par04+"' And E2_FORNECE<='"+mv_par05+"'"
	cQuery	+= " And E2_LOJA>='"+mv_par06+"' And E2_LOJA<='"+mv_par07+"'"
	cQuery	+= " And E2_SALDO>0 And E2_PREOK='S'"
	cQuery	+= " And D_E_L_E_T_ = '' "
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),'QRY')
	
Else
	cKey := "E2_FILIAL+E2_FORNECE+E2_LOJA+DTOS(E2_VENCREA)"
	cCondicao := 'E2_FILIAL=="'+xFilial("SE2")+'"'
	cCondicao := cCondicao + '.And.DTOS(E2_VENCREA)>="'+DtoS(mv_par02)+'".And.DTOS(E2_VENCREA)<="'+DtoS(mv_par03)+'"'
	cCondicao := cCondicao + '.And.DTOS(E2_EMISSAO)>="'+DtoS(mv_par11)+'".And.DTOS(E2_EMISSAO)<="'+DtoS(mv_par12)+'"'
	cCondicao := cCondicao + '.And.E2_FORNECE>="'+mv_par04+'".And.E2_FORNECE<="'+mv_par05+'"'
	cCondicao := cCondicao + '.And.E2_LOJA>="'+mv_par06+'".And.E2_LOJA<="'+mv_par07+'"'
	cCondicao := cCondicao + '.And.E2_SALDO>0.And.E2_PREOK=="S"'
	
	cArqTrab := CriaTrab(Nil,.F.)
	IndRegua("SE2",cArqTrab,cKey,,cCondicao,OemToAnsi(STR0007))  //"Filtrando registros..."
	DbSelectArea("SE2")
	nIndex   := RetIndex("SE2")
	DbSetIndex(cArqTrab+OrdBagExt())
	DbSetOrder(nIndex+1)
Endif 

DbGoTop()

While !EOF()
	AAdd(aRecNoSE2,{E2_FILIAL,E2_FORNECE,E2_LOJA,E2_PREFIXO,E2_NUM,E2_PARCELA,;
	E2_TIPO,If(lQuery,RECNO,RecNo())})
	DbSkip()
Enddo
If lQuery
	DbSelectArea('QRY')
	DbCloseArea()
	DbSelectArea('SE2')
Endif

Processa({|| Fa085Se2(@aSE2,.T.,.T.)})

oReport:SetMeter(Len(aSE2))
oReport:SetTotalInLine(.F.)


	oBreak:= TRBreak():New(oSection2,{||.T.},Iif(lSint,STR0039,"" ))                                                                               

	If !lSint
		TRFunction():New(oSection2:Cell("SLDMOEDA")	, , "SUM" ,oBreak , , , , .f. ,.T. )

	Else 
		TRFunction():New(oSection2:Cell("QTD")	, , "SUM" ,oBreak , , , , .f. ,Iif(lSint,.F.,.T.) )	
		TRFunction():New(oSection2:Cell("E2_SALDO")	, , "SUM" ,oBreak , , , , .f. ,.F. )

	EndIf
	

	If lCalcRet    
		TRFunction():New(oSection2:Cell("NVALIR")	, , "SUM" , oBreak, , , ,.f. ,Iif(lSint,.F.,.T.) )
		TRFunction():New(oSection2:Cell("NVALIV")	, , "SUM" ,oBreak, , , ,.f. ,Iif(lSint,.F.,.T.) )
		TRFunction():New(oSection2:Cell("NVALRB")	, , "SUM" ,oBreak , , , ,.f. ,Iif(lSint,.F.,.T.) )
		TRFunction():New(oSection2:Cell("NVALOI"), , "SUM" ,oBreak , , , , .f. ,Iif(lSint,.F.,.T.) )
		If lSint
			TRFunction():New(oSection2:Cell("NTOTPG"), , "SUM" ,oBreak , , , , .f. ,.F. )
		EndIf	
	EndIf

//EndIf

//oReport:EndReport(.F.) 
nRetGan:=0
aTotGeral:=	{0,0,0,0,0,0,0}
nValImp := 0
nValImpT := 0
For nA:=1	To Len(aSE2)
oReport:IncMeter()   
	dbSelectArea("SE2")
	aTotFor	:=	{0,0,0,0,0,0}
	nValor= 0
	nRetGan	:=	0 
	nValImp := 0
		
	For nC	:=	1	To Len(aSE2[nA][1])
		cFornece	:=	aSE2[nA][1][nC][_FORNECE]+"/"+aSE2[nA][1][nC][_LOJA]
		cNomeFor	:=	aSE2[nA][1][nC][_NOME]
        If !lSint
			aTotFor[1]:= aTotFor[3]:=aTotFor[4]:=aTotFor[5]:= 0
	 	EndIf	
		If aSE2[nA][1][nC][_TIPO] $ MVPAGANT + "/" + MV_CPNEG
			nSigno	:= -1                                                                           
		Else
			nSigno	:=	 1
		Endif
		
		 //Valor
		aTotFor[1]	+=	(aSE2[nA][1][nC][_SALDO1] * nSigno)
		nValor	:=	(xMoeda(aSE2[nA][1][nC][_PAGAR],aSE2[nA][1][nC][_MOEDA],nMoedaCor)* nSigno)

		aTotFor[2]	+=	nValor
		
		For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETIVA])
			aTotFor[3]	+=	Round(xMoeda(aSE2[nA][1][nC][_RETIVA][nP][6],1,nMoedaCor),nDecs)
		Next
		
		For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETIB])
			aTotFor[4]	+=	Round(xMoeda(aSE2[nA][1][nC][_RETIB ][nP][5],1,nMoedaCor),nDecs)
		Next 
	
		
		For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETSUSS])
			aTotFor[5]	+=Round(xMoeda(aSE2[nA][1][nC][_RETSUSS][nP][6],1,nMoedaCor),nDecs)
		Next
		For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETSLI])
			aTotFor[5]	+=	Round(xMoeda(aSE2[nA][1][nC][_RETSLI][nP][6],1,nMoedaCor),nDecs)
		Next
		
		If nC	== Len(aSE2[nA][1])
			For nP:=	1	To Len(aSE2[nA][2])
				nRetGan	+=	Round(xMoeda(aSE2[nA][2][nP][5],1,nMoedaCor,,nDecs+1),nDecs) 
			Next nP
		EndIf       
		
		If !lSint
		   nValImp += aTotFor[3]+aTotFor[4]+aTotFor[5]+nRetGan  // Imposto por fornecedor
		   nValImpT += aTotFor[3]+aTotFor[4]+aTotFor[5]+nRetGan   // total de todos os fornecedores
		EndIf
		
   		If !lSint
			If nC == 1
				oSection1:Init() 
			
				oSection1:Cell("A2_COD"):SetBlock({||OemToAnsi(STR0009+cFornece)})		   
				oSection1:Cell("A2_NOME"):SetBlock({||cNomeFor })
			
				oSection1 :PrintLine()
				oSection1 :Finish()
				oSection2:Init() 
			
			Endif
			oSection2:Cell("A2_COD"):Disable()
			oSection2:Cell("A2_LOJA"):Disable()
			oSection2:Cell("A2_NOME"):Disable()
			oSection2:Cell("NTOTPG"):Disable()	
			oSection2:Cell("E2_PREFIXO"):SetBlock({||aSE2[nA][1][nC][_PREFIXO] })		   
			oSection2:Cell("E2_NUM"):SetBlock({||aSE2[nA][1][nC][_NUM] })
			oSection2:Cell("E2_PARCELA"):SetBlock({||aSE2[nA][1][nC][_PARCELA] })
			oSection2:Cell("E2_TIPO"):SetBlock({||aSE2[nA][1][nC][_TIPO]})
			oSection2:Cell("E2_EMISSAO"):SetBlock({||aSE2[nA][1][nC][_EMISSAO] })
			oSection2:Cell("E2_VENCTO"):SetBlock({||aSE2[nA][1][nC][_VENCTO]})
			oSection2:Cell("E2_SALDO"):SetBlock({||(aSE2[nA][1][nC][_PAGAR] * nSigno)})
			oSection2:Cell("E2_MOEDA"):SetBlock({||aSE2[nA][1][nC][_MOEDA] })			
			oSection2:Cell("SLDMOEDA"):SetBlock({|| nValor})  
			oSection2:Cell("QTD"):Disable()
			If lCalcRet                     
				oSection2:Cell("NVALIR"):SetBlock({||nRetGan })
				oSection2:Cell("NVALIV"):SetBlock({||(aTotFor[3]) })
				oSection2:Cell("NVALRB"):SetBlock({||(aTotFor[4]) })
				oSection2:Cell("NVALOI"):SetBlock({||(aTotFor[5]) })
			  	oSection2:Cell("NVALIR"):Hide()
			Endif
			oSection2:PrintLine()
			
		EndIf
	Next           
	If !lSint              
 		oReport:PrintText(OemToAnsi(STR0025) +" "+  OemToAnsi(Str(Len(aSE2[nA][1]),0))+ " "+ OemToAnsi(STR0024) )
		oSection2 :Finish()
		//oReport:SkipLine()
	EndIf
	For nP := 1 To Len(aTotFor)
		aTotGeral[nP]	+=	aTotFor[nP]
	Next              
	
    If lSint
    	
		oSection2:Init() 
		oSection2:Cell("A2_COD"):SetBlock({||cFornece})
		oSection2:Cell("A2_NOME"):SetBlock({||Substr(cNomeFor,1,30)})
		oSection2:Cell("QTD"):SetBlock({||Len(aSE2[nA][1])})		
		oSection2:Cell("E2_SALDO"):SetBlock({||aTotFor[2]})
		If lCalcRet
			oSection2:Cell("NVALIR"):SetBlock({||nRetGan })
			oSection2:Cell("NVALIV"):SetBlock({||aTotFor[3] })
			oSection2:Cell("NVALRB"):SetBlock({||aTotFor[4]  })
			oSection2:Cell("NVALOI"):SetBlock({||aTotFor[5]  })
			nTotPago	:=	aTotFor[2]-(aTotFor[3]+aTotFor[4]+aTotFor[5]+nRetGan)
			oSection2:Cell("NTOTPG"):SetBlock({||nTotPago })
		
		Endif
		oSection2:Cell("E2_PREFIXO"):Disable()
		oSection2:Cell("E2_NUM"):Disable()
		oSection2:Cell("E2_PARCELA"):Disable()
		oSection2:Cell("E2_EMISSAO"):Disable()
		oSection2:Cell("E2_VENCTO"):Disable()
		oSection2:Cell("E2_MOEDA"):Disable()
		oSection2:Cell("E2_TIPO"):Disable()
		oSection2:Cell("SLDMOEDA"):Disable()
		oSection2:PrintLine()
	Else
		If lCalcRet
		
			nTotPago	:=	aTotFor[2]-nValImp			
			oReport:PrintText(  OemtoAnsi(STR0026) + "  " + TransForm(nTotPago,tm(nTotPago,14,nDecs))) //"   Total a Pagar Proveedor  -> "
		EndIf
	Endif
	//Totalizar ganacias
	aTotGeral[6]	+=	nRetGan
	aTotGeral[7]	+=	Len(aSE2[nA][1])
Next

If lSint                            
	oSection2 :Finish()
	oReport:SkipLine()
	oSection1:Finish()
	oReport:SkipLine()
	If lCalcRet
		oReport:PrintText(OemToAnsi(STR0020)) // "Observacion :"
		oReport:PrintText(OemToAnsi(STR0021)) //"Los valores de retenciones son calculados con respecto a la fecha de impresion del Informe,"
		oReport:PrintText(OemToAnsi(STR0022)) //"por lo tanto, es posible que varien de acuerdo a la fecha REAL de efectivizacion del pago."
	Endif
//	oReport:PrintText( OemToAnsi(STR0011)+ " "+  StrZero(aTotGeral[7],4) + " "+  TransForm(aTotGeral[2],tm(aTotGeral[2]  ,14,nDecs)))// "Total General  -> "
	
Else                  
	oReport:SkipLine()
	oSection1:Finish()
  	oReport:SetTotalText("")
  	If lCalcRet
		oReport:PrintText(OemToAnsi(STR0020)) // "Observacion :"
		oReport:PrintText(OemToAnsi(STR0021)) //"Los valores de retenciones son calculados con respecto a la fecha de impresion del Informe,"
		oReport:PrintText(OemToAnsi(STR0022)) //"por lo tanto, es posible que varien de acuerdo a la fecha REAL de efectivizacion del pago."
	Endif             
	oReport:SkipLine()
  	nTotPago	:=	aTotGeral[2]-nValImpT
  	oReport:PrintText(OemToAnsi(STR0011)+"  "+ Alltrim(Str(aTotGeral[7])) +STR0024+STR0018+Alltrim(Str(Len(aSE2))+STR0019 )+" : " + TransForm(nTotPago,tm(aTotGeral[2]  ,14,nDecs)))
	
//	oReport:PrintText(OemToAnsi(STR0023) + TransForm(nTotPago,tm(nTotPago,16,nDecs))) //"   Total a Pagar General  -> ")
EndIf


dbSelectArea("SE2")
dbClearFilter()
RetIndex( "SE2" )
dbSetOrder(1)




//Release 3 
Function FINR995R3()
Local nIndex
Local	lQuery	:=	.F.
//Declaracao de variaveis Multimoeda
Local cMoedaTx,nA,nC	:=	MoedFin()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("LEND,CDESC1,CDESC2,CDESC3,CSTRING,CABEC1")
SetPrvt("CABEC2,ALINHA,ARETURN,CPERG,NLASTKEY,NOMEPROG")
SetPrvt("TAMANHO,TITULO,WNREL,LIMITE,LCONTINUA,NORDEM")
SetPrvt("DBAIXA,LSINT,CBTXT,CBCONT,LI,M_PAG")
SetPrvt("CKEY,CCONDICAO,CARQTRAB,NTOTAL,NTOTPROV,NORDENES")
SetPrvt("CFORNECE,NORDPROV,CNOMEFOR,LPRIFOR,NVALORM,_SALIAS")
SetPrvt("AREGS,I,J")
Private lCalcRet	:=	.F.
Private nMoeda      
Private nDecs
Private nCondAgr	:=	1
Private aSE2	:=	{}
Private aRecnoSE2	:=	{}
Private aTxMoedas	:=	{}
Private nMoedaCor	:=	1
Private lRetPA	:=	(GetNewPar("MV_RETPA","N") == "S")
Private nTotBSUSS:= 0
Private nLimiteSUSS:= 0
Private lMsfil:= (cPaisLoc == "ARG") .And. SF1->(FieldPos("F1_MSFIL")) > 0 .And. SD1->(FieldPos("D1_MSFIL")) > 0 .AND. SE2->(FieldPos("E2_MSFIL")) > 0;
					.And. !Empty(xFilial("SF1")) .And. Empty(xFilial("SE2"))
					
//Inicializar Array com as cotacoes e Nomes de Moedas segundo o arquivo SM2
Aadd(aTxMoedas,{"",1,PesqPict("SM2","M2_MOEDA1")})
For nA	:=	2	To nC
	cMoedaTx	:=	Str(nA,IIf(nA <= 9,1,2))
	If !Empty(GetMv("MV_MOEDA"+cMoedaTx))
		Aadd(aTxMoedas,{GetMv("MV_MOEDA"+cMoedaTx),RecMoeda(dDataBase,nA),PesqPict("SM2","M2_MOEDA"+cMoedaTx) })
	Else
		Exit
	Endif
Next


#IFDEF TOP
	If TcSrvType()<>"AS/400"
		lQuery	:=	.T.
	Endif
#ENDIF

lEnd    := .F.
cDesc1  := OemToAnsi(STR0001) // "Imprime informe de las PRE-ordenes de pago."
cDesc2  := ""
cDesc3  := ""
cString := "SE2"

cabec1  := ""
cabec2  := ""
aLinha  := {}
aReturn := { OemToAnsi(STR0002), 1,OemToAnsi(STR0003), 1, 2, 1, "",1 }  //"ZEBRADO"###"ADMINISTRACION"
cPerg   := "FIR995"
nLastKey:= 0
nomeprog:= "FINR995"
tamanho := "M"

//+------------------------------------+
//¦ Verifica as perguntas selecionadas ¦
//+------------------------------------+
pergunte("FIR995",.F.)
//+-----------------------------------------+
//¦ Variaveis utilizadas para parametros    ¦
//¦ mv_par01       // Tipo                  ¦
//¦ mv_par02       // De Data de Vencimento ¦
//¦ mv_par03       // Ate Data de Vencimento¦
//¦ mv_par04       // De Fornecedor         ¦
//¦ mv_par05       // Ate Fornecedor        ¦
//¦ mv_par06       // Da Filial             ¦
//¦ mv_par07       // Ate Filial            ¦
//¦ mv_par08       // Calc. Retencoes       ¦
//¦ mv_par09       // Qual Moeda            ¦
//¦ mv_par10       // Outras Moedas         ¦
//¦ mv_par11       // De Emissao            ¦
//¦ mv_par12       // A Emissao             ¦
//+-----------------------------------------+
//+---------------------------------------+
//¦ Envia controle para a funçäo SETPRINT ¦
//+---------------------------------------+
Titulo := OemToAnsi(STR0004) // "Informe de PRE-Ordenes de pago"
wnrel  := "FINR995"           //Nome Default do relatorio em Disco
wnrel  := SetPrint(cString,wnrel,cPerg,Titulo,cDesc1,cDesc2,cDesc3,.F.,"",.F.,tamanho)
Titulo := Padc(Titulo,60)
If nLastKey == 27
   Return
EndIf

SetDefault(aReturn,cString)

If nLastKey == 27
	Return
End

limite := 132
lContinua := .T.

nOrdem:=aReturn[8]

dBaixa := dDataBase

lSint  := If( mv_par01==1,.f.,.t.)
lCalcRet := If(cPaisLoc <> "ARG",.F.,If( mv_par08==1,.T.,.F.)) // Acerto localizacao Argentina Alexandre Silva 10/10/01
nMoedaCor   := mv_par09
nDecs       := MsDecimais(mv_par09)

//+-----------------------------------------------------------+
//¦ Variáveis utilizadas para Impressäo do Cabeçalho e Rodapé ¦
//+-----------------------------------------------------------+
//+--------------------------+
//¦ Definiçäo dos cabeçalhos ¦
//+--------------------------+
//                      1         2         3         4         5         6         7         8         9        10        11        12        13
//             12345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901
If lSint
	cabec1 := STR0005 //"Codigo-Sc     Nombre Proveedor               Ctd          Saldo"
	cabec2 := STR0006 //"                                             Tit               "
	If lCalcRet
		cabec1   += STR0012 //" Retencion de    Retencion Retencion de        Otras   Valor a pagar"
		cabec2 	+= STR0013// "    ganancias       de IVA  Ing. Brutos  Retenciones"
	Endif
Else
	cabec1 := STR0014 //"   Titulo               Emisi¢n   Vencimiento   Saldo moneda Mn       Saldo en"
	cabec2 := STR0015+PadL(GetMv("MV_MOEDA"+Alltrim(Str(nMoedaCor))),15) //"                                                    original   "
	If lCalcRet
		cabec1   += STR0016 //" Retencion de    Retencion Retencion de        Otras"
		cabec2 	+= STR0017 //"    ganancias       de IVA  Ing. Brutos  Retenciones"
	Endif
EndIf

cbtxt   := ""
cbcont	:= 1
li      := 80
m_pag 	:= 1
If lQuery
	cQuery	:=	"SELECT E2_FILIAL,E2_FORNECE,E2_LOJA,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO, R_E_C_N_O_ AS RECNO "
	cQuery	+= "FROM "+RetSqlName('SE2')+" SE2 "
	cQuery	+= " WHERE E2_FILIAL ='"+xFilial("SE2")+"'"
	cQuery	+= " And E2_VENCREA>='"+DtoS(mv_par02)+"' And E2_VENCREA<='"+DtoS(mv_par03)+"'"
	cQuery	+= " And E2_EMISSAO>='"+DtoS(mv_par11)+"' And E2_EMISSAO<='"+DtoS(mv_par12)+"'"
	cQuery	+= " And E2_FORNECE>='"+mv_par04+"' And E2_FORNECE<='"+mv_par05+"'"
	cQuery	+= " And E2_LOJA>='"+mv_par06+"' And E2_LOJA<='"+mv_par07+"'"
	cQuery	+= " And E2_SALDO>0 And E2_PREOK='S'"
	cQuery	+= " And D_E_L_E_T_ = '' "
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),'QRY')
	
	
Else
	cKey := "E2_FILIAL+E2_FORNECE+E2_LOJA+DTOS(E2_VENCREA)"
	cCondicao := 'E2_FILIAL=="'+xFilial("SE2")+'"'
	cCondicao := cCondicao + '.And.DTOS(E2_VENCREA)>="'+DtoS(mv_par02)+'".And.DTOS(E2_VENCREA)<="'+DtoS(mv_par03)+'"'
	cCondicao := cCondicao + '.And.DTOS(E2_EMISSAO)>="'+DtoS(mv_par11)+'".And.DTOS(E2_EMISSAO)<="'+DtoS(mv_par12)+'"'
	cCondicao := cCondicao + '.And.E2_FORNECE>="'+mv_par04+'".And.E2_FORNECE<="'+mv_par05+'"'
	cCondicao := cCondicao + '.And.E2_LOJA>="'+mv_par06+'".And.E2_LOJA<="'+mv_par07+'"'
	cCondicao := cCondicao + '.And.E2_SALDO>0.And.E2_PREOK=="S"'
	
	cArqTrab := CriaTrab(Nil,.F.)
	IndRegua("SE2",cArqTrab,cKey,,cCondicao,OemToAnsi(STR0007))  //"Filtrando registros..."
	DbSelectArea("SE2")
	nIndex   := RetIndex("SE2")
	DbSetIndex(cArqTrab+OrdBagExt())
	DbSetOrder(nIndex+1)
Endif 

DbGoTop()

While !EOF()
	AAdd(aRecNoSE2,{E2_FILIAL,E2_FORNECE,E2_LOJA,E2_PREFIXO,E2_NUM,E2_PARCELA,;
	E2_TIPO,If(lQuery,RECNO,RecNo())})
	DbSkip()
Enddo
If lQuery
	DbSelectArea('QRY')
	DbCloseArea()
	DbSelectArea('SE2')
Endif

Processa({|| Fa085Se2(@aSE2,.T.,.T.)})

RptStatus({|lEnd| RptDetail()})
Return
/**/
Static Function RptDetail()
Local cFornece,cNomeFor
Local nP	:= 0
Local nC	:= 0
Local nA	:= 0
Private	nRetGan  := 0
      
SetRegua(Len(aSE2))

aTotGeral:=	{0,0,0,0,0,0,0}
nValImp := 0
nValImpT := 0  
nValIB:=0
nValIVA:=0       
nValImpG:=0

For nA:=1	To Len(aSE2)           
	nValImp := 0    
	nValor= 0
   IncRegua()
	IF	lEnd
		@PROW()+1,001 PSAY OemToAnsi(STR0008) // "CANCELADO PELO OPERADOR"
		Exit
	Endif
	IF li > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,GetMv("MV_COMP"))
	EndIF
	
	dbSelectArea("SE2")
	aTotFor	:=	{0,0,0,0,0,0}
	For nC	:=	1	To Len(aSE2[nA][1])
		cFornece	:=	aSE2[nA][1][nC][_FORNECE]+"/"+aSE2[nA][1][nC][_LOJA]
		cNomeFor	:=	aSE2[nA][1][nC][_NOME]  
		
		If aSE2[nA][1][nC][_TIPO] $ MVPAGANT + "/" + MV_CPNEG
			nSigno	:=	-1
		Else
			nSigno	:=	 1
		Endif
		
		aTotFor[1]	+=	(aSE2[nA][1][nC][_SALDO1] * nSigno) //Valor

		nValor	:=	(xMoeda(aSE2[nA][1][nC][_PAGAR],aSE2[nA][1][nC][_MOEDA],nMoedaCor) * nSigno)

		aTotFor[2]	+=	nValor
		
		For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETIVA])
			aTotFor[3]	+=	Round(xMoeda(aSE2[nA][1][nC][_RETIVA][nP][6],1,nMoedaCor),nDecs)
			nValIVA:= Round(xMoeda(aSE2[nA][1][nC][_RETIVA][nP][6],1,nMoedaCor),nDecs)
		Next
		For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETIB])
			aTotFor[4]	+=	Round(xMoeda(aSE2[nA][1][nC][_RETIB ][nP][5],1,nMoedaCor),nDecs)
			nValIB:= Round(xMoeda(aSE2[nA][1][nC][_RETIB ][nP][5],1,nMoedaCor),nDecs)
		Next
		For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETSUSS])
			aTotFor[5]	+=Round(xMoeda(aSE2[nA][1][nC][_RETSUSS][nP][6],1,nMoedaCor),nDecs)
			nValImpG:=Round(xMoeda(aSE2[nA][1][nC][_RETSUSS][nP][6],1,nMoedaCor),nDecs)
		Next
		For nP	:=	1	To	Len(aSE2[nA][1][nC][_RETSLI])
			aTotFor[5]	+=	Round(xMoeda(aSE2[nA][1][nC][_RETSLI][nP][6],1,nMoedaCor),nDecs)
			nValImpG:=Round(xMoeda(aSE2[nA][1][nC][_RETSLI][nP][6],1,nMoedaCor),nDecs)
		Next          
		
		If !lSint
		   nValImp := aTotFor[3]+aTotFor[4]+aTotFor[5]  // Imposto por fornecedor
		   nValImpT := aTotFor[3]+aTotFor[4]+aTotFor[5]   // total de todos os fornecedores
		EndIf

		
   	If !lSint
			If nC == 1
	         @ li, 000 PSAY OemToAnsi(STR0009+cFornece+" "+cNomeFor) //"Proveedor: "
   	      li++			
			Endif
			@ li, 000 PSAY aSE2[nA][1][nC][_PREFIXO]+" "+aSE2[nA][1][nC][_NUM]+" "+aSE2[nA][1][nC][_PARCELA]+" "+aSE2[nA][1][nC][_TIPO]
			@ li, 024 PSAY aSE2[nA][1][nC][_EMISSAO]
			@ li, 035 PSAY aSE2[nA][1][nC][_VENCTO]
			@ li, 046 PSAY (aSE2[nA][1][nC][_PAGAR] * nSigno) PICTURE TM(aSE2[nA][1][nC][_PAGAR] * nSigno,14,nDecs)
			@ li, 061 PSAY aSE2[nA][1][nC][_MOEDA] PICTURE "99"                                                     
			@ li, 064 PSAY nValor PICTURE TM( nValor,14,nDecs)
			If lCalcRet
				//  @ li, 079 espaco da retencao de gananacias no rodape
				@ li, 092 PSAY nValIVA PICTURE TM(aTotFor[3],12,nDecs)
				@ li, 105 PSAY nValIB PICTURE TM(aTotFor[4],12,nDecs)
				@ li, 118 PSAY nValImpG PICTURE TM(aTotFor[5],12,nDecs)
			Endif
			li ++
		EndIf
	Next           
	For nP := 1 To Len(aTotFor)
		aTotGeral[nP]	+=	aTotFor[nP]
	Next              
	nRetGan	:=	0
	For nC:=	1	To Len(aSE2[nA][2])
		nRetGan	+=	Round(xMoeda(aSE2[nA][2][nC][5],1,nMoedaCor,,nDecs+1),nDecs) 
	Next nC

      If lSint
		@ li, 000 PSAY cFornece
		@ li, 014 PSAY Substr(cNomeFor,1,30)
		@ li, 045 PSAY StrZero(Len(aSE2[nA][1]),3) PICTURE "999"
		@ li, 049 PSAY aTotFor[2] PICTURE tm(aTotFor[2],14,nDecs)
		If lCalcRet
			@ li, 064 PSAY nRetGan    PICTURE TM(nRetGan,12,nDecs)
			@ li, 077 PSAY aTotFor[3] PICTURE TM(aTotFor[3],12,nDecs)
			@ li, 090 PSAY aTotFor[4] PICTURE TM(aTotFor[4],12,nDecs)
			@ li, 103 PSAY aTotFor[5] PICTURE TM(aTotFor[5],12,nDecs)
			nTotPago	:=	aTotFor[2]-(aTotFor[3]+aTotFor[4]+aTotFor[5]+nRetGan)
			@ li, 116 PSAY nTotPago PICTURE tm(nTotPago,14,nDecs)
		Endif
		li++
	Else
		@ li, 000 PSAY OemToAnsi(STR0025) //"Totales   -> "
		@ li, 032 PSAY OemToAnsi(Str(Len(aSE2[nA][1]),0) + STR0024) //" Titulos a pagar"
		@ li, 064 PSAY aTotFor[2] PICTURE tm(aTotFor[2],14,nDecs)
		If lCalcRet
			@ li, 079 PSAY nRetGan    PICTURE TM(nRetGan,12,nDecs)
			@ li, 092 PSAY aTotFor[3] PICTURE TM(aTotFor[3],12,nDecs)
			@ li, 105 PSAY aTotFor[4] PICTURE TM(aTotFor[4],12,nDecs)
			@ li, 118 PSAY aTotFor[5] PICTURE TM(aTotFor[5],12,nDecs)
			li++
			@ li, 000 PSAY OemtoAnsi(STR0026) //"   Total a Pagar Proveedor  -> "
			nTotPago	:=	aTotFor[2]-nValImp - nRetGan
			@ li, 035 PSAY nTotPago PICTURE tm(nTotPago,14,nDecs)
		EndIf
		li+=2
	Endif
	//Totalizar ganacias
	aTotGeral[6]	+=	nRetGan
	aTotGeral[7]	+=	Len(aSE2[nA][1])
Next
li++
If lSint
	@ li, 000 PSAY OemToAnsi(STR0011) // "Total General  -> "
	@ li, 044 PSAY StrZero(aTotGeral[7],4) 
	@ li, 049 PSAY aTotGeral[2] PICTURE tm(aTotGeral[2]  ,14,nDecs)
	
	If lCalcRet
		@ li, 064 PSAY aTotGeral[6]  PICTURE tm(aTotGeral[6],12,nDecs)
		@ li, 077 PSAY aTotGeral[3]  PICTURE tm(aTotGeral[3],12,nDecs)
		@ li, 090 PSAY aTotGeral[4]  PICTURE tm(aTotGeral[4],12,nDecs)
		@ li, 103 PSAY aTotGeral[5]  PICTURE tm(aTotGeral[5],12,nDecs)
		nTotPago	:=	aTotGeral[2]-(aTotGeral[3]+aTotGeral[4]+aTotGeral[5]+aTotGeral[6])
		@ li, 116 PSAY (nTotPago) PICTURE tm(nTotPago,14,nDecs)
	Endif
Else
	@ li, 000 PSAY OemToAnsi(STR0011) // "Total General  -> "
	@ li, 019 PSAY Alltrim(Str(aTotGeral[7])) +STR0024+STR0018+Alltrim(Str(Len(aSE2)))+STR0019
	@ li, 064 PSAY aTotGeral[2] PICTURE tm(aTotGeral[2]  ,14,nDecs)
	If lCalcRet
		@ li, 079 PSAY aTotGeral[6]  PICTURE tm(aTotGeral[6],12,nDecs)
		@ li, 092 PSAY aTotGeral[3]  PICTURE tm(aTotGeral[3],12,nDecs)
		@ li, 105 PSAY aTotGeral[4]  PICTURE tm(aTotGeral[4],12,nDecs)
		@ li, 118 PSAY aTotGeral[5]  PICTURE tm(aTotGeral[5],12,nDecs)
	Endif
	li++
	@ li, 000 PSAY OemToAnsi(STR0023) //"   Total a Pagar General  -> "
	nTotPago	:=	aTotGeral[2]-(aTotGeral[6]+aTotGeral[3]+aTotGeral[4]+aTotGeral[5])
	@ li, 035 PSAY (nTotPago) PICTURE tm(nTotPago,16,nDecs)
EndIf
If lCalcRet
	li+= 2
	@ li  , 000 PSAY OemToAnsi(STR0020) // "Observacion :"
	@ li+1, 000 PSAY OemToAnsi(STR0021) //"Los valores de retenciones son calculados con respecto a la fecha de impresion del Informe,"
	@ li+2, 000 PSAY OemToAnsi(STR0022) //"por lo tanto, es posible que varien de acuerdo a la fecha REAL de efectivizacion del pago."
Endif

IF li != 80
	Roda(cbcont,cbtxt,tamanho)
EndIF

Set Device To Screen
dbSelectArea("SE2")
dbClearFilter()
RetIndex( "SE2" )
dbSetOrder(1)
If aReturn[5] == 1
	Set Printer TO
	dbCommitAll()
	Ourspool(wnrel)
Endif
MS_FLUSH()
Return
