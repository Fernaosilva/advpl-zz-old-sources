
#INCLUDE "Protheus.ch"
#INCLUDE "TOPCONN.CH"
#INCLUDE "RPTDEF.CH"
#INCLUDE "TBICONN.CH"

#Define _LF Chr(13)+Chr(10) // Quebra de linha.
#Define _BL 25
#Define __NTAM1  10
#Define __NTAM2  10
#Define __NTAM3  20
#Define __NTAM4  25
#Define __NTAM5  38
#Define __NTAM6  15
#Define __NTAM7  5
#Define __NTAM8  9
#Define __NTAM9  7
#Define __NTAM10 30
#Define __NTAM11 8   
#define lSrvUnix IsSrvUnix()
STATIC oFnt10C 		:= TFont():New("courier",10,10,,.f., , , , .t., .f.)
STATIC oFnt14N		:= TFont():New("courier",18,18,,.t., , , , .t., .f.)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR754    ºAutor  ³Paulo Carnelossi   º Data ³  21/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Imprime relacao de autorizacoes e negativas ocorridas por   º±±
±±º          ³RDA em determinado periodo por operadora                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSR754(cCodRda,cLocRda,lWeb,aParWeb,cDirPath,cProtocolo)
LOCAL lCent 			:= __SetCentury() // Salva formato ano/data 2 ou 4 digitos
DEFAULT cCodRda		:= ""
DEFAULT cLocRda		:= ""
DEFAULT lWeb			:= .f.
DEFAULT aParWeb		:= {}
DEFAULT cDirPath		:= lower(getMV("MV_RELT"))
DEFAULT cProtocolo  	:= ""

PRIVATE cTitulo 		:= "Relatorio de Atendimentos"
PRIVATE cPerg       	:= Padr("PLR754",Len(SX1->X1_GRUPO))
PRIVATE oReport     	:= nil
PRIVATE cFileName		:= lower("mvtorda"+CriaTrab(NIL,.F.))
PRIVATE nTweb			:= 2.9
PRIVATE nLweb			:= 10
PRIVATE aRetWeb		:= {}
PRIVATE aRet 			:= {"",""}
PRIVATE nLeft			:= 40
PRIVATE nRight			:= 2100
PRIVATE nCol0  		:= nLeft
PRIVATE nTop			:= 100
PRIVATE nTopInt		:= nTop
PRIVATE nPag			:= 1



__SetCentury( "off" )   // habilita ano para 2 digitos
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³ Print
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
If !lWeb
	CriaSX1(cPerg)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	//³ Acessa parametros do relatorio...
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
	if !pergunte(cPerg,.T.)
		return
	endIf
endIf

oReport := FWMSPrinter():New(cFileName,IMP_PDF,.f.,nil,.t.,nil,@oReport,nil,nil,.f.,.f.,.t.)

If lSrvUnix
	ajusPath(@oReport)
Endif
	
oReport:lInJob  	:= lWeb
oReport:lServer 	:= lWeb
oReport:cPathPDF	:= cDirPath

oReport:setDevice(IMP_PDF)
oReport:setResolution(72)
oReport:SetLandscape()
oReport:SetPaperSize(9)
oReport:setMargin(05,05,05,05)

If !lWeb
	oReport:Setup()
endIf

lRet := PLSR754Imp(oReport,lWeb,aParWeb,cProtocolo)

if lRet
	aRet := {cFileName+".pdf",""}
else
	aRet := {"",""}
endif

oReport:EndPage()
oReport:Print()
//MS_FLUSH()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
//³Checa se o arquivo PDF esta ponto para visualizacao na web e envio de e-mail.
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ
if lWeb
	PLSCHKRP(cDirPath+cFileName+".pdf")
endIf

__SetCentury(If(lCent,"on","off")) // Retorna formato ano salvo anteriormente 2 ou 4 digitos

