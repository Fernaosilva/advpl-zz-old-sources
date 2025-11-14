#include "PROTHEUS.CH"
#Include "FINA770.CH"

Static lFWCodFil := FindFunction("FWCodFil")

//-------------------------------------------------------------------
/*/{Protheus.doc} FINA770
Rotina de Rateio de fornecedores.

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Function FINA770()
Private nRegSM0		:= SM0->(Recno())
Private nAtuSM0		:= SM0->(Recno())
Private cArqTmp		:= GetNextAlias()
Private aSelFil		:= {}
Private cTmpSE2Fil	:= ""
Private cParcela	:= 0
Private aRotina := MenuDef()



mBrowse( 6, 1,22,75,"SE2",,,,,, Fa040Legenda("SE2"))


Return

//-------------------------------------------------------------------
/*/{Protheus.doc} F770Inc
Rotina de Rateio de fornecedores.

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Function F770Inc()
Local lPanelFin		:= If (FindFunction("IsPanelFin"),IsPanelFin(),.F.) 
Local lPergunte		:= .F.
Local lGestao		:= Iif( lFWCodFil, FWSizeFilial() > 2, .F. )
Local cArqTmp2		:= GetNextAlias()
Local cQuery		:= ""
Local cQuery2		:= ""
Local dBaixaD		:= CTOD("/ /")
Local dBaixaA		:= CTOD("/ /")
Local aAreaTmp		:= GetArea()
Local lContinua		:= .T.
Local cFornecD		:= SPACE(Tamsx3("A2_COD")[1])
Local cFornecA		:= SPACE(Tamsx3("A2_COD")[1])
Local cLojaD		:= SPACE(Tamsx3("A2_LOJA")[1])
Local cLojaA		:= SPACE(Tamsx3("A2_LOJA")[1])
Local lOracle  		:= "ORACLE"$Upper(TCGetDB())
Private nQtdParc	:= 0
Private aFornece	:= {}


If lPanelFin
	lPergunte := PergInPanel("F770BR",.T.)
Else
	lPergunte := pergunte("F770BR",.T.)
Endif

dBaixaD  := MV_PAR01
dBaixaA  := MV_PAR02
cFornecD := MV_PAR03
cFornecA := MV_PAR04
cLojaD   := MV_PAR05
cLojaA   := MV_PAR06


If lPergunte
If MV_PAR07 == 1 .and. lGestao //Seleciona filiais e gestão
	If FindFunction("FwSelectGC") .And. lGestao
		aSelFil := FwSelectGC()
		If Empty(aSelFil)
			Aadd(aSelFil,cFilAnt)
		EndIf
	Else
		aSelFil := AdmGetFil(.F.,(MV_PAR07 == 1),"SE2")
	Endif
	SM0->(DbGoTo(nRegSM0))
ElseIf MV_PAR07 == 1 .And. !lGestao
	AdmSelecFil("F770BR",07,.F.,@aSelFil,"SE2",.F.)
	SM0->(DbGoTo(nRegSM0))
ElseIf MV_PAR07 == 2 //Não considera filiais		
	If Empty(aSelFil) //Não seleciona filiais 
		Aadd(aSelFil,cFilAnt)
	Endif			
Else
	aSelFil := {}
Endif

lMsErroAuto   := .F.

cQuery := " SELECT E2_FILIAL  , E2_NUM    , E2_PREFIXO , E2_TIPO       ,  E2_FORNECE   , E2_LOJA, QTD_SE2, A0_QTDPARC " +CRLF
cQuery += " FROM ( SELECT E2.E2_FILIAL    ,E2.E2_NUM   , E2.E2_PREFIXO , E2.E2_TIPO    , E2.E2_FORNECE   , E2.E2_LOJA " +CRLF
cQuery += " 		, COUNT(*) AS QTD_SE2" + CRLF
cQuery += " 		FROM " + RetSQLName( "SE2" ) + " E2 " +CRLF
cQuery += "			WHERE E2.D_E_L_E_T_  <> '*'" + CRLF
cQuery += "				AND E2.E2_TITPAI   = ' '" + CRLF
cQuery += "				AND E2_SALDO = 0" + CRLF
cQuery += "			GROUP BY  E2.E2_FILIAL  , E2.E2_NUM    , E2.E2_PREFIXO , E2.E2_TIPO      ,  E2.E2_FORNECE   , E2.E2_LOJA   )" + CRLF 
If lOracle
	cQuery += "SE2 INNER JOIN ( SELECT A0.A0_SERIE  , A0.A0_DOC  , A0.A0_QTDPARC , A0.A0_FORNORI , A0.A0_LOJAORI " + CRLF
Else
	cQuery += "SE2 INNER JOIN ( SELECT TOP 1 A0.A0_SERIE  , A0.A0_DOC  , A0.A0_QTDPARC , A0.A0_FORNORI , A0.A0_LOJAORI " + CRLF
EndIf
cQuery += "						, A0.A0_TIPO , A0_VALOR   , A0.A0_FILIAL " + CRLF  
cQuery += "					FROM " + RetSQLName( "SA0" ) + " A0" + CRLF
If lOracle
	cQuery += "					WHERE A0.A0_STATUS = 0 AND D_E_L_E_T_ <> '*' AND ROWNUM < 2)" + CRLF
Else
	cQuery += "					WHERE A0.A0_STATUS = 0 AND D_E_L_E_T_ <> '*' )" + CRLF
EndIf
cQuery += "SA0 ON A0_FILIAL = E2_FILIAL "+ CRLF		
cQuery += "		AND A0_DOC    = E2_NUM "+ CRLF
cQuery += "		AND A0_SERIE = E2_PREFIXO"+ CRLF
cQuery += "		AND A0_TIPO   = E2_TIPO"+ CRLF
cQuery += "		AND A0_FORNORI = E2_FORNECE"+ CRLF
cQuery += "		AND A0_LOJAORI = E2_LOJA"+ CRLF
If Len(aSelFil) > 1	
	cQuery += "WHERE A0_FILIAL " + GetRngFil( aSelFil, "SE2", .T., @cTmpSE2Fil ) 
Else
	cQuery += "WHERE A0_FILIAL='"	+ xFilial("SE2",aSelFil[1]) + "'"
Endif


If Select(cArqTmp2) > 0
	dbSelectArea(cArqTmp2)
	(cArqTmp2)->(dbCloseArea())
EndIf

DbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery), cArqTmp2, .F., .T.)

