#INCLUDE "FIVEWIN.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWIZARD.CH"
#INCLUDE "FILEIO.CH"
#INCLUDE "RPTDEF.CH"                                      
#INCLUDE "FWPrintSetup.ch"
#INCLUDE "TOTVS.CH"
#INCLUDE "PARMTYPE.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ RELRMNRA  ³ Autor ³ Rodrigo Dias Nunes	³ Data ³ 11/11/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Movimentação do Medicamento                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
*/
Function RELRMNRA() 

Local aOrdem 		:= {"Descriminação"}
Local aDevice 		:= {}
Local bParam		:= {|| Pergunte("RELRMNRA", .T.)}
Local cDevice   	:= ""
Local cPathDest 	:= GetSrvProfString("StartPath","\system\")
Local cRelName  	:= "RELRMNRA"
Local cSession  	:= GetPrinterSession()
Local lAdjust   	:= .F.
Local nFlags    	:= PD_ISTOTVSPRINTER//+PD_DISABLEPAPERSIZE
Local nLocal    	:= 1
Local nOrdem 		:= 1
Local nOrient   	:= 1
Local nPrintType	:= 6
Local oPrinter 	:= Nil
Local oSetup    	:= Nil
Private aArray	:= {}
Private li			:= 15
Private nMaxLin	:= 0
Private nMaxCol	:= 0
Private lItemNeg 	:= .F.

//  Verifica se usuario tem permissao de de farmaceuto para incluir registros
If !T_DroVERPerm()
	Return .T.
EndIf 

AjustaSX1()

AADD(aDevice,"DISCO") // 1
AADD(aDevice,"SPOOL") // 2
AADD(aDevice,"EMAIL") // 3
AADD(aDevice,"EXCEL") // 4
AADD(aDevice,"HTML" ) // 5
AADD(aDevice,"PDF"  ) // 6

cSession		:= GetPrinterSession()
// Obtem ultima configuracao de tipo de impressão (spool ou pdf) gravada no arquivo de configuracao
cDevice			:= If(Empty(fwGetProfString(cSession,"PRINTTYPE","SPOOL",.T.)),"PDF",fwGetProfString(cSession,"PRINTTYPE","SPOOL",.T.))
// Obtem ultima configuracao de orientacao de papel (retrato ou paisagem) gravada no arquivo de configuracao
nOrient	:= If(fwGetProfString(cSession,"ORIENTATION","PORTRAIT",.T.)=="PORTRAIT",1,2)
// Obtem ultima configuracao de destino (cliente ou servidor) gravada no arquivo de configuracao
nLocal			:= If(fwGetProfString(cSession,"LOCAL","SERVER",.T.)=="SERVER",1,2 )
nPrintType  	:= aScan(aDevice,{|x| x == cDevice })     

oPrinter := FWMSPrinter():New(cRelName, nPrintType, lAdjust, /*cPathDest*/, .T.)

// Cria e exibe tela de Setup Customizavel - Utilizar include "FWPrintSetup.ch"

oSetup := FWPrintSetup():New (nFlags,cRelName)

oSetup:SetPropert(PD_PRINTTYPE   , nPrintType)
oSetup:SetPropert(PD_ORIENTATION , nOrient)
oSetup:SetPropert(PD_DESTINATION , nLocal)
oSetup:SetPropert(PD_MARGIN      , {0,0,0,0})
//oSetup:SetPropert(PD_PAPERSIZE   , 2)
oSetup:SetOrderParms(aOrdem,@nOrdem)
oSetup:SetUserParms(bParam)

If oSetup:Activate() == PD_OK 
	// Grava ultima configuracao de destino (cliente ou servidor) no arquivo de configuracao
	fwWriteProfString( cSession, "LOCAL"      , If(oSetup:GetProperty(PD_DESTINATION)==1 ,"SERVER"    ,"CLIENT"    ), .T. )
	// Grava ultima configuracao de tipo e impressao (spool ou pdf) no arquivo de configuracao
	fwWriteProfString( cSession, "PRINTTYPE"  , If(oSetup:GetProperty(PD_PRINTTYPE)==2   ,"SPOOL"     ,"PDF"       ), .T. )
	// Grava ultima configuracao de orientacao de papel (retrato ou paisagem) no arquivo de configuracao
	fwWriteProfString( cSession, "ORIENTATION", If(oSetup:GetProperty(PD_ORIENTATION)==1 ,"PORTRAIT"  ,"LANDSCAPE" ), .T. )
	// Atribui configuracao de destino (cliente ou servidor) ao objeto FwMsPrinter
	oPrinter:lServer := oSetup:GetProperty(PD_DESTINATION) == AMB_SERVER
	// Atribui configuracao de tipo de impressao (spool ou pdf) ao objeto FwMsPrinter
	oPrinter:SetDevice(oSetup:GetProperty(PD_PRINTTYPE))
	// Atribui configuracao de orientacao de papel (retrato ou paisagem) ao objeto FwMsPrinter
	If oSetup:GetProperty(PD_ORIENTATION) == 1
		oPrinter:SetPortrait()
		nMaxLin	:= 800
		nMaxCol	:= 600
	Else 
		oPrinter:SetLandscape()
		nMaxLin	:= 600
		nMaxCol	:= 800
	EndIf
	// Atribui configuracao de tamanho de papel ao objeto FwMsPrinter
	oPrinter:SetPaperSize(oSetup:GetProperty(PD_PAPERSIZE))
	oPrinter:setCopies(Val(oSetup:cQtdCopia))
	If oSetup:GetProperty(PD_PRINTTYPE) == IMP_SPOOL
		oPrinter:nDevice := IMP_SPOOL
		fwWriteProfString(GetPrinterSession(),"DEFAULT", oSetup:aOptions[PD_VALUETYPE], .T.)
		oPrinter:cPrinter := oSetup:aOptions[PD_VALUETYPE]
	Else 
		oPrinter:nDevice := IMP_PDF
		oPrinter:cPathPDF := oSetup:aOptions[PD_VALUETYPE]
		oPrinter:SetViewPDF(.T.)
	Endif
	
	RptStatus({|lEnd| RMNRAProc(@lEnd,nOrdem, @oPrinter)},"Imprimindo Relatorio...")
Else 
	MsgInfo("Relatório cancelado pelo usuário.")//"Relatório cancelado pelo usuário." 
	oPrinter:Cancel()
EndIf

oSetup:= Nil
oPrinter:= Nil

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    | RMNRAProc  ³ Autor ³ Rodrigo Dias Nunes	³ Data ³ 11/11/15 ³  ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua o processamento do relatorio	                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RELRMNRA                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RMNRAProc(lEnd, nOrdem, oPrinter)
            
Local i 		:= 0
Local nBegin	:= 0
Local cQuery	:= ""
Local cQProd	:= ""
Local cQMov		:= ""
Local nValEst	:= 0
Local aHist		:= {}
Local nTotHist	:= 0
Local nlX		:= 0
Local cTextHist	:= ""
Local oFontT	:= TFont():New('Arial',,6,.T.)
Local nPagina 	:= 1
Local llRet		:= .F.

Private ImpTer	:= .T.


Pergunte("RELRMNRA",.F.)

SetRegua(100)	

cAliasProd := GetNextAlias()
cQProd := " SELECT B1_CODPRIN, LEK_PATIVO, LK9_DESCRI,LEL_APRESE, B1_CONCENT CONCENTRACAO, LK9_NUMREC , LK9_DATARE, LK9_NOMMED, LK9_NUMPRO , LK9_QUANT " 
cQProd += " FROM  " + RetSqlName("LK9") + " LK9 "
cQProd += " INNER JOIN " + RetSqlName("SB1") + " SB1 "
cQProd += " ON SB1.B1_COD = LK9.LK9_CODPRO "
/*
If Substr(Alltrim(MV_PAR02),1,1)=="A"
	//cQProd += " AND B1_CODLIS in ('A1','A2','A3') "
	cQProd += " AND LK9_CODLIS in ('A1','A2','A3') "
ElseIf Alltrim(MV_PAR02) == "B2"
	//cQProd += " AND B1_CODLIS = 'B2' "
	cQProd += " AND LK9_CODLIS in ('B2') "
EndIf
*/
cQProd += " INNER JOIN " + RetSqlName("LEK") + " LEK "
cQProd += " ON SB1.B1_CODPRIN = LEK.LEK_CODIGO "
cQProd += " INNER JOIN " + RetSqlName("LEL") + " LEL "
cQProd += " ON SB1.B1_CODAPRE = LEL.LEL_CODAPR "

cQProd += " WHERE LK9.D_E_L_E_T_ <> '*' "
cQProd += " AND LK9_DATA BETWEEN '" +SubStr(DTOS(MV_PAR01),1,6)+ "01' AND '" +SubStr(DTOS(MV_PAR01),1,6)+ "31' "

If Substr(Alltrim(MV_PAR02),1,1)=="A"
	cQProd += " AND LK9_CODLIS in ('A1','A2','A3') "
ElseIf Alltrim(MV_PAR02) == "B2"
	cQProd += " AND LK9_CODLIS in ('B2','C4') "
EndIf

cQProd += " AND LK9_TIPMOV in ('2') ORDER BY LEK_PATIVO "

cQProd := ChangeQuery(cQProd)
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQProd),cAliasProd,.T.,.T.)