Return(aRet)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR754Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 07/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de autor. internacao/SADT no periodo      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR754Imp(lEnd,nRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSR754Imp(oReport,lWeb,aParWeb,cProtocolo,aParW2,lGerPag,cContCa)
LOCAL nTipo		:= 0
LOCAL nTotRda			:= 0
LOCAL nTotGeral		:= 0
LOCAL nQtdAutE			:= 0
LOCAL nQtdNegE			:= 0
LOCAL nQtdAutC			:= 0
LOCAL nQtdNegC			:= 0
LOCAL nQtdTAutE		:= 0
LOCAL nQtdTNegE		:= 0
LOCAL nQtdTAutC		:= 0
LOCAL nQtdTNegC		:= 0
LOCAL nTot				:= 0
LOCAL nColAux		:= 0
LOCAL nQtd		:= 0
LOCAL cbcont		:= ""
LOCAL cbtxt		:= ""
LOCAL cSQL		:= ""
LOCAL cCodRDA		:= ""
LOCAL cLocRDA		:= ""
LOCAL cCodGlo   		:= ""
LOCAL cMsg		:= ""
LOCAL lTitulo		:= .f.
LOCAL lConsult  		:= .F.
LOCAL lRet				:= .T.

LOCAL lFmrTxt        := .T.
LOCAL aDadosIte      := {}
LOCAL aDadosExt      := {}
DEFAULT oReport      := {}
DEFAULT cContCa    	:= ""
DEFAULT cProtocolo	:= ""
DEFAULT aParW2	   	:= {}
DEFAULT lGerPag	:= .T.
/*
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Extrato de Utilização
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
RDA : 000161 - CENTRO DE IMAGEM DIAGNOSTICOS S/C LTDA
Periodo de.: 10/12/12 a 08/01/13
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Data Proc. 	Tipo Guia	Num Guia	Matricula 				Nome do Beneficiario   				Procedimento	QTD. 	CID		Negado	Motivo
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

10/12/2012	SP/SADT	20120900000345	0001.0001.011606.00-5	CLAUDIO DELANDRE ELIAS 				41101227   		1  		M511 	N
10/12/2012	SP/SADT	20120900000456	0001.0001.005766.00-4 	DEBORA FONSECA RESENDE MARTINS 		41001044   		1	 			S  		Atendimento cancelado
10/12/2012	SP/SADT	20121000000741	0001.0001.020662.02-8 	ROSIANE CARVALHO SILVA 				41101189   		1  		Z00		N
10/12/2012																	   					90509684   		1  		Z00		N
10/12/2012																						90513908   		1  		Z00		N
10/12/2012																						90508610  		1 		Z00		N
10/12/2012				   																		0000025576		1 		Z00		N
10/12/2012	SP/SADT	20120900000345	0001.0001.011606.00-5	CLAUDIO DELANDRE ELIAS 				41101227  		1 		M511 	N
10/12/2012	SP/SADT	20120900000456	0001.0001.005766.00-4 	DEBORA FONSECA RESENDE MARTINS 		41001044  		1	  			S		Atendimento cancelado


Qtd. Iten(s):	9
Qtd. Consulta(s):	Aut.: 0 	Neg.: 0
Qtd. Proc.(s) :	Aut.: 8	Neg.: 1
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------


*/

If !lWeb
	cCodOpe  	:= mv_par01
	cRdaDe   	:= mv_par02
	cRdaAte  	:= mv_par03
	cDatPDe  	:= mv_par04
	cDatPAte 	:= mv_par05
	nSaIn		:= mv_par06
	nLiNe    	:= mv_par07
	nTp		 	:= mv_par08
Else

	cCodOpe	:= PlsIntPad()
	cRdaDe   	:= Iif(Len(aParW2)>=1,aParW2[1],substr(aParWeb:rda,1,6))
	cRdaAte  	:= Iif(Len(aParW2)>=2,aParW2[2],substr(aParWeb:rda,1,6))
	cLocRda	:= Iif(Len(aParW2)>=3,aParW2[3],substr(aParWeb:rda,8,3))
	cDatPDe  	:= Iif(Len(aParW2)>=4,aParW2[4],aParWeb:dtDe)
	cDatPAte 	:= Iif(Len(aParW2)>=5,aParW2[5],aParWeb:dtAte)
	nSaIn    	:= Iif(Len(aParW2)>=6,aParW2[6],val(aParWeb:guia))
	nLiNe    	:= Iif(Len(aParW2)>=7,aParW2[7],val(aParWeb:tipo))
	nTp		 	:= Iif(Len(aParW2)>=8,aParW2[8],val(aParWeb:tp))

Endif

cSql := pQry754(nSaIn,cCodOpe,cRdaDe,cRdaAte,cDatPDe,cDatPAte,nLiNe,nTp,cProtocolo,cLocRda)
PLSQuery(cSQL,"cArqTrab")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata se nao existir registros...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqTrab->(DbGoTop())

cArqTrab->(DBEval( { | | nQtd ++ }))

If !lWeb
	ProcRegua(nQtd)
Endif
cArqTrab->(DbGoTop())

nTotGeral 	:= 0
nQtdTAutE 	:= 0
nQtdTNegE 	:= 0
nQtdTAutC 	:= 0
nQtdTNegC 	:= 0
nLi		  	:= 1
lFirst 		:= .T.

If lGerPag .And. !lFmrTxt 
	oReport:StartPage()
Endif

If !cArqTrab->(Eof())

	While !cArqTrab->(Eof())
     	nTot++
        If !lFirst .And. !lFmrTxt
			oReport:EndPage()
			oReport:StartPage()
        Endif
        lFirst := .F.


		cCodRDA  := cArqTrab->(CODRDA)
		BAU->(DbSetOrder(1))
		BAU->(msseek(xFilial("BAU")+cCodRDA))
		If !lFmrTxt
			Cab974PGR(oReport,lWeb)
		EndIf		

		lTitulo  := .T.
		nTotRda  := 0
		nQtdAutE := 0
		nQtdAutC := 0
		nQtdNegE := 0
		nQtdNegC := 0
		While !cArqTrab->(Eof())  .And. cArqTrab->CODRDA == cCodRDA
			If nLi > 35 .And. !lFmrTxt
				nLi := 1
				oReport:EndPage()
				oReport:StartPage()
				Cab974PGR(oReport,lWeb)
			EndIf
			If !lFmrTxt
				nTop += 10
			EndIf			
			
			lConsult := PLSISCON(cArqTrab->CODPAD,cArqTrab->CODPRO)

			If cArqTrab->CANCELADO = '1'
				cCodGlo := "Cancelada"
			Else
				cCodGlo := "Critica nao encontrada"
			Endif

			If cArqTrab->STATUSP == '0'
			    If cArqTrab->TIPO = 'S'
			       BEG->(DbSetOrder(1))
			       If BEG->( MsSeek(xFilial("BEG")+cArqTrab->CHAVECRI) )
				       While !BEG->(Eof()) .And. BEG->(BEG_OPEMOV+BEG_ANOAUT+BEG_MESAUT+BEG_NUMAUT+BEG_SEQUEN) == cArqTrab->CHAVECRI
				       	  If !Empty(BEG->BEG_CODGLO)
		          	          cCodGlo := BEG->(BEG_CODGLO+"-"+BEG_DESGLO)
		          	          exit
					      EndIf
			  		      BEG->(dbSkip())
					   EndDo
				   EndIf
			    Else
			  	   BEL->(DbSetOrder(1))
			       If BEL->( MsSeek(xFilial("BEL")+cArqTrab->CHAVECRI) )
				       While !BEL->(Eof()) .And. BEL->(BEL_CODOPE+BEL_ANOINT+BEL_MESINT+BEL_NUMINT+BEL_SEQUEN) == cArqTrab->CHAVECRI
				       	  If !Empty(BEL->BEL_CODGLO)
						      cCodGlo := BEL->(BEL_CODGLO+"-"+BEL_DESGLO)
					      	  exit
					      EndIf
			  		      BEL->(dbSkip())
					   EndDo
				   EndIf
			    EndIf
			    If lConsult
					nQtdNegC  := nQtdNegC + cArqTrab->QTD
					nQtdTNegC := nQtdTNegC + cArqTrab->QTD
				Else
					nQtdNegE  := nQtdNegE + cArqTrab->QTD
					nQtdTNegE := nQtdTNegE + cArqTrab->QTD
				EndIf
			Else
			    If lConsult
					nQtdAutC  := nQtdAutC + cArqTrab->QTD
					nQtdTAutC := nQtdTAutC + cArqTrab->QTD
				Else
					nQtdAutE  := nQtdAutE + cArqTrab->QTD
					nQtdTAutE := nQtdTAutE + cArqTrab->QTD
				EndIf
			EndIf
			If cArqTrab->STATUSP <> '0'
				cCodGlo := ""
			Endif
			
			If lFmrTxt
				cDataProc := dtoc(StoD(cArqTrab->DATPRO))
				cTipGui   :=  If(cArqTrab->TIPGUI $ '02','SP_SADT',If(cArqTrab->TIPGUI == '03',"INTERN.","CONSULTA"))
				cNumAut   := cArqTrab->OPERADORA+"."+cArqTrab->NUMAUT
				cMatric   := cArqTrab->(OPERADORA+"."+EMPRESA+"."+MATRIC+"."+TIPREG+'-'+DIGITO)
				cNomUsr   := cArqTrab->NOMUSR
				cCodPro   := Trim(cArqTrab->CODPRO)
				cQtd      := alltrim(str(cArqTrab->QTD))
				cNegado   := If(cArqTrab->STATUSP == '0', "S", "N")
				cMotivo   := Iif(cArqTrab->TP =='1',"Liber.","Exec.")
				//cValApre  := "R$" + ALLTRIM(TRANSFORM(cArqTrab->VALAPRE,'@E 99,999,999,999,999.99'))
				//nValTot   := cArqTrab->VALAPRE * cArqTrab->QTD 			
				
				aAdd(aDadosIte,{cDataProc,cTipGui,cNumAut,cMatric,cNomUsr,cCodPro,cQtd,cNegado,cMotivo})
			Else			
				nTop += _BL
			
				//Data Proc. 	Tipo Guia	Num Guia	Matricula 				Nome do Beneficiario   				Procedimento	QTD. 	CID		Negado	Motivo
				nColAux := (nLeft/nTweb)
				oReport:Say(nTop/nTweb, nColAux, dtoc(StoD(cArqTrab->DATPRO)), oFnt10c)
	
				nColAux += __NTAM1*4.5
				oReport:Say(nTop/nTweb, nColAux, If(cArqTrab->TIPGUI $ '02','SP_SADT',If(cArqTrab->TIPGUI == '03',"INTERN.","CONSULTA")), oFnt10c)
	
				nColAux += __NTAM2*5
				oReport:Say(nTop/nTweb, nColAux, cArqTrab->OPERADORA+"."+cArqTrab->NUMAUT, oFnt10c)
	
				nColAux += __NTAM3*5.7
				oReport:Say(nTop/nTweb, nColAux, cArqTrab->(OPERADORA+"."+EMPRESA+"."+MATRIC+"."+TIPREG+'-'+DIGITO), oFnt10c)
	
				nColAux += __NTAM4*4.6
				oReport:Say(nTop/nTweb, nColAux, cArqTrab->NOMUSR, oFnt10c)
	
				nColAux += __NTAM5*4.7
				oReport:Say(nTop/nTweb, nColAux, Trim(cArqTrab->CODPRO), oFnt10c)
	
				nColAux += __NTAM6*4.5
				oReport:Say(nTop/nTweb, nColAux, alltrim(str(cArqTrab->QTD)), oFnt10c)
	
				nColAux += __NTAM7*4.6
				oReport:Say(nTop/nTweb, nColAux, alltrim(cArqTrab->CID), oFnt10c)
	
				nColAux += __NTAM8*4.3
				oReport:Say(nTop/nTweb, nColAux, If(cArqTrab->STATUSP == '0', "S", "N"), oFnt10c)
	
				nColAux += __NTAM9*4.8
				oReport:Say(nTop/nTweb, nColAux, Iif(cArqTrab->TP =='1',"Liber.","Exec."), oFnt10c)
	
				nLi++
				
			EndIf			

			If !empty(cCodGlo) .And. !lFmrTxt
				cMsg := cCodGlo
				nTop += _BL
				oReport:Say(nTop/nTweb, (nLeft+400)/nTweb, cMsg, oFnt10c)
				nLi++
			Endif
			nTotRda++
			nTotGeral++
			cArqTrab->(dbSkip())
		EndDo
		If !lFmrTxt
			nTop += _BL
			oReport:Line(nTop/nTweb, nLeft/nTweb, nTop/nTweb, nRight/nTweb)
		EndIf
				
		If nLi > 35 .And. !lFmrTxt
			nLi := 1
			oReport:EndPage()
			oReport:StartPage()
			Cab974PGR(oReport,lWeb)
		EndIf

		If !lFmrTxt
			cMsg := "Qtd. Iten(s): "+allTrim(Transform(nTotRda,"9,999"))+Space(1)
			nTop += _BL
			oReport:Say(nTop/nTweb, nLeft/nTweb, cMsg, oFnt10c)
			nLi++
			cMsg := "Qtd. Consulta(s) Aut.: "+allTrim(Transform(nQtdAutC,"9,999"))+Space(1)+"Neg.: "+allTrim(Transform(nQtdNegC,"9,999"))+Space(1)
		    nTop += _BL
			oReport:Say(nTop/nTweb, nLeft/nTweb, cMsg, oFnt10c)
			nLi++
			cMsg := "Qtd. Exame(s) Aut.: "+allTrim(Transform(nQtdAutE,"9,999"))+Space(1)+"Neg.: "+allTrim(Transform(nQtdNegE,"9,999"))
		    nTop += _BL
		    oReport:Say(nTop/nTweb, nLeft/nTweb, cMsg, oFnt10c)
			nLi++
		EndIf		
		
	EndDo
	If nTot > 1

		If nLi > 35 .And. !lFmrTxt
			oReport:EndPage()
			oReport:StartPage()
			Cab974PGR(oReport,lWeb)
		EndIf

		If !lFmrTxt
			nTop += _BL
			oReport:Line(nTop/nTweb, nLeft/nTweb, nTop/nTweb, nRight/nTweb)
			cMsg := "Qtd Total de Iten(s):"+Transform(nTotGeral,"9,999")+Space(2)
			nTop += _BL
			oReport:Say(nTop/nTweb, nLeft/nTweb, cMsg, oFnt10c)
			cMsg := "Qtd Total Consulta(s) Aut.:"+Transform(nQtdTAutC,"9,999")+Space(2)+"Neg.:"+Transform(nQtdTNegC,"9,999")+Space(4)
			nTop += _BL
			oReport:Say(nTop/nTweb, nLeft/nTweb, cMsg, oFnt10c)
			cMsg := "Qtd Total Exame(s) Aut.:"+Transform(nQtdTAutE,"9,999")+Space(2)+"Neg.:"+Transform(nQtdTNegE,"9,999")
			nTop += _BL
			oReport:Say(nTop/nTweb, nLeft/nTweb, cMsg, oFnt10c)
		EndIf		
	Endif
	
	//COMEÇAR A CRIAÇÃO DO HTML.
	if lFmrTxt
		cNomPrest := BAU->BAU_CODIGO+" - "+BAU->BAU_NOME
		cQtdItens := allTrim(Transform(nTotRda,"9,999"))			
		cConsAut  := allTrim(Transform(nQtdAutC,"9,999"))
		cConsNeg  := allTrim(Transform(nQtdNegC,"9,999"))
		cExAut    := allTrim(Transform(nQtdAutE,"9,999"))
		cExNeg    := allTrim(Transform(nQtdNegE,"9,999"))
		 
		cRetTxt := PLSRETCRPROT(aDadosIte,,{cNomPrest,cQtdItens,cConsAut,cConsNeg,cExAut,cExNeg},.F.,cContCa)
		cArqTrab->(DbCloseArea())
		Return (cRetTxt)
	EndIf	
Else
	If !lWeb
         MsgStop("Nenhum dado encontrado para os parametros informados.")
     Endif
     lRet := .F.
Endif

cArqTrab->(DbCloseArea())

Return lRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³ CriaSX1   ³ Autor ³ Alexander			 ³ Data ³ 23.12.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Atualiza SX1                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CriaSX1()
LOCAL aRegs	:=	{}

If  !SX1->(MsSeek(cPerg+"08"))
    While .T.
       If  SX1->(MsSeek(cPerg))
           SX1->(RecLock("SX1",.F.))
           SX1->(DbDelete())
           SX1->(MsUnLock())
       Else
           Exit
       Endif
    Enddo
Endif
aadd(aRegs,{cPerg,"01","Operadora        ?","","","mv_ch1","C",4	,0,0,"G","","mv_par01",""			,"","","","",""				,"","","","",""		,"","","","","","","","","","","","","","B89PLS"	,""})
aadd(aRegs,{cPerg,"02","RDA De           ?","","","mv_ch2","C",6	,0,0,"G","","mv_par02",""			,"","","","",""				,"","","","",""		,"","","","","","","","","","","","","","BA0PLS"	,""})
aadd(aRegs,{cPerg,"03","RDA Ate          ?","","","mv_ch3","C",6	,0,0,"G","","mv_par03",""			,"","","","",""				,"","","","",""		,"","","","","","","","","","","","","","BA0PLS"	,""})
aadd(aRegs,{cPerg,"04","Data Proced. De  ?","","","mv_ch4","D",8	,0,0,"G","","mv_par04",""			,"","","","",""				,"","","","",""		,"","","","","","","","","","","","","",""		,""})
aadd(aRegs,{cPerg,"05","Data Proced. Ate ?","","","mv_ch5","D",8	,0,0,"G","","mv_par05",""			,"","","","",""				,"","","","",""		,"","","","","","","","","","","","","",""		,""})
aadd(aRegs,{cPerg,"06","Guias?"			    ,"","","mv_ch6","N",1	,0,3,"C","","mv_par06","SP_SADT/Consulta/Odonto"		,"","","","","Internacao"	,"","","","","Ambos","","","","","","","","","","","","","",""	,""})
aadd(aRegs,{cPerg,"07","Situacao?"			,"","","mv_ch7","N",1	,0,3,"C","","mv_par07","Liberadas","","","","","Negadas"		,"","","","","Ambos","","","","","","","","","","","","","",""	,""})
aadd(aRegs,{cPerg,"08","Tipo?"				,"","","mv_ch8","N",1	,0,3,"C","","mv_par08","Liberadas","","","","","Executadas"		,"","","","","Ambos","","","","","","","","","","","","","",""	,""})

PlsVldPerg( aRegs )

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o    ³PLSR754Imp³ Autor ³ Paulo Carnelossi      ³ Data ³ 07/07/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o ³Impressao relacao de autor. internacao/SADT no periodo      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe   ³PLSR754Imp(lEnd,nRel,cString)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function pQry754(nSaIn,cCodOpe,cRdaDe,cRdaAte,cDatPDe,cDatPAte,nLiNe,nTp,cProtocolo,cLocRda)
LOCAL cSQL 		:= ""
LOCAL nColAux 		:= 0
LOCAL lCpoProto 	:= PlsCpoProto()

DEFAULT cProtocolo := ""

If nSaIn == 1 .OR. nSaIn == 3  // SADT OU Todas

	cSQL += " SELECT 'S' AS TIPO, BEA_TIPGUI TIPGUI, BEA_CODRDA AS CODRDA, BEA_DATPRO AS DATPRO, BEA_CODLDP, BEA_CODPEG, BEA_NUMGUI, "
	cSQL += " 	BEA_MATRIC AS MATRIC, BEA_TIPREG AS TIPREG, BEA_DIGITO AS DIGITO, "
	cSQL += "	BEA_NOMUSR AS NOMUSR, BEA_CID AS CID, BEA_CANCEL AS CANCELADO, "
	cSQL += " 	BE2_CODPRO AS CODPRO, BE2_DESPRO AS DESPRO, BE2_CODPAD AS CODPAD, BE2_SEQUEN AS SEQUEN, BE2_STATUS AS STATUSP, "
	cSQL += " 	BE2_OPEMOV+BE2_ANOAUT+BE2_MESAUT+BE2_NUMAUT+BE2_SEQUEN AS CHAVECRI, BE2_QTDPRO AS QTD, "
	cSQL += " 	BEA_ANOAUT+'.'+BEA_MESAUT+'.'+BEA_NUMAUT NUMAUT, BEA_OPEMOV OPERADORA, BEA_CODEMP EMPRESA,"
	cSQL += " 	BEA_LIBERA TP"

	// Tratamento de protocolo.
	If !Empty(cProtocolo) .and. lCpoProto
		cSQL += " FROM  "+ RetSqlName("BD5")+", "+RetSQLName("BEA")+", "+RetSQLName("BE2")

	Else
		cSQL += " FROM  "+ RetSQLName("BEA")+", "+RetSQLName("BE2")

	Endif

	cSQL += " WHERE "

	// Tratamento de protocolo.
	If !Empty(cProtocolo) .and. lCpoProto


		BCI->(DbSetOrder(14)) //o indice de codigo de peg esta com a posicao 14 no updplsae
		BCI->(MsSeek(xFilial("BCI")+cProtocolo))

		cSQL += " BD5_FILIAL  = '"+xFilial("BD5")+"' "
		cSQL += " AND BD5_CODOPE  = '"+BCI->BCI_CODOPE+"' "
		cSQL += " AND BD5_CODLDP  = '"+BCI->BCI_CODLDP+"' "
		cSQL += " AND BD5_CODPEG  = '"+BCI->BCI_CODPEG+"' "
		cSQL += " AND BD5_FILIAL  = BEA_FILIAL "
		cSQL += " AND BD5_OPEMOV  = BEA_OPEMOV "
		cSQL += " AND BD5_ANOAUT  = BEA_ANOAUT "
		cSQL += " AND BD5_MESAUT  = BEA_MESAUT "
		cSQL += " AND BD5_NUMAUT  = BEA_NUMAUT "
		cSQL += " AND "+RetSQLName("BD5")+".D_E_L_E_T_ <> '*' "
		cSQL += " AND BEA_FILIAL ='"+xFilial("BEA")+"' "
	Else
		cSQL += " BEA_FILIAL ='"+xFilial("BEA")+"' "
	Endif

	cSQL += " AND BEA_OPERDA = '"+cCodOpe+"' "
	cSQL += " AND BEA_CODRDA >= '"+cRdaDe+"' AND BEA_CODRDA <= '"+cRdaAte+"' "
	if !empty(cLocRda)
		cSQL += " AND BEA_CODLOC = '"+cLocRda+"' "
	endIf
	If !empty(cDatPAte)
		cSQL += " AND BEA_DATPRO >= '"+DTOS(cDatPDe)+"' AND BEA_DATPRO <= '"+DTOS(cDatPAte)+"' "
	Endif
	If nTp <> 3
		If nTp == 1
			cSQL += " AND BEA_LIBERA = '1' "
		Endif
		If nTp == 2
			cSQL += " AND BEA_LIBERA <> '1' "
		Endif
	Endif

	// Tratamento de protocolo.
	If !Empty(cProtocolo) .and. lCpoProto
		cSQL += " AND  BEA_CODPEG = '"+cProtocolo+"' "
	Endif
	cSQL += " AND "+RetSQLName("BEA")+".D_E_L_E_T_ <> '*' "
	cSQL += " AND BE2_FILIAL = '"+xFilial("BE2")+"' "
	cSQL += " AND BE2_OPEMOV  = BEA_OPEMOV "
	cSQL += " AND BE2_ANOAUT  = BEA_ANOAUT "
	cSQL += " AND BE2_MESAUT  = BEA_MESAUT "
	cSQL += " AND BE2_NUMAUT  = BEA_NUMAUT "
	If nLiNe == 1 // somente liberadas
		cSQL += " AND BE2_STATUS  = '1' "  //1=Autorizada;0=Nao Autorizada
	ElseIf nLiNe == 2 // somente negadas
		cSQL += " AND BE2_STATUS  = '0' "
	EndIf
	cSQL += " AND "+RetSQLName("BE2")+".D_E_L_E_T_ <> '*' "



EndIf

If nSaIn == 3
   cSQL += " UNION ALL "
EndIf
If nSaIn == 2 .OR. nSaIn == 3  // SADT OU Todas
	cSQL += " SELECT 'I' AS TIPO, '03' TIPGUI, BE4_CODRDA  AS CODRDA, BE4_DATPRO AS DATPRO, BE4_CODLDP, BE4_CODPEG, BE4_NUMERO, "
	cSQL += " 	BE4_MATRIC AS MATRIC, BE4_TIPREG AS TIPREG, BE4_DIGITO AS DIGITO, "
	cSQL += " 	BE4_NOMUSR AS NOMUSR, BE4_CID AS CID,  BE4_CANCEL AS CANCELADO,"
	cSQL += " 	BEJ_CODPRO AS CODPRO, BEJ_DESPRO AS DESPRO, BEJ_CODPAD AS CODPAD, BEJ_SEQUEN AS SEQUEN, BEJ_STATUS AS STATUSP, "
	cSQL += " 	BEJ_CODOPE+BEJ_ANOINT+BEJ_MESINT+BEJ_NUMINT+BEJ_SEQUEN AS CHAVECRI, BEJ_QTDPRO AS QTD, "
	cSQL += " 	BE4_ANOINT+'.'+BE4_MESINT+'.'+BE4_NUMINT NUMAUT, BE4_CODOPE OPERADORA, BE4_CODEMP EMPRESA, "
	cSQL += " 	'1' TP"

	cSQL += " FROM "+RetSQLName("BE4")+", "+RetSQLName("BEJ")
	cSQL += " WHERE BE4_FILIAL ='"+xFilial("BE4")+"' "
	cSQL += " AND BE4_CODOPE = '"+cCodOpe+"' "
	cSQL += " AND BE4_CODRDA >= '"+cRdaDe+"' AND BE4_CODRDA <= '"+cRdaAte+"' "
	if !empty(cLocRda)
		cSQL += " AND BE4_CODLOC = '"+cLocRda+"' "
	endIf
	cSQL += " AND BE4_DATPRO >= '"+DTOS(cDatPDe)+"' AND BE4_DATPRO <= '"+DTOS(cDatPAte)+"' "
	cSQL += " AND BE4_SITUAC = '1' "

	// Tratamento de protocolo.
	If !Empty(cProtocolo)
		cSQL += " AND  BE4_CODPEG = '"+cProtocolo+"' "
	Endif

	cSQL += " AND "+RetSQLName("BE4")+".D_E_L_E_T_ <> '*'  "
	cSQL += " AND BEJ_FILIAL ='"+xFilial("BEJ")+"' "
	cSQL += " AND BEJ_CODOPE = BE4_CODOPE "
	cSQL += " AND BEJ_ANOINT = BE4_ANOINT "
	cSQL += " AND BEJ_MESINT = BE4_MESINT "
	cSQL += " AND BEJ_NUMINT = BE4_NUMINT "
	If nLiNe == 1 // somente liberadas
		cSQL += " AND BEJ_STATUS = '1' "
	ElseIf nLiNe == 2 // somente negadas
		cSQL += " AND BEJ_STATUS = '0' "
	EndIf
	cSQL += " AND "+RetSQLName("BEJ")+".D_E_L_E_T_ <> '*'  "
EndIf
cSQL += " ORDER BY CODRDA, DATPRO, NUMAUT "

return cSql


Static Function Cab974PGR(oReport,lWeb)

oReport:EndPage() //Salta para proxima pagina

nTop		:= 10
nTopInt	:= nTop
nLeft		:= 40

nTop	+= _BL
nTopAux := nTop

aBMP:={"lgrl.bmp"}
If File("lgrl" + FWGrpCompany() + FWCodFil() + ".bmp")
	aBMP := { "lgrl" + FWGrpCompany() + FWCodFil() + ".bmp" }
ElseIf File("lgrl" + FWGrpCompany() + ".bmp")
	aBMP := { "lgrl" + FWGrpCompany() + ".bmp" }
EndIf

oReport:SayBitmap(nTop/nTweb, nLeft/nTweb, aBMP[1], 400/nTweb, 123/nTweb)
/*
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Extrato de Utilização
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
RDA : 000161 - CENTRO DE IMAGEM DIAGNOSTICOS S/C LTDA
Periodo de.: 10/12/12 a 08/01/13
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Data Proc. 	Tipo Guia	Num Guia	Matricula 				Nome do Beneficiario   				Procedimento	QTD. 	CID		Negado	Motivo
----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
*/
cMsg := cTitulo
nTop += 125
oReport:Say(((nTop)/nTweb)+nLweb, (nLeft + 1000)/nTweb, cMsg, oFnt14N)
cMsg := "Data: "+dToc(dDataBase)
nTop += 35
oReport:Say(((nTop)/nTweb)+nLweb, nLeft/nTweb, cMsg, oFnt10c)
cMsg := "Hora: "+time()
nTop += 35
oReport:Say(((nTop)/nTweb)+nLweb, nLeft/nTweb, cMsg, oFnt10c)
cMsg := "Prestador: "+BAU->BAU_CODIGO+" - "+BAU->BAU_NOME+""
nTop += 35
If !Empty(cDatPAte)
	oReport:Say(((nTop)/nTweb)+nLweb, nLeft/nTweb, cMsg, oFnt10c)
	cMsg := "Periodo de:"+dtoc(cDatPDe)+" a "+dtoc(cDatPAte)+""
Endif
nTop += 35
oReport:Say(((nTop)/nTweb)+nLweb, nLeft/nTweb, cMsg, oFnt10c)
cMsg := "Pagina: "+alltrim(str(nPag))+""
nTop += 35
oReport:Say(((nTop)/nTweb)+nLweb, nLeft/nTweb, cMsg, oFnt10c)
nTop += _BL
oReport:Line(((nTop)/nTweb)+nLweb, nLeft/nTweb, (nTop/nTweb)+nLweb, nRight/nTweb)
nTop += _BL
nPag++

//Data Proc. 	Tipo Guia	Num Guia	Matricula 				Nome do Beneficiario   				Procedimento	QTD. 	CID		Negado	Motivo
nTop += 40

nColAux := (nCol0/nTweb)
oReport:Say(nTop/nTweb, nColAux, "Data", oFnt10c)

nColAux += __NTAM1*4.5
oReport:Say(nTop/nTweb, nColAux, "Tp. Guia", oFnt10c)

nColAux += __NTAM2*6.4
oReport:Say(nTop/nTweb, nColAux, "Num Guia", oFnt10c)

nColAux += __NTAM3*6.1
oReport:Say(nTop/nTweb, nColAux, "Matricula", oFnt10c)

nColAux += __NTAM4*4.6
oReport:Say(nTop/nTweb, nColAux, "Nome do Beneficiario", oFnt10c)

nColAux += __NTAM5*4.2
oReport:Say(nTop/nTweb, nColAux, "Codigo", oFnt10c)

nColAux += __NTAM6*4.5
oReport:Say(nTop/nTweb, nColAux, "Qtd.", oFnt10c)

nColAux += __NTAM7*4.4
oReport:Say(nTop/nTweb, nColAux, "Cid", oFnt10c)

nColAux += __NTAM8*4.3
oReport:Say(nTop/nTweb, nColAux, "Neg", oFnt10c)

nColAux += __NTAM9*4.8
oReport:Say(nTop/nTweb, nColAux, "Exe/Lib", oFnt10c)

nTop += _BL
nTop += 40
oReport:Line((nTop/nTweb)-nLweb, nLeft/nTweb, (nTop/nTweb)-nLweb, nRight/nTweb)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSR754   ºAutor  ³Microsiga           º Data ³  02/13/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PlsCpoProto()
LOCAL lRet := .T.

If BD5->(FieldPos("BD5_OPEMOV")) == 0
	lRet := .F.
Elseif BD5->(FieldPos("BD5_ANOAUT")) == 0
	lRet := .F.
Elseif BD5->(FieldPos("BD5_MESAUT")) == 0
	lRet := .F.

Elseif BD5->(FieldPos("BD5_NUMAUT")) == 0
	lRet := .F.

Endif

Return(lRet)
                                        
Static Function AjusPath(oPrint)
oPrint:cFilePrint := StrTran(oPrint:cFilePrint,"\","/",1)
oPrint:cPathPrint := StrTran(oPrint:cPathPrint,"\","/",1)
oPrint:cFilePrint := StrTran(oPrint:cFilePrint,"//","/",1)
oPrint:cPathPrint := StrTran(oPrint:cPathPrint,"//","/",1)
Return