cQuery2 := "SELECT A0_VALOR,A0_STATUS, A0_FORNORI    , A0_LOJAORI    , A0_TIPO        , A0_FORNECE     , A0_LOJA        , A0_NOMEFOR " + CRLF    
cQuery2 += "		, A0_FILIAL     , A0_QTDPARC    , A0_TOTAL      , A0.R_E_C_N_O_ RECNOA0, E2.E2_FILORIG  , E2.E2_VENCORI  , E2_MOVIMEN " + CRLF
cQuery2 += "		, E2.E2_FILIAL	, E2.E2_TIPO    , E2.E2_PREFIXO , E2.E2_NUM      , E2.E2_PARCELA  , E2.E2_FORNECE  , E2.E2_CONTAD " + CRLF
cQuery2 += "		, E2.E2_LOJA    , E2.E2_EMISSAO , E2.E2_VENCTO  , E2.E2_VENCREA  , E2.E2_ORIGEM   , E2.E2_CLVLDB   , E2.E2_BAIXA  " + CRLF  
cQuery2 += "		, E2.E2_NOMFOR  , E2.E2_VALOR   , E2.E2_CCD     , E2.E2_CCC      , E2.E2_CODRPIS  , E2.E2_CODRCOF  , E2.E2_CODRCSL  " + CRLF
cQuery2 += "		, E2.E2_CODBAR  , E2.E2_CODRET  , E2.E2_INSS    , E2.E2_ISS      , E2.E2_PIS      , E2.E2_COFINS   , E2_CSLL    " + CRLF    
cQuery2 += "		, E2.E2_IRRF    , E2.E2_HIST    , E2.E2_MOEDA   , E2.E2_TXMOEDA  , E2.E2_TITPAI   , E2.E2_NATUREZ  , E2.E2_EMIS1 " + CRLF   
cQuery2 += "		, E2.E2_BCOPAG  , E2.E2_VALLIQ  , E2.E2_PRETPIS , E2.E2_PRETCOF  , E2.E2_PRETCSL  , E2.E2_PRETIRF  , E2.E2_SEQBX 	" + CRLF
cQuery2 += "FROM  " + RetSQLName( "SA0" ) + " A0" + CRLF
cQuery2 += "INNER JOIN " + CRLF
cQuery2 += "(SELECT E2.E2_FILIAL  , E2.E2_TIPO    , E2.E2_PREFIXO , E2.E2_NUM      , E2.E2_PARCELA , E2.E2_FORNECE  , E2.E2_LOJA" + CRLF
cQuery2 += "        ,E2.E2_EMISSAO  , E2.E2_VENCTO  , E2.E2_VENCREA , E2.E2_ORIGEM   , E2.E2_CLVLDB   , E2.E2_BAIXA    , E2.E2_CONTAD " + CRLF   
cQuery2 += "		, E2.E2_NOMFOR  , E2.E2_VALOR   , E2.E2_CCD     , E2.E2_CCC      , E2.E2_CODRPIS  , E2.E2_CODRCOF  , E2.E2_CODRCSL" + CRLF  
cQuery2 += "		, E2.E2_CODBAR  , E2.E2_CODRET  , E2.E2_INSS    , E2.E2_ISS      , E2.E2_PIS      , E2.E2_COFINS   , E2_CSLL " + CRLF       
cQuery2 += "		, E2.E2_IRRF    , E2.E2_HIST    , E2.E2_MOEDA   , E2.E2_TXMOEDA  , E2.E2_TITPAI   , E2.E2_NATUREZ  , E2.E2_EMIS1 " + CRLF   
cQuery2 += "		, E2.E2_BCOPAG  , E2.E2_VALLIQ  , E2.E2_PRETPIS , E2.E2_PRETCOF  , E2.E2_PRETCSL  , E2.E2_PRETIRF  , E2.E2_SEQBX " + CRLF
cQuery2 += "		, E2.E2_FILORIG , E2.E2_VENCORI , E2.E2_MOVIMEN" + CRLF
cQuery2 += "FROM " + RetSQLName( "SE2" ) + " E2" + CRLF
If Len(aSelFil) > 1	
	cQuery2 += "WHERE E2_FILIAL " + GetRngFil( aSelFil, "SE2", .T., @cTmpSE2Fil ) 
Else
	cQuery2 += "WHERE E2_FILIAL='"	+ xFilial("SE2",aSelFil[1]) + "'"
Endif
cQuery2 += "		AND E2.E2_TITPAI   = ' '" + CRLF
cQuery2 += "		AND E2.E2_BAIXA    BETWEEN '"+ DTOS(dBaixaD) +"' AND '"+ DTOS(dBaixaA) +"'" +CRLF
cQuery2 += "		AND E2.E2_FORNECE  BETWEEN '"+ cFornecD +"' AND '"+ cFornecA +"'" +CRLF
cQuery2 += "		AND E2.E2_LOJA     BETWEEN '"+ cLojaD   +"' AND '"+ cLojaA   +"'" +CRLF
cQuery2 += "		AND E2.E2_SALDO = 0) " + CRLF
cQuery2 += "E2 ON A0_FILIAL = E2.E2_FILIAL" + CRLF		
cQuery2 += "		AND A0_DOC    = E2.E2_NUM" + CRLF
cQuery2 += "		AND A0_SERIE = E2.E2_PREFIXO" + CRLF
cQuery2 += "		AND A0_TIPO   = E2.E2_TIPO" + CRLF
cQuery2 += "		AND A0_FORNORI = E2.E2_FORNECE" + CRLF
cQuery2 += "		AND A0_LOJAORI = E2.E2_LOJA" + CRLF
cQuery2 += "		WHERE A0_STATUS = 0" + CRLF
 
If Select(cArqTmp) > 0
	dbSelectArea(cArqTmp)
	dbCloseArea()
EndIf

DbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery2), cArqTmp, .F., .T.)
BEGIN TRANSACTION
While !(cArqTmp)->(Eof())
	aAreaTmp	:= GetArea()
	If (cArqTmp)->A0_QTDPARC <> "1"
		While !(cArqTmp2)->(Eof())	
			If (cArqTmp)->E2_FILIAL+(cArqTmp)->E2_NUM+(cArqTmp)->E2_PREFIXO+(cArqTmp)->E2_FORNECE+(cArqTmp)->E2_LOJA == ;
			(cArqTmp2)->E2_FILIAL+(cArqTmp2)->E2_NUM+(cArqTmp2)->E2_PREFIXO+(cArqTmp2)->E2_FORNECE+(cArqTmp2)->E2_LOJA
				If (cArqTmp2)->QTD_SE2 == VAL((cArqTmp2)->A0_QTDPARC)
					lContinua	:= .T.
					nQtdParc	:= VAL((cArqTmp2)->A0_QTDPARC)
				Else
					lContinua	:= .F.
					Help(" ",1,"PF770BX1") //Há títulos com parcelas não baixadas
				EndIf
			EndIf
			(cArqTmp2)->(DbSkip())
		EndDo
	EndIf
	RestArea(aAreaTmp)
	If lContinua
		cfilant := (cArqTmp)->E2_FILIAL //Atualiza filial corrente com a filial dos titulos processados. 
		_cChave := (cArqTmp)->E2_FILIAL+(cArqTmp)->E2_PREFIXO+(cArqTmp)->E2_NUM+(cArqTmp)->E2_PARCELA+(cArqTmp)->E2_TIPO+(cArqTmp)->E2_FORNECE+(cArqTmp)->E2_LOJA
		dbselectarea("SE2")
		dbsetorder(1)
		If DbSeek(xFilial("SE2") + (cArqTmp)->E2_PREFIXO + (cArqTmp)->E2_NUM)
			If nQtdParc > 1
				lContinua	:= F770VLDTX((cArqTmp)->E2_PREFIXO,(cArqTmp)->E2_NUM,(cArqTmp)->E2_TIPO,(cArqTmp)->E2_FORNECE,(cArqTmp)->E2_LOJA)
			EndIf
			If lContinua
				If _cChave <> (cArqTmp)->E2_FILIAL+(cArqTmp)->E2_PREFIXO+(cArqTmp)->E2_NUM+(cArqTmp)->E2_PARCELA+(cArqTmp)->E2_TIPO+(cArqTmp)->E2_FORNECE+(cArqTmp)->E2_LOJA
			
					cParcela := "" // Zera a Parcela toda vez que o titulo principal mudar.
			
					DbSelectArea("SE2")
					DbSetOrder(1)
					While !SE2->(Eof());
						.And. SE2->E2_FILIAL  == xFilial("SE2");
						.And. SE2->E2_NUM     == (cArqTmp)->E2_NUM;
						.And. SE2->E2_PREFIXO == (cArqTmp)->E2_PREFIXO
						RecLock("SE2", .F.)
						SE2->E2_DIRF    := "2"
						SE2->(MsUnlock())
						SE2->(dbskip())
					EndDo
				EndIf
				//Gera Titulos Rateados //
				F770Rat()
				
				//Baixa Tx do titulo Rateado //
				F770BxRat()
				
				//Marca os titulos que já foram processados na tabela SA0 //
				DbselectArea("SA0")
				Dbgoto((cArqTmp)->RECNOA0)
		
				RecLock("SA0", .F.)
				SA0->A0_STATUS := "1"
				SA0->(MsUnlock())
				
			EndIf
		EndIf
	
	EndIf
	
	(cArqTmp)->(dbSkip())