If (cAliasProd)->(EOF())
	Alert("Não a itens a serem impressos")
	Return(.T.)
EndIf

IncRegua()

If ImpTer
	ImpCapa(nPagina,oPrinter)	
	oPrinter:EndPage()
	Li := 15
EndIf
	
cabecCo(nPagina,oPrinter)

While (cAliasProd)->(!EOF())
	Li+=5
	oPrinter:Say(li+2,7,(cAliasProd)->B1_CODPRIN,oFontT)
	oPrinter:Say(li+2,42,AllTrim((cAliasProd)->LEK_PATIVO),oFontT)
	oPrinter:Say(li+2,202,AllTrim((cAliasProd)->LK9_DESCRI),oFontT)
	oPrinter:Say(li+2,362,AllTrim((cAliasProd)->LEL_APRESE),oFontT)
	oPrinter:Say(li+2,422,AllTrim((cAliasProd)->CONCENTRACAO),oFontT)
	oPrinter:Say(li+2,462,(cAliasProd)->LK9_NUMREC,oFontT)
	oPrinter:Say(li+2,502,DTOC(STOD((cAliasProd)->LK9_DATARE)),oFontT)
	oPrinter:Say(li+2,542,AllTrim((cAliasProd)->LK9_NOMMED),oFontT)
	oPrinter:Say(li+2,660,(cAliasProd)->LK9_NUMPRO,oFontT)
	oPrinter:Say(li+2,692,AllTrim(STR((cAliasProd)->LK9_QUANT)),oFontT)
	oPrinter:Say(li+2,732,AllTrim(STR((cAliasProd)->LK9_QUANT)),oFontT)
	
	oPrinter:Line( li-5, 5, li+5, 5) //LINHA DA ESQUERDA 
	oPrinter:Line( li-5, 40, li+5, 40) // DIREITA DO NUMERO DO CODIGO DA DCB
	oPrinter:Line( li-5, 200, li+5, 200) // DIREITA DO DESCRIMINACAO DA DCB
	oPrinter:Line( li-5, 360, li+5, 360) // DIREITA DO NOME DO MEDICAMENTO
	oPrinter:Line( li-5, 420, li+5, 420) // DIREITA DA APRESENTACAO
	oPrinter:Line( li-5, 460, li+5, 460) // DIREITA DA CONCENTRACAO
	oPrinter:Line( li-5, 500, li+5, 500) // DIREITA DO NUMERO DA RNA
	oPrinter:Line( li-5, 540, li+5, 540) // DIREITA DA DATA DA RNA
	oPrinter:Line( li-5, 658, li+5, 658) // DIREITA DO NOME DO MEDICO
	oPrinter:Line( li-5, 690, li+5, 690) // DIREITA DO NUMERO DO MEDICO
	oPrinter:Line( li-5, 730, li+5, 730) // DIREITA DA QUANTIDADE PRESCRITA
	oPrinter:Line( li-5, nMaxCol-20, li+5, nMaxCol-20) // DIREITA DA QUANTIDADE DISPENSADA
	Li+=5
	oPrinter:Line( li, 5, li, nMaxCol-20,, )
	
	If Li >= 480
		ImpRodape(oPrinter,"F")
	EndIf
			
	IF li >= (nMaxLin-100)
		oPrinter:EndPage()
		Li := 15
		nPagina++
		CabecCo(nPagina,oPrinter)		// imprime cabecalho do Relatorio
	EndIF
	
	(cAliasProd)->(dbSkip())