Enddo
END TRANSACTION
EndIf



Return
//-------------------------------------------------------------------
/*/{Protheus.doc} F050RFOR
Tela no FINA050 para ratear fornecedor

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------

Function F050RFOR(aFornec)

Local aCampos	:= {}
Local lRet		:= .T.
Local oDlg
Local oGetDados
Local nX
Local nY
Local oSize
Local nOpcA       	:= 0
Local aButtons 		:= {}
Local nA0Item
Local lVisual		:= .F.

Private aHeaderSA0	:= {}
Private aColsSA0		:= {}
Private lAltRat		:= !Empty(aColsSA0) //alteração sem fechar ou concluir documento de entrada
PRIVATE nTotalRat 	:= 0
PRIVATE nTotalSA0	:= 0
PRIVATE oPercFor
PRIVATE nPercFor
PRIVATE oGetDadSA0
PRIVATE lRefresh := .T.

Default aFornec	:= {}


If M->E2_VALOR == 0 .or. Empty(M->E2_FORNECE)  .or. Empty(M->E2_LOJA) .or. Empty(M->E2_NATUREZ) 
	Help(" ",1,"OBRIGAT")
	lRet	:= .F.
EndIf

If lRet 
aHeaderSA0 := GETAHEADER("SA0")

nA0Item		:= aScan(aHeaderSA0,{|x| Trim(x[2])=="A0_ITEM"})

DbSelectArea("SA0")
DbSetOrder(1)
If !INCLUI .And. Empty(aColsSA0) .And. MsSeek(xFilial("SA0")+ M->E2_NUM + M->E2_PREFIXO) //Alteração da nota
	nY := 1
	ColsSA0:= {}
	While(!EOF() .And. xFilial("SA0") + M->E2_NUM + cSerie == A0_FILIAL + A0_DOC + A0_SERIE) 
		aadd(aColsSA0,Array(Len(aHeaderSA0)+1))	
		aColsSA0[nY,Len(aHeaderSA0)+1] := .F.	
		For nX:=1 to Len(aHeaderSA0)		
			aColsSA0[nY,nX] := SA0->&(aHeaderSA0[nX][2])
		Next
		nY++		
		dbskip()
	EndDo
	aColsSA0 := aSort(aColsSA0,,,{|x,y| x[nA0Item] < y[nA0Item]})
	lVisual := .T.
ElseIf !lAltRat //se não for alteração do rateio (sem fechar a tela da nota)
		aColsSA0:={Array(Len(aHeaderSA0)+1)}	
		aColsSA0[1,Len(aHeaderSA0)+1] := .F.	
		For nX:=1 to Len(aHeaderSA0)		
			aColsSA0[1,nX] := CriaVar(aHeaderSA0[nX,2])
			M->&(aHeaderSA0[nX,2]) := CriaVar(aHeaderSA0[nX,2])	
		Next
		aColsSA0[1][nA0Item] := StrZero(1,Len(SA0->A0_ITEM))	
Else
	For nX:=1 to Len(aHeaderSA0)		
		M->&(aHeaderSA0[nX,2]) := CriaVar(aHeaderSA0[nX,2])	
	Next
	lVisual := .T.
EndIf

nTotalRat := 0
nTotalRat += M->E2_VALOR

nPercFor := nTotalRat

oSize := FwDefSize():New()             
oSize:aWorkArea := {000,000, 320, 120 }
oSize:AddObject( "GETDADOS" ,  100, 80, .T., .T. )
oSize:AddObject( "RODAPE" ,  100, 10, .T., .T. )

oSize:lProp 	:= .T. // Proporcional             
oSize:aMargins 	:= { 3, 3, 3, 3 } // Espaco ao lado dos objetos 0, entre eles 3 
oSize:Process() 	   // Dispara os calculos 
DEFINE MSDIALOG oDlg FROM 000,000 TO 250,635 TITLE STR0001 Of oMainWnd PIXEL //"Rateio por Fornecedor"
   
	oGetDadSA0 := MsNewGetDados():New(oSize:GetDimension("GETDADOS","LININI"),oSize:GetDimension("GETDADOS","COLINI"),;
    	   oSize:GetDimension("GETDADOS","LINEND"),oSize:GetDimension("GETDADOS","COLEND"),;
  			IIF(lVisual,0,GD_INSERT+GD_UPDATE+GD_DELETE),"RATLNOK","RATTUDOOK","+A0_ITEM",,,999,/* - */,,"RATLNOK",oDlg,aHeaderSA0,aColsSA0)
		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI") Say STR0002 FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL	 
		@ oSize:GetDimension("RODAPE","LININI"),oSize:GetDimension("RODAPE","COLINI")+19  Say oPercFor VAR nPercFor Picture PesqPict("SA0","A0_VALOR") FONT oDlg:oFont COLOR CLR_HBLUE OF oDlg PIXEL
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF(oGetDadSA0:TudoOk(),(nOpcA:=1,oDlg:End()),(nOpcA:=0))},{||oDlg:End()},,aButtons)




aFornec := aClone(oGetDadSA0:aCols)
EndIf

Return(aFornec)

//-------------------------------------------------------------------
/*/{Protheus.doc} RATLNOK
Linha Ok.

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------

Function RATLNOK()
Local nPosValSA0 	:= aScan(aHeaderSA0,{|x| Trim(x[2])=="A0_VALOR"})
local cteste	:= ""
Local nX

nTotalSA0 := 0

For nX := 1 To Len(oGetDadSA0:aCols) //Soma o valor total do aCols da SA0
	If !oGetDadSA0:aCols[nX][Len(oGetDadSA0:aCols[nX])] //Nao esta deletado
		nTotalSA0 += oGetDadSA0:aCols[nX][nPosValSA0]
	EndIf
Next

nPercFor := M->E2_VALOR - nTotalSA0
cteste	:= M->A0_FORNECE
oPercFor:Refresh()


Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} RATTUDOOK
Tutdo OK.

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Function RATTUDOOK()
Local nI := 0
Local nValTot	:= 0
Local aLinha	:= aClone(oGetDadSA0:aCols)
Local lRet	:= .T.

For nI := 1 to Len(aLinha)	
	If Empty(aLinha[nI,2]) .or. Empty(aLinha[nI,3]) .or. Empty(aLinha[nI,4]) .or. Empty(aLinha[nI,5])
		Help(" ",1,"F770OBR")//Os campos obrigatórios não foram preenchidos
		lRet	:= .F.
	EndIf
	
	If aLinha[nI,5] > M->E2_VALOR  .or. nValTot > M->E2_VALOR
		Help(" ",1,"VALORMAIOR")
		lRet	:= .F.
	EndIf

	dbselectarea("SA2")
	dbSetOrder(1)
	If dbSeek(xFilial("SA2")+aLinha[nI,2]+aLinha[nI,3])
		If (M->E2_PIS > 0 .and. (SA2->A2_RECPIS == "1" .OR. Empty(SA2->A2_RECPIS))) .or.;
			(M->E2_COFINS>0 .and. (SA2->A2_RECCOFI == "1" .OR. Empty(SA2->A2_RECPIS))) .or.;
			(M->E2_CSLL>0 .and. (SA2->A2_RECCSLL == "1" .OR. Empty(SA2->A2_RECCSLL))) .or.;
			(M->E2_IRRF>0 .and. (SA2->A2_CALCIRF <> "2" .OR. Empty(SA2->A2_CALCIRF)))
			Help(" ",1,"PF770IMP")
			lRet	:=  .F.
		EndIf
	Else
		Help(" ",1,"F770FOR")
		lRet	:= .F.
	EndIf
	
	nValTot += aLinha[nI,5]
	If nValTot > M->E2_VALOR
		Help(" ",1,"VALORMAIOR")
		lRet	:= .F.
	EndIf
	
	

Next 
If nValTot < M->E2_VALOR
		Help(" ",1,"F770VAL") //O valor rateado é menor que o valor total.
		lRet	:= .F.
	EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} FSA0Grv
Gravação na tabela SA0 dos fornecedores e valores informados

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Function FSA0Grv(aFornec)
Local nI 		:= 0
Local nValTot	:= 0
Local lContinua	:= .T.
Default aFornec	:= {}

For nI:= 1 to Len(aFornec)
	nValTot += aFornec[nI,5]
Next

If nValTot < M->E2_VALOR
	Help(" ",1,"F770VAL") //O valor rateado é menor que o valor total.
	lContinua	:= .F.
EndIf

If lContinua
dbSelectArea("SA0")
Dbsetorder(1)
For nI:= 1 to Len(aFornec)
		Reclock("SA0", .T.)
		SA0->A0_FILIAL 	:= xFilial("SA0")
		SA0->A0_DOC    	:= M->E2_NUM
		SA0->A0_SERIE  	:= M->E2_PREFIXO
		SA0->A0_TIPO   	:= M->E2_TIPO
		SA0->A0_FORNECE := aFornec[nI,2]
		SA0->A0_LOJA   	:= aFornec[nI,3]
		SA0->A0_NOMEFOR := aFornec[nI,4]
		SA0->A0_FORNORI := M->E2_FORNECE
		SA0->A0_LOJAORI := M->E2_LOJA
		SA0->A0_TOTAL 	:= M->E2_VALOR
		SA0->A0_VALOR 	:= aFornec[nI,5]
		SA0->A0_ORIGEM	:= "FINA050"
		SA0->A0_STATUS 	:= "0"
		MsUnlock()
Next nI
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} F770VLDTX()
Realiza o rateio de fornecedores.

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Function F770VLDTX(cPrefixo,cNum,cTipo, cFornece, cLoja)
Local lRet		:= .T.
Local cQuery	:=	""
Local cArqTmp3	:= GetNextAlias()
Default	cPrefixo	:= (cArqTmp)->E2_PREFIXO
Default	cNum		:= (cArqTmp)->E2_NUM
Default	cTipo		:= (cArqTmp)->E2_TIPO
Default cFornece	:= (cArqTmp)->E2_FORNECE
Default	cLoja		:= (cArqTmp)->E2_LOJA

cQuery	:= "SELECT COUNT(*) as E2_TOTAL "
cQuery	+= "FROM " +RetSqlName("SE2")+CRLF
cQuery	+= "WHERE E2_TIPO = '"+ MVTAXA+"'"+CRLF
cQuery	+= "AND E2_SALDO >0"+CRLF
cQuery	+= "AND E2_TITPAI IN "+CRLF
cQuery	+= "(	SELECT E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA"+CRLF
cQuery	+= " 	FROM " +RetSqlName("SE2")+CRLF
cQuery	+= "	WHERE D_E_L_E_T_ <> '*'"+CRLF
cQuery	+= "		AND E2_NUM = '"+cNum+"' "+CRLF
cQuery	+= "		AND E2_PREFIXO = '"+cPrefixo+"' "+CRLF
cQuery	+= "		AND E2_TIPO = '"+cTipo+"' "+CRLF
cQuery	+= "		AND E2_FORNECE = '"+cFornece+"' "+CRLF
cQuery	+= "		AND E2_LOJA = '"+cloja+"') "+CRLF


If Select(cArqTmp3) > 0
	dbSelectArea(cArqTmp3)
	(cArqTmp3)->(dbCloseArea())
EndIf

DbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery), cArqTmp3, .F., .T.)


If (cArqTmp3)->E2_TOTAL > 0
	lRet	:= .F.
EndIf


If !lRet
	Help(" ",1,"F770BXI") //Há título de impostos não baixados
EndIf	


If Select(cArqTmp3) > 0
	dbSelectArea(cArqTmp3)
	(cArqTmp3)->(dbCloseArea())
EndIf

Return lRet
//-------------------------------------------------------------------
/*/{Protheus.doc} F770Rat
Realiza o rateio de fornecedores.

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Function F770Rat()
Local cNatur 	:= (cArqTmp)->E2_NATUREZ
Local nTotal	:= (cArqTmp)->A0_TOTAL
Local nPisE2	:= 0
Local nCofE2	:= 0
Local nCslE2	:= 0
Local nIrfE2	:= 0
Local nValor	:= 0
PRIVATE cA2Tipo		:= ""
PRIVATE nCofins		:= 0
PRIVATE nCsll		:= 0
PRIVATE nIrrf		:= 0
PRIVATE nPis		:= 0

nvalor			:= (cArqTmp)->A0_VALOR

DbSelectArea("SA2")
If SA2->(dbSeek(xFilial("SA2")+(cArqTmp)->A0_FORNECE+(cArqTmp)->A0_LOJA))
	cA2Tipo	:= SA2->A2_TIPO
EndIf

F770Nat(cNatur,nTotal,nValor)

DbselectArea("SE2")
nValIrf  := Posicione("SED",1,xFilial("SED")+(cArqTmp)->E2_NATUREZ,"ED_PERCIRF")
cParcela	:= ""

nPisE2	:= (nPis    * (cArqTmp)->A0_VALOR) / (cArqTmp)->A0_TOTAL
nCofE2	:= (nCofins * (cArqTmp)->A0_VALOR) / (cArqTmp)->A0_TOTAL
nCslE2	:= (nCsll   * (cArqTmp)->A0_VALOR) / (cArqTmp)->A0_TOTAL

If cA2Tipo == "J"
	nIrfE2	:= (nIrrf   * (cArqTmp)->A0_VALOR) / (cArqTmp)->A0_TOTAL
Else
	nIrfE2	:= nIrrf
EndIf


Reclock("SE2",.T.)
SE2->E2_FILIAL  := xFilial("SE2")
SE2->E2_PREFIXO := (cArqTmp)->E2_PREFIXO
SE2->E2_NUM     := (cArqTmp)->E2_NUM
SE2->E2_PARCELA :=  IIF(!Empty(cParcela),cParcela,(cArqTmp)->E2_PARCELA)
SE2->E2_TIPO    := (cArqTmp)->E2_TIPO
SE2->E2_NATUREZ := (cArqTmp)->E2_NATUREZ
SE2->E2_FORNECE := (cArqTmp)->A0_FORNECE
SE2->E2_LOJA    := (cArqTmp)->A0_LOJA
SE2->E2_NOMFOR  := (cArqTmp)->A0_NOMEFOR
SE2->E2_EMISSAO := STOD((cArqTmp)->E2_EMISSAO)
SE2->E2_VENCTO  := STOD((cArqTmp)->E2_VENCTO)
SE2->E2_VENCREA := STOD((cArqTmp)->E2_VENCREA)
SE2->E2_VALOR   := (cArqTmp)->A0_VALOR
SE2->E2_VALLIQ	:= (cArqTmp)->E2_VALLIQ
SE2->E2_VLCRUZ  := (cArqTmp)->A0_VALOR
SE2->E2_HIST    := (cArqTmp)->E2_HIST
SE2->E2_MOEDA   := (cArqTmp)->E2_MOEDA
SE2->E2_TXMOEDA := (cArqTmp)->E2_TXMOEDA
SE2->E2_CONTAD  := (cArqTmp)->E2_CONTAD
SE2->E2_CODBAR  := (cArqTmp)->E2_CODBAR
SE2->E2_PIS     := nPisE2
SE2->E2_COFINS  := nCofE2
SE2->E2_CSLL    := nCslE2
SE2->E2_IRRF    := nIrfE2
SE2->E2_BASEIRF := (cArqTmp)->A0_VALOR
SE2->E2_BASECOF := (cArqTmp)->A0_VALOR
SE2->E2_BASECSL := (cArqTmp)->A0_VALOR
SE2->E2_BASEPIS := (cArqTmp)->A0_VALOR
SE2->E2_VRETIRF := ((cArqTmp)->A0_VALOR * nValIrf)/100
SE2->E2_DIRF    := "2"
SE2->E2_LA      := "S" 
SE2->E2_ORIGEM  := "FINA770"
SE2->E2_CODRET  := (cArqTmp)->E2_CODRET
SE2->E2_CLVLDB  := (cArqTmp)->E2_CLVLDB
SE2->E2_CCD     := (cArqTmp)->E2_CCD
SE2->E2_CODRPIS := (cArqTmp)->E2_CODRPIS
SE2->E2_CODRCOF := (cArqTmp)->E2_CODRCOF
SE2->E2_CODRCSL := (cArqTmp)->E2_CODRCSL
SE2->E2_EMIS1   := STOD((cArqTmp)->E2_EMIS1)
SE2->E2_FILORIG := (cArqTmp)->E2_FILORIG
SE2->E2_VENCORI := STOD((cArqTmp)->E2_VENCORI)
SE2->E2_PRETIRF := (cArqTmp)->E2_PRETIRF
SE2->E2_PRETCSL := (cArqTmp)->E2_PRETCSL
SE2->E2_PRETCOF := (cArqTmp)->E2_PRETCOF
SE2->E2_PRETPIS := (cArqTmp)->E2_PRETPIS
SE2->E2_VALLIQ	:= (cArqTmp)->A0_VALOR - nPisE2 - nCofE2 - nCslE2 - nIrfE2
SE2->(MsUnlock())