EndDo

ImpRodape(oPrinter,"M")

oPrinter:EndPage()

If Select((cAliasProd)) > 0
	(cAliasProd)->(dbCloseArea())
EndIf

oPrinter:Print()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ CabecCo  ³ Autor ³ Rodrigo Dias Nunes³ Data ³ 11/11/15 ³    ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Monta o cabecalho do Medicamento		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ CabecCo()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RELRMNRA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function CabecCo(nPagMe,oPrinter,cCabec1)

Local cTitulo 	:= "TOTVS SA"
Local cTitulo2 	:= Alltrim(UPPER(SM0->M0_NOME))
Local cCNPJSM	:= Alltrim(SM0->M0_CGC)
Local cCNPJCM	:= ""
Local nBegin       
Local nAltura  := 0
Local nLarg    := 0
Local nLinha   := 0
Local nPixel   := 0
Local nomeprog := "RELRMNRA"
Local aMeses:= {'JANEIRO','FEVEREIRO','MARÇO',; 
               'ABRIL' ,'MAIO'     ,'JUNHO',; 
               'JULHO' ,'AGOSTO'   ,'SETEMBRO',; 
               'OUTUBRO','NOVEMBRO' ,'DEZEMBRO'} 

Private oFontC
Private oFontT

If Len(cCNPJSM) == 14
	cCNPJCM := SubStr(cCNPJSM,1,2) +"."+ SubStr(cCNPJSM,3,3) +"."+ SubStr(cCNPJSM,6,3) +"/"+ SubStr(cCNPJSM,9,4) +"-"+ SubStr(cCNPJSM,13,2) 