__cParcela := IIF(!Empty(cParcela),cParcela,(cArqTmp)->E2_PARCELA)



Return

//-------------------------------------------------------------------
/*/{Protheus.doc} F770BxRat
Baixa os TXs dos títulos rateados e gera os TXs

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Function F770BxRat
Local nValorIR  := 0
Local nValorPIS := 0
Local nValorCOF := 0
Local nValorCsl := 0
Local cParcBx	:= ""
Local cParTitRat:= ""
Local cFornece	:= ""
Local cLoja		:= ""
Local aAreaSE2	:= GetArea()
Local nI		:= 0
Local lOracle  	:= "ORACLE"$Upper(TCGetDB())
Local lDb2		:= "DB2"$Upper(TCGetDB())

Private cArqTmp6      := GetNextAlias()
Private cArqTmp5      := GetNextAlias()

cParcBx 	:= IIF(!Empty(cParcela),cParcela,(cArqTmp)->E2_PARCELA)  //verifica se o titulo que foi Gerado também foi rateado guarda a parcela que foi gravada para baixar.
cFornece	:= SE2->E2_FORNECE
cLoja		:= SE2->E2_LOJA

aadd(aFornece,{cFornece, cLoja})


	/////Baixa Titulos rateados - SE2
	RecLock("SE2",.F.)
	SE2->E2_BAIXA     := STOD((cArqTmp)->E2_BAIXA)
	SE2->E2_MOVIMEN   := STOD((cArqTmp)->E2_MOVIMEN)
	SE2->E2_SALDO     := 0
	SE2->E2_BCOPAG    := (cArqTmp)->E2_BCOPAG
	SE2->(MsUnlock())
	
	/////baixa título rateado - SE5
	RecLock("SE5",.T.)
	SE5->E5_FILIAL  := SE2->E2_FILIAL
	SE5->E5_DATA    := STOD((cArqTmp)->E2_BAIXA)
	SE5->E5_TIPO    := SE2->E2_TIPO
	SE5->E5_MOEDA   := STRZERO(SE2->E2_MOEDA, 2, 0)
	SE5->E5_VALOR   := SE2->E2_VALOR
	SE5->E5_NATUREZ := SE2->E2_NATUREZ
	SE5->E5_VENCTO  := SE2->E2_VENCTO
	SE5->E5_RECPAG  := 'P'
	SE5->E5_BENEF   := SE2->E2_NOMFOR
	SE5->E5_HISTOR  := 'Bx. Rateio Forn.'
	SE5->E5_TIPODOC := 'BA'
	SE5->E5_VLMOED2 := SE2->E2_VALOR
	SE5->E5_LA      := 'S'
	SE5->E5_PREFIXO := SE2->E2_PREFIXO
	SE5->E5_NUMERO  := SE2->E2_NUM
	SE5->E5_PARCELA := SE2->E2_PARCELA
	SE5->E5_CLIFOR  := SE2->E2_FORNECE
	SE5->E5_DTDIGIT := STOD((cArqTmp)->E2_BAIXA)
	SE5->E5_MOTBX   := 'NOR'
	SE5->E5_ORIGEM	:= "FINA770"
	SE5->E5_DTDISPO := STOD((cArqTmp)->E2_BAIXA)
	SE5->E5_CCD     := (cArqTmp)->E2_CCD
	SE5->E5_CCC     := (cArqTmp)->E2_CCC
	SE5->E5_FILORIG := SE2->E2_FILIAL
	SE5->E5_CLVLDB  := (cArqTmp)->E2_CLVLDB
	SE5->E5_FORNECE := SE2->E2_FORNECE
	SE5->E5_LOJA    := SE2->E2_LOJA
	SE5->E5_VRETPIS := SE2->E2_VRETPIS
	SE5->E5_VRETCOF := SE2->E2_VRETCOF
	SE5->E5_VRETCSL := SE2->E2_VRETCSL
	SE5->E5_VRETIRF := SE2->E2_VRETIRF
	SE5->E5_PRETIRF := SE2->E2_PRETIRF
	SE5->E5_PRETCSL := SE2->E2_PRETCSL
	SE5->E5_PRETCOF := SE2->E2_PRETCOF
	SE5->E5_PRETPIS := SE2->E2_PRETPIS
	SE5->E5_BASEIRF	:= SE2->E2_VALOR
	SE5->(MsUnlock())
	
	cParcela := "" //Zera parcela dos Tx que serão gerados.
	
	//Gera TX dos titulos rateado de acordo com titulo principal.                                            //
	cQuery := "SELECT E2.E2_FILIAL  ,E2.E2_TIPO    ,E2.E2_PREFIXO ,E2.E2_NUM       ,E2.E2_CONTAD ,E2.E2_FORNECE" +CRLF
	cQuery += "     , E2.E2_LOJA    ,E2.E2_EMISSAO ,E2.E2_VENCTO  , E2.E2_VENCREA  ,E2.E2_ORIGEM ,E2.E2_CLVLDB" +CRLF
	cQuery += "     , E2.E2_VALOR   ,E2.E2_CCD     ,E2.E2_CODBAR  , E2.E2_CODRET , E2.E2_VENCORI , E2_PARCELA "  +CRLF
	cQuery += "     , E2.E2_INSS    ,E2.E2_ISS     ,E2.E2_PIS     ,E2.E2_HIST    , E2.E2_MOEDA    ,E2.E2_TXMOEDA ,E2.E2_BAIXA"     +CRLF
	cQuery += "     , E2.E2_COFINS  ,E2.E2_CSLL    ,E2.E2_IRRF    ,E2.E2_TITPAI  , E2.E2_NATUREZ  ,E2.R_E_C_N_O_ ,E2.E2_EMIS1 ,E2_NOMFOR"+CRLF
	cQuery += "     , E2_VARIAC     ,E2_PERIOD     ,E2_FILORIG "+CRLF
	cQuery += "  FROM " +RetSqlName("SE2")+ " E2"+CRLF
	cQuery += "  WHERE E2_FILIAL  = '"+xfilial("SE2")+"'  " +CRLF
	cQuery += "  AND E2.E2_TITPAI = '"+(cArqTmp)->E2_PREFIXO+(cArqTmp)->E2_NUM+(cArqTmp)->E2_PARCELA+(cArqTmp)->E2_TIPO+(cArqTmp)->E2_FORNECE+(cArqTmp)->E2_LOJA+"'" +CRLF
	cQuery += "  AND E2.E2_TIPO = '"+ MVTAXA+"'" +CRLF
	cQuery += "  AND E2.E2_ORIGEM <> 'FINA770'"
	cQuery += "  AND D_E_L_E_T_   <> '*'   " +CRLF
	
	If Select(cArqTmp5) > 0
		DbSelectArea(cArqTmp5)
		(cArqTmp5)->(DbCloseArea())
	EndIf
	
	DbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery), cArqTmp5, .F., .T.)
		
	
	//Verifica ultima parcela de TX
	cQuery  := "SELECT MAX(E2_PARCELA) as E2_PARCELA FROM " +RetSqlName("SE2")+CRLF
	cQuery  += "WHERE E2_TIPO = '"+ MVTAXA+"' AND D_E_L_E_T_ <> '*' AND E2_TITPAI IN "+CRLF
	If lOracle .or. lDb2
		cQuery  += "( SELECT E2_PREFIXO || E2_NUM || E2_PARCELA || E2_TIPO || E2_FORNECE || E2_LOJA FROM " +RetSqlName("SE2")+CRLF
	Else
		cQuery  += "( SELECT E2_PREFIXO + E2_NUM + E2_PARCELA + E2_TIPO + E2_FORNECE + E2_LOJA FROM " +RetSqlName("SE2")+CRLF
	EndIf
	cQuery	+= "	WHERE D_E_L_E_T_ <> '*'"+CRLF
	cQuery	+= "		AND E2_NUM = '"+(cArqTmp)->E2_NUM+"' "+CRLF
	cQuery	+= "		AND E2_PREFIXO = '"+(cArqTmp)->E2_PREFIXO+"' "+CRLF
	cQuery	+= "		AND E2_TIPO = '"+(cArqTmp)->E2_TIPO+"' "+CRLF
	If Len(aFornece)> 1
		cQuery	+= "		AND ((E2_FORNECE = '"+(cArqTmp)->E2_FORNECE+"' "+CRLF
		cQuery	+= "		AND E2_LOJA = '"+(cArqTmp)->E2_LOJA+"') "+CRLF
		For nI := 1 to Len(aFornece)
			cQuery	+= "		OR (E2_FORNECE = '"+ aFornece[ni][1]+"' "+CRLF
			cQuery	+= "		AND E2_LOJA = '"+aFornece[ni][2]+"') "+CRLF
		Next nI
		cQuery	+= "))"
	Else
		cQuery	+= "		AND E2_FORNECE = '"+(cArqTmp)->E2_FORNECE+"' "+CRLF
		cQuery	+= "		AND E2_LOJA = '"+(cArqTmp)->E2_LOJA+"') "+CRLF
	EndIf

	If Select(cArqTmp6) > 0
		DbSelectArea(cArqTmp6)
		(cArqTmp6)->(DbCloseArea())
	EndIf
	
	DbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery), cArqTmp6, .F., .T.)
	
	While !(cArqTmp5)->(Eof())
		
		cParcela :=   Soma1(If(!Empty(cParcela), cParcela, (cArqTmp6)->E2_PARCELA))
		nValIrf := Posicione("SED",1,xFilial("SED")+(cArqTmp)->E2_NATUREZ,"ED_PERCIRF")
		
		DbselectArea("SE2")
		Dbsetorder(1)
		If Dbseek(xfilial("SE2")+(cArqTmp)->E2_PREFIXO+(cArqTmp)->E2_NUM+cParcBx+(cArqTmp)->E2_TIPO+(cArqTmp)->A0_FORNECE+(cArqTmp)->A0_LOJA)
			nValorIR  := SE2->E2_IRRF
			nValorPIS := SE2->E2_PIS
			nValorCOF := SE2->E2_COFINS
			nValorCsl := SE2->E2_CSLL
		EndIf
		//Geração do TX do título rateado
		RecLock("SE2",.T.)
		SE2->E2_FILIAL    := xFilial("SE2")
		SE2->E2_PREFIXO   := (cArqTmp5)->E2_PREFIXO
		SE2->E2_NUM       := (cArqTmp5)->E2_NUM
		SE2->E2_PARCELA	  := IIF(!Empty(cParcela),cParcela,(cArqTmp6)->E2_PARCELA)
		SE2->E2_TIPO	  := (cArqTmp5)->E2_TIPO
		SE2->E2_NATUREZ   := (cArqTmp5)->E2_NATUREZ
		SE2->E2_EMISSAO   := STOD((cArqTmp5)->E2_EMISSAO)
		SE2->E2_VENCTO    := STOD((cArqTmp5)->E2_VENCTO)
		SE2->E2_VENCREA   := STOD((cArqTmp5)->E2_VENCREA)
		SE2->E2_FORNECE   := (cArqTmp5)->E2_FORNECE
		SE2->E2_LOJA      := (cArqTmp5)->E2_LOJA
		SE2->E2_NOMFOR    := (cArqTmp5)->E2_NOMFOR
		SE2->E2_EMISSAO   := STOD((cArqTmp5)->E2_EMISSAO)
		SE2->E2_EMIS1     := STOD((cArqTmp5)->E2_EMIS1)
		SE2->E2_VENCTO    := STOD((cArqTmp5)->E2_VENCTO)
		SE2->E2_VENCREA   := STOD((cArqTmp5)->E2_VENCREA)
		SE2->E2_VENCORI   := STOD((cArqTmp5)->E2_VENCORI)
		If Alltrim((cArqTmp5)->E2_NATUREZ) == 'IRF'
			SE2->E2_VALOR     := nValorIR 
			SE2->E2_VLCRUZ    := nValorIR
			SE2->E2_SALDO     := nValorIR 
			SE2->E2_VALLIQ    := nValorIR 
		ElseIf Alltrim((cArqTmp5)->E2_NATUREZ) == 'PIS'
			SE2->E2_VALOR     := nValorPIS
			SE2->E2_VLCRUZ    := nValorPIS
			SE2->E2_SALDO     := nValorPIS
			SE2->E2_VALLIQ    := nValorPIS
		ElseIf Alltrim((cArqTmp5)->E2_NATUREZ) == 'COFINS'
			SE2->E2_VALOR     := nValorCOF 
			SE2->E2_VLCRUZ    := nValorCOF
			SE2->E2_SALDO     := nValorCOF 
			SE2->E2_VALLIQ    := nValorCOF
		ElseIf Alltrim((cArqTmp5)->E2_NATUREZ) == 'CSLL'
			SE2->E2_VALOR     := nValorCsl 
			SE2->E2_VLCRUZ    := nValorCsl
			SE2->E2_SALDO     := nValorCsl 
			SE2->E2_VALLIQ    := nValorCsl
		EndIf
		SE2->E2_PERIOD   := (cArqTmp5)->E2_PERIOD
		SE2->E2_VARIAC   := (cArqTmp5)->E2_VARIAC
		SE2->E2_HIST     := (cArqTmp5)->E2_HIST
		SE2->E2_MOEDA    := (cArqTmp5)->E2_MOEDA
		SE2->E2_TXMOEDA  := (cArqTmp5)->E2_TXMOEDA
		SE2->E2_CONTAD   := (cArqTmp5)->E2_CONTAD
		SE2->E2_CODBAR   := (cArqTmp5)->E2_CODBAR
		SE2->E2_FILORIG  := (cArqTmp5)->E2_FILORIG
		SE2->E2_TITPAI   := (cArqTmp)->E2_PREFIXO+(cArqTmp)->E2_NUM+cParcBx+(cArqTmp)->E2_TIPO+cFornece+cLoja
		SE2->E2_DIRF     := "1"
		SE2->E2_LA       := "S"
		SE2->E2_ORIGEM   := "FINA770"
		SE2->E2_CODRET   := (cArqTmp5)->E2_CODRET
		SE2->E2_CLVLDB   := (cArqTmp5)->E2_CLVLDB
		SE2->E2_CCD      := (cArqTmp5)->E2_CCD
		SE2->(MsUnlock())
		
		      
		
		//complementa valores da SE2 (título rateado)
		aAreaSE2	:= GetArea()
		Dbselectarea("SE2")
		Dbsetorder(1)
		If Dbseek(xfilial("SE2")+(cArqTmp)->E2_PREFIXO+(cArqTmp)->E2_NUM+cParcBx+(cArqTmp)->E2_TIPO+cFornece+cLoja)
			RecLock("SE2",.F.)
			If Alltrim((cArqTmp5)->E2_NATUREZ) == 'IRF'
				SE2->E2_PARCIR   := cParTitRat
				SE2->E2_VRETIRF := nValorIR
			ElseIf Alltrim((cArqTmp5)->E2_NATUREZ) == 'PIS'
				SE2->E2_PARCPIS  := cParTitRat
				SE2->E2_VRETPIS  := nValorPis
			ElseIf Alltrim((cArqTmp5)->E2_NATUREZ) == 'COFINS'
				SE2->E2_PARCCOF  := cParTitRat
				SE2->E2_VRETCOF  := nValorCof
			ElseIf Alltrim((cArqTmp5)->E2_NATUREZ) == 'CSLL'
				SE2->E2_PARCSLL  := cParTitRat
				SE2->E2_VRETCSL  := nValorCsl
			EndIf
			SE2->(MsUnlock())
		EndIf
				
		If Dbseek((cArqTmp5)->E2_FILIAL+(cArqTmp5)->E2_PREFIXO+(cArqTmp5)->E2_NUM+(cArqTmp5)->E2_PARCELA+(cArqTmp5)->E2_TIPO+(cArqTmp5)->E2_FORNECE+(cArqTmp5)->E2_LOJA)
			RecLock("SE2",.F.)
			SE2->E2_DIRF	:= "2"	
			SE2->(MsUnlock())
		EndIf	
		RestArea(aAreaSE2)
		
		//Baixa Txs das NFs Filhas.
			RecLock("SE2",.F.)
			SE2->E2_BAIXA     := STOD((cArqTmp)->E2_BAIXA)
			SE2->E2_MOVIMEN   := STOD((cArqTmp)->E2_MOVIMEN)
			SE2->E2_SALDO     := 0
			SE2->E2_BCOPAG    := (cArqTmp)->E2_BCOPAG
			SE2->(MsUnlock())
			
			RecLock("SE5",.T.)
			SE5->E5_FILIAL  := SE2->E2_FILIAL
			SE5->E5_DATA    := STOD((cArqTmp)->E2_BAIXA)
			SE5->E5_TIPO    := SE2->E2_TIPO
			SE5->E5_MOEDA   := "01"
			SE5->E5_VALOR   := SE2->E2_VALOR
			SE5->E5_NATUREZ := SE2->E2_NATUREZ
			SE5->E5_RECPAG  := "P"
			SE5->E5_BENEF   := SE2->E2_NOMFOR
			SE5->E5_HISTOR  := "Bx. Rateio Forn."
			SE5->E5_TIPODOC := "BA"
			SE5->E5_VLMOED2 := SE2->E2_VALOR
			SE5->E5_LA      := "S"
			SE5->E5_PREFIXO := SE2->E2_PREFIXO
			SE5->E5_NUMERO  := SE2->E2_NUM
			SE5->E5_PARCELA := SE2->E2_PARCELA
			SE5->E5_CLIFOR  := SE2->E2_FORNECE
			SE5->E5_DTDIGIT := STOD((cArqTmp)->E2_BAIXA)
			SE5->E5_MOTBX   := "NOR"
			SE5->E5_ORIGEM	:= "FINA770"
			SE5->E5_DTDISPO := STOD((cArqTmp)->E2_BAIXA)
			SE5->E5_CCD     := (cArqTmp)->E2_CCD
			SE5->E5_CCC     := (cArqTmp)->E2_CCC
			SE5->E5_FILORIG := SE2->E2_FILIAL
			SE5->E5_CLVLDB  := (cArqTmp)->E2_CLVLDB
			SE5->E5_FORNECE := SE2->E2_FORNECE
			SE5->E5_LOJA    := SE2->E2_LOJA
			SE5->E5_VRETPIS := SE2->E2_VRETPIS
			SE5->E5_VRETCOF := SE2->E2_VRETCOF
			SE5->E5_VRETCSL := SE2->E2_VRETCSL
			SE5->E5_VRETIRF := SE2->E2_VRETIRF
			SE5->E5_PRETIRF := SE2->E2_PRETIRF
			SE5->E5_PRETCSL := SE2->E2_PRETCSL
			SE5->E5_PRETCOF := SE2->E2_PRETCOF
			SE5->E5_PRETPIS := SE2->E2_PRETPIS
			SE5->(MsUnlock())
		

		
		(cArqTmp5)->(dbSkip())
	EndDo


Return


//-------------------------------------------------------------------
/*/{Protheus.doc} F770Nat
Verifica os valores dos impostos de acordo com a natureza do título pai

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Function F770Nat(cNatur,nTotal, nValor)
Local nVlCof		:= 0
Local nVlCsll		:= 0
Local nVlIrrf		:= 0
Local nVlPis		:= 0
Default cNatur		:= (cArqTmp)->E2_NATUREZ
Default nTotal		:= (cArqTmp)->A0_TOTAL
Default nValor		:= (cArqTmp)->A0_VALOR

If SA2->A2_TIPO == "F"
	nIRRF := Fa050TabIR(nValor)
EndIf


DbSelectArea("SED")
DbSetOrder(1)
If DbSeek(xFilial("SED")+cNatur)
	If SED->ED_CALCIRF == "S" .AND. cA2Tipo == "J"
		nVlIrrf		:= SED->ED_PERCIRF
	EndIf
	If SED->ED_CALCCSL == "S"
		nVlCsll		:= SED->ED_PERCCSL
	EndIf
	If SED->ED_CALCCOF == "S"
		nVlCof		:= SED->ED_PERCCOF
	EndIf
	If SED->ED_CALCPIS == "S"
		nVlPis		:= SED->ED_PERCPIS
	EndIf
EndIf


nPis	:= (nTotal * nVlPis)/100
nCofins	:= (nTotal * nVlCof)/100
nCsll	:= (nTotal * nVlCsll)/100

If SED->ED_CALCIRF == "S" .AND. cA2Tipo = "J"
	nIrrf	:= (nTotal * nVlIrrf)/100
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
Local aRotina

	aRotina := {{ "Pesquisar","AxPesqui"  , 0 , 1, ,.F.},; //"Pesquisar"
	{ "Cancelar","F770Can", 0 , 5},; //Cancela 
	{ "Ratear","F770Inc", 0 , 3},; //"Incluir"
	{ "Legenda","FA040Legenda",0,7,,.F.}}// "Legenda"