Else
	cCNPJCM := cCNPJSM
EndIf

oFontT := TFont():New('Courier new',,8,.T.)
oFontN := TFont():New('Arial',,6,.T.,.T.)
oFontC := TFont():New('Courier new',,12,.T.,.T.)
oFontC2 := TFont():New('Courier new',,10,.T.)
oPrinter:StartPage()
li+= 20
nAltura := 10//oPrinter:nPageHeight
nLargura:= 10//oPrinter:nPageWidth
oPrinter:Cmtr2Pix(nAltura,nLargura)

oPrinter:Line( li, 5, li, 35)
oPrinter:Line( li, 5, li+30, 5)
oPrinter:Line( li, 250, li, 280)
oPrinter:Line( li, 280, li+30, 280)
oPrinter:SayAlign(li+15,5,cCNPJCM,oFontC,280,,,2)
oPrinter:SayAlign(li+30,5,Alltrim(UPPER(SM0->M0_NOME)),oFontC,280,,,2)
oPrinter:SayAlign(li+45,5,Alltrim(UPPER(SM0->M0_ENDCOB)),oFontC,280,,,2)
oPrinter:SayAlign(li+60,5,Alltrim(UPPER(SM0->M0_CIDCOB))+ " - " + Alltrim(UPPER(SM0->M0_ESTCOB)),oFontC,280,,,2)
oPrinter:Line( li+90, 5, li+90, 35)
oPrinter:Line( li+60, 5, li+90, 5)
oPrinter:Line( li+90, 250, li+90, 280)
oPrinter:Line( li+60, 280, li+90, 280)
oPrinter:SayBitmap(li+15, 290, GetSrvProfString ("ROOTPATH","") + "\System\" + "brasao.jpg", 64,  64)
Li+=5
oPrinter:SayAlign(li,360,"SECRETARIA DE SAÚDE: DO ESTADO DE SÃO PAULO",oFontC,nMaxCol-10,,,0)
oPrinter:SayAlign(li,0,"Pag: " + Alltrim(STR(nPagMe)),oFontC,nMaxCol-20,200,,1) 
Li+=15
oPrinter:SayAlign(li,360,"AUTORIDADE SANITÁRIA: COVISA",oFontC,nMaxCol-10,,,0)
Li+=15
/*
If MV_PAR02 == 1
	oPrinter:SayAlign(li,360,"RELAÇÃO MENSAL DE NOTIFICAÇÕES DE RECEITA 'A' (RMNRA)",oFontC,nMaxCol-10,,,0)
ElseIf MV_PAR02 == 2
 	oPrinter:SayAlign(li,360,"RELAÇÃO MENSAL DE NOTIFICAÇÕES DE RECEITA 'B2' (RMNRB2)",oFontC,nMaxCol-10,,,0)
EndIf
*/

If Substr(Alltrim(MV_PAR02),1,1)=="A"
	oPrinter:SayAlign(li,360,"RELAÇÃO MENSAL DE NOTIFICAÇÕES DE RECEITA 'A' (RMNRA)",oFontC,nMaxCol-10,,,0)
ElseIf Alltrim(MV_PAR02) == "B2"
 	oPrinter:SayAlign(li,360,"RELAÇÃO MENSAL DE NOTIFICAÇÕES DE RECEITA 'B2' (RMNRB2)",oFontC,nMaxCol-10,,,0)
EndIf


Li+=15
oPrinter:SayAlign(li,360,"NUMERO DA LICENÇA DE FUNCIONAMENTO:",oFontC,nMaxCol-10,,,0)
Li+=15
oPrinter:SayAlign(li,360,"CNPJ:" + cCNPJCM,oFontC,nMaxCol-10,,,0)
Li+=30
oPrinter:SayAlign(li,7,"NOME DA EMPRESA E/OU DO ESTABELECIMENTO:",oFontC,nMaxCol-10,200,,0)
oPrinter:SayAlign(li,283,"___________________________________ EXERCICIO: ______ MES: ___________",oFontC,nMaxCol-20,200,,0)
oPrinter:SayAlign(li,284,cTitulo2,oFontC2,nMaxCol-20,200,,0)
oPrinter:SayAlign(li,620,Alltrim(STR(Year(MV_PAR01))),oFontC2,nMaxCol-20,200,,0)
oPrinter:SayAlign(li,700,aMeses[Month(MV_PAR01)],oFontC2,nMaxCol-20,200,,0)
Li+=20
oPrinter:SayAlign(li,7,"ENDEREÇO COMPLETO E TELEFONE DA EMPRESA:",oFontC,nMaxCol-10,200,,0)
oPrinter:SayAlign(li,283,"______________________________________________________________________",oFontC,nMaxCol-20,200,,0)
oPrinter:SayAlign(li,283,Alltrim(UPPER(SM0->M0_ENDCOB)) + "-" + Alltrim(UPPER(SM0->M0_BAIRCOB)) + "-" + Alltrim(UPPER(SM0->M0_CIDCOB))+ "/" + Alltrim(UPPER(SM0->M0_ESTCOB))+ " " + Alltrim(UPPER(SM0->M0_TEL)),oFontC2,nMaxCol-20,200,,0)
Li+=20
oPrinter:SayAlign(li,7,"NOME DO FARMACÊUTICO RESPONSAVEL E CRF:",oFontC,nMaxCol-10,200,,0)
oPrinter:SayAlign(li,283,"______________________________________________________________________",oFontC,nMaxCol-20,200,,0)
oPrinter:SayAlign(li,283,Alltrim(UPPER(cUserName)),oFontC2,nMaxCol-20,200,,0)
Li+=20

oPrinter:Line( li, 5, li, nMaxCol-20)

Li+=5

oPrinter:Line( li-5, 5, li+30, 5) //LINHA DA ESQUERDA 
oPrinter:SayAlign(li,7,"N° do Codigo da D.C.B",oFontN,30,45,2)
oPrinter:Line( li-5, 40, li+30, 40) // DIREITA DO NUMERO DO CODIGO DA DCB

oPrinter:SayAlign(li+10,80,"Descriminação da D.C.B",oFontN,230,45,2,0)
oPrinter:Line( li-5, 200, li+30, 200) // DIREITA DO DESCRIMINACAO DA DCB

oPrinter:SayAlign(li+10,240,"Nome do Medicamento",oFontN,230,45,2,0)
oPrinter:Line( li-5, 360, li+30, 360) // DIREITA DO NOME DO MEDICAMENTO

oPrinter:SayAlign(li+10,362,"Apresentação",oFontN,60,45,2,0)
oPrinter:Line( li-5, 420, li+30, 420) // DIREITA DA APRESENTACAO

oPrinter:SayAlign(li+10,422,"Concentação",oFontN,60,45,2,0)
oPrinter:Line( li-5, 460, li+30, 460) // DIREITA DA CONCENTRACAO

//If MV_PAR02 == 1 
If Substr(Alltrim(MV_PAR02),1,1)=="A"
	oPrinter:SayAlign(li+10,462,"Número da RNA",oFontN,40,45,2,0)
	oPrinter:Line( li-5, 500, li+30, 500) // DIREITA DO NUMERO DA RNA

	oPrinter:SayAlign(li+10,502,"Data da RNA",oFontN,40,45,2,0)
	oPrinter:Line( li-5, 540, li+30, 540) // DIREITA DA DATA DA RNA
//ElseIf MV_PAR02 == 2
ElseIf Alltrim(MV_PAR02) == "B2"
	oPrinter:SayAlign(li+10,462,"Número da RNB2",oFontN,40,45,20)
	oPrinter:Line( li-5, 500, li+30, 500) // DIREITA DO NUMERO DA RNA

	oPrinter:SayAlign(li+10,501,"Data da RNB2",oFontN,40,45,2,0)
	oPrinter:Line( li-5, 540, li+30, 540) // DIREITA DA DATA DA RNA
EndIf

oPrinter:SayAlign(li+10,570,"Nome do Medico",oFontN,230,45,2,0)
oPrinter:Line( li-5, 658, li+30, 658) // DIREITA DO NOME DO MEDICO

oPrinter:SayAlign(li+10,660,"N° do Medico",oFontN,35,45,2,0)
oPrinter:Line( li-5, 690, li+30, 690) // DIREITA DO NUMERO DO MEDICO

oPrinter:SayAlign(li+10,692,"Quantidade Prescrita",oFontN,40,45,2,0)
oPrinter:Line( li-5, 730, li+30, 730) // DIREITA DA QUANTIDADE PRESCRITA

oPrinter:SayAlign(li+10,740,"Quantidade Dispensada",oFontN,40,45,2,0)
oPrinter:Line( li-5, nMaxCol-20, li+30, nMaxCol-20) // DIREITA DA QUANTIDADE DISPENSADA
Li+=30
oPrinter:Line( li, 5, li, nMaxCol-20)
//li+=5

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ ImpCapa  ³ Autor ³ Rodrigo Dias Nunes³ Data ³ 11/11/15 ³   ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Monta o Termo de Abertura e Encerramento do Relatorio      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ 	   		                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RELRMNRA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function ImpCapa(nPagMe,oPrinter)

Local cTitulo := "" //"RMNRA"
Local cCabec1 := ""	
Local nBegin       
Local nAltura  := 0
Local nLarg    := 0
Local nLinha   := 0
Local nPixel   := 0
Local nomeprog := "RELRMNRA"
Local aMeses:= {'JANEIRO','FEVEREIRO','MARÇO',; 
               'ABRIL' ,'MAIO'     ,'JUNHO',; 
               'JULHO' ,'AGOSTO'   ,'SETEMBRO',; 
               'OUTUBRO','NOVEMBRO' ,'DEZEMBRO'} 

Private oFontC
Private oFontT

If Substr(Alltrim(MV_PAR02),1,1)=="A"
	cTitulo := "RMNRA"
ElseIf Alltrim(MV_PAR02) == "B2"
	cTitulo := "RMNRB2"
EndIf

oFontT  := TFont():New('Courier new',,15,.T.,.T.)
oFontC  := TFont():New('Courier new',,22,.T.,.T.)
oFontCT := TFont():New('Courier new',,30,.T.,.T.)
oPrinter:StartPage()
nAltura := 10//oPrinter:nPageHeight
nLargura:= 10//oPrinter:nPageWidth
oPrinter:Cmtr2Pix(nAltura,nLargura)
oPrinter:Box(20,20,nMaxLin-30,nMaxCol-20)
oPrinter:Box(25,25,nMaxLin-35,nMaxCol-25)
Li := 100
oPrinter:SayAlign(li,0,cTitulo,oFontCT,nMaxCol-10,200,,2) 
Li += 100
oPrinter:SayAlign(li,40,Alltrim(UPPER(SM0->M0_NOME)),oFontC,600,200,,0) 
Li += 110
oPrinter:SayAlign(li,40,"Periodo de: " + aMeses[Month(MV_PAR01)] + "/" + Alltrim(STR(Year(MV_PAR01))),oFontC,500,200,,0)
Li+=110
oPrinter:SayAlign(li,40,"Data de Emissão: "+ DTOC(dDataBase),oFontC,600,200,,0)
Li+=110
oPrinter:SayAlign(li,40,"TOTVS SA",oFontT,500,200,,0)

ImpTer := .F.

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Fun‡…o   ³ ImpRodape  ³ Autor ³ Rodrigo Dias Nunes³ Data ³ 11/11/15 ³    ±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descri‡…o³ Monta o cabecalho do Medicamento		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Sintaxe  ³ ImpRodape()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ RELRMNRA                                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Static Function ImpRodape(oPrinter,cTipo)

Private oFontC

oFontC := TFont():New('Courier new',,12,.T.,.T.)
If cTipo == "F"
	Li:=500
Else
	If Li <= 460
		Li+=20
	EndIf
EndIf
oPrinter:SayAlign(li,7,"ASSINATURA DO RESPONSAVEL TÉCNICO:_______________________________________________________",oFontC,nMaxCol-10,200,,0)
Li+=30
oPrinter:SayAlign(li,7,"Recebido por:  _____________________ RG:_____________________ Cargo:_____________________ Data:__/__/____",oFontC,nMaxCol-10,200,,0)
Li+=30
oPrinter:SayAlign(li,7,"Conferido por: _____________________ RG:_____________________ Cargo:_____________________ Data:__/__/____",oFontC,nMaxCol-10,200,,0)
Li+=30
oPrinter:SayAlign(li,7,"                                                                                  DEVOLVIDO EM:__/__/____",oFontC,nMaxCol-10,200,,0)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ          	
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³AjustaSX1 ³ Autor ³ Anieli Rodrigues	    ³ Data ³21/03/2013³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria pergunta para o grupo			                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR797                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1()

Local aHelpPor
Local aHelpEng
Local aHelpSpa

aHelpPor := {'Periodo a ser gerado o Relatorio'}
aHelpEng := {'Periodo a ser gerado o Relatorio'}
aHelpSpa := {'Periodo a ser gerado o Relatorio'}

AjTpDroSx1("RELRMNRA","01","Periodo","Periodo?","Periodo?",;
"MV_CH1","D",8,0,0,"G","!Empty(mv_par01)","","","","mv_par01",,,,,,,,"","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa) 

aHelpPor := {'Receita Tipo A =','NOTIFICACAO DE RECEITA A',' (NOTIFICACAO AMARELA)',' Receita Tipo B2 = ','NOTIFICACAO DE RECEITA B ','(NOTIFICACAO AZUL)'}
aHelpEng := {'Receita Tipo A =','NOTIFICACAO DE RECEITA A',' (NOTIFICACAO AMARELA)',' Receita Tipo B2 = ','NOTIFICACAO DE RECEITA B ','(NOTIFICACAO AZUL)'}
aHelpSpa := {'Receita Tipo A =','NOTIFICACAO DE RECEITA A',' (NOTIFICACAO AMARELA)',' Receita Tipo B2 = ','NOTIFICACAO DE RECEITA B ','(NOTIFICACAO AZUL)'}

AjTpDroSx1("RELRMNRA","02","Tipo de Receita?","Tipo de Receita?","Tipo de Receita?",;
"MV_CH2","C",6,0,0,"G","","LX5T8D","","","mv_par02",,,,,,,,"","","","","","","","","",;
aHelpPor,aHelpEng,aHelpSpa) 


Return