Return(aRotina)


//-------------------------------------------------------------------
/*/{Protheus.doc} F770Can
Cancelamento do rateio

@author Marjorie
@since 02/02/2015
@version P11 
/*/
//-------------------------------------------------------------------
Function F770Can()
Local nTit		:= 0
Local lContinua	:= .T.
Local cArqTmp7	:= GetNextAlias()
Local cArqTmp8	:= GetNextAlias()
Local aAreaTemp	:= GetArea()


If SE2->E2_TIPO $ MVTAXA
	Help(" ",1,"F770PAI") // O titulo selecionado não é título pai.
	lContinua	:= .F.
EndIf

If lContinua

	//acha o título rateados
	cQuery	:= "SELECT E2.E2_FILIAL  ,E2.E2_TIPO    ,E2.E2_PREFIXO  , E2.E2_NUM  ,E2.E2_FORNECE, E2.E2_PARCELA"+CRLF
	cQuery	+= "     , E2.E2_LOJA    ,E2.E2_ORIGEM  , A0.A0_FORNECE , A0.A0_LOJA , A0.A0_FORNORI, A0.A0_LOJAORI"+CRLF
	cQuery	+= "FROM " +RetSqlName("SE2")+ " E2"+CRLF
	cQuery	+= "INNER JOIN "+RetSqlName("SA0")+" A0 "+CRLF
	cQuery	+= "ON E2.E2_FORNECE = A0.A0_FORNECE "+CRLF
	cQuery	+= "	AND E2.E2_LOJA = A0.A0_LOJA "+CRLF
	cQuery	+= "	AND E2.E2_NUM = A0.A0_DOC "+CRLF
	cQuery	+= "	AND E2.E2_PREFIXO = A0.A0_SERIE "+CRLF
	cQuery	+= "WHERE E2.D_E_L_E_T_ <> '*' "+CRLF
	cQuery	+= "	AND E2.E2_ORIGEM = 'FINA770' "+CRLF
	cQuery	+= "	AND E2.E2_FILIAL  = '"+SE2->E2_FILIAL+"'"+CRLF
	cQuery	+= "	AND E2.E2_NUM = '"+SE2->E2_NUM+"'"+CRLF
	cQuery	+= "	AND E2.E2_PREFIXO = '"+SE2->E2_PREFIXO+"'"+CRLF
	cQuery	+= "	AND A0.D_E_L_E_T_   <> '*'"+CRLF
	
	If Select(cArqTmp7) > 0
		DbSelectArea(cArqTmp7)
		(cArqTmp7)->(DbCloseArea())
	EndIf
	
	DbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery), cArqTmp7, .F., .T.)
	
	aAreaTemp	:= GetArea()
	While !(cArqTmp7)->(Eof())
		dbSelectArea("SE2")
		If SE2->(dbSeek(xFilial("SE2")+(cArqTmp7)->E2_PREFIXO+(cArqTmp7)->E2_NUM+(cArqTmp7)->E2_PARCELA+(cArqTmp7)->E2_TIPO+(cArqTmp7)->E2_FORNECE+(cArqTmp7)->E2_LOJA))
			If (cArqTmp7)->(E2_PREFIXO+E2_NUM+E2_TIPO+E2_PARCELA+E2_FORNECE+E2_LOJA) == SE2->(E2_PREFIXO+E2_NUM+E2_TIPO+E2_PARCELA+E2_FORNECE+E2_LOJA)
				nTit++
			EndIf
		EndIf
		(cArqTmp7)->(dbSkip())
	EndDo
	(cArqTmp7)->(dbGoTop())
	If nTit > 1
		lContinua	:= MSGYESNO(STR0003)
	EndIf
	RestArea(aAreaTemp)
	
	While !(cArqTmp7)->(Eof())
	//Acha os Txs
	cQuery := "SELECT E2.E2_FILIAL  ,E2.E2_TIPO    ,E2.E2_PREFIXO ,E2.E2_NUM       ,E2.E2_CONTAD ,E2.E2_FORNECE" +CRLF
	cQuery += "     , E2.E2_LOJA    ,E2.E2_EMISSAO ,E2.E2_VENCTO  , E2.E2_VENCREA  ,E2.E2_ORIGEM ,E2.E2_CLVLDB" +CRLF
	cQuery += "     , E2.E2_VALOR   ,E2.E2_CCD     ,E2.E2_CODBAR  , E2.E2_CODRET , E2.E2_VENCORI ,E2.E2_PARCELA "  +CRLF
	cQuery += "     , E2.E2_INSS    ,E2.E2_ISS     ,E2.E2_PIS     ,E2.E2_HIST    , E2.E2_MOEDA    ,E2.E2_TXMOEDA ,E2.E2_BAIXA"     +CRLF
	cQuery += "     , E2.E2_COFINS  ,E2.E2_CSLL    ,E2.E2_IRRF    ,E2.E2_TITPAI  , E2.E2_NATUREZ  ,E2.R_E_C_N_O_ ,E2.E2_EMIS1 ,E2_NOMFOR"+CRLF
	cQuery += "     , E2_VARIAC     ,E2_PERIOD     ,E2_FILORIG "+CRLF
	cQuery += "  FROM " +RetSqlName("SE2")+ " E2"+CRLF
	cQuery += "  WHERE E2_FILIAL  = '"+(cArqTmp7)->E2_FILIAL+"'  " +CRLF
	cQuery += "  AND E2.E2_TITPAI = '"+(cArqTmp7)->E2_PREFIXO+(cArqTmp7)->E2_NUM+(cArqTmp7)->E2_PARCELA+(cArqTmp7)->E2_TIPO+(cArqTmp7)->A0_FORNECE+(cArqTmp7)->A0_LOJA+"'" +CRLF
	cQuery += "  AND E2.E2_TIPO = '"+ MVTAXA+"'" +CRLF
	cQuery += "  AND E2.E2_ORIGEM = 'FINA770'"+CRLF
	cQuery += "  AND D_E_L_E_T_   <> '*'   " +CRLF
	
	If Select(cArqTmp8) > 0
	DbSelectArea(cArqTmp8)
	(cArqTmp8)->(DbCloseArea())
	EndIf

	DbUseArea(.T., 'TOPCONN', TCGenQry(,,cQuery), cArqTmp8, .F., .T.)
	
	If lContinua
		//deleta os txs
		While !(cArqTmp8)->(Eof())
			dbSelectArea("SE2")
			If SE2->(dbSeek(xFilial("SE2")+(cArqTmp8)->E2_PREFIXO+(cArqTmp8)->E2_NUM+(cArqTmp8)->E2_PARCELA+(cArqTmp8)->E2_TIPO+(cArqTmp8)->E2_FORNECE+(cArqTmp8)->E2_LOJA))
				Reclock("SE2",.F.)
				SE2->(dbDelete())
				SE2->(MsUnlock())
				lContinua	:= .F.
			EndIf
			(cArqTmp8)->(dbSkip())
		EndDo		
		
		If !lContinua
		//deleta os titulos rateados
		aAreaTemp	:= GetArea()
		//While !(cArqTmp7)->(Eof())
			dbSelectArea("SE2")
			If SE2->(dbSeek(xFilial("SE2")+(cArqTmp7)->E2_PREFIXO+(cArqTmp7)->E2_NUM+(cArqTmp7)->E2_PARCELA+(cArqTmp7)->E2_TIPO+(cArqTmp7)->E2_FORNECE+(cArqTmp7)->E2_LOJA))
				If (cArqTmp7)->(E2_PREFIXO+E2_NUM+E2_TIPO+E2_PARCELA+E2_FORNECE+E2_LOJA) == SE2->(E2_PREFIXO+E2_NUM+E2_TIPO+E2_PARCELA+E2_FORNECE+E2_LOJA)		
					Reclock("SE2",.F.)
					SE2->(dbDelete())
					SE2->(MsUnlock())
				EndIf
			EndIf
			//volta a o Status da SA0 para 0
			dbSelectArea("SA0")
			If SA0->(dbSeek(xFilial("SE2")+(cArqTmp7)->E2_NUM+(cArqTmp7)->E2_PREFIXO+(cArqTmp7)->E2_FORNECE+(cArqTmp7)->E2_LOJA))
				If (cArqTmp7)->(E2_PREFIXO+E2_NUM+E2_TIPO+E2_FORNECE+E2_LOJA) == SA0->(A0_SERIE+A0_DOC+A0_TIPO+A0_FORNECE+A0_LOJA)
					Reclock("SA0",.F.)
					SA0->A0_STATUS	:= "0"
					SA0->(MsUnlock())
				EndIf
			EndIf
			//(cArqTmp7)->(DbSkip())
		//EndDo
		RestArea(aAreaTemp)
		lContinua	:= .T.
	EndIf
	EndIf
	(cArqTmp7)->(dbSkip())
	EndDo
EndIf


